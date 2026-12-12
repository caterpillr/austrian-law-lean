---
titel: WTBG 2017 § 127 Abs 3: Für eine Geldbuße von genau 25 000 Euro nennt das Gesetz keine Untersagungsdauer
bestimmung: § 127 Abs 3 Satz 4 Wirtschaftstreuhandberufsgesetz 2017 (WTBG 2017)
art: Lücke zwischen zwei Zahlenbereichen
issue: 159
modul: AustrianLawLean/WTBG/Disziplinar.lean
kurz: Gestaffelt wird nach „unter 20 000“, „ab 20 000 jedoch unter 25 000“ und „über 25 000“ Euro; genau 25 000 fehlt.
---

## Wortlaut vorher und nachher

Der Wortlaut ist seit der Stammfassung (BGBl. I Nr. 137/2017) unverändert (Fassungen vom 1. Juni 2018 und 1. Juni 2022: `NOR40197475`; heute: `NOR40252060`). Ein „vorher“ und „nachher“ gibt es nicht.

> § 127 Abs. 3 Satz 4: „Bei Geldbußen unter 20 000 Euro ist die vorübergehende Untersagung mit einem Monat festzusetzen, bei Geldbußen ab 20 000 Euro jedoch unter 25 000 Euro mit zwei Monaten sowie bei Geldbußen von über 25 000 Euro mit drei Monaten.“

## Was ungereimt ist

Die drei Stufen decken die Beträge so ab:

| Geldbuße | Dauer der Ersatzuntersagung |
|---|---|
| unter 20 000 Euro | ein Monat |
| ab 20 000 Euro, aber unter 25 000 Euro | zwei Monate |
| über 25 000 Euro | drei Monate |

Eine Geldbuße von **genau 25 000 Euro** fällt in keine Stufe: Sie ist nicht „unter 25 000“ und nicht „über 25 000“. Mutmaßlich sollte eine der beiden Grenzen „25 000 oder mehr“ bzw. „bis 25 000“ lauten. Welche, sagt der Text nicht.

## Aussage der Materialien

Schon der Ministerialentwurf 307/ME XXV. GP hatte denselben Wortlaut („bei Geldbußen ab 20 000 Euro jedoch unter 25 000 Euro mit zwei Monaten sowie bei Geldbußen von über 25 000 Euro mit drei Monaten“); die Lücke wurde im Begutachtungsverfahren und bei der Regierungsvorlage nicht behoben. Die Erläuterungen sagen zu dieser Grenze nichts. Die beiden Entscheidungen des BVwG in der Materie (W187 2190398-2, 13. Juli 2022; W187 2223305-1, 3. Dezember 2019) geben § 127 nur im Wortlaut wieder und äußern sich weder zu 25 000 Euro noch zur Untersagung.

## Was das Modell tut

`WTBG.Disziplinar` gibt für genau 25 000 Euro das Ergebnis `WTBG.Disziplinar.Ersatz.nichtGeregelt` und wählt keine Dauer (Satz `WTBG.Disziplinar.ersatz_luecke_25000`); im Register steht der Befund als „Lücke“ (`Befunde.Register.befund_wtbg_luecke`). Das Modell füllt die Lücke nicht, denn welche Dauer gelten soll, ist nicht Sache des Modells. Issue #159.
