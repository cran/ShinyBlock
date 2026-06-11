#' Install Python Dependencies
#'
#' @description Creates an isolated virtual environment and installs the required
#' 'ecdsa' library to support asymmetric key generation.
#'
#' @return No return value, called for side effects to configure the 'Python' environment.
#'
#' @examples
#' \donttest{
#' if (interactive()) {
#'   install_blockchain_deps()
#' }
#' }
#' @export
install_blockchain_deps <- function() {
  if (!interactive()) {
    message("Skipping download: Non-interactive testing environment detected.")
    return(invisible(NULL))
  }
  if (!reticulate::virtualenv_exists("blockchain-env")) {
    reticulate::virtualenv_create("blockchain-env")
  }
  reticulate::py_install("ecdsa", envname = "blockchain-env")
  message("Success: 'blockchain-env' is ready with ecdsa installed.")
}
