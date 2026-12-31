/**
 * 统一全网 RSS 单一真相源：重定向至主域 ASN 的官方全网分发 XML 端点。
 * 史诗长卷系列剧 -> https://asn.git4ta.fun/video.xml
 * 其他系列剧与通用音频 -> https://asn.git4ta.fun/podcast.xml
 */
export const revalidate = 3600

export async function GET(
  _request: Request,
  { params }: { params: Promise<{ feed_slug: string }> },
) {
  const { feed_slug: feedSlug } = await params
  const targetUrl = feedSlug === 'handscroll'
    ? 'https://asn.git4ta.fun/video.xml'
    : 'https://asn.git4ta.fun/podcast.xml'

  return new Response(null, {
    status: 301,
    headers: {
      Location: targetUrl,
      'Cache-Control': 'public, max-age=3600, stale-while-revalidate=86400',
    },
  })
}
