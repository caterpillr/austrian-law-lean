# Semantische Prüfung: Wiener Leichen- und Bestattungsgesetz (Wr. LBG)

Geprüfte Dateien:
- `AustrianLawLean/WrLBG/Totenbeschau.lean`
- `AustrianLawLean/WrLBG/Obduktion.lean`
- `AustrianLawLean/WrLBG/Bestattung.lean`
- `AustrianLawLean/WrLBG/Urne.lean`
- `AustrianLawLean/Fragen/Bestattung.lean`
- `AustrianLawLean/Faelle/Bestattung.lean`

Maßstab: `SKILL.md` (Prüfachse 1: Rechtstext & Judikatur ↔ Lean-Modell; Prüfachse 2: Prosa ↔ Lean-Satz) sowie die sechs Prüfpunkte des Prüfauftrags.

---

## Überblick nach Prüfpunkten

1. **Zahlen, Grenzen und beidseitige Absicherung:** Alle neun geprüften Schwellen und Fristen stimmen in Richtung und Inklusion/Exklusion mit dem zitierten Wortlaut überein und sind beidseitig abgesichert:
   - **500 g** (§ 1 Abs 3 „mindestens“ / Abs 4 „weniger als“): `500 ≤ l.gewichtGramm` in `Totenbeschau.einordnung`, beidseitig in `einordnung_gewichtsgrenze` (500 vs. 499).
   - **120 mm** (§ 1 Abs 5 Z 2 „unter“): `l.scheitelSteisslaengeMm < 120` in `Totenbeschau.einordnung`, beidseitig in `einordnung_laengengrenze` (119 vs. 120).
   - **Vier Wochen** (§ 10 Abs 1 „nicht überschreiten“): `u.tage ≤ 28` in `Totenbeschau.dauerZulaessig` (28 Tage als Lesart markiert), beidseitig in `unterbringung_grenze` (28 vs. 29).
   - **Fünf Tage** (§ 19 Abs 6 „nach Ablauf von fünf Tagen“ + Verschiebung bei Sa/So/Feiertag): `fristEnde` und `fristEnde < heute.toTag` in `Bestattung.magistratMussVeranlassen`, beidseitig in `fristende_beispiel_wochenende` (21. 12. vs. 22. 12. 2026) samt Feiertags- und Samstags-Lesart-Beispielen.
   - **Drei Tage** (§ 18 Abs 2/3 „innerhalb von drei Tagen“): `u ≤ einlangen + 3` und `einlangen + 3 < heute` in `Bestattung.angezeigteEnterdigung`, beidseitig in `enterdigung_frist_grenze` und `enterdigung_untersagung_grenze` (103 vs. 104).
   - **Halbes Jahr** (§ 18 Abs 1 „weniger als“ / Abs 2 „mehr als“): `plusMonate tod 6` in `Bestattung.enterdigungsweg`, dreiseitig abgesichert (`enterdigungsweg_vorher`, `enterdigungsweg_genau_halbes_jahr` als `none`, `enterdigungsweg_nachher`).
   - **Zwei Wochen** (§ 25a Abs 3 „binnen zwei Wochen“): `einlangenVollstaendig + 14` in `Urne.entscheidungsfristEnde`, beidseitig in `entscheidungsfrist_grenze` (114 vs. 115).
   - **Ein Monat** (§ 25a Abs 6 „spätestens einen Monat vorher“): `Datum.le anzeige (einMonatVorher beendigung)` in `Urne.beendigungsanzeigeRechtzeitig`, beidseitig in `beendigungsanzeige_grenze` (13. 11. vs. 14. 11.) und `beendigungsanzeige_monatsende` (28. 2. vs. 1. 3.).
   - **20 000 Euro** (§ 36 Abs 2): `Totenbeschau.strafeHoechstCent := 2_000_000`, geprüft in `strafe_hoechst_zwanzigtausend_euro` (`20000 * 100`).
2. **Lesarten und Docstring ↔ Satz:** Die modellierten Lesarten sind im Dateikopf und an den Definitionen durchgängig als Lesart ausgewiesen. Bei einzelnen Sätzen bzw. Befundzeilen geht die Prosa jedoch über das formal Bewiesene hinaus (siehe Klasse 3 und Klasse 4).
3. **Fragen (`AustrianLawLean/Fragen/Bestattung.lean`):** Alle fünf Fragen (`frage_bestattung_frist`, `frage_urne_mietwohnung`, `frage_asche_verstreuen`, `frage_lebensgefaehrtin`, `frage_anzeige_familie`) decken sich inhaltlich mit ihren Lean-Beweisen und verwenden die gesetzlichen Fachbegriffe korrekt; Lesarten sind jeweils kenntlich gemacht. Keine Funde.
4. **Rechtsprechungssatz VwGH 4. 5. 2023, Ra 2021/11/0167 (`AustrianLawLean/WrLBG/Urne.lean`):** Der Rechtssatz `ECLI:AT:VWGH:2023:RA2021110167.L01` ist wörtlich zitiert, die Übertragung auf die geltende Fassung nach LGBl. Nr. 39/2023 ist wegen des unveränderten Wortlauts („außerhalb einer Bestattungsanlage“ in § 25 Abs 1) plausibel begründet und ausdrücklich als „Anwendung auf die geltende Fassung“ sowie mit dem Hinweis gekennzeichnet, dass der Entscheidungsvolltext nicht gelesen wurde. In `## Rechtsprechung` steht jedoch ein falscher Bezeichnername (siehe Klasse 4, Fund 1).
5. **Ehrliche Ergebnistypen:** `Wertung` (mit Kleene-`und`), `Option` (u. a. `none` bei der Wortlautlücke genau nach sechs Monaten in `Bestattung.enterdigungsweg`) und `Massgeblich.nichtGeregelt` (§ 28 Abs 3 i. V. m. § 19 Abs 6) verhindern durchgehend, dass offene oder ungeregelte Fälle als „erlaubt“ ausgegeben werden.
6. **Fall gegen Sachverhalt (`AustrianLawLean/Faelle/Bestattung.lean`):** Die sechs Theoreme bilden den Sachverhalt im Ergebnis stimmig ab; im Theorem `urne` weicht jedoch das Feld `angehoerige` vom Sachverhalt ab (siehe Klasse 4, Fund 4).

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **`AustrianLawLean/WrLBG/Urne.lean`, Zeilen 392–396 (`urneAusfolgungErlaubt`)**
   - **Behauptung im Docstring:** „§ 30 Abs 7: **Versendung oder Ausfolgung** der Urne nur an Betreiber, befugte Bestattungsunternehmen oder Personen mit Bewilligung nach § 25 oder § 25a.“
   - **Tatsächliche Aussage im Lean-Code:** `urneAusfolgungErlaubt .personMitBewilligung = true` ohne Unterscheidung zwischen Ausfolgung und Versendung sowie ohne Unterscheidung nach dem Abgebenden.
   - **Warum (Widerspruch zum zitierten Wortlaut / übersehene Ausnahme):** § 30 Abs 7 Satz 2 Wr. LBG (im Dateikopf, Zeilen 49–51, wörtlich zitiert) schränkt ein: „Das Bestattungsunternehmen darf die Urne nur an ein anderes Bestattungsunternehmen oder den Betreiber einer Bestattungsanlage **ausfolgen oder versenden** bzw. einer Person **ausfolgen**, die eine Bewilligung gemäß § 25 oder § 25a vorweisen kann.“ Ein Bestattungsunternehmen darf die Urne an eine `personMitBewilligung` also nur **ausfolgen**, nicht **versenden**. Gegenbeispiel: Versendung einer Urne durch ein Bestattungsunternehmen an eine Person mit Bewilligung nach § 25a — nach Satz 2 unzulässig, nach Docstring und `urneAusfolgungErlaubt .personMitBewilligung` jedoch `true`. Die Einschränkung ist auch nicht unter `## Nicht modelliert` ausgewiesen.

2. **`AustrianLawLean/WrLBG/Bestattung.lean`, Zeilen 89–90 (`## Befunde`) und Zeilen 167–168 (`enkelkind_in_beiden`)**
   - **Behauptung in `## Befunde`:** „Enkelkinder **und Geschwister** sind in beiden Kreisen (`enkelkind_in_beiden`).“
   - **Tatsächliche Aussage im Lean-Code:** `theorem enkelkind_in_beiden : naherAngehoeriger .enkelkind = true ∧ uebertragungsempfaenger .enkelkind = true`.
   - **Warum:** Der Befund nennt zwei Personengruppen (`enkelkind` und `geschwister`) und belegt beide mit `enkelkind_in_beiden`; das Theorem beweist aber nur `.enkelkind` und lässt `.geschwister` unbewiesen (obwohl `.geschwister` in beiden Definitionen ebenfalls `true` ergibt).

3. **`AustrianLawLean/WrLBG/Totenbeschau.lean`, Zeilen 157–161 (`totgeburt_nicht_ausgenommen`)**
   - **Behauptung im Docstring:** „**Nur die Fehlgeburt unter 120 mm ist von der Totenbeschau ausgenommen**; Totgeburt und Fehlgeburt ab 120 mm sind es nicht (Satz zu § 1 Abs 5 Z 2).“
   - **Tatsächliche Aussage im Lean-Code:** `theorem totgeburt_nicht_ausgenommen (l : Leibesfrucht) (h : einordnung l = .totgeburt ∨ einordnung l = .fehlgeburtMitBeschau) : vonTotenbeschauAusgenommen (einordnung l) = false`.
   - **Warum:** Der Satz beweist nur den zweiten Halbsatz (für `.totgeburt` und `.fehlgeburtMitBeschau`), nicht aber den ersten Halbsatz („Nur die Fehlgeburt unter 120 mm ist ausgenommen“ — also weder `vonTotenbeschauAusgenommen .fehlgeburtOhneBeschau = true` noch `vonTotenbeschauAusgenommen .lebendgeboren = false` noch die Äquivalenz `vonTotenbeschauAusgenommen e = true ↔ e = .fehlgeburtOhneBeschau`).

---

### Klasse 4 — Kleinere Unschärfen

1. **`AustrianLawLean/WrLBG/Urne.lean`, Zeile 61 (`## Rechtsprechung`)**
   - **Behauptung in Prosa:** „das Modell überträgt den Rechtssatz darauf (`nichtAufAnlagenAreal`, *Anwendung auf die geltende Fassung*…)“.
   - **Tatsächlicher Lean-Code:** Es gibt keinen Bezeichner `nichtAufAnlagenAreal`. Das Feld in `Privatbegraebnis` (Zeile 274) heißt `aufAnlagenAreal : Bool` (mit umgekehrter Polarität) und wird in `privatbegraebnisBewilligungsfaehig` (Zeile 287) als `ofBool !p.aufAnlagenAreal` negiert.

2. **`AustrianLawLean/WrLBG/Urne.lean`, Zeile 76 (`## Lesarten`)**
   - **Behauptung in Prosa:** „**Zwei Wochen (§ 25a Abs 3):** vierzehn Tage ab Einlangen **der Anzeige** und der vollständigen Unterlagen“.
   - **Tatsächlicher Gesetzeswortlaut (Zeilen 20–21):** § 25a Abs 3 spricht von „binnen zwei Wochen ab Einlangen **des Antrages** und der vollständigen Unterlagen“ (nicht einer Anzeige; Verwechslung mit § 18 Abs 2).

3. **`AustrianLawLean/WrLBG/Urne.lean`, Zeilen 190–197 (`urne_zustimmung_z2`)**
   - **Behauptung im Docstring:** „§ 25a Abs 1 Z 2: Ohne Zustimmung der Verstorbenen verweigert ein Kind: nicht bewilligungsfähig; mit der Zustimmung der Verstorbenen **nicht**.“
   - **Tatsächliche Aussage im Lean-Code:** Der zweite Konjunktionsteil beweist `bewilligungsfaehig { musterUrne with angehoerige := ⟨.zugestimmt, .nichtZugestimmt, .nichtVorhanden⟩ } = .ja` (also bewilligungsfähig).
   - **Warum:** Missverständliche doppelte Verneinung („nicht [nicht bewilligungsfähig]“), die sich beim Lesen leicht als „ebenfalls nicht bewilligungsfähig“ fehlverstehen lässt; klarer wäre „mit der Zustimmung der Verstorbenen schon“.

4. **`AustrianLawLean/Faelle/Bestattung.lean`, Zeilen 82–85 (`urne`)**
   - **Sachverhalt (Zeile 10):** „Ihr Sohn und ihre Tochter leben in Salzburg und wissen vom Todesfall.“
   - **Tatsächliche Eingabe im Lean-Code:** `Urne.bewilligungsfaehig ⟨false, true, ⟨.nichtVorhanden, .nichtVorhanden, .nichtVorhanden⟩, .nein, true, .nein⟩` (und ebenso im zweiten Teil mit `true`).
   - **Warum:** Die Kinder der Verstorbenen sind laut Sachverhalt vorhanden, werden im Beweis aber als `kinder := .nichtVorhanden` übergeben. Weil `zustimmungVerstorbene := true` gesetzt ist, wertet `zustimmungZ2` die Angehörigen nicht aus und das Ergebnis bleibt korrekt; sachverhaltstreu wäre z. B. `.nichtZugestimmt` (oder `.zugestimmt`) für `kinder`.

5. **`AustrianLawLean/WrLBG/Obduktion.lean`, Zeilen 47–48 (`## Befunde`) und Zeilen 179–180 (`privatobduktion_hindernis_schlaegt_offen`)**
   - **Behauptung in `## Befunde`:** „Ein festgestelltes Hindernis macht das Ergebnis ‚nein‘, auch wenn eine andere Voraussetzung noch offen ist (`privatobduktion_hindernis_schlaegt_offen`).“
   - **Tatsächliche Aussage im Lean-Code:** `theorem privatobduktion_hindernis_schlaegt_offen : zulaessig { muster with todesbescheinigungAusgestellt := false, raeumeGeeignet := .offen } = .nein`.
   - **Warum:** Der Befund formuliert eine allgemeine Eigenschaft, das angeführte Theorem beweist aber nur ein einzelnes konkretes Beispiel (im Unterschied zu einem allquantifizierten Satz über beliebige `p : Privatobduktion`).

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 3, Klasse 4: 5

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 3, 1 (`urneAusfolgungErlaubt`, § 30 Abs 7 Satz 2) | berechtigt. Ersetzt durch `Urne.urneAbgabeErlaubt` mit `Absender` (allgemein / Bestattungsunternehmen) und `Handlung` (ausfolgen / versenden); neue Sätze `urne_bestatter_versendung`, `urne_bestatter_andere`, `urne_privatperson_ohne_bewilligung` (jetzt für jeden Absender und jede Handlung). Fall und Befund nachgezogen. |
| Klasse 3, 2 (Geschwister in `enkelkind_in_beiden`) | berechtigt. Der Satz beweist jetzt auch Geschwister in beiden Kreisen. |
| Klasse 3, 3 (`totgeburt_nicht_ausgenommen`) | berechtigt. Neu `ausgenommen_gdw` (`vonTotenbeschauAusgenommen e = true ↔ e = .fehlgeburtOhneBeschau`); der alte Satz bleibt als Folgerung. |
| Klasse 4, 1 (`nichtAufAnlagenAreal`) | Name im Kopf von `WrLBG/Urne.lean` auf `aufAnlagenAreal` berichtigt. |
| Klasse 4, 2 („Anzeige“ statt „Antrag“) | berichtigt (§ 25a Abs 3: „Einlangen des Antrages“). |
| Klasse 4, 3 (doppelte Verneinung) | umformuliert („bei sonst gleichen Tatsachen bewilligungsfähig“). |
| Klasse 4, 4 (Fall `urne`, Kinder) | berechtigt. Der Fall setzt `kinder := .nichtZugestimmt` (der Sohn ist nicht einverstanden); der Sachverhalt sagt es jetzt; die Zustimmung der Verstorbenen trägt Z 2 allein. |
| Klasse 4, 5 (`privatobduktion_hindernis_schlaegt_offen`) | berechtigt. Jetzt für jede `Privatobduktion` ohne Todesbescheinigung bewiesen; das frühere Beispiel steht als `hindernis_beispiel`. |
