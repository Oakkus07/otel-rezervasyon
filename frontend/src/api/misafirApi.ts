
import apiClient from './client'
import type { BosOda, RezervasyonDetay } from './types'

export async function bosOdalarGetir(
  giris: string,
  cikis: string,
  tipId?: number
): Promise<BosOda[]> {
  const { data } = await apiClient.get<BosOda[]>('/musaitlik', {
    params: tipId ? { giris, cikis, tipId } : { giris, cikis }
  })
  return data
}

export async function rezervasyonOlustur(payload: {
  odaId: number
  girisTarihi: string
  cikisTarihi: string
  kisiSayisi: number
}): Promise<RezervasyonDetay> {
  const { data } = await apiClient.post<RezervasyonDetay>('/rezervasyonlar', payload)
  return data
}

export async function benimRezervasyonlarim(): Promise<RezervasyonDetay[]> {
  const { data } = await apiClient.get<RezervasyonDetay[]>('/rezervasyonlar/benim')
  return data
}

export async function rezervasyonIptal(id: number): Promise<void> {
  await apiClient.patch(`/rezervasyonlar/${id}/iptal`)
}
