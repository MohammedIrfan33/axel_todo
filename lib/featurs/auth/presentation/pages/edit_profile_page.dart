import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/user_entity.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class EditProfilePage extends StatefulWidget {
  final String username;
  const EditProfilePage({super.key, required this.username});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _usernameController = TextEditingController();
  File? _profileImage;
  late User _currentUser;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    // Fetch user data
    context.read<AuthBloc>().add(GetUserEvent(widget.username));
  }

  void _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
        _hasChanges = true;
      });
    }
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _currentUser.dateOfBirth ?? DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _currentUser = _currentUser.copyWith(dateOfBirth: picked);
        _hasChanges = true;
      });
    }
  }

  void _updateProfile() {
    _currentUser = _currentUser.copyWith(
      username: _usernameController.text.trim(),
      profileImagePath: _profileImage?.path,
    );
    context.read<AuthBloc>().add(UpdateUserEvent(_currentUser));
  }

  double _calculateCompletion(User user) {
    double total = 3;
    double filled = 0;
    if (user.username.isNotEmpty) filled++;
    if (user.profileImagePath != null && user.profileImagePath!.isNotEmpty) filled++;
    if (user.dateOfBirth != null) filled++;
    return (filled / total) * 100;
  }

  Future<bool> _onWillPop() async {
    if (_hasChanges) {
      final shouldLeave = await showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Unsaved changes'),
          content: const Text('You have unsaved changes. Do you want to leave?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Leave'),
            ),
          ],
        ),
      );
      return shouldLeave ?? false;
    }
    return true;
  }

  void _logout() {
    context.read<AuthBloc>().add(LogoutEvent());
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Edit Profile'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: _logout,
              tooltip: 'Logout',
            ),
          ],
        ),
        body: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is UserUpdated) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profile updated successfully')),
              );
              _hasChanges = false;
            } else if (state is AuthFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            } else if (state is LoggedOut) {

              context.go('/login');

           }
          },
          builder: (context, state) {
            if (state is AuthLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is UserLoaded || state is UserUpdated) {
              _currentUser = (state is UserLoaded) ? state.user : (state as UserUpdated).user;
              _usernameController.text = _currentUser.username;

              return Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: _pickImage,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: _profileImage != null
                            ? FileImage(_profileImage!)
                            : (_currentUser.profileImagePath != null
                                ? FileImage(File(_currentUser.profileImagePath!))
                                : null) as ImageProvider?,
                        child: _profileImage == null && _currentUser.profileImagePath == null
                            ? const Icon(Icons.person, size: 50)
                            : null,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _usernameController,
                      decoration: const InputDecoration(labelText: 'Username'),
                      onChanged: (_) => _hasChanges = true,
                    ),
                    const SizedBox(height: 16),
                    ListTile(
                      title: Text(
                        _currentUser.dateOfBirth != null
                            ? DateFormat('yyyy-MM-dd').format(_currentUser.dateOfBirth!)
                            : 'Select Date of Birth',
                      ),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: _pickDate,
                    ),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: _calculateCompletion(_currentUser) / 100,
                      minHeight: 8,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Profile completeness: ${_calculateCompletion(_currentUser).toStringAsFixed(0)}%',
                    ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: _updateProfile,
                      child: const Text('Save Changes'),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
