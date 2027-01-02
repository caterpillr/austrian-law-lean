# Review: Wr UFG 1967, Versehrtenrente (WrUFG/Versehrtenrente.lean, Fragen/UnfallfuersorgeWien.lean)

Erst nur der Gesetzestext (eigene Antworten), dann das Modell. Nicht gebaut.

| Frage / Grenzwert | Eigene Antwort (Text) | Modell | Urteil |
|---|---|---|---|
| Q1: 30 v.H. | ja (§ 7 Abs 1, 6); nicht bei Versehrtengeld (§ 16 Abs 1) oder vorläufiger Rente (§ 15) | ja | weicht ab (F2) |
| Q2: 17 v.H. | ja, wenn die Stufe 20 zählt (§ 8 Abs 3); strittige Lesart; mit § 7 Abs 2 sicher ja | offen | vertretbar, siehe F3 |
| Q3: 14 v.H. | nein (Stufe 10); ja bei Vorschäden und Gesamt 20 v.H. (§ 7 Abs 2) | nein, unbedingt | weicht ab (F3) |
| Q4: 100 v.H., 3 000 Euro | 2 000 Euro (§ 8 Abs 2 Z 1) bei Dienstunfall/Berufskrankheit | 2 000 Euro | Betrag gleich (F2, F4) |
| Q5: 50 v.H., 3 000 Euro | Zusatzrente 200 Euro (§ 10 Abs 1 Z 1, Abs 2) | 200 Euro | gleich (F4) |
| 44 v.H. | Stufe 40; Rente 800 Euro; lit b nein | ebenso | gleich |
| 45 bis 49 v.H. | Stufe 50; Rente 1 000 Euro; Zusatzrente 200 Euro; lit b nach Stufe ja | Rente 1 000; Zusatzrente offen; lit b offen | weicht ab (F1); lit b vertretbar |
| 50 v.H. | Rente, Zusatzrente, lit b ja | ebenso | gleich |
| BGl 1 Cent, 100 v.H. | keine Rundungsregel | nicht_gerundet | gleich |
| Versehrtengeld, ungerade Cent | halbe BGl, keine Rundungsregel | nicht_gerundet | gleich |

## Befunde

1. **Klasse 1.** `zusatzrente`: `if m < 50 then .offen` prüft den gemessenen Grad. § 10 Abs 1 Z 1 verlangt „Anspruch … auf eine Grundrente von mindestens 50 v.H. der Vollrente“, und die Grundrente wird nach der Stufe bemessen (§ 8 Abs 3). Bei 45 bis 49 v.H. gibt `grundrenteErgebnis` selbst 50 v.H. der Vollrente, die Zusatzrente steht also zu; hier gibt es keine zweite Lesart. Ändern: `stufe m < 50`, Docstring anpassen, Beispiele für 44 (offen) und 45 (20 000 Cent bei 300 000).

2. **Klasse 1.** Fragen `wien_ufg_frage_grundrente_30` (ebenso `…vollrente`, `…zusatzrente`) antworten ohne Vorbehalt. § 16 Abs 1 Satz 2: „Während der Zeit, für die das Versehrtengeld zuerkannt wird, gebührt wegen desselben Dienstunfalles … weder eine Versehrtenrente noch eine vorläufige Versehrtenrente.“ § 15 Abs 1: bei nicht absehbarer Entwicklung die vorläufige Rente „an Stelle der Versehrtenrente“. Wer nach der Prognose nur etwa fünf Monate zu 30 v.H. gemindert ist, bekommt keine Grundrente. Satz 2 fehlt auch im Kopf und unter „Nicht modelliert“ (dort nur § 16 Abs 2 und 3). Ändern: Voraussetzung in die Fragen (voraussichtlich länger als ein Jahr, Folgen absehbar) und Satz 2 im Kopf nennen.

3. **Klasse 1.** `wien_ufg_frage_grundrente_14` antwortet „Nein“ nur mit § 7 Abs 1. § 7 Abs 2: Grundrente „auch“ ab 10 v.H., wenn mit vorangegangenen Schädigungen (Z 1 bis 5) 20 v.H. erreicht werden. `anspruchAbs2 14 20 ja` ergibt im eigenen Modell `ja`. Ändern: in Frage Q3 (und Q2, sonst dort ebenfalls nicht offen, sondern ja) „ohne frühere Schädigung im Sinn des § 7 Abs 2“ ergänzen.

4. **Klasse 2.** `wien_ufg_frage_vollrente` und `…zusatzrente`: Die Fragen nennen weder Dienstunfall oder Berufskrankheit noch die Feststellung („zu 100 v.H. erwerbsunfähig“). § 8 Abs 2: nur „infolge des Dienstunfalles oder der Berufskrankheit“. Ändern: beides in die Frage.

5. **Klasse 2.** Kopf, „Nicht modelliert“, § 32: „Anspruch nur, wenn die Mitwirkung erfolgt“ sagt der Text nicht. Abs 3 verweigert nur bei Fehlen eines triftigen Grundes bzw. Ablehnung von Angaben, Abs 4 ist Ermessen („können … verweigert werden“), Abs 5 verlangt eine nachweisliche Belehrung. Ändern: „Leistungen können oder müssen unter den Voraussetzungen der Abs 3 bis 5 verweigert werden; nicht modelliert.“

6. **Klasse 2.** Kopf, „Geltungsbeginn“: Die übrigen Funktionen „gelten nur für Sachverhalte ab 2014“. `anspruchAbs1`, `anspruchAbs2` und `anspruchGrundrente` bilden § 7 ab, dessen Fassung laut demselben Kopf erst seit 1. Jänner 2018 gilt. Ändern: für diese 2018 nennen.

7. **Klasse 2.** Kopf, „Rechtsprechung“: VwGH 99/12/0321 ist vom 1. Juli 2004 (Falldatei), nicht vom 4. Juli 2004. Der Rechtssatz betrifft zudem § 7 idF 1979/027; das sollte dabeistehen. Das Zitat selbst steht dort wörtlich.

8. **Klasse 4.** `stufe_deckt`, Docstring: Richtung verdreht. Der Satz beweist: der Grad liegt höchstens 5 v.H. unter und weniger als 5 v.H. über der Stufe (§ 8 Abs 3); der Docstring liest sich umgekehrt.

9. **Klasse 4.** Beispiel zu Grad 100: „Zusatzrente 400 Cent“, richtig 400 Euro (40 000 Cent).

10. **Klasse 4.** Wortlaut: „Keines der beiden Ausschließen“ (`versehrtengeld`); „keine Prognose über ein Jahr“ (gemeint: die Minderung dauert länger als ein Jahr); „wächst … nicht ab“; „Grad 30 v.H. ist kein Schwerversehrter“ widerspricht dem Ergebnis offen (§ 10 Abs 1 Z 2); „§ 37 betrifft Witwer, frühere Ehemänner und Fälle vor 2013“ ist verkürzt (Abs 4 Feststellungen vor 2003, Abs 5 eingetragene Partner); „Nicht modelliert“ führt § 9, § 12, § 26, § 32, § 37 doppelt.

## Sonst geprüft

Zehn Zitate in „…“ (§ 7 Abs 1, 2, 4, 6; § 8 Abs 2, 3; § 10 Abs 1, 2; § 16 Abs 1; § 25 Abs 1) stimmen mit dem Text. `stufe` entspricht § 8 Abs 3 (ganze Grade). Teiler 150 und 750 stimmen. `schwelle` und `anspruchGrundrente` mit `bkLitB` sind als vorsichtige Lesart schlüssig. Die Rechtssätze zu 99/12/0321, 97/12/0368 und Ra 2017/09/0053 stehen in der Falldatei. VwGH 1167/74: nicht geprüft (Wortlaut nicht in der Falldatei). Dokumentnummern, Fassungsdaten und Abfragezahlen: nicht geprüft.

Ergebnis: 3 Fehler Klasse 1, 4 Klasse 2, 3 Klasse 4

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 (Klasse 1, Zusatzrente nach dem gemessenen Grad) | behoben: `zusatzrente` prüft `stufe m < 50`; Beispiele für 30, 44 und 45 v.H. |
| 2 (Klasse 1, Versehrtengeld schließt Rente aus) | behoben: Frage 1 nennt die Prognose, Antwort nennt § 16 Abs 1; Kopf „Nicht modelliert“ nennt Satz 2 |
| 3 (Klasse 1, Frage 14 v.H. ohne Vorschäden) | behoben: Fragen 2 und 3 nennen „keine frühere Schädigung im Sinn des § 7 Abs 2“ |
| 4 (Klasse 2, Fragen 4 und 5 ohne Dienstunfall und Feststellung) | behoben |
| 5 (Klasse 2, § 32) | behoben: Wortlaut nach Abs 3 bis 5 |
| 6 (Klasse 2, Geltungsbeginn für § 7) | behoben: Geltungsbeginn 2018 für § 7 genannt, `anspruchAbs1Am` prüft das Datum |
| 7 (Klasse 2, Datum VwGH 99/12/0321) | behoben: 1. 7. 2004, Fassung 1979 für Abs 6 genannt |
| 8 (Klasse 4, Richtung in `stufe_deckt`) | behoben |
| 9 (Klasse 4, 400 Cent) | behoben: 40 000 Cent, also 400 Euro |
| 10 (Klasse 4, Wortlaut; Doppelungen in „Nicht modelliert“; § 37) | behoben |
