import 'package:sawa/features/conversation/domain/entity/message_entity.dart';

import '../../../../core/utils/enums/message_update_type.dart';

class MessageUpdateEntity {
  final MessageUpdateType type;
  final MessageEntity message;

  MessageUpdateEntity({required this.type, required this.message});
}
