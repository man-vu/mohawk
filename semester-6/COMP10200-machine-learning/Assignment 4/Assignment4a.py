# -*- coding: utf-8 -*-

import numpy as np
import pandas as pd
from sklearn.linear_model import Perceptron

def perceptron_learning(data, label):
    label = np.array(label).astype(float)
    weights = np.zeros(data.shape[1])
    # weights = (np.random.rand(len(data[0])) * 2 - 1) / 10  # get a list of small random weights
    threshold = (np.random.random() * 2 - 1) / 100
    learning_rate = 0.01
    epochs = 0
    accuracy = 0

    while accuracy < 100:
        for (xs, target) in zip(data, label):
            target = float(target)

            a = (xs * weights).sum()  # Activation

            output = (1 if a > threshold else 0)

            # Adjustment after each example
            if output < target:
                weights = weights + xs * learning_rate
                threshold -= learning_rate
            elif output > target:
                weights = weights - xs * learning_rate
                threshold += learning_rate

        epochs += 1
        
        activations = (data * weights).sum(axis=1)
        preds = np.where(activations >= threshold, 1, 0)
        accuracy = np.mean(preds == label) * 100
    return (weights, threshold)


def predict(weights, threshold, data):
    activations = (data * weights).sum(axis=1)
    preds = np.where(activations >= threshold, 1, 0)

    return preds


def predict_by_sklearn(X_train, X_test, y_train, y_test):
    """Prediction by sklearn"""

    clf = Perceptron()
    clf.fit(X_train, y_train)
    preds = clf.predict(X_test)
    return preds

def load_and_process_data(test_file):
    from sklearn.preprocessing import MinMaxScaler
    from sklearn.model_selection import train_test_split
    
    df = pd.read_csv(test_file, header=None)

    X = df.iloc[:, :-1]
    y = df.iloc[:, -1]

    # Normalize the data
    X_normalized = MinMaxScaler().fit_transform(X)    
    
    return train_test_split(X_normalized, y, test_size=0.20)

def test_function(test_file):
    from sklearn.metrics import accuracy_score

    (X_train, X_test, y_train, y_test) = load_and_process_data(test_file)

    (weights, t) = perceptron_learning(X_train, y_train)

    preds = predict(weights, t, X_test)
    preds_by_sklearn = predict_by_sklearn(X_train, X_test, y_train,
            y_test)

    accuracy_rate = accuracy_score(y_test, preds)
    accuracy_rate_sklearn = accuracy_score(y_test, preds_by_sklearn)

    print(test_file + ' - ' + str(accuracy_rate) + ' - ' + str(accuracy_rate_sklearn) + '\n')
    # print(weights)
    print(t)


test_function('Dataset/000033686_1.csv')
test_function('Dataset/000033686_2.csv')
test_function('Dataset/000033686_3.csv')
test_function('Dataset/000033686_4.csv')
