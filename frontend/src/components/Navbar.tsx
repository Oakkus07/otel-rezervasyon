import { Link, useNavigate } from 'react-router-dom'
import { useAuth } from '../auth/AuthContext'

export default function Navbar() {
  const { user, logout } = useAuth()
  const navigate = useNavigate()

  const handleLogout = () => {
    logout()
    navigate('/login')
  }

  return (
    <nav className="bg-slate-800 text-white px-6 py-3 flex items-center justify-between">
      <div className="flex items-center gap-6">
        <Link to="/" className="font-semibold text-lg">
          Otel Rezervasyon
        </Link>
        {user?.rol === 'misafir' && (
          <>
            <Link to="/odalar" className="text-sm hover:text-slate-300">
              Odalar
            </Link>
            <Link to="/rezervasyonlarim" className="text-sm hover:text-slate-300">
              Rezervasyonlarım
            </Link>
          </>
        )}
        {(user?.rol === 'resepsiyon' || user?.rol === 'yonetici') && (
          <Link to="/resepsiyon" className="text-sm hover:text-slate-300">
            Resepsiyon
          </Link>
        )}
        {user?.rol === 'yonetici' && (
          <>
            <Link to="/yonetici" className="text-sm hover:text-slate-300">
              Yönetim
            </Link>
            <Link to="/yonetici/raporlar" className="text-sm hover:text-slate-300">
              Raporlar
            </Link>
            <Link to="/yonetici/loglar" className="text-sm hover:text-slate-300">
              İşlem Logları
            </Link>
          </>
        )}
      </div>
      <div className="flex items-center gap-4 text-sm">
        {user ? (
          <>
            <span className="text-slate-300">
              {user.kullaniciAdi} ({user.rol})
            </span>
            <button
              onClick={handleLogout}
              className="bg-red-600 hover:bg-red-700 px-3 py-1 rounded"
            >
              Çıkış
            </button>
          </>
        ) : (
          <>
            <Link to="/login" className="hover:text-slate-300">
              Giriş
            </Link>
            <Link to="/register" className="bg-blue-600 hover:bg-blue-700 px-3 py-1 rounded">
              Kayıt Ol
            </Link>
          </>
        )}
      </div>
    </nav>
  )
}
