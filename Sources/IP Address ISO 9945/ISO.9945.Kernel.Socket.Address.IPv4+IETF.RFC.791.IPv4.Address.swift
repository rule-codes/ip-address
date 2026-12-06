#if ISO_9945 && canImport(ISO_9945_Kernel_Socket_Address)

    public import IP_Address
    public import ISO_9945_Kernel_Socket_Address

    extension IETF.RFC.`791`.IPv4.Address {

        /// The address that an ISO 9945 IPv4 socket address holds, without its port.
        public init(_ socket: ISO.`9945`.Kernel.Socket.Address.IPv4) {
            self.init(rawValue: UInt32(bigEndian: socket.address))
        }
    }

#endif
