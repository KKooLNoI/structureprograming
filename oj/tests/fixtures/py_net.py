import socket
try:
    socket.create_connection(("1.1.1.1", 443), timeout=2)
    print("NETWORK_OPEN")
except OSError:
    print("BLOCKED")
