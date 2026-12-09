import json
import threading
import urllib.request
from http.server import ThreadingHTTPServer

from monitoring.server import Handler


def test_health_endpoint_exposes_real_local_metrics():
    server = ThreadingHTTPServer(('127.0.0.1', 0), Handler)
    thread = threading.Thread(target=server.serve_forever, daemon=True)
    thread.start()
    try:
        with urllib.request.urlopen(f'http://127.0.0.1:{server.server_port}/api/health') as response:
            payload = json.load(response)
        assert 0 <= payload['memory_percent'] <= 100
        assert 0 <= payload['disk_percent'] <= 100
        assert payload['cpu_percent'] is None or 0 <= payload['cpu_percent'] <= 100
        assert payload['paper_trading'] is True
        assert payload['azure_stack_status'] == 'not_connected_local_simulation'
        assert payload['validation']['docker_runtime'].startswith('not_tested')
    finally:
        server.shutdown()
        thread.join(timeout=2)
