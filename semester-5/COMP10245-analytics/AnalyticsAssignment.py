# -*- coding: utf-8 -*-
import numpy as np 
import pandas as pd
import matplotlib.pyplot as plt

from sklearn.neighbors import KNeighborsRegressor
from sklearn.tree import DecisionTreeRegressor
from sklearn.neural_network import MLPRegressor
from sklearn.linear_model import LinearRegression

from sklearn.model_selection import train_test_split

def printMetrics(y_test, y_preds):
    print("Correlation (r):",np.corrcoef(y_preds,y_test)[0,1])
    print("Residual Sum of Squares (RSS):",((y_preds - y_test)**2).sum())


## 1. Load the data using pandas
df = pd.read_csv("data_train.csv")

## 2. Create X and y arrays

# Create X (features matrix)
X_train = df.drop("Target", axis=1)

# Create y (labels)
y_train = df["Target"]

df2 = pd.read_csv("data_test.csv")
X_test = df2

## 4.1 KNN Algorithm
KNN = KNeighborsRegressor(n_neighbors=2)
KNN.fit(X_train, y_train)
KNN_y_preds = KNN.predict(X_test)

print("Using KNN Algorithm")
print(KNN_y_preds)

## 4.2 Decision Tree Algorithm
DT = DecisionTreeRegressor(random_state=0)
DT.fit(X_train, y_train)
DT_y_preds = DT.predict(X_test)

print("Using Decision Tree Algorithm")
print(DT_y_preds)

## 4.3 Multi-layer perceptron algorithm
MLP = MLPRegressor(random_state=7, max_iter=500)
MLP.fit(X_train, y_train)
MLP_y_preds = MLP.predict(X_test)

print("Using MLP Algorithm")
print(MLP_y_preds)


## 4.4 Linear Regression
LR = LinearRegression()
LR.fit(X_train, y_train)
LR_y_preds = LR.predict(X_test)

print("Using Linear Regression Algorithm")
print(LR_y_preds)

importance = LR.coef_
# summarize feature importance
for i,v in enumerate(importance):
	print('Feature: %0d, Score: %.5f' % (i,v))
# plot feature importance
plt.bar([x for x in range(len(importance))], importance)

bars = ('Pageviews','Unique','Avg_Time','Entrances','Bounce %','Exit %')
x_pos = np.arange(len(bars))


# Add title and axis names
plt.title('Importance of 6 used attributes')
plt.xlabel('Attributes')
plt.ylabel('Importance index')

plt.xticks(x_pos, bars)

plt.show()