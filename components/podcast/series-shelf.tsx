import type { SeriesForShelf } from '@/lib/db'
import Link from 'next/link'
import { UpcomingSeasons } from '@/components/podcast/upcoming-seasons'
import { formatZhCnUtcDate } from '@/lib/date'

function getSeriesBadge(id: string) {
  if (id === 'handscroll') {
    return {
      label: '🎬 史诗数字长卷 · 1080p 巡卷母带',
      badgeClass: 'bg-rose-500/10 text-rose-400 border-rose-500/30',
    }
  }
  if (id === 'kunpengzhi') {
    return {
      label: '🍵 讲茶大堂 · 地缘法医对账',
      badgeClass: 'bg-amber-500/10 text-amber-400 border-amber-500/30',
    }
  }
  if (id === 'sangeng') {
    return {
      label: '🌙 三更道场 · 硬核学术审计',
      badgeClass: 'bg-indigo-500/10 text-indigo-400 border-indigo-500/30',
    }
  }
  return {
    label: '🎙️ 精选专栏',
    badgeClass: 'bg-theme/10 text-theme border-theme/30',
  }
}

/**
 * 首页的系列专栏货架。
 *
 * 只在首页第 1 页渲染（分页后传 `children` 为 undefined）。
 */
export function SeriesShelf({ series }: { series: SeriesForShelf[] }) {
  if (series.length === 0)
    return null

  return (
    <section className={`
      px-4 pt-8
      md:px-10
      lg:px-20
    `}
    >
      <div className="flex items-center justify-between">
        <h2 className={`
          text-lg font-bold text-foreground
          md:text-xl
        `}
        >
          全景专栏与系列货架
        </h2>
        <span className="text-xs text-muted-foreground font-mono">3 大核心专栏</span>
      </div>
      <ul className={`
        mt-4 grid grid-cols-1 gap-4
        sm:grid-cols-2
        lg:grid-cols-3
      `}
      >
        {series.map((item) => {
          const badge = getSeriesBadge(item.id)
          return (
            <li key={item.id}>
              <Link
                href={`/series/${item.feed_slug}`}
                className={`
                  group relative flex h-full flex-col gap-2.5 rounded-xl border border-border
                  bg-card/70 p-5 backdrop-blur-sm transition-all duration-200
                  hover:border-theme/50 hover:bg-card hover:shadow-lg hover:shadow-theme/5
                `}
              >
                <div className="flex items-center justify-between gap-2">
                  <span className={`inline-flex items-center rounded-full border px-2.5 py-0.5 text-[11px] font-semibold ${badge.badgeClass}`}>
                    {badge.label}
                  </span>
                  <span className="font-mono text-xs text-muted-foreground">
                    {item.episode_count} 集
                  </span>
                </div>
                <span className="text-lg font-bold text-card-foreground group-hover:text-theme transition-colors">
                  {item.title}
                </span>
                <span className="line-clamp-3 text-sm text-muted-foreground leading-relaxed">
                  {item.description}
                </span>
                <span className="mt-auto pt-2 text-xs text-muted-foreground/80 flex items-center justify-between border-t border-border/40">
                  <span>
                    {item.episode_count > 0
                      ? `${item.latest_published_at ? `最近更新 ${formatZhCnUtcDate(item.latest_published_at)}` : ''}`
                      : '筹备中'}
                  </span>
                  <span className="text-theme group-hover:translate-x-0.5 transition-transform font-medium">
                    进入专区 →
                  </span>
                </span>
                {item.upcoming.length > 0 && (
                  <UpcomingSeasons upcoming={item.upcoming} />
                )}
              </Link>
            </li>
          )
        })}
      </ul>
    </section>
  )
}
