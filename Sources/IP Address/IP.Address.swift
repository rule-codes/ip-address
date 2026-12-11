extension IP {

    @frozen public enum Address: Hashable, Sendable {
        case v4(IETF.RFC.`791`.IPv4.Address)
        case v6(IETF.RFC.`4291`.IPv6.Address)
    }
}
