import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';

class AttachmentOptionsSheet extends StatelessWidget {
  const AttachmentOptionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Attachments',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildAttachmentOption(
                context,
                'Camera',
                Icons.camera_alt,
                AppColors.primary,
                () {
                  // Handle camera
                  Navigator.pop(context);
                },
              ),
              _buildAttachmentOption(
                context,
                'Gallery',
                Icons.photo_library,
                Colors.purple,
                () {
                  // Handle gallery
                  Navigator.pop(context);
                },
              ),
              _buildAttachmentOption(
                context,
                'Document',
                Icons.note,
                Colors.orange,
                () {
                  // Handle document
                  Navigator.pop(context);
                },
              ),
              _buildAttachmentOption(
                context,
                'Location',
                Icons.location_on,
                Colors.green,
                () {
                  // Handle location
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAttachmentOption(
    BuildContext context,
    String label,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              color: color,
              size: 28,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
