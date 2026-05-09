import { getExperiments } from '@/lib/data'
import { ExperimentCard } from '@/components/experiment/ExperimentCard'

export const dynamic = 'force-dynamic'

export default async function HomePage() {
  const experiments = await getExperiments()

  return (
    <main className="max-w-5xl mx-auto px-4 py-8">
      <h1 className="text-xl font-bold text-center mb-6 text-[#3C2415]">
        实验列表
      </h1>

      {experiments.length > 0 ? (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {experiments.map((exp) => (
            <ExperimentCard key={exp.id} experiment={exp} />
          ))}
        </div>
      ) : (
        <div className="text-center py-16 text-[#9B8B7A]">
          <p className="text-lg">暂无实验数据</p>
          <p className="text-sm mt-2">请等待管理员添加实验信息</p>
        </div>
      )}
    </main>
  )
}