import Link from 'next/link'
import type { Experiment } from '@/lib/supabase/types'
import { FileText, ArrowRight } from 'lucide-react'

interface ExperimentCardProps {
  experiment: Experiment
}

export function ExperimentCard({ experiment }: ExperimentCardProps) {
  return (
    <Link href={`/experiments/${experiment.id}`} className="block group h-full card-float">
      <div className="bg-white rounded-2xl p-5 shadow-sm border border-[#E8D5C0] h-full flex flex-col animate-fade-in">
        <div className="flex items-start gap-3">
          <span className="inline-flex items-center justify-center w-11 h-11 rounded-full bg-[#5C3D2E] text-white text-sm font-bold shrink-0 shadow-sm">
            {experiment.chapter}
          </span>
          <div className="min-w-0 flex-1">
            <h2 className="font-bold text-[#3C2415] text-base group-hover:text-[#5C3D2E] transition-colors">
              实验{experiment.chapter}：{experiment.title}
            </h2>
            {experiment.description && (
              <p className="text-sm text-[#9B8B7A] mt-1 line-clamp-2 leading-relaxed">
                {experiment.description}
              </p>
            )}
          </div>
        </div>

        <div className="flex items-center gap-2 mt-auto pt-4">
          {experiment.guide_url && (
            <span className="inline-flex items-center gap-1 text-xs text-[#8B6F5C] bg-[#F0EBE3] px-2.5 py-1 rounded-full">
              <FileText className="w-3 h-3" />
              有指导书
            </span>
          )}
          <span className="ml-auto inline-flex items-center gap-1 text-xs text-[#C9A96E] font-medium group-hover:gap-2 transition-all">
            查看详情 <ArrowRight className="w-3 h-3" />
          </span>
        </div>
      </div>
    </Link>
  )
}