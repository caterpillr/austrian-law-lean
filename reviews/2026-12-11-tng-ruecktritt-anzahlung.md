# Review: TNG 2011 – Rücktrittsfrist, Informationsmängel, Anzahlungsverbot, Ratenplan

**Geprüft:** der erste Stand des Pakets („TNG 2011: Rücktrittsfrist, Informationsmängel, Anzahlungsverbot, Ratenplan“), alle fünf
neuen Dateien: `AustrianLawLean/TNG/Begriffe.lean`, `AustrianLawLean/TNG/Ruecktritt.lean`,
`AustrianLawLean/TNG/Zahlung.lean`, `AustrianLawLean/Fragen/Teilzeitnutzung.lean`, `AustrianLawLean/Faelle/Timesharing.lean`.

**Wogegen:** nach `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1: RIS-Text und Rechtsprechung ↔ Lean-Modell;
Achse 2: Kopf, Docstrings, Befunde, Fragen, Fall ↔ Lean-Sätze), AGENTS.md Abschnitt 3 und PAKET.md („Was du lieferst“,
„Häufige Fehler“). Quellen: RIS-Text TNG 2011 §§ 1, 2, 5, 6, 8–16, 18, 19, 21 (Fassung vom 11. 12. 2026, zwischengespeichert,
Inkrafttretensdaten aus `.ris-cache/NOR*.txt`), die zwischengespeicherten OGH/VwGH-Abfragen (RS0107389, RS0110644,
RS0110645, RS0110868, RS0115410 im Wortlaut) und zwei zusätzliche Abfragen über das Gate (Norm „TNG 2011 §9“ und
„TNG 2011 §12“, Justiz: je 0 Treffer). Jede Aussage im Bericht ist im Quelltext nachgelesen; Gegenbeispiele wurden in
einer Testdatei mit `lake env lean` geprüft (Testdatei danach gelöscht).

Die wörtlichen Zitate in den drei Modulköpfen stimmen mit dem RIS-Text überein (automatischer Abgleich aller „…“-Stellen;
nur kurze Begriffsnennungen wie „begrenzter Zeitraum“ sind gebeugt). Die Rechtssätze sind wortgetreu zitiert, die
Übertragung von RS0110644/RS0110645 auf das TNG 2011 ist korrekt als **Anwendung** gekennzeichnet.

---

## Klasse 1: Verdrehte Ungleichungen / Implikation in Gegenrichtung

### 1.1 `ruecktritt_oder_zahlung`: Befund behauptet „annehmen → abgelaufen“, der Satz beweist „abgelaufen → annehmen“

* **Ort:** `AustrianLawLean/TNG/Zahlung.lean:61-64` (Befund im Kopf), Satz `ruecktritt_oder_zahlung` Z. 120-130.
* **Behauptung (Kopf):** „Ist ein Rücktritt noch rechtzeitig, darf der Unternehmer nichts annehmen; **darf er annehmen,
  ist die Frist abgelaufen**.“
* **Lean-Aussage:** `¬ (rechtzeitig l t true = some true ∧ annahme art l t v = .freigegeben) ∧
  (rechtzeitig l t true = some false → annahme art l t v = .freigegeben)`. Der zweite Teil ist die Umkehrung
  („verspätet → freigegeben“), so wie der Docstring des Satzes (Z. 121-122) richtig sagt. Aus dem ersten Teil folgt nur
  `freigegeben → rechtzeitig ≠ some true`, also „verspätet **oder offen**“; dass der Fall `none` (offen) bei Freigabe
  nicht vorkommt, steht nicht im Satz.
* **Bewertung:** Die Richtung im Kopf gilt im Modell zwar (geprüft:
  `annahme art l t v = .freigegeben → rechtzeitig l t true = some false` geht mit demselben Beweis durch: `cases art`,
  `simp only [rechtzeitig, annahme, …]`, `cases stand l t <;> simp`), ist aber nicht der bewiesene Satz. Vorschlag: diese
  Richtung als dritten Teil aufnehmen oder den Befund an den Satz-Docstring angleichen („ist der Rücktritt verspätet,
  darf er annehmen“).

---

## Klasse 2: Direkte sachliche Widersprüche

### 2.1 Informationsmangel verlängert auf drei Monate und 14 Tage, nicht auf „ein Jahr und 14 Tage“

* **Ort:** `AustrianLawLean/TNG/Zahlung.lean:63-64` (Befund zu `ruecktritt_oder_zahlung`).
* **Behauptung:** „Das gilt für alle Lagen und Tage, auch wenn **ein Informationsmangel die Frist auf ein Jahr und 14 Tage
  verlängert**.“
* **Gesetz:** § 9 Abs 1 Satz 2 (NOR40126622): beim Informationsmangel „Nach dem Ablauf von drei Monaten und 14 Tagen …
  kann das Rücktrittsrecht jedoch nicht mehr ausgeübt werden.“ Ein Jahr und 14 Tage gilt nur für das fehlende
  Rücktrittsformular (§ 9 Abs 2).
* **Modell:** stimmt mit dem Gesetz überein, nicht mit dem Befund: `nie_nachgeholt_hoechstgrenze` gibt
  `l.grenzeInfo + 14`; Beispiel `info_beispiele`: Informationen nie erhalten, Ende 24. 10. 2027 (nicht 24. 7. 2028).
  Im Modul heißt `infoMangel` genau der Mangel nach § 9 Abs 1.
* **Korrektur:** „auch wenn ein fehlendes Rücktrittsformular die Frist auf ein Jahr und 14 Tage verlängert“.

### 2.2 `fassung` ordnet jeden Vertrag vor dem 23. 2. 2011 dem TNG 1997 zu; § 19 Abs 2 gilt nur für Teilzeitnutzungsverträge

* **Ort:** `AustrianLawLean/TNG/Begriffe.lean:120-122` (`fassung`), Befund Z. 75-76; Folgewirkung in
  `AustrianLawLean/TNG/Zahlung.lean:265-277` (`kuendigungsrechtNachTNG`, `kuendigungsrecht_novelle`).
* **Gesetz:** § 19 Abs 2 Satz 2 (NOR40182076): Das TNG 1997 „ist aber weiterhin **auf Teilzeitnutzungsverträge**
  anzuwenden, die vor dem 23. Februar 2011 geschlossen wurden.“ Der Konstruktor `Fassung.tng1997` sagt das selbst
  („Teilzeitnutzungsverträge vor dem 23. Februar 2011“, Z. 113).
* **Lean:** `fassung (abschluss : Datum) : Fassung := if inkrafttreten.toTag ≤ abschluss.toTag then .tng2011 else .tng1997`
  kennt die Vertragsart nicht. Gegenbeispiel (geprüft): `fassung ⟨2010, 6, 1⟩ = .tng1997` auch für einen
  Vermittlungs-, Tauschsystem- oder Nutzungsvergünstigungsvertrag, auf den nach § 19 weder TNG 1997 noch TNG 2011
  anzuwenden ist.
* **Befund im Kopf:** „Ein Vertrag vom 22. Februar 2011 fällt unter das TNG 1997“ ist so allgemein falsch (nur ein
  Teilzeitnutzungsvertrag).
* **Folge:** `kuendigungsrecht_novelle` rechnet `kuendigungsrechtNachTNG (fassung ⟨2011, 2, 22⟩) .nutzungsverguenstigung`,
  also „Nutzungsvergünstigungsvertrag nach TNG 1997“, einen Fall, den es nach § 19 Abs 2 nicht gibt. Das Ergebnis
  `false` („das TNG gibt keines“) stimmt im Ergebnis, aber über einen falschen Zwischenschritt.
* **Vorschlag:** `fassung` mit `Vertragsart` und einem eigenen Ausgang (`Option Fassung` oder Konstruktor
  `.keinTNG`) für Nicht-Teilzeitnutzungsverträge vor dem 23. 2. 2011; Befund auf „ein Teilzeitnutzungsvertrag“
  einschränken.

---

## Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 „Jeder Mangel verlängert“ steht in keinem Satz

* **Ort:** `AustrianLawLean/TNG/Ruecktritt.lean:82-83` (Befund-Titel „Jeder Mangel verlängert, aber begrenzt
  (`frist_zwischen_14_tagen_und_jahr`)“), Satz Z. 281-290.
* **Lean-Aussage:** nur die Schranken `l.beginn + 14 ≤ endeKumulativ l ≤ endeGetrennt l ≤ l.grenzeFormblatt + 14`. Dass ein
  Mangel die Frist **über** `beginn + 14` hinaus verlängert (strikt), beweist der Satz nicht; er gilt auch für Lagen
  ohne jeden Mangel. Im Modell trifft die Aussage für geordnete Lagen mit `beginn < grenzeInfo` zwar zu (etwa
  `info_nachgeholt`, `nie_nachgeholt_hoechstgrenze` für Einzelfälle), ein allgemeiner Satz fehlt.
* **Vorschlag:** Titel auf „Die Frist bleibt begrenzt“ kürzen oder einen Satz
  `infoMangel l = true ∨ formMangel l = true → l.beginn < l.grenzeInfo → l.beginn + 14 < endeKumulativ l` ergänzen.

---

## Klasse 4: Kleinere Unschärfen

### 4.1 „Für jede Lage“ ohne die Annahme `geordnet`

* **Ort:** `AustrianLawLean/TNG/Ruecktritt.lean:82-83` („Für jede Lage endet die Frist …“) und Z. 91-92 (Befund zu
  `offen_nur_bei_beiden_maengeln`, „Das Modell gibt nur dann kein festes Fristende, wenn …“).
* **Lean:** beide Sätze verlangen `(h : l.geordnet)` (Z. 283, 321). Die Docstrings der Sätze nennen das zum Teil
  („Für jede geordnete Lage“, Z. 281), die Befunde im Kopf nicht.
* **Gegenbeispiel (geprüft):** `{ beginn := 100, grenzeInfo := 50, grenzeFormblatt := 200, info := none, formblatt := some 0 }`
  ergibt `fristende = .offen 64 114` bei `formMangel = false`, und `beginn + 14 ≤ endeKumulativ` ist falsch. Solche
  Lagen entstehen aus `Fristlage.lage` nie; im Befund genügt „für jede Lage aus Kalenderdaten (geordnet)“.

### 4.2 Sätze, die nur eine Definition entfalten, sind nicht *ausgewiesen*

PAKET.md verlangt dafür das Wort *ausgewiesen*. Betroffen:

* `kuendigung_vor_faelligkeit` (`AustrianLawLean/TNG/Zahlung.lean:252-257`, im Kopf Z. 69-72 als Befund): Nach
  dem Entfalten ist die Annahme `erhalt + 14 ≤ faellig` wörtlich die Behauptung `letzterKuendigungstag erhalt ≤ faellig`
  (`letzterKuendigungstag e := e + 14`).
* `ruecktritt_oder_zahlung` (Z. 120-130): `annahme` ist für die drei Vertragsarten durch `match stand l tag` definiert,
  `rechtzeitig` ebenso; der Satz ist eine Fallunterscheidung über `stand`. Die Kopplung steht so auch im Gesetz („vor
  Ablauf der Rücktrittsfrist (§§ 8, 9)“), ist im Modell aber Konstruktion, kein Befund über das Recht.
* `verlaengerung_zaehlt` (`AustrianLawLean/TNG/Begriffe.lean:187-191`, im Kopf Z. 77-80): Das Modell kennt keine
  Verlängerungsmöglichkeit; § 2 Abs 2 steht nur als Eingabekonvention im Docstring des Feldes `letzterTag`. Der Satz
  ist `dauer_grenze` mit einem anderen Datum (31. 12. 2028 statt 1. 1. 2028) und beweist nichts zu § 2 Abs 2.

### 4.3 `wichtiger_grund_ausgaenge`: „alle drei Ausgänge“, der Satz zeigt aber kein `.nein`

* **Ort:** `AustrianLawLean/TNG/Begriffe.lean:242-248`.
* **Lean:** die vier Teile ergeben `.ja`, `.ja`, `.offen`, `.offen`. Den Ausgang `.nein` zeigt erst
  `veraeusserbar_kein_wichtiger_grund` (Z. 233-235). Damit ist die Nicht-Leerheit insgesamt erfüllt, nur der Docstring
  stimmt nicht. Vorschlag: einen Teil `wichtigerGrund { uebertragbar := true, zumutbareVeraeusserung := .ja } = .nein`
  ergänzen (geprüft, geht mit `decide`).

### 4.4 „nach keiner Fassung“ nur für eine Fassung gezeigt

* **Ort:** `AustrianLawLean/TNG/Zahlung.lean:272-277`, Docstring von `kuendigungsrecht_novelle`: „ein
  Teilzeitnutzungsvertrag hat nach keiner Fassung eines“.
* **Lean:** nur `kuendigungsrechtNachTNG (fassung ⟨2011, 2, 23⟩) .teilzeitnutzung = false` (TNG 2011); der Fall TNG 1997
  steht nicht im Satz (folgt nur aus der ersten Zeile der Definition).

### 4.5 Wertungen als `Bool`

* **Ort:** `AustrianLawLean/TNG/Begriffe.lean:142-154`, Struktur `Vertrag`. Der Docstring nennt „die Wertungen
  „wiederkehrend“ und „begrenzter Zeitraum““, sie stecken im Feld `nutzungsobjektPasst : Bool`. AGENTS.md 3.2: „Eine
  Wertung hat den Typ `Grundlagen.Wertung.Wertung` …, nie `Bool`“. Es gibt zwar keine Voreinstellung (kein versteckter
  Default), aber `imAnwendungsbereich` kann so kein „offen“ ausgeben. Entweder als Feststellung (Tatsache) bezeichnen
  oder auf `Wertung` mit Offen-Ausgang umstellen.

### 4.6 Rückforderung nach § 12 Abs 3 Satz 1 in Frage und Fall behauptet, aber nicht modelliert

* **Ort:** `AustrianLawLean/Fragen/Teilzeitnutzung.lean:32-39` (`frage_anzahlung`: „Bezahltes kann man zurückfordern“),
  `AustrianLawLean/Faelle/Timesharing.lean:93-95` („Das Paar kann die 2 000 € zurückfordern“) mit Satz `anzahlung`
  Z. 152-157.
* **Lean:** gezeigt sind nur `annahme … = .gesperrt`, die Zinsformel `rueckzahlungszinssatzBp b = b + 600` (bloß die
  Definition) und `hoechststrafeEuro .zahlungsverbot = 7260`. Einen Rückforderungsanspruch gibt es im Modell nicht. Er
  steht wörtlich im Gesetz, sollte aber als „nicht modelliert“ oder durch eine kleine Definition abgedeckt sein.

---

## Hinweise (keine Funde)

* **Rechtsprechungsabfragen:** Die Köpfe von `TNG/Ruecktritt.lean` und `TNG/Zahlung.lean` sagen „keine Entscheidung zu
  §§ 8 bis 14“ bzw. „§§ 12, 15, 16 und 18“. Nach Normen abgefragt waren laut `TNG/Begriffe.lean` nur §§ 8, 10, 11 (Justiz)
  und § 18 (VwGH); dazu kommen Volltextsuchen ohne Treffer. Meine Nachabfragen „TNG 2011 §9“ und „TNG 2011 §12“ (Justiz)
  ergaben ebenfalls 0 Treffer. Das Ergebnis hält, die Liste der Abfragen im Kopf sollte sie aber nennen.
* **Integration:** Der Commit trägt die Module nicht in `AustrianLawLean.lean`, `stand.json` und `site/module.md` ein, und
  `TNG` fehlt in `THEMA_GESETZ` (`site/build.py`, AGENTS.md 4.8: sonst unter „Weitere“). Das ist nach Abschnitt 4 Aufgabe
  des Hauptagenten beim Integrieren.
* **Ohne Fund geprüft:** Grenzen und Rechenbeispiele (14 Tage: 24./25. 7. 2027; drei Monate und 14 Tage: 24./25. 10. 2027;
  ein Jahr und 14 Tage: 24./25. 7. 2028; Zusammentreffen 24. 10. 2027 / 15. 3. 2028; § 15 Abs 2 Tag 86/87; § 16 Tag
  100/101; Strafrahmen 5 · 1450 = 7250 < 7260 < 8700); `beginnNach_faelle` als Äquivalenz zu § 9; Lesart-Kennzeichnung
  (Tageszählung, Monate zuerst, „nie nachgeholt“, Zugang der Zahlungsaufforderung, Dauer „mehr als ein Jahr“);
  `Wertung.und`/`nicht` in `wichtigerGrund` (RS0110645), Monotonie und Grenzen von `bindungUebermaessig` (RS0110644);
  `erstreckungAngeordnet` gegen §§ 13, 14; `gleiche_raten_gdw_teilbar` einschließlich `n = 0`; Inkrafttretensdaten
  (§ 6: 1. 7. 2016, § 19: 9. 7. 2016, übrige 23. 2. 2011); alle in den
  Befunden genannten Satznamen existieren.

**Zählung:** Klasse 1: 1, Klasse 2: 2, Klasse 3: 1, Klasse 4: 6.

---

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 | `ruecktritt_oder_zahlung` hat jetzt drei Teile, auch „freigegeben → verspätet“; Befund im Kopf von `TNG/Zahlung.lean` nennt alle drei Richtungen. |
| 2.1 | Befund berichtigt: „auch wenn ein fehlendes Rücktrittsformular die Frist auf ein Jahr und 14 Tage verlängert“. |
| 2.2 | `fassung` nimmt die Vertragsart und gibt `Option Fassung`: vor dem 23. 2. 2011 nur für Teilzeitnutzungsverträge `some .tng1997`, sonst `none`. `fassung_grenze` zeigt alle Ausgänge; Befund auf „Teilzeitnutzungsvertrag“ eingeschränkt; `kuendigungsrecht_novelle` neu gefasst (Nutzungsvergünstigungsvertrag vom 22. 2. 2011: `none`). Fall `anwendbar` angepasst. |
| 3.1 | Neuer Satz `mangel_verlaengert` (geordnete Lage, `beginn < grenzeInfo`, ein Mangel → Ende später als Beginn + 14, beide Lesarten); Befund nennt ihn. |
| 4.1 | Befunde im Kopf von `TNG/Ruecktritt.lean` nennen die Annahme `Lage.geordnet`. |
| 4.2 | `ruecktritt_oder_zahlung` und `kuendigung_vor_faelligkeit` als *ausgewiesen* gekennzeichnet (Docstring und Kopf); `verlaengerung_zaehlt` als *ausgewiesenes* Beispiel zur Eingabe nach § 2 Abs 2, Befund im Kopf stützt sich auf `dauer_grenze` und `spaeteres_ende_bleibt_erfasst`. |
| 4.3 | `wichtiger_grund_ausgaenge` zeigt jetzt auch `.nein`. |
| 4.4 | Erledigt mit 2.2: `kuendigungsrecht_novelle` zeigt den Teilzeitnutzungsvertrag nach beiden Fassungen und `∀ art` für TNG 1997. |
| 4.5 | „wiederkehrend“ und „begrenzter Zeitraum“ sind als Feststellungen (Vertragsinhalt) bezeichnet, mit dem Hinweis, dass das Modell dafür keinen Offen-Ausgang hat. Keine Umstellung auf `Wertung`: Es sind Vertragsinhalte, keine Ermessensbegriffe. |
| 4.6 | Neue Definition `rueckforderbarNach12` (§ 12 Abs 3 Satz 1, `none` bei offenem Fristende) mit `rueckforderung_beispiele`; Frage `frage_anzahlung` und Fall `anzahlung` verwenden sie. |
| Hinweis Abfragen | Kopf von `TNG/Begriffe.lean` nennt die Nachabfragen „TNG 2011 §9“ und „TNG 2011 §12“. |
| Hinweis Integration | Beim Einpflegen erledigt (stand.json, Importe, `site/module.md`, `THEMA_GESETZ`, `FRAGEN_GRUPPE`). |
| Nachtrag | Bei der Durchsicht vor dem PR geändert: Die Grenzen „24./25. 7. 2027“ und „24./25. 10. 2027“ enden an einem Samstag bzw. Sonntag. Der Folgetag ist jetzt `offen` (Verschiebung nach § 903 Satz 3 ABGB nicht entschieden), verspätet erst nach `spaetestesEnde`; siehe `reviews/2026-12-11-tng-ruecktritt-anzahlung-pr.md`. |
