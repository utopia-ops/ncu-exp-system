'use client'

import { useState, useCallback } from 'react'
import { createClient } from '@/lib/supabase/client'
import type { Submission } from '@/lib/supabase/types'

interface UseSubmissionReturn {
  loading: boolean
  error: string | null
  saveSubmission: (
    experimentId: number,
    studentId: string,
    score: number,
    comment: string
  ) => Promise<boolean>
}

export function useSubmission(): UseSubmissionReturn {
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)

  const saveSubmission = useCallback(
    async (
      experimentId: number,
      studentId: string,
      score: number,
      comment: string
    ): Promise<boolean> => {
      setLoading(true)
      setError(null)

      try {
        const supabase = createClient()

        // 查询是否已有记录
        const { data: existing } = await supabase
          .from('submissions')
          .select('id')
          .eq('experiment_id', experimentId)
          .eq('student_id', studentId)
          .single()

        let result

        if (existing) {
          // 已有记录 → update
          result = await supabase
            .from('submissions')
            .update({
              score,
              comment,
              updated_at: new Date().toISOString(),
            })
            .eq('id', existing.id)
        } else {
          // 无记录 → insert
          result = await supabase
            .from('submissions')
            .insert({
              experiment_id: experimentId,
              student_id: studentId,
              score,
              comment,
              submit_count: 1,
            })
        }

        if (result.error) {
          setError(result.error.message)
          return false
        }

        return true
      } catch (err: any) {
        setError(err.message || '保存失败')
        return false
      } finally {
        setLoading(false)
      }
    },
    []
  )

  return { loading, error, saveSubmission }
}