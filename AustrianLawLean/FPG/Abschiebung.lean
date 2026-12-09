import AustrianLawLean.BFAVG.Privatleben
import AustrianLawLean.AVG.Fristen

/-!
# Abschiebung, Verbot der Abschiebung und Duldung (§§ 46, 46a, 50, 61 FPG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Fremdenpolizeigesetz 2005 (FPG) § 46 (`NOR40278239`), § 46a (`NOR40278240`), § 50 (`NOR40278241`), § 61 (`NOR40278250`). Eine Abfrage mit `--datum 2030-01-01` liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die geltenden Fassungen
stammen aus dem Asyl- und Migrationspakt-Anpassungsgesetz (BGBl. I Nr. 39/2026, in Kraft seit 12. Juni 2026); für den Stichtag gibt es nur diese Fassung.

Zitate (gekürzt):
* **§ 46 Abs 1 FPG:** „Fremde, gegen die eine Rückkehrentscheidung, eine Überstellungsentscheidung (Art. 42 der Asyl- und Migrationsmanagementverordnung), eine Anordnung zur Außerlandesbringung, eine Ausweisung oder ein Aufenthaltsverbot durchsetzbar ist, sind von den Organen des öffentlichen Sicherheitsdienstes im Auftrag des Bundesamtes zur Ausreise zu verhalten (Abschiebung), wenn
  1. die Überwachung ihrer Ausreise aus Gründen der Aufrechterhaltung der öffentlichen Ordnung oder Sicherheit notwendig scheint, 2. sie ihrer Verpflichtung zur Ausreise nicht zeitgerecht nachgekommen sind, 3. auf Grund bestimmter Tatsachen zu befürchten ist, sie würden ihrer Ausreiseverpflichtung nicht nachkommen, oder 4. sie einem Einreiseverbot oder Aufenthaltsverbot zuwider in das Bundesgebiet zurückgekehrt sind.“
* **§ 46a Abs 1 FPG:** „Der Aufenthalt von Fremden im Bundesgebiet ist zu dulden, wenn 1. deren Abschiebung gemäß §§ 50 oder 51 unzulässig ist; 2. […] 3. deren Abschiebung aus tatsächlichen, vom Fremden nicht zu vertretenen Gründen unmöglich erscheint oder 4. die Rückkehrentscheidung im Sinne des § 9 Abs. 1 bis 3 BFA-VG vorübergehend unzulässig ist; […]
  Die Ausreiseverpflichtung eines Fremden, dessen Aufenthalt im Bundesgebiet gemäß Satz 1 geduldet ist, bleibt unberührt. Kommen mehrere Zielstaaten in Betracht, so ist der Aufenthalt nur zu dulden, wenn die Abschiebung in sämtliche dieser Staaten unmöglich oder unzulässig ist.“
* **§ 46a Abs 3 FPG:** „Vom Fremden zu vertretende Gründe (Abschiebungshindernisse) liegen jedenfalls vor, wenn er 1. seine Identität verschleiert, 2. einen Ladungstermin zur Klärung seiner Identität oder zur Einholung eines Ersatzreisedokumentes nicht befolgt oder 3. an den zur Erlangung eines Ersatzreisedokumentes notwendigen Schritten nicht mitwirkt oder diese vereitelt.“
* **§ 46a Abs 5 FPG** (Satz 1): „Die Karte für Geduldete gilt ein Jahr beginnend mit dem Ausstellungsdatum und wird im Falle des weiteren Vorliegens der Voraussetzungen nach Abs. 1 über Antrag des Fremden für jeweils ein weiteres Jahr verlängert.“
* **§ 46a Abs 6 FPG:** „Der Aufenthalt des Fremden gilt mit Ausfolgung der Karte als geduldet, es sei denn das Vorliegen der Voraussetzungen nach Abs. 1 wurde bereits zu einem früheren Zeitpunkt rechtskräftig festgestellt. Diesfalls gilt der Aufenthalt ab dem Zeitpunkt der Rechtskraft der Feststellung als geduldet.“
* **§ 50 Abs 1 FPG:** „Die Abschiebung Fremder in einen Staat ist unzulässig, wenn dadurch Art. 2 oder 3 der Europäischen Menschenrechtskonvention (EMRK), BGBl. Nr. 210/1958, oder das Protokoll Nr. 6 oder Nr. 13 zur Konvention zum Schutze der Menschenrechte und Grundfreiheiten über die Abschaffung der Todesstrafe verletzt würde oder für sie als Zivilperson eine
  ernsthafte Bedrohung des Lebens oder der Unversehrtheit infolge willkürlicher Gewalt im Rahmen eines internationalen oder innerstaatlichen Konflikts verbunden wäre.“
* **§ 50 Abs 2 FPG:** „Die Abschiebung in einen Staat ist unzulässig, wenn stichhaltige Gründe für die Annahme bestehen, dass dort ihr Leben oder ihre Freiheit aus Gründen ihrer Rasse, ihrer Religion, ihrer Nationalität, ihrer Zugehörigkeit zu einer bestimmten sozialen Gruppe oder ihrer politischen Ansichten bedroht wäre […], es sei denn, es bestehe eine interne Schutzalternative gemäß Art. 8 der Statusverordnung.“
* **§ 50 Abs 3 FPG:** „Die Abschiebung in einen Staat ist unzulässig, solange der Abschiebung die Empfehlung einer vorläufigen Maßnahme durch den Europäischen Gerichtshof für Menschenrechte entgegensteht.“
* **§ 61 Abs 2 FPG:** „Eine Anordnung zur Außerlandesbringung hat zur Folge, dass eine Abschiebung des Drittstaatsangehörigen in den Zielstaat zulässig ist. Die Anordnung bleibt binnen 18 Monaten ab Ausreise des Drittstaatsangehörigen aufrecht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FPG 2005 §46" --gericht Vwgh --text`, `ris.py judikatur "FPG 2005 §46a" --gericht Vwgh --text` und `ris.py judikatur "FPG 2005 §50" --gericht Vwgh --text` (je die ersten zehn Rechtssätze).
* **VwGH Ra 2022/21/0173 (ECLI:AT:VWGH:2024:RA2022210173.L01):** „Eine gegen den Fremden bestehende rechtskräftige Rückkehrentscheidung wird nicht schon aufgrund seiner Duldung nach § 46a FrPolG 2005 unwirksam, weil sie gemäß § 31 Abs. 1a Z 3 FrPolG 2005 keinen rechtmäßigen Aufenthalt vermittelt.“ Das Modell: Die Duldung ändert nichts
  an der Ausreiseverpflichtung (`duldung_laesst_verpflichtung_unberuehrt`, § 46a Abs 1 Satz 2).
* **VwGH Ra 2026/20/0426 (ECLI:AT:VWGH:2026:RA2026200426.L01):** „Wird Ersteres rechtskräftig festgestellt, so ist damit der Aufenthalt des Fremden gemäß § 46a Abs. 1 Z 4 (in Verbindung mit Abs. 6) FrPolG 2005 geduldet.“ (zu `duldungGrundAbs1Z4`; Zusammenhang mit `BFAVG.Privatleben.folge`.)

## Modellannahmen (Lesart)

* **Der Sachverhalt ist die Wertung.** Ob Art 2 oder 3 EMRK verletzt würde, ob stichhaltige Gründe für Verfolgung bestehen oder eine Abschiebung tatsächlich unmöglich ist, sind Parameter (`Zielstaat`); das Modell rechnet nur das Zusammenspiel: wann Abschiebung, wann Duldung, wie lange.
* **Mehrere Zielstaaten (§ 46a Abs 1 Satz 3).** Die Duldung nach Z 1 oder Z 3 gibt es nur, wenn die Abschiebung in sämtliche in Betracht kommenden Staaten unzulässig oder unmöglich ist (`duldungZ1Z3`); die leere Liste zählt nicht als „alle gesperrt“ (kein Staat in Betracht heißt, es fehlt die Grundlage der Prüfung).
* **Abs 3 des § 46a und „vom Fremden nicht zu vertreten“.** Verschleierung der Identität, Nichtbefolgen eines Ladungstermins und Nichtmitwirken oder Vereiteln machen die Unmöglichkeit „jedenfalls“ zu einer vom Fremden zu vertretenden (`zuVertreten`); die Unmöglichkeit zählt dann nicht als Duldungsgrund. Ob es darüber hinaus weitere zu vertretende Gründe gibt, bleibt außerhalb des Modells.
* **Die Karte für Geduldete gilt ein Jahr beginnend mit dem Ausstellungsdatum** (Abs 5): Das Modell zählt den Ausstellungstag mit; der letzte Tag der Gültigkeit ist der Tag vor dem Jahrestag (`kartenEnde`, mit der Klemmregel von `Grundlagen.Datum.plusJahre`, Lesart). Eine Verlängerung nimmt das Modell als Folge weiterer Jahre ab Ausstellung (Lesart).
* **Ausfolgung und frühere Feststellung (Abs 6).** Der Aufenthalt gilt mit Ausfolgung als geduldet, wenn nicht schon früher rechtskräftig festgestellt wurde; dann ab Rechtskraft (`duldungBeginn`; ein Rechtskraftdatum nach der Ausfolgung ist nicht „früher“ und ändert nichts).
* **18 Monate (§ 61 Abs 2).** Die Anordnung zur Außerlandesbringung bleibt „binnen 18 Monaten ab Ausreise“ aufrecht: Das Modell nimmt als letzten Tag den Tag, der dem Ausreisetag in 18 Monaten nach Zahl entspricht (`Grundlagen.Datum.plusMonate`, Klemmregel; Lesart, keine Verschiebung auf einen Werktag).

## Befunde

* **Wer geduldet ist, wird nicht abgeschoben (`duldung_keine_abschiebung`).** Die Abschiebung in einen unzulässigen Staat unterbleibt (`unzulaessig_keine_abschiebung`); mit einem offenen Zielstaat gibt es keine Duldung nach Z 1 oder 3 (`offener_staat_keine_duldung`).
* **Abschiebung nur mit durchsetzbarem Titel und einem Anlass (`abschiebung_nur_mit_anlass`):** Auch mit Anlass nach § 46 Abs 1 Z 1 bis 4 kommt sie nur, wenn die Duldung fehlt.
* **Die Duldung lässt die Ausreisepflicht unberührt (`duldung_laesst_verpflichtung_unberuehrt`).**
* **Die Karte (`karte_ein_jahr`, `karte_bis_gueltig`):** Ausgestellt am 9. Dezember 2026, gilt sie bis zum 8. Dezember 2027; die Verlängerung bis 8. Dezember 2028.
* **Anordnung zur Außerlandesbringung (`anordnung_achtzehn_monate`):** Ausreise am 31. Jänner 2027, aufrecht bis 31. Juli 2028.
* **Vorübergehend unzulässige Rückkehrentscheidung führt zur Duldung (`vorUebergehend_gibt_duldung`):** Anschluss an `BFAVG.Privatleben`.

## Nicht modelliert

* Die Überstellungs-, Ausweisungs- und Aufenthaltsverbots-Titel im Einzelnen, die Pflichten des Fremden zur Beschaffung eines Reisedokuments (Abs 2 bis 2b), die Haftung der Krankenanstalt (Abs 7), die Duldung nach § 46a Abs 1 Z 2 (Entscheidung nach dem AsylG), § 51, § 46a Abs 1 letzter Halbsatz (Zuständigkeit eines anderen Staates nach § 61), Auflagen (Abs 2),
  Entziehung der Karte (Abs 5 Satz 2 und folgende), die Durchführung der Abschiebung (Verhältnismäßigkeit, Zwangsmittel), der Rechtsschutz gegen die Abschiebung, die Feststellung der Zulässigkeit in der Rückkehrentscheidung (§ 52 Abs 9 und 10) und § 61 Abs 1 und 3.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FPG.Abschiebung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BFAVG.Privatleben

/-- Ein in Betracht kommender Zielstaat mit den Wertungen, die § 50 und § 46a verlangen. -/
structure Zielstaat where
  /-- § 50 Abs 1: Art 2 oder 3 EMRK, Protokoll Nr 6 oder 13, oder ernsthafte Bedrohung infolge willkürlicher Gewalt. -/
  verletzungArt2Art3 : Bool
  /-- § 50 Abs 2: stichhaltige Gründe für Bedrohung aus Gründen der Genfer Flüchtlingskonvention. -/
  verfolgung : Bool
  /-- § 50 Abs 2 Halbsatz 2: interne Schutzalternative nach Art 8 der Statusverordnung. -/
  internSchutzalternative : Bool
  /-- § 50 Abs 3: Empfehlung einer vorläufigen Maßnahme des EGMR steht entgegen. -/
  egmrMassnahme : Bool
  /-- § 46a Abs 1 Z 3: Abschiebung in diesen Staat erscheint aus tatsächlichen Gründen unmöglich. -/
  tatsaechlichUnmoeglich : Bool
  /-- § 46a Abs 3 Z 1: Identität verschleiert. -/
  identitaetVerschleiert : Bool
  /-- § 46a Abs 3 Z 2: Ladungstermin nicht befolgt. -/
  ladungNichtBefolgt : Bool
  /-- § 46a Abs 3 Z 3: an den notwendigen Schritten nicht mitgewirkt oder sie vereitelt. -/
  nichtMitgewirkt : Bool
  deriving DecidableEq, Repr

/-- § 50: Die Abschiebung in diesen Staat ist unzulässig. -/
def unzulaessigNach50 (z : Zielstaat) : Bool :=
  z.verletzungArt2Art3 || (z.verfolgung && !z.internSchutzalternative) || z.egmrMassnahme

/-- § 46a Abs 3: Die Unmöglichkeit ist vom Fremden zu vertreten. -/
def zuVertreten (z : Zielstaat) : Bool := z.identitaetVerschleiert || z.ladungNichtBefolgt || z.nichtMitgewirkt

/-- § 46a Abs 1 Z 3: Die Abschiebung erscheint aus Gründen unmöglich, die der Fremde nicht zu vertreten hat. -/
def unmoeglichUnverschuldet (z : Zielstaat) : Bool := z.tatsaechlichUnmoeglich && !zuVertreten z

/-- Die Abschiebung in diesen Staat ist unzulässig (Z 1) oder unmöglich (Z 3). -/
def blockiert (z : Zielstaat) : Bool := unzulaessigNach50 z || unmoeglichUnverschuldet z

/-- § 46a Abs 1 Z 1 und Z 3 mit Satz 3: Es kommt ein Staat in Betracht, und die Abschiebung in sämtliche ist unzulässig oder unmöglich. -/
def duldungZ1Z3 (ziele : List Zielstaat) : Bool := !ziele.isEmpty && ziele.all blockiert

/-- § 46a Abs 1 Z 4: Die Rückkehrentscheidung ist im Sinn des § 9 Abs 1 bis 3 BFA-VG vorübergehend unzulässig. -/
def duldungGrundAbs1Z4 (a : Abwaegung) : Bool := decide (ausspruch a = .unzulaessigVorUebergehend)

/-- Warum geduldet wird. -/
inductive Duldung where
  | z1z3
  | z2
  | z4
  deriving DecidableEq, Repr

/-- Der Ausgang für einen Fremden mit durchsetzbarer Aufenthaltsbeendigung. -/
inductive Ergebnis where
  /-- Kein durchsetzbarer Titel (Rückkehrentscheidung, Überstellung, Außerlandesbringung, Ausweisung, Aufenthaltsverbot). -/
  | nichtDurchsetzbar
  /-- Der Aufenthalt ist zu dulden. -/
  | geduldet (grund : Duldung)
  /-- Abschiebung (§ 46 Abs 1). -/
  | abschiebung
  /-- Kein Anlass zur Abschiebung (Z 1 bis 4): der Fremde ist zur (freiwilligen) Ausreise verpflichtet. -/
  | freiwilligeAusreise
  deriving DecidableEq, Repr

/-- Der Sachverhalt. -/
structure Sachverhalt where
  /-- Titel durchsetzbar (§ 46 Abs 1 Einleitung). -/
  durchsetzbar : Bool
  /-- § 46 Abs 1 Z 1: Überwachung aus Gründen der öffentlichen Ordnung oder Sicherheit notwendig. -/
  z1 : Bool
  /-- Z 2: der Ausreiseverpflichtung nicht zeitgerecht nachgekommen. -/
  z2 : Bool
  /-- Z 3: auf Grund bestimmter Tatsachen ist zu befürchten, dass er nicht ausreisen würde. -/
  z3 : Bool
  /-- Z 4: einem Einreise- oder Aufenthaltsverbot zuwider zurückgekehrt. -/
  z4 : Bool
  /-- § 46a Abs 1 Z 2: Abschiebung wurde nach dem AsylG als unzulässig festgestellt oder ein Titel wegen eines Ausschlussgrundes nicht erteilt. -/
  duldungNachAsylG : Bool
  /-- § 46a Abs 1 Z 4. -/
  vorUebergehendUnzulaessig : Bool
  /-- Die in Betracht kommenden Zielstaaten. -/
  ziele : List Zielstaat

/-- Anlass zur Abschiebung: Z 1 bis 4. -/
def anlass (s : Sachverhalt) : Bool := s.z1 || s.z2 || s.z3 || s.z4

/-- Der Duldungsgrund, wenn einer vorliegt (zuerst Z 1 und 3, dann Z 2, dann Z 4). -/
def duldungsgrund (s : Sachverhalt) : Option Duldung :=
  if duldungZ1Z3 s.ziele then some .z1z3
  else if s.duldungNachAsylG then some .z2
  else if s.vorUebergehendUnzulaessig then some .z4
  else none

/-- § 46 Abs 1 und § 46a Abs 1. -/
def ergebnis (s : Sachverhalt) : Ergebnis :=
  if s.durchsetzbar = false then .nichtDurchsetzbar
  else match duldungsgrund s with
    | some g => .geduldet g
    | none => if anlass s then .abschiebung else .freiwilligeAusreise

/-- Wer geduldet ist, wird nicht abgeschoben. -/
theorem duldung_keine_abschiebung (s : Sachverhalt) (g : Duldung) (h : duldungsgrund s = some g) : ergebnis s ≠ .abschiebung := by
  unfold ergebnis
  cases hd : s.durchsetzbar <;> simp [h]

/-- Die Abschiebung gibt es nur mit durchsetzbarem Titel, einem Anlass nach Z 1 bis 4 und ohne Duldung. -/
theorem abschiebung_nur_mit_anlass (s : Sachverhalt) (h : ergebnis s = .abschiebung) :
    s.durchsetzbar = true ∧ anlass s = true ∧ duldungsgrund s = none := by
  unfold ergebnis at h
  cases hd : s.durchsetzbar <;> cases hg : duldungsgrund s <;> cases ha : anlass s <;> simp_all

/-- § 50: In einen unzulässigen Staat (einzigen Zielstaat) wird nicht abgeschoben; es wird geduldet, wenn der Titel durchsetzbar ist. -/
theorem unzulaessig_keine_abschiebung (s : Sachverhalt) (z : Zielstaat) (hz : s.ziele = [z]) (hu : unzulaessigNach50 z = true)
    (hd : s.durchsetzbar = true) : ergebnis s = .geduldet .z1z3 := by
  have h : duldungZ1Z3 s.ziele = true := by
    simp [duldungZ1Z3, hz, blockiert, hu]
  simp [ergebnis, hd, duldungsgrund, h]

/-- Mit einem offenen Zielstaat gibt es keine Duldung nach Z 1 oder 3. -/
theorem offener_staat_keine_duldung (ziele : List Zielstaat) (z : Zielstaat) (hz : z ∈ ziele) (ho : blockiert z = false) :
    duldungZ1Z3 ziele = false := by
  unfold duldungZ1Z3
  have : ziele.all blockiert = false := by
    cases h : ziele.all blockiert with
    | false => rfl
    | true => have := List.all_eq_true.1 h z hz; simp_all
  simp [this]

/-- Eine vom Fremden zu vertretende Unmöglichkeit zählt nicht (Abs 3). -/
theorem vertretene_unmoeglichkeit_zaehlt_nicht (z : Zielstaat) (h : zuVertreten z = true) : unmoeglichUnverschuldet z = false := by
  simp [unmoeglichUnverschuldet, h]

/-- § 46a Abs 1 Satz 2: Die Ausreiseverpflichtung bleibt auch bei Duldung unberührt; das Modell sieht keinen Ausgang vor, der die Verpflichtung beendet: Ein durchsetzbarer Titel bleibt durchsetzbar. -/
theorem duldung_laesst_verpflichtung_unberuehrt (s : Sachverhalt) (g : Duldung) (h : ergebnis s = .geduldet g) : s.durchsetzbar = true := by
  unfold ergebnis at h
  cases hd : s.durchsetzbar <;> simp_all

/-- Anschluss `BFAVG.Privatleben`: Die Folge „Duldung nach § 46a Abs 1 Z 4 FPG“ gibt es genau, wenn die Rückkehrentscheidung vorübergehend unzulässig ist. -/
theorem vorUebergehend_gibt_duldung (a : Abwaegung) :
    duldungGrundAbs1Z4 a = true ↔ folge (ausspruch a) = .duldungNach46aAbs1Z4 := by
  unfold duldungGrundAbs1Z4
  cases h : ausspruch a <;> simp [folge]

/-! ## Die Karte für Geduldete (§ 46a Abs 5 und 6) -/

/-- Der letzte Tag der Gültigkeit der Karte, die `k`-mal um ein Jahr verlängert wurde (`k = 0` die erste): ein Jahr ab dem Ausstellungsdatum, der Tag vor dem Jahrestag (Lesart). -/
def kartenEnde (ausstellung : Datum) (k : Nat) : Tag := (plusJahre ausstellung (k + 1)).toTag - 1

/-- Die Karte ist an diesem Tag gültig. -/
def kartenGueltig (ausstellung : Datum) (k : Nat) (heute : Tag) : Bool := decide (heute ≤ kartenEnde ausstellung k)

/-- Mit Ausfolgung gilt der Aufenthalt als geduldet; war das Vorliegen schon früher rechtskräftig festgestellt, ab Rechtskraft (Abs 6). -/
def duldungBeginn (ausfolgung : Tag) (feststellung : Option Tag) : Tag :=
  match feststellung with
  | some r => if r < ausfolgung then r else ausfolgung
  | none => ausfolgung

/-- Der Beginn liegt nie nach der Ausfolgung. -/
theorem duldungBeginn_nie_nach_ausfolgung (a : Tag) (f : Option Tag) : duldungBeginn a f ≤ a := by
  unfold duldungBeginn
  cases f with
  | none => exact Nat.le_refl a
  | some r =>
    show (if r < a then r else a) ≤ a
    split
    · rename_i h
      exact Nat.le_of_lt h
    · exact Nat.le_refl a

/-- Ausgestellt am 9. Dezember 2026, gilt die Karte bis zum 8. Dezember 2027; verlängert bis zum 8. Dezember 2028. -/
theorem karte_ein_jahr : kartenEnde ⟨2026, 12, 9⟩ 0 = tagNr 2027 12 8 := by decide

theorem karte_bis_gueltig : kartenEnde ⟨2026, 12, 9⟩ 1 = tagNr 2028 12 8 := by decide

/-- Am letzten Tag ist sie noch gültig, am Jahrestag nicht mehr. -/
theorem karte_jahrestag :
    kartenGueltig ⟨2026, 12, 9⟩ 0 (tagNr 2027 12 8) = true ∧ kartenGueltig ⟨2026, 12, 9⟩ 0 (tagNr 2027 12 9) = false := by decide

/-! ## Anordnung zur Außerlandesbringung (§ 61 Abs 2) -/

/-- Das Ende der 18 Monate ab Ausreise (Lesart): der Tag, der dem Ausreisetag nach Zahl entspricht. -/
def anordnungEnde (ausreise : Datum) : Datum := plusMonate ausreise 18

theorem anordnung_achtzehn_monate : anordnungEnde ⟨2027, 1, 31⟩ = ⟨2028, 7, 31⟩ := by decide

/-- Die Anordnung ist aufrecht, wenn der Tag nicht nach dem Ende liegt. -/
def anordnungAufrecht (ausreise heute : Datum) : Bool := Grundlagen.Datum.le heute (anordnungEnde ausreise)

/-! ## Beispiele (Nicht-Leerheit: jeder Ausgang kommt vor) -/

def offen : Zielstaat := ⟨false, false, false, false, false, false, false, false⟩

def leer : Sachverhalt := ⟨true, false, false, false, false, false, false, [offen]⟩

example : ergebnis { leer with durchsetzbar := false } = .nichtDurchsetzbar := by decide
example : ergebnis leer = .freiwilligeAusreise := by decide
example : ergebnis { leer with z2 := true } = .abschiebung := by decide
example : ergebnis { leer with z2 := true, ziele := [{ offen with verletzungArt2Art3 := true }] } = .geduldet .z1z3 := by decide
example : ergebnis { leer with z2 := true, ziele := [offen, { offen with verfolgung := true }] } = .abschiebung := by decide
example : ergebnis { leer with vorUebergehendUnzulaessig := true } = .geduldet .z4 := by decide
example : ergebnis { leer with duldungNachAsylG := true } = .geduldet .z2 := by decide
/-- Verfolgung, aber eine interne Schutzalternative: nicht unzulässig. -/
example : unzulaessigNach50 { offen with verfolgung := true, internSchutzalternative := true } = false := by decide
/-- Unmöglich, aber Identität verschleiert: vom Fremden zu vertreten, keine Duldung. -/
example : ergebnis { leer with z2 := true, ziele := [{ offen with tatsaechlichUnmoeglich := true, identitaetVerschleiert := true }] } = .abschiebung := by decide

end AustrianLawLean.FPG.Abschiebung
