#import "@preview/physica:0.9.8": *
#import "@preview/chemformula:0.1.3": ch

#set text(
  font: "New Computer Modern"
)
#set heading(numbering: " 1.1 ")
#set math.equation(numbering: "(1)")

#show ref: it => {
  let eq = math.equation
  let el = it.element
  // Skip all other references.
  if el == none or el.func() != eq { return it }
  // Override equation references.
  link(el.location(), counter(eq).display(at: el.location()))
}


#show title: set text(size: 17pt)
#show title: set align(center)

#set document(
  title: [Meccanica Analitica e Statistica]
)

#title()
#outline()

= Introduzione

Definiamo le coordinate generalizzate come segue, esprimendo la posizione della particella i-esima in funzione di $n = 3N - k$ variabili generalizzate.
Il termine $k$ indica il numero di vincoli del sistema, che riduce i gradi di libertá (dof) del sistema di $N$ particelle.
$ r_i = r_i (q_1, q_2, ..., q_n, t) $
La derivata temporale della posizione si esprime come:
$ dv(r_i,t) = sum_k pdv(r_i, q_k) dot(q_k) + pdv(r_i, t) = v_i $
A questo punto è rilevante introdurre il concetto di variaizone infinitesima della posizione delle particelle.
Il concetto di spostamento virutale si introduce per poter studiare il sistema con una distribuzione costante per le forze vincolari e i vincoli coinvolti.
Il valore $delta r_i$ assume significato di spostamento infinitesimo della particella $r_i$ tenendo conto dei vincoli e forze vincolari del caso, lasciando 
nulla l'evoluzione temporale. In questo modo si fa evolvere il sistema senza tenere conto di come variano le forze al variare del tempo evolutivo.
L'incremento in termini di $delta q$ è esprimibile grazie alla regola della catena come sommatoria di derivate parziali rispetto alle coordinate generalizzate:
$ delta r_i = sum_j pdv(r_i, q_j) delta q_j $
Consideriamo un sistema all'equilibrio, la somma di forze su ogni particella è nulla:
$ arrow(F_i) = 0, $
Il lavoro virtuale rispetto allo spostamento infinitesimo $delta r_i$ risulta:
$ sum_i arrow(F_i) dot delta r_i = 0, $
nullo. Possiamo scomporre la forza in forze vincolari e forze applicate:
$ sum_i arrow(F_i^a) + arrow(f_i) dot delta r_i = 0, $
Nel caso di corpi rigidi, e il lavoro delle forze vincolari risulta nullo:
$ sum_i arrow(F_i^a) dot delta r_i = 0. $
Che si chiama principio delle forze applicate. Il lavoro delle forze applicate è nullo.
== Principio di D'Alembert
Vogliamo estendere il ragionamento a casi in cui le forze applicate non sono nulle, a tal proposito:
$ sum_i arrow(F_i) - arrow(dot(p_i)) = 0, $
Se il sistema è in equilibrio, allora ad ogni forza corrisponde una uguale e opposta.
Sviluppando il ragionamento analogamente al precedente:
$ sum_i arrow(F_i^a) - arrow(dot(p_i)) = 0. $
Come fare per svilupparlo in termini di variabili coniugate? Sia $F_i^a = F_i$, trascurando l'apice senza ambiguitá:
$ sum_i F_i^a dot delta r_i = sum_i F_i dot sum_j pdv(r_i, q_j) delta q_j, $
$ sum_(i,j) F_i dot pdv(r_i, q_j) delta q_j = sum_j Q_j delta q_j $
dove i termini $Q_j = sum_i F_i dot pdv(r_i, q_j)$ sono i coefficienti della forza generalizzata.
Analogamente al caso dei $q_j$, i quali non necessariamente devono avere le dimensioni di una lunghezza se presi singolarmente,
nemmeno i $Q_j$ devono avere le dimensioni di una forza presi singolarmente. Vale però necessariamente che il prodotto
$Q_j q_j$ *deve* avere le dimensioni di un lavoro.

In tal modo abbiamo espresso il primo termine della precedente in funzione delle variabili coniugate, ora esprimiamo il secondo:
$ sum_i dot(p_i) dot delta r_i = sum_i m_i dot.double(r_i) dot sum_j pdv(r_i, q_j) delta q_j $
teniamo conto della sola somma sull'indice i per svolgere i calcoli:
$ sum_i m_i dot.double(r_i) dot pdv(r_i, q_j) = sum_i [dv(,t) (m_i dot(r_i) dot pdv(r_i, q_j)) - m_i dot(r_i) dot dv(,t)pdv(r_i, q_j)], $
possiamo filtrare la derivata temporale nell'ultimo termine del secondo membro della precedente:
$ dv(,t)pdv(r_i, q_j) = pdv(,q_j) dv(r_i, t) = sum_k pdv(r_i, q_k, q_j) dot(q_k) + pdv(r_i, t, q_j) = pdv(v_i, q_j) $,
otteniamo inoltre la seguente uguaglianza, rilevante:
$ pdv(v_i, dot(q_j)) = pdv(r_i, q_j), $

filtrando la derivata temporale attraverso la sommatoria, e sostituendo otteniamo:
$ sum_i [dv(,t) (m_i v_i dot pdv(v_i, dot(q_j))) - m_i v_i dot pdv(v_i, q_j)], $
il quale, ricordando che:
$ m_i v_i dot pdv(v_i, q_j) = pdv(,q_j) (m_i v_i dot v_i) - m_i pdv(v_i, q_j) dot v_i, $
$ m_i (v_i dot pdv(v_i, q_j) + pdv(v_i, q_j) dot v_i) = pdv(,q_j) m_i v_i^2, $
$ m_i v_i dot pdv(v_i, q_j) = pdv(,q_j) (1/2 m_i v_i^2), $
dove il termine tra parentesi del secondo membro è l'energia cinetica $T_i$ della i-esima particella, possiamo scrivere:
$ sum_i [dv(,t) (m_i v_i dot pdv(v_i, dot(q_j))) - m_i v_i dot pdv(v_i, q_j)] = sum_i [dv(,t) pdv(,dot(q_j)) (1/2 m_i v_i^2) - pdv(,q_j) (1/2 m_i v_i^2) ], $
filtrando la sommatoria su i e considerando il principio di D'Alembert possiamo scrivere il tutto come:
$ sum_j [dv(,t) pdv(T,dot(q_j)) - pdv(T,q_j) - Q] dot delta q_j = 0. $
Dove con $T$ si indica l'energia cinetica del sistema. A questo punto, se i vincoli sono _olonomi_, gli incrementi
$delta q_j$ risultano indipententi tra di loro, quindi il principio vale solo se i singoli termini si annullano:
$ dv(,t) pdv(T, dot(q_j)) - pdv(T, q_j) = Q. $
Se le forze sono esprimibili come derivate di un potenziale:
$ arrow(F_i) = - grad_i V $
allora possiamo esprimere i coefficienti generalizzati come:
$ Q_j = sum_i arrow(F_i) dot pdv(r_i, q_j) = - sum_i grad_i V dot pdv(r_i, q_j)$
Questa espressione è proprio la derivata rispetto a $q_j$ di una funzione potenziale del tipo $V (r_1, r_2, ..., r_N, t)$.
Riprendendo in esame il principio di D'Alembert:
$ dv(,t) pdv(T, dot(q_j)) - pdv(T, q_j) = - pdv(V, q_j), $
$ dv(,t) pdv(T, dot(q_j)) - pdv((T - V), q_j) = 0, $
e siccome il potenziale non ha dipendenza dalle velocità parziali possiamo inserirlo anche nel primo termine:
$ dv(,t) pdv((T - V), dot(q_j)) - pdv((T-V), q_j) = 0. $
questo ci permette di esprimere la differenza tra energia cinetica e potenziale introducendo una nuova funzione.
Definiamo la funzione Lagrangiana come $L = T - V$:
$ dv(,t) pdv(L, dot(q_j)) - pdv(L, q_j) = 0. $
Queste equazioni prendono il nome di equazioni di Lagrange. Inoltre vale che, se $L(q, dot(q), t)$ è una lagrangiana approssimata,
e le forze sono funzioni esplicite del tempo $F(q, t)$ allora:
$ L' (q, dot(q), t) = L(q, dot(q), t) + dv(F,t) $
è a sua volta una lagrangiana del sistema. Se i vincoli sono _anolonomi_ non è possibile utilizzare la derivazione appena descritta 
per costruire propriamente una lagrangiana, questi casi richiedono attenzione particolare ma non saranno di nostro interesse in questi appunti.

Inoltre vale che si possono costruire più lagrangiane per descrivere un sistema, la scelta è arbitraria seppur la precedente sia prediletta per sistemi conservativi.
Se il sistema è privo di vincoli l'espressione per la lagrangiana vale anche 

== Lagrangiana di una particella libera
In questo caso $L=T = 1/2 m v^2 = 1/2 m(dot(x)^2 + dot(y)^2 + dot(z)^2$:
$ dv(,t) pdv(L, dot(x)) = pdv(L, x) quad arrow.r.long.double quad dv(,t) (m dot(x)) = 0 quad arrow.r.long.double quad p_x = m dot(x) = "cost." $
$ dv(,t) pdv(L, dot(y)) = pdv(L, y) quad arrow.r.long.double quad dv(,t) (m dot(y)) = 0 quad arrow.r.long.double quad p_y = m dot(y) = "cost." $
$ dv(,t) pdv(L, dot(z)) = pdv(L, z) quad arrow.r.long.double quad dv(,t) (m dot(z)) = 0 quad arrow.r.long.double quad p_z = m dot(z) = "cost." $
che sono note dalla meccanica classica.

Per $N$ particelle libere vale:
$ L = T = sum_(i=1)^N m_i (dot(x)_i^2 + dot(y)_i^2 + dot(z)_i^2) $
e le corrispondenti equazioni del moto implicano $arrow(p) = "cost."$, $forall i = 1,...,N$.

= Potenziali con dipendenza dalla velocità e funzione di dissipazione di Rayleigh

Se non esiste una funzione potenziale $V$, le eq. Lagrange possono essere riscritte in forma canonica se la forza è ottenuta da una funzione $U(q, dot(q))$:
$ Q_j = - pdv(U, q_j) + dv(,t) pdv(U, dot(q_j)) $
Con la lagrangiana data da $L = T - U$. In questo caso $U$ ha il significato di potenziale generalizzato o _potenziale dipendente dalla velocità_.
Questo potenziale è di importanza nel contesto di cariche in moto in un campo elettromagnetico.

Sia $p$ una particella di carica $q$ e massa $m$ in moto in un campo elettromagnetico in cui $E(x,y,z,t)$ e $B(x,y,z,t)$.
La forza di Lorentz che agisce sulla particella è:
$ arrow(F) = q[arrow(E) + (arrow(v) times arrow(B))] $
possiamo esprimere il campo elettromagnetico tramite un potenziale scalare $phi$ ed un potenziale vettore $arrow(A)$ dipendenti dalle medesime variabili.
$ arrow(E) = - grad phi - pdv(arrow(A), t), quad arrow(B) = curl arrow(A) $
Quindi
$ arrow(F) = q[- grad phi - pdv(arrow(A),t) + arrow(v) times (curl arrow(A))] $
in questo modo introducendo il potenziale generalizzato seguente, possiamo derivare la formula di Lorentz in termini di coordinate generalizzate:
$ U = q phi - q arrow(A) dot arrow(v), $
con lagrangiana $L = T - U$:
$ L = 1/2 m v^2 - q phi + q arrow(A) dot arrow(v). $
Considerando unicamente il termine in $x$ delle equazioni di Lagrange:
$ m dot.double(x) = q ( v_x pdv(A_x, x) + v_y pdv(A_y, x) + v_z pdv(A_z, x) ) - q (pdv(phi, x) + dv(A_x, t)). $
Tra la derivata totale e quella parziale di $A_x$ rispetto al tempo vige la seguente relazione:
$ dv(A_x, t) = pdv(A_x, t) + arrow(v) dot grad A_x = pdv(A_x, t) + v_x pdv(A_x, x) + v_y pdv(A_x, y) + v_z pdv(A_x, z) $
Sappiamo inoltre che:
$ ( arrow(v) times arrow(B) )_x = v_y (pdv(A_y, x) - pdv(A_z, y)) + v_z (pdv(A_z, x) - pdv(A_x, z)) $
combinando queste relazioni otteniamo nuovamente la formula di Lorentz:
$ m dot.double(x) = q [ E_x + (arrow(v) times arrow(B))_x ] $
La forza di Lorentz è derivabile da potenziale scalare e potenziale vettore.

= Il principio di Hamilton

Le equazioni di Lagrange possono essere derivate da un principio primo che tiene conto della configurazione del sistema.
Le $n$ coordinate generalizzate $q_j$ sono indipendenti se i vincoli sono olonomi.
Quindi possiamo disporle come variabili indipendenti in uno spazio immaginario, lo spazio delle fasi.
La configurazione del sistema corrisponde ad un punto nello spazio delle fasi, il tempo è un parametro della curva nello sdf.

Se il sistema in esame ha un potenziale scalare generalizzato $V(q, dot(q), t)$, funzione eventualmente della posizione, velocità e tempo,
allora si dice _monogenico_. Per sistemi monogenici, se i vincoli sono olonomi vale il seguente principio di Hamilton, dove la quantità
$S$ si chiama azione. L'azione ha le dimensioni di un $"energia" times "tempo"$:
$ S = integral_(t_1)^(t_2) L(q, dot(q), t) dd(t). $
Noi cerchiamo quei cammini di integrazione tali per cui, l'azione risulta minima. Questo succede perché il percorso di minima azione corrisponde a quel cammino
che variato infinitesimalmente mantiene l'integrale costante.
La condizione è quindi
$ delta S = delta integral_(t_1)^(t_2) L(q, dot(q), t) dd(t) = 0 $
dove il $delta$ assume significato di variazione infinitesimale immaginaria, come in precedenza.

== Caso bidimensionale

Per comprendere il caso generale, analizziamo prima il caso speciale in due dimensioni.
Lavoreremo con una funzione del tipo $f(y, dot(y), x)$, dove $y(x)$ e $dot(y) = dv(y,x)$.
La verifica quindi è relativa alla quantità:
$ I = integral_(x_1)^(x_2) f(y, dot(y), x) dd(x) $
e quindi alla condizione di integrale costante:
$ delta I = delta integral_(x_1)^(x_2) f(y, dot(y), x) dd(x) = 0 $
Questa quantità è dipendente dal tipo di variazione del cammino.
Possiamo esprimerla prendendo in considerazione una classe di curve che variano dalla curva corretta tramite un parametro $alpha$.
$ y(x, alpha) = y(x, 0) + alpha eta(x) $
dove $y(x, 0)$ è il cammino corretto, e $eta(x)$ una funzione arbitraria che si annulla agli estremi del cammino $(x_1, x_2)$.
Quindi vale:
$ delta I = delta integral_(x_1)^(x_2) f(y(x, alpha), dot(y)(x, alpha), x) dd(x) = 0 $ 
Sappiamo che:
$ delta f = pdv(f, y)pdv(y, alpha) + pdv(f, dot(y))pdv(dot(y), alpha) delta y $
allora
$ integral_(x_1)^(x_2) pdv(f, y)pdv(y, alpha) + pdv(f, dot(y))pdv(dot(y), alpha) delta y dd(x) $
Consideriamo il secondo integrale:
$ integral_(x_1)^(x_2) pdv(f, dot(y)) pdv(dot(y), alpha) delta y dd(x) $
integrando per parti otteniamo:
$ integral_(x_1)^(x_2) pdv(f, dot(y)) pdv(dot(y), alpha) delta y dd(x) = evaluated(pdv(f, dot(y)) pdv(y, alpha))_(x_1)^(x_2) - integral_(x_1)^(x_2) dv(,t) (pdv(f, dot(y))) pdv(y, alpha) delta y dd(x) $
Il termine $f g|$ si annulla perché tutte le curve considerate si annullano agli estremi in $eta(x)$, e la derivata rispetto ad $alpha$ si vanifica.

L'integrale generale, alla luce dei commenti, risulta essere depositario di una equazione differenziale molto simile alle equazioni di Lagrange.
$ delta I = integral_(x_1)^(x_2) [pdv(f, y) - dv(,t) (pdv(f, dot(y)))] pdv(y, alpha) delta y dd(x) = 0 $

Il caso generale a n-dimensioni segue banalmente dal bidimensionale considerando n-funzioni del tipo $f(y, dot(y), x)$.
Con le opportune sostituzioni:
$ x arrow.r.long t, quad y arrow.r.long q, quad f arrow.r.long L $
otteniamo la condizione generale cercata:
$ delta S = integral_(t_1)^(t_2) sum_j [pdv(L, q_j) - dv(,t) (pdv(L, dot(q_j)))] delta q_j dd(x) = 0 $

= Teoremi di conservazione e proprietà di simmetria

#emph(text(blue)[
  Che cosa sono gli integrali primi? $f(q_1, q_2, ..., dot(q)_1, dot(q)_2, ..., t)$
])

== Momenti generalizzati
Consideriamo la lagrangiana per una particella in moto in un campo di forze conservativo, con le forze dipendenti dalla posizione.
$ L = T - V = 1/2 sum_(i=1)^N m_i arrow(dot(r_i)) - V(arrow(r_1), arrow(r_2), ..., arrow(r_N)) $
derivando rispetto a $dot(x_i)$ otteniamo:
$ pdv(L, dot(x)_i) = pdv(T, dot(x)_i) = pdv(, dot(x)_i) sum_(j=1)^N 1/2 m_i (dot(x)_j^2 + dot(y)_j^2 + dot(z)_j^2) = m_i dot(x)_i = p_(x i) $
questo risultato suggerisce una generalizzazione della quantità di moto. Definiamo il *momento generalizzato* associato ad una 
coordinata generalizzata $q_j$ come:
$ p_j eq.triple pdv(L, dot(q)_j) $
La dimensione di $p_j$ è influenzata da quella di $q_j$, ad esempio se $q_j$ è posizione allora $p_j$ è momento, se differisce la dimensione
di $q_j$ anche quella di $p_j$ ne risente.

Consideriamo il caso di una particella libera di muoversi in un piano, coordinate polari:
$ x = r "cos" theta, quad y = r "sin" theta. $
Se la particella non è soggetta a forze abbiamo $L = T$:
$ L = 1/2 m (dot(x)^2 + dot(y)^2) = 1/2 m (dot(r)^2 + r^2 dot(theta)^2) $
I momenti coniugati a $r$ e $theta$ sono:
$ p_r = pdv(L, dot(r)) = m dot(r), quad p_theta = pdv(L, dot(theta)) = m r^2 dot(theta); $
Le quantità appena descritte hanno dimensioni rispettivamente di una _quantità di moto_ e di un _momento angolare_.

Se il potenziale dipende a sua volta dalla velocità, come nel caso dell'elettromagnetismo, si origina un contributo al momento angolare dovuto al potenziale vettore. Immaginiamo di lavorare con delle particelle immerse in un campo elettromagnetico:
$ L = sum_i 1/2 m_i dot(r)_i^2 - sum_i q_i phi(x_i) + sum_i q_i arrow(A)(x_i) dot arrow(dot(r))_i $
in questo caso i valori $q_i$ sono le cariche. Come si vede dalla seguente, il momento angolare ha un contributo in più:
$ p_(i x) = pdv(L, dot(x)_i) = m_i dot(x)_i + q_i A_x. $

Se la Lagrangiana del sistema non contiene una coordinata $q_j$ (nonostante possa contenere $dot(q)_j$), allora tale coordinata
si dice _ciclica_ o _ignorabile_.
In tal caso le equazioni del moto si riducono a:
$
dv(,t) pdv(L, dot(q)_j) - pdv(L, q_j) = 0\

dv(,t) pdv(L, dot(q)_j) = 0\

dv(p_j, t) = 0
$
che significa
$ p_j = "const." $

*Teorema generale di conservazione*
#align(center)[
  _Il momento generalizzato coniugato rispetto ad una coordinata ciclica si conserva_
]

== Procedura di Routh per la Lagrangiana
La procedura consiste nel modificare la lagrangiana, nel caso in cui sia presente una coordinata ciclica, e renderla dipendente 
esclusivamente dalle altre coordinate. 
Per fare questo dobbiamo trovare il modo di sostituire alla dipendenza dalla velocità il valore costante per il momento generalizzato coniugato.

Prima di iniziare, prestiamo attenzione a come queste leggi di conservazione dei momenti generalizzati siano più generali di quelle precedentemente ricavate.
Ad esempio, il caso di una singola particella in un campo in cui $phi$ e $arrow(A)$ sono indipendenti dalla posizione.
Questo implica che $x$ non appaia mai nella lagrangiana $L$ e sia quindi ciclica.
Il momento canonico corrispondente $p_x$ deve quindi necessariamente conservarsi.
$ p_x = m dot(x) + q A_x = "const." $
Come evidente, a conservarsi è la somma tra il momento lineare ed il contributo dovuto al campo. Nel limite opportuno, questa condizione si riduce
ovviamente a quella classica, in cui a conservarsi è proprio il momento lineare.

*Caso primario - traslazione*
Consideriamo come primo caso, un sistema la cui variazione per la coordinata $q_j$, indichi una traslazione di tutto il sistema in una direzione.
Ad esempio il centro di massa di un sistema in coordinate cartesiane.
Questo significa che $q_j$ non può apparire in $T$, siccome una variazione dell'origine non può influenzare le velocità.
$ pdv(T, q_j) = 0 $
Inoltre assumiamo che il sistema sia conservativo, in cui $V$ indipendente dalla velocità.
Le equazioni del moto di lagrange si riducono a:
$ dv(,t) pdv(T, dot(q)_j) eq.triple dot(p)_j = - pdv(V, q_j) eq.triple Q_j $ <traslazione_lagrange>
Sappiamo che $Q_j = sum_i arrow(F_i) dot pdv(arrow(r_i), q_j)$, e $dd(q_j)$ corrisponde ad una variazione nella posizione del sistema lungo un asse.
#figure(
  image("./images/qj_translation.png", width: 30%),
  caption:[
    Cambio di un vettore posizione sotto traslazione del sistema.
  ]
)
I vettori in figura sono in relazione per la definizione di derivata:
$ pdv(arrow(r_i), q_j) = lim_(dd(q_j) arrow.r 0) (arrow(r_i)(q_j + dd(q_j)) - arrow(r_i)(q_j))/dd(q_j) = dd(q_j)/dd(q_j) hat(n) = hat(n) $
da cui
$ Q_j = sum arrow(F_i) dot hat(n) = hat(n) dot arrow(F) $
Ora per l'altra parte dello statement @traslazione_lagrange:
$ T = 1/2 sum m_i arrow(dot(r)_i)^2 $
il momento coniugato è
$
p_j = pdv(T, dot(q_j)) =& sum_i m_i arrow(dot(r)_i) dot pdv(arrow(dot(r)_i), dot(q)_j)\
    =& sum_i m_i arrow(v_i) dot pdv(arrow(r_i), q_j)
$
da cui
$ p_j = hat(n) dot sum_i m_i arrow(v_i) $
che come predetto, è la componente lungo $hat(n)$ del momento lineare totale del sistema.

Supponiamo ora che la coordinata $q_j$ appena discussa sia ciclica:
$ - pdv(V, q_j) eq.triple Q_j = 0 $
Otteniamo il familiare teorema di conservazione per il momento lineare, se si vanifica una comp. della forza, allora si conserva
la relativa quantità di moto.

*Caso secondario - rotazione*
La situazione è analoga con coordinata ciclica, ma $q_j$ è coordinata la cui variazione $dd(q_j)$ corrisponde ad una variazione angolare lungo un asse del sistema.
Nuovamente, $T$ non contiene $q_j$ perché una rotazione del sistema non può modificare il magnitudo delle velocità.
$ Q_j = sum_i F_i dot pdv(r_i, q_j) $
in questo caso la derivata parziale però ha significato diverso. Vogliamo mostrare che in questo caso, con $q_j$ coordinata angolare, i $Q_j$ sono i componenti
della forza di torsione lungo l'asse cui si svolge la rotazione e $p_j$ è la componente del momento angolare lungo quell'asse.

Un cambiamento $dd(q_j)$ deve quindi corrispondere ad una variazione infinitesima del vettore $arrow(r_i)$, mantenendo costante il suo magnitudo.
#figure(
  image("./images/qj_rotation.png", width: 30%),
  caption:[
    Variazione di un vettore posizione sotto rotazione del sistema.
  ]
)
Il magnitudo si ottiene facilmente
$ abs(dd(arrow(r_i))) = r_i "sin" theta dd(q_j), quad abs(pdv(arrow(r_i), q_j)) = r_i "sin" theta $
in forma vettoriale
$ pdv(arrow(r_i), q_j) = hat(n) times arrow(r_i) $ <ausiliare1>
Il risultato ci permette di esprimere le forze generalizzate come
$ 
Q_j =& sum_i arrow(F_i) dot hat(n) times arrow(r_i)\
=& sum_i hat(n) dot arrow(r_i) times arrow(F_i)
$
da cui
$ Q_j = hat(n) dot sum_i arrow(N_i) = hat(n) dot arrow(N) $
che dimostra la prima parte. Manipolando similarmente $p_j$ con @ausiliare1, otteniamo la dimostrazione per la seconda parte:
$ p_j = pdv(T, dot(q)_j) = sum_i m_i arrow(v_i) dot pdv(arrow(r_i), q_j) = sum_i hat(n) dot arrow(r_i) times m_i arrow(v_i) = hat(n) times sum_i arrow(L_i) = hat(n) dot arrow(L). $

I teoremi di conservazione appena visti sono in stretta relazione con le _proprietà di simmetria_ del sistema.
Ad esempio se il sistema ha simmetria sferica, tutte le componenti del momento angolare si conservano, se 
invece la simmetria è solo su un asse, allora solo la rispettiva componente del momento angolare si conserva (e.g. $L_z$).

= Teorema di Noether

= Funzione energia e conservazione dell'energia

Ci aspettiamo di ottenere il teorema di conservazione dell'energia dalla formulazione lagrangiana, per sistemi in cui le forze sono derivabili da un
potenziale unicamente dalla posizione.

Consideriamo una Lagrangiana generale, funzione delle coordinate generalizzate $q_j$, delle velocità $dot(q)_j$ e anche con eventuale dipendenza esplicita dal tempo.
$ dv(L, t) = sum_j pdv(L, q_j) dot(q)_j + sum_j pdv(L, dot(q)_j) dot.double(q)_j + pdv(L, t). $ <lagrangiana_derivata>
dalle equazioni di Lagrange
$ pdv(L, q_j) = dv(,t) pdv(L, dot(q)_j) $
quindi possiamo riscrivere @lagrangiana_derivata come
$ dv(L, t) = sum_j dv(,t) (pdv(L, dot(q)_j)) dot(q)_j + sum_j pdv(L, dot(q)_j) pdv(dot(q)_j, t) + pdv(L, t).\
dv(L, t) = sum_j dv(,t) (dot(q)_j pdv(L, dot(q)_j) + pdv(L, t).
$
Da cui segue immediatamente la formulazione cercata
$ dv(,t) (sum_j dot(q)_j pdv(L, dot(q)_j) - L) + pdv(L, t) = 0. $
Chiameremo la quantità tra parentesi _funzione energia_, denotata con $h$:
$ h(q_1,...,q_n; dot(q)_1, ..., dot(q)_n; t) = sum_j dot(q)_j pdv(L, dot(q)_j) - L $
possiamo quindi esprimere la condizione precedente come:
$ dv(h, t) = - pdv(L, t) $
Questo risultato è importante, esprime due concetti fondamentali sulla natura del sistema:
+ se la variazione temporale della lagrangiana è nulla, allora la quantità $h$ resta costante.
+ la Lagrangiana non è necessariamente una costante del moto anche se eventualmente non avesse dipendenza esplicita dal tempo.




