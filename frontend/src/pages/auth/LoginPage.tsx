import { useState, type FormEvent } from 'react'
import { useNavigate } from 'react-router-dom'
import { login } from '../../api/authApi'
import { useAuth } from '../../auth/AuthContext'

export default function LoginPage() {
  const [kullaniciAdi, setKullaniciAdi] = useState('')
  const [sifre, setSifre] = useState('')
  const [hata, setHata] = useState('')
  const { setAuth } = useAuth()
  const navigate = useNavigate()

  const handleSubmit = async (e: FormEvent) => {
    e.preventDefault()
    setHata('')
    try {
      const data = await login({ kullaniciAdi, sifre })
      setAuth(data)
      if (data.rol === 'yonetici') navigate('/yonetici')
      else if (data.rol === 'resepsiyon') navigate('/resepsiyon')
      else navigate('/odalar')
    } catch {
      setHata('Kullanıcı adı veya şifre hatalı.')
    }
  }

  return (
    <div className="max-w-md mx-auto mt-12 p-6 bg-white border rounded space-y-4">
      <h1 className="text-xl font-bold">Giriş Yap</h1>
      {hata && <div className="text-red-600 text-sm">{hata}</div>}
      <form onSubmit={handleSubmit} className="space-y-3">
        <input
          className="w-full border rounded px-3 py-2"
          placeholder="Kullanıcı adı"
          value={kullaniciAdi}
          onChange={(e) => setKullaniciAdi(e.target.value)}
          required
        />
        <input
          className="w-full border rounded px-3 py-2"
          type="password"
          placeholder="Şifre"
          value={sifre}
          onChange={(e) => setSifre(e.target.value)}
          required
        />
        <button className="w-full bg-slate-800 text-white py-2 rounded">
          Giriş Yap
        </button>
      </form>
    </div>
  )
}
