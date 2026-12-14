import networkx as nx
from database.dao import DAO

class Model:
    def __init__(self):
        """Definire le strutture dati utili"""
        # TODO

        self.dao = DAO()
        self.G = nx.Graph()   # NON ORIENTATO

    def build_weighted_graph(self, year: int):
        """
        Costruisce il grafo pesato dei magazzini considerando solo le rotte con campo `anno` <= year passato
        come argomento.
        Il peso del grafo è dato dal prodotto "distanza * fattore_strada"
        """
        # TODO

        rotte = self.dao.get_rotte(year)

        if rotte is None:
            return

        self.G = nx.Graph()  # lo ricreo ogni volta perchè deve contenere solo rotte dell'anno selezionato

        for rotta in rotte:
            id1 = rotta["id_magazzino1"]
            id2 = rotta["id_magazzino2"]
            distanza = float(rotta["distanza"])
            tipo_strada = rotta["tipo_strada"]

            if tipo_strada == "autostrada":
                fattore = 1
            elif tipo_strada == "statale":
                fattore = 1.5
            elif tipo_strada == "sterrata":
                fattore = 2

            peso = distanza * fattore
            self.G.add_edge(id1, id2, weight=peso)
            # aggiungo arco tra i due magazzini con peso relativo

    def get_edges_weight_min_max(self):
        """
        Restituisce min e max peso degli archi nel grafo
        :return: il peso minimo degli archi nel grafo
        :return: il peso massimo degli archi nel grafo
        """
        # TODO

        pesi = []

        # ATTENTO: scorro archi e recupero il peso dell'arco
        # quindi uso edges(data = True) per avere anche il PESO
        for u, v, dati in self.G.edges(data=True):
            pesi.append(dati["weight"])

        # controllo se lista è vuota
        if len(pesi) == 0:
            return None, None

        return min(pesi), max(pesi)

    def count_edges_by_threshold(self, soglia):
        """
        Conta il numero di archi con peso < soglia e > soglia
        :param soglia: soglia da considerare nel conteggio degli archi
        :return minori: archi con peso < soglia
        :return maggiori: archi con peso > soglia
        """
        # TODO

        # inizializzo due contatori

        minori = 0
        maggiori = 0

        for u, v, dati in self.G.edges(data=True):  # recupero peso archi
            peso = dati["weight"]

            if peso < soglia:
                minori += 1
            elif peso > soglia:
                maggiori += 1

        return minori, maggiori

    """Implementare la parte di ricerca del cammino minimo"""
    # TODO

    # preparo grafo con gli archi validi (quelli con peso maggiore della soglia
    def get_grafico_filtrato(self, soglia):
        grafo_filtrato = nx.Graph()

        for u, v, dati in self.G.edges(data=True):
            peso = dati["weight"]

            if peso > soglia:
                grafo_filtrato.add_edge(u, v, weight=peso)

        return grafo_filtrato

    def get_min_cammino_networkx(self, soglia):
        grafo_filtrato = self.get_grafico_filtrato(soglia)

        cammino_minore = []
        miglior_peso = float("inf")  # inf sta per infinito!!!!

        nodi = list(grafo_filtrato.nodes())

        # considero tutte le possibili coppie di nodi
        for i in range(len(nodi)):
            for j in range(i + 1, len(nodi)):

                magazzino_partenza = nodi[i]
                magazzino_arrivo = nodi[j]

                # all_simple_paths() genera percorsi semplici tra due magazzini
                paths = nx.all_simple_paths(
                    grafo_filtrato, magazzino_partenza, magazzino_arrivo, cutoff=None)
                # cutoff serve per NON imporre limite massimo al numero di archi del cammino

                # esamino tutti cammini trovati
                for path in paths:
                    if len(path) >= 3: # mantengo solo percorsi con almeno due archi
                        peso = nx.path_weight(grafo_filtrato, path, weight="weight")
                        # sommo peso di tutti gli archi del cammino

                        if peso < miglior_peso:
                            miglior_peso = peso
                            cammino_minore = path

        return cammino_minore

    def get_min_cammino_ricorsivo(self, soglia):
        grafo_filtrato = self.get_grafico_filtrato(soglia)

        self.cammino_minore = []
        self.miglior_peso = float("inf")

        for nodo in grafo_filtrato.nodes():
            self._cerca_cammino(grafo_filtrato, nodo, [nodo], 0)
            # provo a partire da ogni nodo

        return self.cammino_minore

    def _cerca_cammino(self, grafo, nodo_corrente, cammino, peso_corrente):

        if len(cammino) >= 3:
            if peso_corrente < self.miglior_peso:
                self.miglior_peso = peso_corrente
                self.cammino_minore = cammino.copy()

        # verifico se cammino appena trovato è migliore di quello salvato
        for vicino in grafo[nodo_corrente]:

            # evito di visitare un nodo già presente nel cammino
            if vicino not in cammino:
                peso = grafo[nodo_corrente][vicino]["weight"] # recupero peso dell'arco

                self._cerca_cammino(
                    grafo,
                    vicino,
                    cammino + [vicino],
                    peso_corrente + peso
                )