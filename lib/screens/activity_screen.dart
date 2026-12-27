import 'package:flutter/material.dart';
import '../content/content.dart';

class ActivityScreen extends StatefulWidget { const ActivityScreen({super.key}); @override State<ActivityScreen> createState()=>_ActivityScreenState(); }
class _ActivityScreenState extends State<ActivityScreen> {
  int i=0, stars=0;
  @override Widget build(BuildContext context){
    final a=kotiActivities[i];
    return Scaffold(appBar: AppBar(title: Text('${i+1}/12  ⭐ $stars')), body: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children:[
      Text(a.title, style: const TextStyle(fontSize:30,fontWeight:FontWeight.bold)),
      Text(a.skill, style: const TextStyle(fontSize:17)), const SizedBox(height:20),
      Card(child: Padding(padding: const EdgeInsets.all(24), child: Text(a.prompt, style: const TextStyle(fontSize:24)))),
      const SizedBox(height:16),
      ...a.options.asMap().entries.map((e)=>Padding(padding: const EdgeInsets.only(bottom:10), child: FilledButton(onPressed:()=>_answer(e.key), child:Padding(padding:const EdgeInsets.all(12),child:Text(e.value,style:const TextStyle(fontSize:22))))))
    ])));
  }
  void _answer(int selected){
    final correct=selected==kotiActivities[i].answer;
    if(correct) stars++;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(correct?'✨ Hyvä! Oikein!':'💡 Yritä vielä!')));
    if(i<kotiActivities.length-1) setState(()=>i++); else showDialog(context:context, builder:(_)=>AlertDialog(title:const Text('🎉 Seikkailu valmis!'),content:Text('Sait $stars / 12 tähteä.'),actions:[TextButton(onPressed:()=>Navigator.popUntil(context,(r)=>r.isFirst),child:const Text('HOME'))]));
  }
}
