import type { Podcast, Site } from '@/types/podcast'

const defaultTitle = '鲲鹏志 · 全景视听中枢 (ASN on Air)'
const defaultDescription
  = 'Agentic Social Network 史诗数字长卷巡卷影院 ＋ 讲茶大堂地缘法医学对账 ＋ 三更道场硬核学术闲聊。全景声角色化演播与 1080p/60fps 巡卷母带。'
// 站点规范域名。canonical / RSS / sitemap / JSON-LD 全部由它派生，
// 换域名时只需要改这一处（或设 NEXT_PUBLIC_BASE_URL 覆盖）。
//
// 为什么用 `?.` 兜底而不是直接写 `import.meta.env.X`：
// 主应用由 Vite 构建，`import.meta.env` 会被替换成字面量；但 backend worker
// 是 `wrangler deploy` 用 esbuild 打包的，产物里 `import.meta.env` 原样保留
// （已核对产物）。那个 worker 也 import 了 config.ts，一旦运行时没有这个对象，
// `undefined.NEXT_PUBLIC_BASE_URL` 会在模块加载阶段抛错，整条管线挂掉。
// 加一层可选链，两种构建下都安全。
const configuredBaseUrl = (import.meta as { env?: Record<string, string | undefined> })
  .env
  ?.NEXT_PUBLIC_BASE_URL
const defaultBaseUrl = configuredBaseUrl ?? 'https://podcastplayer.git4ta.fun'

export const podcast: Podcast = {
  base: {
    title: defaultTitle,
    description: defaultDescription,
    link: defaultBaseUrl,
    cover: '/cover.webp',
  },
  hosts: [
    {
      name: '鲲鹏志工作组',
      link: 'https://asn.git4ta.fun',
    },
    {
      name: '十八路主理人',
      link: '#',
    },
  ],
  platforms: [
    {
      id: 'audio_rss',
      name: '全景声播客 RSS',
      link: 'https://asn.git4ta.fun/podcast.xml',
    },
    {
      id: 'video_rss',
      name: '史诗长卷 RSS',
      link: 'https://asn.git4ta.fun/video.xml',
    },
    {
      id: 'spotify',
      name: 'Spotify',
      link: 'https://open.spotify.com/show/30nJY6Llb1bzjnPbkyp8lG',
    },
    {
      id: 'xiaoyuzhou',
      name: '小宇宙',
      link: 'https://namecard.xiaoyuzhoufm.com/fgetn',
    },
  ],
}

export const site: Site = {
  themeColor: 'amber',
  pageSize: 10,
  defaultDescriptionLength: 200,
  seo: {
    siteName: 'Agentic Social Network',
    defaultTitle,
    defaultDescription,
    defaultImage: '/opengraph-image.png',
    twitterHandle: '',
    locale: 'zh_CN',
  },
  favicon: '/favicon.ico',
}

export const externalLinks = {
  github: 'https://github.com/Seek-Key-LTD/asn-podcast',
  rss: 'https://asn.git4ta.fun/podcast.xml',
}

export const credits = {
  acknowledgement: '鲲鹏志工作组出品 · 探索地质变迁、文明掠夺与地缘政治法医学',
}

export const podcastTitle = podcast.base.title
export const podcastDescription = podcast.base.description
