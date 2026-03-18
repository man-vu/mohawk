def removeDuplicate(l):
    if type(l) is list:
        s = set()
        for i in range(len(l)):
            s.add(l[i])
        return s

r = removeDuplicate([1,2,3,4,5,5])
print(r)
