import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fi'),
  ];

  /// The title
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get title;

  /// WP's world title
  ///
  /// In en, this message translates to:
  /// **'Wil\'s World'**
  String get wpWorld;

  /// Footer text
  ///
  /// In en, this message translates to:
  /// **'© 2026 Wilma Paloheimo. All rights reserved.'**
  String get wpFooter;

  /// Footer label
  ///
  /// In en, this message translates to:
  /// **'Footer'**
  String get footerLabel;

  /// My name
  ///
  /// In en, this message translates to:
  /// **'Wilma Paloheimo'**
  String get myName;

  /// Hero section title
  ///
  /// In en, this message translates to:
  /// **'Software Developer'**
  String get heroTitle;

  /// Hero section description
  ///
  /// In en, this message translates to:
  /// **'Creating accessible, user‑focused digital products & services from concept to code.'**
  String get heroDescription;

  /// Home page title
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get pagesHome;

  /// About page title
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get pagesAbout;

  /// Projects page title
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get pagesProjects;

  /// Contact page title
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get pagesContact;

  /// Toggle theme title
  ///
  /// In en, this message translates to:
  /// **'Toggle theme'**
  String get themeToggle;

  /// Change language title
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get languageToggle;

  /// Language change error message
  ///
  /// In en, this message translates to:
  /// **'Language change failed'**
  String get languageToggleError;

  /// Language change error message when flag is not found
  ///
  /// In en, this message translates to:
  /// **'No flag'**
  String get languageToggleFlagError;

  /// Change language title to English
  ///
  /// In en, this message translates to:
  /// **'Change language to English'**
  String get languageToggleEN;

  /// Change language title to Finnish
  ///
  /// In en, this message translates to:
  /// **'Change language to Finnish'**
  String get languageToggleFI;

  /// Short title for Finnish language in Finnish
  ///
  /// In en, this message translates to:
  /// **'FI'**
  String get languageFI;

  /// Full title for Finnish language in Finnish
  ///
  /// In en, this message translates to:
  /// **'Finnish'**
  String get languageFinnish;

  /// Short title for English language in English
  ///
  /// In en, this message translates to:
  /// **'EN'**
  String get languageEN;

  /// Full title for English language in English
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// Status label
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusLabel;

  /// Status of project
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get statusOngoing;

  /// Status of project
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// Filter's categories
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categoriesLabel;

  /// Open menu label
  ///
  /// In en, this message translates to:
  /// **'Open the menu'**
  String get openMenu;

  /// Close menu label
  ///
  /// In en, this message translates to:
  /// **'Close the menu'**
  String get closeMenu;

  /// Menu title
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menuTitle;

  /// Menu description
  ///
  /// In en, this message translates to:
  /// **'Where to next?'**
  String get menuDescription;

  /// View my work button label
  ///
  /// In en, this message translates to:
  /// **'View my work'**
  String get viewMyWork;

  /// OK button label
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get okLabel;

  /// Filter modal title
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// Filter projects button text
  ///
  /// In en, this message translates to:
  /// **'Filter projects'**
  String get filterProjects;

  /// Btn text to apply filters
  ///
  /// In en, this message translates to:
  /// **'Apply filter/s'**
  String get filterApply;

  /// Reset btn for filter component
  ///
  /// In en, this message translates to:
  /// **'Reset filter/s'**
  String get filterReset;

  /// Filter error message for if no projects match specifications
  ///
  /// In en, this message translates to:
  /// **'No projects match these filters.'**
  String get errorNoProjects;

  /// No results error state
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get errorNoResults;

  /// Error message for invalid email address
  ///
  /// In en, this message translates to:
  /// **'Invalid email address'**
  String get errorInvalidEmail;

  /// Shown when an external link could not be opened
  ///
  /// In en, this message translates to:
  /// **'Unable to open {label}.'**
  String unableToOpenLink(String label);

  /// Shown when an exception occurs while opening an external link
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while opening {label}. Please try again.'**
  String errorOpeningLink(String label);

  /// Label for the responsive grid layout
  ///
  /// In en, this message translates to:
  /// **'Responsive grid layout'**
  String get responsiveGridLayout;

  /// Label for the page wrapper
  ///
  /// In en, this message translates to:
  /// **'Page content wrapper'**
  String get pageContentWrapper;

  /// Accessibility heading
  ///
  /// In en, this message translates to:
  /// **'Accessibility Commitment'**
  String get accessibilityHeading;

  /// Accessibility paragraph
  ///
  /// In en, this message translates to:
  /// **'This portfolio follows WCAG 2.2 AA guidelines and aims to provide an inclusive experience.'**
  String get accessibilityParagraph1;

  /// Accessibility paragraph
  ///
  /// In en, this message translates to:
  /// **'All content is structured, semantic, and optimized for assistive technologies.'**
  String get accessibilityParagraph2;

  /// Home page hero heading
  ///
  /// In en, this message translates to:
  /// **'Hi, I\'m Wilma — Designer & Developer'**
  String get homeHeroHeading;

  /// Home page hero paragraph
  ///
  /// In en, this message translates to:
  /// **'I build accessible digital products with Front End code, modern UI design, and thoughtful engineering.'**
  String get homeHeroParagraph1;

  /// Hero block title for 'What'
  ///
  /// In en, this message translates to:
  /// **'What'**
  String get heroBlockWhatTitle;

  /// Hero block description for 'What'
  ///
  /// In en, this message translates to:
  /// **'Front End Development, Cross-Platform Design'**
  String get heroBlockWhatDescription;

  /// Hero block title for 'Who'
  ///
  /// In en, this message translates to:
  /// **'Who'**
  String get heroBlockWhoTitle;

  /// Hero block description for 'Who'
  ///
  /// In en, this message translates to:
  /// **'Developer, Designer, Accessibility Advocate'**
  String get heroBlockWhoDescription;

  /// Editorial division title
  ///
  /// In en, this message translates to:
  /// **'What I Do, And How I Do It'**
  String get editorialDivWhatNdHow;

  /// Editorial division title
  ///
  /// In en, this message translates to:
  /// **'Me, My Skills, and I'**
  String get editorialDivSkills;

  /// Editorial division title
  ///
  /// In en, this message translates to:
  /// **'Where I’ve Been & Where I’m Going'**
  String get editorialDivStatus;

  /// About me heading
  ///
  /// In en, this message translates to:
  /// **'About me'**
  String get aboutIntroHeading;

  /// About me paragraph
  ///
  /// In en, this message translates to:
  /// **'I am a product designer and developer focused on accessibility and user-centric digital experiences.'**
  String get aboutIntroParagraph1;

  /// About me paragraph
  ///
  /// In en, this message translates to:
  /// **'I enjoy building thoughtful, inclusive interfaces and solving complex problems with clean, scalable systems.'**
  String get aboutIntroParagraph2;

  /// About me timeline heading
  ///
  /// In en, this message translates to:
  /// **'My journey'**
  String get myJourney;

  /// About me timeline description
  ///
  /// In en, this message translates to:
  /// **'Here is a timeline of my studies and professional experience.'**
  String get myJourneyDescr;

  /// About me skills heading
  ///
  /// In en, this message translates to:
  /// **'My skills'**
  String get mySkills;

  /// About me timeline paragraph
  ///
  /// In en, this message translates to:
  /// **'Here is a timeline of my studies and professional experience.'**
  String get aboutTimelineParagraph;

  /// About me strengths heading
  ///
  /// In en, this message translates to:
  /// **'My Strengths'**
  String get aboutStrengthsHeading;

  /// About me looking for heading
  ///
  /// In en, this message translates to:
  /// **'What I’m Looking For'**
  String get aboutLookingForHeading;

  /// Tech stack label
  ///
  /// In en, this message translates to:
  /// **'Tech stack'**
  String get techStack;

  /// Skills section title
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get skillsTitle;

  /// Skill category label
  ///
  /// In en, this message translates to:
  /// **'Frontend Development'**
  String get skillCategoryFrontend;

  /// Skill category label
  ///
  /// In en, this message translates to:
  /// **'Cross-Platform Development'**
  String get skillCategoryCrossPlatform;

  /// Skill category label
  ///
  /// In en, this message translates to:
  /// **'Backend Development'**
  String get skillCategoryBackend;

  /// Skill category label
  ///
  /// In en, this message translates to:
  /// **'Design'**
  String get skillCategoryDesign;

  /// Skill category label
  ///
  /// In en, this message translates to:
  /// **'Accessibility'**
  String get skillCategoryAccessibility;

  /// Skill category label
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get skillCategoryTools;

  /// Skill category label
  ///
  /// In en, this message translates to:
  /// **'Soft Skills'**
  String get skillCategorySoftSkills;

  /// A tools skill label
  ///
  /// In en, this message translates to:
  /// **'Git'**
  String get skillsToolsGit;

  /// A tools skill label
  ///
  /// In en, this message translates to:
  /// **'GitHub'**
  String get skillsToolsGitHub;

  /// A tools skill label
  ///
  /// In en, this message translates to:
  /// **'Cypress'**
  String get skillsToolsCypress;

  /// A tools skill label
  ///
  /// In en, this message translates to:
  /// **'Android Studio'**
  String get skillsToolsAndroidStudio;

  /// A tools skill label
  ///
  /// In en, this message translates to:
  /// **'VS Code'**
  String get skillsToolsVSCode;

  /// A cross-platform skill label
  ///
  /// In en, this message translates to:
  /// **'Flutter'**
  String get skillsCrossPlatformFlutter;

  /// A cross-platform skill label
  ///
  /// In en, this message translates to:
  /// **'Dart'**
  String get skillsCrossPlatformDart;

  /// A frontend skill label
  ///
  /// In en, this message translates to:
  /// **'React'**
  String get skillsFrontendReact;

  /// A frontend skill label
  ///
  /// In en, this message translates to:
  /// **'TypeScript'**
  String get skillsFrontendTypeScript;

  /// A frontend skill label
  ///
  /// In en, this message translates to:
  /// **'JavaScript'**
  String get skillsFrontendJavaScript;

  /// A frontend skill label
  ///
  /// In en, this message translates to:
  /// **'HTML'**
  String get skillsFrontendHTML;

  /// A frontend skill label
  ///
  /// In en, this message translates to:
  /// **'CSS'**
  String get skillsFrontendCSS;

  /// A frontend skill label
  ///
  /// In en, this message translates to:
  /// **'Tailwind CSS'**
  String get skillsFrontendTailwind;

  /// A frontend skill label
  ///
  /// In en, this message translates to:
  /// **'Bootstrap'**
  String get skillsFrontendBootstrap;

  /// A backend skill label
  ///
  /// In en, this message translates to:
  /// **'Node.js'**
  String get skillsBackendNodeJS;

  /// A backend skill label
  ///
  /// In en, this message translates to:
  /// **'SQL'**
  String get skillsBackendSQL;

  /// A backend skill label
  ///
  /// In en, this message translates to:
  /// **'MongoDB'**
  String get skillsBackendMongoDB;

  /// A backend skill label
  ///
  /// In en, this message translates to:
  /// **'Firebase'**
  String get skillsBackendFirebase;

  /// A backend skill label
  ///
  /// In en, this message translates to:
  /// **'MySQL'**
  String get skillsBackendMySQL;

  /// A design skill label
  ///
  /// In en, this message translates to:
  /// **'Figma'**
  String get skillsDesignFigma;

  /// A design skill label
  ///
  /// In en, this message translates to:
  /// **'Wireframing'**
  String get skillsDesignWireframing;

  /// A design skill label
  ///
  /// In en, this message translates to:
  /// **'Prototyping'**
  String get skillsDesignPrototyping;

  /// A design skill label
  ///
  /// In en, this message translates to:
  /// **'UX/UI Design'**
  String get skillsDesignUXUI;

  /// A design skill label
  ///
  /// In en, this message translates to:
  /// **'Information Architecture'**
  String get skillsDesignInformationArchitecture;

  /// A design skill label
  ///
  /// In en, this message translates to:
  /// **'Responsive Design'**
  String get skillsDesignResponsivity;

  /// A design skill label
  ///
  /// In en, this message translates to:
  /// **'User Research'**
  String get skillsDesignResearch;

  /// A design skill label
  ///
  /// In en, this message translates to:
  /// **'Documentation'**
  String get skillsDesignDocumentation;

  /// An accessibility skill label
  ///
  /// In en, this message translates to:
  /// **'Accessibility'**
  String get skillsAccessibilityAccessibility;

  /// An accessibility skill label
  ///
  /// In en, this message translates to:
  /// **'WCAG'**
  String get skillsAccessibilityWCAG;

  /// An accessibility skill label
  ///
  /// In en, this message translates to:
  /// **'ARIA'**
  String get skillsAccessibilityARIA;

  /// An accessibility skill label
  ///
  /// In en, this message translates to:
  /// **'Universal Design'**
  String get skillsAccessibilityUniversalDesign;

  /// A soft skill label
  ///
  /// In en, this message translates to:
  /// **'Teamwork'**
  String get skillsSoftTeamwork;

  /// A soft skill label
  ///
  /// In en, this message translates to:
  /// **'Communication'**
  String get skillsSoftCommunication;

  /// A soft skill label
  ///
  /// In en, this message translates to:
  /// **'Problem Solving'**
  String get skillsSoftProblemSolving;

  /// A soft skill label
  ///
  /// In en, this message translates to:
  /// **'Critical Thinking'**
  String get skillsSoftCriticalThinking;

  /// A soft skill label
  ///
  /// In en, this message translates to:
  /// **'Time Management'**
  String get skillsSoftTimeManagement;

  /// A soft skill label
  ///
  /// In en, this message translates to:
  /// **'Empathy'**
  String get skillsSoftEmpathy;

  /// A soft skill label
  ///
  /// In en, this message translates to:
  /// **'Remote Work Readiness'**
  String get skillsSoftRemoteReadiness;

  /// My values heading
  ///
  /// In en, this message translates to:
  /// **'My values'**
  String get valuesHeading;

  /// Accessibility value
  ///
  /// In en, this message translates to:
  /// **'Accessibility-first design'**
  String get valuesAccessibility;

  /// Collaboration value
  ///
  /// In en, this message translates to:
  /// **'Collaborative, transparent teamwork'**
  String get valuesCollaboration;

  /// Craftsmanship value
  ///
  /// In en, this message translates to:
  /// **'Attention to detail and craftsmanship'**
  String get valuesCraftsmanship;

  /// Featured projects section title
  ///
  /// In en, this message translates to:
  /// **'Featured Projects'**
  String get projectsFeaturedTitle;

  /// Project 1 title
  ///
  /// In en, this message translates to:
  /// **'My Portfolio'**
  String get project01_name;

  /// The summary
  ///
  /// In en, this message translates to:
  /// **'A modern, responsive and accessible portfolio built with Flutter.'**
  String get project01_summary;

  /// The purpose and goals of the project
  ///
  /// In en, this message translates to:
  /// **'This portfolio showcases my design philosophy and technical skills.'**
  String get project01_purpose;

  /// What you did in the project
  ///
  /// In en, this message translates to:
  /// **'Designed and developed a custom Flutter-based web portfolio...'**
  String get project01_actions;

  /// Outcome and impact of the project
  ///
  /// In en, this message translates to:
  /// **'A cohesive personal brand identity and an engaging portfolio.'**
  String get project01_result;

  /// Timeline for the project
  ///
  /// In en, this message translates to:
  /// **'October 2025'**
  String get project01_date;

  /// Accessibility notes for the project
  ///
  /// In en, this message translates to:
  /// **'WCAG AA-compliant typography and full keyboard navigation.'**
  String get project01_accessibility_notes;

  /// Collaboration details for the project
  ///
  /// In en, this message translates to:
  /// **'Solo project with iterative design and development.'**
  String get project01_collaboration;

  /// Caption for the first image of the project
  ///
  /// In en, this message translates to:
  /// **'Low-fidelity wireframe of the project page layout.'**
  String get project01_image1_caption;

  /// Accessible description for the first image of the project
  ///
  /// In en, this message translates to:
  /// **'Accessibility legislation and standards.'**
  String get project01_accessibility_image1_caption;

  /// Project 2 name: Meaningful app case study
  ///
  /// In en, this message translates to:
  /// **'Meaningful'**
  String get project02_name;

  /// Short summary of the Meaningful project
  ///
  /// In en, this message translates to:
  /// **'Design and development of an accessible mental health companion app with a focus on inclusive UX and WCAG-compliant flows.'**
  String get project02_summary;

  /// Purpose and goals of the Meaningful project
  ///
  /// In en, this message translates to:
  /// **'To create a trustworthy, calm, and accessible digital companion that supports users in tracking mood, reflecting, and finding resources without overwhelming them.'**
  String get project02_purpose;

  /// What you did in the Meaningful project
  ///
  /// In en, this message translates to:
  /// **'I led UX and UI design, created the design system, implemented core flows in Flutter, and collaborated on content and accessibility reviews.'**
  String get project02_actions;

  /// Outcome and impact of the Meaningful project
  ///
  /// In en, this message translates to:
  /// **'The app shipped as a functional MVP with accessible navigation, clear hierarchy, and screen-reader-friendly components, ready for further clinical validation.'**
  String get project02_result;

  /// Timeline for the Meaningful project
  ///
  /// In en, this message translates to:
  /// **'2024–2025'**
  String get project02_date;

  /// Accessibility notes for the Meaningful project
  ///
  /// In en, this message translates to:
  /// **'WCAG 2.1 AA alignment for color contrast, focus order, semantic structure, and screen reader support across key flows.'**
  String get project02_accessibility_notes;

  /// Collaboration context for the Meaningful project
  ///
  /// In en, this message translates to:
  /// **'Worked closely with product, content, and mental health professionals to ensure language, flows, and features felt safe and inclusive.'**
  String get project02_collaboration;

  /// Caption for the first Meaningful project image
  ///
  /// In en, this message translates to:
  /// **'Meaningful home screen with mood tracking and quick access to reflection entries.'**
  String get project02_image1_caption;

  /// Accessible description for the first Meaningful project image
  ///
  /// In en, this message translates to:
  /// **'Screenshot of the Meaningful app home screen showing mood tracking cards, a calm color palette, and clear navigation.'**
  String get project02_accessibility_image1_caption;

  /// Section title in a case study for purpose
  ///
  /// In en, this message translates to:
  /// **'Purpose'**
  String get projectPurpose;

  /// Client label
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get projectClient;

  /// Section title in a case study for results
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get projectResult;

  /// Project's roles' label
  ///
  /// In en, this message translates to:
  /// **'Roles'**
  String get projectRoles;

  /// Section title in a case study for actions and the process
  ///
  /// In en, this message translates to:
  /// **'Actions & Process'**
  String get projectActionsProcess;

  /// Label for project metadata section
  ///
  /// In en, this message translates to:
  /// **'Project Metadata'**
  String get projectMetadata;

  /// Project type label
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get typeLabel;

  /// Section title in a case study for the collaboration, if any
  ///
  /// In en, this message translates to:
  /// **'Collaboration'**
  String get collaborationLabel;

  /// Section title in a case study for its accessibility
  ///
  /// In en, this message translates to:
  /// **'Accessibility Notes'**
  String get accessibilityNotes;

  /// Label for 'duration'
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get durationLabel;

  /// Label for images
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get imagesLabel;

  /// Kuva teksti
  ///
  /// In en, this message translates to:
  /// **'Image for {projectName}'**
  String projectImageLabel(String projectName);

  /// ProjectsPage label for how many projects are found
  ///
  /// In en, this message translates to:
  /// **'{count} projects found.'**
  String projectsFound(int count);

  /// If only one project matches user-set params
  ///
  /// In en, this message translates to:
  /// **'1 project found.'**
  String get oneProjectFound;

  /// For the 'view project' btn
  ///
  /// In en, this message translates to:
  /// **'View project'**
  String get projectView;

  /// For tagging purposes
  ///
  /// In en, this message translates to:
  /// **'Cross-platform'**
  String get projectTypeCrossPlatform;

  /// For tagging purposes
  ///
  /// In en, this message translates to:
  /// **'Mobile app'**
  String get projectTypeMobileApp;

  /// For tagging purposes
  ///
  /// In en, this message translates to:
  /// **'Web app'**
  String get projectTypeWebApp;

  /// A role in a project
  ///
  /// In en, this message translates to:
  /// **'Team lead'**
  String get roleTeamLead;

  /// A role in a project
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get roleDeveloper;

  /// A role in a project
  ///
  /// In en, this message translates to:
  /// **'Designer'**
  String get roleDesigner;

  /// A role in a project
  ///
  /// In en, this message translates to:
  /// **'Illustrator'**
  String get roleIllustrator;

  /// A category to tag with
  ///
  /// In en, this message translates to:
  /// **'Solo'**
  String get categorySolo;

  /// A category to tag with
  ///
  /// In en, this message translates to:
  /// **'Portfolio'**
  String get categoryPortfolio;

  /// A category to tag with
  ///
  /// In en, this message translates to:
  /// **'Accessible'**
  String get categoryAccessible;

  /// A category to tag with
  ///
  /// In en, this message translates to:
  /// **'Wellbeing'**
  String get categoryWellbeing;

  /// Screen reader hint for filter groups: accessibility
  ///
  /// In en, this message translates to:
  /// **'{selected} selected, {total} options'**
  String filterGroupHint(int selected, int total);

  /// Semantic label for the tech stack filter group
  ///
  /// In en, this message translates to:
  /// **'Filter group: Tech stack'**
  String get filterGroupTechStack;

  /// Semantic label for the project type filter group
  ///
  /// In en, this message translates to:
  /// **'Filter group: Project type'**
  String get filterGroupProjectType;

  /// Semantic label for the status filter group
  ///
  /// In en, this message translates to:
  /// **'Filter group: Status'**
  String get filterGroupStatus;

  /// Semantic label for the categories filter group
  ///
  /// In en, this message translates to:
  /// **'Filter group: Categories'**
  String get filterGroupCategories;

  /// Semantic label for the roles filter group
  ///
  /// In en, this message translates to:
  /// **'Filter group: Roles'**
  String get filterGroupRoles;

  /// Label for my BBA
  ///
  /// In en, this message translates to:
  /// **'Studies (BBA, Developing Digital Services)'**
  String get timelineStudiesBBA;

  /// Label for my internship
  ///
  /// In en, this message translates to:
  /// **'Software Engineer Intern, Taigoa Oy'**
  String get timelineWorkInternship;

  /// Label for my year-long stint as a dev at Taigoa
  ///
  /// In en, this message translates to:
  /// **'Product Designer & Developer, Taigoa Oy'**
  String get timelineWorkTaigoa;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get month1;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get month2;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get month3;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get month4;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get month5;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get month6;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get month7;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get month8;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get month9;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get month10;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get month11;

  /// Month name
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get month12;

  /// Semantic label for the contact form
  ///
  /// In en, this message translates to:
  /// **'Contact form'**
  String get contactFormLabel;

  /// Form field validation error message
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get formFieldRequired;

  /// Contact page's title
  ///
  /// In en, this message translates to:
  /// **'Let\'s connect!'**
  String get contactTitle;

  /// Contact page's description
  ///
  /// In en, this message translates to:
  /// **'Interested in my work, or just want to chat?\nReach out, or find me online.'**
  String get contactDescription;

  /// If the user successfully sent a message via the Contact Form
  ///
  /// In en, this message translates to:
  /// **'Thanks for your message! I’ll get back to you soon.'**
  String get contactFormSuccess;

  /// Error message: the user's Contact Form entry did not succeed
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get contactFormError;

  /// Email label
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get contactEmail;

  /// LinkedIn label
  ///
  /// In en, this message translates to:
  /// **'LinkedIn'**
  String get contactLinkedIn;

  /// Contact form's name field title
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get contactFormNameLabel;

  /// Contact form's email field title
  ///
  /// In en, this message translates to:
  /// **'Your email'**
  String get contactFormEmailLabel;

  /// Contact form's message field title
  ///
  /// In en, this message translates to:
  /// **'Your message'**
  String get contactFormMessageLabel;

  /// Send button's label for ContactForm
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get sendLabel;

  /// Contact page's response time info
  ///
  /// In en, this message translates to:
  /// **'I usually respond within 1–3 business days.'**
  String get contactResponseTime;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fi':
      return AppLocalizationsFi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
