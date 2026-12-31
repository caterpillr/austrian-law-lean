Inoffiziell, keine Rechtsauskunft.

# Dritte unabhängige Prüfung: Salzburger Jagdgesetz 1993, §§ 15 bis 40 (Jagdpacht)

Umfang: `SbgJagdG/{Jagdgebiet,Verpachtung,Paechter,Pachtende}.lean`, `Fragen/JagdpachtSalzburg.lean`. Geprüft gegen die
gespeicherten RIS-Texte. Die Prüfung lief unabhängig von der zweiten Durchsicht und kam zu teils denselben Funden.

## Funde und Erledigung

| Fund | Klasse | Was geschah |
| --- | --- | --- |
| § 17 Abs 3a: Auffangsatz bei Gleichstand übersehen | 2 | Schon nach der zweiten Durchsicht im Befund; Ergebnis bleibt `none`. |
| § 35 Abs 2: Genehmigung ohne Zustimmung der Jagdkommission möglich | 3 | Behoben: `genehmigungZuErteilen` verlangt `kommissionStimmtZu`, mit Beispiel. |
| Befund zur Jagdgesellschaft ohne Bedingungen | 3 | Schon nach der zweiten Durchsicht behoben. |
| Fristfunktionen der §§ 28 bis 34 antworten für Anlässe vor dem 1. März 2015 sicher | 3 | Behoben: `ab2015` ergibt dort `offen`; die zurückgerechneten Fristen auch für Periodenbeginn bis 2000. Beispiele. |
| `anteilVerfaellt`: welcher Tag wählt die Grenze | 3 | Docstring: beim Jahreswechsel 2024/2025 entscheidet der Aufrufer. |
| Teilung mit weniger als zwei Teilen; Eignung der Bieter | 3 | Schon nach der zweiten Durchsicht behoben. |
| Fragen ohne Salzburg und ohne die acht Wochen | 4 | Salzburg schon genannt; `frage_verfall` nennt nun die acht Wochen. |
| Widerspruch: Eigentümerzahl; Ausrufpreis: nur obere Schranke; Mindestmaß in Hektar; `nein` der Teilung; Satzname zu lit b bis e | 4 | Schon nach der zweiten Durchsicht behoben. |

## Rechtsprechung

Nachgelesen am 28. Dezember 2026 (Rechtssätze im RIS): VwGH Ra 2018/03/0035 (L06.1, L12), 2012/03/0132 (X01, wörtliches
Zitat), 99/03/0012 (X01), 2000/03/0246 (X01, zur Aufhebung durch VfSlg 15.579/1999). Die Wiedergabe in den Modulen trägt.
Das Erkenntnis des VfGH selbst wurde nicht gelesen.
