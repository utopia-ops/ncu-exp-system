'use client'

import { useState } from 'react'
import { createClient } from '@/lib/supabase/client'
import { Loader2, RefreshCw } from 'lucide-react'
import { Button } from '@/components/ui/button'

interface ResubmitButtonProps {
  experimentId: number
  studentId: string
  onSuccess?: (newScore: number, newCount: number) => void
}

export function ResubmitButton({ experimentId, studentId, onSuccess }: ResubmitButtonProps) {
  const [loading, setLoading] = useState(false)
  const [message, setMessage] = useState<string | null>(null)

  const handleResubmit = async () => {
    setLoading(true)
    setMessage(null)

    const supabase = createClient()

    const { data, error } = await supabase.rpc('resubmit_experiment', {
      p_experiment_id: experimentId,
      p_student_id: studentId,
    })

    if (error) {
      setMessage('提交失败：' + error.message)
      setLoading(false)
      return
    }

    if (data && data.length > 0) {
      const result = data[0]
      setMessage(`提交成功！新评分：${result.new_score}分（第${result.new_submit_count}次提交）`)
      onSuccess?.(result.new_score, result.new_submit_count)
    }

    setLoading(false)

    // 3秒后清除消息
    setTimeout(() => setMessage(null), 3000)
  }

  return (
    <div className="flex flex-col items-end gap-1">
      <Button
        variant="destructive"
        size="sm"
        onClick={handleResubmit}
        disabled={loading}
        className="text-xs"
      >
        {loading ? (
          <Loader2 className="mr-1 h-3 w-3 animate-spin" />
        ) : (
          <RefreshCw className="mr-1 h-3 w-3" />
        )}
        重新提交
      </Button>
      {message && (
        <span className={`text-[11px] ${message.includes('失败') ? 'text-red-500' : 'text-green-600'}`}>
          {message}
        </span>
      )}
    </div>
  )
}