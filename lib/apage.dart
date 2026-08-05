import 'package:azure_luxe/bn.dart';
import 'package:azure_luxe/home.dart';
import 'package:azure_luxe/multiroleloginpage.dart';
import 'package:flutter/material.dart';

class Apage extends StatefulWidget {
  const Apage({super.key});

  @override
  State<Apage> createState() => _ApageState();
}

class _ApageState extends State<Apage> {
  final PageController _pageController =PageController(initialPage: 0);
  int currentIndex =0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Color(0xFFF0F8FF),
      appBar:AppBar(
        backgroundColor:Color(0xFFF0F8FF) ,
        actions: [
          TextButton(onPressed: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>MultiRoleLoginPage()));
          },
          style: TextButton.styleFrom(
            foregroundColor:Color(0xFF1E3A5F),
          ),
           child: Text('Skip',style: TextStyle(color: Color(0xFF1E3A5F),fontSize: 20,),))
        ],
      ),
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          PageView(
            onPageChanged: (int page) {
              setState(() {
                currentIndex =page;
              });
            },
            controller: _pageController,
            children: [
              
              createpage(
                image:'assets/mbeauti.jpg' ,
                title: 'Explore The Unexplored',
                descritption: 'Discover the most beautiful places\nin the world that you have never seen before.',
              ),
               createpage(
                image:'assets/hluxury.jpg' ,
                title: 'Luxury Stays',
                descritption: 'Book the most suitable premium\naccommodations for your travels at the best rates.',
              ),
               createpage(
                image:'assets/travel.jpg' ,
                title: 'Start Your Journey',
                descritption: 'Make your dream travels a reality\nwith Azure Luxe.',
              ),
              
            ],
          ),
          Positioned(
            bottom: 80,
            left: 30,
            child: Row(
              children: _buildIndicator(),
            ),),
            Positioned(
              bottom: 60,
              right: 30,
              child: Container(
                child: IconButton(onPressed: (){
                  setState(() {
                    if(currentIndex <2){
                      currentIndex++;
                      if(currentIndex <3){
                        _pageController.nextPage(duration: Duration(milliseconds: 300),
                         curve:Curves.easeIn);
                      }
                    }
                    else{
                      Navigator.pushReplacement(context, 
                      MaterialPageRoute(builder: (context)=>MultiRoleLoginPage ()));
                    }
                  });
                },
                 icon: Icon(Icons.arrow_forward_ios,size: 24,color:Colors.white,)),
                 padding: EdgeInsets.all(4),
                 decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:Color(0xFF1E3A5F) ,
                 ),
              ),),
        ],
      ),
      
    );
  }
 Widget _indicator(bool isActive){
  return AnimatedContainer(duration: Duration(milliseconds: 300),
  height: 10,
  width: isActive ? 20 : 8,
  margin: EdgeInsets.only(right: 5),
  decoration: BoxDecoration(
    color:Color(0xFF1E3A5F) ,
    borderRadius: BorderRadius.circular(5),

  ),
  );
}
List<Widget> _buildIndicator(){
  List<Widget> indicators = [];
  for(int i=0;i<3;i++){
    if(currentIndex ==i){
      indicators.add(_indicator(true));
    }
    else{
      indicators.add(_indicator(false));
    }
  }
  return indicators;
} 
}
class createpage extends StatelessWidget {
  final String image;
  final String title;
  final String descritption;
  const createpage({
    super.key, required this.image, required this.title, required this.descritption,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 15,right: 15,bottom: 100),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 270,
          child: Image.asset(image),),
          SizedBox(height: 5,),
          Text(title,
          textAlign: TextAlign.center,
          style: TextStyle(color: Color(0xFF1E3A5F),
          fontSize: 30,
          fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5,),
          Text(descritption,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 17,
            fontWeight: FontWeight.w400
          ),
          ),
          
        ],
      ),
    );
  }
}
