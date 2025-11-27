from http.server import HTTPServer, BaseHTTPRequestHandler

PORT = 9876

class RequestHandler(BaseHTTPRequestHandler):
    def do_POST(self):
        if self.path == '/login':
            self.send_response(302)
            self.send_header('Location', '/me')
            self.send_header('Set-Cookie', 'logged_in=true')
            self.end_headers()
        else:
            self.send_response(404)
            self.end_headers()

    def do_GET(self):
        if self.path == '/me':
            cookies = self.headers.get('Cookie', '')
            if 'logged_in=true' in cookies:
                self.send_response(200)
                self.send_header('Content-Type', 'text/plain')
                self.end_headers()
                self.wfile.write(b'You are logged in.')
            else:
                self.send_response(400)
                self.send_header('Content-Type', 'text/plain')
                self.end_headers()
                self.wfile.write(b'Please login first')
        else:
            self.send_response(404)
            self.end_headers()

def run_server():
    server = HTTPServer(('localhost', PORT), RequestHandler)
    print(f'Server running on http://localhost:{PORT}')
    server.serve_forever()

if __name__ == '__main__':
    run_server()
