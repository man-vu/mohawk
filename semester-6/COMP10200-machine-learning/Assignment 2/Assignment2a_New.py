# -*- coding: utf-8 -*-
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt

from collections import Counter
from sklearn.neighbors import KNeighborsClassifier
from sklearn.tree import DecisionTreeClassifier
from sklearn.ensemble import BaggingClassifier

from sklearn.model_selection import train_test_split
from sklearn.preprocessing import MinMaxScaler

from sklearn.metrics import classification_report, confusion_matrix, accuracy_score, f1_score
from sklearn.preprocessing import StandardScaler
from sklearn.model_selection import GridSearchCV

from imblearn.under_sampling import RandomUnderSampler

import seaborn as sns

# np.random.seed(42)

german_credit = pd.read_csv("Dataset/SouthGermanCredit.csv")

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
def minkowski_distance(a, b, p=1):
 	return sum(abs(e1-e2)**p for e1, e2 in zip(a,b))**(1/p)

# Function that drops target value and splits data 
def process_data(dataset, normalized):
    X = dataset.drop("credit_risk", axis=1)
    y = dataset["credit_risk"]
    
    sns.countplot(x="credit_risk", data=dataset)
    
    if (normalized == 1):
        X_normalized = pd.DataFrame(MinMaxScaler().fit_transform(X))
        return train_test_split(X_normalized, y, test_size=0.20, random_state=0)
    else:
        return train_test_split(X, y, test_size=0.20, random_state=0)
    

def classify(item, data, labels, k, distance_metric):
    from collections import Counter
    
    dists = []
    
    if (distance_metric == 0):
        dists = minkowski_distance(item, data)
    elif (distance_metric == 1):
        dists = manhattan_distance(item, data)    
    elif (distance_metric == 2):
        dists = euclidean_distance(item, data)
    else:
        dists = hamming_distance(item, data)
        
    shortestDists = dists.sort_values()[:k]
    
    counter = Counter(labels[shortestDists.index])
    
    return counter.most_common()[0][0]
    

def KNN(dataset, k, distance_metric, normalized):
    X_train, X_test, y_train, y_test = process_data(dataset, normalized)
    
    preds = []
    
    for index, test_point in X_test.iterrows():
        prediction = classify(test_point, X_train, y_train, k, distance_metric)
        preds.append(prediction)
    
    accuracy = accuracy_score(y_test, preds)
    return accuracy
    
def SKLearn_KNN(dataset, k):
    X_train, X_test, y_train, y_test = process_data(dataset)
    
    clf = KNeighborsClassifier(n_neighbors=k, p=2)
    clf.fit(X_train, y_train)
    y_pred_test = clf.predict(X_test)
    
    print(f"Sklearn KNN Accuracy: {accuracy_score(y_test, y_pred_test)}")

def startTask():
    k_factor = 2
    distance_metric = 1
    normalized = 0
    
    accuracies = []
    
    for k in range(k_factor, 6, 1):
        for dm in range(distance_metric, 3, 1):
            for n in range(normalized, 2, 1):
                accuracy = KNN(german_credit, k, dm, n)
                accuracies.append(accuracy)
    
    a = 30

startTask()
# KNN(german_credit, k_factor)
# SKLearn_KNN(german_credit, k_factor)
