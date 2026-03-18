# -*- coding: utf-8 -*-
import numpy as np
import pandas as pd
from sklearn.linear_model import Perceptron
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import normalize

from sklearn.neural_network import MLPClassifier
from sklearn.tree import DecisionTreeClassifier
from sklearn.neighbors import KNeighborsClassifier

filename_base = "Dataset/000033686_"
dataset1 = pd.read_csv(f"{filename_base}1.csv", names=range(59), header=None)
dataset1 = dataset1.rename(columns={58: "target"})

dataset2 = pd.read_csv(f"{filename_base}2.csv", names=range(57), header=None)
dataset2 = dataset2.rename(columns={56: "target"})

dataset3 = pd.read_csv(f"{filename_base}3.csv", names=range(55), header=None)
dataset3 = dataset3.rename(columns={54: "target"})

dataset4 = pd.read_csv(f"{filename_base}4.csv", names=range(51), header=None)
dataset4 = dataset4.rename(columns={50: "target"})

dataset5 = pd.read_csv("Dataset/isolet5.csv", names=range(618), header=None)
dataset5 = dataset5.rename(columns={617: "target"})

## 4.3 Multi-layer perceptron algorithm
def MLPAlgorithm(X_train, X_test, y_train, y_test):
    hidden_layers = 100
    lr = 0.01
    tol=1e-04
    
    MLP = MLPClassifier(hidden_layer_sizes=hidden_layers, 
                        random_state=0, 
                        max_iter=10000, 
                        learning_rate="constant", 
                        tol=tol,
                        learning_rate_init=lr)
    MLP.fit(X_train, y_train)
    MLP_y_preds = MLP.predict(X_test)
    accuracy = round(MLP.score(X_test, y_test) * 100, 0)
    print(f"MLP: hidden layers = {hidden_layers} ,toe = {tol}, learning rate = {lr}, iterations = {MLP.n_iter_}, accuracy = {accuracy}%")

## 4.4 Decision Tree 
def DecisionTreeAlgorithm(X_train, X_test, y_train, y_test):
    DT = DecisionTreeClassifier()
    DT.fit(X_train, y_train)
    DT_y_preds = DT.predict(X_test)
    accuracy = round(DT.score(X_test, y_test) * 100, 0)
    print(f"Decision Tree: accuracy = {accuracy}%")

## 4.4 Decision Tree 
def KNNAlgorithm(X_train, X_test, y_train, y_test):
    DT = KNeighborsClassifier()
    DT.fit(X_train, y_train)
    DT_y_preds = DT.predict(X_test)
    accuracy = round(DT.score(X_test, y_test) * 100, 0)
    print(f"KNN: accuracy = {accuracy}%")

datasets = [dataset1, dataset2, dataset3, dataset4, dataset5]

for i in range(0,5,1):
    print(f"File: dataset{i+1}.csv")
    
    # Create X and Y
    X = datasets[i].drop("target", axis=1)
    y = datasets[i]["target"]
    
    ## Using Perceptron algorithm built from scratch
    # Normalize the data
    X_normalized = normalize(X)
    
    # Split datasets into training and testing sets 
    X_train, X_test, y_train, y_test = train_test_split(X_normalized, y, test_size=0.2)
    
    DecisionTreeAlgorithm(X_train, X_test, y_train, y_test)
    MLPAlgorithm(X_train, X_test, y_train, y_test)
    print("\n")
    
    





