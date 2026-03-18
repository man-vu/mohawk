import random
x = random.randint(1,10)

def enterNumber():
    while True:
        try:
            inp = int(input("guess it: "))
            return inp
        except ValueError:
            print("Not a valid value... Please try again")
        
g = enterNumber()

while g != x:
    while g > 10 or g < 1:
        if g > 10 or g < 1:
            print("Not a valid guess")
        g = enterNumber()

    if g > x:
        print("lower")
    elif g < x:
        print("higher")

    g = enterNumber()

print("You've got it!")


