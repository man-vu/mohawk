import pandas as pd
import numpy as np
import matplotlib.pyplot as plt

from sklearn.naive_bayes import GaussianNB

from sklearn.metrics import classification_report, confusion_matrix, accuracy_score

from sklearn.model_selection import train_test_split

## Method for printing classification report, confusion matrix and accuracy score
def printMetrics(y_test, y_preds):
    print(classification_report(y_test, y_preds))
    print(confusion_matrix(y_test, y_preds))
    print(accuracy_score(y_test, y_preds))


## 1. Load the data using pandas
df = pd.read_csv("Dataset/SouthGermanCredit.csv")

def process_data(dataset):
    X = dataset.drop("credit_risk", axis=1)
    y = dataset["credit_risk"]
    
    return train_test_split(X, y, test_size=0.20)

def Naive_Bayes_Algorithm(bias):
    ## 4 Split the data into traning and testing sets
    X_train, X_test, y_train, y_test = process_data(df)
    
    bias_factor = bias
    
    ## 5 Fit the model to the data
    GNB = GaussianNB(priors=[bias_factor, 1 - bias_factor])
    GNB.fit(X_train, y_train)
    y_preds = GNB.predict(X_test)


    ## 6 Print the report
    # printMetrics(y_test, y_preds)
    
    ## Get a sense of confidence
    # y_predict_proba = GNB.predict_proba(X_test)
    # incorrect_confidence = y_predict_proba[y_preds != y_test]
    # correct_confidence = y_predict_proba[y_preds == y_test]

    # print("Average confidence of incorrect predictions: ")
    # print(incorrect_confidence.mean(axis=0))
    
    # print("Average confidence of correct predictions: ")
    # print(correct_confidence.mean(axis=0))
    
    return accuracy_score(y_test, y_preds)

    
def start():
    accuracies = []
    biases = []
    averages = []
    
    for b in np.arange(0.05, 0.95, 0.05):
        biases.append(b)
        for i in range(50):
            accuracy = Naive_Bayes_Algorithm(b)
            accuracies.append(accuracy)
            
        average = np.array(accuracies).mean()
        averages.append(average)
        
    plt.plot(biases, averages)
    plt.xlabel("Bias")
    plt.ylabel("Accuracy")

start()
