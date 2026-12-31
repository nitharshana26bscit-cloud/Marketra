import 'package:material_ui/material_ui.dart';

import '../../features/auth/domain/user_account.dart';
import '../../features/disputes/domain/dispute_record.dart';
import '../../features/legal_tips/data/legal_tips_data.dart';
import '../../features/legal_tips/domain/legal_tip.dart';
import '../../features/rights/data/legal_topics_data.dart';
import '../../features/rights/domain/basic_right.dart';
import '../../features/rights/domain/legal_topic.dart';
import '../security/password_hasher.dart';

/// In-memory application state for accounts, saved topics, and disputes.
class AppState extends ChangeNotifier {
  final Map<String, UserAccount> _accountsByEmail = {};
  UserAccount? _currentUser;

  UserAccount? get currentUser => _currentUser;

  /// Registers a new account, hashing [password] with a random salt.
  ///
  /// Throws a [StateError] if [email] is already registered.
  UserAccount registerAccount({
    required String name,
    required String email,
    required String password,
  }) {
    final normalizedEmail = email.trim().toLowerCase();
    if (_accountsByEmail.containsKey(normalizedEmail)) {
      throw StateError('An account with this email already exists.');
    }

    final now = DateTime.now();
    final account = UserAccount(
      id: 'u_${now.microsecondsSinceEpoch}',
      name: name.trim(),
      email: normalizedEmail,
      passwordHash: PasswordHasher.hashPassword(password),
      createdAt: now,
    );

    _accountsByEmail[normalizedEmail] = account;
    _currentUser = account;
    notifyListeners();
    return account;
  }

  void signOut() {
    _currentUser = null;
    notifyListeners();
  }

  String _guestDisplayName = 'Citizen User';
  bool _darkMode = false;
  bool _largeTextEnabled = false;
  bool _legalAlertsEnabled = true;
  String _preferredLanguage = 'English';

  String get displayName => _currentUser?.name ?? _guestDisplayName;
  bool get darkMode => _darkMode;
  bool get largeTextEnabled => _largeTextEnabled;
  bool get legalAlertsEnabled => _legalAlertsEnabled;
  String get preferredLanguage => _preferredLanguage;
  bool get isTamil => _preferredLanguage == 'Tamil';

  /// Updates the signed-in user's name and email, or the guest display name.
  ///
  /// Throws a [StateError] if changing to an email already used by another account.
  void updateProfile({
    required String name,
    String? email,
  }) {
    final trimmedName = name.trim();
    if (_currentUser == null) {
      _guestDisplayName = trimmedName;
      notifyListeners();
      return;
    }

    final current = _currentUser!;
    final nextEmail = (email ?? current.email).trim().toLowerCase();
    if (nextEmail != current.email && _accountsByEmail.containsKey(nextEmail)) {
      throw StateError('An account with this email already exists.');
    }

    final updated = current.copyWith(name: trimmedName, email: nextEmail);
    if (nextEmail != current.email) {
      _accountsByEmail.remove(current.email);
    }
    _accountsByEmail[nextEmail] = updated;
    _currentUser = updated;
    notifyListeners();
  }

  void setDarkMode(bool value) {
    _darkMode = value;
    notifyListeners();
  }

  void setLargeTextEnabled(bool value) {
    _largeTextEnabled = value;
    notifyListeners();
  }

  void setLegalAlertsEnabled(bool value) {
    _legalAlertsEnabled = value;
    notifyListeners();
  }

  void setPreferredLanguage(String language) {
    _preferredLanguage = language;
    notifyListeners();
  }

  /// Verifies [email] and [password] against the stored salted hash.
  ///
  /// Throws a [StateError] with a helpful message if credentials do not match.
  UserAccount loginWithEmailAndPassword({
    required String email,
    required String password,
  }) {
    final normalizedEmail = email.trim().toLowerCase();
    final account = _accountsByEmail[normalizedEmail];
    if (account == null ||
        !PasswordHasher.verifyPassword(password, account.passwordHash)) {
      throw StateError(
        'Incorrect email or password. Please check your details or create an account.',
      );
    }

    _currentUser = account;
    notifyListeners();
    return account;
  }
  final Set<String> _savedTopicIds = {'zero_fir'};
  final Set<String> _savedTipIds = {};
  final Map<String, OfficialSource> _savedReferences = {};

  final List<DisputeRecord> _disputes = [
    const DisputeRecord(
      id: 'd1',
      title: 'Delayed E-Commerce Refund',
      platform: 'Online Marketplace',
      amountInr: 2499,
      dateLabel: '18 Dec 2026',
      status: DisputeStatus.open,
      notes: 'Returned defective headphones; refund pending past 7 days.',
    ),
    const DisputeRecord(
      id: 'd2',
      title: 'Unauthorized UPI Debit',
      platform: 'UPI Payment App',
      amountInr: 1500,
      dateLabel: '10 Dec 2026',
      status: DisputeStatus.escalated,
      notes: 'Reported to 1930 cyber helpline and bank grievance cell.',
    ),
  ];

  List<LegalTopic> get savedTopics {
    return kLegalCategories
        .expand((category) => category.topics)
        .where((topic) => _savedTopicIds.contains(topic.id))
        .toList();
  }

  List<LegalTip> get savedTips {
    return kLegalTips.where((tip) => _savedTipIds.contains(tip.id)).toList();
  }

  List<OfficialSource> get savedReferences =>
      List.unmodifiable(_savedReferences.values);

  int get savedCount =>
      _savedTopicIds.length + _savedTipIds.length + _savedReferences.length;

  bool isTopicSaved(String topicId) => _savedTopicIds.contains(topicId);

  bool isTipSaved(String tipId) => _savedTipIds.contains(tipId);

  bool isReferenceSaved(String url) => _savedReferences.containsKey(url);

  void toggleSavedTopic(String topicId) {
    if (_savedTopicIds.contains(topicId)) {
      _savedTopicIds.remove(topicId);
    } else {
      _savedTopicIds.add(topicId);
    }
    notifyListeners();
  }

  void toggleSavedTip(String tipId) {
    if (_savedTipIds.contains(tipId)) {
      _savedTipIds.remove(tipId);
    } else {
      _savedTipIds.add(tipId);
    }
    notifyListeners();
  }

  void toggleSavedReference(OfficialSource source) {
    if (_savedReferences.containsKey(source.url)) {
      _savedReferences.remove(source.url);
    } else {
      _savedReferences[source.url] = source;
    }
    notifyListeners();
  }

  List<DisputeRecord> get disputes => List.unmodifiable(_disputes);

  int get disputeCount => _disputes.length;

  void addDispute({
    required String title,
    required String platform,
    required int amountInr,
    required String notes,
  }) {
    final now = DateTime.now();
    final dateLabel = '${now.day} ${_monthShort(now.month)} ${now.year}';
    _disputes.insert(
      0,
      DisputeRecord(
        id: 'd_${now.microsecondsSinceEpoch}',
        title: title,
        platform: platform,
        amountInr: amountInr,
        dateLabel: dateLabel,
        status: DisputeStatus.open,
        notes: notes,
      ),
    );
    notifyListeners();
  }

  void cycleDisputeStatus(String id) {
    final index = _disputes.indexWhere((d) => d.id == id);
    if (index == -1) return;

    final current = _disputes[index].status;
    final next = switch (current) {
      DisputeStatus.open => DisputeStatus.escalated,
      DisputeStatus.escalated => DisputeStatus.resolved,
      DisputeStatus.resolved => DisputeStatus.open,
    };
    _disputes[index] = _disputes[index].copyWith(status: next);
    notifyListeners();
  }

  void removeDispute(String id) {
    _disputes.removeWhere((d) => d.id == id);
    notifyListeners();
  }

  static String _monthShort(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }
}

/// InheritedNotifier providing [AppState] to the widget tree.
class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState appState,
    required super.child,
  }) : super(notifier: appState);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'No AppStateScope found in widget tree');
    return scope!.notifier!;
  }
}
