import AustrianLawLean.BDG.Schulaufsicht
import AustrianLawLean.BDG.LehrerLeitung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragsbedienstete des Schulqualitätsmanagements: Zuordnung, Besetzung, Leitung der Bildungsregion (§§ 48r bis 48u VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`)
§ 48r (`NOR40274540`), § 48s (`NOR40274541`), § 48t (`NOR40220557`), § 48u (`NOR40212544`).

Ergänzend gelesen: § 207h BDG 1979 (`NOR40274188`).

Personenkreis: Vertragsbedienstete des Bundes im Schulqualitätsmanagement; nicht Beamtinnen und Beamte (`AustrianLawLean.BDG.Schulaufsicht`)
und nicht die Schulevaluation. Für andere geben die Funktionen keine Antwort (`offen` oder `none`).

Zitate:
* **§ 48r Abs 4 VBG:** „Voraussetzung für die Zuordnung zur Entlohnungsgruppe „sqm“ ist 1. die Erfüllung der Erfordernisse … 2. eine mindestens
  fünfjährige erfolgreiche Lehr- oder Schulleitungspraxis an einer Schule, deren Schulart im Schulorganisationsgesetz … geregelt ist, oder an
  einer vergleichbaren Schule …“
* **§ 48r Abs 9 VBG:** „Kann eine Vertragsbedienstete oder ein Vertragsbediensteter des Schulqualitätsmanagements ihre oder seine Funktion für
  die Dauer von mindestens drei Monaten vorübergehend nicht wahrnehmen, darf ohne Durchführung eines Ausschreibungsverfahrens eine Lehrperson
  vorläufig mit der Funktion Schulqualitätsmanagement betraut werden.“
* **§ 48s Abs 2 Satz 1 VBG:** „Die Besetzung der Funktion Leitung einer Bildungsregion ist zunächst auf einen Zeitraum von fünf Jahren wirksam.“
* **§ 48s Abs 3 Satz 1 VBG:** „Kann die Leitung einer Bildungsregion ihre Funktion für die Dauer von mindestens einem Monat vorübergehend nicht
  wahrnehmen, darf ohne Durchführung eines Ausschreibungsverfahrens eine Person, die der Entlohnungsgruppe sqm angehört oder mit der Funktion
  Fachinspektion betraut ist, vorläufig mit der Funktion Leitung einer Bildungsregion betraut werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfragen „VBG §48r“ bis „§48u“ am 2. Jänner 2027: je 0 Rechtssätze. Entscheidungstexte nicht durchsucht, VwGH und VfGH nicht
abgefragt.

## Annahmen und Lesarten

* „mindestens drei Monate“, „mindestens einem Monat“ und die Praxis von fünf Jahren werden in ganzen Monaten gezählt.
* § 207h Abs 3 und 4 BDG gilt sinngemäß; die Verpflichtung zur Weiterbildung ist die des § 48r Abs 8. Die Fristen sind wie in
  `AustrianLawLean.BDG.LehrerLeitung` gerechnet.

## Befunde

Keine zusätzlichen Befunde über den Wortlaut hinaus.

## Nicht modelliert

Die Aufgaben (§ 48r Abs 6 und 7, § 48s Abs 1), die Verordnungen über Aufgaben und Weiterbildung (§ 48r Abs 6 und 8, nicht gelesen), das
Ausschreibungsgesetz 1989, die Bezeichnungen nach dem Minderheiten-Schulgesetz jenseits der Verwendungsbezeichnung.

Mutationsprüfung (`tools/mutiere.py`): 36 von 36 gültigen Mutanten getötet. Ohne gültigen Mutanten: betrauungZustaendig und leitungEnde (Weiterleitungen nach BDG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48r bis 48u VBG (Schulqualitätsmanagement: Zuordnung, Besetzung, Leitung der Bildungsregion), § 207h BDG | `vbg_sqm_zuordnung_braucht_fuenf_jahre_praxis`

namespace AustrianLawLean.VBG.Schulqualitaetsmanagement

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.Schulaufsicht (Zustaendig Titeltraeger)

/-! ## Gruppe, Ausschreibung, Zuordnung (§ 48r Abs 1 bis 4) -/

/-- § 48r Abs 1 und 2: Entlohnungsgruppe „sqm“ für Vertragsbedienstete des Schulqualitätsmanagements.
    @key p48r/abs1 @key p48r/abs2 -/
def entlohnungsgruppe (sqm : Bool) : Option String := if sqm then some "sqm" else none

/-- Art der Besetzung (§ 48r Abs 3 Satz 1). -/
inductive Besetzung
  | planstelle | leitungBildungsregion | andere
  deriving DecidableEq, Repr

/-- § 48r Abs 3 Satz 1: Muss das Bildungsministerium ausschreiben? Für andere Besetzungen sagt der Satz nichts.
    @key p48r/abs3/satz1 -/
def ausschreibungNoetig : Besetzung → Wertung
  | .planstelle | .leitungBildungsregion => .ja
  | .andere => .offen

/-- § 48r Abs 3 Schlussteil Satz 2: Bei Landeslehrpersonen braucht die Einholung der Information die vorherige Zustimmung.
    @key p48r/abs3/s1/satz2 -/
def informationZulaessig (landeslehrperson zustimmung : Bool) : Wertung := if landeslehrperson && !zustimmung then .nein else .offen

example : entlohnungsgruppe true = some "sqm" ∧ entlohnungsgruppe false = none ∧ ausschreibungNoetig .planstelle = .ja ∧
    ausschreibungNoetig .leitungBildungsregion = .ja ∧ ausschreibungNoetig .andere = .offen ∧ informationZulaessig true false = .nein ∧
    informationZulaessig true true = .offen ∧ informationZulaessig false false = .offen := by decide

/-- § 48r Abs 4: Fehlt eine der Voraussetzungen der Zuordnung? `lehramtErfordernisse`: eine der in Z 1 lit a bis c genannten; `praxisMonate`
    erfolgreiche Lehr- oder Schulleitungspraxis; `vergleichbareSchule`: an einer Schule der genannten Art; `minderheiten`: Bereich des
    Minderheitenschulwesens, dann zusätzlich `minderheitenErfordernisse`. Erfüllt allein die Zuordnung noch nicht (`offen`).
    @key p48r/abs4/satz1 @key p48r/abs4/z1/satz1 @key p48r/abs4/z1/lita @key p48r/abs4/z1/litb @key p48r/abs4/z1/litc @key p48r/abs4/z2
    @key p48r/abs4/z3 -/
def zuordnung (lehramtErfordernisse : Bool) (praxisMonate : Nat) (vergleichbareSchule minderheiten minderheitenErfordernisse : Bool) :
    Wertung :=
  if !lehramtErfordernisse || praxisMonate < 60 || !vergleichbareSchule || (minderheiten && !minderheitenErfordernisse) then .nein
  else .offen

/-- Befund: Mit weniger als fünf Jahren Praxis ist die Zuordnung zu „sqm“ nie möglich. -/
theorem vbg_sqm_zuordnung_braucht_fuenf_jahre_praxis (l s m e : Bool) (p : Nat) (h : p < 60) : zuordnung l p s m e = .nein := by
  simp [zuordnung, h]

example : zuordnung true 60 true false false = .offen ∧ zuordnung true 59 true false false = .nein ∧ zuordnung false 60 true false false = .nein ∧
    zuordnung true 60 false false false = .nein ∧ zuordnung true 60 true true false = .nein ∧ zuordnung true 60 true true true = .offen := by
  decide

/-! ## Vorläufige Betrauung (§ 48r Abs 9, § 48s Abs 3) -/

/-- § 48r Abs 9 Satz 1: Vorläufige Betrauung einer Lehrperson ohne Ausschreibung bei mindestens drei Monaten Verhinderung.
    @key p48r/abs9/satz1 -/
def betrauungSqm (verhinderungMonate : Nat) (lehrperson : Bool) : Option Bool :=
  BDG.Schulaufsicht.vorlaeufigeBetrauung .sqm verhinderungMonate lehrperson

/-- § 48s Abs 3 Satz 1: Vorläufige Betrauung mit der Leitung der Bildungsregion ab einem Monat; nur wer der Gruppe sqm angehört oder mit der
    Fachinspektion betraut ist.
    @key p48s/abs3/satz1 -/
def betrauungLeitung (verhinderungMonate : Nat) (sqm fachinspektion : Bool) : Option Bool :=
  BDG.Schulaufsicht.vorlaeufigeBetrauung .bildungsregion verhinderungMonate (sqm || fachinspektion)

/-- § 48r Abs 9 Satz 2 und § 48s Abs 3 Satz 2: Wer ist für die Betrauung zuständig (Gesamtzeitraum in Monaten)?
    @key p48r/abs9/satz2 @key p48s/abs3/satz2 -/
def betrauungZustaendig (gesamtMonate : Nat) : Zustaendig := BDG.Schulaufsicht.betrauungZustaendig gesamtMonate

example : betrauungSqm 3 true = some true ∧ betrauungSqm 2 true = some false ∧ betrauungSqm 3 false = some false ∧
    betrauungLeitung 1 true false = some true ∧ betrauungLeitung 1 false true = some true ∧ betrauungLeitung 1 false false = some false ∧
    betrauungLeitung 0 true false = some false ∧ betrauungZustaendig 12 = .bildungsdirektion ∧ betrauungZustaendig 13 = .bundesminister := by
  decide

/-! ## Leitung der Bildungsregion (§ 48s Abs 2) -/

/-- § 48s Abs 2 Satz 1: Tag, an dem die fünf Jahre enden (gleiche Benennung).
    @key p48s/abs2/satz1 -/
def leitungEnde (wirksam : Datum) : Datum := BDG.Schulaufsicht.leitungBildungsregionEnde wirksam

/-- § 48s Abs 2 Satz 2 mit § 207h Abs 3 BDG: Neuerliche Besetzung nur, wenn die Weiterbildung (§ 48r Abs 8) erfüllt ist; ein Anspruch folgt
    nicht.
    @key p48s/abs2/satz2 -/
def neuerlicheBesetzung (weiterbildungErfuellt : Bool) : Wertung := BDG.LehrerLeitung.neuerlicheErnennung weiterbildungErfuellt

/-- § 207h Abs 3 BDG sinngemäß: Die Mitteilung der Bildungsdirektion kommt frühestens sechs, spätestens drei Monate vor dem Ende. -/
def mitteilungRechtzeitig (ende mitteilung : Datum) : Bool := BDG.LehrerLeitung.mitteilungImFenster ende mitteilung

/-- § 207h Abs 4 BDG sinngemäß: Ohne neuerliche Besetzung und im Dienststand: in eine Stelle der früheren Verwendungsgruppe. -/
def nachEnde (imDienststand hatteVorherStelle : Bool) : BDG.LehrerLeitung.Nachher :=
  BDG.LehrerLeitung.nachBefristung imDienststand hatteVorherStelle

example : leitungEnde ⟨2027, 9, 1⟩ = ⟨2032, 9, 1⟩ ∧ neuerlicheBesetzung true = .offen ∧ neuerlicheBesetzung false = .nein ∧
    mitteilungRechtzeitig ⟨2032, 9, 1⟩ ⟨2032, 3, 1⟩ = true ∧ mitteilungRechtzeitig ⟨2032, 9, 1⟩ ⟨2032, 2, 28⟩ = false ∧
    mitteilungRechtzeitig ⟨2032, 9, 1⟩ ⟨2032, 6, 2⟩ = false ∧ nachEnde true true = .gleicheVerwendungsgruppe ∧
    nachEnde true false = .ohneLeitungGleicheGruppe ∧ nachEnde false true = .nichtGeregelt := by decide +kernel

/-! ## Ausnahmen und Titel (§§ 48t, 48u) -/

/-- Die in § 48t Abs 1 und 2 ausgeschlossenen Regeln. -/
inductive Regel48t
  | probe | p50aBdg | p29gVbg
  deriving DecidableEq, Repr

/-- § 48t Abs 1 und 2: Welche Regeln gelten für Vertragsbedienstete des Schulqualitätsmanagements nicht (Dienstzeit: § 20 Abs 1 Z 1 mit
    § 50a BDG und § 29g)?
    @key p48t/abs1 @key p48t/abs2 -/
def ausgenommen (sqm : Bool) : List Regel48t := if sqm then [.probe, .p50aBdg, .p29gVbg] else []

/-- § 48u Abs 1 und 2: Verwendungsbezeichnung (bei der Leitung der Bildungsregion mit Regionszusatz). Die Schulevaluation gehört nicht zu diesem
    Abschnitt.
    @key p48u/abs1 @key p48u/abs2/satz1 @key p48u/abs2/satz2 -/
def verwendungsbezeichnung (t : Titeltraeger) : Option String :=
  match t with
  | .evaluation => none
  | t => some (BDG.Schulaufsicht.amtstitel t)

example : ausgenommen true = [.probe, .p50aBdg, .p29gVbg] ∧ ausgenommen false = [] ∧
    verwendungsbezeichnung .sqm = some "Schulqualitätsmanagerin oder Schulqualitätsmanager" ∧
    verwendungsbezeichnung .leitungRegion = some "Leiterin oder Leiter der Bildungsregion" ∧
    verwendungsbezeichnung .minderheitenInspektion = some "Schulinspektorin oder Schulinspektor" ∧
    verwendungsbezeichnung .landesschulinspektion = some "Landesschulinspektorin oder Landesschulinspektor" ∧
    verwendungsbezeichnung .evaluation = none := by decide

/-! ## Nicht modellierte Stellen

@nicht-modelliert p48r/abs3/satz2: Berücksichtigung der Schularten in der Ausschreibung; Maßstab ohne Zahl
@nicht-modelliert p48r/abs3/satz3: Ausschreibungsgesetz 1989 mit geänderter Besetzung der Begutachtungskommission; Verfahrensgesetz nicht formalisiert
@nicht-modelliert p48r/abs3/z1: Vorsitz der Kommission: Bildungsdirektorin oder Bildungsdirektor oder Vertretung; Zusammensetzung
@nicht-modelliert p48r/abs3/z2: weiteres Mitglied: Leitung des Pädagogischen Dienstes oder Vertretung; Zusammensetzung
@nicht-modelliert p48r/abs3/s1/satz1: Die Kommission kann die Personalstelle mit der Prüfung beauftragen; Ermessen
@nicht-modelliert p48r/abs3/s1/satz3: Entscheidung über die Auswahl liegt beim Ministerium; Zuständigkeit
@nicht-modelliert p48r/abs5: Dienststelle ist die Bildungsdirektion oder die Außenstelle; Zuordnung ohne Bedingung
@nicht-modelliert p48r/abs6/satz1: Aufgabenbeschreibung ohne Zahl
@nicht-modelliert p48r/abs6/satz2: Zugewiesene Aufgaben im Zuständigkeitsbereich; Inhalt
@nicht-modelliert p48r/abs6/satz3: Verordnung über die Aufgaben; nicht gelesen
@nicht-modelliert p48r/abs7: Aufgaben nach den Minderheiten-Schulgesetzen; Verweis auf Landesrecht ohne Rechnung
@nicht-modelliert p48r/abs8/satz1: Pflicht zur Weiterbildung ohne Bedingung und Zahl; wirkt auf die neuerliche Besetzung nach § 48s Abs 2
@nicht-modelliert p48r/abs8/satz2: Verordnung über Umfang und Inhalte der Weiterbildung; nicht gelesen
@nicht-modelliert p48s/abs1: Aufgabenbeschreibung der Leitung ohne Zahl
@nicht-modelliert p48t/abs3: Bedachtnahme bei der Besetzung von Planstellen (§ 2a VBG); Maßstab
-/

end AustrianLawLean.VBG.Schulqualitaetsmanagement
