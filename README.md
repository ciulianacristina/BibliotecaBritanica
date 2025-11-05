# Biblioteca Britanică – Sistem de Gestiune a Cărților și Împrumuturilor

## Descriere generală
Acest proiect reprezintă implementarea unei baze de date relaționale în **SQL Server** pentru gestionarea activităților din cadrul **Bibliotecii Britanice**.  
Baza de date permite administrarea informațiilor despre autori, cărți, categorii, abonați, inventar și împrumuturi.

Proiectul include scripturi pentru:
- Crearea structurii bazei de date
- Inserarea datelor inițiale
- Interogări complexe (subinterogări)
- Crearea unei vederi (VIEW) pentru rapoarte
- O procedură stocată (STORED PROCEDURE)
- Un trigger pentru actualizarea automată a inventarului

---

## Structura proiectului

BibliotecaBritanica/
│
├──  README.md ← Fișierul de prezentare al proiectului
├──  sql/
│ ├── create_tables.sql ← Script pentru crearea tabelelor bazei de date
│ ├── insert_data.sql ← Inserarea datelor de test (minim 20 înregistrări per tabel)
│ ├── query_fictiune_luna_nasterii.sql ← Interogare cu subinterogări
│ ├── view_raport_lunar.sql ← Vedere pentru raportul lunar al împrumuturilor
│ ├── procedure_carte_cautata.sql ← Procedură stocată pentru cea mai căutată categorie
│ └── trigger_actualizare_inventar.sql ← Trigger pentru actualizarea inventarului
---

## Structura bazei de date

Baza de date **BibliotecaBritanica** conține următoarele tabele:

| Tabel | Descriere |
|-------|------------|
| **AUTOR** | Informații despre autori (nume literar, nume real, data nașterii) |
| **CATEGORII** | Tipuri de cărți (ex: Fictiune, Istorie, Poezie etc.) |
| **CARTE** | Detalii despre fiecare carte (titlu, autor, categorie, serie, limbă, dată publicare) |
| **INVENTAR** | Stocurile disponibile pentru fiecare carte |
| **ABONAT** | Datele personale ale abonaților (nume, adresă, email, penalizări) |
| **IMPRUMUT** | Evidența împrumuturilor și returnărilor de cărți |

---

##  Componente implementate

### 1. Crearea bazei de date
    2. Crearea tabelelor
    3. Inserarea datelor
    4. Interogarea cu subinterogări
    5. Vederea
    6. Procedura stocată
    7. Trigger 


## Cunoștințe demonstrate

### 1. Crearea și gestionarea tabelelor cu relații
    2. Utilizarea cheilor primare și străine
    3. Aplicarea constrângerilor (NOT NULL, UNIQUE, CHECK)
    4. Crearea de vederi (VIEW) pentru rapoarte dinamice
    5. Implementarea procedurilor stocate
    6. Utilizarea triggerelor pentru actualizări automate
    7. Lucrul cu subinterogări SQL
