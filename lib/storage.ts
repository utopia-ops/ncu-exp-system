import { createClient } from '@/lib/supabase/client'

/**
 * 上传文件到 Supabase Storage
 */
export async function uploadFile(
  bucket: string,
  path: string,
  file: File,
  onProgress?: (percent: number) => void
): Promise<{ url: string; error: string | null }> {
  const supabase = createClient()

  const { data, error } = await supabase.storage
    .from(bucket)
    .upload(path, file, {
      cacheControl: '3600',
      upsert: true,
    })

  if (error) {
    return { url: '', error: error.message }
  }

  // 获取公开 URL
  const { data: urlData } = supabase.storage
    .from(bucket)
    .getPublicUrl(path)

  return { url: urlData.publicUrl, error: null }
}

/**
 * 获取文件的公开下载 URL
 */
export function getPublicUrl(bucket: string, path: string): string {
  const supabase = createClient()
  const { data } = supabase.storage
    .from(bucket)
    .getPublicUrl(path)
  return data.publicUrl
}

/**
 * 获取学生的成果文件 Storage 路径
 * 规则：submissions/成果X/姓名学号成果X.rvt
 */
export function getStudentFilePath(
  experimentChapter: number,
  studentName: string,
  studentId: string
): string {
  return `experiments/ch${experimentChapter}/${studentName}${studentId}ch${experimentChapter}.rvt`
}

/**
 * 列出 bucket 中某路径下的所有文件
 */
export async function listFiles(bucket: string, path: string): Promise<string[]> {
  const supabase = createClient()
  const { data, error } = await supabase.storage
    .from(bucket)
    .list(path)

  if (error || !data) return []

  return data.map((f) => `${path}/${f.name}`)
}