import 'package:objectbox/objectbox.dart';

@Entity()
class AppPreferencesModel {
  @Id(assignable: true)
  int id;

  int themeModeIndex; // 0 = system, 1 = light, 2 = dark
  int aestheticStyleIndex; // 0 = glassmorphism, 1 = neumorphism
  int colorSchemeId;

  AppPreferencesModel({
    this.id = 1,
    this.themeModeIndex = 1, // Default Light
    this.aestheticStyleIndex = 0, // Default Glassmorphism
    this.colorSchemeId = 1, // Default Blue
  });
}
