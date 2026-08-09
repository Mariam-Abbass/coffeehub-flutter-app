import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// ===========
// GLOBAL DATA 
// ===========

// ✅ Coffees ki list (har coffee ek Map hai)
List<Map<String, dynamic>> coffees = [
  {
    "name": "Espresso",
    "desc": "Strong single shot, thick crema.",
    "price": 3.5,
    "icon": Icons.coffee,
    "color": Color(0xFF4E342E),
  },
  {
    "name": "Cappuccino",
    "desc": "Espresso, steamed milk & foam.",
    "price": 4.5,
    "icon": Icons.coffee_maker,
    "color": Color(0xFF795548),
  },
  {
    "name": "Latte",
    "desc": "Smooth espresso with lots of milk.",
    "price": 4.0,
    "icon": Icons.local_cafe,
    "color": Color(0xFF8D6E63),
  },
  {
    "name": "Mocha",
    "desc": "Chocolate + espresso + milk.",
    "price": 5.0,
    "icon": Icons.emoji_food_beverage,
    "color": Color(0xFF5D4037),
  },
  {
    "name": "Americano",
    "desc": "Espresso diluted with hot water.",
    "price": 3.0,
    "icon": Icons.coffee,
    "color": Color(0xFF6D4C41),
  },
  {
    "name": "Flat White",
    "desc": "Velvety milk over a double shot.",
    "price": 4.2,
    "icon": Icons.local_cafe,
    "color": Color(0xFF6F4E37),
  },
];

// ✅ Detail screen ko jo coffee dikhani hai woh yahan rakhi jati hai
Map<String, dynamic> selectedCoffee = {};

// ✅ Cart — "Add to Cart" ki hui coffees yahan add hoti hain
List<Map<String, dynamic>> cart = [];

// ✅ Logged-in user ki info (profile mein dikhane ke liye)
String userName = "Guest";
String userEmail = "guest@coffeehub.com";

// ✅ Email field ki value yahan aati hai (onChanged se)
String inEmail = "";

// ========
// APP ROOT
// ========
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(), // ✅ app login se shuru hoti hai
    );
  }
}

// ============================================================
// LOGIN SCREEN
// ============================================================
class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✅ Poora background brown gradient
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6F4E37), Color(0xFFA1887F)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [

                // ✅ Logo + app name (upar wala hissa)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 60),
                  child: Column(
                    children: [
                      Icon(Icons.local_cafe, size: 80, color: Colors.white),
                      SizedBox(height: 16),
                      Text(
                        "CoffeeHub",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "freshly brewed for you",
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    ],
                  ),
                ),

                // ✅ White card mein login form (neeche wala hissa)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          "Login",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),

                      // ✅ Email field (onChanged se global mein value)
                      TextField(
                        onChanged: (value) {
                          inEmail = value;
                        },
                        decoration: InputDecoration(
                          labelText: "Email",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      SizedBox(height: 14),

                      // ✅ Password field
                      TextField(
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: "Password",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      SizedBox(height: 22),

                      // ✅ Login button (poori width)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            // ✅ Jo email likhi wahi profile mein set karo
                            if (inEmail.isNotEmpty) {
                              userEmail = inEmail;
                              userName = inEmail.contains("@")
                                  ? inEmail.split("@")[0]
                                  : inEmail;
                            }
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => HomeScreen()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF6F4E37),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: Text("Login", style: TextStyle(fontSize: 16)),
                        ),
                      ),
                      SizedBox(height: 6),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// HOME SCREEN
// ============================================================
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F1EB),

      // ✅ AppBar + profile CircleAvatar
      appBar: AppBar(
        title: Text(
          "CoffeeHub  ☕",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color(0xFF6F4E37),
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfileScreen()),
                );
              },
              // ✅ CircleAvatar (radius, backgroundColor, child)
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: Color(0xFF6F4E37)),
              ),
            ),
          ),
        ],
      ),

      // ✅ SafeArea
      body: SafeArea(
        // ✅ ListView — poori screen scroll
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [

            // ✅ Welcome banner (Container + BoxDecoration + gradient)
            Container(
              margin: EdgeInsets.only(bottom: 20),
              padding: EdgeInsets.all(20),
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [Color(0xFF6F4E37), Color(0xFFA1887F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Good Morning ☀️",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Grab your favorite coffee",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // ✅ Section title (Row + mainAxisAlignment)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Our Menu",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Icon(Icons.grid_view, color: Color(0xFF6F4E37)),
              ],
            ),
            SizedBox(height: 12),

            // ✅ GridView.builder (gridDelegate + crossAxisCount)
            // Menu grid mein hai — har item tap par detail kholta hai
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: coffees.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (context, index) {
                // ✅ Card (elevation, color)
                return Card(
                  elevation: 3,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: InkWell(
                    onTap: () {
                      selectedCoffee = coffees[index];
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => DetailScreen()),
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 34,
                            backgroundColor: coffees[index]["color"],
                            child: Icon(coffees[index]["icon"],
                                color: Colors.white, size: 32),
                          ),
                          SizedBox(height: 10),
                          Text(
                            coffees[index]["name"],
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "\$${coffees[index]["price"]}",
                            style: TextStyle(
                              color: Color(0xFF6F4E37),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// DETAIL SCREEN
// ============================================================
class DetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F1EB),
      appBar: AppBar(
        title: Text(selectedCoffee["name"]),
        backgroundColor: Color(0xFF6F4E37),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ✅ Stack + Positioned (image ke upar "Popular" badge)
              Center(
                child: Stack(
                  children: [
                    Container(
                      height: 220,
                      width: 220,
                      decoration: BoxDecoration(
                        color: selectedCoffee["color"],
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(
                          selectedCoffee["icon"],
                          size: 110,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.star, size: 16, color: Colors.white),
                            SizedBox(width: 4),
                            Text(
                              "Popular",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24),

              // ✅ Naam + price ek Row mein
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    selectedCoffee["name"],
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "\$${selectedCoffee["price"]}",
                    style: TextStyle(
                      fontSize: 22,
                      color: Color(0xFF6F4E37),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12),
              Text(
                selectedCoffee["desc"],
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),

              SizedBox(height: 40),

              // ✅ ElevatedButton (onPressed) + showDialog(AlertDialog)
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    cart.add(selectedCoffee); // ✅ cart mein add
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("Order Confirmed"),
                          content: Text(
                            "${selectedCoffee["name"]} has been added to your cart.",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text("OK"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF6F4E37),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  ),
                  child: Text("Add to Cart"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// PROFILE SCREEN  (sirf My Cart aur Logout)
// ============================================================
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F1EB),
      appBar: AppBar(
        title: Text("Profile"),
        backgroundColor: Color(0xFF6F4E37),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Column(
          children: [

            // ✅ Profile header — ab logged-in user ki info dikhati hai
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 30),
              color: Color(0xFF6F4E37),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person,
                        size: 50, color: Color(0xFF6F4E37)),
                  ),
                  SizedBox(height: 12),
                  Text(
                    userName, // ✅ global user name
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    userEmail, // ✅ global user email
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            SizedBox(height: 12),

            // ✅ My Cart option
            Card(
              color: Colors.white,
              margin: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: ListTile(
                leading: Icon(Icons.shopping_cart, color: Color(0xFF6F4E37)),
                title: Text("My Cart"),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CartScreen()),
                  );
                },
              ),
            ),

            // ✅ Logout option
            Card(
              color: Colors.white,
              margin: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: ListTile(
                leading: Icon(Icons.logout, color: Color(0xFF6F4E37)),
                title: Text("Logout"),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  // ✅ Sari screens hata ke wapas Login par
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                    (route) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// CART SCREEN  (added coffees + total + remove)
// ============================================================
class CartScreen extends StatefulWidget {
  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // ✅ Total nikalne wala helper
  double _getTotal() {
    double total = 0;
    for (int i = 0; i < cart.length; i++) {
      total += cart[i]["price"];
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F1EB),
      appBar: AppBar(
        title: Text("My Cart"),
        backgroundColor: Color(0xFF6F4E37),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        // ✅ Agar cart khali hai to message, warna list
        child: cart.isEmpty
            ? Center(
                child: Text(
                  "Your cart is empty",
                  style: TextStyle(fontSize: 16, color: Colors.black45),
                ),
              )
            : Column(
                children: [
                  // ✅ ListView.builder — cart ke items
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.all(12),
                      itemCount: cart.length,
                      itemBuilder: (context, index) {
                        return Card(
                          color: Colors.white,
                          margin: EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: cart[index]["color"],
                              child: Icon(cart[index]["icon"],
                                  color: Colors.white),
                            ),
                            title: Text(cart[index]["name"]),
                            subtitle: Text("\$${cart[index]["price"]}"),
                            // ✅ Remove button
                            trailing: IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  cart.removeAt(index);
                                });
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // ✅ Total dikhane wala box
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20),
                    color: Color(0xFF6F4E37),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Total",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "\$${_getTotal().toStringAsFixed(2)}",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}