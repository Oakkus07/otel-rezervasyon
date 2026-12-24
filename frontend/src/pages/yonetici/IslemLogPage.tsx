import { useEffect, useState } from 'react'
import { islemLoglariGetir } from '../../api/yoneticiApi'
import type { IslemLogItem } from '../../api/types'

export default function IslemLogPage() {
  const [loglar, setLoglar] = useState<IslemLogItem[]>([])
  const [limit, setLimit] = useState(50)

  const yukle = async () => {
    const data = await islemLoglariGetir(limit)
    setLoglar(data)
  }

  useEffect(() => {
    yukle()
  }, [])

  return (
    <div className="max-w-6xl mx-auto p-6 space-y-4">
      <div className="flex items-center justify-between">
        <h1 className="text-2xl font-bold">İşlem Logları</h1>
        <div className="flex gap-2 items-center">
          <input className="border rounded px-2 py-1 w-20 text-sm" type="number" min={10} max={500} value={limit} onChange={(e) => setLimit(Number(e.target.value))} />
          <button onClick={yukle} className="bg-slate-800 text-white px-3 py-1 rounded text-sm">Yenile</button>
        </div>
      </div>
      <div className="overflow-x-auto bg-white border rounded">
        <table className="w-full text-xs">
          <thead className="bg-slate-50">
            <tr>
              <th className="p-2 text-left">ID</th>
              <th className="p-2 text-left">Tablo</th>
              <th className="p-2 text-left">İşlem</th>
              <th className="p-2 text-left">Kayıt ID</th>
              <th className="p-2 text-left">Eski Değer</th>
              <th className="p-2 text-left">Yeni Değer</th>
              <th className="p-2 text-left">Zaman</th>
            </tr>
          </thead>
          <tbody>
            {loglar.map((l) => (
              <tr key={l.log_id} className="border-t align-top">
                <td className="p-2">{l.log_id}</td>
                <td className="p-2">{l.tablo_adi}</td>
                <td className="p-2">{l.islem_turu}</td>
                <td className="p-2">{l.kayit_id}</td>
                <td className="p-2 font-mono break-all max-w-xs">{l.eski_deger ?? '-'}</td>
                <td className="p-2 font-mono break-all max-w-xs">{l.yeni_deger ?? '-'}</td>
                <td className="p-2 whitespace-nowrap">{l.islem_zamani}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  )
}
