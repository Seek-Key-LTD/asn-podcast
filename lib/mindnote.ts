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
    actsCount: 14,
    actsRange: 'P0 - P12',
    url: 'https://asn.git4ta.fun/mindnote/s01-ep01/',
  },
  's01-ep02': {
    slug: 's01-ep02',
    title: '《三更道场》S01·EP02《道名记 · 哗》· 多幕 Mindnote 课件终版',
    subtitle: 'P0 阳台抽烟 → P1《减字木兰花》宣传片 → P1B 定场破题 → P2–P11 幕七·幕八·玉德收口',
    actsCount: 13,
    actsRange: 'P0 - P11',
    url: 'https://asn.git4ta.fun/mindnote/s01-ep02/',
  },
  's01-ep03': {
    slug: 's01-ep03',
    title: '《三更道场》S01·EP03《道名记 · 瑟》· 多幕 Mindnote 课件终版',
    subtitle: '全 13 幕演播 · P0 阳台抽烟 → P1 宣传片《醉神赋》 → P2-P9 幕八·长安三万里闭环',
    actsCount: 13,
    actsRange: 'P0 - P9',
    url: 'https://asn.git4ta.fun/mindnote/s01-ep03/',
  },
  's01-ep04': {
    slug: 's01-ep04',
    title: '《三更道场》S01·EP04《石头记 · 玺》· 多幕 Mindnote 课件终版',
    subtitle: '全 23 幕演播（台本全量 1040 轮次） · P0 阳台抽烟 → P1 宣传片《七律·悼吕文焕》 → P2-P21 幕十八·四卦收口温茶',
    actsCount: 23,
    actsRange: 'P0 - P21',
    url: 'https://asn.git4ta.fun/mindnote/s01-ep04/',
  },
  's01-ep05': {
    slug: 's01-ep05',
    title: '《三更道场》S01·EP05《石头记 · 陨》· 多幕 Mindnote 课件终版',
    subtitle: '全 20 幕演播（台本全量 1132 轮次） · P0 阳台抽烟 → P1 宣传片《第五案 · 瑜亮之争 · 相公砸缸》 → P1B 群贤入棚 → 全 18 幕鬼谷子黑板与动态字幕',
    actsCount: 20,
    actsRange: 'P0 - P18',
    url: 'https://asn.git4ta.fun/mindnote/s01-ep05/',
  },
  's01-ep06': {
    slug: 's01-ep06',
    title: '《三更道场》S01·EP06《石头记 · 翡》· 18 幕细拆 Mindnote 套件',
    subtitle: '全 18 幕演播 · P0 阳台抽烟 → P1 宣传片《知了的蝉》 → P2-P16 幕五·三石合龙与老大心态',
    actsCount: 18,
    actsRange: 'P0 - P16',
    url: 'https://asn.git4ta.fun/mindnote/s01-ep06/',
  },
  's01-ep07': {
    slug: 's01-ep07',
    title: '《三更道场》S01·EP07《双约记 · 血酬》· Mindnote 套件',
    subtitle: '全 16 幕演播 · P0 阳台抽烟·上 → P1-P11 散场·夜游宫 · 破窗二战 · 谍影惊雷与麦克斯韦妖',
    actsCount: 16,
    actsRange: 'P0 - P11',
    url: 'https://asn.git4ta.fun/mindnote/s01-ep07/',
  },
  's01-ep08': {
    slug: 's01-ep08',
    title: '《三更道场》S01·EP08《双约记 · 铁幕》· Mindnote 套件',
    subtitle: '全 17 幕演播 · P0 阳台抽烟·总龙骨 → P1 宣传片《房车朝闻道》 → P2-P15 光锥之外的谜语 · 罗布核光与东方自主',
    actsCount: 17,
    actsRange: 'P0 - P15',
    url: 'https://asn.git4ta.fun/mindnote/s01-ep08/',
  },
  's01-ep09': {
    slug: 's01-ep09',
    title: '《三更道场》S01·EP09《双约记 · 回音》· Mindnote 套件',
    subtitle: '全 23 幕演播 · P0 阳台抽烟·法俄/蒙特勒 → P1 宣传片《秋明的不在场证明》 → P2-P17 尾声·双约记卷终合龙',
    actsCount: 23,
    actsRange: 'P0 - P17',
    url: 'https://asn.git4ta.fun/mindnote/s01-ep09/',
  },
  's01-ep10': {
    slug: 's01-ep10',
    title: '《三更道场》S01·EP10《列王纪 · 割席》· Mindnote 套件',
    subtitle: '全 18 幕演播 · P0 阳台抽烟·乐山归来/海贝 → P1 宣传片《列王纪·观象》 → P2-P12 尾声·列王开阵',
    actsCount: 18,
    actsRange: 'P0 - P12',
    url: 'https://asn.git4ta.fun/mindnote/s01-ep10/',
  },
  's01-ep11': {
    slug: 's01-ep11',
    title: '《三更道场》S01·EP11《列王纪 · 筑基》· 交互式 Mindnote 课件',
    subtitle: '全 21 幕演播 · P0 阳台抽烟·番禺五羊/找平 → P1 宣传片《致筑基的狂徒》 → P2-P12 尾声·热盐环流与冰原见',
    actsCount: 21,
    actsRange: 'P0 - P12',
    url: 'https://asn.git4ta.fun/mindnote/s01-ep11/',
  },
  's01-ep12': {
    slug: 's01-ep12',
    title: '《三更道场》S01·EP12《列王纪 · 黄道》· 第一季终卷交互式 Mindnote 课件',
    subtitle: '全 28 幕演播 · P0 阳台抽烟·明年还下雨啊 → P1 宣传片《昆仑再天问》 → P2-P13 彩蛋《卯化为卵》· 第一季终卷大合龙',
    actsCount: 28,
    actsRange: 'P0 - P13',
    url: 'https://asn.git4ta.fun/mindnote/s01-ep12/',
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
