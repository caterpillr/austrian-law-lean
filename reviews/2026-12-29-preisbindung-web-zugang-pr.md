# Review zum PR: BPBG (Preisbindung), WZG (Barrierefreiheit), Fragen zu Verbraucherpreisen (29. 12. 2026)

Geprüft: `AustrianLawLean/BPBG/Preisbindung.lean`, `AustrianLawLean/WZG/Barrierefreiheit.lean`,
`AustrianLawLean/Fragen/Verbraucherpreise.lean`. Zuerst Gesetzestext, Fragen und Signaturen mit eigenen Antworten, dann die
Modelle. Nur gelesen, nicht gebaut, kein RIS-Abruf. Grenzen 95 %, 90 %, 80 %, die Stichtage nach § 2 Abs 3 und § 10 WZG,
§ 10 und § 13 BPBG und das Ende 28. 2. 2027 (Sonntag) stimmen mit der eigenen Rechnung überein.

## Klasse 1 (falsches Ergebnis)

* **1.1 `WZG.antwortInFrist`, 14-Tage-Fenster:** `offen` gilt 14 Tage nach jedem Fristende, auch wenn keine Lesart verschiebt.
  Eingang 4. 1. 2027, Ende Donnerstag, 4. 3. 2027, Antwort am 5. 3.: verspätet, Modell `offen`. Eingang 29. 12. 2026, Antwort
  am 14. 3. 2027: nach beiden möglichen Enden (28. 2., 1. 3.), Modell `offen`. `offen` gehört nur zwischen rechnerisches Ende und
  nächsten Werktag.
* **1.2 `WZG.antwortInFrist`, Frühjahr 2020:** Für Eingänge bis 30. 4. 2020, deren Ende ab dem 22. 3. 2020 liegt, ist jede
  spätere Antwort `offen`, auch eine aus 2030 (Eingang 1. 3. 2020). Eine Hemmung verlängert höchstens um rund 40 Tage. Zudem
  betrifft die genannte Fundstelle `Grundlagen/HemmungFruehjahr2020` (§ 2 1. COVID-19-JuBG) nur Klagen und Anträge bei Gericht,
  nicht die Antwort an Nutzer nach § 4 Abs 3 WZG. Sonderfall streichen.
* **1.3 `BPBG.vorNMonaten`, Monatsende:** Fehlt der Tag im Zielmonat, ist der ganze Zielmonat `offen`. Am 31. 8. 2026 liegt eine
  Lieferung vom 1. 2. 2026 nach jeder Zählweise länger als sechs Monate zurück, das Modell gibt `offen` statt `ja`
  (ebenso 24 Monate am 29. 2. 2028 und eine Bekanntmachung vom 1. 2. 2026). Zweifelhaft ist nur der letzte Tag des Zielmonats.

## Klasse 2 (irreführende Aussage, stille Annahme)

* **2.1 `BPBG.preisRegel`, `preisErlaubt`:** § 7 Abs 1 bindet nur Letztverkäufer (gewerbsmäßig, § 3 Z 3) beim Verkauf an
  Letztverbraucher (nicht zum Weiterverkauf, § 3 Z 4). Beides ist weder Eingabe noch genannte Annahme. Ein Verkauf an einen
  Wiederverkäufer oder ein privater Verkauf zu 80 % ergibt `verboten`.
* **2.2 `BPBG.freiesErmessenZulaessig`:** Die Lesart „für deren Eigenbedarf gilt für alle“ ist fest verdrahtet (`.handel false`
  gibt `false`). Der Kommentar nennt die Gegenlesart, aber offene Lesarten sind nach AGENTS.md nicht im Code zu entscheiden:
  `Wertung` mit `offen` oder ein Satz, der beide Lesarten zeigt.
* **2.3 Kopf von `WZG/Barrierefreiheit.lean`:** „Nicht rechnerisch verbunden sind § 2 Abs 3 lit d, e, f, h … nicht als Tatsachen
  eingegeben“ und „Nicht modelliert: … nicht eingegeben“ sind falsch: `Inhalt.andereAusnahme` wird von `pflicht` ausgewertet.
* **2.4 Kopf von `WZG/Barrierefreiheit.lean`, Antwortfrist:** „eine spätere Antwort wird schon jetzt nicht als versäumt
  (`nein`) gewertet“ widerspricht dem Satz davor und dem Code (nach 14 Tagen `nein`).
* **2.5 `frage_archiv`:** Die „Frage“ ist eine Behauptung („muss nicht barrierefrei sein, solange …“), die Antwort „Nein, es muss
  nicht“ verneint sie dem Wortlaut nach. Als Frage stellen („Muss das Archiv barrierefrei sein?“).

## Klasse 3 (Kleines)

* **3.1 `frage_antwortfrist`:** Der Satz beweist nur `ja` am 28. 2.; das behauptete `offen` am 1. 3. fehlt. „(§ 2 Abs 1 WZG)“
  steht an einer Stelle, die wie die Fundstelle der Frist wirkt.
* **3.2 `hoererscheinZulaessig`, `bibliothekZulaessig`:** `false` heißt nur „nicht nach § 8“; 96 % ohne Hörerscheinpreis ist
  nach § 7 Abs 1 zulässig. Das steht für `preisRegel` im Kopf, umgekehrt nicht.
* **3.3 `frage_bibliothek`:** „jedermann zugängliche“ (§ 8 Abs 1 Z 1) fehlt in Frage und Antwort.
* **3.4 Kopf von `BPBG/Preisbindung.lean`:** Zeilenumbruch mitten im Anführungszeichen bei ‚rechtzeitig vor dem ersten
  Inverkehrbringen‘.

## Nachgelesene Stellen „ohne Wirkung“

BPBG § 9 (Verweis auf § 1 UWG, keine Rechnung), WZG § 6 (Datenschutz) und § 8 (Verweisungen): Einordnung trifft zu.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 Antwortfrist, 14-Tage-Fenster | behoben: `offen` nur bis zum nächsten Werktag nach einem freien Endtag (`rechtzeitigMitOderOhneVerschiebung`), sonst `nein`; Beispiele |
| 1.2 Antwortfrist, Frühjahr 2020 | behoben mit Obergrenze statt Streichung: `offen` bis 82 Tage nach dem Ende, weil nicht geprüft ist, ob die COVID-19-Gesetze die Frist verlängerten; danach `nein` |
| 1.3 Monate zurück am Monatsende | behoben: nur der Monatsletzte ist `offen`, frühere Tage `ja`; Beispiel 27. 2. 2026 |
| 2.1 Letztverkauf an Letztverbraucher | behoben: Eingabe `letztverkauf` in `preisErlaubt`, sonst `nichtGeregelt` |
| 2.2 Eigenbedarf in § 8 Abs 2 | behoben: eigener Kreis `arbeitnehmer`; Unternehmen ohne Eigenbedarf `offen` |
| 2.3, 2.4 Kopf WZG | berichtigt (`andereAusnahme`, Antwortfrist) |
| 2.5 Frage zum Archiv | als Frage formuliert, Antwort „Nein“ |
| 3.1 bis 3.4 | 1. März bewiesen; `false` bei § 8 erklärt; „jedermann zugängliche“; Zeilenumbruch |
| Aussagenprüfung: Frage zum Lagerabverkauf | Preis (80 Euro) genannt |
| Aussagenprüfung: `unterschreitung_bis_5_scharf` | umbenannt in `unterschreitung_ueber_5_verboten` |
| Aussagenprüfung: `preisErlaubt` überschreibt `heute` | im Docstring genannt |
| Aussagenprüfung: Antworten ohne Ja/Nein/Offen | bei der Frage „Bis wann“ bleibt das Datum am Anfang |
