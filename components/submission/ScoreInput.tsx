'use client'

import { Input } from '@/components/ui/input'

interface ScoreInputProps {
  value: number | null
  onChange: (value: number) => void
  disabled?: boolean
}

export function ScoreInput({ value, onChange, disabled }: ScoreInputProps) {
  return (
    <div className="space-y-1">
      <label className="block text-sm font-medium text-gray-700">当前评分</label>
      <div className="flex items-center gap-3">
        <Input
          type="number"
          min={0}
          max={100}
          value={value ?? ''}
          onChange={(e) => {
            const val = parseInt(e.target.value, 10)
            if (!isNaN(val) && val >= 0 && val <= 100) {
              onChange(val)
            }
          }}
          disabled={disabled}
          placeholder={disabled ? '未评分' : '输入 0-100'}
          className={`w-32 ${
            disabled ? 'bg-gray-50 cursor-not-allowed' : ''
          }`}
        />
        {value !== null && (
          <span
            className={`text-lg font-bold ${
              value >= 60 ? 'text-green-600' : 'text-red-600'
            }`}
          >
            {value >= 60 ? '合格' : '不及格'}
          </span>
        )}
      </div>
    </div>
  )
}