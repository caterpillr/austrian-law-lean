import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorsorge: Jugendlichenuntersuchung, Vorsorge-Untersuchung und Impfungen (§§ 132, 132a, 132b, 132c ASVG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 132 (`NOR12093613`), § 132a
(`NOR40211066`), § 132b (`NOR40211067`), § 132c (`NOR40210917`).

Zitate:
* **§ 132 Satz 2 ASVG:** „Die Höhe der baren Leistungen darf 80 v. H. der dem Versicherten tatsächlich erwachsenen Kosten nicht
  überschreiten.“
* **§ 132a Abs 1 Satz 1 ASVG:** „Die Träger der Krankenversicherung haben die bei ihnen pflichtversicherten Jugendlichen zwecks
  Überwachung ihres Gesundheitszustandes jährlich mindestens einmal einer ärztlichen Untersuchung zu unterziehen.“
* **§ 132a Abs 2 ASVG:** „Als Jugendliche im Sinne des Abs. 1 gelten Personen nach Vollendung des 15. Lebensjahres, soweit sie aber das
  15. Lebensjahr vor Beendigung der allgemeinen Schulpflicht vollendet haben, nach dem Ablauf des letzten Schuljahres, alle diese,
  solange sie das 18. Lebensjahr noch nicht vollendet haben.“
* **§ 132b Abs 1 ASVG:** „Die Versicherten haben für sich und ihre Angehörigen (§ 123) Anspruch auf jährlich eine
  Vorsorge(Gesunden)untersuchung.“
* **§ 132b Abs 6 Satz 2 ASVG:** „Dies gilt nicht für Personen, für die aufgrund der Verordnung (EG) Nr. 883/2004 und/oder eines
  zwischenstaatlichen Abkommens ein anderer Staat für die Durchführung der Krankenversicherung zuständig ist.“
* **§ 132c Abs 3 Satz 6 ASVG:** „Die Durchführung einer Maßnahme nach Abs. 1 Z 4 gilt als Krankenbehandlung und ist Inhalt der
  Gesamtverträge (§ 342).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 28. Dezember 2026 (‚ASVG §132‘ und ‚§132a‘: 0 Treffer, § 132b: 3, § 132c: 2). VwGH und VfGH nicht abgefragt.
* **OGH RS0084674** (`ECLI:AT:OGH0002:1987:RS0084674`): »Die von der Krankenversicherung zu erbringende Leistung der Vorsorge für die Verhütung und Früherkennung von Krankheiten (§ 116 Abs 1 Z 1 ASVG), zu der gemäß § 117 Z 1 ASVG die Gesundenuntersuchung zählt, ist keine Krankenbehandlung«.

## Annahmen und Lesarten

* ‚Nach Vollendung des 15. Lebensjahres‘ und ‚solange sie das 18. noch nicht vollendet haben‘: ab dem 15. Geburtstag bis zum Tag vor
  dem 18. Geburtstag. Hat jemand das 15. Jahr vor dem Ende der Schulpflicht vollendet, erst ab dem Ablauf des letzten Schuljahres; das
  Datum gibt man an.
* Die Altersgrenzen und Untersuchungsziele der Vorsorge-Untersuchung legen Richtlinien des Dachverbandes fest; das Modul nennt sie nicht.
* Berührt ein Sachverhalt das Ausland: In der EU, im EWR und in der Schweiz geht die Verordnung (EG) Nr. 883/2004 vor, mit manchen
  Staaten bestehen Abkommen über soziale Sicherheit (Abs 6 Satz 2 nimmt darauf Bezug).

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p132a/abs1/satz2: Wer die Untersuchung durchführt; Organisation ohne eigene Voraussetzung.
* @nicht-modelliert 10008147/p132a/abs6: Meldung der Ergebnisse durch den Dachverband an Ministerien.
* @nicht-modelliert 10008147/p132b/abs2: Richtlinien des Dachverbandes und Organisation der Untersuchungen.
* @nicht-modelliert 10008147/p132b/abs4: Meldung der Ergebnisse an das Ministerium.
* @nicht-modelliert 10008147/p132b/abs6/satz3: Kostenersatz des Bundes an die Krankenversicherung.
* @nicht-modelliert 10008147/p132b/abs6/satz4: Pauschbetrag des Bundes.
* @nicht-modelliert 10008147/p132b/abs6/satz5: Aufteilung auf die Träger.
* @nicht-modelliert 10008147/p132b/abs6/satz6: Gleichstellung bei der Durchführung; ohne eigene Rechtsfolge für den Anspruch.
* @nicht-modelliert 10008147/p132c/abs2: Verordnungsermächtigung.
* @nicht-modelliert 10008147/p132c/abs3/satz3: Bedachtnahme auf andere Leistungen, ohne eigene Rechtsfolge.
* @nicht-modelliert 10008147/p132c/abs3/satz5: Verweis auf § 132b Abs 2 vorletzter Satz (Organisation).
* @nicht-modelliert 10008147/p132c/abs3/satz7: Verweis auf § 132b Abs 2 letzter Satz (Organisation).
* @nicht-modelliert 10008147/p132c/abs3/satz8: Abgabestellen für Impfstoffe (§§ 136 Abs 2, 350).
* @nicht-modelliert 10008147/p132c/abs3/satz9: § 136 Abs 4 gilt nicht; Regel zu Heilmitteln.
* @nicht-modelliert 10008147/p132c/abs4: Bekanntgabe von Ergebnissen.
* @nicht-modelliert 10008147/p132c/abs6/satz2: Anmerkung der RIS-Redaktion zur Novelle BGBl. I Nr. 100/2018, kein Gesetzestext.
* @nicht-modelliert 10008147/p132c/abs6/satz3: Teil derselben RIS-Anmerkung.
* @nicht-modelliert 10008147/p132c/abs6/satz4: Teil derselben RIS-Anmerkung.
-/

-- Modultabelle: §§ 132 bis 132c ASVG (Vorsorge, Jugendlichenuntersuchung, Impfungen), OGH RS0084674 | `asvg_jugendliche_ab_15_bis_18`, `asvg_vorsorge_auch_ohne_versicherung`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Vorsorge132

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Alle Voraussetzungen zugleich (`und` über die Liste). -/
private def alle (ws : List Wertung) : Wertung := ws.foldl und ja

/-! ## § 132: bare Leistungen -/

/-- § 132: Sieht die Satzung bare Leistungen für Versicherte über einem Verdienstbetrag vor, betragen sie höchstens 80 Prozent der
tatsächlichen Kosten; `none` ohne Satzung oder unter dem Betrag.
    @key 10008147/p132/t1 -/
def bareLeistungHoechstens (satzungBetrag : Option Nat) (verdienst kosten : Nat) : Option Nat :=
  match satzungBetrag with
  | some b => if b < verdienst then some (kosten * 80 / 100) else none
  | none => none

theorem asvg_bare_leistung_achtzig (b v k : Nat) (h : b < v) :
    bareLeistungHoechstens (some b) v k = some (k * 80 / 100) ∧ bareLeistungHoechstens none v k = none ∧
    bareLeistungHoechstens (some b) b k = none := by
  simp [bareLeistungHoechstens, h]

/-! ## § 132a: Jugendlichenuntersuchung -/

/-- § 132a Abs 2: Jugendliche sind Personen ab dem 15. Geburtstag (oder ab dem Ende des letzten Schuljahres, wenn das 15. Jahr
davor vollendet war) bis vor dem 18. Geburtstag.
    @key 10008147/p132a/abs2 -/
def jugendlich (geb tag : Datum) (schulende : Option Datum) : Bool :=
  Datum.vollendetAmAnfang geb tag 15 && !Datum.vollendetAmAnfang geb tag 18 &&
    (match schulende with
     | some s => if (Datum.geburtstag geb 15).lt s then s.lt tag else true
     | none => true)

/-- § 132a Abs 1: Anspruch auf die jährliche Untersuchung haben pflichtversicherte Jugendliche.
    @key 10008147/p132a/abs1/satz1 -/
def jugendlichenuntersuchung (pflichtversichert : Bool) (geb tag : Datum) (schulende : Option Datum) : Bool :=
  pflichtversichert && jugendlich geb tag schulende

/-- Am 15. Geburtstag (1. März 2026) ab diesem Tag, am Tag davor nicht; am 18. Geburtstag nicht mehr; wer vor Schulende 15 wird,
erst danach; ohne Pflichtversicherung nie. -/
theorem asvg_jugendliche_ab_15_bis_18 :
    jugendlich ⟨2011, 3, 1⟩ ⟨2026, 3, 1⟩ none = true ∧ jugendlich ⟨2011, 3, 1⟩ ⟨2026, 2, 28⟩ none = false ∧
    jugendlich ⟨2008, 3, 1⟩ ⟨2026, 2, 28⟩ none = true ∧ jugendlich ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ none = false ∧
    jugendlich ⟨2011, 3, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 7, 3⟩) = false ∧
    jugendlich ⟨2011, 3, 1⟩ ⟨2026, 7, 4⟩ (some ⟨2026, 7, 3⟩) = true ∧
    jugendlichenuntersuchung false ⟨2010, 3, 1⟩ ⟨2026, 6, 1⟩ none = false := by decide +kernel

/-! ## § 132b: Vorsorge-Untersuchung -/

/-- § 132b Abs 1 und 6: Wer hat Anspruch auf die jährliche Vorsorge-Untersuchung? Versicherte für sich und Angehörige; sonst
Personen mit Wohnsitz oder gewöhnlichem Aufenthalt im Inland, die weder aus einer anderen Versicherung noch von einer
Krankenfürsorgeeinrichtung Anspruch haben und für deren Krankenversicherung kein anderer Staat zuständig ist. Dasselbe gilt für die
Maßnahmen des § 132c (Abs 6).
    @key 10008147/p132b/abs1
    @key 10008147/p132b/abs6/satz1
    @key 10008147/p132b/abs6/satz2
    @key 10008147/p132c/abs6/satz1 -/
def vorsorge (versichertOderAngehoerig : Bool) (wohnsitzInland andererAnspruch krankenfuersorge andererStaatZustaendig : Wertung) :
    Wertung :=
  if versichertOderAngehoerig then ja
  else alle [wohnsitzInland, nicht andererAnspruch, nicht krankenfuersorge, nicht andererStaatZustaendig]

theorem asvg_vorsorge_auch_ohne_versicherung (w a k z : Wertung) :
    vorsorge true w a k z = ja ∧ vorsorge false ja nein nein nein = ja ∧ vorsorge false nein nein nein nein = nein ∧
    vorsorge false ja nein nein ja = nein := by
  cases w <;> cases a <;> cases k <;> cases z <;> decide

/-! ## § 132c: sonstige Maßnahmen -/

/-- § 132c Abs 1: die genannten Maßnahmen (‚insbesondere‘). -/
inductive Volksgesundheit where
  | humangenetisch
  | fsmeImpfung
  | sonstigeVordringliche
  | pandemieImpfung
  deriving DecidableEq, Repr

/-- § 132c Abs 3: Wer führt durch, wer bezuschusst? -/
inductive Durchfuehrung where
  /-- Die Träger der Krankenversicherung führen durch (Z 1 und Z 4). -/
  | traeger
  /-- Die Träger wirken durch Kostenzuschuss mit, soweit die Verordnung es überträgt (Z 2 und Z 3). -/
  | zuschuss
  deriving DecidableEq, Repr

/-- § 132c Abs 3 Satz 1 und 2.
    @key 10008147/p132c/abs1
    @key 10008147/p132c/abs3/satz1
    @key 10008147/p132c/abs3/satz2 -/
def durchfuehrung : Volksgesundheit → Durchfuehrung
  | .humangenetisch => .traeger
  | .pandemieImpfung => .traeger
  | .fsmeImpfung => .zuschuss
  | .sonstigeVordringliche => .zuschuss

/-- § 132c Abs 1 Z 4: Die Pandemieimpfung gibt es nur, während die WHO eine Influenzapandemie ausgerufen hat; die anderen
Maßnahmen hängen nicht davon ab.
    @key 10008147/p132c/abs1/z4 -/
def verfuegbar (m : Volksgesundheit) (whoPandemie : Wertung) : Wertung :=
  match m with
  | .pandemieImpfung => whoPandemie
  | _ => ja

/-- § 132c Abs 3 Satz 4 und 6: Nur die Pandemieimpfung gilt als Krankenbehandlung; die Höhe eines Zuschusses (Z 2 und Z 3) regelt
die Satzung.
    @key 10008147/p132c/abs3/satz4
    @key 10008147/p132c/abs3/satz6 -/
def alsKrankenbehandlung (m : Volksgesundheit) : Bool := m == .pandemieImpfung

theorem asvg_pandemie_nur_bei_who (w : Wertung) :
    verfuegbar .pandemieImpfung w = w ∧ verfuegbar .fsmeImpfung w = ja ∧ alsKrankenbehandlung .pandemieImpfung = true ∧
    alsKrankenbehandlung .fsmeImpfung = false := by
  cases w <;> decide

theorem asvg_fsme_nur_zuschuss : durchfuehrung .fsmeImpfung = .zuschuss ∧ durchfuehrung .pandemieImpfung = .traeger := by decide

/-! ## Weitere Grenzfälle -/

example : jugendlich ⟨2011, 3, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2025, 7, 1⟩) = true ∧
    jugendlich ⟨2011, 3, 1⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 3, 1⟩) = true ∧
    durchfuehrung .humangenetisch = .traeger ∧ durchfuehrung .sonstigeVordringliche = .zuschuss := by decide +kernel

end AustrianLawLean.ASVG.Vorsorge132
