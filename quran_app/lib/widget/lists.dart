String getFeatureTitle(int index) {
  List<String> titles = [
    'الصلاة',
    'الاحاديث',
    'الأذكار',
    'السبحه',
    'القبلة',
    'التقويم',
  ];
  return titles[index];
}

String getFeatureIconPath(int index) {
  List<String> iconPaths = [
    'assets/images/file-VTzu7sBRjY5trgnVNtMSqz.webp',
    'assets/images/file-AfGo1NkCc1caEEZ6z7bRVH.webp',
    'assets/images/file-Sj7YVw3U3iEh2jXtY4teR3.webp',
    'assets/images/file-6w4gEVoksUWRtZf2JmPTiK.webp',
    'assets/images/file-XfQ488GMano37rxbZe6Huf.webp',
    'assets/images/file-4uceKzWNyVgGkXya7cgWip.webp',
  ];
  return iconPaths[index];
}
