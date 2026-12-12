import http from 'k6/http';
import { check, sleep } from 'k6';
import { Rate } from 'k6/metrics';

const BASE  = __ENV.BASE_URL;                 // e.g. https://mediaverse-origin.duckdns.org
const ITEM  = __ENV.ITEM_ID;
const KEY   = __ENV.API_KEY;
const USERS = parseInt(__ENV.USERS || '10');

const cacheHit = new Rate('cf_cache_hit');

export const options = {
  stages: [
    { duration: '30s', target: USERS },
    { duration: '2m',  target: USERS },
    { duration: '15s', target: 0 },
  ],
  thresholds: { http_req_failed: ['rate<0.05'] },
  summaryTrendStats: ['avg', 'med', 'p(90)', 'p(95)', 'max'],
};

export default function () {
  const url = `${BASE}/Videos/${ITEM}/stream?static=true&api_key=${KEY}`;
  // sequential 1 MiB range reads to simulate progressive playback
  for (let i = 0; i < 5; i++) {
    const start = i * 1048576;
    const res = http.get(url, {
      headers: { Range: `bytes=${start}-${start + 1048575}` },
      tags: { name: 'stream_range' },
    });
    check(res, { 'status 200/206': (r) => r.status === 206 || r.status === 200 });
    cacheHit.add((res.headers['Cf-Cache-Status'] || res.headers['cf-cache-status'] || '').toUpperCase().includes('HIT'));
    sleep(1);
  }
}


