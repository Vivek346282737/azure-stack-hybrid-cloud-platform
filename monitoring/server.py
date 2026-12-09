#!/usr/bin/env python3
"""Dependency-free local monitoring server."""
import argparse, json, os, shutil, time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
ROOT = Path(__file__).parent
def memory_percent():
    try:
        import ctypes
        class Status(ctypes.Structure):
            _fields_=[('length',ctypes.c_uint32),('memory_load',ctypes.c_uint32),('total',ctypes.c_uint64),('avail',ctypes.c_uint64),('total_page',ctypes.c_uint64),('avail_page',ctypes.c_uint64),('total_virtual',ctypes.c_uint64),('avail_virtual',ctypes.c_uint64),('avail_extended',ctypes.c_uint64)]
        s=Status(); s.length=ctypes.sizeof(Status); ctypes.windll.kernel32.GlobalMemoryStatusEx(ctypes.byref(s)); return float(s.memory_load)
    except Exception:
        try:
            v={x.split(':')[0]:int(x.split()[1]) for x in Path('/proc/meminfo').read_text().splitlines() if ':' in x}; return round((1-v['MemAvailable']/v['MemTotal'])*100,2)
        except Exception: return None
def metrics():
    d=shutil.disk_usage(Path.cwd()); load=None
    try: load=round(os.getloadavg()[0],2)
    except (AttributeError,OSError): pass
    return {'timestamp_utc':time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()),'cpu_load_1m':load,'memory_percent':memory_percent(),'disk_percent':round(d.used/d.total*100,2),'paper_trading':os.getenv('TRADING_MODE','paper').lower()=='paper','application_status':'configured','azure_stack_status':'not_connected_local_simulation'}
class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path=='/api/health': body=json.dumps(metrics()).encode(); self.send_response(200); self.send_header('Content-Type','application/json'); self.send_header('Content-Length',str(len(body))); self.end_headers(); self.wfile.write(body); return
        if self.path in ('/','/index.html'): body=(ROOT/'index.html').read_bytes(); self.send_response(200); self.send_header('Content-Type','text/html; charset=utf-8'); self.send_header('Content-Length',str(len(body))); self.end_headers(); self.wfile.write(body); return
        self.send_error(404)
    def log_message(self,*_): pass
if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--bind',default='127.0.0.1'); p.add_argument('--port',type=int,default=8080); a=p.parse_args(); ThreadingHTTPServer((a.bind,a.port),Handler).serve_forever()
