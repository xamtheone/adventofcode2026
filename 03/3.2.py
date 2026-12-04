input = open(0).read().splitlines()

grid = [list(r) for r in input]

H = len(grid)
W = len(grid[0])

squares = 0

for y in range(H):
    for x in range(W):
        if grid[y][x] != '#':
            continue

        for yy in range(y, H):
            for xx in range(x + 1, W):
                if grid[yy][xx] != '#':
                    continue

                dy = xx - x
                dx = y - yy

                if y + dy < 0 or y + dy >= H or x + dx < 0 or x + dx >= W:
                    continue
                if yy + dy < 0 or yy + dy >= H or xx + dx < 0 or xx + dx >= W:
                    continue

                if grid[y + dy][x + dx] == '#' and grid[yy + dy][xx + dx] == '#':
                    squares += 1

print(squares)
