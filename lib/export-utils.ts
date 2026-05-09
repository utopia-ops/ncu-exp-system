export interface ExportRecord {
  学生姓名: string
  学号: string
  实验名称: string
  分数: number | null
  评语: string | null
  提交次数: number
}

export function downloadJSON(data: ExportRecord[], filename?: string) {
  const dateStr = new Date().toISOString().slice(0, 10).replace(/-/g, '')
  const name = filename ?? `ncu-exp-backup-${dateStr}.json`
  const json = JSON.stringify(data, null, 2)
  const blob = new Blob([json], { type: 'application/json' })
  const url = URL.createObjectURL(blob)
  const a = document.createElement('a')
  a.href = url
  a.download = name
  document.body.appendChild(a)
  a.click()
  document.body.removeChild(a)
  URL.revokeObjectURL(url)
}