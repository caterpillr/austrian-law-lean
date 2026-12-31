# Semantische Prüfung: Theaterarbeitsgesetz und Gutsangestelltengesetz (29. 12. 2026)

Geprüft gegen den Gesetzestext (erst eigene Antworten und Grenzfälle, dann das Modell). Keine RIS-Abfragen, kein Build; die
Gegenbeispiele folgen aus den Definitionen. Fundklassen: 1 falsches Ergebnis, 2 irreführende Aussage, 3 klein.

## Klasse 1

1. `TAG/Kuendigung.lean`, `rechtzeitig` (damit `kuendigungWirksam`, `nichtverlaengerungRechtzeitig`): Fällt der Fristtag auf ein
   Wochenende, ist **jeder** spätere Zugang `offen`. `rechtzeitig ⟨2026,6,1⟩ ⟨2026,2,15⟩ = .offen`; ebenso eine
   Nichtverlängerung mit Zugang 1. 6. 2027 für 2027. Offen kann höchstens der nächste Werktag sein (16. 2. 2026); danach `nein`
   (AGENTS: feststehend schlägt offen). Grenzbeispiele für den zweiten Tag danach fehlen.
2. `TAG/Kuendigung.lean`, `kuendigungWirksam`: sagt `.ja` ohne wirksame Kündigungsvereinbarung (§ 25 Abs 1 Satz 1). Bei einem
   Vertrag über 12 Monate ist `kuendigungsvereinbarungWirksam 12 true = false`, `kuendigungWirksam true ⟨2027,2,1⟩ 2027 = .ja`.
   Die Vereinbarung gehört als Eingabe hinein (oder die Funktion heißt nach Form und Frist).
3. `GutsAG/Kuendigung.lean`, `dienstnehmerVereinbarungZulaessig 6 = true`: § 17 Abs 4 Satz 2 Halbsatz 2 verlangt, dass die
   Dienstgeberfrist nicht kürzer ist. Sechs Monate für den Dienstnehmer bei sechs Wochen des Dienstgebers sind unzulässig.
   „Nicht modelliert“ nennt das, Name und `true` behaupten aber Zulässigkeit.
4. `Fragen/ArbeitBesondereBerufeRest.lean`, Abfertigung 9000 Euro: „Ja“ für alle, die „nicht selbst gekündigt haben“. Wer
   verschuldet entlassen wird oder ohne wichtigen Grund austritt, bekommt nach § 22 Abs 7 nichts
   (`ausgeschlossenNach22Abs7 false true false false = .ja`). Die Antwort nennt diese Bedingung nicht.

## Klasse 2

5. `GutsAG/Entgelt.lean`, „Nicht modelliert“: „§ 9 … und § 22a …: in anderen Modulen.“ Kein Modul modelliert § 9 oder rechnet
   § 22a. § 9 ändert Ergebnisse (Abs 1 und 2: Fortzahlung über das Ende hinaus oder Erlöschen).
6. `TAG/Ruhezeit.lean`, „Geltungsbeginn“ und `wochenruheZu`: „ob … die Wochenruhe dieses Gesetzes oder die des
   Schauspielergesetzes gilt, ist nicht geprüft“. § 46 Abs 3 sagt ausdrücklich, dass das TAG auch für die alten
   Schauspielverträge gilt (Ausnahmen in Abs 4 betreffen die Ruhezeit nicht). `none` vor 2011 ist damit unbegründet.
7. Frage zum Urlaubsjahr ab 31. 12. 2010: „Offen ist nur, ob … § 46 Abs 3 greift“. Nichts ist offen: § 46 Abs 1 letzter Satz
   und Abs 4 weisen dieses Urlaubsjahr dem § 18 Abs 1 und 2 SchauspG zu.
8. `TAG/Ruhezeit.lean`, Befund: kürzere Ruhe sei „nur im Ausgleich über 14 Tage möglich“. § 17 Abs 4 bis 6 erlauben längere
   Durchrechnung (Kollektivvertrag, Betriebsvereinbarung) und Zusammenfassung bei Verträgen bis sechs Wochen.
9. Modulköpfe TAG, „Rechtsprechung“: Die Entscheidungen „werden vor dem Merge gelesen“; das ist offen und ein Arbeitsvermerk.
   Darunter sind OGH-Entscheidungen zu § 27 (Kettenverlängerung, etwa 9 ObA 11/22s als Leitentscheidung zitiert) und zu § 41
   (Gast, subsidiär ABGB nach § 40). Lesen und eintragen, oder sagen, dass sie nicht ausgewertet sind.
10. `TAG/Kuendigung.lean`, Kopf und Frage zum 16. 2. 2026: Das Gesetz regle den Wochenendfall nicht. § 40 verweist subsidiär
    auf Bühnengewohnheit und allgemeines bürgerliches Recht; § 903 ABGB liegt nahe. `offen` ist vertretbar, § 40 und § 903
    sollten als offene Lesart genannt sein.
11. `GutsAG/Kuendigung.lean`, Befund: „eigene Frist, die nur verlängert werden kann“, im selben Punkt „Eine kürzere Frist ist
    günstiger“ (also möglich).

## Klasse 3
12. `TAG/Entgelt.lean`: § 9 Abs 2 (Schwangerschaft, Menstruation: „Das Gleiche gilt“) fehlt im Kopf.
13. `TAG/Entgelt.lean`, `stufe`: Tag 45 einer Verhinderung, die nur 3 Tage dauert (`stufe … true 3 45 = some .voll`), gibt es
    nicht; `tag` größer als die Dauer wird nicht abgefangen, Befund und Beispiel führen genau diesen Fall vor.
14. `TAG/Kuendigung.lean`: „§ 25 Abs 1 zweiter und dritter Satz … nicht geprüft“, der dritte (15. Februar) ist modelliert.
    `kuendigungWirksam` hat keinen Stichtag (Zugang 2009 ergibt `.ja`), anders als die übrigen Funktionen.
15. `ausgeschlossenNach22Abs7`: `austritt` fasst Austritt und verschuldete Entlassung zusammen; mit `geburt22a` wird auch die
    Entlassung `offen`, obwohl § 22a Abs 3 und 4 nur den Austritt (Abs 4a die Kündigung) betreffen.
16. `GutsAG/Entgelt.lean`: § 8 Abs 2a Satz 3 und 4 (Folgeverhinderung, mehrere Dienstgeber) fehlen unter „Nicht modelliert“.
17. Frage zur freien Zeit bei fünf Monaten: Eine Kündigung kann bei diesem Vertrag nicht vereinbart werden (§ 25 Abs 1); der
    Fall trifft nur die letzte Spielzeit oder die Insolvenz (§ 28). Kollektivvertrag (§ 26 Abs 3) nicht genannt.

## Ohne Fund

Urlaubsstaffel, Bezugsgrenzen 42/56/98, Wochenruhe und 72 Stunden, Acht-Stunden-Grenze, § 26, § 8 Staffel und Stichtag,
Fristen des § 17 Abs 2, § 18, Freizeit-Fünftel, Faktoren und Fälligkeit der Abfertigung, Stichtag § 41 Abs 2.
Stichproben „ohne Wirkung“: TAG § 24 und GutsAG § 29 bestätigt; GutsAG § 9 hat Wirkung (Fund 5), TAG § 40 ebenso (Fund 10).
Wiederholte Judikaturabfrage nur an den gespeicherten Trefferlisten (GutsAG § 8 und § 17 je 1, § 25 TAG 0, Wortsuchen 19
und 15): Zahlen stimmen.

## Erledigung

| Nr | Was geschehen ist |
|---|---|
| 1 | Behoben: `rechtzeitig` ist nach einem Fristtag am Wochenende nur bis zum folgenden Montag `offen`, danach `nein`; Grenzbeispiele. |
| 2 | Behoben: `kuendigungWirksam` hat die Eingabe `vereinbarungWirksam`. |
| 3 | Behoben: `dienstnehmerVereinbarungZulaessig` verlangt, dass die Dienstgeberfrist nicht kürzer ist (Eingabe), über sechs Monate `nein`. |
| 4 | Behoben: Die Frage nennt § 22 Abs 7, das Beispiel prüft den Ausschluss mit. |
| 5 | Behoben (Kopf `GutsAG/Entgelt.lean`). |
| 6 | Behoben: `wochenruheZu` erfasst Arbeitsverhältnisse nach § 46 Abs 3 (Eingabe `schauspielerVertrag`). |
| 7 | Behoben: Antwort nennt § 18 SchauspG (§ 46 Abs 1 und 4). |
| 8 | Behoben: Befund nennt § 17 Abs 4 bis 6 als nicht modelliert. |
| 9 | Behoben: Zusage der Lektüre gestrichen; die Entscheidungen bleiben ungelesen, die Lesarten sind eigene. |
| 10 | Behoben: § 40 TAG und § 903 ABGB als offene Lesart im Kopf. |
| 11 | Behoben (Befund zur Frist des Dienstnehmers). |
| 12 | Behoben (§ 9 Abs 2 unter „Nicht modelliert“). |
| 13 | Behoben: `stufe` gibt für einen Tag nach dem Ende eines Unfalls `none`. |
| 14 | Kopf berichtigt; der fehlende Stichtag von `kuendigungWirksam` ist genannt. |
| 15 | Behoben: verschuldete Entlassung ist eine eigene Eingabe. |
| 16 | Behoben (§ 8 Abs 2a Satz 3 und 4). |
| 17 | Behoben: Frage auf die letzte Spielzeit umgestellt, Kollektivvertrag genannt. |
| Aussagenprüfung | Kündigungsfrage mit `kuendigungWirksam`; Abfertigungsfrage mit Ausschlussprüfung; Wochenendfall wie Nr. 1. |
