import 'package:fitness_tracker/constants/colors.dart';
import 'package:fitness_tracker/data/sheduled_data.dart';
import 'package:fitness_tracker/widgets/custom_card.dart';
import 'package:flutter/material.dart';

class SheduledWidget extends StatelessWidget {
  const SheduledWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final sheduleData = SheduledData();
    return Column(

      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Text("Sheduled",style: TextStyle(
         fontSize: 16,
         fontWeight:FontWeight.w500,
         color: secondaryColor,


        ),
        
        ),

        SizedBox(

          height: 12,
        ),
        // show the sheduled data

        for(var index = 0; index < sheduleData.sheduledtasks.length; index ++)
        Padding(padding: EdgeInsetsGeometry.symmetric(vertical: 5
        
        ),
        child: CustomCard(

          color: limeColor,
          
          child:  Row(

            mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(sheduleData.sheduledtasks[index].title,
                style: TextStyle(
                
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: secondaryColor
                ),
                ),
                 Text(sheduleData.sheduledtasks[index].date,
                style: TextStyle(
                
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: greycolor,
                ),
                ),
              ],
            ),
              Icon(Icons.alarm,color: greycolor,),




          ],
        ),

        
        
        ),
       
        
        ),
       
      ],
    );
  }
}
