import 'package:material_ui/material_ui.dart';

class Samplepage extends StatefulWidget {
  const Samplepage({super.key});

  @override
  State<Samplepage> createState() => _SamplepageState();
}

class _SamplepageState extends State<Samplepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.black,
            elevation: 0,
            actions: [
              IconButton(
                color: Colors.black,
                icon: const Icon(Icons.cameraswitch_rounded),
                onPressed: (){},
              ),
              IconButton(
                color: Colors.black,
                icon: Icon(Icons.flashlight_off_rounded),
                onPressed: (){},
              ),
            ],
          ),
      body: Container(margin: EdgeInsets.only(top: 200),child: Column(
        children: [
          Stack(
            children: [
              Container(width: 300,height: 300,color: Colors.transparent,),
              Container(width: 300,height: 300,color: Colors.transparent,),
              Positioned(
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: [
                    CircleAvatar(radius: 30,backgroundColor: Colors.black,),
                    Text("Scan QR Code"),
                    Text("For Attendance in club")
                  ],),
                ),
              ),

            ],
          )
        ],),)
      ,
    );
  }
}
