import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';
import '../models/tag.dart';
import '../utils/color_utils.dart';

class TagFormDialog extends StatefulWidget {
  final Tag? tag;
  final Function(String name, Color color) onSave;

  const TagFormDialog({
    super.key,
    this.tag,
    required this.onSave,
  });

  @override
  State<TagFormDialog> createState() => _TagFormDialogState();
}

class _TagFormDialogState extends State<TagFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  Color _selectedColor = TagColors.predefined[2]; // Blue color
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    if (widget.tag != null) {
      _nameController.text = widget.tag!.name;
      _selectedColor = widget.tag!.color;
    } else {
      _selectedColor = TagColors.getRandomColor();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.tag != null;
    final s = context.l10n;

    return AlertDialog(
      title: Text(isEditing ? s.editTag : s.createTag),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Name field
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: '${s.tagName} *',
                  hintText: s.enterTagName,
                ),
                validator: (value) {
                  if (value?.trim().isEmpty ?? true) {
                    return s.tagNameRequired;
                  }
                  if (value!.trim().length > 50) {
                    return s.tagNameTooLong;
                  }
                  return null;
                },
                textCapitalization: TextCapitalization.words,
                maxLength: 50,
              ),
              const SizedBox(height: 16),
              const SizedBox(height: 16),

              // Color selection
              Text(
                s.color,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),

              // Color preview
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _selectedColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.label,
                      color: getContrastColor(_selectedColor),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _nameController.text.isEmpty
                          ? s.tagPreview
                          : _nameController.text,
                      style: TextStyle(
                        color: getContrastColor(_selectedColor),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Color options
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: TagColors.predefined.map((color) {
                  final isSelected = color == _selectedColor;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedColor = color;
                      });
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: isSelected
                            ? Border.all(
                                color: Theme.of(context).primaryColor,
                                width: 3,
                              )
                            : Border.all(
                                color: Colors.grey.withValues(alpha: 0.3),
                                width: 1,
                              ),
                      ),
                      child: isSelected
                          ? Icon(
                              Icons.check,
                              color: getContrastColor(color),
                              size: 20,
                            )
                          : null,
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
          child: Text(s.cancel),
        ),
        ElevatedButton(
          onPressed: _isLoading ? null : _saveTag,
          child: _isLoading
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(isEditing ? s.update : s.createTag),
        ),
      ],
    );
  }

  Future<void> _saveTag() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await widget.onSave(
        _nameController.text.trim(),
        _selectedColor,
      );

      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
