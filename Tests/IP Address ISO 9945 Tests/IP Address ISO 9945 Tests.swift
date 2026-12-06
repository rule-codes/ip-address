#if ISO_9945 && canImport(ISO_9945_Kernel_Socket_Address)

    import IP_Address
    import IP_Address_ISO_9945
    import ISO_9945_Kernel_Socket_Address
    import Testing

    enum `IP Address ISO 9945 Tests` {}

    extension `IP Address ISO 9945 Tests` {
        @Suite
        struct `IPv4 Address` {

            @Test
            func `IPv4 loopback socket address gives IPv4 loopback`() {
                let socket = ISO.`9945`.Kernel.Socket.Address.IPv4.loopback(port: 80)
                #expect(IETF.RFC.`791`.IPv4.Address(socket) == IETF.RFC.`791`.IPv4.Address.loopback)
            }

            @Test
            func `IPv4 address keeps every octet through a socket address`() {
                let address = IETF.RFC.`791`.IPv4.Address(rawValue: 0xC000_020A)
                let socket = ISO.`9945`.Kernel.Socket.Address.IPv4(address, port: 443)
                #expect(socket.port == 443)
                #expect(socket == ISO.`9945`.Kernel.Socket.Address.IPv4(address: address.bigEndian, port: 443))
                #expect(IETF.RFC.`791`.IPv4.Address(socket) == address)
            }
        }

        @Suite
        struct `IPv6 Address` {

            @Test
            func `IPv6 loopback socket address gives IPv6 loopback`() {
                let socket = ISO.`9945`.Kernel.Socket.Address.IPv6.loopback(port: 80)
                #expect(IETF.RFC.`4291`.IPv6.Address(socket) == IETF.RFC.`4291`.IPv6.Address.loopback)
            }

            @Test
            func `IPv6 address keeps every segment through a socket address`() {
                let address = IETF.RFC.`4291`.IPv6.Address(0x2001, 0x0db8, 0, 0, 0, 0, 0x000a, 0x0001)
                let socket = ISO.`9945`.Kernel.Socket.Address.IPv6(address, port: 443, scopeId: 2)
                #expect(socket.port == 443)
                #expect(socket.scopeId == 2)
                #expect(IETF.RFC.`4291`.IPv6.Address(socket) == address)
            }
        }

        @Suite
        struct `IP Address` {

            @Test
            func `IP addresses keep their family and value through socket address storage`() {
                let addresses: [IP.Address] = [
                    .v4(IETF.RFC.`791`.IPv4.Address(rawValue: 0xC000_020A)),
                    .v6(IETF.RFC.`4291`.IPv6.Address(0x2001, 0x0db8, 0, 0, 0, 0, 0x000a, 0x0001)),
                ]
                for address in addresses {
                    let storage = ISO.`9945`.Kernel.Socket.Address.Storage(address, port: 8080)
                    #expect(IP.Address(storage) == address)
                }
            }

            @Test
            func `storage with the IPv4 family gives the IPv4 port`() {
                let storage = ISO.`9945`.Kernel.Socket.Address.Storage(.v4(.loopback), port: 8080)
                #expect(storage.family == .inet)
                #expect(storage.ipv4?.port == 8080)
            }

            @Test
            func `empty storage is not an IP address`() {
                #expect(IP.Address(ISO.`9945`.Kernel.Socket.Address.Storage()) == nil)
            }
        }
    }

#endif
