'use client'

import { useState, useCallback, useMemo } from 'react'
import type { Student, Submission } from '@/lib/supabase/types'
import { ReviewModal } from '@/components/submission/ReviewModal'
import { ResubmitButton } from '@/components/submission/ResubmitButton'
import { RealtimeIndicator } from '@/components/experiment/RealtimeIndicator'
import { useRealtimeSubmissions } from '@/hooks/useRealtimeSubmissions'

interface StudentRowProps {
  student: Student
  submission: Submission | null
  userRole: 'teacher' | 'student' | null
  experimentId: number
  index: number
  onReview: () => void
  onResubmitSuccess?: (studentId: string, newScore: number, newCount: number) => void
}

function StudentRow({
  student,
  submission,
  userRole,
  experimentId,
  index,
  onReview,
  onResubmitSuccess,
}: StudentRowProps) {
  const score = submission?.score ?? null
  const submitCount = submission?.submit_count ?? 0
  const isFail = score !== null && score < 60
  const isPass = score !== null && score >= 60
  const isUnscored = score === null
  const isResubmitted = submitCount > 1

  return (
    <div
      className={`
        grid grid-cols-1 sm:grid-cols-[80px_1fr_80px_80px_120px] gap-1 sm:gap-2
        px-5 py-3 last:border-b-0 transition-colors
        ${isFail ? 'bg-red-50/60 border-l-2 border-l-[#C0392B]' : ''}
        ${isResubmitted && !isFail ? 'bg-blue-50/30 border-l-2 border-l-blue-300' : ''}
        ${!isFail && !isResubmitted ? (index % 2 === 0 ? 'bg-[#FAF7F2]' : 'bg-white') : ''}
      `}
    >
      <div className="text-sm text-[#9B8B7A] font-mono">
        <span className="sm:hidden text-xs text-[#9B8B7A] mr-1">学号：</span>
        {student.student_id}
      </div>

      <div className="flex items-center justify-between sm:justify-start">
        <span className="text-sm font-medium text-[#3C2415]">
          {student.name}
          {isResubmitted && (
            <span className="ml-2 inline-flex items-center px-1.5 py-0.5 text-[10px] font-medium rounded-full bg-blue-100 text-blue-700">
              已重交
            </span>
          )}
        </span>
        <div className="sm:hidden flex items-center gap-2">
          <span className="text-xs text-[#9B8B7A]">{submitCount}次</span>
          {isUnscored && <span className="text-xs text-[#9B8B7A]">未评分</span>}
          {isPass && <span className="text-xs font-semibold text-[#2D8B4E]">{score}</span>}
          {isFail && <span className="text-xs font-semibold text-[#C0392B]">{score}</span>}
        </div>
      </div>

      <div className="hidden sm:flex items-center justify-center">
        <span className="text-sm text-[#9B8B7A]">{submitCount}</span>
      </div>

      <div className="hidden sm:flex items-center justify-center">
        {isUnscored && <span className="text-sm text-[#9B8B7A]">未评分</span>}
        {isPass && <span className="text-sm font-bold text-[#2D8B4E]">{score}</span>}
        {isFail && <span className="text-sm font-bold text-[#C0392B]">{score}</span>}
      </div>

      <div className="flex items-center justify-end sm:justify-center gap-1.5">
        <button
          onClick={onReview}
          className="btn-press inline-flex items-center px-3 py-1 text-xs font-medium rounded-lg border border-[#8B6F5C] text-[#8B6F5C] bg-white hover:bg-[#5C3D2E] hover:text-white hover:border-[#5C3D2E] transition-all"
        >
          查阅
        </button>
        {isFail && userRole === 'student' && (
          <ResubmitButton
            experimentId={experimentId}
            studentId={student.student_id}
            onSuccess={(newScore, newCount) => {
              onResubmitSuccess?.(student.student_id, newScore, newCount)
            }}
          />
        )}
      </div>
    </div>
  )
}

interface StudentListWithModalProps {
  students: Student[]
  submissions: Submission[]
  experimentId: number
  experimentTitle: string
  userRole: 'teacher' | 'student' | null
}

export function StudentListWithModal({
  students,
  submissions,
  experimentId,
  experimentTitle,
  userRole,
}: StudentListWithModalProps) {
  const [modalStudent, setModalStudent] = useState<Student | null>(null)
  const [liveSubmissions, setLiveSubmissions] = useState<Submission[]>(submissions)

  const handleInsert = useCallback((update: { studentId: string; score: number | null; comment: string; submitCount: number }) => {
    setLiveSubmissions((prev) => {
      if (prev.find((s) => s.student_id === update.studentId)) return prev
      return [
        ...prev,
        {
          id: 0,
          experiment_id: experimentId,
          student_id: update.studentId,
          score: update.score,
          comment: update.comment,
          submit_count: update.submitCount,
          file_url: null,
          created_at: new Date().toISOString(),
          updated_at: new Date().toISOString(),
        },
      ]
    })
  }, [experimentId])

  const handleUpdate = useCallback((update: { studentId: string; score: number | null; comment: string; submitCount: number }) => {
    setLiveSubmissions((prev) =>
      prev.map((s) =>
        s.student_id === update.studentId
          ? { ...s, score: update.score, comment: update.comment, submit_count: update.submitCount, updated_at: new Date().toISOString() }
          : s
      )
    )
  }, [])

  const handleResubmitSuccess = useCallback((studentId: string, newScore: number, newCount: number) => {
    setLiveSubmissions((prev) =>
      prev.map((s) =>
        s.student_id === studentId
          ? { ...s, score: newScore, submit_count: newCount, updated_at: new Date().toISOString() }
          : s
      )
    )
  }, [])

  const { lastUpdate } = useRealtimeSubmissions({
    experimentId,
    onInsert: handleInsert,
    onUpdate: handleUpdate,
  })

  const submissionMap = useMemo(() => {
    const map = new Map<string, Submission>()
    for (const s of liveSubmissions) {
      map.set(s.student_id, s)
    }
    return map
  }, [liveSubmissions])

  const sortedStudents = useMemo(() => {
    return [...students].sort((a, b) => {
      const subA = submissionMap.get(a.student_id)
      const subB = submissionMap.get(b.student_id)
      const scoreA = subA?.score ?? null
      const scoreB = subB?.score ?? null
      const countA = subA?.submit_count ?? 0
      const countB = subB?.submit_count ?? 0

      const failA = scoreA !== null && scoreA < 60 ? 1 : 0
      const failB = scoreB !== null && scoreB < 60 ? 1 : 0
      if (failA !== failB) return failB - failA

      const resubA = countA > 1 ? 1 : 0
      const resubB = countB > 1 ? 1 : 0
      if (resubA !== resubB) return resubB - resubA

      return (a.sort_order ?? 0) - (b.sort_order ?? 0)
    })
  }, [students, submissionMap])

  if (students.length === 0) {
    return (
      <div className="text-center py-12 text-[#9B8B7A]">
        <p className="text-lg">暂无学生花名册</p>
        <p className="text-sm mt-1">请联系教师导入学生数据</p>
      </div>
    )
  }

  const currentModalSubmission = modalStudent
    ? submissionMap.get(modalStudent.student_id) ?? null
    : null

  return (
    <>
      <div className="mb-2">
        <RealtimeIndicator connected={true} lastUpdate={lastUpdate} />
      </div>

      <div className="bg-white rounded-2xl shadow-sm border border-[#E8D5C0] overflow-hidden">
        <div className="hidden sm:grid sm:grid-cols-[80px_1fr_80px_80px_120px] gap-2 px-5 py-3 bg-[#5C3D2E] text-sm font-medium text-white/90">
          <span>学号</span>
          <span>姓名</span>
          <span className="text-center">提交次数</span>
          <span className="text-center">分数</span>
          <span className="text-center">操作</span>
        </div>

        {sortedStudents.map((student, index) => {
          const submission = submissionMap.get(student.student_id)
          return (
            <StudentRow
              key={student.student_id}
              student={student}
              submission={submission ?? null}
              userRole={userRole}
              experimentId={experimentId}
              index={index}
              onReview={() => setModalStudent(student)}
              onResubmitSuccess={handleResubmitSuccess}
            />
          )
        })}

        <div className="px-5 py-3 bg-[#FAF7F2] text-sm text-[#9B8B7A] border-t border-[#E8D5C0]">
          共 {students.length} 名学生 · 已评分 {liveSubmissions.filter((s) => s.score !== null).length} 人
        </div>
      </div>

      {modalStudent && (
        <ReviewModal
          open={!!modalStudent}
          onOpenChange={(v: boolean) => { if (!v) setModalStudent(null) }}
          student={modalStudent}
          submission={currentModalSubmission}
          experimentId={experimentId}
          experimentTitle={experimentTitle}
          userRole={userRole}
        />
      )}
    </>
  )
}