import AustrianLawLean.JournG.FreieMitarbeiter

/-!
# Journalistengesetz: Abschluss, Geltung, Erlöschen und Nachwirkung der Gesamtverträge (§§ 17, 18, 19 Abs 3, 22 Abs 3 bis 5, 23 JournG)

Journalistengesetz (JournG), StGBl. Nr. 88/1920, Gesetzesnummer 10008068. Fassung: RIS, geltende Fassung am
25. Dezember 2026, CC BY 4.0. § 17 (`NOR12161619`), § 18 (`NOR12161620`), § 19 (`NOR12161621`), § 22 (`NOR12161624`), § 23
(`NOR12161625`), alle ab 1. 9. 1999.

Zitate:
* **§ 17 Abs 1 Satz 2 JournG:** „Die Gesamtverträge bedürfen der Schriftform.“
* **§ 17 Abs 2 Satz 1 JournG:** „Zum Abschluß von Gesamtverträgen sind kollektivvertragsfähige juristische Personen befugt.“
* **§ 17 Abs 2 Satz 2 JournG:** „Wird einer auf freiwilliger Mitgliedschaft beruhenden Berufsvereinigung die
  Kollektivvertragsfähigkeit zuerkannt und schließt diese einen Gesamtvertrag ab, so verliert die in Betracht kommende
  gesetzliche Interessenvertretung hinsichtlich der Mitglieder der Berufsvereinigung die Fähigkeit zum Abschluß von
  Gesamtverträgen für die Dauer der Geltung und für den Geltungsbereich des von der Berufsvereinigung abgeschlossenen
  Gesamtvertrages.“
* **§ 17 Abs 3 Satz 2 JournG:** „Sondervereinbarungen sind, sofern sie der Gesamtvertrag nicht ausschließt, nur gültig, soweit
  sie für die ständigen freien Mitarbeiter im Sinne des § 16 günstiger sind oder Angelegenheiten betreffen, die im
  Gesamtvertrag nicht geregelt sind.“
* **§ 18 Abs 1 JournG:** „Der Gesamtvertrag erstreckt sich, sofern er nicht anderes bestimmt, innerhalb seines räumlichen,
  fachlichen und persönlichen Geltungsbereiches auf ständige freie Mitarbeiter im Sinne des § 16 und auf Medienunternehmen
  (Mediendienste), die zur Zeit des Abschlusses des Gesamtvertrages Mitglieder einer am Gesamtvertrag beteiligten Körperschaft
  waren oder später werden (Vertragsparteien).“
* **§ 18 Abs 2 JournG:** „Geht der Betrieb oder ein Teil des Betriebes eines Medienunternehmens (Mediendienstes), das (der)
  einem Gesamtvertrag unterliegt, auf einen Dritten über, so erstreckt sich der Gesamtvertrag auch auf diesen.“
* **§ 19 Abs 3 JournG:** „Die Rechtswirkungen des Gesamtvertrages treten auch für nichtvertragsangehörige ständige freie
  Mitarbeiter im Sinne des § 16 ein, die von einem vertragsangehörigen Medienunternehmen (Mediendienst) beschäftigt werden.
  Dies gilt jedoch nur solange, als für diese ständigen freien Mitarbeiter im Sinne des § 16 nicht ein anderer Gesamtvertrag
  abgeschlossen wird.“
* **§ 22 Abs 3 JournG:** „Verliert eine Berufsvereinigung die Kollektivvertragsfähigkeit, so erlöschen die von ihr
  abgeschlossenen Gesamtverträge mit dem Tag, an dem die Entscheidung über das Erlöschen der Kollektivvertragsfähigkeit im
  „Amtsblatt zur Wiener Zeitung“ kundgemacht wird.“
* **§ 22 Abs 4 JournG:** „Ein von einer gesetzlichen Interessenvertretung abgeschlossener Gesamtvertrag erlischt für die
  Mitglieder einer zum Abschluß eines Gesamtvertrages fähigen Berufsvereinigung mit dem Tag, an dem ein von der
  Berufsvereinigung abgeschlossener Gesamtvertrag wirksam wird.“
* **§ 22 Abs 5 Satz 1 JournG:** „Das Bundesministerium für Arbeit, Gesundheit und Soziales hat das Erlöschen des
  Gesamtvertrages jeweils binnen einer Woche nach dem Einlangen der Anzeige gemäß Abs. 2 sowie nach dem in Abs. 3 und 4
  bezeichneten Tag im „Amtsblatt zur Wiener Zeitung“ kundzumachen.“
* **§ 22 Abs 5 Satz 2 JournG:** „Die Kosten der Kundmachung sind von den Vertragsparteien des erloschenen Gesamtvertrages zu
  gleichen Teilen zu tragen.“
* **§ 23 JournG:** „Die Rechtswirkungen des Gesamtvertrages bleiben nach seinem Erlöschen für Vertragsverhältnisse, die
  unmittelbar vor seinem Erlöschen durch ihn erfaßt waren, so lange aufrecht, als für diese Vertragsverhältnisse nicht ein neuer
  Gesamtvertrag wirksam oder nicht ein neuer Einzelvertrag abgeschlossen wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wie das Modell liest

* **Funktionen ohne Tag** (`abschlussWirksam`, `gesetzlicheVertretungBefugt`, `sondervereinbarungZulaessigNach17`,
  `erloeschenstag`) gelten für die Fassung seit 1. September 1999.
* **§ 19 Abs 3 nach Betriebsübergang:** Der Dritte nach § 18 Abs 2 wird wie ein vertragsangehöriges Unternehmen behandelt
  (**Lesart**: Der Gesamtvertrag „erstreckt sich der Gesamtvertrag auch auf diesen“).
* **Zeitraum:** Die Fassung gilt seit 1. September 1999. Die Funktionen mit Tagen beantworten erst Tage ab diesem Datum (vorher
  `none` oder `offen`); die Fristrechnung (§ 22 Abs 5) zählt Tage erst ab dem 1. Jänner 2000.
* **§ 18 Abs 1:** Wer bei Abschluss Mitglied war oder später Mitglied wird, ist erfasst. Zum Austritt sagt der Text nichts, das
  Modell fragt nicht danach (wer bei Abschluss Mitglied war, bleibt es im Sinn des Absatzes; **Lesart** des Wortes „waren“).
  Bestimmt der Gesamtvertrag anderes, ist die Antwort `offen` (der Inhalt ist nicht Gegenstand des Modells); der Vorbehalt
  steht nur in Abs 1, nicht beim Betriebsübergang nach Abs 2.
* **§ 19 Abs 3:** Für nichtvertragsangehörige Mitarbeiter endet die Wirkung mit dem *Abschluss* eines anderen Gesamtvertrags für
  diese (Wortlaut „abgeschlossen wird“), nicht erst mit dessen Wirksamkeit.
* **§ 23:** Am Tag, an dem der neue Gesamtvertrag wirksam oder der neue Einzelvertrag abgeschlossen wird, wirkt der alte nicht
  mehr nach (**Lesart**: Der neue gilt ab diesem Tag). Ob ein schon vor dem Erlöschen abgeschlossener Einzelvertrag ein
  „neuer“ ist, bleibt `offen`.
* **§ 22 Abs 5:** „binnen einer Woche nach“ wird wie die anderen Fristen des Gesetzes in `FreieMitarbeiter.fristGewahrt`
  gerechnet (sieben Tage, Art 5 EuFrÜb).

## Geltungsbeginn

§§ 16 bis 23 gelten in der geltenden Fassung seit 1. September 1999 (§ 24 Abs 3, BGBl. I Nr. 178/1999). Für frühere Tage
antworten `erstrecktSich`, `giltFuerMitarbeiter` und `wirktNach` mit `none`; `erloeschenstag` und
`erloeschensKundmachungRechtzeitig` prüfen diesen Stichtag nicht. Gelesen: § 24; er enthält keine Übergangsregel für bestehende Gesamtverträge.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "JournG §19"` und `"JournG §23"` bei Justiz, VwGH und VfGH: je 0 Treffer. §§ 17, 18
und 22 bei der Justiz: keine Treffer (Abfrage des Moduls `FreieMitarbeiter`, 13. Dezember 2026).

## Befunde

* **Außenseiter stehen wie Mitglieder, bis ein anderer Gesamtvertrag abgeschlossen wird** (`aussenseiter_wie_mitglied`).
* **Ein Gesamtvertrag der Berufsvereinigung nach § 22 Abs 4 lässt keine Nachwirkung zu** (`abloesung_ohne_nachwirkung`): Er
  wird am Tag des Erlöschens wirksam, und § 23 endet mit der Wirksamkeit eines neuen Gesamtvertrags (für Mitglieder der
  Vereinigung, die dieser Vertrag erfasst).

## Kundmachung auf EVI

**Heute:** § 6 Abs 1 Satz 1 WZEVI-Gesetz (`NOR40252952`): „Die in Bundesgesetzen angeordneten Verlautbarungen in der Wiener Zeitung oder im Amtsblatt zur Wiener Zeitung haben anstelle dieses Mediums auf EVI zu erfolgen.“ (seit 1. Juli 2023, § 12 Abs 1 und 2, `NOR40269681`). EVI ist die Elektronische Verlautbarungs- und Informationsplattform des Bundes. Die Kundmachung nach §§ 16 bis 23 erfolgt heute auf EVI; die Zählung ab dem folgenden Tag bleibt.

## Nicht modelliert

* Inhalt eines Gesamtvertrags (§ 17 Abs 1 Satz 1: Honorarbedingungen, Aufwandsersätze, Rechtsbezeichnungen) und der
  Geltungsbereich nach Raum, Fach und Person (Eingabe `imGeltungsbereich`).
* § 17 Abs 3 Satz 1 nur als Unwirksamkeit einer aufhebenden oder beschränkenden Einzelabrede; die Günstigkeit ist eine Wertung.
* § 19 Abs 1 (die Bestimmungen werden Bestandteil der Einzelverträge) und § 22 Abs 6 (Vormerkung im Kataster).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 18, 19 Abs 3, 22 Abs 3 bis 5, 23 JournG | `gilt_faelle`, `abloesung_ohne_nachwirkung`, `nachwirkung_endet_mit_neuem`

set_option autoImplicit false

namespace AustrianLawLean.JournG.Gesamtvertraege

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.JournG.FreieMitarbeiter

/-! ## § 17: Abschluss -/

/-- § 17 Abs 1 und 2 Satz 1: Kann der Gesamtvertrag zustande kommen? Schriftform und auf beiden Seiten eine
    kollektivvertragsfähige juristische Person (Lesart: die Befugnis braucht jede Vertragspartei).

    @key 10008068/p17/abs1
    @key 10008068/p17/abs2/satz1 -/
def abschlussWirksam (schriftlich parteiEins parteiZwei : Bool) : Bool := schriftlich && parteiEins && parteiZwei

theorem abschluss_faelle :
    abschlussWirksam true true true = true ∧ abschlussWirksam false true true = false ∧
    abschlussWirksam true false true = false ∧ abschlussWirksam true true false = false := by decide

/-- § 17 Abs 2 Satz 2: Hat die gesetzliche Interessenvertretung für diese Person noch die Fähigkeit zum Abschluss? Sie verliert
    sie nur, wenn die Person Mitglied einer Berufsvereinigung ist, deren Gesamtvertrag gerade gilt und sie in dessen
    Geltungsbereich fällt.

    @key 10008068/p17/abs2/satz2 -/
def gesetzlicheVertretungBefugt (mitgliedDerVereinigung vertragGilt imGeltungsbereich : Bool) : Bool :=
  !(mitgliedDerVereinigung && vertragGilt && imGeltungsbereich)

theorem gesamtvertrag_vertretung_faelle :
    gesetzlicheVertretungBefugt true true true = false ∧ gesetzlicheVertretungBefugt false true true = true ∧
    gesetzlicheVertretungBefugt true false true = true ∧ gesetzlicheVertretungBefugt true true false = true := by decide

/-- § 17 Abs 3: Darf die Einzelabrede neben dem Gesamtvertrag gelten? `ausgeschlossen`: Der Gesamtvertrag schließt
    Sondervereinbarungen aus. `hebtAuf`: Sie hebt eine Bestimmung des Gesamtvertrags auf oder beschränkt sie (Satz 1; dann
    kann sie nicht günstiger sein). `ja` heißt nur, dass § 17 Abs 3 nicht entgegensteht.

    @key 10008068/p17/abs3 -/
def sondervereinbarungZulaessigNach17 (ausgeschlossen : Bool) (hebtAuf guenstiger nichtGeregelt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (!ausgeschlossen)) (Wertung.und hebtAuf.nicht (Wertung.oder guenstiger nichtGeregelt))

/-- Ein Ausschluss im Gesamtvertrag geht jeder Günstigkeit vor. -/
theorem ausschluss_vor_guenstigkeit (h g n : Wertung) : sondervereinbarungZulaessigNach17 true h g n = .nein := by
  cases h <;> cases g <;> cases n <;> decide

theorem sondervereinbarung_faelle :
    sondervereinbarungZulaessigNach17 false .nein .ja .nein = .ja ∧
    sondervereinbarungZulaessigNach17 false .nein .nein .ja = .ja ∧
    sondervereinbarungZulaessigNach17 false .nein .nein .nein = .nein ∧
    sondervereinbarungZulaessigNach17 false .ja .ja .ja = .nein ∧
    sondervereinbarungZulaessigNach17 false .nein .offen .nein = .offen := by decide

/-! ## § 18 und § 19 Abs 3: Geltungsbereich -/

/-- § 18: Die Stellung eines Medienunternehmens zum Gesamtvertrag. -/
structure Unternehmen where
  /-- Mitglied einer beteiligten Körperschaft zur Zeit des Abschlusses. -/
  mitgliedBeiAbschluss : Bool
  /-- Später Mitglied geworden. -/
  spaeterMitglied : Bool
  /-- Betrieb oder Betriebsteil eines unterworfenen Unternehmens auf dieses übergegangen (Abs 2). -/
  betriebUebergegangen : Bool
  /-- Innerhalb des räumlichen, fachlichen und persönlichen Geltungsbereichs. -/
  imGeltungsbereich : Bool
  /-- Der Gesamtvertrag bestimmt zur Erstreckung anderes. -/
  anderesBestimmt : Bool
  deriving DecidableEq, Repr

/-- § 18 Abs 1 und 2: Erstreckt sich der Gesamtvertrag auf das Unternehmen? Abs 2 (Betriebsübergang) steht neben Abs 1 und
    gilt nach seinem Wortlaut ohne die Mitgliedschaft. `none`: `stichtag` vor dem 1. September 1999.

    @key 10008068/p18 -/
def erstrecktSich (stichtag : Datum) (u : Unternehmen) : Option Wertung :=
  if Datum.lt stichtag ⟨1999, 9, 1⟩ then none
  else if u.betriebUebergegangen then some .ja
  else if u.anderesBestimmt then some .offen
  else some (.ofBool (u.imGeltungsbereich && (u.mitgliedBeiAbschluss || u.spaeterMitglied)))

/-- Musterunternehmen: Mitglied bei Abschluss. -/
def musterUnternehmen : Unternehmen := ⟨true, false, false, true, false⟩

theorem erstreckung_faelle :
    erstrecktSich ⟨2026, 12, 25⟩ musterUnternehmen = some .ja ∧
    erstrecktSich ⟨2026, 12, 25⟩ { musterUnternehmen with mitgliedBeiAbschluss := false, spaeterMitglied := true } = some .ja ∧
    erstrecktSich ⟨2026, 12, 25⟩ { musterUnternehmen with mitgliedBeiAbschluss := false } = some .nein ∧
    erstrecktSich ⟨2026, 12, 25⟩ { musterUnternehmen with mitgliedBeiAbschluss := false, betriebUebergegangen := true } = some .ja ∧
    erstrecktSich ⟨2026, 12, 25⟩ { musterUnternehmen with imGeltungsbereich := false } = some .nein ∧
    erstrecktSich ⟨2026, 12, 25⟩ { musterUnternehmen with anderesBestimmt := true } = some .offen ∧
    erstrecktSich ⟨2026, 12, 25⟩ { musterUnternehmen with betriebUebergegangen := true, anderesBestimmt := true } = some .ja ∧
    erstrecktSich ⟨1999, 8, 31⟩ musterUnternehmen = none ∧
    erstrecktSich ⟨1999, 9, 1⟩ musterUnternehmen = some .ja := by decide

/-- § 19 Abs 3: Gelten die Rechtswirkungen für den ständigen freien Mitarbeiter, den ein Unternehmen beschäftigt, auf das sich
    der Gesamtvertrag erstreckt? Ohne Erstreckung auf das Unternehmen nicht (`nein`). `vertragsangehoerig`: Mitarbeiter ist
    selbst Mitglied; `andererGesamtvertrag`: für ihn ist ein anderer Gesamtvertrag abgeschlossen;
    `mitarbeiterImGeltungsbereich`: er fällt in den räumlichen, fachlichen und persönlichen Geltungsbereich.

    @key 10008068/p19/abs3

    @nicht-modelliert 10008068/p19/abs1: Die Bestimmungen werden Bestandteil der Einzelverträge; keine eigene Prüfung.
    @nicht-modelliert 10008068/p19/abs2: Wirksamkeitsbeginn, modelliert im Modul JournG.FreieMitarbeiter. -/
def giltFuerMitarbeiter (stichtag : Datum) (u : Unternehmen)
    (mitarbeiterImGeltungsbereich vertragsangehoerig andererGesamtvertrag : Bool) : Option Wertung :=
  (erstrecktSich stichtag u).map (fun e =>
    Wertung.und e (.ofBool (mitarbeiterImGeltungsbereich && (vertragsangehoerig || !andererGesamtvertrag))))

/-- Ohne anderen Gesamtvertrag steht der Außenseiter wie ein Mitglied (ausgewiesen: folgt aus der Definition). -/
theorem aussenseiter_wie_mitglied (s : Datum) (u : Unternehmen) (g : Bool) :
    giltFuerMitarbeiter s u g false false = giltFuerMitarbeiter s u g true false := rfl

theorem gilt_faelle :
    giltFuerMitarbeiter ⟨2026, 12, 25⟩ musterUnternehmen true false false = some .ja ∧
    giltFuerMitarbeiter ⟨2026, 12, 25⟩ musterUnternehmen true false true = some .nein ∧
    giltFuerMitarbeiter ⟨2026, 12, 25⟩ musterUnternehmen true true true = some .ja ∧
    giltFuerMitarbeiter ⟨2026, 12, 25⟩ musterUnternehmen false true false = some .nein ∧
    giltFuerMitarbeiter ⟨2026, 12, 25⟩ { musterUnternehmen with mitgliedBeiAbschluss := false } true true false = some .nein ∧
    giltFuerMitarbeiter ⟨1999, 8, 31⟩ musterUnternehmen true true false = none := by decide

example : giltFuerMitarbeiter ⟨2027, 1, 1⟩ musterUnternehmen true false false =
    giltFuerMitarbeiter ⟨2027, 1, 1⟩ musterUnternehmen true true false := aussenseiter_wie_mitglied _ _ _

/-! ## § 22 Abs 3 bis 5: Erlöschen und Kundmachung -/

/-- Der Grund des Erlöschens nach § 22 Abs 3 und 4 mit dem maßgeblichen Tag. -/
inductive Erloeschensgrund where
  /-- Abs 3: Kundmachung der Entscheidung über den Verlust der Kollektivvertragsfähigkeit. -/
  | faehigkeitVerloren (kundmachung : Datum)
  /-- Abs 4: Wirksamwerden eines Gesamtvertrags der Berufsvereinigung (für deren Mitglieder); er lässt nur einen Vertrag
      erlöschen, den eine gesetzliche Interessenvertretung abgeschlossen hat (`alterVonGesetzlicherVertretung`). -/
  | vertragDerVereinigung (wirksam : Datum) (alterVonGesetzlicherVertretung : Bool)
  deriving DecidableEq, Repr

/-- § 22 Abs 3 und 4: Der Tag des Erlöschens. Abs 4 betrifft nur die Mitglieder der Berufsvereinigung.

    @key 10008068/p22/abs3
    @key 10008068/p22/abs4

    @nicht-modelliert 10008068/p22/abs1: Kündigung, modelliert im Modul JournG.FreieMitarbeiter.
    @nicht-modelliert 10008068/p22/abs2: Anzeige des Erlöschens, modelliert im Modul JournG.FreieMitarbeiter.
    @nicht-modelliert 10008068/p22/abs6: Vormerkung im Kataster der Gesamtverträge, Verwaltungshandlung ohne Rechtsfolge. -/
def erloeschenstag (g : Erloeschensgrund) (mitgliedDerVereinigung : Bool) : Option Datum :=
  match g with
  | .faehigkeitVerloren k => some k
  | .vertragDerVereinigung w g => if mitgliedDerVereinigung && g then some w else none

theorem erloeschen_faelle :
    erloeschenstag (.faehigkeitVerloren ⟨2027, 3, 1⟩) false = some ⟨2027, 3, 1⟩ ∧
    erloeschenstag (.vertragDerVereinigung ⟨2027, 3, 1⟩ true) true = some ⟨2027, 3, 1⟩ ∧
    erloeschenstag (.vertragDerVereinigung ⟨2027, 3, 1⟩ true) false = none ∧
    erloeschenstag (.vertragDerVereinigung ⟨2027, 3, 1⟩ false) true = none := by decide

/-- § 22 Abs 5: Wird das Erlöschen rechtzeitig kundgemacht? `ausgang` ist der Tag des Einlangens der Anzeige (Abs 2) bzw.
    der Tag nach Abs 3 oder 4. `none`: Kundmachung vor dem Ausgangstag. Die Zählung entspricht den Fristen des
    `FreieMitarbeiter`.

    @key 10008068/p22/abs5/satz1 -/
def erloeschensKundmachungRechtzeitig (karfreitag : Wertung) (ausgang kundmachung : Datum)
    (regel : Regel := Regel.zivilrecht) : Option Wertung :=
  if Datum.lt kundmachung ausgang then none else some (fristGewahrt karfreitag regel ausgang 7 kundmachung)

/-- Eine Woche nach dem 1. März 2027 ist der 8. März (Montag); der 9. März ist zu spät. -/
theorem kundmachung_woche :
    erloeschensKundmachungRechtzeitig .offen ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .ja ∧
    erloeschensKundmachungRechtzeitig .offen ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .nein ∧
    erloeschensKundmachungRechtzeitig .offen ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = none := by decide +kernel

/-- § 22 Abs 5 Satz 2: Der Anteil jeder Vertragspartei an den Kosten der Kundmachung in Cent, „zu gleichen Teilen“.
    `none` ohne Vertragspartei.

    @key 10008068/p22/abs5/satz2 -/
def kundmachungskostenAnteil (kostenCent : Int) (parteien : Nat) : Option Rat :=
  if parteien = 0 then none else some ((kostenCent : Rat) / (parteien : Rat))

theorem kundmachungskosten_faelle :
    kundmachungskostenAnteil 10000 2 = some 5000 ∧ kundmachungskostenAnteil 101 2 = some (101 / 2) ∧
    kundmachungskostenAnteil 10000 0 = none := by decide +kernel

/-- Endet die Woche am Samstag, ist der Montag noch rechtzeitig (6. März 2027 ist ein Samstag). -/
theorem kundmachung_samstag :
    erloeschensKundmachungRechtzeitig .offen ⟨2027, 2, 27⟩ ⟨2027, 3, 8⟩ = some .ja ∧
    erloeschensKundmachungRechtzeitig .offen ⟨2027, 2, 27⟩ ⟨2027, 3, 9⟩ = some .nein := by decide +kernel

/-! ## § 23: Nachwirkung -/

/-- Die Verhältnisse, die für die Nachwirkung zählen. -/
structure Nachfolge where
  /-- Das Verhältnis war unmittelbar vor dem Erlöschen vom Gesamtvertrag erfasst. -/
  erfasstVorher : Bool
  /-- Wirksamkeit eines neuen Gesamtvertrags für das Verhältnis. -/
  neuerGesamtvertrag : Option Datum
  /-- Abschluss eines neuen Einzelvertrags. -/
  neuerEinzelvertrag : Option Datum
  deriving DecidableEq, Repr

/-- Ist das Ereignis am Tag `t` schon eingetreten? -/
def eingetreten (d : Option Datum) (t : Datum) : Bool :=
  match d with
  | none => false
  | some x => Datum.le x t

/-- § 23: Wirken die Rechtswirkungen des erloschenen Gesamtvertrags am Tag `t` nach? `nein` vor dem Erlöschen (dann gilt der
    Vertrag selbst). `offen`, wenn ein Einzelvertrag schon vor dem Erlöschen abgeschlossen wurde (ob er ein „neuer“ ist, sagt
    der Text nicht). `none`: Erlöschen vor dem 1. September 1999 (frühere Fassung).

    @key 10008068/p23 -/
def wirktNach (erloeschen t : Datum) (n : Nachfolge) : Option Wertung :=
  if Datum.lt erloeschen ⟨1999, 9, 1⟩ then none else
  if !(n.erfasstVorher && Datum.le erloeschen t) || eingetreten n.neuerGesamtvertrag t then some .nein else
  match n.neuerEinzelvertrag with
  | none => some .ja
  | some x => if Datum.lt x erloeschen then some .offen else some (.ofBool (!Datum.le x t))

/-- Muster: erfasst, nichts Neues. -/
def musterNachfolge : Nachfolge := ⟨true, none, none⟩

/-- Ohne neuen Vertrag wirkt der Gesamtvertrag ab dem Tag des Erlöschens nach, an jedem späteren Tag. -/
theorem nachwirkung_unbefristet (e t : Datum) (he : Datum.lt e ⟨1999, 9, 1⟩ = false) (ht : Datum.le e t = true) :
    wirktNach e t musterNachfolge = some .ja := by
  simp [wirktNach, he, ht, musterNachfolge, eingetreten]

example : wirktNach ⟨2027, 3, 1⟩ ⟨2040, 1, 1⟩ musterNachfolge = some .ja :=
  nachwirkung_unbefristet _ _ (by decide) (by decide)

/-- Ein neuer Gesamtvertrag oder Einzelvertrag beendet die Nachwirkung ab seinem Tag. -/
theorem nachwirkung_endet_mit_neuem :
    wirktNach ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ { musterNachfolge with neuerGesamtvertrag := some ⟨2027, 4, 1⟩ } = some .ja ∧
    wirktNach ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ { musterNachfolge with neuerGesamtvertrag := some ⟨2027, 4, 1⟩ } = some .nein ∧
    wirktNach ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ { musterNachfolge with neuerEinzelvertrag := some ⟨2027, 4, 1⟩ } = some .ja ∧
    wirktNach ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ { musterNachfolge with neuerEinzelvertrag := some ⟨2027, 4, 1⟩ } = some .nein ∧
    wirktNach ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ { musterNachfolge with neuerEinzelvertrag := some ⟨2027, 3, 1⟩ } = some .nein ∧
    wirktNach ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ { musterNachfolge with neuerEinzelvertrag := some ⟨2027, 2, 28⟩ } = some .offen ∧
    wirktNach ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ musterNachfolge = some .nein ∧
    wirktNach ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ musterNachfolge = some .ja ∧
    wirktNach ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ { musterNachfolge with erfasstVorher := false } = some .nein ∧
    wirktNach ⟨1999, 8, 31⟩ ⟨2027, 1, 1⟩ musterNachfolge = none := by decide

/-- § 22 Abs 4 mit § 23: Wird der Vertrag der gesetzlichen Interessenvertretung durch den der Berufsvereinigung abgelöst, gibt
    es am Tag des Erlöschens und danach keine Nachwirkung, wenn der neue Gesamtvertrag das Verhältnis erfasst. -/
theorem abloesung_ohne_nachwirkung (w t : Datum) (ht : Datum.le w t = true) (hw : Datum.lt w ⟨1999, 9, 1⟩ = false)
    (ev : Option Datum) :
    erloeschenstag (.vertragDerVereinigung w true) true = some w ∧
      wirktNach w t ⟨true, some w, ev⟩ = some .nein := by
  refine ⟨rfl, ?_⟩
  simp [wirktNach, hw, ht, eingetreten]

example : wirktNach ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ ⟨true, some ⟨2027, 3, 1⟩, none⟩ = some .nein :=
  (abloesung_ohne_nachwirkung _ _ (by decide) (by decide) none).2

end AustrianLawLean.JournG.Gesamtvertraege
