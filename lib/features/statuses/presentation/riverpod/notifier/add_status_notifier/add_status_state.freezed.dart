// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_status_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddStatusState {

 List<AssetPathEntity> get albums; AssetPathEntity? get selectedAlbum; List<AssetEntity> get assets; List<AssetEntity> get selectedAssets; bool get isMultiSelectMode; bool get isLoadingAlbums; bool get isLoadingAssets; bool get hasMore; int get currentPage; String? get error;
/// Create a copy of AddStatusState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddStatusStateCopyWith<AddStatusState> get copyWith => _$AddStatusStateCopyWithImpl<AddStatusState>(this as AddStatusState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddStatusState&&const DeepCollectionEquality().equals(other.albums, albums)&&(identical(other.selectedAlbum, selectedAlbum) || other.selectedAlbum == selectedAlbum)&&const DeepCollectionEquality().equals(other.assets, assets)&&const DeepCollectionEquality().equals(other.selectedAssets, selectedAssets)&&(identical(other.isMultiSelectMode, isMultiSelectMode) || other.isMultiSelectMode == isMultiSelectMode)&&(identical(other.isLoadingAlbums, isLoadingAlbums) || other.isLoadingAlbums == isLoadingAlbums)&&(identical(other.isLoadingAssets, isLoadingAssets) || other.isLoadingAssets == isLoadingAssets)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(albums),selectedAlbum,const DeepCollectionEquality().hash(assets),const DeepCollectionEquality().hash(selectedAssets),isMultiSelectMode,isLoadingAlbums,isLoadingAssets,hasMore,currentPage,error);

@override
String toString() {
  return 'AddStatusState(albums: $albums, selectedAlbum: $selectedAlbum, assets: $assets, selectedAssets: $selectedAssets, isMultiSelectMode: $isMultiSelectMode, isLoadingAlbums: $isLoadingAlbums, isLoadingAssets: $isLoadingAssets, hasMore: $hasMore, currentPage: $currentPage, error: $error)';
}


}

/// @nodoc
abstract mixin class $AddStatusStateCopyWith<$Res>  {
  factory $AddStatusStateCopyWith(AddStatusState value, $Res Function(AddStatusState) _then) = _$AddStatusStateCopyWithImpl;
@useResult
$Res call({
 List<AssetPathEntity> albums, AssetPathEntity? selectedAlbum, List<AssetEntity> assets, List<AssetEntity> selectedAssets, bool isMultiSelectMode, bool isLoadingAlbums, bool isLoadingAssets, bool hasMore, int currentPage, String? error
});




}
/// @nodoc
class _$AddStatusStateCopyWithImpl<$Res>
    implements $AddStatusStateCopyWith<$Res> {
  _$AddStatusStateCopyWithImpl(this._self, this._then);

  final AddStatusState _self;
  final $Res Function(AddStatusState) _then;

/// Create a copy of AddStatusState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? albums = null,Object? selectedAlbum = freezed,Object? assets = null,Object? selectedAssets = null,Object? isMultiSelectMode = null,Object? isLoadingAlbums = null,Object? isLoadingAssets = null,Object? hasMore = null,Object? currentPage = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
albums: null == albums ? _self.albums : albums // ignore: cast_nullable_to_non_nullable
as List<AssetPathEntity>,selectedAlbum: freezed == selectedAlbum ? _self.selectedAlbum : selectedAlbum // ignore: cast_nullable_to_non_nullable
as AssetPathEntity?,assets: null == assets ? _self.assets : assets // ignore: cast_nullable_to_non_nullable
as List<AssetEntity>,selectedAssets: null == selectedAssets ? _self.selectedAssets : selectedAssets // ignore: cast_nullable_to_non_nullable
as List<AssetEntity>,isMultiSelectMode: null == isMultiSelectMode ? _self.isMultiSelectMode : isMultiSelectMode // ignore: cast_nullable_to_non_nullable
as bool,isLoadingAlbums: null == isLoadingAlbums ? _self.isLoadingAlbums : isLoadingAlbums // ignore: cast_nullable_to_non_nullable
as bool,isLoadingAssets: null == isLoadingAssets ? _self.isLoadingAssets : isLoadingAssets // ignore: cast_nullable_to_non_nullable
as bool,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AddStatusState].
extension AddStatusStatePatterns on AddStatusState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddStatusState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddStatusState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddStatusState value)  $default,){
final _that = this;
switch (_that) {
case _AddStatusState():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddStatusState value)?  $default,){
final _that = this;
switch (_that) {
case _AddStatusState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AssetPathEntity> albums,  AssetPathEntity? selectedAlbum,  List<AssetEntity> assets,  List<AssetEntity> selectedAssets,  bool isMultiSelectMode,  bool isLoadingAlbums,  bool isLoadingAssets,  bool hasMore,  int currentPage,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddStatusState() when $default != null:
return $default(_that.albums,_that.selectedAlbum,_that.assets,_that.selectedAssets,_that.isMultiSelectMode,_that.isLoadingAlbums,_that.isLoadingAssets,_that.hasMore,_that.currentPage,_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AssetPathEntity> albums,  AssetPathEntity? selectedAlbum,  List<AssetEntity> assets,  List<AssetEntity> selectedAssets,  bool isMultiSelectMode,  bool isLoadingAlbums,  bool isLoadingAssets,  bool hasMore,  int currentPage,  String? error)  $default,) {final _that = this;
switch (_that) {
case _AddStatusState():
return $default(_that.albums,_that.selectedAlbum,_that.assets,_that.selectedAssets,_that.isMultiSelectMode,_that.isLoadingAlbums,_that.isLoadingAssets,_that.hasMore,_that.currentPage,_that.error);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AssetPathEntity> albums,  AssetPathEntity? selectedAlbum,  List<AssetEntity> assets,  List<AssetEntity> selectedAssets,  bool isMultiSelectMode,  bool isLoadingAlbums,  bool isLoadingAssets,  bool hasMore,  int currentPage,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _AddStatusState() when $default != null:
return $default(_that.albums,_that.selectedAlbum,_that.assets,_that.selectedAssets,_that.isMultiSelectMode,_that.isLoadingAlbums,_that.isLoadingAssets,_that.hasMore,_that.currentPage,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _AddStatusState extends AddStatusState {
  const _AddStatusState({final  List<AssetPathEntity> albums = const [], this.selectedAlbum, final  List<AssetEntity> assets = const [], final  List<AssetEntity> selectedAssets = const [], this.isMultiSelectMode = false, this.isLoadingAlbums = false, this.isLoadingAssets = false, this.hasMore = true, this.currentPage = 0, this.error}): _albums = albums,_assets = assets,_selectedAssets = selectedAssets,super._();
  

 final  List<AssetPathEntity> _albums;
@override@JsonKey() List<AssetPathEntity> get albums {
  if (_albums is EqualUnmodifiableListView) return _albums;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_albums);
}

@override final  AssetPathEntity? selectedAlbum;
 final  List<AssetEntity> _assets;
@override@JsonKey() List<AssetEntity> get assets {
  if (_assets is EqualUnmodifiableListView) return _assets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_assets);
}

 final  List<AssetEntity> _selectedAssets;
@override@JsonKey() List<AssetEntity> get selectedAssets {
  if (_selectedAssets is EqualUnmodifiableListView) return _selectedAssets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedAssets);
}

@override@JsonKey() final  bool isMultiSelectMode;
@override@JsonKey() final  bool isLoadingAlbums;
@override@JsonKey() final  bool isLoadingAssets;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  int currentPage;
@override final  String? error;

/// Create a copy of AddStatusState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddStatusStateCopyWith<_AddStatusState> get copyWith => __$AddStatusStateCopyWithImpl<_AddStatusState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddStatusState&&const DeepCollectionEquality().equals(other._albums, _albums)&&(identical(other.selectedAlbum, selectedAlbum) || other.selectedAlbum == selectedAlbum)&&const DeepCollectionEquality().equals(other._assets, _assets)&&const DeepCollectionEquality().equals(other._selectedAssets, _selectedAssets)&&(identical(other.isMultiSelectMode, isMultiSelectMode) || other.isMultiSelectMode == isMultiSelectMode)&&(identical(other.isLoadingAlbums, isLoadingAlbums) || other.isLoadingAlbums == isLoadingAlbums)&&(identical(other.isLoadingAssets, isLoadingAssets) || other.isLoadingAssets == isLoadingAssets)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_albums),selectedAlbum,const DeepCollectionEquality().hash(_assets),const DeepCollectionEquality().hash(_selectedAssets),isMultiSelectMode,isLoadingAlbums,isLoadingAssets,hasMore,currentPage,error);

@override
String toString() {
  return 'AddStatusState(albums: $albums, selectedAlbum: $selectedAlbum, assets: $assets, selectedAssets: $selectedAssets, isMultiSelectMode: $isMultiSelectMode, isLoadingAlbums: $isLoadingAlbums, isLoadingAssets: $isLoadingAssets, hasMore: $hasMore, currentPage: $currentPage, error: $error)';
}


}

/// @nodoc
abstract mixin class _$AddStatusStateCopyWith<$Res> implements $AddStatusStateCopyWith<$Res> {
  factory _$AddStatusStateCopyWith(_AddStatusState value, $Res Function(_AddStatusState) _then) = __$AddStatusStateCopyWithImpl;
@override @useResult
$Res call({
 List<AssetPathEntity> albums, AssetPathEntity? selectedAlbum, List<AssetEntity> assets, List<AssetEntity> selectedAssets, bool isMultiSelectMode, bool isLoadingAlbums, bool isLoadingAssets, bool hasMore, int currentPage, String? error
});




}
/// @nodoc
class __$AddStatusStateCopyWithImpl<$Res>
    implements _$AddStatusStateCopyWith<$Res> {
  __$AddStatusStateCopyWithImpl(this._self, this._then);

  final _AddStatusState _self;
  final $Res Function(_AddStatusState) _then;

/// Create a copy of AddStatusState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? albums = null,Object? selectedAlbum = freezed,Object? assets = null,Object? selectedAssets = null,Object? isMultiSelectMode = null,Object? isLoadingAlbums = null,Object? isLoadingAssets = null,Object? hasMore = null,Object? currentPage = null,Object? error = freezed,}) {
  return _then(_AddStatusState(
albums: null == albums ? _self._albums : albums // ignore: cast_nullable_to_non_nullable
as List<AssetPathEntity>,selectedAlbum: freezed == selectedAlbum ? _self.selectedAlbum : selectedAlbum // ignore: cast_nullable_to_non_nullable
as AssetPathEntity?,assets: null == assets ? _self._assets : assets // ignore: cast_nullable_to_non_nullable
as List<AssetEntity>,selectedAssets: null == selectedAssets ? _self._selectedAssets : selectedAssets // ignore: cast_nullable_to_non_nullable
as List<AssetEntity>,isMultiSelectMode: null == isMultiSelectMode ? _self.isMultiSelectMode : isMultiSelectMode // ignore: cast_nullable_to_non_nullable
as bool,isLoadingAlbums: null == isLoadingAlbums ? _self.isLoadingAlbums : isLoadingAlbums // ignore: cast_nullable_to_non_nullable
as bool,isLoadingAssets: null == isLoadingAssets ? _self.isLoadingAssets : isLoadingAssets // ignore: cast_nullable_to_non_nullable
as bool,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
