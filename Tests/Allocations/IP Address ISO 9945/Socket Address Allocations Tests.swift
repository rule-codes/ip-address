#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IP_Address
    import IP_Address_ISO_9945
    import ISO_9945_Kernel_Socket_Address
    import Testing

    extension Allocations {
        static let ipv4 = IETF.RFC.`791`.IPv4.Address(rawValue: 0xC000_020A)
        static let ipv6 = IETF.RFC.`4291`.IPv6.Address(0x2001, 0x0db8, 0, 0, 0, 0, 0x000a, 0x0001)
        static let socket4 = ISO.`9945`.Kernel.Socket.Address.IPv4(address: ipv4.bigEndian, port: 443)
        static let socket6 = ISO.`9945`.Kernel.Socket.Address.IPv6(segments: ipv6.segments, port: 443)

        @Test
        func `socket address from an IP address`() {
            Self.record("ISO.`9945`.Kernel.Socket.Address.IPv4.init(_:port:)", expected: 0) {
                Benchmark.consume(ISO.`9945`.Kernel.Socket.Address.IPv4(Self.ipv4, port: 443))
            }
            Self.record("ISO.`9945`.Kernel.Socket.Address.IPv6.init(_:port:flowInfo:scopeId:)", expected: 0) {
                Benchmark.consume(ISO.`9945`.Kernel.Socket.Address.IPv6(Self.ipv6, port: 443, scopeId: 2))
            }
            Self.record("ISO.`9945`.Kernel.Socket.Address.Storage.init(_:port:)", expected: 0) {
                Benchmark.consume(ISO.`9945`.Kernel.Socket.Address.Storage(.v6(Self.ipv6), port: 8080))
            }
        }

        @Test
        func `IP address from a socket address`() {
            Self.record("IETF.RFC.`791`.IPv4.Address.init(_:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`791`.IPv4.Address(Self.socket4))
            }
            Self.record("IETF.RFC.`4291`.IPv6.Address.init(_:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`4291`.IPv6.Address(Self.socket6))
            }
            let storage = ISO.`9945`.Kernel.Socket.Address.Storage(.v4(Self.ipv4), port: 8080)
            Self.record("IP.Address.init(_:)", expected: 0) {
                Benchmark.consume(IP.Address(storage))
            }
        }
    }
#endif
