#pragma once

// App diagnostic, independent of Soccer3's seed/material state and XCTest.
// Writes summary.csv, samples.csv and metadata.txt into a new directory.
// Compares OldFourToadKernel and FourToadKernel with identical stage settings.
// QBTests runs 1,000 calls per direction on Kernel::kBlockBytes buffers and
// discards the slowest 5%. Prints each result as soon as it finishes.
bool RunKernelBenchmarks(const char *pOutputDirectory);
