#!/usr/bin/awk -f

BEGIN { FS = "" }

{ for (col = 1; col <= NF; col++) map[NR, col] = $col }

func part(n) {
    result = 0
    for (row = 1; row <= NR; row++) {
        for (col = 1; col <= NR; col++) {
            if (map[row, col] != "#") continue
            for (x = 1; col+x <= NR; x++) {
                for (y = 0; row+y+x <= NR; y++) {
                    if (n == 1 && y > 0) break
                    if (map[row+y, col+x] != "#") continue
                    if (map[row+y+x, col+x-y] != "#") continue
                    if (map[row+x, col-y] != "#") continue
                    result += 1
                    # print "here", row, col
                }
            }
        }
    }
    print result
}

END {
    part(1)
    part(2)
}
