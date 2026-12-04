# Regenerate the original, illustrative course figures using base R only.
# Run from the repository root: Rscript --vanilla scripts/generate-applied-statistics-figures.R
args <- commandArgs(trailingOnly = TRUE)
out_dir <- if (length(args)) args[1] else "teaching/courses/applied-statistics/figures"
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
bg <- "#07101c"; fg <- "#edf6ff"; muted <- "#98abc0"
cyan <- "#59def5"; lime <- "#c4f56a"; violet <- "#a993ff"; coral <- "#ff987f"
open_figure <- function(n, panels = c(1, 1)) {
  png(file.path(out_dir, sprintf("chapter-%02d.png", n)), width = 1600,
      height = 900, res = 150, type = "cairo", bg = bg)
  par(bg = bg, fg = fg, col.axis = muted, col.lab = fg, col.main = fg,
      mar = c(5, 5, 4, 2), las = 1, bty = "l", cex = 1.1, mfrow = panels)
}
open_figure(1)
x <- seq(0, 8, length.out = 100)
plot(x, 62 + 3.5 * x, type = "l", col = cyan, lwd = 4, ylim = c(58, 95),
     xlab = "Study time (hours)", ylab = "Predicted score (points)",
     main = "A function connects an input to an output")
points(c(0, 4, 8), c(62, 76, 90), pch = 21, bg = lime, col = bg, cex = 1.5)
text(4, 80, "62 + 3.5 x hours", col = fg)
abline(v = 4, h = 76, col = muted, lty = 3)
dev.off()

open_figure(2, c(2, 1))
wait <- c(2, 3, 3, 4, 18)
stripchart(wait, method = "stack", pch = 21, bg = cyan, col = cyan, cex = 1.5,
           xlim = c(0, 20), xlab = "Waiting time (minutes)",
           main = "Five observations: a long wait changes the mean")
abline(v = mean(wait), col = coral, lwd = 2, lty = 2)
abline(v = median(wait), col = lime, lwd = 2, lty = 3)
legend("topright", c("Mean = 6", "Median = 3"), col = c(coral, lime),
       lty = c(2, 3), lwd = 2, text.col = fg, bty = "n")
boxplot(wait, horizontal = TRUE, col = "#132238", border = cyan,
        ylim = c(0, 20), xlab = "Waiting time (minutes)",
        main = "A boxplot summarizes rather than displays every detail",
        outpch = 4, outcol = coral)
dev.off()

open_figure(3, c(1, 2))
k <- 0:10
plot(k, dbinom(k, 10, 0.3), type = "h", lwd = 8, col = cyan,
     xlab = "Successes in 10 trials", ylab = "Probability mass",
     main = "Discrete: binomial(10, 0.3)", ylim = c(0, 0.3))
points(k, dbinom(k, 10, 0.3), pch = 16, col = lime)
z <- seq(-4, 4, length.out = 400)
plot(z, dnorm(z), type = "l", lwd = 3, col = cyan, xlab = "Standardized value",
     ylab = "Density", main = "Continuous: standard normal")
mid <- seq(-1, 1, length.out = 100)
polygon(c(-1, mid, 1), c(0, dnorm(mid), 0), col = "#294e60", border = NA)
lines(z, dnorm(z), col = cyan, lwd = 3)
text(0, 0.12, "Area is probability", col = fg, cex = 0.9)
dev.off()

open_figure(4)
set.seed(3)
means <- replicate(40, mean(rnorm(25, mean = 50, sd = 10)))
low <- means - qnorm(0.975) * 2; high <- means + qnorm(0.975) * 2
covered <- low <= 50 & high >= 50
plot(NA, xlim = range(c(low, high, 50)), ylim = c(1, 40),
     xlab = "Population mean (measurement units)", ylab = "Repeated sample",
     main = "Repeated intervals, one fixed population mean")
abline(v = 50, col = fg, lty = 2)
segments(low, 1:40, high, 1:40, col = ifelse(covered, cyan, coral), lwd = 2)
points(means, 1:40, pch = ifelse(covered, 16, 4),
       col = ifelse(covered, cyan, coral), cex = 0.65)
legend("topright", c("Covers 50", "Misses 50"), col = c(cyan, coral),
       pch = c(16, 4), text.col = fg, bty = "n", bg = bg)
dev.off()

open_figure(5)
g <- factor(rep(c("A", "B", "C"), each = 6))
y <- c(4, 5, 6, 6, 7, 8, 6, 7, 8, 8, 9, 10, 5, 7, 9, 9, 11, 13)
plot(NA, xlim = c(0.5, 3.5), ylim = c(2, 15), xaxt = "n",
     xlab = "Group", ylab = "Illustrative outcome (units)",
     main = "Compare group differences with within-group variation")
axis(1, at = 1:3, labels = levels(g), col.axis = muted)
for (i in 1:3) {
  values <- y[g == levels(g)[i]]
  points(i + seq(-0.12, 0.12, length.out = length(values)), values,
         pch = 21, bg = c(cyan, lime, violet)[i], col = bg, cex = 1.5)
  segments(i - 0.25, mean(values), i + 0.25, mean(values), col = fg, lwd = 3)
}
legend("topleft", "Horizontal bars: group means", lty = 1, lwd = 3,
       col = fg, text.col = fg, bty = "n")
dev.off()

open_figure(6)
set.seed(68)
x <- seq(0, 10, length.out = 35)
y <- 5 + 2 * x + rnorm(length(x), sd = 2.3)
fit <- lm(y ~ x)
plot(x, y, pch = 21, bg = cyan, col = bg, cex = 1.2,
     xlab = "Predictor x (units)", ylab = "Response y (units)",
     main = "A regression line summarizes conditional association")
abline(fit, col = lime, lwd = 3)
i <- which.max(abs(residuals(fit)))
segments(x[i], fitted(fit)[i], x[i], y[i], col = coral, lwd = 3)
text(x[i] + 0.3, (y[i] + fitted(fit)[i]) / 2, "residual", col = fg, pos = 4)
dev.off()

open_figure(7)
set.seed(74)
time <- 1:48
y <- 20 + 0.25 * time + 3 * sin(2 * pi * time / 12) + rnorm(48)
plot(time, y, type = "n", xlab = "Month", ylab = "Simulated demand (units)",
     main = "Forecast evaluation preserves the direction of time")
usr <- par("usr")
rect(36.5, usr[3], usr[2], usr[4], col = "#17263c", border = NA)
lines(time[1:36], y[1:36], col = cyan, lwd = 3)
lines(time[36:48], y[36:48], col = coral, lwd = 3)
abline(v = 36.5, col = fg, lty = 3)
segments(36, y[36], 48, y[36], col = lime, lwd = 2, lty = 2)
legend("topleft", c("Training", "Future evaluation", "Naive benchmark"),
       col = c(cyan, coral, lime), lty = c(1, 1, 2), lwd = 2,
       text.col = fg, bty = "n")
dev.off()

open_figure(8)
p <- seq(0.001, 0.999, length.out = 500)
plot(p, dbeta(p, 2, 2), type = "l", col = violet, lwd = 3,
     ylim = c(0, 4), xlab = "Success probability p", ylab = "Density / rescaled likelihood",
     main = "Prior and likelihood combine into a posterior")
lines(p, dbeta(p, 9, 3), col = cyan, lwd = 3, lty = 2)
lines(p, dbeta(p, 10, 4), col = lime, lwd = 3)
legend("topleft", c("Beta(2,2) prior", "Likelihood (rescaled)", "Beta(10,4) posterior"),
       col = c(violet, cyan, lime), lty = c(1, 2, 1), lwd = 3,
       text.col = fg, bty = "n", cex = 0.85)
dev.off()
cat("Generated eight original course figures.\n")
