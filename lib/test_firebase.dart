import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

Future<void> testFirebaseConnection() async {
  try {
    print('🔥 TESTE: Inicializando Firebase...');
    
    // Verificar se o Firebase já foi inicializado
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
      print('✅ TESTE: Firebase inicializado com sucesso!');
    } else {
      print('✅ TESTE: Firebase já estava inicializado!');
    }

    print('🔥 TESTE: Testando autenticação...');
    final auth = FirebaseAuth.instance;
    print('✅ TESTE: FirebaseAuth instanciado');

    print('🔥 TESTE: Testando Firestore...');
    final firestore = FirebaseFirestore.instance;
    print('✅ TESTE: Firestore instanciado');

    // Teste de conexão com Firestore (mais seguro)
    print('🔥 TESTE: Testando conexão com Firestore...');
    try {
      await firestore.collection('test').limit(1).get();
      print('✅ TESTE: Conexão com Firestore funcionando!');
    } catch (firestoreError) {
      print('⚠️ TESTE: Firestore não acessível, mas Firebase inicializado: $firestoreError');
    }

    print('🎉 TESTE: Firebase inicializado com sucesso!');
  } catch (e) {
    print('❌ TESTE: Erro no teste do Firebase: $e');
    print('❌ TESTE: Tipo do erro: ${e.runtimeType}');
    
    // Log mais detalhado para debugging
    if (e is FirebaseException) {
      print('❌ TESTE: FirebaseException - Code: ${e.code}, Message: ${e.message}');
    }
    
    rethrow;
  }
}
