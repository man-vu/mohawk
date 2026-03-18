# -*- coding: utf-8 -*-
import numpy as np
from skimage import data
from skimage import io
import matplotlib.pyplot as plt
from sklearn.cluster import KMeans
from sklearn.utils import shuffle
from sklearn.metrics import pairwise_distances_argmin

# first image from file
img1 = io.imread("image.jpeg")

def show_image(img, filename):
    plt.figure()
    plt.title(filename)
    plt.imshow(img)
    plt.axis('off')
    plt.show()
    
def get2DArray(arr, w, h):
    return arr.reshape((w * h, 3))

def get3DArray(arr, w, h):
    return arr.reshape((w, h, 3))

w1, h1, d = tuple(img1.shape)

img1 = get2DArray(img1, w1, h1)

def runKMeans(k):
    kmeans = KMeans(n_clusters=k, random_state=0)
    kmeans.fit(img1)
    centroids = kmeans.cluster_centers_.astype(int)
    preds = kmeans.predict(img1)
    inertia = kmeans.inertia_
    print(f"k = {k}, inertia = {inertia}")

    return inertia

data = []
for k in range(2, 12, 2):
    inertia = runKMeans(k)
    data.append([k, inertia])
    
data = np.array(data, dtype=int)

plt.plot(data[:,0], data[:,1], label="adsfasdf")
plt.show()

## Task 2
# k = 6 seems to be an elbow
k = 6

kmeans = KMeans(n_clusters=k, random_state=0)
kmeans.fit(img1)
centroids = kmeans.cluster_centers_.astype(int)
preds = kmeans.predict(img1)
inertia = kmeans.inertia_

## Replace pixels in img2 with centroids
img3 = centroids[preds]

codebook_random = shuffle(img3, random_state=0)[:k]
print("Predicting color indices on the full image (random)")
labels_random = pairwise_distances_argmin(codebook_random,
                                          img3,
                                          axis=0)
