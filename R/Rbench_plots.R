#' Summarize FPS benchmarks by GPU
#'
#' @return A data frame with mean FPS per GPU.
#' @export
summarize_benchmarks <- function() {
  game_benchmarks |>
    dplyr::group_by(GPU, Resolution) |>
    dplyr::summarise(
      FPS_mean = mean(FPS_Average, na.rm = TRUE),
      .groups = "drop"
    )
}
#' Plot FPS benchmarks by GPU and game
#'
#' @return A ggplot object.
#' @export
plot_fps_by_gpu <- function() {
  ggplot2::ggplot(game_benchmarks,
                  ggplot2::aes(x = Game, y = FPS_Average, fill = GPU)) +
    ggplot2::geom_col(position = "dodge") +
    ggplot2::labs(
      title = "Video Game FPS by GPU",
      x = "Game",
      y = "Frames per Second (FPS)",
      fill = "GPU"
    ) +
    ggplot2::theme_minimal()
}


