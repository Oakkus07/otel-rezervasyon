import { useState, type FormEvent } from 'react'
import { aylikRaporGetir } from '../../api/yoneticiApi'
import type { AylikRapor } from '../../api/types'

export default function RaporlarPage() {
  const [yil, setYil] = useState(2026)
  const [ay, setAy] = useState(12)
  const [rapor, setRapor] = useState<AylikRapor | null>(null)
  const [hata, setHata] = useState('')

  const handleSubmit = async (e: FormEvent) => {
    e.preventDefault()
    setHata('')
    try {
      const data = await aylikRaporGetir(yil, ay)
      setRapor(data)
    } catch {
      setHata('Rapor alınamadı.')
    }
  }

  return (
    <div className="max-w-4xl mx-auto p-6 space-y-6">
      <h1 className="text-2xl font-bold">Aylık Doluluk ve Gelir Raporu</h1>
      <form onSubmit={handleSubmit} className="flex gap-3 items-end">
        <div>
          <label className="block text-sm mb-1">Yıl</label>
          <input className="border rounded px-3 py-2 w-28" type="number" value={yil} onChange={(e) => setYil(Number(e.target.value))} required />
        </div>
        <div>
          <label className="block text-sm mb-1">Ay</label>
          <input className="border rounded px-3 py-2 w-24" type="number" min={1} max={12} value={ay} onChange={(e) => setAy(Number(e.target.value))} required />
        </div>
        <button className="bg-slate-800 text-white px-4 py-2 rounded">Raporu Getir</button>
      </form>
      {hata && <div className="text-red-600 text-sm">{hata}</div>}
      {rapor && (
        <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
          <div className="bg-white border rounded p-4">
            <div className="text-xs text-slate-500">Aktif Oda</div>
            <div className="text-xl font-semibold">{rapor.aktif_oda_sayisi}</div>
          </div>
          <div className="bg-white border rounded p-4">
            <div className="text-xs text-slate-500">Rezervasyon</div>
            <div className="text-xl font-semibold">{rapor.rezervasyon_sayisi}</div>
          </div>
          <div className="bg-white border rounded p-4">
            <div className="text-xs text-slate-500">Doluluk Oranı</div>
            <div className="text-xl font-semibold">%{rapor.doluluk_orani_yuzde}</div>
          </div>
          <div className="bg-white border rounded p-4">
            <div className="text-xs text-slate-500">Toplam Gelir</div>
            <div className="text-xl font-semibold">{rapor.toplam_gelir} TL</div>
          </div>
        </div>
      )}
    </div>
  )
}
