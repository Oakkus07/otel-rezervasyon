import { useEffect, useState } from 'react'
import { benimRezervasyonlarim, rezervasyonIptal } from '../../api/misafirApi'
import type { RezervasyonDetay } from '../../api/types'

export default function RezervasyonlarimPage() {
  const [liste, setListe] = useState<RezervasyonDetay[]>([])
  const [mesaj, setMesaj] = useState('')

  const yukle = async () => {
    const data = await benimRezervasyonlarim()
    setListe(data)
  }

  useEffect(() => {
    yukle()
  }, [])

  const handleIptal = async (id: number) => {
    try {
      await rezervasyonIptal(id)
      setMesaj('Rezervasyon iptal edildi.')
      await yukle()
    } catch {
      setMesaj('İptal işlemi başarısız.')
    }
  }

  return (
    <div className="max-w-5xl mx-auto p-6 space-y-4">
      <h1 className="text-2xl font-bold">Rezervasyonlarım</h1>
      {mesaj && <div className="bg-slate-100 border rounded px-4 py-2 text-sm">{mesaj}</div>}
      <div className="overflow-x-auto bg-white border rounded">
        <table className="w-full text-sm">
          <thead className="bg-slate-50">
            <tr>
              <th className="p-2 text-left">ID</th>
              <th className="p-2 text-left">Oda</th>
              <th className="p-2 text-left">Tarih</th>
              <th className="p-2 text-left">Gece</th>
              <th className="p-2 text-left">Durum</th>
              <th className="p-2 text-right">İşlem</th>
            </tr>
          </thead>
          <tbody>
            {liste.map((r) => (
              <tr key={r.rezervasyon_id} className="border-t">
                <td className="p-2">{r.rezervasyon_id}</td>
                <td className="p-2">{r.oda_no} ({r.tip_adi})</td>
                <td className="p-2">{r.giris_tarihi} → {r.cikis_tarihi}</td>
                <td className="p-2">{r.gece_sayisi}</td>
                <td className="p-2">{r.durum}</td>
                <td className="p-2 text-right">
                  {(r.durum === 'beklemede' || r.durum === 'onayli') && (
                    <button onClick={() => handleIptal(r.rezervasyon_id)} className="text-red-600 hover:underline">
                      İptal Et
                    </button>
                  )}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  )
}
