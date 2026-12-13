# Semantische Prüfung: Eltern-Kind-Pass (`EKPG`, `EKPUV`)

Geprüfte Dateien:
- `AustrianLawLean/EKPG/Untersuchungsprogramm.lean`
- `AustrianLawLean/EKPG/Datenhaltung.lean`
- `AustrianLawLean/Faelle/ElternKindPass.lean`
- `AustrianLawLean/Fragen/ElternKindPass.lean`

Prüfgrundlage: Die 22 gespeicherten RIS-Normtexte in `sources/` (`NOR40254558.txt` bis `NOR40281002.txt`, Stand 13. 12. 2026).

## Gesamteindruck und geprüfte Bereiche ohne Befund

- **Dateikopf-Zitate gegen RIS-Texte:** Alle wörtlichen Zitate aus dem EKPG (§§ 2, 3, 4, 5, 7, 9, 12, 13) und der EKPUV (§§ 2–7, 9–16) stimmen mit den gespeicherten RIS-Texten überein.
- **Definitionen, Grenzen und Ungleichungsrichtungen:** Alle Zeitfenster (`Schwangerenuntersuchung.fenster`, `FreiwilligeSchwangerenleistung.fenster`, `Kindesuntersuchung.fenster`, `FreiwilligeKindesleistung.fenster`), Zählweisen (`lebenswocheBeginn`/`Ende`, `lebensmonatBeginn`/`Ende`), Kleene-Verknüpfungen (`erforderlich`, `schwangereGenuegt`, `kindGenuegt`, `kbgErfuellt`), Fristen (`schliessungSchwangere` mit 83 Tagen, `schliessungKind` mit 10 Tagen nach Ende des 62. Lebensmonats, 30-Jahres-Löschfristen, 7-Tage-Zugriff, 50-Jahres-Anonymisierung), Kostenteilung (`fondsDrittel`, `fondsCent`, `kvCent` samt Abrundung beim Fonds und Rest beim Träger), Entscheidungsfähigkeit (`entscheidungsfaehigkeit`, `kindWahrnehmungSelbst`) sowie `kindNurEekp` entsprechen dem Normwortlaut und den jeweils ausdrücklich als Lesart gekennzeichneten Annahmen.
- **„Feststehend schlägt offen“ und Wertungen:** Keine unbestimmte Wertung wird auf `Bool` gepresst; die Kleene-Logik in `erforderlich`, `schwangereGenuegt`, `kindGenuegt`, `kbgErfuellt` und der Vorrang der Feststellung in `entscheidungsfaehigkeit` halten die Regel ein.
- **Antwortformat in `Fragen/ElternKindPass.lean`:** Alle sechs Antworten beginnen mit `Ja`, `Nein` oder `Offen`.
- **Rechtssätze (`RS0130213`, `RS0133739`):** Die Volltexte der zitierten OGH-Rechtssätze liegen in `sources/` nicht vor; eine wörtliche Gegenprüfung war daher ohne Netzzugriff nicht möglich.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/EKPG/Untersuchungsprogramm.lean` — `## Befunde` (Z. 105–106), `schwangere_fenster_getrennt` (Z. 269–273), `kind_monatsfenster_getrennt` (Z. 278–283)
- **Behauptung in `## Befunde`:** „Die Fenster der fünf Schwangerenuntersuchungen, **der vier Ultraschalluntersuchungen** und **der Kindesuntersuchungen** sind paarweise getrennt und aufsteigend (`schwangere_fenster_getrennt`, `kind_monatsfenster_getrennt`).“
- **Tatsächliche Aussage im Lean-Code:**
  - Für die vier Ultraschalluntersuchungen (`ultraschall1` bis `ultraschall4`) existiert **kein** Satz zur paarweisen Getrenntheit und aufsteigenden Reihenfolge; `freiwillige_fenster` (Z. 367–371) prüft nur, dass alle freiwilligen Schwangerenleistungen innerhalb der Wochen 8 bis 38 liegen und dass drei davon identische Fenster haben.
  - `kind_monatsfenster_getrennt` beweist die Getrenntheit nur für die Monatsfenster `k3` bis `k9` (nicht für `k1`/`k2` und nicht für den Übergang zwischen `k2` und `k3`, wie der Docstring von `kind_monatsfenster_getrennt` in Z. 275–277 selbst korrekt einschränkt).
- **Begründung:** Die Prosa in `## Befunde` ist stärker als die zitierten Sätze.

### 3.2 `AustrianLawLean/EKPG/Untersuchungsprogramm.lean` — `## Befunde` (Z. 107–109), `## Lesarten und Annahmen` (Z. 96–97), `freiwillige_nicht_pflicht` (Z. 293–295) und `beispiel_ja` (Z. 446–448)
- **Behauptungen:**
  - `## Befunde` (Z. 107–109): „die 6. bis 9. Kindesuntersuchung, Ultraschall, Allgemeinuntersuchung, Gesundheitsgespräch, Hebammenberatungen, Hörscreening, Hüftultraschall und Augenuntersuchung nicht (`freiwillige_nicht_pflicht`).“
  - `## Lesarten und Annahmen` (Z. 96–97): „alle anderen sind freiwillig und gehen in `kbgErfuellt` nicht ein (`freiwillige_nicht_pflicht`).“
  - Docstring von `beispiel_ja` (Z. 446–448): „Wer alle zehn Untersuchungen rechtzeitig hat, erfüllt die Voraussetzung; die Untersuchungen 6 bis 9 des Kindes spielen keine Rolle (auch ohne sie).“
- **Tatsächliche Aussage im Lean-Code:**
  - `freiwillige_nicht_pflicht` lautet `([k6, k7, k8, k9].all fun u => !u.pflicht) = true`. Es trifft keine Aussage über die gesonderten Typen `FreiwilligeSchwangerenleistung` und `FreiwilligeKindesleistung` und beweist nicht, dass `k6` bis `k9` in `kbgErfuellt` nicht eingehen.
  - `beispiel_ja` beweist `kbgErfuellt regelverlauf allesRechtzeitig = .ja`, wobei `allesRechtzeitig` (Z. 440) `kindRechtzeitig := fun _ => true` setzt — also `k6` bis `k9` gerade als `true` (und nicht „auch ohne sie“, d. h. `false`) übergibt.
- **Begründung:** Der Zusatz „(auch ohne sie)“ sowie die Bezugnahme auf alle übrigen freiwilligen Leistungen bzw. auf die Unabhängigkeit von `kbgErfuellt` sind durch die jeweiligen Sätze nicht mitbewiesen.

### 3.3 `AustrianLawLean/EKPG/Datenhaltung.lean` — `fonds_vollstaendig_nur_aerztlich_gruppe3` (Z. 332–337)
- **Behauptung im Docstring:** „Der Ausgleichsfonds trägt die Kosten zur Gänze nur bei Personen der Gruppe Z 3 und nur bei ärztlichen Untersuchungen und beim ärztlichen Gesundheitsgespräch; **bei jeder anderen Gruppe oder Leistung trägt er zwei Drittel (mit dem Rest der Träger)**.“
- **Tatsächliche Aussage im Lean-Code:** `fondsDrittel g l = 3 ↔ (g = .uebrige ∧ (l = .aerztlicheUntersuchung ∨ l = .gesundheitsgespraechAerztlich))`.
- **Begründung:** Der Satz beweist nur den ersten Teil (wann `fondsDrittel = 3` gilt), nicht aber den zweiten Teil, dass der Anteil in allen übrigen Fällen genau `2` (zwei Drittel) beträgt und der Träger das restliche Drittel trägt.

### 3.4 `AustrianLawLean/Fragen/ElternKindPass.lean` — `frage_spaet_festgestellt` (Z. 36–45)
- **Behauptung in Frage/Antwort:** „Ich habe erst in der 24. Schwangerschaftswoche von meiner Schwangerschaft erfahren. Muss ich **die erste und die zweite** Untersuchung nachholen? **Antwort:** Nein, wenn […] dann genügen die ab der Feststellung vorgesehenen Untersuchungen, hier die dritte (Fenster 24 bis 28).“
- **Tatsächliche Aussage im Lean-Code:**
  ```lean
  erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, abs2 := .ja } erste = .nein ∧
  erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, abs2 := .ja } dritte = .ja ∧
  erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, abs2 := .offen } erste = .offen
  ```
- **Begründung:** Die Doppelfrage nennt ausdrücklich „die erste **und die zweite** Untersuchung“, der Satz prüft jedoch nur `erste` und lässt `zweite` aus (sowohl für `abs2 := .ja` als auch für `abs2 := .offen`). Zudem sind bei Feststellung in Woche 24 und Geburt in Woche 40 nicht nur die dritte, sondern auch die vierte und fünfte Untersuchung erforderlich (die Formulierung „hier die dritte“ verkürzt dies).

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/EKPG/Untersuchungsprogramm.lean` — `geburt_vor_fenster_entscheidet` (Z. 464–474) und `## Befunde` (Z. 110–111)
- **Befund:** `## Befunde` formuliert allgemein („liegt die Geburt vor dem Fenster der dritten Untersuchung, ist sie nicht erforderlich, auch wenn § 9 Abs 2 offen ist“), der Satz `geburt_vor_fenster_entscheidet` beweist die Aussage aber nur für den Einzelwert `geburtInWoche := 23` statt allquantifiziert für `∀ g, g < 24 → …`.
- **Vorschlag:** `geburtInWoche := g` mit Hypothese `h : g < 24` allquantifizieren.

### 4.2 `AustrianLawLean/EKPG/Untersuchungsprogramm.lean` — `erforderlichNachAbs2` (Z. 385–389)
- **Befund:** Der zweite Satz des Docstrings lautet „Liegt die Feststellung **vor** dem Ende des Fensters, ist sie erforderlich (`ja`)“, während die Definition `v.festgestelltInWoche ≤ u.fenster.bis` prüft — also **bis einschließlich** zum Ende des Fensters (wie im ersten Satz des Docstrings und in `feststellung_grenzen_zweite` für Woche 22 korrekt dargestellt).
- **Vorschlag:** „vor dem Ende“ durch „bis einschließlich zum Ende“ bzw. „nicht nach dem Ende“ ersetzen.

### 4.3 `AustrianLawLean/EKPG/Untersuchungsprogramm.lean` — `kind_monatsfenster_getrennt` (Z. 275–283)
- **Befund:** Der Docstring verweist auf „§ 10 Abs 3 bis 6 EKPUV, § 12 EKPUV“, obwohl der Satz im dritten Konjunktionsglied auch `k1` (`§ 10 Abs 2 EKPUV`) einbezieht.
- **Vorschlag:** Zitat auf „§ 10 Abs 2 bis 6 EKPUV, § 12 EKPUV“ korrigieren.

### 4.4 `AustrianLawLean/EKPG/Datenhaltung.lean` — `inkrafttreten_grenzen` (Z. 382–387)
- **Befund:** Für `.paragraph4Abs1_8Abs1_11` (§ 12 Z 2 EKPG, Inkrafttreten am 30. Juni 2023) fehlt die beidseitige Grenzsicherung, während alle drei übrigen Inkrafttretensdaten in `inkrafttreten_grenzen` beidseitig geprüft sind.
- **Vorschlag:** In `inkrafttreten_grenzen` ergänzen:
  `inKraft .paragraph4Abs1_8Abs1_11 ⟨2023, 6, 30⟩ = true ∧ inKraft .paragraph4Abs1_8Abs1_11 ⟨2023, 6, 29⟩ = false`.

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 4, Klasse 4: 4

## Erledigung

Prüfer: Gemini 4 Neon (medium) über Antigravity. Die Rechtssätze RS0130213 und RS0133739 wurden vom Verfasser des Pakets an den
Volltexten der RIS-Abfrage (`ris.py judikatur "KBGG §7" --text`) wörtlich nachgelesen (das erste Zitat im Kopf stimmt, vom zweiten
ist der erste Satz zitiert).

| Fund | Erledigung |
|---|---|
| 3.1 Befund zu Ultraschall-Fenstern | Satz `ultraschall_fenster_getrennt` ergänzt; Befund nennt Lebenswochen-Fenster 1 und 2 als nur an Beispielen geprüft. |
| 3.2 `freiwillige_nicht_pflicht` / `beispiel_ja` | Neuer Satz `kindGenuegt_freiwillig` (6. bis 9. Kindesuntersuchung gehen nicht ein) und `beispiel_ja_ohne_k6_bis_k9`; Docstring von `beispiel_ja` ohne „auch ohne sie“; Befund trennt Beweis (k6 bis k9) von Aufbau (eigene Typen für die übrigen freiwilligen Leistungen). |
| 3.3 `fonds_vollstaendig_nur_aerztlich_gruppe3` | Zweite Konjunktion: andernfalls genau zwei Drittel; Verweis auf `kostenteilung_summe` für den Rest. |
| 3.4 `frage_spaet_festgestellt` | Satz um `zweite`, `vierte`, `fuenfte` und den offenen Fall für `zweite` erweitert; Antwort nennt die dritte bis fünfte Untersuchung. |
| 4.1 `geburt_vor_fenster_entscheidet` | Allquantifiziert über jede Geburtswoche `g < 24`, jede Feststellungswoche und jede der Untersuchungen drei bis fünf. |
| 4.2 Docstring `erforderlichNachAbs2` | „vor dem Ende“ ersetzt durch „nicht nach dem Ende (bis einschließlich dessen letzter Woche)“. |
| 4.3 Zitat im Docstring von `kind_monatsfenster_getrennt` | Auf § 10 Abs 2 bis 6 EKPUV berichtigt. |
| 4.4 `inkrafttreten_grenzen` | Beidseitige Grenze für § 12 Z 2 (30. Juni 2023) ergänzt. |
