# Dibuja las imágenes de cabecera de cada tema (ejecutar desde la raíz del proyecto)
navy <- "#1B1449"; red <- "#A3132A"; gold <- "#F2B705"
al <- function(col, a) adjustcolor(col, alpha.f = a)
start <- function(f) {
  png(f, width = 1920, height = 1080, res = 144, bg = navy)
  par(mar = c(0,0,0,0), bg = navy)
  plot.new(); plot.window(c(0, 16), c(0, 9), xaxs = "i", yaxs = "i")
}
set.seed(2027)
# T1: vectores, matrices y data frames (celdas)
start("img/portadas/t1.png")
for (i in 0:11) for (j in 0:7) {
  x <- 9.4 + i * 0.55; y <- 0.6 + j * 1.0
  if (runif(1) < 0.8) rect(x, y, x + 0.45, y + 0.8,
     col = al(sample(c(gold, red, "white"), 1, prob = c(.3,.3,.4)), runif(1, .08, .45)), border = NA)
}
dev.off()
# T2: histograma + puntos + recta
start("img/portadas/t2.png")
h <- hist(rnorm(400, 0, 1), breaks = seq(-4, 4, .4), plot = FALSE)
sx <- function(v) 8.5 + (v + 4) / 8 * 7
for (k in seq_along(h$counts)) rect(sx(h$breaks[k]), 0.5, sx(h$breaks[k+1]) - .05,
  0.5 + h$counts[k] / max(h$counts) * 4.5, col = al(gold, .55), border = NA)
x <- runif(80, 9, 15.5); y <- 5.6 + (x - 9) * .4 + rnorm(80, 0, .35)
points(x, y, pch = 16, col = al("white", .55), cex = 1.3)
segments(9, 5.6, 15.5, 5.6 + 6.5 * .4, col = al(red, .9), lwd = 6)
dev.off()
# T3: dos distribuciones y la cola del valor p
start("img/portadas/t3.png")
xs <- seq(7.5, 16, length = 400)
d1 <- 0.8 + dnorm(xs, 11, 1.1) * 14; d2 <- 0.8 + dnorm(xs, 13, 1.1) * 14
polygon(c(xs, rev(xs)), c(d1, rep(.8, 400)), col = al("white", .18), border = al("white", .7), lwd = 3)
polygon(c(xs, rev(xs)), c(d2, rep(.8, 400)), col = al(gold, .25), border = al(gold, .9), lwd = 3)
t <- xs > 12.8
polygon(c(xs[t], rev(xs[t])), c(d1[t], rep(.8, sum(t))), col = al(red, .85), border = NA)
segments(7.5, .8, 16, .8, col = al("white", .6), lwd = 2)
dev.off()
# T4: paneles (facetas) con puntos
start("img/portadas/t4.png")
for (pi in 0:2) for (pj in 0:1) {
  x0 <- 8.5 + pi * 2.45; y0 <- 0.8 + pj * 3.9
  rect(x0, y0, x0 + 2.2, y0 + 3.5, col = al("white", .07), border = NA)
  rect(x0, y0 + 3.5, x0 + 2.2, y0 + 3.75, col = al(red, .6), border = NA)
  xx <- runif(18, x0 + .2, x0 + 2); yy <- y0 + .3 + (xx - x0) * runif(1, .3, 1.3) + rnorm(18, 0, .3)
  points(xx, pmax(pmin(yy, y0 + 3.3), y0 + .2), pch = 16, col = al(gold, .75), cex = 1.2)
}
dev.off()
