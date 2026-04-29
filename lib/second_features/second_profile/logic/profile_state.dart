
import '../data/supplier_profile_model.dart';

abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileSuccess extends ProfileState {
  final SupplierProfileModel  model;

  ProfileSuccess(this.model);
}

class ProfileError extends ProfileState {
  final String error;

  ProfileError(this.error);
}