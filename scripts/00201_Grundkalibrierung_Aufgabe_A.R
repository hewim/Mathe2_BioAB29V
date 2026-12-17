

# Workspace bereinigen!
rm(list = ls(all.names = TRUE))

# geöffnete Grafen schließen
graphics.off()

# Lösche Konsole
cat("\014") 

# ==================================================
# 
# Projekt: Math2_BioAB29V
# Script: 00201_Grundkalibrierung_Aufgabe_A.R
#
# Zweck:
# Grundkalibrierung
#
# Input:
# dataset$x, dataset$y
#
# Output:
# xMean, yMean, Qxx, Qxy, b.1, a.1, Ergebnis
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


# Einlesen der Rohdaten und der Variablen aus dem Skript 00100_input.R
source("scripts/00101_input.R")


# Anzahl der Kalibrierwerte
n <- nrow(dataset)


# A.1. Arithmetische Mittelwerte ------------------------------------------


# Mittelwert der Konzentrationen mittels Funktion sum() des Vektors des
# data.frame dataset
xMean <- sum(dataset$x) / n
# Anzeigen der Variableninhalte in der Konsole
xMean


# Mittelwert der Extinktionen mit der Funktion mean()
yMean <- mean(dataset$y)
# Anzeigen der Variableninhalte in der Konsole
yMean




# A.2. Fehlerquadratsummen ------------------------------------------------


# Fehlerquadratsumme Qxx,  auch SSx
Qxx <- sum((dataset$x - xMean) ^ 2)
# Anzeigen der Variableninhalte in der Konsole
Qxx


# Fehlerquadratsumme Qyy,  auch SSy
Qyy <- sum((dataset$y - yMean) ^ 2)
# Anzeigen der Variableninhalte in der Konsole
Qyy


# Standardabweichung in x-Richtung
Sx <- sqrt(sum((dataset$x - xMean)^2) / (n - 1))
# Anzeigen der Variableninhalte in der Konsole
Sx

# Standardabweichung in y-Richtung
Sy <- sd(dataset$y)
# Anzeigen der Variableninhalte in der Konsole
Sy


# A.3. Fehlerproduktsumme -------------------------------------------------


# Produktsumme Qxy auch SSxy
Qxy <- sum(dataset$x * dataset$y) - sum(dataset$x) * sum(dataset$y) / n
# Anzeigen der Variableninhalte in der Konsole
Qxy




# A.4. Steigung der Kalibrierfunktion -------------------------------------


# Steigung der Kalibrierfunktion b.1 = cov/var
b.1 <- Qxy / Qxx
# Anzeigen der Variableninhalte in der Konsole
b.1




# A.5. Achsenschnittpunkt der Kalibrierfunktion ---------------------------


# Achsenschnittpunkt der Kalibrierfunktion, Intercept
a.1 <- yMean - b.1 * xMean
# Anzeigen der Variableninhalte in der Konsole
a.1




# A.6. Berechnung einer unbekannten Konzentration aus Messwert ------------


# ein gemessenes Signal
Messwert <- 1.281
# umgerechnete Merkmalsgröße - Analysenfunktion
Ergebnis <- (Messwert - a.1) / b.1




# Gesammelte Ergebnisse ---------------------------------------------------


# Berechnungen
ergebnisse <- list(
  dataset = dataset,
  xEinheit = xEinheit,
  yEinheit = yEinheit,
  datafile = datafile,
  xMean = xMean,
  yMean = yMean
)


# Ergebnisse speichern
saveRDS(ergebnisse, "data/processed/ergebnisse.rds")


# Quarto rendern
quarto::quarto_render(
  input = "reports/Aufgabe_A1.qmd",
  output_file = "test.html",
  execute_params = list(
    datei = "data/processed/ergebnisse.rds"
  )
)



# Gerundeter Mittelwert der Messgröße und Einheit
print(
  paste(
    "Mittelwert der Messgröße (xMean) =",
    round(xMean, digits = 5), # runden auf 5 Nachkommastellen
    xEinheit
    )
  )


# Gerundeter Mittelwert des Messsignals und Einheit
print(
  paste(
    "Mittelwert der Messsignale (yMean) =",
    round(yMean, digits = 5),
    yEinheit
    )
  )


# Gerundete Fehlerquadratsumme
print(
  paste0(
    "Fehlerquadratsumme (Qxx) = ",
    round(Qxx, digits = 5),
    " (",
    xEinheit,
    ")²"
    )
  )


# Gerundete Fehlerquadratsumme
print(
  paste0(
    "Fehlerquadratsumme (Qyy) = ",
    round(Qyy, digits = 5),
    " (",
    yEinheit,
    ")²"
  )
)


# Gerundete Fehlerproduktsumme
print(
  paste0(
    "Fehlerproduktsumme (Qxy) = ",
    round(Qxy, digits = 5),
    " ",
    yEinheit,
    "・(",
    xEinheit,
    ")"
    )
  )


# Gerundete Steigung und Einheit
print(
  paste0(
    "Steigung (b.1) = ", 
    round(b.1, digits = 5),
    " ",
    yEinheit,
    "/(",
    xEinheit,
    ")"
    )
  )

# Gerundeter Achsenschnittpunkt
print(
  paste(
    "Achsenschnittpunkt (a.1) =",
    round(a.1, digits = 5),
    yEinheit
    )
  )

# Gerundete Konzentration für das Messsignal Messwert = 1,281 E
print(
  paste0(
    "Konzentration für ",
    Messwert,
    yEinheit,
    " = ",
    signif(Ergebnis, digits = 3), # runden auf 3 Ziffern
    " ",
    xEinheit
    )
  )

# Fertig
message("Fertig. Datei unter outputs/reports.")

