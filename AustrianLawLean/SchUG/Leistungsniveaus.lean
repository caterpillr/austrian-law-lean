import AustrianLawLean.SchUG.Rueckwaertsfrist
import AustrianLawLean.SchUG.Jahresbeurteilung

/-!
# Leistungsniveaus: Zuordnung, Aufnahmsprüfung, Wechsel (§§ 31a, 31b, 31c SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 31a (`NOR40216850`), § 31b (`NOR40212095`), § 31c (`NOR40212099`).

* **Zuordnung:** Die Schule beobachtet höchstens zwei Wochen und teilt das Niveau in drei Tagen schriftlich mit, an ganzjährigen Berufsschulen in acht.
* **Aufnahmsprüfung ins höhere Niveau:** Anmeldung in fünf Tagen, an ganzjährigen Berufsschulen in acht. Bis zum Ergebnis sitzt der Schüler im höheren Niveau.
* **„Nicht genügend“ im höheren Niveau:** Der Schüler wechselt ins niedrigere.
* **Höheres Niveau im nächsten Schuljahr:** Den Antrag stellt der Schüler spätestens vier Wochen vor Ende des Unterrichtsjahres.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). Beim VfGH zu §§ 31a und 31b je ein Treffer: G 39/2021, 8. 6. 2021 (`ECLI:AT:VFGH:2021:G39.2021`), ein Antrag zu den Leistungsniveaus der Mittelschule, zur Auslegung hier nicht verwertet. Sonst keiner.

## Zweifel

* **Mitteilung der Zuordnung an freien Tagen (§ 31b Abs 2):** Ob § 74 Abs 4 auch die Frist der Schule verlängert, ist `offen`.
* **Vier Wochen vor Ende des Unterrichtsjahres (§ 31b Abs 7):** Das Unterrichtsjahr endet mit dem Beginn der Hauptferien am Samstag. Ob man von diesem Samstag oder vom Freitag davor zurückrechnet, ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10009600/p31a/abs1: Förderung nach dem Leistungsniveau „Standard AHS“.
* @nicht-modelliert 10009600/p31a/abs2: Liste der Fördermaßnahmen.
* @nicht-modelliert 10009600/p31a/abs3: Dasselbe für die Polytechnische Schule.
* @nicht-modelliert 10009600/p31b/abs1/satz3: Wozu der Beobachtungszeitraum dient.
* @nicht-modelliert 10009600/p31b/abs2/satz1: Welche Lehrer die Zuordnung vornehmen.
* @nicht-modelliert 10009600/p31b/abs2/satz2: Zuordnung durch einen einzelnen Lehrer.
* @nicht-modelliert 10009600/p31b/abs3/satz2: Prüfer und Beisitzer.
* @nicht-modelliert 10009600/p31b/abs3/z1: Prüfer.
* @nicht-modelliert 10009600/p31b/abs3/z2: Beisitzer.
* @nicht-modelliert 10009600/p31b/abs3/s1/satz1: Prüfer, wenn nur ein Lehrer das Fach unterrichtet.
* @nicht-modelliert 10009600/p31b/abs3/s1/satz2: Wer die Prüfung beurteilt.
* @nicht-modelliert 10009600/p31b/abs6: Wer während des Jahres über den Wechsel entscheidet.
* @nicht-modelliert 10009600/p31b/abs7/satz2: Bekanntgabe am folgenden Schultag.
* @nicht-modelliert 10009600/p31c/t1/satz1: Allgemeine Sonderschule: Förderung in einer anderen Schulstufe in Deutsch und Mathematik.
* @nicht-modelliert 10009600/p31c/t1/satz4: Fundstelle im Gesetzestext.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 31a, 31b, 31c SchUG: Zuordnung zu Leistungsniveaus, Anmeldung zur Aufnahmsprüfung, Wechsel des Niveaus | `anmeldung_fuenf_tage`, `niveau_bis_zum_ergebnis`, `fuenfer_wechselt_niveau`, `antrag_vier_wochen_vor_schulschluss`

namespace AustrianLawLean.SchUG.Leistungsniveaus

open AustrianLawLean.Grundlagen (Datum Bundesland)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Grundlagen.Fristende
open AustrianLawLean.SchUG.Aufsteigen (Note)

/-- Die beiden Leistungsniveaus. -/
inductive Niveau where
  | hoeheres
  | niedrigeres
  deriving DecidableEq, Repr

/-! ### Erste Zuordnung (§ 31b Abs 1 bis 3) -/

/-- § 31b Abs 1 Satz 2: Ist der Beobachtungszeitraum erlaubt? Höchstens zwei Wochen; erster und letzter Tag zählen mit.
    * @key 10009600/p31b/abs1/satz1
    * @key 10009600/p31b/abs1/satz2 -/
def beobachtungErlaubt (von bis : Datum) : Bool := Datum.le von bis && decide (bis.toTag < von.toTag + 14)

/-- § 31b Abs 1 Satz 4: Muss ein Schüler der Berufsschule sofort ins höhere Niveau? Ja, wenn er den Fachbereich an einer anderen berufsbildenden Schule oder an der Polytechnischen Schule abgeschlossen hat.
    * @key 10009600/p31b/abs1/satz4 -/
def sofortHoeheres (berufsschule fachbereichAbgeschlossen : Bool) : Bool := berufsschule && fachbereichAbgeschlossen

/-- § 31b Abs 2 Satz 3: Hat die Schule die Zuordnung rechtzeitig schriftlich mitgeteilt? In drei Tagen, an ganzjährigen Berufsschulen in acht.
    * @key 10009600/p31b/abs2/satz3 -/
def mitteilungRechtzeitig (ganzjaehrigeBerufsschule : Bool) (zuordnung mitteilung : Datum) : Wertung :=
  (Rueckwaertsfrist.mitOderOhneVerlaengerung (zuordnung.toTag + if ganzjaehrigeBerufsschule then 8 else 3)).rechtzeitig mitteilung.toTag

/-- § 31b Abs 3 Satz 1 mit § 74: Der letzte Tag für die Anmeldung zur Aufnahmsprüfung ins höhere Niveau: der fünfte Tag nach der Bekanntgabe, an ganzjährigen Berufsschulen der achte, an einem Samstag, Sonntag oder Feiertag der nächste Werktag. -/
def anmeldeschluss (ganzjaehrigeBerufsschule : Bool) (bekanntgabe : Datum) : Ende :=
  Regel.art5.ende argKalender (bekanntgabe.toTag + if ganzjaehrigeBerufsschule then 8 else 5)

/-- § 31b Abs 3 Satz 1: Kommt die Anmeldung zur Aufnahmsprüfung rechtzeitig?
    * @key 10009600/p31b/abs3/satz1 -/
def anmeldungRechtzeitig (ganzjaehrigeBerufsschule : Bool) (bekanntgabe anmeldung : Datum) : Wertung :=
  (anmeldeschluss ganzjaehrigeBerufsschule bekanntgabe).rechtzeitig anmeldung.toTag

/-- § 31b Abs 3 Satz 5 und 6: In welchem Niveau wird der Schüler unterrichtet, der sich zur Aufnahmsprüfung angemeldet hat? `ergebnis`: `none`, solange es noch keines gibt.
    * @key 10009600/p31b/abs3/s1/satz3
    * @key 10009600/p31b/abs3/s1/satz4 -/
def nachAnmeldung (zugeordnet : Niveau) (ergebnis : Option Bool) : Niveau :=
  match ergebnis with
  | none | some true => .hoeheres
  | some false => zugeordnet

/-! ### Wechsel des Niveaus (§ 31b Abs 4, 5 und 7) -/

/-- § 31b Abs 4 und 5: In welches Niveau gehört der Schüler nach dieser Note? Im höheren Niveau führt „Nicht genügend“ ins niedrigere, an der Berufsschule kann die Schule mit Zustimmung des Schülers (`wechselMitZustimmung`) auch bei „Genügend“ wechseln; ob sie es tut, ist offen (`none`). Im niedrigeren führt die Erwartung, dass er die höheren Anforderungen erfüllt, ins höhere; ist sie offen, ist es auch das Ergebnis (`none`).
    * @key 10009600/p31b/abs4
    * @key 10009600/p31b/abs5/satz1
    * @key 10009600/p31b/abs5/satz2
    * @key 10009600/p31b/abs5/satz3 -/
def niveauNachNote (jetzt : Niveau) (note : Note) (berufsschule wechselMitZustimmung : Bool) (erfuelltHoehereAnforderungen : Wertung) : Option Niveau :=
  match jetzt with
  | .hoeheres =>
    if note = .nichtGenuegend then some .niedrigeres
    else if note = .genuegend ∧ berufsschule = true ∧ wechselMitZustimmung = true then none
    else some .hoeheres
  | .niedrigeres =>
    match erfuelltHoehereAnforderungen with
    | .ja => some .hoeheres
    | .nein => some .niedrigeres
    | .offen => none

/-- § 31b Abs 7 Satz 1: Bis wann der Schüler beantragen kann, im nächsten Schuljahr im höheren Niveau unterrichtet zu werden: vier Wochen vor Ende des Unterrichtsjahres. -/
def antragsschluss (bl : Bundesland) (jahr : Nat) : Ende :=
  let samstag := (Jahresbeurteilung.ferienbeginn bl jahr).toTag
  Rueckwaertsfrist.ende (samstag - 1 - 28) (samstag - 28)

/-- § 31b Abs 7 Satz 1: Kommt der Antrag rechtzeitig? Er gilt für das laufende Unterrichtsjahr. Ab dem Beginn der Hauptferien zählt schon das nächste.
    * @key 10009600/p31b/abs7/satz1 -/
def antragRechtzeitig (bl : Bundesland) (antrag : Datum) : Wertung :=
  let endjahr := if Datum.lt antrag (Jahresbeurteilung.ferienbeginn bl antrag.jahr) then antrag.jahr else antrag.jahr + 1
  (antragsschluss bl endjahr).rechtzeitig antrag.toTag

/-! ### Allgemeine Sonderschule (§ 31c) -/

/-- Welche andere Schulstufe der Schüler in Deutsch oder Mathematik besuchen soll. -/
inductive AndereStufe where
  | naechstniedrigere
  | naechsthoehere
  deriving DecidableEq, Repr

/-- § 31c Satz 2 und 3: Dürfen die Eltern ihr Kind in der Allgemeinen Sonderschule für Deutsch oder Mathematik in einer anderen Stufe anmelden? Die Schulkonferenz muss feststellen, dass es dort besser gefördert wird. In die niedrigere Stufe geht es nur, wenn sonst ein „Nicht genügend“ zu erwarten ist.
    * @key 10009600/p31c/t1/satz2
    * @key 10009600/p31c/t1/satz3 -/
def andereStufeErlaubt (s : AndereStufe) (bessereFoerderung fuenferZuErwarten : Wertung) : Wertung :=
  und bessereFoerderung (if s = .naechstniedrigere then fuenferZuErwarten else .ja)

/-! ### Sätze -/

/-- **Zuordnung:** Beobachtet wird höchstens zwei Wochen. Fällt der dritte Tag für die Mitteilung auf einen Sonntag, ist der Montag offen. -/
theorem zuordnung_mitteilen :
    beobachtungErlaubt ⟨2027, 9, 6⟩ ⟨2027, 9, 19⟩ = true ∧ beobachtungErlaubt ⟨2027, 9, 6⟩ ⟨2027, 9, 20⟩ = false ∧
    beobachtungErlaubt ⟨2027, 9, 7⟩ ⟨2027, 9, 6⟩ = false ∧
    mitteilungRechtzeitig false ⟨2027, 9, 20⟩ ⟨2027, 9, 23⟩ = .ja ∧ mitteilungRechtzeitig false ⟨2027, 9, 20⟩ ⟨2027, 9, 24⟩ = .nein ∧
    mitteilungRechtzeitig false ⟨2027, 9, 16⟩ ⟨2027, 9, 20⟩ = .offen ∧ mitteilungRechtzeitig true ⟨2027, 9, 20⟩ ⟨2027, 9, 28⟩ = .ja ∧
    mitteilungRechtzeitig true ⟨2027, 9, 20⟩ ⟨2027, 9, 29⟩ = .nein := by decide +kernel

example : sofortHoeheres true true = true ∧ sofortHoeheres true false = false ∧ sofortHoeheres false true = false := by decide

/-- **Anmeldung zur Aufnahmsprüfung:** Bekanntgabe am Mittwoch, 22. September 2027: bis Montag, 27. September. Bekanntgabe am Montag, 20. September: Der fünfte Tag ist ein Samstag, also ebenfalls bis Montag. -/
theorem anmeldung_fuenf_tage :
    anmeldungRechtzeitig false ⟨2027, 9, 22⟩ ⟨2027, 9, 27⟩ = .ja ∧ anmeldungRechtzeitig false ⟨2027, 9, 22⟩ ⟨2027, 9, 28⟩ = .nein ∧
    anmeldungRechtzeitig false ⟨2027, 9, 20⟩ ⟨2027, 9, 27⟩ = .ja ∧ anmeldungRechtzeitig false ⟨2027, 9, 20⟩ ⟨2027, 9, 28⟩ = .nein ∧
    anmeldungRechtzeitig true ⟨2027, 9, 20⟩ ⟨2027, 9, 28⟩ = .ja ∧ anmeldungRechtzeitig true ⟨2027, 9, 20⟩ ⟨2027, 9, 29⟩ = .nein := by decide +kernel

/-- **Bis zum Ergebnis der Aufnahmsprüfung** wird der Schüler im höheren Niveau unterrichtet, danach nur, wenn er besteht. -/
theorem niveau_bis_zum_ergebnis :
    nachAnmeldung .niedrigeres none = .hoeheres ∧ nachAnmeldung .niedrigeres (some true) = .hoeheres ∧ nachAnmeldung .niedrigeres (some false) = .niedrigeres := by decide

/-- **Ein Fünfer im höheren Niveau** führt ins niedrigere, ein Vierer nicht. An der Berufsschule kann die Schule mit Zustimmung des Schülers auch bei einem Vierer wechseln, sie muss nicht. -/
theorem fuenfer_wechselt_niveau :
    niveauNachNote .hoeheres .nichtGenuegend false false .nein = some .niedrigeres ∧ niveauNachNote .hoeheres .genuegend false true .nein = some .hoeheres ∧
    niveauNachNote .hoeheres .genuegend true true .nein = none ∧ niveauNachNote .hoeheres .genuegend true false .nein = some .hoeheres ∧
    niveauNachNote .hoeheres .befriedigend true true .nein = some .hoeheres ∧ niveauNachNote .niedrigeres .gut false false .ja = some .hoeheres ∧
    niveauNachNote .niedrigeres .genuegend false false .nein = some .niedrigeres ∧ niveauNachNote .niedrigeres .gut false false .offen = none := by decide

/-- **Antrag für das nächste Schuljahr:** 2027 in Wien sicher bis Freitag, 4. Juni, in Tirol sicher bis Freitag, 11. Juni. Bis zum Montag danach ist es offen. -/
theorem antrag_vier_wochen_vor_schulschluss :
    [4, 5, 7, 8].map (fun t => antragRechtzeitig .wien ⟨2027, 6, t⟩) = [.ja, .offen, .offen, .nein] ∧
    [11, 14, 15].map (fun t => antragRechtzeitig .tirol ⟨2027, 6, t⟩) = [.ja, .offen, .nein] := by decide +kernel

/-- **Antrag im Herbst:** Wer ihn im September oder Dezember 2027 stellt, ist für das Schuljahr 2027/28 rechtzeitig dran. Am letzten Schultag im Juli ist es für das alte Schuljahr zu spät. -/
theorem antrag_im_herbst_rechtzeitig :
    [(⟨2027, 7, 2⟩ : Datum), ⟨2027, 7, 3⟩, ⟨2027, 9, 10⟩, ⟨2027, 12, 31⟩, ⟨2028, 1, 1⟩].map (antragRechtzeitig .wien) = [.nein, .ja, .ja, .ja, .ja] ∧
    [(⟨2027, 7, 9⟩ : Datum), ⟨2027, 7, 10⟩].map (antragRechtzeitig .tirol) = [.nein, .ja] := by decide +kernel

example : andereStufeErlaubt .naechstniedrigere .ja .ja = .ja ∧ andereStufeErlaubt .naechstniedrigere .ja .nein = .nein ∧ andereStufeErlaubt .naechsthoehere .ja .nein = .ja ∧
    andereStufeErlaubt .naechsthoehere .nein .ja = .nein := by decide

example : beobachtungErlaubt ⟨2027, 9, 6⟩ ⟨2027, 9, 6⟩ = true := by decide +kernel

end AustrianLawLean.SchUG.Leistungsniveaus
