#if ISO_9945 && canImport(ISO_9945_Kernel_Socket_Address)

    public import IP_Address
    public import ISO_9945_Kernel_Socket_Address

    extension IETF.RFC.`4291`.IPv6.Address {

        /// The address that an ISO 9945 IPv6 socket address holds, without its port, flow information and scope.
        public init(_ socket: ISO.`9945`.Kernel.Socket.Address.IPv6) {
            let s = socket.segments
            self.init(s.0, s.1, s.2, s.3, s.4, s.5, s.6, s.7)
        }
    }

#endif
