import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_characters/bloc/characters_bloc/characters_bloc.dart';
import 'package:rick_and_morty_characters/bloc/favourites_bloc/favourites_bloc.dart';
import 'package:rick_and_morty_characters/data/database/app_database.dart';
import 'package:rick_and_morty_characters/data/repositories/characters_repository.dart';
import 'package:rick_and_morty_characters/data/repositories/favourites_repository.dart';
import 'package:rick_and_morty_characters/data/theme/theme_manager.dart';
import 'package:rick_and_morty_characters/data/theme/theme_scope.dart';
import 'package:rick_and_morty_characters/domain/services/http_service.dart';
import 'package:rick_and_morty_characters/ui/characters_widget.dart';
import 'package:rick_and_morty_characters/ui/favourites_widget.dart';
import 'package:rick_and_morty_characters/ui/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppDataBaseSingleton.initialize();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ThemeManager _themeManager = ThemeManager();
  final charactersRepository = CharactersRepository();
  final httpService = HttpService();
  final favouritesRepository = FavouritesRepository();

  @override
  Widget build(BuildContext context) {
    return ThemeScope(
      themeManager: _themeManager,
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: _themeManager,
        builder: (context, themeMode, child) {
          return MultiBlocProvider(
            providers: [
              BlocProvider<CharactersBloc>(
                create: (BuildContext context) =>
                    CharactersBloc(charactersRepository, httpService)
                      ..add(const CharactersEvent.loadingCharactersPage()),
              ),
              BlocProvider<FavouritesBloc>(
                create: (BuildContext context) =>
                    FavouritesBloc(favouritesRepository)
                      ..add(FavouritesEvent.toFavouritesPage(sortingBy: '')),
              ),
            ],
            child: MaterialApp(
              title: 'Rick and Morty',
              theme: _buildLightTheme(),
              darkTheme: _buildDarkTheme(),
              themeMode: themeMode,
              home: SplashScreen(),
              debugShowCheckedModeBanner: false,
            ),
          );
        },
      ),
    );
  }

  ThemeData _buildLightTheme() {
    return ThemeData(
      brightness: Brightness.light,
      colorScheme: ColorScheme.light(
        primary: Color.fromRGBO(45, 214, 107, 1),
        secondary: Colors.white,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: Colors.grey.shade50,
      cardTheme: CardThemeData(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Color.fromRGBO(7, 179, 70, 1),
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      textTheme: TextTheme(titleLarge: TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  ThemeData _buildDarkTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      colorScheme: ColorScheme.dark(
        primary: Colors.blue.shade200,
        secondary: Colors.white,
        surface: const Color.fromRGBO(60, 62, 68, 1),
      ),
      scaffoldBackgroundColor: const Color.fromRGBO(39, 43, 51, 1),
      cardTheme: CardThemeData(
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color.fromRGBO(39, 43, 51, 1),
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  void dispose() {
    _themeManager.dispose();
    super.dispose();
  }
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final themeManager = ThemeScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Padding(
          padding: EdgeInsets.only(left: 6),
          child: Text('Rick And Morty'),
        ),
        actions: [
          ValueListenableBuilder<ThemeMode>(
            valueListenable: themeManager,
            builder: (context, themeMode, child) {
              return IconButton(
                icon: Icon(
                  themeManager.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                ),
                onPressed: () {
                  themeManager.toggleTheme();
                },
              );
            },
          ),
        ],
        actionsPadding: const EdgeInsets.only(right: 20),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(32),
            bottomRight: Radius.circular(32),
          ),
        ),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: const [CharactersTab(), FavouritesTab()],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.accessibility_new),
            label: "Characters",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "Favourites"),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}

class CharactersTab extends StatelessWidget {
  const CharactersTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CharactersBloc, CharactersState>(
      listener: (context, state) {
        state.whenOrNull(
          failure: (errorText) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(errorText),
                duration: const Duration(seconds: 2),
              ),
            );
          },
        );
      },
      builder: (context, state) {
        return state.map(
          loadingCharacters: (_) =>
              const Center(child: CircularProgressIndicator()),
          loadedCharacters: (state) => CharactersWidget(
            charactersData: state.charactersData,
            isLoading: false,
          ),
          nextCharactersLoading: (state) => CharactersWidget(
            charactersData: state.charactersData,
            isLoading: true,
          ),
          failure: (_) => const Divider(),
        );
      },
    );
  }
}

class FavouritesTab extends StatelessWidget {
  const FavouritesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavouritesBloc, FavouritesState>(
      builder: (context, state) {
        return state.map(
          loadingFavouritesPage: (_) =>
              const Center(child: CircularProgressIndicator()),
          favouritesPage: (event) =>
              FavouritesWidget(characters: event.favourites),
        );
      },
    );
  }
}
