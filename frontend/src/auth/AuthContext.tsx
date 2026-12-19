import { createContext, useContext, useState, type ReactNode } from 'react'
import type { AuthResponse } from '../api/types'

interface AuthContextValue {
  user: AuthResponse | null
  setAuth: (data: AuthResponse) => void
  logout: () => void
}

const AuthContext = createContext<AuthContextValue | null>(null)

function readStoredUser(): AuthResponse | null {
  const raw = localStorage.getItem('otel_user')
  if (!raw) return null
  try {
    return JSON.parse(raw) as AuthResponse
  } catch {
    return null
  }
}

export function AuthProvider({ children }: { children: ReactNode }) {
  const [user, setUser] = useState<AuthResponse | null>(readStoredUser)

  const setAuth = (data: AuthResponse) => {
    localStorage.setItem('otel_token', data.token)
    localStorage.setItem('otel_user', JSON.stringify(data))
    setUser(data)
  }

  const logout = () => {
    localStorage.removeItem('otel_token')
    localStorage.removeItem('otel_user')
    setUser(null)
  }

  return (
    <AuthContext.Provider value={{ user, setAuth, logout }}>
      {children}
    </AuthContext.Provider>
  )
}

export function useAuth() {
  const ctx = useContext(AuthContext)
  if (!ctx) {
    throw new Error('AuthProvider disinda kullanilamaz')
  }
  return ctx
}
