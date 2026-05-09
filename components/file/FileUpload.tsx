'use client'

import { useState, useRef } from 'react'
import { Upload, Loader2, CheckCircle } from 'lucide-react'
import { Button } from '@/components/ui/button'
import { uploadFile } from '@/lib/storage'

interface FileUploadProps {
  bucket: string
  path: string
  accept?: string
  label?: string
  onSuccess?: (url: string) => void
}

export function FileUpload({
  bucket,
  path,
  accept = '.pdf,.doc,.docx',
  label = '上传文件',
  onSuccess,
}: FileUploadProps) {
  const inputRef = useRef<HTMLInputElement>(null)
  const [uploading, setUploading] = useState(false)
  const [fileName, setFileName] = useState<string | null>(null)
  const [error, setError] = useState<string | null>(null)
  const [done, setDone] = useState(false)

  const handleUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0]
    if (!file) return

    setUploading(true)
    setError(null)
    setDone(false)
    setFileName(file.name)

    const result = await uploadFile(bucket, path, file)

    if (result.error) {
      setError('上传失败：' + result.error)
    } else {
      setDone(true)
      onSuccess?.(result.url)
    }

    setUploading(false)
  }

  return (
    <div className="flex items-center gap-3">
      <input
        ref={inputRef}
        type="file"
        accept={accept}
        onChange={handleUpload}
        className="hidden"
      />

      <Button
        variant="outline"
        size="sm"
        onClick={() => inputRef.current?.click()}
        disabled={uploading}
        className="text-xs"
      >
        {uploading ? (
          <Loader2 className="mr-1.5 h-3.5 w-3.5 animate-spin" />
        ) : done ? (
          <CheckCircle className="mr-1.5 h-3.5 w-3.5 text-green-500" />
        ) : (
          <Upload className="mr-1.5 h-3.5 w-3.5" />
        )}
        {uploading ? '上传中...' : label}
      </Button>

      {fileName && !error && (
        <span className="text-xs text-gray-500 truncate max-w-[200px]">
          {fileName}
        </span>
      )}

      {error && (
        <span className="text-xs text-red-500">{error}</span>
      )}
    </div>
  )
}