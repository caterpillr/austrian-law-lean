import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Pflanzenschutzgesetz: Verwendung, Ausweis und Verlässlichkeit (§ 11 Abs 2, § 15 Abs 1 und 4, § 16 Abs 1, 4 und 8)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Pflanzenschutzgesetz (Gesetzesnummer `20001630`), LGBl. Nr. 11/2021, in Kraft seit
1. April 2021 (§ 33 Abs 1). Dokumentnummern: § 11 (`LVB40041454`), § 15 (`LVB40041458`), § 16 (`LVB40041459`). Die Novelle LGBl. Nr. 4/2022 hat diese
Paragraphen nicht geändert (§ 34 Abs 2 nennt nur Verfahren nach den §§ 13, 14, 28 und 29). Vorgängerrecht (LGBl. Nr. 58/2007 in der Fassung
LGBl. Nr. 41/2020) ist nicht modelliert; § 33 Abs 4 und 5 lassen alte Ausweise weiter gelten.

Zitate (wörtlich, Fassung vom 1. 4. 2021):
* **§ 11 Abs 2 Satz 2:** „Im Falle eines atypischen Auftretens oder Verdachts des Auftretens eines solchen Pflanzenschädlings, der sich in gefahrdrohender Weise vermehrt, sind sie verpflichtet, dies der Behörde ohne unnötigen Aufschub mündlich oder schriftlich zu melden.“
* **§ 15 Abs 1:** „Es dürfen nur Pflanzenschutzmittel verwendet werden, die zugelassen und im Pflanzenschutzmittelregister gemäß § 4 Abs. 2 des Pflanzenschutzmittelgesetzes 2011 eingetragen sind oder für die eine Zulassung in Notfallsituationen nach Abs. 2 erteilt wurde. Andere Pflanzenschutzmittel dürfen nur innerhalb der in bundes- oder unionsrechtlichen Vorschriften festgelegten Aufbrauchfristen verwendet werden.“
* **§ 15 Abs 4:** „Andere Personen als solche, die Pflanzenschutzmittel beruflich verwenden (§ 2 Abs. 2 lit. b), dürfen nur Pflanzenschutzmittel verwenden, die für den Haus- und Kleingartenbereich zugelassen sind und a) Pflanzenschutzmittel mit geringem Risiko gemäß Art. 47 der Verordnung (EG) 1107/2009 sind, oder b) ausschließlich Substanzen enthalten, die gemäß Anhang II der Verordnung (EG) 889/2008 […] zugelassen sind.“
* **§ 16 Abs 1:** „Personen, die Pflanzenschutzmittel beruflich verwenden, müssen über einen Pflanzenschutzmittelausweis nach Abs. 2 oder über eine in einem anderen Land oder Mitgliedstaat der Europäischen Union nach den dort geltenden Vorschriften ausgestellte Bescheinigung nach Art. 5 der Richtlinie 2009/128/EG verfügen.“
* **§ 16 Abs 4 lit a:** „von einem Gericht wegen eines Verbrechens oder eines Vergehens, das unter Gebrauch von Pflanzenschutzmitteln, Chemikalien, Pestiziden oder sonstigen giftigen Stoffen verübt wurde, verurteilt worden ist, sofern die Verurteilung nicht getilgt ist“
* **§ 16 Abs 4 lit b:** „mehr als ein Mal wegen einer Übertretung dieses Gesetzes oder von sonstigen pflanzenschutzmittel- oder chemikalienrechtlichen Vorschriften bestraft wurde und seit den einschlägigen Bestrafungen nicht mehr als fünf Jahre vergangen sind.“
* **§ 16 Abs 8:** „Die Teilnahme an einem Fortbildungskurs, einer gleichzuhaltenden Ausbildung bzw. einer anerkannten Fortbildungsmaßnahme darf zum Zeitpunkt der Antragstellung nicht länger als zwei Jahre zurückliegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

In Kraft seit 1. April 2021 (§ 33 Abs 1). Die Übergangsbestimmungen (§ 33 Abs 4 und 5) lassen Ausweise nach altem Recht und
Aus- und Fortbildungen nach altem Recht weiter gelten; für solche Fälle sagt das Modell nichts. Vor dem 1. 4. 2021 gilt das
alte Gesetz (nicht modelliert): `unzuverlaessigAm` gibt dafür `none` aus.

Zählweise (Annahme): Fristen von Jahren werden als Jahrestag gerechnet; fällt der Tag im Zielmonat nicht vor, gilt der
letzte Tag des Monats (`Datum.plusJahre`). Das Modell rechnet keine Verschiebung auf einen Werktag.

## Rechtsprechung

Abgefragt am 29. 12. 2026 im RIS (Norm ‚Pflanzenschutzgesetz Vlbg‘ beim Lvwg, ‚Pflanzenschutzgesetz‘ beim Vwgh): je 0 Treffer.

## Lesarten

* **§ 16 Abs 4 lit b, „seit den einschlägigen Bestrafungen“:** Der Satz sagt nicht, ob die Frist ab der ältesten oder ab
  der jüngsten Bestrafung läuft. Das Modell führt beide Lesarten: Nach der Lesart der ältesten Bestrafung ist die Verlässlichkeit
  ausgeschlossen, wenn seit ihr nicht mehr als fünf Jahre vergangen sind (`Strafregister.litB`); nach der Lesart der jüngsten
  Bestrafung schon, wenn seit ihr nicht mehr als fünf Jahre vergangen sind. Liegt der Tag zwischen beiden, ist das Ergebnis
  `offen`. Die Lesart der ältesten Bestrafung ist die der betroffenen Person günstigere: Ausschluss nur, wenn alle Bestrafungen innerhalb der Frist liegen.
* **§ 15 Abs 4 und § 16 Abs 1 nennen notwendige Bedingungen** („dürfen nur“, „müssen über … verfügen“). Ein Ergebnis
  „steht nicht entgegen“ sagt nur, dass diese Norm nicht im Weg steht; es sagt nicht, dass die Verwendung insgesamt erlaubt ist.

## Befunde

* **Meldepflicht (`meldepflicht11`):** Wer über Grundstück, Gebäude oder Transportmittel verfügt, muss ein atypisches Auftreten oder den
  Verdacht eines gefahrdrohend vermehrten Schädlings melden, wenn er nicht unter das EU-Pflanzengesundheitsrecht fällt.
* **Verwendung nur mit Zulassung (`Mittel.abs1`):** Ohne Zulassung im Register und ohne Notfallzulassung ist die Verwendung nur
  in der Aufbrauchfrist erlaubt. Ob eine Aufbrauchfrist läuft, ist Eingabe.
* **Haus- und Kleingarten (`Privat.abs4`):** Wer nicht beruflich spritzt, braucht ein Mittel mit Zulassung für den Haus- und
  Kleingartenbereich, das zusätzlich geringes Risiko hat oder nur Bio-Substanzen enthält. Der Abs 4 gilt nur für die nicht
  beruflich Verwendenden. Abs 1 gilt zusätzlich.
* **Ausweis mit Ausnahmen (`Berufsverwender.abs1`):** Ohne Ausweis ist die berufliche Verwendung nur in den zwei Fällen des
  Abs 1 lit a und b erlaubt, jeweils unter Anleitung. Ob diese Fälle vorliegen, ist Eingabe.
* **Drei oder mehr Bestrafungen:** Das Modell liest die zweitjüngste und die jüngste. Liegt die zweitjüngste in der Frist, sind es zwei
  Bestrafungen innerhalb von fünf Jahren, und der Grund liegt nach beiden Lesarten vor. Liegt nur die jüngste in der Frist, ist es `offen`.
* **Verlässlichkeit (`Strafregister.unzuverlaessig`):** Zwei Gründe, jeder kann allein genügen. Lit a verlangt eine gerichtliche
  Verurteilung wegen PSM-Delikten, die nicht getilgt ist. Lit b verlangt mindestens zwei einschlägige Bestrafungen und die
  Frist-Lesart; wo die Lesarten auseinandergehen, ist das Ergebnis `offen`.
* **Fortbildung nicht älter als zwei Jahre (`fortbildungAktuell`):** Am Tag der Antragstellung darf die Teilnahme nicht
  mehr als zwei Jahre zurückliegen. Das Modell rechnet mit dem Jahrestag und der Klemmregel (siehe Zählweise).

## Nicht modelliert

* **§ 15 Abs 2 (Notfallzulassung):** Die Entscheidung über die Notfallzulassung trifft die Behörde (Bescheid); das Modell
  nimmt sie als Tatsache entgegen.
* **§ 15 Abs 5 (Verordnung über Verwendungsbeschränkungen, Bienen, Lagerung, Geräte):** Verordnungsermächtigung; bis zu einer
  konkreten Verordnung kein Befund.
* **§ 16 Abs 2 und 3 (Voraussetzungen des Ausweises: Sachkunde, Verlässlichkeit, Nachweise):** Die Verlässlichkeit ist nur
  nach Abs 4 modelliert; die Nachweise nach Abs 3 sind Eingabe, nicht geprüft.
* **§ 16 Abs 4 lit a und b: Tilgung und Gewerbeberechtigung:** Die Tilgung nach dem Tilgungsgesetz wird nicht gerechnet; sie ist Eingabe.
* **§ 16 Abs 7, 9, 10 (Gültigkeitsdauer, Versagung, Entzug):** Die Dauer der Gültigkeit steht in einer Verordnung der Landesregierung,
  die nicht geprüft ist. Versagung und Entzug sind Bescheide.
* **§ 16 Abs 8 (Verlängerung):** Nur die Fristfrage ist modelliert; die Verlängerung selbst hängt an den Nachweisen nach § 17.
* **§ 17 (Kurse, Anerkennung von Ausbildungen, Fristen für Anpassungslehrgang und Eignungsprüfung):** Die Fristen des § 17 Abs 4 und 5
  laufen ab dem Bescheid und enden an einem Tag, für den die Verschiebung nach dem Verwaltungsverfahrensrecht noch nicht geprüft
  ist. Keine Berechnung hier.
* **§ 16 Abs 5 und 6 (Unionsbürger und Drittstaaten):** Nur das Höchstalter der Nachweise (drei Monate, `nachweisZeitgerecht`) ist
  geprüft.
* **§ 11 Abs 1, 3 und 4 (Halteverbot, Maßnahmen und Anordnungen):** Entscheidungen der Behörde.
* **§ 20 (Beratung):** Verweist auf § 16 Abs 1; die Verwendung nach diesem Satz ist nicht gesondert modelliert.

## Ausprobieren

Die Beispiele zeigen je Vorschrift einen Fall, der verboten ist, und einen, der nicht entgegensteht.
-/

namespace AustrianLawLean.VlbgPflSchG.Bewilligung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Ergebnis einer Vorschrift, die notwendige Bedingungen nennt („dürfen nur“, „müssen … verfügen“). `verboten`: die Vorschrift
    schließt die Verwendung aus. `stehtNichtEntgegen`: nur das; mehr sagt die Vorschrift nicht. `nichtErfasst`: die Vorschrift
    gilt für diese Person nicht. -/
inductive Ergebnis where
  | verboten
  | stehtNichtEntgegen
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Tatsachen zu einem Pflanzenschutzmittel nach § 15 Abs 1. -/
structure Mittel where
  /-- Zugelassen und im Pflanzenschutzmittelregister eingetragen (§ 15 Abs 1 erster Satz). -/
  zugelassenEingetragen : Bool
  /-- Notfallzulassung nach § 15 Abs 2 erteilt. -/
  notfallzulassung : Bool
  /-- Innerhalb einer bundes- oder unionsrechtlich festgelegten Aufbrauchfrist (§ 15 Abs 1 zweiter Satz). -/
  aufbrauchfrist : Bool
  deriving DecidableEq, Repr

/-- § 15 Abs 1: Verwendung nur bei Zulassung oder Notfallzulassung; andere Mittel nur in der Aufbrauchfrist.

@key 20001630/p15/abs1
@nicht-modelliert 20001630/p15/abs2: Notfallzulassung durch Bescheid; ihr Vorliegen ist Eingabe
@nicht-modelliert 20001630/p15/abs3: sachgemäße Verwendung und Grundsätze des integrierten Pflanzenschutzes: Verweis auf EU-Recht ohne Maß
@nicht-modelliert 20001630/p15/abs5: Verordnungsermächtigung; keine Verordnung geprüft -/
def Mittel.abs1 (m : Mittel) : Ergebnis :=
  if m.zugelassenEingetragen || m.notfallzulassung || m.aufbrauchfrist then .stehtNichtEntgegen else .verboten

/-- Das Verbot des § 15 Abs 1 greift genau dann, wenn keiner der drei Gründe vorliegt. -/
theorem mittel_verboten_genau (m : Mittel) :
    m.abs1 = .verboten ↔
      (m.zugelassenEingetragen = false ∧ m.notfallzulassung = false ∧ m.aufbrauchfrist = false) := by
  cases m with
  | mk z n a => cases z <;> cases n <;> cases a <;> decide

/-- Beispiel: ein nicht zugelassenes Mittel ohne Notfall und ohne Aufbrauchfrist ist verboten. -/
example : Mittel.abs1 ⟨false, false, false⟩ = .verboten := rfl

/-- Beispiel: ein Mittel in der Aufbrauchfrist steht nicht entgegen. -/
example : Mittel.abs1 ⟨false, false, true⟩ = .stehtNichtEntgegen := rfl

/-- Tatsachen zur Verwendung durch Personen, die nicht beruflich spritzen (§ 15 Abs 4). -/
structure Privat where
  /-- Beruflich verwendende Person (§ 2 Abs 2 lit b); dann gilt § 15 Abs 4 nicht. -/
  beruflich : Bool
  /-- Ein nur für die berufliche Verwendung zugelassenes Mittel: nach § 2 Abs 2 lit b gilt die Person dann als beruflich verwendend. -/
  beruflichZugelassen : Bool
  /-- Mittel für den Haus- und Kleingartenbereich zugelassen. -/
  zugelassenHausKleingarten : Bool
  /-- Geringes Risiko nach Art 47 der Verordnung (EG) 1107/2009 (lit a). -/
  geringesRisiko : Bool
  /-- Nur Substanzen nach Anhang II der Verordnung (EG) 889/2008 (lit b). -/
  nurBiosubstanzen : Bool
  deriving DecidableEq, Repr

/-- § 15 Abs 4: Haus- und Kleingartenzulassung und (lit a oder lit b). Die Bedingungen sind notwendig.

@key 20001630/p15/abs4 -/
def Privat.abs4 (p : Privat) : Ergebnis :=
  if p.beruflich || p.beruflichZugelassen then .nichtErfasst
  else if p.zugelassenHausKleingarten && (p.geringesRisiko || p.nurBiosubstanzen) then .stehtNichtEntgegen
  else .verboten

/-- Ein Ergebnis „steht nicht entgegen“ setzt die Zulassung für den Haus- und Kleingartenbereich voraus, und die Person
    darf nicht beruflich spritzen. -/
theorem privat_zulassung_notwendig (p : Privat) :
    p.abs4 = .stehtNichtEntgegen →
      p.zugelassenHausKleingarten = true ∧ p.beruflich = false ∧ p.beruflichZugelassen = false := by
  cases p with
  | mk b bz z g n => cases b <;> cases bz <;> cases z <;> cases g <;> cases n <;> decide

/-- Beispiel: Gartenmittel mit Zulassung und geringem Risiko steht nicht entgegen. -/
example : Privat.abs4 ⟨false, false, true, true, false⟩ = .stehtNichtEntgegen := rfl

/-- Beispiel: ein nur landwirtschaftlich zugelassenes Mittel ist für Private verboten. -/
example : Privat.abs4 ⟨false, false, false, true, true⟩ = .verboten := rfl

/-- Beispiel: beruflich Verwendende fallen nicht unter § 15 Abs 4. -/
example : Privat.abs4 ⟨true, false, false, false, false⟩ = .nichtErfasst := rfl

/-- Tatsachen zur beruflichen Verwendung (§ 16 Abs 1). -/
structure Berufsverwender where
  /-- Beruflich verwendende Person (§ 2 Abs 2 lit b). -/
  beruflich : Bool
  /-- Pflanzenschutzmittelausweis oder gleichwertige Bescheinigung nach § 16 Abs 1. -/
  ausweis : Bool
  /-- Ausbildungsverhältnis (§ 16 Abs 1 lit a). -/
  ausbildung : Bool
  /-- Unter Anleitung und Aufsicht einer Person mit Ausweis (lit a). -/
  anleitungUndAufsicht : Bool
  /-- Einzelpflanzenbehandlung im Grünland (lit b). -/
  einzelpflanzenGruenland : Bool
  /-- Mit handgehaltenen oder tragbaren Geräten (lit b). -/
  handgeraet : Bool
  /-- Unter Anleitung einer Person mit Ausweis (lit b). -/
  anleitung : Bool
  deriving DecidableEq, Repr

/-- § 16 Abs 1: Ausweis nötig, außer in den Fällen lit a und lit b (jeweils unter Anleitung).

@key 20001630/p16/abs1 -/
def Berufsverwender.abs1 (b : Berufsverwender) : Ergebnis :=
  let ausnahme := (b.ausbildung && b.anleitungUndAufsicht) ||
    (b.einzelpflanzenGruenland && b.handgeraet && b.anleitung)
  if !b.beruflich then .nichtErfasst
  else if b.ausweis || ausnahme then .stehtNichtEntgegen
  else .verboten

/-- Ohne Ausweis ist die berufliche Verwendung genau dann verboten, wenn keine Ausnahme des Abs 1 vorliegt. -/
theorem berufsverwender_ohne_ausweis (b : Berufsverwender) :
    b.beruflich = true → b.ausweis = false →
    (b.abs1 = .verboten ↔
      ¬ ((b.ausbildung = true ∧ b.anleitungUndAufsicht = true) ∨
        (b.einzelpflanzenGruenland = true ∧ b.handgeraet = true ∧ b.anleitung = true))) := by
  cases b with
  | mk be au ab an ei hg al =>
    cases be <;> cases au <;> cases ab <;> cases an <;> cases ei <;> cases hg <;> cases al <;> decide

/-- Beispiel: Ausbildung unter Anleitung und Aufsicht ohne Ausweis steht nicht entgegen. -/
example : Berufsverwender.abs1 ⟨true, false, true, true, false, false, false⟩ = .stehtNichtEntgegen := rfl

/-- Beispiel: ohne Ausweis und ohne Ausnahme ist die berufliche Verwendung verboten. -/
example : Berufsverwender.abs1 ⟨true, false, false, false, false, false, false⟩ = .verboten := rfl

/-- Tatsachen zur Verlässlichkeit (§ 16 Abs 4). -/
structure Strafregister where
  /-- Gerichtliche Verurteilung nach § 16 Abs 4 lit a, nicht getilgt. -/
  verurteiltNichtGetilgt : Bool
  /-- Anzahl der einschlägigen Bestrafungen nach § 16 Abs 4 lit b. -/
  anzahlBestrafungen : Nat
  /-- Tag der zweitjüngsten einschlägigen Bestrafung, bei genau zwei also der älteren (nur bei zwei oder mehr gelesen). -/
  zweitjuengste : Datum
  /-- Tag der jüngsten einschlägigen Bestrafung. -/
  juengste : Datum
  /-- Tag der Prüfung (Eingabe). -/
  heute : Datum

/-- Seit dem Tag `d` sind nicht mehr als fünf Jahre vergangen, wenn `heute` nicht nach `d` plus fünf Jahre liegt. -/
def fuenfJahreSeit (d heute : Datum) : Bool := Datum.le heute (d.plusJahre 5)

/-- Lit a: eine nicht getilgte gerichtliche Verurteilung schließt aus. -/
def Strafregister.litA (s : Strafregister) : Wertung :=
  if s.verurteiltNichtGetilgt then .ja else .nein

/-- Lit b mit zwei Lesarten: `ja`, wenn auch die zweitjüngste in der Frist liegt, `offen` wenn nur die jüngste innerhalb der Frist liegt,
    `nein` sonst; unter zwei Bestrafungen `nein`; `none` bei unmöglichen Daten (zweitjüngste nach jüngster, jüngste nach heute). -/
def Strafregister.litB (s : Strafregister) : Option Wertung :=
  if s.anzahlBestrafungen < 2 then some .nein
  else if !(Datum.le s.zweitjuengste s.juengste && Datum.le s.juengste s.heute) then none
  else if fuenfJahreSeit s.zweitjuengste s.heute then some .ja
  else if fuenfJahreSeit s.juengste s.heute then some .offen
  else some .nein

/-- Unzuverlässig (§ 16 Abs 2 lit b, Abs 4): `ja` heißt, der Grund liegt vor. `none` nur bei unmöglichen Daten, wenn nicht schon lit a entscheidet.

@key 20001630/p16/abs2/litb
@key 20001630/p16/abs4
@nicht-modelliert 20001630/p16/abs2/satz1: Ausstellung auf Antrag; geprüft werden nur die Voraussetzungen, die unten genannt sind
@nicht-modelliert 20001630/p16/abs2/lita: Kenntnisse nach Anhang I der Richtlinie 2009/128/EG: Nachweise nach Abs 3, die Tatsachen sind
@nicht-modelliert 20001630/p16/abs3: Liste der Nachweise; ob einer vorliegt, ist eine Tatsache
@nicht-modelliert 20001630/p16/abs5/satz1: Pflicht der Behörde, eine Auskunft einzuholen
@nicht-modelliert 20001630/p16/abs5/satz2: Anerkennung ausländischer Nachweise durch die Behörde
@nicht-modelliert 20001630/p16/abs5/satz3: Ersatz durch eidesstattliche Erklärung im Ausland: Verfahrensfrage der Beweise
@nicht-modelliert 20001630/p16/abs6: sinngemäße Geltung für Drittstaaten nach Berufsqualifikationsrecht, nicht gelesen
@nicht-modelliert 20001630/p16/abs7: Gültigkeitsdauer nach einer Verordnung, die nicht geprüft ist
@nicht-modelliert 20001630/p16/abs8/satz1: Verlängerung auf Antrag; die Frist des Satzes 2 ist in `fortbildungAktuell` geprüft, die Teilnahme ist Tatsache
@nicht-modelliert 20001630/p16/abs9: Versagung durch Bescheid
@nicht-modelliert 20001630/p16/abs10: Entziehung durch Bescheid
@nicht-modelliert 20001630/p16/abs11: Verordnungsermächtigung zu Inhalt und Form des Ausweises -/
def Strafregister.unzuverlaessig (s : Strafregister) : Option Wertung :=
  if s.verurteiltNichtGetilgt then some .ja else s.litB

/-- Eine Verurteilung allein genügt für den Ausschluss (lit a), auch ohne Bestrafungen nach lit b. -/
example : Strafregister.unzuverlaessig ⟨true, 0, ⟨2024, 1, 1⟩, ⟨2024, 1, 1⟩, ⟨2026, 12, 29⟩⟩ = some .ja := by
  decide

/-- Beispiel: Die Lesarten gehen auseinander (jüngste innerhalb, zweitjüngste außerhalb der Frist): offen. -/
example : Strafregister.unzuverlaessig ⟨false, 2, ⟨2021, 6, 1⟩, ⟨2025, 6, 1⟩, ⟨2026, 12, 29⟩⟩ = some .offen := by
  decide

/-- Beispiel: beide Bestrafungen liegen über fünf Jahre zurück: nicht unzuverlässig. -/
example : Strafregister.unzuverlaessig ⟨false, 2, ⟨2015, 1, 1⟩, ⟨2019, 1, 1⟩, ⟨2026, 12, 29⟩⟩ = some .nein := by
  decide

/-- Beispiel: die zweitjüngste Bestrafung innerhalb der Frist: ausgeschlossen. -/
example : Strafregister.unzuverlaessig ⟨false, 2, ⟨2022, 1, 10⟩, ⟨2024, 6, 1⟩, ⟨2026, 12, 29⟩⟩ = some .ja := by
  decide

/-- Beispiel: die älteste Bestrafung ist nach der jüngsten (unmögliche Eingabe): keine Antwort. -/
example : Strafregister.unzuverlaessig ⟨false, 2, ⟨2025, 1, 1⟩, ⟨2020, 1, 1⟩, ⟨2026, 12, 29⟩⟩ = none := by
  decide

/-- Die Verlässlichkeit am Tag `stichtag`: vor dem Geltungsbeginn 1. 4. 2021 nichts (das alte Gesetz ist nicht modelliert). -/
def unzuverlaessigAm (stichtag : Datum) (s : Strafregister) : Option (Option Wertung) :=
  if Datum.le ⟨2021, 4, 1⟩ stichtag then some s.unzuverlaessig else none

/-- Vor dem Geltungsbeginn wird nichts entschieden. -/
example : unzuverlaessigAm ⟨2021, 3, 31⟩ ⟨false, 2, ⟨2020, 1, 1⟩, ⟨2020, 6, 1⟩, ⟨2026, 12, 29⟩⟩ = none := by
  decide

/-- § 11 Abs 2 Satz 2: Meldepflicht der Eigentümer und sonstigen Verfügungsberechtigten von Grundstücken, Baulichkeiten und
    Transportmitteln (`verfuegungsberechtigt`) für Schädlinge, die nicht unter den 1. Unterabschnitt fallen (`ersterUnterabschnitt`,
    das EU-Regime). Verlangt werden ein atypisches Auftreten oder der Verdacht des Auftretens (`atypischOderVerdacht`) und eine
    gefahrdrohende Vermehrung (`gefahrdrohend`). `none` vor dem Geltungsbeginn.

@key 20001630/p11/abs2/satz2

@nicht-modelliert 20001630/p11/abs1: Halteverbot mit Bewilligung auf Antrag für Züchtung und Forschung: Behördenentscheidung nach Wertungen
@nicht-modelliert 20001630/p11/abs2/satz1: Überwachungspflicht ohne Maß und ohne Frist
@nicht-modelliert 20001630/p11/abs3: Maßnahmen, die die Behörde anordnen kann: Ermessen
@nicht-modelliert 20001630/p11/abs4: Form der Anordnungen (Bescheid oder Verordnung) und Anhörung: Verfahren der Behörde -/
def meldepflicht11 (stichtag : Datum) (verfuegungsberechtigt ersterUnterabschnitt : Bool)
    (atypischOderVerdacht gefahrdrohend : Wertung) : Option Wertung :=
  if Datum.le ⟨2021, 4, 1⟩ stichtag then
    some (if !verfuegungsberechtigt || ersterUnterabschnitt then .nein else Wertung.und atypischOderVerdacht gefahrdrohend)
  else none

example : meldepflicht11 ⟨2027, 1, 12⟩ true false .ja .ja = some .ja ∧ meldepflicht11 ⟨2027, 1, 12⟩ false false .ja .ja = some .nein ∧
    meldepflicht11 ⟨2027, 1, 12⟩ true true .ja .ja = some .nein ∧ meldepflicht11 ⟨2027, 1, 12⟩ true false .ja .nein = some .nein ∧
    meldepflicht11 ⟨2027, 1, 12⟩ true false .offen .ja = some .offen ∧ meldepflicht11 ⟨2021, 4, 1⟩ true false .ja .ja = some .ja ∧
    meldepflicht11 ⟨2021, 3, 31⟩ true false .ja .ja = none := by decide

example : meldepflicht11 ⟨2027, 1, 12⟩ true false .nein .ja = some .nein := by decide

/-- § 16 Abs 5 Satz 4: Die Nachweise zur Verlässlichkeit dürfen bei der Vorlage nicht älter als drei Monate sein. Die Zählweise
    ist die der Jahresfristen (`Datum.plusMonate`); ein Nachweis mit einem Datum nach der Vorlage zählt nicht.

@key 20001630/p16/abs5/satz4 -/
def nachweisZeitgerecht (ausgestellt vorgelegt : Datum) : Bool :=
  Datum.le ausgestellt vorgelegt && Datum.le vorgelegt (ausgestellt.plusMonate 3)

example : nachweisZeitgerecht ⟨2027, 1, 10⟩ ⟨2027, 4, 10⟩ = true ∧ nachweisZeitgerecht ⟨2027, 1, 10⟩ ⟨2027, 4, 11⟩ = false ∧
    nachweisZeitgerecht ⟨2027, 1, 10⟩ ⟨2027, 1, 9⟩ = false := by decide

example : nachweisZeitgerecht ⟨2027, 1, 10⟩ ⟨2027, 1, 10⟩ = true := by decide

/-- Die Fortbildung ist aktuell, wenn der Antrag nicht nach dem Tag der Teilnahme plus zwei Jahre liegt (§ 16 Abs 8).

@key 20001630/p16/abs8/satz2 -/
def fortbildungAktuell (teilnahme antrag : Datum) : Bool :=
  Datum.le teilnahme antrag && Datum.le antrag (teilnahme.plusJahre 2)

/-- Ein Kurs nach dem Antrag ist unmöglich und zählt nicht als aktuell. -/
example : fortbildungAktuell ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = false := by decide

/-- Beispiel: Schaltjahr. Teilnahme am 29. 2. 2024, Antrag am 28. 2. 2026 (Klemmregel): noch aktuell; am 1. 3. 2026 nicht mehr. -/
example : fortbildungAktuell ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩ = true ∧
    fortbildungAktuell ⟨2024, 2, 29⟩ ⟨2026, 3, 1⟩ = false := by
  decide

end AustrianLawLean.VlbgPflSchG.Bewilligung
