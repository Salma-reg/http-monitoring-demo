const http = require('http');
const delay = parseInt(process.env.DELAY_MS || '0');
const name = process.env.NAME || 'node';
const big = 'x'.repeat(100000);
http.createServer((req, res) => {
  setTimeout(() => {
    res.writeHead(200, { 'Content-Type': 'text/plain' });
    res.end(req.url.startsWith('/big') ? big : 'hello from ' + name + '\n');
  }, delay);
}).listen(3000);
