'use client'

import { useEffect, useRef, useState, useCallback } from 'react'
import { createClient } from '@/lib/supabase/client'
import type { RealtimeChannel } from '@supabase/supabase-js'

interface RealtimeUpdate {
  studentId: string
  score: number | null
  comment: string
  submitCount: number
  updatedBy?: string
}

interface UseRealtimeSubmissionsProps {
  experimentId: number
  onInsert?: (update: RealtimeUpdate) => void
  onUpdate?: (update: RealtimeUpdate) => void
}

export function useRealtimeSubmissions({
  experimentId,
  onInsert,
  onUpdate,
}: UseRealtimeSubmissionsProps) {
  const channelRef = useRef<RealtimeChannel | null>(null)
  const [lastUpdate, setLastUpdate] = useState<string | null>(null)
  const lastUpdateTimerRef = useRef<ReturnType<typeof setTimeout> | null>(null)

  useEffect(() => {
    const supabase = createClient()

    const channel = supabase
      .channel(`submissions:exp-${experimentId}`)
      .on(
        'postgres_changes',
        {
          event: 'INSERT',
          schema: 'public',
          table: 'submissions',
          filter: `experiment_id=eq.${experimentId}`,
        },
        (payload) => {
          const newData = payload.new as any
          const update: RealtimeUpdate = {
            studentId: newData.student_id,
            score: newData.score,
            comment: newData.comment,
            submitCount: newData.submit_count,
          }
          onInsert?.(update)
          showLastUpdate()
        }
      )
      .on(
        'postgres_changes',
        {
          event: 'UPDATE',
          schema: 'public',
          table: 'submissions',
          filter: `experiment_id=eq.${experimentId}`,
        },
        (payload) => {
          const newData = payload.new as any
          const update: RealtimeUpdate = {
            studentId: newData.student_id,
            score: newData.score,
            comment: newData.comment,
            submitCount: newData.submit_count,
          }
          onUpdate?.(update)
          showLastUpdate()
        }
      )
      .subscribe()

    channelRef.current = channel

    return () => {
      if (channelRef.current) {
        supabase.removeChannel(channelRef.current)
        channelRef.current = null
      }
      if (lastUpdateTimerRef.current) {
        clearTimeout(lastUpdateTimerRef.current)
      }
    }
  }, [experimentId, onInsert, onUpdate])

  const showLastUpdate = useCallback(() => {
    setLastUpdate('刚刚更新')
    if (lastUpdateTimerRef.current) {
      clearTimeout(lastUpdateTimerRef.current)
    }
    lastUpdateTimerRef.current = setTimeout(() => {
      setLastUpdate(null)
    }, 2000)
  }, [])

  return { lastUpdate }
}