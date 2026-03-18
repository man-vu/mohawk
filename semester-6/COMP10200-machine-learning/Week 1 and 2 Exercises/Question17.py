def countOccurrences(l):
    s = {}
    if type(l) is list:
        for i in range(len(l)):
            key = l[i]
            if s.get(key) == None:
                s[key] = 1
            else:
                s[key] += 1
    return s

a = countOccurrences([10,10,100,100,1000,1000,10000,10000])
print(a)