'use client'

export default function Error({
  error,
  reset,
}: {
  error: Error & { digest?: string }
  reset: () => void
}) {
  return (
    <div className="min-h-screen flex items-center justify-center">
      <div className="text-center">
        <h2 className="text-lg font-bold text-gray-800 mb-2">出错了</h2>
        <p className="text-sm text-gray-500 mb-4">{error.message || '页面加载失败'}</p>
        <button
          onClick={reset}
          className="px-4 py-2 bg-[#5C3D2E] text-white rounded-lg text-sm hover:bg-[#3C2415] transition-colors"
        >
          重试
        </button>
      </div>
    </div>
  )
}