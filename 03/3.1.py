input = open(0).read().splitlines()

grid = [list(r) for r in input]

H = len(grid)
W = len(grid[0])

squares = 0

for y in range(H):
    for x in range(W):
        if grid[y][x] != '#':
            continue

        for xx in range(x + 1, W):
            if grid[y][xx] != '#':
                continue

            dist = xx - x
            yy = y + dist

            if yy >= H:
                continue
            if grid[yy][x] == '#' and grid[yy][xx] == '#':
                squares += 1

print(squares)