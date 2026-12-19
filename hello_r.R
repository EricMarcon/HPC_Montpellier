# Install packages ---
# Create a folder for libraries if it does not exist
library_path <- file.path(getwd(), "library")
dir.create(library_path, showWarnings = FALSE)
# Set the library path
.libPaths(library_path)
# Necessary packages. Add all packages used in the code here.
packages_required <- c(
  "divent"
)
# Already installed?
packages_installed <- vapply(
  packages_required,
  FUN = requireNamespace,
  FUN.VALUE = TRUE,
  quietly = TRUE
)
# Install missing packages
install.packages(
  names(packages_installed)[!packages_installed],
  repos = "https://cran.rstudio.com/",
  quiet = TRUE
)

# Code ---
library("vegan")
data(BCI)
write(sum(BCI), "BCI.txt")
write(ncol(BCI), "BCI.txt", append = TRUE)
