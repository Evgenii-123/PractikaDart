import 'dart:convert';
import 'dart:io';

// Класс вещи, которая хранится в шкафу
class Item {
  final String name;
  final String color;

  Item({required this.name, required this.color});

  // Ручная конвертация объекта в Map
  Map<String, dynamic> toJson() => {
        'name': name,
        'color': color,
      };
}

// Класс шкафа
class Wardrobe {
  final String material;
  final List<Item> items;

  Wardrobe({required this.material, required this.items});

  // Ручная конвертация объекта в Map
  Map<String, dynamic> toJson() => {
        'material': material,
        'items': items.map((item) => item.toJson()).toList(),
      };

  // Метод сохранения состояния шкафа в JSON-файл
  Future<void> saveToFile(String filePath) async {
    final file = File(filePath);
    // jsonEncode автоматически вызывает метод toJson() у переданного объекта
    final jsonString = jsonEncode(this.toJson());
    await file.writeAsString(jsonString);
    print('Состояние шкафа (Задание 1) успешно сохранено в $filePath');
  }
}



// import 'dart:convert';
// import 'dart:io';
// import 'package:json_annotation/json_annotation.dart';

// // Указываем имя генерируемого файла (генератор создаст его сам)
// part 'wardrobe_serializable.g.dart';

// @JsonSerializable()
// class SerializableItem {
//   final String name;
//   final String color;

//   SerializableItem({required this.name, required this.color});

//   // Фабрика для создания объекта из Map (требуется библиотекой)
//   factory SerializableItem.fromJson(Map<String, dynamic> json) => 
//       _$SerializableItemFromJson(json);

//   // Метод для генерации Map
//   Map<String, dynamic> toJson() => _$SerializableItemToJson(this);
// }

// @JsonSerializable(explicitToJson: true) // explicitToJson нужен для вложенных списков объектов
// class SerializableWardrobe {
//   final String material;
//   final List<SerializableItem> items;

//   SerializableWardrobe({required this.material, required this.items});

//   factory SerializableWardrobe.fromJson(Map<String, dynamic> json) => 
//       _$SerializableWardrobeFromJson(json);

//   Map<String, dynamic> toJson() => _$SerializableWardrobeToJson(this);

//   // Метод сохранения в файл
//   Future<void> saveToFile(String filePath) async {
//     final file = File(filePath);
//     final jsonString = jsonEncode(toJson());
//     await file.writeAsString(jsonString);
//     print('Состояние шкафа (Задание 2) успешно сохранено в $filePath');
//   }
// }



// import 'dart:convert';
// import 'dart:io';

// // --- ЗАДАНИЕ 3: Состояния машины ---
// enum CarState {
//   stop('Стоп'),
//   turnLeft('Поворот налево'),
//   turnRight('Поворот направо'),
//   moveForward('Движение вперед'),
//   accelerate('Разгон');

//   final String description;
//   const CarState(this.description);
// }

// // --- ЗАДАНИЕ 4: Базовый класс и реализации логгеров ---

// // Абстрактный базовый класс логгера
// abstract class BaseLogger {
//   final String filePath;
//   BaseLogger(this.filePath);

//   // Метод, который должны реализовать наследники
//   Future<void> logStateChange({
//     required DateTime timestamp,
//     required CarState previousState,
//     required CarState currentState,
//   });
// }

// // Первая реализация: Запись в текстовый файл (.txt)
// class TextLogger extends BaseLogger {
//   TextLogger(super.filePath);

//   @override
//   Future<void> logStateChange({
//     required DateTime timestamp,
//     required CarState previousState,
//     required CarState currentState,
//   }) async {
//     final file = File(filePath);
//     // Форматируем строку лога по условию задания
//     final logRecord = '[${timestamp.toIso8601String()}] '
//         'Предыдущее состояние: ${previousState.description} -> '
//         'Текущее состояние: ${currentState.description}\n';
    
//     // Дописываем строку в конец файла (mode: FileMode.append)
//     await file.writeAsString(logRecord, mode: FileMode.append);
//   }
// }

// // Вторая реализация: Запись в JSON-файл (.json)
// class JsonLogger extends BaseLogger {
//   JsonLogger(super.filePath);

//   @override
//   Future<void> logStateChange({
//     required DateTime timestamp,
//     required CarState previousState,
//     required CarState currentState,
//   }) async {
//     final file = File(filePath);
//     List<dynamic> logsList = [];

//     // Если файл уже существует и не пустой, сначала читаем старые логи
//     if (await file.exists() && (await file.readAsString()).isNotEmpty) {
//       try {
//         logsList = jsonDecode(await file.readAsString()) as List<dynamic>;
//       } catch (e) {
//         // Если файл поврежден, начнем с чистого списка
//         logsList = [];
//       }
//     }

//     // Создаем новую запись
//     final newLog = {
//       'timestamp': timestamp.toIso8601String(),
//       'previous_state': previousState.description,
//       'current_state': currentState.description,
//     };

//     // Добавляем запись в список и перезаписываем файл целиком
//     logsList.add(newLog);
//     await file.writeAsString(jsonEncode(logsList));
//   }
// }

// // --- ЗАДАНИЕ 3 и 4: Класс Машина ---
// class Car {
//   CarState _state = CarState.stop; // Начальное состояние
//   BaseLogger _logger; // Текущий используемый логгер

//   Car({required BaseLogger logger}) : _logger = logger;

//   // Возможность динамически менять реализацию логгера
//   set logger(BaseLogger newLogger) {
//     _logger = newLogger;
//   }

//   CarState get state => _state;

//   // Метод для изменения состояния машины
//   Future<void> changeState(CarState newState) async {
//     if (_state == newState) return; // Если состояние не изменилось, ничего не делаем

//     final oldState = _state;
//     _state = newState;

//     // Вызываем логгер через интерфейс базового класса
//     await _logger.logStateChange(
//       timestamp: DateTime.now(),
//       previousState: oldState,
//       currentState: _state,
//     );
//   }
// }






// void main() async {
//   // --- Проверка Задания 1 ---
//   final item1 = Item(name: 'Футболка', color: 'Красная');
//   final item2 = Item(name: 'Джинсы', color: 'Синие');
//   final wardrobe1 = Wardrobe(material: 'Дуб', items: [item1, item2]);
//   await wardrobe1.saveToFile('wardrobe_manual.json');

//   // --- Проверка Заданий 3 и 4 ---
//   print('\nТестирование машины и логгеров...');
  
//   // 1. Создаем машину с Текстовым логгером
//   final textLogger = TextLogger('car_logs.txt');
//   final myCar = Car(logger: textLogger);

//   print('Двигаем машину (пишем в TXT)...');
//   await myCar.changeState(CarState.moveForward);
//   await myCar.changeState(CarState.turnLeft);
//   await myCar.changeState(CarState.accelerate);

//   // 2. Меняем логгер на ходу на JSON логгер
//   final jsonLogger = JsonLogger('car_logs.json');
//   myCar.logger = jsonLogger;

//   print('Двигаем машину (пишем в JSON)...');
//   await myCar.changeState(CarState.turnRight);
//   await myCar.changeState(CarState.stop);

//   print('Все логи успешно записаны в файлы car_logs.txt и car_logs.json');
// }
