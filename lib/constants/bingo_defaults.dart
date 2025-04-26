import 'package:awra_agent/models/credit.dart';
import 'package:awra_agent/models/setting_item.dart';

class BingoDefault {
  static const setting = SettingItem(cartelas: {});

  static final credit = Credit(
    availableCredit: 0,
    cashEarned: 0,
    cashPaid: 0,
    creditHistorys: [],
  );
}
