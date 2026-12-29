import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Salzburger Jagdgesetz 1993: Ende der Pacht, Auflösung, frei werdende Jagden und Eigenjagd (§§ 36 bis 40)

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (CC BY 4.0). Jagdgesetz 1993 (Gesetzesnummer 10000930): § 36
(`LSB12008361`), § 38 (`LSB12008363`), § 39 (`LSB12008364`, alle seit 1. Jänner 1994), § 37 (`LSB40023013`) und § 40
(`LSB40023014`, beide seit 16. Oktober 2019).

* **§ 36 Abs 1 (Auszug):** „Die Pachtung einer Gemeinschaftsjagd erlischt drei Monate nach dem Tod des Pächters“
* **§ 36 Abs 2 (Auszug):** „wenn sie innerhalb eines Monates nach rechtskräftiger Einantwortung des Nachlasses der Jagdkommission gegenüber schriftlich erklären, die Pacht fortsetzen zu wollen.“
* **§ 37 Abs 1 (Auszug):** „Der Pachtvertrag kann von der Jagdbehörde aufgelöst werden“
* **§ 37 Abs 1 (Auszug):** „Die Auflösung hat über Antrag der Salzburger Jägerschaft oder der Jagdkommission, in den Fällen der lit a und f bis j auch von Amts wegen zu erfolgen.“
* **§ 38 Abs 1 (Auszug):** „innerhalb von vier Monaten nach Erlöschen des Pachtverhältnisses bzw. nach Rechtskraft des Bescheides, mit dem das Pachtverhältnis aufgelöst wird“
* **§ 39 Abs 4 (Auszug):** „Agrargemeinschaften, die Eigentümer eines Eigenjagdgebietes sind, haben das Jagdrecht im Eigenjagdgebiet zu verpachten.“
* **§ 40 Abs 1 (Auszug):** „Eigentümer, die das Jagdrecht in ihrem Eigenjagdgebiet nicht verpachtet haben und keine gültige Salzburger Jahresjagdkarte besitzen, haben für die Ausübung der Jagd einen Jagdleiter zu bestellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 37 lit j (Mindestabschuss) und die Antragsbefugnis „f bis j“ gelten seit 16. Oktober 2019, davor gab es nur a bis i.
`aufloesbar` und `eigenjagdZuVersteigern` sagen vor diesem Tag `none`. Verträge vor 1994: § 161 Abs 5.

## Frühjahr 2020

Die Anzeige an die Jagdbehörde nach § 38 Abs 1 kann nach § 1 Abs 1 oder § 2 Abs 1 Z 1 COVID-19-VwBG (`NOR40222502`,
`NOR40222503`) verlängert worden sein; das ist nicht entschieden, ein sonst verspäteter Tag bis dahin ist offen. Nicht
geändert: Die Erklärungen nach § 36 Abs 1 und 2 gehen an die Jagdkommission als Verpächterin und sind keine Fristen eines
Verwaltungsverfahrens oder Anträge an eine Behörde. Die zwei Wochen für den Jagdleiter (§ 38 Abs 1 Satz 2, `jagdleiterBis`)
sind nur als Kalendertag gerechnet.

## Rechtsprechung

Abfrage der Rechtssätze des VwGH unter „JagdG Slbg 1993“ am 28. Dezember 2026 zu den §§ 36 bis 40: keine Treffer. Keine zitiert.

## Befunde

* **`aufloesbar` liest § 37 Abs 1 als Befugnis** (**Lesart**): Satz 1 sagt „kann“, Satz 2 „Die Auflösung hat über Antrag […] zu
  erfolgen“; das ließe sich auch als Pflicht lesen. Das Modell sagt nur, dass aufgelöst werden kann.
* **Die Gründe lit b bis e verfolgt die Behörde nur auf Antrag** (`lit_b_bis_e_nur_auf_antrag`).
* **Mit Jagdleiter wird wegen der Betriebsgründe (lit g bis j) nur bei Mitverantwortung des Pächters aufgelöst**
  (`mit_jagdleiter_mitverantwortung`).

## Nicht modelliert

* § 37 Abs 2 (Kündigung im Insolvenzverfahren) und der Pachtzinsausfall nach Abs 3 außer der Haftung der Gesellschafter
  (`Paechter`); § 38 Abs 2 (Jagdeinschluss).
* § 39 Abs 2 und 3 außer der Verpachtung der Teile (§§ 25 bis 27 sinngemäß über `Paechter`).
* § 40 Abs 2 (Mitglieder einer juristischen Person als Eigentümerin).
* Ob lit a (Vertrauenswürdigkeit nach § 44 Abs 1) zutrifft: Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36 bis 40 Salzburger Jagdgesetz 1993 (Tod des Pächters, Auflösung, frei werdende Jagd, Eigenjagd) | `lit_b_bis_e_nur_auf_antrag`, `mit_jagdleiter_mitverantwortung`

namespace AustrianLawLean.SbgJagdG.Pachtende

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (offenBis beruehrt2020 verlaengertAntrag spaeter)

/-- §§ 37 und 40 in der geltenden Fassung. -/
def seit2019 : Datum := ⟨2019, 10, 16⟩

/-! ## Tod des Pächters (§ 36) -/

/-- § 36 Abs 1: Hat die Vertretung des Nachlasses binnen drei Monaten erklärt, die Pacht vorläufig fortzusetzen? -/
def fortsetzungserklaerungRechtzeitig (tod erklaert : Datum) : Wertung :=
  rechtzeitigAvgOderArt5 (Datum.plusMonate tod 3) erklaert

/-- § 36 Abs 1: Die Pacht bleibt bis zum Ende des Nachlassverfahrens nur, wenn die Erklärung schriftlich und rechtzeitig kam
und spätestens gleichzeitig die Bestellung eines Jagdleiters angezeigt wurde. -/
def pachtBleibtVorlaeufig (tod erklaert : Datum) (schriftlich jagdleiterAngezeigt : Bool) : Wertung :=
  (fortsetzungserklaerungRechtzeitig tod erklaert).und (Wertung.ofBool (schriftlich && jagdleiterAngezeigt))

/-- § 36 Abs 2: Die Erben treten ein, wenn eine Erklärung nach Abs 1 wirksam abgegeben wurde (`erklaerungAbs1`, siehe
`pachtBleibtVorlaeufig`), sie zur Pacht geeignet sind und binnen eines Monats nach der rechtskräftigen Einantwortung
schriftlich erklären, die Pacht fortzusetzen. -/
def erbenTretenEin (erklaerungAbs1 geeignet : Wertung) (schriftlich : Bool) (einantwortung erklaert : Datum) : Wertung :=
  (erklaerungAbs1.und geeignet).und
    ((Wertung.ofBool schriftlich).und (rechtzeitigAvgOderArt5 (Datum.plusMonate einantwortung 1) erklaert))

/-! ## Auflösung (§ 37) -/

/-- Die Gründe des § 37 Abs 1 lit a bis j. -/
inductive Grund where
  /-- lit a: Vertrauenswürdigkeit nach § 44 Abs 1 verloren. -/
  | a
  /-- lit b: Jagdleiter trotz Aufforderung nicht bestellt. -/
  | b
  /-- lit c: keine gültige Salzburger Jahresjagdkarte bis 31. März. -/
  | c
  /-- lit d: Kaution oder Pachtzins nicht oder nicht ganz erlegt. -/
  | d
  /-- lit e: zugesprochener Wildschadenersatz nicht in der Leistungsfrist bezahlt. -/
  | e
  /-- lit f: Verstoß gegen § 25 Abs 5. -/
  | f
  /-- lit g: Jagdschutz trotz wiederholter Aufforderung nicht entsprochen. -/
  | g
  /-- lit h: angeordnete Maßnahmen wiederholt nicht durchgeführt. -/
  | h
  /-- lit i: trotz wiederholter Ermahnung gesetzwidriger Jagdbetrieb. -/
  | i
  /-- lit j: Mindestabschuss grob fahrlässig oder vorsätzlich nicht erfüllt. -/
  | j
  deriving DecidableEq, Repr

/-- Die Betriebsgründe lit g bis j. -/
def Grund.betrieb : Grund → Bool
  | .g | .h | .i | .j => true
  | _ => false

/-- § 37 Abs 1 Satz 2: von Amts wegen (auch) bei lit a und f bis j. -/
def Grund.vonAmts : Grund → Bool
  | .a | .f | .g | .h | .i | .j => true
  | _ => false

/-- § 37 Abs 1: Wer die Auflösung beantragt. -/
inductive Anstoss where
  /-- Antrag der Salzburger Jägerschaft oder der Jagdkommission. -/
  | antrag
  /-- Von Amts wegen. -/
  | amts
  deriving DecidableEq, Repr

/-- § 37 Abs 1: Kann die Behörde wegen dieses Grundes auflösen? `ja` heißt „kann“, nicht „muss“. Mit Jagdleiter nur bei lit g
bis j, wenn der Pächter sie mitzuverantworten hat (letzter Satz; **Lesart**: Der Satz beschränkt die übrigen Gründe nicht). -/
def aufloesbar (stichtag : Datum) (gr : Grund) (anstoss : Anstoss) (jagdleiter : Bool) (mitverantwortung : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag seit2019 then none else
    let befugt := anstoss == .antrag || gr.vonAmts
    some ((Wertung.ofBool befugt).und (if jagdleiter && gr.betrieb then mitverantwortung else .ja))

/-! ## Frei werdende Gemeinschaftsjagd (§ 38) -/

/-- Was mit einer vorzeitig frei gewordenen Gemeinschaftsjagd geschieht. -/
inductive Verfahren where
  /-- § 38 Abs 1: öffentliche Versteigerung für die restliche Periode. -/
  | versteigerung
  /-- Freies Übereinkommen (§ 30). -/
  | uebereinkommen
  deriving DecidableEq, Repr

/-- § 38 Abs 1: Verfahren für die Fläche, soweit sie nicht nach § 24 Abs 2 teilweise verpachtet wird (das betrifft nur
Abrundungs- und Austauschflächen). Versteigert wird, wenn der bestätigte Beschluss zum freien Übereinkommen nicht binnen
vier Monaten (ab Erlöschen bzw. Rechtskraft, `beginn`) angezeigt wird; `beschluss` ist der Tag der Anzeige. Gefragt wird
nach Ablauf der vier Monate: `none` heißt, dass innerhalb der Frist keine Anzeige erfolgte. `bestaetigt`: Der angezeigte
Beschluss der Jagdkommission ist von den Grundeigentümern bestätigt (§ 30); ohne Bestätigung wird versteigert. Ergebnis
`none`: Die Rechtzeitigkeit ist offen, auch bei einer sonst verspäteten Anzeige, wenn die vier Monate ins Frühjahr 2020
fielen (§§ 1 und 2 COVID-19-VwBG). -/
def nachEnde (beginn : Datum) (beschluss : Option Datum) (bestaetigt : Bool) : Option Verfahren :=
  match beschluss with
  | none => some .versteigerung
  | some b =>
    if !bestaetigt then some .versteigerung else
    let ende := Datum.plusMonate beginn 4
    match offenBis (rechtzeitigAvgOderArt5 ende b) (beruehrt2020 beginn ende)
        (AustrianLawLean.Grundlagen.GrundverkehrFrist.endeAvgOderArt5
          (spaeter (verlaengertAntrag beginn ende) (Datum.plusMonate ⟨2020, 5, 1⟩ 4))) b with
    | .ja => some .uebereinkommen
    | .nein => some .versteigerung
    | .offen => none

/-- § 38 Abs 1 Satz 2: Bis zur Anzeige des Beschlusses plus zwei Wochen (bzw. bis zum Zuschlag oder zur Genehmigung) hat die
Jagdkommission einen Jagdleiter zu bestellen: letzter Tag der zwei Wochen. -/
def jagdleiterBis (beschluss : Datum) : Datum := Datum.plusTage beschluss 14

/-! ## Eigenjagd (§§ 39 und 40) -/

/-- § 39 Abs 1 und 2: Teile einer Eigenjagd nur auf die volle oder restliche Dauer der Jagdperiode (`volleRestdauer`),
ohne Bedenken und mit Bewilligung. -/
def teilverpachtungZulaessig (volleRestdauer : Bool) (keineBedenken : Wertung) (bewilligt : Bool) : Wertung :=
  (Wertung.ofBool volleRestdauer).und (keineBedenken.und (Wertung.ofBool bewilligt))

/-- § 39 Abs 3: Der Verpächter kann auch wegen Nichterfüllung einer Verpflichtung auflösen, für die eine Kaution haftet.
`false` heißt nur: nicht nach diesen beiden Gründen; andere Gründe des Vertrags prüft das Modell nicht. -/
def eigenpachtKuendbar (grundNach37 verpflichtungMitKaution : Bool) : Bool := grundNach37 || verpflichtungMitKaution

/-- § 39 Abs 4 und § 40 Abs 1: Braucht die unverpachtete Eigenjagd einen Jagdleiter? Agrargemeinschaften müssen verpachten und
sonst einen bestellen; andere Eigentümer brauchen ihn ohne gültige Salzburger Jahresjagdkarte oder wenn die Jagdbehörde
ihn aufgetragen hat (§ 40 Abs 1 Satz 2). -/
def jagdleiterNoetig (verpachtet agrargemeinschaft salzburgerKarte auftrag : Bool) : Bool :=
  !verpachtet && (agrargemeinschaft || !salzburgerKarte || auftrag)

/-- § 40 Abs 1 Satz 3: Muss die Eigenjagd versteigert werden? Gründe nach § 37 Abs 1 lit g bis j und letzter Satz nach einem
aufgetragenen Jagdleiter: nach der Mitverantwortung. Ohne Auftrag ist offen, ob ‚in weiterer Folge‘ auch den von Gesetzes
wegen bestellten Jagdleiter (Satz 1) meint. -/
def eigenjagdZuVersteigern (stichtag : Datum) (gr : Grund) (auftragVorher : Bool) (mitverantwortung : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag seit2019 then none else
    some ((Wertung.ofBool gr.betrieb).und (mitverantwortung.und (if auftragVorher then .ja else .offen)))

/-! ## Sätze und Beispiele -/

/-- § 37 Abs 1: lit b bis e nur auf Antrag. -/
theorem lit_b_bis_e_nur_auf_antrag (gr : Grund) (h : gr = .b ∨ gr = .c ∨ gr = .d ∨ gr = .e) :
    aufloesbar ⟨2026, 1, 1⟩ gr .amts false .ja = some .nein ∧ aufloesbar ⟨2026, 1, 1⟩ gr .antrag false .ja = some .ja := by
  rcases h with h | h | h | h <;> subst h <;> decide
example : aufloesbar ⟨2026, 1, 1⟩ .d .amts false .ja = some .nein := (lit_b_bis_e_nur_auf_antrag .d (Or.inr (Or.inr (Or.inl rfl)))).1

/-- § 37 Abs 1 Satz 2: Bei den übrigen Gründen (lit a und f bis j) kann die Behörde auch von Amts wegen auflösen. -/
theorem uebrige_auch_von_amts (gr : Grund) (h : gr.vonAmts = true) :
    aufloesbar ⟨2026, 1, 1⟩ gr .amts false .ja = some .ja := by
  cases gr <;> first | decide | simp [Grund.vonAmts] at h
example : aufloesbar ⟨2026, 1, 1⟩ .f .amts false .ja = some .ja := uebrige_auch_von_amts .f rfl

/-- § 37 Abs 1 letzter Satz: Mit Jagdleiter entscheidet bei lit g bis j die Mitverantwortung. -/
theorem mit_jagdleiter_mitverantwortung (gr : Grund) (hg : gr.betrieb = true) (w : Wertung) :
    aufloesbar ⟨2026, 1, 1⟩ gr .antrag true w = some w := by
  cases gr <;> simp_all [Grund.betrieb] <;> cases w <;> decide
example : aufloesbar ⟨2026, 1, 1⟩ .i .antrag true .nein = some .nein :=
  mit_jagdleiter_mitverantwortung .i rfl .nein
/-- Vor dem 16. Oktober 2019 rechnet das Modell nicht; bei lit d ändert der Jagdleiter nichts. -/
example : aufloesbar ⟨2019, 10, 15⟩ .a .amts false .ja = none ∧ aufloesbar ⟨2026, 1, 1⟩ .d .antrag true .nein = some .ja := by
  decide

/-- § 36: Tod am 2. März: Die Erklärung am 2. Juni (Dienstag) ist rechtzeitig, am 3. Juni nicht. -/
example : fortsetzungserklaerungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja ∧
    fortsetzungserklaerungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = .nein ∧
    pachtBleibtVorlaeufig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ true true = .ja ∧
    pachtBleibtVorlaeufig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ true false = .nein ∧
    pachtBleibtVorlaeufig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ false true = .nein ∧
    erbenTretenEin .ja .ja true ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = .ja ∧
    erbenTretenEin .ja .ja true ⟨2026, 3, 2⟩ ⟨2026, 4, 7⟩ = .nein ∧
    erbenTretenEin .ja .nein true ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = .nein ∧
    erbenTretenEin .nein .ja true ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = .nein ∧
    erbenTretenEin .ja .ja false ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = .nein := by decide +kernel
/-- § 38: vier Monate ab 2. März 2026 enden am Donnerstag, 2. Juli. -/
example : nachEnde ⟨2026, 3, 2⟩ (some ⟨2026, 7, 2⟩) true = some .uebereinkommen ∧
    nachEnde ⟨2026, 3, 2⟩ (some ⟨2026, 7, 2⟩) false = some .versteigerung ∧
    nachEnde ⟨2026, 3, 2⟩ (some ⟨2026, 7, 3⟩) true = some .versteigerung ∧
    nachEnde ⟨2026, 3, 2⟩ none false = some .versteigerung ∧
    jagdleiterBis ⟨2026, 7, 2⟩ = ⟨2026, 7, 16⟩ := by decide +kernel
/-- §§ 39 und 40. -/
example : teilverpachtungZulaessig true .ja true = .ja ∧ teilverpachtungZulaessig true .ja false = .nein ∧
    teilverpachtungZulaessig false .ja true = .nein ∧
    eigenpachtKuendbar false true = true ∧ eigenpachtKuendbar false false = false ∧
    jagdleiterNoetig false false false false = true ∧ jagdleiterNoetig false false true false = false ∧
    jagdleiterNoetig false false true true = true ∧ jagdleiterNoetig false true true false = true ∧
    jagdleiterNoetig true true false true = false := by decide
example : eigenjagdZuVersteigern ⟨2026, 1, 1⟩ .g true .ja = some .ja ∧
    eigenjagdZuVersteigern ⟨2026, 1, 1⟩ .g false .ja = some .offen ∧
    eigenjagdZuVersteigern ⟨2026, 1, 1⟩ .g false .nein = some .nein ∧
    eigenjagdZuVersteigern ⟨2026, 1, 1⟩ .d true .ja = some .nein ∧
    eigenjagdZuVersteigern ⟨2019, 10, 15⟩ .g true .ja = none := by decide

/-- § 38 Abs 1: Ende am 10. Jänner 2020. Eine Anzeige am 20. Mai 2020 ist offen (die vier Monate fielen ins Frühjahr 2020),
eine am 2. September 2020 zu spät. -/
example : nachEnde ⟨2020, 1, 10⟩ (some ⟨2020, 5, 20⟩) true = none ∧
    nachEnde ⟨2020, 1, 10⟩ (some ⟨2020, 9, 2⟩) true = some .versteigerung := by decide +kernel

example : nachEnde ⟨2020, 1, 10⟩ (some ⟨2020, 9, 1⟩) true = none := by decide +kernel

end AustrianLawLean.SbgJagdG.Pachtende
