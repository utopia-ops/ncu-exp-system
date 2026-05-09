'use client'

import { useState } from 'react'
import Link from 'next/link'
import { useRouter, usePathname } from 'next/navigation'
import { LogOut, BookOpen, LayoutDashboard, Info, BookDown, FileText, Download } from 'lucide-react'
import { createClient } from '@/lib/supabase/client'
import { downloadJSON, type ExportRecord } from '@/lib/export-utils'
import { Button } from '@/components/ui/button'
import {
  Dialog,
  DialogContent,
  DialogHeader,
  DialogTitle,
  DialogTrigger,
} from '@/components/ui/dialog'

const SUPABASE_URL = 'https://xqjmigasrbcvxhuvktbf.supabase.co'
const ANON_KEY = 'sb_publishable_kpoOijFeB-3PLVlnhzORmA_D3P-zh-F'

interface HeaderProps {
  userDisplayName: string | null
  userRole: 'teacher' | 'student' | null
}

export function Header({ userDisplayName, userRole }: HeaderProps) {
  const router = useRouter()
  const pathname = usePathname()
  const supabase = createClient()
  const [exporting, setExporting] = useState(false)
  const [exportMsg, setExportMsg] = useState('')

  const handleLogout = async () => {
    await supabase.auth.signOut()
    router.push('/login')
    router.refresh()
  }

  const handleExport = async () => {
    setExporting(true)
    setExportMsg('')
    try {
      const r = await fetch(
        `${SUPABASE_URL}/rest/v1/submissions?select=score,comment,submit_count,experiment_id,student_id,experiments!inner(chapter,title),students!inner(name,student_id)&order=experiment_id.asc`,
        { headers: { apikey: ANON_KEY, Authorization: `Bearer ${ANON_KEY}` } }
      )
      const data = await r.json()
      const records: ExportRecord[] = (data ?? []).map((s: any) => ({
        学生姓名: s.students?.name ?? '',
        学号: s.student_id,
        实验名称: `实验${s.experiments?.chapter ?? '?'}: ${s.experiments?.title ?? ''}`,
        分数: s.score,
        评语: s.comment,
        提交次数: s.submit_count ?? 0,
      }))
      downloadJSON(records)
      setExportMsg(`已导出 ${records.length} 条记录`)
      setTimeout(() => setExportMsg(''), 3000)
    } catch (e: any) {
      setExportMsg('导出失败：' + (e?.message ?? e))
    }
    setExporting(false)
  }

  const navLinks = [
    { href: '/', label: '实验列表', icon: BookOpen },
    ...(userRole === 'teacher'
      ? [{ href: '/dashboard', label: '总览', icon: LayoutDashboard }]
      : []),
  ]

  return (
    <header className="relative">
      {/* 顶部标题区：渐变背景 */}
      <div className="bg-gradient-to-b from-[#5C3D2E] via-[#6B4A3A] to-[#5C3D2E]">
        {/* 第一行 */}
        <div className="text-center pt-6 pb-2">
          <p className="text-[10px] tracking-[0.2em] text-[#C9A96E]/70 uppercase">Nanchang University</p>
          <h1 className="text-[2.2rem] font-bold text-white tracking-[0.08em] mt-1" style={{ fontFamily: 'Times New Roman, serif', textShadow: '0 2px 8px rgba(0,0,0,0.3)' }}>
            南昌大学
          </h1>
        </div>

        {/* 金色分隔线 */}
        <div className="flex items-center justify-center gap-4 pb-2">
          <div className="h-px w-12 bg-gradient-to-r from-transparent to-[#C9A96E]/40" />
          {/* 第二行：金色标签 */}
          <span className="inline-flex items-center px-5 py-1.5 rounded-full border border-[#C9A96E]/30 bg-[#C9A96E]/10 text-[#E8D5C0] text-sm tracking-wide">
            信息化技术理论与实践
          </span>
          <div className="h-px w-12 bg-gradient-to-l from-transparent to-[#C9A96E]/40" />
        </div>

        {/* 金色分隔线 */}
        <div className="flex justify-center pb-4">
          <div className="h-px w-32 bg-gradient-to-r from-transparent via-[#C9A96E]/30 to-transparent" />
        </div>

        {/* 第三行 */}
        <div className="text-center pb-6">
          <h3 className="text-[0.95rem] font-light tracking-[0.15em] text-[#D4C5A9]">
            学生实验成果与评价系统
          </h3>
        </div>
      </div>

      {/* 导航栏：毛玻璃 */}
      <nav className="glass flex items-center justify-between px-4 md:px-8 py-2.5 border-b border-white/10">
        {/* 左侧：功能导航 */}
        <div className="flex items-center gap-1">
          {navLinks.map((link) => {
            const isActive = pathname === link.href
            return (
              <Link key={link.href} href={link.href}>
                <Button
                  variant="ghost"
                  size="sm"
                  className={`relative text-white/80 hover:text-white hover:bg-white/10 transition-all ${
                    isActive ? 'text-white after:absolute after:bottom-0 after:left-1/2 after:-translate-x-1/2 after:w-6 after:h-0.5 after:bg-[#C9A96E] after:rounded-full' : ''
                  }`}
                >
                  <link.icon className="mr-1.5 h-4 w-4" />
                  <span className="hidden sm:inline">{link.label}</span>
                </Button>
              </Link>
            )
          })}

          {/* 教师专属：导出成绩 - 金色渐变 */}
          {userRole === 'teacher' && (
            <Button
              size="sm"
              onClick={handleExport}
              disabled={exporting}
              className="gold-gradient text-white text-xs shadow-md hover:shadow-lg hover:opacity-90 transition-all ml-1 rounded-full px-4"
            >
              <Download className="mr-1.5 h-3.5 w-3.5" />
              <span className="hidden sm:inline">{exporting ? '导出中...' : '导出成绩'}</span>
            </Button>
          )}
        </div>

        {/* 右侧 */}
        <div className="flex items-center gap-1">
          {exportMsg && (
            <span className="text-xs text-[#C9A96E] hidden sm:inline mr-1">{exportMsg}</span>
          )}

          {/* 胶囊按钮组 */}
          <div className="flex items-center gap-1 mr-2">
            <Dialog>
              <DialogTrigger asChild>
                <Button variant="ghost" size="sm" className="rounded-full text-white/70 hover:text-white hover:bg-white/10 transition-all text-xs h-7 px-3">
                  <Info className="h-3.5 w-3.5 sm:mr-1" />
                  <span className="hidden sm:inline">简介</span>
                </Button>
              </DialogTrigger>
              <DialogContent className="rounded-2xl border-t-2 border-t-[#C9A96E]">
                <DialogHeader>
                  <DialogTitle className="text-[#3C2415]">系统简介</DialogTitle>
                </DialogHeader>
                <p className="text-[#5C4A3A] leading-relaxed">
                  本系统由南昌大学工程建设学院 VDC-BIM 工作室开发，用于信息化技术理论与实践课程的学生实验成果提交与评价管理。
                </p>
              </DialogContent>
            </Dialog>

            <Dialog>
              <DialogTrigger asChild>
                <Button variant="ghost" size="sm" className="rounded-full text-white/70 hover:text-white hover:bg-white/10 transition-all text-xs h-7 px-3">
                  <BookDown className="h-3.5 w-3.5 sm:mr-1" />
                  <span className="hidden sm:inline">大纲</span>
                </Button>
              </DialogTrigger>
              <DialogContent className="rounded-2xl border-t-2 border-t-[#C9A96E]">
                <DialogHeader>
                  <DialogTitle className="text-[#3C2415]">课程大纲</DialogTitle>
                </DialogHeader>
                <p className="text-[#9B8B7A] text-center py-4">课程大纲暂未上传，敬请期待</p>
              </DialogContent>
            </Dialog>

            <a
              href={`${SUPABASE_URL}/storage/v1/object/public/guides/zong-guide.pdf`}
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex"
            >
              <Button variant="ghost" size="sm" className="rounded-full text-white/70 hover:text-white hover:bg-white/10 transition-all text-xs h-7 px-3">
                <FileText className="h-3.5 w-3.5 sm:mr-1" />
                <span className="hidden sm:inline">总指导书</span>
              </Button>
            </a>
          </div>

          {/* 用户信息 */}
          {userDisplayName && (
            <div className="flex items-center gap-2 ml-1 pl-2 border-l border-white/15">
              <span className="text-xs hidden md:inline text-white/80">
                {userDisplayName}
                <span className="ml-1.5 text-[10px] px-1.5 py-0.5 rounded-full bg-[#C9A96E]/20 text-[#C9A96E]">
                  {userRole === 'teacher' ? '教师' : '学生'}
                </span>
              </span>
              <Button
                variant="ghost"
                size="sm"
                onClick={handleLogout}
                className="text-white/60 hover:text-white hover:bg-white/10 rounded-full text-xs h-7"
              >
                <LogOut className="h-3.5 w-3.5 sm:mr-1" />
                <span className="hidden sm:inline">登出</span>
              </Button>
            </div>
          )}
        </div>
      </nav>

      {/* 底部说明 */}
      <div className="text-center py-1 bg-[#3C2415] text-[10px] text-[#C9A96E]/40 tracking-wide">
        本系统由南昌大学工程建设学院 VDC-BIM 工作室开发
      </div>
    </header>
  )
}