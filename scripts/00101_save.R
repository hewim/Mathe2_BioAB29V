
# ==================================================
# 
# Projekt: Mathe2_BioAB29V
# Script: 00101_save.R
#
# Zweck:
# Export verschiedener Dateiformate
#
# Input:
# dataset: dataframe mit Daten des Experiements
# datafile: Name der Datei ohne Endung .csv
#
# Autor: H. Wimmer
# Erstellt: 13.11.2026
# =================================================

# vorausgesetzt wird/werden die Variable(n):
# dataset, datafile


# Name des "Output-Ordners"
procDir <- "data/processed/"


# 01. Speichern im rda-Format ---------------------------------------------

# wenn der "Output-Ordners" nicht vorhanden, erstellen
ifelse(!dir.exists(file.path(procDir)), 
       dir.create(file.path(procDir)), 
       FALSE)

save(dataset, 
     file = paste0(procDir, datafile,".Rdata")
     ) #end save



# 02. Speichern im rds-Format ---------------------------------------------

saveRDS(dataset, 
        file = paste0(procDir, datafile,".rda")
        ) # end save RDS



# 03. Datensatz als csv-File rausschreiben --------------------------------

write.csv2(dataset, 
           paste0(procDir, datafile, ".csv"),
           row.names = FALSE
           )
