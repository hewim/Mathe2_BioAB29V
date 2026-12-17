
# ==================================================
# 
# Projekt: Math2_BioAB29V
# Script: 00100_run_pip.R
#
# Zweck:
# 
#
# Input:
# 
#
# Output:
# 
#
# Autor: H. Wimmer
# Erstellt: 13.11.2026
#
# =================================================



# Das Skript run_pipeline.R steuert die gesamte Datenverarbeitungs- und 
# Reporting-Pipeline. Es führt die einzelnen Verarbeitungsschritte in der 
# vorgesehenen Reihenfolge aus, speichert Zwischenergebnisse als RDS-Dateien 
# und erstellt abschließend den Bericht.

# Laden aller benötigten Funktionen aus dem Verzeichnis R/.
# Import der Rohdaten aus dem Verzeichnis data/raw/.
# Durchführung von Qualitätsprüfungen auf Struktur, Datentypen und Vollständigkeit.
# Aufbereitung und Transformation der Daten.
# Berechnung statistischer Kennzahlen.
# Erstellung von Grafiken und Analyseobjekten.
# Speicherung der Zwischenergebnisse im Verzeichnis data/processed/.
# Rendern des Quarto-Berichts (.qmd).