{
    split($0, input, "")
    seq[0] = "r"
    seq[1] = "o"
    seq[2] = "y"
    seq[3] = "g"
    seq[4] = "b"
    seq[5] = "v"

    s = 0
    d = 0
    for (i = 1; i <= length(input); i++) {
        do {
            s = (s + 1) % 6
            d++
        } while (input[i] != seq[s])
    }
    print d
}