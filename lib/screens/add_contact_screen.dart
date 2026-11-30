import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/contact.dart';
import '../models/tag.dart';
import '../providers/contacts_provider.dart';
import '../providers/premium_provider.dart';
import '../services/feedback_service.dart';
import '../l10n/app_strings.dart';
import '../widgets/tag_selector.dart';
import 'premium_screen.dart';

class AddContactScreen extends StatefulWidget {
  final Contact? contact;

  const AddContactScreen({super.key, this.contact});

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();

  // Form controllers
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _companyController = TextEditingController();
  final _jobTitleController = TextEditingController();
  final _addressController = TextEditingController();
  final _websiteController = TextEditingController();
  final _notesController = TextEditingController();
  final Map<String, String> _socialLinks = {};

  String? _selectedCategoryId;
  List<String> _selectedTagIds = [];
  bool _isFavorite = false;
  bool _isLoading = false;
  String? _selectedEmoji;

  @override
  void initState() {
    super.initState();
    if (widget.contact != null) {
      _initializeFormWithContact(widget.contact!);
    }
  }

  void _initializeFormWithContact(Contact contact) {
    _firstNameController.text = contact.firstName;
    _lastNameController.text = contact.lastName;
    _phoneController.text = contact.phone ?? '';
    _emailController.text = contact.email ?? '';
    _companyController.text = contact.company ?? '';
    _jobTitleController.text = contact.jobTitle ?? '';
    _addressController.text = contact.address ?? '';
    _websiteController.text = contact.website ?? '';
    _notesController.text = contact.notes ?? '';
    _selectedCategoryId = contact.categoryId;
    _selectedTagIds = List.from(contact.tagIds);
    _isFavorite = contact.isFavorite;
    _selectedEmoji = contact.emoji;
    _socialLinks
      ..clear()
      ..addAll(contact.socialLinks);
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _companyController.dispose();
    _jobTitleController.dispose();
    _addressController.dispose();
    _websiteController.dispose();
    _notesController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          widget.contact != null
              ? context.l10n.editContact
              : context.l10n.addContact,
        ),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          controller: _scrollController,
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile section
              _buildProfileSection(),
              const SizedBox(height: 24),

              // Basic information
              _buildSectionTitle(context.l10n.basicInformation),
              const SizedBox(height: 12),
              _buildBasicInfoFields(),
              const SizedBox(height: 24),

              // Contact information
              _buildSectionTitle(context.l10n.contactInformation),
              const SizedBox(height: 12),
              _buildContactInfoFields(),
              const SizedBox(height: 24),

              // Social media
              _buildSectionTitle(context.l10n.socialMedia),
              const SizedBox(height: 12),
              _buildSocialMediaSection(),
              const SizedBox(height: 24),

              // Work information
              _buildSectionTitle(context.l10n.workInformation),
              const SizedBox(height: 12),
              _buildWorkInfoFields(),
              const SizedBox(height: 24),

              // Category and tags
              _buildSectionTitle(context.l10n.organization),
              const SizedBox(height: 12),
              _buildOrganizationSection(),
              const SizedBox(height: 24),

              // Additional information
              _buildSectionTitle(context.l10n.additionalInformation),
              const SizedBox(height: 12),
              _buildAdditionalInfoFields(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildSaveBar(),
    );
  }

  Widget _buildSaveBar() {
    final isEditing = widget.contact != null;
    final accent = Theme.of(context).primaryColor;

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          border: Border(
            top: BorderSide(
              color: Theme.of(context).dividerColor.withValues(alpha: 0.35),
            ),
          ),
        ),
        child: SizedBox(
          height: 44,
          width: double.infinity,
          child: OutlinedButton(
            onPressed: _isLoading ? null : _saveContact,
            style: OutlinedButton.styleFrom(
              backgroundColor: accent.withValues(alpha: 0.10),
              foregroundColor: accent,
              side: BorderSide(
                color: accent.withValues(alpha: 0.55),
                width: 1.2,
              ),
              textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(_saveButtonText(isEditing)),
          ),
        ),
      ),
    );
  }

  String _saveButtonText(bool isEditing) {
    final s = context.l10n;
    return _isLoading
        ? (isEditing ? s.savingChanges : s.savingContact)
        : (isEditing ? s.saveChanges : s.saveContact);
  }

  Widget _buildProfileSection() {
    return Center(
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor:
                    Theme.of(context).primaryColor.withValues(alpha: 0.1),
                child: (_selectedEmoji != null && _selectedEmoji!.isNotEmpty)
                    ? Text(
                        _selectedEmoji!,
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 44,
                            ),
                      )
                    : Icon(
                        Icons.person,
                        size: 50,
                      ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: _showEmojiPicker,
                    icon: Icon(
                      Icons.emoji_emotions,
                      color: Theme.of(context).brightness == Brightness.light
                          ? Colors.white
                          : Colors.black,
                      size: 20,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 36,
                      minHeight: 36,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () {
              setState(() {
                _isFavorite = !_isFavorite;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: _isFavorite
                    ? Theme.of(context).primaryColor.withValues(alpha: 0.1)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _isFavorite
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).dividerColor,
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorite
                        ? Colors.red
                        : Theme.of(context).iconTheme.color,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    context.l10n.addToFavorites,
                    style: TextStyle(
                      color: _isFavorite
                          ? Theme.of(context).primaryColor
                          : Theme.of(context).textTheme.bodyMedium?.color,
                      fontWeight:
                          _isFavorite ? FontWeight.w500 : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor,
          ),
    );
  }

  Widget _buildBasicInfoFields() {
    final s = context.l10n;

    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextFormField(
                controller: _firstNameController,
                decoration: InputDecoration(
                  labelText: '${s.firstName} *',
                  prefixIcon: const Icon(Icons.person_outline),
                ),
                validator: (value) {
                  if (value?.trim().isEmpty ?? true) {
                    return s.firstNameRequired;
                  }
                  return null;
                },
                textCapitalization: TextCapitalization.words,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextFormField(
                controller: _lastNameController,
                decoration: InputDecoration(
                  labelText: s.lastName,
                  prefixIcon: const Icon(Icons.person_outline),
                ),
                textCapitalization: TextCapitalization.words,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildContactInfoFields() {
    final s = context.l10n;

    return Column(
      children: [
        TextFormField(
          controller: _phoneController,
          decoration: InputDecoration(
            labelText: s.phone,
            prefixIcon: const Icon(Icons.phone_outlined),
          ),
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _emailController,
          decoration: InputDecoration(
            labelText: s.email,
            prefixIcon: const Icon(Icons.email_outlined),
          ),
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value?.isNotEmpty == true) {
              final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
              if (!emailRegex.hasMatch(value!)) {
                return s.invalidEmail;
              }
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _addressController,
          decoration: InputDecoration(
            labelText: s.address,
            prefixIcon: const Icon(Icons.location_on_outlined),
          ),
          maxLines: 2,
          textCapitalization: TextCapitalization.words,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _websiteController,
          decoration: InputDecoration(
            labelText: s.website,
            prefixIcon: const Icon(Icons.language_outlined),
          ),
          keyboardType: TextInputType.url,
        ),
      ],
    );
  }

  Widget _buildSocialMediaSection() {
    final s = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Theme.of(context).dividerColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_socialLinks.isEmpty)
                Text(
                  s.noSocialLinksAdded,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).hintColor,
                      ),
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _socialLinks.entries.map((e) {
                    return InputChip(
                      label: Text(e.key),
                      avatar: const Icon(Icons.link, size: 18),
                      onPressed: () => _showEditSocialLinkSheet(
                          platform: e.key, initialUrl: e.value),
                      deleteIcon: const Icon(Icons.close, size: 16),
                      onDeleted: () {
                        setState(() {
                          _socialLinks.remove(e.key);
                        });
                      },
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    );
                  }).toList(),
                ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () => _showEditSocialLinkSheet(),
                  icon: Icon(Icons.add, color: Theme.of(context).primaryColor),
                  label: Text(
                    s.addSocialLink,
                    style: TextStyle(color: Theme.of(context).primaryColor),
                  ),
                  style: TextButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showEditSocialLinkSheet({String? platform, String? initialUrl}) {
    final s = context.l10nRead;
    final platforms = [
      'Facebook',
      'Instagram',
      'LinkedIn',
      'Twitter',
      'GitHub',
      'YouTube',
      'TikTok',
      'WhatsApp',
      'Telegram',
      s.other,
    ];

    String selectedPlatform = platform ?? platforms.first;
    final urlController = TextEditingController(text: initialUrl ?? '');
    final customPlatformController =
        TextEditingController(text: platform == null ? '' : '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 16,
                right: 16,
                top: 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    platform == null ? s.addSocialLink : s.editSocialLink,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: platforms.contains(platform)
                        ? platform
                        : platforms.first,
                    decoration: InputDecoration(
                      labelText: s.platform,
                      prefixIcon: const Icon(Icons.link),
                    ),
                    items: platforms
                        .map((p) => DropdownMenuItem(
                              value: p,
                              child: Text(p),
                            ))
                        .toList(),
                    onChanged: (val) {
                      setModalState(() {
                        selectedPlatform = val ?? platforms.first;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  if (selectedPlatform == s.other) ...[
                    TextFormField(
                      controller: customPlatformController,
                      decoration: InputDecoration(
                        labelText: s.customPlatformName,
                        prefixIcon: const Icon(Icons.edit),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  TextFormField(
                    controller: urlController,
                    decoration: InputDecoration(
                      labelText: s.profileUrl,
                      prefixIcon: const Icon(Icons.language_outlined),
                    ),
                    keyboardType: TextInputType.url,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(s.cancel),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          final url = urlController.text.trim();
                          if (url.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(s.urlCannotBeEmpty),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          String key = selectedPlatform == s.other
                              ? (customPlatformController.text.trim().isEmpty
                                  ? s.other
                                  : customPlatformController.text.trim())
                              : selectedPlatform;
                          setState(() {
                            _socialLinks[key] = url;
                          });
                          Navigator.of(context).pop();
                        },
                        child: Text(s.save),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildWorkInfoFields() {
    final s = context.l10n;

    return Column(
      children: [
        TextFormField(
          controller: _companyController,
          decoration: InputDecoration(
            labelText: s.company,
            prefixIcon: const Icon(Icons.business_outlined),
          ),
          textCapitalization: TextCapitalization.words,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _jobTitleController,
          decoration: InputDecoration(
            labelText: s.jobTitle,
            prefixIcon: const Icon(Icons.work_outline),
          ),
          textCapitalization: TextCapitalization.words,
        ),
      ],
    );
  }

  Widget _buildOrganizationSection() {
    return Consumer<ContactsProvider>(
      builder: (context, provider, child) {
        final s = context.l10n;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category selection
            DropdownButtonFormField<String>(
              initialValue: _selectedCategoryId,
              decoration: InputDecoration(
                labelText: s.category,
                prefixIcon: const Icon(Icons.category_outlined),
              ),
              items: provider.categories.map((category) {
                return DropdownMenuItem<String>(
                  value: category.id,
                  child: Row(
                    children: [
                      Icon(
                        category.icon,
                        size: 20,
                        color: category.color,
                      ),
                      const SizedBox(width: 8),
                      Text(context.l10n.displayCategoryName(
                        category.id,
                        category.name,
                      )),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCategoryId = value;
                });
              },
            ),
            const SizedBox(height: 16),
            // Tag selection
            TagSelector(
              availableTags: provider.tags,
              selectedTagIds: _selectedTagIds,
              onTagsChanged: (tagIds) {
                setState(() {
                  _selectedTagIds = tagIds;
                });
              },
              onCreateTag: (name) async {
                final tag = Tag(
                  name: name,
                  color: TagColors.getRandomColor(),
                );
                await provider.addTag(tag);
                return tag;
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildAdditionalInfoFields() {
    final s = context.l10n;

    return Column(
      children: [
        TextFormField(
          controller: _notesController,
          decoration: InputDecoration(
            labelText: s.notes,
            prefixIcon: const Icon(Icons.note_outlined),
            alignLabelWithHint: true,
          ),
          maxLines: 3,
          textCapitalization: TextCapitalization.sentences,
        ),
      ],
    );
  }

  Future<void> _saveContact() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      _isLoading = true;
    });

    try {
      final isEditing = widget.contact != null;
      final provider = Provider.of<ContactsProvider>(context, listen: false);
      final premiumProvider =
          Provider.of<PremiumProvider>(context, listen: false);
      if (!isEditing &&
          !premiumProvider.canAddContact(provider.allContacts.length)) {
        setState(() {
          _isLoading = false;
        });
        await PremiumScreen.open(
          context,
          message: context.l10nRead.contactLimitReachedMessage,
        );
        return;
      }

      final contact = Contact(
        id: isEditing ? widget.contact!.id : null,
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        phone: _phoneController.text.trim().isEmpty
            ? null
            : _phoneController.text.trim(),
        email: _emailController.text.trim().isEmpty
            ? null
            : _emailController.text.trim(),
        company: _companyController.text.trim().isEmpty
            ? null
            : _companyController.text.trim(),
        jobTitle: _jobTitleController.text.trim().isEmpty
            ? null
            : _jobTitleController.text.trim(),
        address: _addressController.text.trim().isEmpty
            ? null
            : _addressController.text.trim(),
        website: _websiteController.text.trim().isEmpty
            ? null
            : _websiteController.text.trim(),
        notes: _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim(),
        categoryId: _selectedCategoryId,
        tagIds: List<String>.from(_selectedTagIds),
        isFavorite: _isFavorite,
        profileImagePath: null,
        emoji: _selectedEmoji,
        socialLinks: Map<String, String>.from(_socialLinks),
        createdAt: isEditing ? widget.contact!.createdAt : DateTime.now(),
        updatedAt: DateTime.now(),
      );

      if (isEditing) {
        await provider.updateContact(contact);
      } else {
        await provider.addContact(contact);
        await FeedbackService.contactSaved();
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.l10nRead.contactSavedMessage(
                contact.fullName,
                isEditing.toString(),
              ),
            ),
            backgroundColor: Colors.green,
          ),
        );

        if (!isEditing) {
          // Clear form only when adding new contact
          _formKey.currentState!.reset();
          _clearForm();
          await _scrollToTop();
        } else {
          // Go back when editing
          Navigator.of(context).pop();
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.l10nRead.failedToSaveContactAction(
                e.toString(),
                (widget.contact != null).toString(),
              ),
            ),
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

  Future<void> _scrollToTop() async {
    if (!_scrollController.hasClients) return;
    await _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  void _clearForm() {
    _firstNameController.clear();
    _lastNameController.clear();
    _phoneController.clear();
    _emailController.clear();
    _companyController.clear();
    _jobTitleController.clear();
    _addressController.clear();
    _websiteController.clear();
    _notesController.clear();

    setState(() {
      _selectedCategoryId = null;
      _selectedTagIds = [];
      _isFavorite = false;
      _selectedEmoji = null;
      _socialLinks.clear();
    });
  }

  void _showEmojiPicker() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        final emojis = _popularEmojis;
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Choose Emoji',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 300,
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 6,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: emojis.length,
                  itemBuilder: (context, index) {
                    final e = emojis[index];
                    return InkWell(
                      onTap: () {
                        setState(() {
                          _selectedEmoji = e;
                        });
                        Navigator.of(context).pop();
                      },
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Theme.of(context).dividerColor,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          e,
                          style: const TextStyle(fontSize: 24),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 8),
                  if ((_selectedEmoji ?? '').isNotEmpty)
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _selectedEmoji = null;
                        });
                        Navigator.of(context).pop();
                      },
                      child: const Text('Clear'),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  static const List<String> _popularEmojis = [
    '😀',
    '😃',
    '😄',
    '😁',
    '😆',
    '😅',
    '😂',
    '🤣',
    '🥲',
    '😊',
    '😇',
    '🙂',
    '🙃',
    '😉',
    '😌',
    '😍',
    '🥰',
    '😘',
    '😗',
    '😙',
    '😚',
    '😋',
    '😛',
    '😝',
    '😜',
    '🤪',
    '🤨',
    '🧐',
    '🤓',
    '😎',
    '🥸',
    '🤩',
    '🥳',
    '😏',
    '😒',
    '😞',
    '😔',
    '😟',
    '😕',
    '🙁',
    '☹️',
    '😣',
    '😖',
    '😫',
    '😩',
    '🥺',
    '😢',
    '😭',
    '😤',
    '😠',
    '😡',
    '🤬',
    '🤯',
    '😳',
    '🥵',
    '🥶',
    '😱',
    '😨',
    '😰',
    '😥',
    '😓',
    '🤗',
    '🤔',
    '🫡',
    '🤭',
    '🤫',
    '🤥',
    '😶',
    '😐',
    '😑',
    '🫥',
    '😬',
    '🙄',
    '😯',
    '😦',
    '😧',
    '😮',
    '😲',
    '🥱',
    '😴',
    '🤤',
    '😪',
    '😵',
    '🤐',
    '🥴',
    '🤢',
    '🤮',
    '🤧',
    '😷',
    '🤒',
    '🤕',
    '🤑',
    '🤠',
    '😈',
    '👿',
    '👹',
    '👺',
    '💩',
    '👻',
    '💀',
    '☠️',
    '👽',
    '👾',
    '🤖',
    '🎃',
    '😺',
    '😸',
    '😹',
    '😻',
    '😼',
    '😽',
    '🙀',
    '😿',
    '😾',
    '🐶',
    '🐱',
    '🐭',
    '🐹',
    '🐰',
    '🦊',
    '🐻',
    '🐼',
    '🐨',
    '🐯',
    '🦁',
    '🐮',
    '🐷',
    '🐸',
    '🐵',
    '🐔',
    '🐦',
    '🐧',
    '🐢',
    '🐍',
    '🦆',
    '🦅',
    '🦉',
    '🦇',
    '🐺',
    '🦄',
    '🐝',
    '🐛',
    '🦋',
    '🐞',
    '🐜',
    '🦟',
    '🪲',
    '🪳',
    '🕷️',
    '🦂',
    '🪰',
    '🐢',
    '🐙',
    '🦑',
    '🦐',
    '🦞',
    '🦀',
    '🐡',
    '🐠',
    '🐟',
    '🐬',
    '🐳',
    '🐋',
    '🦈',
    '🦖',
    '🦕',
    '💼',
    '💰',
    '💸',
    '💵',
    '💴',
    '💶',
    '💷',
    '🪙',
    '💳',
    '🏦',
    '📈',
    '📉',
    '📊',
    '🧾',
    '📝',
    '📄',
    '📎',
    '🖇️',
    '📌',
    '📍',
    '🧷',
    '📁',
    '📂',
    '🗂️',
    '🗃️',
    '🗄️',
    '🗑️',
    '🔒',
    '🔓',
    '🔑',
    '🗝️',
    '⚙️',
    '🧰',
    '🧲',
    '🔧',
    '🔨',
    '🪓',
    '⚒️',
    '🛠️',
    '🪛',
    '🔩',
    '⚗️',
    '🧪',
    '🧬',
    '🔬',
    '🔭',
    '📡',
    '💡',
    '🔋',
    '🔌',
    '🪫',
    '💻',
    '🖥️',
    '🖨️',
    '⌨️',
    '🖱️',
    '🖲️',
    '📱',
    '📲',
    '☎️',
    '📞'
  ];
}
