'use client'

interface CommentInputProps {
  value: string
  onChange: (value: string) => void
  disabled?: boolean
}

export function CommentInput({ value, onChange, disabled }: CommentInputProps) {
  return (
    <div className="space-y-1">
      <label className="block text-sm font-medium text-gray-700">导师评语</label>
      {disabled ? (
        <div className="min-h-[100px] p-3 rounded-lg border border-gray-200 bg-gray-50 text-gray-600 text-sm whitespace-pre-wrap">
          {value || '暂无评语'}
        </div>
      ) : (
        <textarea
          value={value}
          onChange={(e) => onChange(e.target.value)}
          placeholder="请输入评语..."
          rows={4}
          className="w-full min-h-[100px] p-3 rounded-lg border border-gray-300 bg-white text-sm text-gray-800 resize-y focus:outline-none focus:ring-2 focus:ring-[#8b6f47] focus:border-transparent"
        />
      )}
    </div>
  )
}