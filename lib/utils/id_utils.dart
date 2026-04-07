import 'dart:math';

class IdUtils {
  static final _rand = Random();

  static String newId() {
    final t = DateTime.now().millisecondsSinceEpoch;
    final r = _rand.nextInt(1 << 32);
    return 'id_${t}_$r';
  }
}

