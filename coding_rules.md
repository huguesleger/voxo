# Coding rules

## Use a clean code architecture where
  - each feature is implemented in /lib/features/feature_name
  - separate data, domain and presentation layers as sub directories
  - data directory contains data sources and mappers and repositories implementations
  - domain directory contains domains entities and repositories definition
  - presentation directory contains flutter widgets and presentation logic
  - no use case layer by default: the cubit calls the repository directly. A use case is justified only when a business action is reused by several cubits or screens, or when composing several repositories is not trivial

## Presentation layer
  - Use Flutter Bloc cubit for state management and presentation logic
  - Divide a presentation screen into multiple widgets
    - A feature page route which provides the cubit for the screen and define the go_router page route named `<feature>_page_route.dart`. The cubit is provided by the page route, never by a `BlocProvider` inside the screen
    - A feature screen which defines the layout of the screen named `<feature>_screen.dart` (under 150 lines)
    - The screen widget should only define the layout of the screen and delegate the detail presentation to other widgets (header, content, footer, etc...)
    - Other widgets which define semantic parts of the screen (avoid a widget with more than 100 lines of code)
  - In new code, one public widget per file, the file named after the class in snake_case. No private widget and no `Widget _buildX()` method: extract a public widget instead (only the `_XxxState` of a `StatefulWidget` stays private)
  - Prefer `StatelessWidget`
  - Use BlocBuilder to build the screen based on the state of the cubit, with an exhaustive switch expression on the state. No `if (state is X)` followed by a cast
  - A model (entity, state, route extra, sealed configuration type) only carries data and derives data from it (`int get studentCount` on `SchoolClass`). It never takes a UI decision: no getter that says which step to show or hide, where to navigate, or which wording to display (`showsImportStep`, `goesToClasses`). The widget takes that decision from the data: an exhaustive switch on the case, or a read of the `Option` (`isNone()` shows the step)
  - A UI decision with more than two outcomes (several possible returns after a success) is an exhaustive switch on a sealed type or an enum, never a `bool`
  - Never put a view model in the screen facts (`XxxFacts`, the raw data the presentation rules read), nor a fact in a view model, even when their fields are identical: the facts get their own type, and a pure rule function converts them into view models

## Design system and screen states
  - Build the UI with the components of `lib/core_ui/` (prefixed `Vx`, short for Voxo) and its tokens (`VxColors`, `VxSpacing`, `VxRadius`, `VxTextStyles`, `VxTheme`), never with raw colors, sizes or text styles. A reusable component belongs in `lib/core_ui/`, which never imports anything from the rest of the app (checked by `test/core_ui/core_ui_boundaries_test.dart`)
  - Every class of the design system starts with `Vx` and lives in a file starting with `vx_` (`VxCard` in `vx_card.dart`). The classes of the features never use this prefix
  - Typography is Inter only (`FontFamily.inter`, Regular, Medium, SemiBold, Bold), through `VxTextStyles` (`display` white on blue, `headline`, `title`, `stat`, `sectionTitle`, `itemTitle`, `reading` for an appreciation, `transcript` for the live dictation, `body`, `detail`, `caption`, `overline`, `tag`, `chip`, `button`). Colours are the blue `#2B3A8C` and the mint `#6EE7B7` of the brand with their soft and deep variants in `VxColors`. Icons come from `VxIcons` (Lucide), never from `Icons` or `LucideIcons` directly
  - Pages:
    - `VxHeroPage` for the full blue screens (welcome, dictation)
    - `VxPage` for the light screens, with an optional `footer` (action fixed at the bottom). `VxBandPage` for a light screen topped by a blue band (optional `topBar` fixed under the status bar for the back and action buttons of a detail screen, header on blue that scrolls, optional `overlap` card straddling the band, `footer`), as « Mes classes »; a fixed blue strip stays behind the status bar while the page scrolls. The app's tabs live in `MainShell` (`VxNavigationBar`, floating as in Mijoo) through a `TypedStatefulShellRoute`: a tab screen is a branch route, a detail screen a top-level route pushed over the bar
    - A screen starts with a `VxTopBar` (back `VxRoundIconButton`, title, subtitle, actions), `onBlue: true` on a blue page
    - A full blue page that explains a step (sign in, forgot password, microphone access) starts with `VxBrandTopBar` (centred white logo, optional back), then `VxHeroIntro` (illustration, title, `VxHeroMessage`), and groups its points in a `VxHeroPanel` (`VxFeatureRow`, `VxNumberedStep`). A full blue page that ends a flow (class completed, file ready) starts with `VxCloseTopBar` (close button, centred muted title)
  - `VxPageDots` for the page indicator of a `PageView` on blue (onboarding)
  - Brand: `VxLogo` (the SVG of `assets/logo/`, `VxLogoVariant.blue` on a light page, `VxLogoVariant.white` on a blue page), `VxVoiceHalo`
  - Buttons: the main action is a `FilledButton` (blue, `VxTheme.mintButton` on a blue page), a secondary action an `OutlinedButton` or a `TextButton` (`VxTheme.onBlueTextButton` on a blue page). `VxRoundIconButton` (`VxRoundIconStyle` outlined, filled, mint, onBlue) for an icon action, `VxActionBar` for the blue footer that leads to the next step (« Dicter la suite »), greyed with `enabled: false`. On blue, `VxTag`, `VxAvatar`, `VxSelectChip`, `VxTextField`, `VxPasswordField`, `VxLinkPrompt` and `VxInfoBanner` take `onBlue: true`, `VxTheme.onBlueOutlinedButton` styles a secondary button, and `VxTheme.mintButton` greys out when disabled
  - Chips: `VxTag` for a status (« Terminée », « Brouillon », a character count), `VxFilterChip` for the list filters, `VxSelectChip` to open a choice (the period)
  - Lists and summaries: `VxCard`, `VxListCard` for a tappable row (leading `VxAvatar` or `VxBadgeTile`, trailing `VxCheckCircle`, a `VxTag` or a `VxRoundIconButton`, bottom `VxProgressBar`), `VxHighlightCard` with `VxStatFigure` for the blue summary, `VxOptionCard` and `VxRadioDot` for a single choice (class, file format), `VxListCard.titleEnd` for a status tag aligned right of the title, `VxStatusDot` before a status line (`VxListCard.subtitleLeading`), `VxShadows.floating` for a card floating over the content, `VxInfoBanner` for a notice, `VxPreviewTable` for the preview of an export (with an `emptyLabel` for empty cells), `VxStepTitle` for a numbered step, `VxActionCard` (`danger: true` in red) for an action row with an icon and a chevron, `VxSegmentedChoice` for a choice between two or three options side by side, `VxListCard(selected: true)` for the chosen card of a list, `VxSectionTitle` above a group. Their colour comes from a `VxTone` (blue, mint, neutral), never from a raw colour
  - Dictation: `VxTranscriptCard` (confirmed text, pending text in a fainter colour), `VxWaveform`, `VxRecordButton` and `VxControlButton`
  - Forms: `VxTextField`, `VxSearchField`, `VxFormCard` (white floating card whose fields get a light background) around a form
  - The design system is shown in the debug gallery (`GalleryPageRoute`, long press on the logo of the welcome screen in debug): a new component gets an example there
  - Loading:
    - A list read from Firestore shows its real view filled with a bone mock inside `VxSkeletonizer`. The bone mock is a top-level value in `<feature>_bone_mock.dart`, in the presentation layer, never in the state. A screen read from Firestore (classes, class, student sheet, export) shows its whole real layout as a skeleton while loading: the header on the blue band inside `VxSkeletonizer(onBlue: true)` (the static title stays real), the overlap card and the content inside `VxSkeletonizer`
    - Any other wait (sending a form, signing out) shows `VxLoader` (three bouncing dots, Lottie, `onBlue: true` on a blue page)
    - So that the skeleton or the loader does not flash, the cubit waits `VxSkeletonizer.minDuration` before showing the first data of a stream, and wraps a `TaskEither` shown with a loader in `withMinimalDelay(VxLoader.minDuration)`. A silent write while the data stays on screen never waits. The duration is injected (`Duration? minimalLoading`) and the tests pass `Duration.zero`
  - The empty state of a light screen with an illustration (no class, no student) is a `VxEmptyState` (illustration, title, message, optional centred action)
  - Empty states and messages use `VxMessageView`: the default `VxMessagePlacement.card` inside a form or a list, `VxMessagePlacement.tab` for the empty state of a whole tab, with an optional title, icon and `VxMessageAction`
  - A failure state carries its `AppFailure` (`XxxFailed(this.failure)`) and the screen shows it with `FailureView`. The wording of each failure lives in `failureMessage` (`lib/core/presentation/failure_message.dart`): a new failure that can reach a screen gets its message there
  - A short confirmation or a recoverable failure is a `VxToast` (icon in a `VxTone`, title, optional subtitle and `VxToastAction`), never a raw `SnackBar`
  - A permanent deletion is confirmed first with `VxConfirmSheet.ask` (title, message, red confirm button, cancel), which returns `true` only on confirmation
  - A modal bottom sheet is opened with `VxBottomSheet.show` and its content is a `VxBottomSheet`. The sheet only returns its result (a sealed type, such as `StudentSheetSaved` / `StudentSheetDeleted`): the cubit of the screen performs the action
  - Data read from Firestore is followed in real time through a stream: no pull to refresh

## State
  - Model the state as a sum type: an `@immutable sealed class` with variants (`final class` in new code) (`Initial`, `Loading`, `Loaded`, `Error`...), never a class with nullable fields and status flags
  - Use a sealed class when the variants carry data, an enum when they carry none, a record for a local composite value
  - The state lives in `xxx_state.dart`, declared `part of 'package:<package>/…/xxx_cubit.dart';` (full package path, see Imports)
  - Data shared by every variant becomes a required field of the sealed parent
  - No `Equatable` and no `freezed` on states or domain entities (`AppFailure` is the only `Equatable`)
  - `copyWith` may evolve a variant that carries independent fields, never switch from one variant to another: build the new variant
  - Always use SafeCubit instead of Cubit
  - Inject dependencies through the constructor with a fallback on the service locator (`repository ?? getIt.get<Repository>()`)

## Functional Programming
  - Use fpdart for functional programming
  - Use `Option<T>` instead of nullable types in the domain and as soon as a value enters a `map` / `flatMap` / `match` chain. A nullable is only acceptable for a value consumed immediately for display (`Text(maybe ?? '')`)
  - A sealed type whose variants only say whether a value is present (`NoX` / `X(value)`) is an `Option<T>`: do not write it. Two values that play the same role side by side (the class of the screen and the class given to the import) get the same type and the same naming
  - Use `TaskEither<AppFailure, T>` for every I/O operation which may fail
  - `AppFailure` is an `abstract class` extending `Equatable`, never sealed: each package defines its own failures
  - Always compose operations in multiple simple ways (`map`, `flatMap`, Do notation beyond two steps)
```dart
  // DON'T
  someRepo
    .loadSomething()
    .match(
      (_) => emit(ErrorState()),
      (success) => emit(SuccessState(success)),
    )
    .run();

  // DO
  someRepo
    .loadSomething()
    .match(
      (_) => ErrorState(),
      SuccessState.new,
    )
    .map(emit)
    .run();
```
  - `match` takes the failure case first, then the success case; pass constructors and `emit` as tear-offs
  - The cubits are responsible to run the operations at the end: `.run()` is the last link, never called in a repository nor in the middle of a method
  - Use match instead of fold
  - No `try/catch` in domain or presentation. In data, only `TaskEither.tryCatch`, whose `onError` logs and returns an `AppFailure` and never throws
  - A repository implementation only delegates to the data source and maps the DTO to the entity: no business logic, no `try/catch`, no `.run()`
  - Mappers are free functions named `<source>To<Target>` in `<entity>_mapper.dart`. An enum mapper extension is declared on the non-nullable type
  - A business identifier does not cross the domain as a raw `String`: use a dedicated `extension type`

## Imports
  - Always use the full package path for every `import`, `export`, `part` and `part of` (`import 'package:voxo/core_ui/core_ui.dart';`, `import 'package:voxo/features/auth/domain/auth_repository.dart';`), never a relative path such as `'../../../core_ui/ds_tokens.dart'` or `'auth_state.dart'`. The `always_use_package_imports` lint enforces it for imports
  - Only the paths a generator requires stay as it writes them: the generated files themselves, and `part 'routes.g.dart';` that `go_router_builder` needs in `routes.dart`
  - A file under `test/` has no package path: the shared test helpers live in `test/helpers/` and the tests import them with a relative path (`import '../../../helpers/pump_app.dart';`)

## Code style
  - Never use a default case in a switch on a sealed class: it hides the compile error when a variant is added
  - Use switch expressions instead of switch statements
  - Prefer to use expressions instead of statements
  - Use a ternary or a switch expression to choose a value instead of if-else. An `if` stays for a side effect
  - In new application code, naming replaces comments: no `//` nor `///` comments (the foundations of `lib/core/` keep their `///` documentation)
  - No `print`
  - Never edit generated files (`*.g.dart`, `*.gen.dart`): regenerate them
  - No user-visible text written in the Dart code of the apps: it lives in the feature's `*_fr.i18n.json` (slang) and is read with `t.<namespace>.<key>`. Parameters use braces (`{count}`). Do not use slang plurals: keep the choice in Dart with separate keys (`zero`, `single`, `several`)
  - Never write an asset path by hand: use the generated `Assets` class of `core_ui` (`Assets.logo.voxoLogoBleu.svg()`)
  - Run `flutter` and `dart` through `fvm`

## Tests
  - Test cubits with `bloc_test` and mock the interface of the repository or use case with `mocktail`, never the implementation
  - Stub a `TaskEither` with `thenReturn(TaskEither.right(value))` and use `UnknownFailure()` or the typed domain failure, never a mock of `AppFailure`
  - The test file mirrors the path of the tested file under `test/`
