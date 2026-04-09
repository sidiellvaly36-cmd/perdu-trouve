import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const LostFoundApp());
}

class LostFoundApp extends StatelessWidget {
  const LostFoundApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Perdu - Trouvé',
      theme: ThemeData(
        fontFamily: 'Arial',
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomePage(),
    );
  }
}

// ==========================
// قاعدة بيانات مؤقتة للتطبيق
// ==========================
class AppData {
  static List<Map<String, dynamic>> lostItems = [
    {
      "name": "Clé",
      "owner": "Ahmed",
      "phone": "22222222",
      "image": "https://cdn-icons-png.flaticon.com/512/483/483947.png",
      "isLocal": false,
    },
    {
      "name": "Sac",
      "owner": "Ali",
      "phone": "33333333",
      "image": "https://cdn-icons-png.flaticon.com/512/2331/2331970.png",
      "isLocal": false,
    },
    {
      "name": "Clés",
      "owner": "Sidi",
      "phone": "44444444",
      "image": "https://cdn-icons-png.flaticon.com/512/483/483947.png",
      "isLocal": false,
    },
    {
      "name": "Portefeuille",
      "owner": "Omar",
      "phone": "55555555",
      "image": "https://cdn-icons-png.flaticon.com/512/2331/2331940.png",
      "isLocal": false,
    },
    {
      "name": "Téléphone",
      "owner": "Sidi",
      "phone": "67676776",
      "image": "https://cdn-icons-png.flaticon.com/512/15/15874.png",
      "isLocal": false,
    },

    {
      "name": "Sac",
      "owner": "Ali",
      "phone": "33333333",
      "image": "https://cdn-icons-png.flaticon.com/512/2331/2331970.png",
      "isLocal": false,
    },

    {
      "name": "Sac",
      "owner": "Ali",
      "phone": "33333333",
      "image": "https://cdn-icons-png.flaticon.com/512/2331/2331970.png",
      "isLocal": false,
    },

    {
      "name": "Sac",
      "owner": "Ali",
      "phone": "33333333",
      "image": "https://cdn-icons-png.flaticon.com/512/2331/2331970.png",
      "isLocal": false,
    },

    {
      "name": "Sac",
      "owner": "Ali",
      "phone": "33333333",
      "image": "https://cdn-icons-png.flaticon.com/512/2331/2331970.png",
      "isLocal": false,
    },

    {
      "name": "Sac",
      "owner": "Ali",
      "phone": "33333333",
      "image": "https://cdn-icons-png.flaticon.com/512/2331/2331970.png",
      "isLocal": false,
    },

    {
      "name": "Sac",
      "owner": "Ali",
      "phone": "33333333",
      "image": "https://cdn-icons-png.flaticon.com/512/2331/2331970.png",
      "isLocal": false,
    },

    {
      "name": "Sac",
      "owner": "Ali",
      "phone": "33333333",
      "image": "https://cdn-icons-png.flaticon.com/512/2331/2331970.png",
      "isLocal": false,
    },
  ];
}

// ==========================
// Bottom Navigation موحد
// ==========================
class CustomBottomBar extends StatelessWidget {
  final int selectedIndex;

  const CustomBottomBar({super.key, required this.selectedIndex});

  void _goToPage(BuildContext context, int index) {
    Widget page;

    switch (index) {
      case 0:
        page = const HelpPage();
        break;
      case 1:
        page = const NotificationsPage();
        break;
      default:
        page = const HomePage();
    }

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => page),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75,
      decoration: const BoxDecoration(
        color: Color(0xFFE1F5FE),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          GestureDetector(
            onTap: () => _goToPage(context, 0),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: selectedIndex == 0
                    ? const Color(0xFF1976D2)
                    : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.help_outline,
                color: selectedIndex == 0 ? Colors.white : Colors.blue,
                size: 30,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => _goToPage(context, 1),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: selectedIndex == 1
                    ? const Color(0xFF1976D2)
                    : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.notifications_none,
                color: selectedIndex == 1 ? Colors.white : Colors.blue,
                size: 30,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => _goToPage(context, 2),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: selectedIndex == 2
                    ? const Color(0xFF1976D2)
                    : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.home,
                color: selectedIndex == 2 ? Colors.white : Colors.blue,
                size: 28,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================
// الصفحة الرئيسية
// ==========================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FBFF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            children: [
              const SizedBox(height: 70),

              ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.15),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Image.asset('assets/logo.png', fit: BoxFit.cover),
                ),
              ),

              const SizedBox(height: 40),

              const Text(
                "Perdu - Trouvé",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1565C0),
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Retrouvez facilement vos objets perdus",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 68,
                child: ElevatedButton(
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LostItemsPage(),
                      ),
                    );
                    setState(() {});
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1976D2),
                    foregroundColor: Colors.white,
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26),
                    ),
                  ),
                  child: const Text(
                    "Perdu",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 68,
                child: ElevatedButton(
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddFoundPage(),
                      ),
                    );
                    setState(() {});
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 49, 183, 245),
                    foregroundColor: Colors.white,
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26),
                    ),
                  ),
                  child: const Text(
                    "Trouvé",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const Spacer(),

              const Padding(
                padding: EdgeInsets.only(bottom: 20),
                child: Text(
                  "Application simple pour objets perdus et trouvés",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: Colors.black45),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================
// صفحة المفقودات (نفس Scroll + Refresh لكن شكل Grid)
// ==========================
class LostItemsPage extends StatefulWidget {
  const LostItemsPage({super.key});

  @override
  State<LostItemsPage> createState() => _LostItemsPageState();
}

class _LostItemsPageState extends State<LostItemsPage> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _mainScrollController = ScrollController();

  List<Map<String, dynamic>> filteredItems = [];

  @override
  void initState() {
    super.initState();
    filteredItems = List.from(AppData.lostItems);
  }

  Future<void> _refreshPage() async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (!mounted) return;

    setState(() {
      filteredItems = AppData.lostItems.where((item) {
        return item["name"].toString().toLowerCase().contains(
          _searchController.text.toLowerCase(),
        );
      }).toList();
    });
  }

  void _filterSearch(String query) {
    setState(() {
      filteredItems = AppData.lostItems.where((item) {
        return item["name"].toString().toLowerCase().contains(
          query.toLowerCase(),
        );
      }).toList();
    });
  }

  Widget _buildImage(Map<String, dynamic> item) {
    if (item["isLocal"] == true) {
      return Image.file(File(item["image"]), fit: BoxFit.contain);
    } else {
      return Image.network(item["image"], fit: BoxFit.contain);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _mainScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    filteredItems = AppData.lostItems.where((item) {
      return item["name"].toString().toLowerCase().contains(
        _searchController.text.toLowerCase(),
      );
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _refreshPage,
          displacement: 20,
          strokeWidth: 2,
          color: const Color(0xFF1976D2),
          backgroundColor: Colors.white,
          child: CustomScrollView(
            controller: _mainScrollController,
            physics: const ClampingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(
                              Icons.arrow_back_ios_new,
                              color: Color(0xFF1565C0),
                            ),
                          ),
                          const Spacer(),
                          const Text(
                            "المفقودات",
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1565C0),
                            ),
                          ),
                          const Spacer(),
                          const SizedBox(width: 40),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE1F5FE),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: TextField(
                          controller: _searchController,
                          onChanged: _filterSearch,
                          decoration: const InputDecoration(
                            hintText: "Recherche",
                            border: InputBorder.none,
                            prefixIcon: Icon(Icons.search, color: Colors.blue),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),
                  ],
                ),
              ),

              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final item = filteredItems[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                LostItemDetailPage(item: item),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7FBFF),
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.08),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFE3F2FD),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(22),
                                    topRight: Radius.circular(22),
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(18.0),
                                  child: _buildImage(item),
                                ),
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(22),
                                  bottomRight: Radius.circular(22),
                                ),
                              ),
                              child: Text(
                                item["name"],
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }, childCount: filteredItems.length),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 18,
                    mainAxisSpacing: 18,
                    childAspectRatio: 0.78,
                  ),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 20)),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomBar(selectedIndex: 2),
    );
  }
}

// ==========================
// صفحة تفاصيل المفقود
// ==========================
class LostItemDetailPage extends StatefulWidget {
  final Map<String, dynamic> item;

  const LostItemDetailPage({super.key, required this.item});

  @override
  State<LostItemDetailPage> createState() => _LostItemDetailPageState();
}

class _LostItemDetailPageState extends State<LostItemDetailPage> {
  Widget _buildDetailImage() {
    if (widget.item["isLocal"] == true) {
      return Image.file(File(widget.item["image"]), fit: BoxFit.contain);
    } else {
      return Image.network(widget.item["image"], fit: BoxFit.contain);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FBFF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF1565C0)),
        title: const Text("Détail", style: TextStyle(color: Color(0xFF1565C0))),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            Container(
              height: 260,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFE3F2FD),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Padding(
                padding: const EdgeInsets.all(25.0),
                child: _buildDetailImage(),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              widget.item["name"],
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1565C0),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Nom : ${widget.item["owner"]}",
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 10),
            Text(
              "Téléphone : ${widget.item["phone"]}",
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================
// صفحة إضافة مفقود / trouvé
// ==========================
class AddFoundPage extends StatefulWidget {
  const AddFoundPage({super.key});

  @override
  State<AddFoundPage> createState() => _AddFoundPageState();
}

class _AddFoundPageState extends State<AddFoundPage> {
  final TextEditingController objectController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  File? selectedImage;

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        selectedImage = File(picked.path);
      });
    }
  }

  void publishItem() {
    if (objectController.text.isEmpty ||
        nameController.text.isEmpty ||
        phoneController.text.isEmpty ||
        selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez remplir tous les champs")),
      );
      return;
    }

    AppData.lostItems.insert(0, {
      "name": objectController.text,
      "owner": nameController.text,
      "phone": phoneController.text,
      "image": selectedImage!.path,
      "isLocal": true,
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Objet ajouté avec succès")));

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LostItemsPage()),
    );
  }

  @override
  void dispose() {
    objectController.dispose();
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FBFF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF1565C0)),
        title: const Text(
          "أضف مفقود",
          style: TextStyle(color: Color(0xFF1565C0)),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(
                color: const Color(0xFFE1F5FE),
                borderRadius: BorderRadius.circular(25),
              ),
              child: selectedImage != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: Image.file(selectedImage!, fit: BoxFit.cover),
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.add_a_photo,
                          size: 55,
                          color: Colors.blue,
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: pickImage,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1976D2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text(
                            "Ajouter une image",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
            ),

            const SizedBox(height: 25),

            TextField(
              controller: objectController,
              decoration: InputDecoration(
                labelText: "Description de l'objet trouvé",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              maxLines: 3,
            ),

            const SizedBox(height: 20),

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Nom",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "Numéro de téléphone",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: publishItem,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF29B6F6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  "Publier",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================
// صفحة الإشعارات
// ==========================
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FBFF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF1565C0)),
        title: const Text(
          "الإشعارات",
          style: TextStyle(color: Color(0xFF1565C0)),
        ),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          "ليس لديك أي إشعار",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black54,
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomBar(selectedIndex: 1),
    );
  }
}

// ==========================
// صفحة المساعدة
// ==========================
class HelpPage extends StatefulWidget {
  const HelpPage({super.key});

  @override
  State<HelpPage> createState() => _HelpPageState();
}

class _HelpPageState extends State<HelpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FBFF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF1565C0)),
        title: const Text("Aide", style: TextStyle(color: Color(0xFF1565C0))),
        centerTitle: true,
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.support_agent, size: 90, color: Color(0xFF1976D2)),
              SizedBox(height: 30),
              Text(
                "Si vous avez un problème avec notre application,\nil vous suffit de contacter l’un des numéros suivants :",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                  height: 1.7,
                ),
              ),
              SizedBox(height: 40),
              Text(
                "31086803",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1565C0),
                ),
              ),
              SizedBox(height: 20),
              Text(
                "34200063",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1565C0),
                ),
              ),
              SizedBox(height: 20),
              Text(
                "36189617",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1565C0),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomBar(selectedIndex: 0),
    );
  }
}
