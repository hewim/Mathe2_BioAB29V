#' Read Calibration Data
#'
#' Reads a CSV file containing calibration data.
#' Validates the number and names of columns.
#' Renames the columns to x and y.
#'
#' @param file Character string. Path to the CSV file.
#'
#' @return A data.frame with two columns:
#'   x: Concentration
#'   y: Analytical signal
#'
#' @details
#' Accepted column names (case-insensitive):
#' - First column: conc, konzentration, x
#' - Second column: y, extinktion, signal
#'
#' @examples
#' data <- read_calibration("data/raw/calibration.csv")
#'
#' @export

read_calibration <- function(file) {
  
  # CSV-Datei einlesen
  data <- read.csv(file)
  
  # Spaltenanzahl prüfen
  if (ncol(data) != 2) {
    stop("Die Datei muss genau zwei Spalten enthalten.")
  }
  
  # Erlaubte Spaltennamen
  x_names <- c("conc", "konzentration", "x")
  y_names <- c("y", "extinktion", "signal")
  
  # Spaltennamen vereinheitlichen
  spalten <- tolower(trimws(names(data)))
  
  # Erste Spalte prüfen
  if (!spalten[1] %in% x_names) {
    stop("Erste Spalte muss conc, konzentration oder x heißen.")
  }
  
  # Zweite Spalte prüfen
  if (!spalten[2] %in% y_names) {
    stop("Zweite Spalte muss y, extinktion oder signal heißen.")
  }
  
  # Spalten umbenennen
  names(data) <- c("x", "y")
  
  # Datensatz zurückgeben
  return(data)
}