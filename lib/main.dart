import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyScreen(),
    );
  }
}

// تحويل الشاشة هنا إلى StatefulWidget
class MyScreen extends StatefulWidget {
  const MyScreen({Key? key}) : super(key: key);

  @override
  State<MyScreen> createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
  // هنا يمكنك تعريف المتغيرات التي ستتغير قيمتها أثناء تشغيل التطبيق
   double _totalBalance = 12400.0;
   List <Map<String,dynamic>> operations=[
    {"type": "عملية إيداع", "amount": 500},
    {"type": "عملية سحب", "amount": 500}
   ];


  double _minas_balance = 500;
  double _plus_balance = 500;



  void plus_balance(){
    setState(() {
      _totalBalance+=_plus_balance;
    
    operations.insert(0,{"type": "عملية إيداع", "amount": _plus_balance.toStringAsFixed(0)});
    });
  }
  void minas_balance(){
    setState(() {
      _totalBalance-=_minas_balance;
      operations.insert(0,{"type": "عملية سحب", "amount": _minas_balance.toStringAsFixed(0)});
    });
    
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bank account",style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),),
        leading: IconButton(onPressed: (){}, icon: const Icon(Icons.sort_outlined)),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){}, icon: const Icon(Icons.account_balance_wallet_outlined)),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 30,),
          Container(
            width: 300,height: 100,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 182, 178, 178),
              borderRadius: BorderRadius.circular(50),
              boxShadow:[BoxShadow(
                color: Colors.grey,
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3), // changes position of shadow
              ),] 
            ),
            child: Center(
              child:Column(
                children: [
                  SizedBox(height: 20,),
                  Text(
                "\$${_totalBalance.toStringAsFixed(2)}",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w700,
              ),),
              Text("balance ")
              ],
              )
              
            ),
          ),
          SizedBox(height: 20,),
          Container(
            height: 80,
            width: 300,
            decoration: BoxDecoration(
              color: const Color.fromARGB(200, 255, 255, 255),
              borderRadius: BorderRadius.circular(50),
              boxShadow:[BoxShadow(
                color: Colors.grey,
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3), // changes position of shadow
              ),] 
            ),
            
            child: Center(
              child: Column(
                children: [
                  Text("\$قيمة الإيداع  $_plus_balance"),

                  Slider(
            value: _plus_balance,
            min: 10,
            max: 1000,
            divisions:99,
            onChanged: (value) {
             setState(() {
               _plus_balance=value;
             }); 
            },
          ),
                ]
                
              ),
            ),
          ),
          
          SizedBox(height: 20,),
          Container(
            height: 80,
            width: 300,
            decoration: BoxDecoration(
              color: const Color.fromARGB(200, 255, 255, 255),
              borderRadius: BorderRadius.circular(50),
              boxShadow:[BoxShadow(
                color: Colors.grey,
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3), // changes position of shadow
              ),] 
            ),
            
            child: Center(
              child: Column(
                children: [
                  Text("قيمة السحب $_minas_balance\$"),

                  Slider(
            value: _minas_balance,
            min: 10,
            max: 1000,
            divisions:99,
            onChanged: (value) {
             setState(() {
               _minas_balance=value;
             }); 
            },
          ),
                ]
                
              ),
            ),
          ),
          
          SizedBox(height: 50,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
  // تحديد درجة انحناء الحواف لتناسب الكونتينر بالداخل
  borderRadius: BorderRadius.circular(15), 
  
  // الحدث الذي يتم تنفيذه عند الضغط على الزر
  onTap:plus_balance,
  
  // التموج ولون الضغط (اختياري للتخصيص)
  splashColor: const Color.fromARGB(255, 1, 209, 11).withOpacity(0.3),
  highlightColor: Colors.transparent, 

  child: Container(
    padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 9, 224, 38), // لون خلفية الزر
      borderRadius: BorderRadius.circular(15), // حواف دائرية
      boxShadow: [
        BoxShadow(
          color: Colors.blue.withOpacity(0.4),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Text(
      'أودع مبلغ \$ ${_plus_balance.toStringAsFixed(0)}',
      style: const TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
      textAlign: TextAlign.center,
    ),
  ),
),

SizedBox(width: 20,),
InkWell(
  // تحديد درجة انحناء الحواف لتناسب الكونتينر بالداخل
  borderRadius: BorderRadius.circular(15), 
  
  // الحدث الذي يتم تنفيذه عند الضغط على الزر
  onTap:minas_balance,
  
  // التموج ولون الضغط (اختياري للتخصيص)
  splashColor: const Color.fromARGB(255, 1, 209, 11).withOpacity(0.3),
  highlightColor: Colors.transparent, 

  child: Container(
    padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
    decoration: BoxDecoration(
      color: Colors.red, // لون خلفية الزر
      borderRadius: BorderRadius.circular(15), // حواف دائرية
      boxShadow: [
        BoxShadow(
          color: Colors.blue.withOpacity(0.4),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child:  Text(
      "اسحب مبلغ \$${_minas_balance.toStringAsFixed(0)}",
      style: TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
      textAlign: TextAlign.center,
    ),
  ),
),

              ],
          ),

          SizedBox(height: 30,),
          Container(
            width:150,
            
            decoration: BoxDecoration(
              color: const Color.fromARGB(216, 248, 247, 247),
              borderRadius:BorderRadius.circular(20),
              boxShadow: [BoxShadow(
                color: Colors.grey,
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3), // changes position of shadow
              ),] 
            ),
            child:Center(
            child: Text("سجل العمليات ",style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w600,
              fontStyle: FontStyle.italic
            ),),
          )),
          SizedBox(height: 25,),
          Expanded(

            child: 
          ListView.separated(
            itemCount: operations.length,
            separatorBuilder: (context, index) {
                return const Divider(
                    color: Color(0xffced4da), // لون الخط الفاصل (رمادي خفيف)
                    thickness: 1.0,           // سمك الخط بكسل
                    height: 20.0,             // المساحة الكلية المحجوزة للفاصل (تباعد عمودي)
                    indent: 16.0,             // مسافة فارغة بادئة من اليمين
                    endIndent: 16.0,          // مسافة فارغة بادئة من اليسار
    );
  },
            itemBuilder: (context, index) {
              final operation = operations[index];
              return Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: operation['type'] == 'عملية إيداع' ? Colors.green : Colors.red,
                      radius: 20,
                      child: operation['type'] == 'عملية إيداع' ? Icon(Icons.arrow_upward, color: Colors.white,size: 30) : Icon(Icons.arrow_downward, color: Colors.white,size: 30,),
                    
                    ),
                    SizedBox(width: 20,),
                    Text("${operation['type'] == 'عملية إيداع' ? 'عملية إيداع' : 'عملية سحب'}: \$${operation['amount']}"),
                ],)
                
              
              
              );
            },
            
          ))
          
        ],
      ),
    );
  }
}

