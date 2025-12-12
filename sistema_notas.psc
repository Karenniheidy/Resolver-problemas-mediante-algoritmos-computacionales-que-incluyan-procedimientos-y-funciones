// Situación problema: Diseñar un algoritmo que simule un sistema de notas utilizando funciones y procedimientos. Simular las notas obtenidas
// en la materia de programación. La cantidad total de notas por cada alumno es de 3.
 
// Debe incluir:

// Procedimiento: Mostrar menú

// Procedimiento: Leer las notas de 5 alumnos
// Función: Calcular promedio
// Función: Determinar si ganó o perdió (promedio >= 3)
// Procedimiento: Mostrar resultados

Algoritmo sistema_notas
	
    Definir nombres Como Caracter;
    Definir notas   Como Real;
    Definir opcion  Como Entero;
	
    Dimension nombres[5];
    Dimension notas[5, 3];
	
    Repetir
		
        MostrarMenu();
        Leer opcion;
		
        Segun opcion Hacer
			
            1:
                CargarNotas(nombres, notas);
				
            2:
                MostrarResultados(nombres, notas);
				
            3:
                Escribir "Cerrando el sistema...";
				
            De Otro Modo:
                Escribir "ERROR: La opción ingresada no es válida.";
				
        FinSegun
		
        Si opcion <> 3 Entonces
            Escribir "";
            Escribir "Presione ENTER para continuar...";
            Esperar Tecla;
            Limpiar Pantalla;
        FinSi
		
    Hasta Que opcion = 3;
	
FinAlgoritmo

SubProceso MostrarMenu
	
    Escribir "===================================================";
    Escribir "          SISTEMA DE NOTAS - PROGRAMACIÓN          ";
    Escribir "===================================================";
    Escribir "   1. Ingresar nombre y notas de los alumnos";
    Escribir "   2. Visualizar reporte de resultados";
    Escribir "   3. Salir del sistema";
    Escribir "===================================================";
    Escribir Sin Saltar "Seleccione una opción: ";
	
FinSubProceso

SubProceso CargarNotas(nombres Por Referencia, notas Por Referencia)
	
    Definir i, k Como Entero;
	
    Escribir "============== INGRESO DE INFORMACIÓN =============";
	
    Para i <- 0 Hasta 4 Hacer
		
        Escribir "Alumno ", i + 1, ":";
        Escribir Sin Saltar "   Nombre: ";
        Leer nombres[i];
		
        Para k <- 0 Hasta 2 Hacer
            Escribir Sin Saltar "   Nota ", k + 1, " (0.0 - 5.0): ";
            Leer notas[i, k];
        FinPara
		
        Escribir "===================================================";
		
    FinPara
	
    Escribir "Datos registrados correctamente.";
	
FinSubProceso

Funcion promedio <- CalcularPromedio(n1, n2, n3)
	
    Definir promedio Como Real;
    promedio <- (n1 + n2 + n3) / 3;
	
FinFuncion

Funcion estado <- DeterminarEstado(prom)
	
    Definir estado Como Caracter;
	
    Si prom >= 3 Entonces
        estado <- "GANÓ";
    SiNo
        estado <- "PERDIÓ";
    FinSi
	
FinFuncion

SubProceso MostrarResultados(nombres, notas)
	
    Definir i Como Entero;
    Definir promFinal Como Real;
    Definir situacion Como Caracter;
	
    Escribir "===================================================";
    Escribir "               REPORTE DE RESULTADOS               ";
    Escribir "===================================================";
	
    Si nombres[0] = "" Entonces
		
        Escribir "ADVERTENCIA: Aún no se han cargado datos.";
        Escribir "Seleccione la opción 1 del menú.";
		
    SiNo
		
        Para i <- 0 Hasta 4 Hacer
			
            promFinal <- CalcularPromedio(notas[i,0], notas[i,1], notas[i,2]);
            situacion <- DeterminarEstado(promFinal);
			
            Escribir "Alumno: ", nombres[i];
            Escribir "   Notas: [", notas[i,0], "]  [", notas[i,1], "]  [", notas[i,2], "]";
            Escribir "   Promedio: ", promFinal;
            Escribir "   Estado: ", situacion;
            Escribir "===================================================";
			
        FinPara
		
    FinSi

FinSubProceso