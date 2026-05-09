'use client'

import { useEffect, useState } from 'react'
import { createClient } from '@/lib/supabase/client'
import type { UserRole } from '@/lib/supabase/types'

interface RoleState {
  role: UserRole | null
  displayName: string | null
  loading: boolean
}

export function useRole() {
  const [state, setState] = useState<RoleState>({
    role: null,
    displayName: null,
    loading: true,
  })

  useEffect(() => {
    let cancelled = false
    const supabase = createClient()

    const fetchRole = async () => {
      try {
        const { data: { user } } = await supabase.auth.getUser()
        if (cancelled) return

        if (!user) {
          setState({ role: null, displayName: null, loading: false })
          return
        }

        const { data: profile, error } = await supabase
          .from('profiles')
          .select('role, display_name')
          .eq('id', user.id)
          .single()

        if (cancelled) return

        if (error) {
          console.error('useRole: 获取角色失败', error.message)
          setState({ role: null, displayName: null, loading: false })
          return
        }

        setState({
          role: (profile?.role as UserRole) ?? null,
          displayName: profile?.display_name ?? null,
          loading: false,
        })
      } catch (err: any) {
        if (cancelled) return
        console.error('useRole: 异常', err?.message ?? err)
        setState({ role: null, displayName: null, loading: false })
      }
    }

    fetchRole()

    const { data: { subscription } } = supabase.auth.onAuthStateChange(
      async (event) => {
        if (event === 'SIGNED_IN' || event === 'SIGNED_OUT' || event === 'TOKEN_REFRESHED') {
          fetchRole()
        }
      }
    )

    return () => {
      cancelled = true
      subscription.unsubscribe()
    }
  }, [])

  return state
}