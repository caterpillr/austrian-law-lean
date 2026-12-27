import AustrianLawLean.SchUG.Rueckwaertsfrist
import AustrianLawLean.SchUG.Schulwechsel
import AustrianLawLean.SchUG.Jahresbeurteilung

/-!
# Matura und andere abschließende Prüfungen: Zulassung, Termine, Wiederholung (§§ 34, 36, 36a, 40, 41 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 34 (`NOR40281993`), § 36 (`NOR40281995`), § 36a (`NOR40245007`), § 38 (`NOR40281997`), § 40 (`NOR40245009`), § 41 (`NOR40169437`).

Ab 1. September 2027 gilt § 40 Abs 1 neu (`NOR40281998`): Drei Wiederholungen gibt es dann nach jeder fehlenden Beurteilung, nicht nur nach vorgetäuschten Leistungen. § 38 (`NOR40282007`) ändert hier nichts.

Die Noten und das Gesamtergebnis rechnet `SchUG.Pruefungsbeurteilung`, die Prüfung ohne Schulbesuch `SchUG.Externistenpruefung`, das Ausbessern eines Fünfers vor der Klausur `SchUG.Wiederholungspruefung`.

* **Zulassung:** Zur Hauptprüfung darf, wer die letzte Klasse erfolgreich abgeschlossen hat. Mit einem „Nicht genügend“ im Zeugnis geht es nicht.
* **Wiederholung:** höchstens dreimal je Prüfungsgebiet. Unentschuldigtes Fernbleiben kostet eine Wiederholung.
* **Antrag:** Zu einer Wiederholung meldet man sich spätestens vier Wochen vor dem Termin an.
* **Gymnasium:** Statt der abschließenden Arbeit ist eine weitere Klausur oder eine weitere mündliche Prüfung möglich.

## Rechtsprechung

@@RSPR@@

## Zweifel

* **Gleich beim ersten Termin gefehlt (§ 36a Abs 3, § 40 Abs 1):** Das kostet eine von drei Wiederholungen. Ob der nächste Antritt selbst schon als Wiederholung zählt, sagt das Gesetz nicht. Beim letzten möglichen Antritt ist es deshalb `offen`.
* **Nicht beurteilt aus anderen Gründen (§ 40 Abs 1):** Bis 31. August 2027 nennt der Text nur vorgetäuschte Leistungen. Ob auch andere Gründe eine Wiederholung erlauben, ist bis dahin `offen`.
* **Vier Wochen vor dem Termin (§ 40 Abs 4):** Fällt der Tag auf ein Wochenende oder einen Feiertag, ist offen, ob der Werktag davor oder danach gilt.
* **Haupttermin (§ 36 Abs 2 Z 2):** neun Wochen vor dem Ende des Unterrichtsjahres, zehn nur, „wenn es die Terminorganisation erfordert“. Die zehnte Woche ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10009600/p34/abs2: Woraus die Vorprüfung besteht.
@@NM@@

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 34, 36, 36a, 40, 41 SchUG: Zulassung zur Matura und zu anderen abschließenden Prüfungen, Termine, Wiederholung, Zusatzprüfungen | `zulassung_nur_ohne_fuenfer`, `drei_wiederholungen`, `antrag_vier_wochen_vorher`, `drei_jahre_fuer_die_arbeit`

namespace AustrianLawLean.SchUG.AbschliessendePruefung

open AustrianLawLean.Grundlagen (Datum Bundesland)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Grundlagen.Fristende
open AustrianLawLean.SchUG.Aufsteigen (Zeugnis Pflichtgegenstand pg)

/-! ### Die abschließende Arbeit (§ 34, § 38 Abs 2) -/

/-- Schulen mit abschließender Prüfung. -/
inductive Schulart where
  /-- Gymnasium, Realgymnasium, Oberstufenrealgymnasium. -/
  | allgemeinbildendeHoehere
  | berufsbildendeHoehere
  | berufsbildendeMittlere
  deriving DecidableEq, Repr

/-- Ob eine abschließende Arbeit zu schreiben ist. -/
inductive Arbeit where
  | noetig
  /-- Die Arbeit, eine weitere Klausurarbeit oder eine weitere mündliche Teilprüfung. -/
  | nachWahl
  /-- Das Gesetz sieht die Arbeit nur an höheren Schulen vor. -/
  | nichtVorgesehen
  deriving DecidableEq, Repr

/-- § 34 Abs 3 Z 1 und Abs 5: Muss der Schüler eine abschließende Arbeit schreiben?
    * @key 10009600/p34/abs3/z1
    * @key 10009600/p34/abs5/satz1 -/
def abschliessendeArbeit : Schulart → Arbeit
  | .allgemeinbildendeHoehere => .nachWahl
  | .berufsbildendeHoehere => .noetig
  | .berufsbildendeMittlere => .nichtVorgesehen

/-- § 38 Abs 2 Satz 2: Ist die abschließende Arbeit noch rechtzeitig abgegeben oder präsentiert? Spätestens drei Jahre nach dem ersten möglichen Termin, sonst gilt sie als nicht beurteilt.
    * @key 10009600/p38/abs2/satz2 -/
def arbeitRechtzeitig (ersterTermin tag : Datum) : Wertung :=
  (Regel.art5.ende argKalender (ersterTermin.plusJahre 3).toTag).rechtzeitig tag.toTag

/-! ### Zulassung (§ 36a) -/

/-- Wie die letzte Schulstufe ausgegangen ist. -/
inductive LetzteStufe where
  /-- Schule mit Jahreszeugnis. -/
  | jahreszeugnis (wiederholt : Bool) (z : Zeugnis)
  /-- Semestrierte Oberstufe: negative oder fehlende Beurteilungen in beiden Semesterzeugnissen der letzten Schulstufe, nach allen Semesterprüfungen. -/
  | semestriert (negative : Nat)
  deriving DecidableEq, Repr

/-- Was eine Schule mit semestrierter Oberstufe verlangt, wenn sie eine Festlegung nach § 36a Abs 1a getroffen hat. -/
structure MitFestlegung where
  /-- Alle Semesterzeugnisse ab der 10. Schulstufe ohne „Nicht genügend“ und vollständig beurteilt. -/
  alleSemesterPositiv : Bool
  /-- Teilnahmevermerk in allen verbindlichen Übungen. -/
  uebungenTeilgenommen : Bool
  /-- Alle Praktika gemacht oder nach § 11 Abs 10 befreit. -/
  praktikaErledigt : Bool
  deriving DecidableEq, Repr

/-- § 36a Abs 1 und 1a: Darf der Schüler zur Klausur und zur mündlichen Prüfung antreten? Ohne Festlegung muss die letzte Schulstufe erfolgreich abgeschlossen sein. Mit einem „Nicht genügend“ geht das nicht, auch wenn man damit sonst aufsteigen dürfte. Für die abschließende Arbeit und für vorgezogene Teilprüfungen gilt das nicht.
    * @key 10009600/p36a/abs1
    * @key 10009600/p36a/abs1a/satz1
    * @key 10009600/p36a/abs1a/z1
    * @key 10009600/p36a/abs1a/z2
    * @key 10009600/p36a/abs1a/z3 -/
def zurHauptpruefung (s : LetzteStufe) (f : Option MitFestlegung) : Bool :=
  match f with
  | some f => f.alleSemesterPositiv && f.uebungenTeilgenommen && f.praktikaErledigt
  | none => match s with
    | .jahreszeugnis wiederholt z => Schulwechsel.abgeschlossen wiederholt z
    | .semestriert negative => negative == 0

/-- Um welchen Antritt es geht. -/
inductive Antritt where
  /-- Das erste Mal, im Haupttermin. -/
  | erstmalsHaupttermin
  /-- Das erste Mal, aber später. -/
  | erstmalsSpaeter (wichtigerGrund : Wertung)
  /-- Mündliche Kompensationsprüfung nach einer negativen Klausurarbeit. `selberTermin`: im selben Prüfungstermin. -/
  | kompensation (selberTermin : Bool)
  | wiederholung
  deriving DecidableEq, Repr

/-- § 36a Abs 2: Ist der Schüler zu diesem Antritt zuzulassen, was den Antrag betrifft? Das erste Mal geht es von selbst, sonst nur auf Antrag.
    * @key 10009600/p36a/abs2/satz1
    * @key 10009600/p36a/abs2/satz2
    * @key 10009600/p36a/abs2/satz3
    * @key 10009600/p36a/abs2/satz4 -/
def zuzulassen (a : Antritt) (antrag : Bool) : Wertung :=
  match a with
  | .erstmalsHaupttermin => .ja
  | .erstmalsSpaeter grund => und (ofBool antrag) grund
  | .kompensation selberTermin => ofBool (antrag && selberTermin)
  | .wiederholung => ofBool antrag

/-! ### Termine (§ 36) -/

/-- § 36 Abs 2 Z 2: Kann dieser Tag im Haupttermin liegen? In den letzten neun Wochen des Unterrichtsjahres sicher, in der zehnten nur, wenn es die Organisation erfordert.
    * @key 10009600/p36/abs2/z2 -/
def imHaupttermin (bl : Bundesland) (tag : Datum) : Wertung :=
  let samstag := (Jahresbeurteilung.ferienbeginn bl tag.jahr).toTag
  if samstag ≤ tag.toTag || tag.toTag + 70 < samstag then .nein
  else if samstag ≤ tag.toTag + 63 then .ja
  else .offen

/-- § 36 Abs 3 und 3a: Kann ein Schüler eine Teilprüfung schon im Herbst der letzten Klasse ablegen? Entweder schreibt die Schule das für alle vor, oder er hat das Fach mit Semesterprüfungen im Voraus abgeschlossen und stellt einen Antrag. Das Fach muss jedenfalls positiv abgeschlossen sein.
    * @key 10009600/p36/abs3/satz1
    * @key 10009600/p36/abs3/z1
    * @key 10009600/p36/abs3/z2
    * @key 10009600/p36/abs3a -/
def vorgezogen (vorgeschrieben fachAbgeschlossen positiv imVorausAbgeschlossen antrag : Bool) : Bool :=
  (vorgeschrieben && fachAbgeschlossen && positiv) || (imVorausAbgeschlossen && antrag)

/-! ### Wiederholung (§ 36a Abs 3, § 40) -/

/-- Warum das Prüfungsgebiet nicht bestanden ist. -/
inductive NichtBestanden where
  | nichtGenuegend
  | vorgetaeuschteLeistung
  /-- Aus einem anderen Grund nicht beurteilt, etwa weil die abschließende Arbeit fehlt. -/
  | andersNichtBeurteilt
  deriving DecidableEq, Repr

/-- Was im Prüfungsgebiet schon war. -/
structure Verlauf where
  grund : NichtBestanden
  /-- Wie oft der Schüler schon wiederholt hat. -/
  wiederholt : Nat
  /-- Wie oft er ohne Rechtfertigung gefehlt hat, das erste Mal eingerechnet. -/
  gefehlt : Nat
  /-- Er hat schon beim ersten Termin ohne Rechtfertigung gefehlt. -/
  gleichBeimErstenMalGefehlt : Bool
  deriving DecidableEq, Repr

/-- § 40 Abs 1 und § 36a Abs 3: Darf der Schüler dieses Prüfungsgebiet noch einmal versuchen? Höchstens drei Wiederholungen, jedes ungerechtfertigte Fernbleiben zählt wie eine.
    * @key 10009600/p40/abs1
    * @key 10009600/p36a/abs3 -/
def nochmals (tag : Datum) (v : Verlauf) : Wertung :=
  let verbraucht := v.wiederholt + v.gefehlt
  let zahl : Wertung := if verbraucht < 3 then .ja else if v.gleichBeimErstenMalGefehlt && verbraucht = 3 then .offen else .nein
  let grund : Wertung := if v.grund = .andersNichtBeurteilt ∧ Datum.lt tag ⟨2027, 9, 1⟩ = true then .offen else .ja
  und zahl grund

/-- § 40 Abs 4: Bis wann der Antrag auf eine Wiederholung zu stellen ist: vier Wochen vor dem festgelegten Prüfungstermin. -/
def antragsschluss (termin : Datum) : Ende := Rueckwaertsfrist.ende (termin.toTag - 28) (termin.toTag - 28)

/-- § 40 Abs 4: Kommt der Antrag rechtzeitig?
    * @key 10009600/p40/abs4 -/
def antragRechtzeitig (termin antrag : Datum) : Wertung := (antragsschluss termin).rechtzeitig antrag.toTag

/-- § 40 Abs 3 Satz 1: Gelten für die Wiederholung noch die alten Prüfungsvorschriften? Drei Jahre ab dem ersten Antritt. Für standardisierte Klausuren regelt den Übergang die Prüfungsordnung: `offen`.
    * @key 10009600/p40/abs3/satz1 -/
def alteVorschriften (standardisiert : Bool) (ersterAntritt termin : Datum) : Wertung :=
  if standardisiert then .offen else ofBool (Datum.le termin (ersterAntritt.plusJahre 3))

/-! ### Zusatzprüfungen (§ 41) -/

/-- § 41 Abs 1 und 2: Ist der Schüler zu einer Zusatzprüfung zur Reifeprüfung zuzulassen, etwa aus Latein? `schonMatura`: Er hat die Reifeprüfung schon bestanden; dann geht es an jeder passenden höheren Schule. Während der Matura braucht die Schule einen geeigneten Prüfer.
    * @key 10009600/p41/abs1/satz1
    * @key 10009600/p41/abs1/satz2
    * @key 10009600/p41/abs2/satz1 -/
def zusatzpruefung (schonMatura gesetzlichVorgesehen prueferVorhanden antrag : Bool) : Bool :=
  gesetzlichVorgesehen && antrag && (schonMatura || prueferVorhanden)

/-! ### Sätze -/

/-- **Zulassung:** Ein Fünfer in der letzten Klasse verhindert die Matura. Wer die Klasse wiederholt und im Fach davor mindestens „Befriedigend“ hatte, darf trotzdem antreten. In der semestrierten Oberstufe darf keine negative Beurteilung offen sein. -/
theorem zulassung_nur_ohne_fuenfer :
    zurHauptpruefung (.jahreszeugnis false [pg "Deutsch" .genuegend, pg "Mathematik" .genuegend]) none = true ∧
    zurHauptpruefung (.jahreszeugnis false [pg "Deutsch" .genuegend, pg "Mathematik" .nichtGenuegend]) none = false ∧
    zurHauptpruefung (.jahreszeugnis true [pg "Deutsch" .genuegend, { pg "Mathematik" .nichtGenuegend with vorWiederholungMindestensBefriedigend := true }]) none = true ∧
    zurHauptpruefung (.jahreszeugnis false [pg "Deutsch" .genuegend, { pg "Mathematik" .nichtGenuegend with vorWiederholungMindestensBefriedigend := true }]) none = false ∧
    zurHauptpruefung (.semestriert 0) none = true ∧ zurHauptpruefung (.semestriert 1) none = false ∧
    zurHauptpruefung (.semestriert 0) (some ⟨true, true, true⟩) = true ∧ zurHauptpruefung (.semestriert 0) (some ⟨false, true, true⟩) = false ∧
    zurHauptpruefung (.semestriert 0) (some ⟨true, false, true⟩) = false ∧ zurHauptpruefung (.semestriert 0) (some ⟨true, true, false⟩) = false := by decide

/-- **Antrag:** Das erste Mal ist keiner nötig. Für einen späteren ersten Antritt braucht man einen wichtigen Grund, die Kompensationsprüfung gibt es nur im selben Termin. -/
theorem antrag_noetig :
    zuzulassen .erstmalsHaupttermin false = .ja ∧ zuzulassen (.erstmalsSpaeter .ja) true = .ja ∧ zuzulassen (.erstmalsSpaeter .ja) false = .nein ∧
    zuzulassen (.erstmalsSpaeter .nein) true = .nein ∧ zuzulassen (.kompensation true) true = .ja ∧ zuzulassen (.kompensation false) true = .nein ∧
    zuzulassen (.kompensation true) false = .nein ∧ zuzulassen .wiederholung true = .ja ∧ zuzulassen .wiederholung false = .nein := by decide

/-- Beispiel: einmal angetreten, „Nicht genügend“, noch nie wiederholt. -/
def beispielVerlauf : Verlauf := ⟨.nichtGenuegend, 0, 0, false⟩

/-- **Drei Wiederholungen:** Nach dem ersten „Nicht genügend“ gibt es noch drei Versuche. Wer einmal unentschuldigt fehlt, hat einen weniger. -/
theorem drei_wiederholungen :
    [0, 1, 2, 3].map (fun n => nochmals ⟨2027, 6, 1⟩ { beispielVerlauf with wiederholt := n }) = [.ja, .ja, .ja, .nein] ∧
    nochmals ⟨2027, 6, 1⟩ { beispielVerlauf with wiederholt := 1, gefehlt := 1 } = .ja ∧ nochmals ⟨2027, 6, 1⟩ { beispielVerlauf with wiederholt := 2, gefehlt := 1 } = .nein ∧
    nochmals ⟨2027, 6, 1⟩ { beispielVerlauf with wiederholt := 2, gefehlt := 1, gleichBeimErstenMalGefehlt := true } = .offen ∧
    nochmals ⟨2027, 6, 1⟩ { beispielVerlauf with wiederholt := 3, gefehlt := 1, gleichBeimErstenMalGefehlt := true } = .nein ∧
    nochmals ⟨2027, 6, 1⟩ { beispielVerlauf with grund := .vorgetaeuschteLeistung } = .ja := by decide +kernel

/-- **Ab 1. September 2027** gibt es die drei Wiederholungen nach jeder fehlenden Beurteilung, bis dahin ist das offen. -/
theorem nicht_beurteilt_ab_herbst_2027 :
    nochmals ⟨2027, 8, 31⟩ { beispielVerlauf with grund := .andersNichtBeurteilt } = .offen ∧ nochmals ⟨2027, 9, 1⟩ { beispielVerlauf with grund := .andersNichtBeurteilt } = .ja ∧
    nochmals ⟨2027, 8, 31⟩ { beispielVerlauf with grund := .andersNichtBeurteilt, wiederholt := 3 } = .nein := by decide +kernel

/-- **Antrag auf Wiederholung:** Ist die Prüfung am Mittwoch, 22. September 2027, geht der Antrag bis Mittwoch, 25. August. Bei einer Prüfung am Montag, 27. September, ist es sicher bis Montag, 30. August. -/
theorem antrag_vier_wochen_vorher :
    antragRechtzeitig ⟨2027, 9, 22⟩ ⟨2027, 8, 25⟩ = .ja ∧ antragRechtzeitig ⟨2027, 9, 22⟩ ⟨2027, 8, 26⟩ = .nein ∧ antragRechtzeitig ⟨2027, 9, 27⟩ ⟨2027, 8, 30⟩ = .ja ∧
    antragRechtzeitig ⟨2027, 11, 29⟩ ⟨2027, 11, 1⟩ = .offen ∧ antragRechtzeitig ⟨2027, 11, 29⟩ ⟨2027, 10, 29⟩ = .ja ∧ antragRechtzeitig ⟨2027, 11, 29⟩ ⟨2027, 11, 3⟩ = .nein := by decide +kernel

/-- **Drei Jahre für die abschließende Arbeit:** Erster Termin am 19. Februar 2027, also bis Dienstag, 19. Februar 2030. -/
theorem drei_jahre_fuer_die_arbeit :
    arbeitRechtzeitig ⟨2027, 2, 19⟩ ⟨2030, 2, 19⟩ = .ja ∧ arbeitRechtzeitig ⟨2027, 2, 19⟩ ⟨2030, 2, 20⟩ = .nein := by decide +kernel

/-- **Haupttermin 2027 in Wien:** Der 1. Mai liegt in der neunten Woche vor den Ferien, die Woche davor ist offen. Am Ferienbeginn ist er vorbei. -/
theorem haupttermin_wien :
    [⟨2027, 4, 23⟩, ⟨2027, 4, 24⟩, ⟨2027, 4, 30⟩, ⟨2027, 5, 1⟩, ⟨2027, 7, 2⟩, ⟨2027, 7, 3⟩].map (imHaupttermin .wien) = [.nein, .offen, .offen, .ja, .ja, .nein] := by decide +kernel

/-- **Vorgezogene Teilprüfung:** wenn die Schule sie vorschreibt und das Fach positiv abgeschlossen ist, oder auf Antrag nach Semesterprüfungen im Voraus. -/
theorem teilpruefung_im_herbst :
    vorgezogen true true true false false = true ∧ vorgezogen true true false false false = false ∧ vorgezogen true false true false false = false ∧
    vorgezogen false true true false true = false ∧ vorgezogen false true true true true = true ∧ vorgezogen false true true true false = false := by decide

example : [Schulart.allgemeinbildendeHoehere, .berufsbildendeHoehere, .berufsbildendeMittlere].map abschliessendeArbeit = [.nachWahl, .noetig, .nichtVorgesehen] ∧
    alteVorschriften false ⟨2027, 5, 10⟩ ⟨2030, 5, 10⟩ = .ja ∧ alteVorschriften false ⟨2027, 5, 10⟩ ⟨2030, 5, 11⟩ = .nein ∧ alteVorschriften true ⟨2027, 5, 10⟩ ⟨2027, 9, 20⟩ = .offen := by decide +kernel

/-- **Zusatzprüfung,** etwa aus Latein: während der Matura nur mit geeignetem Prüfer an der Schule, danach an jeder passenden höheren Schule. -/
theorem zusatzpruefung_auch_nach_der_matura :
    zusatzpruefung false true true true = true ∧ zusatzpruefung false true false true = false ∧ zusatzpruefung true true false true = true ∧
    zusatzpruefung true true true false = false ∧ zusatzpruefung true false true true = false := by decide

end AustrianLawLean.SchUG.AbschliessendePruefung
