# Week 3 custom detection: NetSupport RAT (Lucky Turkey exercise)
@load base/frameworks/notice

module NetSupportDetect;

export {
    redef enum Notice::Type += { NetSupport_UserAgent, NetSupport_C2_Connection };
    const c2_ips: set[addr] = { 93.152.209.36 } &redef;
}

event http_header(c: connection, is_orig: bool, name: string, value: string)
    {
    if ( is_orig && name == "USER-AGENT" && /[Nn]et[Ss]upport/ in value )
        NOTICE([$note=NetSupport_UserAgent,
                $msg=fmt("NetSupport RAT User-Agent seen: %s", value),
                $conn=c,
                $identifier=cat(c$id$orig_h, c$id$resp_h),
                $suppress_for=1min]);
    }

event connection_established(c: connection)
    {
    if ( c$id$resp_h in c2_ips )
        NOTICE([$note=NetSupport_C2_Connection,
                $msg=fmt("Connection to known NetSupport C2 %s:%s", c$id$resp_h, c$id$resp_p),
                $conn=c,
                $identifier=cat(c$id$orig_h, c$id$resp_h),
                $suppress_for=10min]);
    }
