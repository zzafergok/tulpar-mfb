class PerformanceBudget {
  const PerformanceBudget({
    required this.maxApkSizeMb,
    required this.maxIosArchiveSizeMb,
    required this.maxWebInitialDownloadMb,
  });

  final double maxApkSizeMb;
  final double maxIosArchiveSizeMb;
  final double maxWebInitialDownloadMb;

  static const mobileApp = PerformanceBudget(
    maxApkSizeMb: 45,
    maxIosArchiveSizeMb: 80,
    maxWebInitialDownloadMb: 3,
  );
}
