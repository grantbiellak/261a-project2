library(readxl)

# Poverty (elementary schools only)
frpm <- read_excel("data/frpm1819.xlsx", sheet = 2, skip = 1)
frpm <- frpm[frpm[[9]] == "Elementary Schools (Public)", ]
frpm <- data.frame(id = paste0(frpm[[2]], frpm[[3]], frpm[[4]]),
                   school = frpm[[7]],
                   pct_frpm = frpm[[22]])

# English learners
el <- read_excel("data/cupc1819-k12.xlsx", sheet = 3, skip = 1)
el <- data.frame(id = paste0(el[[2]], el[[3]], el[[4]]),
                 pct_el = el[[25]] / el[[18]])

# Spending per pupil
sp <- read_excel("data/essappe1819data.xlsx", sheet = 2, skip = 5, na = "DNR")
sp <- data.frame(id = sp[[6]],
                 spending = as.numeric(sp[[8]]) + as.numeric(sp[[9]]) +
                            as.numeric(sp[[10]]) + as.numeric(sp[[11]]))

# Math scores (all students, all grades)
sc <- read.csv("data/sb_ca2019_1_csv_v4/sb_ca2019_1_csv_v4.txt", colClasses = "character", na.strings = "*")
sc <- sc[sc$Test.Id == "2" & sc$Grade == "13" & sc$Subgroup.ID == "1", ]
sc <- data.frame(id = paste0(sc$County.Code, sc$District.Code, sc$School.Code),
                 math = as.numeric(sc$Percentage.Standard.Met.and.Above))

# Merge
data <- merge(merge(merge(frpm, el), sp), sc)
data <- na.omit(data)
write.csv(data, "data/school_data_merged.csv", row.names = FALSE)
