#-------------------------------------------
# BANL6100 Business Analytics
# Final Exam
#-------------------------------------------
# Name: Charanya Gorthi
#-------------------------------------------
# EXAM RULES: PLEASE READ.
# ANSWER ALL QUESTIONS IN THE SPACE BELOW EACH QUESTION.
# DO NOT SUBMIT WORD DOCUMENTS. IT HAS TO BE R SO THAT I CAN RUN YOUR CODE.
# ANY ATTEMPT FOR SHARING YOUR WORK OR TEAM WORK WILL BE PENALIZED.
# SUBMIT YOUR WORK BY THE TIME IT IS DUE. ANY LATE SUBMISSION WILL BE 
# ASSESSED A LATENESS PENALTY.
#-------------------------------------------
# You need to download the following datasets:

# "Loan.csv"
# "Cerl.csv"
# "Eval.csv"


# QUESTIONS:

# You can use any hypothesis testing approach 
# unless a specific approach explicitly stated.

# Use Loan.csv dataset for the following questions.

l = read.csv("Loan.csv")
View(l)


#------------------------------------------------------------------------
# 1) We investigate the skewness of distribution of the following variables:
#    loan_amount, annual_income

#    a) Get a summary information of these variables.
summary(l$loan_amount)
summary(l$annual_income)

#    b) Create a histogram of each variable.
hist(l$loan_amount)
hist(l$annual_income)

#    c) Comment on their skewness.
# Both variables appear to be positively (right) skewed.
#------------------------------------------------------------------------
# 2) We want to compare the following variables in terms of variability:
#    emp_length, annual_income, interest_rate 
#    a) Which measure would you suggest to do this? 
# Coefficient of Variation (CV = sd/mean)
#    b) Calculate the variability for each variable using the measure you suggested.
cv_emp_length =sd(l$emp_length, na.rm=TRUE) / mean(l$emp_length, na.rm=TRUE)
cv_annual_income =sd(l$annual_income, na.rm=TRUE) / mean(l$annual_income, na.rm=TRUE)
cv_interest_rate =sd(l$interest_rate, na.rm=TRUE) / mean(l$interest_rate, na.rm=TRUE)

cv_emp_length
cv_annual_income
cv_interest_rate

#    c) Which one has the highest variability?
# emp_length has the highest variability
# because it has the largest coefficient of variation (CV = 0.7085).
#------------------------------------------------------------------------
# 3) If a customer is selected from this dataset randomly, 
#    what are the chances this customer's Annual Income is
m = mean(l$annual_income, na.rm=TRUE)
s = sd(l$annual_income, na.rm=TRUE)

#    a) less than $60000?
pnorm(60000, mean=m, sd=s)

#    b) greater than $80000?
1 - pnorm(80000, mean=m, sd=s)

#    c) between $70000 and $90000?
pnorm(90000, mean=m, sd=s) - pnorm(70000, mean=m, sd=s)

#------------------------------------------------------------------------
# 4) Create a 90% confidence interval for the annual income 
#    of the bank customers.
xbar = mean(l$annual_income, na.rm=TRUE)
s = sd(l$annual_income, na.rm=TRUE)
n = length(na.omit(l$annual_income))

lower = xbar - 1.68*s/sqrt(n)
upper = xbar + 1.68*s/sqrt(n)

lower
upper

#------------------------------------------------------------------------
# 5) Statistically test the claim that the mean loan amount of the bank 
#    customers is 12000 dollars.
# Mean loan amount = 12000
#     a.	Write your hypotheses.
# H0: mu = 12000
# Ha: mu != 12000

#     b.	Do the test using significance level of 5%.
t.test(l$loan_amount, mu=12000)

#     c.	What is your conclusion?
# Since the p-value (0.0006381) is less than 0.05,
# we reject the null hypothesis.
# There is sufficient evidence to conclude that
# the mean loan amount is significantly different
# from 12000 dollars.


#------------------------------------------------------------------------
# 6)	Statistically test the claim that the mean "debt to income" of the bank 
#     customers is less than 1.
# Mean debt_to_income < 1

#     a.	Write your hypotheses.
# H0: mu >= 1
# Ha: mu < 1


#     b.	Do the test using significance level of 10%.
t.test(l$debt_to_income,mu=1,alternative="less")

#     c.	What is your conclusion?
# Since the p-value (0.01769) is less than 0.10,
# we reject the null hypothesis.
# There is sufficient evidence to conclude that
# the mean debt_to_income ratio of the customers
# is less than 1.


#------------------------------------------------------------------------
# 7) Investigate statistically if there is any relationship/dependence between 
#    customer's "loan purpose" and loan "term". NOTE: Ignore the warning message.

#      a.	Write your hypotheses.
# H0: loan purpose and term are independent
# Ha: loan purpose and term are dependent.

#      b.	Do the test (for two categorical variables) at significance level of 5%.
chisq.test(
  table(l$loan_purpose,
        l$term)
)

#      c.	What is your conclusion?

# Since the p-value (0.4895) is greater than 0.05,
# we fail to reject the null hypothesis.
# There is not sufficient evidence to conclude that
# loan purpose and loan term are dependent.
# Therefore, loan purpose and loan term appear to be independent.


#------------------------------------------------------------------------

# 8) Statistically test the claim that the majority of customers are renting,
# at 5% significance level.

#      a.	Write your hypotheses.
# H0: p <= 0.5
# Ha: p > 0.5

#      b.	Do the test at significance level of 5%.
table(l$homeownership)

x = sum(l$homeownership == "rent", na.rm=TRUE)
n = sum(!is.na(l$homeownership))
prop.test(x, n, p = 0.5, alternative = "greater")


#      c.	What is your conclusion?
# Since the p-value (0.8687) is greater than 0.05,
# we fail to reject the null hypothesis.
# There is not sufficient evidence to conclude that
# the majority of customers are renting.

#------------------------------------------------------------------------
# 9) Eval.csv dataset contains a random sample of students' evaluations
#    of tenure and non-tenure professor performances in a university. 
#    Test if the mean professor evaluation score is the same for both tenure (1)
#    and non-tenure (0).

Ev = read.csv("Eval.csv")
View(Ev)
#      a.	Write your hypotheses.
# H0: mean evaluation scores are equal
# Ha: mean evaluation scores are different

#      b.	Do the test assuming unequal variances at significance level of 5%.
t.test(Ev$profevaluation ~ Ev$tenure,var.equal=FALSE)


#      c.	What is your conclusion?
# Since the p-value (0.0151) is less than 0.05,
# we reject the null hypothesis.
# There is sufficient evidence to conclude that
# the mean professor evaluation scores are different
# between tenure and non-tenure professors.

#------------------------------------------------------------------------
# 10) Two cereal products sold in Connecticut are evaluated in terms of taste.
#    Thirty customers had unmarked cereals in the breakfast and rated their 
#    experiences. Cerl.csv file contains these ratings.
#    Statistically test if these two cereals taste the same.

c = read.csv("Cerl.csv")
View(c)

#      a.	Write your hypotheses.
# H0: mean taste ratings are equal
# Ha: mean taste ratings are different

#      b.	Do the test at significance level of 10%.
t.test(c$Cereal1, c$Cereal2, paired = TRUE)

#      c.	What is your conclusion?
# Since the p-value (0.0106) is less than 0.10,
# we reject the null hypothesis.
# There is sufficient evidence to conclude that
# the mean taste ratings of the two cereals
# are significantly different.

#------------------------------------------------------------------------
# 11) 	Going back to Loan.csv data set. 
l = read.csv("Loan.csv")
View(l)
#  	a) Create a linear regression model to predict loan amount using the following predictors:
#     	num_cc_carrying_balance, total_income
m1 = lm(loan_amount ~ num_cc_carrying_balance + total_income, data=l)
summary(m1)
# 	b) What could you say about statistical significance and total_income(ie. R-sqrd) of this model?
# total_income is statistically significant because
# its p-value (0.0000138) is less than 0.05.
# num_cc_carrying_balance is not statistically significant
# at 5% level because its p-value (0.0986) is greater than 0.05.
# The Multiple R-squared is 0.3582, meaning that
# approximately 35.82% of the variation in loan_amount
# is explained by the model.


# 	c) predict the following customer's loan amount:
num_cc_carrying_balance = 6
total_income = 75000

new.customer = data.frame(num_cc_carrying_balance=6,total_income=75000)
predict(m1,new.customer)

#------------------------------------------------------------------------
# 12) You will predict the loan term, which is either 36 or 60. For this purpose,
#    first run the following code to convert 36 to "1", and 60 to "0".
l$termCat = factor(ifelse(l$term == 36, 1, 0)) 

# 	Now your outcome variable to be predicted is termCat (not term).

# 	a ) Construct a logistic regression model to predict the termCat using predictors:
#     	total_income and total_credit_utilized
m2 = glm(termCat ~ total_income + total_credit_utilized, family="binomial", data=l)
summary(m2)

# 	b) Make a prediction using your model for the following new customer.
#     	Is the prediction 36 or 60 months?

total_income = 75000
total_credit_utilized = 30000

new.customer = data.frame( total_income = 75000, total_credit_utilized = 30000 )

predict(m2, new.customer, type="response")

#  Prediction
# The predicted probability is 0.7414.
# Since the probability is greater than 0.5,
# the predicted class is 1.
# Therefore, the customer is predicted
# to choose the 36 month loan term.