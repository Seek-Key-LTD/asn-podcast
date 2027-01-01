'use client'

import type { Episode } from '@/types/podcast'
import { RiPauseFill, RiPlayFill } from '@remixicon/react'
import { useStore } from '@tanstack/react-store'
import Link from 'next/link'
import ReactMarkdown from 'react-markdown'
import remarkGfm from 'remark-gfm'
import { formatZhCnUtcDate, toIsoDateString } from '@/lib/date'
import { resolveHandscrollInfo } from '@/lib/handscroll'
import { resolveMindnoteInfo } from '@/lib/mindnote'
import { cn } from '@/lib/utils'
import { getPlayerStore, pause, play, setCurrentEpisode } from '@/stores/player-store'

interface EpisodeItemProps {
  episode: Episode
}

export function EpisodeItem({ episode }: EpisodeItemProps) {
  const playerStore = getPlayerStore()
  const currentEpisode = useStore(playerStore, state => state.currentEpisode)
  const isPlaying = useStore(playerStore, state => state.isPlaying)

  const isCurrentEpisode = currentEpisode?.id === episode.id
  const isCurrentlyPlaying = isCurrentEpisode && isPlaying

  const handlePlayPause = () => {
    if (isCurrentlyPlaying) {
      pause()
    }
    else if (isCurrentEpisode) {
      play()
    }
    else {
      setCurrentEpisode(episode)
    }
  }

  const dateFormatter = formatZhCnUtcDate(episode.published)
  const isoPublishedDate = toIsoDateString(episode.published)

  const linkHref = `/episode/${episode.id}`
  const episodeLinkTitle = `查看《${episode.title}》详情`
  const showNotesTitle = `打开《${episode.title}》的节目详情页`
  const externalLinkTitle = '在新标签页打开外部链接'

  const isVideo = episode.audio.type === 'video/mp4' || episode.seriesId === 'handscroll' || episode.audio.src.includes('.mp4')
  const mindnote = resolveMindnoteInfo(episode.id)
  const handscroll = resolveHandscrollInfo(episode.id)

  return (
    <li className="list-none">
      <article
        className={cn(
          `
            flex flex-col gap-3 border-b border-border px-4 py-8
            sm:px-6
          `,
          `
            md:px-10 md:py-12
            lg:px-20
          `,
        )}
        itemScope
        itemType="https://schema.org/PodcastEpisode"
      >
        <meta itemProp="url" content={linkHref} />
        <div className="flex flex-wrap items-center gap-2">
          {episode.seriesTitle && (
            <span className="rounded-md border border-theme/30 bg-theme/10 px-2 py-0.5 text-xs font-semibold text-theme">
              {episode.seriesTitle}
            </span>
          )}
          {episode.episodeNo && (
            <span className="rounded-md border border-border bg-muted/60 px-2 py-0.5 text-xs font-mono text-muted-foreground">
              {episode.episodeNo}
            </span>
          )}
          {isVideo ? (
            <span className="inline-flex items-center gap-1 rounded-md border border-rose-500/30 bg-rose-500/10 px-2 py-0.5 text-xs font-semibold text-rose-400">
              🎬 1080p 巡卷母带
            </span>
          ) : (
            <span className="inline-flex items-center gap-1 rounded-md border border-amber-500/30 bg-amber-500/10 px-2 py-0.5 text-xs font-semibold text-amber-400">
              🎧 全景声音频
            </span>
          )}
          {mindnote && (
            <Link
              href={`/mindnote/${mindnote.slug}`}
              className="inline-flex items-center gap-1 rounded-md border border-teal-500/30 bg-teal-500/10 px-2 py-0.5 text-xs font-semibold text-teal-300 hover:bg-teal-500/20 transition-colors"
              title="打开多幕 Mindnote 课件黑板"
            >
              🧠 课件 ({mindnote.actsRange})
            </Link>
          )}
          <time
            dateTime={isoPublishedDate}
            className="text-xs text-muted-foreground ml-auto md:text-sm"
            itemProp="datePublished"
          >
            {dateFormatter}
          </time>
        </div>
        <h3 className={`
          text-xl/tight font-bold text-pretty wrap-break-word text-foreground
          md:text-2xl
        `}
        >
          <Link
            href={linkHref}
            className={`
              cursor-pointer transition-colors
              hover:text-theme-text
            `}
            itemProp="url"
            title={episodeLinkTitle}
            aria-label={episodeLinkTitle}
          >
            <span itemProp="name">{episode.title}</span>
          </Link>
        </h3>
        {handscroll?.poster && (
          <Link
            href={linkHref}
            className="my-1 block aspect-video w-52 sm:w-64 overflow-hidden rounded-xl border border-border/80 bg-muted/40 shadow-md"
            title={episodeLinkTitle}
          >
            <img
              src={handscroll.poster}
              alt={episode.title}
              className="size-full object-cover transition-transform duration-300 hover:scale-105"
              loading="lazy"
              decoding="async"
            />
          </Link>
        )}
        {episode.description && (
          <div
            className={cn(
              `line-clamp-2 leading-relaxed wrap-break-word text-foreground/80`,
              `
                text-sm
                md:text-base
              `,
            )}
            itemProp="description"
          >
            <ReactMarkdown
              remarkPlugins={[remarkGfm]}
              components={{
                a: ({ href, children }) => (
                  <a
                    href={href}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="underline"
                    title={externalLinkTitle}
                  >
                    {children}
                  </a>
                ),
              }}
            >
              {episode.description}
            </ReactMarkdown>
          </div>
        )}
        <div
          className={cn(
            `
              mt-2 flex flex-wrap items-center font-medium text-theme-text
              hover:text-theme-text-hover
            `,
            `
              gap-3 text-xs
              md:gap-4 md:text-sm
            `,
          )}
        >
          <button
            type="button"
            onClick={handlePlayPause}
            className={`
              flex cursor-pointer items-center gap-1.5 font-medium
              text-theme-text transition-colors
              hover:text-theme-text-hover
              md:gap-2
            `}
            aria-label={isCurrentlyPlaying ? '暂停播放' : '播放节目'}
          >
            {isCurrentlyPlaying
              ? (
                  <RiPauseFill className={`
                    size-3.5
                    md:size-4
                  `}
                  />
                )
              : (
                  <RiPlayFill className={`
                    size-3.5
                    md:size-4
                  `}
                  />
                )}
            <span>{isCurrentlyPlaying ? '暂停' : (isVideo ? '播放音画' : '播放音频')}</span>
          </button>
          {!mindnote && (
            <>
              <span className="text-muted-foreground">/</span>
              <Link
                href={linkHref}
                className={`
                  cursor-pointer font-medium text-theme-text
                  hover:text-theme-text-hover
                `}
                title={showNotesTitle}
                aria-label={showNotesTitle}
              >
                {isVideo ? '长卷影院与考据 🎬' : '节目详情'}
              </Link>
            </>
          )}
          {mindnote && (
            <>
              <span className="text-muted-foreground">/</span>
              <Link
                href={`/mindnote/${mindnote.slug}`}
                className="cursor-pointer font-medium text-teal-400 hover:text-teal-300"
                title="打开本期多幕 Mindnote 课件黑板"
              >
                Mindnote 课件 🧠
              </Link>
            </>
          )}
          {handscroll && (
            <>
              <span className="text-muted-foreground">/</span>
              <a
                href={handscroll.url}
                target="_blank"
                rel="noopener noreferrer"
                className="cursor-pointer font-medium text-rose-400 hover:text-rose-300"
                title="打开全景数字长卷与极坐标璇玑谱互动展厅"
              >
                全景长卷展厅 📜 ↗
              </a>
            </>
          )}
        </div>
      </article>
    </li>
  )
}
