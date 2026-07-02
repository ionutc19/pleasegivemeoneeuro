import 'dart:convert';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';

class ThankYouLetterService {
  static const String _usedIndicesKey = 'used_letter_indices';

  static const List<String> _templates = [
    "Dear {name}, you just made someone's day a whole lot brighter. One euro, infinite gratitude. Thank you for believing in this little project.",
    "{name}, I don't have fancy words for this, just a huge thank you. You didn't have to, but you did. That means everything.",
    "Breaking news: {name} just single-handedly saved this app from a life of quiet despair. Okay, maybe not, but it sure feels that way. Thank you!",
    "To {name}: somewhere out there, a tiny digital high-five is being sent your way. Thanks for the euro, and for the smile that came with it.",
    "{name}, your euro just bought one coffee's worth of pure joy over here. Thank you for being kind when you didn't have to be.",
    "Dear {name}, small gestures build big things. This one meant a lot. Thank you, truly, from the bottom of this humble app.",
    "{name}, you are officially my favorite kind of person: the generous kind. Thank you for the euro and for the good vibes.",
    "A wise person once said 'every euro counts.' That wise person was probably broke, but {name}, you helped anyway. Thank you.",
    "{name}, thank you. Not just for the euro, but for taking two seconds out of your day to make mine better.",
    "Dear {name}, this is your official receipt for one (1) euro and an unlimited supply of appreciation. Thank you!",
    "{name}, you just proved that kindness is still very much alive. Thank you for the euro and for restoring a little faith in humanity.",
    "To the legend known as {name}: thank you. Your generosity has been logged, appreciated, and will be remembered fondly.",
    "{name}, somewhere a tiny developer is doing a happy dance right now. Thank you for the euro, seriously.",
    "Dear {name}, you didn't just give a euro, you gave a boost of motivation that money can't usually buy. Thank you.",
    "{name}, thank you for the euro. If gratitude were currency, you'd be getting a very generous return right now.",
    "To {name}: this message is 100% powered by your kindness. Thank you for fueling the mission, one euro at a time.",
    "Dear {name}, thank you. You made a small, simple choice to be generous, and it did not go unnoticed.",
    "{name}, you just donated a euro to a cause with a very specific and honest goal: getting one euro. Mission accomplished, thanks to you.",
    "To {name}: thank you for your generosity. May your day be as good to you as you just were to this app.",
    "{name}, thank you. This little app now has one more reason to believe good things happen when good people show up.",
    "Dear {name}, thank you for the euro and for the reminder that small acts of kindness still matter, a lot.",
    "{name}, you have officially been added to the very exclusive club of People Who Made Someone Smile Today. Thank you.",
    "To {name}: thank you. Your euro is now framed in spirit, hung proudly on the wall of this app's heart.",
    "Dear {name}, thank you for choosing generosity today. It didn't go unnoticed, and it won't be forgotten.",
    "{name}, thank you from the bottom of this app's little digital heart. You gave a euro and got back a whole lot of gratitude.",
  ];

  Future<String> nextLetter(String displayName) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_usedIndicesKey);
    List<int> used;
    try {
      used = raw == null
          ? <int>[]
          : (jsonDecode(raw) as List<dynamic>).map((e) => e as int).toList();
    } catch (_) {
      used = <int>[];
    }

    if (used.length >= _templates.length) {
      used = <int>[];
    }

    final available = List<int>.generate(_templates.length, (i) => i)
        .where((i) => !used.contains(i))
        .toList();
    final index = available[Random().nextInt(available.length)];

    used.add(index);
    await prefs.setString(_usedIndicesKey, jsonEncode(used));

    final name = displayName.trim().isEmpty ? 'friend' : displayName.trim();
    return _templates[index].replaceAll('{name}', name);
  }
}
