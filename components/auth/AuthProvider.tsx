'use client'

import { useEffect, useState, useCallback, useRef } from 'react'
import { usePathname } from 'next/navigation'
import { createClient } from '@/lib/supabase/client'
import { Header } from '@/components/layout/Header'
import type { UserRole } from '@/lib/supabase/types'

export function AuthProvider({ children }: { children: React.ReactNode }) {
  const [userDisplayName, setUserDisplayName] = useState<string | null>(null)
  const [userRole, setUserRole] = useState<UserRole | null>(null)
  const pathname = usePathname()
  const supabaseRef = useRef<ReturnType<typeof createClient> | null>(null)

  function getSupabase() {
    if (!supabaseRef.current) {
      supabaseRef.current = createClient()
    }
    return supabaseRef.current
  }

  const fetchProfile = useCallback(async (userId: string) => {
    try {
      const { data: profile } = await getSupabase()
        .from('profiles')
        .select('role, display_name')
        .eq('id', userId)
        .single()
      if (profile) {
        setUserRole(profile.role as UserRole ?? null)
        setUserDisplayName(profile.display_name ?? null)
      }
    } catch (e) {
      console.error('[AuthProvider] fetchProfile error:', e)
    }
  }, [])

  useEffect(() => {
    let mounted = true

    async function init() {
      try {
        const { data: { user } } = await getSupabase().auth.getUser()
        if (!mounted) return

        if (user) {
          await fetchProfile(user.id)
        }
      } catch (e) {
        console.error('[AuthProvider] init error:', e)
      }
    }

    init()

    const { data: { subscription } } = getSupabase().auth.onAuthStateChange(
      async (_event, session) => {
        if (!mounted) return
        if (session?.user) {
          await fetchProfile(session.user.id)
        } else {
          setUserRole(null)
          setUserDisplayName(null)
        }
      }
    )

    return () => {
      mounted = false
      subscription.unsubscribe()
    }
  }, [fetchProfile])

  const isAuthPage = pathname.startsWith('/login') || pathname.startsWith('/register')

  // Render content IMMEDIATELY - never block with a loading screen
  // Auth state updates in the background
  return (
    <>
      {!isAuthPage && (
        <Header userDisplayName={userDisplayName} userRole={userRole} />
      )}
      {children}
    </>
  )
}