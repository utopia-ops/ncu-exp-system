import { createClient } from '@/lib/supabase/server'

export const dynamic = 'force-dynamic'

async function withTimeout<T>(fn: () => PromiseLike<T>, ms: number, label: string): Promise<T> {
  const timeout = new Promise<never>((_, reject) =>
    setTimeout(() => reject(new Error(`${label} timed out after ${ms}ms`)), ms)
  )
  return Promise.race<T>([Promise.resolve(fn()), timeout])
}

export default async function DashboardPage() {
  let studentCount = 0
  let experimentCount = 0
  let totalSubmissions = 0
  let gradedCount = 0

  try {
    const supabase = await createClient()

    const [stuRes, expRes, totalRes, gradedRes] = await Promise.all([
      withTimeout(
        () => supabase.from('students').select('*', { count: 'exact', head: true }),
        8000,
        'students count'
      ),
      withTimeout(
        () => supabase.from('experiments').select('*', { count: 'exact', head: true }),
        8000,
        'experiments count'
      ),
      withTimeout(
        () => supabase.from('submissions').select('*', { count: 'exact', head: true }),
        8000,
        'submissions count'
      ),
      withTimeout(
        () => supabase.from('submissions').select('*', { count: 'exact', head: true }).not('score', 'is', null),
        8000,
        'graded count'
      ),
    ])

    studentCount = stuRes.count ?? 0
    experimentCount = expRes.count ?? 0
    totalSubmissions = totalRes.count ?? 0
    gradedCount = gradedRes.count ?? 0
  } catch (error) {
    console.error('Dashboard data fetch failed:', error)
  }

  const total = experimentCount * studentCount

  return (
    <main className="max-w-4xl mx-auto px-4 py-8">
      <h1 className="text-2xl font-bold text-[#5c4033] mb-6">统计</h1>

      <div className="grid grid-cols-2 lg:grid-cols-4 gap-4 mb-8">
        <div className="bg-white rounded-xl p-5 shadow-sm border border-amber-100 text-center">
          <p className="text-3xl font-bold text-[#5c4033]">{studentCount}</p>
          <p className="text-sm text-gray-500 mt-1">学生数量</p>
        </div>
        <div className="bg-white rounded-xl p-5 shadow-sm border border-amber-100 text-center">
          <p className="text-3xl font-bold text-[#5c4033]">{experimentCount}</p>
          <p className="text-sm text-gray-500 mt-1">实验数量</p>
        </div>
        <div className="bg-white rounded-xl p-5 shadow-sm border border-amber-100 text-center">
          <p className="text-3xl font-bold text-green-700">{gradedCount}</p>
          <p className="text-sm text-gray-500 mt-1">已批改</p>
        </div>
        <div className="bg-white rounded-xl p-5 shadow-sm border border-amber-100 text-center">
          <p className="text-3xl font-bold text-amber-600">{total - gradedCount}</p>
          <p className="text-sm text-gray-500 mt-1">未批改</p>
        </div>
      </div>

      <div className="bg-white rounded-xl p-5 shadow-sm border border-amber-100">
        <p className="text-sm text-gray-500">
          共 {studentCount} 名学生，{experimentCount} 个实验，应提交 {total} 份成果报告。
          已批改 {gradedCount} 份，{total > 0 ? Math.round((gradedCount / total) * 100) : 0}% 完成率，未批改 {total - gradedCount} 份。
        </p>
      </div>
    </main>
  )
}
