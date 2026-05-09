import { createClient } from '@/lib/supabase/server'
import type { Experiment, Student, Submission } from '@/lib/supabase/types'

// Simple timeout wrapper - pass a thunk so we don't evaluate the query before racing
async function withTimeout<T>(fn: () => PromiseLike<T>, ms: number, label: string): Promise<T> {
  const timeout = new Promise<never>((_, reject) =>
    setTimeout(() => reject(new Error(`${label} timed out after ${ms}ms`)), ms)
  )
  return Promise.race<T>([Promise.resolve(fn()), timeout])
}

// 获取全部实验（可选登录）
export async function getExperiments(): Promise<Experiment[]> {
  const supabase = await createClient()
  const result = await withTimeout(
    () => supabase.from('experiments').select('*').order('chapter', { ascending: true }),
    8000,
    'getExperiments'
  ) as { data: Experiment[] | null }
  return result.data ?? []
}

// 获取单个实验
export async function getExperimentById(id: number): Promise<Experiment | null> {
  const supabase = await createClient()
  const result = await withTimeout(
    () => supabase.from('experiments').select('*').eq('id', id).single(),
    8000,
    'getExperimentById'
  ) as { data: Experiment | null }
  return result.data ?? null
}

// 获取全部学生（可选登录）
export async function getStudents(): Promise<Student[]> {
  const supabase = await createClient()
  const result = await withTimeout(
    () => supabase.from('students').select('*').order('sort_order', { ascending: true }),
    8000,
    'getStudents'
  ) as { data: Student[] | null }
  return result.data ?? []
}

// 获取某实验的全部提交记录
export async function getSubmissionsByExperiment(experimentId: number): Promise<Submission[]> {
  const supabase = await createClient()
  const result = await withTimeout(
    () => supabase.from('submissions').select('*').eq('experiment_id', experimentId),
    8000,
    'getSubmissionsByExperiment'
  ) as { data: Submission[] | null }
  return result.data ?? []
}

// 获取某实验的某学生的提交记录
export async function getSubmission(experimentId: number, studentId: string): Promise<Submission | null> {
  const supabase = await createClient()
  const result = await withTimeout(
    () => supabase.from('submissions').select('*').eq('experiment_id', experimentId).eq('student_id', studentId).single(),
    8000,
    'getSubmission'
  ) as { data: Submission | null }
  return result.data ?? null
}