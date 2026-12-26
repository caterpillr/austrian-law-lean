# Review: G-VBG 2012 Tirol (Dienstzeit, Freistellungen, Karenz, Vorrückung, Ausscheiden), 25. 12. 2026

Geprüft: `TirGVBG/{Arbeitszeit,Freistellung,Karenz,Einstufung,Ausscheiden}.lean`, `Fragen/TirGemeindedienst.lean`, Prüfblatt; Gesetzestext der bereitgestellten Abschrift (§ 27 zusätzlich über das RIS verglichen). Randwerte mit `#eval` nachgerechnet. Kopf-Zitate stehen im Text (einzige Abweichung: die als früher gekennzeichnete Fassung des § 89). Fassungsdaten nicht einzeln nachgeprüft.

**Schritt 1 (nur Text und Fragen):** 14 h nein (außer § 23 Abs 2/5, § 28 Abs 1, **2**, 4); 30 h Wochenruhe → 40 h; zwölfter Geburtstag keine zweite Woche; Babymonat ja; Hospiz höchstens 6 (Kind 9, dazu zweimal 9 bei neuer Therapie); Abberufung erst über 6 Monate; Bildungsteilzeit 4 bis 8 nur mit Vereinbarung; 30. 9. → 1. 7.; Jubiläum 200 % (Kann); Ausbildung 4/5; unter der 17-fachen HBGr kein Verbot; 3. 3. 2026 verspätet, außer Hemmung/Unterbrechung.

## Klasse 1 (falsches Ergebnis)
1. `Arbeitszeit.nachtdienstzeit`: Bei Nachtschwerarbeit fällt § 27 Abs 1 weg. Abs 1 gilt für alle Nachtarbeiter (8 h „im Durchschnitt von 14 Kalendertagen“), Abs 2 kommt dazu. `nachtdienstzeit true 10920 480 = true` (im Schnitt 13 h). Fix: bei `schwer` beide Bedingungen mit `&&`.
2. `Freistellung.abzugDreissigstel` soll auch § 92 Abs 6 sein, dort: „Umfasst ein solcher Fall einen ganzen Kalendermonat, so entfallen für den betreffenden Monat das Monatsentgelt und die Kinderzulage.“ `abzugDreissigstel 300000 31` = 31/30 des Entgelts (Februar: 28/30). Fix: Ganzmonatsfall eigens (30/30) oder Funktion nur für § 89a.
3. `Karenz.vorrueckungHalbeTage`, Lesart zu § 86 Abs 5 („nur frühere Zeiten derselben Ziffer“): Der Text rechnet „Zeiten eines früheren Karenzurlaubes, die … berücksichtigt worden sind“ auf die Höchstdauer an; ausgenommen sind nur Karenzen kraft Gesetzes oder mit Rechtsanspruch. Beispiel: 3 Jahre Ausbildung angerechnet, dann Z 2: nach Docstring noch 5 Jahre, nach Wortlaut 2. Fix: Docstring von `schonAngerechnet` auf alle anrechenbaren Vorzeiten ändern.

## Klasse 2 (fehlende Voraussetzung, Überbehauptung)
4. `hospizErst`/`hospizGesamt`: Weitere 9 Monate nur „anlässlich einer weiteren medizinisch notwendigen Therapie“ (§ 92 Abs 4). `(.schwerstkrankesKind true 0)` gibt ohne diese Eingabe `some 9`. Fix: Feld ergänzen.
5. `Einstufung.treueProzent`: § 65a verlangt Aufschub der Pension **und** „ein Jahr länger im Dienstverhältnis verbleibt“. Das Modell setzt beides über `monate` gleich; 24 Monate Aufschub bei nur 6 Monaten längerem Dienst ergeben 210. Fix: eigene Eingabe.
6. § 43 Abs 3 (b ohne Reifeprüfung: 3 → 3a zwei Jahre, 3a → 4 ein Jahr) ist nicht modelliert, die Modultabelle nennt aber „43 Abs 1 bis 3“, und „Nicht modelliert“ nennt nur den letzten Satz. `wartejahre 4 = some 2`. Fix: Abs 3 modellieren oder als offen nennen und Tabelle auf Abs 1, 2.
7. § 28: Nur `tagesdienstzeit` kennt den Personenkreis. `wochendienstzeit 48961 17 false = false`, Ruhe-, Pausen- und Nachtfunktionen verneinen auch für Vorgesetzte mit Fixabgeltung bzw. KA-AZG; der Kopf nennt nur Abs 2 als Annahme. `frage_vierzehn_stunden` nennt § 28 Abs 2 (Winter-, Feuerwehrdienst, Sitzungen) nicht; „Darf … gearbeitet werden?“ bei `tagesdienstzeit` gilt nur nach § 23 (Nachtschwerarbeit: 481 Minuten verboten, Ergebnis `ja`). Fix: Annahmen nennen.
8. `rehaZulaessig`: „höchstens vier Wochen pro Kind und Kalenderjahr“ ist fest je Person gelesen (`0 28 28 false false = true`, 56 Tage für ein Kind). Ebenso gut vertretbar: je Kind zusammen. Fix: in diesem Bereich `offen` bzw. Lesart als Eingabe.
9. `bildungsteilzeit`: Docstring nennt die Restfrist als „Eingabe des Aufrufers“, es gibt keine; § 85 Abs 5 begrenzt auf „die restliche Dauer der Frist“. `bildungsteilzeit 0 = some (4, 24)`, obwohl ohne Bildungskarenz nichts zu wechseln ist. `frage_bildungsteilzeit` antwortet „Ja“, der Text sagt „kann … vereinbart werden“. Fix: Restfrist als Eingabe, „nur mit Zustimmung des Dienstgebers“.
10. `rechtzeitigGeltend` gibt nach drei Jahren `nein`, obwohl § 69 Abs 4 Hemmung und Unterbrechung (schriftliche Geltendmachung) vorsieht; `frage_verjaehrung` sagt das nicht. Fix: Eingabe oder Annahme „ohne Hemmung/Unterbrechung“ in Docstring und Frage.
11. `sonderzahlungSpaetestens`/`zahltag`: „eine Verschiebung ist nicht geregelt“ lässt § 903 ABGB (auch Leistungstag) unerörtert; das Beispiel legt Sonntag, den 28. 2. 2027, als letzten Tag fest. Außerdem fehlt „vor dem Ablauf eines Kalendervierteljahres“: Ende am 31. 12. gibt trotzdem eine Monatsfrist. Fix: Wochenende als offene Lesart, Bedingung nennen.

## Klasse 3 (kleiner)
12. `pausenGenuegen 480 [15,20] .ja = nein`, obwohl länger als zwei Viertelstunden (ebenso `[15,15,15]`).
13. `abberufung` rechnet in ganzen Monaten; „sechs Monaten übersteigend“ (6 Monate und 1 Tag) ist nicht eingebbar.
14. § 97a: `unbillig` fasst Abs 2 lit a und c in einer Wertung zusammen; `rhKontrolle` sagt nur „Rechnungshofkontrolle“, der Text auch Landesrechnungshof und internationale/ausländische Einrichtungen.
15. `untersuchungRechtzeitig` und Kopf: § 27 Abs 3 gilt nur „auf deren Verlangen“.
16. `Anrechnungsart.sonst` heißt „alle übrigen“ und gibt 0, das träfe auch Abs 4 lit a (kraft Gesetzes: voll für die Dauer des Anlasses).
17. `rechtzeitigGeltend ⟨2012,3,1⟩ ⟨2030,1,1⟩ = offen`: Die COVID-Hemmung (Wochen) kann daran nichts ändern.

## Klasse 4 (Prosa)
18. `frage_folgebeschaeftigung`: „100 bei HBGr 10“, der Satz rechnet mit 170; „unabhängig von allem anderen“ belegt erst `verbot_nur_ueber_schwelle`.
19. `frage_babymonat` sagt mehr als der Satz (Ende, Kürzung; Untergrenze Familienzeitbonus fehlt). `zahltag_grenzen`: „auch am Samstag“, der Tag ist ein Sonntag. Befund zu § 89: dass lit d keine „Pflege“ im Sinn des Abs 4 ist, ist eine Lesart. `ueber5Jahre` und Prüfblatt: § 97 Abs 4 (Karenzzeiten) gilt auch für die Fünfjahresfrist.

## Prüfblatt
Nachgelesen: § 7 (Verweise auf §§ 145, 151: ohne Wirkung, stimmt); § 21 (keine eigene Rechnung, stimmt; aber Dienstzeit ohne Ruhepausen und 24-Stunden-Zeitraum stehen in keinem Docstring der Eingaben, Klasse 4); §§ 121/137 (ändern Ergebnisse, im Kopf genannt, stimmt). Abfrage wiederholt (Volltext, Justiz/VfGH/LVwG): 8, 1, 1 Treffer wie angegeben; Justiz-Norm: 0.

## Erledigung

Mehr als sechs Funde der Klassen 1 und 2: Der schwächste Teil, `TirGVBG/Einstufung.lean` (§§ 43, 51, 65, 65a), wurde aus
dem Paket genommen, samt seinen zwei Fragen.

| Fund | Erledigung |
|---|---|
| 1 | `nachtdienstzeit` prüft bei Nachtschwerarbeit beide Grenzen |
| 2 | `abzugDreissigstel` nur noch § 89a Abs 6; § 92 Abs 6 als nicht modelliert genannt |
| 3 | Beschreibung von `schonAngerechnet` folgt Abs 5 (alle Vorzeiten außer kraft Gesetzes oder mit Rechtsanspruch) |
| 4 | Feld `neueTherapie` ergänzt |
| 5, 6, 11 | entfallen mit dem Modul |
| 7 | Alle Funktionen zu §§ 23 bis 27 Abs 2 nehmen den Personenkreis; § 28 Abs 2 im Kopf und in der Frage genannt |
| 8 | `rehaZulaessig` ist `offen`, wenn erst beide Personen zusammen vier Wochen überschreiten |
| 9 | Restfrist als Eingabe, Stichtag, ohne Bildungskarenz `none`; Frage nennt die Zustimmung |
| 10 | Eingabe `hemmung`; Frage nennt die Annahme |
| 12 | längere geteilte Pausen zählen |
| 13, 16 | in den Beschreibungen klargestellt |
| 14 | `unbillig` und `verschulden` getrennt, Kontrolleinrichtungen genannt |
| 15, 19 | Prosa berichtigt |
| 17 | bleibt: `offen` ist hier vorsichtig |
| 18 | Frage nennt 170 |
