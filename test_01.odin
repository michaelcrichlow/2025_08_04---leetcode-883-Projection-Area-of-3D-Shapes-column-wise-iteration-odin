package test

import "core:fmt"
print :: fmt.println

main :: proc() {
    print(projection_area({{1, 2},{3, 4}}))
    print(projection_area({{1, 2, 3},{4, 5, 6}}))
    print(projection_area({{2}}))
    print(projection_area({{1, 0},{0, 2}}))

    l := [][]int{{1, 2, 3},{4, 5, 6}}
    
    // colum-wise iteration col row row col
    for col in 0 ..< len(l[0]) {
        for row in 0 ..< len(l) {
            val := l[row][col]
            print("val:", val)
        }
    }

    // row-wise iteration row col row col
    for row in 0 ..< len(l) {
        for col in 0 ..< len(l[0]) {
            val := l[row][col]
            print("val 1:", val)
        }
    }

}

// def projectionArea(self, grid: List[List[int]]) -> int:

projection_area :: proc(l: [][]int) -> int {
    top_down := 0
    for col in 0 ..< len(l[0]) {
        for row in 0 ..< len(l) {
            val := l[row][col]
            if val > 0 { 
                top_down += 1 
            }
        }
    }

    for col in 0 ..< len(l[0]) {
        for row in 0 ..< len(l) {
            val := l[row][col]
            print("val:", val)
        }
    }
    
    x_direction := 0
    for val in l {
        x_direction += max_iterable(val[:])
    }

    y_direction := 0
    local_array := make([dynamic]int)
    defer delete(local_array)
    
    for col in 0 ..< len(l[0]) {
        for row in 0 ..< len(l) {
            val := l[row][col]
            append(&local_array, val)
        }
        y_direction += max_iterable(local_array[:])
        clear(&local_array)
    }

    return top_down + x_direction + y_direction
}

/*
for col in len(one row) {
    for row in len(whole thing) {
        val := l[row][col]
    }
}

for val in l {
    print(val)
}

NOTE: col row row col, len(l[0]) and then len(l), val := l[row][col]
*/
