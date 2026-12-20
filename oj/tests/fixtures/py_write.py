try:
    open("/work/evil.txt", "w")
    print("WRITABLE")
except OSError:
    print("READONLY")
