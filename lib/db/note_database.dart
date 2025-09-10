import 'package:supabase_flutter/supabase_flutter.dart';

class NotesDatabase {
  final table = Supabase.instance.client.from('table');
//insert
Future<void>createNotes(String content)async{
await table.insert({'content': content});
}
//update
Future<void>updateNotes(dynamic noteId, String content)async{
await table.update({'content': content}).eq('id', noteId);
}

//Delete
Future<void>deleteNotes(dynamic noteId)async{
await table.delete().eq('id', noteId);
}
}