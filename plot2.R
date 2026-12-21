zip_url  <- "https://d396qusza40orc.cloudfront.net/exdata%2Fdata%2Fhousehold_power_consumption.zip"
zip_file <- "household_power_consumption.zip"
txt_file <- "household_power_consumption.txt"

if (!file.exists(txt_file)) {
  if (!file.exists(zip_file)) download.file(zip_url, destfile = zip_file, mode = "wb")
  unzip(zip_file)
}

Sys.setlocale("LC_TIME", "C")
raw <- read.table(txt_file, header = TRUE, sep = ";", na.strings = "?", stringsAsFactors = FALSE)
df  <- subset(raw, Date %in% c("1/2/2007", "2/2/2007"))
df$Datetime <- strptime(paste(df$Date, df$Time), format = "%d/%m/%Y %H:%M:%S")
df$Global_active_power <- as.numeric(df$Global_active_power)

png("plot2.png", width = 480, height = 480)
plot(
  df$Datetime,
  df$Global_active_power,
  type = "l",
  xlab = "",
  ylab = "Global Active Power (kilowatts)"
)
dev.off()
