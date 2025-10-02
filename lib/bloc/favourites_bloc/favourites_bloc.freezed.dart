// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favourites_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FavouritesEvent {

 String get sortingBy;
/// Create a copy of FavouritesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavouritesEventCopyWith<FavouritesEvent> get copyWith => _$FavouritesEventCopyWithImpl<FavouritesEvent>(this as FavouritesEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavouritesEvent&&(identical(other.sortingBy, sortingBy) || other.sortingBy == sortingBy));
}


@override
int get hashCode => Object.hash(runtimeType,sortingBy);

@override
String toString() {
  return 'FavouritesEvent(sortingBy: $sortingBy)';
}


}

/// @nodoc
abstract mixin class $FavouritesEventCopyWith<$Res>  {
  factory $FavouritesEventCopyWith(FavouritesEvent value, $Res Function(FavouritesEvent) _then) = _$FavouritesEventCopyWithImpl;
@useResult
$Res call({
 String sortingBy
});




}
/// @nodoc
class _$FavouritesEventCopyWithImpl<$Res>
    implements $FavouritesEventCopyWith<$Res> {
  _$FavouritesEventCopyWithImpl(this._self, this._then);

  final FavouritesEvent _self;
  final $Res Function(FavouritesEvent) _then;

/// Create a copy of FavouritesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sortingBy = null,}) {
  return _then(_self.copyWith(
sortingBy: null == sortingBy ? _self.sortingBy : sortingBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FavouritesEvent].
extension FavouritesEventPatterns on FavouritesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ToFavouritesPage value)?  toFavouritesPage,TResult Function( _AddFavourite value)?  addFavourite,TResult Function( _RemoveFavourite value)?  removeFavourite,TResult Function( _ChangeSorting value)?  changeSorting,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ToFavouritesPage() when toFavouritesPage != null:
return toFavouritesPage(_that);case _AddFavourite() when addFavourite != null:
return addFavourite(_that);case _RemoveFavourite() when removeFavourite != null:
return removeFavourite(_that);case _ChangeSorting() when changeSorting != null:
return changeSorting(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ToFavouritesPage value)  toFavouritesPage,required TResult Function( _AddFavourite value)  addFavourite,required TResult Function( _RemoveFavourite value)  removeFavourite,required TResult Function( _ChangeSorting value)  changeSorting,}){
final _that = this;
switch (_that) {
case _ToFavouritesPage():
return toFavouritesPage(_that);case _AddFavourite():
return addFavourite(_that);case _RemoveFavourite():
return removeFavourite(_that);case _ChangeSorting():
return changeSorting(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ToFavouritesPage value)?  toFavouritesPage,TResult? Function( _AddFavourite value)?  addFavourite,TResult? Function( _RemoveFavourite value)?  removeFavourite,TResult? Function( _ChangeSorting value)?  changeSorting,}){
final _that = this;
switch (_that) {
case _ToFavouritesPage() when toFavouritesPage != null:
return toFavouritesPage(_that);case _AddFavourite() when addFavourite != null:
return addFavourite(_that);case _RemoveFavourite() when removeFavourite != null:
return removeFavourite(_that);case _ChangeSorting() when changeSorting != null:
return changeSorting(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String sortingBy)?  toFavouritesPage,TResult Function( Character character,  String sortingBy)?  addFavourite,TResult Function( Character character,  String sortingBy)?  removeFavourite,TResult Function( String sortingBy)?  changeSorting,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ToFavouritesPage() when toFavouritesPage != null:
return toFavouritesPage(_that.sortingBy);case _AddFavourite() when addFavourite != null:
return addFavourite(_that.character,_that.sortingBy);case _RemoveFavourite() when removeFavourite != null:
return removeFavourite(_that.character,_that.sortingBy);case _ChangeSorting() when changeSorting != null:
return changeSorting(_that.sortingBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String sortingBy)  toFavouritesPage,required TResult Function( Character character,  String sortingBy)  addFavourite,required TResult Function( Character character,  String sortingBy)  removeFavourite,required TResult Function( String sortingBy)  changeSorting,}) {final _that = this;
switch (_that) {
case _ToFavouritesPage():
return toFavouritesPage(_that.sortingBy);case _AddFavourite():
return addFavourite(_that.character,_that.sortingBy);case _RemoveFavourite():
return removeFavourite(_that.character,_that.sortingBy);case _ChangeSorting():
return changeSorting(_that.sortingBy);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String sortingBy)?  toFavouritesPage,TResult? Function( Character character,  String sortingBy)?  addFavourite,TResult? Function( Character character,  String sortingBy)?  removeFavourite,TResult? Function( String sortingBy)?  changeSorting,}) {final _that = this;
switch (_that) {
case _ToFavouritesPage() when toFavouritesPage != null:
return toFavouritesPage(_that.sortingBy);case _AddFavourite() when addFavourite != null:
return addFavourite(_that.character,_that.sortingBy);case _RemoveFavourite() when removeFavourite != null:
return removeFavourite(_that.character,_that.sortingBy);case _ChangeSorting() when changeSorting != null:
return changeSorting(_that.sortingBy);case _:
  return null;

}
}

}

/// @nodoc


class _ToFavouritesPage extends FavouritesEvent {
   _ToFavouritesPage({required this.sortingBy}): super._();
  

@override final  String sortingBy;

/// Create a copy of FavouritesEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToFavouritesPageCopyWith<_ToFavouritesPage> get copyWith => __$ToFavouritesPageCopyWithImpl<_ToFavouritesPage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToFavouritesPage&&(identical(other.sortingBy, sortingBy) || other.sortingBy == sortingBy));
}


@override
int get hashCode => Object.hash(runtimeType,sortingBy);

@override
String toString() {
  return 'FavouritesEvent.toFavouritesPage(sortingBy: $sortingBy)';
}


}

/// @nodoc
abstract mixin class _$ToFavouritesPageCopyWith<$Res> implements $FavouritesEventCopyWith<$Res> {
  factory _$ToFavouritesPageCopyWith(_ToFavouritesPage value, $Res Function(_ToFavouritesPage) _then) = __$ToFavouritesPageCopyWithImpl;
@override @useResult
$Res call({
 String sortingBy
});




}
/// @nodoc
class __$ToFavouritesPageCopyWithImpl<$Res>
    implements _$ToFavouritesPageCopyWith<$Res> {
  __$ToFavouritesPageCopyWithImpl(this._self, this._then);

  final _ToFavouritesPage _self;
  final $Res Function(_ToFavouritesPage) _then;

/// Create a copy of FavouritesEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sortingBy = null,}) {
  return _then(_ToFavouritesPage(
sortingBy: null == sortingBy ? _self.sortingBy : sortingBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AddFavourite extends FavouritesEvent {
   _AddFavourite({required this.character, required this.sortingBy}): super._();
  

 final  Character character;
@override final  String sortingBy;

/// Create a copy of FavouritesEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddFavouriteCopyWith<_AddFavourite> get copyWith => __$AddFavouriteCopyWithImpl<_AddFavourite>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddFavourite&&(identical(other.character, character) || other.character == character)&&(identical(other.sortingBy, sortingBy) || other.sortingBy == sortingBy));
}


@override
int get hashCode => Object.hash(runtimeType,character,sortingBy);

@override
String toString() {
  return 'FavouritesEvent.addFavourite(character: $character, sortingBy: $sortingBy)';
}


}

/// @nodoc
abstract mixin class _$AddFavouriteCopyWith<$Res> implements $FavouritesEventCopyWith<$Res> {
  factory _$AddFavouriteCopyWith(_AddFavourite value, $Res Function(_AddFavourite) _then) = __$AddFavouriteCopyWithImpl;
@override @useResult
$Res call({
 Character character, String sortingBy
});




}
/// @nodoc
class __$AddFavouriteCopyWithImpl<$Res>
    implements _$AddFavouriteCopyWith<$Res> {
  __$AddFavouriteCopyWithImpl(this._self, this._then);

  final _AddFavourite _self;
  final $Res Function(_AddFavourite) _then;

/// Create a copy of FavouritesEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? character = null,Object? sortingBy = null,}) {
  return _then(_AddFavourite(
character: null == character ? _self.character : character // ignore: cast_nullable_to_non_nullable
as Character,sortingBy: null == sortingBy ? _self.sortingBy : sortingBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RemoveFavourite extends FavouritesEvent {
   _RemoveFavourite({required this.character, required this.sortingBy}): super._();
  

 final  Character character;
@override final  String sortingBy;

/// Create a copy of FavouritesEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoveFavouriteCopyWith<_RemoveFavourite> get copyWith => __$RemoveFavouriteCopyWithImpl<_RemoveFavourite>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveFavourite&&(identical(other.character, character) || other.character == character)&&(identical(other.sortingBy, sortingBy) || other.sortingBy == sortingBy));
}


@override
int get hashCode => Object.hash(runtimeType,character,sortingBy);

@override
String toString() {
  return 'FavouritesEvent.removeFavourite(character: $character, sortingBy: $sortingBy)';
}


}

/// @nodoc
abstract mixin class _$RemoveFavouriteCopyWith<$Res> implements $FavouritesEventCopyWith<$Res> {
  factory _$RemoveFavouriteCopyWith(_RemoveFavourite value, $Res Function(_RemoveFavourite) _then) = __$RemoveFavouriteCopyWithImpl;
@override @useResult
$Res call({
 Character character, String sortingBy
});




}
/// @nodoc
class __$RemoveFavouriteCopyWithImpl<$Res>
    implements _$RemoveFavouriteCopyWith<$Res> {
  __$RemoveFavouriteCopyWithImpl(this._self, this._then);

  final _RemoveFavourite _self;
  final $Res Function(_RemoveFavourite) _then;

/// Create a copy of FavouritesEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? character = null,Object? sortingBy = null,}) {
  return _then(_RemoveFavourite(
character: null == character ? _self.character : character // ignore: cast_nullable_to_non_nullable
as Character,sortingBy: null == sortingBy ? _self.sortingBy : sortingBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ChangeSorting extends FavouritesEvent {
   _ChangeSorting({required this.sortingBy}): super._();
  

@override final  String sortingBy;

/// Create a copy of FavouritesEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeSortingCopyWith<_ChangeSorting> get copyWith => __$ChangeSortingCopyWithImpl<_ChangeSorting>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeSorting&&(identical(other.sortingBy, sortingBy) || other.sortingBy == sortingBy));
}


@override
int get hashCode => Object.hash(runtimeType,sortingBy);

@override
String toString() {
  return 'FavouritesEvent.changeSorting(sortingBy: $sortingBy)';
}


}

/// @nodoc
abstract mixin class _$ChangeSortingCopyWith<$Res> implements $FavouritesEventCopyWith<$Res> {
  factory _$ChangeSortingCopyWith(_ChangeSorting value, $Res Function(_ChangeSorting) _then) = __$ChangeSortingCopyWithImpl;
@override @useResult
$Res call({
 String sortingBy
});




}
/// @nodoc
class __$ChangeSortingCopyWithImpl<$Res>
    implements _$ChangeSortingCopyWith<$Res> {
  __$ChangeSortingCopyWithImpl(this._self, this._then);

  final _ChangeSorting _self;
  final $Res Function(_ChangeSorting) _then;

/// Create a copy of FavouritesEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sortingBy = null,}) {
  return _then(_ChangeSorting(
sortingBy: null == sortingBy ? _self.sortingBy : sortingBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$FavouritesState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavouritesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FavouritesState()';
}


}

/// @nodoc
class $FavouritesStateCopyWith<$Res>  {
$FavouritesStateCopyWith(FavouritesState _, $Res Function(FavouritesState) __);
}


/// Adds pattern-matching-related methods to [FavouritesState].
extension FavouritesStatePatterns on FavouritesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadingFavouritesPage value)?  loadingFavouritesPage,TResult Function( _FavouritesPage value)?  favouritesPage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadingFavouritesPage() when loadingFavouritesPage != null:
return loadingFavouritesPage(_that);case _FavouritesPage() when favouritesPage != null:
return favouritesPage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadingFavouritesPage value)  loadingFavouritesPage,required TResult Function( _FavouritesPage value)  favouritesPage,}){
final _that = this;
switch (_that) {
case _LoadingFavouritesPage():
return loadingFavouritesPage(_that);case _FavouritesPage():
return favouritesPage(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadingFavouritesPage value)?  loadingFavouritesPage,TResult? Function( _FavouritesPage value)?  favouritesPage,}){
final _that = this;
switch (_that) {
case _LoadingFavouritesPage() when loadingFavouritesPage != null:
return loadingFavouritesPage(_that);case _FavouritesPage() when favouritesPage != null:
return favouritesPage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadingFavouritesPage,TResult Function( List<Character> favourites,  String sortingBy)?  favouritesPage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadingFavouritesPage() when loadingFavouritesPage != null:
return loadingFavouritesPage();case _FavouritesPage() when favouritesPage != null:
return favouritesPage(_that.favourites,_that.sortingBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadingFavouritesPage,required TResult Function( List<Character> favourites,  String sortingBy)  favouritesPage,}) {final _that = this;
switch (_that) {
case _LoadingFavouritesPage():
return loadingFavouritesPage();case _FavouritesPage():
return favouritesPage(_that.favourites,_that.sortingBy);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadingFavouritesPage,TResult? Function( List<Character> favourites,  String sortingBy)?  favouritesPage,}) {final _that = this;
switch (_that) {
case _LoadingFavouritesPage() when loadingFavouritesPage != null:
return loadingFavouritesPage();case _FavouritesPage() when favouritesPage != null:
return favouritesPage(_that.favourites,_that.sortingBy);case _:
  return null;

}
}

}

/// @nodoc


class _LoadingFavouritesPage implements FavouritesState {
  const _LoadingFavouritesPage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadingFavouritesPage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FavouritesState.loadingFavouritesPage()';
}


}




/// @nodoc


class _FavouritesPage implements FavouritesState {
  const _FavouritesPage({required final  List<Character> favourites, required this.sortingBy}): _favourites = favourites;
  

 final  List<Character> _favourites;
 List<Character> get favourites {
  if (_favourites is EqualUnmodifiableListView) return _favourites;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_favourites);
}

 final  String sortingBy;

/// Create a copy of FavouritesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavouritesPageCopyWith<_FavouritesPage> get copyWith => __$FavouritesPageCopyWithImpl<_FavouritesPage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavouritesPage&&const DeepCollectionEquality().equals(other._favourites, _favourites)&&(identical(other.sortingBy, sortingBy) || other.sortingBy == sortingBy));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_favourites),sortingBy);

@override
String toString() {
  return 'FavouritesState.favouritesPage(favourites: $favourites, sortingBy: $sortingBy)';
}


}

/// @nodoc
abstract mixin class _$FavouritesPageCopyWith<$Res> implements $FavouritesStateCopyWith<$Res> {
  factory _$FavouritesPageCopyWith(_FavouritesPage value, $Res Function(_FavouritesPage) _then) = __$FavouritesPageCopyWithImpl;
@useResult
$Res call({
 List<Character> favourites, String sortingBy
});




}
/// @nodoc
class __$FavouritesPageCopyWithImpl<$Res>
    implements _$FavouritesPageCopyWith<$Res> {
  __$FavouritesPageCopyWithImpl(this._self, this._then);

  final _FavouritesPage _self;
  final $Res Function(_FavouritesPage) _then;

/// Create a copy of FavouritesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? favourites = null,Object? sortingBy = null,}) {
  return _then(_FavouritesPage(
favourites: null == favourites ? _self._favourites : favourites // ignore: cast_nullable_to_non_nullable
as List<Character>,sortingBy: null == sortingBy ? _self.sortingBy : sortingBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
