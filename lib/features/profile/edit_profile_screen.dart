import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/validators.dart';
import '../../data/models/user_profile.dart';
import '../../shared/widgets/craft_stat_pill.dart';

/// Page to view and edit the signed-in user's profile details.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({
    super.key,
    required this.profile,
    required this.onSaveProfile,
  });

  final UserProfile profile;
  final ValueChanged<UserProfile> onSaveProfile;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;

  static const List<String> _roles = <String>[
    'Collector',
    'Artisan',
    'Designer',
  ];

  late String _selectedRole;
  late String _selectedCraft;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.profile.fullName);
    _emailController = TextEditingController(text: widget.profile.email);
    _phoneController = TextEditingController(text: widget.profile.phone);
    _selectedRole = _roles.contains(widget.profile.role)
        ? widget.profile.role
        : _roles.first;
    _selectedCraft = widget.profile.preferredCraft;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    final updated = UserProfile(
      fullName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      role: _selectedRole,
      preferredCraft: _selectedCraft,
      registeredAt: widget.profile.registeredAt,
    );

    widget.onSaveProfile(updated);
    setState(() => _isEditing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile details updated.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Details'),
        actions: [
          TextButton.icon(
            onPressed: () {
              setState(() => _isEditing = !_isEditing);
            },
            icon: Icon(_isEditing ? Icons.close_rounded : Icons.edit_outlined),
            label: Text(_isEditing ? 'Cancel' : 'Edit'),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: colorScheme.primaryContainer,
                      child: Text(
                        _nameController.text.isNotEmpty
                            ? _nameController.text[0].toUpperCase()
                            : 'W',
                        style: textTheme.titleLarge?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _nameController.text,
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          CraftStatPill(
                            icon: Icons.badge_outlined,
                            label: '$_selectedRole • $_selectedCraft',
                            backgroundColor: colorScheme.secondaryContainer,
                            foregroundColor: colorScheme.secondary,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            TextFormField(
              controller: _nameController,
              enabled: _isEditing,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: AppValidators.validateFullName,
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _emailController,
              enabled: _isEditing,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email Address',
                prefixIcon: Icon(Icons.email_outlined),
              ),
              validator: AppValidators.validateEmail,
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _phoneController,
              enabled: _isEditing,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
              validator: AppValidators.validatePhone,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Member Role',
              style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.sm,
              children: _roles
                  .map(
                    (role) => ChoiceChip(
                      label: Text(role),
                      selected: _selectedRole == role,
                      onSelected: _isEditing
                          ? (_) => setState(() => _selectedRole = role)
                          : null,
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: AppSpacing.md),
            DropdownButtonFormField<String>(
              value: _selectedCraft,
              decoration: const InputDecoration(
                labelText: 'Preferred Craft Tradition',
                prefixIcon: Icon(Icons.grid_4x4_rounded),
              ),
              items: AppConstants.craftCategories
                  .where((c) => c != 'All Crafts')
                  .map(
                    (craft) => DropdownMenuItem<String>(
                      value: craft,
                      child: Text(craft),
                    ),
                  )
                  .toList(),
              onChanged: _isEditing
                  ? (value) {
                      if (value != null) {
                        setState(() => _selectedCraft = value);
                      }
                    }
                  : null,
            ),
            const SizedBox(height: AppSpacing.lg),
            if (_isEditing)
              FilledButton.icon(
                onPressed: _saveChanges,
                icon: const Icon(Icons.save_outlined),
                label: const Text('Save Changes'),
              ),
          ],
        ),
      ),
    );
  }
}
