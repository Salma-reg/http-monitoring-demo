const http = require('http');
const delay = parseInt(process.env.DELAY_MS || '0');
http.createServer((req, res) => {
  setTimeout(() => {
    res.writeHead(200, { 'Content-Type': 'text/plain' });
    res.end('hello from node\n');
  }, delay);
}).listen(3000, () => console.log('node backend listening on 3000'));
