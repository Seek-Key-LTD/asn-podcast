export interface MindnoteInfo {
  slug: string
  title: string
  subtitle: string
  actsCount: number
  actsRange: string
  url: string
}

export const MINDNOTE_REGISTRY: Record<string, MindnoteInfo> = {
  's01-ep01': {
    slug: 's01-ep01',
    title: '《三更道场》S01·EP01《道名记 · 丹》· 多幕 Mindnote 课件终版',
    subtitle: 'P0 阳台抽烟 → P1《丹朱吟》宣传片 → P1B 定场入棚报号 → P2–P12 全 11 幕鬼谷子手绘黑板与毫秒级字幕',
    actsCount: 11,
    actsRange: 'P0 - P12',
    url: 'https://drupal.capitaltrain.cn/sites/default/files/mindnote/s01-ep01/index.html',
  },
  's01-ep02': {
    slug: 's01-ep02',
    title: '《三更道场》S01·EP02《道名记 · 哗》· 多幕 Mindnote 课件终版',
    subtitle: 'P0 阳台抽烟 → P1《减字木兰花》宣传片 → P1B 定场破题 → P2–P12 全 12 幕鬼谷子手绘黑板',
    actsCount: 12,
    actsRange: 'P0 - P12',
    url: 'https://drupal.capitaltrain.cn/sites/default/files/mindnote/s01-ep02/index.html',
  },
  's01-ep03': {
    slug: 's01-ep03',
    title: '《三更道场》S01·EP03《道名记 · 瑟》· 多幕 Mindnote 课件终版',
    subtitle: '全 13 幕演播（实测精确总时长 02:31:45） · P0 阳台抽烟 → P1 宣传片《醉神赋》 → P2-P13 完整命题推演',
    actsCount: 13,
    actsRange: 'P0 - P13',
    url: 'https://drupal.capitaltrain.cn/sites/default/files/mindnote/s01-ep03/index.html',
  },
  's01-ep04': {
    slug: 's01-ep04',
    title: '《三更道场》S01·EP04《石头记 · 玺》· 多幕 Mindnote 课件终版',
    subtitle: '全 18 幕演播（台本全量 1040 轮次） · P0 阳台抽烟 → P1 宣传片《七律·悼吕文焕》 → P2-P18 传国玉玺物理加密狗',
    actsCount: 18,
    actsRange: 'P0 - P18',
    url: 'https://drupal.capitaltrain.cn/sites/default/files/mindnote/s01-ep04/index.html',
  },
  's01-ep05': {
    slug: 's01-ep05',
    title: '《三更道场》S01·EP05《石头记 · 陨》· 多幕 Mindnote 课件终版',
    subtitle: '全 18 幕演播（台本全量 1132 轮次） · P0 阳台抽烟 → P1 宣传片《第五案 · 瑜亮之争 · 相公砸缸》 → P1B 群贤入棚 → 全 18 幕鬼谷子黑板与动态字幕',
    actsCount: 18,
    actsRange: 'P0 - P18',
    url: 'https://drupal.capitaltrain.cn/sites/default/files/mindnote/s01-ep05/index.html',
  },
  's01-ep06': {
    slug: 's01-ep06',
    title: '《三更道场》S01·EP06《石头记 · 翡》· 18 幕细拆 Mindnote 套件',
    subtitle: '全 18 幕演播 · 每幕独立配大白话标注 Mermaid 总图与 Rough.js 手绘黑板 · 复式记账法医凭证',
    actsCount: 18,
    actsRange: 'P0 - P18',
    url: 'https://drupal.capitaltrain.cn/sites/default/files/mindnote/s01-ep06/index.html',
  },
}

/**
 * 根据剧集 slug / ID 解析对应的 Mindnote 课件元信息。
 * 支持多种形态，如：
 *   - 'sangeng/s01e05' -> s01-ep05
 *   - 's01-ep05' -> s01-ep05
 *   - 's01e05' -> s01-ep05
 *   - 'ep05' -> s01-ep05
 */
export function resolveMindnoteInfo(rawSlug: string): MindnoteInfo | null {
  const normalized = rawSlug.trim().toLowerCase().replace(/_/g, '-')

  if (MINDNOTE_REGISTRY[normalized]) {
    return MINDNOTE_REGISTRY[normalized]
  }

  // 匹配 s01e05 或 s1e5
  const m = normalized.match(/s(\d+)e(\d+)/)
  if (m) {
    const sStr = `s${String(parseInt(m[1], 10)).padStart(2, '0')}`
    const epStr = `ep${String(parseInt(m[2], 10)).padStart(2, '0')}`
    const key = `${sStr}-${epStr}`
    return MINDNOTE_REGISTRY[key] ?? null
  }

  // 匹配 ep05 或 ep5
  const mEp = normalized.match(/ep(\d+)/)
  if (mEp) {
    const epStr = `ep${String(parseInt(mEp[1], 10)).padStart(2, '0')}`
    const key = `s01-${epStr}`
    return MINDNOTE_REGISTRY[key] ?? null
  }

  return null
}
