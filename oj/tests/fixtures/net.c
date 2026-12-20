#include <stdio.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <arpa/inet.h>
#include <unistd.h>
int main(){
  int s = socket(AF_INET, SOCK_STREAM, 0);
  struct sockaddr_in a = {0}; a.sin_family = AF_INET; a.sin_port = htons(443);
  inet_pton(AF_INET, "1.1.1.1", &a.sin_addr);
  int r = connect(s, (struct sockaddr*)&a, sizeof a);
  puts(r == 0 ? "NETWORK_OPEN" : "BLOCKED");   /* ต้องได้ BLOCKED */
  return 0;
}
