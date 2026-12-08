## ----setup, include = FALSE---------------------------------------------------
knitr::opts_chunk$set(collapse = TRUE, comment = "#>", fig.width = 7,
                      fig.height = 4)
has_quanteda <- requireNamespace("quanteda", quietly = TRUE)

## ----sim----------------------------------------------------------------------
library(topicsovertime)
set.seed(1)
sim <- simulate_tot(n_docs = 300, n_topics = 3)
fit <- tot(sim$x, sim$time, k = 3, n_iter = 200)
fit
fit$psi        # Beta parameters on the normalized time scale
plot(fit)      # P(topic | time)

## ----inaugural, eval = has_quanteda-------------------------------------------
library(quanteda)
toks <- tokens(data_corpus_inaugural, remove_punct = TRUE,
               remove_numbers = TRUE)
toks <- tokens_remove(tokens_tolower(toks), stopwords("en"))
x <- dfm_trim(dfm(toks), min_termfreq = 5)
year <- docvars(data_corpus_inaugural, "Year")

set.seed(2026)
fit <- tot(x, year, k = 8, n_iter = 300)
terms(fit, 8)
plot(fit)

## ----predict, eval = has_quanteda---------------------------------------------
pred <- predict(fit, x, type = "time")
head(data.frame(actual = year, predicted = round(pred)))
cor(pred, year)

