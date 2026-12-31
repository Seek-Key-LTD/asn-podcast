'use client'

import type { MindnoteInfo } from '@/lib/mindnote'
import Link from 'next/link'
import { useState } from 'react'
import { resolveHandscrollInfo } from '@/lib/handscroll'

interface MindnoteStageProps {
  mindnote: MindnoteInfo
  defaultExpanded?: boolean
  className?: string
}

export function MindnoteStage({
  mindnote,
  defaultExpanded = true,
  className = '',
}: MindnoteStageProps) {
  const [isExpanded, setIsExpanded] = useState(defaultExpanded)
  const standaloneUrl = `/mindnote/${mindnote.slug}`
  const handscroll = resolveHandscrollInfo(mindnote.slug)

  return (
    <section
      className={`my-8 overflow-hidden rounded-2xl border border-amber-500/30 bg-[#0b1120] shadow-2xl transition-all duration-200 ${className}`}
      aria-label="Mindnote 多幕交互课件演播室"
    >
      {/* 课件顶栏与法医图例 */}
      <header className="flex flex-col gap-3 border-b border-border/40 bg-slate-900/90 px-5 py-4 text-slate-200 backdrop-blur-md">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div className="flex items-center gap-2.5">
            <span className="flex size-7 items-center justify-center rounded-lg bg-amber-500/20 text-base">
              🧠
            </span>
            <div>
              <div className="flex items-center gap-2">
                <h3 className="text-base font-bold text-slate-100">
                  多幕 Mindnote 交互课件 · 鬼谷子黑板对账
                </h3>
                <span className="rounded-full border border-amber-500/30 bg-amber-500/10 px-2.5 py-0.5 text-[11px] font-mono font-semibold text-amber-300">
                  {mindnote.actsRange} 全量演播
                </span>
              </div>
              <p className="line-clamp-1 text-xs text-slate-400 mt-0.5">
                {mindnote.subtitle}
              </p>
            </div>
          </div>

          <div className="flex items-center gap-2">
            <button
              type="button"
              onClick={() => setIsExpanded(prev => !prev)}
              className="inline-flex cursor-pointer items-center gap-1.5 rounded-lg border border-slate-700 bg-slate-800/80 px-3 py-1.5 text-xs font-medium text-slate-200 transition-colors hover:border-amber-400/50 hover:bg-slate-800 hover:text-amber-300"
              aria-expanded={isExpanded}
            >
              {isExpanded ? '收起课件 ▲' : '展开多幕黑板 (P0-P18) ▼'}
            </button>
            <Link
              href={standaloneUrl}
              className="inline-flex items-center gap-1.5 rounded-lg border border-teal-500/30 bg-teal-500/10 px-3 py-1.5 text-xs font-semibold text-teal-300 transition-colors hover:bg-teal-500/20"
              title="进入纯净无干扰全屏课件演播室"
            >
              ⛶ 全屏独立演播室
            </Link>
            <a
              href={mindnote.url}
              target="_blank"
              rel="noopener noreferrer"
              className="hidden sm:inline-flex items-center gap-1 rounded-lg border border-slate-700/60 px-2.5 py-1.5 text-xs text-slate-400 hover:text-slate-200"
              title="在新窗口打开课件"
            >
              课件直达 ↗
            </a>
            {handscroll && (
              <a
                href={handscroll.url}
                target="_blank"
                rel="noopener noreferrer"
                className="hidden sm:inline-flex items-center gap-1 rounded-lg border border-rose-500/40 bg-rose-500/10 px-2.5 py-1.5 text-xs font-medium text-rose-300 hover:bg-rose-500/20"
                title="观摩本案对应数字长卷与极坐标璇玑谱"
              >
                长卷展厅 📜 ↗
              </a>
            )}
          </div>
        </div>

        {/* 图例栏 (Legend) */}
        <div className="flex flex-wrap items-center gap-2 pt-1 text-[11px] text-slate-400">
          <span className="font-semibold text-slate-300">图例：</span>
          <span className="inline-flex items-center gap-1 rounded-full border border-teal-500/20 bg-teal-950/40 px-2.5 py-0.5 text-teal-300">
            <span className="size-2 rounded-full bg-[#0f766e]" /> 命题 / 细胞 (Cell)
          </span>
          <span className="inline-flex items-center gap-1 rounded-full border border-blue-500/20 bg-blue-950/40 px-2.5 py-0.5 text-blue-300">
            <span className="size-2 rounded-[2px] bg-[#1d4ed8]" /> 行动者 / 机构 (Actor)
          </span>
          <span className="inline-flex items-center gap-1 rounded-full border border-amber-500/20 bg-amber-950/40 px-2.5 py-0.5 text-amber-300">
            <span className="size-2.5 rounded-full bg-[#b45309]" /> 母题 / 意象 (Motif)
          </span>
          <span className="inline-flex items-center gap-1 rounded-full border border-rose-500/20 bg-rose-950/40 px-2.5 py-0.5 text-rose-300">
            <span className="size-2 rotate-45 bg-[#b91c1c]" /> 法医推演 / 假说 (Deduction)
          </span>
        </div>
      </header>

      {/* 课件舞台嵌入窗口 */}
      {isExpanded && (
        <div className="relative w-full bg-[#0b1120]">
          <iframe
            src={mindnote.url}
            title={mindnote.title}
            className="h-[680px] w-full border-0 md:h-[760px] lg:h-[820px]"
            loading="lazy"
            allow="autoplay; fullscreen; clipboard-write"
            sandbox="allow-scripts allow-same-origin allow-popups allow-forms allow-downloads"
          />
        </div>
      )}
    </section>
  )
}
