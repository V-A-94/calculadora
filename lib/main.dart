import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora', //Título de la app
      theme: ThemeData(
        useMaterial3: true, //Se usa un estilo visual moderno
      ),
      home: const CalculadoraWidget(),
    );
  }
}
//Pantalla donde se encuentran los botones y números
class CalculadoraWidget extends StatefulWidget {
  const CalculadoraWidget({super.key});

  @override
  State<CalculadoraWidget> createState() => _CalculadoraWidgetState();
}

class _CalculadoraWidgetState extends State<CalculadoraWidget> {
  //Variables de estado
  String _pantalla = '0'; //Valor visible en la pantalla 
  String _numeroActual = ''; //Cifra que se está escribiendo
  double _num1 = 0; //Primer operando
  double _num2 = 0; //Segundo operando
  String _operador = ''; //Operador seleccionado 

//procesador de entrada
  void _presionarBoton(String textoBoton) {
    //Se actualiza la interfaz con los nuevos datos
    setState(() {
      if (textoBoton == 'AC') {
        //El operador AC borra toda la memoria, dejando la pantalla en blanco
        _pantalla = '0';
        _numeroActual = '';
        _num1 = 0;
        _num2 = 0;
        _operador = '';
      } else if (textoBoton == '+' || textoBoton == '−' || textoBoton == '×' || textoBoton == '÷') {
        //Se guarda la operación a realizar (+,-,x,÷)
        _num1 = double.tryParse(_pantalla) ?? 0;
        _operador = textoBoton;
        _numeroActual = '';
      } else if (textoBoton == '.') {
        //Si se presiona el operador punto, se añade el decimal si el número no tiene uno aún
        if (!_numeroActual.contains('.')) {
          _numeroActual += textoBoton;
          _pantalla = _numeroActual;
        }
      } else if (textoBoton == '+/-') {
        //El operador signo invierte el signo del número
        if (_pantalla != '0') {
          if (_pantalla.startsWith('-')) {
            _pantalla = _pantalla.substring(1);
          } else {
            _pantalla = '-$_pantalla';
          }
          _numeroActual = _pantalla;
        }
      } else if (textoBoton == '%') {
        //Al seleccionar este operador, se toma el número, y se divide entre 100 
        double val = (double.tryParse(_pantalla) ?? 0) / 100;
        _pantalla = val.toString();
        _numeroActual = _pantalla;
      } else if (textoBoton == '=') {
        //La función de este operador es evaluar la operación guardada y calcular el resultado 
        if (_operador.isNotEmpty) {
          _num2 = double.tryParse(_pantalla) ?? 0;
          //Se ejecuta la operación dependiendo del símbolo matemático guardado
          if (_operador == '+') _pantalla = (_num1 + _num2).toString(); //Suma
          if (_operador == '−') _pantalla = (_num1 - _num2).toString(); //Resta
          if (_operador == '×') _pantalla = (_num1 * _num2).toString(); //Multiplicación
          if (_operador == '÷') {
            _pantalla = _num2 == 0 ? 'Error' : (_num1 / _num2).toString(); //Divisón, donde se muestra error en caso de ser entre 0
          }
          
          //Se quita el .0 en caso de que el número sea entero
          if (_pantalla.endsWith('.0')) {
            _pantalla = _pantalla.substring(0, _pantalla.length - 2);
          }
          
          _operador = ''; //Limpia el símbolo usado
          _numeroActual = _pantalla; //Se deja el resultado listo para seguir operando
        }
      } else {
        // Se agrega el dígito presionado a la cifra que se está escribiendo para formar la cifra completa
        if (_numeroActual == '0' && textoBoton != '.') {
          _numeroActual = textoBoton;
        } else {
          _numeroActual += textoBoton;
        }
        _pantalla = _numeroActual;
      }
    });
  }

  //Paleta de colores
  final Color colorBg = const Color(0xFF1A1A2E); //Fondo general
  final Color colorScreen = const Color(0xFF16213E); //Fondo de pantalla numérica
  final Color colorBtnDark = const Color(0xFF0F3460); //Botón estándar
  final Color colorBtnRed = const Color(0xFFFF5C5C); //Color para AC, +/-, y %

  //Helper para crear botones rectangulares
  Widget _buildBotonRectangular(String texto, Color textColor, Color bgColor, {bool esGradiente = false}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0), //Se define una separación de 6 píxeles
        child: InkWell(
          onTap: () => _presionarBoton(texto), //Envía el texto del botón al procesador lógico
          borderRadius: BorderRadius.circular(16),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16), //Aquí se da la forma de rectángulo redondeado
              color: esGradiente ? null : bgColor,
              gradient: esGradiente
                  ? const LinearGradient(
                      colors: [Color(0xFFE94560), Color(0xFFFF6B6B)], //Gradiente de color para los operadores +,-,×,÷,=
                      begin: Alignment.bottomRight,
                      end: Alignment.topLeft,
                    )
                  : null,
            ),
            alignment: Alignment.center,
            child: Text(
              texto,
              style: GoogleFonts.readexPro(
                color: textColor,
                fontSize: 28,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  //Helper para el botón 0
  Widget _buildBotonCero() {
    return Expanded(
      flex: 2, //Toma el doble de espacio horizontal
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: InkWell(
          onTap: () => _presionarBoton('0'),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16), //Mismo borde redondeado que los demás
              color: colorBtnDark,
            ),
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(left: 32),
            child: Text(
              '0',
              style: GoogleFonts.readexPro(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

//Se construye la interfaz visual de la app
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorBg, //Color de fondo
      appBar: AppBar(
        backgroundColor: colorBg,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Calculadora",
          style: GoogleFonts.readexPro(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            //Sección de la pantalla donde se visualizan los números y cálculos
            Expanded(
              flex: 1,
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: colorScreen,
                  borderRadius: BorderRadius.circular(24), //Bordes de la pantalla
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _operador.isNotEmpty ? '${_num1.toString().replaceAll(RegExp(r'\.0$'), '')} $_operador' : '',
                      style: GoogleFonts.inter(color: const Color(0xFF8892B0), fontSize: 24),
                    ), //Operación en progreso
                    const SizedBox(height: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _pantalla, //Resultado o cifra actual
                        style: GoogleFonts.readexPro(
                          color: Colors.white,
                          fontSize: 64,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            //Se forma el teclado, definiendo la distribución de los botones
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          _buildBotonRectangular('AC', colorBtnRed, colorBtnDark),
                          _buildBotonRectangular('+/-', colorBtnRed, colorBtnDark),
                          _buildBotonRectangular('%', colorBtnRed, colorBtnDark),
                          _buildBotonRectangular('÷', Colors.white, Colors.transparent, esGradiente: true),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _buildBotonRectangular('7', Colors.white, colorBtnDark),
                          _buildBotonRectangular('8', Colors.white, colorBtnDark),
                          _buildBotonRectangular('9', Colors.white, colorBtnDark),
                          _buildBotonRectangular('×', Colors.white, Colors.transparent, esGradiente: true),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _buildBotonRectangular('4', Colors.white, colorBtnDark),
                          _buildBotonRectangular('5', Colors.white, colorBtnDark),
                          _buildBotonRectangular('6', Colors.white, colorBtnDark),
                          _buildBotonRectangular('−', Colors.white, Colors.transparent, esGradiente: true),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _buildBotonRectangular('1', Colors.white, colorBtnDark),
                          _buildBotonRectangular('2', Colors.white, colorBtnDark),
                          _buildBotonRectangular('3', Colors.white, colorBtnDark),
                          _buildBotonRectangular('+', Colors.white, Colors.transparent, esGradiente: true),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _buildBotonCero(),
                          _buildBotonRectangular('.', Colors.white, colorBtnDark),
                          _buildBotonRectangular('=', Colors.white, Colors.transparent, esGradiente: true),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}