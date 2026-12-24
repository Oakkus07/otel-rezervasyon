import apiClient from './client'
import type {
  AktifKonaklama,
  KonaklamaHesap,
  OdaDurumOzeti,
  RezervasyonDetay
} from './types'

export async function tumRezervasyonlarGetir(): Promise<RezervasyonDetay[]> {
  const { data } = await apiClient.get<RezervasyonDetay[]>('/resepsiyon/rezervasyonlar')
  return data
}

export async function rezervasyonOnayla(id: number): Promise<void> {
  await apiClient.patch(`/resepsiyon/rezervasyonlar/${id}/onayla`)
}

export async function odaDurumlariGetir(): Promise<OdaDurumOzeti[]> {
  const { data } = await apiClient.get<OdaDurumOzeti[]>('/resepsiyon/odalar')
  return data
}

export async function odaDurumGuncelle(id: number, durum: string): Promise<void> {
  await apiClient.patch(`/resepsiyon/odalar/${id}/durum`, { durum })
}

export async function aktifKonaklamalarGetir(): Promise<AktifKonaklama[]> {
  const { data } = await apiClient.get<AktifKonaklama[]>('/konaklama/aktif')
  return data
}

export async function checkinYap(rezervasyonId: number): Promise<void> {
  await apiClient.post('/konaklama/checkin', { rezervasyonId })
}

export async function hesapGetir(konaklamaId: number): Promise<KonaklamaHesap> {
  const { data } = await apiClient.get<KonaklamaHesap>(`/konaklama/${konaklamaId}/hesap`)
  return data
}

export async function konaklamaHizmetEkle(
  konaklamaId: number,
  hizmetId: number,
  adet: number
): Promise<void> {
  await apiClient.post(`/konaklama/${konaklamaId}/hizmet`, { hizmetId, adet })
}

export async function checkoutYap(
  konaklamaId: number,
  tutar: number,
  odemeTuru: string
): Promise<void> {
  await apiClient.post(`/konaklama/${konaklamaId}/checkout`, { tutar, odemeTuru })
}
