export type UserRole = 'teacher' | 'student'

export interface Profile {
  id: string
  display_name: string | null
  role: UserRole
  student_id: string | null
  created_at: string
  updated_at: string
}

export interface Experiment {
  id: number
  chapter: number
  title: string
  description: string | null
  guide_url: string | null
  created_at: string
  updated_at: string
}

export interface Student {
  id: number
  student_id: string
  name: string
  class_name: string
  sort_order: number
  created_at: string
  updated_at: string
}

export interface Submission {
  id: number
  experiment_id: number
  student_id: string
  score: number | null
  comment: string
  submit_count: number
  file_url: string | null
  created_at: string
  updated_at: string
}