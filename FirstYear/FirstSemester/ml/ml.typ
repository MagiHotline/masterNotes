#import "../../../conf.typ": *

#show: conf.with(
  title: "Machine Learning",
  profs: [Cigdem Beyan],
  accademic_year: "2026/2027",
)

= Classifiers 

A fundamental *statistical approach* for classification. Hypothesis: 
- The decsiion problem is cast in _probabilistic terms_;
- All relevant *probabilities are known*. 
Goal: 
- Discriminate the different decision rules using the probabilities and associated costs 
- Estimating the *joint probability p(x,y)* from the training dataset.

#ex()[
  Let $y$ is what we want to classify and it is to be probabilistically described. There are two classes $y_1$ and $y_2$ which correspond to two possible states: 
    - P(y=y_1) = 0.7
    - P(y=y_2) = 0.3
  These are called *prior probabilities* and they are known.
  There are no measuremetns or observations available to help make a decision about which class *y* belong to.
  How do we decide? 
    - Decide $y_1$ if $P(y_1) > P(y_2)$, otherwise decide $y_2$.
    - Given the probabilities (70% for $y_1$ and 30% for $y_2$ ), the decision rule would lead to classifying y as $y_1$ since 0.7 is greater than 0.3
]

#ex()[
  Having the previous Hypothesis and additionally a single measurement $x$, which is a random variable that depends on the class $y_j$, we can get:
  $
    p(x|y_j)_j = 1,2 = "Likelihood"
  $
  i.e. the probability of having the measurement $x$ given the class $y_j$.
  When we fix the measurement $x$, the higher the likelihood $p(x|y_j)$, the more likely it is that the measurement $x$ belongs to class $y_j$.
]

== Bayes classifiers 

_Bayes formula_ is a formula that makes us able to compute the posterior probability $p(y_j|x)$, i.e. the probability of having the class $y_j$ given the measurement $x$.

$
  p(y_j | x) = P(y_j|x)p(x) = p(x|y_j)P(y_j)
$
that is 
$
  P(y_j | x) = frac(p(x|y_j)P(y_j),p(x)) arrow.long.double.l.r "posterior" = frac("likelihood" * "prior", "evidence")
$
The posterior is the probability that $y$ is $y_j$ given the observation $x$.
The most important factor is the product likelihood x prior, the evidence $p(x)$ is simply a scale factor, which ensures that 
$
  sum_(j) P(y_j|x) = 1
$
From the formula of Bayes derives the *Bayes's decision rule*:
Decide $y_j$ if $P(y_j|x) > P(y_k|x)$, $y_k$ otherwise. 

There's also *Naive Bayes Classifier*, a probabilistic based on *Bayes Theorem*. It assumes _independence_ among features. 
It calculates the posterior probability using:
$
  P(y_j|x) = frac(p(x|y_j)P(y_j),p(x))
$
Assume features $x = (x_1, x_2, ..., x_n)$ are independent given the class label $omega$:
$
  P(x|y) = P(x_1, x_2, ..., x_n | y) = product_(i=1)^n P(x_i|y)
$
_The probability of each class is determined from the training dataset._

#ex()[
  We want to classify an email as either:
  - spam
  - not spam
  We'll use a few features (words) that appears in the email.

  #image("figures/ex_class.png", width: 100%)
  + Compute class priors:
    $
      P("spam") = 3/5
    $
    $
      P("Ham") = 2/5
    $
  +  For each feature (word) and class, we estimate how often the word appears when the email belongs to that class.
  $
    P("free" | "spam") = 2/3
  $
  $ 
    P("free" | "ham") = 0/2
  $
  $
    P("money" | "spam") = 1/3
  $
  $
    P("money" | "ham") = 0/2
  $
  + Should be calcuation of evidence but in practice, for classification. $P(x)$ is the same for all classes, it's just a normalization constant. Therefore we can skip its calculation to estimate the posterior probability.
  Let's classify a new email: it contains "free", does *not* contain "Win". 
  We compute (ignoring the denominator (evidence) since its the same for both classes): 
  $
    P("free" | "Free, no win") <= P("spam") dot P("free" | "spam") dot P("money" | "spam") = 3/5 dot 2/3 dot 1/3 = 2/15
  $
  $
    P("ham" | "Free, no win") <= P("ham") dot P("free" | "ham") dot P("money" | "ham") = 2/5 dot 0/2 dot 0/2 = 0
  $

]

Classify an observation $x$ to classify $y_j$ if:
$
  P(y_j | x) = frac(p(x|y_j)P(y_j),p(x)) " is maximised"
$
- Advanteges:
  - Fast to train and predict, suitable for large datasets, 
  - Works well with high dimensional data,
- Limitations: 
  - Independecne assumption may not hold in real world scenarios, leading to suboptimal performance,
  - Zero probability problem: requires techniques for unseen features-class combinations.

=== Problems

To create an *optimal classifier* that uses the Bayesian decision rule, you need to know: 

- *Prior probabilites* P(y_i)
- *Class conditional densities* (likelihood) p(x|y_i)
The performance of a classifier _strongly_ depends on the *goodness* of these components.
But practally all this is information is not available!

More often we only have:
- A vague knowledge of the problem, from which to extract         vague *a-priori* probabilities P(y_i)
- Some particularly representative patterns, training data, used to
  train the classifier (often too few or sparse!)

=== Solutions (one of many)

We approximate it by *fitting a parametric model* (e.g Gaussian) to the training data and estiamtes its parameters using e.g., *Maximum Likelihood Estimation* (MLE). It's a standard way to estimate the parameters of a probability distribution given a set of observations.
$
  theta_j = (mu_j, sigma_j)
$
$
  P(x|y_j) approx N(mu_j, sigma_j)
$
MLE chooses the parameters values that make the observed data *the most probable*.

== MLE in Naive Bayes (discrete case)

Suppose you're training a Naive Bayes classifier with categorical features. For each class $y$ you estimate: 
- The prior $P(y)$ and the likelihood $P(x|y)$ using MLE.
  + Prior via MLE: 
  $
    P(y) = frac("number of samples with class y", "total number of samples")
  $
  + Likelihood via MLE:
  $
    P(x_i = v_k|y) = frac("count of (x_i = v_k and y)", "count of (y)")
  $

=== Continous Features: Guassian MLE

If features are continuous and you assume a Guassian likelihood: 
$
  P(x_i|y) = cal(N)(x_i, mu_(i y), sigma_(i y)) arrow.long P(x_i|y) = frac(1, sqrt(2 pi sigma_(i y)^2)) exp(-frac((x_i - mu_(i y))^2, 2 sigma_(i y)^2))
$
Then MLE gives: 
$
  hat(mu)_(i y) = 1/N sum_(j=1)^N x_(i j)
$
$
  hat(sigma)_(i y)^2 = 1/N sum_(j=1)^N (x_(i j) - hat(mu)_(i y))^2
$
These are just *sample mean and variance* of that features within each class. 

#ex()[
  Completa a casa
]

There's also other solutions for estimating the class conditional densities, such as *non-parametric methods*.

== Nonparametric classifiers

Given a set of examples, model the density function of the data without makig any assumptions about the _form of distribution_. 
Estimate the probability density function _directly from the samples_. The simplest form of non-parametric density estimation is the *histogram*.

#image("figures/hist.png", width: 100%)

Dividing the sample space into a number of bins and approximate the density at the center of each bin by the fraction of points in the training that fall into that bin.

$
  p_h(x) = 1/N frac(["# of x^(k in the same bin as x)"], ["bin width"]) 
$

The histogram requires two parameters to be defined: bin width and starting position of the first bin.
There are few problems with histograms:
- *The density* is not smooth, it *is piecewise constant*, and the estimate is discontinuous at the bin edges.
- The *discontinuities* of the estimate are not due to the underlying density;
  they are only an artifact of the chosen bin locations
- A much more serious problem is the *curse of dimensionality*, since the number of bins grows exponentially with the number of dimensions. 
  - In high dimensions we would require a very large number of examples or else most of the bins would be empty
  - As the number of features or dimensions in a dataset increases, the amount of data required to effectively cover the feature space also increases exponentially. 
  - To mitigate the curse of dimensionality, various techniques such as *feature selection*, *dimensionality reduction* (e.g., principal component analysis), and *regularization methods* are employed to reduce the dimensionality of the data while preserving its important characteristics.

== Non-parametric techniques

Before we proceed any futher let us return to the basic defintion of probability to get a solid idea of what we are trying to accomplish: 

- The probability that a vector $x$ drawn from a distribution $P(x)$ will fall in a region $cal(R)$ of the sample space is:
  $
    P = integral_(x' in cal(R)) P(x') "dx'" 
  $
  where $x$ is a particular vector we are asking about and $x'$ is a dummy variable used to sum/integrate over all vectors in $cal(R)$.
- Suppose now that $N$ vectors ${x(1), dots, x(n)}$ are drawn independently and identically distributed from the distribution. The probability that $k$ of these $N$ vectors fall in $cal(R)$ is given by the binomial distribution:
  $
    P(k in cal(R)) = binom(N, k) P^k (1-P)^(N-k)
  $
  where $binom(N, k) = frac(N!, k!(N-k)!)$ is the binomial coefficient.
  and the expected value for $k$ is $E[k] = "NP"$
  The expectation $E$ is the average value we would get if we repeated drawing samples many times.
- The mean and variance of the ration $k/N$ are 
  $
    E[k/N] = P " and " "Var"[k/N] = E[(k/N - P)^2)]=frac(P(1-P), N)
  $
  Therefore as $N$ increases, the variance of $k/N$ decreases and the estimate becomes more accurate.
  $
    P approx k/N
  $
  On the other hand, if we assume that $cal(R)$ is _so small_ that $P(x)$ does not vary appreciably within it, then:
  $
    integral_(cal(R)) P(x') d x' approx P(x) V
  $
  where $V$ is the volume of the region $cal(R)$.
- The general expression for *Nonparametric density estimation* is then:
  $
    p(x) approx frac(k, N V)
  $
  When applying this result to practical density estimation problems, two basic approaches can be adopted:
    - Fix $V$ and determine $k$ from the data. This leads to _kernel density estimation (KDE)_, e.g. Parzen window
    - Fix $k$ and determine $V$ from the data. This given rise to the *k-nearest neighbor* method.
  Both $k-N N$ and KDE converge to the true probability density as 𝑁→∞, provided that $V$ shrinks with $N$, and that $k$ grows with $N$ appropriately.

  #figure(
  image("figures/knnvspw.png", width: 100%),
  caption: "Parzen vs k-NN"
  )

== K-Nearest Neighbour

Given an unknown point $x^*$, we consider $s_i in {s_1, dots, s_N} = S$ the nearest point (NN) of the point $x^*$ if
$
  d(x^*, s_i) = min_l d(x^*, s_l), l = 1, dots, N
$
where $d(.)$ is distance measure defined on the feature space.
If you interpret each point of a set $S$ as a prototype of a class, you can then see the equation above as a rule of classification $1-NN$ associating the sample $x$ to the class $j$ to which the point $s_i$ belongs.
To calculate the distance, we usually use the *Euclidean Distance*.
$
  d(p,q) = sqrt(sum_(i=1)^n (q_i - p_i)^2)
$

#figure(
  image("figures/knn.png", width: 100%),
  caption: "We choose the class using the majority vote of the k nearest neighbors, in (a) and (b) we chose blue class, in (c) we chose red class because of the majority of the neighbours."
)

All the closest neighbors has the same *weights*, meaning that they are equally imoportant to make a decision. 
Therefore the algorithm is a very sensitive to the number *k*. 
This can be by weighing the contribution of neighbors based on distance $w = 1/(d(x^*, s_j))$, such that the closes neighbour would have more importance.

The coice of $k$ is important because: 
- If $k$ is too small, the approach is sensible to noise 
- If $k$ is too large, the neighborhood may include points from other classes, leading to misclassification.

To operate correctly the attributes must have the same value scale and must therefore be _normalized_ in the preprocessing phase. 
Normalizing the scale may not b sufficient when there are different data distributions. The mahalanobis distance is a distance measure that takes into account the correlations of the data set and is scale-invariant. It is defined as:
$
  D = sqrt((x - mu)^T S^(-1) (x - mu))
$
where $x$ is the vector of the observation, $mu$ is the mean vector of the distribution and $S$ is the covariance matrix.

When to use *mahalanobis distance* instead of euclidean distance?
- *Correlated Features*: changes in one features are associated with changes in another
- *Unequal Variances*: MD normalized the distance based on the variances of the features, preventing features with larger variances from dominating the distance calculation.
- *Outlier detection*: Outliers often have a large MD from the rest of the data points, especially if they deviate from the normal covariance pattern. 
- In *high dimensional spaces*, ED can be problematic (curse of dimensionality) incorpating information about the covarinance structure, can mitigate this issue to some extent.

#figure(
  image("figures/ex_dist.png", width: 60%),
  caption: "Euclidean distance"
)

$
  "CENTROID" = (hat(X)/Y) = mat(3.1; 3.0)
$
Euclidean distance between the centroid and the point 1 is:
$
  d = sqrt((5 - 3.1)^2 + (3 - 3.0)^2) = 2.76
$
Euclidean distance between the centroid and data point 2:
$
    d = sqrt((2 - 3.1)^2 + (4 - 3.0)^2) = 2.76
$
These means that both points are equally distant from the centroid, but they are not equally important to the classification.

#figure(
  image("figures/mahanobis.png", width: 100%),
  caption: "Mahanobis distance"
)

Mahanobis distance takes in account correlation data and since the data is very correlated the data point 1 is more important to the classification than data point 2.

How to select $k$ in $k-NN$ then? Common heuristics are:
- Often 3,5,7 
- Choose an odd number to avoid ties 
Use your training and validation data to decide $k$. 
#figure(
  image("figures/decide_k.png", width: 100%),
  caption: "We can see how the accuracy changes with different values of k. The best value of k is the one that gives the highest accuracy on the validation set. And with the K you can either overfit or underfit"
)

If there are undetermined cases (ties) there are some alternatives: 
- Arbitrary choice 
- Assign $x$ to the class that has the nearest average sample 
- Assign $x$ to the class that has the $k_i$ samples with the least distance from it

=== Pros and Cons 

The pros of K-NN are:
- Almost no assumptions about the data 
- Non-parametric 
- There is no training phase 
- Allows us to construct non-linear class boundaries and are therefore more flexible. 

#figure(
  image("figures/rgb_knn.png", width: 100%)
)

The cons of K-NN are:
- Need to handle missing data, 
- Need to be aware to overfit or underfit with the $K$ and also the distance metric must be chosen carefully,
- Sensitive to class outliers and many irrelevant attributes, 
- Computationally expensive:
  - Poor scalability, we need to perform as many comparisons as labaled data.
  - You need to store all data points, so it's better when the number of samples $N$ is low. 

Going back to PDF (probability density function) estimation:
- Instead of fixing V as in case for kernels, we fix the value of $k$ and enlarge 
the radius of the sphere to include $k$ samples. 
- Let's see the priori probabilty: 
  - Given a class $y_j$, the frequency of occurence of samples $N_j$ of class $j$
  is generally simply measured in relation to the total number of samples $N$, i.e: 
  $
    P(y_j) equiv hat(p)(y_j) = frac(N_j, N)
  $
  - 2 classes $y_i$ and $y_j$ containing $N_i$ and $N_j$ samples, respectively. $N = N_i + N_j$.
  - The local density estimation for $y_i$ is calculated as (and for similarly for $y_j$)
  $
    hat(p)(x|y_j) = 1/V k_i/N_i
  $
  such that the ratio of $k_i$($k_j$) points to the total $N_i (N_j)$ belonging to class $y_i (y_j)$, and the volume $V$:
  The Bayes rule says $p(x|y_j)P(y_i) > p(x|y_j)P(y_j)$ then 
  $
    hat(p)(x|y_i)P(y_i) > hat(p)(x|y_j)P(y_j)
    &arrow.long 1/V k_i/N_i dot N_i/N > 1/V k_j/N_j dot N_j/N\
    &arrow.long k_i > k_j
  $

  #figure(
  image("figures/guass.png", width: 100%),
  caption: "The true density, a mixture of bivariate Gaussians"
)

  #figure(
  image("figures/dis_guass.png", width: 100%),
  caption: "Density estimate for k = 10 neighbous and N = 200 examples"
)
Notice that the estimate can be "jagged" and discontinuities in the slopes 
generally occur along lines away from the positions of the points themselves.

= Decision Trees 

We are going to build a tree using the training data. 
It is composed of terminal (or leafs) nodes and non-terminal nodes. 

- *Non terminal nodes* have 2+ children and implement a routing function. 
- *Leaf nodes* have no childres (terminal) and implement a prediciton function. 
There are no cycles, all nodes have at most 1 parent excepting one, *the root node.*

A decision tree takes an input $x in X$ and routes it through its node until it reaches a leaf node. Each nde represents a variable (feature). An adge to achild node represetns the predicted value for the class based on the values. In the leaf, a prediction takes place. 

  #figure(
  image("figures/tree.png", width: 30%),
  caption: "Decision Tree"
)

Each non-terminal node $"Node"(phi, t_L, t_R)$ holds a routing function $phi in {L,R}^cal(X)$ such that there exists the left child $t_L$ and the right child $t_R$. When $X$ reaches the node, it will go to the left child if $phi(X) = L$ and to the right child if $phi(X) = R$. Here we assume that the tree is binary, but it can be generalized to more than 2 children.
Each node $"Leaf"(h)$ holds a prediction function $h in cal(Y)^cal(X)$ such that when $X$ reaches the leaf, it will output the prediction $h(X)$.
The decision tree function: 
$
  f(x)_t = cases(
    h(X) "if" t = "Leaf"(h),
    f(x)_(t_phi(x)) "if" t = "Node"(phi, t_L, t_R)
  )
  $

== Training Algorithm 

Given a training set: $cal(D) = {z_1, dots, z_n}$ we want to find a tree $t^star$:
$
  t^star = "arg"underbrace("min",t in T) E(f_t; D_n)
$
We want to find the tree that minimises the error $E(f_t; D_n)$ on the training set.
This optimisation problem has many solutions. Thus we need to impose constraints, e.g., most compact tree otherwise it could be *NP-Hard*.

You can also use _continous attributes_. Pick threshold to create a split. 

#figure(
  image("figures/learn_alg.png", width: 50%),
  caption: "Decision Tree"
)

- We need to fix a set of leaf predictions
- Fix a set of possible splitting functions 
- Tree-growing strategy recursively partitions the training set 
and decides whether to grow the leaves or non terminal nodes.

=== ID3/Cart Algorithm 

To explain this algorithm let's use an example.
Let's look at this problem.
  #figure(
  image("figures/ex_cart.png", width: 80%),
  caption: "Decision Tree"
)
- 14 training samples
- 4 features: Outlook, Temperature, Humidity, Wind
- 9 of them class "Yes" and 5 of them class "No"

#figure(
  image("figures/ex_cart_2.png", width: 80%),
)
How do you pick the best attribute? 
- Which split do you find better and why? *Outlook*, because it has a pure subset. A "pure set" is an option that there will no way that the "no" class will be picked.
- If you look at "wind", which subset of wind is better than the other? *Weak is better*, even though is not pure. 
We want to measure *purity* of the split. 
- We want to have more certain about Yes/No after the split. 
- Pure set $arrow.long$ completely certain about Yes/No.
- Impure set $arrow.long$ completely less certain.
This measure should be symmetric, i.e., it should not matter which class is Yes or No. There are a lot of diffrent ways to measure the purity, for example *entropy*.

=== Entropy 

Assume that we have binary classes (positive and negatives). For each class:

- p(+) is the proportion of positive in a subset
- p(-) is the proportion of negative in a subset
An *entropy* of _a subset_: 
$
  H(S) = -p(+) log_2 p(+) - p(-) log_2 p(-)
$
or 
$
  H(S) = sum_(c in C) -p(c) log_2 p(c)
$
- Impure set $arrow.long$ high entropy
$
  H(S) = dots =  1
$
- Pure set $arrow.long$ low entropy
$
    H(S) = dots = 0
$
The higher the entropy the more impure the set is. The lower the entropy the more pure the set is.

=== Information Gain 

We want to have maby items in the pure sets. We calculate the expected drop in entropy after each split:
$
  "Gain"(S,A) = H(S) - sum_(v in "Values"(A)) frac(|S_v|, |S|) H(S_v)
$
where: 
- $V$ is possible values of A, 
- $S$ the set of examples, 
- $S_v$ subset where $X_A = V$.

#figure(
  image("figures/ex_cart_3.png", width: 80%),
)
We use information gain to decide which attribute to pick. We want to maximize the "information gain".
- Take every attribute that you have in your data 
- Compute gain for the attribute 
- Select the attribute with the highest gain
- Highest? The one that reduces the uncertainty the most. 
We consider one split at a time, but remember the procedure is recursive.
The pros are that:
- Decision trees are interpretable,
- It is possible to read the rules of the tree. There is concise
description of what makes an item positive/negative.
- No "black box", very important for users. 

The problems of Information Gain is that sometimes just having pure subsets is not enough. It generalizes poorly in testing data. 
How to handle this? One possibility is to use the heuristic *Gain Ratio*:
$
  "GainRatio"(S,A) = frac("Gain"(S,A), "SplitEntropy"(S,A))\
  "SplitEntropy"(S,A) = -sum_(v in "Values"(A)) frac(|S_v|, |S|) log_2 frac(|S_v|, |S|)
$
where:
- $A$ is the attribute,
- $V$ are the possible values of $A$, 
- $S$ is the set of examples,
- $S_v$ is the subset where $X_A = V$,
It _penalizes attributes with many values_.
#figure(
  image("figures/ex_cart_4.png", width: 60%),
)
#figure(
  image("figures/ex_cart_5.png", width: 60%),
)
What are other measures? 
- Entropy for classifications tasks, maximize the *information gain* 
- Gini Impurity for classifications tasks, where you also need to maximize to *information gain*
- Variance, for regression tasks, where you need to minimize the *variance*.

Another problem with Decision trees is that they are very greedy so they may not find the best tree. There are also exponentially many trees. Also only axis-aligned splits are considered.

== Gini Index 

The original CART algorithm uses the GINI impurity, whereas ID3 uses Entropy or Information Gain. 
$
  "Gini" = 1 - sum_(i=1)^n p_i^2
$
While buildiing the decision tree, we would prefer to choose the features with the _least Gini index_ as the root node. This method is non-paramethric model since we are not assuming the distribution by calculating mean or variance. 

== Overfitting 

Decision trees are non-parametric models with a structure that is determined by the data. 
As a result, they are flexible and can easily fit the training set, with a high risk of overfitting. 
Standard techniques to improve generalisation apply also to decision trees (early stopping, regularization, data augmentation, complexity reduction, *ensembling*). 
A technique to reduce complexity a posteriori is called *pruning* (an operation that is applied after tree building).

=== Summary

ID3 grows decision tree from the root to down: 
- Greedily selects next best attribute using Information Gain,
- Entropy: How uncertain we are in terms of Yes/No in a set
- Inf. Gain: reduction in uncertainty following a split 
- Searches a complete hypothesis space
- Prefers smaller trees, high gain at the root
- Overfitting addressed by post-pruning 
  -Prune nodes, while accuracy increases on validation set
- Fast, compact, interpretable  

== Random Forests 

Random forest are _ensembles_ of decision trees. Each tree is typically trained on a bootstrapped version of the training set (sampled with replacement). 

#figure(
  image("figures/rand_for.png", width: 90%),
)

To improve the performance, it's better to not put any bias inside the training set, so you will need to balance the tree.
- Split functions are optimised on randomly sampled features or are sampled completely at random.
- This helps to obtain decorrelated decision trees 
- The final prediction of the forest is obtained by averaging the
predictions of each tree in the ensemble $cal(Q) = {t_1, dots, t_n}.$
$
  f_cal(Q)(x) = frac(1, T) sum_(j = 1)^T f_t(x)
$
where $1/T$ is the average of $T$ number of trees.

=== Ensemble methods

The concept of combining multiple models to improve performance is called *ensemble learning*. There are different types:
- Bagging
- Boosting 
- Stacking

Many times, ensemble methods are made with "weak learners", rather than having a few complex methods. 
A *weak learner* is a classification model that performs slightly better than random guessing.

- For instance a binary classifcation task with balanced classes, this can be a classifier performing slightly better than 50% accuracy. For example k-NN with k=1 operating on one or a subset of input variables. Or a decision tree with a single node operating on one feature.

== Bagging or bootstrapping 

*Bagging* is a technique in which we train $N$ models on $N$ different sampling of our dataset. 
This way, all models will have different predictions; we will average them in the end to obtain a single value.

#figure(
  image("figures/bagging.png", width: 90%),
)

== Boosting

Trained models are weighted based on their performance. 
The weak classifiers are learned sequentially. The more the previous classifier makes mistakes on a dataset, the more they are weighted for the enxt one. 

#ex[
  One example is called *AdaBoost* (Adaptive Boosting). It works by weighting the instances in the training dataset based on the accuracy of previous classifications.

  #figure(
    image("figures/adaboost.png", width: 70%),
  )

  + Use all training data and assing equal weights to each training sample to build a weak classifier. Check which training samples are correctly classified and which are not. 
  + Assign more withgts to the incorrectly classified samples such thtat classfying them correctly becomes more important. 
  + Re-iterate step 2 until all data points are correctly classified or until a maximum number of iterations is reached.   
]

=== Stacking

Combines the predictions of multiple ML models (_called base models_) to improve the overall performance. 
Different from boosting and bagging, the used base models are
heterogenous. Can be used for both *regression* and *classification* problems. A powerful ensemble learning algorithm that can often improve the performance of individual models. 

The basic idea of stacking is to first train a set of base modesl on the same dataset. The predictions of these base models are then used to train a meta-model, which is a higher-vel model that learns _how to combine the prediciton of the base models_ to make a better prediction.

  #figure(
    image("figures/stacking.png", width: 70%),
  )

= Linear Discriminant functions

The objective of this topic is to presetn methos for learning 
linear discriminant functions of the form:
$
  g(x) = w^T x + w_0 arrow.long.double.l.r cases(
    g(x) > 0 " " x in omega_1, 
    g(x) < 0  " " x in omega_2
  )
$
where $w$ is the weight vector and $w_0$ is the bias term. 
$
  x = [x_1, x_2, dots, x_n]\ 
  w = [w_1, w_2, dots, w_n]
$
For a problem with 2 classes the goal is to create a linear function $g(x)$ that separates the example belonging to the two classes. 
$
  g(x) = 0 arrow "either class"
$

#ex[
  #figure(
    image("figures/linear_sep.png", width: 50%),
  )
  Suppose we have se tof $m$ samples $x_1, dots, x_m$ some tagged 
  $omega_1$ and others tagged $omega_2$. 
  - We want to use these samples to determine weights $w$ and $w_0$
  of the linear discriminant function. 
  - Suppose also that there is a solution for which the probability of error is very low. 
  Thus, a reasonable approach is to look for a weight vector that classifies all of the samples correctly or that the probability of making a mistake is zero. If such a weight vector exists, the samples are said to be *linearly separable*.
]

#figure(
  image("figures/linear_sep_2.png", width: 70%),
  caption: "Linear separable data"
)

Linear discriminant functions are optimal for Gaussian distributions with *equal covariance*.
May not be optimal for other data disrtributions, but they are very simple to use. 
Knowledge of class identies is not required when using linear discriminant functions. Therefore we can say that this is a *non-parametric* method.

#figure(
  image("figures/covar.png", width: 70%),
  caption: "Linear separable data"
)

== Linear classifiers 

Every linear discriminant function defines a linear classifier, but not every linear classifier is necessarily described in the form of a "discriminant function". 

Decision boundary: $g(x) = w^T x + w_0 = 0$;
- In 2D, is a line 
- In 3D, is a plane
- In nD, is a hyperplane.

The training data is used to learn *w*. _Only w is needed to classify the new data points_. 
If a solution vector exist (if there's an hyperplane) then:
Which hyperplane a lienear classifier choose when the data is linearly separable? _The solution vector is not unique._ 

One possibility is to seek a *unit-length weight vector* that maximizes the minimum distance from the samples to the separating 
plane. Another possibility is to seek the _minimum-length weight vector_ satisfying:
$
  w^t x_i >= b, forall i
$
where $b$ is a positive constant called the margin. 
These techniques attempt to find a solution vector closer to the
“middle” of the solution region: in this way, the resulting solution is more likely to classify new test samples correctly.

#figure(
  image("figures/margin.png", width: 90%),
)

In case of a multi-class problem: 

- One-vs-rest: C-1 Classifiers are constructed, one for each class $C_i$ versus non-$C_i$. 
- One-vs-one: C(C-1)/2 Classifiers and then classify a test sample following a majority voting. 
Both lead to areas of *ambiguity*.

#figure(
  image("figures/multi-class.png", width: 100%),
  caption: "Multi-class classification: One-vs-rest and One-vs-one" 
)

== Augmented Feature Vector 

We can write the linear discriminant function as: 
$
  g(x) = mat(w_0, w)^T mat(1; x) = a^t y = g(y)
$
where $y$ is called the augmented feature vector. 
We added a dummy dimension to get a completely equivalent new homogeneneous problem. 
Feature augmentation is done only for simpler notation. Throughout these notes we replace $a$ with $w$ for simplicity, since they both refer to _weights_.
The old problem: 
$
  g(x) = w^T x + w_0
$
The new problem:
$
  g(y) = a^t  y
$
For the rest of this section, assume we have two classes.

Training error is 0 if:
$
&cases(
  g(y_i) > 0 " " forall y_i in c_1, 
  g(y_i) < 0  " " forall y_i in c_2
)\ 
&cases(
  a^t y_i > 0 " " forall y_i in c_1, 
  a^t y_i < 0  " " forall y_i in c_2
)\
&cases(
  a^t y_i > 0 " " forall y_i in c_1, 
  a^t (-y_i) > 0  " " forall y_i in c_2
)
$
This suggest a so called "normalization": 
- Replace all examples from class 2 by their negatives:
$
  y arrow -y_i, forall y_i in c_2
$
- See weight vector $a$ such that 
$
  a^t y_i > 0, forall y_i 
$
If such $a$ exists, it is called a separating or _solution vector_.
Original samples $x_1, dots, x_n$ can indeed be separated by a line in that way.

#figure(
  image("figures/norm.png", width: 90%),
)
Coming back to the “which hyperplace”
question we can see that many solutions for the
weight vector a exist.

*The solution region* corresponding to a
consists of all points classified on one side
of the hyperplane, where the hyperplane is
perpendicular to the normal vector *a*.

== Gradient Descent 

*Gradient Descent* is one of the simples approaches to calculating a _discriminant function_. It is an iterative method for progressively adjusting the *weights*. The gradient vector in space $W$ points to the direction on a *maximum deviation* of a function to be maximized/minimized.

#figure(
  image("figures/grad_desc.png", width: 80%),
)

The procedure consists of updating the vlaue of the weight vector at the $k+1$ step with a contribution proportional to the gradient module calculated at the previous step:
$
  w(k+1) = w(k) - rho_k nabla J(w(k))|_(w=w(k))
$
where $J(w)$ is an *evaluation function (loss function)* that must be minimized. $J(w)$ is chosen in such a way as to reach the minimum when $w$ approaches the optimal solution; 
That is, J(w) should be convex, and w is the solution vector.
The minimum of J(w) is obtained by moving w in the direction opposite to the gradient (in the direction of steepest descent).
Gradient descent is *guaranteed to find only a local minimum*. Very popular, as it is simple and applicable to any function.
#figure(
  image("figures/local_min.png", width: 50%),
)
$nabla$ is the gradient operator symbol given by:
$
  nabla J = mat(frac(partial J, partial w_1); frac(partial J, partial w_2); dots; frac(partial J, partial w_n)) "  "
 w(k+1) = w(k) - rho_k nabla J(w(k))|_(w=w(k))
$
$rho_k$ (learning rate) is an appropriate scalar value that varies
with the iteration k, fixing the "magnitude" of the correction.
At the $k$-th iteration:
- Start with a chosen weight vector $w(1)$ and calculate its gradient $J(w(1))$
- Then move from $w(1)$ in the direction of the steepest descent (opposite to the gradient) by a fixed step size $rho_k$ to obtain a new vector $w(2)$. 
The main issue is how we use the optimal choice of $rho_k$.
- if $rho_k$ is too *large*, gradient descent may overshoot the minimum and possibly never find the minimum. 
- if $rho_k$ is too *small*, gradient descent may take a long time to converge to the minimum.

== Perceptron 

Let's learn a *binary classifier* with linear discriminant function. 
To do so we need to choose a $J(w)$ such that the gradient descent can solve it,
in this way we can find the minimum of $J(w)$. 
A good choice is *Perceptron* criterion function: 
$
  J(w) = -sum_(x_i in M) y_i w^T x_i
$
where $X$ si a set of samples misclassified by $w$.
J(w) is a non-negative since $w^t x_i < 0$ for all misclassified 
samples. Do not forget to "normalize" the training set by replacing all
examples of $omega_2$ by their negatives.
We want to use gradient descent to solve the $J(w)$ so that it can converge,
however, for such data (not linearly separable), _we cannot converge_.
To find the minimum of $J(w)$, we use gradient descent,
which is defined by: 
- $i$-th component of the gradient vector is equal to:
$
J(w) = -sum_(i in X) w^T x_i arrow.double nabla J = -sum_(i in X) x_i\
w_(k+1) = w_k + rho_k sum_(i in X) x_i "when" rho_k = 1 /k 
$
Notice that $nabla J$ does not depend on $w$ but only on the misclassified samples.
Perceptron is the first *neural network*, whcih was then evolved to more
complex versions such as *multi-layer perceptron*.

#ex[
  // fai a casa
]

=== Relaxation

There are different relaxation methods:

- The $J(w)$ takes the form:
  $
    J_q(w) = sum_(x_i in M) (w^T x_i)^2
  $
  also this function takes into account the missclassified samples and 
  is minimised when *w* is the solution vector. 
  The main difference is that its *gradient is now continuous* 
  whereas the gradeint of the perceptron function $J$ is not. 
  Such functions are suitable for finding smooth surfaces but this may lead
  problems.
- Another option for $J(w)$ is:
$
  J(w) = 1/2 sum_(x_i in M) frac((w^T x_i)^2, ||x_i||^2)
$

== MSE 

The classical MSE criterion provieds an alternative to the perceptron rule.
The perceptron rule only consider misclassified samples, since these are the only 
ones that violate the $J(w)$.
Instead, the MSE criterion looks for a solution involving *all of the samples*.
The goal is to verify $w^t x_i = b$ where the $b$ are some arbitrarily specified positive constants.
We have now changed the problems:
- *Perceptron*: $w^t x_i > 0$ for all samples $x_i$ this solve sthe system
  of linear inequalities 
- *MSE*: $w^t x_i = b$ for all samples $x_i$ this solve the system of linear equations.

The MSE procedure is the following:
- Choose positive constants: $b_1, dots, b_n$
- Try to find a weight vector *w* such that $w^t x_i = b$ for all samples 
  $x_i$. 
- If we can find a weight vector $w$ then $w$ is a solution because 
  $b_i$'s are all positive. 
- Consider all the samples.

For consistency, we will contiue assuming that examples from class 
$omega_2$ have been replaced by ther negative vector, although 
this is not a requirement for the MSE solution. Thus we have:
$
  X_(i, n+1) = 1 "for" omega_1 "and" X_(i, n+1) = -1 "for" omega_2
$
We then obtain $N$ equations with N = N_1 + N_2. 
We need to salve N equations. In matrix notation we have:
$
  X dot w = b
$
when: 
$
  X = mat(x_(1,1), dots, x_(1,n+1), plus.minus 1; dots, dots.down, , dots.v; x_(N,1), dots, x_(N,n+1), plus.minus 1;)\
  b = mat(b_1; dots; b_N)\
  w = mat(w_1; dots; w_(n+1))
$
Thus we need to solve a linear system:
$
  X dot w = b
$
Generally $N >> n+1$ so there are more equations than unknowns. 
$
  X dot w = b arrow w = X^-1 b 
$
let's now inject the error vector (needed for the loss function) defined 
as
$
  e = X dot w - b
$
Imagine this as $b$ is the real class label and $X w$ is your predictions.
MSE finds $w$, which minimises the length of the error vector $e$. 
Thus minimise the minimum squared error criterion function $J(w)$:
$
  J_M(w) = (X w - b)^t (X w - b) = ||X w - b||^2 
$
Unlike the perceptron criterion, by the MSE function is quadratic
and differentiable. Therefore we can find its minimum analalytically 
by setting the gradient to zero. The gradient of the objective function 
$J_M(w)$: find derivative of $J_M(w)$ wrt to w.
Let's denote $Y = X w - b$, then $J_m(w) = Y^t Y$; 
now differentiating $J_M(w)$ with respect to $w$:
$
  frac(partial J_M(w), partial w) &= d/(d w) (Y^t Y)\ 
  &= 2 Y^t frac(partial Y, partial w)\
  &= 2 (X w - b)^t X
$
By setting the gradient to zero, this becomes:
$
  2(X w - b)^t X = 0 arrow.double X^t X w = X^t b 
$
If we multiply by $[X^t X]^(-1)$, we get $w = [X^t X]^(-1) X^t b = X^hash b$
where $X^hash = [X^t X]^(-1) X^t$ is the _pseudo-inverse of $X$_.
Consequently, $w = X^hash b$ is the optimal solution according to the 
MSE method.
In properties of MSE: 
- $w = X^hash b$ shows that MSE solution depends on the margin vector $b$.
- If b is arbitrarily fixed, there is no evidence that the MSE solution
  gives a separator vector in the case of linear separability. 
- MSE pays too much attention to *outlier examples*. Because MSE squares the error, 
  larger error have a disproportionate influence on the solution. 
- For classification, where _we only care about which side of the boundary
  a sample is on_, this sensitivity is undesirable.
- $X^hash$ is difficult to obtain, as this requires inverting a large matrix  
  which is expensive for high-dimensional data, impossible if $X^t X$ is singular (non-invertible)

== Least MSE 

Considering one *sample at a time* we get the LMS rule: 
$
  w_(k+1) = w_k + rho_k (b_i - w_k^t x_k) x_k
$
such that $b_k$ is the value for the k-th sample of the margin b 
i.e. it depends on the sample $x_k$.
This method is called Widrow-Hoff, least-mean-squares (LMS) or
delta rule. It reduces storage requirements by considering single samples sequentially.

Windrow-Hoff rule "corrects" $w_k$ whenever $w_k^t w_k != b_k$. 
The weight change is:
$
  delta w_k = w_(k+1) - w_k = rho_k (b_k - w_k^t x_k) x_k
$
+ Prediction is correct: 
  - $b_k - w_k^t x_k = 0$ 
  - $delta w_k = 0$ 
  - No change in the weight vector.
+ Prediction is incorrect:
  - $b_k - w_k^t x_k != 0$ 
  - $delta w_k != 0$ 
  - Weight vector is updated in the direction of the sample $x_k$.

== The Ho-Kashyap method 

The main limitation of the MSE criterion is the lack of guarantees that a separating hyperplane will be found in the linearly separable case. All we can say about the MSE rule is that it minimises:
$
  ||X w - b||^2 "when" b "is chosen arbitrarily"
$
This means that whether MSE finds a separating hyperplane or not
depends on how properly the margin b is selected (notice that in some sources b is referred to as target outputs).

If the training samples are linearly separable, then there must be
vectors $w^*$ and $b^*$ such that $X w^* = b^* > 0$ where $b* > 0$, meaning that every component of $b^*$ is positive.
If $b^*$ were known, one could simply use MSE solution to compute
separating hyperplane. The idea is to both find $w^*$ and $b^*$.
Minimize the following criterion function, restricting to positive b: 
$
  J_(h k)(w b) = ||X w - b||^2\
  J_(h k)(w^* b^*) = 0
$
As usual take partial derivatives wrt to $b$ and $w$:
$
  frac(partial J_(h k)(w b), partial w) = 2 X^t (X w - b)\
  frac(partial J_(h k)(w b), partial b) = -2 (X w - b)
$
Use gradient descent to find the minimum of $J_(h k)(w b)$: 
Alternate the two steps below until convergence.
- Fix $b$ and minimise $J_(h k)(w b)$ wrt $w$ 
- Fix $w$ and minimise $J_(h k)(w b)$ wrt $b$
Let $e_k = X w_k - b_k$ in the linearly separable case:
- If $e_k = $ the solution has been found. 
- One of the components of $e_k$ is positive, algorithm continues 
In non separable case: 
- $e_k$ will have only negative components eventually, thus found   proof of non-seperability
- No bound on how mainy iterations is needed for the proof of nonseperability.

= Dimensionality reduction

== Problems until now

There are some problems with high-dimensional data:
- Curse of dimensionality 
- Overfitting
In practical problems you may find training data in various forms:
- Few samples
- Few sampels and many features 
- Fixed features that cannot be selected 
- Not-indipendent features 
There are two important things to consider for designing a classifier: 
- *Computational complexity* of the system. More features just means bigger storage.
- The *influence of dimensionality* (number of features) of the training set on the performance of the classifier.
If the features are statistically independent, then it is more likely to
achieve the optimal performance.
In general, if the performance is not in the desired level, you can add
features, but this brings in the cost of complicating the classifier and
the feature extractor. If adding features leads to worse performance, then this could be because:

- Choosing an incorrect model (e.g., Gaussian hypothesis or conditional probability hypothesis)
- Insufficient number of samples.

== Complexity and Overfitting

*Complexity* increases increases when number of features aka dimensionality d increases. A lot of methods already have at least $O(n d^2)$ complexity, when n is
the number of samples (For example, covariance matrix calculation). This, as $d$ increases, $O(n d^2)$ complexity may be really costly. If $d$ is large, and the number of samples $n$ is too small (or in some cases even smaller), then the problem of curse of dimensionality appear. If the model gets too complicated for the data and *overfitting may occur*.

*Overfitting* occurs when a model learns _to perform well on training data_ but fails to generalize to unseen data. When $d$ is high, the data become increasingly sparse and spread out in the high-dimensional space. This can lead to overfitting because:

- The model may learn patterns that are specific to the training data.
- The model has more freedom to fit the noise (e.g., irrelevant features) in the training data rather than the underlying patterns

#ex[
  add exmaple here
]

Overall if $n$ samples is dense enough in 1D, then in $d$ dimensions we need $n^d$ samples. *Pay attention that $n^d$ grows really to fast as a function of $d$*.
For a fixed number of samples, as weadd features, the classification error becomes:

#figure(
  image("figures/overfitting.png", width: 90%),
)

== Dimensionality reduction 

The aim is to represent samples with fewer features, while preserving the structure of the data as much as possibile and keep only structure that affects class separability. We will construct a new set of dimensions, e.g. by the linear combination of original dimensions. Combine in _somehow_ old features to create new features. Ideally the new features vector should retain all important inforamtion from the old feature vector. 

#def(title: "Dimensionality reduction")[
  We look for a transformation $W$ that leads from poorly structured $y$ samples into a new simpler, but more discriminant features set $x$ for classification:
  $
    x = W y
  $
  where $X$ represent the new features with $k$ data points ($k times m$) and $Y$ represent the original features with $k$ data points ($k times n$) and $n >> m$.
]

=== Principal Component Analysis 
One way to do it is principal component analysis (PCA). The most frequently sued method to reduce dimensionality. 
PCA defines a set of principal components:

- 1st component: direction of the greatest variability (largest variance) in the data
- 2nd component: perpendicular to 1st, greatest variability of what is left..
- and so one until original dimensionality. 
Once you obtain the new features representations (new dimensions)

- Change the coordinates of every data point to these new dimensions, then apply the ML algorithm
- Note that the new feature representations has the same variance as old features. _PCA preserves the largest variances in the data._

#figure(
  image("figures/PCA.png", width: 90%),
  caption: "In 3D figures you can see how the first component has largest invariance in the third dimension. Than we take the perpendicular one and so one"
)

You need to apply PCA when:
- You want to reduce the number of variables, but aren’t able to identify variables to completely remove from consideration
- You want to ensure your variables are independent of one another
- You are comfortable making your independent variables less interpretable

If specifically don't need the third condition then you *should not* use PCA.
What is the direction of largest variance in data?
If $x$ has multivariate distribution $N(mu, Sigma)$, direction of largest variance is given by *eigenvector* corresponding to the largest *eigenvalue* of $Sigma$. 
Therefore we need to be looking at the covariance matrix of the data. PCA can be applied to distributions also other than Gaussian.

#figure(
  image("figures/eigenvector.png", width: 20%),
)
The PCA algorithm goes like this: 

+ Standardize the given data.
  - Subtract the mean of each feature from the data. (The new data has zero mean.)
+ Calculate the covariance matrix of the standardized data.
+ Compute the eigenvectors and eigenvalues of the covariance matrix.
+ Sort the eigenvalues in descending order and choose the top k eigenvectors as principal components. 
+ Multiply the standardized data matrix obtained in Step 1 by the selected principal components matrix. In this way, you obtained the new features with k number of features.

== TODO: PCA with Math

#ex[
  Another example here 
]

=== Finding the Top K

In the previous examples we had only 2 features then if we want to drop some of
the dimensions, it is trivial to represent data in the form of one dimension. 
How do we define how many principal compenents to take (the Top $K$)? 
Depends on the goal and the application. No means of validating it, unless we use it in the context of a
supervised method (e.g., reduce the input dimensionality for a
supervised algorithm). Nonetheless, we can compute the cumulative proportion of
eigenvalues for the first k principal components, allowing us to
estimate the amount of information loss. As a threshold, one can use 90%, 95%, etc.

=== PCA Drawbacks 

PCA assumes that the variables are *linearly correlated*, in many cases,
we already know that they are not. Only the axes with the *greatest variance* 
are considered, there are some cases in which this involves huge mistakes.

#figure(
  image("figures/pca_p.png", width: 40%),
  caption: "We can see here that the variance that will be chosen will be the
  second dimension since has the largest variance"
)

Dimensionality reduction with linear methods like PCA allow us to:

- Visualize the training set and then work on it.
- Reduce the time and space complexity
- Remove multi-collinearity (can be helpful to handle overfitting)
- Remove irrelevant features from the data
- Handle curse-of dimensionality
- Once dimensionality reduction is applied, we typically apply classification or 
  other tasks using the new feature space.

== Non-linear Dimensionality Reduction. 

There are few other DR but this time non-linear including:

- *t-Distributed Stochastic Neighbor Embedding (t-SNE)*: is effective for visualizing 
  high-dimensional data in lower dimensions, often used for clustering.
- *Uniform Manifold Approximation and Projection (UMAP)*: preserves both global and local structures of the data.
- *Autoencoders*: Neural network-based models that learn a compressed representation of the data.
- *Factor Analysis*: A probabilistic model that assumes observed variables are linear combinations of underlying factors plus noise.
- *Isomap (Isometric Mapping)*: Non-linear method that focuses on preserving the geodesic distances between all pairs of data points.
- *Locally Linear Embedding (LLE)*: Non-linear method that seeks a
  low-dimensional representation while preserving the local
  relationships within neighborhoods.
- *Kernel PCA*: Extends PCA using the kernel trick, allowing it to
  capture non-linear relationships.
- *Random Projection*: A simple, computationally efficient method that projects data onto a lower-dimensional subspace with a random
  projection matrix.


=== t-Distributed Stochastic Neighbor Embedding (t-SNE)

t-SNE is a nonlinear technique that is well suited for embedding high
dimension data into lower dimensional data (2D or 3D) for data visualization.
Non-linear dimensionality reduction means that the algorithm allows
us to separate data that cannot be separated by a straight line.
*Stochastic means* not definite but random probability (standard deviation is unknown)
*Neighbor Embedding* means find the similarity among the data samples
which are in a neighborhood. t-SNE is an algorithm that generates slightly different results each
time on the same data set, focusing on retaining the structure of
neighbor points. It is an indeterministic approach.

=== t-SNE algorithm 

It goes like this: 

+ Given a dataset $X$ with n data points in a high-dimensional space
  (D-dimensional), compute pairwise similarities between data points
  using a conditional Gaussian probability distribution $P_(i j)$
  $
    P_(i j) = frac(exp((-||x_i - x_j||^2) / (2 sigma^2_i)), sum_(k eq.not l) exp((-||x_k - x_l||^2) / (2 sigma^2_k)))
  $
  where $||x_i - x_j||$ is the Euclidean distance between points $x_i$ and $x_j$, and
  $sigma_i$ is the *variance* that is given as an input. We do not set the variance
  directly. Instead, we specify the expected number of neighbors, called
  *perplexity*.
  _A perplexity is more or less a target number of neighbors for our central
point. Basically, the higher the perplexity is the higher value variance has._
+ To make the optimization easier, the probabilities are symmetrized
  and obtain $hat(P)_(i j)$ that represents our high dimensional data:
  $
    hat(P)_(i j) = ((P_(i j) - P_(j i)) / (2n))
  $
+ Define a lower-dimensional representation $Y$ for the data points (d-
  dimensional, where d is usually 2 or 3).
+ Compute pairwise similarities $Q_(i j)$ in the lower-dimensional space
  using a t-distribution:
  $
    Q_(i j) = frac((1 + ||y_i - y_j||^2)^(-1), sum_(k eq.not l) (1 + ||y_k - y_l||^2)^(-1))
  $
  where $y_i$ and $y_j$ are the coordinates of the corresponding points in the
  lower dimensional space.
+ Symmetrize the pairwise similarities to obtain $hat(Q)_(i j)$
  $
    hat(Q)_(i j) = ((Q_(i j) + Q_(j i)) / (2n))
  $
+ Our goal is to find new dimensions through optimization such that
  all $hat(P)_(i j)$ and $hat(Q)_(i j)$ are as close as possible. 
  This closeness is found by Kullback-Leibler divergence:
  $
    C = sum_i "KL"(hat(P)_(i j)||hat(Q)_(i j)) = sum_i sum_j hat(P)_(i j)log(frac(hat(P)_(i j), hat(Q)_(i j)))
  $
  _A higher Kullback-Leibler (KL) divergence between two probability
  distributions indicates a greater dissimilarity or mismatch between them._
+ Use gradient descent to minimize the KL divergence with respect to
  the coordinates $Y$ in the lower-dimensional space.


#figure(
  image("figures/pca_vs_tsne.png", width: 80%),
)

= Kernel-based Learning methods & Support Vector Machines

== Large Margin Classifier 

The margin of a classifier is the distance to the closest points of either
class. Large margin classifiers attempt to maximize this.
For any separating hyperplane, there exists a set of “closest points”. These are called the *support vectors*.
For $n$ dimensions, there will be at least $n+1$ support vectors.
The samples that lie exactly on these two boundary hyperplanes H1 and H2 are called
Support Vectors. They are the critical points that determine the position and
orientation of the separating hyperplane (the middle line).

How to measure the margin? Notice that the margin is the distance to the support
vectors, i.e., the “closest points”, on either side of the hyperplane.
When deriving the SVM margin mathematically, we typically compute the distance from the separating hyperplane:
$
  w dot x + b = 0
$
to one side of the margin, e.g. to
$
  w dot x + b = 1
$
The distance is:
$
  d = 1/(||w||)
$
however, since the *total margin* is the distance between both margin boundaries:
$
  w dot x + b = 1 "  " w dot x + b = -1
$
The *full margin width is*: 
$
  d = 2 / (||w||)
$

#figure(
  image("figures/margin_svm.png", width: 80%),
)

*Select the hyperplane with the largest margin where the points are classified
correctly and outside the margin!*

Maximizing the margin is equivalent to minimizing the norm of the
weights (subject to separating constraints). 

$
  min_(w,b) ||w||\
  "subject to: " y_i (w dot x_i + b) >= 1, forall i
$
The minimization criterion wants w to be as small as possible!
The constraint makes sure that the data is *separable*!

== Soft Margin Classification

What do we do if the dataset is not linearly separable? 

#figure(
  image("figures/soft_margin.png", width: 80%),
)

This quadratic optimization does not converge for non-linearly separable
datasets. Therefore, we need to do some modifications.
We modify the constraints by adding “slack” variables, which enable vectors to cross the margin.
$
  y_i(w dot x_i + b) >= 1 - xi_i, forall i
$
The value of the $xi_i$ indicates the position of the vector w.r.t to the hyperplane. So the minimize function becomes:
$
  min_(w,b) ||w||^2 + C sum_i xi_i\
  "subject to: " y_i (w dot x_i + b) >= 1 - xi_i, forall i "with" xi_i >= 0
$
$C$ is a regularization parameter. Small $C$, large marigin, constraints to be easily ignored. Large $C$ it's a very narrow margin and constraints are hard to ignore. In other words:
- C is a user-defined parameter that represents the _cost_ for misclassified data.
- C determines the sensitivity of the classifier to the errors and its generalization performance.
To find the slack variable you can see it as:
$
  xi_i = cases(
    0 &"if" y_i(w dot x_i + b) >= 1, 
    1 - y_i (w dot x_i + b) &"otherwise"
  )
$
or
$
  xi_i &= max(0, 1 - y_i (w dot x_i + b))\
  &= max(0, 1 - y y') "Hinge Loss"
$
Where $y$ is the true label and $y'$ is the predicted label. The hinge loss is a convex function that penalizes misclassified points and points that are within the margin.
Or you can derive this other formula:
$
  min_(w,b) ||w||^2 + C sum_i max(0, 1 - y_i (w dot x_i + b))\
$
This is an unconstrained problem.

== Support Vector in Non-linear case 

Support vectors are all points for which a slack variable exists.
Datasets that are non linearly separable with some noise work out great. 

= Clustering 

Up to now we mostly considered supervides learning scenarios, where are given: 
- Samples $x_1, dots, x_n$
- Class *labels* for all samples 
We now consider unsupervised learning and particularly clustering, where we are given only the samples $x_1, dots, x_n$ and not class labels and we want to find a way to group them into clusters.

#def(title: "Clustering")[
  Clustering is an area of unsupervised leraning in which we find "clusters" or groups of similar points within the data without having a label.
]

Clustering can be used to merge all the techniques we have seen so far, for example to reduce the number of samples in a dataset, etc. 

Once you apply the clustering, we have to assume that inside of each clusters, the samples inside that cluster are *similar*.
*We still need to evaluate our model even withouth labels*. 

We also need to know *how many clusters we want to find*. Clustering problem would be pretty easy if we already know the number of clusters, but in many cases we don't know it.

== Proximity measures

We could use the distance function in order to find clusters.

#ex[
  Object recognition and face recognition need to be invariant to translation, rotation, scale, etc.
]

There are many distance functions that can be used to measure the dissimilarity between two samples. Some of the most common distance functions are:

- *Euclidean disatance* is the most common distance function:
  $
    d(x_i, x_j) = ||x_i - x_j||_2 = sqrt(sum_k (x_(i k) - x_(j k))^2)
  $
- *Manhattan distance* is the sum of the absolute differences between the coordinates of the points:
  $
    d(x_i, x_j) = ||x_i - x_j||_1 = sum_k |x_(i k) - x_(j k)|
  $
- *Hamming distance* is the number of positions at which the corresponding elements are different:
  $
    d(x_i, x_j) = sum_k 1_(x_(i k) eq.not x_(j k))
  $
- *Cosine similarity* measures the cosine of the angle between two vectors. Very popular also in Deep Learning. It's useful because of the scale invariant measure so scale should not matter in the similarity measure.
$
  "CosSim"(x,x') = frac(x^T dot x', ||x||_2 ||x'||_2) = cos(theta)
$
where: 
- $x$ and $x'$ are the two vectors being compared.
- $x^T$ is the transpose of vector $x$.
- $||x||_2||x'||_2$ is the Euclidean norm (magnitude) of vector $x$ and vector $x'$.

When we apply Clustering we really have a lot methods and we divide them based on their characteristics:
- *Hard clustering*: each sample belongs to exactly one cluster.
- *Soft clustering*: each sample can belong to multiple clusters with different degrees (Fuzzyness) of membership.

== Clustering approaches

There are a bunch of algorithms that try to partition the data into clusters. Some of the most common clustering algorithms are:
- *Paritioning Clustering*: The most common example is K-means clustering. It partitions the data into k clusters by minimizing the sum of squared distances between the samples and their respective cluster centroids.
- *Hierarchical Clustering*: This approach builds a hierarchy of clusters either by agglomerative (bottom-up) or divisive (top-down) methods. The result is often visualized as a _dendrogram_.
- *Density Based Clustering*: Clusters are defined as dense regions of data points separated by regions of oower point density. DBSCAN (Density-Based Spatial Clustering of Applications with Noise) is a popular example.
- *Centroid Based Clustering*: Similar to partitioning clustering, but focuses on finding cluster centroids. K-means is also an example of this approach.
- *Distribution Based Clustering*: Assumes that the data is generated from a mixture of underlying probability distributions. Gaussian Mixture Models (GMM) are a common example.
- *Graph-Based Clustering*: Represents the data as a graph and uses graph partitioning techniques to find clusters. Spectral clustering is an example of this approach.
- *Subspace Clustering*: Finds clusters in different subspaces of the data, useful for high-dimensional data. Subspace clustering methods consider that not all features are _equally relevant_ for all clusters. Focusing on relevant feature subsets can lead to more accurate and interpretable clustering results.
- *Self-Organizing Maps (SOM)*: A type of artificial neural network that uses unsupervised learning to produce a low-dimensional representation of the input space, preserving the *topological* properties of the data. SOMs provide a powerful visualization tool.

=== K-Means 

The most well-known and popular clustering algorithm. We have to know a priori how many clusters we need *k*. Fine with numerical attributes, but not with the categorical attributes. 
It'

== DBSCAN: Density-Based Spatial Clustering of Applications with Noise

DBSCAN is a density-based clustering algorithm that groups closely packed data points together based on a specified distance and density threshold. It is particularly effective for discovering clusters of arbitrary shapes and identifying noise (outliers).

== Key Parameters

- *$epsilon$ (Epsilon):* The radius defining the neighborhood around a data point.
- *$text("MinPts")$:* The minimum number of data points required within the $epsilon$-neighborhood to form a dense region (core point).

== Point Classifications

Given $epsilon$ and $text("MinPts")$, every data point is classified into one of three categories:
- *Core Point:* A point that has at least $text("MinPts")$ within a radius of $epsilon$.
- *Border Point:* A point that lies within the $epsilon$-neighborhood of a core point, but does not have enough neighbors ($< text("MinPts")$) to be a core point itself.
- *Noise Point (Outlier):* A point that is neither a core point nor a border point.

== Algorithm Steps

+ For each unvisited data point, determine its neighborhood based on radius $epsilon$.
+ If the number of neighbors is $gt.eq text("MinPts")$, create a new cluster and add the data point and its neighbors to this cluster.
+ Expand the cluster by recursively checking the neighbors of the newly added neighbors, applying the same $text("MinPts")$ density condition.
+ Repeat steps 1 to 3 until all data points have been visited.

== Advantages and Limitations

#table(
  columns: (1fr, 1fr),
  inset: 8pt,
  align: top,
  stroke: 0.5pt + luma(180),
  fill: (x, y) => if y == 0 { luma(230) } else { white },
  [*Advantages*], [*Limitations*],
  [
    - Can discover clusters of arbitrary shapes (unlike K-means, which favors spherical clusters).
    - Naturally identifies outliers and anomalies as noise.
    - Does not require specifying the number of clusters ($K$) *a priori*.
  ],
  [
    - Highly sensitive to the choice of $epsilon$ and $text("MinPts")$.
    - Parameter selection can be challenging and often requires domain knowledge or trial and error.
    - Struggles with datasets containing clusters of varying densities or high-dimensional data.
    - Computational performance may degrade on very large datasets.
  ],
)

#pagebreak()

== Clustering Evaluation Metrics

Clustering evaluation techniques are broadly divided into *Extrinsic* and *Intrinsic* measures.

== Extrinsic Measures

Extrinsic measures evaluate clustering results against known ground-truth labels or help solve a downstream problem (e.g., classification).

- *Applications:* Representing images with cluster features, training separate classifiers per cluster, or aligning clusters to known classes (e.g., 10 clusters for digits) to evaluate as a standard classifier.

=== Purity

Purity measures the proportion of the dominant class within each cluster:
$ text("Purity") = 1 / N sum_k max_j |c_k inter t_j| $
where $N$ is the total number of data points, $c_k$ is the set of points in cluster $k$, and $t_j$ is the classification with the maximum count for cluster $k$.

*Example Calculation:* Suppose we have 15 total points distributed across three clusters:
- *Cluster I* (4 points: 3 Red, 1 Blue, 0 Green):
  $ text("Purity") = max(3, 1, 0) / 4 = 3 / 4 = 0.75 $
- *Cluster II* (6 points: 1 Red, 4 Blue, 1 Green):
  $ text("Purity") = max(1, 4, 1) / 6 = 4 / 6 approx 0.667 $
- *Cluster III* (5 points: 2 Red, 0 Blue, 3 Green):
  $ text("Purity") = max(2, 0, 3) / 5 = 3 / 5 = 0.60 $

$ text("Cluster Average") &= (3/4 + 4/6 + 3/5) / 3 = 0.672 \
  text("Weighted Average") &= (4 times 3/4 + 6 times 4/6 + 5 times 3/5) / 15 = (3 + 4 + 3) / 15 = 0.667 $

- *Limitation:* While useful for comparing two clustering algorithms, purity does not tell us how well a single algorithm performs in isolation because increasing the number of clusters artificially inflates purity (reaching $1.0$ when each point is its own cluster).

== Intrinsic Measures

Intrinsic measures evaluate the quality of clustering without ground-truth labels. A good clustering produces high intra-cluster similarity (compactness) and low inter-cluster similarity (separation).

=== Davies–Bouldin Index (DBI)

DBI measures the average similarity between each cluster and its most similar cluster, balancing compactness and separation:
$ text("DBI") = 1 / n sum_(i=1)^n max_(j eq.not i) ( (sigma_i + sigma_j) / d(c_i, c_j) ) $
where:
- $n$ is the number of clusters.
- $c_i, c_j$ are the centroids of clusters $C_i$ and $C_j$.
- $sigma_i, sigma_j$ are the average distances of all points in clusters $C_i$ and $C_j$ to their respective centroids.
- $d(c_i, c_j)$ is the distance between centroids $c_i$ and $c_j$.

- *Interpretation:* A lower DBI indicates better clustering (compact and well-separated clusters). A higher DBI suggests overlapping or overly spread-out clusters.

=== Silhouette Index

The Silhouette Index measures how similar an object is to its own cluster compared to other clusters. For a data point $i in C_i$:

+ *Intra-cluster cohesion ($a(i)$):* Average distance from $i$ to all other points in the same cluster:
  $ a(i) = 1 / (|C_i| - 1) sum_(j in C_i, j eq.not i) d(i, j) $
+ *Inter-cluster separation ($b(i)$):* Smallest average distance from $i$ to all points in any other cluster $C_k$ ($k eq.not i$):
  $ b(i) = min_(k eq.not i) 1 / (|C_k|) sum_(j in C_k) d(i, j) $
+ *Individual Silhouette Score ($s(i)$):*
  $ s(i) = (b(i) - a(i)) / max{a(i), b(i)} $
+ *Overall Silhouette Score:*
  $ text("Silhouette Score") = 1 / N sum_(i=1)^N s(i) $

- *Interpretation:* Ranges from $-1$ to $+1$. Values near $+1$ indicate well-matched points; values near $0$ indicate overlapping clusters; negative values suggest points may be assigned to the wrong cluster (too many or too few clusters).

=== Dunn Index

The Dunn Index is defined as the ratio of the minimum inter-cluster distance to the maximum intra-cluster distance:
$ text("Dunn Index") = (min_(i eq.not j) d(c_i, c_j)) / (max_i (max_(x, y in C_i) d(x, y))) $
where $d(c_i, c_j)$ is the distance between cluster centroids and $max_(x, y in C_i) d(x, y)$ is the diameter (maximum distance between any two points) of cluster $C_i$.

- *Interpretation:* A higher Dunn Index indicates better clustering (large separation between clusters and small cluster diameters).

#pagebreak()

=== Parametric Unsupervised Learning & GMM

Unlike non-parametric clustering (e.g., K-means), which groups points without explicitly estimating underlying probability distributions, parametric unsupervised learning assumes that data is generated by a model with a known distributional shape but unknown parameters.

=== Core Framework

- *Benefits of a generative model:* We can adjust parameters to maximize the likelihood of observing the data, compute data likelihoods, and objectively compare models (selecting the one yielding the highest likelihood).
- *Problem Setup:* Given unlabeled observations $x_1, dots, x_n$ and $m$ classes, each class $i$ is modeled by a probability distribution $p_i (x | theta_i)$. Our goal is to estimate the distribution parameters $theta_i$ and the posterior probability that each observation belongs to each class.
- *Example Application — MRI Brain Image Segmentation:* Brain scans contain ~6 major tissue types, each characterized by distinct pixel intensity distributions modeled as Gaussians with unknown means and standard deviations.

=== Gaussian Mixture Model (GMM)

A GMM represents the overall data distribution as a weighted sum of $K$ Gaussian components:
$ p(x) = sum_(k=1)^K pi_k cal(N)(x | mu_k, Sigma_k) $
where:
- $mu_k$: Mean vector determining the center of the $k$-th Gaussian component.
- $Sigma_k$: Covariance matrix determining the spread and elliptical orientation of the component.
- $pi_k$: Mixing coefficient indicating the relative weight/contribution of component $k$, subject to $sum_(k=1)^K pi_k = 1$ and $0 lt.eq pi_k lt.eq 1$.

=== Expectation-Maximization (EM) Algorithm for GMM

EM is an iterative optimization algorithm used to find maximum likelihood estimates of GMM parameters:

+ *Initialization:* Initialize means $mu_k$, covariances $Sigma_k$, and mixing coefficients $pi_k$ (often using K-means clustering results).
+ *E-step (Expectation):* Using current parameters, compute the responsibility $gamma_(n k)$—the posterior probability that Gaussian component $k$ generated data point $x_n$:
  $ gamma_(n k) = (pi_k cal(N)(x_n | mu_k, Sigma_k)) / (sum_(j=1)^K pi_j cal(N)(x_n | mu_j, Sigma_j)) $
+ *M-step (Maximization):* Re-estimate the parameters using the responsibilities computed in the E-step:
  - *Effective number of points assigned to cluster $k$:*
    $ N_k = sum_(n=1)^N gamma_(n k) $
  - *Update Mean:*
    $ mu_k = 1 / N_k sum_(n=1)^N gamma_(n k) x_n $
  - *Update Covariance:*
    $ Sigma_k = 1 / N_k sum_(n=1)^N gamma_(n k) (x_n - mu_k)(x_n - mu_k)^T $
  - *Update Mixing Coefficient:*
    $ pi_k = N_k / N $
+ *Convergence:* Repeat the E-step and M-step until the log-likelihood or parameters converge.

=== Properties of EM for GMM

- Requires significantly more iterations and computational cost per cycle than K-means.
- Commonly initialized using K-means centroids and cluster covariances to speed up convergence and improve stability.
- Not guaranteed to converge to the global maximum of the log-likelihood function (prone to local optima).

= Hidden Markov Models 

Before, data didn't have any dependecies with the time 
but we now consider the case where we have a sequence of data points that are dependent on each other. Example of sequential data:

- *Videos* are sequences of images that are dependent on each other on *time*. 
- *Trading* is also an example of data where the order matters because the price of a stock at time t depends on the price at time t-1. 
- *Speech recognition* where the order of the words matters.
- *Weather prediction* where it depends on time. Forecasting is a different task but related to classification and regression. We are predicting the weather at time t+1 given the weather at time t.

== Markov Chains 

Markov models are stochastic models (i.e., incorporating randomness) describing a sequence of possible events in which the probability of each event depends only on the state attained in the previous event.
- Processes in time, the states at time t are influenced by a state at time t-1.
- Aims to predict the next value from previous values, but it is impractical to consider a general dependence of future dependence on all previous observations.
- *Complexity* grows as the number of observations increases.
- Markov models assume dependence on the _most recent observations_.

Markov Models are still important today also in research for causality because they inject it into the neural networks. 

=== Simplest model based on _independence_ 

Assume observations are independent. Let's model it with an empty graph. 

#ex[
  the prediction of rain for tomorrow is
only based on the relative frequency of
rainy days, while we ignore the influence of
the previous day whether or not it rained.
#figure(
  image("figures/smb.png", width: 30%),
)
It has:
- has $N$ states: 
  $S = {s_1, s_2, dots, s_N}$
- It is characterized by discrete steps: $t_1, t_2, ...$
- The probaibility of starting from a certain state is dictated by the distribution:
  ${pi_i}: pi_i = P(q_1 = s_i)$ with $1 <= i <= N, pi_i >= 0$ and $sum_(i=1)^N pi_i = 1$
At the $t$-th instant of the process is exactly in one of the available states indicated by the variable $q_t$ while:
$
  q_t in {s_1, s_2, dots, s_N}
$
at each iteration, the next state is chosen with a certain probability.
#figure(
  image("figures/smb1.png", width: 30%),
)
The probability is only determined by the previous state (first order markovianity): 
$
  P(q_(t+1) = s_j | q_t = s_i, q_(t-1) = s_k, dots) = P(q_(t+1) = s_j | q_t = s_i)
$
This states that you don't need to be aware of the past states, but only the current state is enough to predict the next state. This is called the *Markov property*.
#figure(
  image("figures/smb2.png", width: 30%),
)
]
If the model is used to predict the next observation, the distribution of prediction will only depend on the preceding observation and be independent of earlier observations.
$
  P(q_t = S^* | q_(t-1) = S^*) = P(q_t = S^* | q_(t-1))
$
We can show the transition between states invariant over times as follows:
#figure(
  image("figures/smb3.png", width: 70%),
)
The first index indicates the state at time t and the second index indicates the state at time t+1. The transition matrix is a stochastic matrix, _meaning that each row sums to 1._
So, a Markov models ingredients are:

- A *set of states* $S = {s_1, s_2, dots, s_N}$
- A *sequence of states* $Q = {q_1, q_2, dots, q_T}$ where $q_t in S$
- A *transition probability matrix*:
  $
    A = {a_(i j)} "where" a_(i j) = P(q_(t+1) = s_j | q_t = s_i)
  $
- An *initial probability distribution*:
  $
    pi = {pi_i} "where" pi_i = P(q_1 = s_i)
  $

  #ex[
    - States: {sunny, rainy, snowy} 
    - Transition matrix:
      $A = mat(0.8, 0.15, 0.05; 0.2, 0.6, 0.2; 0.1, 0.3, 0.6)$
    - Initial distribution: $pi = {.7, .25, .05}$
    #figure(
      image("figures/m1.png", width: 45%),
    )
    Let's compute the probability of the following sequence of states:
    #figure(
      image("figures/m2.png", width: 65%),
    )
  ]


== M-th Markov Model

The 2nd order MM, each observation is influenced by the previous two observation.
The $M$-th order MM, each observation is influenced by the previous $M$ observations. The transition matrix will be of size $N^M times N$. For deep learning, since we have a lot of data, we can use a higher order MM, but in general we use the 1st order MM.

== Latent Variables 

Markov models are tractable (computationally manageable) but
severely limited. 
MM are fairly simple but it does not ammit hidden states.
We introduce *latent variables* to provide a more general framework.When latent variables are discrete: the model is called a Hidden Markov Model (HMM). Each state is associated with a probability function that describes the probability that a certain output (symbol) is emitted by that state.

== Formal definition of HMM 

An HMM consinsts of:

- A set of states $S = {s_1, s_2, dots, s_N}$.  
- A transition probability matrix $A = {a_(i j)}$ where $a_(i j) = P(q_(t+1) = s_j | q_t = s_i)$.
- An initial probability distribution $pi = {pi_i}$ where $pi_i = P(q_1 = s_i)$.
- A set $V = {v_1, v_2, dots, v_M}$ of possible observations (observation symbols). If you are an inside of a state, what are the probabilities of observing a certain phenomena.
- A probability distribution on observation symbols $B = {b_(j k)}$, which indicates the probability of emission of the symbol $v_k$ when the system state is $s_j$.

An HMM is denoted with a triple $lambda = (A, B, pi)$:

#figure(
      image("figures/m3.png", width: 70%),
)

#ex[
Markov process is shown by the interaction between “Rainy” and
“Sunny” in the below diagram and each of these are *hidden states*. *Observations* are known data and refers to “Walk”, “Shop”, and “Clean”. In ML sense, *observation* is our *training data*, and _the number of hidden states_ is our _hyperparameter_ for our model.
#figure(
      image("figures/m4.png", width: 70%),
)
Observations are what we have adn the hidden states are what we want to find. Hypermater you can change it but not traning data.
*State transition probabilities* are the arrows point to each hiddent states. *Observation probability matrix* are the #text(fill: blue)[blue] and #text(fill: red)[red] arrows pointing to each observation from each hidden state. 
The matrix $B$ is row stochastic meaning the rows add up to 1.
]

=== Conditional Independecne with latent variables 

#figure(
      image("figures/m5.png", width: 70%),
)
Edges convey *conditional independence*: 
- $O_2$ is conditionally independent of everything else given $s_2$
- $s_4$ is conditionally independent of everything else given $s_3$

There are different types of HMM structure: 
#figure(
      image("figures/m6.png", width: 70%),
)

#ex[
An example on HMM usage:
- Let's assume you are a climatologist in the year 2799
- You study global warming 
- You do not have records of the weather in Verona for the summer of 2008
- But you have the diary of Sushila Cacata who listed how many ice creams he ate every date that summer
- Your task is to figure out how hot it was in that summer
Given: 
- ice cream observation sequence ($B$): $1,2,3,2,2,2,3, dots$
- Produce: weather sequence ($A$): hot, cold hot, hot hot, cold 
- HMM for ice cream:
#figure(
      image("figures/m7.png", width: 90%),
)
#figure(
      image("figures/m8.png", width: 90%),
)
The best HMM is the one that maximizes the probability of the observation sequence given the model. It means that your models fits the best on the observation sequence. 

Given an HMM $lambda$ model and an observations sequence $O = {o_1, o_2, dots, o_T}$, determine the likelihood $P(O | lambda)$.
Given the following HMM:
#figure(
      image("figures/m9.png", width: 90%),
)
how likely is the sequence 3 1 3?

To solve this, for Markov Chain, we follow the states and multiply the probabilities as we did before. But we do not know what the states are for an HMM! 
Thus, let’s start with a simpler situation.
- *(A naive approach)*: Computing the *observation likelihood* for a *given hidden state* sequence Assume we know the weather and want to predict how much ice cream Matteo would eat E.g., P(3 1 3 | H H C). It does not matter with what we start, we just need to follow the arrows and multiply the probabilities. Computing likelihood of 3 1 3 given hidden state sequence: 
  $
  P(O | Q) = Pi_(i=3)^T  P(o_i | q_i)
  $
  then 
  $
    P(3 1 3 | H H C) = P(3 | H) P(1 | H) P(3 | C)
  $
  #figure(
        image("figures/m10.png", width: 30%),
  )
  We still did not finish because we didn't integrate the fact in which order the hidden states are. We need to calculate another probability which is starting from a state e.g. hot and then we go to another hot state... so we computin gthe join probability of observation and state sequence:
  $
  P(O,Q) = P(O | Q) times P(Q) = Pi_(i=3)^T  P(o_i | q_i) times Pi_(i=2)^T  P(q_i | q_(i-1))
  $
  $
  P(3,1,3 | H H C) &= P("hot" | "start") * P("hot" | "hot") * \
  &P("cold" | "hot") * P(3 | H) * P(1 | H) * P(3 | C)
  $
  Computing likelihood of 3 1 3:
  $
    P(O) = sum_Q P(O, Q) = sum_Q P(O | Q) P(Q)
  $
  We are still not done because we need to sum over all possible hidden state sequences since we chose "hot hot cold" but we could have chosen "hot cold hot" or "cold hot hot" etc.
  We need to sum over all possible hidden state sequences. For 3 observations and 2 hidden states, there are $2^3 = 8$ possible sequences.
]
The example was easy because we had few possible states but in case for example for NLP we need to consider a lot of states and a lot of observations. The naive approach is not feasible because the number of possible sequences grows *exponentially* with the length of the observation sequence. 

We need to apply the *forward algorithm*.

A still open problem is that there does not exist a method to find  the length of the observation sequence that is needed to make a good prediction. It is still an open problem in research.


