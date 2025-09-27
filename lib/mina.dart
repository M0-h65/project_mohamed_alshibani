import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login & CRUD List',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        textTheme: GoogleFonts.cairoTextTheme(Theme.of(context).textTheme),
        // You can use GoogleFonts.tajawalTextTheme or GoogleFonts.notoSansArabicTextTheme for other Arabic fonts
      ),
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: LoginScreen(),
      ),
    );
  }
}

// =================== شاشة تسجيل الدخول ===================
class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  String? error;

  void login() {
    if (usernameController.text == 'user' &&
        passwordController.text == '1234') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen(username: usernameController.text)),
      );
    } else {
      setState(() => error = "بيانات الدخول غير صحيحة");
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal[200]!, Colors.white],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Center(
            child: SingleChildScrollView(
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                ),
                elevation: 8,
                margin: EdgeInsets.symmetric(horizontal: 32),
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 40,
                        child: Icon(Icons.person, size: 50, color: Colors.white),
                        backgroundColor: Colors.teal,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'مرحباً بك 👋',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal[800]),
                      ),
                      SizedBox(height: 24),
                      TextField(
                        controller: usernameController,
                        style: TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          labelText: 'اسم المستخدم',
                          labelStyle: TextStyle(color: Colors.teal),
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person),
                        ),
                      ),
                      SizedBox(height: 16),
                      TextField(
                        controller: passwordController,
                        style: TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          labelText: 'كلمة المرور',
                          labelStyle: TextStyle(color: Colors.teal),
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.lock),
                        ),
                        obscureText: true,
                      ),
                      SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: login,
                        child: Text('تسجيل الدخول'),
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 48),
                          shape: StadiumBorder(),
                        ),
                      ),
                      if (error != null)
                        Padding(
                          padding: EdgeInsets.all(8),
                          child: Text(error!,
                              style: TextStyle(color: Colors.red, fontSize: 14)),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
}

// =================== شاشة القائمة مع CRUD ===================
class HomeScreen extends StatefulWidget {
  final String username;
  const HomeScreen({Key? key, required this.username}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> items = ['العنصر الأول', 'العنصر الثاني'];
  final TextEditingController controller = TextEditingController();
  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();

  // إضافة عنصر جديد
  void addItem() {
    controller.clear();
    showDialog(
      context: context,
      builder: (_) => SimpleDialog(
        title: Text('إضافة عنصر'),
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: controller,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(hintText: 'العنصر الجديد', hintStyle: TextStyle(color: Colors.teal)),
              autofocus: true,
            ),
          ),
          ButtonBar(
            alignment: MainAxisAlignment.end,
            children: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('إلغاء')),
              ElevatedButton(
                  onPressed: () {
                    if (controller.text.trim().isNotEmpty) {
                      setState(() {
                        items.add(controller.text.trim());
                        listKey.currentState?.insertItem(items.length - 1);
                      });
                      Navigator.pop(context);
                      showMsg('تمت الإضافة');
                    }
                  },
                  child: Text('إضافة')),
            ],
          ),
        ],
      ),
    );
  }

  // تعديل عنصر
  void editItem(int idx) {
    controller.text = items[idx];
    showDialog(
      context: context,
      builder: (_) => SimpleDialog(
        title: Text('تعديل العنصر'),
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: controller,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(hintText: 'تعديل النص', hintStyle: TextStyle(color: Colors.teal)),
              autofocus: true,
            ),
          ),
          ButtonBar(
            alignment: MainAxisAlignment.end,
            children: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('إلغاء')),
              ElevatedButton(
                  onPressed: () {
                    if (controller.text.trim().isNotEmpty) {
                      setState(() => items[idx] = controller.text.trim());
                      Navigator.pop(context);
                      showMsg('تم التعديل');
                    }
                  },
                  child: Text('حفظ')),
            ],
          ),
        ],
      ),
    );
  }

  // حذف عنصر
  void deleteItem(int idx) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('حذف'),
        content: Text('هل أنت متأكد من الحذف؟'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: Text('إلغاء')),
          ElevatedButton(
              onPressed: () {
                setState(() {
                  String removed = items.removeAt(idx);
                  listKey.currentState?.removeItem(
                    idx,
                    (context, animation) => SizeTransition(
                      sizeFactor: animation,
                      child: buildListTile(removed, idx),
                    ),
                  );
                });
                Navigator.pop(context);
                showMsg('تم الحذف');
              },
              child: Text('حذف')),
        ],
      ),
    );
  }

  // رسالة سريعة
  void showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: Duration(milliseconds: 900)),
    );
  }

  // عنصر القائمة مع أيقونة
  Widget buildListTile(String text, int idx) => Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 2,
        child: ListTile(
          leading: CircleAvatar(
            child: Icon(Icons.list_alt, color: Colors.white),
            backgroundColor: Colors.indigo,
          ),
          title: Text(text),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                  icon: Icon(Icons.edit, color: Colors.orange),
                  onPressed: () => editItem(idx)),
              IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => deleteItem(idx)),
            ],
          ),
        ),
      );

  // تسجيل الخروج
  void logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          elevation: 3,
          title: Text('مرحبا ${widget.username}'),
          actions: [
            IconButton(
              icon: Icon(Icons.logout),
              tooltip: 'تسجيل الخروج',
              onPressed: logout,
            )
          ],
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal[50]!, Colors.white],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            children: [
              SizedBox(height: 12),
              // صورة بروفايل أعلى القائمة
              CircleAvatar(
                radius: 36,
                backgroundImage: AssetImage('assets/profile.png'),
                backgroundColor: Colors.transparent,
              ),
              SizedBox(height: 8),
              Text(
                'قائمة العناصر',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal[800]),
              ),
              SizedBox(height: 8),
              Expanded(
                child: AnimatedList(
                  key: listKey,
                  initialItemCount: items.length,
                  padding: EdgeInsets.all(16),
                  itemBuilder: (ctx, i, animation) => SizeTransition(
                    sizeFactor: animation,
                    child: buildListTile(items[i], i),
                  ),
                ),
              ),
              // شريط سفلي بشكل مميز باستخدام Column
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.teal[400]!, Colors.teal[700]!],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.teal.withOpacity(0.2),
                        blurRadius: 8,
                        offset: Offset(0, -2))
                  ],
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(22)),
                ),
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton.icon(
                      onPressed: addItem,
                      icon: Icon(Icons.add),
                      label: Text('إضافة عنصر جديد'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.teal,
                        shape: StadiumBorder(),
                        minimumSize: Size(double.infinity, 42),
                      ),
                    ),
                    SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        columnIcon(Icons.list_alt, 'العناصر'),
                        columnIcon(Icons.add_circle, 'إضافة'),
                        columnIcon(Icons.logout, 'خروج'),
                      ],
                    ),
                    SizedBox(height: 4),
                  ],
                ),
              ),
            ],
          ),
        ),
      );

  // Widget بسيط لعرض أيقونة مع نص في الشريط السفلي
  Widget columnIcon(IconData icon, String label) => Column(
        children: [
          Icon(icon, color: Colors.white, size: 22),
          Text(label, style: TextStyle(color: Colors.white, fontSize: 12)),
        ],
      );
}