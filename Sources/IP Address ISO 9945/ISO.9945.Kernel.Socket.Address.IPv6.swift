#if ISO_9945 && canImport(ISO_9945_Kernel_Socket_Address)

    public import IP_Address
    public import ISO_9945_Kernel_Socket_Address

    extension ISO.`9945`.Kernel.Socket.Address.IPv6 {

        public init(
            _ address: IETF.RFC.`4291`.IPv6.Address,
            port: IETF.RFC.`768`.Port = 0,
            flowInfo: UInt32 = 0,
            scopeId: UInt32 = 0
        ) {
            self.init(segments: address.segments, port: port, flowInfo: flowInfo, scopeId: scopeId)
        }
    }

#endif
