import { BrowserRouter, Navigate, Route, Routes } from 'react-router-dom'
import { AuthProvider } from './auth/AuthContext'
import Navbar from './components/Navbar'
import ProtectedRoute from './components/ProtectedRoute'
import LoginPage from './pages/auth/LoginPage'
import RegisterPage from './pages/auth/RegisterPage'
import OdalarPage from './pages/misafir/OdalarPage'
import RezervasyonlarimPage from './pages/misafir/RezervasyonlarimPage'
import ResepsiyonPage from './pages/resepsiyon/ResepsiyonPage'
import YonetimPage from './pages/yonetici/YonetimPage'
import RaporlarPage from './pages/yonetici/RaporlarPage'
import IslemLogPage from './pages/yonetici/IslemLogPage'

export default function App() {
  return (
    <AuthProvider>
      <BrowserRouter>
        <div className="min-h-screen bg-slate-50 text-slate-900">
          <Navbar />
          <Routes>
            <Route path="/" element={<OdalarPage />} />
            <Route path="/login" element={<LoginPage />} />
            <Route path="/register" element={<RegisterPage />} />
            <Route path="/odalar" element={<OdalarPage />} />
            <Route
              path="/rezervasyonlarim"
              element={
                <ProtectedRoute roles={['misafir']}>
                  <RezervasyonlarimPage />
                </ProtectedRoute>
              }
            />
            <Route
              path="/resepsiyon"
              element={
                <ProtectedRoute roles={['resepsiyon', 'yonetici']}>
                  <ResepsiyonPage />
                </ProtectedRoute>
              }
            />
            <Route
              path="/yonetici"
              element={
                <ProtectedRoute roles={['yonetici']}>
                  <YonetimPage />
                </ProtectedRoute>
              }
            />
            <Route
              path="/yonetici/raporlar"
              element={
                <ProtectedRoute roles={['yonetici']}>
                  <RaporlarPage />
                </ProtectedRoute>
              }
            />
            <Route
              path="/yonetici/loglar"
              element={
                <ProtectedRoute roles={['yonetici']}>
                  <IslemLogPage />
                </ProtectedRoute>
              }
            />
            <Route path="*" element={<Navigate to="/" replace />} />
          </Routes>
        </div>
      </BrowserRouter>
    </AuthProvider>
  )
}
