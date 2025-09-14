import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../firebase_options.dart';

class FirebaseService {
  static FirebaseService? _instance;
  static FirebaseService get instance => _instance ??= FirebaseService._();
  
  FirebaseService._();

  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  /// Inicializa o Firebase de forma segura
  Future<void> initialize() async {
    if (_isInitialized) {
      print('🔥 FIREBASE: Já inicializado, pulando...');
      return;
    }

    try {
      print('🔥 FIREBASE: Iniciando inicialização...');
      
      // Verificar se já existe uma instância do Firebase
      if (Firebase.apps.isNotEmpty) {
        print('✅ FIREBASE: Firebase já estava inicializado');
        _isInitialized = true;
        return;
      }

      // Inicializar com configurações específicas da plataforma
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      
      _isInitialized = true;
      print('✅ FIREBASE: Inicializado com sucesso!');
      
      // Testar serviços básicos
      await _testServices();
      
    } catch (e) {
      print('❌ FIREBASE: Erro na inicialização: $e');
      print('❌ FIREBASE: Tipo: ${e.runtimeType}');
      
      // Se for um FirebaseException, log mais detalhado
      if (e is FirebaseException) {
        print('❌ FIREBASE: Código: ${e.code}');
        print('❌ FIREBASE: Mensagem: ${e.message}');
      }
      
      _isInitialized = false;
      rethrow;
    }
  }

  /// Testa os serviços do Firebase após inicialização
  Future<void> _testServices() async {
    try {
      // Teste Firebase Auth
      final auth = FirebaseAuth.instance;
      print('✅ FIREBASE: Auth service disponível');
      
      // Teste Firestore
      final firestore = FirebaseFirestore.instance;
      print('✅ FIREBASE: Firestore service disponível');
      
      // Teste de conectividade (sem falhar se não conseguir conectar)
      try {
        await firestore.collection('_health_check').limit(1).get();
        print('✅ FIREBASE: Conectividade com Firestore OK');
      } catch (e) {
        print('⚠️ FIREBASE: Conectividade limitada, mas serviços disponíveis');
      }
      
    } catch (e) {
      print('⚠️ FIREBASE: Alguns serviços podem não estar disponíveis: $e');
    }
  }

  /// Obtém instância do Firebase Auth
  FirebaseAuth get auth {
    if (!_isInitialized) {
      throw Exception('Firebase não foi inicializado. Chame FirebaseService.initialize() primeiro.');
    }
    return FirebaseAuth.instance;
  }

  /// Obtém instância do Firestore
  FirebaseFirestore get firestore {
    if (!_isInitialized) {
      throw Exception('Firebase não foi inicializado. Chame FirebaseService.initialize() primeiro.');
    }
    return FirebaseFirestore.instance;
  }

  /// Verifica se o usuário está autenticado
  bool get isAuthenticated => _isInitialized && auth.currentUser != null;

  /// Obtém o usuário atual
  User? get currentUser => _isInitialized ? auth.currentUser : null;
}
