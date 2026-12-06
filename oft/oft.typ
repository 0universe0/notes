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

#title[
  Onde, Fluidi e Termodinamica
]

#outline()

= Onde

=== Onde in una corda tesa

#figure(
  image("images/elemento_corda_tesa.png", width: 30%),
  caption: [
    Tratto infinitesimo di corda tesa
  ]
)

Considerando un tratto infinitesimo di corda tesa vogliamo descrivere la propagazione delle onde al suo interno.
$ s(x,t): "funzione spostamento dall'equilibrio della corda" $
la forza risultante sugli assi è:
- $d F_x = T ("cos" alpha' - "cos" alpha)$
- $d F_y = T ("sin"alpha' - "sin" alpha)$
Per spostamenti infinitesimi della corda possiamo sviluppare come segue le funzioni periodiche:
$ "sin" alpha = alpha - alpha^3 / (3 !) + ..., quad "cos" alpha = 1 - alpha^2 / (2 !) + ..., quad "tan" alpha = alpha + alpha^3/(3 !) + ... $
Dove trascuriamo i termini di ordine superiore al primo:
$ "sin" alpha tilde.eq "tan" alpha tilde.eq alpha, quad "sin" alpha' tilde.eq "tan" alpha' tilde.eq alpha', quad "cos" alpha tilde.eq 1, quad "cos" alpha' tilde.eq 1. $
sostituendo i risultati nelle identità per la forza:
- $d F_x = 0$
- $d F_y = T ("tan" alpha' - "tan" alpha) = T pdv(,x) ("tan" alpha) d x$
Assumendo simili $alpha$ e $alpha'$ corrispondenti ad un piccolo $d x$ vale:
$ "tan" alpha = pdv(s(x,t), x) arrow.r.long d F_y = T pdv(s(x,t),x,[2]) d x $
a questo punto usiamo il principio della dinamica di Newton per trovare la velocità di propagazione della perturbazione nella corda tesa, considerando la sua densità:
$ "su dm vale: " a = pdv(s(x,t), t,[2]) = dv(F_y, m) $
$ dd(m) = rho_l/("cos" alpha) tilde.eq rho_l dd(x) "se la corrda è omogenea e calibra (S = cost.)" $
$ T pdv(s(x,t), x, [2]) dd(x) = rho_l dd(x) pdv(s(x,t), t, [2]) arrow.r.long.double pdv(s(x,t), t, [2]) = T/ rho_l pdv(s(x,t),x,[2]) $
da cui ricaviamo, essendo l'equazione delle onde:
$ v = sqrt(T/rho_l) $
Questo dipo di onda si dice trasversale, gli elementi sono in moto in direzione trasversale rispetto a quella di propagazione dell'onda.

=== Effetto doppler
#figure(
  image("images/doppler.png", width: 30%),
  caption: [
    effetto doppler
  ]
)
Immaginiamo di avere una sorgente e un ricevitore. la sorgente emette:
$ nu = N / (Delta t) $
da qui possiamo risalire alla lunghezza d'onda conoscendo la velocità di propagazione perché vale:
$ nu = N /(Delta t) = (v Delta t)/(lambda Delta t) = v/lambda $
Il ricevitore conta $N$ fronti d'onda per unità di tempo se entrambi restano alla stessa distanza e immobili.
La frequenza percepita dal ricevitore è $nu_R = nu$.
Immaginiamo ora di osservare il fenomeno con la sorgente in moto relativo uniforme rispetto al ricevitore, a questo punto la lunghezza d'onda rilevata dal
ricevitore dipende dalla velocità della sorgente secondo:
$ lambda = lambda_0 - v_S t $
questo implica che la frequenza percepita dal ricevitore sia:
$ nu_R = v/lambda = v/(lambda_0 - v_S t) = v/(v/nu_0 - v_S/nu_0) = v/(v - v_S) nu_0 $
con $nu_0$ frequenza di emissione. Questo vale sia se la sorgente si avvicina $v_S > 0 arrow.r.long nu_R > nu_0$ che viceversa $v_S < 0 arrow.r.long nu_R < nu_0$.

Se invece è il ricevitore a muoversi rispetto alla sorgente, esso conta un numero differente di creste d'onda per unità di tempo:
$ nu_R = N/(Delta t) = ((v + v_R) Delta t)/(lambda Delta t) $


=== Propagazione onde in un gas
La velocità di propagazione di onde in un gas è:
$ v = sqrt(E/rho) $

= Fluidi
== Teorema di Bernoulli
#figure(
  image("images/bernoulli_tubo.png", width: 30%),
  caption: [
    Tubo di flusso con allargamento/restringimento di sezione e aumento/diminuzione portata
  ]
)
Consideriamo il volume infinitesimo che compreso tra $S_1$ e $S_2$ si sposta tra $S_1'$ e $S_2'$, vogliamo che sia lo stesso per via delle seguenti condizioni iniziali sul fluido:
- $rho = "cost."$
- $eta = 0$ incomprimibile
per cui deve valere, con $d V_1 = S_1 d s_1$ e $ d V_2 = S_2 d s_2$:
$ dd(V_1) = dd(V_2) $
a questo punto, dobbiamo tenere conto del lavoro meccanico eseguito dalle forze in gioco sul fluido. Le forze di pressione sono ortogonali al moto e quindi non apportano nessun contributo.
La forza peso contribuisce alla produzoine di lavoro secondo:
$ dd(W_p) = p_1 S_1 dd(s_1) - p_2 S_2 dd(s_2) = p_1 dd(V_1) - p_2 dd(V_2) $
La variazione di energia potenziale contribuisce al principio di conservazione dell'energia cinetica:
$ dd(W) = - dd(E_K) = - dd(m) g (z_2 - z_1) = - rho dd(V) g (z_2 - z_1) $
che risulta:
$ dd(W) + dd(W_p) = 1/2 dd(m) (v_2^2 - v_1^2) = 1/2 rho dd(V) (v_2^2 - v_1^2) = dd(E_K) $
da cui:
$ - rho dd(V) g (z_2 - z_1) + p_1 dd(V_1) - p_2 dd(V_2) = 1/2 rho dd(V) (v_2^2 - v_1^2) $
e separando $dd(V_1)$ e $dd(V_2)$ abbiamo:
$ 1/2 rho v_2^2 + rho g z_2 + p_2 = 1/2 rho v_1^2 + rho g z_1 + p_1 $
da cui per ogni sezione vale:
$ 1/2 rho v^2 + rho g z + p = "cost." $

= Primo principio della termodinamica

== Sistemi e stati termodinamici

Studiamo il comportamento macroscopico di sistemi assimilabili continui con u numero di elementi costituenti dell'ordine del numero di Avogadro $ tilde 10^(23) $. Descriveremo le trasformazioni che il sistema puo subire e gli scambi energetici che ne risultano con l'ambiente circostante.

La termodinamica classica origina dal problema di produzione di lavoro con mezzi tecnici

*Sistema termodinamico*:
è una porzione del mondo costituita da una o più parti (es. volume di gas, blocchi di solidi diversi).

*Ambiente*:
insieme costituito da una o più parti con cui il sistema può interagire (es. aria, fluido in cui il sistema è immerso etcc.), determina caratteristiche fisiche macroscopiche del sistema e la loro evoluzione.

=== Sistema
*Aperto*:
se avvengono scambi di energia e di materia con l'ambiente esterno.
*Chiuso*:
se sono esclusi scambi di materia.
*Isolato*:
Non avvengono scambi di energia o materia con un altro sistema esterno (ambiente).

noi tratteremo sistemi chiusi, che possono scambiare solo energia.

=== Descrizione sistema termodinamico

Numero ridotto di grandezze fisiche misurabili direttamente dette coordinate o variabili termodinamiche (es. volume, pressione, temperatura, massa, concentrazione, densitá, etc.).

*Variabili globali*
Esprimono prop. globali del sistema dipendenti da dimensine o estensione dello stesso. Si chiamano variabili estensive e sono additive (massa, volume).

*Variabili locali*
Esprimono prop. locali variabili da punto a punto. Si chiamano variabili intensive e non sono additive (pressione, temperatura, densità).

== Equilibrio termodinamico

Stoato di quilibrio quando le vt sono costanti nel tempo.
- equilibrio meccantico: di forze e momenti
- equilibrio chimico: no reazioni chimi che o trasferimenti di un ocmponente del sistema nel sistema stesso
- equilibrio termico: temperatura uguale ovunque

Se il sistema è in equilibrioa llora esiste una relazione tra le coordinate termodinamiche esprimibile come equazione di stato.
es. $f(p, V, T) = 0$. Una evoluzione del sistema spontanea o per interazione si chiama trasformazione termodinamica del sistema. Ai fini del calcolo si considerano anche trasformazioni infinitesime in cui le ct differiscono infinitesimamente, es. dp dV o dT.

== Definizione di temperatura. Termometri
Precisiamo il concetto di equilibrio termico. 
Considero sistemi A, B in equilibrio termodinamico con A a $T_A$ e B a $T_B$.
I sistemi sono in equilibrio termico quando $T_A = T_B$.
#align(center)[ 
    La temperatura è l'indice di equilibrio termico tra due sistemi
] 
Verifica sperimentale: principio dell'equilibrio termico. Se i sistemi sono ciascuino in equilibrio termico con il sistema C, con $T_A = T_C$ e con $T_B = T_C$, allora vale $T_A = T_B$ e i sistemi A e B sono iun equilibrio termico.
Possiamo generare questa condizione tenendo due sistemi a contatto. Si parla di parete diatermiche se si sraggiunge l'eq. termico, altrimenti la parete si dice adiabatica (nella realtà questo caso è limite e si raggiunge per tempi brevi).

#align(center)[ 
    Un sistema si dice adiabatico se è circondato da pareti adiabatiche
] 

=== Definizione operativa di temperatura

= Sistemi adiabatici, esperimenti di Joule e calore
Nel 1800 Joule fa esperimenti su effetti termici del lavoro meccanico. Processi finalizzati ad aumentare la temperatura del sistema.
Il sistema \chem{H2O e dispositivo meccanico è racchiuso da pareti adiabatiche. Risulta che il lavoro speso per pari massa di acqua è sempre proporzionale alla variazione di temperatura dell'acqua stessa.
Se il sistema è diabatico allora il lavoro è indipendente dal tipo di trasformazione che collega i due stati termodinamici.
$ W_("ad") = -Delta U = U_("in") - U_("fin") $
La $U$ è funzione dipendente dallo stato del sistema (coordinate), ha le dimensioni di un energia. La formula permette una definizione operativa di energia $U$. Se ora decidiamo di inserire un corpo 

= Primo principio della termodinamica

== Trasformazioni termodinamiche. Lavoro e calore.

=== Trasformazioni adiabatiche

Una qualsiasi traformazione in cui _il sistema non scambia calore con l'ambiente_: $Q=0$.
Il primo principio risulta $ W = - Delta U $

Chiariamo qualche dettaglio riguardo al tipo di parete che potremo trovare in esame:
- parete diatermica: permette lo scambio di calore
- parete adiabatica: proibisce lo scambio di calore

=== Trasformazioni reversibili e irreversibili
- reversibile: avviene attraverso stati di equilibrio e in assenza di forze dissipative
- irreversibile: se non si verifica la precedente per mancanza di 1, 2 o entrambe.

== Calorimetria
Nella trattazione trascuriamo la dilatazione termica, riconducendoci ad un caso in esame con
lavoro meccanico nullo.

+ cediamo $Q$ ad una massa d'acqua
+ misuriamo con dispositivo di Joule il lavoro necessario a produrre la medesima $Delta T$ nell'acqua.
+ poniamo $|Q| = W$

Nel limite di $d T$ si trova $ Q = m c (T_("fin") - T_("in")) $ con $c$ grandezza specifica del materiale
che chiamiamo _calore specifico_. Il calore è grandezza estensiva, mentre il calore specifico intensiva.
#align(center)[
  #set text(font:"Noto Sans Miao")
  il calore specifico è il $Q$ necessario da scambiare con l'unità di massa di una data sostanza a $T$ per farne variare
  la temperatura di $1 K$.

  il prodotto $C = m c$ è la _capacità termica_ del corpo, ovvero il $Q$ necessario a variare di $1 K$ la $T$ del corpo.
]
Vale infinitesimale $ d Q = m c d T $ segue $ c = 1 / m (d Q)/(d T) $
sfruttando questa relazione, possiamo determinare la $T_("e")$ di due corpi a contatto termico eguagliando $Q_1 = - Q_2$ il calore ceduto e quello assorbito: $ m_1 c_1 (T_e - T_1) = m_2 c_2 (T_e - T_2) $
Ovviamente se $c(T)$ risulta $Q = integral d Q = m integral_(T_("in"))^(T_("fin")) c(T) d T$.
Se il caso lo permette, possiamo considerare il calore scambiato da un numero di moli $n$ di una sostanza e definire il _calore specifico molare_:
$ c = 1 / n (d Q)/(d T) $
da cui $ d Q - n c d T, quad Q = n c (T_f - T_i), quad Q = n integral_(T_i)^(T_f) c(T) d T. $
=== Caloria
Quantità di calore da cedere ad un grammo di acqua per variare la sua $T$ da $14.5 degree C$ a $15.5 degree C$. Una caloria vale: $1 "cal" = 4.1868 J$.

Precisiamo che vale, se la trasformazione avviene con $d W = 0$ e quindi $d Q = d U$: $ c = 1/m (d U)/(d T), quad c = 1/n (d U)/(d T). $

=== Misura dei calori specifici
Un sistema isolato termicamente dall'ambiente, tramite pareti adiabatiche, è composto da un recipiente di liquido, una turbina per favorire la distribuzione di calore all'interno del recipiente ed un termometro, alla temperatura $T_2$ con $C_1 = m c$ per il liquido e $C_2$ per i restanti componenti, per misurare il calore specifico molare di una sostanza si immerge un corpo esterno a $ T_1 > T_2 $ e si misura la stessa con: $ m c_x (T_e - T_1) = (C_1 + C_2)(T_e - T_2). $

=== Calori specifici dei solidi
L'andamento tipico del calore specifico molare delle sostanze in funzione della temperatura dipende da un parametro chiamato $T_D$ _temperatura di Debye_ che misura la coesione del materiale. Per $T/T_D > 1$ il valore è circa costante, eguale per tutte le sostanze solide $tilde 25 " J mol"^(-1) K^(-1)$ (Legge di Dulong-Petit).

=== Sorgenti di calore
Le sorgenti di calore o serbatoi, sono corpi con capacità termicha praticamente infinita, possono scambiare calore mantenendo costante la loro temperatura.

== Processi isotermi. Cambiamenti di fase
I _cambiamenti di fase_ sono una classe di processi isotermi. Ad esempio, un liquido evapora costantemente a qualunque $T$, quando la pressione massima del vapore eguaglia quella esterna si ha _l'ebollizione_. Per definire la scala Celsius a $0 degree C$ si poneva il punto fisso di fusione del ghiaccio, mentre a $100 degree C$ si poneva l'ebollizione dell'acqua. Gli scambi di calore che accompagnano i cambiamenti di fase sono quantità ben definite, si chiamano _calori latenti_ e si indicano con $lambda$.
Per le sostanze pure vale: $ Q = m lambda. $

== Trasmissione del calore
Tre meccanismi distinti completano la trattazione sulla trasmissione del calore:
+ conduzione
+ convezione
+ irraggiamento

=== Conduzione di calore
Tracciamo superfici isoterme in un corpo esteso di temperatura non-uniforme. Il luogo dei punti che descrive superfici isoterme è $T(x,y,z) = "cost."$
La conduzione del calore è regolata dalla _legge di Fourier (1815)_:
#align(center)[
  Sia $d S$ un elemento di superficie isoterma, $dv(T,xi)$ il modulo del gradiente di temperatura ortogonale a $d S$ e diretto nel verso delle temperature crescenti,
   il calore passante in $d S$ nel tempo $d t$ è: $ d Q = - k dv(T,xi) d S d T $
 ]
dove $k$ è una grandezza chiamata _conducibilità_ o _conduttività termica_ tipica del materiale $"J "m^(-1) s^(-1) K^(-1)$. Il segno negativo indica la trasmissione di calore verso il luogo dei punti in cui $T$ è minore. (esercizio a p. 422)

=== Convezione del calore
Gli effetti di conduzione sono molto efficaci quando si scaldano ad esempio metalli. Per quanto riguarda liquidi e gas, gli effetti della conduzione sono molto lievi, un effetto più rilevante è la creazione di correnti convettive dovute alla maggiore spinta di Archimede percepita dalle molecole più calde, ad esempio a contatto con una superficie riscaldante, responsabile dei moti di masse d'aria nell'atmosfera o delle correnti marine, con effetti sul clima ed il meteo.

=== Irraggiamento
Un corpo a $T$ emette energia come onde elettromagnetiche. Il potere emissivo del corpo $epsilon$, ovvero energia emessa per unità di tempo e per unità di superficie, si ottiene con la _legge di Stefan-Boltzmann_: $ epsilon = sigma e T^4 $ con $sigma = 5.67 dot 10^(-8) " J "m^(-2) s^(-1) K^(-4)$, ed $e$ chiamata _emissività_ variabile tra 0 e 1. Nel caso di $e = 1$ si ha una _superficie nera_ che a parità di temperatura ha il massimo potere emissivo.

Analogamente corpo assorbe energia em che lo colpisce, una _sup. nera_ assorbe tutta l'energia incidente. Se il bilancio _assorbimento/emissione_ è in equilibrio allora la temperatura del corpo resta costante. Il sole irraggia energia alla sup. terrestre $(1.37 dot 10^3 " J" m^(-2) s^(-1))$.

=== Parte adiabatica. Vaso Dewar
Borraccia, isolamento ad esempio dell'azoto liquido, etc. Si realizza un vaso doppio con pareti termicamente poco conducibili, separate dal vuoto. Resta l'opzione di trasmissione di calore per irraggiamento, bassa a basse temperature.

=== Passaggio di calore da un solido a un fluido
Es. termosifoni, il fenomeno è complesso perché coinvolge conduzione, convezione ed irraggiamento. Nel limite $Delta T = T - T_0$ piccolo, possiamo usare una legge scoperta da Newton: $ Q = h (T - T_0) S t. $ dove $h$ si chiama _conducibilità termica esterna_.

== Dilatazione termica di solidi e liquidi
Aumento del volume dei solidi al crescere della temperatura. Se ne tiene conto costruendo ferrovie, ponti ed edifici per evitare che le deformazioni provochino incidenti o danni strutturali. Per $Delta T$ piccolo la variazione di lunghezza di un corpo lungo una delle sue dimensioni è proporzionale alla variazione di $T$, a pressione costante: $ Delta l = beta l Delta T, quad "ovvero" quad l + Delta l = l(1 + beta Delta T) $
con $beta$ _coefficiente di dilatazione lineare_ caratteristico del materiale, vale: $ beta = 1 / l (Delta l) / (Delta T) $
Una precisazione per quanto riguarda la tipologia di corpo coinvolto nella dilatazione termica:
+ corpo isotropo: $lambda$ costante in ogni direzione, la forma resta la medesima durante la variazione di $T$
+ corpo anisotropo: es. solidi cristallini, $lambda$ varia a seconda della direzione, anche la deformazione è dipendente dalla direzione.

Considerando un copo isotropo a forma di parallelepipedo risaliamo al _coefficiente di dilatazione cubica_: $ alpha = 1 / V (Delta V) / (Delta T) $ con $V + Delta V = 
l_1(1 + beta Delta T)l_2(1 + beta Delta T)l_3(1 + beta Delta T) = V(1 + beta Delta T)^3 approx V(1 + 3 beta Delta T)$ da cui segue $Delta V = V 3 beta Delta T = V alpha Delta T$. Nella precedente l'approssimazione è giustificata dalla trascurabilità dei termini $beta^2$ e $beta^3$, i valori tipici di $beta$ sono sempre inferiori a $10^(-3) K^(-1)$. Nei corpi isotropi $alpha = 3 beta$, nello stesso modo si trova che per lastre piane isotrope il _coefficiente di dilatazione superifciale_ è $2 beta$.

In generale all'aumentare del volume del corpo che si dilata, diminuisce la sua densità. Ad eccezione dell'acqua che tra $0 degree C$ e $4 degree C$ ha coefficiente di dilatazione cubica negativo, pertanto all'aumentare della temperatura il volume di una massa di acqua a $T$ compresa tra i valori elencati si riduce e la densità aumenta con picco a $4 degree C$. Per esempio in un lago, moti convettivi dovuti a basse temperature a contatto con la superficie dell'acqua spingono le acque abissali in superficie, quando il lago è a $4 degree C$ questo processo cessa, lasciando spazio al raffreddamento delle acque superficiali fino alla glaciazione.

== Considerazioni conclusive
+ Primo principio della termodinamica: equaizone fondamentale del bilancio energetico, di riferimento per ogni problema termodinamico
+ calore: meccanismo di scambio energetico microscopico
+ temperatura: indice di equilibrio termico tra sistemi, se due corpi a $T$ diverse sono posti a contatto essi tendono verso l'equilibrio termico

= Gas ideali e reali

== Leggi dei gas. Equazione di stato dei gas ideali

All'avvicinarsi di un gas alla condizione di bassa pressione e temperatura elevata rispetto a quella di condensazione relativa alla pressione raggiunta, il comportamento dei gas ideali è meglio approssimato dalle seguenti leggi di trasformazione, visibili graficamente nel piano di Clapeyron (p,V):
#figure(
  image("/images/piano_di_clapeyron.png", width: 30%),
  caption: [
    Piano di Clapeyron con stati di equilibrio isotermi iperboloidi
  ]
)

=== Legge isoterma di Boyle
Per passaggi tra stati di equilibrio termico, nel caso di gas ideali, vale indipendentemente dalla trasformazione:
$ p_1 V_1 = p_2 V_2 $ <isoterma_boyle>

=== Legge isocora di Volta-Gay Lussac
Per trasformazioni a volume costante vale la relazione lineare al variare della temperatura:
$ p = p_0 (1 + beta t) $ <isocora_volta_gay_lussac>
rappresentata da una retta parallela all'asse della pressione (ordinate)

=== Legge isobara di Volta-Gay Lussac
Per trasformazioni a pressione costante vale la relazione lineare al variare della temperatura:
$ V = V_0 (1 + alpha t) $
rappresentata da una retta parallela all'asse del volume (ascisse).
Dove le costanti $alpha$ e $beta$ sono:
$ alpha = beta = 1/(273.15 degree C) $


Sintetizzando:
$ V = V_0 alpha (1/alpha + t) = V_0 alpha T $
$ p = p_0 alpha (1/alpha + t) = p_0 alpha T $
dove con $T = 273.15 + t$ è la temperatura espressa in Kelvin.

=== Legge di Avogadro

Volumi eguali di gas diversi, alla stessa temperatura e pressione, contengono lo stesso numero di molecole. 
La deduzione di Avogadro fu sperimentale, vide che combinando attraverso reazioni chimiche due gas, alla stessa temperatura e pressione originando un composto, i volumi delle quantità di gas partecipanti alla reazione erano in rapporti semplici (es. 2:1, 1:1, 1:2).
Si riferisce ovviamente a gas con comportamento ideale.

Sia $M$ la massa totale del gas e $m$ la massa delle singole molecole che lo compongono, si ha il numero di molecole $N = M/m$, dove $m = A m_U$ la massa della molecola si ottiene moltiplicando il numero di massa atomica per l'unità di massa atomica relativa alla composizione della molecola.
$ m = A m_U = A dot 1.6604 dot 10^(-27) "kg" arrow.r.long.double N = 6.0221 dot 10^(26) M/A $
Se consideriamo una massa $M$ numericamente uguale ad $A$, quindi $A$ chilogrammi di gas, chiamata _chilomole_ abbiamo:
$ N = N_A = 1/m_U = 6.0221 dot 10^(26) quad "molecole/chilomole" $
detto _numero di Avogadro_, invece considerando $M$ pari ad $A$ grammi di gas, otteniamo una _mole_, ed il numero di Avogadro è:
$ N_A = 6.0221 dot 10^(23) quad "molecole/mole" $
La legge di Avogadro definisce la _settima unità fondamentale_ del SI, la _quantità di materia_.

Una mole è la quantità di materia che contiene tante entità elementari quanti sono gli atomi contenuti in $0.012 "kg"$ dell'isotopo #ch("^12 C") del carbonio, quindi $N_A = 6.0221 dot 10^(23)$ entità elementari.

Ovviamente ad una quantità di materia individuata da un certo numero di moli corrispondono masse diverse, a seconda della sostanza considerata. Queste masse contengono però lo stesso numero di molecole.

La legge di Avogadro implica che a condizioni di temperatura e pressione fissate, una mole di qualsiasi gas occupa lo stesso volume.
A pressione atmosferica $p_0$ e temperatura $T_0 = 273.15 K$, il volume vale:
$ V_m = 0.022414 m^3 = 22.414 "litri" $
$V_m$ volume molare. Quindi $n$ moli occupano un volume $n V_m$.

=== Equazione di stato del gas ideale

Se a $p_0$, $T_0$ il volume è $n V_m$ per $n$ molecole di gas, lasciando il volume invariato e variando la temperatura fino a $T$, dalla legge isocora @isocora_volta_gay_lussac vale:
$ p_T = p_0 alpha T $
$ p_T V_0 = p_0 V_0 alpha T = p_0 V_T $
Queste sono coordinate termodinamiche appartenenti ad uno stato di equilibrio a temperatura $T$, vale @isoterma_boyle:
$ p_T V_0 = p_0 V_T = p V $
da cui:
$ p V = p_0 V_0 alpha T = n p_0 V_m alpha T $
dove il prodotto $p_0 V_m alpha$ è costante universale:
$ p V = n R T $ <equazione_gas_ideale>
con $R = 8.314 "J/mole K"$.

*Definizione di Gas Ideale*
#align(center)[
  _un gas ideale è un sistema in cui le coordinate termodinamiche in uno stato di 
  equilibrio obbediscono all'equazione di stato di un gas ideale_ @equazione_gas_ideale
]

Dalla precedente mantenendo costanti due coordinate termodinamiche otteniamo le precedenti leggi sulle trasformazioni dei gas.
La forma alternativa permette l'utilizzo della costante di Boltzmann ricordando che $n = N/N_A$:
$ p V = N/N_A R T = N k_B T $
dove la costante di Boltzmann:
$ k_B = R/N_A = 1.3807 dot 10^(-23) "J/K" $
in terzo luogo possiamo usare $rho = M / V$ e $M = A n$:
$ p/rho = (R T)/A $

=== Relazione di Mayer e $gamma$
Per i gas ideali vale sempre la relazione di Mayer tra la costante $R$, e i calori specifici a volume e pressione costanti:
$ R = c_P - c_V $
Inoltre possiamo esprimere il rapporto $gamma$ usando la relazione di Mayer, utile per trasformazioni di tipo adiabatico come:
$ gamma = c_P / c_V = 1 + R/c_V = (1 - R/c_P)^(-1) $

Sperimentalmente a temperatura ordinaria, per i gas ideali vale che:
- monoatomici: $c_V = 3/2 R = "cost." arrow.r.long c_P = 5/2 R$, $gamma = 5/3$.
Questi gas sono rari, ad esempio troviamo il #ch("Na"), #ch("Hg").
- biatomici: $c_V = 5/2 R = "cost." arrow.r.long c_P = 7/2 R$, $gamma = 7/3$.
Sono più comuni, tra di essi ci sono #ch("H2"), #ch("N2"), #ch("O2") etc.
- biatomici specifici e poliatomici: $c_P, c_V$ variabili con $T$ a seconda del gas:
$ c_P/R = a + b T + c T^2 $
ad esempio possono essere #ch("F2"), #ch("Cl2"), #ch("NH3")...

=== Trasformazioni isoterme di gas ideali

Vale in generale:
$ Delta U = 0, quad Q_("AB") = W_("AB"), quad p_A V_A = p_B V_B $
se la trasformazione è reversibile vale inoltre:
$ Q_("AB") = W_("AB") = integral_A^B p dd(V) = integral_A^B (n R T)/V dd(V) = n R T "ln" (V_B/V_A) $
Per trasformazioni isoterme reversibili, lo scambio di calore è sempre diverso da zero. L'espansione libera di Joule è un esempio di _trasformazione adiabadica ed isoterma irreversibile_.

*Espansione libera di Joule*
Trasformazione adiabatica irreversibile in cui non si svolge lavoro:
$ Q = 0, quad W = 0 arrow.r.long Delta U = 0 $
#figure(
  image("images/joule_free_expansion.png", width: 30%),
  caption: [
    Espansione libera di Joule, un gas si espande nello volume disponibile 
    all'apertura del rubinetto
  ]
)

=== Trasformazioni adiabatiche di gas ideali

Valgono le seguenti considerazioni:
$ W_("AB") = n c_V (T_A - T_B) = c_V/R (p_A V_A - p_B V_B) = 1/(gamma - 1) (p_A V_A - p_B V_B) $

Se la trasformazione è reversibile valgono invece:
- $T V^(gamma - 1) = "cost."$
- $p V^gamma = "cost."$
- $T p^((1 - gamma)/gamma) = "cost."$

#figure(
  image("images/adiabatica_gas_ideale.png", width: 30%),
  caption: [
    Adiabatica gas ideale
  ]
)

=== Trasformazioni (reversibili) di gas ideali mono/bi-atomici
- $Delta U = Q - W$ primo principio della termodinamica
- $Delta U = n c_V Delta T$ per ogni trasformazione di gas ideale
- $Q = n c_V Delta T$ se $V = "cost."$
- $p V = n R T$ in uno stato di equilibrio (iniziale/finale/intermedio)
- $c_P - c_V = R$ Relazione di Mayer

La trasformazione è reversibile? Se si, allora vale $p V = n R T$ e $dd(W) = p(V) dd(V)$, il lavoro si ottiene per via geometrica dal piano di Clapeyron.

= Secondo principio della termodinamica
== Enunciati
Il problema pratico della trasformazione di "calorico in forza motrice" portò Carnot nel 1824 a formulare fondamenti del secondo principio.
#figure(
  image("images/macchina_ciclo_termico.png", width: 30%),
  caption: [
    Macchina a ciclo termico che scambia calore con due sorgenti, il calore viene convertito in lavoro, mai integralmente.
  ]
)<macchina_ciclo_termico>

Considerando due corpi a contatto, il calore passa da quello caldo a quello freddo fino all'equilibrio termico. Non passa mai spontaneamente da quello freddo a quello caldo.

=== Secondo principio della termodinamica
Trasformazione in postulati di questi due limiti sperimentali.

- Enunciato di _Kelvin-Planck_: è impossibile realizzare un processo che come unico risultato abbia la trasformazione in lavoro del calore fornito da una sorgente a temperatura uniforme
- Enunciato di _Clausius_: è impossibile realizzare un processo che come unico risultato abbia il trasfrerimento di una quantità di calore da un corpo ad un altro a temperatura maggiore

È essenziale l'uso dell'aggettivo "_unico_" per i postulati. Conseguenza del postulato K-P: in un processo ciclico che produce lavoro sono necessarie sempre almeno due sorgenti, con $Q_A > |Q_C|$, e quindi secondo la (@macchina_ciclo_termico), $eta < 1$.

== Reversibilità e irreversibilità
Considerazioni sull'ambiente. In generale _una trasformaizone reversibile non comporta alterazioni permanenti, ovvero è sempre possibile riportare nei rispettivi stati iniziali il sistema e l'ambiente che con esso interagisce_.

In generale _una trasformazione irreversibile impedisce di tornare allo stato di partenza senza modificare il resto dell'universo_. È l'ambiente a subire una modifica irreversibile se riportiamo il sistema ad uno stato iniziale.

== Teorema di Carnot
Prima precisazione quantitativa dell'enunciato di K-P. Consideriamo il sistema seguente con le macchine X e R.

#figure(
  image("images/12_4.png", width: 30%),
  caption: [
    $eta_X = W/Q_2, quad eta_R = W/Q_2^'$
  ]
)

Ipotizziamo $eta_X > eta_R$, dal primo principio $Q_2 + Q_1 = W = Q_2^' + Q_1^'$ segue:
$ W/Q_2 > W/Q_2^', quad Q_2 < Q_2^', quad Q_2 - Q_2^' < 0 $
da cui
$ Q_1 - Q_1^' = Q_2^' - Q_2 > 0 $
Questi risultati indicano che:
+ la macchina assorbe calore $Q = Q_1 - Q_1^' > 0$ dalla sorgente a $T$
+ non c'è scambio di lavoro con l'ambiente esterno
+ dalla macchina alla sorgente passa $-Q = Q_2 - Q_2^' < 0$ a $T$

Alla fine di un ciclo passa $Q$ dalla sorgente fredda a quella calda, in contrasto con l'enunciato di Clausius. Allora deve essere sbagliata l'ipotesi, quindi $eta_X <= eta_R$. Il ragionamento è analogo se scambiamo le macchine e facciamo fare ad X la parte del frigorifero, troviamo $eta_X >= eta_R$, che vale solo se:
$ eta_X = eta_R $

Quindi il _teorema di Carnot_ afferma che tutte le macchine reversibili in lavoro tra le stesse sorgenti a $T_1$ e $T_2$ hanno rendimento eguale; qualunque altra macchina lavorante tra le stesse sorgenti non può avere rendimento maggiore. Il risultato è indipendente dal sistema in cui si compie il ciclo.

Considerando questo risultato e ricordando il _ciclo di Carnot a gas ideale_ $(eta = 1 - T_1/T_2$ deduciamo che questo rendimento è quello di tutte le macchine reversibili che lavorano con sole due sorgenti a $T_1$ e $T_2$. Inoltre il TdC. vale per sistemi con macchine che lavorano con più sorgenti. La macchina reversibile impone il limite massimo per i rendimenti possibili. Vale:
$ Q_1 / T_1 + Q_2 / T_2 = 0 $
Fissate le temperature con $T_2 > T_1$ per il TdC. vale che $eta_R = eta_("max") = 1 - T_1/T_2$. La macchina reversibile è quella che meglio sfrutta il calore ricevuto e che quindi fornisce il lavoro massimo.
$ W_("max") = Q_A eta_R = Q_A (1 - T_1/ T_2) = T_1 (Q_A/T_1 - Q_A/T_2) $
A parità di lavoro fornito, la macchina reversibile è quella che assorbe meno calore:
$ Q_("min") = W/eta_R = W/(1- T_1/T_2) $

A questo punto risulta naturale chiedersi se ci sia un modo privilegiato di scegliere condizioni iniziali che elevino il valore di $eta_("max")$. Ebbene realizzando la seguente macchina essa produce lavoro $W + W^' < W$ perché $W^'$ assorbito dalla macchina $F$ è negativo.

#figure(
  image("images/maximize_eta.png", width: 30%),
  caption: [
    $ eta = (W + W^')/Q_2 = (Q_1 + Q_2 - Q_1^' + Q_2^')/Q_2 = (Q_2 + Q_2^')/Q_2 = 1 - Q_2^' / Q_2 $
  ]
)
L'unica scelta praticabile è $T_2 >> T_1 = T_("amb")$.
#figure(
  image("images/eta_dependency_T_2.png", width: 30%),
  caption: [
    Dipendenza di $eta$ da $T_2$
  ]
)

In realtà ogni macchina è irreversibile, il rendimento approssimato è:
$ eta^' = 1 - T_1^' / T_2^' < 1 - T_1/T_2 = eta_R $
dove $T_1^' > T_1$ durante la compressione isoterma e $T_2^' < T_2$ durante l'espansione isoterma. La presenza di forze di attrito impedisce l'utilizzazione completa del lavoro prodotto, il rendimento di macchine reali è inferiore a quello di macchine reversibili pure.

== Teorema di Clausius
Data una macchina $M$ che scambia calore con $n$ sorgenti vale:
$ sum_(i = 1)^n Q_i/T_i <= 0 $

dim. p 385 mazz vecchio

== Funzione di stato Entropia
A e B sono stati qualunque di un s.t. tra i quali passiamo con trasformazioni reversibili 1 e 2, es. gas diagramma $(p, V)$.
#figure(
  image("images/p_V_relationship.png", width: 30%),
  caption: [
    caratteristica $(p,V)$ di un gas
  ]
)<p_V_relationship>
percorrendo su (1) e (-2) otteniamo un ciclo reversibile.
$ integral.cont (d Q)/T = 0 = integral_A^B ((d Q)/T)_(1) + integral_B^A ((d Q)/T)_(-2)= integral_A^B ((d Q)/T)_(1) - integral_A^B ((d Q)/T)_(2) $

quindi abbiamo l'uguaglianza tra i valori integrali lungo il cammino A-B per qualunque traiettoria:

$ integral_A^B ((d Q)/T)_(1) = integral_A^B ((d Q)/T)_(2) = ... = integral_A^B ((d Q)/T)_(i) $

ovvero qualunque trasformazione reversibile che colleghi gli stati termodinamici A e B. Il risultato generale è indipendente dal tipo di trasformazione reversibile:
$ integral_A^B ((d Q)/T)_("rev") = S_B - S_A = Delta S $
Questa _funzione di stato_ introdotta ora si chiama _entropia_ (dal greco: trasformazione). La variazione di entropia è perfettamente definita, a differenza dell'entropia di uno stato che è definita a meno di una costante $S_O$ fissata a priori come riferimento.

In termini infinitesimi vale $d S = ((d Q)/T)_("rev")$. Seppur $d Q$ non sia un differenziale esatto, se diviso per $T$ è trasformazione reversibile, dà luogo al differenziale esatto $d S$. L'entropia è quantità additiva, dati $S_1, S_2$ risulta entropia complessiva dei due sistemi $S = S_1 + S_2$.

Nell'evoluzione di un sistema da stato A a B l'entropia del sistema in generale cambia, con dipendenza dagli stati A e B. L'unità di misura è $[S] = J / K$.

=== Diagrammi $"TS"$

Possiamo scegliere $S$ come variabile indipendente perché è funzione di stato. In genere si sceglie la coppia di variabili indipendenti $(S,T)$ per via del fatto che il calore è l'integrale della curva:
#grid(
  columns: (auto, auto),
  rows: (auto, auto),
  gutter: 3pt,
  align: center,
  grid.cell(
    colspan: 1,
    image("images/TS_curve.png", width: 100%),
  ),
  grid.cell(
    colspan: 1,
    image("images/TS_contour.png", width: 100%),
  ),
)
$ d Q_("rev") = T d S arrow.r.double.long Q_("rev") = integral_A^B T d S $

Un ciclo reversibile nel piano $(T,S)$ delimita un'area pari alla somma algebrica dei calori scambiati in totale dal sistema: $Q_A + Q_C$. Per il primo principio l'area equivale al lavoro compiuto.

In un piano $(T,S)$ una trasformazione isoterma reversibile è un segmento orizzontale ($T$ cost.), una trasformazione adiabatica reversibile segmento verticale ($S$ cost.), in questo ultimo caso infatti vale $d Q_("rev") = 0$ e $d S = 0$. Una trasformazione adiabatica reversibile è quindi isoentropica.

In seguito la rappresentaizone di un ciclo di Carnot:
#figure(
  image("images/TS_Carnot.png", width: 30%),
  caption: [
    ciclo di Carnot in un diagramma $T S$
  ]
)

Ricaviamo immediatamente $ Q_A = T_2 (S_2 - S_1), quad Q_C = T_1 (S_1 - S_2) $
$ Q = Q_A + Q_C = (T_2 - T_1) (S_2 - S_1) = W $
da cui il rendimento:
$ eta = 1 + Q_C/Q_A = 1 - T_1/T_2 $
Da notare inoltre che $S_2 - S_1 = Q_A/T_2 = -Q_C / T_1$, e che $W = (T_2 - T_1) (S_2 - S_1) = (T_2 - T_1) Q_A/T_2$ risultano essere le espressioni precedentemente trovate.

Riassumiamo brevemente il calcolo dell'entropia in due trasformazioni importanti:
+ Trasformazione _isoterma reversibile_ a $T$:
$ Delta S = Q/T $
+ Trasformazione _adiabatica reversibile_:
$ Delta S = 0 $
Inoltre per qualunque trasformazione ciclica la variazione di entropia è nulla per definizione, essendo la stessa funzione di stato:
$ Delta S = 0 $

=== Principio di aumento dell'entropia. Calcoli di variazione di entropia.
Consideriamo un caso analogo a @p_V_relationship in cui la $(1)$ sia irreversibile e la $(2)$ reversibile. Il ciclo (1, -2) è irreversibile, il teorema di Clausius risulta: $ integral.cont (d Q) / T = integral_A^B ((d Q)/ T)_1 + integral_B^A ((d Q) / T)_(-2) = integral_A^B ((d Q)/ T)_("irr") - integral_A^B ((d Q) / T)_("rev") < 0 $
dove l'ultimo integrale da la variazione di entropia (definita lungo una trasformazione reversibile passando dallo stato A allo stato B).
$ S_B - S_A = integral_A^B ((d Q) / T)_("rev") > integral_A^B ((d Q) / T)_("irr") $ <equation>
Il significato di questa espressione è importante. L'integrale $integral_A^B (d Q)/T$ calcolato lungo una generica trasformazione è dipendente dalla stessa, non ha quindi significato fisico eccetto che deve obbedire a @equation, e quindi deve essere minore dello stesso lungo una trasformazione reversibile (indipendente dalla trasformazione). Questo significa che calcolando l'integrale @equation non otteniamo la variazione di entropia, ma una quantità minore. Per calcolare la variazione di entropia dobbiamo calcolare l'integrale su una trasformazione reversibile da A a B.

In termini infinitesimi:
$ d S = ((d Q) / T)_("rev") > ((d Q) /T)_("irr") $
nel caso in cui il sistema sia isolato termicamente $(d Q = 0)$ vale:
$ S_B - S_A >= 0 arrow.r.double.long S_B >= S_A $ <aumento_entropia>
#align(center)[
  L'entropia di un sistema termicamente isolato non può diminuire: essa aumenta se la trasformazione è irreversibile, resta costante solo se la trasformazione è reversibile.
]

La @aumento_entropia descrive il _principio di aumento dell'entropia_, in termini infinitesimi:
$ d S >= 0 quad "sistema isolato" $
abbiamo la _formulazione matematica del secondo principio della termodinamica_.

Otteniamo un sistema isolato ogni qualvolta consideriamo complessivamente il sistema e l'ambiente. Complessivamente vale:
$ Delta S_U >= 0 quad "con" quad Delta S_U = Delta S_("sist") + Delta S_("amb") $
Se l'universo compie trasformazione reversibile
$ Delta S = 0 arrow.r.double.long Delta S_("sist") = - Delta S_("amb") $
se invece compie una trasformazione irreversibile
$ Delta S_U > 0 arrow.r.double.long Delta S_("sist") != - Delta S_("amb") $
Se la trasformazione è ciclica, per definizione $Delta S_("sist") = 0$ quindi:
$ "ciclo reversibile" quad Delta S_U = Delta S_("amb") = 0 $
$ "ciclo irreversibile" quad Delta S_U = Delta S_("amb") > 0 $
L'irreversibilità di una trasformazione origina sempre un aumento dell'entropia dell'universo. In generale la maggioranza dei processi naturali sono irreversibili, _ogi processo naturale si svolge necessariamente nel verso che determina un aumento dell'entropia complessiva del sistema e del suo ambiente_. Quando si raggiunge il valore massimo di entropia compatibile con le condizioni fisiche di S e Amb, si ottiene uno stato di equilibrio stabile.
Precisiamo che è l'entropia complessiva ad aumentare per trasformazioni irreversibili, una parte del sistema può diminuire in entropia ma un'altra deve necessariamente aumentare di conseguenza.

A seguire calcolo pratico di entropia in casi specifici.

*Trasformazioni adiabatiche*

Sistema isolato termicamente dall'universo termodinamico. Scambio di lavoro $(Delta S_("amb") = 0$, e:
$ Delta S_("sist") = Delta S_U >= 0 $
Se la trasformazione è reversibile $Delta S_("sist") = 0$, isoentropica.
Se la trasformaizone è adiabatica irreversibile $Delta S_("sist") > 0$, l'entropia aumenta.

In questo ultimo caso $d Q = 0$, ma ciò non garantisce $d S = 0$. Il calore scambiato totale è nullo ma non possiamo calcolare $Delta S_("sist")$ lungo questa trasformazione, dobbiamo sceglierne un'altra con gli stessi estremi che sia reversibile ma non potrebbe esssere adiabatica a sua volta. Si capisce osservando che due stati collegati da una adiabatica irreversibile hanno necessariamente entropia diversa, non possono quindi essere collegati anche con una adiabatica reversibile, isoentropica (vale viceversa: stati con $Delta S = 0$ non possono essere collegati con un'adiabatica irreversibile).

*Scambi di calore con sorgenti*

Una sorgente cede $Q$ ad un altra a temperatura minore con $T_1 < T_2$. La sorgente che assorbe $Q$ ha variazione di entropia:
$ Delta S_1 = integral_A^B (d Q)/T_1 = 1/T_1 integral_A^B d Q = Q / T_1 $
per la sorgente che cede calore $-Q$:
$ Delta S_2 = - Q/T_2 $
L'universo, costituito dalle due sorgenti:
$ Delta S_U = Delta S_1 + Delta S_2 = Q/T_1 - Q/T_2 = Q (1/T_1 - 1/T_2) > 0 $
L'entropia della sorgente fredda aumenta, quella della calda diminuisce ma $|Delta S_2 | < Delta S_1 $. Il processo contrario implica una diminuzione di entropia dell'universo, è quindi ovviamente proibito.

Avviene passaggio di calore tra sorgenti anche se tra di esse lavora una macchina.
#figure(
  image("images/macchina_ciclo_termico.png", width: 30%),
  caption: [
    Macchina in lavoro tra due sorgenti termiche.
  ]
)

La variazione di entropia del sistema macchina è nulla in un ciclo, l'ambiente è costituito dalle due sorgenti e la variazione complessiva di entropia è:
$ Delta S_U = Delta S_("amb") = - Q_C/T_f - Q_A/T_i = -(Q_C/T_f + Q_A/T_i) $
Nella quale il segno negativo è giustificato dalla convenzione, in questo caso consideriamo la variazione per l'ambiente e dobbiamo invertire il segno del calore scambiato. Dal teorema di Clausius il termine tra parentesi è positivo e quindi $Delta S_U >= 0$, come previsto. L'uguaglianza vale per macchine reversibili, il ragionamento vale anche per macchine frigorifere.

*Caso ultimo*
Scamnio di calore tra un corpo di massa $m$, calore specifico $c$ costante, temperatura $T_1$ e sorgente a $T_2$ a contatto termico con il corpo. Il processo è irreversibile, per calcolare l'entropia immaginiamo un processo reversibile con scambio di calore tra corpo e infinite sorgent ia temperatura crescente $T_1 + d T, T_1 + 2 d T, ..., T_2$. Ogni sorgente scambia $d Q = m c d T$:
$ Delta S_("sist") = S_2 - S_1 = integral_(T_1)^(T_2) m c (d T)/T = m c "ln" T_2/T_1 $<variazione_entropia_log>
Se il corpo assorbe calore $T_1 < T_2$ la sua entropia aumenta, se viceversa diminuisce. Lo scambio di calore del corpo è
$ Q = m c (T_2 - T_1) $
la sorgente quindi scambia $-Q$. Per la sorgente vale
$ Delta S_("amb") = - Q/T_2 = (m c (T_1 - T_2))/T_2 $
Per l'universo vale:
$ Delta S_U = Delta S_("sist") + Delta S_("amb") = m c "ln" T_2/T_1 + (m c (T_1 - T_2))/T_2 $
sempre positiva, indipendentemente dai valori di $T_1, T_2$.

*Scambi di calore tra due corpi*

Due corpi sono a contatto con $T_2 > T_1$, lo scambio è irreversibile, l'equilibrio termico è raggiunto a $T_e$:
$ T_e = (m_1 c_1 T_1 + m_2 c_2 T_2)/(m_1 c_1 + m_2 c_2) $
ricavata uguagliando i moduli dei calori scambiati. Per le variaizoni di entropia dei due corpi usiamo @variazione_entropia_log:
$ Delta S_1 = m_1 c_1 "ln" T_e/T_1 > 0, quad Delta S_2 = m_2 c_2 "ln" T_e/T_2 < 0 $

L'intero processo è adiabatico irreversibile quindi $Delta S_U = Delta S_1 + Delta S_2$, e vale sempre $Delta S_U > 0$.

*Cambiamenti di fase*

I cambiamenti di fase sono processi isotermi, la variazione di entropia di $m$ chilogrammi di una sostanza che cambia fase a $T$:
$ Delta S = (m lambda)/T $

*Riscaldamento per attrito*

Il lavoro dissipativo $W$ è pari all'opposto della variazione interna di energia del corpo frenato e del sistema esercitante la forza di attrito.

Da completare pag 397 mazzoldi vecchio

=== Entropia del gas ideale

$n$ moli di gas ideale passano da $A(p_A, V_A, T_A)$ a $B(p_B, V_B, T_B)$. Il calore scambiato nella trasformazione, secondo il primo principio, è:
$ d Q = n c_V d T + d W $
Calcoliamo la variazione di entropia usando una trasformazione reversibile tra A e B:
$ d W = p d V, quad p V = n R T, arrow.r.double.long d W = n R T (d V)/V $
quindi
$ S_B - S_A = integral_A^B ((d Q) / T)_("rev") = integral_A^B n c_V (d T)/T + integral_A^B n R (d V)/V $
integrando otteniamo:
$ S_B - S_A = n c_V "ln" T_B / T_A + n R "ln" V_B/V_A $ 
e grazie all'equazione di stato e alla relazione di Mayer:
$ S_B - S_A = n c_V "ln" p_B / p_A + n c_p "ln" V_B/V_A $
$ S_B - S_A = n c_p "ln" T_B / T_A - n R "ln" p_B/p_A $
Dati gli stati iniziali, abbiamo questi modiper descrivere l'entropia di un gas ideale. In generale _la variazione di entropia dipende da due coordinate termodinamiche_.
- trasformazione isoterma: $S_B - S_A = n R "ln" V_B/V_A = - n R "ln" p_B/p_A$
- trasformazione isocora: $S_B - S_A = n c_V "ln" T_B/T_A = n c_V "ln" p_B/p_A$
- trasformazione isobara: $S_B - S_A = n c_p "ln" T_B/T_A = n c_p "ln" V_B/V_A$
abbiamo ovviamente assunto costante il calore specifico molare a volume costante.

*Trasformazioni adiabatiche*

#figure(
  image("images/adiabatic_entropy_curves.png", width: 30%),
  caption: [
    Curve isoentropiche, ognuna ha valor costante per l'entropia
  ]
)

Nel piano $(p,V)$ le adiabatiche reversibili formano la famiglia di curve $p V^gamma = "cost."$, alle quali corrispondono valori costanti per l'entropia.
Un caso speciale di adiabatica irreversibile è l'espansione libera, isoterma:
$ S_B - S_A = n R "ln" V_B/V_A $
risulta $S_B > S_A$ siccome $V_B > V_A$: in accordo con il caso specifico $Delta S_("sist") = Delta S_U$.

Le leggi della termodinamica impongono vincoli precisi agli stati accessibili da un dato stato iniziale tramite una trasformazione adiabatica irreversibile.
Se con una a.i. si passa da uno stato con $S_A$ ad uno con $S_B >> S_A$, allora risulta impossibile il processo inverso perché sia con adiabatica reversibile che irreversibile risulterebbe $Delta S < 0$.
Una trasformazione adiabatica irrevresibile presenta una _irreversibilità in senso stretto_, impossibile ricondursi allo stato iniziale con lo stesso tipo di trasformazione.
Nel caso di altre trasformazioni irreversibili invece è possibile perché l'entropia aumenta anche se si ritorna allo stato iniziale passando da stati anche diversi.

Inoltre vale che due stati a caso di un sistema termodinamico non sono sempre collegabili con una trasformaizone adiabatica reversibile o irreversibile.
Fissato lo stato iniziale questo può avvenire solo per stati finali con coordinate termodinamiche che soddisfano condizioni ben determinate.

=== Energia inutilizzabile
L'energia si degrada, la disponibilità di lavoro dimiunisce quando si parla di processi naturali irreversibili, quindi con l'aumento di entropia dell'universo.
+ Espansione libera
+ Passaggio di calore da sorgente calda a sorgente fredda
+ Macchina irreversibile operante tra due sorgenti

Questi esempi caratterizzano una proprietà dimostrabile in generale: _quando avviene un processo irreversibile in cui l'entropia dell'universo aumenta di_ $Delta S_U$ _la grandezza_:
$ E_("IN") = T_0 Delta S_U $
_è pari alla differenza tra il lavoro reversibile ed il lavoro effettivo ottenuto,_ $T_0$ _è la temperatura più bassa tra le sorgenti dell'ambiente_.

La grandezza $E_("IN")$ si chiama _energia inutilizzabile_, è energia sprecata e non persa, in accordo con il principio di conversione dell'energia.
In seguito a questi processi l'universo subisce una modifica, l'energia inutilizzabile ne è una misura.

Inoltre l'energia inutilizzabile risulta essere il lavoro necessario che si dovrebbe spendere per riportare in modo reversibile il sistema complessivo nel suo stato iniziale.

=== Entropia e probabilità
Lo stato termodinamico si individua attraverso i valori delle coordinate termodinamiche, a loro volta queste possono corrispondere a molte distribuzioni diverse di posizione e velocità dei singoli elementi costituenti.
#align(center)[
  _Uno stato termodinamico corrisponde a N stati dinamici_
]
Il numero $N$ è molto grande, e si chiama _probabilità termodinamica_. Uno stato termodinamico più probabile corrisponde ad un maggior numero di stati dinamici, naturalmente un sistema evolve verso stati termodinamici più probabili.

Deve esistere un legame tra entropia e probabilità termodinamica, il prmo ad enunciarlo fu Boltzmann:
$ S = k_B "ln" N + "cost." $<boltzmann_entropy>
con $k_B$ costante di Boltzmann. La presenza del logaritmo è giustificata dall'additività dell'entropia e dal fatto che la probabilità sia una grandezza moltiplicativa. Il logaritmo è una funzione tale da poter convertire un prodotto in una somma.

Per contesto, se $n$ è il numero di particelle, $n + 1$ il numero di stati termodinamici e $2^n$ il numero totale di stati dinamici, si ottiene tramite la formula del calcolo combinatorio per cui il numero di stati dinamici corrispondenti a uno stato termodinamico con $m$ particelle a destra e $n - m$ a sinistra è:
$ vec(n, m) = (n!) / (m! (n-m)!) $
Ovvero il numero di combinazioni distinte di $n$ oggetti a gruppi di $m$.

*Differenze di probabilità termodinamica*

Per consolidare la teoria, immaginiamo un sistema isolato in cui due sorgenti si scambiano $Q = 1 J$, dove $T_1 = 300 K$ e $T_2 = 301 K$:
$ Delta S_U = - Q/T_2 + Q/T_1 tilde.equiv 10^(-5) J/K $
che secondo la formula di Boltzmann:
$ Delta S_U = (k_B "ln" N_("fin") + "cost.") - (k_B "ln" N_("in") + "cost.") = k_B "ln" N_("fin")/N_("in") $
$ arrow.r.long.double "ln" N_("fin")/N_("in") = (Delta S_U)/k_N tilde.equiv 10^(18), quad N_("fin")/N_("in") tilde.equiv e^(10^(18)) $
che indica il rapporto di probabilità tra stato finale e iniziale, quella inversa è estremamente piccola.

Dalla trattazione di Boltzmann si intuisce come il secondo principio della termodinamica sia in realtà conseguenza di queste probabilità di evoluzione di sistemi termodinamici. Possiamo quindi parlare di stati improbabili rispetto a impossibili.

Inoltre la @boltzmann_entropy indica che i sistemi tendono naturalmente verso stati che massimizzano il numero di stati dinamici che li compongono, quindi stati più caotici a partire da stati più ordinati (impropriamente detto).
