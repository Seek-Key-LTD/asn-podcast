export interface HandscrollInfo {
  slug: string
  title: string
  desc: string
  url: string
  videoUrl: string
  poster?: string
}

export const HANDSCROLL_REGISTRY: Record<string, HandscrollInfo> = {
  'chashi-wujuefu': {
    slug: 'chashi-wujuefu',
    title: '《茶史五绝赋》十六面转经走马大茶灯 · 四乐章超长卷 (16:03)',
    desc: '独立特别巨献超长数字长卷。34 幅工笔水墨场景配 16 分 03 秒四乐章原声 M4A 与璇玑星盘。',
    url: 'https://asn.git4ta.fun/handscroll/chashi-wujuefu/',
    videoUrl: 'https://astro-drupal.git4ta.fun/handscroll-audio/chashi-wujuefu/full.m4a',
    poster: 'https://asn.git4ta.fun/covers/handscroll/chashi-wujuefu.webp',
  },
  'kunlun-zaitianwen': {
    slug: 'kunlun-zaitianwen',
    title: '《第十二期 · 昆仑再天问》终卷长卷 · 电影巡卷母带',
    desc: '与序言《昆仑天问》首尾呼应，32 幅全景工笔配 05:00 交响母带，第一季《黄道》终卷合龙。',
    url: 'https://asn.git4ta.fun/handscroll/kunlun-zaitianwen/',
    videoUrl: 'https://astro-drupal.git4ta.fun/handscroll-audio/kunlun-zaitianwen/kunlun-zaitianwen.m4a',
    poster: 'https://asn.git4ta.fun/covers/handscroll/kunlun-zaitianwen.webp',
  },
  'kunlun-tianwen': {
    slug: 'kunlun-tianwen',
    title: '《昆仑天问》骚体楚帛全本长卷 · 电影巡卷母带',
    desc: '三大乐章过堂大景，38 列单列垂直流，纯魏碑书风，215 秒交响母钟与极坐标璇玑星历实时驱动。',
    url: 'https://asn.git4ta.fun/handscroll/kunlun-tianwen/',
    videoUrl: 'https://asn.git4ta.fun/handscroll/kunlun-tianwen/video/kunlun-tianwen.mp4',
    poster: 'https://asn.git4ta.fun/covers/handscroll/kunlun-tianwen.webp',
  },
  'case01-dan': {
    slug: 'case01-dan',
    title: '《第一案 · 丹朱吟》数字长卷 · 电影巡卷母带',
    desc: '纯魏碑单列，187秒专属交响母钟与璇玑星盘实时驱动。',
    url: 'https://asn.git4ta.fun/handscroll/case01-dan/',
    videoUrl: 'https://asn.git4ta.fun/handscroll/case01-dan/video/case01-dan.mp4',
    poster: 'https://asn.git4ta.fun/covers/handscroll/case01-dan.webp',
  },
  'case02-huabian': {
    slug: 'case02-huabian',
    title: '《第二期 · 减字木兰花 · 哗变》数字长卷 · 电影巡卷母带',
    desc: '长卷纯魏碑排布，143秒交响母钟与极坐标璇玑星历驱动。',
    url: 'https://asn.git4ta.fun/handscroll/case02-huabian/',
    videoUrl: 'https://asn.git4ta.fun/handscroll/case02-huabian/video/case02-huabian.mp4',
    poster: 'https://asn.git4ta.fun/covers/handscroll/case02-huabian.webp',
  },
  'case03-zuishenfu': {
    slug: 'case03-zuishenfu',
    title: '《第三期 · 醉神赋》数字长卷 · 电影巡卷母带',
    desc: '251秒长卷大曲，唯大醉之后，方见天狼那一抹绝色之红！',
    url: 'https://asn.git4ta.fun/handscroll/case03-zuishenfu/',
    videoUrl: 'https://asn.git4ta.fun/handscroll/case03-zuishenfu/video/case03-zuishenfu.mp4',
    poster: 'https://asn.git4ta.fun/covers/handscroll/case03-zuishenfu.webp',
  },
  'case04-luwenhuan': {
    slug: 'case04-luwenhuan',
    title: '《第四期 · 悼吕文焕 · 历史三峡》数字长卷 · 电影巡卷母带',
    desc: '全景长卷贯通八大分段画卷，纯魏碑单列，164秒璇玑星盘推演宋元鼎革之惨烈气象。',
    url: 'https://asn.git4ta.fun/handscroll/case04-luwenhuan/',
    videoUrl: 'https://asn.git4ta.fun/handscroll/case04-luwenhuan/video/case04-luwenhuan.mp4',
    poster: 'https://asn.git4ta.fun/covers/handscroll/case04-luwenhuan.webp',
  },
  'case05-yuliang': {
    slug: 'case05-yuliang',
    title: '《第五期 · 石头记 · 陨 · 瑜亮之争》数字长卷 · 电影巡卷母带',
    desc: '全卷十六幅巨制底图连缀，255秒解剖晚明财政会计暗码与士大夫集团宿命。',
    url: 'https://asn.git4ta.fun/handscroll/case05-yuliang/',
    videoUrl: 'https://asn.git4ta.fun/handscroll/case05-yuliang/video/case05-yuliang.mp4',
    poster: 'https://asn.git4ta.fun/covers/handscroll/case05-yuliang.webp',
  },
  'case06-zhiliao': {
    slug: 'case06-zhiliao',
    title: '《第六期 · 知了的蝉 · 四大名著朋克》数字长卷 · 电影巡卷母带',
    desc: '纯魏碑书风，143秒交响母钟与极坐标星盘实时共振。',
    url: 'https://asn.git4ta.fun/handscroll/case06-zhiliao/',
    videoUrl: 'https://asn.git4ta.fun/handscroll/case06-zhiliao/video/case06-zhiliao.mp4',
    poster: 'https://asn.git4ta.fun/covers/handscroll/case06-zhiliao.webp',
  },
  'case07-qingbao': {
    slug: 'case07-qingbao',
    title: '《第七期 · 情报见闻录 · 视听与谍影》数字长卷 · 电影巡卷母带',
    desc: '223秒母钟解密近代密电、密码战与冷战地缘地貌背后的信息流动全景。',
    url: 'https://asn.git4ta.fun/handscroll/case07-qingbao/',
    videoUrl: 'https://asn.git4ta.fun/handscroll/case07-qingbao/video/case07-qingbao.mp4',
    poster: 'https://asn.git4ta.fun/covers/handscroll/case07-qingbao.webp',
  },
  'case08-dingfengbo': {
    slug: 'case08-dingfengbo',
    title: '《第八期 · 定风波 · 战后秩序》数字长卷 · 电影巡卷母带',
    desc: '二十幅宏阔画卷展开二战与战后布雷顿森林体系条约设租之全账推演。',
    url: 'https://asn.git4ta.fun/handscroll/case08-dingfengbo/',
    videoUrl: 'https://asn.git4ta.fun/handscroll/case08-dingfengbo/video/case08-dingfengbo.mp4',
    poster: 'https://asn.git4ta.fun/covers/handscroll/case08-dingfengbo.webp',
  },
  'case09-xifengyan': {
    slug: 'case09-xifengyan',
    title: '《第九期 · 满江红 · 西风咽》数字长卷 · 电影巡卷母带',
    desc: '九幅底图过堂大景，230秒九方万字星盘推演地缘决战与意志交锋。',
    url: 'https://asn.git4ta.fun/handscroll/case09-xifengyan/',
    videoUrl: 'https://asn.git4ta.fun/handscroll/case09-xifengyan/video/case09-xifengyan.mp4',
    poster: 'https://asn.git4ta.fun/covers/handscroll/case09-xifengyan.webp',
  },
  'case10-guanxiang': {
    slug: 'case10-guanxiang',
    title: '《第十期 · 列王纪 · 观象》数字长卷 · 电影巡卷母带',
    desc: '观象授时，以通天人之际；二十八宿极坐标璇玑谱运转，213秒重勘华夏观象台几何原点。',
    url: 'https://asn.git4ta.fun/handscroll/case10-guanxiang/',
    videoUrl: 'https://asn.git4ta.fun/handscroll/case10-guanxiang/video/case10-guanxiang.mp4',
    poster: 'https://asn.git4ta.fun/covers/handscroll/case10-guanxiang.webp',
  },
  'case11-kuangtu': {
    slug: 'case11-kuangtu',
    title: '《第十一期 · 致筑基的狂徒 · MLC 大湖文明》数字长卷 · 电影巡卷母带',
    desc: 'A toast to the crazy ones, the rebels, the troublemakers. 纯魏碑书风，207秒璇玑星盘极坐标母钟驱动。',
    url: 'https://asn.git4ta.fun/handscroll/case11-kuangtu/',
    videoUrl: 'https://asn.git4ta.fun/handscroll/case11-kuangtu/video/case11-kuangtu.mp4',
    poster: 'https://asn.git4ta.fun/covers/handscroll/case11-kuangtu.webp',
  },
  'case20-chaowendao': {
    slug: 'case20-chaowendao',
    title: '《第八期 · 短歌行 · 铁幕行（我主沧桑）》数字长卷 · 电影巡卷母带',
    desc: '第八期《双约记 · 铁幕》定场长卷。古法魏碑白文，零标点楚风全景。240秒交响母钟与极坐标璇玑星历驱动。',
    url: 'https://asn.git4ta.fun/handscroll/case20-chaowendao/',
    videoUrl: 'https://asn.git4ta.fun/handscroll/case20-chaowendao/video/case20-chaowendao.mp4',
    poster: 'https://asn.git4ta.fun/covers/handscroll/case20-chaowendao.webp',
  },
  'case30-wuzi': {
    slug: 'case30-wuzi',
    title: '《第三季引导片 · 九州大同 · 五子登科》数字长卷 · 电影巡卷母带',
    desc: '第三季《九州大同》引导画卷。星际大航海，苍山洱海苍洱计划，五子登科天地大同。',
    url: 'https://asn.git4ta.fun/handscroll/case30-wuzi/',
    videoUrl: 'https://asn.git4ta.fun/handscroll/case30-wuzi/video/case30-wuzi.mp4',
    poster: 'https://asn.git4ta.fun/covers/handscroll/case30-wuzi.webp',
  },
  'qiuming-alibi': {
    slug: 'qiuming-alibi',
    title: '《秋明的不在场证明》数字长卷 · 电影巡卷母带',
    desc: '六幅连绵水墨画卷与璇玑星盘联动，138秒解开时空交错的不在场证明。',
    url: 'https://asn.git4ta.fun/handscroll/qiuming-alibi/',
    videoUrl: 'https://asn.git4ta.fun/handscroll/qiuming-alibi/video/qiuming-alibi.mp4',
    poster: 'https://asn.git4ta.fun/covers/handscroll/qiuming-alibi.webp',
  },
}

export const EPISODE_HANDSCROLL_MAP: Record<string, string> = {
  's01e01': 'case01-dan',
  's01e02': 'case02-huabian',
  's01e03': 'case03-zuishenfu',
  's01e04': 'case04-luwenhuan',
  's01e05': 'case05-yuliang',
  's01e06': 'case06-zhiliao',
  's01e07': 'case07-qingbao',
  's01e08': 'case20-chaowendao',
  's01e09': 'case09-xifengyan',
  's01e10': 'case10-guanxiang',
  's01e11': 'case11-kuangtu',
  's01e12': 'kunlun-tianwen',
}

export function resolveHandscrollInfo(rawId: string): HandscrollInfo | null {
  const normalized = rawId.trim().toLowerCase()

  // 1. 直接匹配 handscroll/slug
  if (normalized.startsWith('handscroll/')) {
    const slug = normalized.replace(/^handscroll\//, '')
    return HANDSCROLL_REGISTRY[slug] ?? null
  }

  // 2. 匹配 slug 键值
  if (HANDSCROLL_REGISTRY[normalized]) {
    return HANDSCROLL_REGISTRY[normalized]
  }

  // 3. 匹配音频期次关联的长卷
  const m = normalized.match(/s(\d+)e(\d+)/)
  if (m) {
    const key = `s${String(parseInt(m[1], 10)).padStart(2, '0')}e${String(parseInt(m[2], 10)).padStart(2, '0')}`
    const targetSlug = EPISODE_HANDSCROLL_MAP[key]
    if (targetSlug) {
      return HANDSCROLL_REGISTRY[targetSlug] ?? null
    }
  }

  return null
}
