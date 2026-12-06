#if ISO_9945 && canImport(ISO_9945_Kernel_Socket_Address)

    public import IP_Address
    public import ISO_9945_Kernel_Socket_Address

    extension IP.Address {

        /// The address that an ISO 9945 socket address holds, or nil when its family is not IPv4 or IPv6.
        public init?(_ storage: ISO.`9945`.Kernel.Socket.Address.Storage) {
            if let v4 = storage.ipv4 {
                self = .v4(IETF.RFC.`791`.IPv4.Address(v4))
            } else if let v6 = storage.ipv6 {
                self = .v6(IETF.RFC.`4291`.IPv6.Address(v6))
            } else {
                return nil
            }
        }
    }

#endif
