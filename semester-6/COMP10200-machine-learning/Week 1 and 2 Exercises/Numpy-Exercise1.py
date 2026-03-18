# -*- coding: utf-8 -*-
import numpy as np

a = np.zeros(10)

# print(a)

b = np.ones(10)

b[4] = 0

# print(b)

c = np.arange(10, 50)

# print(c)

d = np.arange(1,10).reshape(3,3)

# print(d)

e = b.nonzero()
# print(e)

f = np.random.random(size=(3,3,3))
# print(f)

g = np.random.random(size=(10, 10))
g_max = g.max()
g_min = g.min()

h = np.random.random(size=(30))
h_mean = h.mean()
# print(h)

i = np.ones((10, 10))
i[1:-1, 1:-1] = 0

j = np.random.random(size=(6,7,8))
j_index = np.unravel_index(99, (6*7*8))

k = np.tile(np.array([[1,0], [0,1]]), (4,4))