'use client'

import { useState } from 'react'
import { useRouter } from 'next/navigation'
import Link from 'next/link'
import { createClient } from '@/lib/supabase/client'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import {
  Card,
  CardContent,
  CardDescription,
  CardFooter,
  CardHeader,
  CardTitle,
} from '@/components/ui/card'
import { Loader2 } from 'lucide-react'
import type { UserRole } from '@/lib/supabase/types'

export function RegisterForm() {
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [confirmPassword, setConfirmPassword] = useState('')
  const [role, setRole] = useState<UserRole>('student')
  const [displayName, setDisplayName] = useState('')
  const [studentId, setStudentId] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)
  const router = useRouter()
  const supabase = createClient()

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)

    if (password.length < 8) {
      setError('密码至少需要8位')
      return
    }
    if (password !== confirmPassword) {
      setError('两次输入的密码不一致')
      return
    }
    if (role === 'student' && !studentId.trim()) {
      setError('学生必须填写学号')
      return
    }

    setLoading(true)

    const { error: authError } = await supabase.auth.signUp({
      email,
      password,
      options: {
        data: {
          display_name: displayName.trim(),
          role,
          student_id: role === 'student' ? studentId.trim() : null,
        },
      },
    })

    if (authError) {
      if (authError.message.includes('already registered')) {
        setError('该邮箱已被注册')
      } else {
        setError(authError.message)
      }
      setLoading(false)
      return
    }

    router.push('/login')
    router.refresh()
  }

  return (
    <Card className="w-full max-w-md mx-auto shadow-lg">
      <CardHeader className="text-center">
        <CardTitle className="text-2xl">注册</CardTitle>
        <CardDescription>南昌大学信息化技术理论与实践</CardDescription>
      </CardHeader>
      <CardContent>
        <form onSubmit={handleSubmit} className="space-y-4">
          {/* 角色选择 */}
          <div className="space-y-2">
            <Label>身份</Label>
            <div className="flex gap-4">
              <button
                type="button"
                onClick={() => setRole('student')}
                className={`flex-1 rounded-lg border-2 p-3 text-center transition-all ${
                  role === 'student'
                    ? 'border-amber-700 bg-amber-50 text-amber-800'
                    : 'border-gray-200 bg-white text-gray-500 hover:border-gray-300'
                }`}
              >
                <span className="block text-lg font-medium">学生</span>
                <span className="block text-xs mt-1">需填写学号</span>
              </button>
              <button
                type="button"
                onClick={() => setRole('teacher')}
                className={`flex-1 rounded-lg border-2 p-3 text-center transition-all ${
                  role === 'teacher'
                    ? 'border-amber-700 bg-amber-50 text-amber-800'
                    : 'border-gray-200 bg-white text-gray-500 hover:border-gray-300'
                }`}
              >
                <span className="block text-lg font-medium">教师</span>
                <span className="block text-xs mt-1">管理评分权限</span>
              </button>
            </div>
          </div>

          {/* 姓名 */}
          <div className="space-y-2">
            <Label htmlFor="displayName">姓名</Label>
            <Input
              id="displayName"
              type="text"
              placeholder="请输入真实姓名"
              value={displayName}
              onChange={(e) => setDisplayName(e.target.value)}
              required
              disabled={loading}
            />
          </div>

          {/* 学号（仅学生显示） */}
          {role === 'student' && (
            <div className="space-y-2">
              <Label htmlFor="studentId">学号</Label>
              <Input
                id="studentId"
                type="text"
                placeholder="请输入学号"
                value={studentId}
                onChange={(e) => setStudentId(e.target.value)}
                required
                disabled={loading}
              />
            </div>
          )}

          {/* 邮箱 */}
          <div className="space-y-2">
            <Label htmlFor="reg-email">邮箱</Label>
            <Input
              id="reg-email"
              type="email"
              placeholder="请输入邮箱"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              required
              disabled={loading}
            />
          </div>

          {/* 密码 */}
          <div className="space-y-2">
            <Label htmlFor="reg-password">密码</Label>
            <Input
              id="reg-password"
              type="password"
              placeholder="至少8位"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              required
              minLength={8}
              disabled={loading}
            />
          </div>

          {/* 确认密码 */}
          <div className="space-y-2">
            <Label htmlFor="confirmPassword">确认密码</Label>
            <Input
              id="confirmPassword"
              type="password"
              placeholder="再次输入密码"
              value={confirmPassword}
              onChange={(e) => setConfirmPassword(e.target.value)}
              required
              disabled={loading}
            />
          </div>

          {error && (
            <div className="rounded-md bg-red-50 p-3 text-sm text-red-600 border border-red-200">
              {error}
            </div>
          )}

          <Button type="submit" className="w-full" disabled={loading}>
            {loading && <Loader2 className="mr-2 h-4 w-4 animate-spin" />}
            注册
          </Button>
        </form>
      </CardContent>
      <CardFooter className="justify-center">
        <p className="text-sm text-muted-foreground">
          已有账号？
          <Link href="/login" className="ml-1 text-amber-700 hover:underline font-medium">
            去登录
          </Link>
        </p>
      </CardFooter>
    </Card>
  )
}

