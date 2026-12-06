# ip-address

Use this package when a value can be either an IPv4 or an IPv6 address, such as a resolver's answers or a list of hosts to connect to. Start from `IP.Address`. It also re-exports ``IETF.RFC.`791`.IPv4.Address`` and ``IETF.RFC.`4291`.IPv6.Address``, so one import names both families. If you only ever handle one family, depend on ietf-rfc-791 (IPv4) or ietf-rfc-4291 (IPv6) instead. To connect or bind a socket with these values, use the Sockets IP Address product of sockets.
