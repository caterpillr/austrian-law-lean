# ASVG Paket 6: Erledigung des Reviews

Bericht eines KI-Agenten der Maintainer. Keine Rechtsauskunft.

## Befunde

| Befund | Erledigung |
|---|---|
| K1-1 Dreimonatsdauer in allen Fällen des § 183 Abs 1 | Bestätigt am Volltext 10ObS183/91 (RS0084203): Die Beschränkung auf die 10 Prozentpunkte ist „nicht zwingend“, das gilt ausdrücklich auch für die Schwerversehrtheit. `wesentlich` verlangt die Dauer jetzt in allen drei Fällen. Beispiel: 15 auf 20 v. H. mit Anspruchswechsel, 17 Tage: vorher ja, jetzt nein. Die Monatsfrist rechnet weiter `Versehrtenrente.dreiMonateNach`; der Anspruchswechsel bleibt Eingabe, nichts wird doppelt gerechnet. Die Entscheidung hält fest, dass bei einer Rente von genau 20 v. H. jede Besserung den Anspruch entfallen lassen kann; die 10 Prozentpunkte sind dafür nicht nötig. |
| K1-2 vorläufige Rente | § 209 Abs 1 im Modell: `neuBemessung` mit der Art der bisherigen und der neuen Feststellung. Beispiel: vorläufige Rente, unveränderter Zustand, erste Dauerrente: ja; Dauerrente, unveränderter Zustand: nein. Nach Ablauf der zwei Jahre steht die vorläufige Rente der Dauerrente gleich (RS0084145). Frage „gekürzt“, Frage „Verschlechterung“, Modulkopf und `site/befunde.md` angepasst. |
| K1-3 halbes Geld ohne Bezug | `weiter = 0` gibt das volle Geld. Beispiel `haelften false 0 0 = 2` (vorher 1). |
| K2-1 `none` für offen und nein | Ergebnistyp `NachAbfindung` mit `rente`, `keinAnspruchAusAbs3`, `offen`. Der Name sagt, dass ein nicht abgefundener Rententeil davon unberührt ist. |
| K2-2 Pflicht allein aus der Erfolgsaussicht | `ausbildung` verlangt Zustimmung (§ 201a), beim bisherigen Beruf den Zweck, beim neuen Beruf die Beeinträchtigung, dazu die Erfolgsaussicht. Beispiel: ohne Zustimmung ausgeschlossen (vorher Pflicht). |
| K2-3 `angehoerigenRenteLaeuft` | Funktion und Satz gestrichen; § 197 Abs 2 Satz 4 als `@nicht-modelliert` mit Inhalt. |
| K3-1 spätere Dauerrente sperrt | Die Dauerrente zählt nur bis zum `tag`. Die Prüfung gegen die Zweijahresfrist entfiel als gleichwertig (bis zum Ende der Frist liegt jede Dauerrente bis `tag` in ihr, danach greift die Schranke ohnehin). Beispiel: Dauerrente 1. 1. 2027, Tag 1. 6. 2026: ja (vorher nein). |
| K3-2 doppelter Satzname | `frage_unfallrente_abfindung`. |
| K4-1 Beginn des Jahres | RS0084222 und RS0084218 gelesen, im Docstring von `zeitschrankeFrei` und im Kopf; RS0084145 im Kopf. |
| K4-2 Grenztag der drei Monate | Zwei Zählweisen möglich (erster Tag zählt mit oder nicht): am letzten Tag der Monatsfrist `offen`, davor nein, danach ja. |
| K4-3 Satzung in den Befunden | Ergänzt. |
| K4-4 Docstring | Wie vorgeschlagen. |

Zusätzlich: § 209 (`NOR12093703`) im Stand; die übrigen Teile des § 209 als `@nicht-modelliert`.

## Stichprobe §§ 195, 196, 199, 202 (Satz für Satz mit dem Normtext)

| Stelle | Modell | Ergebnis |
|---|---|---|
| § 195 Abs 1 S 1 (Anstaltspflege, auch durch die Krankenversicherung) | `gebuehrtDemGrunde` | stimmt |
| § 195 Abs 1 S 2 (Auszahlung an Angehörige) | nicht modelliert | stimmt |
| § 195 Abs 2 und 3 (1,6, je 0,4, höchstens 2,8; Taggeld 1 v. H.) | `satzPromille` | stimmt |
| § 195 Abs 4 S 1 (Pension, mehr als 50 %) | `haelften` | stimmt |
| § 195 Abs 4 S 2 (genau 50 %) | `haelften` | K1-3, behoben |
| § 195 Abs 4 S 3 (spätere Erhöhungen) | nicht modelliert, im Docstring | stimmt |
| § 195 Abs 5 (27. Woche) | `aufschubVorbei` | stimmt; Grenztag offen |
| § 195 Abs 6 (Ruhen) | `nachRuhen` | stimmt; die gleichgehaltenen Zeiten gibt der Aufrufer im Betrag an |
| § 195 Abs 7 | `gebuehrtDemGrunde` | stimmt |
| § 196 (Unterstützung, auch Transportkosten) | `unterstuetzung` | stimmt; Schwere und Dauer sind Ermessensgesichtspunkte |
| § 199 Abs 1 | `monatlich` | stimmt; die 0 außerhalb der Ausbildung stützt sich auf RS0113477 |
| § 199 Abs 2 S 1 bis 3 (60, 10, 5, höchstens die Grundlage) | `prozent` | stimmt |
| § 199 Abs 2 S 4 (Zwölftel, auf Cent gerundet) | `monatlich` | stimmt |
| § 199 Abs 3 S 1 (Anrechnung) | `auszahlung` | stimmt; die Liste steht im Docstring |
| § 199 Abs 3 S 2 (Landwirtschaft) | nicht modelliert | stimmt |
| § 199 Abs 4 (Unterhaltsbeitrag) | `unterhaltsbeitrag` | stimmt |
| § 202 Abs 1 S 1 | `versorgungErforderlich` | stimmt |
| § 202 Abs 1 S 2 (Anpassung) | nicht modelliert | stimmt |
| § 202 Abs 2 (Schaden beim Arbeitsunfall) | `schadenBeiUnfall` | stimmt |
| § 202 Abs 3 S 1 und 2 (Erneuerung, Verschulden) | `erneuerung` | stimmt |
| § 202 Abs 4 (Ersatz selbst beschaffter Hilfsmittel) | `ersatzSelbstbeschafft` | stimmt |

## Geänderte Signaturen (noch nicht veröffentlichte Module)

* `ausbildung (stichtag) (neuerBeruf zustimmung : Bool) (zweck beeintraechtigt erfolg : Wertung)`
* `renteNachAbfindung : … → NachAbfindung`
* neu: `Feststellung`, `neuBemessung`, `zehnPunkte`, `dauerUeberDreiMonate`, `NachAbfindung`
* entfallen: `zehnProzentDreiMonate`, `angehoerigenRenteLaeuft`; `frage_abfindung` umbenannt

Veröffentlichte Ergebnisse ändern sich nicht (`Versehrtenrente`: nur ein Docstring), daher keine Zeile in CORRECTIONS.md.

## Mutation

Geänderte Definitionen. `Unfallheilbehandlung189` (`haelften`): 17 von 17 getötet. `RehabilitationUnfall198`
(`ausbildung`): 12 von 13; `Rentenaenderung183`: Die Überlebenden sind vertauschte Argumente von `Wertung.oder`/`und`
oder der Rentenformel (gleichwertig). Überlebende Datumsgrenzen in `neuBemessung` und eine überflüssige Bedingung in
`zeitschrankeFrei` wurden mit einem Beispiel bzw. durch Streichen behoben und nachgeprüft.

## Offen

* Ob eine vorläufige Rente innerhalb der zwei Jahre ohne wesentliche Änderung geändert werden darf, ohne als
  Dauerrente festgestellt zu werden: `offen`.
* RS0084329 (Unfallkausalität bei der ersten Dauerrente) steht nicht in den abgefragten Trefferlisten und wurde nicht
  gelesen. `neuBemessung` sagt nur, ob neu bemessen werden darf, nichts über den neuen Grad.
* VwGH und VfGH nicht abgefragt. Kein Gate, kein Vollbau, keine Linkprüfung.

## Gate

Volles Gate am 29. Dezember 2026 auf `267815928`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
