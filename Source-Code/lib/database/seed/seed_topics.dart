import 'seed_topics_personal.dart';
import 'seed_topics_women.dart';
import 'seed_topics_children.dart';
import 'seed_topics_seniors.dart';
import 'seed_topics_workplace.dart';
import 'seed_topics_cyber.dart';
import 'seed_topics_public.dart';
import 'seed_topics_consumer.dart';
import 'seed_topics_road.dart';
import 'seed_topics_emergency.dart';

abstract final class SeedTopics {
  static List<Map<String, Object?>> get all => [
        ...SeedTopicsPersonal.items,
        ...SeedTopicsWomen.items,
        ...SeedTopicsChildren.items,
        ...SeedTopicsSeniors.items,
        ...SeedTopicsWorkplace.items,
        ...SeedTopicsCyber.items,
        ...SeedTopicsPublic.items,
        ...SeedTopicsConsumer.items,
        ...SeedTopicsRoad.items,
        ...SeedTopicsEmergency.items,
      ];
}
