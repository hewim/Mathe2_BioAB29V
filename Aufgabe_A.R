
# Workspace bereinigen!
rm(list = ls(all.names = TRUE))

# geöffnete Grafen schließen
graphics.off()

# Lösche Konsole
cat("\014") 


# ==================================================
# 
# Projekt: Math2_BioAB29V
# Script: 00100_input.R
#
# Zweck:
# Import von csv-Dateien in R und Speicherung als data.frame
#
# Input:
# directory: Verzeichnis der csv-Datei
# datafile: Name der csv-Datei ohne Endung .csv
#
# Output:
# data.frame 'dataset'
#
# Autor: H. Wimmer
# Erstellt: 13.11.2026
# =================================================


# heutiges Datum
today <- format(Sys.Date(), format = "%d.%m.%Y")


# Autor für Ausdrucke
author <- "BioAB29V"


# Dateiname
datafile <- "experiment_1a" ############# WICHTIG!


# Verzeichis
directory <- "data/raw"


# Einheit der x-Variable
xEinheit <- "mg/L"


# Einheit der y-Variable
yEinheit <- "E"


# Experiment laden
dataset <- read.table(
  file = paste0(directory, "/", datafile, ".csv"),
  sep = ";",
  dec = ",",
  header = TRUE
)


# Prüfen, ob genau zwei Spalten vorhanden sind
if (ncol(dataset) != 2) {
  # wenn nicht, Fehlermeldung ausgeben
  stop("Die Datei muss genau zwei Spalten enthalten.")
}


# Erlaubte Spaltennamen
x_names <- c("conc", "konzentration", "x")
y_names <- c("ext", "extinktion", "signal", "y")


# Spaltennamen vereinheitlichen (Kleinschreibung)
spalten <- tolower(trimws(names(dataset)))


# Erste Spalte prüfen
if (!spalten[1] %in% x_names) {
  stop("Ungültiger Spaltenname: Erste Spalte muss conc, konzentration oder x heißen.")
}


# Zweite Spalte prüfen
if (!spalten[2] %in% y_names) {
  stop("Ungültiger Spaltenname: Zweite Spalte muss y, extinktion oder signal heißen.")
}

# Spalten umbenennen
names(dataset) <- c("x", "y")

# Ergebnisse zusammenfassen
results <- list(
  dataset = dataset,
  xEinheit = xEinheit,
  yEinheit = yEinheit,
  datum = today,
  autor = author,
  datafile = datafile
)

# An Quarto übergeben
quarto::quarto_render(
  input = "reports/Aufgabe_A.qmd",,
  output_format = "html",
  execute_params = list(
    results = results
  )
)