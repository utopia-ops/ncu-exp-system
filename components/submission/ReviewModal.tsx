'use client'

import { useState, useEffect } from 'react'
import { useRouter } from 'next/navigation'
import { Button } from '@/components/ui/button'
import {
  Dialog,
  DialogContent,
  DialogHeader,
  DialogTitle,
} from '@/components/ui/dialog'
import { ScoreInput } from './ScoreInput'
import { CommentInput } from './CommentInput'
import { useSubmission } from '@/hooks/useSubmission'
import { FileDownload } from '@/components/file/FileDownload'
import { Loader2, CheckCircle } from 'lucide-react'
import type { Student, Submission } from '@/lib/supabase/types'

interface ReviewModalProps {
  open: boolean
  onOpenChange: (open: boolean) => void
  student: Student
  submission: Submission | null
  experimentId: number
  experimentTitle: string
  userRole: 'teacher' | 'student' | null
}

export function ReviewModal({
  open,
  onOpenChange,
  student,
  submission,
  experimentId,
  experimentTitle,
  userRole,
}: ReviewModalProps) {
  const router = useRouter()
  const { loading, error, saveSubmission } = useSubmission()
  const [score, setScore] = useState<number | null>(null)
  const [comment, setComment] = useState('')
  const [saved, setSaved] = useState(false)

  const isTeacher = userRole === 'teacher'

  useEffect(() => {
    if (open) {
      setScore(submission?.score ?? null)
      setComment(submission?.comment ?? '')
      setSaved(false)
    }
  }, [open, submission])

  const handleSave = async () => {
    if (score === null) return
    const success = await saveSubmission(experimentId, student.student_id, score, comment)
    if (success) {
      setSaved(true)
      setTimeout(() => {
        onOpenChange(false)
        router.refresh()
      }, 1500)
    }
  }

  const experimentChapter = experimentId
  const filePath = `ch${experimentChapter}/${student.student_id}_ch${experimentChapter}.rvt`

  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent className="max-w-lg max-h-[90vh] overflow-y-auto rounded-2xl border-t-2 border-t-[#C9A96E]">
        <DialogHeader>
          <DialogTitle className="text-lg text-[#3C2415]">查阅实验成果</DialogTitle>
        </DialogHeader>

        {/* 学生信息 */}
        <div className="flex items-center gap-3 pb-4 border-b border-[#E8D5C0]">
          <div className="w-10 h-10 rounded-full bg-gradient-to-br from-[#5C3D2E] to-[#8B6F5C] flex items-center justify-center text-white font-bold text-sm shadow-sm">
            {student.name.charAt(0)}
          </div>
          <div>
            <p className="font-semibold text-[#3C2415]">{student.name}</p>
            <p className="text-sm text-[#9B8B7A]">学号：{student.student_id}</p>
          </div>
        </div>

        {/* 实验信息 */}
        <div className="pb-3">
          <p className="text-sm text-[#9B8B7A]">实验：{experimentTitle}</p>
        </div>

        {/* 成果截图占位 */}
        <div className="bg-[#FAF7F2] rounded-xl h-40 flex items-center justify-center text-[#9B8B7A] text-sm border border-dashed border-[#E8D5C0]">
          成果预览（截图占位）
        </div>

        <div className="space-y-4 pt-2">
          <ScoreInput value={score} onChange={setScore} disabled={!isTeacher} />

          <div className="text-sm text-[#9B8B7A]">
            累计提交次数：
            <span className="font-medium text-[#3C2415]">{submission?.submit_count ?? 0}</span>
          </div>

          <CommentInput value={comment} onChange={setComment} disabled={!isTeacher} />

          <FileDownload
            bucket="results"
            path={filePath}
            label={`下载 ${student.student_id}_ch${experimentChapter}.rvt`}
          />
        </div>

        {error && (
          <div className="rounded-xl bg-red-50 p-3 text-sm text-[#C0392B] border border-red-200">
            保存失败：{error}
          </div>
        )}

        {saved && (
          <div className="rounded-xl bg-green-50 p-3 text-sm text-[#2D8B4E] border border-green-200 flex items-center gap-2">
            <CheckCircle className="w-4 h-4" />
            评分评语已保存至服务器
          </div>
        )}

        {isTeacher && (
          <div className="flex justify-end pt-2 border-t border-[#E8D5C0]">
            <Button
              onClick={handleSave}
              disabled={loading || score === null || saved}
              className="gold-gradient text-white border-0 shadow-md hover:shadow-lg hover:opacity-90 rounded-xl px-6"
            >
              {loading && <Loader2 className="mr-2 h-4 w-4 animate-spin" />}
              {saved ? '已保存' : '保存'}
            </Button>
          </div>
        )}
      </DialogContent>
    </Dialog>
  )
}