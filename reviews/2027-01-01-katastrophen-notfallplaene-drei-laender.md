# Review: Notfallpläne Wien, Steiermark, NÖ; Unterkunft und Daten Wien (1. 1. 2027)

Gegenstand: `Grundlagen/LandesNotfallplan`, `WrKHG/{Notfallplaene,Unterkunft}`, `StmkKSG/Notfallplaene`, `NOeKHG/Notfallplaene`, `Fragen/NotfallplaeneLaender`. Klassen: 1 falsches Ergebnis, 2 irreführend/fehlende Voraussetzung, 3 klein, 4 Prosa. F1 bis F3, F7, F8, F10, F11 mit `#eval` bestätigt; Zitate mit `tools/zitate.py`: OK.

## Befunde

1. **(1) `LandesNotfallplan.planRechtzeitigNachZeitpunkt`: früher Plan ist `offen`.** Stmk/NÖ § 8 Abs 1: „spätestens innerhalb von zwei Jahren“. Inbetriebnahme 15.6.2027, Informationen 15.1.2027, Plan 1.2.2027: `offen`, weil Lesart A `erstellt < info` mit dem noch nicht erreichten Stichtag 15.3. vergleicht. Vorschlag: Ein Plan bis zum Ende der Frist ist `ja`, auch wenn er vor dem Anknüpfungstag liegt.
2. **(1) `informationenRechtzeitig`: Verstoß gegen eine Frist vor der Fassung.** Geprüft wird nur `geliefert < ab`. Stmk, Inbetriebnahme 1.10.2017, geliefert 7.7.2017: `nein`, der Stichtag 1.7.2017 lag aber vor dem 7.7.2017 (NÖ ebenso: 1.10.2016, 5.9.2016). Vorschlag: `offen`, wenn der Stichtag vor `ab` liegt; Beispiel dazu.
3. **(1) `planRechtzeitigNachZeitpunkt`: `nein` gegen die eigene späte Lesart.** Lesart A nimmt nur `informationenLetzterTag`, nicht `…Spaet`. Inbetriebnahme 30.4.2027 (Stichtag 30. oder 31.1.), Informationen 15.1., Plan 31.1.2029: `nein`; vom 31.1.2027 gerechnet rechtzeitig. Vorschlag: auch mit `…Spaet` rechnen, bei Abweichung `offen`.
4. **(2) `NOeKHG.planRechtzeitig`, `WrKHG.planRechtzeitig`: gelten nicht für Abfalleinrichtungen.** NÖ § 9 Abs 2: „§ 8 Abs. 2 bis 11 gilt sinngemäß“, also ohne die Zweijahresfrist des Abs 1. Wien § 9a verweist nicht auf § 9 Abs 3a. `planNoetig` führt beide Arten, Docstring, Kopf und „Nicht modelliert“ sagen dazu nichts: Für eine Kategorie-A-Einrichtung kommt ein `nein` (Frist versäumt), die es nicht gibt. Vorschlag: Parameter bzw. Einschränkung im Docstring (Stmk § 8a Abs 2 übernimmt dagegen ganz § 8).
5. **(2) Stmk § 8b Abs 4 fehlt.** „Diese Entscheidung hat mittels schriftlichen Bescheides zu erfolgen“. Ein mündlich verkündeter Bescheid erfüllt § 8 Abs 9, nicht § 8b Abs 4; `planNoetig true false (.entschieden true .ja)` sagt `nein`. Befund, `@nicht-modelliert p8b` (‚Beteiligung und Anhörung‘) und Prüfblatt (‚wiederholt‘) nennen nur Auflage und Überprüfung. Vorschlag: Schriftform als Teil von `form` mit Lesart zum Verhältnis § 8 Abs 9 / § 8b Abs 4.
6. **(2) Kopf `StmkKSG.Notfallplaene`, „## Rechtsprechung“: „kein Treffer“ stimmt so nicht.** Unter der RIS-Normbezeichnung `KatastrophenschutzG Stmk 1999` (LVwG) gibt es 4 Treffer (LVwG 41.9-1643/2017, § 7 Abs 3); die Suche mit dem Titel liefert 0. Vorschlag: richtig berichten (keiner zu §§ 8 bis 8b). Auch NÖ und Wien mit der RIS-Abkürzung abfragen.
7. **(2) `WrKHG.Notfallplaene.planNoetig`: Formerfordernis, das Wien nicht kennt.** § 9 Abs 7 verlangt nur Begründung. `planNoetig true false (.entschieden false .ja)` gibt `ja` (Plan nötig). Vorschlag: `form` in Wien nicht auswerten.
8. **(2) `Unterkunft.anschlagAbnehmbar`: einen Tag zu früh.** § 20 Abs 2: „sechs Wochen aufrecht zu erhalten“. Anschlag Fr 1.1.2027: Nach der Wochenrechnung (§ 32 Abs 2 AVG) endet die Frist mit Ablauf des 12.2.; das Modell sagt schon am 12.2. `ja`. Vorschlag: `ja` ab dem 13.2., der 12.2. höchstens `offen`.
9. **(2) `frage_noe_auflage`: Beispiel beginnt am Neujahrstag.** § 8 Abs 6: „während der Amtsstunden“. Am 1.1.2027 (Feiertag) und am 2./3.1. (Wochenende) gibt es in der Regel keine; Einsicht wäre erst ab 4.1. möglich (39 Tage). Die glatte Antwort ‚Ja‘ trägt das nicht. Vorschlag: Beginn an einem Werktag, Lesart in der Antwort nennen.
10. **(2) `WrKHG.internUeberpruefungFaellig`: Behördenfrist auf Betreiberpflicht.** Über `behoerdenfrist` gilt die COVID-Verlängerung für Entscheidungsfristen. Prüfung 10.1.2018, heute 1.3.2021: `offen` statt `ja` bei einer strafbaren Pflicht (§ 25 Abs 1 Z 4). Für die Informationspflicht schließt der Kopf genau das aus. Vorschlag: nur die Verschiebung am freien Tag offen lassen.
11. **(3) NÖ § 25 Abs 4 nicht berücksichtigt.** „Pläne nach §§ 14 und 14a … gelten als Pläne gemäß §§ 7 und 8.“ Letzte Prüfung 1.1.2016, heute 1.1.2027, keine Änderung: `ueberpruefungFaellig` = `offen`, obwohl seit spätestens September 2019 fällig. Prüfblatt ‚keine Frist im Modell berührt‘ trifft nicht zu.
12. **(2) `NOeKHG.planNoetig_bescheid`, Docstring.** ‚befreit nur den Betrieb der oberen Klasse, nicht die Abfalleinrichtung‘: bewiesen ist `offen`, nicht ‚nein, keine Befreiung‘; § 9 Abs 2 erklärt Abs 10 ausdrücklich für sinngemäß anwendbar. Vorschlag: ‚bei der Abfalleinrichtung offen‘ und unter „## Lesarten“ führen (auch Stmk).
13. **(3) `Unterkunft.Zweck` wird nirgends benutzt.** § 20 Abs 1 Satz 2 unterscheidet Einsatzkräfte; `zulaessig` nimmt den Zweck nicht entgegen. Entfernen oder verwenden.
14. **(3) `internUeberpruefungFaellig`, `auftrag = false` ergibt `nein`.** § 10 Abs 2 sagt „Die Betreiber“; die Beschränkung auf aufgetragene Pläne ist eine Lesart und gehört in den Kopf.
15. **(3) `@key` auf Stmk § 8 Abs 6/9 und NÖ § 8 Abs 10 deckt Ungerechnetes.** Mitteilung an Gemeinde und Landesregierung (NÖ auch an Nachbarland/-staat), Übermittlung während der Auflage und Stellungnahmen fehlen und stehen nicht unter „Nicht modelliert“.
16. **(4) Prosa.** `Unterkunft`: ‚Abs 5 bis 7, falls vorhanden‘ (§ 20 hat vier Absätze); ‚Die Behörde kann früher aufheben‘ steht nicht in § 20. Docstring `besteht_beispiel` formuliert einen Allsatz, bewiesen sind fünf Tage. `planRechtzeitig_monoton_beispiel` beweist keine Monotonie. Die Informationsfrist bei Änderungen gilt nur, wenn sich das Stoffverzeichnis ändert; die Docstrings sagen bloß ‚Änderung‘.

## Grenztage (allein aus dem Text gerechnet)

| Fall | eigene Rechnung | Modell |
| --- | --- | --- |
| Informationen, Start 15.6.2027 / 31.5.2027 | 15.3.2027 / 28.2.2027 (So, davor offen) | gleich |
| Plan zwei Jahre (Stmk, NÖ; Wien ab Erhalt 1.3.2028) | 15.3.2029; 1.3.2030 | gleich, außer F1, F3 |
| Auflage ab 1.1.2027 | bis 11.2.2027 (42 Tage) | gleich, siehe F9 |
| Anschlag 1.1.2027 abnehmbar | ab 13.2.2027 | 12.2. (F8) |
| Überprüfung nach 1.3.2027 | 1.3.2030 | gleich |
| Unterkunft, Ende 1.3.2027 / 31.8.2027 | 1.9.2027 / 29.2.2028 | gleich |
| Löschung, Beginn 1.3.2027 / 2.3.2027 (Empfänger) | 1.3.2030 / 2.3.2030 (Sa) | gleich (bis 4.3. offen) |

## Prüfblatt

Selbst gelesen: Stmk § 8b (‚no effect‘ trifft für Abs 4 nicht zu, F5); Wien §§ 3, 4 und NÖ § 7 (eigene Dreijahresprüfungen für Schutz- und Einsatzpläne, auf die modellierten Regeln ohne Wirkung). Abfrage wiederholt: Stmk LVwG 4 Treffer unter `KatastrophenschutzG Stmk 1999`, 0 unter dem Titel (F6); `W-KKG` und `KHG NÖ 2016` (LVwG): je 0.

## Erledigung

Wegen der Zahl der Befunde der Klassen 1 und 2 sind die schwächsten Teile herausgenommen (Zweijahresfrist in zwei Ländern, interne Pläne in Wien).

| Befund | was geschah |
| --- | --- |
| 1 | Zweijahresfrist für Steiermark und Niederösterreich (`planRechtzeitigNachZeitpunkt`) herausgenommen, unter „Nicht modelliert“. |
| 2 | `informationenRechtzeitig` ist `offen`, wenn der Stichtag vor der Fassung liegt; Beispiel. |
| 3 | wie 1. |
| 4 | NÖ: mit 1 entfallen. Wien: `planRechtzeitig` nimmt `obereKlasse`, sonst `offen`. |
| 5 | Stmk `planNoetig` mit `schriftlich` (§ 8b Abs 4): mündlich `offen`; Befund, Stellen, Prüfblatt berichtigt. |
| 6 | Abfragen mit den RIS-Normbezeichnungen wiederholt, Köpfe berichtigt. |
| 7 | Wien wertet die Form nicht mehr aus; Beispiel. |
| 8 | Am 43. Tag `offen`, ab dem 44. `ja`; Lesart im Kopf. |
| 9 | Frage auf 7. Jänner bis 17. Februar 2027 verlegt, Zählung in Kalendertagen genannt. |
| 10 | Interne Pläne (§ 10 Abs 2, Strafrahmen, Frage) herausgenommen. |
| 11 | Überprüfung vor der Fassung: `nein` im Höchstabstand, sobald seit der Fassung mehr als drei Jahre vergangen sind; Beispiele. |
| 12 | Docstring berichtigt, Lesart im Kopf (NÖ und Stmk). |
| 13 | `Zweck` entfernt. |
| 14 | mit 10 entfallen. |
| 15 | Mitteilungs- und Übermittlungspflichten unter „Nicht modelliert“. |
| 16 | Prosa berichtigt, Satz in `planRechtzeitig_grenze_beispiel` umbenannt. |
