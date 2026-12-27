import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Muss ich mich für einen Job von der Polizei überprüfen lassen? (§§ 55, 55a, 55b, 55c SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 55 (`NOR40202122`), § 55a (`NOR40202123`) und § 55b (`NOR40202124`) in Kraft ab 25. Mai 2018, § 55c (`NOR40093241`) in Kraft ab 1. Jänner 2008.

* **Was das ist:** Die Polizei klärt anhand von Daten ab, ob jemand vertrauenswürdig ist.
* **Wer:** Vor allem Menschen, die im Beruf Zugang zu geheimer Information oder zu kritischer Infrastruktur haben oder haben sollen.
* **Nur mit Einwilligung:** Fast immer braucht es Ihre Zustimmung und eine Sicherheitserklärung über Ihr Leben.
* **Wiederholen:** Nach drei Jahren darf die Polizei wieder prüfen.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 55 bis 55c SPG. Einziger Treffer ist VfGH G215/2024 (Dokumentnummer `JFR_20251216_24G00215_01`) zum Luftfahrtsicherheitsgesetz; zur Sicherheitsüberprüfung sagt der Rechtssatz nichts.

## Befunde

* **Einwilligen muss man auch in die Weitergabe des Ergebnisses** (`spg_su_einwilligung`): Erst dann erfährt es der Dienstgeber. Das gilt nicht in den zwei Fällen, in denen schon die Überprüfung keine Einwilligung braucht.
* **Zwei Fälle ohne Einwilligung** (`spg_su_einwilligung`): Menschen im räumlichen Umfeld geschützter Politiker und Staatsgäste, und Leiter ausländischer Botschaften und Konsulate vor ihrer Zulassung.
* **Mitbewohner werden mitgeprüft** (`spg_su_faelle`): Hat jemand Zugang zu streng geheimer Information, betrifft das auch Volljährige im gemeinsamen Haushalt.
* **Das Unternehmen zahlt** (`spg_su_kosten`): Verlangt es die Überprüfung, trägt es die Kosten.

## Auslegung

* **Folgen einer Weigerung:** Das SPG sagt nur, dass ohne Einwilligung nicht überprüft wird. Ob man die Stelle dann bekommt oder behält, regelt es nicht.
* **Nach drei Jahren:** Das Modell zählt die Frist ab der letzten Überprüfung.
* **Weitergabe ohne Einwilligung:** § 55b Abs 1 Satz 2 verlangt, dass die Einwilligung „auch“ die Weitergabe umfasst. Das Modell bezieht ihn auf die Fälle, in denen Satz 1 eine Einwilligung verlangt.
* **Andere Anlässe:** § 55a Abs 2 und 3 sagen, wann überprüft werden muss. Nach Abs 1 Z 1 darf die Polizei auch sonst überprüfen, wenn es gesetzmäßige Amtsausübung oder vertrauliche Information sichert. Fehlt in einem dieser Fälle etwas, zum Beispiel das Ersuchen, antwortet das Modell deshalb `offen`.
* **Mitbewohner:** Auch für sie verlangt § 55b Abs 1 die eigene Einwilligung; ausgenommen sind nur die zwei genannten Fälle.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Alle Bestimmungen zusammen gelten so seit 25. Mai 2018; für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p55/abs2: Abwägung zwischen Privatleben und öffentlichem Interesse bei der Einbeziehung von Daten.
* @nicht-modelliert p55b/abs1/satz3: Muster der Sicherheitserklärung durch Verordnung.
* @nicht-modelliert p55b/abs5/satz2: Pauschalsätze durch Verordnung.
* @nicht-modelliert p55c/t1/satz1: Geheimschutzordnung als Weisung.
* @nicht-modelliert p55c/t1/satz2: Mindestinhalt der Geheimschutzordnung.
* @nicht-modelliert p55c/z1: Verhaltensregeln in der Geheimschutzordnung.
* @nicht-modelliert p55c/z2: Nachvollziehbarkeit des Zugangs.
* Vertrauenswürdigkeitsprüfung nach dem SNG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55, 55a, 55b SPG | `spg_su_stufen`, `spg_su_faelle`, `spg_su_einwilligung`, `spg_su_erweitert`, `spg_su_wiederholung`, `spg_su_verfahren`, `spg_su_kosten`

namespace AustrianLawLean.SPG.Sicherheitsueberpruefung

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- § 55 Abs 1: Worum geht es bei der Überprüfung? `hinweiseAufAngriffe`: Es gibt Anhaltspunkte, dass jemand gefährliche Angriffe begehen wird. Dann gilt er nicht als vertrauenswürdig.
    * @key p55/abs1 -/
def vertrauenswuerdig (hinweiseAufAngriffe : Wertung) : Wertung := nicht hinweiseAufAngriffe

/-- Stufen der Geheimhaltung, aufsteigend. -/
inductive Stufe where
  | keine
  | vertraulich
  | geheim
  | strengGeheim
  deriving DecidableEq, Repr

def Stufe.rang : Stufe → Nat
  | .keine => 0
  | .vertraulich => 1
  | .geheim => 2
  | .strengGeheim => 3

/-- § 55 Abs 3: Welche Stufe hat die Information? `strafrechtlichGeschuetzt`: Ihr Verrat ist strafbar. `erheblicherSchaden`: Gefahr erheblicher Schädigung der Volkswirtschaft, der Außenbeziehungen, der öffentlichen Sicherheit oder der Landesverteidigung. `schwererSchaden`: Eine schwere Schädigung wäre wahrscheinlich.
    * @key p55/abs3/satz1
    * @key p55/abs3/z1
    * @key p55/abs3/z2
    * @key p55/abs3/z3 -/
def stufe (strafrechtlichGeschuetzt oeffentlichesInteresse erheblicherSchaden schwererSchaden : Bool) : Stufe :=
  if !(strafrechtlichGeschuetzt && oeffentlichesInteresse) then .keine
  else if !erheblicherSchaden then .vertraulich
  else if !schwererSchaden then .geheim
  else .strengGeheim

/-- Warum jemand überprüft werden soll. -/
inductive Fall where
  /-- Im räumlichen Umfeld geschützter Organwalter oder Staatsgäste. -/
  | umfeldGeschuetzter
  /-- Arbeitsplatz bei einer Behörde mit Befehlsgewalt, maßgebendem Einfluss oder notwendigem Zugang zu vertraulicher Information. -/
  | behoerde (ersuchen : Bool) (stelleErfasst : Wertung)
  /-- Leiter einer ausländischen Botschaft oder eines Konsulats vor der Zulassung. -/
  | diplomat (ersuchen : Bool)
  /-- Tätigkeit in einem Unternehmen. `begruendet`: Das Ersuchen ist begründet. `verratSchadet`: Die Verwertung im Ausland würde dem Unternehmen schaden. `infrastruktur`: Unzulässige Verwertung würde eine kritische Infrastruktur nachhaltig stören oder zerstören. -/
  | unternehmen (begruendet : Bool) (verratSchadet infrastruktur : Wertung)
  /-- Zugang zu Ergebnissen eines Lauschangriffs (§ 136 Abs 1 Z 3 StPO). -/
  | ueberwachungsergebnisse
  /-- Lebt mit jemandem im Haushalt, der Zugang zu streng geheimer Information hat. -/
  | mitbewohner (volljaehrig : Bool)
  /-- Tätigkeit bei der EU oder einer anderen internationalen Organisation mit Zugang zu vertraulicher Information. `oesterreichbezug`: österreichischer Staatsbürger oder Hauptwohnsitz in Österreich. -/
  | internationaleOrganisation (ersuchen oesterreichbezug : Bool)
  /-- Ein Job, der mit behördlicher Amtsausübung, vertraulicher Information und dem Umfeld geschützter Menschen nichts zu tun hat. -/
  | andererJob
  deriving DecidableEq, Repr

/-- § 55a Abs 2 und 3: Muss die Polizei hier überprüfen? `nein` heißt: nicht nach diesen Absätzen.
    * @key p55a/abs2/satz1
    * @key p55a/abs2/z1
    * @key p55a/abs2/z2
    * @key p55a/abs2/z3
    * @key p55a/abs2/z3a
    * @key p55a/abs2/z4
    * @key p55a/abs2/z5
    * @key p55a/abs3 -/
def Fall.mussErfolgen : Fall → Wertung
  | .ueberwachungsergebnisse => ja
  | .behoerde e w => und (ofBool e) w
  | .diplomat e => ofBool e
  | .unternehmen b v i => und (ofBool b) (oder v i)
  | .mitbewohner v => ofBool v
  | .internationaleOrganisation e o => ofBool (e && o)
  | .umfeldGeschuetzter | .andererJob => nein

/-- § 55a Abs 1 bis 3: Lässt das Gesetz hier eine Überprüfung zu? Ist sie nicht vorgeschrieben, kommt es darauf an, ob sie nach Abs 1 Z 1 gesetzmäßige Amtsausübung oder vertrauliche Information sichert; das bleibt `offen`.
    * @key p55a/abs1/satz1
    * @key p55a/abs1/z1
    * @key p55a/abs1/z2 -/
def Fall.vorgesehen : Fall → Wertung
  | .umfeldGeschuetzter => ja
  | .andererJob => nein
  | f => oder f.mussErfolgen offen

/-- § 55b Abs 1: Ist die Einwilligung mit Sicherheitserklärung nötig?
    * @key p55b/abs1/satz1 -/
def Fall.brauchtEinwilligung : Fall → Bool
  | .umfeldGeschuetzter | .diplomat _ => false
  | _ => true

/-- Darf die Polizei überprüfen? `einwilligung`: mit ausgefüllter Sicherheitserklärung. -/
def Fall.darfPruefen (f : Fall) (einwilligung : Bool) : Wertung := und f.vorgesehen (ofBool (!f.brauchtEinwilligung || einwilligung))

/-- § 55b Abs 1 Satz 2: Darf das Ergebnis an Dienstgeber oder anfragende Behörde gehen? In den Fällen, die Satz 1 ausnimmt, auch ohne Einwilligung.
    * @key p55b/abs1/satz2 -/
def Fall.darfErgebnisWeitergeben (f : Fall) (geprueft : Wertung) (einwilligungInWeitergabe : Bool) : Wertung :=
  und geprueft (ofBool (!f.brauchtEinwilligung || einwilligungInWeitergabe))

/-- § 55b Abs 1 Satz 4: Muss die Sicherheitserklärung auch die Volljährigen im Haushalt erfassen?
    * @key p55b/abs1/satz4 -/
def haushaltMitpruefen (zugang : Stufe) : Bool := zugang == .strengGeheim

/-- § 55 Abs 4: Darf die Polizei auch andere Behörden befragen und weitere Daten verarbeiten?
    * @key p55/abs4 -/
def erweiterteErmittlung (zugang : Stufe) (ueberwachungsergebnisse : Bool) : Bool := decide (Stufe.geheim.rang ≤ zugang.rang) || ueberwachungsergebnisse

/-- § 55b Abs 3 Satz 1: Darf sie bei der erweiterten Ermittlung danach fragen?
    * @key p55b/abs3/satz1 -/
def darfNachfragen (erweitert angabeInErklaerung : Bool) : Bool := erweitert && angabeInErklaerung

/-- § 55b Abs 3 Satz 2: Muss der Betroffene sich äußern können?
    * @key p55b/abs3/satz2 -/
def mussAnhoeren (erweitert ergebnisWiderspricht : Bool) : Bool := erweitert && ergebnisWiderspricht

inductive Wiederholung where
  | nichtErlaubt
  | erlaubt
  | verpflichtend
  deriving DecidableEq, Repr

/-- § 55a Abs 4: Was gilt an diesem Tag für eine neue Überprüfung? `voraussetzungen`: Die Voraussetzungen bestehen weiter; dazu gehört die Einwilligung, wo § 55b Abs 1 sie verlangt. `zweifel`: Anhaltspunkte, dass jemand nicht mehr vertrauenswürdig ist.
    * @key p55a/abs4/satz1
    * @key p55a/abs4/satz2
    * @key p55a/abs4/satz3
    * @key p55a/abs4/satz4 -/
def wiederholung (voraussetzungen ueberwachungsergebnisse zweifel einwilligungVorzeitig : Bool) (letzte tag : Datum) : Wiederholung :=
  if !voraussetzungen then .nichtErlaubt
  else if zweifel then .verpflichtend
  else if ueberwachungsergebnisse && le (plusJahre letzte 2) tag then .verpflichtend
  else if le (plusJahre letzte 3) tag || einwilligungVorzeitig then .erlaubt
  else .nichtErlaubt

/-- § 55b Abs 2: Ist nur der Innenminister zuständig?
    * @key p55b/abs2 -/
def nurInnenminister (internationaleOrganisation oberstesBundesorgan : Bool) : Bool := internationaleOrganisation || oberstesBundesorgan

/-- § 55b Abs 4: Muss ein Amt Auskunft geben, damit die Polizei die Angaben prüfen kann? `sperreGegenBeide`: Eine Auskunftsbeschränkung gilt gegenüber dem Betroffenen und gegenüber der Sicherheitsbehörde.
    * @key p55b/abs4/satz1
    * @key p55b/abs4/satz2 -/
def amtMussAntworten (zurPruefungNoetig sperreGegenBetroffenen sperreGegenBehoerde : Bool) : Bool :=
  zurPruefungNoetig && !(sperreGegenBetroffenen && sperreGegenBehoerde)

/-- § 55b Abs 5: Trägt das Unternehmen die Kosten? Dann wird erst nach Zahlung geprüft.
    * @key p55b/abs5/satz1
    * @key p55b/abs5/satz3 -/
def Fall.unternehmenZahltVorher : Fall → Bool
  | .unternehmen .. => true
  | _ => false

/-- Drei Stufen, jede baut auf der vorigen auf. -/
theorem spg_su_stufen :
    stufe true true false false = .vertraulich ∧ stufe true true true false = .geheim ∧ stufe true true true true = .strengGeheim ∧ stufe false true true true = .keine ∧ stufe true false true true = .keine ∧
    stufe true true false true = .vertraulich ∧ vertrauenswuerdig nein = ja ∧ vertrauenswuerdig ja = nein ∧
    [Stufe.keine, .vertraulich, .geheim, .strengGeheim].map Stufe.rang = [0, 1, 2, 3] := by
  decide

/-- Befund: Wer überprüft werden muss und wer überprüft werden kann. Ein gewöhnlicher Job gehört nicht dazu. -/
theorem spg_su_faelle :
    Fall.ueberwachungsergebnisse.mussErfolgen = ja ∧ (Fall.behoerde true ja).mussErfolgen = ja ∧ (Fall.behoerde false ja).mussErfolgen = nein ∧ (Fall.behoerde true nein).mussErfolgen = nein ∧
    (Fall.diplomat true).mussErfolgen = ja ∧ (Fall.diplomat false).mussErfolgen = nein ∧ (Fall.unternehmen true ja nein).mussErfolgen = ja ∧ (Fall.unternehmen true nein ja).mussErfolgen = ja ∧ (Fall.unternehmen true nein nein).mussErfolgen = nein ∧
    (Fall.unternehmen false ja ja).mussErfolgen = nein ∧ (Fall.mitbewohner true).mussErfolgen = ja ∧ (Fall.mitbewohner false).mussErfolgen = nein ∧ (Fall.internationaleOrganisation true true).mussErfolgen = ja ∧
    (Fall.internationaleOrganisation true false).mussErfolgen = nein ∧ (Fall.internationaleOrganisation false true).mussErfolgen = nein ∧ Fall.andererJob.mussErfolgen = nein ∧ Fall.umfeldGeschuetzter.mussErfolgen = nein ∧
    Fall.umfeldGeschuetzter.vorgesehen = ja ∧ (Fall.behoerde true ja).vorgesehen = ja ∧ (Fall.behoerde false ja).vorgesehen = offen ∧ (Fall.unternehmen false ja ja).vorgesehen = offen ∧ Fall.andererJob.vorgesehen = nein ∧
    haushaltMitpruefen .strengGeheim = true ∧ haushaltMitpruefen .geheim = false := by
  decide

/-- Befund: Ohne Einwilligung keine Überprüfung und keine Weitergabe des Ergebnisses, außer in zwei Fällen. -/
theorem spg_su_einwilligung :
    (Fall.unternehmen true ja nein).darfPruefen false = nein ∧ (Fall.unternehmen true ja nein).darfPruefen true = ja ∧ (Fall.behoerde true ja).darfPruefen false = nein ∧ (Fall.mitbewohner true).darfPruefen false = nein ∧
    Fall.umfeldGeschuetzter.darfPruefen false = ja ∧ (Fall.diplomat true).darfPruefen false = ja ∧ Fall.andererJob.darfPruefen true = nein ∧ Fall.ueberwachungsergebnisse.darfPruefen false = nein ∧
    (Fall.internationaleOrganisation true true).darfPruefen false = nein ∧ 
    (Fall.behoerde true ja).darfErgebnisWeitergeben ja false = nein ∧ (Fall.behoerde true ja).darfErgebnisWeitergeben ja true = ja ∧ (Fall.behoerde true ja).darfErgebnisWeitergeben nein true = nein ∧
    Fall.umfeldGeschuetzter.darfErgebnisWeitergeben ja false = ja ∧ (Fall.diplomat true).darfErgebnisWeitergeben ja false = ja := by
  decide

/-- Bei geheimer Information darf die Polizei weiter ermitteln, aber nur die Angaben der Erklärung prüfen. -/
theorem spg_su_erweitert :
    erweiterteErmittlung .vertraulich false = false ∧ erweiterteErmittlung .geheim false = true ∧ erweiterteErmittlung .strengGeheim false = true ∧ erweiterteErmittlung .keine true = true ∧
    darfNachfragen true true = true ∧ darfNachfragen true false = false ∧ darfNachfragen false true = false ∧ mussAnhoeren true true = true ∧ mussAnhoeren true false = false ∧ mussAnhoeren false true = false := by
  decide

/-- Nach drei Jahren darf, bei Überwachungsergebnissen muss nach zwei Jahren wiederholt werden; bei Zweifeln sofort. -/
theorem spg_su_wiederholung :
    let l : Datum := ⟨2024, 5, 10⟩
    wiederholung true false false false l ⟨2027, 5, 9⟩ = .nichtErlaubt ∧ wiederholung true false false false l ⟨2027, 5, 10⟩ = .erlaubt ∧ wiederholung true true false false l ⟨2026, 5, 9⟩ = .nichtErlaubt ∧
    wiederholung true true false false l ⟨2026, 5, 10⟩ = .verpflichtend ∧ wiederholung true false true false l ⟨2024, 6, 1⟩ = .verpflichtend ∧ wiederholung true false false true l ⟨2024, 6, 1⟩ = .erlaubt ∧
    wiederholung true false false false l ⟨2026, 6, 1⟩ = .nichtErlaubt ∧ wiederholung false false true true l ⟨2030, 1, 1⟩ = .nichtErlaubt := by
  decide +kernel

/-- Zuständigkeit und Auskunft anderer Ämter. -/
theorem spg_su_verfahren :
    nurInnenminister true false = true ∧ nurInnenminister false true = true ∧ nurInnenminister false false = false ∧ amtMussAntworten true false false = true ∧ amtMussAntworten true true false = true ∧
    amtMussAntworten true false true = true ∧ amtMussAntworten true true true = false ∧ amtMussAntworten false false false = false := by
  decide

/-- Befund: Verlangt ein Unternehmen die Überprüfung, zahlt es, und zwar vorher. -/
theorem spg_su_kosten :
    (Fall.unternehmen true ja nein).unternehmenZahltVorher = true ∧ (Fall.behoerde true ja).unternehmenZahltVorher = false := by
  decide

end AustrianLawLean.SPG.Sicherheitsueberpruefung
