BEGIN {PROCINFO["sorted_in"] = "@val_num_desc"}
{a[$1]++}
END {
    c = 0
    checksum = 1
    for (id in a) {
        c++
        checksum *= id
        if (c == 3) break
    }

    print checksum
}