import 'package:sawa/core/utils/enums/message_update_type.dart';
import 'package:sawa/features/conversation/data/models/message_model/message_model.dart';

class MessageUpdateModel {
  final MessageModel message;
  final MessageUpdateType type;

  MessageUpdateModel({required this.message, required this.type});
}
