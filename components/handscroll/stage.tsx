'use client'

import type { HandscrollInfo } from '@/lib/handscroll'
import { useState } from 'react'

interface HandscrollStageProps {
  handscroll: HandscrollInfo
  defaultExpanded?: boolean
  className?: string
}

export function HandscrollStage({
  handscroll,
  defaultExpanded = false,
  className = '',
}: HandscrollStageProps) {
  const [isExpanded, setIsExpanded] = useState(defaultExpanded)

  return (
    <div
      className={`my-6 overflow-hidden rounded-2xl border border-rose-500/30 bg-gradient-to-b from-rose-950/20 via-card/80 to-card shadow-2xl backdrop-blur-sm transition-all duration-200 ${className}`}
      aria-label="史诗数字长卷与璇玑谱交互展厅"
    >
      <header className="flex flex-col gap-3 border-b border-rose-500/20 bg-rose-950/30 px-5 py-4 text-slate-200">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div className="flex items-center gap-3">
            <span className="flex size-9 items-center justify-center rounded-xl border border-rose-500/40 bg-rose-500/20 text-lg shadow-inner">
              📜
            </span>
            <div>
              <div className="flex items-center gap-2">
                <h3 className="text-base font-bold text-rose-200">
                  极坐标璇玑谱 · 在线交互长卷展厅
                </h3>
                <span className="rounded-full border border-rose-500/40 bg-rose-500/10 px-2.5 py-0.5 text-[11px] font-mono font-semibold text-rose-300">
                  万像素纯魏碑
                </span>
              </div>
              <p className="line-clamp-1 text-xs text-rose-200/70 mt-0.5">
                {handscroll.desc}
              </p>
            </div>
          </div>

          <div className="flex items-center gap-2">
            <button
              type="button"
              onClick={() => setIsExpanded(prev => !prev)}
              className="inline-flex cursor-pointer items-center gap-1.5 rounded-lg border border-rose-500/30 bg-rose-900/40 px-3 py-1.5 text-xs font-medium text-rose-200 transition-colors hover:border-rose-400/60 hover:bg-rose-900/60 hover:text-white"
              aria-expanded={isExpanded}
            >
              {isExpanded ? '收起长卷 ▲' : '内嵌长卷画框 ▼'}
            </button>
            <a
              href={handscroll.url}
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex items-center gap-1.5 rounded-lg bg-rose-600 px-3.5 py-1.5 text-xs font-semibold text-white shadow-lg shadow-rose-900/50 transition-colors hover:bg-rose-500"
              title="在官方独立全屏展厅打开长卷"
            >
              进入全屏交互展厅 ↗
            </a>
          </div>
        </div>

        <div className="flex flex-wrap items-center gap-3 pt-1 text-[11px] text-rose-300/80">
          <span className="font-semibold text-rose-200">展厅特性：</span>
          <span className="inline-flex items-center gap-1">
            ✨ 楚帛底色与纯魏碑单列垂直流
          </span>
          <span className="inline-flex items-center gap-1">
            ⏱️ 声画交响母钟毫秒联动
          </span>
          <span className="inline-flex items-center gap-1">
            🌌 极坐标二十八宿星历推演
          </span>
        </div>
      </header>

      {isExpanded && (
        <div className="relative w-full bg-black">
          <iframe
            src={handscroll.url}
            title={handscroll.title}
            className="h-[620px] w-full border-0 md:h-[720px] lg:h-[800px]"
            loading="lazy"
            allow="autoplay; fullscreen; clipboard-write"
            sandbox="allow-scripts allow-same-origin allow-popups allow-forms allow-downloads"
          />
        </div>
      )}
    </div>
  )
}
