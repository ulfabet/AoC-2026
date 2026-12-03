#!/usr/bin/awk -f

BEGIN { waypoints = "roygbv" }

function analfabetically(ka, va, kb, vb) {
    order = "rvbgyo"
    return index(order, va) - index(order, vb)
}

function run(program) {
    result = 0
    current = "r"
    for (pc in program) {
        diff = index(waypoints, program[pc]) - index(waypoints, current)
        if (diff <= 0) diff += 6
        result += diff
        current = program[pc]
    }
    print result
}

END {
    split($0, program, "")
    run(program)
    asort(program, program, "analfabetically")
    run(program)
}
