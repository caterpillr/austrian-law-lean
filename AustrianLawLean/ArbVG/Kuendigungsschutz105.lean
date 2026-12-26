import AustrianLawLean.ArbVG.Kuendigungsverfahren

/-!
# Kündigungs- und Entlassungsschutz: ergänzende Regeln (§§ 105, 106 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 105 (`NOR40245727`),
§ 106 (`NOR12097081`), § 107 (`NOR40123098`); dazu §§ 32, 33 AVG.

Ergänzt `ArbVG.Kuendigungsanfechtung` (Motiv, Sozialwidrigkeit) und `ArbVG.Kuendigungsverfahren` (Verständigung, Fristen) um Beratung, Rechtfertigung
bei Nachtschwerarbeit und höherem Alter, Klagsrücknahme, unzuständiges Gericht und die Anfechtung der Entlassung.

Zitate:
* **§ 105 Abs 3b Satz 1 ArbVG** (Auszug): „[…] dürfen zur Rechtfertigung der Kündigung des älteren Arbeitnehmers nur dann herangezogen werden, wenn durch die Weiterbeschäftigung betriebliche Interessen erheblich nachteilig berührt werden.“
* **§ 105 Abs 3b Satz 3 ArbVG:** „Dies gilt nicht für Arbeitnehmer, die zum Zeitpunkt ihrer Einstellung das 50. Lebensjahr vollendet haben.“
* **§ 105 Abs 4a ArbVG:** „Bringt der Arbeitnehmer die Anfechtungsklage innerhalb offener Frist bei einem örtlich unzuständigen Gericht ein, so gilt die Klage damit als rechtzeitig eingebracht.“
* **§ 106 Abs 2 Satz 1 ArbVG:** „Die Entlassung kann beim Gericht angefochten werden, wenn ein Anfechtungsgrund im Sinne des § 105 Abs. 3 vorliegt und der betreffende Arbeitnehmer keinen Entlassungsgrund gesetzt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung (RIS-Justiz, Stand 26. Dezember 2026)

Suche »ArbVG §105 Abs3b« (Gericht Justiz, Normsuche): 1 Treffer, RS0132898 (ECLI:AT:OGH0002:2019:RS0132898; 9ObA86/19s, 9ObA96/23t,
8ObA46/24h). Der Rechtssatz ergeht zur Fassung BGBl I 2010/101 (mit einer Beschränkung auf die ersten zwei Beschäftigungsjahre, die der
geltende Satz 3 nicht mehr enthält): Bei nach dem 50. Lebensjahr Eingestellten seien die Wiedereingliederungsschwierigkeiten nicht in
»besonderem« Ausmaß zu berücksichtigen, »womit aber eine „normale“ Berücksichtigung wie auch sonst verbleibt«.
Suche »ArbVG §105 Abs3a« und »ArbVG §105 Abs4a«: je 0 Treffer.

## Befunde

* **Alter (`alter_beispiele`):** Bei älteren, langjährig Beschäftigten tragen Umstände in der Person, die vom Alter kommen, nur, wenn die Interessen
  erheblich nachteilig berührt sind.
* **Entlassung (`entlassung_beispiele`):** Zustimmung des Betriebsrats schließt nur die Sozialwidrigkeit aus, nicht den Motivgrund.
* **Unzuständiges Gericht (`gericht_beispiele`):** Nur die örtliche Unzuständigkeit rettet die Frist kraft Gesetzes.

**Annahmen:** Die Zustimmung des Betriebsrats nach § 106 Abs 2 Satz 2 wirkt nur gegen den Grund nach § 105 Abs 3 Z 2 (Wortlaut). Die 14 Tage des § 105
Abs 4 Satz 5 werden nach §§ 32, 33 AVG (§ 169 ArbVG) gerechnet. Für eine sachlich unzuständige Stelle sagt Abs 4a nichts (`offen`).

## Spannungen

### Reichweite von „Dies gilt nicht“ in § 105 Abs 3b
**Art:** unklarer Wortlaut

Satz 3 sagt „Dies gilt nicht“ für Arbeitnehmer, die bei der Einstellung 50 waren. Ob das nur die besondere Berücksichtigung des Satzes 2 oder auch die
Schranke des Satzes 1 meint, lässt der Wortlaut offen. `Kuendigungsschutz105.personBeiAlter` antwortet dann nur, wenn beide Lesarten dasselbe ergeben.

## Nicht modelliert

* Die Abwägungen selbst (wesentliche Interessen, betriebliche Erfordernisse, erheblicher Schaden, größere soziale Härte): Wertungen als Eingaben.
* Das Verfahren vor Gericht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 105, 106 ArbVG | `alter_beispiele`, `entlassung_beispiele`, `gericht_beispiele`, `ruecknahme_beispiele`

namespace AustrianLawLean.ArbVG.Kuendigungsschutz105

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG
open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Kuendigungsverfahren (AnfechtungsFrist Rechtzeitigkeit rechtzeitigAm dritterArbeitstag montagBisFreitag)

/-- **§ 105 Abs 2 Satz 1:** Ist über die Kündigung zu beraten? Auf Verlangen und innerhalb der Frist zur Stellungnahme.
@key p105/abs2/satz1 -/
def beratungGeschuldet (verlangt innerhalbDerStellungnahmefrist : Bool) : Wertung := ofBool (verlangt && innerhalbDerStellungnahmefrist)

/-- **§ 105 Abs 3a:** Dürfen Umstände in der Person zur Rechtfertigung herangezogen werden, soweit sie an sich tragen? Nicht, wenn sie ihre Ursache in
langjähriger Nachtschwerarbeit haben und eine Weiterbeschäftigung ohne erheblichen Schaden möglich ist.
@key p105/abs3a -/
def personBeiNachtschwerarbeit (personRechtfertigt ursacheNachtschwerarbeit ohneErheblichenSchadenWeiterbeschaeftigbar : Wertung) : Wertung :=
  und personRechtfertigt (nicht (und ursacheNachtschwerarbeit ohneErheblichenSchadenWeiterbeschaeftigbar))

/-- **§ 105 Abs 3b Satz 1 (mit Satz 3):** Rechtfertigen die Umstände in der Person, wenn sie auch vom höheren Alter kommen? Bei älteren, langjährig
Beschäftigten nur, wenn betriebliche Interessen erheblich nachteilig berührt werden. Für bei der Einstellung 50-Jährige ist die Reichweite von Satz 3
unklar: dann steht das Ergebnis nur fest, wenn beide Lesarten übereinstimmen.
@key p105/abs3b/satz1 -/
def personBeiAlter (personRechtfertigt aelter langjaehrig ursacheHoehesAlter erheblichNachteilig : Wertung) (beiEinstellung50 : Bool) : Wertung :=
  let mitSchranke := und personRechtfertigt (oder (nicht (und aelter (und langjaehrig ursacheHoehesAlter))) erheblichNachteilig)
  if beiEinstellung50 && decide (mitSchranke ≠ personRechtfertigt) then offen else mitSchranke

/-- Gewicht der Beschäftigungsdauer und der Wiedereingliederungsschwierigkeiten (§ 105 Abs 3b Satz 2 und 3). -/
inductive Beruecksichtigung where
  /-- Besonders zu berücksichtigen. -/
  | besonders
  /-- Wie bei jüngeren Arbeitnehmern (RS0132898). -/
  | gewoehnlich
  /-- Nicht älter: die Regel des Abs 3b greift nicht. -/
  | nichtAelter
  | offen
  deriving DecidableEq, Repr

/-- **§ 105 Abs 3b Satz 2 und 3:** Wie werden lange Beschäftigung und Wiedereingliederungsschwierigkeiten gewichtet?
@key p105/abs3b/satz2
@key p105/abs3b/satz3 -/
def beruecksichtigungAlter (aelter : Wertung) (beiEinstellung50 : Bool) : Beruecksichtigung :=
  if beiEinstellung50 then .gewoehnlich
  else match aelter with
    | ja => .besonders
    | nein => .nichtAelter
    | offen => .offen

/-- **§ 105 Abs 4 Satz 1:** Steht die Verständigung des Betriebsrats vom Ausspruch der Kündigung noch aus?
@key p105/abs4/satz1 -/
def verstaendigungVomAusspruchOffen (ausgesprochen verstaendigt : Bool) : Bool := ausgesprochen && !verstaendigt

/-- **§ 105 Abs 4 Satz 5:** Wirkt die Rücknahme der Klage des Betriebsrats am Tag `heute`? Mit Zustimmung sofort; sonst erst, wenn der verständigte
Arbeitnehmer nicht binnen 14 Tagen ab Verständigung eintritt.
@key p105/abs4/satz5 -/
def klagsruecknahmeWirkt (k : AVG.Fristen.Kalender) (zugestimmt : Bool) (verstaendigt : Datum) (eingetreten : Option Datum) (heute : Datum) : Bool :=
  let bis := Datum.ofTag (AVG.Fristen.fristEndeTage k verstaendigt.toTag 14)
  zugestimmt || (bis.lt heute && (match eingetreten with
    | none => true
    | some d => bis.lt d))

/-- Zuständigkeit des angerufenen Gerichts. -/
inductive Gericht where
  | zustaendig
  | oertlichUnzustaendig
  | andersUnzustaendig
  deriving DecidableEq, Repr

/-- **§ 105 Abs 4a, § 107 Satz 2:** Ist die bei diesem Gericht eingebrachte Klage rechtzeitig? Beim örtlich unzuständigen wie beim zuständigen; bei anderer
Unzuständigkeit sagt das Gesetz nichts, nur eine verspätete Klage bleibt verspätet.
@key p105/abs4a
@key p107/t1/satz2 -/
def rechtzeitigBeiGericht (f : AnfechtungsFrist) (g : Gericht) (tag : Datum) : Rechtzeitigkeit :=
  match g with
  | .zustaendig => rechtzeitigAm f tag
  | .oertlichUnzustaendig => rechtzeitigAm f tag
  | .andersUnzustaendig => match rechtzeitigAm f tag with
    | .innerhalbDerFrist => .offen
    | r => r

/-- **§ 106 Abs 1:** Ist die Entlassung am Tag `heute` noch ordnungsgemäß zu behandeln, also verständigt und (auf Verlangen) innerhalb von drei
Arbeitstagen beraten? `true` heißt: eine Pflicht ist offen oder versäumt.
@key p106/abs1 -/
def entlassungPflichtOffen (istArbeitstag : Datum → Bool) (verstaendigt : Option Datum) (beratungVerlangt : Bool) (beraten : Option Datum) : Bool :=
  match verstaendigt with
  | none => true
  | some v => beratungVerlangt && (match beraten with
    | none => true
    | some b => (dritterArbeitstag istArbeitstag v).lt b)

/-- **§ 106 Abs 2 Satz 1 und 2:** Ist die Entlassung anfechtbar? Ein Grund nach § 105 Abs 3 (Motiv oder Sozialwidrigkeit, letztere ohne Zustimmung des
Betriebsrats) und kein gesetzter Entlassungsgrund.
@key p106/abs2/satz1
@key p106/abs2/satz2 -/
def entlassungAnfechtbar (motivGrund sozialwidrig : Wertung) (betriebsratZugestimmt : Bool) (entlassungsgrundGesetzt : Wertung) : Wertung :=
  und (oder motivGrund (und sozialwidrig (ofBool (!betriebsratZugestimmt)))) (nicht entlassungsgrundGesetzt)

/-! ## Beispiele -/

theorem beratung105_beispiele :
    beratungGeschuldet true true = ja ∧ beratungGeschuldet true false = nein ∧ beratungGeschuldet false true = nein ∧
    verstaendigungVomAusspruchOffen true false = true ∧ verstaendigungVomAusspruchOffen true true = false ∧
    verstaendigungVomAusspruchOffen false false = false := by
  decide

theorem alter_beispiele :
    personBeiNachtschwerarbeit ja ja ja = nein ∧ personBeiNachtschwerarbeit ja nein ja = ja ∧ personBeiNachtschwerarbeit ja ja nein = ja ∧
    personBeiNachtschwerarbeit nein nein nein = nein ∧ personBeiNachtschwerarbeit ja offen ja = offen ∧
    personBeiAlter ja ja ja ja nein false = nein ∧ personBeiAlter ja ja ja ja ja false = ja ∧ personBeiAlter ja ja nein ja nein false = ja ∧
    personBeiAlter ja nein ja ja nein false = ja ∧ personBeiAlter ja ja ja ja nein true = offen ∧ personBeiAlter ja ja ja ja ja true = ja ∧
    personBeiAlter nein ja ja ja nein true = nein ∧
    beruecksichtigungAlter ja false = .besonders ∧ beruecksichtigungAlter ja true = .gewoehnlich ∧
    beruecksichtigungAlter nein false = .nichtAelter ∧ beruecksichtigungAlter offen false = .offen := by
  decide

theorem ruecknahme_beispiele :
    klagsruecknahmeWirkt kalender2026 true ⟨2026, 3, 2⟩ none ⟨2026, 3, 2⟩ = true ∧
    klagsruecknahmeWirkt kalender2026 false ⟨2026, 3, 3⟩ none ⟨2026, 3, 17⟩ = false ∧
    klagsruecknahmeWirkt kalender2026 false ⟨2026, 3, 3⟩ none ⟨2026, 3, 18⟩ = true ∧
    klagsruecknahmeWirkt kalender2026 false ⟨2026, 3, 2⟩ none ⟨2026, 3, 16⟩ = false ∧
    klagsruecknahmeWirkt kalender2026 false ⟨2026, 3, 2⟩ none ⟨2026, 3, 17⟩ = true ∧
    klagsruecknahmeWirkt kalender2026 false ⟨2026, 3, 2⟩ (some ⟨2026, 3, 16⟩) ⟨2026, 3, 17⟩ = false ∧
    klagsruecknahmeWirkt kalender2026 false ⟨2026, 3, 2⟩ (some ⟨2026, 3, 17⟩) ⟨2026, 3, 18⟩ = true := by
  decide +kernel

theorem gericht_beispiele :
    rechtzeitigBeiGericht (.bis ⟨2026, 3, 16⟩) .oertlichUnzustaendig ⟨2026, 3, 16⟩ = .innerhalbDerFrist ∧
    rechtzeitigBeiGericht (.bis ⟨2026, 3, 16⟩) .oertlichUnzustaendig ⟨2026, 3, 17⟩ = .nachFristende ∧
    rechtzeitigBeiGericht (.bis ⟨2026, 3, 16⟩) .zustaendig ⟨2026, 3, 1⟩ = .innerhalbDerFrist ∧
    rechtzeitigBeiGericht (.bis ⟨2026, 3, 16⟩) .andersUnzustaendig ⟨2026, 3, 16⟩ = .offen ∧
    rechtzeitigBeiGericht (.bis ⟨2026, 3, 16⟩) .andersUnzustaendig ⟨2026, 3, 17⟩ = .nachFristende ∧
    rechtzeitigBeiGericht .keinAnfechtungsrecht .oertlichUnzustaendig ⟨2026, 3, 1⟩ = .keinAnfechtungsrecht := by
  decide

theorem entlassung_beispiele :
    entlassungAnfechtbar ja nein true nein = ja ∧ entlassungAnfechtbar nein ja false nein = ja ∧ entlassungAnfechtbar nein ja true nein = nein ∧
    entlassungAnfechtbar ja ja false ja = nein ∧ entlassungAnfechtbar nein nein false nein = nein ∧ entlassungAnfechtbar ja nein false offen = offen ∧
    entlassungPflichtOffen montagBisFreitag none false none = true ∧
    entlassungPflichtOffen montagBisFreitag (some ⟨2026, 3, 2⟩) false none = false ∧
    entlassungPflichtOffen montagBisFreitag (some ⟨2026, 3, 2⟩) true (some ⟨2026, 3, 5⟩) = false ∧
    entlassungPflichtOffen montagBisFreitag (some ⟨2026, 3, 2⟩) true (some ⟨2026, 3, 6⟩) = true ∧
    entlassungPflichtOffen montagBisFreitag (some ⟨2026, 3, 2⟩) true none = true := by
  decide +kernel

end AustrianLawLean.ArbVG.Kuendigungsschutz105
