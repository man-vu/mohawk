# -*- coding: utf-8 -*-
import csv
import numpy as np
from matplotlib import pyplot as plt
from math import sqrt
# from scipy.spatial import minkowski_distance
# from scipy.spatial.distance import cityblock
from scipy.spatial.distance import euclidean
from scipy.spatial.distance import hamming


from sklearn.preprocessing import normalize

column_names = []
dataset = []
training_dataset = []
testing_dataset = []


filename = "Dataset/SouthGermanCredit.csv"

with open(filename) as file:
    reader = csv.reader(file, delimiter=",")
    column_names = next(reader)
    
    for row in reader:
        dataset.append(row)



dataset = np.array(dataset).astype(np.float)
dataset_labels = np.array(dataset[:, -1]).astype(np.int)

# np.random.shuffle(dataset)

split = round(len(dataset) * 0.75)
training_dataset = np.array(dataset[:split])
testing_dataset = np.array(dataset[split:])



# Split data into train and test sets
training_dataset_labels = np.array(training_dataset[:, -1]).astype(np.int)
testing_dataset_labels = np.array(testing_dataset[:, -1]).astype(np.int)

training_dataset_bad = (training_dataset[training_dataset_labels == 0])[:,:-1]
training_dataset_good = (training_dataset[training_dataset_labels == 1])[:,:-1]



# calculate hamming distance
def hamming_distance(a, b):
 	return sum(abs(e1 - e2) for e1, e2 in zip(a, b)) / len(a)

# calculate euclidean distance
def euclidean_distance(a, b):
    return ((a - b) ** 2).sum(axis=1) ** 0.5

# calculate manhattan distance
def manhattan_distance(a, b):
    return abs(a - b).sum(axis=1)

# calculate minkowski distance
def minkowski_distance(a, b, p):
 	return sum(abs(e1-e2)**p for e1, e2 in zip(a,b))**(1/p)


# max = training_dataset.max(axis=0)
# min = training_dataset.min()



# def graph(feature1, feature2):
#     plt.xlabel(column_names[feature1])
#     plt.ylabel(column_names[feature2])
    
#     plt.scatter(training_dataset_good[:,feature1], training_dataset_good[:,feature2], c="green", marker=".")
#     plt.scatter(training_dataset_bad[:,feature1], training_dataset_bad[:,feature2], c="red", marker=".")
    
#     plt.show()


def classify(newItem, data, labels, k):
    # Compute distance between newItem and every row in data
    distance = euclidean_distance(newItem, data)
    
    # Sort to find the k closest items to newItem
    sortedIndices = distance.argsort()
    sortedLabels = np.array(labels)[sortedIndices[::-1]]
    
    # Tally up how many of the k nearest neighbours belong to each label
    result = sortedLabels[:k]
    badVotes = result[result == 0]
    goodVotes = result[result == 1]
    
    # Return the label that got the most votes
    print(f"Good votes = {len(goodVotes)}, Bad votes = {len(badVotes)}")
    return 1 if len(goodVotes) > len(badVotes) else 0
    
    
# newItem = np.array([1.0, 3.0])
# data = training_dataset[:, [2,9]]

newItem = np.array([3,4])
# data = np.array([[5,6], [9,7]])
data = normalize(training_dataset)[:, [2,4]]

# distance = (newItem - data) ** 2
    
classify(newItem, data, training_dataset_labels, 500)