import { useEffect, useState, type FormEvent } from 'react'
import {
  adminOdalarGetir,
  ekHizmetEkle,
  ekHizmetlerGetir,
  ekHizmetSil,
  odaEkle,
  odaSil,
  odaTipiEkle,
  odaTipleriGetir,
  odaTipiSil,
  personelEkle,
  personellerGetir,
  personelSil,
  sezonFiyatiEkle,
  sezonFiyatlariGetir,
  sezonFiyatiSil
} from '../../api/yoneticiApi'

export default function YonetimPage() {
  const [tipler, setTipler] = useState<any[]>([])
  const [odalar, setOdalar] = useState<any[]>([])
  const [sezonlar, setSezonlar] = useState<any[]>([])
  const [hizmetler, setHizmetler] = useState<any[]>([])
  const [personeller, setPersoneller] = useState<any[]>([])
  const [mesaj, setMesaj] = useState('')

  const [tipForm, setTipForm] = useState({ tipAdi: '', kapasite: 2, aciklama: '', temelFiyat: 1500 })
  const [odaForm, setOdaForm] = useState({ odaNo: '', kat: 1, tipId: 1 })
  const [sezonForm, setSezonForm] = useState({ tipId: 1, baslangic: '', bitis: '', gecelikFiyat: 2000 })
  const [hizmetForm, setHizmetForm] = useState({ hizmetAdi: '', birimFiyat: 250 })
  const [personelForm, setPersonelForm] = useState({ ad: '', soyad: '', gorev: 'resepsiyon', iseGirisTarihi: '' })

  const yukle = async () => {
    const [t, o, s, h, p] = await Promise.all([
      odaTipleriGetir(),
      adminOdalarGetir(),
      sezonFiyatlariGetir(),
      ekHizmetlerGetir(),
      personellerGetir()
    ])
    setTipler(t)
    setOdalar(o)
    setSezonlar(s)
    setHizmetler(h)
    setPersoneller(p)
  }

  useEffect(() => {
    yukle()
  }, [])

  const islemYap = async (fn: () => Promise<void>, text: string) => {
    try {
      await fn()
      setMesaj(text)
      await yukle()
    } catch {
      setMesaj('İşlem sırasında hata oluştu.')
    }
  }

  const submitTip = (e: FormEvent) => {
    e.preventDefault()
    islemYap(() => odaTipiEkle(tipForm), 'Oda tipi eklendi.')
  }

  const submitOda = (e: FormEvent) => {
    e.preventDefault()
    islemYap(() => odaEkle(odaForm), 'Oda eklendi.')
  }

  const submitSezon = (e: FormEvent) => {
    e.preventDefault()
    islemYap(() => sezonFiyatiEkle(sezonForm), 'Sezon fiyatı eklendi.')
  }

  const submitHizmet = (e: FormEvent) => {
    e.preventDefault()
    islemYap(() => ekHizmetEkle(hizmetForm), 'Ek hizmet eklendi.')
  }

  const submitPersonel = (e: FormEvent) => {
    e.preventDefault()
    islemYap(() => personelEkle(personelForm), 'Personel eklendi.')
  }

  return (
    <div className="max-w-6xl mx-auto p-6 space-y-8">
      <h1 className="text-2xl font-bold">Yönetici Paneli</h1>
      {mesaj && <div className="bg-slate-100 border rounded px-4 py-2 text-sm">{mesaj}</div>}

      <section className="bg-white border rounded p-4 space-y-3">
        <h2 className="text-lg font-semibold">Oda Tipleri</h2>
        <form onSubmit={submitTip} className="grid grid-cols-5 gap-2">
          <input className="border rounded px-2 py-1" placeholder="Tip adı" value={tipForm.tipAdi} onChange={(e) => setTipForm({ ...tipForm, tipAdi: e.target.value })} required />
          <input className="border rounded px-2 py-1" type="number" placeholder="Kapasite" value={tipForm.kapasite} onChange={(e) => setTipForm({ ...tipForm, kapasite: Number(e.target.value) })} required />
          <input className="border rounded px-2 py-1" placeholder="Açıklama" value={tipForm.aciklama} onChange={(e) => setTipForm({ ...tipForm, aciklama: e.target.value })} />
          <input className="border rounded px-2 py-1" type="number" placeholder="Temel fiyat" value={tipForm.temelFiyat} onChange={(e) => setTipForm({ ...tipForm, temelFiyat: Number(e.target.value) })} required />
          <button className="bg-slate-800 text-white rounded px-3 py-1">Ekle</button>
        </form>
        <div className="overflow-x-auto">
          <table className="w-full text-sm border">
            <thead className="bg-slate-50">
              <tr>
                <th className="p-2 text-left">ID</th>
                <th className="p-2 text-left">Ad</th>
                <th className="p-2 text-left">Kapasite</th>
                <th className="p-2 text-left">Temel Fiyat</th>
                <th className="p-2 text-right">İşlem</th>
              </tr>
            </thead>
            <tbody>
              {tipler.map((t) => (
                <tr key={t.tip_id} className="border-t">
                  <td className="p-2">{t.tip_id}</td>
                  <td className="p-2">{t.tip_adi}</td>
                  <td className="p-2">{t.kapasite}</td>
                  <td className="p-2">{t.temel_fiyat} TL</td>
                  <td className="p-2 text-right">
                    <button onClick={() => islemYap(() => odaTipiSil(t.tip_id), 'Oda tipi silindi.')} className="text-red-600 hover:underline">Sil</button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </section>

      <section className="bg-white border rounded p-4 space-y-3">
        <h2 className="text-lg font-semibold">Odalar</h2>
        <form onSubmit={submitOda} className="grid grid-cols-4 gap-2">
          <input className="border rounded px-2 py-1" placeholder="Oda no" value={odaForm.odaNo} onChange={(e) => setOdaForm({ ...odaForm, odaNo: e.target.value })} required />
          <input className="border rounded px-2 py-1" type="number" placeholder="Kat" value={odaForm.kat} onChange={(e) => setOdaForm({ ...odaForm, kat: Number(e.target.value) })} required />
          <input className="border rounded px-2 py-1" type="number" placeholder="Tip ID" value={odaForm.tipId} onChange={(e) => setOdaForm({ ...odaForm, tipId: Number(e.target.value) })} required />
          <button className="bg-slate-800 text-white rounded px-3 py-1">Ekle</button>
        </form>
        <div className="overflow-x-auto max-h-64">
          <table className="w-full text-sm border">
            <thead className="bg-slate-50">
              <tr>
                <th className="p-2 text-left">Oda No</th>
                <th className="p-2 text-left">Kat</th>
                <th className="p-2 text-left">Tip</th>
                <th className="p-2 text-left">Durum</th>
                <th className="p-2 text-right">İşlem</th>
              </tr>
            </thead>
            <tbody>
              {odalar.map((o) => (
                <tr key={o.oda_id} className="border-t">
                  <td className="p-2">{o.oda_no}</td>
                  <td className="p-2">{o.kat}</td>
                  <td className="p-2">{o.tip_adi}</td>
                  <td className="p-2">{o.durum}</td>
                  <td className="p-2 text-right">
                    <button onClick={() => islemYap(() => odaSil(o.oda_id), 'Oda silindi.')} className="text-red-600 hover:underline">Sil</button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </section>

      <section className="bg-white border rounded p-4 space-y-3">
        <h2 className="text-lg font-semibold">Sezon Fiyatları</h2>
        <form onSubmit={submitSezon} className="grid grid-cols-5 gap-2">
          <input className="border rounded px-2 py-1" type="number" placeholder="Tip ID" value={sezonForm.tipId} onChange={(e) => setSezonForm({ ...sezonForm, tipId: Number(e.target.value) })} required />
          <input className="border rounded px-2 py-1" type="date" value={sezonForm.baslangic} onChange={(e) => setSezonForm({ ...sezonForm, baslangic: e.target.value })} required />
          <input className="border rounded px-2 py-1" type="date" value={sezonForm.bitis} onChange={(e) => setSezonForm({ ...sezonForm, bitis: e.target.value })} required />
          <input className="border rounded px-2 py-1" type="number" placeholder="Gecelik fiyat" value={sezonForm.gecelikFiyat} onChange={(e) => setSezonForm({ ...sezonForm, gecelikFiyat: Number(e.target.value) })} required />
          <button className="bg-slate-800 text-white rounded px-3 py-1">Ekle</button>
        </form>
        <div className="overflow-x-auto">
          <table className="w-full text-sm border">
            <thead className="bg-slate-50">
              <tr>
                <th className="p-2 text-left">Tip</th>
                <th className="p-2 text-left">Başlangıç</th>
                <th className="p-2 text-left">Bitiş</th>
                <th className="p-2 text-left">Fiyat</th>
                <th className="p-2 text-right">İşlem</th>
              </tr>
            </thead>
            <tbody>
              {sezonlar.map((s) => (
                <tr key={s.sezon_id} className="border-t">
                  <td className="p-2">{s.tip_adi}</td>
                  <td className="p-2">{s.baslangic}</td>
                  <td className="p-2">{s.bitis}</td>
                  <td className="p-2">{s.gecelik_fiyat} TL</td>
                  <td className="p-2 text-right">
                    <button onClick={() => islemYap(() => sezonFiyatiSil(s.sezon_id), 'Sezon fiyatı silindi.')} className="text-red-600 hover:underline">Sil</button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </section>

      <section className="bg-white border rounded p-4 space-y-3">
        <h2 className="text-lg font-semibold">Ek Hizmetler</h2>
        <form onSubmit={submitHizmet} className="grid grid-cols-3 gap-2">
          <input className="border rounded px-2 py-1" placeholder="Hizmet adı" value={hizmetForm.hizmetAdi} onChange={(e) => setHizmetForm({ ...hizmetForm, hizmetAdi: e.target.value })} required />
          <input className="border rounded px-2 py-1" type="number" placeholder="Birim fiyat" value={hizmetForm.birimFiyat} onChange={(e) => setHizmetForm({ ...hizmetForm, birimFiyat: Number(e.target.value) })} required />
          <button className="bg-slate-800 text-white rounded px-3 py-1">Ekle</button>
        </form>
        <div className="overflow-x-auto">
          <table className="w-full text-sm border">
            <thead className="bg-slate-50">
              <tr>
                <th className="p-2 text-left">Hizmet</th>
                <th className="p-2 text-left">Birim Fiyat</th>
                <th className="p-2 text-right">İşlem</th>
              </tr>
            </thead>
            <tbody>
              {hizmetler.map((h) => (
                <tr key={h.hizmet_id} className="border-t">
                  <td className="p-2">{h.hizmet_adi}</td>
                  <td className="p-2">{h.birim_fiyat} TL</td>
                  <td className="p-2 text-right">
                    <button onClick={() => islemYap(() => ekHizmetSil(h.hizmet_id), 'Ek hizmet silindi.')} className="text-red-600 hover:underline">Sil</button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </section>

      <section className="bg-white border rounded p-4 space-y-3">
        <h2 className="text-lg font-semibold">Personel</h2>
        <form onSubmit={submitPersonel} className="grid grid-cols-5 gap-2">
          <input className="border rounded px-2 py-1" placeholder="Ad" value={personelForm.ad} onChange={(e) => setPersonelForm({ ...personelForm, ad: e.target.value })} required />
          <input className="border rounded px-2 py-1" placeholder="Soyad" value={personelForm.soyad} onChange={(e) => setPersonelForm({ ...personelForm, soyad: e.target.value })} required />
          <select className="border rounded px-2 py-1" value={personelForm.gorev} onChange={(e) => setPersonelForm({ ...personelForm, gorev: e.target.value })}>
            <option value="resepsiyon">resepsiyon</option>
            <option value="kat_gorevlisi">kat_gorevlisi</option>
            <option value="yonetici">yonetici</option>
          </select>
          <input className="border rounded px-2 py-1" type="date" value={personelForm.iseGirisTarihi} onChange={(e) => setPersonelForm({ ...personelForm, iseGirisTarihi: e.target.value })} required />
          <button className="bg-slate-800 text-white rounded px-3 py-1">Ekle</button>
        </form>
        <div className="overflow-x-auto">
          <table className="w-full text-sm border">
            <thead className="bg-slate-50">
              <tr>
                <th className="p-2 text-left">Ad Soyad</th>
                <th className="p-2 text-left">Görev</th>
                <th className="p-2 text-left">İşe Giriş</th>
                <th className="p-2 text-right">İşlem</th>
              </tr>
            </thead>
            <tbody>
              {personeller.map((p) => (
                <tr key={p.personel_id} className="border-t">
                  <td className="p-2">{p.ad} {p.soyad}</td>
                  <td className="p-2">{p.gorev}</td>
                  <td className="p-2">{p.ise_giris_tarihi}</td>
                  <td className="p-2 text-right">
                    <button onClick={() => islemYap(() => personelSil(p.personel_id), 'Personel silindi.')} className="text-red-600 hover:underline">Sil</button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </section>
    </div>
  )
}
