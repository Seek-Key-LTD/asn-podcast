import type { Metadata } from 'next'
import Link from 'next/link'
import { notFound } from 'next/navigation'
import { MINDNOTE_REGISTRY, resolveMindnoteInfo } from '@/lib/mindnote'

interface MindnotePageProps {
  params: Promise<{ slug: string }>
}

export async function generateMetadata({ params }: MindnotePageProps): Promise<Metadata> {
  const { slug } = await params
  const mindnote = resolveMindnoteInfo(slug)
  if (!mindnote) {
    return { title: 'Mindnote 课件未找到' }
  }

  return {
    title: `${mindnote.title} · ASN 课件演播室`,
    description: mindnote.subtitle,
  }
}

export default async function MindnoteStandalonePage({ params }: MindnotePageProps) {
  const { slug } = await params
  const currentMindnote = resolveMindnoteInfo(slug)

  if (!currentMindnote) {
    notFound()
  }

  const allEpisodes = Object.values(MINDNOTE_REGISTRY)

  return (
    <div className="flex h-screen w-screen flex-col overflow-hidden bg-[#0b1120] text-slate-100">
      {/* 顶部全景导航栏 */}
      <header className="flex h-14 shrink-0 items-center justify-between border-b border-slate-800 bg-slate-900/95 px-4 backdrop-blur-md">
        <div className="flex items-center gap-3">
          <Link
            href="/"
            className="inline-flex items-center gap-1.5 rounded-lg border border-slate-700 bg-slate-800/80 px-3 py-1.5 text-xs font-semibold text-slate-200 transition-colors hover:border-amber-400 hover:text-amber-300"
          >
            ← 返回 ASN 播客
          </Link>
          <div className="hidden md:block">
            <h1 className="text-sm font-bold text-slate-100 line-clamp-1">
              {currentMindnote.title}
            </h1>
          </div>
        </div>

        {/* 期次切换药丸按钮 */}
        <div className="flex items-center gap-1.5 overflow-x-auto py-1">
          {allEpisodes.map((ep) => {
            const isActive = ep.slug === currentMindnote.slug
            return (
              <Link
                key={ep.slug}
                href={`/mindnote/${ep.slug}`}
                className={`rounded-full px-2.5 py-1 text-xs font-mono font-medium transition-colors ${
                  isActive
                    ? 'border border-amber-500 bg-amber-500/20 text-amber-300'
                    : 'border border-slate-800 bg-slate-800/60 text-slate-400 hover:border-slate-700 hover:text-slate-200'
                }`}
              >
                {ep.slug.toUpperCase()}
              </Link>
            )
          })}
        </div>

        <div className="flex items-center gap-2">
          <a
            href={currentMindnote.url}
            target="_blank"
            rel="noopener noreferrer"
            className="inline-flex items-center gap-1 rounded-lg border border-slate-700 bg-slate-800 px-3 py-1.5 text-xs font-medium text-slate-300 hover:text-white"
          >
            新窗口打开 ↗
          </a>
        </div>
      </header>

      {/* 沉浸式多幕课件舞台 */}
      <main className="flex-1 w-full overflow-hidden bg-[#0b1120]">
        <iframe
          src={currentMindnote.url}
          title={currentMindnote.title}
          className="size-full border-0"
          allow="autoplay; fullscreen; clipboard-write"
          sandbox="allow-scripts allow-same-origin allow-popups allow-forms allow-downloads"
        />
      </main>
    </div>
  )
}
