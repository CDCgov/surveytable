if (!("surveytable" %in% loadedNamespaces())) {
  library(surveytable)
}
library(survey)

old_opts <- options()
on.exit(options(old_opts), add = TRUE)

# 1. svyciprop_adjusted() at proportion = 1
male <- subset(namcs2019sv, SEX == "Male")
expected_ci_male <- as.numeric(binom.test(nrow(male), nrow(male))$conf.int)

for (adj_method in c("NCHS", "NHIS")) {
  res0 <- svyciprop_adjusted(~MAMMO, male, adj = adj_method)
  res1 <- svyciprop_adjusted(~I(!MAMMO), male, adj = adj_method)

  stopifnot(
    identical(as.numeric(res1), 1),
    identical(attr(res1, "n.eff"), nrow(male)),
    !anyNA(attr(res1, "ci")),
    isTRUE(all.equal(as.numeric(attr(res1, "ci")), expected_ci_male)),
    isTRUE(all.equal(as.numeric(attr(res1, "ci")), 1 - rev(as.numeric(attr(res0, "ci")))))
  )
}

# Age-adjusted svyciprop_adjusted() at proportion = 1
aa_lvls <- levels(male$variables$AGER)
aa_pop <- data.frame(
  Level = aa_lvls,
  Population = rep(1 / length(aa_lvls), length(aa_lvls)),
  stringsAsFactors = FALSE
)
res_aa <- svyciprop_adjusted(
  ~I(!MAMMO), male, adj = "NCHS", aa_vr = "AGER", aa_pop = aa_pop
)
stopifnot(
  identical(as.numeric(res_aa), 1),
  identical(attr(res_aa, "n.eff"), nrow(male)),
  !anyNA(attr(res_aa, "ci")),
  isTRUE(all.equal(as.numeric(attr(res_aa, "ci")), expected_ci_male))
)

# 2. tab() when SE = 0
data(api)
dstrat <- svydesign(id = ~1, strata = ~stype, weights = ~pw, data = apistrat)

elem <- subset(dstrat, stype == "E")
res_elem <- svyciprop_adjusted(~I(stype == "E"), elem, adj = "NCHS")
stopifnot(
  identical(as.numeric(res_elem), 1),
  isTRUE(all.equal(
    as.numeric(attr(res_elem, "ci")),
    as.numeric(binom.test(nrow(elem), nrow(elem))$conf.int)
  ))
)

set_survey(dstrat)
set_opts(output = "screen", raw = TRUE)

for (adj_method in c("NCHS", "NHIS")) {
  set_opts(adj = adj_method, lpe = FALSE)
  tbl <- tab("stype")
  for (ii in seq_len(nrow(tbl))) {
    lv <- as.character(tbl$Level[ii])
    xp <- eval(bquote(
      svyciprop_adjusted(~I(stype == .(lv)), dstrat, adj = adj_method)
    ))
    expected_pct_ci <- 100 * as.numeric(attr(xp, "ci"))
    observed_pct_ci <- c(tbl[ii, 9], tbl[ii, 10])
    stopifnot(
      isTRUE(all.equal(tbl[ii, 8], 0)),
      tbl[ii, 9] < tbl[ii, 7],
      tbl[ii, 10] > tbl[ii, 7],
      isTRUE(all.equal(observed_pct_ci, expected_pct_ci))
    )
  }
}

# mode = "NCHS" enables lpe = TRUE alongside adj = "nchs"
set_opts(mode = "NCHS", raw = TRUE)
tbl_mode <- tab("stype")
xp_e <- svyciprop_adjusted(~I(stype == "E"), dstrat, adj = "NCHS")
stopifnot(
  isTRUE(all.equal(
    c(tbl_mode[1, 9], tbl_mode[1, 10]),
    100 * as.numeric(attr(xp_e, "ci"))
  ))
)

# adj = "none" keeps [p, p] fallback when survey::svyciprop returns [0.5, 0.5]
set_opts(adj = "none", lpe = FALSE, raw = TRUE)
tbl_none <- tab("stype")
stopifnot(
  isTRUE(all.equal(tbl_none[, 9], tbl_none[, 7])),
  isTRUE(all.equal(tbl_none[, 10], tbl_none[, 7]))
)
