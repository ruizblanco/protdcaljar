# protdcaljar

The files of ProtDCal 4.5 that the [protdcal](https://github.com/ruizblanco/r-protdcal)
R package needs for its legacy engine, `pdc_engine_jar()`. ProtDCal 4.5 is
available from no other source, so it is distributed here.

Install both packages from [R-universe](https://ruizblanco.r-universe.dev),
which serves binary packages for Windows, macOS and Linux:

```r
install.packages(c("protdcal", "protdcaljar"),
                 repos = c("https://ruizblanco.r-universe.dev", "https://cloud.r-project.org"))

library(protdcal)
seqs <- c(p1 = "MKTAYIAKQRQISFVKSHFSRQ")
pdc_calculate(seqs, "Mw_NO_PRT_N1", engine = pdc_engine_jar())
```

`pdc_engine_jar()` and `pdc_engine()` find the program here when no path is
given. The R engine of protdcal (the default) needs neither this package nor
Java. The legacy engine needs Java 8 or later, found on the system path or
given with `pdc_engine_jar(java = "path/to/java")`; `pdc_doctor(pdc_engine())`
checks the installation.

The development version installs from GitHub with
`remotes::install_github("ruizblanco/protdcaljar")`.
`pak::pak("ruizblanco/protdcaljar")` works as well on macOS and Linux, and on
Windows with [Rtools](https://cran.r-project.org/bin/windows/Rtools/)
installed. Without Rtools, pak refuses on Windows to install packages from
GitHub, even packages without compiled code such as this one; use remotes or
R-universe.

## Contents

`inst/java/` holds, in the layout the program expects:

- `ProtDCal.jar`: the program (ProtDCal 4.5; its values equal those of 4.0);
- `lib/cdk-1-5-10.jar` and `lib/Jama-1.0.2.jar`: the only libraries it
  loads when run from the command line. The eight others named in its
  manifest serve the graphical interface; protdcal's tests show identical
  results without them;
- `parameter.cfg`, `groups.gdm`, `PropertyIndices.idx`: its resource files;
- `SHA256SUMS`: the checksums of all six files. protdcal runs only the
  ProtDCal JAR whose checksum it has characterized.

The package has no R functions. Its version follows ProtDCal (4.5.0).

## License

The files of ProtDCal are released under the MIT license (`LICENSE.md`),
copyright Bruno Ruiz-Blanco, by agreement of all authors of ProtDCal. The
CDK library is licensed under the LGPL 2.1 or later, and bundles libraries
under their own licenses; JAMA is in the public domain. See
`inst/COPYRIGHTS`.

## Reference

Ruiz-Blanco, Y.B., Paz, W., Green, J. and Marrero-Ponce, Y. (2015) ProtDCal:
a program to compute general-purpose-numerical descriptors for sequences and
3D-structures of proteins. *BMC Bioinformatics*, 16, 162.
