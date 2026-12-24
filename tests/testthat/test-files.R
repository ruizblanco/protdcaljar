test_that("the six files are installed with their recorded checksums", {
  root <- system.file("java", package = "protdcaljar")
  sums <- readLines(file.path(root, "SHA256SUMS"))
  expected <- sub(" .*", "", sums)
  files <- sub("^[0-9a-f]{64} [ *]", "", sums)
  expect_setequal(files, c("ProtDCal.jar", "lib/cdk-1-5-10.jar", "lib/Jama-1.0.2.jar",
                           "parameter.cfg", "groups.gdm", "PropertyIndices.idx"))
  expect_true(all(file.exists(file.path(root, files))))
  skip_if_not_installed("digest")
  actual <- vapply(file.path(root, files), digest::digest, character(1), algo = "sha256", file = TRUE)
  expect_identical(unname(actual), expected)
})
