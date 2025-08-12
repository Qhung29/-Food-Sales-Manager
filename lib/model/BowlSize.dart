enum BowlSize { lon, nho }

extension BowlSizeLabel on BowlSize {
  String get label {
    switch (this) {
      case BowlSize.lon: return 'Tô lớn';
      case BowlSize.nho: return 'Tô nhỏ';
    }
  }

  int get extraPrice {
    switch (this) {
      case BowlSize.nho: return 0;
      case BowlSize.lon: return 5000; // Ví dụ thêm 5k cho tô lớn
    }
  }
}
