import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../core/utils/constant/layout_constant.dart';
import '../../../riverpod/notifier/attachment/attachment_picker_notifier.dart';

class _AttachOption {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _AttachOption({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });
}

class AttachButton extends ConsumerStatefulWidget {
  const AttachButton({super.key});

  @override
  ConsumerState<AttachButton> createState() => _AttachButtonState();
}

class _AttachButtonState extends ConsumerState<AttachButton>
    with SingleTickerProviderStateMixin {
  final _overlayController = OverlayPortalController();
  final _buttonKey = GlobalKey();

  late final AnimationController _animController;
  late final Animation<double> _scaleAnim;
  late final Animation<double> _fadeAnim;

  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _scaleAnim = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOutBack,
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  Future<void> _toggle() async {
    if (_isOpen) {
      await _animController.reverse();
      _overlayController.hide();
    } else {
      _overlayController.show();
      _animController.forward();
    }
    setState(() => _isOpen = !_isOpen);
  }

  Future<void> _close() async {
    if (!_isOpen) return;
    await _animController.reverse();
    _overlayController.hide();
    setState(() => _isOpen = false);
  }

  List<_AttachOption> get _options {
    final notifier = ref.read(attachmentPickerProvider.notifier);
    return [
      _AttachOption(
        icon: Icons.photo_library_rounded,
        label: 'Gallery',
        color: const Color(0xFF845EF7),
        onTap: () async {
          await _close();
          await notifier.pickImagesFromGallery();
        },
      ),
      _AttachOption(
        icon: Icons.camera_alt_rounded,
        label: 'Camera',
        color: const Color(0xFF20C997),
        onTap: () async {
          await _close();
          await notifier.pickImageFromCamera();
        },
      ),
      _AttachOption(
        icon: Icons.videocam_rounded,
        label: 'Video',
        color: const Color(0xFFFF6B6B),
        onTap: () async {
          await _close();
          await notifier.pickVideoFromGallery();
        },
      ),
      _AttachOption(
        icon: Icons.insert_drive_file_rounded,
        label: 'Document',
        color: const Color(0xFF339AF0),
        onTap: () async {
          await _close();
          await notifier.pickDocuments();
        },
      ),
      _AttachOption(
        icon: Icons.contact_phone_rounded,
        label: 'Contact',
        color: const Color(0xFF51CF66),
        onTap: () async {
          await _close();
          // TODO: ref.read(contactsServiceProvider).pickSingle()
        },
      ),
      _AttachOption(
        icon: Icons.location_on_rounded,
        label: 'Location',
        color: const Color(0xFFFF922B),
        onTap: () async {
          await _close();
          // TODO: ref.read(locationServiceProvider).pickLocation()
        },
      ),
    ];
  }

  Widget _buildMenu(BuildContext overlayContext) {
    final screenHeight = MediaQuery.of(overlayContext).size.height;

    // Calculate how far from the bottom of the screen the button sits.
    double bottomOffset = 60; // sensible default
    final box = _buttonKey.currentContext?.findRenderObject() as RenderBox?;
    if (box != null && box.attached) {
      final buttonPos = box.localToGlobal(Offset.zero);
      bottomOffset = screenHeight - buttonPos.dy + 8;
    }

    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: _close,
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: bottomOffset,
          child: Center(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: ScaleTransition(
                scale: _scaleAnim,
                alignment: Alignment.bottomCenter,
                child: Material(
                  color: Colors.transparent,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: kMobileWidth),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).scaffoldBackgroundColor,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.10),
                              blurRadius: 24,
                              offset: const Offset(0, -4),
                            ),
                          ],
                        ),
                        child: GridView.count(
                          crossAxisCount: 4,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 8,
                          childAspectRatio: 0.85,
                          children: _options
                              .map((opt) => _OptionTile(option: opt))
                              .toList(),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return OverlayPortal(
      controller: _overlayController,
      overlayChildBuilder: _buildMenu,
      child: SizedBox(
        key: _buttonKey,
        child: IconButton(
          icon: AnimatedRotation(
            turns: _isOpen ? 0.125 : 0,
            duration: const Duration(milliseconds: 200),
            child: const Icon(Icons.attach_file),
          ),
          onPressed: _toggle,
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({required this.option});

  final _AttachOption option;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: option.onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: option.color.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(option.icon, color: option.color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            option.label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
