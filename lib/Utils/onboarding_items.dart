import 'package:flutter/material.dart';

/// The three onboarding pages.
///
/// `title`, `subtitle` and `caption` are the words on the page; `icon` and
/// `gradient` drive the hero card. `image` is the photo URL the card uses when
/// one is available: Firebase Storage answers 402 on this project, so today the
/// card falls back to the gradient and icon. Dropping a working URL in is the
/// only change needed to show photography.
List<Map<String, Object>> pageArr = [
  {
    "title": 'Book a verified pro\nin minutes',
    "subtitle":
        'Pick a service, choose a slot and see the hourly rate before you confirm. Chat with your pro once the booking is accepted.',
    "captionTitle": 'Verified pros',
    "captionBody": 'ID and skill checks before they take jobs',
    "icon": Icons.verified_user_outlined,
    "captionIcon": Icons.shield_outlined,
    "gradient": LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF0A6FC4), Color(0xFF045EA7)],
    ),
    "image": '',
    "imageAsset": 'assets/img/onboarding_1.png',
  },
  {
    "title": 'Plumbers and\nelectricians near you',
    "subtitle":
        'Tell us your area and we show the pros who actually work there, with their rating and hourly rate up front.',
    "captionTitle": 'Upfront hourly rate',
    "captionBody": 'The price is on screen before you confirm',
    "icon": Icons.plumbing_outlined,
    "captionIcon": Icons.payments_outlined,
    "gradient": LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF29A3C9), Color(0xFF0A6FC4)],
    ),
    "image": '',
    "imageAsset": 'assets/img/onboarding_2.png',
  },
  {
    "title": 'Everything in\none chat',
    "subtitle":
        'Talk to your pro, reschedule and keep the receipt. Your bookings and messages stay in one place.',
    "captionTitle": 'Chat with your pro',
    "captionBody": 'Messages open once the booking is accepted',
    "icon": Icons.forum_outlined,
    "captionIcon": Icons.chat_bubble_outline_rounded,
    "gradient": LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF11B5A4), Color(0xFF29A3C9)],
    ),
    "image": '',
    "imageAsset": 'assets/img/onboarding_3.jpg',
  },
];
