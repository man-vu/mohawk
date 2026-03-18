def createList(value, length):
    if type(value) is list:
        result = []
        count = 0
        while count < length:
            for i in range(len(value)):
                if count >= length: 
                    break
                else:
                    result.append(value[i])
                    count += 1
        return result

def createListAlt(value, length):
    return [item for sublist in ([value] * length) for item in sublist] if type(value) is list else [value] * length

arr = createList([1,2,3],10)
print(arr)
# arr = createList(9,5)
# print(arr)