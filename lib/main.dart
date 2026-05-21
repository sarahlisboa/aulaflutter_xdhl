import 'package:flutter/material.dart';

const List<String> list = <String>['One', 'Two', 'Three', 'Four'];

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          //define o titulo do app
          title: const Text('Cadastrar-se no PetShop'),
          //centraliza o titulo
          centerTitle: true,
          //muda a cor do background
          backgroundColor: Color.fromRGBO(243, 70, 177, 0.667),
           //adicionar botões de ação antes do título
          leading:
          IconButton(onPressed: () {}, icon:const Icon(Icons.menu),),
          actions:[
            IconButton(onPressed: () {} , icon:const Icon(Icons.dining) ),
            IconButton(onPressed: () {} , icon:const Icon(Icons.no_food) ),
          ]
        ),
        body: Center(
          child:SizedBox(
  height: 600, // Limita a altura
  width:400 , 
  child:  Column(
           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            spacing: 20.0, 
           children:<Widget>[ 
            const Text('Informe os dados abaixo para fazer o cadastro'),
            //TextFormField é uma caixa texto para entrada de dados 
            //Pode ser decoradpo para ficar mais bonito visualmente
            TextFormField(
                decoration: const InputDecoration(
                  icon:  Icon(Icons.person),
                  hintText: 'Nome do bichano',
                  labelText: 'Nome do pet',
          ),
        ),
         //o const é solicitado ´pois ainda não há tratamento
              const TextField(
              decoration:  InputDecoration(
                
              icon: Icon(Icons.phone),
              //inclui uma borda no elemento
              border: OutlineInputBorder(),
              hintText: 'Informe um Telefone',
              labelText: 'Telefone'
              
            ),
          ),        
          //ambos os Text tem funcionalidades similares,
          //o FormField disponibiliza mais recursos
          ElevatedButton(onPressed:(){
            
          }, child: const Text('Enviar')),
         Image.asset(
      'IMG/gatinhos.png',width: 320,height: 320,),

  ]),
    )
      ),
    )
    );
    
  }
}
