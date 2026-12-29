/** @type {import('next').NextConfig} */
const nextConfig = {
  rewrites: () => [
    {
      source: '/blog.xml',
      destination: '/rss.xml',
    },
  ],
  async headers() {
    return [
      {
        source: '/rss.xml',
        headers: [
          {
            key: 'Cloudflare-CDN-Cache-Control',
            value: 'public, max-age=3600, stale-while-revalidate=86400, stale-if-error=604800',
          },
        ],
      },
      {
        source: '/series/:feed_slug/rss.xml',
        headers: [
          {
            key: 'Cloudflare-CDN-Cache-Control',
            value: 'public, max-age=3600, stale-while-revalidate=86400, stale-if-error=604800',
          },
        ],
      },
      {
        source: '/',
        missing: [{ type: 'header', key: 'RSC' }],
        headers: [
          {
            key: 'Cloudflare-CDN-Cache-Control',
            value: 'public, max-age=1800, stale-while-revalidate=86400, stale-if-error=604800',
          },
        ],
      },
      {
        source: '/episode/:slug*',
        missing: [{ type: 'header', key: 'RSC' }],
        headers: [
          {
            key: 'Cloudflare-CDN-Cache-Control',
            value: 'public, max-age=7200, stale-while-revalidate=86400, stale-if-error=604800',
          },
        ],
      },
      {
        source: '/series/:feed_slug',
        missing: [{ type: 'header', key: 'RSC' }],
        headers: [
          {
            key: 'Cloudflare-CDN-Cache-Control',
            value: 'public, max-age=3600, stale-while-revalidate=86400, stale-if-error=604800',
          },
        ],
      },
    ]
  },
}

export default nextConfig
