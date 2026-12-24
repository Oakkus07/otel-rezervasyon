import { useEffect, useState } from 'react'
import {
  aktifKonaklamalarGetir,
  checkinYap,
  checkoutYap,
  hesapGetir,
  konaklamaHizmetEkle,
  odaDurumGuncelle,
  odaDurumlariGetir,
  rezervasyonOnayla,
  tumRezervasyonlarGetir
} from '../../api/resepsiyonApi'
import type { AktifKonaklama, KonaklamaHesap, OdaDurumOzeti, RezervasyonDetay } from '../../api/types'

export default function ResepsiyonPage() {
  const [rezervasyonlar, setRezervasyonlar] = useState<RezervasyonDetay[]>([])
  const [aktifler, setAktifler] = useState<AktifKonaklama[]>([])
  const [odalar, setOdalar] = useState<OdaDurumOzeti[]>([])
  const [hesap, setHesap] = useState<KonaklamaHesap | null>(null)
  const [mesaj, setMesaj] = useState('')

  const yukle = async () => {
    const [r, a, o] = await Promise.all([
      tumRezervasyonlarGetir(),
      aktifKonaklamalarGetir(),
      odaDurumlariGetir()
    ])
    setRezervasyonlar(r)
    setAktifler(a)
    setOdalar(o)
  }

  useEffect(() => {
    yukle()
  }, [])

  const islem = async (fn: () => Promise<void>, text: string) => {
    try {
      await fn()
      setMesaj(text)
      await yukle()
    } catch {
      setMesaj('İşlem başarısız.')
    }
  }

  const handleHesap = async (konaklamaId: number) => {
    const data = await hesapGetir(konaklamaId)
    setHesap(data)
  }

  return (
    <div className="max-w-6xl mx-auto p-6 space-y-8">
      <h1 className="text-2xl font-bold">Resepsiyon Paneli</h1>
      {mesaj && <div className="bg-slate-100 border rounded px-4 py-2 text-sm">{mesaj}</div>}

      <section className="bg-white border rounded p-4 space-y-3">
        <h2 className="text-lg font-semibold">Aktif Konaklamalar</h2>
        <div className="overflow-x-auto">
          <table className="w-full text-sm border">
            <thead className="bg-slate-50">
              <tr>
                <th className="p-2 text-left">ID</th>
                <th className="p-2 text-left">Oda</th>
                <th className="p-2 text-left">Misafir</th>
                <th className="p-2 text-left">Çıkış</th>
                <th className="p-2 text-right">İşlem</th>
              </tr>
            </thead>
            <tbody>
              {aktifler.map((a) => (
                <tr key={a.konaklama_id} className="border-t">
                  <td className="p-2">{a.konaklama_id}</td>
                  <td className="p-2">{a.oda_no}</td>
                  <td className="p-2">{a.misafir_ad_soyad}</td>
                  <td className="p-2">{a.cikis_tarihi}</td>
                  <td className="p-2 text-right space-x-2">
                    <button onClick={() => handleHesap(a.konaklama_id)} className="text-blue-600 hover:underline">Hesap</button>
                    <button onClick={() => islem(() => konaklamaHizmetEkle(a.konaklama_id, 1, 1), 'Kahvaltı eklendi.')} className="text-emerald-700 hover:underline">+Kahvaltı</button>
                    <button onClick={() => islem(() => checkoutYap(a.konaklama_id, hesap?.konaklama_id === a.konaklama_id ? hesap.kalan_tutar : 0, 'kart'), 'Check-out yapıldı.')} className="text-red-600 hover:underline">Check-out</button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
        {hesap && (
          <div className="bg-slate-50 border rounded p-3 text-sm">
            Konaklama #{hesap.konaklama_id}: Oda {hesap.oda_tutari} TL + Ek Hizmet {hesap.ek_hizmet_tutari} TL = Toplam {hesap.toplam_tutar} TL (Ödenen: {hesap.odenen_tutar} TL, Kalan: {hesap.kalan_tutar} TL)
          </div>
        )}
      </section>

      <section className="bg-white border rounded p-4 space-y-3">
        <h2 className="text-lg font-semibold">Rezervasyonlar</h2>
        <div className="overflow-x-auto max-h-72">
          <table className="w-full text-sm border">
            <thead className="bg-slate-50">
              <tr>
                <th className="p-2 text-left">ID</th>
                <th className="p-2 text-left">Oda</th>
                <th className="p-2 text-left">Misafir</th>
                <th className="p-2 text-left">Tarih</th>
                <th className="p-2 text-left">Durum</th>
                <th className="p-2 text-right">İşlem</th>
              </tr>
            </thead>
            <tbody>
              {rezervasyonlar.map((r) => (
                <tr key={r.rezervasyon_id} className="border-t">
                  <td className="p-2">{r.rezervasyon_id}</td>
                  <td className="p-2">{r.oda_no}</td>
                  <td className="p-2">{r.misafir_ad_soyad}</td>
                  <td className="p-2">{r.giris_tarihi} → {r.cikis_tarihi}</td>
                  <td className="p-2">{r.durum}</td>
                  <td className="p-2 text-right space-x-2">
                    {r.durum === 'beklemede' && (
                      <button onClick={() => islem(() => rezervasyonOnayla(r.rezervasyon_id), 'Onaylandı.')} className="text-blue-600 hover:underline">Onayla</button>
                    )}
                    {r.durum === 'onayli' && (
                      <button onClick={() => islem(() => checkinYap(r.rezervasyon_id), 'Check-in yapıldı.')} className="text-emerald-700 hover:underline">Check-in</button>
                    )}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </section>

      <section className="bg-white border rounded p-4 space-y-3">
        <h2 className="text-lg font-semibold">Oda Durumları</h2>
        <div className="grid grid-cols-2 md:grid-cols-6 gap-2 text-sm">
          {odalar.map((o) => (
            <div key={o.oda_id} className="border rounded p-2 space-y-1">
              <div className="font-semibold">{o.oda_no}</div>
              <div className="text-xs text-slate-600">{o.durum}</div>
              {o.durum === 'temizlikte' && (
                <button onClick={() => islem(() => odaDurumGuncelle(o.oda_id, 'bos'), `Oda ${o.oda_no} boş yapıldı.`)} className="text-xs text-blue-600 hover:underline">Boş Yap</button>
              )}
            </div>
          ))}
        </div>
      </section>
    </div>
  )
}
