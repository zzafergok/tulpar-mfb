import 'dart:io';

import 'package:intl/intl.dart';

Future<void> main(List<String> arguments) async {
  try {
    final options = _ReleaseOptions.parse(arguments);
    if (options.showHelp) {
      _printUsage();
      return;
    }

    stdout.writeln(
      '🚀 Versiyonlama ve Changelog güncelleme işlemi başlatılıyor...',
    );
    if (!options.dryRun) {
      await _ensureCleanWorkingTree();
    }

    final pubspecFile = File('pubspec.yaml');
    if (!pubspecFile.existsSync()) {
      throw const ReleaseException('pubspec.yaml bulunamadı.');
    }

    final pubspecContent = pubspecFile.readAsStringSync();
    final versionMatch = RegExp(
      r'^version: (.+)$',
      multiLine: true,
    ).firstMatch(pubspecContent);
    if (versionMatch == null) {
      throw const ReleaseException('pubspec.yaml içinde version bulunamadı.');
    }

    final currentFullVersion = versionMatch.group(1)!;
    final versionParts = currentFullVersion.split('+');
    final currentSemVer = versionParts[0];
    final currentBuildNumber = int.parse(
      versionParts.length > 1 ? versionParts[1] : '0',
    );

    stdout.writeln('📦 Mevcut sürüm: $currentFullVersion');

    final lastTag = await _findLastTag();
    final commits = await _collectCommits(lastTag);
    if (commits.isEmpty) {
      stdout.writeln('⚠️  Yeni commit bulunamadı. İşlem durduruluyor.');
      return;
    }

    final nextVersion = _calculateNextVersion(
      currentSemVer: currentSemVer,
      currentBuildNumber: currentBuildNumber,
      commits: commits,
    );

    stdout.writeln('✨ Yeni sürüm: ${nextVersion.fullVersion}');
    _printReleasePreview(nextVersion.organizedCommits);

    if (options.dryRun) {
      stdout.writeln(
        '🧪 Dry-run modu aktif. Dosya, commit, tag veya push işlemi yapılmadı.',
      );
      return;
    }

    if (!options.assumeYes && !_confirmRelease(nextVersion.fullVersion)) {
      stdout.writeln('⏹️  Release işlemi kullanıcı tarafından iptal edildi.');
      return;
    }

    final newPubspecContent = pubspecContent.replaceFirst(
      'version: $currentFullVersion',
      'version: ${nextVersion.fullVersion}',
    );
    pubspecFile.writeAsStringSync(newPubspecContent);

    _updateChangelog(nextVersion.fullVersion, nextVersion.organizedCommits);

    stdout.writeln('💾 Git işlemleri gerçekleştiriliyor...');
    await _runGit(['add', 'pubspec.yaml', 'CHANGELOG.md']);
    await _runGit([
      'commit',
      '-m',
      'chore: release ${nextVersion.fullVersion}',
    ]);
    await _runGit([
      'tag',
      '-a',
      'v${nextVersion.fullVersion}',
      '-m',
      'Release ${nextVersion.fullVersion}',
    ]);

    stdout.writeln("📤 GitHub'a push ediliyor...");
    await _runGit(['push', 'origin', '--follow-tags']);

    stdout.writeln('✅ İşlem başarıyla tamamlandı: ${nextVersion.fullVersion}');
  } on ReleaseException catch (error) {
    stderr.writeln('❌ Hata: ${error.message}');
    exitCode = 1;
  }
}

void _printUsage() {
  stdout.writeln('''
Usage: dart run bin/release.dart [options]

Options:
  --dry-run   Calculate the next version and changelog preview without writing files.
  --yes, -y   Skip the interactive confirmation prompt.
  --help, -h  Show this help message.
''');
}

void _printReleasePreview(Map<String, List<String>> organizedCommits) {
  stdout.writeln('📝 Changelog önizlemesi:');
  for (final entry in organizedCommits.entries) {
    if (entry.value.isEmpty) continue;
    stdout.writeln('  ${entry.key}:');
    for (final commit in entry.value) {
      stdout.writeln('    - $commit');
    }
  }
}

bool _confirmRelease(String fullVersion) {
  stdout.write(
    'Bu işlem pubspec.yaml ve CHANGELOG.md dosyalarını güncelleyip '
    'commit, tag ve push yapacak. Devam edilsin mi? '
    '[$fullVersion] (yes/no): ',
  );
  final answer = stdin.readLineSync()?.trim().toLowerCase();
  return answer == 'yes' || answer == 'y';
}

Future<void> _runGit(List<String> args) async {
  final result = await Process.run('git', args);
  if (result.exitCode != 0) {
    throw ReleaseException(
      'git ${args.join(' ')} başarısız oldu: ${result.stderr}',
    );
  }
  stdout.writeln('👍 Git: ${args.join(' ')}');
}

Future<void> _ensureCleanWorkingTree() async {
  final result = await Process.run('git', ['status', '--porcelain']);
  if (result.exitCode != 0) {
    throw ReleaseException('git status başarısız oldu: ${result.stderr}');
  }

  if (result.stdout.toString().trim().isNotEmpty) {
    throw const ReleaseException(
      'Release almadan önce working tree temiz olmalı.',
    );
  }
}

Future<String> _findLastTag() async {
  final result = await Process.run('git', ['describe', '--tags', '--abbrev=0']);
  final tag = result.stdout.toString().trim();
  if (result.exitCode != 0 || tag.isEmpty) {
    stdout.writeln('ℹ️  Tag bulunamadı, tüm geçmiş analiz ediliyor...');
    return '';
  }

  stdout.writeln(
    'ℹ️  Son tag: $tag. Bu tagden sonraki commitler analiz ediliyor...',
  );
  return tag;
}

Future<List<String>> _collectCommits(String lastTag) async {
  final args = lastTag.isEmpty
      ? ['log', '--pretty=format:%s']
      : ['log', '$lastTag..HEAD', '--pretty=format:%s'];
  final result = await Process.run('git', args);
  if (result.exitCode != 0) {
    throw ReleaseException(
      'git ${args.join(' ')} başarısız oldu: ${result.stderr}',
    );
  }

  return result.stdout
      .toString()
      .split('\n')
      .where((subject) => subject.isNotEmpty)
      .toList(growable: false);
}

_NextVersion _calculateNextVersion({
  required String currentSemVer,
  required int currentBuildNumber,
  required List<String> commits,
}) {
  var major = int.parse(currentSemVer.split('.')[0]);
  var minor = int.parse(currentSemVer.split('.')[1]);
  var patch = int.parse(currentSemVer.split('.')[2]);
  var isMajor = false;
  var isMinor = false;

  final organizedCommits = <String, List<String>>{
    'Features': [],
    'Fixes': [],
    'Refactors': [],
    'Other': [],
  };

  for (final commit in commits) {
    if (commit.contains('BREAKING CHANGE') || commit.contains('feat!:')) {
      isMajor = true;
      organizedCommits['Features']!.add(commit);
    } else if (commit.startsWith('feat:')) {
      isMinor = true;
      organizedCommits['Features']!.add(
        commit.replaceFirst('feat:', '').trim(),
      );
    } else if (commit.startsWith('fix:')) {
      organizedCommits['Fixes']!.add(commit.replaceFirst('fix:', '').trim());
    } else if (commit.startsWith('refactor:')) {
      organizedCommits['Refactors']!.add(
        commit.replaceFirst('refactor:', '').trim(),
      );
    } else {
      organizedCommits['Other']!.add(commit);
    }
  }

  if (isMajor) {
    major++;
    minor = 0;
    patch = 0;
  } else if (isMinor) {
    minor++;
    patch = 0;
  } else {
    patch++;
  }

  final nextSemVer = '$major.$minor.$patch';
  final nextBuildNumber = currentBuildNumber + 1;
  return _NextVersion(
    fullVersion: '$nextSemVer+$nextBuildNumber',
    organizedCommits: organizedCommits,
  );
}

void _updateChangelog(
  String nextFullVersion,
  Map<String, List<String>> organizedCommits,
) {
  final changelogFile = File('CHANGELOG.md');
  if (!changelogFile.existsSync()) {
    changelogFile.writeAsStringSync(
      '# Changelog\n\nAll notable changes to this project will be documented in this file.\n',
    );
  }

  final date = DateFormat('yyyy-MM-dd').format(DateTime.now());
  final changelogEntry = StringBuffer()
    ..writeln('## [$nextFullVersion] - $date');

  for (final category in organizedCommits.keys) {
    if (organizedCommits[category]!.isEmpty) continue;
    changelogEntry.writeln('### $category');
    for (final commit in organizedCommits[category]!) {
      changelogEntry.writeln('- $commit');
    }
  }
  changelogEntry.writeln();

  final currentChangelog = changelogFile.readAsStringSync();
  final insertIndex = currentChangelog.indexOf('## [');
  final updatedChangelog = insertIndex == -1
      ? '$currentChangelog\n$changelogEntry'
      : currentChangelog.substring(0, insertIndex) +
            changelogEntry.toString() +
            currentChangelog.substring(insertIndex);
  changelogFile.writeAsStringSync(updatedChangelog);
}

class _NextVersion {
  const _NextVersion({
    required this.fullVersion,
    required this.organizedCommits,
  });

  final String fullVersion;
  final Map<String, List<String>> organizedCommits;
}

class _ReleaseOptions {
  const _ReleaseOptions({
    required this.dryRun,
    required this.assumeYes,
    required this.showHelp,
  });

  factory _ReleaseOptions.parse(List<String> arguments) {
    final args = arguments.toSet();
    final unknown = args.difference({
      '--dry-run',
      '--yes',
      '-y',
      '--help',
      '-h',
    });
    if (unknown.isNotEmpty) {
      throw ReleaseException('Bilinmeyen argüman: ${unknown.join(', ')}');
    }

    return _ReleaseOptions(
      dryRun: args.contains('--dry-run'),
      assumeYes: args.contains('--yes') || args.contains('-y'),
      showHelp: args.contains('--help') || args.contains('-h'),
    );
  }

  final bool dryRun;
  final bool assumeYes;
  final bool showHelp;
}

class ReleaseException implements Exception {
  const ReleaseException(this.message);

  final String message;
}
