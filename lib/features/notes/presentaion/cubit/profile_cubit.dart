import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:notes_app/features/notes/data/datasource/profile_remote_datasource.dart';

// States
abstract class ProfileState {}
class ProfileInitial extends ProfileState {}
class ProfileLoading extends ProfileState {}
class ProfileLoaded extends ProfileState {
  final String? avatarUrl;
  ProfileLoaded(this.avatarUrl);
}
class ProfileError extends ProfileState {
  final String message;
  ProfileError(this.message);
}

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRemoteDataSource _dataSource;
  final ImagePicker _picker = ImagePicker();

  ProfileCubit(this._dataSource) : super(ProfileInitial());

  Future<void> loadAvatar() async {
    emit(ProfileLoading());
    try {
      final url = await _dataSource.getAvatarUrl();
      emit(ProfileLoaded(url));
    } catch (_) {
      emit(ProfileLoaded(null));
    }
  }

  Future<void> pickAndUploadAvatar() async {
    try {
      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 85,
      );
      if (picked == null) return;

      emit(ProfileLoading());
      final url = await _dataSource.uploadAvatar(File(picked.path));
      // cache-bust
      emit(ProfileLoaded(
          '$url?t=${DateTime.now().millisecondsSinceEpoch}'));
    } catch (e) {
      emit(ProfileError('Failed to upload image. Try again.'));
    }
  }
}