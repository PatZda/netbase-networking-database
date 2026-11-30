import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../providers/contacts_provider.dart';
import '../providers/theme_provider.dart';
import '../l10n/app_strings.dart';
import '../models/contact.dart';
import '../widgets/contact_card.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/filter_chips.dart';
import 'contact_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final contactsProvider =
        Provider.of<ContactsProvider>(context, listen: false);
    contactsProvider.setSearchQuery(_searchController.text);
  }

  @override
  Widget build(BuildContext context) {
    final s = context.l10n;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header with title and search
            Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Topbar: only centered logo, slightly shifted up
                  Center(
                    child: Consumer<ThemeProvider>(
                      builder: (context, themeProvider, child) {
                        return Transform.translate(
                          offset: const Offset(0, -2),
                          child: SvgPicture.asset(
                            themeProvider.isDarkMode
                                ? 'assets/vectors/netbase_logo_dark.svg'
                                : 'assets/vectors/netbase_logo_light.svg',
                            height: 18,
                            fit: BoxFit.contain,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Stats row: contacts count on left, heart icon on right
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Consumer<ContactsProvider>(
                        builder: (context, provider, child) {
                          return Text(
                            s.contactsCount(provider.contacts.length),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withValues(alpha: 0.6),
                                ),
                          );
                        },
                      ),
                      Consumer<ContactsProvider>(
                        builder: (context, provider, child) {
                          return IconButton(
                            onPressed: () {
                              provider.toggleShowFavoritesOnly();
                            },
                            icon: Icon(
                              provider.showFavoritesOnly
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: provider.showFavoritesOnly
                                  ? Colors.red
                                  : Theme.of(context).colorScheme.onSurface,
                            ),
                            tooltip: provider.showFavoritesOnly
                                ? s.showAllContacts
                                : s.showFavoritesOnly,
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Search bar
                  SearchBarWidget(
                    controller: _searchController,
                    hintText: s.searchContacts,
                  ),
                  const SizedBox(height: 12),
                  // Filter chips
                  const FilterChips(),
                ],
              ),
            ),
            // Contacts list
            Expanded(
              child: Consumer<ContactsProvider>(
                builder: (context, provider, child) {
                  if (provider.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (provider.error != null) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              size: 64,
                              color: Theme.of(context).colorScheme.error,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              s.errorLoadingContacts,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Flexible(
                              child: SingleChildScrollView(
                                child: Text(
                                  provider.error!,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color:
                                            Theme.of(context).colorScheme.error,
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: provider.loadContacts,
                              child: Text(s.retry),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  if (provider.contacts.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.contacts_outlined,
                            size: 64,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withValues(alpha: 0.4),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            provider.searchQuery.isNotEmpty ||
                                    provider.selectedCategoryId != null ||
                                    provider.selectedTagId != null ||
                                    provider.showFavoritesOnly
                                ? s.noContactsFound
                                : s.noContactsYet,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withValues(alpha: 0.6),
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            provider.searchQuery.isNotEmpty ||
                                    provider.selectedCategoryId != null ||
                                    provider.selectedTagId != null ||
                                    provider.showFavoritesOnly
                                ? s.tryAdjustingFilters
                                : s.addFirstContactToStart,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withValues(alpha: 0.4),
                                ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: provider.loadContacts,
                    child: ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      itemCount: provider.contacts.length,
                      itemBuilder: (context, index) {
                        final contact = provider.contacts[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: ContactCard(
                            contact: contact,
                            onTap: () => _navigateToContactDetail(contact),
                            onFavoriteToggle: () =>
                                provider.toggleFavorite(contact.id),
                            onDelete: () => _deleteContact(contact),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToContactDetail(Contact contact) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ContactDetailScreen(contact: contact),
      ),
    );
  }

  void _deleteContact(Contact contact) {
    final provider = Provider.of<ContactsProvider>(context, listen: false);
    provider.deleteContact(contact.id);
    final colorScheme = Theme.of(context).colorScheme;

    final snackBarController = ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: colorScheme.primary,
        duration: const Duration(seconds: 3),
        content: Text(
          context.l10nRead.contactDeleted(contact.fullName),
          style: TextStyle(color: colorScheme.onPrimary),
        ),
        action: SnackBarAction(
          label: context.l10nRead.undo,
          textColor: colorScheme.onPrimary,
          onPressed: () {
            provider.addContact(contact);
          },
        ),
      ),
    );
    Future.delayed(const Duration(seconds: 3), () {
      snackBarController.close();
    });
  }
}
