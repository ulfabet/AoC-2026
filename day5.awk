#!/usr/bin/awk -f

func button_append(args) {
    value = value * 10 + args[1]
}

func button_multiply(args) {
    value *= args[1]
}

func button_divide(args) {
    value = int(value / args[1])
}

func button_replace(args) {
    gsub(args[1], args[2], value)
}

func button_octal(args) {
    value = sprintf("%o", value)
}

func button_backspace(args) {
    value = int(value / 10)
}

func press_button(n) {
    fun = button_fun[n]
    for (a in button_arg[n]) args[a] = button_arg[n][a]
    @fun(args)
}

func press_all_the_buttons(i, start) {
    if (value in cache) return
    cache[value]++
    start = value
    for (i in button_fun) {
        value = start
        press_button(i)
        if (length(value) > 4) continue
        press_all_the_buttons()
    }
}

END {
    for (i = 1; i <= NF; i++) {
        if ( match($i, /\[([0-9])\]/, m) ) {
            button_fun[i] = "button_append"
            button_arg[i][1] = m[1]
        }
        if ( match($i, /\[\*([0-9])\]/, m) ) {
            button_fun[i] = "button_multiply"
            button_arg[i][1] = m[1]
        }
        if ( match($i, /\[\/([0-9])\]/, m) ) {
            button_fun[i] = "button_divide"
            button_arg[i][1] = m[1]
        }
        if ( match($i, /\[([0-9])->([0-9])\]/, m) ) {
            button_fun[i] = "button_replace"
            button_arg[i][1] = m[1]
            button_arg[i][2] = m[2]
        }
        if ( match($i, /\[oct\]/, m) ) {
            button_fun[i] = "button_octal"
        }
        if ( match($i, /\[bksp\]/, m) ) {
            button_fun[i] = "button_backspace"
        }
    }
    # --
    print "part1"
    for (i in button_fun) {
        for (j in button_fun) {
            for (k in button_fun) {
                value = 0
                press_button(i)
                press_button(j)
                press_button(k)
                values[value]++
            }
        }
    }
    total = 0
    for (value in values) total += value
    print total
    # --
    print "part2"
    value = 0
    press_all_the_buttons()
    total = 0
    for (value in cache) total += value
    print total
}
