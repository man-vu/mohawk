# -*- coding: utf-8 -*-
import numpy as np 
import pandas as pd
import matplotlib.pyplot as plt

from sklearn.neighbors import KNeighborsRegressor
from sklearn.tree import DecisionTreeRegressor
from sklearn.neural_network import MLPRegressor
from sklearn.linear_model import LinearRegression

from sklearn.model_selection import train_test_split
from sklearn.preprocessing import MinMaxScaler

## 1. Load the data using pandas
    
df = pd.read_csv("Dataset/winequality-red.csv")

def printMetrics(y_test, y_preds):
    print("Correlation (r):",np.corrcoef(y_preds,y_test)[0,1])
    print("Residual Sum of Squares (RSS):",((y_preds - y_test)**2).sum())

def process_data():
    # Create X (features matrix)
    X = df.drop("quality", axis=1)
    
    # Create y (labels)
    y = df["quality"]
    
    X = MinMaxScaler().fit_transform(X)
    
    ## 3 Split the data into traning and testing sets
    X_train, X_test, y_train, y_test = train_test_split(X,y, test_size=0.15)
    
    return X_train, X_test, y_train, y_test

## 4. Use different regression technique to predict the quality of wine 

def KNNRegressor():
    n_neighbors = 4
    
    X_train, X_test, y_train, y_test = process_data()
    
    ## 4.1 KNN Algorithm
    KNN = KNeighborsRegressor(n_neighbors=n_neighbors)
    KNN.fit(X_train, y_train)
    KNN_y_preds = KNN.predict(X_test)

    print("Using KNN Algorithm")
    printMetrics(y_test, KNN_y_preds)


def DecisionTree():
    X_train, X_test, y_train, y_test = process_data()
    
    ## 4.2 Decision Tree Algorithm
    DT = DecisionTreeRegressor()
    DT.fit(X_train, y_train)
    DT_y_preds = DT.predict(X_test)
    
    print("Using Decision Tree Algorithm")
    printMetrics(y_test, DT_y_preds)

def MLP():
    X_train, X_test, y_train, y_test = process_data()
    
    ## 4.3 Multi-layer perceptron algorithm
    MLP = MLPRegressor(max_iter=500)
    MLP.fit(X_train, y_train)
    MLP_y_preds = MLP.predict(X_test)
    
    print("Using MLP Algorithm")
    printMetrics(y_test, MLP_y_preds)

def LR():
    X_train, X_test, y_train, y_test = process_data()
    
    ## 4.4 Linear Regression
    LR = LinearRegression(normalize=True)
    LR.fit(X_train, y_train)
    LR_y_preds = LR.predict(X_test)
    print(LR.coef_)
    
    print("Using Linear Regression Algorithm")
    printMetrics(y_test, LR_y_preds)

LR()