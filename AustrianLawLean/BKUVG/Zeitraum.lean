import AustrianLawLean.BKUVG.Pflichtversicherung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Beamten-Kranken- und Unfallversicherung: Beginn, Ende und Unterbrechung der Versicherung (§§ 5 bis 7 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 5 (`NOR40262631`), § 6 (`NOR40262635`), § 7 (`NOR40178543`).

Zitate:
* **§ 5 Abs 1 Eingang:** „Die Versicherung beginnt, unabhängig von der Erstattung der Anmeldung,“
* **§ 5 Abs 2:** „Die Aufnahme in ein öffentlich-rechtliches Dienstverhältnis im Anschluß an eine Pflichtversicherung nach dem Allgemeinen Sozialversicherungsgesetz wird hinsichtlich der Kranken- und Unfallversicherung mit dem Tag des Dienstantrittes wirksam.“
* **§ 5 Abs 3:** „beginnt die Versicherung mit dem dem Wegfall des Ausnahme(Unterbrechungs)grundes folgenden Tag.“ „Abweichend davon beginnt die Versicherung nach Wegfall des Ausnahmegrundes nach § 2 Abs. 1 Z 5 mit dem Tag des Wegfalles dieses Ausnahmegrundes.“
* **§ 6 Abs 2:** „Die Unfallversicherung endet bei den in § 1 Abs. 1 Z. 1 und 2 genannten Versicherten überdies mit dem Tag des Wirksamwerdens der Versetzung oder des Übertrittes in den Ruhestand.“
* **§ 6 Abs 4:** „endet die Versicherung bei den in § 1 Abs. 1 Z 17 genannten Versicherten erst mit dem Ende des Entgeltanspruches,“
* **§ 6 Abs 5:** „endet die Krankenversicherung mit Ablauf des Kalendermonates, in dem dieser Ausnahmegrund eingetreten ist.“ „Tritt der Ausnahmegrund am ersten eines Kalendermonates ein, endet die Krankenversicherung mit Ablauf des vorhergehenden Kalendermonates.“
* **§ 7 Abs 1:** „Die Versicherung wird für die Zeit eines Urlaubes gegen Einstellung der Bezüge (Karenzurlaub) unterbrochen.“
* **§ 7 Abs 2 Z 1 bis 3:** „sofern der Urlaub die Dauer eines Monates nicht überschreitet;“ „längstens bis zur Vollendung des zweiten Lebensjahres des Kindes“ „wenn der Versicherte die Aufrechterhaltung der Krankenversicherung innerhalb von sechs Wochen ab dem Zeitpunkt beantragt, ab dem sonst die Unterbrechung eintreten würde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu `"B-KUVG §5"`, `"§6"` und `"§7"` beim Obersten Gerichtshof und beim Verwaltungsgerichtshof: keine Treffer.

## Spannungen

**Wortlautfragen (nicht entschieden):**
* § 6 Abs 4 sagt „erst mit dem Ende des Entgeltanspruches“, wenn dieses nicht mit dem Ende des Dienstverhältnisses zusammenfällt. Das Modell nimmt in diesem Fall immer das Ende des Entgeltanspruches, auch wenn es früher liegt.
* § 7 Abs 2 Z 3 nennt keinen Rahmen für die Frist von sechs Wochen. Fällt ihr Ende auf ein Wochenende oder einen Feiertag, bleibt die Rechtzeitigkeit zwischen dem rechnerischen und dem nächsten Werktag offen.

## Befunde

* **Wer geringfügig wird, verliert die Krankenversicherung erst mit Monatsende, am Monatsersten aber schon mit dem Vortag (`bkuvg_ende_geringfuegig`).**
* **Nach dem Wegfall eines Ausnahmegrundes beginnt die Versicherung am Folgetag, nach dem Wegfall der Geringfügigkeit am selben Tag (`bkuvg_wiederbeginn`).**
* **Ein Karenzurlaub bis zu einem Monat unterbricht die Krankenversicherung nicht, wohl aber die Unfallversicherung (`bkuvg_karenz_ein_monat`).**

## Annahmen

* „Dauer eines Monates“: Der Urlaub überschreitet sie nicht, wenn er spätestens am Tag vor dem gleichen Tag des Folgemonats endet.
* Die „Vollendung des zweiten Lebensjahres“ tritt mit Beginn des zweiten Geburtstags ein: die Karenz erhält die Versicherung bis zum Vortag.
* Die sechs Wochen sind 42 Tage ab dem Tag, an dem die Unterbrechung eintreten würde.
* Für Personen nach § 4 (Verordnungsweg) sind Beginn und Ende eine eigene Funktion, weil sie keine Ziffer des § 1 haben.

## Nicht modelliert

* Die Unterbrechung von Fristen in der COVID-19-Pandemie 2020 (abgelaufen).
* Welcher Tag bei den Ereignissen genau anzusetzen ist (Dienstvertrag, Bestellung, Bescheid): Eingabe.
* Das Ruhen und die Weitergewährung einer Entschädigung oder eines Bezuges: Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 bis 7 B-KUVG (Beginn, Ende, Unterbrechung der Versicherung) | `bkuvg_ende_geringfuegig`, `bkuvg_wiederbeginn`, `bkuvg_karenz_ein_monat`, `bkuvg_beginn_ereignis`, `bkuvg_ende_ziffern`

namespace AustrianLawLean.BKUVG.Zeitraum

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.BKUVG.Pflichtversicherung

/-- Der Tag, mit dem die Versicherung nach § 5 Abs 1 beginnt. -/
inductive Ereignis where
  /-- Aufnahme in das Dienstverhältnis (Z 1). -/
  | aufnahme
  /-- Zuweisung zur Dienstleistung (Z 14 lit a). -/
  | zuweisung
  /-- Begründung des Arbeitsverhältnisses (Z 21, Z 39). -/
  | begruendungArbeitsverhaeltnis
  /-- Eintritt der Unkündbarkeit (Z 5). -/
  | unkuendbarkeit
  /-- Entstehen des Anspruchs auf Pension, Übergangs- oder Rehabilitationsgeld. -/
  | anspruchEntsteht
  /-- Wirksamkeit der Bestellung. -/
  | bestellung
  /-- Ab dem das Kinderbetreuungsgeld gebührt (oder nur wegen § 6 Abs 1 Z 1 KBGG ruht). -/
  | kinderbetreuungsgeld
  /-- Ab dem der Familienzeitbonus gebührt. -/
  | familienzeitbonus
  /-- Beginn des Lehrverhältnisses. -/
  | lehrbeginn
  /-- Beginn der Beschäftigung, bei Bescheid nach § 410 Abs 1 Z 8 ASVG dessen Erlassung (Abs 6). -/
  | beschaeftigungOderBescheid
  /-- Ab dem das Sonderwochengeld gebührt. -/
  | sonderwochengeld
  /-- § 5 nennt den Tatbestand nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 5 Abs 1: Welches Ereignis den Beginn bestimmt.
    @key p5/abs1/satz1 @key p5/abs1/z1 @key p5/abs1/z2 @key p5/abs1/z3 @key p5/abs1/z4 @key p5/abs1/z6 @key p5/abs1/z7
    @key p5/abs1/z8 @key p5/abs1/z8a @key p5/abs1/z9 @key p5/abs1/z10 -/
def beginnEreignis (nr : Nr) : Ereignis :=
  if [.z 1, .z 2, .z 3, .z 4, .z 17, .z 22, .z 25, .z 26, .z 27, .z 28, .z 31, .z 32, .z 33, .z34ab, .z 35, .z 37].contains nr then .aufnahme
  else if nr == .z14a then .zuweisung
  else if nr == .z 21 || nr == .z 39 then .begruendungArbeitsverhaeltnis
  else if nr == .z 5 then .unkuendbarkeit
  else if [.z 7, .z 12, .z14b, .z 18, .z 29, .z 30, .z34c, .z 36].contains nr then .anspruchEntsteht
  else if [.z 6, .z 8, .z 9, .z 10, .z 11, .z 13, .z 15, .z 16, .z 19, .z 23].contains nr then .bestellung
  else if nr == .z 20 then .kinderbetreuungsgeld
  else if nr == .z 24 then .familienzeitbonus
  else if nr == .z 38 then .lehrbeginn
  else if nr == .abs6 then .beschaeftigungOderBescheid
  else if nr == .z 40 then .sonderwochengeld
  else .nichtGeregelt

/-- § 5 Abs 1 Z 5: Bei nach § 4 einbezogenen Personen beginnt die Versicherung mit der Aufnahme oder dem Anspruch, frühestens mit dem Wirksamkeitsbeginn der Verordnung.
    @key p5/abs1/z5 -/
def beginnVerordnung (ereignis wirksamkeit : Datum) : Datum := if ereignis.lt wirksamkeit then wirksamkeit else ereignis

/-- § 5 Abs 2: Öffentlich-rechtlich im Anschluss an ASVG-Pflichtversicherung: Wirksam mit Dienstantritt.
    @key p5/abs2 -/
def beginnOeffentlich (aufnahme dienstantritt : Datum) (anschlussAnAsvg : Bool) : Datum :=
  if anschlussAnAsvg then dienstantritt else aufnahme

/-- § 5 Abs 3: Beginn nach Wegfall eines Ausnahme- oder Unterbrechungsgrundes; `geringfuegigkeit`: der Grund war § 2 Abs 1 Z 5.
    @key p5/abs3/satz1 @key p5/abs3/satz2 -/
def beginnNachWegfall (wegfall : Datum) (geringfuegigkeit : Bool) : Datum := if geringfuegigkeit then wegfall else wegfall.folgetag

/-- Der letzte Tag des Kalendermonats. -/
def monatsletzter (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- Der letzte Tag des Vormonats. -/
def vormonatsletzter (d : Datum) : Datum := Datum.vortag ⟨d.jahr, d.monat, 1⟩

/-- Die Tatsachen zum Ende der Versicherung (§ 6). -/
structure Ende where
  /-- Tatbestand nach § 1. -/
  nr : Nr
  /-- Ende des Dienstverhältnisses, der Dienstleistung, der Tätigkeit, des Lehr- oder Beschäftigungsverhältnisses oder der letzte Tag, für den das Geld gebührt. -/
  ende : Datum
  /-- Z 17: Ende des Entgeltanspruchs. -/
  entgeltEnde : Datum
  /-- Z 8 bis 11: Auf Grund der Tätigkeit wird noch eine Entschädigung gewährt bis zu diesem Tag (nur Abs 3 Satz 1). -/
  entschaedigungBis : Datum
  /-- Ob Abs 3 Satz 1 greift. -/
  entschaedigungWeiter : Bool
  /-- Z 8 und 9: Ab Beginn des Folgemonats gebühren ihnen oder Hinterbliebenen Ruhe- oder Versorgungsbezüge. -/
  ruhebezugAbFolgemonat : Bool

/-- § 6 Abs 1, 3 und 4: Der Tag, mit dem die Versicherung endet; `none`, wenn § 6 für den Tatbestand nichts sagt.
    Bei den Pensionsziffern ist `ende` der letzte Tag, für den gezahlt wird; die Versicherung endet mit dem Monatsende.
    @key p6/abs1/satz1 @key p6/abs1/z1 @key p6/abs1/z2 @key p6/abs1/z3 @key p6/abs1/z5 @key p6/abs1/z6 @key p6/abs1/z7
    @key p6/abs1/z8 @key p6/abs1/z9 @key p6/abs3/satz1 @key p6/abs3/satz2 @key p6/abs4 -/
def endeVersicherung (f : Ende) : Option Datum :=
  if f.nr == .z 17 then some f.entgeltEnde
  else if [.z 1, .z 2, .z 3, .z 4, .z 5, .z 21, .z 22, .z 25, .z 26, .z 27, .z 28, .z 31, .z 32, .z 33, .z34ab, .z 35, .z 37, .z 39, .z14a].contains f.nr then
    some f.ende
  else if [.z 7, .z 12, .z14b, .z 18, .z 29, .z 30, .z34c, .z 36].contains f.nr then some (monatsletzter f.ende)
  else if [.z 6, .z 13, .z 15, .z 16, .z 19, .z 23].contains f.nr then some f.ende
  else if [.z 8, .z 9, .z 10, .z 11].contains f.nr then
    let basis := if f.entschaedigungWeiter then f.entschaedigungBis else f.ende
    if (f.nr == .z 8 || f.nr == .z 9) && f.ruhebezugAbFolgemonat then some (monatsletzter basis) else some basis
  else if [.z 20, .z 24, .z 38, .abs6, .z 40].contains f.nr then some f.ende
  else none

/-- § 6 Abs 1 Z 4: Nach § 4 einbezogene Personen: Ende des Dienstverhältnisses, bei Ruhebezug Ende des Monats der letzten Auszahlung.
    @key p6/abs1/z4 -/
def endeVerordnung (ruhebezug : Bool) (ende : Datum) : Datum := if ruhebezug then monatsletzter ende else ende

/-- § 6 Abs 2: Unfallversicherung: Bei Z 1 und 2 endet sie überdies mit dem Wirksamwerden der Versetzung oder des Übertritts in den Ruhestand.
    @key p6/abs2 -/
def endeUnfall (f : Ende) (ruhestand : Option Datum) : Option Datum :=
  match endeVersicherung f, ruhestand with
  | some e, some r => if (f.nr == .z 1 || f.nr == .z 2) && r.lt e then some r else some e
  | e, _ => e

/-- § 6 Abs 5: Ende der Krankenversicherung, wenn Geringfügigkeit eintritt.
    @key p6/abs5/satz1 @key p6/abs5/satz2 -/
def endeGeringfuegig (eintritt : Datum) : Datum := if eintritt.tag = 1 then vormonatsletzter eintritt else monatsletzter eintritt

/-- Die Tatsachen zum Karenzurlaub (§ 7). -/
structure Karenz where
  /-- Erster Tag des Urlaubs gegen Einstellung der Bezüge. -/
  beginn : Datum
  /-- Letzter Tag. -/
  ende : Datum
  /-- Karenz nach MSchG oder VKG (Z 2), aufgeschobener Karenzurlaub oder Frühkarenzurlaub. -/
  elternkarenz : Bool
  /-- Aufgeschobener Karenzurlaub nach § 15b MSchG oder § 4 VKG oder Frühkarenzurlaub (dafür gilt die Altersgrenze nicht). -/
  aufgeschobenOderFruehkarenz : Bool
  /-- Geburtstag des Kindes. -/
  geburtKind : Datum
  /-- Es besteht eine Pflichtversicherung aufgrund eines Kinderbetreuungsgeldbezuges. -/
  kbgPflichtversichert : Bool
  /-- Die Person nimmt an beruflichen Aus- und Fortbildungsveranstaltungen teil, die das Fortkommen fördern können. -/
  fortbildung : Bool

/-- § 7 Abs 2 Z 1: Der Urlaub überschreitet die Dauer eines Monats nicht. -/
def bisEinMonat (k : Karenz) : Bool := k.ende.lt (k.beginn.plusMonate 1)

/-- § 7 Abs 2 Z 2 am Tag `tag`.
    @key p7/abs2/z2 -/
def elternkarenzErhaelt (k : Karenz) (tag : Datum) : Bool :=
  (k.aufgeschobenOderFruehkarenz || (k.elternkarenz && tag.lt (k.geburtKind.plusJahre 2))) && !k.kbgPflichtversichert

/-- § 7 Abs 2 Z 3: Rechtzeitigkeit des Antrags auf Aufrechterhaltung: sechs Wochen ab dem Beginn der Unterbrechung.
    @key p7/abs2/z3 -/
def antragAufrechterhaltung (unterbrechungAb antrag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (unterbrechungAb.plusTage 42) antrag

/-- § 7 Abs 1 und 2: Unterbricht der Urlaub die Krankenversicherung am Tag `tag`? `antrag` ist die Rechtzeitigkeit eines Antrags nach Z 3 (`nein`, wenn keiner gestellt ist).
    @key p7/abs1 @key p7/abs2/satz1 @key p7/abs2/z1 -/
def kvUnterbrochen (k : Karenz) (tag : Datum) (antrag : Wertung) : Wertung :=
  if bisEinMonat k || elternkarenzErhaelt k tag then nein else nicht antrag

/-- § 7 Abs 1 und 3: Unterbricht der Urlaub die Unfallversicherung? Nur eine Fortbildung während Karenz oder Frühkarenzurlaub hält sie aufrecht.
    @key p7/abs3 -/
def uvUnterbrochen (k : Karenz) : Bool := !((k.elternkarenz || k.aufgeschobenOderFruehkarenz) && k.fortbildung)

/-- Ausgangsfall der Beispiele: Karenzurlaub von 1. März bis 30. Juni 2027 ohne besonderen Grund. -/
def beispielKarenz : Karenz :=
  { beginn := ⟨2027, 3, 1⟩, ende := ⟨2027, 6, 30⟩, elternkarenz := false, aufgeschobenOderFruehkarenz := false,
    geburtKind := ⟨2025, 7, 1⟩, kbgPflichtversichert := false, fortbildung := false }

/-- Ausgangsfall für das Ende: Dienstverhältnis endet am 15. Mai 2027. -/
def beispielEnde : Ende :=
  { nr := .z 1, ende := ⟨2027, 5, 15⟩, entgeltEnde := ⟨2027, 6, 15⟩, entschaedigungBis := ⟨2027, 8, 20⟩, entschaedigungWeiter := false,
    ruhebezugAbFolgemonat := false }

/-- Befund: Die Geringfügigkeit beendet die Krankenversicherung mit Monatsende, am Monatsersten mit dem Vormonatsende. -/
theorem bkuvg_ende_geringfuegig :
    endeGeringfuegig ⟨2027, 3, 2⟩ = ⟨2027, 3, 31⟩ ∧ endeGeringfuegig ⟨2027, 3, 1⟩ = ⟨2027, 2, 28⟩ ∧
    endeGeringfuegig ⟨2028, 3, 1⟩ = ⟨2028, 2, 29⟩ ∧ endeGeringfuegig ⟨2027, 1, 1⟩ = ⟨2026, 12, 31⟩ := by decide +kernel

/-- Befund: Nach dem Wegfall beginnt die Versicherung am Folgetag, nach Wegfall der Geringfügigkeit am selben Tag. -/
theorem bkuvg_wiederbeginn :
    beginnNachWegfall ⟨2026, 12, 31⟩ false = ⟨2027, 1, 1⟩ ∧ beginnNachWegfall ⟨2026, 12, 31⟩ true = ⟨2026, 12, 31⟩ ∧
    beginnOeffentlich ⟨2027, 2, 1⟩ ⟨2027, 2, 8⟩ true = ⟨2027, 2, 8⟩ ∧ beginnOeffentlich ⟨2027, 2, 1⟩ ⟨2027, 2, 8⟩ false = ⟨2027, 2, 1⟩ ∧
    beginnVerordnung ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧ beginnVerordnung ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ = ⟨2027, 4, 1⟩ := by decide +kernel

/-- Befund: Das Beginn-Ereignis je Tatbestand; ein Tatbestand, den § 5 nicht nennt, ist nicht geregelt. -/
theorem bkuvg_beginn_ereignis :
    beginnEreignis (.z 1) = .aufnahme ∧ beginnEreignis .z14a = .zuweisung ∧ beginnEreignis (.z 5) = .unkuendbarkeit ∧
    beginnEreignis (.z 21) = .begruendungArbeitsverhaeltnis ∧ beginnEreignis (.z 39) = .begruendungArbeitsverhaeltnis ∧
    beginnEreignis (.z 7) = .anspruchEntsteht ∧ beginnEreignis (.z 8) = .bestellung ∧ beginnEreignis (.z 20) = .kinderbetreuungsgeld ∧
    beginnEreignis (.z 24) = .familienzeitbonus ∧ beginnEreignis (.z 38) = .lehrbeginn ∧ beginnEreignis .abs6 = .beschaeftigungOderBescheid ∧
    beginnEreignis (.z 40) = .sonderwochengeld ∧ beginnEreignis (.z 14) = .nichtGeregelt := by decide

/-- Befund: Die Endtage je Gruppe: Beamte mit dem Dienstverhältnis, Pensionen mit Monatsende, Vertragsbedienstete mit dem Ende des Entgelts. -/
theorem bkuvg_ende_ziffern :
    endeVersicherung beispielEnde = some ⟨2027, 5, 15⟩ ∧
    endeVersicherung { beispielEnde with nr := .z 7 } = some ⟨2027, 5, 31⟩ ∧
    endeVersicherung { beispielEnde with nr := .z 17 } = some ⟨2027, 6, 15⟩ ∧
    endeVersicherung { beispielEnde with nr := .z 8 } = some ⟨2027, 5, 15⟩ ∧
    endeVersicherung { beispielEnde with nr := .z 8, entschaedigungWeiter := true } = some ⟨2027, 8, 20⟩ ∧
    endeVersicherung { beispielEnde with nr := .z 8, ruhebezugAbFolgemonat := true } = some ⟨2027, 5, 31⟩ ∧
    endeVersicherung { beispielEnde with nr := .z 10, ruhebezugAbFolgemonat := true } = some ⟨2027, 5, 15⟩ ∧
    endeVersicherung { beispielEnde with nr := .z 14 } = none ∧
    endeVerordnung false ⟨2027, 5, 15⟩ = ⟨2027, 5, 15⟩ ∧ endeVerordnung true ⟨2027, 5, 15⟩ = ⟨2027, 5, 31⟩ := by decide +kernel

/-- Beispiele zu § 6 Abs 2: Der Ruhestand beendet nur bei Z 1 und 2 früher. -/
theorem bkuvg_ende_unfall :
    endeUnfall beispielEnde (some ⟨2027, 4, 30⟩) = some ⟨2027, 4, 30⟩ ∧
    endeUnfall beispielEnde (some ⟨2027, 7, 1⟩) = some ⟨2027, 5, 15⟩ ∧
    endeUnfall { beispielEnde with nr := .z 3 } (some ⟨2027, 4, 30⟩) = some ⟨2027, 5, 15⟩ ∧
    endeUnfall beispielEnde none = some ⟨2027, 5, 15⟩ := by decide +kernel

/-- Befund: Ein Urlaub von genau einem Monat unterbricht die Krankenversicherung nicht, einer um einen Tag länger schon; die Unfallversicherung unterbricht er immer. -/
theorem bkuvg_karenz_ein_monat :
    kvUnterbrochen { beispielKarenz with ende := ⟨2027, 3, 31⟩ } ⟨2027, 3, 15⟩ nein = nein ∧
    kvUnterbrochen { beispielKarenz with ende := ⟨2027, 4, 1⟩ } ⟨2027, 3, 15⟩ nein = ja ∧
    uvUnterbrochen { beispielKarenz with ende := ⟨2027, 3, 31⟩ } = true := by decide +kernel

/-- Beispiele zu § 7 Abs 2 Z 2, 3 und Abs 3. -/
theorem bkuvg_karenz_gruende :
    kvUnterbrochen { beispielKarenz with elternkarenz := true } ⟨2027, 6, 30⟩ nein = nein ∧
    kvUnterbrochen { beispielKarenz with elternkarenz := true, geburtKind := ⟨2025, 6, 15⟩ } ⟨2027, 6, 15⟩ nein = ja ∧
    kvUnterbrochen { beispielKarenz with elternkarenz := true, geburtKind := ⟨2025, 6, 15⟩ } ⟨2027, 6, 14⟩ nein = nein ∧
    kvUnterbrochen { beispielKarenz with elternkarenz := true, kbgPflichtversichert := true } ⟨2027, 4, 1⟩ nein = ja ∧
    kvUnterbrochen { beispielKarenz with aufgeschobenOderFruehkarenz := true } ⟨2027, 4, 1⟩ nein = nein ∧
    kvUnterbrochen beispielKarenz ⟨2027, 4, 1⟩ ja = nein ∧ kvUnterbrochen beispielKarenz ⟨2027, 4, 1⟩ offen = offen ∧
    uvUnterbrochen { beispielKarenz with elternkarenz := true, fortbildung := true } = false ∧
    uvUnterbrochen { beispielKarenz with fortbildung := true } = true := by decide +kernel

/-- Beispiele zur Frist von sechs Wochen: Der 12. April 2027 ist ein Montag; das rechnerische Ende 10. April 2027 ist ein Samstag. -/
theorem bkuvg_antrag_frist :
    antragAufrechterhaltung ⟨2027, 2, 27⟩ ⟨2027, 4, 10⟩ = ja ∧ antragAufrechterhaltung ⟨2027, 2, 27⟩ ⟨2027, 4, 12⟩ = offen ∧
    antragAufrechterhaltung ⟨2027, 2, 27⟩ ⟨2027, 4, 13⟩ = nein := by decide +kernel

/-- Tabelle je Ziffer: auslösendes Ereignis des Beginns und Ende im Ausgangsfall (Ende 10. März, Entgeltende 20. April). -/
theorem bkuvg_tabelle_zeitraum :
    musterNr.map beginnEreignis =
      [AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme, AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme, AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme, AustrianLawLean.BKUVG.Zeitraum.Ereignis.unkuendbarkeit,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.bestellung, AustrianLawLean.BKUVG.Zeitraum.Ereignis.anspruchEntsteht,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.bestellung, AustrianLawLean.BKUVG.Zeitraum.Ereignis.bestellung,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.bestellung, AustrianLawLean.BKUVG.Zeitraum.Ereignis.bestellung,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.anspruchEntsteht, AustrianLawLean.BKUVG.Zeitraum.Ereignis.bestellung,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.nichtGeregelt, AustrianLawLean.BKUVG.Zeitraum.Ereignis.bestellung,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.bestellung, AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.anspruchEntsteht, AustrianLawLean.BKUVG.Zeitraum.Ereignis.bestellung,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.kinderbetreuungsgeld, AustrianLawLean.BKUVG.Zeitraum.Ereignis.begruendungArbeitsverhaeltnis,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme, AustrianLawLean.BKUVG.Zeitraum.Ereignis.bestellung,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.familienzeitbonus, AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme, AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme, AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.anspruchEntsteht, AustrianLawLean.BKUVG.Zeitraum.Ereignis.anspruchEntsteht,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme, AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme, AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.nichtGeregelt, AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.anspruchEntsteht, AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.lehrbeginn, AustrianLawLean.BKUVG.Zeitraum.Ereignis.begruendungArbeitsverhaeltnis,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.sonderwochengeld, AustrianLawLean.BKUVG.Zeitraum.Ereignis.nichtGeregelt,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.zuweisung, AustrianLawLean.BKUVG.Zeitraum.Ereignis.anspruchEntsteht,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.aufnahme, AustrianLawLean.BKUVG.Zeitraum.Ereignis.anspruchEntsteht,
      AustrianLawLean.BKUVG.Zeitraum.Ereignis.beschaeftigungOderBescheid] ∧
    musterNr.map (fun n => endeVersicherung ⟨n, ⟨2027, 3, 10⟩, ⟨2027, 4, 20⟩, ⟨2027, 5, 15⟩, false, false⟩) =
      [some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 31⟩,
      some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 31⟩, some ⟨2027, 3, 10⟩, none, some ⟨2027, 3, 10⟩,
      some ⟨2027, 3, 10⟩, some ⟨2027, 4, 20⟩, some ⟨2027, 3, 31⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027,
      3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 31⟩, some ⟨2027, 3, 31⟩,
      some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, none, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 31⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩,
      some ⟨2027, 3, 10⟩, some ⟨2027, 3, 10⟩, none, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 31⟩, some ⟨2027, 3, 10⟩, some ⟨2027, 3, 31⟩, some ⟨2027, 3, 10⟩] := by decide +kernel

/-- Dienstnehmer nach Z 2 (Fonds, Stiftungen, Anstalten) enden in der Unfallversicherung wie Z 1; der Antrag auf Aufrechterhaltung hat sechs Wochen. -/
theorem bkuvg_zeitraum_grenzen :
    endeUnfall { beispielEnde with nr := .z 2 } (some ⟨2027, 4, 30⟩) = some ⟨2027, 4, 30⟩ ∧
    endeVersicherung { beispielEnde with nr := .z 9, ruhebezugAbFolgemonat := true } = some ⟨2027, 5, 31⟩ ∧
    antragAufrechterhaltung ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = AustrianLawLean.Grundlagen.Wertung.Wertung.ja ∧
    antragAufrechterhaltung ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ = AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by decide +kernel

end AustrianLawLean.BKUVG.Zeitraum
