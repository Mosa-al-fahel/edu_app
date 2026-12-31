import 'package:hive_ce_flutter/hive_flutter.dart';

class HiveServices<T> {
  Future<Box<T>> initialBox(String boxName) async {
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box(boxName);
    } else {
      return await Hive.openBox(boxName);
    }
  }

  Future<List<T>> getElements(String boxName) async {
    final box = await initialBox(boxName);
    return box.values.toList();
  }

  Future<void> storeListElements(String boxName, List<T> elements) async {
    final box = await initialBox(boxName);
    await box.addAll(elements);
  }

  Future<void> storeElement(String boxName, T element) async {
    final box = await initialBox(boxName);
    await box.add(element);
  }

  Future<void> putElement(String boxName, String elementKey, T element) async {
    final box = await initialBox(boxName);

    await box.put(elementKey, element);
    print(
      " here is the box values ${box.values.toList()} +++++++++++++++++++++xxxxxxxxxxxxxxxxxxxxxxx++++++ ${box.values.length} ",
    );
  }

  Future<T?> getElement(String boxName, String elementKey) async {
    final box = await initialBox(boxName);
    print(
      " here is the box values ${box.values.toList()}  ${box.values.length} ",
    );
    return box.get(elementKey);
  }

  Future<void> deleteElement(String boxName, String elementKey) async {
    final box = await initialBox(boxName);
    await box.delete(elementKey);
  }

  Future<void> clearBox(String boxName) async {
    final box = await initialBox(boxName);
    await box.clear();
  }
}
