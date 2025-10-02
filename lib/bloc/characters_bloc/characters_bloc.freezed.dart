// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'characters_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CharactersEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharactersEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CharactersEvent()';
}


}

/// @nodoc
class $CharactersEventCopyWith<$Res>  {
$CharactersEventCopyWith(CharactersEvent _, $Res Function(CharactersEvent) __);
}


/// Adds pattern-matching-related methods to [CharactersEvent].
extension CharactersEventPatterns on CharactersEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadingCharactersPage value)?  loadingCharactersPage,TResult Function( _ToCharactersPage value)?  toCharactersPage,TResult Function( _LoadNextCharacters value)?  loadNextCharacters,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadingCharactersPage() when loadingCharactersPage != null:
return loadingCharactersPage(_that);case _ToCharactersPage() when toCharactersPage != null:
return toCharactersPage(_that);case _LoadNextCharacters() when loadNextCharacters != null:
return loadNextCharacters(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadingCharactersPage value)  loadingCharactersPage,required TResult Function( _ToCharactersPage value)  toCharactersPage,required TResult Function( _LoadNextCharacters value)  loadNextCharacters,}){
final _that = this;
switch (_that) {
case _LoadingCharactersPage():
return loadingCharactersPage(_that);case _ToCharactersPage():
return toCharactersPage(_that);case _LoadNextCharacters():
return loadNextCharacters(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadingCharactersPage value)?  loadingCharactersPage,TResult? Function( _ToCharactersPage value)?  toCharactersPage,TResult? Function( _LoadNextCharacters value)?  loadNextCharacters,}){
final _that = this;
switch (_that) {
case _LoadingCharactersPage() when loadingCharactersPage != null:
return loadingCharactersPage(_that);case _ToCharactersPage() when toCharactersPage != null:
return toCharactersPage(_that);case _LoadNextCharacters() when loadNextCharacters != null:
return loadNextCharacters(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadingCharactersPage,TResult Function()?  toCharactersPage,TResult Function()?  loadNextCharacters,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadingCharactersPage() when loadingCharactersPage != null:
return loadingCharactersPage();case _ToCharactersPage() when toCharactersPage != null:
return toCharactersPage();case _LoadNextCharacters() when loadNextCharacters != null:
return loadNextCharacters();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadingCharactersPage,required TResult Function()  toCharactersPage,required TResult Function()  loadNextCharacters,}) {final _that = this;
switch (_that) {
case _LoadingCharactersPage():
return loadingCharactersPage();case _ToCharactersPage():
return toCharactersPage();case _LoadNextCharacters():
return loadNextCharacters();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadingCharactersPage,TResult? Function()?  toCharactersPage,TResult? Function()?  loadNextCharacters,}) {final _that = this;
switch (_that) {
case _LoadingCharactersPage() when loadingCharactersPage != null:
return loadingCharactersPage();case _ToCharactersPage() when toCharactersPage != null:
return toCharactersPage();case _LoadNextCharacters() when loadNextCharacters != null:
return loadNextCharacters();case _:
  return null;

}
}

}

/// @nodoc


class _LoadingCharactersPage implements CharactersEvent {
  const _LoadingCharactersPage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadingCharactersPage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CharactersEvent.loadingCharactersPage()';
}


}




/// @nodoc


class _ToCharactersPage implements CharactersEvent {
  const _ToCharactersPage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToCharactersPage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CharactersEvent.toCharactersPage()';
}


}




/// @nodoc


class _LoadNextCharacters implements CharactersEvent {
  const _LoadNextCharacters();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadNextCharacters);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CharactersEvent.loadNextCharacters()';
}


}




/// @nodoc
mixin _$CharactersState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharactersState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CharactersState()';
}


}

/// @nodoc
class $CharactersStateCopyWith<$Res>  {
$CharactersStateCopyWith(CharactersState _, $Res Function(CharactersState) __);
}


/// Adds pattern-matching-related methods to [CharactersState].
extension CharactersStatePatterns on CharactersState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadingCharacters value)?  loadingCharacters,TResult Function( _Failure value)?  failure,TResult Function( _LoadedCharacters value)?  loadedCharacters,TResult Function( _NextCharactersLoading value)?  nextCharactersLoading,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadingCharacters() when loadingCharacters != null:
return loadingCharacters(_that);case _Failure() when failure != null:
return failure(_that);case _LoadedCharacters() when loadedCharacters != null:
return loadedCharacters(_that);case _NextCharactersLoading() when nextCharactersLoading != null:
return nextCharactersLoading(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadingCharacters value)  loadingCharacters,required TResult Function( _Failure value)  failure,required TResult Function( _LoadedCharacters value)  loadedCharacters,required TResult Function( _NextCharactersLoading value)  nextCharactersLoading,}){
final _that = this;
switch (_that) {
case _LoadingCharacters():
return loadingCharacters(_that);case _Failure():
return failure(_that);case _LoadedCharacters():
return loadedCharacters(_that);case _NextCharactersLoading():
return nextCharactersLoading(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadingCharacters value)?  loadingCharacters,TResult? Function( _Failure value)?  failure,TResult? Function( _LoadedCharacters value)?  loadedCharacters,TResult? Function( _NextCharactersLoading value)?  nextCharactersLoading,}){
final _that = this;
switch (_that) {
case _LoadingCharacters() when loadingCharacters != null:
return loadingCharacters(_that);case _Failure() when failure != null:
return failure(_that);case _LoadedCharacters() when loadedCharacters != null:
return loadedCharacters(_that);case _NextCharactersLoading() when nextCharactersLoading != null:
return nextCharactersLoading(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadingCharacters,TResult Function( String errorText)?  failure,TResult Function( CharactersData charactersData,  bool isOffline)?  loadedCharacters,TResult Function( CharactersData charactersData)?  nextCharactersLoading,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadingCharacters() when loadingCharacters != null:
return loadingCharacters();case _Failure() when failure != null:
return failure(_that.errorText);case _LoadedCharacters() when loadedCharacters != null:
return loadedCharacters(_that.charactersData,_that.isOffline);case _NextCharactersLoading() when nextCharactersLoading != null:
return nextCharactersLoading(_that.charactersData);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadingCharacters,required TResult Function( String errorText)  failure,required TResult Function( CharactersData charactersData,  bool isOffline)  loadedCharacters,required TResult Function( CharactersData charactersData)  nextCharactersLoading,}) {final _that = this;
switch (_that) {
case _LoadingCharacters():
return loadingCharacters();case _Failure():
return failure(_that.errorText);case _LoadedCharacters():
return loadedCharacters(_that.charactersData,_that.isOffline);case _NextCharactersLoading():
return nextCharactersLoading(_that.charactersData);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadingCharacters,TResult? Function( String errorText)?  failure,TResult? Function( CharactersData charactersData,  bool isOffline)?  loadedCharacters,TResult? Function( CharactersData charactersData)?  nextCharactersLoading,}) {final _that = this;
switch (_that) {
case _LoadingCharacters() when loadingCharacters != null:
return loadingCharacters();case _Failure() when failure != null:
return failure(_that.errorText);case _LoadedCharacters() when loadedCharacters != null:
return loadedCharacters(_that.charactersData,_that.isOffline);case _NextCharactersLoading() when nextCharactersLoading != null:
return nextCharactersLoading(_that.charactersData);case _:
  return null;

}
}

}

/// @nodoc


class _LoadingCharacters extends CharactersState {
  const _LoadingCharacters(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadingCharacters);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CharactersState.loadingCharacters()';
}


}




/// @nodoc


class _Failure extends CharactersState {
  const _Failure({required this.errorText}): super._();
  

 final  String errorText;

/// Create a copy of CharactersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailureCopyWith<_Failure> get copyWith => __$FailureCopyWithImpl<_Failure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Failure&&(identical(other.errorText, errorText) || other.errorText == errorText));
}


@override
int get hashCode => Object.hash(runtimeType,errorText);

@override
String toString() {
  return 'CharactersState.failure(errorText: $errorText)';
}


}

/// @nodoc
abstract mixin class _$FailureCopyWith<$Res> implements $CharactersStateCopyWith<$Res> {
  factory _$FailureCopyWith(_Failure value, $Res Function(_Failure) _then) = __$FailureCopyWithImpl;
@useResult
$Res call({
 String errorText
});




}
/// @nodoc
class __$FailureCopyWithImpl<$Res>
    implements _$FailureCopyWith<$Res> {
  __$FailureCopyWithImpl(this._self, this._then);

  final _Failure _self;
  final $Res Function(_Failure) _then;

/// Create a copy of CharactersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? errorText = null,}) {
  return _then(_Failure(
errorText: null == errorText ? _self.errorText : errorText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _LoadedCharacters extends CharactersState {
  const _LoadedCharacters({required this.charactersData, required this.isOffline}): super._();
  

 final  CharactersData charactersData;
 final  bool isOffline;

/// Create a copy of CharactersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCharactersCopyWith<_LoadedCharacters> get copyWith => __$LoadedCharactersCopyWithImpl<_LoadedCharacters>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadedCharacters&&(identical(other.charactersData, charactersData) || other.charactersData == charactersData)&&(identical(other.isOffline, isOffline) || other.isOffline == isOffline));
}


@override
int get hashCode => Object.hash(runtimeType,charactersData,isOffline);

@override
String toString() {
  return 'CharactersState.loadedCharacters(charactersData: $charactersData, isOffline: $isOffline)';
}


}

/// @nodoc
abstract mixin class _$LoadedCharactersCopyWith<$Res> implements $CharactersStateCopyWith<$Res> {
  factory _$LoadedCharactersCopyWith(_LoadedCharacters value, $Res Function(_LoadedCharacters) _then) = __$LoadedCharactersCopyWithImpl;
@useResult
$Res call({
 CharactersData charactersData, bool isOffline
});




}
/// @nodoc
class __$LoadedCharactersCopyWithImpl<$Res>
    implements _$LoadedCharactersCopyWith<$Res> {
  __$LoadedCharactersCopyWithImpl(this._self, this._then);

  final _LoadedCharacters _self;
  final $Res Function(_LoadedCharacters) _then;

/// Create a copy of CharactersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? charactersData = null,Object? isOffline = null,}) {
  return _then(_LoadedCharacters(
charactersData: null == charactersData ? _self.charactersData : charactersData // ignore: cast_nullable_to_non_nullable
as CharactersData,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _NextCharactersLoading extends CharactersState {
  const _NextCharactersLoading({required this.charactersData}): super._();
  

 final  CharactersData charactersData;

/// Create a copy of CharactersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NextCharactersLoadingCopyWith<_NextCharactersLoading> get copyWith => __$NextCharactersLoadingCopyWithImpl<_NextCharactersLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NextCharactersLoading&&(identical(other.charactersData, charactersData) || other.charactersData == charactersData));
}


@override
int get hashCode => Object.hash(runtimeType,charactersData);

@override
String toString() {
  return 'CharactersState.nextCharactersLoading(charactersData: $charactersData)';
}


}

/// @nodoc
abstract mixin class _$NextCharactersLoadingCopyWith<$Res> implements $CharactersStateCopyWith<$Res> {
  factory _$NextCharactersLoadingCopyWith(_NextCharactersLoading value, $Res Function(_NextCharactersLoading) _then) = __$NextCharactersLoadingCopyWithImpl;
@useResult
$Res call({
 CharactersData charactersData
});




}
/// @nodoc
class __$NextCharactersLoadingCopyWithImpl<$Res>
    implements _$NextCharactersLoadingCopyWith<$Res> {
  __$NextCharactersLoadingCopyWithImpl(this._self, this._then);

  final _NextCharactersLoading _self;
  final $Res Function(_NextCharactersLoading) _then;

/// Create a copy of CharactersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? charactersData = null,}) {
  return _then(_NextCharactersLoading(
charactersData: null == charactersData ? _self.charactersData : charactersData // ignore: cast_nullable_to_non_nullable
as CharactersData,
  ));
}


}

// dart format on
