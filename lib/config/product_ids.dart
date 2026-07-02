class ProductIds {
  ProductIds._();

  static const String donationOneEuro = 'donation_1_euro';
  static const String wallOfFameLifetime = 'wall_of_fame_lifetime_2_euro';

  static const Set<String> consumable = {donationOneEuro};
  static const Set<String> nonConsumable = {wallOfFameLifetime};
  static const Set<String> all = {donationOneEuro, wallOfFameLifetime};
}
