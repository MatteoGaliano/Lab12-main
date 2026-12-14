# Lab 12

#### Argomenti

- Utilizzo di Grafi
- Utilizzo della libreria [NetworkX](https://networkx.org/)
- Cammini Minimi

---
> **❗ ATTENZIONE:** 
>  Ricordare di effettuare il **fork** del repository principale, quindi clonare su PyCharm il **repository personale** 
> (https://github.com/my-github-username/Lab12) e non quello principale.
> 
> In caso di dubbi consultare la guida caricata nel lab02: 
> https://github.com/Programmazione-Avanzata-2026-27/Lab02/blob/main/Guida.pdf
>
> Per il setup del database (XAMPP, DBeaver e creazione del database tramite il file `rete_logistica.sql`) fare riferimento alla spiegazione del Lab06.

---

##  Gestione Rete Logistica
In questo laboratorio si richiede di sviluppare un’applicazione Python dotata di interfaccia grafica che analizzi 
le rotte tra i magazzini di una rete logistica nel corso degli anni. I dati provengono dal database fornito, 
denominato `rete_logistica.sql`, che contiene le seguenti tabelle:

- `magazzino`: contiene le informazioni inerenti ai magazzini:
  - id
  - nome
  - citta
  - superficie (in m²)
  - capienza (in bancali)
  - attivo

- `rotta`: contiene le informazioni inerenti alle varie rotte (una rotta è un collegamento stradale
fra due magazzini):
  - id 
  - id_magazzino1
  - id_magazzino2
  - distanza (in km)
  - tipo_strada (autostrada, statale, sterrata)
  - durata (hh:mm:ss)
  - anno (di apertura)

![relazione_db.png](img/relazione_db.png)

---
##  Interfaccia
Nel progetto di base, l'interfaccia grafica (file `view.py` e `controller.py`) è già in parte implementata con il seguente 
layout:
![layout.png](img/layout.png)
Tuttavia è possibile applicare modifiche se ritenuto necessario.

## ESERCIZIO 1: Costruzione del grafo pesato delle rotte
Considerare, per questo esercizio, solo la prima parte dell'interfaccia inerente al calcolo delle rotte. 
L’applicazione deve permettere di: 
- Inserire un anno compreso tra 1950 e 2024 e premere il pulsante “Crea Grafo”.
- Creare un grafo **non orientato** e **pesato** che rappresenti la rete logistica fino all’anno indicato: 
  - I nodi rappresentano i magazzini collegati da almeno una rotta fino all’anno selezionato. 
  - Gli archi rappresentano una rotta stradale tra due magazzini. 
  - Il peso di ciascun arco viene determinato combinando la distanza della rotta (campo `distanza`) con un fattore 
  che tiene conto del tipo di strada percorsa (campo `tipo_strada`: autostrada, statale, sterrata): **peso = distanza x fattore_strada**

  
- Il valore del `fattore_strada` è definito come segue:

    | tipo_strada | fattore_strada | 
    |-------------|----------------|
    | autostrada  | 1              |
    | statale     | 1.5            |
    | sterrata    | 2              | 

- Operazioni da implementare:
  - Visualizzare il numero di vertici ed archi del grafo, ed i valori minimo e massimo dei pesi degli archi.
  - Permettere all'utente di inserire un valore soglia (S), verificando che tale valore sia compreso nell'intervallo
  minimo-massimo calcolato al punto precedente.
  - Alla pressione del bottone "Conta Archi" stampare il numero di archi il cui peso è <S, ed il numero di archi il cui
  peso è >S.

>💡 **Esempio di Funzionamento**: L’utente inserisce l'anno 2000 e clicca sul pulsante "Crea Grafo". Se l'anno 
> inserito ha un formato non valido o non appartenente all'intervallo indicato l'applicazione mostra un alert. 
> → il programma mostra il numero di nodi e archi del grafo, e il peso minimo e massimo.
![esercizio1a.png](img/esercizio1a.png)
> Successivamente l'utente inserisce un valore di soglia compreso tra minimo e massimo (se viene inserito un valore 
> non compreso nell'intervallo [minimo, massimo] l'applicazione mostra un alert). → il programma mostra il numero di 
> archi con peso minore alla soglia e il numero di archi con peso maggiore alla soglia.
![esercizio1b.png](img/esercizio1b.png)

## ESERCIZIO 2: Ricerca Rotte Minime 
Partendo dal grafo ottenuto nell’Esercizio 1, implementare il pulsante “Cammino Minimo” alla cui pressione deve essere 
avviata una procedura che ricerchi il cammino più breve (somma dei pesi minima) soddisfacendo le seguenti condizioni:
  - Il percorso deve essere composto solo da archi con peso maggiore di una soglia S. 
  - Il percorso deve contenere almeno 2 archi (quindi almeno 3 nodi, per evitare soluzioni banali di un solo arco).

Al termine della ricerca, deve essere stampata la sequenza di magazzini che costituisce il cammino trovato, ordinata dal 
nodo di partenza al nodo finale. Se non esiste alcun cammino valido che rispetti questi vincoli, deve essere restituita 
una lista vuota.

### Tecniche possibili per la ricerca del cammino minimo
- Usare il supporto di **Metodi NetworkX**: [Documentazione](https://networkx.org/documentation/networkx-3.5/reference/algorithms/shortest_paths.html)
- **Algoritmo Ricorsivo**

❗❗❗ **ATTENZIONE**: testare entrambe le tecniche. 

>💡 **Esempio di Funzionamento**: Dopo aver eseguito le istruzioni dell'Esercizio 1, l'utente clicca sul pulsante 
> "Cammino Minimo" → il programma mostra l'elenco di archi con rispettivo peso appartenenti al cammino minimo 
> individuato.
![esercizio2.png](img/esercizio2.png)

## Materiale Fornito
Il repository del Lab12 è organizzato con la struttura ad albero mostrata di seguito e contiene tutto il necessario per 
svolgere il laboratorio:

```code
Lab12/
├── database/
│   ├── __init__.py
|   ├── connector.cnf 
|   ├── DB_connect.py 
│   └── dao.py (DA MODIFICARE) 
│
├── model/ (AGGIUNGERE ULTERIORI CLASSI SE NECESSARIE) 
│   ├── __init__.py
│   └── model.py (DA MODIFICARE) 
│
├── UI/
│   ├── __init__.py
│   ├── alert.py
│   ├── controller.py (DA MODIFICARE)
│   └── view.py (DA MODIFICARE)
│
├── rete_logistica.sql (DA IMPORTARE)
├── requirements.txt
└── main.py (DA ESEGUIRE)
 ```
