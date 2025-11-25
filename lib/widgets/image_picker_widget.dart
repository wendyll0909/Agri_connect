import 'package:flutter/material.dart';
import 'dart:io';
import '../services/image_service.dart';

class ImagePickerWidget extends StatefulWidget {
  final List<File> selectedImages;
  final Function(List<File>) onImagesChanged;
  final int maxImages;
  final String? title;

  const ImagePickerWidget({
    super.key,
    required this.selectedImages,
    required this.onImagesChanged,
    this.maxImages = 5,
    this.title,
  });

  @override
  State<ImagePickerWidget> createState() => _ImagePickerWidgetState();
}

class _ImagePickerWidgetState extends State<ImagePickerWidget> {
  final ImageService _imageService = ImageService();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null) ...[
          Text(
            widget.title!,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
        ],
        
        Text(
          '${widget.selectedImages.length}/${widget.maxImages} photos',
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 12),
        
        // Selected Images Grid
        if (widget.selectedImages.isNotEmpty) ...[
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1,
            ),
            itemCount: widget.selectedImages.length,
            itemBuilder: (context, index) {
              return _buildImageItem(widget.selectedImages[index], index);
            },
          ),
          const SizedBox(height: 16),
        ],
        
        // Add Image Button
        if (widget.selectedImages.length < widget.maxImages) ...[
          _buildAddImageButton(),
          const SizedBox(height: 8),
        ],
        
        if (_isLoading) ...[
          const SizedBox(height: 8),
          const Center(child: CircularProgressIndicator()),
        ],
      ],
    );
  }

  Widget _buildImageItem(File imageFile, int index) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.file(
              imageFile,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[200],
                  child: const Icon(Icons.error, color: Colors.grey),
                );
              },
            ),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: () => _removeImage(index),
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(4),
              child: const Icon(
                Icons.close,
                color: Colors.white,
                size: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddImageButton() {
    return OutlinedButton(
      onPressed: _isLoading ? null : _showImageSourceDialog,
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.green[800],
        side: BorderSide(color: Colors.green[800]!),
        minimumSize: const Size(double.infinity, 50),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add_photo_alternate),
          SizedBox(width: 8),
          Text('Add Photos'),
        ],
      ),
    );
  }

  void _showImageSourceDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Photos'),
        content: const Text('Choose photo source'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _pickImageFromGallery();
            },
            child: const Text('Gallery'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _takePhoto();
            },
            child: const Text('Camera'),
          ),
          if (widget.maxImages > 1) TextButton(
            onPressed: () {
              Navigator.pop(context);
              _pickMultipleImages();
            },
            child: const Text('Multiple'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImageFromGallery() async {
    setState(() => _isLoading = true);
    
    try {
      final File? image = await _imageService.pickImageFromGallery();
      if (image != null && await _imageService.validateImage(image)) {
        final compressedImage = await _imageService.compressImage(image);
        if (compressedImage != null) {
          _addImage(compressedImage);
        }
      } else if (image != null) {
        _showErrorDialog('Invalid image. Please select a JPG or PNG file under 10MB.');
      }
    } catch (e) {
      _showErrorDialog('Failed to pick image: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _takePhoto() async {
    setState(() => _isLoading = true);
    
    try {
      final File? photo = await _imageService.takePhotoWithCamera();
      if (photo != null && await _imageService.validateImage(photo)) {
        final compressedPhoto = await _imageService.compressImage(photo);
        if (compressedPhoto != null) {
          _addImage(compressedPhoto);
        }
      } else if (photo != null) {
        _showErrorDialog('Invalid photo. Please take a photo under 10MB.');
      }
    } catch (e) {
      _showErrorDialog('Failed to take photo: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _pickMultipleImages() async {
    setState(() => _isLoading = true);
    
    try {
      final List<File> images = await _imageService.pickMultipleImages();
      final validImages = <File>[];
      
      for (final image in images) {
        if (await _imageService.validateImage(image)) {
          final compressedImage = await _imageService.compressImage(image);
          if (compressedImage != null) {
            validImages.add(compressedImage);
          }
        }
      }
      
      if (validImages.isNotEmpty) {
        _addImages(validImages);
      } else {
        _showErrorDialog('No valid images selected. Please select JPG or PNG files under 10MB.');
      }
    } catch (e) {
      _showErrorDialog('Failed to pick images: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _addImage(File image) {
    if (widget.selectedImages.length < widget.maxImages) {
      final newImages = List<File>.from(widget.selectedImages)..add(image);
      widget.onImagesChanged(newImages);
    } else {
      _showErrorDialog('Maximum ${widget.maxImages} images allowed.');
    }
  }

  void _addImages(List<File> images) {
    final availableSlots = widget.maxImages - widget.selectedImages.length;
    final imagesToAdd = images.take(availableSlots).toList();
    
    if (imagesToAdd.isNotEmpty) {
      final newImages = List<File>.from(widget.selectedImages)..addAll(imagesToAdd);
      widget.onImagesChanged(newImages);
    }
    
    if (images.length > availableSlots) {
      _showErrorDialog('Only $availableSlots images were added. Maximum ${widget.maxImages} images allowed.');
    }
  }

  void _removeImage(int index) {
    final newImages = List<File>.from(widget.selectedImages)..removeAt(index);
    widget.onImagesChanged(newImages);
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}