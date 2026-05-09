import type { Student, Submission } from '@/lib/supabase/types'
import { StudentRow } from './StudentRow'

interface StudentListProps {
  students: Student[]
  submissions: Submission[]
  experimentId: number
  userRole: 'teacher' | 'student' | null
}

export function StudentList({ students, submissions, experimentId, userRole }: StudentListProps) {
  // 构建 studentId -> submission 的映射
  const submissionMap = new Map<string, Submission>()
  for (const s of submissions) {
    submissionMap.set(s.student_id, s)
  }

  if (students.length === 0) {
    return (
      <div className="text-center py-12 text-gray-400">
        <p className="text-lg">暂无学生花名册</p>
        <p className="text-sm mt-1">请联系教师导入学生数据</p>
      </div>
    )
  }

  return (
    <div className="bg-white rounded-xl shadow-sm border border-amber-100 overflow-hidden">
      {/* 桌面端表头 */}
      <div className="hidden sm:grid sm:grid-cols-[80px_1fr_80px_80px_100px] gap-2 px-5 py-3 bg-[#f8f4ed] text-sm font-medium text-gray-600 border-b border-amber-100">
        <span>学号</span>
        <span>姓名</span>
        <span className="text-center">提交次数</span>
        <span className="text-center">分数</span>
        <span className="text-center">操作</span>
      </div>

      {/* 学生行 */}
      {students.map((student) => {
        const submission = submissionMap.get(student.student_id)
        return (
          <StudentRow
            key={student.student_id}
            student={student}
            submission={submission ?? null}
            experimentId={experimentId}
            userRole={userRole}
          />
        )
      })}

      {/* 底部统计 */}
      <div className="px-5 py-3 bg-[#f8f4ed] text-sm text-gray-500 border-t border-amber-100">
        共 {students.length} 名学生 · 已评分 {submissions.filter(s => s.score !== null).length} 人
      </div>
    </div>
  )
}