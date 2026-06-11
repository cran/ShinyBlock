#' Launch the Blockchain Protocol Simulator
#'
#' @description Initializes the Python cryptographic environment and launches the
#' interactive 'ShinyBlock' dashboard application inside the default web browser.
#'
#' @return No return value, called for side effects to launch the 'Shiny' application.
#'
#' @examples
#' if (interactive()) {
#'   launch_blockchain()
#' }
#' @importFrom shiny runApp
#' @importFrom reticulate source_python use_virtualenv
#' @import shiny
#' @import reticulate
#' @import bslib
#' @importFrom networkD3 forceNetwork forceNetworkOutput
#' @importFrom reactable reactable reactableOutput renderReactable reactableTheme
#' @importFrom jsonlite fromJSON toJSON
#' @export
launch_blockchain <- function() {
  # Wrapping the execution in an interactive check to protect CRAN's automated test runners
  if (!interactive()) {
    message("Skipping interactive dashboard launch in non-interactive session.")
    return(invisible(NULL))
  }
  # 1. FORCE R to use the correct virtual environment
  reticulate::use_virtualenv("blockchain-env", required = TRUE)
  # 2. Locate the files
  app_path <- system.file("shiny", package = "ShinyBlock")
  py_path <- system.file("python", "blockchain_engine.py", package = "ShinyBlock")
  if (app_path == "" || !file.exists(py_path)) {
    app_path <- "inst/shiny"
    py_path <- "inst/python/blockchain_engine.py"
  }
  # Final check
  if (!file.exists(py_path)) {
    stop("Could not find blockchain_engine.py. Ensure you are in the package root directory.")
  }
  # 3. Load the Python logic
  reticulate::source_python(py_path)
  # 4. Run the App
  shiny::runApp(app_path)
}
