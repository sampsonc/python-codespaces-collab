from http.server import BaseHTTPRequestHandler, HTTPServer

def hello(name: str = "world") -> str:
    return f"Hello, {name}!"

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        msg = hello()
        self.send_response(200)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.end_headers()
        self.wfile.write(msg.encode("utf-8"))

if __name__ == "__main__":
    port = 8000
    print(f"Serving on http://localhost:{port}")
    HTTPServer(("0.0.0.0", port), Handler).serve_forever()
