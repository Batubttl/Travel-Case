import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../login/cubit/login_cubit.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../l10n/app_localizations.dart';
import '../../shared/widgets/language_selector.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Custom App Bar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 50, 16, 16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    AppLocalizations.of(context)?.profile ?? 'Profile',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const LanguageSelector(),
              ],
            ),
          ),

          // Content
          Expanded(
            child: BlocBuilder<LoginCubit, LoginState>(
              builder: (context, state) {
                final user = context.read<LoginCubit>().getCurrentUser();

                if (user == null) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(AppConstants.defaultPadding),
                  child: Column(
                    children: [
                      // Profile Header
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Profile Picture
                            CircleAvatar(
                              radius: 50,
                              backgroundImage: user.photoURL != null
                                  ? NetworkImage(user.photoURL!)
                                  : null,
                              child: user.photoURL == null
                                  ? Icon(
                                      Icons.person,
                                      size: 50,
                                      color: AppColors.textSecondary,
                                    )
                                  : null,
                            ),
                            const SizedBox(height: 16),

                            // User Name
                            Text(
                              user.displayName ??
                                  (AppLocalizations.of(context)?.user ??
                                      'User'),
                              style: Theme.of(context).textTheme.headlineSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textPrimary,
                                  ),
                            ),
                            const SizedBox(height: 8),

                            // User Email
                            Text(
                              user.email ?? '',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // User Details
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            _buildDetailItem(
                              icon: Icons.person_outline,
                              title:
                                  AppLocalizations.of(context)?.fullName ??
                                  'Full Name',
                              value:
                                  user.displayName ??
                                  (AppLocalizations.of(context)?.notSpecified ??
                                      'Not specified'),
                            ),
                            _buildDivider(),
                            _buildDetailItem(
                              icon: Icons.email_outlined,
                              title:
                                  AppLocalizations.of(context)?.email ??
                                  'Email',
                              value:
                                  user.email ??
                                  (AppLocalizations.of(context)?.notSpecified ??
                                      'Not specified'),
                            ),
                            _buildDivider(),
                            _buildDetailItem(
                              icon: Icons.calendar_today_outlined,
                              title:
                                  AppLocalizations.of(
                                    context,
                                  )?.accountCreationDate ??
                                  'Account Creation Date',
                              value: _formatDate(
                                user.metadata.creationTime,
                                context,
                              ),
                            ),
                            _buildDivider(),
                            _buildDetailItem(
                              icon: Icons.access_time_outlined,
                              title:
                                  AppLocalizations.of(
                                    context,
                                  )?.lastSignInDate ??
                                  'Last Sign In Date',
                              value: _formatDate(
                                user.metadata.lastSignInTime,
                                context,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Menu Items
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            _buildMenuItem(
                              icon: Icons.favorite,
                              title:
                                  AppLocalizations.of(context)?.myFavorites ??
                                  'My Favorites',
                              subtitle:
                                  AppLocalizations.of(context)?.savedTravels ??
                                  'Saved travels',
                              onTap: () {
                                // TODO: Navigate to favorites
                              },
                            ),
                            _buildDivider(),
                            _buildMenuItem(
                              icon: Icons.history,
                              title:
                                  AppLocalizations.of(context)?.myBookings ??
                                  'My Bookings',
                              subtitle:
                                  AppLocalizations.of(
                                    context,
                                  )?.previousTravels ??
                                  'Previous travels',
                              onTap: () {
                                // TODO: Navigate to history
                              },
                            ),
                            _buildDivider(),
                            _buildMenuItem(
                              icon: Icons.settings,
                              title:
                                  AppLocalizations.of(context)?.settings ??
                                  'Settings',
                              subtitle:
                                  AppLocalizations.of(context)?.appSettings ??
                                  'App Settings',
                              onTap: () {
                                // TODO: Navigate to settings
                              },
                            ),
                            _buildDivider(),
                            _buildMenuItem(
                              icon: Icons.help,
                              title:
                                  AppLocalizations.of(context)?.help ?? 'Help',
                              subtitle:
                                  AppLocalizations.of(context)?.supportAndFAQ ??
                                  'Support & FAQ',
                              onTap: () {
                                // TODO: Navigate to help
                              },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Logout Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<LoginCubit>().signOut();
                            Navigator.pushReplacementNamed(
                              context,
                              AppConstants.loginRoute,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.error,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            AppLocalizations.of(context)?.logout ?? 'Logout',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(color: AppColors.textSecondary),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: AppColors.textSecondary,
        size: 16,
      ),
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return const Divider(color: AppColors.divider, height: 1, indent: 56);
  }

  String _formatDate(DateTime? date, BuildContext context) {
    if (date == null)
      return AppLocalizations.of(context)?.notSpecified ?? 'Not specified';

    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return AppLocalizations.of(context)?.today ?? 'Today';
    } else if (difference.inDays == 1) {
      return AppLocalizations.of(context)?.yesterday ?? 'Yesterday';
    } else if (difference.inDays < 7) {
      final days = difference.inDays;
      return '$days days ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks hafta önce';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '$months ay önce';
    } else {
      final years = (difference.inDays / 365).floor();
      return '$years yıl önce';
    }
  }
}
