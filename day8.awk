#!/usr/bin/awk -f

/Seed/ { seed = $2 }
/start/ { start = $3 }
/length/ { plen = $3 }

func generate(s,  N) {
    while (length(s) < start + plen)
        for (i = ++N+N-1; i >= N; i--)
            s = s substr(s, i, 1)
    return s
}

func simulate(s,  N) {
    slen = length(s)
    target = start + plen - 1
    while (slen < target)
        slen += ++N
    return N
}

func password(s) {
    return substr(s, start, plen)
}

END {
    print "part 1"
    print password(generate(seed))

    print "part 2"
    start += 100000000000000
    # 1st fold
    n = simulate(seed)
    offset = start - (slen-n+1)
    start = n+n-offset-plen
    # 2nd fold
    n = simulate(seed)
    offset = start - (slen-n+1)
    start = n+n-offset-plen
    # ready
    print password(generate(seed))
}
