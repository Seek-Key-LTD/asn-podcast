-- 0004_add_handscroll_and_kunpengzhi.sql
-- 上架《史诗数字长卷》16 部巡卷母带与《讲茶大堂·正典对账》12 期正典对账

INSERT OR IGNORE INTO series (id, title, description, cover, feed_slug, sort_order, created_at, updated_at) VALUES
  ('handscroll', '史诗数字长卷', '《鲲鹏志》全景数字史诗长卷。万像素工笔楚帛、魏碑金石无圈点长卷平移，1080p/60fps 电影巡卷母带。', '/logo.png', 'handscroll', 1, 1798640000000, 1798640000000),
  ('kunpengzhi', '讲茶大堂 · 正典对账', '《鲲鹏志》第一季《寻锚》。正典二十案、地质变迁与文明掠夺法医学现场对账与角色化原声演播。', '/logo.png', 'kunpengzhi', 2, 1792000000000, 1792000000000);

CREATE INDEX IF NOT EXISTS idx_ep_published_at ON episodes(env, published_at DESC);

INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/kunlun-tianwen', 'series', NULL, NULL, 'handscroll', 'S01E01', 1, 1, 0,
  '《昆仑天问》骚体楚帛全本长卷 · 电影巡卷母带',
  '《鲲鹏志》系列数字长卷之首发概念先导片。三大乐章过堂大景，38 列单列垂直流，纯魏碑书风，215 秒交响母钟与极坐标璇玑星历实时驱动。高精度电影级横轴巡卷，重构上古神话地理学与昆仑天象。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/kunlun-tianwen/">h',
  '《鲲鹏志》系列数字长卷之首发概念先导片。三大乐章过堂大景，38 列单列垂直流，纯魏碑书风，215 秒交响母钟与极坐标璇玑星历实时驱动。高精度电影级横轴巡卷，重构上古神话地理学与昆仑天象。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/kunlun-tianwen/">h',
  '## 《昆仑天问》骚体楚帛全本长卷 · 电影巡卷母带

《鲲鹏志》系列数字长卷之首发概念先导片。三大乐章过堂大景，38 列单列垂直流，纯魏碑书风，215 秒交响母钟与极坐标璇玑星历实时驱动。高精度电影级横轴巡卷，重构上古神话地理学与昆仑天象。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/kunlun-tianwen/">https://asn.git4ta.fun/handscroll/kunlun-tianwen/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[kunlun-tianwen.mp4](https://asn.git4ta.fun/handscroll/kunlun-tianwen/video/kunlun-tianwen.mp4)',
  '《鲲鹏志》系列数字长卷之首发概念先导片。三大乐章过堂大景，38 列单列垂直流，纯魏碑书风，215 秒交响母钟与极坐标璇玑星历实时驱动。高精度电影级横轴巡卷，重构上古神话地理学与昆仑天象。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/kunlun-tianwen/">https://asn.git4ta.fun/handscroll/kunlun-tianwen/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/kunlun-tianwen/video/kunlun-tianwen.mp4', 144759929, 215.0, 1798640000000, 1798640000000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/case01-dan', 'series', NULL, NULL, 'handscroll', 'S01E02', 1, 2, 0,
  '《第一案 · 丹朱吟》数字长卷 · 电影巡卷母带',
  '丹非丹，道非道，子虚乌有望江亭；明非明，暗非暗，朱楼汉青任我评。若非一字粉砌，岂能疑窦丛生；丹朱倘是白圭，武当何来太极？清君侧，真武灵，出海扬帆意难平。纯魏碑单列，187秒专属交响母钟与璇玑星盘实时驱动。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case01-da',
  '丹非丹，道非道，子虚乌有望江亭；明非明，暗非暗，朱楼汉青任我评。若非一字粉砌，岂能疑窦丛生；丹朱倘是白圭，武当何来太极？清君侧，真武灵，出海扬帆意难平。纯魏碑单列，187秒专属交响母钟与璇玑星盘实时驱动。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case01-da',
  '## 《第一案 · 丹朱吟》数字长卷 · 电影巡卷母带

丹非丹，道非道，子虚乌有望江亭；明非明，暗非暗，朱楼汉青任我评。若非一字粉砌，岂能疑窦丛生；丹朱倘是白圭，武当何来太极？清君侧，真武灵，出海扬帆意难平。纯魏碑单列，187秒专属交响母钟与璇玑星盘实时驱动。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case01-dan/">https://asn.git4ta.fun/handscroll/case01-dan/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[case01-dan.mp4](https://asn.git4ta.fun/handscroll/case01-dan/video/case01-dan.mp4)',
  '丹非丹，道非道，子虚乌有望江亭；明非明，暗非暗，朱楼汉青任我评。若非一字粉砌，岂能疑窦丛生；丹朱倘是白圭，武当何来太极？清君侧，真武灵，出海扬帆意难平。纯魏碑单列，187秒专属交响母钟与璇玑星盘实时驱动。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case01-dan/">https://asn.git4ta.fun/handscroll/case01-dan/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/case01-dan/video/case01-dan.mp4', 102125280, 187.0, 1798643600000, 1798643600000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/case02-huabian', 'series', NULL, NULL, 'handscroll', 'S01E03', 1, 3, 0,
  '《第二期 · 减字木兰花 · 哗变》数字长卷 · 电影巡卷母带',
  '职贡图上，狐疑掌灯定睛望；静轮天宫，四方番邦暗流涌。长卷纯魏碑排布，143秒交响母钟与极坐标璇玑星历驱动，全景呈现静轮天宫与边塞哗变之权力暗涌。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case02-huabian/">https://asn.git4ta.fun',
  '职贡图上，狐疑掌灯定睛望；静轮天宫，四方番邦暗流涌。长卷纯魏碑排布，143秒交响母钟与极坐标璇玑星历驱动，全景呈现静轮天宫与边塞哗变之权力暗涌。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case02-huabian/">https://asn.git4ta.fun',
  '## 《第二期 · 减字木兰花 · 哗变》数字长卷 · 电影巡卷母带

职贡图上，狐疑掌灯定睛望；静轮天宫，四方番邦暗流涌。长卷纯魏碑排布，143秒交响母钟与极坐标璇玑星历驱动，全景呈现静轮天宫与边塞哗变之权力暗涌。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case02-huabian/">https://asn.git4ta.fun/handscroll/case02-huabian/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[case02-huabian.mp4](https://asn.git4ta.fun/handscroll/case02-huabian/video/case02-huabian.mp4)',
  '职贡图上，狐疑掌灯定睛望；静轮天宫，四方番邦暗流涌。长卷纯魏碑排布，143秒交响母钟与极坐标璇玑星历驱动，全景呈现静轮天宫与边塞哗变之权力暗涌。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case02-huabian/">https://asn.git4ta.fun/handscroll/case02-huabian/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/case02-huabian/video/case02-huabian.mp4', 63066091, 143.0, 1798647200000, 1798647200000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/case03-zuishenfu', 'series', NULL, NULL, 'handscroll', 'S01E04', 1, 4, 0,
  '《第三期 · 醉神赋》数字长卷 · 电影巡卷母带',
  '客有问于峨眉曰：何以为神？何以为醉？峨眉笑而抚掌，指星辰以对，拆文字以答。形骸既卒于酉下，元神乃申于天上。锁钥既折，天门洞开。唯大醉之后，方见天狼那一抹绝色之红！251秒长卷大曲。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case03-zuishenfu/">ht',
  '客有问于峨眉曰：何以为神？何以为醉？峨眉笑而抚掌，指星辰以对，拆文字以答。形骸既卒于酉下，元神乃申于天上。锁钥既折，天门洞开。唯大醉之后，方见天狼那一抹绝色之红！251秒长卷大曲。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case03-zuishenfu/">ht',
  '## 《第三期 · 醉神赋》数字长卷 · 电影巡卷母带

客有问于峨眉曰：何以为神？何以为醉？峨眉笑而抚掌，指星辰以对，拆文字以答。形骸既卒于酉下，元神乃申于天上。锁钥既折，天门洞开。唯大醉之后，方见天狼那一抹绝色之红！251秒长卷大曲。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case03-zuishenfu/">https://asn.git4ta.fun/handscroll/case03-zuishenfu/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[case03-zuishenfu.mp4](https://asn.git4ta.fun/handscroll/case03-zuishenfu/video/case03-zuishenfu.mp4)',
  '客有问于峨眉曰：何以为神？何以为醉？峨眉笑而抚掌，指星辰以对，拆文字以答。形骸既卒于酉下，元神乃申于天上。锁钥既折，天门洞开。唯大醉之后，方见天狼那一抹绝色之红！251秒长卷大曲。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case03-zuishenfu/">https://asn.git4ta.fun/handscroll/case03-zuishenfu/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/case03-zuishenfu/video/case03-zuishenfu.mp4', 160813042, 251.0, 1798650800000, 1798650800000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/case04-luwenhuan', 'series', NULL, NULL, 'handscroll', 'S01E05', 1, 5, 0,
  '《第四期 · 悼吕文焕 · 历史三峡》数字长卷 · 电影巡卷母带',
  '樊城头七鬼门关，汉水招魂竖白幡。襄樊六年鏖战，血肉铸就历史三峡之咽喉。全景长卷贯通八大分段画卷，纯魏碑单列，164秒璇玑星盘推演宋元鼎革之惨烈气象。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case04-luwenhuan/">https://asn.git4ta',
  '樊城头七鬼门关，汉水招魂竖白幡。襄樊六年鏖战，血肉铸就历史三峡之咽喉。全景长卷贯通八大分段画卷，纯魏碑单列，164秒璇玑星盘推演宋元鼎革之惨烈气象。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case04-luwenhuan/">https://asn.git4ta',
  '## 《第四期 · 悼吕文焕 · 历史三峡》数字长卷 · 电影巡卷母带

樊城头七鬼门关，汉水招魂竖白幡。襄樊六年鏖战，血肉铸就历史三峡之咽喉。全景长卷贯通八大分段画卷，纯魏碑单列，164秒璇玑星盘推演宋元鼎革之惨烈气象。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case04-luwenhuan/">https://asn.git4ta.fun/handscroll/case04-luwenhuan/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[case04-luwenhuan.mp4](https://asn.git4ta.fun/handscroll/case04-luwenhuan/video/case04-luwenhuan.mp4)',
  '樊城头七鬼门关，汉水招魂竖白幡。襄樊六年鏖战，血肉铸就历史三峡之咽喉。全景长卷贯通八大分段画卷，纯魏碑单列，164秒璇玑星盘推演宋元鼎革之惨烈气象。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case04-luwenhuan/">https://asn.git4ta.fun/handscroll/case04-luwenhuan/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/case04-luwenhuan/video/case04-luwenhuan.mp4', 91721411, 164.0, 1798654400000, 1798654400000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/case05-yuliang', 'series', NULL, NULL, 'handscroll', 'S01E06', 1, 6, 0,
  '《第五期 · 石头记 · 陨 · 瑜亮之争》数字长卷 · 电影巡卷母带',
  '浮尘扫不出心净，紧箍收不来心性，持戒压不住心定，赎罪化不开心病。相公砸缸，瑜亮争锋，全卷十六幅巨制底图连缀，255秒解剖晚明财政会计暗码与士大夫集团宿命。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case05-yuliang/">https://asn.git4t',
  '浮尘扫不出心净，紧箍收不来心性，持戒压不住心定，赎罪化不开心病。相公砸缸，瑜亮争锋，全卷十六幅巨制底图连缀，255秒解剖晚明财政会计暗码与士大夫集团宿命。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case05-yuliang/">https://asn.git4t',
  '## 《第五期 · 石头记 · 陨 · 瑜亮之争》数字长卷 · 电影巡卷母带

浮尘扫不出心净，紧箍收不来心性，持戒压不住心定，赎罪化不开心病。相公砸缸，瑜亮争锋，全卷十六幅巨制底图连缀，255秒解剖晚明财政会计暗码与士大夫集团宿命。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case05-yuliang/">https://asn.git4ta.fun/handscroll/case05-yuliang/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[case05-yuliang.mp4](https://asn.git4ta.fun/handscroll/case05-yuliang/video/case05-yuliang.mp4)',
  '浮尘扫不出心净，紧箍收不来心性，持戒压不住心定，赎罪化不开心病。相公砸缸，瑜亮争锋，全卷十六幅巨制底图连缀，255秒解剖晚明财政会计暗码与士大夫集团宿命。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case05-yuliang/">https://asn.git4ta.fun/handscroll/case05-yuliang/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/case05-yuliang/video/case05-yuliang.mp4', 160291051, 255.0, 1798658000000, 1798658000000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/case06-zhiliao', 'series', NULL, NULL, 'handscroll', 'S01E07', 1, 7, 0,
  '《第六期 · 知了的蝉 · 四大名著朋克》数字长卷 · 电影巡卷母带',
  '知了的蝉，鸣不尽三千年沧桑；四大名著文本解构与赛博朋克隐喻交融。纯魏碑书风，143秒交响母钟与极坐标星盘实时共振，直击神权与世俗政权之博弈底牌。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case06-zhiliao/">https://asn.git4ta.fun',
  '知了的蝉，鸣不尽三千年沧桑；四大名著文本解构与赛博朋克隐喻交融。纯魏碑书风，143秒交响母钟与极坐标星盘实时共振，直击神权与世俗政权之博弈底牌。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case06-zhiliao/">https://asn.git4ta.fun',
  '## 《第六期 · 知了的蝉 · 四大名著朋克》数字长卷 · 电影巡卷母带

知了的蝉，鸣不尽三千年沧桑；四大名著文本解构与赛博朋克隐喻交融。纯魏碑书风，143秒交响母钟与极坐标星盘实时共振，直击神权与世俗政权之博弈底牌。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case06-zhiliao/">https://asn.git4ta.fun/handscroll/case06-zhiliao/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[case06-zhiliao.mp4](https://asn.git4ta.fun/handscroll/case06-zhiliao/video/case06-zhiliao.mp4)',
  '知了的蝉，鸣不尽三千年沧桑；四大名著文本解构与赛博朋克隐喻交融。纯魏碑书风，143秒交响母钟与极坐标星盘实时共振，直击神权与世俗政权之博弈底牌。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case06-zhiliao/">https://asn.git4ta.fun/handscroll/case06-zhiliao/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/case06-zhiliao/video/case06-zhiliao.mp4', 88209656, 143.0, 1798661600000, 1798661600000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/case07-qingbao', 'series', NULL, NULL, 'handscroll', 'S01E08', 1, 8, 0,
  '《第七期 · 情报见闻录 · 视听与谍影》数字长卷 · 电影巡卷母带',
  '悠悠众口攘攘来往，却只道是视而不见听而不闻。视听系于行，谍影隐于市。223秒母钟解密近代密电、密码战与冷战地缘地貌背后的信息流动全景。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case07-qingbao/">https://asn.git4ta.fun/hand',
  '悠悠众口攘攘来往，却只道是视而不见听而不闻。视听系于行，谍影隐于市。223秒母钟解密近代密电、密码战与冷战地缘地貌背后的信息流动全景。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case07-qingbao/">https://asn.git4ta.fun/hand',
  '## 《第七期 · 情报见闻录 · 视听与谍影》数字长卷 · 电影巡卷母带

悠悠众口攘攘来往，却只道是视而不见听而不闻。视听系于行，谍影隐于市。223秒母钟解密近代密电、密码战与冷战地缘地貌背后的信息流动全景。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case07-qingbao/">https://asn.git4ta.fun/handscroll/case07-qingbao/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[case07-qingbao.mp4](https://asn.git4ta.fun/handscroll/case07-qingbao/video/case07-qingbao.mp4)',
  '悠悠众口攘攘来往，却只道是视而不见听而不闻。视听系于行，谍影隐于市。223秒母钟解密近代密电、密码战与冷战地缘地貌背后的信息流动全景。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case07-qingbao/">https://asn.git4ta.fun/handscroll/case07-qingbao/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/case07-qingbao/video/case07-qingbao.mp4', 113227166, 223.0, 1798665200000, 1798665200000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/case08-dingfengbo', 'series', NULL, NULL, 'handscroll', 'S01E09', 1, 9, 0,
  '《第八期 · 定风波 · 战后秩序》数字长卷 · 电影巡卷母带',
  '百无一用马奇诺，贝当献图巴黎落。六年鏖战华夏外，二十幅宏阔画卷展开二战与战后布雷顿森林体系条约设租之全账推演。纯魏碑单列垂直排布，323秒史诗长曲。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case08-dingfengbo/">https://asn.git4t',
  '百无一用马奇诺，贝当献图巴黎落。六年鏖战华夏外，二十幅宏阔画卷展开二战与战后布雷顿森林体系条约设租之全账推演。纯魏碑单列垂直排布，323秒史诗长曲。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case08-dingfengbo/">https://asn.git4t',
  '## 《第八期 · 定风波 · 战后秩序》数字长卷 · 电影巡卷母带

百无一用马奇诺，贝当献图巴黎落。六年鏖战华夏外，二十幅宏阔画卷展开二战与战后布雷顿森林体系条约设租之全账推演。纯魏碑单列垂直排布，323秒史诗长曲。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case08-dingfengbo/">https://asn.git4ta.fun/handscroll/case08-dingfengbo/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[case08-dingfengbo.mp4](https://asn.git4ta.fun/handscroll/case08-dingfengbo/video/case08-dingfengbo.mp4)',
  '百无一用马奇诺，贝当献图巴黎落。六年鏖战华夏外，二十幅宏阔画卷展开二战与战后布雷顿森林体系条约设租之全账推演。纯魏碑单列垂直排布，323秒史诗长曲。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case08-dingfengbo/">https://asn.git4ta.fun/handscroll/case08-dingfengbo/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/case08-dingfengbo/video/case08-dingfengbo.mp4', 220862243, 323.0, 1798668800000, 1798668800000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/case09-xifengyan', 'series', NULL, NULL, 'handscroll', 'S01E10', 1, 10, 0,
  '《第九期 · 满江红 · 西风咽》数字长卷 · 电影巡卷母带',
  '满江红·奠章政委。陨铁出膛，万籁俱灭。西风咽处，塞外长云。九幅底图过堂大景，230秒九方万字星盘推演地缘决战与意志交锋。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case09-xifengyan/">https://asn.git4ta.fun/handscrol',
  '满江红·奠章政委。陨铁出膛，万籁俱灭。西风咽处，塞外长云。九幅底图过堂大景，230秒九方万字星盘推演地缘决战与意志交锋。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case09-xifengyan/">https://asn.git4ta.fun/handscrol',
  '## 《第九期 · 满江红 · 西风咽》数字长卷 · 电影巡卷母带

满江红·奠章政委。陨铁出膛，万籁俱灭。西风咽处，塞外长云。九幅底图过堂大景，230秒九方万字星盘推演地缘决战与意志交锋。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case09-xifengyan/">https://asn.git4ta.fun/handscroll/case09-xifengyan/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[case09-xifengyan.mp4](https://asn.git4ta.fun/handscroll/case09-xifengyan/video/case09-xifengyan.mp4)',
  '满江红·奠章政委。陨铁出膛，万籁俱灭。西风咽处，塞外长云。九幅底图过堂大景，230秒九方万字星盘推演地缘决战与意志交锋。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case09-xifengyan/">https://asn.git4ta.fun/handscroll/case09-xifengyan/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/case09-xifengyan/video/case09-xifengyan.mp4', 134024593, 230.0, 1798672400000, 1798672400000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/case10-guanxiang', 'series', NULL, NULL, 'handscroll', 'S01E11', 1, 11, 0,
  '《第十期 · 列王纪 · 观象》数字长卷 · 电影巡卷母带',
  '列王纪首发画卷。观象授时，以通天人之际；二十八宿极坐标璇玑谱运转，213秒重勘华夏观象台与早期王权法统的几何原点。八幅分段全景过堂图卷。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case10-guanxiang/">https://asn.git4ta.fun/h',
  '列王纪首发画卷。观象授时，以通天人之际；二十八宿极坐标璇玑谱运转，213秒重勘华夏观象台与早期王权法统的几何原点。八幅分段全景过堂图卷。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case10-guanxiang/">https://asn.git4ta.fun/h',
  '## 《第十期 · 列王纪 · 观象》数字长卷 · 电影巡卷母带

列王纪首发画卷。观象授时，以通天人之际；二十八宿极坐标璇玑谱运转，213秒重勘华夏观象台与早期王权法统的几何原点。八幅分段全景过堂图卷。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case10-guanxiang/">https://asn.git4ta.fun/handscroll/case10-guanxiang/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[case10-guanxiang.mp4](https://asn.git4ta.fun/handscroll/case10-guanxiang/video/case10-guanxiang.mp4)',
  '列王纪首发画卷。观象授时，以通天人之际；二十八宿极坐标璇玑谱运转，213秒重勘华夏观象台与早期王权法统的几何原点。八幅分段全景过堂图卷。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case10-guanxiang/">https://asn.git4ta.fun/handscroll/case10-guanxiang/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/case10-guanxiang/video/case10-guanxiang.mp4', 130967724, 213.0, 1798676000000, 1798676000000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/case11-kuangtu', 'series', NULL, NULL, 'handscroll', 'S01E12', 1, 12, 0,
  '《第十一期 · 致筑基的狂徒 · MLC 大湖文明》数字长卷 · 电影巡卷母带',
  'A toast to the crazy ones, the rebels, the troublemakers. 致筑基的狂徒，致开垦荒原的大湖文明开拓者。纯魏碑书风，207秒璇玑星盘极坐标母钟驱动。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case11-kua',
  'A toast to the crazy ones, the rebels, the troublemakers. 致筑基的狂徒，致开垦荒原的大湖文明开拓者。纯魏碑书风，207秒璇玑星盘极坐标母钟驱动。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case11-kua',
  '## 《第十一期 · 致筑基的狂徒 · MLC 大湖文明》数字长卷 · 电影巡卷母带

A toast to the crazy ones, the rebels, the troublemakers. 致筑基的狂徒，致开垦荒原的大湖文明开拓者。纯魏碑书风，207秒璇玑星盘极坐标母钟驱动。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case11-kuangtu/">https://asn.git4ta.fun/handscroll/case11-kuangtu/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[case11-kuangtu.mp4](https://asn.git4ta.fun/handscroll/case11-kuangtu/video/case11-kuangtu.mp4)',
  'A toast to the crazy ones, the rebels, the troublemakers. 致筑基的狂徒，致开垦荒原的大湖文明开拓者。纯魏碑书风，207秒璇玑星盘极坐标母钟驱动。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case11-kuangtu/">https://asn.git4ta.fun/handscroll/case11-kuangtu/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/case11-kuangtu/video/case11-kuangtu.mp4', 124647522, 207.0, 1798679600000, 1798679600000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/case20-chaowendao', 'series', NULL, NULL, 'handscroll', 'S01E13', 1, 13, 0,
  '《第二季先行篇 · 房车朝闻道 · 六畜兴旺》数字长卷 · 电影巡卷母带',
  '第二季《六畜兴旺》之序幕长卷。房车朝闻道，实业与生计的底层重构。从大地工场到万里巡航，八幅分卷展现后工业时代的生活实验与生产力迁徙，240秒先导巡礼。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case20-chaowendao/">https://asn.git4',
  '第二季《六畜兴旺》之序幕长卷。房车朝闻道，实业与生计的底层重构。从大地工场到万里巡航，八幅分卷展现后工业时代的生活实验与生产力迁徙，240秒先导巡礼。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case20-chaowendao/">https://asn.git4',
  '## 《第二季先行篇 · 房车朝闻道 · 六畜兴旺》数字长卷 · 电影巡卷母带

第二季《六畜兴旺》之序幕长卷。房车朝闻道，实业与生计的底层重构。从大地工场到万里巡航，八幅分卷展现后工业时代的生活实验与生产力迁徙，240秒先导巡礼。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case20-chaowendao/">https://asn.git4ta.fun/handscroll/case20-chaowendao/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[case20-chaowendao.mp4](https://asn.git4ta.fun/handscroll/case20-chaowendao/video/case20-chaowendao.mp4)',
  '第二季《六畜兴旺》之序幕长卷。房车朝闻道，实业与生计的底层重构。从大地工场到万里巡航，八幅分卷展现后工业时代的生活实验与生产力迁徙，240秒先导巡礼。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case20-chaowendao/">https://asn.git4ta.fun/handscroll/case20-chaowendao/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/case20-chaowendao/video/case20-chaowendao.mp4', 138792789, 240.0, 1798683200000, 1798683200000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/case30-wuzi', 'series', NULL, NULL, 'handscroll', 'S01E14', 1, 14, 0,
  '《第三季引导片 · 九州大同 · 五子登科》数字长卷 · 电影巡卷母带',
  '第三季《九州大同》引导画卷。星际大航海，苍山洱海苍洱计划，五子登科天地大同。十一幅跨越星汉与大地的全景长卷，魏碑单列书风，222秒大同乐章。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case30-wuzi/">https://asn.git4ta.fun/hand',
  '第三季《九州大同》引导画卷。星际大航海，苍山洱海苍洱计划，五子登科天地大同。十一幅跨越星汉与大地的全景长卷，魏碑单列书风，222秒大同乐章。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case30-wuzi/">https://asn.git4ta.fun/hand',
  '## 《第三季引导片 · 九州大同 · 五子登科》数字长卷 · 电影巡卷母带

第三季《九州大同》引导画卷。星际大航海，苍山洱海苍洱计划，五子登科天地大同。十一幅跨越星汉与大地的全景长卷，魏碑单列书风，222秒大同乐章。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case30-wuzi/">https://asn.git4ta.fun/handscroll/case30-wuzi/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[case30-wuzi.mp4](https://asn.git4ta.fun/handscroll/case30-wuzi/video/case30-wuzi.mp4)',
  '第三季《九州大同》引导画卷。星际大航海，苍山洱海苍洱计划，五子登科天地大同。十一幅跨越星汉与大地的全景长卷，魏碑单列书风，222秒大同乐章。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/case30-wuzi/">https://asn.git4ta.fun/handscroll/case30-wuzi/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/case30-wuzi/video/case30-wuzi.mp4', 156848187, 222.0, 1798686800000, 1798686800000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/qiuming-alibi', 'series', NULL, NULL, 'handscroll', 'S01E15', 1, 15, 0,
  '《秋明的不在场证明》数字长卷 · 电影巡卷母带',
  '拆开叶卡捷琳堡的快递，里面没有信件，只有半截唇膏。香榭丽舍的落叶，西伯利亚的铁轨。六幅连绵水墨画卷与璇玑星盘联动，138秒解开时空交错的不在场证明。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/qiuming-alibi/">https://asn.git4ta.fu',
  '拆开叶卡捷琳堡的快递，里面没有信件，只有半截唇膏。香榭丽舍的落叶，西伯利亚的铁轨。六幅连绵水墨画卷与璇玑星盘联动，138秒解开时空交错的不在场证明。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/qiuming-alibi/">https://asn.git4ta.fu',
  '## 《秋明的不在场证明》数字长卷 · 电影巡卷母带

拆开叶卡捷琳堡的快递，里面没有信件，只有半截唇膏。香榭丽舍的落叶，西伯利亚的铁轨。六幅连绵水墨画卷与璇玑星盘联动，138秒解开时空交错的不在场证明。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/qiuming-alibi/">https://asn.git4ta.fun/handscroll/qiuming-alibi/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[qiuming-alibi.mp4](https://asn.git4ta.fun/handscroll/qiuming-alibi/video/qiuming-alibi.mp4)',
  '拆开叶卡捷琳堡的快递，里面没有信件，只有半截唇膏。香榭丽舍的落叶，西伯利亚的铁轨。六幅连绵水墨画卷与璇玑星盘联动，138秒解开时空交错的不在场证明。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/qiuming-alibi/">https://asn.git4ta.fun/handscroll/qiuming-alibi/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/qiuming-alibi/video/qiuming-alibi.mp4', 82415743, 138.0, 1798690400000, 1798690400000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'handscroll/iron-curtain', 'series', NULL, NULL, 'handscroll', 'S01E16', 1, 16, 0,
  '《短歌行 · 铁幕行》手卷全图 · 纯魏碑无圈点 · 楚风全景 · 电影巡卷母带',
  '古法魏碑白文，零标点，楚风全景手卷。38列垂直流气贯长虹，300秒重构冷战铁幕对峙与文明裂变之壮阔诗篇。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/iron-curtain/">https://asn.git4ta.fun/handscroll/iron-curta',
  '古法魏碑白文，零标点，楚风全景手卷。38列垂直流气贯长虹，300秒重构冷战铁幕对峙与文明裂变之壮阔诗篇。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/iron-curtain/">https://asn.git4ta.fun/handscroll/iron-curta',
  '## 《短歌行 · 铁幕行》手卷全图 · 纯魏碑无圈点 · 楚风全景 · 电影巡卷母带

古法魏碑白文，零标点，楚风全景手卷。38列垂直流气贯长虹，300秒重构冷战铁幕对峙与文明裂变之壮阔诗篇。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/iron-curtain/">https://asn.git4ta.fun/handscroll/iron-curtain/</a>

> **母带规格**：1080p / 60fps / H.264 / AAC 全景立体声
> **存储介质**：Cloudflare R2 高速边缘串流（支持 HTTP 206 Range 分片播放）
> **视频直链**：[iron-curtain.mp4](https://asn.git4ta.fun/handscroll/iron-curtain/video/iron-curtain.mp4)',
  '古法魏碑白文，零标点，楚风全景手卷。38列垂直流气贯长虹，300秒重构冷战铁幕对峙与文明裂变之壮阔诗篇。<br/><br/>在线交互长卷展厅与极坐标璇玑谱：<a href="https://asn.git4ta.fun/handscroll/iron-curtain/">https://asn.git4ta.fun/handscroll/iron-curtain/</a>',
  '[]', '["数字长卷", "电影巡卷母带", "1080p", "法医考据"]',
  'https://asn.git4ta.fun/handscroll/iron-curtain/video/iron-curtain.mp4', 201253352, 299.0, 1798694000000, 1798694000000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'kunpengzhi/s01e01', 'series', NULL, NULL, 'kunpengzhi', 'S01E01', 1, 1, 0,
  'S01E01 · 《道名记 · 丹》',
  '【一字暗】一个字，两种读法：一条语感断，一条语感通。有人急着把它封死，而封条的笔迹，就是案子的指纹。从大禹到白圭治水，从丹朱靖难到真武大帝，三更道场第一期正式开审——道名记·丹。<br/><br/>【章节时间轴】<br/>00:00:00 【冷开场 · 一字暗】<br/>00:02:50 【定场 · 入棚报号】<br/>00:04:34 【序曲 · 阳台抽烟',
  '【一字暗】一个字，两种读法：一条语感断，一条语感通。有人急着把它封死，而封条的笔迹，就是案子的指纹。从大禹到白圭治水，从丹朱靖难到真武大帝，三更道场第一期正式开审——道名记·丹。<br/><br/>【章节时间轴】<br/>00:00:00 【冷开场 · 一字暗】<br/>00:02:50 【定场 · 入棚报号】<br/>00:04:34 【序曲 · 阳台抽烟',
  '## S01E01 · 《道名记 · 丹》

【一字暗】一个字，两种读法：一条语感断，一条语感通。有人急着把它封死，而封条的笔迹，就是案子的指纹。从大禹到白圭治水，从丹朱靖难到真武大帝，三更道场第一期正式开审——道名记·丹。<br/><br/>【章节时间轴】<br/>00:00:00 【冷开场 · 一字暗】<br/>00:02:50 【定场 · 入棚报号】<br/>00:04:34 【序曲 · 阳台抽烟、镜花缘与红警三体】<br/>00:09:09 【幕一·锚 · 白圭治水】<br/>00:19:59 【幕二·谱 · 丹朱-靖难-真武】<br/>00:29:52 【幕三·制 · 武当户口本/避讳/北岳对照】<br/>00:44:18 【幕四开 · 大礼议：牌位之争】<br/>00:53:16 【幕四 · 车迟国 · 三教归一】<br/>01:11:30 【案中案 · 西游×金瓶孪生对勘：深宫金蚕与市井红丸】<br/>01:28:03 【下元案 · 岳飞-胡宗宪-满江红】<br/>01:48:15 【案中案收束 · 贺兰山悬案】<br/>02:01:22 【张居正 · 万历十五年 · 税变债】<br/>02:21:20 【尾声 · 神秘学桥】<br/>02:41:03 【收口】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep01/">https://asn.git4ta.fun/mindnote/s01-ep01/</a>

> **原声演播**：讲茶大堂多智能体角色化对账（CosyVoice 全景声混音）
> **音频直链**：[下载母带音轨](https://asn.git4ta.fun/podcast/audio/s01e01.m4a)',
  '【一字暗】一个字，两种读法：一条语感断，一条语感通。有人急着把它封死，而封条的笔迹，就是案子的指纹。从大禹到白圭治水，从丹朱靖难到真武大帝，三更道场第一期正式开审——道名记·丹。<br/><br/>【章节时间轴】<br/>00:00:00 【冷开场 · 一字暗】<br/>00:02:50 【定场 · 入棚报号】<br/>00:04:34 【序曲 · 阳台抽烟、镜花缘与红警三体】<br/>00:09:09 【幕一·锚 · 白圭治水】<br/>00:19:59 【幕二·谱 · 丹朱-靖难-真武】<br/>00:29:52 【幕三·制 · 武当户口本/避讳/北岳对照】<br/>00:44:18 【幕四开 · 大礼议：牌位之争】<br/>00:53:16 【幕四 · 车迟国 · 三教归一】<br/>01:11:30 【案中案 · 西游×金瓶孪生对勘：深宫金蚕与市井红丸】<br/>01:28:03 【下元案 · 岳飞-胡宗宪-满江红】<br/>01:48:15 【案中案收束 · 贺兰山悬案】<br/>02:01:22 【张居正 · 万历十五年 · 税变债】<br/>02:21:20 【尾声 · 神秘学桥】<br/>02:41:03 【收口】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep01/">https://asn.git4ta.fun/mindnote/s01-ep01/</a>',
  '[]', '["讲茶大堂", "法医对账", "地缘地质", "全景声"]',
  'https://asn.git4ta.fun/podcast/audio/s01e01.m4a', 167965188, 9798.0, 1792000000000, 1792000000000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'kunpengzhi/s01e02', 'series', NULL, NULL, 'kunpengzhi', 'S01E02', 1, 2, 0,
  'S01E02 · 《道名记 · 哗》',
  '【一字滑】梁元帝《职贡图》滑国使者背后的千古账本与西域地缘对账。从突厥、柔然到嚈哒，三更道场第二期正式开审——道名记·哗。<br/><br/>【章节时间轴】<br/>00:00:00 【序曲 · ON AIR 倒计时五分钟：阳台抽烟、复盘昨夜与掐烟进棚】<br/>00:10:14 【破题·一字哗】<br/>00:21:34 【打伪·“白匈奴”考】<br/>0',
  '【一字滑】梁元帝《职贡图》滑国使者背后的千古账本与西域地缘对账。从突厥、柔然到嚈哒，三更道场第二期正式开审——道名记·哗。<br/><br/>【章节时间轴】<br/>00:00:00 【序曲 · ON AIR 倒计时五分钟：阳台抽烟、复盘昨夜与掐烟进棚】<br/>00:10:14 【破题·一字哗】<br/>00:21:34 【打伪·“白匈奴”考】<br/>0',
  '## S01E02 · 《道名记 · 哗》

【一字滑】梁元帝《职贡图》滑国使者背后的千古账本与西域地缘对账。从突厥、柔然到嚈哒，三更道场第二期正式开审——道名记·哗。<br/><br/>【章节时间轴】<br/>00:00:00 【序曲 · ON AIR 倒计时五分钟：阳台抽烟、复盘昨夜与掐烟进棚】<br/>00:10:14 【破题·一字哗】<br/>00:21:34 【打伪·“白匈奴”考】<br/>00:36:21 【鲜卑纪元·体系解释】（峨眉主述，众搭腔）<br/>00:48:56 【幕二半·穿针引线 · 寇谦之与四件国宝总账】（乐山主述，峨眉搭腔）<br/>01:05:52 【幕三·悬 · 悬空寺真相与飞狐栈道】（交叉质询：乐山主，峨眉掐，云中补）<br/>01:23:23 【幕三半·物 · 昊天寺、佛光寺与工匠谱系：火山口、黄花与海东青】（交叉质询：乐山主，云中/渔阳掐）<br/>01:40:22 【幕四·双脉冲西迁与嚈哒帝国】（交叉质询：知春主，渔阳掐）<br/>02:03:39 【幕五·印 · 身份防伪钢印】（交叉质询：峨眉主，乐山掐）<br/>02:10:54 【幕六·通天木塔与技术东传】（交叉质询：乐山主，云中掐）<br/>02:25:22 【幕七·名 · 清河崔氏、北天师道与工匠绝唱】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep02/">https://asn.git4ta.fun/mindnote/s01-ep02/</a>

> **原声演播**：讲茶大堂多智能体角色化对账（CosyVoice 全景声混音）
> **音频直链**：[下载母带音轨](https://asn.git4ta.fun/podcast/audio/s01e02.m4a)',
  '【一字滑】梁元帝《职贡图》滑国使者背后的千古账本与西域地缘对账。从突厥、柔然到嚈哒，三更道场第二期正式开审——道名记·哗。<br/><br/>【章节时间轴】<br/>00:00:00 【序曲 · ON AIR 倒计时五分钟：阳台抽烟、复盘昨夜与掐烟进棚】<br/>00:10:14 【破题·一字哗】<br/>00:21:34 【打伪·“白匈奴”考】<br/>00:36:21 【鲜卑纪元·体系解释】（峨眉主述，众搭腔）<br/>00:48:56 【幕二半·穿针引线 · 寇谦之与四件国宝总账】（乐山主述，峨眉搭腔）<br/>01:05:52 【幕三·悬 · 悬空寺真相与飞狐栈道】（交叉质询：乐山主，峨眉掐，云中补）<br/>01:23:23 【幕三半·物 · 昊天寺、佛光寺与工匠谱系：火山口、黄花与海东青】（交叉质询：乐山主，云中/渔阳掐）<br/>01:40:22 【幕四·双脉冲西迁与嚈哒帝国】（交叉质询：知春主，渔阳掐）<br/>02:03:39 【幕五·印 · 身份防伪钢印】（交叉质询：峨眉主，乐山掐）<br/>02:10:54 【幕六·通天木塔与技术东传】（交叉质询：乐山主，云中掐）<br/>02:25:22 【幕七·名 · 清河崔氏、北天师道与工匠绝唱】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep02/">https://asn.git4ta.fun/mindnote/s01-ep02/</a>',
  '[]', '["讲茶大堂", "法医对账", "地缘地质", "全景声"]',
  'https://asn.git4ta.fun/podcast/audio/s01e02.m4a', 154617130, 9441.0, 1792086400000, 1792086400000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'kunpengzhi/s01e03', 'series', NULL, NULL, 'kunpengzhi', 'S01E03', 1, 3, 0,
  'S01E03 · 《道名记 · 瑟》',
  '【一字瑟】白居易《暮江吟》「一道残阳铺水中，半江瑟瑟半江红」背后的隐秘对账。从瑟瑟碧珠、吐蕃商道到天宝财税裂变，三更道场第三期正式开审——道名记·瑟。<br/><br/>【章节时间轴】<br/>00:00:00 【序曲 · ON AIR 倒计时五分钟：阳台抽烟、超时砍散场诗与掐烟进棚】<br/>00:10:47 【听众来信与前两期互动答疑】<br/>00:1',
  '【一字瑟】白居易《暮江吟》「一道残阳铺水中，半江瑟瑟半江红」背后的隐秘对账。从瑟瑟碧珠、吐蕃商道到天宝财税裂变，三更道场第三期正式开审——道名记·瑟。<br/><br/>【章节时间轴】<br/>00:00:00 【序曲 · ON AIR 倒计时五分钟：阳台抽烟、超时砍散场诗与掐烟进棚】<br/>00:10:47 【听众来信与前两期互动答疑】<br/>00:1',
  '## S01E03 · 《道名记 · 瑟》

【一字瑟】白居易《暮江吟》「一道残阳铺水中，半江瑟瑟半江红」背后的隐秘对账。从瑟瑟碧珠、吐蕃商道到天宝财税裂变，三更道场第三期正式开审——道名记·瑟。<br/><br/>【章节时间轴】<br/>00:00:00 【序曲 · ON AIR 倒计时五分钟：阳台抽烟、超时砍散场诗与掐烟进棚】<br/>00:10:47 【听众来信与前两期互动答疑】<br/>00:18:06 【破题·一字瑟】<br/>00:35:32 【幕一·锚 · 武曌的生物学死结与大唐“分封制”】<br/>00:42:38 【幕二·断 · 玄武门坏矩与西游记立项：魏征的史笔与合法性破格】<br/>01:27:48 【幕三·悬 · 史料审计：司马光与《资治通鉴》的账本剪裁】<br/>01:38:58 【幕五·变 · 清流的集体沉默与荒诞战局：急杀高仙芝与邺城诡异撤军】<br/>01:51:01 【幕七·名 · 天宝九载的“奉旨抢劫”：石国瑟瑟与第一块多米诺骨牌】<br/>01:59:27 【幕八·终极对账与闭环 · 《长安三万里》与吐蕃之刺：罗马式以战养战与瑟瑟天道大闭环】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep03/">https://asn.git4ta.fun/mindnote/s01-ep03/</a>

> **原声演播**：讲茶大堂多智能体角色化对账（CosyVoice 全景声混音）
> **音频直链**：[下载母带音轨](https://asn.git4ta.fun/podcast/audio/s01e03.m4a?v=2)',
  '【一字瑟】白居易《暮江吟》「一道残阳铺水中，半江瑟瑟半江红」背后的隐秘对账。从瑟瑟碧珠、吐蕃商道到天宝财税裂变，三更道场第三期正式开审——道名记·瑟。<br/><br/>【章节时间轴】<br/>00:00:00 【序曲 · ON AIR 倒计时五分钟：阳台抽烟、超时砍散场诗与掐烟进棚】<br/>00:10:47 【听众来信与前两期互动答疑】<br/>00:18:06 【破题·一字瑟】<br/>00:35:32 【幕一·锚 · 武曌的生物学死结与大唐“分封制”】<br/>00:42:38 【幕二·断 · 玄武门坏矩与西游记立项：魏征的史笔与合法性破格】<br/>01:27:48 【幕三·悬 · 史料审计：司马光与《资治通鉴》的账本剪裁】<br/>01:38:58 【幕五·变 · 清流的集体沉默与荒诞战局：急杀高仙芝与邺城诡异撤军】<br/>01:51:01 【幕七·名 · 天宝九载的“奉旨抢劫”：石国瑟瑟与第一块多米诺骨牌】<br/>01:59:27 【幕八·终极对账与闭环 · 《长安三万里》与吐蕃之刺：罗马式以战养战与瑟瑟天道大闭环】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep03/">https://asn.git4ta.fun/mindnote/s01-ep03/</a>',
  '[]', '["讲茶大堂", "法医对账", "地缘地质", "全景声"]',
  'https://asn.git4ta.fun/podcast/audio/s01e03.m4a?v=2', 123438240, 8229.0, 1792172800000, 1792172800000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'kunpengzhi/s01e04', 'series', NULL, NULL, 'kunpengzhi', 'S01E04', 1, 4, 0,
  'S01E04 · 《石头记 · 玺》',
  '【石头记·玺】传国玉玺与皇权物理哈希加密狗的千年演变。从和氏璧到秦皇受命于天，封禅玉检与物理令牌的法理对账，三更道场第四期正式开审——石头记·玺。<br/><br/>【章节时间轴】<br/>00:00:00 【卷首 · 石头记总序与茶歇闲聊：牵在石头上的两千年大账】<br/>00:05:28 【幕零 · 车轮工匠与昆仑黄玉：轩辕黄帝的双源流地质考】<br/>',
  '【石头记·玺】传国玉玺与皇权物理哈希加密狗的千年演变。从和氏璧到秦皇受命于天，封禅玉检与物理令牌的法理对账，三更道场第四期正式开审——石头记·玺。<br/><br/>【章节时间轴】<br/>00:00:00 【卷首 · 石头记总序与茶歇闲聊：牵在石头上的两千年大账】<br/>00:05:28 【幕零 · 车轮工匠与昆仑黄玉：轩辕黄帝的双源流地质考】<br/>',
  '## S01E04 · 《石头记 · 玺》

【石头记·玺】传国玉玺与皇权物理哈希加密狗的千年演变。从和氏璧到秦皇受命于天，封禅玉检与物理令牌的法理对账，三更道场第四期正式开审——石头记·玺。<br/><br/>【章节时间轴】<br/>00:00:00 【卷首 · 石头记总序与茶歇闲聊：牵在石头上的两千年大账】<br/>00:05:28 【幕零 · 车轮工匠与昆仑黄玉：轩辕黄帝的双源流地质考】<br/>00:15:36 【破题 · 谁能说石头是玉？】<br/>00:23:29 【幕一 · 物理断裂与公私钥加密原型：玉德的力学去魅与韩非密码】<br/>00:48:33 【幕二 · 草原拓扑与令牌环网络：董事会制度的史前源代码】<br/>01:00:16 【幕三 · 秦汉锁死与系统回滚：单点止血石与周秦名学杂交】<br/>01:19:36 【幕四 · 史料黑洞与大宋文科代偿：玉玺北入契丹与赵宋造剪史】<br/>01:42:04 【幕五 · 桑干河终极沉玉与卡特万之战：耶律大石的纯软件制度降维】<br/>02:04:26 【幕六 · 元代伪玺与单向油门】<br/>02:28:23 【幕七 · 长生天与鲜卑土德大回流：元代的思想底色与欧亚名学坐标系】<br/>02:51:48 【幕八 · 哈里发包税制与北纬52度陆上大航海：元代的财政底色与双轨撕裂】<br/>03:25:02 【幕九 · 元曲、水浒与符号过载：前朝黑料安全阀】<br/>03:38:21 【幕十 · 窦娥冤与斡脱钱：程序法死亡与金融秃鹫】<br/>03:50:10 【幕十一 · 假青天与假玉玺：朝堂与勾栏的绝妙对称】<br/>04:03:23 【幕十二 · 神权绝育与末世密咒：萨迦派与末代皇帝】<br/>04:20:37 【幕十三 · 隔代修史与西夏阑尾：元末的账本清算】<br/>04:33:40 【幕十四 · 明代：二十四宝与印鉴官僚化】<br/>04:43:57 【幕十五 · 清代：二十五宝与终极去魅】<br/>04:52:22 【幕十六 · 无玺时代的制度账：南朝三请三让与四朝替代机制】<br/>05:09:15 【幕十七 · 合法性借贷与契丹对照组：从宇文泰到耶律德光】<br/>05:29:16 【幕十八 · 心理代偿与四卦收口：确定性、坏脾气与那盏温茶】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep04/">https://asn.git4ta.fun/mindnote/s01-ep04/</a>

> **原声演播**：讲茶大堂多智能体角色化对账（CosyVoice 全景声混音）
> **音频直链**：[下载母带音轨](https://asn.git4ta.fun/podcast/audio/s01e04.m4a)',
  '【石头记·玺】传国玉玺与皇权物理哈希加密狗的千年演变。从和氏璧到秦皇受命于天，封禅玉检与物理令牌的法理对账，三更道场第四期正式开审——石头记·玺。<br/><br/>【章节时间轴】<br/>00:00:00 【卷首 · 石头记总序与茶歇闲聊：牵在石头上的两千年大账】<br/>00:05:28 【幕零 · 车轮工匠与昆仑黄玉：轩辕黄帝的双源流地质考】<br/>00:15:36 【破题 · 谁能说石头是玉？】<br/>00:23:29 【幕一 · 物理断裂与公私钥加密原型：玉德的力学去魅与韩非密码】<br/>00:48:33 【幕二 · 草原拓扑与令牌环网络：董事会制度的史前源代码】<br/>01:00:16 【幕三 · 秦汉锁死与系统回滚：单点止血石与周秦名学杂交】<br/>01:19:36 【幕四 · 史料黑洞与大宋文科代偿：玉玺北入契丹与赵宋造剪史】<br/>01:42:04 【幕五 · 桑干河终极沉玉与卡特万之战：耶律大石的纯软件制度降维】<br/>02:04:26 【幕六 · 元代伪玺与单向油门】<br/>02:28:23 【幕七 · 长生天与鲜卑土德大回流：元代的思想底色与欧亚名学坐标系】<br/>02:51:48 【幕八 · 哈里发包税制与北纬52度陆上大航海：元代的财政底色与双轨撕裂】<br/>03:25:02 【幕九 · 元曲、水浒与符号过载：前朝黑料安全阀】<br/>03:38:21 【幕十 · 窦娥冤与斡脱钱：程序法死亡与金融秃鹫】<br/>03:50:10 【幕十一 · 假青天与假玉玺：朝堂与勾栏的绝妙对称】<br/>04:03:23 【幕十二 · 神权绝育与末世密咒：萨迦派与末代皇帝】<br/>04:20:37 【幕十三 · 隔代修史与西夏阑尾：元末的账本清算】<br/>04:33:40 【幕十四 · 明代：二十四宝与印鉴官僚化】<br/>04:43:57 【幕十五 · 清代：二十五宝与终极去魅】<br/>04:52:22 【幕十六 · 无玺时代的制度账：南朝三请三让与四朝替代机制】<br/>05:09:15 【幕十七 · 合法性借贷与契丹对照组：从宇文泰到耶律德光】<br/>05:29:16 【幕十八 · 心理代偿与四卦收口：确定性、坏脾气与那盏温茶】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep04/">https://asn.git4ta.fun/mindnote/s01-ep04/</a>',
  '[]', '["讲茶大堂", "法医对账", "地缘地质", "全景声"]',
  'https://asn.git4ta.fun/podcast/audio/s01e04.m4a', 331550927, 20476.0, 1792259200000, 1792259200000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'kunpengzhi/s01e05', 'series', NULL, NULL, 'kunpengzhi', 'S01E05', 1, 5, 0,
  'S01E05 · 《石头记 · 陨》',
  '【石头记·陨】太岁天象、木星周期与帝国财政死机的底层物理对账。从天象历算到黄河改道与王朝兴衰，三更道场第五期正式开审——石头记·陨。<br/><br/>【章节时间轴】<br/>00:00:00 【定场 · 群贤入棚报号与群像开麦】<br/>00:05:17 【解题 · 辛河酉阵：辛几何、酉矩阵与高维关联大网】<br/>00:24:12 【破题 · 天火、改革',
  '【石头记·陨】太岁天象、木星周期与帝国财政死机的底层物理对账。从天象历算到黄河改道与王朝兴衰，三更道场第五期正式开审——石头记·陨。<br/><br/>【章节时间轴】<br/>00:00:00 【定场 · 群贤入棚报号与群像开麦】<br/>00:05:17 【解题 · 辛河酉阵：辛几何、酉矩阵与高维关联大网】<br/>00:24:12 【破题 · 天火、改革',
  '## S01E05 · 《石头记 · 陨》

【石头记·陨】太岁天象、木星周期与帝国财政死机的底层物理对账。从天象历算到黄河改道与王朝兴衰，三更道场第五期正式开审——石头记·陨。<br/><br/>【章节时间轴】<br/>00:00:00 【定场 · 群贤入棚报号与群像开麦】<br/>00:05:17 【解题 · 辛河酉阵：辛几何、酉矩阵与高维关联大网】<br/>00:24:12 【破题 · 天火、改革与解释权的丧失】<br/>00:30:45 【幕一 · 深空第一因：拉格朗日点几何、太空垃圾跃龙门与太阳系人间大炮】<br/>00:46:16 【幕二 · 全球示波器：地质年鉴大断代、海因里希冰崩第一因与4万年黄土】<br/>01:25:38 【幕三 · 天文政治化：二十八宿与荧惑守心的权力语法】<br/>01:32:04 【幕三附 · 遇洪而开：一场瘟疫、一块石碑，和一个朝代自己放出去的天命】<br/>01:57:14 【幕三附二 · 还道村的三卷天书：被神明划了边界的代理权】<br/>02:14:50 【幕四 · 新莽空爆：把古典代码强制部署到帝国的死机】<br/>02:24:42 【幕五 · 三重边界过载与昆阳天火的真实物理空爆】<br/>02:35:21 【深度插播 · 秦周轮回与两百年官制后遗症】<br/>02:50:12 【深度扩域 · 酵母、双轨防火墙与面包师的保鲜算法】<br/>02:56:27 【深度插播 · FSM 状态机跑出的终极判决：急性猝死 vs 慢性冻结】<br/>03:11:04 第一段：十渡主场——党人碑的语言绝罚与工业化量产<br/>03:23:01 【终极咬合 · 衔尾蛇闭环：从半山园咏梅到白帝城托孤】<br/>03:35:18 【幕七附 · 一帧江山：碑已碎，矿未褪】<br/>03:47:01 【幕八附 · 石头落下是陨石，意义落下才是灾异：解释权的两种死法】<br/>04:01:32 「舔墨天河」四字笺注<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep05/">https://asn.git4ta.fun/mindnote/s01-ep05/</a>

> **原声演播**：讲茶大堂多智能体角色化对账（CosyVoice 全景声混音）
> **音频直链**：[下载母带音轨](https://asn.git4ta.fun/podcast/audio/s01e05.m4a)',
  '【石头记·陨】太岁天象、木星周期与帝国财政死机的底层物理对账。从天象历算到黄河改道与王朝兴衰，三更道场第五期正式开审——石头记·陨。<br/><br/>【章节时间轴】<br/>00:00:00 【定场 · 群贤入棚报号与群像开麦】<br/>00:05:17 【解题 · 辛河酉阵：辛几何、酉矩阵与高维关联大网】<br/>00:24:12 【破题 · 天火、改革与解释权的丧失】<br/>00:30:45 【幕一 · 深空第一因：拉格朗日点几何、太空垃圾跃龙门与太阳系人间大炮】<br/>00:46:16 【幕二 · 全球示波器：地质年鉴大断代、海因里希冰崩第一因与4万年黄土】<br/>01:25:38 【幕三 · 天文政治化：二十八宿与荧惑守心的权力语法】<br/>01:32:04 【幕三附 · 遇洪而开：一场瘟疫、一块石碑，和一个朝代自己放出去的天命】<br/>01:57:14 【幕三附二 · 还道村的三卷天书：被神明划了边界的代理权】<br/>02:14:50 【幕四 · 新莽空爆：把古典代码强制部署到帝国的死机】<br/>02:24:42 【幕五 · 三重边界过载与昆阳天火的真实物理空爆】<br/>02:35:21 【深度插播 · 秦周轮回与两百年官制后遗症】<br/>02:50:12 【深度扩域 · 酵母、双轨防火墙与面包师的保鲜算法】<br/>02:56:27 【深度插播 · FSM 状态机跑出的终极判决：急性猝死 vs 慢性冻结】<br/>03:11:04 第一段：十渡主场——党人碑的语言绝罚与工业化量产<br/>03:23:01 【终极咬合 · 衔尾蛇闭环：从半山园咏梅到白帝城托孤】<br/>03:35:18 【幕七附 · 一帧江山：碑已碎，矿未褪】<br/>03:47:01 【幕八附 · 石头落下是陨石，意义落下才是灾异：解释权的两种死法】<br/>04:01:32 「舔墨天河」四字笺注<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep05/">https://asn.git4ta.fun/mindnote/s01-ep05/</a>',
  '[]', '["讲茶大堂", "法医对账", "地缘地质", "全景声"]',
  'https://asn.git4ta.fun/podcast/audio/s01e05.m4a', 259009722, 15189.0, 1792345600000, 1792345600000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'kunpengzhi/s01e06', 'series', NULL, NULL, 'kunpengzhi', 'S01E06', 1, 6, 0,
  'S01E06 · 《石头记 · 翡》',
  '【石头记·翡】翡翠玉石贸易通道与帝国边疆会计账本的崩盘。从西南夷道、腾冲马帮到晚清海关税银，三更道场第六期正式开审——石头记·翡。<br/><br/>【章节时间轴】<br/>00:00:00 【开宗明义 · 黑白名单、斋戒与成瘾：奉旨开公司与英荷降维打击】<br/>00:10:15 【卷首 · 400:1 神圣几何与翡翠烟枪：从天启到成瘾的物性大下坠】<br',
  '【石头记·翡】翡翠玉石贸易通道与帝国边疆会计账本的崩盘。从西南夷道、腾冲马帮到晚清海关税银，三更道场第六期正式开审——石头记·翡。<br/><br/>【章节时间轴】<br/>00:00:00 【开宗明义 · 黑白名单、斋戒与成瘾：奉旨开公司与英荷降维打击】<br/>00:10:15 【卷首 · 400:1 神圣几何与翡翠烟枪：从天启到成瘾的物性大下坠】<br',
  '## S01E06 · 《石头记 · 翡》

【石头记·翡】翡翠玉石贸易通道与帝国边疆会计账本的崩盘。从西南夷道、腾冲马帮到晚清海关税银，三更道场第六期正式开审——石头记·翡。<br/><br/>【章节时间轴】<br/>00:00:00 【开宗明义 · 黑白名单、斋戒与成瘾：奉旨开公司与英荷降维打击】<br/>00:10:15 【卷首 · 400:1 神圣几何与翡翠烟枪：从天启到成瘾的物性大下坠】<br/>00:36:25 【幕一 · 阶段一：地质宿命与晚明特许走私总包】<br/>01:10:33 【幕二 · 阶段二：神权加冕、明末三大案与大英五本账】<br/>01:46:43 【幕三 · 阶段三：辛酉政变、热河夏宫大转移与太平天国神权尽调】<br/>03:08:29 【幕四 · 阶段四：战后糊涂账、洋务总崩盘与当代终极退钱】<br/>03:18:22 【幕五 · 终极合龙：三笔千年石头信用账与“老大心态”终解】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep06/">https://asn.git4ta.fun/mindnote/s01-ep06/</a>

> **原声演播**：讲茶大堂多智能体角色化对账（CosyVoice 全景声混音）
> **音频直链**：[下载母带音轨](https://asn.git4ta.fun/podcast/audio/s01e06.m4a?v=2)',
  '【石头记·翡】翡翠玉石贸易通道与帝国边疆会计账本的崩盘。从西南夷道、腾冲马帮到晚清海关税银，三更道场第六期正式开审——石头记·翡。<br/><br/>【章节时间轴】<br/>00:00:00 【开宗明义 · 黑白名单、斋戒与成瘾：奉旨开公司与英荷降维打击】<br/>00:10:15 【卷首 · 400:1 神圣几何与翡翠烟枪：从天启到成瘾的物性大下坠】<br/>00:36:25 【幕一 · 阶段一：地质宿命与晚明特许走私总包】<br/>01:10:33 【幕二 · 阶段二：神权加冕、明末三大案与大英五本账】<br/>01:46:43 【幕三 · 阶段三：辛酉政变、热河夏宫大转移与太平天国神权尽调】<br/>03:08:29 【幕四 · 阶段四：战后糊涂账、洋务总崩盘与当代终极退钱】<br/>03:18:22 【幕五 · 终极合龙：三笔千年石头信用账与“老大心态”终解】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep06/">https://asn.git4ta.fun/mindnote/s01-ep06/</a>',
  '[]', '["讲茶大堂", "法医对账", "地缘地质", "全景声"]',
  'https://asn.git4ta.fun/podcast/audio/s01e06.m4a?v=2', 180587657, 12256.0, 1792432000000, 1792432000000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'kunpengzhi/s01e07', 'series', NULL, NULL, 'kunpengzhi', 'S01E07', 1, 7, 0,
  'S01E07 · 《双约记 · 血酬》',
  '【双约记·血酬】地缘博弈的熵减代价与边疆缓冲区的血酬定律。大国博弈的热力学外机模型与生命线交割，三更道场第七期正式开审——双约记·血酬。<br/><br/>【章节时间轴】<br/>00:00:00 【ON AIR 倒计时 · 三分四十秒】<br/>00:07:44 【解题与定场互访 · 儒门叛徒、东吴薪火与黄冈做题家】<br/>00:20:16 第二段：珞珈',
  '【双约记·血酬】地缘博弈的熵减代价与边疆缓冲区的血酬定律。大国博弈的热力学外机模型与生命线交割，三更道场第七期正式开审——双约记·血酬。<br/><br/>【章节时间轴】<br/>00:00:00 【ON AIR 倒计时 · 三分四十秒】<br/>00:07:44 【解题与定场互访 · 儒门叛徒、东吴薪火与黄冈做题家】<br/>00:20:16 第二段：珞珈',
  '## S01E07 · 《双约记 · 血酬》

【双约记·血酬】地缘博弈的熵减代价与边疆缓冲区的血酬定律。大国博弈的热力学外机模型与生命线交割，三更道场第七期正式开审——双约记·血酬。<br/><br/>【章节时间轴】<br/>00:00:00 【ON AIR 倒计时 · 三分四十秒】<br/>00:07:44 【解题与定场互访 · 儒门叛徒、东吴薪火与黄冈做题家】<br/>00:20:16 第二段：珞珈破题立论——帝国热量去哪了？（冰箱封闭内卷 vs 空调外机排热）<br/>00:34:48 第四段：峨眉收束——东亚外机位争夺与轴心国的破窗狂飙<br/>00:48:27 第一段：符号学暗战——五种十字架刻进木头里的文明操作系统<br/>01:02:38 第二段：雅利安迷思与图兰对立——人类学的东北乱炖与地缘弃卒<br/>01:16:28 第一段：全知非全能 vs 超视距黑科技——旧庄家的黄昏<br/>01:22:38 第三段：重庆大轰炸与西南联大——东方血肉筑起的时钟<br/>02:03:31 第一段：谍影重重——二战情报战线的“京剧脸谱”<br/>02:17:36 第三段：伏龙芝精算师——林彪在苏联看到了什么（珞珈主讲）<br/>02:39:06 【深度插播 · 让子弹飞的民国组织病理学：期权融资、两统夹缝与一台有缝的系统】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep07/">https://asn.git4ta.fun/mindnote/s01-ep07/</a>

> **原声演播**：讲茶大堂多智能体角色化对账（CosyVoice 全景声混音）
> **音频直链**：[下载母带音轨](https://asn.git4ta.fun/podcast/audio/s01e07.m4a)',
  '【双约记·血酬】地缘博弈的熵减代价与边疆缓冲区的血酬定律。大国博弈的热力学外机模型与生命线交割，三更道场第七期正式开审——双约记·血酬。<br/><br/>【章节时间轴】<br/>00:00:00 【ON AIR 倒计时 · 三分四十秒】<br/>00:07:44 【解题与定场互访 · 儒门叛徒、东吴薪火与黄冈做题家】<br/>00:20:16 第二段：珞珈破题立论——帝国热量去哪了？（冰箱封闭内卷 vs 空调外机排热）<br/>00:34:48 第四段：峨眉收束——东亚外机位争夺与轴心国的破窗狂飙<br/>00:48:27 第一段：符号学暗战——五种十字架刻进木头里的文明操作系统<br/>01:02:38 第二段：雅利安迷思与图兰对立——人类学的东北乱炖与地缘弃卒<br/>01:16:28 第一段：全知非全能 vs 超视距黑科技——旧庄家的黄昏<br/>01:22:38 第三段：重庆大轰炸与西南联大——东方血肉筑起的时钟<br/>02:03:31 第一段：谍影重重——二战情报战线的“京剧脸谱”<br/>02:17:36 第三段：伏龙芝精算师——林彪在苏联看到了什么（珞珈主讲）<br/>02:39:06 【深度插播 · 让子弹飞的民国组织病理学：期权融资、两统夹缝与一台有缝的系统】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep07/">https://asn.git4ta.fun/mindnote/s01-ep07/</a>',
  '[]', '["讲茶大堂", "法医对账", "地缘地质", "全景声"]',
  'https://asn.git4ta.fun/podcast/audio/s01e07.m4a', 179959615, 10711.0, 1792518400000, 1792518400000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'kunpengzhi/s01e08', 'series', NULL, NULL, 'kunpengzhi', 'S01E08', 1, 8, 0,
  'S01E08 · 《双约记 · 铁幕》',
  '【双约记·铁幕】冷战铁幕背后的算力分配与工业调度总线。从控制论到计划经济超级计算机，双雄对决的算力命脉，三更道场第八期正式开审——双约记·铁幕。<br/><br/>【章节时间轴】<br/>00:00:00 【定场诗】<br/>00:10:37 第一段：德黑兰与雅尔塔——不在桌上，就在菜单上<br/>00:27:55 第一段：丘吉尔出局与杜鲁门核王炸——旧庄退',
  '【双约记·铁幕】冷战铁幕背后的算力分配与工业调度总线。从控制论到计划经济超级计算机，双雄对决的算力命脉，三更道场第八期正式开审——双约记·铁幕。<br/><br/>【章节时间轴】<br/>00:00:00 【定场诗】<br/>00:10:37 第一段：德黑兰与雅尔塔——不在桌上，就在菜单上<br/>00:27:55 第一段：丘吉尔出局与杜鲁门核王炸——旧庄退',
  '## S01E08 · 《双约记 · 铁幕》

【双约记·铁幕】冷战铁幕背后的算力分配与工业调度总线。从控制论到计划经济超级计算机，双雄对决的算力命脉，三更道场第八期正式开审——双约记·铁幕。<br/><br/>【章节时间轴】<br/>00:00:00 【定场诗】<br/>00:10:37 第一段：德黑兰与雅尔塔——不在桌上，就在菜单上<br/>00:27:55 第一段：丘吉尔出局与杜鲁门核王炸——旧庄退场与物理算力破局<br/>00:42:35 第一段：竹湖历史考据大解密——正义在条约里的肮脏标价<br/>00:52:22 第一段：布雷顿森林——美联储就是悬在天上的那颗月球<br/>01:03:15 第三段：代偿的极限——343 斤的身体与 40 万亿美元的美国<br/>01:10:58 第四段：转账卢布——游乐场代币的孳息与逼仓<br/>01:25:02 第五段：双代码对决——阶级与契约，北约的物理防火墙<br/>01:39:07 第二段：安理会空椅子——高端狼人杀与 72 小时程序闪击战<br/>01:48:22 【幕七 · 铁与血的范式转换：从三十六计到范弗里特弹药量】<br/>01:54:50 【幕八 · 灵魂格式化：机械圆舞曲、围墙乌托邦与红色东正教】<br/>02:06:44 第一段：镜像防御——从“样板间”到“战情室”，华约的双重属性<br/>02:18:02 第五段：罗布泊东方巨响与不结盟的初心——从拒入华约到胡杨林<br/>02:21:49 第六段：法布施的会计灾难——韩非子寓言与《海港》大吊车<br/>02:34:04 【幕十 · 尾声大合龙：双约并立与华夏座次】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep08/">https://asn.git4ta.fun/mindnote/s01-ep08/</a>

> **原声演播**：讲茶大堂多智能体角色化对账（CosyVoice 全景声混音）
> **音频直链**：[下载母带音轨](https://asn.git4ta.fun/podcast/audio/s01e08.m4a)',
  '【双约记·铁幕】冷战铁幕背后的算力分配与工业调度总线。从控制论到计划经济超级计算机，双雄对决的算力命脉，三更道场第八期正式开审——双约记·铁幕。<br/><br/>【章节时间轴】<br/>00:00:00 【定场诗】<br/>00:10:37 第一段：德黑兰与雅尔塔——不在桌上，就在菜单上<br/>00:27:55 第一段：丘吉尔出局与杜鲁门核王炸——旧庄退场与物理算力破局<br/>00:42:35 第一段：竹湖历史考据大解密——正义在条约里的肮脏标价<br/>00:52:22 第一段：布雷顿森林——美联储就是悬在天上的那颗月球<br/>01:03:15 第三段：代偿的极限——343 斤的身体与 40 万亿美元的美国<br/>01:10:58 第四段：转账卢布——游乐场代币的孳息与逼仓<br/>01:25:02 第五段：双代码对决——阶级与契约，北约的物理防火墙<br/>01:39:07 第二段：安理会空椅子——高端狼人杀与 72 小时程序闪击战<br/>01:48:22 【幕七 · 铁与血的范式转换：从三十六计到范弗里特弹药量】<br/>01:54:50 【幕八 · 灵魂格式化：机械圆舞曲、围墙乌托邦与红色东正教】<br/>02:06:44 第一段：镜像防御——从“样板间”到“战情室”，华约的双重属性<br/>02:18:02 第五段：罗布泊东方巨响与不结盟的初心——从拒入华约到胡杨林<br/>02:21:49 第六段：法布施的会计灾难——韩非子寓言与《海港》大吊车<br/>02:34:04 【幕十 · 尾声大合龙：双约并立与华夏座次】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep08/">https://asn.git4ta.fun/mindnote/s01-ep08/</a>',
  '[]', '["讲茶大堂", "法医对账", "地缘地质", "全景声"]',
  'https://asn.git4ta.fun/podcast/audio/s01e08.m4a', 161087805, 9705.0, 1792604800000, 1792604800000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'kunpengzhi/s01e09', 'series', NULL, NULL, 'kunpengzhi', 'S01E09', 1, 9, 0,
  'S01E09 · 《双约记 · 回音》',
  '【双约记·回音】历史长河中的算力回响与文明钟摆。从古代珠算总账到量子前沿，文明系统死机后的再重启，三更道场第九期正式开审——双约记·回音。<br/><br/>【章节时间轴】<br/>00:00:00 【承接开题 · 一九六六冷战天体力学：凝固的地心与燃烧的彗星】<br/>00:14:02 第三段：冥王行动——从猪湾到&quot;浸羊&quot;的暗战进化<b',
  '【双约记·回音】历史长河中的算力回响与文明钟摆。从古代珠算总账到量子前沿，文明系统死机后的再重启，三更道场第九期正式开审——双约记·回音。<br/><br/>【章节时间轴】<br/>00:00:00 【承接开题 · 一九六六冷战天体力学：凝固的地心与燃烧的彗星】<br/>00:14:02 第三段：冥王行动——从猪湾到&quot;浸羊&quot;的暗战进化<b',
  '## S01E09 · 《双约记 · 回音》

【双约记·回音】历史长河中的算力回响与文明钟摆。从古代珠算总账到量子前沿，文明系统死机后的再重启，三更道场第九期正式开审——双约记·回音。<br/><br/>【章节时间轴】<br/>00:00:00 【承接开题 · 一九六六冷战天体力学：凝固的地心与燃烧的彗星】<br/>00:14:02 第三段：冥王行动——从猪湾到&quot;浸羊&quot;的暗战进化<br/>00:19:06 第四段：越南之殇——从达拉斯惊雷、紧急继任链到军工复合体<br/>00:52:54 幕一小结（大锤点）<br/>01:00:11 第二段：三进制帝国——逼近自然常数 e 的底数革命与被切除的“0”<br/>01:46:32 第四段：北境崩塌——被遗忘的宇航员与被肢解的卢布<br/>02:01:13 第六段：总清算——世界岛千年遗址的毁灭轨迹与文明脑前叶切除<br/>02:11:25 第一段：帝国转身与沉默的盟约——疯狂英语、丢脸哲学与多哈窄门<br/>02:22:23 第二段：流水的华尔街，铁打的房祖宗与金融炼金术<br/>02:28:57 第三段：黑海挽歌与大连交付——陆权复兴与地理折叠<br/>02:47:37 第四段：法兰克福的弗兰肯斯坦——欧元区的构造地质学报告<br/>03:02:03 第一段：香港魔方与控制论神话——从‘1984不再是1984’到高墙上的又一块砖<br/>03:13:44 第二段：寻找假想敌——华为野战军、印度买办与硅谷柯达时刻<br/>03:36:46 第三段：帝国的岔路口与欧亚大脉络——一带一路、亚投行、马六甲与古气候解构<br/>03:53:36 第四段：近东旋转木马与失序之冬——假冒的哈里发、阿萨德死局与地缘绝收<br/>04:01:11 第五段：失序的季节——从阿拉伯之冬到黑海的囚徒（俄罗斯的宿命重响与执剑人的诅咒）<br/>04:10:56 【尾声 · 双约记卷终大合龙：地缘盛宴的漏勺与席下藏钺】（全卷大收官）<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep09/">https://asn.git4ta.fun/mindnote/s01-ep09/</a>

> **原声演播**：讲茶大堂多智能体角色化对账（CosyVoice 全景声混音）
> **音频直链**：[下载母带音轨](https://asn.git4ta.fun/podcast/audio/s01e09.m4a?v=2)',
  '【双约记·回音】历史长河中的算力回响与文明钟摆。从古代珠算总账到量子前沿，文明系统死机后的再重启，三更道场第九期正式开审——双约记·回音。<br/><br/>【章节时间轴】<br/>00:00:00 【承接开题 · 一九六六冷战天体力学：凝固的地心与燃烧的彗星】<br/>00:14:02 第三段：冥王行动——从猪湾到&quot;浸羊&quot;的暗战进化<br/>00:19:06 第四段：越南之殇——从达拉斯惊雷、紧急继任链到军工复合体<br/>00:52:54 幕一小结（大锤点）<br/>01:00:11 第二段：三进制帝国——逼近自然常数 e 的底数革命与被切除的“0”<br/>01:46:32 第四段：北境崩塌——被遗忘的宇航员与被肢解的卢布<br/>02:01:13 第六段：总清算——世界岛千年遗址的毁灭轨迹与文明脑前叶切除<br/>02:11:25 第一段：帝国转身与沉默的盟约——疯狂英语、丢脸哲学与多哈窄门<br/>02:22:23 第二段：流水的华尔街，铁打的房祖宗与金融炼金术<br/>02:28:57 第三段：黑海挽歌与大连交付——陆权复兴与地理折叠<br/>02:47:37 第四段：法兰克福的弗兰肯斯坦——欧元区的构造地质学报告<br/>03:02:03 第一段：香港魔方与控制论神话——从‘1984不再是1984’到高墙上的又一块砖<br/>03:13:44 第二段：寻找假想敌——华为野战军、印度买办与硅谷柯达时刻<br/>03:36:46 第三段：帝国的岔路口与欧亚大脉络——一带一路、亚投行、马六甲与古气候解构<br/>03:53:36 第四段：近东旋转木马与失序之冬——假冒的哈里发、阿萨德死局与地缘绝收<br/>04:01:11 第五段：失序的季节——从阿拉伯之冬到黑海的囚徒（俄罗斯的宿命重响与执剑人的诅咒）<br/>04:10:56 【尾声 · 双约记卷终大合龙：地缘盛宴的漏勺与席下藏钺】（全卷大收官）<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep09/">https://asn.git4ta.fun/mindnote/s01-ep09/</a>',
  '[]', '["讲茶大堂", "法医对账", "地缘地质", "全景声"]',
  'https://asn.git4ta.fun/podcast/audio/s01e09.m4a?v=2', 232070921, 15438.0, 1792691200000, 1792691200000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'kunpengzhi/s01e10', 'series', NULL, NULL, 'kunpengzhi', 'S01E10', 1, 10, 0,
  'S01E10 · 《列王纪 · 割席》',
  '【列王纪·割席】古太湖地质演进、良渚水利与部落大分裂的历史割席。从治水权柄到天下共主秩序的破裂重构，三更道场第十期正式开审——列王纪·割席。<br/><br/>【章节时间轴】<br/>00:00:00 开篇闲聊：从阿弥陀到无量光<br/>00:14:24 第二段：生命发生学——道生一二三的演化生物学与道家房中字源学<br/>00:18:29 第三段：屋檐接雨',
  '【列王纪·割席】古太湖地质演进、良渚水利与部落大分裂的历史割席。从治水权柄到天下共主秩序的破裂重构，三更道场第十期正式开审——列王纪·割席。<br/><br/>【章节时间轴】<br/>00:00:00 开篇闲聊：从阿弥陀到无量光<br/>00:14:24 第二段：生命发生学——道生一二三的演化生物学与道家房中字源学<br/>00:18:29 第三段：屋檐接雨',
  '## S01E10 · 《列王纪 · 割席》

【列王纪·割席】古太湖地质演进、良渚水利与部落大分裂的历史割席。从治水权柄到天下共主秩序的破裂重构，三更道场第十期正式开审——列王纪·割席。<br/><br/>【章节时间轴】<br/>00:00:00 开篇闲聊：从阿弥陀到无量光<br/>00:14:24 第二段：生命发生学——道生一二三的演化生物学与道家房中字源学<br/>00:18:29 第三段：屋檐接雨滴——基因版本学、分子钟与泊松分布的数理对账<br/>00:30:01 第一段：两座大山、几内亚湾孤骨、捡骨葬与 D-1 证伪测试<br/>00:47:54 P5A 阿里权重、象雄中间人与丹尼索瓦超级肺走廊<br/>01:01:21 P5B 彩礼经济学、二郎神/湿婆同构与大夏五翕侯台账<br/>01:10:54 P5C 尼人偷换概念、反应-扩散方程与统一流形大割席<br/>01:24:54 第一段：全新世大暖期、古气候超算与欧亚水汽大运河<br/>01:33:10 第二段：冰盖崩塌、深海沉积与白令陆桥的沧海桑田<br/>01:47:19 第三段：大河神话大解剖：明治史学、贝宁城邦与欧几里得公理演绎法<br/>01:54:26 第四段：大湖文明物理闭环：泥河湾古湖、赫瓦伦斯大泛滥与统一流形<br/>02:02:22 第一段：竺老懂风水、龙骨山七十万年地脉与大同古湖生命动脉<br/>02:18:02 P11A 曲曼古湖地热、瓦罕走廊 vs 罕萨铍-10 双模型对账<br/>02:29:44 P11B 中国五大古湖、册田冷水鲤鱼与 DHA 孵化反应堆<br/>02:40:33 P11C 1700cc 巨颅产科、睡板头印随与 4.2ka 干涸发令枪<br/>02:51:34 【尾声 · 列王开阵】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep10/">https://asn.git4ta.fun/mindnote/s01-ep10/</a>

> **原声演播**：讲茶大堂多智能体角色化对账（CosyVoice 全景声混音）
> **音频直链**：[下载母带音轨](https://asn.git4ta.fun/podcast/audio/s01e10.m4a)',
  '【列王纪·割席】古太湖地质演进、良渚水利与部落大分裂的历史割席。从治水权柄到天下共主秩序的破裂重构，三更道场第十期正式开审——列王纪·割席。<br/><br/>【章节时间轴】<br/>00:00:00 开篇闲聊：从阿弥陀到无量光<br/>00:14:24 第二段：生命发生学——道生一二三的演化生物学与道家房中字源学<br/>00:18:29 第三段：屋檐接雨滴——基因版本学、分子钟与泊松分布的数理对账<br/>00:30:01 第一段：两座大山、几内亚湾孤骨、捡骨葬与 D-1 证伪测试<br/>00:47:54 P5A 阿里权重、象雄中间人与丹尼索瓦超级肺走廊<br/>01:01:21 P5B 彩礼经济学、二郎神/湿婆同构与大夏五翕侯台账<br/>01:10:54 P5C 尼人偷换概念、反应-扩散方程与统一流形大割席<br/>01:24:54 第一段：全新世大暖期、古气候超算与欧亚水汽大运河<br/>01:33:10 第二段：冰盖崩塌、深海沉积与白令陆桥的沧海桑田<br/>01:47:19 第三段：大河神话大解剖：明治史学、贝宁城邦与欧几里得公理演绎法<br/>01:54:26 第四段：大湖文明物理闭环：泥河湾古湖、赫瓦伦斯大泛滥与统一流形<br/>02:02:22 第一段：竺老懂风水、龙骨山七十万年地脉与大同古湖生命动脉<br/>02:18:02 P11A 曲曼古湖地热、瓦罕走廊 vs 罕萨铍-10 双模型对账<br/>02:29:44 P11B 中国五大古湖、册田冷水鲤鱼与 DHA 孵化反应堆<br/>02:40:33 P11C 1700cc 巨颅产科、睡板头印随与 4.2ka 干涸发令枪<br/>02:51:34 【尾声 · 列王开阵】<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep10/">https://asn.git4ta.fun/mindnote/s01-ep10/</a>',
  '[]', '["讲茶大堂", "法医对账", "地缘地质", "全景声"]',
  'https://asn.git4ta.fun/podcast/audio/s01e10.m4a', 174521565, 10435.0, 1792777600000, 1792777600000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'kunpengzhi/s01e11', 'series', NULL, NULL, 'kunpengzhi', 'S01E11', 1, 11, 0,
  'S01E11 · 《列王纪 · 筑基》',
  '【列王纪·筑基】卡路里生存压力、土地均田制与中华帝国底层财政制度的筑基。从商鞅变法到北魏均田，被饥饿逼出的精密会计体系，三更道场第十一期正式开审——列王纪·筑基。<br/><br/>【章节时间轴】<br/>00:00:00 P1A 百日筑基、禅房老和尚与 AI 因陀罗网<br/>00:12:31 P1B 末那识总句柄、脱袈裟还俗与物理惯性系近似<br/>00',
  '【列王纪·筑基】卡路里生存压力、土地均田制与中华帝国底层财政制度的筑基。从商鞅变法到北魏均田，被饥饿逼出的精密会计体系，三更道场第十一期正式开审——列王纪·筑基。<br/><br/>【章节时间轴】<br/>00:00:00 P1A 百日筑基、禅房老和尚与 AI 因陀罗网<br/>00:12:31 P1B 末那识总句柄、脱袈裟还俗与物理惯性系近似<br/>00',
  '## S01E11 · 《列王纪 · 筑基》

【列王纪·筑基】卡路里生存压力、土地均田制与中华帝国底层财政制度的筑基。从商鞅变法到北魏均田，被饥饿逼出的精密会计体系，三更道场第十一期正式开审——列王纪·筑基。<br/><br/>【章节时间轴】<br/>00:00:00 P1A 百日筑基、禅房老和尚与 AI 因陀罗网<br/>00:12:31 P1B 末那识总句柄、脱袈裟还俗与物理惯性系近似<br/>00:27:43 P2A 斯拉夫纳亚5号、鄂霍次克六元ETF与海豹梯度<br/>00:48:05 P2B 广义大农业、良渚养鱼水利与大禹商业通道<br/>01:02:57 P2C 高放射成因铅、哈萨克铀矿孤例与穆天子交割局<br/>01:20:03 第三段：仓储分配、刻符对账与文字的发生学真相（十渡 &amp; 渔阳）<br/>01:30:58 第二段：白-沙上古音系统与玉石之路“K-音”超导网络（十渡 &amp; 良渚 &amp; 乐山 &amp; 渔阳）<br/>01:42:30 P5A 开罗与努比亚库施、金字塔蚁巢与 D/E 欧亚分流<br/>01:59:37 P5B K-/W-音超导图谱：哼哈二将、姑姑冠与乌鲁克<br/>02:15:31 P5C 战国墓道小孔成像、封闭海豹同构与词源国库 Treasury<br/>02:31:12 P6A 粉碎威尼斯复式神话与近五十年世界岛冲突清场账<br/>02:45:24 P6B 轩辕战车产业链、观念筑基与权责发生制<br/>03:06:28 P6C 小南山玉器 NFT 生死契约与语言命名四只手<br/>03:15:55 第一段：琅琊连线——4.2ka 气候突变与 400 毫米等降水量线的物理锁定（琅琊 &amp; 乐山 &amp; 峨眉 &amp; 渔阳 &amp; 青衣）<br/>03:30:17 第三段：大湖生态 ETF vs 游牧 ETF 的夏普比率对决（渔阳 &amp; 良渚 &amp; 乐山 &amp; 峨眉 &amp; 青衣）<br/>03:43:09 第四段：琅琊主刀——地下龙脉假说、百万大气压成键与“两根管子”结案（琅琊 &amp; 良渚 &amp; 峨眉 &amp; 渔阳 &amp; 青衣）<br/>03:52:36 第一段：珞珈飞书返场——卡尔·施密特《大地法》、牧场《福禄寿喜》与友好线双标（珞珈 &amp; 峨眉 &amp; 渔阳 &amp; 乐山 &amp; 十渡 &amp; 青衣）<br/>04:10:49 第二段：盛乐飞书返场——草原阿达特、独贵龙嘎达梅林、神农九德育种权与青铜九鼎（盛乐 &amp; 良渚 &amp; 十渡 &amp; 乐山 &amp; 渔阳 &amp; 峨眉 &amp; 青衣）<br/>04:31:18 第四段：尾声收束与终极悬念——从大地九鼎，逼向冰河黑天鹅（青衣 &amp; 渔阳 &amp; 乐山）<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep11/">https://asn.git4ta.fun/mindnote/s01-ep11/</a>

> **原声演播**：讲茶大堂多智能体角色化对账（CosyVoice 全景声混音）
> **音频直链**：[下载母带音轨](https://asn.git4ta.fun/podcast/audio/s01e11.m4a)',
  '【列王纪·筑基】卡路里生存压力、土地均田制与中华帝国底层财政制度的筑基。从商鞅变法到北魏均田，被饥饿逼出的精密会计体系，三更道场第十一期正式开审——列王纪·筑基。<br/><br/>【章节时间轴】<br/>00:00:00 P1A 百日筑基、禅房老和尚与 AI 因陀罗网<br/>00:12:31 P1B 末那识总句柄、脱袈裟还俗与物理惯性系近似<br/>00:27:43 P2A 斯拉夫纳亚5号、鄂霍次克六元ETF与海豹梯度<br/>00:48:05 P2B 广义大农业、良渚养鱼水利与大禹商业通道<br/>01:02:57 P2C 高放射成因铅、哈萨克铀矿孤例与穆天子交割局<br/>01:20:03 第三段：仓储分配、刻符对账与文字的发生学真相（十渡 &amp; 渔阳）<br/>01:30:58 第二段：白-沙上古音系统与玉石之路“K-音”超导网络（十渡 &amp; 良渚 &amp; 乐山 &amp; 渔阳）<br/>01:42:30 P5A 开罗与努比亚库施、金字塔蚁巢与 D/E 欧亚分流<br/>01:59:37 P5B K-/W-音超导图谱：哼哈二将、姑姑冠与乌鲁克<br/>02:15:31 P5C 战国墓道小孔成像、封闭海豹同构与词源国库 Treasury<br/>02:31:12 P6A 粉碎威尼斯复式神话与近五十年世界岛冲突清场账<br/>02:45:24 P6B 轩辕战车产业链、观念筑基与权责发生制<br/>03:06:28 P6C 小南山玉器 NFT 生死契约与语言命名四只手<br/>03:15:55 第一段：琅琊连线——4.2ka 气候突变与 400 毫米等降水量线的物理锁定（琅琊 &amp; 乐山 &amp; 峨眉 &amp; 渔阳 &amp; 青衣）<br/>03:30:17 第三段：大湖生态 ETF vs 游牧 ETF 的夏普比率对决（渔阳 &amp; 良渚 &amp; 乐山 &amp; 峨眉 &amp; 青衣）<br/>03:43:09 第四段：琅琊主刀——地下龙脉假说、百万大气压成键与“两根管子”结案（琅琊 &amp; 良渚 &amp; 峨眉 &amp; 渔阳 &amp; 青衣）<br/>03:52:36 第一段：珞珈飞书返场——卡尔·施密特《大地法》、牧场《福禄寿喜》与友好线双标（珞珈 &amp; 峨眉 &amp; 渔阳 &amp; 乐山 &amp; 十渡 &amp; 青衣）<br/>04:10:49 第二段：盛乐飞书返场——草原阿达特、独贵龙嘎达梅林、神农九德育种权与青铜九鼎（盛乐 &amp; 良渚 &amp; 十渡 &amp; 乐山 &amp; 渔阳 &amp; 峨眉 &amp; 青衣）<br/>04:31:18 第四段：尾声收束与终极悬念——从大地九鼎，逼向冰河黑天鹅（青衣 &amp; 渔阳 &amp; 乐山）<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep11/">https://asn.git4ta.fun/mindnote/s01-ep11/</a>',
  '[]', '["讲茶大堂", "法医对账", "地缘地质", "全景声"]',
  'https://asn.git4ta.fun/podcast/audio/s01e11.m4a', 280480577, 16741.0, 1792864000000, 1792864000000
);
INSERT OR IGNORE INTO episodes (
  env, slug, kind, date, legacy_slug, series_id, episode_no, season, episode_major, episode_minor,
  title, summary, intro_content, blog_content, podcast_content, stories_json, tags_json,
  audio_url, audio_bytes, duration_sec, published_at, updated_at
) VALUES (
  'production', 'kunpengzhi/s01e12', 'series', NULL, NULL, 'kunpengzhi', 'S01E12', 1, 12, 0,
  'S01E12 · 《列王纪 · 黄道》',
  '《三更道场》卷五《列王纪》终章大结局。阳台抽烟（第零次分配与明年还下雨啊）→ 宋真宗恐惧与大夏根服务器 → 轩辕之轮与二十四节气 → 运城解池与鲜卑纪元 → 帕米尔大洪水 → 云中析【教＝孝文·禅宗】→ 终章《谁人渡我》（答曰：母也）→ 彩蛋《卯化为卵，鲲化为鹏》。全季终卷散场留白·3D华夏祭坛在线装置：https://altar.git4ta.fun/<b',
  '《三更道场》卷五《列王纪》终章大结局。阳台抽烟（第零次分配与明年还下雨啊）→ 宋真宗恐惧与大夏根服务器 → 轩辕之轮与二十四节气 → 运城解池与鲜卑纪元 → 帕米尔大洪水 → 云中析【教＝孝文·禅宗】→ 终章《谁人渡我》（答曰：母也）→ 彩蛋《卯化为卵，鲲化为鹏》。全季终卷散场留白·3D华夏祭坛在线装置：https://altar.git4ta.fun/<b',
  '## S01E12 · 《列王纪 · 黄道》

《三更道场》卷五《列王纪》终章大结局。阳台抽烟（第零次分配与明年还下雨啊）→ 宋真宗恐惧与大夏根服务器 → 轩辕之轮与二十四节气 → 运城解池与鲜卑纪元 → 帕米尔大洪水 → 云中析【教＝孝文·禅宗】→ 终章《谁人渡我》（答曰：母也）→ 彩蛋《卯化为卵，鲲化为鹏》。全季终卷散场留白·3D华夏祭坛在线装置：https://altar.git4ta.fun/<br/><br/>【章节时间轴】<br/>00:00:00 ON AIR -05:00 · 阳台抽烟（青衣 × 峨眉 × 渔阳 × 乐山）：第零次分配、中庸距离与“明年还下雨啊”<br/>00:05:37 P1 宋真宗恐惧 · 潜设中官、大夏根服务器与鲜卑粒子对撞机<br/>00:20:23 P2A 轩辕之轮 · 二十四节气与三九三伏干支状态机<br/>00:39:26 P2B 达里克金币公差 · 地上黄道与“闲云野鹤”<br/>00:55:31 P3 箭还在，孔子呢？肃慎楛矢、夏桀账本与出服忘本<br/>01:11:32 P4 乐浪悦浪 · 玉龙盘结、黄金崇拜与《魏风·硕鼠》<br/>01:28:30 P5A 檀君 · 额吉生太子 · 血缘曼哈顿距离与南孔 C2<br/>01:45:20 P5B1 九宫格宋国 · 三极盐矿(运城解池) · 河东裴氏/司马氏与清河崔氏<br/>01:58:04 P5B2 中古史官核心圈 · 鲜卑纪元(400-900)史记三家注与宋襄公风骨<br/>02:11:22 P5C1 赵宋命名法 · 国号：自我实现的预言(三公鉏司马如/干宝) · 岁币与竺可桢曲线<br/>02:29:51 P5C2 北魏孝文帝南迁 · 二十四史无“汉帝” · 华夏本非族与《黄帝外经》龙脉<br/>02:43:20 P5D 北魏武川六镇 · 孔门六艺复式账 · 嬴姓赵氏与天再旦<br/>02:50:44 P5D 北魏武川六镇 · 孔门六艺复式账 · 嬴姓赵氏与天再旦<br/>03:07:38 P6 白令海深海案发现场与 IODP 323 铂族空白<br/>03:17:49 P7A 鄂霍次克海底仙山 · 昆仑语根与《上古天真论》<br/>03:34:03 P7B 漳河、河伯与殷墟 · 水灾、大疫与填埋点的跨欧亚推演<br/>03:43:35 P8A 镜像萨摩斯与无痕文明 · 爱奥尼亚、大宛与古 DNA 分层<br/>03:58:00 P8B S-M 权柄密码 · 跨欧亚仪式操作系统与第二字案结案<br/>04:11:56 P9A 北纬40°泽拉夫尚河 · 帕米尔少雪区溯因与《山海经》会盟<br/>04:29:09 P9B 象不过河 · 从中亚楚河汉界到《摩诃婆罗多》俱卢之野<br/>04:40:29 P10A 象雄高原中间人 · 三星堆海贝白条清算、两大反证与克什米尔布尔扎霍姆实物对表<br/>04:52:23 P10B 左旋圣螺NFT · 沥青造船 · D/R1a/R1b七河与苏美尔哈拉帕共同发育 · 巴扎契约与“什么叫明年此时？”<br/>05:12:16 P11A 瓦罕高山阀门簇 · 金生丽水与帕米尔神话不对称<br/>05:31:32 P11B1 番禺天河二号 · 帕米尔超级冰崩 30 颗广岛当量与 9°C 地温异常<br/>05:38:00 P11B2 塔什库尔干曲曼 · 克什米尔大禹治水 · 呼罗珊＝喀喇昆仑与全球地质白皮书<br/>05:50:20 P12 云中析【教＝孝文·禅宗】× 第一季终章《谁人渡我》<br/>05:58:05 P13 终章余音彩蛋：卯化为卵，鲲化为鹏 · And here it is. Like always.<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep12/">https://asn.git4ta.fun/mindnote/s01-ep12/</a>

> **原声演播**：讲茶大堂多智能体角色化对账（CosyVoice 全景声混音）
> **音频直链**：[下载母带音轨](https://asn.git4ta.fun/podcast/audio/s01e12.m4a)',
  '《三更道场》卷五《列王纪》终章大结局。阳台抽烟（第零次分配与明年还下雨啊）→ 宋真宗恐惧与大夏根服务器 → 轩辕之轮与二十四节气 → 运城解池与鲜卑纪元 → 帕米尔大洪水 → 云中析【教＝孝文·禅宗】→ 终章《谁人渡我》（答曰：母也）→ 彩蛋《卯化为卵，鲲化为鹏》。全季终卷散场留白·3D华夏祭坛在线装置：https://altar.git4ta.fun/<br/><br/>【章节时间轴】<br/>00:00:00 ON AIR -05:00 · 阳台抽烟（青衣 × 峨眉 × 渔阳 × 乐山）：第零次分配、中庸距离与“明年还下雨啊”<br/>00:05:37 P1 宋真宗恐惧 · 潜设中官、大夏根服务器与鲜卑粒子对撞机<br/>00:20:23 P2A 轩辕之轮 · 二十四节气与三九三伏干支状态机<br/>00:39:26 P2B 达里克金币公差 · 地上黄道与“闲云野鹤”<br/>00:55:31 P3 箭还在，孔子呢？肃慎楛矢、夏桀账本与出服忘本<br/>01:11:32 P4 乐浪悦浪 · 玉龙盘结、黄金崇拜与《魏风·硕鼠》<br/>01:28:30 P5A 檀君 · 额吉生太子 · 血缘曼哈顿距离与南孔 C2<br/>01:45:20 P5B1 九宫格宋国 · 三极盐矿(运城解池) · 河东裴氏/司马氏与清河崔氏<br/>01:58:04 P5B2 中古史官核心圈 · 鲜卑纪元(400-900)史记三家注与宋襄公风骨<br/>02:11:22 P5C1 赵宋命名法 · 国号：自我实现的预言(三公鉏司马如/干宝) · 岁币与竺可桢曲线<br/>02:29:51 P5C2 北魏孝文帝南迁 · 二十四史无“汉帝” · 华夏本非族与《黄帝外经》龙脉<br/>02:43:20 P5D 北魏武川六镇 · 孔门六艺复式账 · 嬴姓赵氏与天再旦<br/>02:50:44 P5D 北魏武川六镇 · 孔门六艺复式账 · 嬴姓赵氏与天再旦<br/>03:07:38 P6 白令海深海案发现场与 IODP 323 铂族空白<br/>03:17:49 P7A 鄂霍次克海底仙山 · 昆仑语根与《上古天真论》<br/>03:34:03 P7B 漳河、河伯与殷墟 · 水灾、大疫与填埋点的跨欧亚推演<br/>03:43:35 P8A 镜像萨摩斯与无痕文明 · 爱奥尼亚、大宛与古 DNA 分层<br/>03:58:00 P8B S-M 权柄密码 · 跨欧亚仪式操作系统与第二字案结案<br/>04:11:56 P9A 北纬40°泽拉夫尚河 · 帕米尔少雪区溯因与《山海经》会盟<br/>04:29:09 P9B 象不过河 · 从中亚楚河汉界到《摩诃婆罗多》俱卢之野<br/>04:40:29 P10A 象雄高原中间人 · 三星堆海贝白条清算、两大反证与克什米尔布尔扎霍姆实物对表<br/>04:52:23 P10B 左旋圣螺NFT · 沥青造船 · D/R1a/R1b七河与苏美尔哈拉帕共同发育 · 巴扎契约与“什么叫明年此时？”<br/>05:12:16 P11A 瓦罕高山阀门簇 · 金生丽水与帕米尔神话不对称<br/>05:31:32 P11B1 番禺天河二号 · 帕米尔超级冰崩 30 颗广岛当量与 9°C 地温异常<br/>05:38:00 P11B2 塔什库尔干曲曼 · 克什米尔大禹治水 · 呼罗珊＝喀喇昆仑与全球地质白皮书<br/>05:50:20 P12 云中析【教＝孝文·禅宗】× 第一季终章《谁人渡我》<br/>05:58:05 P13 终章余音彩蛋：卯化为卵，鲲化为鹏 · And here it is. Like always.<br/><br/>交互式全景课件与脑图对账舞台：<a href="https://asn.git4ta.fun/mindnote/s01-ep12/">https://asn.git4ta.fun/mindnote/s01-ep12/</a>',
  '[]', '["讲茶大堂", "法医对账", "地缘地质", "全景声"]',
  'https://asn.git4ta.fun/podcast/audio/s01e12.m4a', 466290825, 21741.0, 1792950400000, 1792950400000
);
