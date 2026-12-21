import 'package:firebase_core/firebase_core.dart';
import 'package:worknest/providers/clientcount.dart';
import 'package:worknest/providers/invoicecount.dart';
import 'package:worknest/providers/projectcount.dart';
import 'firebase_options.dart';
import 'model/import.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final themeProvider = Themeprovider();
  await themeProvider.loadTheme();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themeProvider),
        ChangeNotifierProvider(create: (_) => Clientcount()),
        ChangeNotifierProvider(create: (_) => Projectcount()),
        ChangeNotifierProvider(create: (_) => Invoicecount()),
      ],
      child: const App(),
    ),
  );
}
