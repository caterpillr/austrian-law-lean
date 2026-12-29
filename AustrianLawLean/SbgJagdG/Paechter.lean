import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Salzburger Jagdgesetz 1993: Jagdkommission, Jagdpächter, Jagdgesellschaft, Jagdleiter und Unterverpachtung (§§ 20, 21, 25 bis 27, 35)

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (CC BY 4.0). Jagdgesetz 1993 (Gesetzesnummer 10000930): § 20
(`LSB40016899`, seit 1. März 2015), § 21 (`LSB40029885`, seit 1. September 2025), § 25 (`LSB40023012`, seit 16. Oktober
2019), § 26 (`LSB40028134`, seit 4. Mai 2024), § 27 (`LSB12008352`), § 35 (`LSB12008360`, beide seit 1. Jänner 1994).

* **§ 20 Abs 1 (Auszug):** „Die Jagdkommission besteht aus sechs bis zwölf Mitgliedern.“
* **§ 20 Abs 1 (Auszug):** „Ist in einer Gemeinde kein Ortsausschuß bestellt, so besteht die Jagdkommission aus acht Mitgliedern“
* **§ 21 Abs 3 (Auszug):** „daß ihre Mitglieder vom Vorsitzenden schriftlich unter Bekanntgabe der Verhandlungsgegenstände eine Woche vorher eingeladen wurden und mindestens die Hälfte der Mitglieder (Ersatzmitglieder) zur Zeit der Beschlußfassung anwesend ist.“
* **§ 21 Abs 3 (Auszug):** „Bei Stimmengleichheit gilt jene Meinung als angenommen, der der Vorsitzende beigetreten ist.“
* **§ 25 Abs 1 lit a (Auszug):** „physische Personen, die entscheidungsfähig und volljährig sind und im Besitz einer Jahresjagdkarte eines österreichischen Bundeslandes sind“
* **§ 25 Abs 3 (Auszug):** „für die Dauer der nächsten Jagdperiode von der Pachtung ausgeschlossen.“
* **§ 26 Abs 6 (Auszug):** „Bei Wegfall sämtlicher Mitglieder einer Jagdgesellschaft oder aller bis auf ein einziges Mitglied ist das Pachtverhältnis erloschen.“
* **§ 26 Abs 7 (Auszug):** „daß die Haftung die Mitglieder der Jagdgesellschaft nicht trifft“
* **§ 35 Abs 1 (Auszug):** „Die der Fläche nach gänzliche Überlassung einer gepachteten Gemeinschaftsjagd oder von gepachteten Teilen einer Gemeinschaftsjagd an einen Dritten ist unzulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Funktionen mit `stichtag` sagen vor dem 16. Oktober 2019 `none`; `ausscheiden` wendet zwischen diesem Tag und dem 4. Mai 2024
die damals geltende Fassung des § 26 an (ohne Zustimmung zur Fortsetzung). Vor dem 16. Oktober 2019
verlangte § 25 Abs 1 Eigenberechtigung statt Entscheidungsfähigkeit und Volljährigkeit; vor dem 4. Mai 2024 verlangte § 26
Abs 6 für die Fortsetzung durch ein einzelnes Mitglied keine Zustimmung des Verpächters. Verträge vor 1994: § 161 Abs 5.

## Rechtsprechung

Abfrage der Rechtssätze des VwGH unter „JagdG Slbg 1993“ am 28. Dezember 2026. Zu den §§ 20, 21, 25, 26 und 35: keine
Treffer. VwGH Ra 2025/03/0105, ECLI:AT:VWGH:2026:RA2025030105.L01: Der gesetzmäßig bestellte Jagdleiter vertritt den
Jagdinhaber in Angelegenheiten der Jagdbetriebsführung gegenüber der Jagdbehörde; sie kann ihm die den Jagdinhaber
betreffenden Schriftstücke zustellen (Zustellungen modelliert das Modul nicht).

## Befunde

* **Eine juristische Person braucht keinen Jagdschein, aber einen Jagdleiter** (`juristische_person_ohne_karte`).
* **Zwei Mitglieder sind die Untergrenze der Jagdgesellschaft:** bleibt nur eines, ist die Pacht erloschen; das letzte
  Mitglied kann fortsetzen, wenn es die Voraussetzung des § 25 Abs 2 erfüllt und (seit 4. Mai 2024) der Verpächter zustimmt
  (`gesellschaft_rest_eins`).
* **Die Jagdkommission ohne Ortsausschuss hat acht Mitglieder** (`kommission_ohne_ortsausschuss`).

## Nicht modelliert

* § 20 Abs 2 und 4 bis 7, § 21 Abs 1, 4 und 5, § 22, § 23.
* § 26 Abs 2 bis 5 (Vertrag, Vorlage, Aufnahme), § 27 Abs 3 Satz 2 (Zahl der zugelassenen Personen).
* § 25 Abs 1 lit c (Jagdgesellschaft, dazu § 26).
* § 35 Abs 2 Satz 2 (Anhörungen); die Wertungen „Bedenken“ sind Eingaben.
* § 25 Abs 4 und 5 (Jagdkarte während der Pacht); die Auflösungsgründe stehen in `Pachtende`.
* § 20 Abs 3 (Wahl des Vorsitzes), § 21 Abs 2 (Eigentümerversammlung) und Abs 3 Satz 4 (neue Sitzung binnen eines Monats),
  § 22 (Abs 1 Satz 2: Urkunden brauchen zwei Unterschriften), § 26 Abs 6 Satz 1 (Zustimmung zum Ausscheiden, Anzeige).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 21, 25 bis 27 und 35 Salzburger Jagdgesetz 1993 (Jagdkommission, Pächter, Jagdgesellschaft, Unterverpachtung) | `juristische_person_ohne_karte`, `gesellschaft_rest_eins`

namespace AustrianLawLean.SbgJagdG.Paechter

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 25 in der geltenden Fassung. -/
def seit2019 : Datum := ⟨2019, 10, 16⟩
/-- § 26 in der geltenden Fassung. -/
def seit2024 : Datum := ⟨2024, 5, 4⟩

/-! ## Jagdkommission (§§ 20 und 21) -/

/-- § 20 Abs 1: Größe der Jagdkommission. Mit Ortsausschuss entsendet die Gemeinde ebenso viele wie dieser hat
(`ortsausschuss` Mitglieder, also insgesamt das Doppelte, 6 bis 12); ohne Ortsausschuss acht. `none`: Die Zahl passt nicht
in den Rahmen, das Gesetz sagt dazu nichts. -/
def kommissionGroesse : Option Nat → Option Nat
  | none => some 8
  | some n => if 6 ≤ 2 * n ∧ 2 * n ≤ 12 then some (2 * n) else none

/-- § 20 Abs 1: Zahl der von der Gemeinde entsendeten Mitglieder: so viele wie der Ortsausschuss hat, ohne Ortsausschuss
vier. -/
def vonDerGemeinde (ortsausschuss : Option Nat) : Nat := ortsausschuss.getD 4

/-- Eine Sitzung der Jagdkommission. -/
structure Sitzung where
  /-- Tag der Einladung. -/
  einladung : Datum
  /-- Tag der Sitzung. -/
  sitzung : Datum
  /-- Vom Vorsitzenden eingeladen. -/
  vomVorsitzenden : Bool
  /-- Schriftlich eingeladen. -/
  schriftlich : Bool
  /-- Mit den Verhandlungsgegenständen. -/
  mitGegenstaenden : Bool
  /-- Zahl der Mitglieder. -/
  mitglieder : Nat
  /-- Anwesende Mitglieder und Ersatzmitglieder bei der Beschlussfassung. -/
  anwesend : Nat

/-- § 21 Abs 3 Satz 1: Gültigkeit eines Beschlusses: schriftliche Einladung mit den Gegenständen eine Woche vorher (**Lesart**:
sieben Tage zwischen Einladung und Sitzung) und mindestens die Hälfte anwesend. Geprüft sind nur diese Voraussetzungen;
`true` ist notwendig, nicht hinreichend. -/
def beschlussfaehig (s : Sitzung) : Bool :=
  s.vomVorsitzenden && s.schriftlich && s.mitGegenstaenden && Datum.le (Datum.plusTage s.einladung 7) s.sitzung && decide (s.mitglieder ≤ 2 * s.anwesend)

/-- § 21 Abs 3 Satz 2 und 3: Stimmenmehrheit der abgegebenen Ja- und Nein-Stimmen (**Lesart**: Enthaltungen zählen nicht);
bei Gleichstand entscheidet die Meinung, der der Vorsitzende beigetreten ist. -/
def angenommen (ja nein : Nat) (vorsitzendeJa : Bool) : Bool := decide (nein < ja) || (decide (ja = nein) && vorsitzendeJa)

/-! ## Jagdpächter (§ 25) -/

/-- Wer pachten will. -/
inductive Art where
  /-- § 25 Abs 1 lit a: physische Person. -/
  | physisch (entscheidungsfaehig : Bool) (alter : Nat) (jagdkarte : Bool) (verweigerungsgrund : Bool)
  /-- § 25 Abs 1 lit b: juristische Person. -/
  | juristisch (jagdleiter : Bool)

/-- Die Ausschlussgründe des § 25 Abs 2 und 3. -/
structure Ausschluss where
  /-- § 25 Abs 2: Es ist mit Grund anzunehmen, dass die Verpflichtungen nicht erfüllt werden können. -/
  unfaehig : Wertung
  /-- § 25 Abs 3: In der letzten Jagdperiode als Pächter vertragsbrüchig oder wiederholt ungehorsam. -/
  vorperiode : Bool

/-- § 25 Abs 1: erfüllt die Person die Voraussetzungen ihrer Art? Physisch: entscheidungsfähig, volljährig (18), Jahresjagdkarte
eines Bundeslandes mit Eignungsprüfung, kein Verweigerungsgrund nach § 44; juristisch: Jagdleiter bestellt. -/
def artErfuellt : Art → Bool
  | .physisch e a k v => e && decide (18 ≤ a) && k && !v
  | .juristisch l => l

/-- § 25 Abs 1 bis 3: Darf an diese Person verpachtet werden? Die Ausschlüsse gehen vor; sonst entscheidet die Wertung des
Abs 2. -/
def pachtfaehig (stichtag : Datum) (a : Art) (s : Ausschluss) : Option Wertung :=
  if Datum.lt stichtag seit2019 then none else
    some ((Wertung.ofBool (artErfuellt a && !s.vorperiode)).und s.unfaehig.nicht)

/-- § 25 Abs 1 letzter Satz mit Abs 2 und 3: Darf der Jagdeinschluss verpachtet werden? Die Ausschlüsse gelten auch hier.
Wer die Voraussetzungen seiner Art erfüllt, wie bei `pachtfaehig`. Darüber hinaus kann in Ausübung des Vorpachtrechts eine
physische Person mit Jagdleiter pachten; die Jagdkarte braucht sie dann nicht. Ob sie auch ohne Entscheidungsfähigkeit,
Volljährigkeit oder trotz eines Verweigerungsgrundes pachten kann, ist `offen`. -/
def einschlussPachtfaehig (stichtag : Datum) (a : Art) (s : Ausschluss) (jagdleiterBestellt vorpachtrecht : Bool) :
    Option Wertung :=
  if Datum.lt stichtag seit2019 then none else
    let art : Wertung :=
      if artErfuellt a then .ja else
        match a with
        | .physisch e alter _ v =>
          if jagdleiterBestellt && vorpachtrecht then (if e && decide (18 ≤ alter) && !v then .ja else .offen) else .nein
        | .juristisch _ => .nein
    some ((art.und (Wertung.ofBool !s.vorperiode)).und s.unfaehig.nicht)

/-! ## Jagdgesellschaft (§ 26) -/

/-- Was beim Ausscheiden aus der Jagdgesellschaft mit der Pacht geschieht. -/
inductive Pachtfolge where
  /-- Die Pacht läuft weiter. -/
  | bleibt
  /-- § 26 Abs 6 Satz 3: erloschen. -/
  | erloschen
  /-- § 26 Abs 6 Satz 4: erloschen, aber das letzte Mitglied kann fortsetzen. -/
  | fortsetzbar
  /-- § 26 Abs 6 Satz 2: von der Jagdbehörde aufzulösen. -/
  | aufzuloesen
  /-- Hängt an der offenen Wertung nach § 25 Abs 2. -/
  | offen
  deriving DecidableEq, Repr

/-- § 26 Abs 6 Satz 2 bis 4: Folge, wenn `verbleibende` Mitglieder bleiben. **Annahme**: Das Ausscheiden selbst ist wirksam,
der Verpächter hat ihm also nach Satz 1 zugestimmt (bzw. das Mitglied ist weggefallen). `geeignet` ist die Voraussetzung
des § 25 Abs 2 für das oder die Verbleibenden (auf Dauer), `verpaechterStimmtZu` die Zustimmung zur Fortsetzung durch das
einzelne Mitglied (seit 4. Mai 2024). -/
def ausscheiden (stichtag : Datum) (verbleibende : Nat) (geeignet : Wertung) (verpaechterStimmtZu : Bool) :
    Option Pachtfolge :=
  if Datum.lt stichtag seit2019 then none
  else if verbleibende = 0 then some .erloschen
  else if verbleibende = 1 then
    if verpaechterStimmtZu || Datum.lt stichtag seit2024 then
      some (match geeignet with | .ja => .fortsetzbar | .nein => .erloschen | .offen => .offen)
    else some .erloschen
  else some (match geeignet with | .ja => .bleibt | .nein => .aufzuloesen | .offen => .offen)

/-- § 26 Abs 6 Satz 5: Die Jagdbehörde kann ein Mitglied ausschließen: Verweigerungsgrund nach § 44 oder Karte nicht bis
31. März verlängert. -/
def mitgliedAusschliessbar (verweigerungsgrund karteBis31Maerz : Bool) : Bool := verweigerungsgrund || !karteBis31Maerz

/-- § 26 Abs 7 Satz 4: Haftet ein ausgeschiedenes Mitglied für den Pachtzinsausfall nach § 37 Abs 3 nicht mehr? Wer
mindestens drei Jahre vor der Auflösung oder durch Tod ausgeschieden ist (**Lesart**: von der Auflösung drei Jahre zurückgerechnet, der Jahrestag zählt noch). -/
def ausgeschiedenHaftungsfrei (ausgeschieden aufloesung : Datum) (durchTod : Bool) : Bool :=
  durchTod || Datum.le ausgeschieden (monateZurueck aufloesung 36)

/-! ## Jagdleiter (§ 27) und Unterverpachtung (§ 35) -/

/-- § 27 Abs 2 Satz 1: Zum Jagdleiter kann nur bestellt werden, wer die Voraussetzungen des § 25 Abs 1 lit a (physische Person)
und Abs 3 erfüllt und vertrauenswürdig ist. § 27 Abs 3 Satz 1: Er muss außerdem zur Führung eines ordnungsgemäßen
Jagdbetriebes in der Lage sein (`inDerLage`). -/
def jagdleiterBestellbar (stichtag : Datum) (person : Art) (vorperiode : Bool) (vertrauenswuerdig inDerLage : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag seit2019 then none else some <|
    match person with
    | .juristisch _ => .nein
    | .physisch .. => (Wertung.ofBool (artErfuellt person && !vorperiode)).und (vertrauenswuerdig.und inDerLage)

/-- § 27 Abs 2 Satz 3: Der Stellvertreter muss im Land Salzburg wohnen. -/
def stellvertreterBestellbar (stichtag : Datum) (person : Art) (vorperiode : Bool) (vertrauenswuerdig : Wertung)
    (inDerLage : Wertung) (wohntInSalzburg : Bool) : Option Wertung :=
  (jagdleiterBestellbar stichtag person vorperiode vertrauenswuerdig inDerLage).map (·.und (Wertung.ofBool wohntInSalzburg))

/-- § 35 Abs 1 und 2: Überlassung einer gepachteten Gemeinschaftsjagd an Dritte. -/
inductive Ueberlassung where
  /-- Die ganze Fläche. -/
  | ganz (jagdeinschlussOderAbrundung : Bool)
  /-- Ein Teil: Zustimmung der Jagdkommission, Genehmigung der Behörde (Eignung, keine Bedenken). -/
  | teil (kommission genehmigt : Bool)

/-- § 35: Steht Abs 1 oder 2 nicht entgegen? Die ganze Fläche darf nur beim Jagdeinschluss oder bei Abrundungsflächen
überlassen werden (Abs 1 Satz 3 nimmt sie vom Verbot aus; anderes, das entgegensteht, prüft das Modell nicht); ein Teil
nur mit Zustimmung und Genehmigung. -/
def ueberlassungNichtVerboten : Ueberlassung → Bool
  | .ganz j => j
  | .teil k g => k && g

/-- § 35 Abs 2: Genehmigt wird nur mit Zustimmung der Jagdkommission (Satz 1), wenn der Übernehmer zur Jagdpacht geeignet ist
und keine Bedenken bestehen (Satz 2). -/
def genehmigungZuErteilen (kommissionStimmtZu : Bool) (geeignet bedenken : Wertung) : Wertung :=
  (Wertung.ofBool kommissionStimmtZu).und (geeignet.und bedenken.nicht)

/-! ## Sätze und Beispiele -/

/-- § 20 Abs 1: ohne Ortsausschuss acht Mitglieder, vier davon von der Gemeinde (ausgewiesen: entfaltet die Definition). -/
theorem kommission_ohne_ortsausschuss : kommissionGroesse none = some 8 ∧ vonDerGemeinde none = 4 := by decide
/-- § 20 Abs 1: mit Ortsausschuss ist die Kommission doppelt so groß; 6 und 12 sind die Grenzen. -/
example : kommissionGroesse (some 3) = some 6 ∧ kommissionGroesse (some 6) = some 12 ∧ kommissionGroesse (some 2) = none ∧
    kommissionGroesse (some 7) = none := by decide

/-- § 21 Abs 3: genau eine Woche Vorlauf und genau die Hälfte genügen. -/
example : beschlussfaehig ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩, true, true, true, 8, 4⟩ = true ∧
    beschlussfaehig ⟨⟨2026, 3, 3⟩, ⟨2026, 3, 9⟩, true, true, true, 8, 4⟩ = false ∧
    beschlussfaehig ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩, true, true, true, 8, 3⟩ = false ∧
    beschlussfaehig ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩, true, false, true, 8, 8⟩ = false ∧
    beschlussfaehig ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩, false, true, true, 8, 8⟩ = false := by decide +kernel
/-- Zur **Lesart** ohne Enthaltungen: 3 Ja, 2 Nein, 3 Enthaltungen gelten als angenommen. -/
example : angenommen 3 2 false = true := by decide
example : angenommen 4 3 false = true ∧ angenommen 4 4 true = true ∧ angenommen 4 4 false = false ∧
    angenommen 3 4 true = false := by decide

/-- § 25 Abs 1 lit b: Eine juristische Person mit Jagdleiter kann pachten, ohne Jagdkarte (ausgewiesen: entfaltet die
Definition). -/
theorem juristische_person_ohne_karte :
    pachtfaehig ⟨2026, 1, 1⟩ (.juristisch true) ⟨.nein, false⟩ = some .ja ∧
    pachtfaehig ⟨2026, 1, 1⟩ (.juristisch false) ⟨.nein, false⟩ = some .nein := by decide

/-- § 25 Abs 1 lit a: 18 Jahre reichen, 17 nicht; die Ausschlüsse der Abs 2 und 3 gehen vor. -/
example : pachtfaehig ⟨2026, 1, 1⟩ (.physisch true 18 true false) ⟨.nein, false⟩ = some .ja ∧
    pachtfaehig ⟨2026, 1, 1⟩ (.physisch true 17 true false) ⟨.nein, false⟩ = some .nein ∧
    pachtfaehig ⟨2026, 1, 1⟩ (.physisch true 40 true false) ⟨.nein, true⟩ = some .nein ∧
    pachtfaehig ⟨2026, 1, 1⟩ (.physisch true 40 true false) ⟨.offen, false⟩ = some .offen ∧
    pachtfaehig ⟨2019, 10, 15⟩ (.juristisch true) ⟨.nein, false⟩ = none := by decide
example : einschlussPachtfaehig ⟨2026, 1, 1⟩ (.physisch true 40 false false) ⟨.nein, false⟩ true true = some .ja ∧
    einschlussPachtfaehig ⟨2026, 1, 1⟩ (.physisch true 40 false false) ⟨.nein, false⟩ false true = some .nein ∧
    einschlussPachtfaehig ⟨2026, 1, 1⟩ (.physisch true 40 false false) ⟨.nein, false⟩ true false = some .nein ∧
    einschlussPachtfaehig ⟨2026, 1, 1⟩ (.physisch true 40 false false) ⟨.nein, true⟩ true true = some .nein ∧
    einschlussPachtfaehig ⟨2026, 1, 1⟩ (.physisch true 10 false true) ⟨.nein, false⟩ true true = some .offen ∧
    einschlussPachtfaehig ⟨2019, 10, 15⟩ (.physisch true 40 false false) ⟨.nein, false⟩ true true = none := by decide

/-- § 26 Abs 6: Bleibt genau eines, ist die Pacht erloschen oder fortsetzbar; bei zweien läuft sie weiter. -/
theorem gesellschaft_rest_eins :
    ausscheiden ⟨2026, 1, 1⟩ 1 .ja false = some .erloschen ∧ ausscheiden ⟨2026, 1, 1⟩ 1 .ja true = some .fortsetzbar ∧
    ausscheiden ⟨2024, 5, 3⟩ 1 .ja false = some .fortsetzbar ∧ ausscheiden ⟨2026, 1, 1⟩ 2 .ja false = some .bleibt ∧
    ausscheiden ⟨2026, 1, 1⟩ 2 .nein true = some .aufzuloesen ∧ ausscheiden ⟨2026, 1, 1⟩ 0 .ja true = some .erloschen := by
  decide
example : ausscheiden ⟨2026, 1, 1⟩ 1 .offen true = some .offen ∧ ausscheiden ⟨2026, 1, 1⟩ 1 .offen false = some .erloschen ∧
    ausscheiden ⟨2026, 1, 1⟩ 3 .offen true = some .offen ∧ ausscheiden ⟨2026, 1, 1⟩ 1 .nein true = some .erloschen ∧
    ausscheiden ⟨2019, 10, 15⟩ 2 .ja true = none := by decide
example : mitgliedAusschliessbar false true = false ∧ mitgliedAusschliessbar false false = true := by decide
/-- § 26 Abs 7: am dritten Jahrestag frei, einen Tag davor nicht; durch Tod immer. -/
example : ausgeschiedenHaftungsfrei ⟨2023, 5, 10⟩ ⟨2026, 5, 10⟩ false = true ∧
    ausgeschiedenHaftungsfrei ⟨2023, 5, 11⟩ ⟨2026, 5, 10⟩ false = false ∧
    ausgeschiedenHaftungsfrei ⟨2026, 5, 9⟩ ⟨2026, 5, 10⟩ true = true := by decide +kernel
/-- § 27 und § 35. -/
example : jagdleiterBestellbar ⟨2026, 1, 1⟩ (.physisch true 30 true false) false .ja .ja = some .ja ∧
    jagdleiterBestellbar ⟨2026, 1, 1⟩ (.physisch true 30 true false) false .ja .nein = some .nein ∧
    jagdleiterBestellbar ⟨2026, 1, 1⟩ (.physisch true 30 true false) false .ja .offen = some .offen ∧
    jagdleiterBestellbar ⟨2026, 1, 1⟩ (.juristisch true) false .ja .ja = some .nein ∧
    jagdleiterBestellbar ⟨2019, 10, 15⟩ (.juristisch true) false .ja .ja = none ∧
    stellvertreterBestellbar ⟨2026, 1, 1⟩ (.physisch true 30 true false) false .ja .ja false = some .nein ∧
    ueberlassungNichtVerboten (.ganz false) = false ∧ ueberlassungNichtVerboten (.ganz true) = true ∧
    ueberlassungNichtVerboten (.teil true false) = false ∧ ueberlassungNichtVerboten (.teil true true) = true ∧
    genehmigungZuErteilen true .ja .nein = .ja ∧ genehmigungZuErteilen true .ja .ja = .nein ∧
    genehmigungZuErteilen false .ja .nein = .nein := by decide

end AustrianLawLean.SbgJagdG.Paechter
