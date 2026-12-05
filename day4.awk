#!/usr/bin/awk -f

BEGIN { FS = "" }

func number_of_unique_characters(s,  c, arr) {
    for (c = 1; c <= length(s); c++) arr[substr(s, c, 1)]++
    delete arr["?"]
    return length(arr)
}

func pad(s, n) {
    while (length(s) % n) s = s "?"
    return s
}

func compatible(s1, s2,  len, i) {
    len = length(s1)
    for (i = 1; i <= len; i++) {
        if (substr(s1, i, 1) == "?") continue
        if (substr(s2, i, 1) == "?") continue
        if (substr(s1, i, 1) != substr(s2, i, 1)) return 0
    }
    return 1
}

func printable_with_instructions(s, n,  i, j) {
    if (n == 0) return 0
    s = pad(s, n)
    for (i = 1; i <= length(s); i += n) {
        for (j = i+n; j <= length(s); j += n) {
            if (!compatible(substr(s, i, n), substr(s, j, n))) return 0
        }
    }
    return 1
}

{
    part2_input = part2_input $0
    n = number_of_unique_characters($0)
    while (!printable_with_instructions($0, n)) n++
    total += n
}

END {
    print "part1"
    print total
    print "part2"
    n = number_of_unique_characters(part2_input)
    while (!printable_with_instructions(part2_input, n)) n++
    print n
}
