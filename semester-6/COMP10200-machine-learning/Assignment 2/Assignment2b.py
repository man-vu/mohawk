import pandas as pd
import numpy as np
import matplotlib.pyplot as plt

from sklearn.tree import DecisionTreeClassifier
from sklearn.neighbors import KNeighborsClassifier
from sklearn.ensemble import RandomForestClassifier

from sklearn.metrics import classification_report, confusion_matrix, accuracy_score

from sklearn.model_selection import train_test_split
from sklearn.preprocessing import normalize

german_credit = pd.read_csv("Dataset/SouthGermanCredit.csv")

# Make it repeatable first
# np.random.seed(42)

# Function that drops target value and splits data 
def process_data(dataset):
    X = dataset.drop("credit_risk", axis=1)
    y = dataset["credit_risk"]
    
    return train_test_split(X, y, test_size=0.20)



statistics = []

# def printMetrics(y_test, y_preds):
#     print(classification_report(y_test, y_preds))
#     print(confusion_matrix(y_test, y_preds))
#     print(accuracy_score(y_test, y_preds))



def DecisionTreeAlgorithm(dataset):
    ## Use Decision Tree 
    for i in range(10,12,1):
        for j in range(10,12,1):
            for k in range(4,6,1):
                sum = []
                for l in range(50):
                    X_train, X_test, y_train, y_test = process_data(dataset)
                    clf = DecisionTreeClassifier(
                        max_depth=i, 
                        max_leaf_nodes = j,
                        min_samples_leaf=j,
                        min_samples_split = k,
                        class_weight=None
                        )
                    clf.fit(X_train, y_train)
                    score = clf.score(X_test, y_test)
                    sum.append(score)
                    
                statistics.append([i, j, k, np.array(sum).mean()])

DecisionTreeAlgorithm(german_credit)

statistics = np.array(statistics)
print(statistics.max(axis=0))
print(statistics.mean(axis=0))
