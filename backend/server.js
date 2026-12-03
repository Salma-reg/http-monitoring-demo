const http = require('http');
const delay = parseInt(process.env.DELAY_MS || '0');
const name = process.env.NAME || 'node';
http.createServer((req, res) => {
  setTimeout(() => {
    res.writeHead(200, { 'Content-Type': 'text/plain' });
    res.end('hello from ' + name + '\n');
  }, delay);
}).listen(3000);
