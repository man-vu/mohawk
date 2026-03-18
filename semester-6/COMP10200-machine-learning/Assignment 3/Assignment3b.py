from sklearn.naive_bayes import GaussianNB
from sklearn.metrics import classification_report, confusion_matrix, accuracy_score
from sklearn.model_selection import train_test_split
import numpy as np
import pandas as pd
import re

import xml.etree.ElementTree as et

def read_reuters(path="Reuters", limit=21578):
    ''' Reads the Reuters-21578 corpus from the given path. (This is assumed to 
    be the cleaned-up version of the corpus provided for this code.) The limit 
    parameter can be used to stop reading after a certain number of documents 
    have been read.'''
    
    def get_dtags(it, index):
        '''Helper function to parse the <D> elements'''
        dtags = []
        while it[index+1].tag == "D":
            dtags.append(it[index+1].text)
            index += 1
        return dtags, index

    docs = []
    numdocs = 0
    
    for i in range(22):
        pad = ""
        if i<10:
            pad = "0"
        print("Reading",path+'/reut2-0'+pad+str(i)+'.sgm')
        
        tree = et.parse(path+'/reut2-0'+pad+str(i)+'.sgm')
        root = tree.getroot()
        
        it = tree.getiterator()
        
        
        index = 0
        while index < len(it):
            if it[index].tag == "REUTERS":
                if numdocs == limit:
                    return docs
                docs.append({})
                numdocs+=1
            elif it[index].tag.lower() in ["topics", "places","people","orgs","exchanges","companies"]:
                docs[numdocs-1][it[index].tag.lower()], index = get_dtags(it, index)
            elif numdocs > 0:
                docs[numdocs-1][it[index].tag.lower()] = it[index].text
            
            index +=1
   
    return docs

def get_labels(docs, labeltype):
    ''' Returns a sorted list of labels from a list of documents that have 
    been parsed using read_reuters. The labeltype parameter can be "topics", 
    "people", "places", "exchanges", or "orgs".'''
    import operator
    
    labels = {}
    try:
        for doc in docs:
            for label in doc[labeltype]:
                labels[label] = 1 + labels.get(label,0)
    except:
        print("WARNING: '"+labeltype+"' not found.")
        
    return sorted(labels.items(), key=operator.itemgetter(1), reverse=True)

def textParse(text):    
    """ A utility to split a string into a list of lowercase words, removing punctuation"""
    import string
    return [word.lower().strip(string.punctuation) for word in text.split()]

def createVocabList(dataSet):
    """ dataSet is a list of word lists. Returns the set of words in the dataSet
    as a list."""
    vocabSet = set()  #create empty set
    for document in dataSet:
        vocabSet = vocabSet.union(set(document)) #union of the two sets
    return list(vocabSet)

def setOfWords(vocabList, inputList):
    """ vocabList is a set of words (as a list). inputList is a list of words
    occurring in a document. Returns a list of 1's and 0's to indicate
    the presence or absence of each word in vocabList"""
    d = {}
    for word in inputList:
        d[word] = 1
    setofwords = []
    for word in vocabList:
        setofwords.append(d.get(word,0))
    return setofwords

def bagOfWords(vocabList, inputList):
    """ vocabList is a set of words (as a list). inputList is a list of words
    occurring in a document. Returns a list of integers indicating how many
    times each word in the vocabList occurs in the inputList"""
    d = {}
    for word in inputList:
        d[word] = d.get(word,0)+1
    bagofwords = []
    for word in vocabList:
        bagofwords.append(d.get(word,0))
    return bagofwords

def cleanHtml(sentence):
    cleanr = re.compile('<.*?>')
    cleantext = re.sub(cleanr, ' ', str(sentence))
    return cleantext


def cleanPunc(sentence): #function to clean the word of any punctuation or special characters
    cleaned = re.sub(r'[?|!|\'|"|#]',r'',sentence)
    cleaned = re.sub(r'[.|,|)|(|\|/]',r' ',cleaned)
    cleaned = cleaned.strip()
    cleaned = cleaned.replace("\n"," ")
    return cleaned


def keepAlpha(sentence):
    alpha_sent = ""
    for word in sentence.split():
        alpha_word = re.sub('[^a-z A-Z]+', ' ', word)
        alpha_sent += alpha_word
        alpha_sent += " "
    alpha_sent = alpha_sent.strip()
    return alpha_sent

import nltk
nltk.download('stopwords')
from nltk.corpus import stopwords

stop_words = set(stopwords.words('english'))
stop_words.update(['zero','one','two','three','four','five','six','seven','eight','nine','ten','may','also','across','among','beside','however','yet','within'])
re_stop_words = re.compile(r"\b(" + "|".join(stop_words) + ")\\W", re.I)

def removeStopWords(sentence):
    global re_stop_words
    return re_stop_words.sub(" ", sentence)


def stemming(sentence):
    from nltk.stem.snowball import SnowballStemmer
    stemmer = SnowballStemmer("english")
    stemSentence = ""
    for word in sentence.split():
        stem = stemmer.stem(word)
        stemSentence += stem
        stemSentence += " "
    stemSentence = stemSentence.strip()
    return stemSentence


texts = []
targets = []
labels = []
bags = []


# 2. Use read_reuters to read the corpus and store it in a variable.
docs = read_reuters()

# 1. Decide which label type you are interested in (places, topics, etc) and then choose on a target label for your classifier.
places = get_labels(docs, "places")



# 3. Loop through the documents in the collection to get two lists:

def get_targets():
    global texts, targets
    targets = np.zeros(len(places) * len(docs)).reshape(len(docs), len(places))
    
    
    all_labels = list(np.array(places)[:,0])
    
    labels_dictionary = {}
    
    for i, l in enumerate(all_labels):
        labels_dictionary[l] = i
    
    for index, doc in enumerate(docs):
        target = doc.get("places")
        
        for t in target:
            targets[index, labels_dictionary[t]] = 1
        
    targets = pd.DataFrame(targets, columns=np.array(places)[:,0])


get_targets()

for doc in docs:
    bodyText = doc.get("body")
    
    label = {}
    
    if bodyText is not None:
        text = bodyText.split(',')
        # inputList = textParse(bodyText)
        # a. one containing the lists of words from each document (call textParse for this),
        texts.append(text[0])
    else:
        texts.append('')
        



texts = pd.DataFrame(texts, columns=['text'])
texts['text'] = texts['text'].str.lower()
texts['text'] = texts['text'].apply(cleanHtml)
texts['text'] = texts['text'].apply(cleanPunc)
texts['text'] = texts['text'].apply(keepAlpha)
texts['text'] = texts['text'].apply(removeStopWords)
texts['text'] = texts['text'].apply(stemming)

data = pd.merge(texts, targets, left_index=True, right_index=True)
# data = texts.join(targets)

        
from sklearn.model_selection import train_test_split

train, test = train_test_split(data, test_size=0.2, shuffle=True)

train_text = train['text']
test_text = test['text']

from sklearn.feature_extraction.text import TfidfVectorizer
vectorizer = TfidfVectorizer(strip_accents='unicode', analyzer='word', ngram_range=(1,3), norm='l2')
vectorizer.fit(train_text)
vectorizer.fit(test_text)

x_train = vectorizer.transform(train_text)
y_train = train.drop(labels = ['text'], axis=1)

x_test = vectorizer.transform(test_text)
y_test = test.drop(labels = ['text'], axis=1)

accuracies = []

from sklearn.naive_bayes import MultinomialNB

for category in list(np.array(places)[:,0]):
    print('**Processing {} places...**'.format(category))
    
    clf = MultinomialNB()
    clf.fit(x_train, train[category])
    prediction = clf.predict(x_test)
    accuracy = accuracy_score(test[category], prediction)
    accuracies.append(accuracy)
    # print('Test accuracy is {}'.format(accuracy))
    # print("\n")


