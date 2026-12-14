#ifndef INPUT_H
#define INPUT_H

/* Los jugadores de una partida (8, como el original: en red, de varias máquinas) y los de una
   máquina (los joysticks; con dos, la pantalla partida) */
#define MAX_PLAYERS 8
#define MAX_LOCAL   4
enum { SKILL_SWITCH_PRESSED = 1, SKILL_SWITCH_HELD = 2 };

typedef struct {
    float move_x, move_y; /* dirección en pantalla (-1..1, y hacia abajo) */
    int   sprint;         /* botón de correr apretado (R2 / gatillo derecho) */

    /* Eventos de un solo disparo: los consume el siguiente tick de lógica */
    int action;         /* A: atacar, levantar un objeto o hablar */
    int button[4];      /* A, B, X e Y: cada uno tira la habilidad de su casillero */
    int skill_tree;     /* abrir el árbol de habilidades (Select + Y; teclado: T / U) */
    int stats_page;     /* abrir los atributos (Select + X; teclado: G / H) */
    int potion_life;    /* LB: la primera poción de vida del cinturón */
    int potion_mana;    /* LT: la primera de maná */
    int potion_stamina;
    int swap_skills; /* pressed/held at input collection, then a skill-set command */
    int automap;        /* R1 (o Tab): abrir o cerrar el automapa */
    int loot_cycle, swap_weapons;
    int chat;           /* R3, o C para el 1 y N para el 2: la lista de frases (¡Ayuda!, Gracias...) */
    int belt;           /* casilla del cinturón a tomar (1 a 4; 0 = ninguna): cruceta ← ↑ → ↓, o 1-4 / 7-0 */
    int inventory;      /* Select, o Tab / I para el 1 y P para el 2 */
    int nav_up, nav_down, nav_left, nav_right; /* moverse en el inventario */
    int drop;           /* X, o Q para el 1 y M para el 2: tirar el objeto elegido */
    int back;           /* B, o Retroceso para el 1 y Suprimir para el 2: cerrar diálogos y tiendas */
    int held[4];        /* A, B, X e Y mantenidos ahora (no son eventos): para canalizar (Vincular demonio) */
    int gameplay_command;
    int disconnected;   /* Set by the LAN host when building synchronized frames. */
    int always_run;     /* la opción "correr siempre" de su máquina (en red viaja con los controles) */
} PlayerInput;

/* El primer joystick que se usa maneja al jugador 1 y el segundo al jugador
   2 (lo que estaba apretado al conectarlo no cuenta hasta soltarlo: así un
   joystick que se ve como dos, con un botón trabado, no molesta). En el
   joystick se camina con el stick izquierdo, se corre con el gatillo derecho
   (RT / R2), R1 abre el automapa y la cruceta toma las pociones del
   cinturón (← 1, ↑ 2, → 3, ↓ 4; en los paneles, la cruceta los recorre). En
   la PC el teclado sirve para los dos: WASD + Shift izquierdo y 1-4 para el
   1, flechas + Shift derecho y 7-0 para el 2. Los botones A, B, X e Y son
   cuatro casilleros de habilidad (teclado: Espacio, E, R, F para el 1 y
   Enter, J, L, O para el 2). */
typedef struct {
    PlayerInput player[MAX_PLAYERS]; /* los joysticks llenan los primeros MAX_LOCAL; en red, todos los de la partida */

    /* El mouse controla al jugador 1 */
    int mouse_x, mouse_y;
    int mouse_down;
    char name_text[32];
    int name_accept, name_erase, name_click;
    float right_y[MAX_LOCAL]; /* local right-stick axis for reading NPC dialogue */

    /* Eventos de menú: vienen de cualquier teclado o joystick */
    int menu_up, menu_down, menu_left, menu_right;
    int menu_back;   /* B, Retroceso */
    int menu_delete; /* X, Suprimir */
    int confirm; /* Enter, Espacio o botón A */
    int start;   /* botón Start */
    unsigned local_pause_requests; /* Bit per local player for the pause button. */
    int escape;  /* tecla Esc */
    int quit;    /* cerrar la ventana o Select + Start */
    int cinema_press; /* fresh press allowed to skip a movie */
    int any_press; /* se apretó una tecla, un botón del joystick o del mouse (saltear una cinemática) */
    int mapping_button; /* Physical remappable button index + 1, or zero. */
    int player_mapping_button[MAX_LOCAL];
} InputState;

enum { INPUT_MAPPING_COUNT = 10 };
void input_mapping_default(int *out);
int input_mapping_valid(const int *mapping);
void input_mapping_bind(int player, const int *mapping);
void input_mapping_clear_bindings(void);
void input_mapping_view(int player);
int input_mapping_view_keyboard(void);
void input_mapping_exchange(int *mapping, int action, int physical);
void input_mapping_load(const char *save_dir);
void input_mapping_swap(int action, int physical);
void input_mapping_reset(void);
void input_mapping_face_layout(int *mapping, int xbox);
int input_mapping_default_xbox(void);
const char *input_mapping_name(int action);
void input_roster_reset(void);
void input_roster_begin(void);
void input_roster_auto_single(void);
void input_roster_wait(int player);
int input_roster_ready(int player);
int input_roster_keyboard(int player);
void input_name_entry(int enabled);
int input_roster_missing(int player);
void input_roster_release(int player);
void input_roster_remove(int player);
void input_poll(InputState *in);
int  input_any(const InputState *in); /* ¿se apretó o se movió algo? */
void input_clear_events(InputState *in);
int  input_num_pads(void);
void input_shutdown(void);
/* D2_FAKE_PAD (pruebas sin ventana): mueve los joysticks virtuales al tick `tick` (los crea la primera vez); 0 si
   no hay. Ver input.c. */
int  input_fake_pads(int tick);

#endif
