/// Category Name Helper - Translate category IDs to Indonesian names
class CategoryNameHelper {
  /// Get Indonesian name for category ID
  static String getIndonesianName(String categoryId) {
    // Extract category name from ID (format: "income_salary" or "expense_food")
    final parts = categoryId.split('_');
    if (parts.length < 2) return categoryId;

    final categoryKey = parts[1];

    // Category name mapping (English to Indonesian)
    const categoryNames = {
      // Income categories
      'salary': 'Gaji',
      'bonus': 'Bonus',
      'investment': 'Investasi',
      'business': 'Bisnis',
      'freelance': 'Freelance',
      'gift': 'Hadiah',
      'other': 'Lainnya',

      // Expense categories
      'food': 'Makanan',
      'transport': 'Transportasi',
      'shopping': 'Belanja',
      'entertainment': 'Hiburan',
      'health': 'Kesehatan',
      'education': 'Pendidikan',
      'bills': 'Tagihan',
      'utilities': 'Utilitas',
      'rent': 'Sewa',
      'insurance': 'Asuransi',
      'groceries': 'Belanjaan',
      'clothing': 'Pakaian',
      'beauty': 'Kecantikan',
      'sports': 'Olahraga',
      'travel': 'Perjalanan',
      'pets': 'Hewan Peliharaan',
      'charity': 'Amal',
      'gifts': 'Hadiah',
      'subscriptions': 'Langganan',
      'maintenance': 'Perawatan',
    };

    return categoryNames[categoryKey] ?? _capitalize(categoryKey);
  }

  /// Capitalize first letter
  static String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  /// Get category display name with fallback
  static String getDisplayName(String categoryId, {String? fallback}) {
    try {
      return getIndonesianName(categoryId);
    } catch (e) {
      return fallback ?? categoryId;
    }
  }
}
