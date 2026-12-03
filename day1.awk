#!/usr/bin/awk -f

{ arr[$0] += 1; }

function print_result() {
    result = 1;
    i = 0;
    for (key in arr) {
        if (++i > 3) break;
        result *= key;
    }
    print result;
}

END {
    PROCINFO["sorted_in"]="@val_num_desc";
    print_result();
    PROCINFO["sorted_in"]="@val_num_asc";
    print_result();
}
