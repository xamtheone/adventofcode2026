{
    split($0, input, "")
    seq[0] = "r"
    seq[1] = "o"
    seq[2] = "y"
    seq[3] = "g"
    seq[4] = "b"
    seq[5] = "v"
    
    invseq["r"] = 0
    invseq["o"] = 1
    invseq["y"] = 2
    invseq["g"] = 3
    invseq["b"] = 4
    invseq["v"] = 5

    s = invseq[input[1]] 

    for (i = 0; i < 6; i++) {
        map[seq[s]] = i
        invmap[i] = seq[s]
        s--
        if (s < 0) s = 5
    }

    for (i = 1; i <= length(input); i++) {
        input[i] = map[input[i]] 
    }

    asort(input, dest)

    s = 0
    d = 0
    for (i = 1; i <= length(dest); i++) {
        do {
            s = (s + 1) % 6
            d++
        } while (invmap[dest[i]] != seq[s])
    }
    print d
}