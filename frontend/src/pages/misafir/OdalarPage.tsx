import { useState, type FormEvent } from 'react'
import { bosOdalarGetir, rezervasyonOlustur } from '../../api/misafirApi'
import type { BosOda } from '../../api/types'
import { useAuth } from '../../auth/AuthContext'

export default function OdalarPage() {
  const { user } = useAuth()
  const [giris, setGiris] = useState('2026-12-26')
  const [cikis, setCikis] = useState('2026-12-29')
  const [kisiSayisi, setKisiSayisi] = useState(2)
  const [odalar, setOdalar] = useState<BosOda[]>([])
  const [mesaj, setMesaj] = useState('')

  const handleAra = async (e: FormEvent) => {
    e.preventDefault()
    setMesaj('')
    try {
      const data = await bosOdalarGetir(giris, cikis)
      setOdalar(data)
    } catch {
      setMesaj('Müsait odalar getirilemedi.')
    }
  }

  const handleRezerveEt = async (odaId: number) => {
    if (!user) {
      setMesaj('Rezervasyon için giriş yapmalısınız.')
      return
    }
    try {
      await rezervasyonOlustur({
        odaId,
        girisTarihi: giris,
        cikisTarihi: cikis,
        kisiSayisi
      })
      setMesaj('Rezervasyon oluşturuldu.')
      setOdalar((prev) => prev.filter((o) => o.oda_id !== odaId))
    } catch {
      setMesaj('Rezervasyon oluşturulamadı (tarih çakışması veya geçersiz bilgi).')
    }
  }

  return (
    <div className="max-w-5xl mx-auto p-6 space-y-6">
      <h1 className="text-2xl font-bold">Müsait Oda Ara</h1>
      <form onSubmit={handleAra} className="flex flex-wrap gap-3 items-end">
        <div>
          <label className="block text-sm mb-1">Giriş</label>
          <input className="border rounded px-3 py-2" type="date" value={giris} onChange={(e) => setGiris(e.target.value)} required />
        </div>
        <div>
          <label className="block text-sm mb-1">Çıkış</label>
          <input className="border rounded px-3 py-2" type="date" value={cikis} onChange={(e) => setCikis(e.target.value)} required />
        </div>
        <div>
          <label className="block text-sm mb-1">Kişi</label>
          <input className="border rounded px-3 py-2 w-20" type="number" min={1} max={6} value={kisiSayisi} onChange={(e) => setKisiSayisi(Number(e.target.value))} required />
        </div>
        <button className="bg-slate-800 text-white px-4 py-2 rounded">Ara</button>
      </form>
      {mesaj && <div className="bg-slate-100 border rounded px-4 py-2 text-sm">{mesaj}</div>}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
        {odalar.map((o) => (
          <div key={o.oda_id} className="bg-white border rounded p-4 space-y-2">
            <div className="font-semibold">Oda {o.oda_no} — {o.tip_adi}</div>
            <div className="text-sm text-slate-600">Kat: {o.kat} · Kapasite: {o.kapasite}</div>
            <div className="text-sm font-medium">{o.baslangic_gecelik_fiyat} TL / gece</div>
            <button onClick={() => handleRezerveEt(o.oda_id)} className="w-full bg-blue-600 text-white py-1.5 rounded text-sm">
              Rezervasyon Yap
            </button>
          </div>
        ))}
      </div>
    </div>
  )
}
