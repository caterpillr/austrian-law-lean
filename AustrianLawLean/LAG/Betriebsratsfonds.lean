import AustrianLawLean.ArbVG.Betriebsratsfonds73
import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Betriebsratsumlage, Betriebsratsfonds, Rechnungsprüfung (§§ 318 bis 320 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 318 (`NOR40232937`), § 319 (`NOR40232938`), § 320 (`NOR40232939`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Älteres Recht ist nicht modelliert.

Zitate:
* **§ 318 Abs 1 Satz 2:** „Sie darf höchstens ein halbes Prozent des Bruttoarbeitsentgelts betragen.“
* **§ 319 Abs 5 Satz 2:** „Nach Ablauf von sechs Monaten ist der Betriebsratsfonds aufzulösen.“
* **§ 319 Abs 7 Satz 3:** „Spätere Beschlüsse sind gültig, wenn sie mindestens ein Jahr vor der dauernden Betriebseinstellung gefasst wurden.“

## Rechtsprechung

Die Rechtspersönlichkeit ab zweckgewidmetem Vermögen (RS0132743) und Wohlfahrt zugunsten ehemaliger Arbeitnehmer (RS0114761) ergingen zum gleichlautenden ArbVG und sind über `ArbVG.Betriebsratsfonds73` übernommen. Rechtssätze zu „LAG §N“ (RIS Justiz, abgerufen am 2027-01-01): keine Treffer für §§ 318 bis 320; VwGH und VfGH nicht abgefragt.

Zum Vorläufer: 2 Ob 567/55 (5. Oktober 1955, Landarbeitsgesetz): Der Betriebsrat ist parteifähig und hat gegen den Fonds Anspruch auf Ersatz des Geschäftsführungsaufwands, etwa von Prozesskosten; der Anspruch ist pfändbar. Im Modell nicht gerechnet.

## Spannungen

* **Art:** Wortlaut. **Wortlaut:** § 319 Abs 5 regelt das Fehlen des Organs nur ohne Beschluss nach Abs 4; die Folge des Ablaufs der beschlossenen Höchstdauer steht nicht im Gesetz. **Modell:** Mit Beschluss `offen`.
* **Art:** Wortlaut. **Wortlaut:** § 319 Abs 7 Satz 2 verlangt die Regelung „bei Errichtung“, Satz 3 lässt spätere Beschlüsse mit einem Jahr Abstand zu, ohne den kürzeren Abstand zu verneinen. **Modell:** Kürzer als ein Jahr `offen`.

## Vergleich mit dem ArbVG

Gleich (Wortlaut, übernommen): Höchstsatz, Beschluss und Einbehalt der Umlage (§ 73 ArbVG), Entstehung, Vertretung und Notfallregelung (§ 74 Abs 1 bis 4), Zusammenlegung, Trennung, Teilung (Abs 8 und 9, 11), Durchführung durch die Interessenvertretung (Abs 13), Prüferzahl, Wahl und Prüfung (§ 75).
Abweichend: Umlage nicht für eine Konzernvertretung; ohne Organ verwaltet der älteste Prüfer oder die Interessenvertretung höchstens sechs Monate, dann ist aufzulösen (ArbVG: Auflösung erst ohne Betriebsrat binnen eines Jahres, mit Zuständigkeit der Versammlung); spätere Beschlüsse ohne die Alternative der Berücksichtigung Ausgeschiedener; keine Verschmelzung beim Zusammenschluss von Betrieben und kein gemeinsamer Fonds bei getrennten Betriebsräten (§ 74 Abs 8 Satz 2 und Abs 10 ArbVG); Verständigung und Überwachung ohne vorläufige Verwaltung; Überschuss geht auf die Interessenvertretung über.

## Nicht modelliert

* `@nicht-modelliert 20011524/p320/abs1/satz4: Zeitpunkt der ersten Wahl ohne Rechtsfolge`
* `@nicht-modelliert 20011524/p320/abs2/satz2: Wiederwahl ist ohne Bedingung zulässig`
* `@nicht-modelliert 20011524/p319/abs2/satz1: Zuständigkeit des Betriebsrats`
* `@nicht-modelliert 20011524/p319/abs6: Zuständigkeit für die Revision`
* `@nicht-modelliert 20011524/p319/abs7/satz2: Zeitpunkt der Regelung, ohne Rechtsfolge bei Versäumnis`
* `@nicht-modelliert 20011524/p320/abs1/satz3: Verweis auf § 300 Z 4, gerechnet in `Betriebsratswahl.lag_ersterWahlgang``
* `@nicht-modelliert 20011524/p320/abs4/satz3: Verweis auf § 297 Abs 4, gerechnet in `Betriebsratswahl.lag_wahlvorschlagGueltig``
* `@nicht-modelliert 20011524/p320/abs4/satz4: Erlaubnis eines gemeinsamen Stimmzettels ohne Bedingung`
* `@nicht-modelliert 20011524/p320/abs4/satz5: Verweis auf § 300 Z 4`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 318 bis 320 LAG (Umlage bis 0,5 %, Fonds, Rechnungsprüfung) | `lag_fonds_sechs_monate`, `lag_spaeterer_beschluss`

namespace AustrianLawLean.LAG.Betriebsratsfonds

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ArbVG
open AustrianLawLean.ArbVG.Betriebsratsfonds73 (Zweck Interim FondsAnlass Fondsform Mangel Meldung Vorgang)

/-- § 318 Abs 1 Satz 1 und § 319 Abs 3: Darf zu diesem Zweck gewidmet oder verwendet werden? Nur die genannten Zwecke; eine Konzernvertretung gibt es nicht.
    @key 20011524/p318/abs1/satz1
    @key 20011524/p319/abs3 -/
def lag_zweckZulaessig (z : Zweck) : Bool := Betriebsratsfonds73.arbvgZweckZulaessig z && decide (z ≠ .konzernvertretung)

/-- § 318 Abs 1 Satz 2: Höchstens ein halbes Prozent vom Brutto (Beträge in Cent).
    @key 20011524/p318/abs1/satz2 -/
def lag_umlageZulaessig (umlageCent bruttoCent : Nat) : Bool := Betriebsratsfonds73.arbvgUmlageZulaessig umlageCent bruttoCent

/-- § 318 Abs 2: Kann die Versammlung beschließen? Antrag des Betriebsrats und mindestens die Hälfte anwesend.
    @key 20011524/p318/abs2 -/
def lag_umlageBeschlussMoeglich (antragDesBetriebsrats : Bool) (anwesend stimmberechtigt : Nat) : Bool :=
  Betriebsratsfonds73.arbvgUmlageBeschlussMoeglich antragDesBetriebsrats anwesend stimmberechtigt

/-- § 318 Abs 3: Einbehaltener Betrag bei `ausgezahlteMale` Auszahlungen.
    @key 20011524/p318/abs3 -/
def lag_einbehalt (umlageCent ausgezahlteMale : Nat) : Nat := Betriebsratsfonds73.arbvgEinbehalt umlageCent ausgezahlteMale

/-- § 319 Abs 1: Ist der Fonds entstanden?
    @key 20011524/p319/abs1 -/
def lag_fondsEntstanden (zweckgewidmetesVermoegenCent : Nat) : Bool := Betriebsratsfonds73.arbvgFondsEntstanden zweckgewidmetesVermoegenCent

/-- § 319 Abs 2: Wer vertritt den Fonds?
    @key 20011524/p319/abs2/satz2 -/
def lag_fondsVertreter (vorsitzVerhindert : Bool) : String := Betriebsratsfonds73.arbvgFondsVertreter vorsitzVerhindert

/-- § 319 Abs 4: Ist die Regelung für den Fehlfall vollständig?
    @key 20011524/p319/abs4/satz1
    @key 20011524/p319/abs4/satz2 -/
def lag_notfallregelungVollstaendig (taetigkeit hoechstdauer organ : Bool) : Bool :=
  Betriebsratsfonds73.arbvgNotfallregelungVollstaendig taetigkeit hoechstdauer organ

/-- § 319 Abs 5 Satz 1: Wer vertritt ohne ordentliches Organ? Ohne Beschluss nach Abs 4 nur in den ersten sechs Monaten, danach ist aufzulösen (`lag_aufzuloesen`).
    @key 20011524/p319/abs5/satz1 -/
def lag_interim (beschlussNachAbs4 rechnungsprueferBestellt : Bool) : Interim :=
  if beschlussNachAbs4 then .beschlossenesOrgan
  else if rechnungsprueferBestellt then .aeltesterRechnungspruefer else .interessenvertretung

/-- § 319 Abs 5 und Abs 7 Satz 1: Ist aufzulösen? Bei dauernder Einstellung; ohne Beschluss nach Abs 4, wenn binnen sechs Monaten kein ordentliches Organ da ist.
    Die sechs Monate sind eine Höchstdauer, kein Termin für eine Handlung; ein freier letzter Tag verlängert sie nicht. Andere Fälle entscheidet die Funktion nicht (`offen`).
    @key 20011524/p319/abs5/satz2
    @key 20011524/p319/abs7/satz1 -/
def lag_aufzuloesen (dauerndEingestellt beschlussNachAbs4 : Bool) (beginnFehlen organWiederDa : Option Datum) (heute : Datum) : Wertung :=
  if dauerndEingestellt then .ja
  else if beschlussNachAbs4 then .offen
  else match beginnFehlen with
    | none => .offen
    | some b =>
      let tag := organWiederDa.getD heute
      if Datum.lt tag b then .offen
      else if Datum.le tag (b.plusMonate 6) then (if organWiederDa.isSome then .offen else .nein)
      else .ja

/-- § 319 Abs 7 Satz 3: Ist ein späterer Beschluss gültig? Mit mindestens einem Jahr Abstand zur Einstellung ja, sonst `offen`.
    @key 20011524/p319/abs7/satz3 -/
def lag_spaetererBeschlussGueltig (gefasst einstellung : Datum) : Wertung :=
  if Datum.le (gefasst.plusJahre 1) einstellung then .ja else .offen

/-- § 319 Abs 8 Satz 1 und 2: Ein Fonds oder getrennte Fonds? Zum Zusammenschluss von Betrieben sagt das LAG nichts (`none`).
    @key 20011524/p319/abs8/satz1
    @key 20011524/p319/abs8/satz2 -/
def lag_fondsNachWahl (a : FondsAnlass) : Option Fondsform :=
  match a with
  | .zusammenschlussVonBetrieben => none
  | _ => some (Betriebsratsfonds73.arbvgFondsNachWahl a)

/-- § 319 Abs 8 Satz 3 und Abs 10 Satz 1: Aufteilung im Verhältnis der Beschäftigtenzahlen.
    @key 20011524/p319/abs8/satz3
    @key 20011524/p319/abs10/satz1 -/
def lag_teilung (vermoegenCent : Nat) (teile : List Nat) : Option (List Nat) := Betriebsratsfonds73.arbvgTeilung vermoegenCent teile

/-- § 319 Abs 9: Gemeinsamer Betriebsrat: Ist die Verwendung der Fonds geregelt?
    @key 20011524/p319/abs9 -/
def lag_bestehendeFonds (gemeinsamerBetriebsrat beschlossen : Bool) : Option Mangel :=
  Betriebsratsfonds73.arbvgBestehendeFonds gemeinsamerBetriebsrat beschlossen

/-- § 319 Abs 10 Satz 2: Ist der Anteil verfallen, weil nicht binnen sechs Monaten nach den Fristen des § 306 konstituiert wurde?
    @key 20011524/p319/abs10/satz2 -/
def lag_anteilErloschen (endeDerFrist306 : Datum) (konstituiert : Option Datum) (heute : Datum) : Wertung :=
  (Elternkarenz.bisZum (endeDerFrist306.plusMonate 6) (konstituiert.getD heute)).nicht

/-- § 319 Abs 11 Satz 1: Ist die Interessenvertretung zu verständigen? Von Beschlüssen nach Abs 7 und 9 und Maßnahmen nach Abs 8.
    @key 20011524/p319/abs11/satz1 -/
def lag_zuVerstaendigen (m : Meldung) : Wertung :=
  match m with
  | .beschlussAbs7 | .beschlussAbs9 | .massnahmeAbs8 => .ja
  | _ => .offen

/-- § 319 Abs 11 Satz 2: Überwacht sie? Auflösung, Zusammenlegung und Trennung.
    @key 20011524/p319/abs11/satz2 -/
def lag_ueberwacht (v : Vorgang) : Wertung :=
  match v with
  | .aufloesung | .zusammenlegung | .trennung => .ja
  | _ => .offen

/-- § 319 Abs 12: Führt die Interessenvertretung selbst durch?
    @key 20011524/p319/abs12/satz1
    @key 20011524/p319/abs12/z1-3 -/
def lag_interessenvertretungFuehrtDurch (m : Mangel) : Bool := Betriebsratsfonds73.arbvgInteressenvertretungFuehrtDurch m

/-- § 319 Abs 13: Darf der Überschuss für diesen Zweck verwendet werden?
    @key 20011524/p319/abs13 -/
def lag_ueberschussZweck (z : Zweck) : Bool := Betriebsratsfonds73.arbvgUeberschussZweck z

/-- § 320 Abs 1 Satz 1: Eine Prüferin, ab mehr als 20 Arbeitnehmern zwei.
    @key 20011524/p320/abs1/satz1 -/
def lag_prueferZahl (arbeitnehmer : Nat) : Nat := Betriebsratsfonds73.arbvgPrueferZahl arbeitnehmer

/-- § 320 Abs 1 Satz 2: Wählbar, wer nicht im Betriebsrat ist.
    @key 20011524/p320/abs1/satz2 -/
def lag_prueferWaehlbar (betriebsratsmitglied : Bool) : Bool := Betriebsratsfonds73.arbvgPrueferWaehlbar betriebsratsmitglied

/-- § 320 Abs 3 und 4: Gemeinsame Wahl mit dem Betriebsrat nur bei mehr als zwei Mandaten und Beschluss.
    @key 20011524/p320/abs3
    @key 20011524/p320/abs4/satz1
    @key 20011524/p320/abs4/satz2 -/
def lag_gemeinsameWahl (mandate : Nat) (beschluss : Bool) : Bool := Betriebsratsfonds73.arbvgGemeinsameWahl mandate beschluss

/-- § 320 Abs 2: Bis wann läuft die Tätigkeitsperiode? Fünf Jahre, früher bei einer gemeinsamen Wahl.
    @key 20011524/p320/abs2/satz1 -/
def lag_prueferPeriodeBis (gewaehlt : Datum) (gemeinsameWahl : Option Datum) : Datum :=
  let fuenf := gewaehlt.plusJahre 5
  match gemeinsameWahl with
  | some w => if Datum.lt w fuenf then w else fuenf
  | none => fuenf

/-! ## Sätze -/

/-- Höchstens ein halbes Prozent; nur die genannten Zwecke. -/
theorem lag_umlage_und_zwecke :
    lag_umlageZulaessig 1000 200000 = true ∧ lag_umlageZulaessig 1001 200000 = false ∧ lag_zweckZulaessig .geschaeftsfuehrung = true ∧
    lag_zweckZulaessig .konzernvertretung = false ∧ Betriebsratsfonds73.arbvgZweckZulaessig .konzernvertretung = true ∧
    lag_zweckZulaessig .sonstiges = false ∧ lag_umlageBeschlussMoeglich true 5 10 = true ∧ lag_umlageBeschlussMoeglich true 4 10 = false ∧
    lag_umlageBeschlussMoeglich false 9 10 = false ∧ lag_einbehalt 700 14 = 9800 ∧ lag_fondsEntstanden 0 = false ∧
    lag_fondsEntstanden 1 = true ∧ lag_fondsVertreter true = "Stellvertretung" ∧ lag_notfallregelungVollstaendig true true false = false ∧
    lag_notfallregelungVollstaendig true true true = true := by decide

/-- Ohne Beschluss höchstens sechs Monate ohne Organ, dann auflösen. -/
theorem lag_fonds_sechs_monate :
    lag_aufzuloesen false false (some ⟨2027, 3, 1⟩) none ⟨2027, 9, 1⟩ = .nein ∧
    lag_aufzuloesen false false (some ⟨2027, 3, 1⟩) none ⟨2027, 9, 2⟩ = .ja ∧
    lag_aufzuloesen false false (some ⟨2027, 3, 1⟩) (some ⟨2027, 6, 1⟩) ⟨2028, 1, 1⟩ = .offen ∧
    lag_aufzuloesen false false (some ⟨2027, 3, 1⟩) (some ⟨2027, 9, 2⟩) ⟨2028, 1, 1⟩ = .ja ∧
    lag_aufzuloesen false false (some ⟨2027, 3, 1⟩) none ⟨2027, 2, 28⟩ = .offen ∧
    lag_aufzuloesen false true (some ⟨2027, 3, 1⟩) none ⟨2028, 1, 1⟩ = .offen ∧
    lag_aufzuloesen true true none none ⟨2027, 3, 1⟩ = .ja ∧ lag_aufzuloesen false false none none ⟨2027, 3, 1⟩ = .offen ∧
    lag_interim true true = .beschlossenesOrgan ∧ lag_interim false true = .aeltesterRechnungspruefer ∧
    lag_interim false false = .interessenvertretung := by decide +kernel

/-- Abweichung: Nur der Jahresabstand macht einen späteren Beschluss sicher gültig. -/
theorem lag_spaeterer_beschluss :
    lag_spaetererBeschlussGueltig ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧ lag_spaetererBeschlussGueltig ⟨2027, 3, 2⟩ ⟨2028, 3, 1⟩ = .offen ∧
    Betriebsratsfonds73.arbvgSpaetererBeschlussGueltig false .ja = .ja := by decide +kernel

/-- Teilung, Verständigung, Anteile und Rechnungsprüfung. -/
theorem lag_teilung_und_pruefung :
    lag_fondsNachWahl .getrenntStattGemeinsam = some .getrennt ∧ lag_fondsNachWahl .gemeinsamStattGetrennt = some .einheitlich ∧
    lag_fondsNachWahl .zusammenschlussVonBetrieben = none ∧ lag_teilung 100 [1, 3] = some [25, 75] ∧ lag_teilung 100 [] = none ∧
    lag_bestehendeFonds true false = some .keinBeschluss ∧ lag_bestehendeFonds false true = none ∧
    lag_anteilErloschen ⟨2027, 3, 1⟩ (some ⟨2027, 9, 1⟩) ⟨2028, 1, 1⟩ = .nein ∧
    lag_anteilErloschen ⟨2027, 3, 1⟩ (some ⟨2027, 9, 2⟩) ⟨2028, 1, 1⟩ = .ja ∧
    lag_anteilErloschen ⟨2027, 3, 1⟩ none ⟨2027, 9, 2⟩ = .ja ∧ lag_zuVerstaendigen .massnahmeAbs8 = .ja ∧
    lag_zuVerstaendigen .massnahmeAbs11 = .offen ∧ lag_ueberwacht .trennung = .ja ∧ lag_ueberwacht .vermoegensteilung = .offen ∧
    lag_interessenvertretungFuehrtDurch .keinBeschluss = true ∧ lag_interessenvertretungFuehrtDurch .keiner = false ∧
    lag_ueberschussZweck .wohlfahrtsmassnahme = true ∧ lag_ueberschussZweck .geschaeftsfuehrung = false ∧
    lag_prueferZahl 20 = 1 ∧ lag_prueferZahl 21 = 2 ∧ lag_prueferWaehlbar true = false ∧ lag_gemeinsameWahl 3 true = true ∧
    lag_gemeinsameWahl 2 true = false ∧ lag_prueferPeriodeBis ⟨2027, 3, 1⟩ none = ⟨2032, 3, 1⟩ ∧
    lag_prueferPeriodeBis ⟨2027, 3, 1⟩ (some ⟨2031, 1, 1⟩) = ⟨2031, 1, 1⟩ ∧
    lag_prueferPeriodeBis ⟨2027, 3, 1⟩ (some ⟨2033, 1, 1⟩) = ⟨2032, 3, 1⟩ := by decide +kernel

/-- Beginn des Fehlens; ein Ende am Karfreitag verlängert die Höchstdauer nicht. -/
theorem lag_grenzen_aufloesung :
    lag_aufzuloesen false false (some ⟨2027, 6, 1⟩) none ⟨2027, 6, 1⟩ = .nein ∧
    lag_aufzuloesen false false (some ⟨2027, 10, 14⟩) none ⟨2028, 4, 14⟩ = .nein ∧
    lag_aufzuloesen false false (some ⟨2027, 10, 14⟩) none ⟨2028, 4, 15⟩ = .ja := by decide +kernel

end AustrianLawLean.LAG.Betriebsratsfonds
