# Semantische Prüfung: Paket Wiener Wettengesetz (Gesetzesnummer 20000511)

Geprüfte Dateien:
* `AustrianLawLean/WrWettG/Bewilligung.lean`
* `AustrianLawLean/WrWettG/Spielerschutz.lean`
* `AustrianLawLean/Fragen/Wetten.lean`
* `AustrianLawLean/Faelle/Wettlokal.lean`

## Hinweis zur Quellenlage

Die Datei `sources.txt` ist leer; im Verzeichnis `sources/` liegen keine gespeicherten RIS-Normtexte oder VwGH-Rechtssätze vor. Eine wörtliche Gegenprüfung der in den Dateiköpfen zitierten Gesetzes- und Rechtssatztexte gegen die RIS-Originaldateien (insbesondere auch die Ziffernzahl `1 ≤ ziffer ≤ 18` in § 24 Abs 1) konnte daher im Rahmen dieser Prüfung nicht durchgeführt werden. Geprüft wurden die Übersetzung der zitierten Normtexte in das Lean-Modell, die Vollständigkeit und Ehrlichkeit der „Lesart“-Markierungen, die interne Konsistenz zwischen Dateiköpfen (`## Rechtsprechung`, `## Befunde`), Docstrings und Theoremen, die Ergebnistypen sowie sämtliche Rechnungen in Fragen und Fall.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle geprüften Ungleichungen, inklusiven und exklusiven Grenzen (§ 11 Abs 2 lit a bis c, Abs 3; § 12 Abs 1; § 13 Abs 3; § 16a lit a; § 18 Abs 1; § 19 Abs 1, Abs 8; § 21d Abs 1 lit b; § 24 Abs 1 und 3) sowie Fristberechnungen (fünf Jahre, zwei Monate, zwei Jahre) sind in der Richtung korrekt formalisiert.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Rechenfehler in `## Befunde` zur Mindeststrafe
* **Datei / Stelle:** `AustrianLawLean/WrWettG/Spielerschutz.lean`, `## Befunde` (Z. 101–102) zu `mindest_nie_ueber_hoechst` (Z. 483–486)
* **Klasse:** 2
* **Behauptung in der Prosa:** „Die Mindeststrafe von 2 200 Euro für Z 1, 16 und 17 liegt ein Zehntel unter der Höchststrafe von 22 000 Euro.“
* **Tatsächlicher Sachverhalt / Code:** `mindeststrafeCent` setzt für Z 1, 16 und 17 `220000` Cent (2 200 Euro), `hoechststrafeCent` ist `2200000` Cent (22 000 Euro). Ein Zehntel *unter* 22 000 Euro wären `22 000 - 2 200 = 19 800` Euro. Tatsächlich beträgt die Mindeststrafe ein Zehntel *der* Höchststrafe und liegt somit **neun Zehntel (19 800 Euro) unter** der Höchststrafe.

### 2.2 Widerspruch im Fall: Buchmacher-Bewilligung deckt Wettterminals nicht
* **Datei / Stelle:** `AustrianLawLean/Faelle/Wettlokal.lean`, `## Sachverhalt` (Z. 12–13) i. V. m. `## Was der Fall zeigt` (Z. 21–33) und `## Nicht modelliert` (Z. 39–43)
* **Klasse:** 2
* **Behauptung / Sachverhalt:** „Eine Gesellschaft möchte am 13. Dezember 2026 in Wien eine Bewilligung als Buchmacherin für 52 Betriebsstätten beantragen, in zwei davon sollen zusammen vier Wettterminals stehen.“ Der Fall prüft daraufhin Bankgarantie, Dauer, Zuverlässigkeit, Kunden, Sorgfaltspflicht und Livewette, ohne die Tätigkeitsart zu beanstanden oder unter `## Nicht modelliert` auszuklammern.
* **Tatsächlicher Stand im importierten Modul:** Nach `AustrianLawLean/WrWettG/Bewilligung.lean`, `darfAusueben`, `terminalbetrieb` und `buchmacher_deckt_terminals_nicht` (Z. 481–495; gestützt auf VwGH Ra 2020/02/0227 und Ra 2020/02/0092) gilt:
  `darfAusueben [.buchmacher] terminalbetrieb = false`.
  Eine Bewilligung als Buchmacherin deckt den Betrieb von Wettterminals gerade nicht; dafür ist zusätzlich eine Bewilligung als Vermittlerin (`.vermittler`) erforderlich. Der Fall widerspricht insoweit einem ausdrücklichen Befund seines eigenen importierten Moduls.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `ohne_schalter_hoechstens_fuenfzig` beweist nicht die Aufhebung der Beschränkungen mit Schalter
* **Datei / Stelle:** `AustrianLawLean/WrWettG/Spielerschutz.lean`, `## Befunde` (Z. 99–100) und `ohne_schalter_hoechstens_fuenfzig` (Z. 328–334)
* **Klasse:** 3
* **Behauptung in der Prosa:** `## Befunde` sagt zu `ohne_schalter_hoechstens_fuenfzig`: „Ohne Wettannahmeschalter ist ein Terminal nur bis 50 Euro je Wette zulässig; mit Schalter fallen alle drei Beschränkungen des Abs 3 weg.“ Ähnlich der Docstring (Z. 328): „Ein Wettannahmeschalter hebt die Beschränkungen des Abs 3 auf, ohne Schalter gilt die 50-Euro-Grenze“.
* **Tatsächlicher Lean-Satz:**
  `theorem ohne_schalter_hoechstens_fuenfzig (t : Terminal) (h : t.wettannahmeschalter = false) (z : t.zulaessig = true) : t.hoechsteinsatzCent ≤ 5000`
  Der Satz setzt `t.wettannahmeschalter = false` voraus und beweist nur die 50-Euro-Grenze ohne Schalter. Dass ein Wettannahmeschalter alle drei Beschränkungen allgemein aufhebt (`∀ t, t.wettannahmeschalter = true → t.zulaessig = true`), wird nur an einem einzelnen `example` (Z. 323) gezeigt, nicht durch das Theorem bewiesen.

### 3.2 `mindest_nie_ueber_hoechst` beweist kein Größenverhältnis
* **Datei / Stelle:** `AustrianLawLean/WrWettG/Spielerschutz.lean`, `## Befunde` (Z. 101–102) und `mindest_nie_ueber_hoechst` (Z. 483–486)
* **Klasse:** 3
* **Behauptung in der Prosa:** `## Befunde` führt `mindest_nie_ueber_hoechst` als Beleg für das Größenverhältnis von 2 200 Euro (Z 1, 16, 17) zu 22 000 Euro an.
* **Tatsächlicher Lean-Satz:**
  `theorem mindest_nie_ueber_hoechst (z : Nat) : mindeststrafeCent z ≤ hoechststrafeCent`
  Bewiesen ist ausschließlich die Ungleichung `≤` (wie im Docstring Z. 483 korrekt beschrieben), nicht das Verhältnis 1 : 10 und nicht die konkrete Mindeststrafe für Z 1, 16 und 17.

### 3.3 Unbelegtes VwGH-Zitat im Docstring von `staendigeAufsicht`
* **Datei / Stelle:** `AustrianLawLean/WrWettG/Spielerschutz.lean`, `staendigeAufsicht` (Z. 181–185) i. V. m. `## Rechtsprechung` (Z. 49–82)
* **Klasse:** 3
* **Behauptung im Docstring (Z. 184):** Als Beleg für `staendigeAufsicht` wird neben `Ra 2022/02/0141 (RS L03)` zusätzlich `VwGH 11. 12. 2025, Ro 2024/02/0010 (RS J09)` genannt.
* **Tatsächlicher Stand:** `Ro 2024/02/0010 (RS J09)` erscheint im Dateikopf unter `## Rechtsprechung` nicht und wird ohne ECLI und ohne Rechtssatztext zitiert. Anders als bei den übrigen VwGH-Zitaten geht der Docstring damit unbelegt über den Dateikopf hinaus.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `livewette_zulaessig_gdw` nicht als Definitionsentfaltung ausgewiesen
* **Datei / Stelle:** `AustrianLawLean/WrWettG/Spielerschutz.lean`, `livewette_zulaessig_gdw` (Z. 374–378) und `## Befunde` (Z. 86–88)
* **Klasse:** 4
* **Grund:** Der Satz `g.zulaessig = true ↔ g = .endergebnis ∨ g = .teilergebnisNachSpielregeln ∨ g = .aufsteigerImKoSystem` entfaltet lediglich die unmittelbar darüberstehende 6-Fall-Definition `Livewette.zulaessig` (`cases g <;> decide`). Anders als `buchmacher_deckt_terminals_nicht` in `Bewilligung.lean` (Z. 492: „Befund (ausgewiesen)“) ist diese reine Definitionsentfaltung im Docstring nicht als ausgewiesen markiert.

### 4.2 Null-Betrag im Grundrahmen und bei der Ersatzfreiheitsstrafe nicht ausgeschlossen
* **Datei / Stelle:** `AustrianLawLean/WrWettG/Spielerschutz.lean`, `imGrundrahmen` (Z. 475–478) und `ersatzfreiheitsstrafeZulaessig` (Z. 480–481)
* **Klasse:** 4
* **Grund:** Für Ziffern ohne gesetzliche Mindeststrafe (alle außer Z 1, 16, 17) ergibt `mindeststrafeCent ziffer = 0`, sodass `imGrundrahmen 2 0 = true` eine Geldstrafe von 0 Cent als zulässig im Grundrahmen bewertet (Gegenbeispiel: `imGrundrahmen 2 0 = true`; ebenso `ersatzfreiheitsstrafeZulaessig 0 = true`). Eine Verwaltungsstrafe von 0 Euro ist keine Geldstrafe; das Fehlen einer positiven Untergrenze (`0 < betragCent`) ist weder abgesichert noch als Vereinfachung/Lesart markiert.

### 4.3 Unmarkierte Vereinfachung bei mehreren Insolvenzfällen in `Insolvenzlage`
* **Datei / Stelle:** `AustrianLawLean/WrWettG/Bewilligung.lean`, `Insolvenzlage` und `Insolvenzlage.versagungsgrund` (Z. 265–283)
* **Klasse:** 4
* **Grund:** § 11 Abs 3 knüpft sowohl die Drittverursachungs-Ausnahme als auch den Einsichtszeitraum an den jeweiligen Insolvenzfall („für diesen Insolvenzfall“). Da `Insolvenzlage` für sämtliche Verfahren gemeinsam nur je einen Wahrheitswert `durchDritteVerursacht : Bool` und `einsichtNochGewaehrt : Bool` führt, versagt das Modell im Kombinationsfall (Gegenbeispiel: ein durch Dritte verursachter Konkurs neben einer nicht durch Dritte verursachten Abweisung mangels Vermögens mit noch laufender Einsicht). Diese Modellgrenze ist nicht als Lesart oder unter `## Nicht modelliert` ausgewiesen.

---

## Geprüfte Bereiche ohne Beanstandung

* **Grenzen und Fristen:** `grundgarantieCent` (49/50/99/100 Betriebsstätten), `bankgarantieMindestCent`, `bonitaetAusreichend`, `bewilligungsdauerMonate` (36/120/Bonität/beantragt), `Verurteilung.ueberDreiMonate` (3 Mon. 0 Tage vs. 3 Mon. 1 Tag), `Verurteilung.versagungsgrund` (180 vs. 181 Tagessätze, § 168 StGB, Tilgung), `Finanzstrafe.versagungsgrund` (800 vs. 800,01 Euro, Freiheitsstrafe neben Geldstrafe), `Wiederholung.versagungsgrund` (1 vs. 2), `fuenfJahreVergangen` (Jahrestag vs. Folgetag), `nachweisAktuell` (2 Monate), `anzeigefristEnde` / `entziehungWegenFehlenderAnzeige` (2 Monate inkl. Klemmregel 31. 12. → 28. 2.), `volljaehrig` / `teilnahme`, `aufhebungMoeglich` (2 Jahre inkl. 29. 2. → 28. 2. / 1. 3.), `Tabakbetrieb.fehltFeststehend` (50 vs. 50,01 Euro; Umsatz gleich vs. +1 Cent), `Terminal.zulaessig` (50 vs. 50,01 Euro), `kombiZulaessig` (9 vs. 10), `betriebszeitErlaubt` (5:59 vs. 6:00, 23:59), `sorgfaltspflicht` (1 000 / 2 000 Euro, Einzelbetrag vs. Summe) und `imGrundrahmen` (2 199,99 / 2 200 / 22 000 / 22 000,01 Euro; 42 vs. 43 Tage) sind rechnerisch korrekt und an den Übergangspunkten beidseitig abgesichert.
* **Ergebnistypen (`Wertung`):** `zuverlaessig`, `ausnahmeGilt`, `teilnahmeImTabakbetrieb` und `sorgfaltspflicht` geben `.offen` nirgends fälschlich als `.nein` oder `.ja` aus; „feststehend schlägt offen“ und die Monotonie in den Wertungsfeldern gelten durchgehend.
* **Lesarten:** Die ausdrücklichen Lesart-Markierungen (u. a. `grundgarantieCent`, `bankgarantieMindestCent`, `Verurteilung.ueberDreiMonate`, `Verurteilung.versagungsgrund`, `fuenfJahreVergangen`, `Insolvenzlage.versagungsgrund`, `nachweisAktuell`, `entziehungLesartJePerson` / `entziehungLesartSumme`, `anzeigefristEnde` / `entziehungWegenFehlenderAnzeige`, `volljaehrig`, `aufhebungMoeglich`, `Tabakbetrieb.fehltFeststehend`, `betriebszeitErlaubt`, `ersatzfreiheitsstrafeZulaessig`) sind ehrlich und decken sich mit dem Code.
* **Fragen (`AustrianLawLean/Fragen/Wetten.lean`):** Alle vier Fragen (`frage_geburtstag`, `frage_sperre_aufheben`, `frage_over_under`, `frage_bankgarantie`) sind gegen die Module nachgerechnet und stimmig.
* **Fall (`AustrianLawLean/Faelle/Wettlokal.lean`):** Alle Zahlenrechnungen (`bankgarantie_reicht_nicht`: 165 000 Euro; `erste_bewilligung_dauer`: 36 Monate; `geschaeftsfuehrer_unzuverlaessig` / `ohne_strafe_offen`; `kunden`; `sorgfaltspflicht_c`: 2 × 600 = 1 200 Euro; `handicap_verboten`) stimmen mit den Modulen überein (abgesehen von Fund 2.2 zur Tätigkeitsart).

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 3, Klasse 4: 3

## Erledigung

Prüfer: Gemini 4 Neon (medium) über Antigravity. Alle Funde geprüft, keiner abgelehnt.

| Fund | Erledigung |
|---|---|
| 2.1 Mindeststrafe „ein Zehntel unter“ | Prosa in `## Befunde` von `AustrianLawLean/WrWettG/Spielerschutz.lean` berichtigt („genau ein Zehntel der Höchststrafe“); neuer Satz `mindeststrafe_ein_zehntel` beweist es für Z 1, 16, 17. |
| 2.2 Fall: Buchmacher-Bewilligung deckt Terminals nicht | `AustrianLawLean/Faelle/Wettlokal.lean`: Der Sachverhalt beantragt die Bewilligung auch als Vermittlerin; neuer Satz `terminals_brauchen_vermittler` zeigt beide Seiten. |
| 3.1 Aufhebung der Beschränkungen mit Schalter nur im `example` | Neuer Satz `mit_schalter_zulaessig` (für jedes Terminal mit Schalter); Prosa verweist auf beide Sätze und sagt, dass die übrigen Voraussetzungen des § 13 nicht modelliert sind. |
| 3.2 `mindest_nie_ueber_hoechst` beweist kein Größenverhältnis | Der Befund nennt jetzt beide Sätze mit ihrem tatsächlichen Gehalt (`mindest_nie_ueber_hoechst`: nie darüber; `mindeststrafe_ein_zehntel`: genau ein Zehntel). |
| 3.3 Unbelegtes Zitat Ro 2024/02/0010 | Der Kopf von `Spielerschutz.lean` zitiert jetzt den Rechtssatz J09 (ECLI AT:VWGH:2025:RO2024020010.J09) wörtlich; der Docstring verweist auf den Kopf. |
| 4.1 `livewette_zulaessig_gdw` nicht als ausgewiesen markiert | Docstring: „Befund (ausgewiesen …)“, der Gehalt liege in der Rechtsprechung. |
| 4.2 Null-Betrag im Grundrahmen | Lesart: Eine Geldstrafe ist mindestens ein Cent, eine Ersatzfreiheitsstrafe mindestens ein Tag (`imGrundrahmen`, `ersatzfreiheitsstrafeZulaessig`, Beispiele für 0 und 1). |
| 4.3 Insolvenzfälle mit verschiedenem Stand | In `AustrianLawLean/WrWettG/Bewilligung.lean` als Vereinfachung im Docstring von `Insolvenzlage` und unter `## Nicht modelliert` aufgenommen. |

Hinweis zur Quellenlage („sources.txt leer“): Die Gegenprüfung des Wortlauts gegen das RIS lief vorher mit `tools/zitate.py` über die Dateiköpfe; alle Gesetzeszitate wurden gefunden, die nicht gefundenen Meldungen betrafen nur Zitate aus Rechtssätzen (Gerichtsentscheidungen), die von Hand gegen die abgerufenen Rechtssatztexte gelesen wurden.
