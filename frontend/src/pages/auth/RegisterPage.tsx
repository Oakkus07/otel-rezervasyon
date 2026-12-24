import { useState, type FormEvent } from 'react'
import { useNavigate } from 'react-router-dom'
import { register } from '../../api/authApi'
import { useAuth } from '../../auth/AuthContext'

export default function RegisterPage() {
  const [form, setForm] = useState({
    kullaniciAdi: '',
    sifre: '',
    ad: '',
    soyad: '',
    kimlikNo: '',
    telefon: '',
    eposta: '',
    dogumTarihi: ''
  })
  const [hata, setHata] = useState('')
  const { setAuth } = useAuth()
  const navigate = useNavigate()

  const handleSubmit = async (e: FormEvent) => {
    e.preventDefault()
    setHata('')
    try {
      const data = await register(form)
      setAuth(data)
      navigate('/odalar')
    } catch {
      setHata('Kayıt sırasında hata oluştu.')
    }
  }

  return (
    <div className="max-w-md mx-auto mt-10 p-6 bg-white border rounded space-y-4">
      <h1 className="text-xl font-bold">Misafir Kaydı</h1>
      {hata && <div className="text-red-600 text-sm">{hata}</div>}
      <form onSubmit={handleSubmit} className="space-y-3">
        <input className="w-full border rounded px-3 py-2" placeholder="Kullanıcı adı" value={form.kullaniciAdi} onChange={(e) => setForm({ ...form, kullaniciAdi: e.target.value })} required />
        <input className="w-full border rounded px-3 py-2" type="password" placeholder="Şifre" value={form.sifre} onChange={(e) => setForm({ ...form, sifre: e.target.value })} required />
        <input className="w-full border rounded px-3 py-2" placeholder="Ad" value={form.ad} onChange={(e) => setForm({ ...form, ad: e.target.value })} required />
        <input className="w-full border rounded px-3 py-2" placeholder="Soyad" value={form.soyad} onChange={(e) => setForm({ ...form, soyad: e.target.value })} required />
        <input className="w-full border rounded px-3 py-2" placeholder="TC / Pasaport No" value={form.kimlikNo} onChange={(e) => setForm({ ...form, kimlikNo: e.target.value })} required />
        <input className="w-full border rounded px-3 py-2" placeholder="Telefon" value={form.telefon} onChange={(e) => setForm({ ...form, telefon: e.target.value })} />
        <input className="w-full border rounded px-3 py-2" type="email" placeholder="E-posta" value={form.eposta} onChange={(e) => setForm({ ...form, eposta: e.target.value })} required />
        <input className="w-full border rounded px-3 py-2" type="date" value={form.dogumTarihi} onChange={(e) => setForm({ ...form, dogumTarihi: e.target.value })} required />
        <button className="w-full bg-slate-800 text-white py-2 rounded">Kayıt Ol</button>
      </form>
    </div>
  )
}
