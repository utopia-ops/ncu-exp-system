import type { Student, Submission } from '@/lib/supabase/types'

interface StudentRowWithModalProps {
  student: Student
  submission: Submission | null
  experimentId: number
  userRole: 'teacher' | 'student' | null
  onReview: () => void
}

export function StudentRowWithModal({
  student,
  submission,
  userRole,
  onReview,
}: StudentRowWithModalProps) {
  const score = submission?.score ?? null
  const submitCount = submission?.submit_count ?? 0
  const isFail = score !== null && score < 60
  const isPass = score !== null && score >= 60
  const isUnscored = score === null

  return (
    <div
      className={`
        grid grid-cols-1 sm:grid-cols-[80px_1fr_80px_80px_100px] gap-1 sm:gap-2
        px-5 py-3 border-b border-amber-50 last:border-b-0
        hover:bg-amber-50/50 transition-colors
        ${isFail ? 'bg-red-50/60' : ''}
      `}
    >
      <div className="text-sm text-gray-600 font-mono">
        <span className="sm:hidden text-xs text-gray-400 mr-1">学号：</span>
        {student.student_id}
      </div>

      <div className="flex items-center justify-between sm:justify-start">
        <span className="text-sm font-medium text-gray-800">{student.name}</span>
        <div className="sm:hidden flex items-center gap-2">
          <span className="text-xs text-gray-400">{submitCount}次</span>
          {isUnscored && <span className="text-xs text-gray-400">未评分</span>}
          {isPass && <span className="text-xs text-green-600 font-medium">{score}分</span>}
          {isFail && <span className="text-xs text-red-600 font-medium">{score}分</span>}
        </div>
      </div>

      <div className="hidden sm:flex items-center justify-center">
        <span className="text-sm text-gray-600">{submitCount}</span>
      </div>

      <div className="hidden sm:flex items-center justify-center">
        {isUnscored && <span className="text-sm text-gray-400">未评分</span>}
        {isPass && <span className="text-sm font-semibold text-green-700">{score}</span>}
        {isFail && <span className="text-sm font-semibold text-red-600">{score}</span>}
      </div>

      <div className="flex items-center justify-end sm:justify-center gap-2">
        <button
          onClick={onReview}
          className="inline-flex items-center px-3 py-1 text-xs font-medium rounded-md bg-[#5c4033] text-white hover:bg-[#4a3328] transition-colors"
        >
          查阅
        </button>
        {isFail && userRole === 'student' && (
          <button className="inline-flex items-center px-3 py-1 text-xs font-medium rounded-md bg-red-500 text-white hover:bg-red-600 transition-colors">
            重新提交
          </button>
        )}
      </div>
    </div>
  )
}