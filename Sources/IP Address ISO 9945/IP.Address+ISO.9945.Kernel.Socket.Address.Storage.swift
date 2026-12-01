#if ISO_9945 && canImport(ISO_9945_Kernel_Socket_Address)

    public import IP_Address
    public import ISO_9945_Kernel_Socket_Address

    extension ISO.`9945`.Kernel.Socket.Address.Storage {

        /// An ISO 9945 socket address for an IPv4 or IPv6 address and a port.
        public init(
            _ address: IP.Address,
            // swift-linter:disable:next raw concept
            // REASON: The port as ISO 9945 socket addresses take it, 16 bits, where 0 asks for any free port; the same raw type ISO.`9945`.Kernel.Socket.Address uses.
            port: UInt16 = 0
        ) {
            switch address {
            case .v4(let v4):
                self = ISO.`9945`.Kernel.Socket.Address.IPv4(v4, port: port).storage

            case .v6(let v6):
                self = ISO.`9945`.Kernel.Socket.Address.IPv6(v6, port: port).storage
            }
        }
    }

#endif
