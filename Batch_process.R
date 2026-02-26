# Set up vector of names for the independent variables
# I want to use as parameters

# run quarto report for each as a loop
#output report files to a folder
# run R script to batch process
library(quarto)
library(stringr)

my_files <- list.files("./data/")
n <- length(my_files)

for (i in 1:n){
  file_name <- paste0("data/", my_files[i])
  
  RNAseqDate <- str_extract(my_files[i], "(?<=RNAseq_)[A-Za-z]+_\\d+(?=\\.csv)")
  
  report_name <- paste0("RNAseq_run_report_", RNAseqDate, ".html")  
  
  quarto_render(
    "report.qmd",
    execute_params = list(data_path = file_name),
    output_file = report_name  
  )
  
  file.rename(
    from = report_name,
    to = paste0("reports/", report_name)  
  )
}

