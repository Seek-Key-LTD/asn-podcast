import type { Episode } from '@/types/podcast'

const S01_EP_PATTERN = /s0?1[_-]?e(?:p)?(0[1-9]|1[0-2])\b/i

export function resolveTranscriptUrl(episode: Episode | null | undefined): string | null {
  if (!episode)
    return null
  const src = episode.audio?.src ?? ''
  if (/\.mp4(?:\?.*)?$/i.test(src) || episode.seriesId === 'handscroll')
    return null

  const candidates = [episode.id, episode.episodeNo ?? '', src]
  for (const text of candidates) {
    const m = S01_EP_PATTERN.exec(text)
    if (m) {
      return `https://astro-drupal.git4ta.fun/podcast-transcripts/vtt/s01e${m[1]}.vtt`
    }
  }
  return null
}
