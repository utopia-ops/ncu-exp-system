'use client'

import { Download } from 'lucide-react'
import { getPublicUrl } from '@/lib/storage'

interface FileDownloadProps {
  bucket: string
  path: string
  label?: string
  className?: string
}

export function FileDownload({
  bucket,
  path,
  label = '下载文件',
  className = '',
}: FileDownloadProps) {
  if (!path) return null

  const url = getPublicUrl(bucket, path)

  return (
    <a
      href={url}
      download
      target="_blank"
      rel="noopener noreferrer"
      className={`inline-flex items-center gap-2 px-4 py-2 text-sm font-medium rounded-lg border border-gray-300 text-gray-700 hover:bg-gray-50 transition-colors ${className}`}
    >
      <Download className="w-4 h-4" />
      {label}
    </a>
  )
}