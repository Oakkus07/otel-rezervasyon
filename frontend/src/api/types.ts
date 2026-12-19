export type Rol = 'misafir' | 'resepsiyon' | 'yonetici'

export interface AuthResponse {
  token: string
  kullaniciAdi: string
  rol: Rol
  misafirId: number | null
  personelId: number | null
}

export interface LoginRequest {
  kullaniciAdi: string
  sifre: string
}

export interface RegisterRequest {
  kullaniciAdi: string
  sifre: string
  ad: string
  soyad: string
  kimlikNo: string
  telefon: string
  eposta: string
  dogumTarihi: string
}

export interface BosOda {
  oda_id: number
  oda_no: string
  kat: number
  durum: string
  tip_id: number
  tip_adi: string
  kapasite: number
  baslangic_gecelik_fiyat: number
}

export interface RezervasyonDetay {
  rezervasyon_id: number
  durum: string
  giris_tarihi: string
  cikis_tarihi: string
  gece_sayisi: number
  kisi_sayisi: number
  misafir_id: number
  misafir_ad_soyad: string
  eposta: string
  oda_id: number
  oda_no: string
  tip_adi: string
  olusturma_tarihi: string
}

export interface OdaDurumOzeti {
  oda_id: number
  oda_no: string
  kat: number
  durum: string
  tip_id: number
  tip_adi: string
  kapasite: number
  temel_fiyat: number
}

export interface AktifKonaklama {
  konaklama_id: number
  rezervasyon_id: number
  oda_no: string
  tip_adi: string
  misafir_ad_soyad: string
  telefon: string
  giris_tarihi: string
  cikis_tarihi: string
  gercek_giris: string
  personel_ad_soyad: string
}

export interface KonaklamaHesap {
  konaklama_id: number
  gece_sayisi: number
  oda_tutari: number
  ek_hizmet_tutari: number
  toplam_tutar: number
  odenen_tutar: number
  kalan_tutar: number
}

export interface AylikRapor {
  yil: number
  ay: number
  aktif_oda_sayisi: number
  ay_gun_sayisi: number
  rezervasyon_sayisi: number
  dolu_oda_gece: number
  doluluk_orani_yuzde: number
  toplam_gelir: number
}

export interface IslemLogItem {
  log_id: number
  tablo_adi: string
  islem_turu: string
  kayit_id: number
  eski_deger: string | null
  yeni_deger: string | null
  islem_zamani: string
}
