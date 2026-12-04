//package reto1;

import java.util.Scanner;

public class Grupo4eva1 {

	// Estos son los arrays donde guardamos los usuarios y contraseñas. En
	// contraseña[i] guardamos la contraseña del usuarios[i]
	public static String[] usuarios = { "admin", "user", "mariajose", "vitalii", "oier" };
	public static String[] contrasenas = { "admin", "user", "mariajose", "vitalii", "oier" };
	// aquí guardamos los nombres de los eventos
	public static String[] eventos = { "Torneo de videojuegos", "Charla de PSeInt", "Cineforum" };
	// una matriz de booleanos donde apuntado[i][j] se guarda si el usuario i se ha
	// apuntado al evento j
	public static boolean[][] apuntado = new boolean[usuarios.length][eventos.length];

	// booleano para ver si hemos iniciado sesión
	public static int sesionI = -2;

	/**
	 * Registra el usuario con un usuario y contraseña.
	 * 
	 * @param nombre: Nombre de usuario con el que el usuario quiere registrar.
	 * @param contra: Contraseña que el usuario quiere registrar.
	 * @return 0 si no se ha podido registrar el usuario porque ya existe otro con
	 *         ese nombre. 1 si ha podido
	 *         registrar el usuario.
	 * @author Oier
	 */
	private static int registrar(String nombre, String contra) {
		String[] usuarioAnadido = new String[usuarios.length + 1]; // este es el nuevo array donde guardaremos los
																	// usuarios
		String[] contrasenaAnadida = new String[usuarios.length + 1]; // este es el nuevo array donde guardaremos las
																		// contraseñas
		boolean[][] nuevoApuntado = new boolean[usuarios.length + 1][eventos.length];
		boolean repetido = false; // booleano para ver si el nombre de usuario nuevo ya está en la lista
		for (int i = 0; i < usuarios.length && !repetido; i++) { // miramos en todos los usuarios
			if (usuarios[i].equals(nombre)) { // si hay uno igual al nuevo numbre de usuario
				repetido = true; // decimos que está repetido
			} else { // si no
				usuarioAnadido[i] = usuarios[i]; // guardamos el usuario en la nueva lista
				contrasenaAnadida[i] = contrasenas[i]; // guardamos la contrasena de ese usuario en la nueva lista
				for (int j = 0; j < apuntado[i].length; j++) {
					nuevoApuntado[i][j] = apuntado[i][j];
				}
			}
		}
		if (!repetido) { // si no hemos encontrado el nombre de usuario en la lista vieja
			usuarioAnadido[usuarios.length] = nombre; // ponemos el nuevo nombre en el nuevo array
			usuarios = usuarioAnadido; // ponemos el nuevo array donde el viejo, sustituyéndolo
			contrasenaAnadida[usuarios.length - 1] = contra; // ponemos la nueva contraseña en el nuevo array de
																// contraseñas
			contrasenas = contrasenaAnadida;
			apuntado = nuevoApuntado;
			return 1; // devolvemos 1 si lo hemos conseguido
		} else {
			return 0; // devolvemos 0 si no lo hemos conseguido
		}
	}

	/**
	 * Inicia sesión y cambia el valor de sesión iniciada al índice del usuario que
	 * inicia.
	 * 
	 * @param usuario: Nombre de usuario con el que se quiere iniciar sesión.
	 * @param contra:  Contraseña del usuario.
	 * @author Oier
	 */
	private static void inicio(String usuario, String contra) {
		sesionI = -2;
		for (int i = 0; i < usuarios.length && sesionI < 0; i++) { // miramos en nuestra lista de usuarios, salimos si
																	// iniciamos sesion
			if (usuarios[i].equals(usuario) && contrasenas[i].equals(contra)) { // si coincide el usuario con la
																				// contraseña
				sesionI = i; // iniciamos sesion del usuario i
			} else {
				sesionI = -1;
			}
		}
	}

	/**
	 * Enseña el menú indicado
	 * 
	 * @param menu: Es el identificador del menú que queremos enseñar.
	 * @author Oier
	 */
	public static void ensenarMenu(int menu) {
		switch (menu) {
			case 1:
				System.out.println("----- Euskal Encounter ----");
				System.out.println("Cuando: 23, 24 y 25 de julio");
				System.out.println("Horario: 10:00 - 21:00");
				System.out.println("Donde: BEC - Bilbao Exhibition Center");
				break;
			case 2:
				System.out.println("Elige la opción deseada");
				System.out.println("1. Registrarse");
				System.out.println("2. Iniciar sesión");
				System.out.println("3. Salir");
				break;
			case 3:
				System.out.println("======= MENÚ =======");
				System.out.println("1. Información");
				System.out.println("2. Eventos a los que te has apuntado");
				System.out.println("3. Eventos disponibles");
				System.out.println("4. Cerrar sesión");
				System.out.println("5. Salir del programa");
				System.out.println("====================");
				System.out.println("Elige una opción");
				break;
			case 4:
				System.out.println("Has elegido INFORMACIÓN");
				System.out.println("1. Cuando");
				System.out.println("2. Horario");
				System.out.println("3. Donde");
				System.out.println("4. Salir");
				break;
			default:
				System.out.println("Error");
				break;
		}
	}

	/**
	 * @param args
	 */
	public static void main(String[] args) {
		String nombre, contrasena, op1, op2;
		int intento, valido;

		Scanner sc = new Scanner(System.in);
		do {
			ensenarMenu(1);
			do { // este apartado es para registrarse e iniciar sesión
				ensenarMenu(2);
				op1 = sc.nextLine();
				switch (op1) {
					case "1": // registrar nuevo usuario
						intento = 0;
						do {
							System.out.println("Introduce nuevo nombre de usuario");
							nombre = sc.nextLine();
							System.out.println("Introduce contraseña");
							contrasena = sc.nextLine();
							intento++;
							valido = registrar(nombre, contrasena);
							if (valido == 0) {
								System.out.println("Intento fallido, nombre de usuario ocupado");
							}
						} while (valido == 0 && intento < 3);
						break;
					case "2": // iniciar sesion
						intento = 0;
						do {
							System.out.println("Introduce tu nombre de usuario");
							nombre = sc.nextLine();
							System.out.println("Introduce tu contraseña");
							contrasena = sc.nextLine();
							inicio(nombre, contrasena);
							intento++;
							if (sesionI == -1) {
								System.out.println("Contraseña equivocada");
							} else if (sesionI == -2) {
								System.out.println("Usuario no encontrado");
							}
						} while (sesionI < 0 && intento < 3);
						break;
					case "3": // salir del programa
						System.out.println("Saliendo del programa");
						break;
					default:
						System.out.println("Introduce una opción válida.");
						break;
				}
			} while ((sesionI < 0 && !op1.equals("3")) || op1.equals("1")); // repetir si hemos registrado usuario o no
																			// iniciamos sesion y opcion 3

			while (sesionI >= 0 && !op1.equals("5")) {
				do {
					ensenarMenu(3);
					op1 = sc.nextLine();
					switch (op1) {
						case "1":
							do {
								ensenarMenu(4);
								op2 = sc.nextLine();
								switch (op2) {
									case "1":
										System.out.println("23, 24 y 25 de julio");
										break;
									case "2":
										System.out.println("10:00 - 21:00");
										break;
									case "3":
										System.out.println("BEC - Bilbao Exhibition Center");
										break;
									default:
										System.out.println("Introduce una opción válida");
										break;
								}
							} while (!op2.equals("4"));
							break;
						case "2":
							int eventosA = 0;
							for (int i = 0; i < eventos.length; i++) {
								if (apuntado[sesionI][i]) {
									System.out.println("Estas apuntado a " + eventos[i]);
									eventosA++;
								}
							}
							if (eventosA == 0) {
								System.out.println("No te has apuntado a ningún evento, animate!");
							}
							break;
						case "3":
							do {
								System.out.println("Elige un evento al que te quieras apuntar.");
								for (int i = 0; i < eventos.length; i++) {
									System.out.println(i + 1 + ". " + eventos[i]);
								}
								System.out.println(eventos.length + 1 + ". Salir");
								op2 = sc.nextLine();
								if (Integer.parseInt(op2) - 1 < eventos.length) {
									apuntado[sesionI][Integer.parseInt(op2) - 1] = true;
									System.out.println("Has sido apuntado a " + eventos[Integer.parseInt(op2) - 1]);
								}
							} while (Integer.parseInt(op2) - 1 != eventos.length);
							break;
						case "4":
							System.out.println("Cerrando sesión.");
							sesionI = -2;
							break;
						case "5":
							System.out.println("Saliendo del programa.");
							break;
						default:
							System.out.println("Escribe una opción válida");
							break;
					}
				} while (sesionI >= 0 && !op1.equals("5"));
			}
		} while ((sesionI >= 0 && !op1.equals("5")) || (sesionI < 0 && !op1.equals("3")));
		sc.close();
	}

}
