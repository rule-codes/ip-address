#if ISO_9945 && canImport(ISO_9945_Kernel_Socket_Address)

    public import IP_Address
    public import ISO_9945_Kernel_Socket_Address

    extension ISO.`9945`.Kernel.Socket.Address.Storage {

        public init(
            _ address: IP.Address,
            port: IETF.RFC.`768`.Port = 0
        ) {
            switch address {
            case .v4(let v4):
                self = ISO.`9945`.Kernel.Socket.Address.IPv4(address: v4, port: port).storage

            case .v6(let v6):
                self = ISO.`9945`.Kernel.Socket.Address.IPv6(v6, port: port).storage
            }
        }
    }

#endif
