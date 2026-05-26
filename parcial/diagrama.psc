Proceso TorneoFutbol
	
    Definir opcion Como Entero
    Definir eq1, eq2 Como Cadena
    Definir goles1, goles2 Como Entero
    Definir i, j Como Entero
    Definir pos1, pos2 Como Entero
    Definir aux Como Entero
    Definir auxCadena Como Cadena
	
    // Arreglos
    Dimension equipos[5]
    Dimension pts[5]
    Dimension pj[5]
    Dimension pg[5]
    Dimension pe[5]
    Dimension pp[5]
    Dimension gf[5]
    Dimension gc[5]
    Dimension dg[5]
	
    // Inicializar equipos
    equipos[1] <- "Equipo1"
    equipos[2] <- "Equipo2"
    equipos[3] <- "Equipo3"
    equipos[4] <- "Equipo4"
	
    // Inicializar estadísticas
    Para i <- 1 Hasta 4 Hacer
		
        pts[i] <- 0
        pj[i] <- 0
        pg[i] <- 0
        pe[i] <- 0
        pp[i] <- 0
        gf[i] <- 0
        gc[i] <- 0
        dg[i] <- 0
		
    FinPara
	
    Repetir
		
        Escribir "=========================="
        Escribir " MENU PRINCIPAL "
        Escribir "1. Registrar Partido"
        Escribir "2. Mostrar Tabla"
        Escribir "3. Salir"
        Escribir "=========================="
        Leer opcion
		
        Segun opcion Hacer
			
            1:
				
                Escribir "Ingrese Equipo 1:"
                Leer eq1
				
                Escribir "Ingrese Equipo 2:"
                Leer eq2
				
                Escribir "Ingrese goles de ", eq1, ":"
                Leer goles1
				
                Escribir "Ingrese goles de ", eq2, ":"
                Leer goles2
				
                // Validar equipos
                Si eq1 = eq2 Entonces
					
                    Escribir "ERROR: Los equipos no pueden ser iguales"
					
                Sino
					
                    pos1 <- 0
                    pos2 <- 0
					
                    Para i <- 1 Hasta 4 Hacer
						
                        Si equipos[i] = eq1 Entonces
                            pos1 <- i
                        FinSi
						
                        Si equipos[i] = eq2 Entonces
                            pos2 <- i
                        FinSi
						
                    FinPara
					
                    Si pos1 = 0 O pos2 = 0 Entonces
						
                        Escribir "ERROR: Equipo no válido"
						
                    Sino
						
                        // Partidos jugados
                        pj[pos1] <- pj[pos1] + 1
                        pj[pos2] <- pj[pos2] + 1
						
                        // Goles a favor y en contra
                        gf[pos1] <- gf[pos1] + goles1
                        gc[pos1] <- gc[pos1] + goles2
						
                        gf[pos2] <- gf[pos2] + goles2
                        gc[pos2] <- gc[pos2] + goles1
						
                        // Diferencia de goles
                        dg[pos1] <- gf[pos1] - gc[pos1]
                        dg[pos2] <- gf[pos2] - gc[pos2]
						
                        // Resultado del partido
                        Si goles1 > goles2 Entonces
							
                            pts[pos1] <- pts[pos1] + 3
                            pg[pos1] <- pg[pos1] + 1
                            pp[pos2] <- pp[pos2] + 1
							
                        Sino
							
                            Si goles1 < goles2 Entonces
								
                                pts[pos2] <- pts[pos2] + 3
                                pg[pos2] <- pg[pos2] + 1
                                pp[pos1] <- pp[pos1] + 1
								
                            Sino
								
                                pts[pos1] <- pts[pos1] + 1
                                pts[pos2] <- pts[pos2] + 1
								
                                pe[pos1] <- pe[pos1] + 1
                                pe[pos2] <- pe[pos2] + 1
								
                            FinSi
							
                        FinSi
						
                        Escribir "Partido registrado correctamente"
						
                    FinSi
					
                FinSi
				
            2:
				
                // Ordenar tabla por puntos y DG
                Para i <- 1 Hasta 3 Hacer
					
                    Para j <- i + 1 Hasta 4 Hacer
						
                        Si pts[j] > pts[i] Entonces
							
                            // Intercambiar equipos
                            auxCadena <- equipos[i]
                            equipos[i] <- equipos[j]
                            equipos[j] <- auxCadena
							
                            aux <- pts[i]
                            pts[i] <- pts[j]
                            pts[j] <- aux
							
                            aux <- pj[i]
                            pj[i] <- pj[j]
                            pj[j] <- aux
							
                            aux <- pg[i]
                            pg[i] <- pg[j]
                            pg[j] <- aux
							
                            aux <- pe[i]
                            pe[i] <- pe[j]
                            pe[j] <- aux
							
                            aux <- pp[i]
                            pp[i] <- pp[j]
                            pp[j] <- aux
							
                            aux <- gf[i]
                            gf[i] <- gf[j]
                            gf[j] <- aux
							
                            aux <- gc[i]
                            gc[i] <- gc[j]
                            gc[j] <- aux
							
                            aux <- dg[i]
                            dg[i] <- dg[j]
                            dg[j] <- aux
							
                        FinSi
						
                    FinPara
					
                FinPara
				
                // Mostrar tabla
                Escribir "==============================================="
                Escribir "Equipo   PJ  PG  PE  PP  GF  GC  DG  PTS"
                Escribir "==============================================="
				
                Para i <- 1 Hasta 4 Hacer
					
                    Escribir equipos[i], "   ", pj[i], "   ", pg[i], "   ", pe[i], "   ", pp[i], "   ", gf[i], "   ", gc[i], "   ", dg[i], "   ", pts[i]
					
                FinPara
				
            3:
				
                Escribir "Gracias por usar el sistema"
				
            De Otro Modo:
				
                Escribir "Opción inválida"
				
        FinSegun
		
    Hasta Que opcion = 3
	
FinProceso