source("../R/combine_samples.R")

combined_sample <- combine_samples(
	m = c(-0.3935207, -0.1452397, -0.2178896, -0.1962747), 
	v = c(0.8255719, 0.7705743, 0.7532809, 0.7464852), 
	n = c(4509, 3086, 4321, 4091)
)

m_check <- round(combined_sample["mean"], 7) == -0.2478325
v_check <- round(combined_sample["var"], 7) == 0.7840267
s_check <- round(combined_sample["sd"], 7) == 0.8854528

passed <- sum(m_check, v_check, s_check)

message <- paste0("combine_samples: ", all(passed), " (", passed, "/3)")

print(message)
