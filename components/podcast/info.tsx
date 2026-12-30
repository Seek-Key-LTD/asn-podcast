'use client'

import type { RemixiconComponentType } from '@remixicon/react'
import type { ComponentType, ReactNode, SVGProps } from 'react'
import type { PodcastInfo as PodcastInfoData } from '@/types/podcast'
import { RiAppleFill, RiHeadphoneLine, RiRssLine, RiVideoLine, RiYoutubeFill } from '@remixicon/react'
import { Image } from '@unpic/react'
import Link from 'next/link'
import { useId, useMemo, useState } from 'react'
import ReactMarkdown from 'react-markdown'
import remarkGfm from 'remark-gfm'
import { Waveform } from '@/components/common/waveform'
import { TinyWaveFormIcon } from '@/components/common/waveform-icon'
import { SpotifyIcon } from '@/components/icons/spotify'
import { XYZIcon } from '@/components/icons/xyz'
import { credits, podcast, site } from '@/config'
import { cn } from '@/lib/utils'

interface PlatformConfig {
  icon: ComponentType<SVGProps<SVGSVGElement>> | RemixiconComponentType
  colorClass: string
}

const platformIcons: Record<string, PlatformConfig> = {
  youtube: {
    icon: RiYoutubeFill,
    colorClass: 'text-red-500 hover:text-red-600',
  },
  apple: {
    icon: RiAppleFill,
    colorClass: 'text-purple-500 hover:text-purple-600',
  },
  rss: {
    icon: RiRssLine,
    colorClass: 'text-orange-500 hover:text-orange-600',
  },
  audio_rss: {
    icon: RiHeadphoneLine,
    colorClass: 'text-amber-500 hover:text-amber-600',
  },
  video_rss: {
    icon: RiVideoLine,
    colorClass: 'text-rose-500 hover:text-rose-600',
  },
  xiaoyuzhou: {
    icon: XYZIcon,
    colorClass: 'text-[#25b4e1] hover:text-[#25b4e1]',
  },
  spotify: {
    icon: SpotifyIcon,
    colorClass: 'text-green-500 hover:text-green-600',
  },
}

const coverImageOperations = {
  wsrv: {
    a: 'entropy',
    fit: 'cover',
    q: 88,
    we: true,
  },
} as const

interface PodcastInfoProps {
  podcastInfo: PodcastInfoData
}

export function PodcastInfo({ podcastInfo }: PodcastInfoProps) {
  const [isExpanded, setIsExpanded] = useState(false)
  const titleId = useId()
  const aboutSectionId = useId()
  const listenSectionId = useId()
  const descriptionId = useId()
  const descriptionContentId = useId()
  const { title, description, cover } = podcastInfo
  const coverAlt = `${title} 封面`
  const coverSrc = new URL(cover, podcast.base.link).toString()
  const homeLinkTitle = `返回首页：${title}`
  const externalLinkTitle = '在新标签页打开外部链接'
  const shouldTruncate = description.length > site.defaultDescriptionLength
  let displayDescription = description
  if (shouldTruncate && !isExpanded) {
    displayDescription = `${description.slice(0, site.defaultDescriptionLength)}…`
  }
  const markdownComponents = useMemo(() => ({
    p: ({ children }: { children?: ReactNode }) => (
      <p className="leading-relaxed">{children}</p>
    ),
    a: ({ href, children }: { href?: string, children?: ReactNode }) => (
      <a
        href={href}
        target="_blank"
        rel="noopener noreferrer"
        className={`
          font-medium text-theme-text underline transition-colors
          hover:text-theme-text-hover
        `}
        title={externalLinkTitle}
      >
        {children}
      </a>
    ),
  }), [externalLinkTitle])

  return (
    <article
      className={cn(
        `
          relative flex flex-col gap-8 px-4 pt-16 pb-10
          sm:px-8
        `,
        `
          md:gap-12 md:px-8 md:py-12
          lg:px-12
        `,
      )}
      aria-labelledby={titleId}
      itemScope
      itemType="https://schema.org/PodcastSeries"
    >
      <meta itemProp="url" content={podcast.base.link} />
      <meta itemProp="image" content={cover} />
      <Waveform
        className={`
          absolute inset-x-0 top-0 w-full
          md:hidden
        `}
        aria-hidden="true"
      />

      <figure className={`
        flex justify-center pt-4
        md:pt-0
      `}
      >
        <Link
          href="/"
          aria-label={homeLinkTitle}
          title={homeLinkTitle}
          className={`
            block aspect-square w-40
            md:w-full md:max-w-sm
            lg:max-w-md
          `}
        >
          <Image
            className="size-full rounded-2xl object-cover"
            src={coverSrc}
            alt={coverAlt}
            layout="constrained"
            width={640}
            height={640}
            fallback="wsrv"
            operations={coverImageOperations}
            objectFit="cover"
            priority
          />
        </Link>
        <figcaption className="sr-only">{title}</figcaption>
      </figure>

      <div className={`
        flex flex-col items-center gap-4
        md:items-start
      `}
      >
        <h2
          id={titleId}
          className={`
            text-center text-2xl font-bold text-pretty wrap-break-word
            md:text-left md:text-xl
          `}
          itemProp="name"
        >
          {title}
        </h2>
      </div>

      <div className="flex flex-col gap-10">
        <section className="flex flex-col gap-5" aria-labelledby={aboutSectionId}>
          <div
            className={`
              flex items-center justify-center gap-2 font-mono text-xs
              tracking-wide text-muted-foreground uppercase
              md:justify-start md:text-sm md:font-medium md:normal-case
            `}
            id={aboutSectionId}
          >
            <TinyWaveFormIcon
              colors={['fill-violet-300', 'fill-pink-300']}
              className="size-2.5"
              aria-hidden="true"
            />
            <span>关于</span>
          </div>

          <div className="flex flex-col gap-2" id={descriptionId} itemProp="description">
            <div className={`
              line-clamp-6
              md:hidden
            `}
            >
              <ReactMarkdown remarkPlugins={[remarkGfm]} components={markdownComponents}>
                {description}
              </ReactMarkdown>
            </div>

            <div className={`
              hidden
              md:flex md:flex-col md:gap-2
            `}
            >
              <div id={descriptionContentId}>
                <ReactMarkdown remarkPlugins={[remarkGfm]} components={markdownComponents}>
                  {displayDescription}
                </ReactMarkdown>
              </div>
              {shouldTruncate && (
                <button
                  type="button"
                  onClick={() => setIsExpanded(!isExpanded)}
                  className={`
                    cursor-pointer self-start font-medium text-theme-text
                    transition-colors
                    hover:text-theme-text-hover
                  `}
                  aria-expanded={isExpanded}
                  aria-controls={descriptionContentId}
                >
                  {isExpanded ? '收起' : '展开更多'}
                </button>
              )}
            </div>
            {credits.acknowledgement && (
              <div className={`
                mt-4 border-t pt-4 text-xs text-muted-foreground italic
              `}
              >
                {credits.acknowledgement}
              </div>
            )}
          </div>
        </section>

        {podcast.platforms?.length
          ? (
              <section className="flex flex-col gap-5" aria-labelledby={listenSectionId}>
                <div
                  className={`
                    flex items-center justify-center gap-2 font-mono text-xs
                    tracking-wide text-muted-foreground uppercase
                    md:justify-start md:text-sm md:font-medium md:normal-case
                  `}
                  id={listenSectionId}
                >
                  <TinyWaveFormIcon
                    colors={['fill-indigo-300', 'fill-blue-300']}
                    className="size-2.5"
                    aria-hidden="true"
                  />
                  <span>播放</span>
                </div>

                <ul className={`
                  flex items-center justify-center gap-6
                  md:flex-col md:items-start md:justify-start
                `}
                >
                  {podcast.platforms.map((platform) => {
                    const config = platformIcons[platform.id] ?? platformIcons.rss
                    if (!config)
                      return null
                    const Icon = config.icon
                    const platformLinkTitle = `在 ${platform.name} 中打开播客`
                    return (
                      <li key={platform.id} className="list-none">
                        <a
                          href={platform.link}
                          target="_blank"
                          rel="noopener noreferrer"
                          className={`
                            flex cursor-pointer items-center gap-2
                            transition-colors
                            hover:text-theme-text-hover
                          `}
                          aria-label={platformLinkTitle}
                          title={platformLinkTitle}
                          itemProp="sameAs"
                        >
                          <Icon
                            className={cn(`
                              size-8
                              md:size-6
                            `, config.colorClass)}
                            aria-hidden="true"
                          />
                          <span className={`
                            hidden
                            md:inline
                          `}
                          >
                            {platform.name}
                          </span>
                        </a>
                      </li>
                    )
                  })}
                </ul>
              </section>
            )
          : null}
      </div>

      <div
        className={`
          relative w-full py-4
          md:hidden
        `}
        aria-hidden="true"
      >
        <div className="absolute inset-0 flex items-center">
          <div className={`
            h-px w-full bg-linear-to-r from-transparent via-border
            to-transparent
          `}
          />
        </div>
      </div>
    </article>
  )
}
