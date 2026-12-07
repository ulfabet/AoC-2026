#!/usr/bin/awk -f

BEGIN { FS = "-" }

{
    # Connect lights
    split($2, lights, ",")
    for (i in lights) {
        id = lights[i]
        ids[$1][id]++
        ids[id][$1]++
    }
}

func remove_light(light,  id) {
    for (id in ids) delete ids[id][light]
    delete ids[light]
}

func remove_corners( corners, id) {
    for (id in ids) if (length(ids[id]) == 2) corners[id]++
    if (length(corners)) for (id in corners) remove_light(id)
    return length(corners)
}

func remove_singles( singles, id) {
    for (id in ids) if (length(ids[id]) == 1) singles[id]++
    if (length(singles)) for (id in singles) remove_light(id)
    return length(singles)
}

func get_middle() {
    while (remove_singles() || remove_corners()) n++
    for (id in ids) return id
}

func get_relative_x(id,  nbr, x, counter) {
    for (nbr in ids[id]) {
        if (nbr in relative_x) {
            counter++
            x = relative_x[nbr] >= x ? relative_x[nbr] : x
        }
    }
    if (counter == 1 && x > 0) x++
    return x
}

func get_relative_y(id,  nbr, y, counter) {
    for (nbr in ids[id]) {
        if (nbr in relative_y) {
            counter++
            y = relative_y[nbr] >= y ? relative_y[nbr] : y
        }
    }
    if (counter == 1 && y > 0) y++
    return y
}

func find_neighbours(diagonal,  new_diagonal) {
    if (length(diagonal) == 0) return
    for (id in diagonal) {
        for (nbr in ids[id]) {
            if (nbr in relative_x) continue
            new_diagonal[nbr]++
            set_relative(nbr, get_relative_x(nbr), get_relative_y(nbr))
        }
    }
    find_neighbours(new_diagonal)
}

func set_relative(id, x, y) {
    relative_x[id] = x
    relative_y[id] = y
}

func set_absolute(id, x, y) {
    absolute_x[id] = x
    absolute_y[id] = y
}

func find_orientation() {
    for (dx = 1;; dx = -1) {
        for (dy = 1;; dy = -1) {
            for (id = 1; id <= 3; id++) {
                offset_x[id] = absolute_x[id] - relative_x[id] * dx
                offset_y[id] = absolute_y[id] - relative_y[id] * dy
            }
            equal = 1
            for (id = 2; id <= 3; id++) {
                equal *= offset_x[id] == offset_x[1]
                equal *= offset_y[id] == offset_y[1]
            }
            if (equal) return
        }
    }
}

func get_coordinates() {
    for (id in ids) if (length(ids[id]) == 2) break # corner
    diagonal[id]++
    set_relative(id, 0, 0)
    x = 1
    y = 0
    for (id in ids[id]) {
        diagonal[id]++
        set_relative(id, x, y)
        x = !x
        y = !y
    }
    find_neighbours(diagonal)
    set_absolute(1, 47, 30)
    set_absolute(2, 29, 59)
    set_absolute(3, 56, 35)
    find_orientation()
    return sprintf("%sx%s", offset_x[1] + relative_x[2026] * dx, offset_y[1] + relative_y[2026] * dy)
}

END {
    print "part 2"
    print get_coordinates()
    print "part 1"
    print get_middle()
}
