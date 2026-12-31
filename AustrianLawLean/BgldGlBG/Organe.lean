import AustrianLawLean.TirGlBG.Organe

/-!
# Burgenländisches Gleichbehandlungs- und Antidiskriminierungsgesetz: Kommission, Beauftragte, Kontaktpersonen, Frauenförderung

Keine Rechtsauskunft. Siehe README.

Gesetz: Burgenländisches Gleichbehandlungs- und Antidiskriminierungsgesetz (Bgld. GADG), Gesetzesnummer 20001598, in Kraft seit
1. 10. 2026. Quellen (RIS, Landesnormen, CC BY 4.0): § 18 (LBG40029668), § 19 (LBG40029669), § 46 (LBG40029696), § 47 (LBG40029697), § 48
(LBG40029698), § 53 (LBG40029703), § 57 (LBG40029707), § 67 (LBG40029717).

## Geltungsbeginn

Das Gesetz gilt seit 1. 10. 2026 (`geltungsbeginnOrganeBgld`); Aufforderungen, Verfahren und Programme davor beantwortet das Modell mit
`none`. § 67 Abs 1, 3, 7 und 8 geben für Bestellungen drei Monate ab dem Inkrafttreten; die bisherigen Mitglieder und die
bisherige Gleichbehandlungsbeauftragte bleiben bis zur Neubestellung im Amt.

## Lesarten und Annahmen

* **Ende der Fristen** (vier Wochen in § 48 Abs 8, 31. März in § 47, drei Monate in § 67): mit und ohne Verschiebung nach § 33 Abs 2 AVG,
  dazwischen `offen`.
* **Vier Wochen** (§ 48 Abs 8 Satz 1): Die Landesregierung bestellt selbst, wenn die Institution bis zum Ende nicht bestellt hat.
* **Ruhen** (§ 46 Abs 1): Die Gründe sind wortgleich zu § 54 Abs 1 Tir. GlBG (dazu der Ausbildungsdienst); die Rechnung
  `TirGlBG.funktionRuhtTir` wird wiederverwendet.
* **Vorrang** (§ 18 Abs 5 und 6): Wann ein „Verhältnis der Ausgewogenheit“ erreicht ist, sagt § 18 nicht in Zahlen; es ist eine Wertung.
* **Kontaktperson** (§ 57 Abs 1): „kann“ und die Voraussetzungen sind notwendige Bedingungen; die Funktion sagt nur, ob die
  Voraussetzungen der Bestellung nicht entgegenstehen.

## Befunde

* **Wer in der Kommission sitzt, hängt am Fall:** Bei Gemeindesachen sitzt anstelle einer Landesbediensteten eine Bürgermeisterin
  oder ein Bürgermeister, bei Lehrerinnen und Lehrern eine Vertretung der Bildungsdirektion. Die rechtskundige und die in
  Gleichbehandlungsfragen erfahrene Person bleiben immer (`staendige_sitze_bgld`).

## Rechtsprechung

Die Abfrage vom 29. 12. 2026 in den Rechtssätzen (Stichwort ‚Gleichbehandlungsgesetz Burgenland‘, Justiz und
Landesverwaltungsgericht, siehe `BgldGlBG.Entschaedigung`) ergab keine Treffer. Für die Bestimmungen dieses Moduls wurde nicht
eigens gesucht.

## Nicht modelliert

* Die Aufgaben der Kontaktpersonen und der Gleichbehandlungsstelle (§§ 54, 55, 58) und das Verfahren der Kommission.
* Das Anhören der oder des Beauftragten vor dem Frauenförderungsprogramm (§ 19 Abs 1) und die Voraussetzungen der gemeinsamen
  Kontaktperson (§ 57 Abs 1 Satz 2).
* Die Fortdauer der Kontaktfrauen bis zum Ablauf ihrer Periode (§ 67 Abs 1 Satz 1).
* Die Frauenförderung bei Ausbildungsmaßnahmen (§ 20) und die Berichte der Frauenförderung (§ 21).
* Die Fortführung anhängiger Verfahren (§ 67 Abs 2 bis 6).
-/

-- Modultabelle: §§ 18, 19, 46, 47, 48 Abs 2 bis 8, 53, 57, 67 Abs 1, 3, 7, 8 Bgld. GADG | `mitgliederBgld`, `selbstBestellungBgld`, `kontaktpersonHindernisseBgld`, `vorrangFrauenBgld`

namespace AustrianLawLean.BgldGlBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-!
@nicht-modelliert 20001598/p18@LBG40029668/abs4: Aufzählung der Funktionen im Frauenförderbereich Land.
@nicht-modelliert 20001598/p18@LBG40029668/abs7: Verbot diskriminierender Wirkung der Gegengründe; steckt in der Wertung `gruendeUeberwiegen`.
@nicht-modelliert 20001598/p18@LBG40029668/abs1: Hinwirkungsgebot ohne Rechtsfolge im Einzelfall.
@nicht-modelliert 20001598/p19@LBG40029669/abs2: Inhalt des Programms mit dem Ziel von 50%, ohne Frist oder Rechtsfolge.
@nicht-modelliert 20001598/p47@LBG40029697/abs2: Anonymisierung und Veröffentlichung der Berichte.
@nicht-modelliert 20001598/p48@LBG40029698/abs1: Einrichtung beim Amt der Landesregierung.
@nicht-modelliert 20001598/p48@LBG40029698/abs7: Bestellung von Vorsitz und Stellvertretung ohne Frist.
@nicht-modelliert 20001598/p48@LBG40029698/abs9: Ergänzung „im Bedarfsfall“ für den Rest der Funktionsperiode, ohne Frist.
@nicht-modelliert 20001598/p53@LBG40029703/abs1: Einrichtung der Gleichbehandlungsstelle.
@nicht-modelliert 20001598/p53@LBG40029703/abs3: Unabhängigkeit und Weisungsfreiheit.
@nicht-modelliert 20001598/p57@LBG40029707/abs3: Auswahlgrundsatz „nach Möglichkeit“ aus den Personenvertreterinnen und -vertretern.
@nicht-modelliert 20001598/p46@LBG40029696/abs3: Enthebung aus wichtigem Grund; der Grund ist eine Wertung der bestellenden Organe.
@nicht-modelliert 20001598/p67@LBG40029717/abs2: Fortführung anhängiger Verfahren.
@nicht-modelliert 20001598/p67@LBG40029717/abs9: Erstmalige Berichte nach § 15, die in `BgldGlBG.Verfahren` erfasst sind.
@nicht-modelliert 20001598/p67@LBG40029717/abs10: Erstmalige statistische Erhebungen (§ 17 ist nicht modelliert).
@nicht-modelliert 20001598/p67@LBG40029717/abs11: Übergang für Ausschreibungen, die auf nicht modellierte Vorgängergesetze verweisen.
-/

/-- Das Inkrafttreten (§ 68 Abs 1; RIS: 1. 10. 2026). -/
def geltungsbeginnOrganeBgld : Datum := ⟨2026, 10, 1⟩

/-! ## Gleichbehandlungskommission (§ 48) -/

/-- Womit die Kommission befasst ist. -/
inductive Angelegenheit where
  | land
  /-- Aufnahme oder Dienstverhältnis zu Gemeinde oder Gemeindeverband (Abs 3). -/
  | gemeinde
  /-- Bedienstete, die anderen Rechtsträgern zugewiesen sind (§ 2 Abs 1 Z 3; Abs 4). -/
  | zugewiesen
  /-- Lehrerinnen- oder Lehrerbereich (Abs 5). -/
  | lehrer
  deriving DecidableEq, Repr

/-- Die Sitze der Kommission. -/
inductive Sitz where
  /-- Abs 2 Z 1: rechtskundig mit Grundausbildung. -/
  | rechtskundig
  /-- Abs 2 Z 2: mit Erfahrung in Gleichbehandlungsfragen. -/
  | gleichbehandlungErfahren
  | landesbedienstete
  | personalvertretungLand
  | gewerkschaftOeffentlicherDienstLand
  | buergermeister
  | gewerkschaftGemeindebedienstete
  | betriebsrat
  | bildungsdirektion
  | personalvertretungLandeslehrer
  | gewerkschaftOeffentlicherDienstLehrer
  deriving DecidableEq, Repr

/-- Die fünf Sitze nach der Angelegenheit.
@key 20001598/p48@LBG40029698/abs2
@key 20001598/p48@LBG40029698/abs3
@key 20001598/p48@LBG40029698/abs4
@key 20001598/p48@LBG40029698/abs5 -/
def sitzeBgld : Angelegenheit → List Sitz
  | .land => [.rechtskundig, .gleichbehandlungErfahren, .landesbedienstete, .personalvertretungLand, .gewerkschaftOeffentlicherDienstLand]
  | .gemeinde => [.rechtskundig, .gleichbehandlungErfahren, .buergermeister, .gewerkschaftGemeindebedienstete, .gewerkschaftGemeindebedienstete]
  | .zugewiesen => [.rechtskundig, .gleichbehandlungErfahren, .landesbedienstete, .betriebsrat, .betriebsrat]
  | .lehrer => [.rechtskundig, .gleichbehandlungErfahren, .bildungsdirektion, .personalvertretungLandeslehrer, .gewerkschaftOeffentlicherDienstLehrer]

/-- Die Mitglieder der Kommission, wenn sie am `stichtag` befasst wird. `none`: vor dem 1. 10. 2026.
@key 20001598/p48@LBG40029698/abs2 -/
def mitgliederBgld (stichtag : Datum) (a : Angelegenheit) : Option (List Sitz) :=
  if !Datum.le geltungsbeginnOrganeBgld stichtag then none else some (sitzeBgld a)

/-- **Satz:** In jeder Angelegenheit hat die Kommission fünf Mitglieder, darunter die Sitze der Z 1 und Z 2. -/
theorem staendige_sitze_bgld (a : Angelegenheit) :
    (sitzeBgld a).length = 5 ∧ Sitz.rechtskundig ∈ sitzeBgld a ∧ Sitz.gleichbehandlungErfahren ∈ sitzeBgld a := by
  cases a <;> decide

example : (sitzeBgld .gemeinde).length = 5 := (staendige_sitze_bgld .gemeinde).1
example : Sitz.landesbedienstete ∈ sitzeBgld .land ∧ Sitz.landesbedienstete ∉ sitzeBgld .gemeinde := by decide
example : Sitz.personalvertretungLand ∉ sitzeBgld .zugewiesen := by decide
example : mitgliederBgld ⟨2026, 10, 1⟩ .land = some (sitzeBgld .land) := by decide
example : mitgliederBgld ⟨2026, 9, 30⟩ .land = none := by decide

/-- Bestellt die Landesregierung am Tag `heute` die Mitglieder selbst, weil die Institution ihr Bestellungsrecht nicht binnen
vier Wochen nach der Aufforderung ausgeübt hat? `bestelltAm`: `none`, solange nicht bestellt; eine Bestellung nach `heute` zählt
am `heute` noch nicht. `none`: Aufforderung vor dem 1. 10. 2026.
@key 20001598/p48@LBG40029698/abs8 -/
def selbstBestellungBgld (aufforderung heute : Datum) (bestelltAm : Option Datum) : Option Wertung :=
  if !Datum.le geltungsbeginnOrganeBgld aufforderung then none
  else some (Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage aufforderung 28)
    (match bestelltAm with | some d => if Datum.le d heute then d else heute | none => heute)))

/- Aufforderung Montag, 1. 2. 2027: Ende Montag, 1. 3. 2027. -/
example : selbstBestellungBgld ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ none = some .nein := by decide +kernel
example : selbstBestellungBgld ⟨2027, 2, 1⟩ ⟨2027, 3, 2⟩ none = some .ja := by decide +kernel
example : selbstBestellungBgld ⟨2027, 2, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 1⟩) = some .nein := by decide +kernel
/- Aufforderung Sonntag, 7. 2. 2027: Ende Sonntag, 7. 3.; am Montag offen. -/
example : selbstBestellungBgld ⟨2027, 2, 7⟩ ⟨2027, 3, 8⟩ none = some .offen := by decide +kernel
example : selbstBestellungBgld ⟨2026, 9, 30⟩ ⟨2027, 3, 8⟩ none = none := by decide

/-- Ist das Vorschlagsrecht der in Abs 3 genannten Institutionen erloschen, weil es nicht binnen vier Wochen nach der
Aufforderung ausgeübt wurde (Abs 8 Satz 2)? Gerechnet wie `selbstBestellungBgld`.
@key 20001598/p48@LBG40029698/abs8/satz2 -/
def vorschlagsrechtErloschenBgld (aufforderung heute : Datum) (vorschlagAm : Option Datum) : Option Wertung :=
  selbstBestellungBgld aufforderung heute vorschlagAm

example : vorschlagsrechtErloschenBgld ⟨2027, 2, 1⟩ ⟨2027, 3, 2⟩ none = some .ja ∧
    vorschlagsrechtErloschenBgld ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ none = some .nein := by decide +kernel

/-- Funktionsdauer der Kommissionsmitglieder (Abs 6: fünf Jahre; Ende am Jahrestag der Bestellung als Lesart).
@key 20001598/p48@LBG40029698/abs6 -/
def funktionsablaufKommissionBgld (bestellt : Datum) : Datum := Datum.plusJahre bestellt 5

example : funktionsablaufKommissionBgld ⟨2026, 12, 15⟩ = ⟨2031, 12, 15⟩ := by decide
example : funktionsablaufKommissionBgld ⟨2028, 2, 29⟩ = ⟨2033, 2, 28⟩ := by decide

/-! ## Gleichbehandlungsbeauftragte (§ 53) -/

/-- Funktionsperiode der oder des Gleichbehandlungsbeauftragten: sieben Jahre.
@key 20001598/p53@LBG40029703/abs4 -/
def funktionsablaufBeauftragteBgld (bestellt : Datum) : Datum := Datum.plusJahre bestellt 7

/-- Ist die Person am `tag` noch im Amt? Nach Ablauf bleibt sie bis zur Neubestellung (Abs 4 Satz 2). `none`: Bestellung vor dem
1. 10. 2026, `tag` vor der Bestellung, oder Neubestellung und `tag` genau am Jahrestag (der Text sagt nicht, ob der Tag noch
zur Periode gehört). Vorzeitiges Ende (§ 46 Abs 2) ist nicht berücksichtigt.
@key 20001598/p53@LBG40029703/abs4 -/
def beauftragteImAmtBgld (bestellt tag : Datum) (neueBestellt : Bool) : Option Bool :=
  if !Datum.le geltungsbeginnOrganeBgld bestellt || Datum.lt tag bestellt then none
  else if Datum.lt tag (funktionsablaufBeauftragteBgld bestellt) || !neueBestellt then some true
  else if tag = funktionsablaufBeauftragteBgld bestellt then none
  else some false

example : funktionsablaufBeauftragteBgld ⟨2027, 1, 4⟩ = ⟨2034, 1, 4⟩ := by decide
example : beauftragteImAmtBgld ⟨2027, 1, 4⟩ ⟨2034, 1, 3⟩ true = some true := by decide
example : beauftragteImAmtBgld ⟨2027, 1, 4⟩ ⟨2034, 1, 4⟩ true = none := by decide
example : beauftragteImAmtBgld ⟨2027, 1, 4⟩ ⟨2034, 1, 5⟩ true = some false := by decide
example : beauftragteImAmtBgld ⟨2027, 1, 4⟩ ⟨2035, 1, 4⟩ false = some true := by decide
example : beauftragteImAmtBgld ⟨2025, 1, 4⟩ ⟨2027, 1, 4⟩ false = none := by decide

/-- **Satz:** Ohne Neubestellung bleibt die bestellte Person an jedem Tag ab der Bestellung im Amt. -/
theorem bleibt_bis_nachfolge_bgld (bestellt tag : Datum) (hb : Datum.le geltungsbeginnOrganeBgld bestellt = true)
    (ht : Datum.lt tag bestellt = false) : beauftragteImAmtBgld bestellt tag false = some true := by
  simp [beauftragteImAmtBgld, hb, ht]

example : beauftragteImAmtBgld ⟨2027, 1, 4⟩ ⟨2050, 1, 1⟩ false = some true :=
  bleibt_bis_nachfolge_bgld _ _ (by decide) (by decide)

/-- Was der Bestellung nach Abs 2 oder § 43 Abs 3 entgegensteht. -/
inductive BeauftragtenHindernis where
  | nichtLandesbedienstet
  | keineAusschreibung
  | nichtGeeignet
  /-- Eignung, Kenntnisse und Erfahrungen (Abs 2) sind noch nicht beurteilt. -/
  | eignungOffen
  | keineZustimmung
  deriving DecidableEq, Repr

/-- Hindernisse aus den feststehenden Voraussetzungen; die Eignung samt den notwendigen Kenntnissen und
Erfahrungen ist eine Wertung; solange sie offen ist, steht `eignungOffen` in der Liste.
@key 20001598/p53@LBG40029703/abs2 -/
def beauftragteHindernisseBgld (stichtag : Datum) (landesbedienstet ausgeschrieben zustimmung : Bool) (geeignet : Wertung) :
    Option (List BeauftragtenHindernis) :=
  if !Datum.le geltungsbeginnOrganeBgld stichtag then none else some <|
  (if landesbedienstet then [] else [.nichtLandesbedienstet]) ++ (if ausgeschrieben then [] else [.keineAusschreibung]) ++
    (if geeignet = .nein then [.nichtGeeignet] else []) ++ (if geeignet = .offen then [.eignungOffen] else []) ++ (if zustimmung then [] else [.keineZustimmung])

example : beauftragteHindernisseBgld ⟨2027, 1, 4⟩ true true true .ja = some [] ∧
    beauftragteHindernisseBgld ⟨2027, 1, 4⟩ true true true .offen = some [.eignungOffen] := by decide
example : beauftragteHindernisseBgld ⟨2027, 1, 4⟩ false true true .ja = some [.nichtLandesbedienstet] := by decide
example : beauftragteHindernisseBgld ⟨2027, 1, 4⟩ true false false .nein =
    some [.keineAusschreibung, .nichtGeeignet, .keineZustimmung] := by decide
example : beauftragteHindernisseBgld ⟨2026, 9, 30⟩ true true true .ja = none := by decide

/-! ## Kontaktpersonen (§ 57) -/

/-- Was der Bestellung einer Kontaktperson entgegensteht. -/
inductive KontaktHindernis where
  /-- Höchstens fünf Dienstnehmerinnen in der Dienststelle. -/
  | hoechstensFuenfDienstnehmerinnen
  | keineFrauenfoerderungGeboten
  | keineZustimmung
  deriving DecidableEq, Repr

/-- Bei gemeinsamer Bestellung (Abs 1 Satz 2) prüft man die Funktion für jede Dienststelle; ob die Dienststellen zum selben
Rechtsträger gehören und die gemeinsame Bestellung am besten entspricht, und der Vorschlag der Kommission (Abs 2), sind nicht
geprüft.
@key 20001598/p57@LBG40029707/abs1
@key 20001598/p57@LBG40029707/abs2 -/
def kontaktpersonHindernisseBgld (stichtag : Datum) (dienstnehmerinnen : Nat) (frauenfoerderungGeboten zustimmung : Bool) :
    Option (List KontaktHindernis) :=
  if !Datum.le geltungsbeginnOrganeBgld stichtag then none else some <|
  (if 5 < dienstnehmerinnen then [] else [.hoechstensFuenfDienstnehmerinnen]) ++
    (if frauenfoerderungGeboten then [] else [.keineFrauenfoerderungGeboten]) ++ (if zustimmung then [] else [.keineZustimmung])

example : kontaktpersonHindernisseBgld ⟨2027, 1, 4⟩ 6 true true = some [] := by decide
example : kontaktpersonHindernisseBgld ⟨2027, 1, 4⟩ 5 true true = some [.hoechstensFuenfDienstnehmerinnen] := by decide
example : kontaktpersonHindernisseBgld ⟨2027, 1, 4⟩ 6 false false = some [.keineFrauenfoerderungGeboten, .keineZustimmung] := by decide
example : kontaktpersonHindernisseBgld ⟨2026, 9, 30⟩ 6 true true = none := by decide

/-- Die Kontaktpersonen werden auf fünf Jahre bestellt (Abs 2).
@key 20001598/p57@LBG40029707/abs2 -/
def funktionsablaufKontaktpersonBgld (bestellt : Datum) : Datum := Datum.plusJahre bestellt 5

example : funktionsablaufKontaktpersonBgld ⟨2027, 6, 1⟩ = ⟨2032, 6, 1⟩ := by decide

/-! ## Ruhen und Enden (§ 46) -/

/-- Ruht die Funktion während des Grundes (§ 46 Abs 1; Rechnung wie `TirGlBG.funktionRuhtTir`)? Die vorläufige Suspendierung
zählt zu `suspendierung`, der Ausbildungsdienst zu `praesenzOderZivildienst`.
@key 20001598/p46@LBG40029696/abs1 -/
def funktionRuhtBgld (stichtag : Datum) (g : AustrianLawLean.TirGlBG.Ruhensgrund) : Option Bool :=
  if !Datum.le geltungsbeginnOrganeBgld stichtag then none else some (AustrianLawLean.TirGlBG.funktionRuhtTir g)

example : funktionRuhtBgld ⟨2027, 3, 1⟩ (.urlaub ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩) = some false ∧
    funktionRuhtBgld ⟨2027, 3, 1⟩ (.urlaub ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩) = some true := by decide
example : funktionRuhtBgld ⟨2027, 3, 1⟩ .disziplinarverfahren = some true := by decide
example : funktionRuhtBgld ⟨2026, 9, 30⟩ .disziplinarverfahren = none := by decide

/-- Endegründe des § 46 Abs 2 Z 1 bis 7. -/
inductive EndegrundBgld where
  | funktionsdauerAbgelaufen
  | disziplinarstrafeRechtskraeftig
  | voraussetzungenWeggefallen
  | ausDienststandAusgeschieden
  | verzicht
  | ausVertretungsbereichAusgeschieden
  | enthebung
  deriving DecidableEq, Repr

/-- Endet die Funktion? Beim Ablauf der Dauer erst mit der Neubestellung (Abs 4; Lesart: geht Abs 2 Z 1 vor). Z 6 gilt nur für
Kontaktpersonen; für andere `none`.
@key 20001598/p46@LBG40029696/abs2
@key 20001598/p46@LBG40029696/abs4 -/
def funktionEndetBgld (stichtag : Datum) (kontaktperson neueBestellt : Bool) (grund : EndegrundBgld) : Option Bool :=
  if !Datum.le geltungsbeginnOrganeBgld stichtag then none
  else match grund with
    | .funktionsdauerAbgelaufen => some neueBestellt
    | .ausVertretungsbereichAusgeschieden => if kontaktperson then some true else none
    | _ => some true

example : funktionEndetBgld ⟨2027, 3, 1⟩ false false .funktionsdauerAbgelaufen = some false ∧
    funktionEndetBgld ⟨2027, 3, 1⟩ false true .funktionsdauerAbgelaufen = some true := by decide
example : funktionEndetBgld ⟨2027, 3, 1⟩ true false .ausVertretungsbereichAusgeschieden = some true ∧
    funktionEndetBgld ⟨2027, 3, 1⟩ false false .ausVertretungsbereichAusgeschieden = none := by decide
example : funktionEndetBgld ⟨2027, 3, 1⟩ false false .verzicht = some true ∧
    funktionEndetBgld ⟨2026, 9, 30⟩ false false .verzicht = none := by decide

/-! ## Frauenförderung (§§ 18, 19) -/

/-- Vorrang einer gleich geeigneten Bewerberin bei Aufnahme (Abs 5) oder Bestellung (Abs 6). `verzichtbar` ist `false`, wenn
für die Verwendung ein bestimmtes Geschlecht unverzichtbare Voraussetzung ist. Abs 3 nimmt dann nur Abs 1 (das
Hinwirkungsgebot) aus und sagt nichts über Abs 5 und 6; das Ergebnis ist `offen`. `ja`: Die Bewerberin ist vorrangig zu
wählen.
@key 20001598/p18@LBG40029668/abs3
@key 20001598/p18@LBG40029668/abs5
@key 20001598/p18@LBG40029668/abs6 -/
def vorrangFrauenBgld (stichtag : Datum) (verzichtbar : Bool) (gleichGeeignet ausgewogenheitErreicht gruendeUeberwiegen : Wertung) :
    Option Wertung :=
  if !Datum.le geltungsbeginnOrganeBgld stichtag then none else some <|
  if !verzichtbar then .offen
  else Wertung.und gleichGeeignet (Wertung.und (Wertung.nicht ausgewogenheitErreicht) (Wertung.nicht gruendeUeberwiegen))

/-- Ob Frauen noch unterrepräsentiert sind (Abs 2): solange die Ausgewogenheit nicht erreicht ist.
@key 20001598/p18@LBG40029668/abs2 -/
def frauenUnterrepraesentiertBgld (ausgewogenheitErreicht : Wertung) : Wertung := Wertung.nicht ausgewogenheitErreicht

example : vorrangFrauenBgld ⟨2027, 1, 4⟩ true .ja .nein .nein = some .ja := by decide
example : vorrangFrauenBgld ⟨2027, 1, 4⟩ true .ja .ja .nein = some .nein ∧
    vorrangFrauenBgld ⟨2027, 1, 4⟩ true .ja .nein .ja = some .nein ∧
    vorrangFrauenBgld ⟨2027, 1, 4⟩ true .nein .nein .nein = some .nein := by decide
example : vorrangFrauenBgld ⟨2027, 1, 4⟩ true .ja .offen .nein = some .offen := by decide
example : vorrangFrauenBgld ⟨2027, 1, 4⟩ false .ja .nein .nein = some .offen := by decide
example : vorrangFrauenBgld ⟨2026, 9, 30⟩ true .ja .nein .nein = none := by decide
example : frauenUnterrepraesentiertBgld .nein = .ja ∧ frauenUnterrepraesentiertBgld .offen = .offen := by decide

/-- **Satz:** Überwiegen Gründe in der Person des Mitbewerbers, gibt es bei Verwendungen ohne unverzichtbares Geschlecht
keinen Vorrang, wie gut die Bewerberin auch geeignet ist. -/
theorem gruende_heben_vorrang_auf_bgld (t : Datum) (g a : Wertung) (h : Datum.le geltungsbeginnOrganeBgld t = true) :
    vorrangFrauenBgld t true g a .ja = some .nein := by
  unfold vorrangFrauenBgld
  rw [h]
  cases g <;> cases a <;> rfl

example : vorrangFrauenBgld ⟨2027, 1, 4⟩ true .ja .nein .ja = some .nein :=
  gruende_heben_vorrang_auf_bgld _ .ja .nein (by decide)

/-- Die Tage, zu denen das sechsjährige Programm (`zeitraumBeginn` als Tag, von dem an gezählt wird) anzupassen ist: nach zwei und nach vier Jahren (§ 19 Abs 1 Satz 2; Lesart:
gerechnet ab dem Beginn seines Zeitraums). `none`: vor dem 1. 10. 2026 erlassen. Das Ende liegt sechs Jahre nach dem Beginn.
@key 20001598/p19@LBG40029669/abs1 -/
def programmTermineBgld (erlassen zeitraumBeginn : Datum) : Option (List Datum × Datum) :=
  if !Datum.le geltungsbeginnOrganeBgld erlassen then none
  else some ([Datum.plusJahre zeitraumBeginn 2, Datum.plusJahre zeitraumBeginn 4], Datum.plusJahre zeitraumBeginn 6)

example : programmTermineBgld ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = some ([⟨2029, 7, 1⟩, ⟨2031, 7, 1⟩], ⟨2033, 7, 1⟩) := by decide
example : programmTermineBgld ⟨2026, 9, 30⟩ ⟨2027, 1, 1⟩ = none := by decide

/-- Ob Gemeinden und Gemeindeverbände ein Programm erlassen müssen: nur soweit es geboten ist (§ 19 Abs 3); das Land hat es
immer zu erlassen (Abs 1).
@key 20001598/p19@LBG40029669/abs3
@key 20001598/p19@LBG40029669/abs1 -/
def programmPflichtBgld (stichtag : Datum) (gemeinde : Bool) (geboten : Wertung) : Option Wertung :=
  if !Datum.le geltungsbeginnOrganeBgld stichtag then none else some (if gemeinde then geboten else .ja)

example : programmPflichtBgld ⟨2027, 1, 4⟩ false .nein = some .ja ∧ programmPflichtBgld ⟨2027, 1, 4⟩ true .nein = some .nein ∧
    programmPflichtBgld ⟨2027, 1, 4⟩ true .offen = some .offen := by decide
example : programmPflichtBgld ⟨2026, 9, 30⟩ false .ja = none := by decide

/-! ## Berichte der oder des Gleichbehandlungsbeauftragten (§ 47) -/

/-- Bis wann der Tätigkeitsbericht für das Berichtsjahr `jahr` der Landesregierung vorzulegen ist: 31. März des Folgejahres,
erstmals 31. März 2027. `none`: Jahre vor 2026.
@key 20001598/p47@LBG40029697/abs1 -/
def taetigkeitsberichtFristBgld (jahr : Nat) : Option Datum := if jahr < 2026 then none else some ⟨jahr + 1, 3, 31⟩

example : taetigkeitsberichtFristBgld 2026 = some ⟨2027, 3, 31⟩ ∧ taetigkeitsberichtFristBgld 2025 = none := by decide

/-- Ob bis zum 31. März des Jahres `jahr` ein Empfehlungsbericht fällig ist: „mindestens alle vier Jahre“, erstmals 2031
(Lesart: 2031, 2035 und so fort; häufiger darf berichtet werden).
@key 20001598/p47@LBG40029697/abs1 -/
def empfehlungsberichtFaelligBgld (jahr : Nat) : Bool := decide (2031 ≤ jahr) && (jahr - 2031) % 4 == 0

example : empfehlungsberichtFaelligBgld 2031 = true ∧ empfehlungsberichtFaelligBgld 2035 = true := by decide
example : empfehlungsberichtFaelligBgld 2027 = false ∧ empfehlungsberichtFaelligBgld 2030 = false ∧
    empfehlungsberichtFaelligBgld 2032 = false := by decide

/-- Ob der Tätigkeitsbericht für `jahr` am `tag` rechtzeitig vorgelegt wird. `offen` zwischen dem 31. März und dem nach § 33
Abs 2 AVG verschobenen Tag. `none`: Jahre vor 2026.
@key 20001598/p47@LBG40029697/abs1 -/
def taetigkeitsberichtRechtzeitigBgld (jahr : Nat) (tag : Datum) : Option Wertung :=
  (taetigkeitsberichtFristBgld jahr).map (rechtzeitigMitOderOhneVerschiebung · tag)

example : taetigkeitsberichtRechtzeitigBgld 2026 ⟨2027, 3, 31⟩ = some .ja ∧
    taetigkeitsberichtRechtzeitigBgld 2026 ⟨2027, 4, 1⟩ = some .nein := by decide +kernel

/-! ## Übergang (§ 67) -/

/-- Der rechnerische letzte Tag der drei Monate ab dem Inkrafttreten: 1. 1. 2027 (ein Feiertag). -/
def uebergangsfristBgld : Datum := Datum.plusMonate geltungsbeginnOrganeBgld 3

/-- Ist eine Bestellung am `tag` noch innerhalb der drei Monate nach § 67 Abs 1, 3, 7 und 8? Für Kontaktpersonen (Abs 1) gilt
die Frist nur, wenn die Funktionsperiode der Kontaktfrau beim Inkrafttreten schon endete; sonst übt sie ihre Funktion bis zum
Ablauf der Periode aus. Wegen des Feiertags ist zwischen dem
1. 1. und dem verschobenen Ende `offen`.
@key 20001598/p67@LBG40029717/abs1
@key 20001598/p67@LBG40029717/abs3
@key 20001598/p67@LBG40029717/abs7
@key 20001598/p67@LBG40029717/abs8 -/
def bestellungImUebergangBgld (tag : Datum) : Option Wertung :=
  if !Datum.le geltungsbeginnOrganeBgld tag then none
  else some (rechtzeitigMitOderOhneVerschiebung uebergangsfristBgld tag)

example : uebergangsfristBgld = ⟨2027, 1, 1⟩ := by decide
example : bestellungImUebergangBgld ⟨2027, 1, 1⟩ = some .ja := by decide +kernel
example : bestellungImUebergangBgld ⟨2027, 1, 4⟩ = some .offen := by decide +kernel
example : bestellungImUebergangBgld ⟨2027, 1, 5⟩ = some .nein := by decide +kernel
example : bestellungImUebergangBgld ⟨2026, 9, 30⟩ = none := by decide

/-- Die vor dem 1. 10. 2026 bestellten Organe, für die § 67 das Schicksal regelt. -/
inductive AltesOrgan where
  | kommissionsmitglied
  | beauftragteLand
  | beauftragteKrages
  | antidiskriminierungskommission
  | antidiskriminierungsbeauftragte
  deriving DecidableEq, Repr

/-- Ist das alte Organ am `tag` noch im Amt? Die Mitglieder der Gleichbehandlungskommission (Abs 3 Satz 2) und die
Gleichbehandlungsbeauftragte des Landes (Abs 7 Satz 2) bleiben bis zur Neubestellung; die Funktion der
Antidiskriminierungskommission (Abs 4), der Antidiskriminierungsbeauftragten (Abs 5) und der Beauftragten für die KRAGES
(Abs 6) endet mit dem Inkrafttreten. `none`: vor dem 1. 10. 2026.
@key 20001598/p67@LBG40029717/abs3
@key 20001598/p67@LBG40029717/abs4
@key 20001598/p67@LBG40029717/abs5
@key 20001598/p67@LBG40029717/abs6
@key 20001598/p67@LBG40029717/abs7 -/
def altesOrganImAmtBgld (o : AltesOrgan) (neuBestellt : Bool) (tag : Datum) : Option Bool :=
  if !Datum.le geltungsbeginnOrganeBgld tag then none
  else some (match o with
    | .kommissionsmitglied => !neuBestellt
    | .beauftragteLand => !neuBestellt
    | _ => false)

example : altesOrganImAmtBgld .beauftragteLand false ⟨2027, 6, 1⟩ = some true ∧
    altesOrganImAmtBgld .beauftragteLand true ⟨2027, 6, 1⟩ = some false := by decide
example : altesOrganImAmtBgld .beauftragteKrages false ⟨2026, 10, 1⟩ = some false ∧
    altesOrganImAmtBgld .antidiskriminierungsbeauftragte false ⟨2026, 10, 1⟩ = some false ∧
    altesOrganImAmtBgld .antidiskriminierungskommission false ⟨2026, 10, 1⟩ = some false := by decide
example : altesOrganImAmtBgld .kommissionsmitglied false ⟨2026, 9, 30⟩ = none := by decide

end AustrianLawLean.BgldGlBG
