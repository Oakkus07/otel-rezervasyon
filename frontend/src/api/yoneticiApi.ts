import apiClient from './client'
import type { AylikRapor, IslemLogItem } from './types'

export async function odaTipleriGetir() {
  const { data } = await apiClient.get('/admin/oda-tipleri')
  return data
}

export async function odaTipiEkle(payload: {
  tipAdi: string
  kapasite: number
  aciklama: string
  temelFiyat: number
}) {
  await apiClient.post('/admin/oda-tipleri', payload)
}

export async function odaTipiSil(id: number) {
  await apiClient.delete(`/admin/oda-tipleri/${id}`)
}

export async function adminOdalarGetir() {
  const { data } = await apiClient.get('/admin/odalar')
  return data
}

export async function odaEkle(payload: { odaNo: string; kat: number; tipId: number }) {
  await apiClient.post('/admin/odalar', payload)
}

export async function odaSil(id: number) {
  await apiClient.delete(`/admin/odalar/${id}`)
}

export async function sezonFiyatlariGetir() {
  const { data } = await apiClient.get('/admin/sezon-fiyatlari')
  return data
}

export async function sezonFiyatiEkle(payload: {
  tipId: number
  baslangic: string
  bitis: string
  gecelikFiyat: number
}) {
  await apiClient.post('/admin/sezon-fiyatlari', payload)
}

export async function sezonFiyatiSil(id: number) {
  await apiClient.delete(`/admin/sezon-fiyatlari/${id}`)
}

export async function ekHizmetlerGetir() {
  const { data } = await apiClient.get('/admin/ek-hizmetler')
  return data
}

export async function ekHizmetEkle(payload: { hizmetAdi: string; birimFiyat: number }) {
  await apiClient.post('/admin/ek-hizmetler', payload)
}

export async function ekHizmetSil(id: number) {
  await apiClient.delete(`/admin/ek-hizmetler/${id}`)
}

export async function personellerGetir() {
  const { data } = await apiClient.get('/admin/personel')
  return data
}

export async function personelEkle(payload: {
  ad: string
  soyad: string
  gorev: string
  iseGirisTarihi: string
}) {
  await apiClient.post('/admin/personel', payload)
}

export async function personelSil(id: number) {
  await apiClient.delete(`/admin/personel/${id}`)
}

export async function aylikRaporGetir(yil: number, ay: number): Promise<AylikRapor> {
  const { data } = await apiClient.get<AylikRapor>('/admin/rapor', {
    params: { yil, ay }
  })
  return data
}

export async function islemLoglariGetir(limit = 50): Promise<IslemLogItem[]> {
  const { data } = await apiClient.get<IslemLogItem[]>('/admin/loglar', {
    params: { limit }
  })
  return data
}
