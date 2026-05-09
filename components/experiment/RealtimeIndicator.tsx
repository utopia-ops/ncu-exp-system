'use client'

import { Wifi, WifiOff } from 'lucide-react'

interface RealtimeIndicatorProps {
  connected: boolean
  lastUpdate?: string | null
}

export function RealtimeIndicator({ connected, lastUpdate }: RealtimeIndicatorProps) {
  return (
    <div className="flex items-center gap-2 text-xs text-gray-400">
      {connected ? (
        <>
          <Wifi className="w-3.5 h-3.5 text-green-500" />
          <span className="text-green-600">实时同步已连接</span>
        </>
      ) : (
        <>
          <WifiOff className="w-3.5 h-3.5 text-gray-400" />
          <span>离线模式</span>
        </>
      )}
      {lastUpdate && (
        <span className="inline-flex items-center px-2 py-0.5 rounded-full bg-green-50 text-green-600 border border-green-200 animate-pulse">
          {lastUpdate}
        </span>
      )}
    </div>
  )
}