/**
 * 统一全网 RSS 单一真相源：重定向至主域 ASN 的官方全网分发 XML 端点。
 */
export const revalidate = 3600

export async function GET() {
  return Response.redirect('https://asn.git4ta.fun/podcast.xml', 301)
}
