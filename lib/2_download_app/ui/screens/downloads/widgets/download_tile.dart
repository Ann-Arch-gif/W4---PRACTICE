import 'package:flutter/material.dart';

import 'download_controler.dart';
import '../../../theme/theme.dart';

class DownloadTile extends StatelessWidget {
  const DownloadTile({super.key, required this.controller});

  final DownloadController controller;

  // Compute downloaded size based on progress
  double get downloadedSize => controller.progress * controller.ressource.size;

  // Compute percentage text
  String get percentageText =>
      '${(controller.progress * 100).toStringAsFixed(1)} % completed';

  // Compute size text
  String get sizeText =>
      '${downloadedSize.toStringAsFixed(1)} of ${controller.ressource.size} MB';

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.ressource.name,
                        style: AppTextStyles.label.copyWith(
                          color: AppColors.text,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '$percentageText - $sizeText',
                        style: AppTextStyles.label.copyWith(
                          color: AppColors.textLight,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                _buildActionIcon(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildActionIcon() {
    switch (controller.status) {
      case DownloadStatus.notDownloaded:
        return GestureDetector(
          onTap: controller.startDownload,
          child: Icon(Icons.download, color: AppColors.iconLight, size: 28),
        );
      case DownloadStatus.downloading:
        return GestureDetector(
          onTap: () {},
          child: Icon(Icons.downloading, color: AppColors.iconLight, size: 28),
        );
      case DownloadStatus.downloaded:
        return Icon(Icons.folder, color: AppColors.iconNormal, size: 28);
    }
  }
}
