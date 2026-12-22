# Review der Lean-Aussagen: HG, IntG, Stmk. Fischereigesetz, TÄG, ZTG, Landtagswahl Salzburg, Tirol, Kärnten (PR)

Geprüft: die Sätze, Docstrings, `## Befunde`, die Modultabellen-Zeilen, `site/befunde.md`, die Fragen und Fälle der
neuen Module. Nicht geprüft: die Rechtsauslegung und die Zitate. Beweise wurden nicht nachgelesen. Einige Gegenbeispiele
wurden mit `#eval` in einer Testdatei nachgerechnet. Funde früherer Reviews, die erledigt sind, werden nicht wiederholt.

Klasse 1: falsch. Klasse 2: wesentliche Überbehauptung. Klasse 3: klein.

## Klasse 1

**1.1 `site/befunde.md`, Eintrag „Drei Wahlzahlen für denselben Wahlkreis“.** Es sind zwei Formeln mit zwei Werten
(286 in Tirol, 334 in Salzburg und Kärnten); der Kopf von `LTWO/Mandate.lean` sagt richtig „Zwei Wahlzahlen“. Schon im
Review vom 21. 12. 2026 genannt, in `site/befunde.md` nicht behoben. Vorschlag: „Zwei Wahlzahlen für denselben
Wahlkreis“.

## Klasse 2

**2.1 `IntG/Vereinbarung.lean`, `## Befunde`, „Kostenersatz“ (`erstattung_halb`).** „50 % der Kosten … nie weniger als die
Hälfte minus einen halben Cent“ gilt nur ohne Höchstsatz. Der Satz setzt `none` voraus, der Befund nicht:
`bundeserstattung 40000 (some 100) = 100`. Vorschlag: „Ohne Höchstsatz (§ 14 Abs 3) …; mit Höchstsatz höchstens
dieser (`erstattung_hoechstsatz`)“.

## Klasse 3

**3.1 Ausgewiesene oder rein entfaltende Sätze als Schlüsselsatz oder Befund** (AGENTS.md 3.2 verbietet das für
ausgewiesene Sätze):
`HG/Anerkennung.lean` `hoechstausmass_zusammen` (ausgewiesen, Modultabelle und Befund);
`StmkFischG/Fangregeln.lean` `verfall_auszusprechen` (ausgewiesen, Modultabelle und Befund);
`HG/Erloeschen.lean` `z3_aufgehoben_kein_erloeschen` (ausgewiesen, Befund);
`IntG/Vereinbarung.lean` `sprachzertifikat_allein_besteht_nicht` (entfaltet `p.sprache && p.werte`, nicht ausgewiesen,
Modultabelle und Befund „Ein Sprachzertifikat reicht nicht“; `Pruefung` kennt kein Sprachzertifikat);
`KtnLWO/Wahlrecht.lean` `ktn_ohne_hauptwohnsitz_kein_wahlrecht` (entfaltet `wahlberechtigt`, ebenso).
Vorschlag: als ausgewiesen kennzeichnen und aus den Modultabellen nehmen; im Befund „nach der Definition des Modells“.

**3.2 Allaussagen in der Prosa, die nur an Beispielen gezeigt sind.**
* `HG/Anerkennung.lean`, Befund zur Entscheidungsfrist: „Zwei Monate sind 59 bis 62 Tage (… allgemein folgt es …)“. Es
  gibt nur vier Beispiele. Vorschlag: „in den Beispielen“ oder den Satz beweisen.
* `LTWO/Ausschluss.lean`, Befund „Teilbedingte Strafen“: „Bis sechs Monate Gesamtdauer … (nein), … §§ 304 bis 307b über
  sechs Monate … (ja), darüber hinaus … offen“. `teilbedingt_kurz` zeigt nur genau sechs Monate, `teilbedingt_offen` drei
  Werte. Vorschlag: drei kurze Allsätze (`∀ d`, `uebersteigt 6` wahr oder falsch).
* `site/befunde.md`, „brauchen die drei Jahre Praxis mit halber Arbeitszeit doppelt so lang“: nur 72 und 71 Monate
  (`praxis_drei_jahre_halbe_zeit`). Vorschlag: `∀ m, praxisErfuellt [⟨m, 50, false, true⟩] = .ja ↔ 72 ≤ m`.

**3.3 `TAeG/Berufsberechtigung.lean` und `site/befunde.md`.**
* Befund „Die Sprachkenntnis ist eine Wertung“: „Für die Eintragung … bleibt das Ergebnis dann offen.“ Das gilt nur, wenn
  die Tatsachen erfüllt sind; sonst ist es `nein`. `eintragung_offen_nur_bei_offener_wertung` zeigt die Gegenrichtung.
  Vorschlag: „bei erfüllten Tatsachen“.
* `site/befunde.md`: „Ohne Eintragung … nie gegeben (ausgenommen die … Dienstleistung)“. Auch die Ausnahmen des § 5 Abs 3
  sind nicht modelliert (die Frage `frage_ohne_eintragung_nein` sagt das). Vorschlag: mitnennen.
* `Fragen/FreieBerufeZugang.lean`, `frage_deutsch_offen`: Frage und Antwort nennen nicht, dass alle übrigen Erfordernisse
  erfüllt sein müssen. Vorschlag: ergänzen.

**3.4 Unmögliche oder widersprüchliche Eingaben mit stillem Ergebnis** (nachgerechnet):
* `StmkFischG/Fischerkarte.lean` `sperreZ2`: Stichtag vor der Rechtskraft, Dauer `some 12` → `ja`, obwohl die Frist erst
  „ab Rechtskraft“ läuft.
* `ZTG/Befugnis.lean` `innerhalbDreiJahre`: Konkurseröffnung im Jahr 2030, Stichtag 2026 → `ja`.
* `TAeG/Berufsberechtigung.lean` `bisEnde`: Erledigung vor dem Antrag → `ja`.
* `StmkFischG/Fangregeln.lean` `Tagesmarke`: `⟨0, 0⟩` ist bei der Bachforelle geschont; `bachforelle_schonzeit_gdw` spricht
  von „allen Tagen im Jahr“ (der Docstring ist zudem verdreht: „gilt für alle Tage … genau dann, wenn“).
* `IntG/Vereinbarung.lean` `Modul1Fall.angerechnet`: nicht an `anrechnungGilt` gebunden.
Vorschlag: je eine Zeile im Docstring („setzt voraus …“) oder ein eigener Ausgang.

**3.5 `IntG/Vereinbarung.lean`, `kostenbeteiligung`: Ausgang `offen` ohne Beispiel.** Beide Fristenden in
`kostenbeteiligung_grenzen` sind Werktage. Vorschlag: `kostenbeteiligung true 80 100 (some ⟨2027, 3, 1⟩) ⟨2025, 8, 28⟩ 0
= .offen` (Ende Sonntag, 28. 2. 2027).

**3.6 `ZTG/Befugnis.lean`, Kopf:** Die Annahme (7) steht zweimal. Die zweite (§ 4 Abs 1) als (9) zählen.

## Ohne Befund

Keine leere oder unerfüllbare Hypothese gefunden. Kein `…_gdw` ohne Äquivalenz. Keinen Parameter gefunden, den eine
Funktion nicht liest. Keine `Bool`-Funktion gefunden, die eine offene `Wertung` auf `nein` drückt. Die Antworten der
Fragen und die Aussagen der beiden Fälle decken sich, abgesehen von 3.3, mit den Theoremen und den genannten Annahmen.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1.1 „Drei Wahlzahlen“ | Behoben: „Zwei Wahlzahlen“. |
| 2.1 Kostenersatz | Behoben: „Ohne Höchstsatz“ ergänzt. |
| 3.1 entfaltende Sätze | `sprachzertifikat_allein_besteht_nicht` und `ktn_ohne_hauptwohnsitz_kein_wahlrecht` als ausgewiesen markiert, letzterer aus der Modultabelle genommen. Die übrigen stehen weiter in Befunden, als ausgewiesen benannt oder als Beschreibung der Modellregel. Bei der Schlussprüfung: `hoechstausmass_zusammen`, `verfall_auszusprechen`, `sprachzertifikat_allein_besteht_nicht`, `nach_nachfrist_nein` und `verjaehrung_beginnt_mit_nachholung` aus der Modultabelle genommen, die Befunde dazu als Wortlaut, Beispiel oder ausgewiesen gekennzeichnet. |
| 3.2 Allaussagen aus Beispielen | ZTG-Befund auf das Beispiel beschränkt. „59 bis 62 Tage“ verweist jetzt auf den Satz `Grundlagen.Datum.monate_laenge`; für die teilbedingten Strafen gibt es den Allsatz `teilbedingt_offen_gdw`. |
| 3.3 TÄG | § 5 Abs 3 jetzt Eingabe und im Befund genannt. Die Frage zu den Deutschkenntnissen nennt jetzt, dass alle anderen Erfordernisse erfüllt sind. |
| 3.4 unmögliche Eingaben | Keine Plausibilitätsprüfung; bei `sperreZ2` und `innerhalbDreiJahre` steht die Voraussetzung jetzt im Doc-Kommentar. |
| 3.5 `kostenbeteiligung` ohne Beispiel für `offen` | Behoben: Beispiel in `kostenbeteiligung_grenzen`. |
| 3.6 ZTG-Nummerierung | Behoben (die doppelte Nummer 8 bei der Schlussprüfung). |
