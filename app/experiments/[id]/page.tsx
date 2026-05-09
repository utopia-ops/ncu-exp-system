import { createClient } from '@/lib/supabase/server'
import { getExperimentById, getStudents, getSubmissionsByExperiment } from '@/lib/data'
import { StudentListWithModal } from './StudentListWithModal'
import { FileText, ArrowLeft } from 'lucide-react'
import Link from 'next/link'

interface ExperimentDetailPageProps {
  params: Promise<{ id: string }>
}

export default async function ExperimentDetailPage({ params }: ExperimentDetailPageProps) {
  const { id } = await params
  const experimentId = parseInt(id, 10)

  let userRole: 'teacher' | 'student' | null = null
  let experiment: Awaited<ReturnType<typeof getExperimentById>> = null
  let students: Awaited<ReturnType<typeof getStudents>> = []
  let submissions: Awaited<ReturnType<typeof getSubmissionsByExperiment>> = []

  try {
    const supabase = await createClient()
    const { data: { user } } = await supabase.auth.getUser()

    if (user) {
      const { data: profile } = await supabase
        .from('profiles')
        .select('role')
        .eq('id', user.id)
        .single()
      userRole = (profile?.role as 'teacher' | 'student') ?? null
    }
  } catch (error) {
    console.error('Auth check failed in experiment page:', error)
  }

  try {
    // Fetch data in parallel instead of sequentially for better performance
    const [exp, stu, sub] = await Promise.all([
      getExperimentById(experimentId),
      getStudents(),
      getSubmissionsByExperiment(experimentId),
    ])
    experiment = exp
    students = stu
    submissions = sub
  } catch (error) {
    console.error('Failed to load experiment data:', error)
  }

  if (!experiment) {
    return (
      <main className="max-w-5xl mx-auto px-4 py-8">
        <div className="text-center py-16">
          <p className="text-lg text-gray-500">实验不存在</p>
          <Link href="/" className="text-sm text-[#C9A96E] mt-4 inline-block">
            <ArrowLeft className="inline w-4 h-4 mr-1" />返回首页
          </Link>
        </div>
      </main>
    )
  }

  const guideUrl = experiment.guide_url
    ? `https://xqjmigasrbcvxhuvktbf.supabase.co/storage/v1/object/public/guides/${experiment.guide_url}`
    : null

  return (
    <main className="max-w-5xl mx-auto px-4 py-8">
      <Link href="/" className="inline-flex items-center gap-1 text-sm text-[#9B8B7A] hover:text-[#5C3D2E] mb-4 transition-colors">
        <ArrowLeft className="w-4 h-4" />返回
      </Link>

      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 mb-6">
        <div>
          <h1 className="text-xl font-bold text-[#3C2415]">
            实验{experiment.chapter}：{experiment.title}
          </h1>
          {experiment.description && (
            <p className="text-sm text-[#9B8B7A] mt-1">{experiment.description}</p>
          )}
        </div>
        {guideUrl && (
          <a
            href={guideUrl}
            target="_blank"
            rel="noopener noreferrer"
            className="inline-flex items-center gap-2 px-4 py-2 text-sm font-medium rounded-xl bg-[#5C3D2E] text-white hover:bg-[#3C2415] transition-colors shrink-0"
          >
            <FileText className="w-4 h-4" />
            查看实验指导书
          </a>
        )}
      </div>

      <StudentListWithModal
        students={students}
        submissions={submissions}
        experimentId={experimentId}
        experimentTitle={experiment.title}
        userRole={userRole}
      />
    </main>
  )
}