import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Investitionskontrolle: Antrag, Durchführungsverbot, Fristablauf und Folgen (§§ 6, 7, 25 bis 27 InvKG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026. Investitionskontrollgesetz (InvKG), Gesetzesnummer `20011250`.
§ 6 (`NOR40225564`), § 7 (`NOR40225565`), § 25 (`NOR40225584`), § 26 (`NOR40225585`) und § 27 (`NOR40225586`) gelten in den
geltenden Fassungen seit 25. Juli 2020.

## Geltungsbeginn

Die Funktionen mit einem Tag geben für Fristen ab einem Tag vor dem 25. Juli 2020 `offen`; die übrigen haben keinen Tag als
Eingabe. Ob überhaupt eine Genehmigungspflicht besteht (§ 2), rechnet `InvKG.Genehmigungspflicht`.

## Lesarten

* **Durchführungsverbot (§ 7 Abs 7):** Verboten ist die Durchführung vor Bescheid oder Fristablauf. Nach einer Verweigerung
  bleibt sie verboten, weil das Geschäft an die Genehmigung gebunden ist (§ 27) und die Durchführung ohne Genehmigung strafbar
  ist (§ 25 Abs 1 Z 1).
* **Fristablauf (§ 7 Abs 2 und 3):** Fällt das Fristende auf einen freien Tag, ist der Tag danach `offen`.

## Rechtsprechung

Siehe `InvKG.Genehmigungspflicht`.

## Nicht modellierte Stellen

@nicht-modelliert 20011250/p6/abs4: Inhaltsliste des Antrags (Angaben zu Personen, Unternehmen, Finanzierung), ohne Zahl oder Frist.
@nicht-modelliert 20011250/p6/abs5: Inhalt der Anzeige des Zielunternehmens und Aufforderung an die Erwerber, weitere Angaben nachzureichen.
@nicht-modelliert 20011250/p7/abs1: Mitteilung an die Europäische Kommission durch das Ministerium, innerbehördlich.
@nicht-modelliert 20011250/p7/abs4: Anspruch auf eine Bestätigung über den Fristablauf, ohne eigene Frist.
@nicht-modelliert 20011250/p7/abs5: Zustellung durch Hinterlegung.
@nicht-modelliert 20011250/p25/abs5: Zuständigkeit des Landesgerichts.
@nicht-modelliert 20011250/p25/abs6: Geltung für Taten im Ausland.
@nicht-modelliert 20011250/p26/abs4: Zuständigkeit der Verwaltungsstrafbehörde.
-/

-- Modultabelle: §§ 6, 7, 25 bis 27 InvKG (Antrag, Durchführungsverbot, Strafen) | `invkg_vor_bescheid_verboten`

set_option autoImplicit false

namespace AustrianLawLean.InvKG.Folgen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der geltenden Fassung. -/
def geltungsbeginn : Datum := ⟨2020, 7, 25⟩

/-- § 6 Abs 1: Wer stellt den Antrag? -/
inductive Antragsteller where
  | unmittelbarErwerbende | mittelbarErwerbende
  deriving DecidableEq, Repr

/-- § 6 Abs 1: Bei einem unmittelbaren Erwerb die unmittelbar Erwerbenden, bei ausschließlich mittelbarem die mittelbar Erwerbenden.
    @key 20011250/p6/abs1 -/
def antragsteller (unmittelbar : Bool) : Antragsteller :=
  if unmittelbar then .unmittelbarErwerbende else .mittelbarErwerbende

/-- § 6 Abs 2: Muss das Zielunternehmen anzeigen? Wenn ihm ein beabsichtigter genehmigungspflichtiger Erwerb bekannt wird und es
    keine Information über einen Antrag bekommen hat.
    @key 20011250/p6/abs2 -/
def zielunternehmenMussAnzeigen (bekannt informiert : Bool) : Bool := bekannt && !informiert

/-- § 6 Abs 3: Ereignis, nach dem der Antrag unverzüglich zu stellen ist. -/
inductive Ausloeser where
  | vertragsabschluss | bekanntgabeDerAngebotsabsicht
  deriving DecidableEq, Repr

/-- § 6 Abs 3: Unverzüglich nach Abschluss des Vertrags, bei einem öffentlichen Angebot nach Bekanntgabe der Absicht.
    @key 20011250/p6/abs3 -/
def antragNach (oeffentlichesAngebot : Bool) : Ausloeser :=
  if oeffentlichesAngebot then .bekanntgabeDerAngebotsabsicht else .vertragsabschluss

/-- Stand des Genehmigungsverfahrens. -/
inductive Verfahren where
  /-- Noch kein Bescheid und die Frist läuft. -/
  | offenNochKeinBescheid
  /-- Genehmigt, als genehmigt geltend oder Verfahren nicht eingeleitet. -/
  | genehmigt
  /-- Genehmigung verweigert. -/
  | verweigert
  deriving DecidableEq, Repr

/-- § 7 Abs 7 mit § 25 Abs 1 Z 1: Darf der Vorgang nicht durchgeführt werden? `pflichtig` ist die Genehmigungspflicht nach § 2.
    @key 20011250/p7/abs7 -/
def durchfuehrungVerboten (pflichtig : Wertung) (stand : Verfahren) : Wertung :=
  Wertung.und pflichtig (Wertung.ofBool (stand != .genehmigt))

/-- § 27: Ist die aufschiebende Bedingung eingetreten, unter der ein genehmigungspflichtiges Geschäft geschlossen gilt? Ohne
    Genehmigungspflicht sagt § 27 nichts (`offen`).
    @key 20011250/p27 -/
def bedingungEingetreten (pflichtig : Bool) (stand : Verfahren) : Wertung :=
  if !pflichtig then .offen else Wertung.ofBool (stand == .genehmigt)

/-- § 7 Abs 2 Schlussteil und Abs 3 Schlussteil: Gilt die Genehmigung am Tag `tag` als erteilt, weil bis dahin kein Bescheid und
    (in der ersten Stufe) keine Mitteilung zugestellt wurde? `beginn` ist in der ersten Stufe der Ablauf der Fristen nach § 12
    Abs 5 (bei Dringlichkeit der Eingang des vollständigen Antrags), Frist ein Monat; im vertieften Prüfverfahren die Zustellung
    der Mitteilung, Frist zwei Monate.
    @key 20011250/p7/abs2
    @key 20011250/p7/abs3 -/
def giltAlsGenehmigt (vertieft zugestellt : Bool) (beginn tag : Datum) : Wertung :=
  if Datum.lt beginn geltungsbeginn then .offen
  else if zugestellt then .nein
  else Wertung.nicht (AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung
    (Datum.plusMonate beginn (if vertieft then 2 else 1)) tag)

/-- Die Handlung des § 25 Abs 1. -/
inductive Tat where
  | ohneGenehmigungDurchfuehren | gegenAuflageVerstossen | erschleichenOderHintanhalten
  deriving DecidableEq, Repr

/-- Höchststrafe des Gerichts. -/
structure Hoechststrafe where
  freiheitMonate : Nat
  /-- Geldstrafe in Tagessätzen, wo das Gesetz eine nennt. -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- § 25 Abs 1 bis 4: Höchststrafe. `vorsaetzlich := false` meint Fahrlässigkeit, `qualifiziert` gewerbsmäßig oder mit einer
    falschen Urkunde oder falschen Daten. `none`: nach diesem Paragraphen keine Strafe (fahrlässiges Erschleichen oder
    Hintanhalten, oder eine strengere andere Bestimmung).
    @key 20011250/p25/abs1
    @key 20011250/p25/abs2
    @key 20011250/p25/abs3
    @key 20011250/p25/abs4 -/
def gerichtsstrafe (tat : Tat) (vorsaetzlich qualifiziert strengereBestimmung : Bool) : Option Hoechststrafe :=
  if strengereBestimmung then none
  else if vorsaetzlich then some ⟨if qualifiziert then 36 else 12, none⟩
  else if tat == .erschleichenOderHintanhalten then none else some ⟨6, some 360⟩

/-- Die Pflicht des § 26. -/
inductive Pflicht where
  /-- Anzeige nach § 6 Abs 2 oder Information nach § 12 Abs 3 oder § 13 Abs 1. -/
  | anzeigeOderInformation
  /-- Verpflichtungen des § 18 Abs 6, Aufzeichnung und Aufbewahrung nach § 19 Abs 1 und 2. -/
  | weitere
  deriving DecidableEq, Repr

/-- Höchststrafe der Verwaltungsbehörde. -/
structure Verwaltungsstrafe where
  freiheitWochen : Option Nat
  geldEuro : Nat
  deriving DecidableEq, Repr

/-- § 26 Abs 1 und 2: Höchststrafe. `none`: fahrlässiger Verstoß gegen die weiteren Pflichten, den das Gesetz nicht nennt.
    @key 20011250/p26/abs1
    @key 20011250/p26/abs2 -/
def verwaltungsstrafe (pflicht : Pflicht) (vorsaetzlich : Bool) : Option Verwaltungsstrafe :=
  match pflicht, vorsaetzlich with
  | .anzeigeOderInformation, true => some ⟨some 6, 40000⟩
  | .anzeigeOderInformation, false => some ⟨none, 25000⟩
  | .weitere, true => some ⟨none, 25000⟩
  | .weitere, false => none

/-- § 26 Abs 3: Ist der Versuch strafbar? Nur bei vorsätzlichen Verstößen nach Abs 1 und Abs 2 Z 2.
    @key 20011250/p26/abs3 -/
def versuchStrafbar (vorsaetzlich : Bool) : Bool := vorsaetzlich

/-- **Satz (vor dem Bescheid):** Ein genehmigungspflichtiger Vorgang darf vor Bescheid oder Fristablauf nicht durchgeführt werden,
und das Geschäft wartet auf die Genehmigung. -/
theorem invkg_vor_bescheid_verboten :
    durchfuehrungVerboten .ja .offenNochKeinBescheid = .ja ∧ durchfuehrungVerboten .ja .verweigert = .ja ∧
      durchfuehrungVerboten .ja .genehmigt = .nein ∧ durchfuehrungVerboten .nein .offenNochKeinBescheid = .nein ∧
      durchfuehrungVerboten .offen .offenNochKeinBescheid = .offen ∧ bedingungEingetreten true .offenNochKeinBescheid = .nein ∧
      bedingungEingetreten true .genehmigt = .ja ∧ bedingungEingetreten false .genehmigt = .offen := by
  decide

/-- **Satz (Antrag):** Wer stellt ihn, wann, und wann das Zielunternehmen anzeigen muss. -/
theorem invkg_antrag :
    antragsteller true = .unmittelbarErwerbende ∧ antragsteller false = .mittelbarErwerbende ∧
      antragNach false = .vertragsabschluss ∧ antragNach true = .bekanntgabeDerAngebotsabsicht ∧
      zielunternehmenMussAnzeigen true false = true ∧ zielunternehmenMussAnzeigen true true = false ∧
      zielunternehmenMussAnzeigen false false = false := by
  decide

/-- **Satz (Fristablauf):** Ein Monat ab 1. März 2027: am 2. April gilt die Genehmigung als erteilt, am 1. April noch nicht. Im
vertieften Verfahren zwei Monate. -/
theorem invkg_fristablauf :
    giltAlsGenehmigt false false ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .nein ∧ giltAlsGenehmigt false false ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .ja ∧
      giltAlsGenehmigt false true ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein ∧ giltAlsGenehmigt true false ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein ∧
      giltAlsGenehmigt true false ⟨2027, 3, 1⟩ ⟨2027, 5, 4⟩ = .ja ∧ giltAlsGenehmigt false false ⟨2020, 1, 1⟩ ⟨2020, 3, 1⟩ = .offen := by
  decide +kernel

/-- **Satz (Strafen):** Die Höchststrafen der §§ 25 und 26. -/
theorem invkg_strafen :
    gerichtsstrafe .ohneGenehmigungDurchfuehren true false false = some ⟨12, none⟩ ∧
      gerichtsstrafe .gegenAuflageVerstossen true true false = some ⟨36, none⟩ ∧
      gerichtsstrafe .ohneGenehmigungDurchfuehren false false false = some ⟨6, some 360⟩ ∧
      gerichtsstrafe .gegenAuflageVerstossen false true false = some ⟨6, some 360⟩ ∧
      gerichtsstrafe .erschleichenOderHintanhalten false false false = none ∧
      gerichtsstrafe .erschleichenOderHintanhalten true false false = some ⟨12, none⟩ ∧
      gerichtsstrafe .ohneGenehmigungDurchfuehren true true true = none ∧
      verwaltungsstrafe .anzeigeOderInformation true = some ⟨some 6, 40000⟩ ∧
      verwaltungsstrafe .anzeigeOderInformation false = some ⟨none, 25000⟩ ∧
      verwaltungsstrafe .weitere true = some ⟨none, 25000⟩ ∧ verwaltungsstrafe .weitere false = none ∧
      versuchStrafbar true = true ∧ versuchStrafbar false = false := by
  decide

/-- **Satz (Geltungsbeginn):** Beginnt die Frist vor dem 25. Juli 2020, ist offen, ob die Genehmigung als erteilt gilt; ab diesem Tag
    wird gerechnet. -/
theorem invkg_genehmigt_geltungsbeginn :
    giltAlsGenehmigt false false ⟨2020, 7, 24⟩ ⟨2020, 9, 30⟩ = .offen ∧
      giltAlsGenehmigt false false ⟨2020, 7, 25⟩ ⟨2020, 9, 30⟩ = .ja := by
  decide +kernel

end AustrianLawLean.InvKG.Folgen
