from database.DB_connect import DBConnect

class DAO:
    """
    Implementare tutte le funzioni necessarie a interrogare il database.
    """
    # TODO

    def get_rotte(self, year):  # RICORDA DEVE RICEVERE ANCHE YEAR
        cnx = DBConnect.get_connection()
        result = []
        if cnx is None:
            print("❌ Errore di connessione al database.")
            return None

        cursor = cnx.cursor(dictionary=True) # senza dictionary sarebbe tupla
        query = """ SELECT id, id_magazzino1, id_magazzino2, distanza, tipo_strada
                    FROM rotta
                    WHERE ANNO <= %s"""

        # seleziono tutte le tratte con anno minore o uguale a quello scelto dall'utente
        try:
            cursor.execute(query, (year,))  # RICORDA: serve perchè si aspetta una tupla e %s va sostituito con year
            for row in cursor:
                result.append(row)

        # NOTA BENISSIMOOOOOO
        # I nodi del grafo rappresentano i magazzini,
        # mentre le rotte rappresentano gli archi che collegano due magazzini:
        # quindi utilizzo ID magazzini come nodi e le rotte come collegamenti
        # (non ci servono oggetti Rotta, ma solo ID magazzini)

        except Exception as e:
            print(f"Errore durante la query get_rotte: {e}")
            result = None

        finally:
            cursor.close()
            cnx.close()

        return result


