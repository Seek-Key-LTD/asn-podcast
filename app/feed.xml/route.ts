export const revalidate = 3600

export async function GET() {
  return Response.redirect('https://asn.git4ta.fun/podcast.xml', 301)
}
