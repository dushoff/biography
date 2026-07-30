library(dplyr)

library(shellpipes)

(tsvRead()
	|> filter(Year>=as.numeric(pipeStar()))
	|> tsvSave()
)

