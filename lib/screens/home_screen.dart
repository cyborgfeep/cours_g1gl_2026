import 'package:cours_g1gl_2026/models/option.dart';
import 'package:cours_g1gl_2026/models/transaction.dart';
import 'package:cours_g1gl_2026/screens/scan_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isVisible = true;

  var format = DateFormat.yMd('fr');
  void setVisible() {
    setState(() {
      isVisible = !isVisible;
    });
  }

  bool isMinus(TransactionType t) {
    switch (t) {
      case TransactionType.envoi:
      case TransactionType.paiement:
      case TransactionType.retrait:
        return true;
      default:
        return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.deepPurpleAccent,
            leading: IconButton(
              onPressed: () {},
              icon: Icon(Icons.settings, color: Colors.white),
            ),
            expandedHeight: 120,
            flexibleSpace: FlexibleSpaceBar(
              title: InkWell(
                onTap: () {
                  setVisible();
                },
                child: Row(
                  mainAxisAlignment: .center,
                  mainAxisSize: .min,
                  children: [
                    Text(
                      isVisible ? '10.000F' : '••••••••',
                      style: GoogleFonts.acme(
                        color: Colors.white,
                        fontSize: 26,
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(
                      isVisible ? Icons.visibility_off : Icons.visibility,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
              centerTitle: true,
            ),
            pinned: true,
          ),
          SliverToBoxAdapter(
            child: Container(
              height: 2000,
              color: Colors.deepPurpleAccent,
              child: Stack(
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 100),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(25),
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ScanScreen(),
                            ),
                          );
                        },
                        child: Container(
                          height: 220,
                          margin: EdgeInsets.symmetric(horizontal: 60),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(25),
                            image: DecorationImage(
                              image: AssetImage('assets/images/bg.png'),
                              fit: BoxFit.cover,
                              colorFilter: ColorFilter.mode(
                                Colors.black.withValues(alpha: .2),
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                          child: Center(
                            child: Container(
                              height: 180,
                              width: 170,
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Column(
                                children: [
                                  SizedBox(
                                    width: 135,
                                    child: PrettyQrView.data(data: 'Hello Isi'),
                                  ),
                                  SizedBox(height: 5),
                                  Row(
                                    mainAxisAlignment: .center,
                                    children: [
                                      Icon(Icons.camera_alt, size: 20),
                                      SizedBox(width: 5),
                                      Text(
                                        'Scanner',
                                        style: GoogleFonts.dmSans(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: ClampingScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                        ),
                        itemCount: Option.optionList.length,
                        padding: EdgeInsets.only(top: 40),
                        itemBuilder: (context, index) {
                          return optionWidget(o: Option.optionList[index]);
                        },
                      ),
                      Divider(thickness: 8, color: Colors.grey.shade300),
                      ListView.builder(
                        shrinkWrap: true,
                        itemCount: Transaction.transList.length,
                        padding: EdgeInsets.only(top: 15),
                        physics: ClampingScrollPhysics(),
                        itemBuilder: (context, index) {
                          Transaction t = Transaction.transList[index];

                          var dateString = format.format(t.tDate);
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: .start,
                              children: [
                                Row(
                                  mainAxisAlignment: .spaceBetween,
                                  children: [
                                    Text(
                                      '${t.type == TransactionType.envoi
                                          ? 'À '
                                          : t.type == TransactionType.reception
                                          ? 'De '
                                          : ''}${t.title}',
                                      style: GoogleFonts.dmSans(
                                        color: Colors.deepPurpleAccent,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                    Text(
                                      '${isMinus(t.type) ? '-' : ''}${t.amount} F',
                                      style: GoogleFonts.dmSans(
                                        color: Colors.deepPurpleAccent,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 5),
                                Text(
                                  dateString,
                                  style: GoogleFonts.dmSans(
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget optionWidget({required Option o}) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: o.color.withValues(alpha: .2),
            borderRadius: BorderRadius.circular(45),
          ),
          child: Icon(o.icon, size: 45, color: o.color),
        ),
        SizedBox(height: 3),
        Text(
          o.title,
          style: GoogleFonts.dmSans(fontWeight: FontWeight.w500, fontSize: 16),
        ),
      ],
    );
  }
}
