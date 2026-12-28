import AustrianLawLean.ASVG.RezeptgebuehrAufwertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fassungsstichtag
import AustrianLawLean.Grundlagen.Wertung

/-!
# Krankenbehandlung: Umfang, Dauer, ärztliche Hilfe, vertragsloser Zustand (§§ 131a, 131b, 133, 134, 135 ASVG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 131a (`NOR40196134`), § 131b
(`NOR40061150`), § 132a (`NOR40211066`), § 132b (`NOR40211067`), § 132c (`NOR40210917`), § 133 (`NOR40121012`), § 134
(`NOR40276434`), § 135 (`NOR40265288`). § 135 antwortet ab 1. Jänner 2020, davor `offen`. Die Vorfassung des § 134, die im RIS bis
2026 galt, verwies in Abs 3 auf ‚§ 122 Abs 2 Z 2 bis 4‘ statt ‚Z 2 und 3‘ und ist sonst gleich; die Rechnung braucht daher keinen
Stichtag.

Zitate:
* **§ 133 Abs 2 Satz 1 ASVG:** „Die Krankenbehandlung muß ausreichend und zweckmäßig sein, sie darf jedoch das Maß des Notwendigen
  nicht überschreiten.“
* **§ 133 Abs 3 ASVG:** „Kosmetische Behandlungen gelten als Krankenbehandlung, wenn sie zur Beseitigung anatomischer oder
  funktioneller Krankheitszustände dienen.“ „Andere kosmetische Behandlungen können als freiwillige Leistungen gewährt werden, wenn
  sie der vollen Wiederherstellung der Arbeitsfähigkeit förderlich oder aus Berufsgründen notwendig sind.“
* **§ 134 Abs 3 ASVG:** „längstens durch 26 Wochen zu gewähren.“
* **§ 135 Abs 1 Z 2 lit b ASVG:** „wenn nachweislich vor oder nach der ersten, jedenfalls vor der zweiten klinisch-psychologischen
  Behandlung innerhalb desselben Abrechnungszeitraumes eine ärztliche Untersuchung (§ 2 Abs. 2 Z 1 des Ärztegesetzes 1998)
  stattgefunden hat,“
* **§ 135 Abs 4 Satz 1 ASVG:** „Im Falle der Notwendigkeit der Inanspruchnahme ärztlicher Hilfe kann der Ersatz der Reise(Fahrt)kosten
  gewährt werden.“
* **§ 135 Abs 6 ASVG:** „hat der (die) Versicherte an den Vertragspartner für Rechnung des Versicherungsträgers einen Behandlungsbeitrag
  in der Höhe von 20% des jeweiligen Vertragshonorares zu zahlen, wenn Gesamtverträge nach § 349 Abs. 2 bestehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 28. Dezember 2026 (‚ASVG §133‘: 71 Treffer, § 131a und § 131b: je 7, § 134: 1, § 135: 42; jeweils die
obersten Treffer gelesen). VwGH und VfGH nicht abgefragt.
* **OGH RS0083804** (`ECLI:AT:OGH0002:1993:RS0083804`): »Zweckmäßig ist der Zahnersatz, wenn die gesetzten Maßnahmen nach dem anerkannten Stand der medizinischen Wissenschaft zum Zeitpunkt der Maßnahme objektiv geeignet waren, die beeinträchtigten Funktionen des Kauens, Beißens oder Sprechens wiederherzustellen.«
* **OGH RS0083823** (`ECLI:AT:OGH0002:1993:RS0083823`): »Bei mehreren gleichermaßen zweckmäßigen Behandlungsmethoden ist jeweils diejenige zu wählen, die die geringsten Kosten verursacht, bzw bei der die Relation der Kosten zum Nutzen (Heilerfolg) am günstigsten ist.«
* **OGH RS0102470** (`ECLI:AT:OGH0002:1996:RS0102470`): »Die Kosten einer von der Wissenschaft noch nicht anerkannten Behandlungsmethode (Außenseitermethode - hier Ukrain) sind zu ersetzen, wenn zunächst eine - kostengünstigere - zumutbare Behandlung nach wissenschaftlich anerkannten Regeln versucht wurde und die Außenseitermethode beim Versicherten erfolgreich war oder doch nach den bisherigen Erfahrungen (prognostisch) ein Erfolg erwartet werden durfte.«
* **OGH RS0083825** (`ECLI:AT:OGH0002:1992:RS0083825`): »Eine Gleichstellung kosmetischer Behandlung mit einer Krankenbehandlung als sozialversicherungsrechtliche Pflichtleistung nimmt das Gesetz nur in Ansehung solcher "Krankheitszustände" (anatomischer oder funktioneller Art) vor, die beseitigbar sind.«
* **OGH RS0084828** (`ECLI:AT:OGH0002:1990:RS0084828`): »Die Ansicht, diese Bestimmung sei auch dann anzuwenden, wenn - wie im Fall der Kündigung des Gesamtvertrages - keine Willensübereinstimmung der Vertragsparteien mehr vorliege, findet weder im Wortlaut noch im Zweck der Bestimmung eine Grundlage, wenn noch Vertragszahnärzte zur Verfügung stehen«. (Zu § 131a.)

## Annahmen und Lesarten

* Ob eine Behandlung ausreichend, zweckmäßig und nicht mehr als notwendig ist, ist Bewertung und Eingabe.
* **26 Wochen (§ 134 Abs 3):** 182 Tage. Ob sie mit dem Versicherungsfall oder mit dem Ende der Versicherung beginnen, legt der
  Wortlaut nicht fest; weichen beide Lesarten ab, `offen`.
* Ärztliche Untersuchung (§ 135 Abs 1 Z 2 lit b und Z 3): Vor der zweiten Behandlung im selben Abrechnungszeitraum; bei der ersten
  ist sie noch nachholbar (`offen`, solange nicht untersucht).
* Die Befreiungen vom Service-Entgelt (§ 31c Abs 3) sind nicht gerechnet; der Aufrufer sagt, ob eine gilt.
* Berührt ein Sachverhalt das Ausland: In der EU, im EWR und in der Schweiz geht die Verordnung (EG) Nr. 883/2004 vor, mit manchen
  Staaten bestehen Abkommen über soziale Sicherheit. Beides rechnet das Modell nicht.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p133/abs2/satz2: Ziele der Krankenbehandlung, Auslegungsmaßstab ohne eigene Voraussetzung.
* @nicht-modelliert 10008147/p135/abs1/satz1: Wer die ärztliche Hilfe erbringt; Organisation.
* @nicht-modelliert 10008147/p135/abs2/satz1: Sollvorschrift über die Wahl zwischen zwei Ärzten.
* @nicht-modelliert 10008147/p135/abs2/satz2: Wahlfreiheit zwischen eigenen Einrichtungen und Vertragsärzten; Organisation.
* @nicht-modelliert 10008147/p135/abs3/satz1: Vorlagepflicht der e-card ohne eigene Rechtsfolge im Gesetz.
* @nicht-modelliert 10008147/p135/abs3a: Höhe des Kostenbeitrags in der jährlichen Verordnung des Dachverbandes nach § 31, nicht erfasst.
* @nicht-modelliert 10008147/p135/abs4/satz2: Bedachtnahme auf örtliche Verhältnisse und das billigste öffentliche Verkehrsmittel; die Höhe setzt die Satzung.
* @nicht-modelliert 10008147/p131b/abs2/satz2: Orientierung der Zuschusshöhe an ausländischen Trägern; Höhe in der Satzung.
* @nicht-modelliert 10008147/p131b/abs1/satz2: Bedachtnahme bei der Festsetzung der Zuschusshöhe; Höhe in der Satzung.
-/

-- Modultabelle: §§ 131a, 131b, 133 bis 135 ASVG (Umfang, Dauer, ärztliche Hilfe, vertragslos), OGH RS0083825, RS0102470, RS0084828 | `asvg_kosmetik_drei_wege`, `asvg_zweite_behandlung_ohne_untersuchung_nein`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Krankenbehandlung133

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fassungsstichtag

/-- Alle Voraussetzungen zugleich (`und` über die Liste). -/
private def alle (ws : List Wertung) : Wertung := ws.foldl und ja

/-! ## § 133: Umfang -/

/-- Was zur Krankenbehandlung gehört. -/
inductive Teil where
  | aerztlicheHilfe
  | heilmittel
  | heilbehelfe
  | anmeldeUndRegistrierungOrganbank
  deriving DecidableEq, Repr

/-- § 133 Abs 1 und Abs 3 Satz 3: die Teile der Krankenbehandlung.
    @key 10008147/p133/abs1
    @key 10008147/p133/abs3/satz3 -/
def umfang : List Teil := [.aerztlicheHilfe, .heilmittel, .heilbehelfe, .anmeldeUndRegistrierungOrganbank]

theorem asvg_umfang_vier_teile : umfang.length = 4 ∧ umfang.Nodup ∧ umfang.contains .anmeldeUndRegistrierungOrganbank = true := by
  decide

/-- § 133 Abs 2 Satz 1: ausreichend und zweckmäßig und nicht über das Notwendige hinaus.
    @key 10008147/p133/abs2/satz1 -/
def geschuldet (ausreichend zweckmaessig ueberschreitetNotwendiges : Wertung) : Wertung :=
  alle [ausreichend, zweckmaessig, nicht ueberschreitetNotwendiges]

theorem asvg_nicht_mehr_als_notwendig (a z : Wertung) :
    geschuldet a z ja = nein ∧ geschuldet ja ja nein = ja ∧ geschuldet ja ja offen = offen := by
  cases a <;> cases z <;> decide

/-- Wie die Krankenbehandlung erbracht wird. -/
inductive Erbringung where
  | sachleistung
  | nachSonderregel
  deriving DecidableEq, Repr

/-- § 133 Abs 2 Satz 3: Sachleistung, soweit das Gesetz nichts anderes bestimmt.
    @key 10008147/p133/abs2/satz3 -/
def erbringung (gesetzBestimmtAnderes : Bool) : Erbringung := if gesetzBestimmtAnderes then .nachSonderregel else .sachleistung

theorem asvg_sachleistung_als_regel : erbringung false = .sachleistung ∧ erbringung true = .nachSonderregel := by decide

/-- Die Folge für eine kosmetische Behandlung. -/
inductive Kosmetik where
  /-- Krankenbehandlung (Pflichtleistung). -/
  | krankenbehandlung
  /-- Kann als freiwillige Leistung gewährt werden. -/
  | freiwillig
  /-- Keine Leistung nach Abs 3. -/
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 133 Abs 3 Satz 1 und 2: zur Beseitigung eines anatomischen oder funktionellen Krankheitszustandes Krankenbehandlung; sonst
freiwillig, wenn es der vollen Arbeitsfähigkeit förderlich oder aus Berufsgründen notwendig ist.
    @key 10008147/p133/abs3/satz1
    @key 10008147/p133/abs3/satz2 -/
def kosmetik (beseitigtKrankheitszustand arbeitsfaehigkeit berufsgruende : Wertung) : Kosmetik :=
  match beseitigtKrankheitszustand with
  | ja => .krankenbehandlung
  | .offen => .offen
  | nein =>
    match oder arbeitsfaehigkeit berufsgruende with
    | ja => .freiwillig
    | nein => .keine
    | .offen => .offen

theorem asvg_kosmetik_drei_wege (a b : Wertung) :
    kosmetik ja a b = .krankenbehandlung ∧ kosmetik nein ja b = .freiwillig ∧ kosmetik nein a ja = .freiwillig ∧
    kosmetik nein nein nein = .keine ∧ kosmetik .offen a b = .offen := by
  cases a <;> cases b <;> decide

/-- § 133 Abs 4: Angehörige mit anderem gesetzlichen Anspruch auf Krankenbehandlung haben nach dem ASVG keinen.
    @key 10008147/p133/abs4 -/
def angehoerigeOhneAnspruch (istAngehoerig andererGesetzlicherAnspruch : Bool) : Bool := istAngehoerig && andererGesetzlicherAnspruch

/-- § 133 Abs 5: In Anstaltspflege besteht kein Anspruch, soweit die Leistungen im Rahmen der Anstaltspflege zu gewähren sind.
    @key 10008147/p133/abs5 -/
def nichtWaehrendAnstaltspflege (inAnstaltspflege vonAnstaltZuGewaehren : Wertung) : Wertung :=
  und inAnstaltspflege vonAnstaltZuGewaehren

theorem asvg_anstalt_und_angehoerige (x : Wertung) :
    nichtWaehrendAnstaltspflege nein x = nein ∧ nichtWaehrendAnstaltspflege ja ja = ja ∧
    angehoerigeOhneAnspruch false true = false ∧ angehoerigeOhneAnspruch true true = true ∧
    angehoerigeOhneAnspruch true false = false := by
  cases x <;> decide

/-! ## § 134: Dauer -/

/-- In welcher Lage die Behandlung steht. -/
inductive Dauerlage where
  /-- Während der Versicherung. -/
  | waehrendVersicherung
  /-- Erkrankung von vor dem Ende, derselbe Versicherungsfall. -/
  | selberVersicherungsfall
  /-- Neuer Versicherungsfall nach dem Ende (§ 122 Abs 2 Z 2, 3 oder Abs 3a). -/
  | neuNachEnde
  deriving DecidableEq, Repr

/-- § 134 Abs 1 bis 3: Wird die Krankenbehandlung am `tag` noch gewährt? `ende` ist das Ende der Versicherung,
`endeAnspruchZ1` das Ende eines Anspruchs auf eine Leistung nach § 122 Abs 2 Z 1 (`none`, wenn es keinen gibt). Derselbe
Versicherungsfall bleibt ohne Grenze nur, wenn er vor einem der beiden Enden eingetreten ist. Widersprechen Lage und Daten einander
(`tag` nach dem Ende bei `waehrendVersicherung`, Versicherungsfall nach beiden Enden bei `selberVersicherungsfall`,
Versicherungsfall nicht nach dem Ende bei `neuNachEnde`), `offen`. Bei neuem Fall nach dem Ende höchstens 182 Tage ab
Versicherungsfall `vf` oder ab `ende`; weichen die Lesarten ab, `offen`. `gedeckt` sagt, ob der Fall überhaupt gedeckt ist
(Modul `ASVG.Schutzfrist122`).
    @key 10008147/p134/abs1
    @key 10008147/p134/abs2
    @key 10008147/p134/abs3 -/
def wirdGewaehrt (lage : Dauerlage) (gedeckt : Wertung) (ende : Datum) (endeAnspruchZ1 : Option Datum) (vf tag : Datum) : Wertung :=
  if tag.lt vf then nein
  else match lage with
    | .waehrendVersicherung => if tag.le ende then gedeckt else offen
    | .selberVersicherungsfall => if vf.le ende || endeAnspruchZ1.any (fun z => vf.le z) then gedeckt else offen
    | .neuNachEnde =>
      if vf.le ende then offen else und gedeckt
        (if tag.toTag ≤ ende.toTag + 182 then ja
         else if tag.toTag > vf.toTag + 181 then nein
         else offen)

/-- Neuer Fall 20 Tage nach Ende: in den ersten 26 Wochen ja, zwischen den beiden Lesarten offen, danach nein; derselbe Fall ohne
Grenze. -/
theorem asvg_dauer_26_wochen :
    wirdGewaehrt .neuNachEnde ja ⟨2026, 3, 31⟩ none ⟨2026, 4, 20⟩ ⟨2026, 9, 29⟩ = ja ∧
    wirdGewaehrt .neuNachEnde ja ⟨2026, 3, 31⟩ none ⟨2026, 4, 20⟩ ⟨2026, 9, 30⟩ = offen ∧
    wirdGewaehrt .neuNachEnde ja ⟨2026, 3, 31⟩ none ⟨2026, 4, 20⟩ ⟨2026, 10, 19⟩ = nein ∧
    wirdGewaehrt .selberVersicherungsfall ja ⟨2026, 3, 31⟩ none ⟨2026, 3, 1⟩ ⟨2029, 1, 1⟩ = ja ∧
    wirdGewaehrt .waehrendVersicherung offen ⟨2026, 3, 31⟩ none ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = nein ∧
    wirdGewaehrt .waehrendVersicherung ja ⟨2026, 3, 31⟩ none ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = ja ∧
    wirdGewaehrt .waehrendVersicherung ja ⟨2026, 3, 31⟩ none ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = offen ∧
    wirdGewaehrt .neuNachEnde ja ⟨2026, 3, 31⟩ none ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ = offen := by decide +kernel

/-- § 134 Abs 2: Derselbe Fall ohne Zeitgrenze nur mit Deckung und wenn er vor dem Ende der Versicherung (auch am letzten Tag) oder
vor dem Ende eines Anspruchs nach § 122 Abs 2 Z 1 eingetreten ist. -/
theorem asvg_derselbe_fall_vor_dem_ende :
    wirdGewaehrt .selberVersicherungsfall nein ⟨2026, 3, 31⟩ none ⟨2026, 3, 1⟩ ⟨2029, 1, 1⟩ = nein ∧
    wirdGewaehrt .selberVersicherungsfall offen ⟨2026, 3, 31⟩ none ⟨2026, 3, 1⟩ ⟨2029, 1, 1⟩ = offen ∧
    wirdGewaehrt .selberVersicherungsfall ja ⟨2026, 3, 31⟩ none ⟨2026, 3, 31⟩ ⟨2029, 1, 1⟩ = ja ∧
    wirdGewaehrt .selberVersicherungsfall ja ⟨2026, 3, 31⟩ none ⟨2026, 4, 1⟩ ⟨2029, 1, 1⟩ = offen ∧
    wirdGewaehrt .selberVersicherungsfall ja ⟨2026, 3, 31⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 6, 30⟩ ⟨2029, 1, 1⟩ = ja ∧
    wirdGewaehrt .selberVersicherungsfall ja ⟨2026, 3, 31⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 7, 1⟩ ⟨2029, 1, 1⟩ = offen := by
  decide +kernel

/-! ## § 135: ärztliche Hilfe und Gleichgestelltes -/

/-- Beginn der Fassung, ab der § 135 antwortet. -/
def stichtag135 : Datum := ⟨2020, 1, 1⟩

/-- Die gleichgestellten Leistungen des § 135 Abs 1. -/
inductive Behandlung where
  | physiotherapie
  | logopaedie
  | ergotherapie
  | psychologischeDiagnostik
  | klinischPsychologischeBehandlung
  | psychotherapie
  | heilmasseur
  deriving DecidableEq, Repr

/-- Was zur Behandlung vorliegt. -/
structure Nachweise where
  /-- Die behandelnde Person ist zu dieser Leistung berechtigt (§ 135 Abs 1 Z 1 bis 4). -/
  berechtigt : Bool
  verschreibung : Bool
  psychotherapeutischeZuweisung : Bool
  /-- Nummer der Behandlung im Abrechnungszeitraum (ab 1). -/
  nummer : Nat
  /-- Ärztliche Untersuchung (§ 2 Abs 2 Z 1 Ärztegesetz) nachgewiesen, die vor der zweiten Behandlung dieses
  Abrechnungszeitraums stattgefunden hat (vor oder nach der ersten). Eine spätere Untersuchung zählt nicht. -/
  untersuchtVorZweiter : Bool

/-- Klinisch-psychologische Behandlung gibt es erst seit 1. Jänner 2024. -/
def klinischAb : Datum := ⟨2024, 1, 1⟩

/-- Ist die Behandlung am Tag `tag` der ärztlichen Hilfe gleichgestellt? Physio-, Logo-, Ergotherapie und Heilmasseur nur auf
Verschreibung; Diagnostik auf Verschreibung oder Zuweisung; klinisch-psychologische Behandlung (seit 2024) und Psychotherapie nur mit
ärztlicher Untersuchung vor der zweiten Behandlung. Stets nur durch eine dazu berechtigte Person. `none` bei Nummer 0.
    @key 10008147/p135/abs1/satz2
    @key 10008147/p135/abs1/z1
    @key 10008147/p135/abs1/z2
    @key 10008147/p135/abs1/z3
    @key 10008147/p135/abs1/z4 -/
def gleichgestellt (b : Behandlung) (n : Nachweise) (tag : Datum) : Option Wertung :=
  if n.nummer = 0 then none
  else
    let untersuchung : Wertung := if n.untersuchtVorZweiter then ja else if n.nummer = 1 then offen else nein
    some (seit stichtag135 tag <| und (ofBool n.berechtigt) <| match b with
      | .physiotherapie => ofBool n.verschreibung
      | .logopaedie => ofBool n.verschreibung
      | .ergotherapie => ofBool n.verschreibung
      | .heilmasseur => ofBool n.verschreibung
      | .psychologischeDiagnostik => ofBool (n.verschreibung || n.psychotherapeutischeZuweisung)
      | .klinischPsychologischeBehandlung => if tag.lt klinischAb then nein else untersuchung
      | .psychotherapie => untersuchung)

theorem asvg_zweite_behandlung_ohne_untersuchung_nein :
    gleichgestellt .psychotherapie ⟨true, false, false, 2, false⟩ ⟨2026, 3, 2⟩ = some nein ∧
    gleichgestellt .psychotherapie ⟨true, false, false, 1, false⟩ ⟨2026, 3, 2⟩ = some offen ∧
    gleichgestellt .psychotherapie ⟨true, false, false, 2, true⟩ ⟨2026, 3, 2⟩ = some ja ∧
    gleichgestellt .klinischPsychologischeBehandlung ⟨true, false, false, 2, true⟩ ⟨2023, 12, 31⟩ = some nein ∧
    gleichgestellt .klinischPsychologischeBehandlung ⟨true, false, false, 2, true⟩ ⟨2024, 1, 1⟩ = some ja ∧
    gleichgestellt .physiotherapie ⟨true, false, true, 1, true⟩ ⟨2026, 3, 2⟩ = some nein ∧
    gleichgestellt .psychologischeDiagnostik ⟨true, false, true, 1, false⟩ ⟨2026, 3, 2⟩ = some ja ∧
    gleichgestellt .physiotherapie ⟨true, true, false, 1, false⟩ ⟨2019, 12, 31⟩ = some offen ∧
    gleichgestellt .physiotherapie ⟨true, true, false, 0, false⟩ ⟨2026, 3, 2⟩ = none ∧
    gleichgestellt .physiotherapie ⟨false, true, false, 1, false⟩ ⟨2026, 3, 2⟩ = some nein := by decide

/-- § 135 Abs 2 Satz 3: Zuzahlungen müssen in Ambulatorien, bei Vertragsärzten und Vertrags-Gruppenpraxen gleich hoch sein.
    @key 10008147/p135/abs2/satz3 -/
def zuzahlungenGleich (ambulatorium vertragsarzt gruppenpraxis : Nat) : Bool :=
  ambulatorium == vertragsarzt && vertragsarzt == gruppenpraxis

/-- § 135 Abs 3 Satz 2 mit § 31c: Service-Entgelt für die e-card im Jahr, in Cent; `befreit` sagt, ob eine Befreiung gilt.
    @key 10008147/p135/abs3/satz2 -/
def serviceEntgelt (jahr : Nat) (befreit : Bool) : Option Nat :=
  if befreit then some 0 else RezeptgebuehrAufwertung.serviceEntgeltCent jahr

theorem asvg_service_entgelt :
    serviceEntgelt 2026 false = some 2685 ∧ serviceEntgelt 2027 false = some 2810 ∧ serviceEntgelt 2026 true = some 0 ∧
    serviceEntgelt 2025 false = none ∧ zuzahlungenGleich 5 5 6 = false ∧ zuzahlungenGleich 5 5 5 = true := by decide

/-! ## Fahrtkosten und Transport -/

/-- Anlass der Fahrt. -/
inductive Anlass where
  | aerztlicheHilfe
  | jugendlichenuntersuchung
  | vorsorgeuntersuchung
  | volksgesundheit
  deriving DecidableEq, Repr

/-- Rechtsfolge des Ersatzes. -/
inductive Ersatz where
  | muss
  | kann
  | keiner
  deriving DecidableEq, Repr

/-- § 135 Abs 4 Satz 1 und 4; §§ 132a Abs 3, 132b Abs 5, 132c Abs 5: Bei ärztlicher Hilfe kann ersetzt werden, bei den
Untersuchungen und Maßnahmen ist zu ersetzen, jeweils nur bei nachgewiesener Inanspruchnahme.
    @key 10008147/p135/abs4/satz1
    @key 10008147/p135/abs4/satz4
    @key 10008147/p132a/abs3
    @key 10008147/p132b/abs5
    @key 10008147/p132c/abs5 -/
def fahrtkosten (a : Anlass) (inanspruchnahmeNachgewiesen : Bool) : Ersatz :=
  if !inanspruchnahmeNachgewiesen then .keiner
  else match a with
    | .aerztlicheHilfe => .kann
    | _ => .muss

theorem asvg_fahrtkosten_arzt_kann_vorsorge_muss (a : Anlass) :
    fahrtkosten a false = .keiner ∧ fahrtkosten .aerztlicheHilfe true = .kann ∧ fahrtkosten .vorsorgeuntersuchung true = .muss := by
  cases a <;> decide

/-- § 135 Abs 4 Satz 3: Begleitperson nur nach der Satzung und nur bei Kindern und gebrechlichen Personen.
    @key 10008147/p135/abs4/satz3 -/
def begleitperson (satzung kindOderGebrechlich : Wertung) : Wertung := und satzung kindOderGebrechlich

/-- § 135 Abs 5: Transport für gehunfähig Erkrankte nach der Satzung, medizinisch ärztlich bescheinigt; dann ‚kann‘.
    @key 10008147/p135/abs5 -/
def transportMoeglich (gehunfaehig satzung aerztlichBescheinigt : Wertung) : Wertung :=
  alle [gehunfaehig, satzung, aerztlichBescheinigt]

theorem asvg_transport_braucht_attest (g s : Wertung) : transportMoeglich g s nein = nein ∧ begleitperson nein g = nein := by
  cases g <;> cases s <;> decide +kernel

/-- § 135 Abs 6: 20 Prozent des Vertragshonorars bei Psychotherapie, zu zahlen an den Vertragspartner, wenn Gesamtverträge nach
§ 349 Abs 2 bestehen. `none`: Abs 6 ordnet keinen Beitrag an (kein Vertragspartner, etwa Wahltherapie, oder kein Gesamtvertrag);
was dann zu zahlen und zu erstatten ist, rechnet diese Funktion nicht.
    @key 10008147/p135/abs6 -/
def behandlungsbeitrag (beiVertragspartner gesamtvertrag : Bool) (vertragshonorarCent : Nat) : Option Nat :=
  if beiVertragspartner && gesamtvertrag then some (vertragshonorarCent * 20 / 100) else none

theorem asvg_behandlungsbeitrag_nur_mit_vertrag (h : Nat) :
    behandlungsbeitrag true false h = none ∧ behandlungsbeitrag false true h = none ∧
    behandlungsbeitrag true true 10000 = some 2000 := by
  simp [behandlungsbeitrag]

/-! ## §§ 131a, 131b: vertragsloser Zustand -/

/-- § 131a Satz 1: Vertragslos ist es, wenn Vertragspartner mangels Vertrag nicht zur Verfügung stehen oder nicht anwendbar sind.
    @key 10008147/p131a -/
def vertragslos (verfuegbar nichtAnwendbar : Wertung) : Wertung := oder (nicht verfuegbar) nichtAnwendbar

/-- § 131a: Erstattung in der Höhe, die vor dem vertragslosen Zustand für einen Wahlarzt zu leisten war, samt Erhöhung durch die
Satzung; nur für Behandlung außerhalb einer eigenen Einrichtung (`none` sonst). -/
def erstattung131a (ausserhalbEigenerEinrichtung : Bool) (betragVorher : Nat) (satzungErhoehung : Option Nat) : Option Nat :=
  if ausserhalbEigenerEinrichtung then some (betragVorher + satzungErhoehung.getD 0) else none

theorem asvg_vertragslos (b e : Nat) :
    vertragslos nein nein = ja ∧ vertragslos ja nein = nein ∧ vertragslos ja ja = ja ∧ erstattung131a true b none = some b ∧
    erstattung131a true b (some e) = some (b + e) ∧ erstattung131a false b (some e) = none := by
  simp [vertragslos, erstattung131a, oder, nicht]

/-- Folge bei fehlenden Verträgen mit anderen Partnern. -/
inductive Folge131b where
  /-- Kostenerstattung wie nach § 131a. -/
  | erstattungWie131a
  /-- Kostenzuschuss nach der Satzung (für die Berufsgruppe gab es noch nie Verträge). -/
  | zuschussNachSatzung
  deriving DecidableEq, Repr

/-- § 131b Abs 1: nur wenn andere Vertragspartner mangels Verträgen nicht zur Verfügung stehen (`none` sonst).
    @key 10008147/p131b/abs1/satz1 -/
def andereVertragspartner (fehlenMangelsVertrag nochNieVertraegeFuerBerufsgruppe : Bool) : Option Folge131b :=
  if !fehlenMangelsVertrag then none
  else some (if nochNieVertraegeFuerBerufsgruppe then .zuschussNachSatzung else .erstattungWie131a)

/-- § 131b Abs 2: Für ambulante punktförmige Tumorbestrahlung mit Protonen oder Kohlenstoffionen ist ein Zuschuss festzusetzen.
    @key 10008147/p131b/abs2/satz1 -/
def zuschussFestzusetzen (ambulant punktfoermig protonenOderKohlenstoffionen : Bool) : Bool :=
  ambulant && punktfoermig && protonenOderKohlenstoffionen

theorem asvg_tumorzuschuss_nur_ambulant (a b : Bool) :
    zuschussFestzusetzen false a b = false ∧ zuschussFestzusetzen true true true = true ∧
    andereVertragspartner true true = some .zuschussNachSatzung ∧ andereVertragspartner true false = some .erstattungWie131a ∧
    andereVertragspartner false b = none := by
  cases a <;> cases b <;> decide

/-! ## Weitere Grenzfälle -/

/-- Versicherungsfall am Tag nach dem Ende: Beide Lesarten der 26 Wochen fallen zusammen. -/
example : wirdGewaehrt .neuNachEnde ja ⟨2026, 3, 31⟩ none ⟨2026, 4, 1⟩ ⟨2026, 9, 29⟩ = ja ∧
    wirdGewaehrt .neuNachEnde ja ⟨2026, 3, 31⟩ none ⟨2026, 4, 1⟩ ⟨2026, 9, 30⟩ = nein ∧
    wirdGewaehrt .neuNachEnde ja ⟨2026, 3, 31⟩ none ⟨2026, 4, 20⟩ ⟨2026, 10, 18⟩ = offen := by decide +kernel

example : geschuldet nein ja nein = nein ∧ transportMoeglich nein ja ja = nein ∧
    gleichgestellt .physiotherapie ⟨true, true, false, 1, false⟩ ⟨2020, 1, 1⟩ = some ja := by decide +kernel

end AustrianLawLean.ASVG.Krankenbehandlung133
