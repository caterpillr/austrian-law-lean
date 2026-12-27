import AustrianLawLean.StmkGVBG.Freistellung

/-!
# Gemeinde-Vertragsbedienstetengesetz Steiermark (GVBG 1962): Nebenbeschäftigung, Pflegeteilzeit, Bildungsteilzeit und Pflegekarenz

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Gemeinde-Vertragsbedienstetengesetz (GVBG, Gesetzesnummer 20001642), Gesamtfassung vom
27. Dezember 2026.

**§ 13 GVBG (LST40030906, in Kraft seit 16. Juni 2023).** Abs 2: keine Nebenbeschäftigung, die an der Erfüllung der
dienstlichen Aufgaben behindert, „die Vermutung einer Befangenheit hervorruft oder sonstige wesentliche dienstliche Interessen
gefährdet.“ Abs 3: „jede erwerbsmäßige Nebenbeschäftigung die voraussichtlich die Dauer von vier Wochen überschreitet,
unverzüglich zu melden.“ Wer die Wochendienstzeit nach § 22a herabgesetzt hat, eine Teilzeit nach dem St. MSchKG oder eine
Karenz nach § 31 hat, „darf eine erwerbsmäßige Nebenbeschäftigung nur ausüben, wenn und insoweit die Dienstgeberin dies
genehmigt.“ Abs 4: eine Organfunktion in einer auf Gewinn gerichteten juristischen Person des privaten Rechts ist „jedenfalls
zu melden.“

**§ 30e GVBG (LST40027531, in Kraft seit 1. März 2015).** Abs 1: bei Voraussetzungen nach § 31 Abs 1 Z 2 und 3 und einem
Dienstverhältnis von „mindestens drei Monate“ „kann“ die Wochendienstzeit „für mindestens einen Monat und höchstens drei
Monate bis auf ein Viertel“ der Vollbeschäftigung herabgesetzt werden, „wenn keine wichtigen dienstlichen Interessen
entgegenstehen.“ Abs 2: je Angehörigem grundsätzlich einmal; bei Erhöhung um mindestens eine Pflegestufe „einmalig eine
neuerliche Gewährung“.

**§ 30f GVBG (LST40027532, in Kraft seit 1. März 2015).** Abs 1: Bildungsteilzeit: Herabsetzung „um mindestens ein Viertel und
höchstens die Hälfte“, „für die Dauer von mindestens vier Monaten bis zu zwei Jahren“, wenn das Dienstverhältnis
„ununterbrochen sechs Monate gedauert hat“, keine zwingenden dienstlichen Gründe entgegenstehen und eine
Weiterbildungsmaßnahme nachgewiesen wird; die Wochendienstzeit „darf zehn Stunden nicht unterschreiten.“ Neuerlich
„frühestens nach dem Ablauf von vier Jahren ab dem Antritt der letzten Bildungsteilzeit“; Teile von je mindestens vier
Monaten, zusammen höchstens zwei Jahre. Abs 3: Wechsel zur Bildungskarenz für höchstens die Hälfte des nicht ausgeschöpften
Teils, mindestens zwei Monate.

**§ 31 GVBG (LST40030909, in Kraft seit 16. Juni 2023).** Abs 1: Pflegekarenz „ist“ zu gewähren. Z 1: behindertes Kind mit
erhöhter Familienbeihilfe im gemeinsamen Haushalt, das die Arbeitskraft gänzlich beansprucht, „längstens bis zur Vollendung des
40. Lebensjahres des Kindes“; Z 2: naher Angehöriger mit Pflegegeld „zumindest der Stufe 3“ in häuslicher Umgebung; Z 3:
demenziell erkrankter oder minderjähriger naher Angehöriger ab Stufe 1. Abs 2: nach Z 3 „mindestens einen Monat und höchstens
drei Monate“. Abs 4: bei mehr als drei Monaten nach Z 1 oder 2 ist der Antrag „spätestens zwei Monate vor dem gewollten
Wirksamkeitsbeginn zu stellen.“ Abs 5: Wegfall „innerhalb von zwei Wochen“ melden.

**Geltungsbereich (§ 1, § 1b):** Gemeinden der Steiermark ohne Städte mit eigenem Statut; die genannten Bestimmungen für Ehegatten gelten sinngemäß für eingetragene Partnerschaften. Ob jemand darunter fällt, prüft das Modell nicht.

## Geltungsbeginn

Jede Funktion mit Stichtag gibt vor dem Tag der genannten Fassung `none`: §§ 30e und 30f ab 1. März 2015 (§ 43 Abs 15 Z 1),
§§ 13 und 31 in der Fassung ab 16. Juni 2023 (§ 43 Abs 20). Frühere Fassungen sind nicht modelliert.

## Lesarten

* **Vier Wochen (§ 13 Abs 3):** mehr als 28 Tage.
* **Voraussetzungen der Pflegeteilzeit (§ 30e Abs 1):** „nach § 31 Abs. 1 Z. 2 und 3“ meint Z 2 **oder** Z 3, weil eine Person
  nicht beides erfüllen muss. Ob die „gänzliche Beanspruchung“ der Z 2 für eine Teilzeit gilt, ist offen (Eingabe `beanspruchungGanz`).
* **Vier Jahre (§ 30f Abs 1):** Am Jahrestag selbst ist `offen`, davor `nein`, danach `ja`.
* **Zwei Wochen (§ 31 Abs 5):** 14 Kalendertage ab dem Wegfall; ein Ende auf einem freien Tag rückt nach § 903 ABGB.

## Befunde

* **Pflegekarenz ist Anspruch, Pflegeteilzeit nicht (`stmk_karenz_anspruch_teilzeit_nicht`):** Stehen wichtige dienstliche
  Interessen entgegen, ist die Pflegeteilzeit ausgeschlossen, die Pflegekarenz bleibt unter denselben Pflegevoraussetzungen
  zu gewähren.

## Rechtsprechung

Abfragen (RIS, 27. 12. 2026, Rechtssätze der Justiz): ‚Stmk GVBG §13‘, ‚§30e‘, ‚§30f‘, ‚§31‘: keine Treffer.

## Nicht modelliert

* Ob eine Genehmigung nach § 13 zu versagen ist (Widerstreit mit dem Versagungsgrund: Wertung).
@nicht-modelliert 20001642/p13/abs1: Begriff der Nebenbeschäftigung; ob eine Tätigkeit darunter fällt, ist Eingabe.
@nicht-modelliert 20001642/p13/abs5: Benachteiligungsverbot ohne eigene Voraussetzung oder Rechtsfolge zum Nachrechnen.
@nicht-modelliert 20001642/p30f/abs2: Form und Mindestinhalt der schriftlichen Vereinbarung.
@nicht-modelliert 20001642/p31/abs7: Verweis auf die Behandlung der Karenz nach dem St. MSchKG.
* § 22a (Herabsetzung auf die Hälfte nach Landesbedienstetenrecht) und § 30d (St. MSchKG): Verweise.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 30e, 30f, 31 GVBG (Steiermark) | `stmk_karenz_anspruch_teilzeit_nicht`, `stmk_bildungsteilzeit_grenzen`

namespace AustrianLawLean.StmkGVBG.Teilzeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Fassungen der §§ 13 und 31 gelten seit dem 16. Juni 2023. -/
def seit2023 : Datum := ⟨2023, 6, 16⟩

/-- Die Fassungen der §§ 30e und 30f gelten seit dem 1. März 2015. -/
def seit2015 : Datum := ⟨2015, 3, 1⟩

/-! ## Nebenbeschäftigung (§ 13) -/

/-- § 13 Abs 2: Ist die Nebenbeschäftigung verboten? Jeder der drei Gründe genügt. `none` vor dem 16. Juni 2023.

@key 20001642/p13/abs2 -/
def verbotenAbs2 (stichtag : Datum) (behindert befangenheit gefaehrdet : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2023 then none
  else some (Wertung.oder behindert (Wertung.oder befangenheit gefaehrdet))

/-- Sachverhalt zur Nebenbeschäftigung. -/
structure Nebenjob where
  /-- Erwerbsmäßig: nennenswerte Einkünfte bezweckt. -/
  erwerbsmaessig : Bool
  /-- Voraussichtliche Dauer in Tagen. -/
  tage : Nat
  /-- Wochendienstzeit nach § 22a herabgesetzt, Teilzeit nach St. MSchKG oder Karenz nach § 31. -/
  reduziertOderKarenz : Bool
  /-- Funktion in einem Organ einer auf Gewinn gerichteten juristischen Person des privaten Rechts. -/
  organ : Bool

/-- § 13 Abs 3 Satz 1 und Abs 4: Besteht eine Meldepflicht? Bei Erwerbsmäßigkeit und mehr als vier Wochen, und jedenfalls bei
einer Organfunktion. `none` vor dem 16. Juni 2023.

@key 20001642/p13/abs3/satz1
@key 20001642/p13/abs4 -/
def meldepflichtig (stichtag : Datum) (n : Nebenjob) : Option Bool :=
  if Datum.lt stichtag seit2023 then none
  else some (n.organ || (n.erwerbsmaessig && decide (28 < n.tage)))

/-- § 13 Abs 3 Satz 3: Braucht die erwerbsmäßige Nebenbeschäftigung eine Genehmigung? Unabhängig von der Dauer. `none` vor dem
16. Juni 2023.

@key 20001642/p13/abs3 -/
def genehmigungsbeduerftig (stichtag : Datum) (n : Nebenjob) : Option Bool :=
  if Datum.lt stichtag seit2023 then none
  else some (n.erwerbsmaessig && n.reduziertOderKarenz)

/-! ## Pflegeteilzeit (§ 30e) -/

/-- Antrag auf Pflegeteilzeit. Wochendienstzeit in Minuten. -/
structure PflegeAntrag where
  /-- Die Pflegevoraussetzungen nach § 31 Abs 1 Z 2 oder 3 liegen vor. -/
  pflegevoraussetzung : Wertung
  /-- Der Fall des § 31 Abs 1 Z 3 (demenziell erkrankt oder minderjährig), sonst Z 2. -/
  z3 : Bool
  /-- Die in Z 2 verlangte gänzliche Beanspruchung der Arbeitskraft, soweit sie für die Teilzeit gelten soll (Lesart). -/
  beanspruchungGanz : Wertung
  /-- Bisherige Dauer des Dienstverhältnisses in Monaten. -/
  dienstmonate : Nat
  /-- Begehrte Dauer in Monaten. -/
  dauerMonate : Nat
  /-- Begehrte Wochendienstzeit. -/
  wochenMinuten : Nat
  /-- Bisherige regelmäßige Wochendienstzeit (sie muss herabgesetzt werden). -/
  bisherMinuten : Nat
  /-- Wochendienstzeit bei Vollbeschäftigung. -/
  vollMinuten : Nat
  /-- Für diese Person war schon eine Pflegeteilzeit gewährt. -/
  schonGewaehrt : Bool
  /-- Die Pflegestufe hat sich seither um mindestens eine erhöht, und die einmalige neuerliche Gewährung ist noch nicht
  verbraucht. -/
  erhoehung : Bool
  /-- Wichtige dienstliche Interessen stehen entgegen. -/
  interessen : Wertung

/-- § 30e Abs 1 und 2: Kommt die Pflegeteilzeit in Frage? `nein` bei fehlender Voraussetzung, `ja` heißt nur, dass sie zulässig
ist („kann“), `offen` bei offener Wertung. `none` vor dem 1. März 2015.

@key 20001642/p30e/abs1
@key 20001642/p30e/abs2 -/
def pflegeteilzeit (stichtag : Datum) (a : PflegeAntrag) : Option Wertung :=
  if Datum.lt stichtag seit2015 then none
  else if a.dienstmonate < 3 || a.dauerMonate < 1 || 3 < a.dauerMonate || 4 * a.wochenMinuten < a.vollMinuten
      || a.bisherMinuten ≤ a.wochenMinuten || a.vollMinuten < a.bisherMinuten
      || (a.schonGewaehrt && !a.erhoehung) then some .nein
  else some (Wertung.und a.pflegevoraussetzung
    (Wertung.und (if a.z3 then .ja else Wertung.oder a.beanspruchungGanz .offen) (Wertung.nicht a.interessen)))

/-! ## Bildungsteilzeit (§ 30f) -/

/-- § 30f Abs 1: Kommt die Bildungsteilzeit in Frage (Herabsetzung, Restzeit, Dauer, Dienstzeit, keine zwingenden dienstlichen
Gründe, Weiterbildungsnachweis)? Herabsetzung um ein Viertel bis die Hälfte der bisherigen
Wochendienstzeit `bisher` auf `neu` (Minuten), Rest mindestens zehn Stunden, Dauer 4 bis 24 Monate, sechs Monate
Dienstverhältnis.

@key 20001642/p30f/abs1/satz1
@key 20001642/p30f/abs1 -/
def bildungsteilzeitRahmen (stichtag : Datum) (bisher neu dauerMonate dienstmonate : Nat) (zwingend : Wertung)
    (weiterbildung : Bool) : Option Wertung :=
  if Datum.lt stichtag seit2015 then none
  else some (Wertung.und (Wertung.ofBool (decide (bisher ≤ 4 * (bisher - neu)) && decide (2 * (bisher - neu) ≤ bisher)
    && decide (600 ≤ neu) && decide (4 ≤ dauerMonate) && decide (dauerMonate ≤ 24) && decide (6 ≤ dienstmonate)
    && weiterbildung)) (Wertung.nicht zwingend))

/-- § 30f Abs 1 Satz 3: Kann nach einer Bildungsteilzeit mit Antritt `letzter` eine neue ab `neu` vereinbart werden? Vor dem
vierten Jahrestag `nein`, danach `ja`, am Jahrestag `offen`.

@key 20001642/p30f/abs1 -/
def neuerlicheBildungsteilzeit (letzter neu : Datum) : Option Wertung :=
  if Datum.lt neu seit2015 then none
  else if Datum.lt neu (Datum.plusJahre letzter 4) then some .nein
  else if neu = Datum.plusJahre letzter 4 then some .offen
  else some .ja

/-- § 30f Abs 1 letzter Satz: Sind Teile zulässig? Jeder mindestens vier Monate, zusammen höchstens 24.

@key 20001642/p30f/abs1 -/
def teileZulaessig (stichtag : Datum) (teile : List Nat) : Option Bool :=
  if Datum.lt stichtag seit2015 then none
  else some (teile.all (fun m => decide (4 ≤ m)) && decide (teile.sum ≤ 24))

/-- § 30f Abs 3: Kann statt des Restes eine Bildungskarenz von `karenz` Monaten vereinbart werden, wenn `genutzt` Monate
Bildungsteilzeit verbraucht sind? Mindestens zwei Monate, höchstens die Hälfte des Restes; bei ausgeschöpften 24 Monaten nie. Der Wechsel ist einmalig.

@key 20001642/p30f/abs3/satz2
@key 20001642/p30f/abs3/satz3
@key 20001642/p30f/abs3/satz4 -/
def wechselZurKarenz (stichtag : Datum) (genutzt karenz : Nat) (schonGewechselt : Bool) : Option Bool :=
  if Datum.lt stichtag seit2015 then none
  else some (!schonGewechselt && decide (genutzt < 24) && decide (2 ≤ karenz) && decide (2 * karenz ≤ 24 - genutzt))

/-- § 30f Abs 3 Satz 1: Ist eine Vereinbarung über eine Bildungskarenz unwirksam? Ja während der Rahmenfrist, außer als
Wechsel nach Satz 2. `none` vor dem 1. März 2015.

@key 20001642/p30f/abs3/satz1 -/
def bildungskarenzUnwirksam (stichtag : Datum) (inRahmenfrist zulaessigerWechsel : Bool) : Option Bool :=
  if Datum.lt stichtag seit2015 then none else some (inRahmenfrist && !zulaessigerWechsel)

theorem stmk_bildungskarenz_in_rahmenfrist :
    bildungskarenzUnwirksam ⟨2027, 1, 1⟩ true false = some true ∧ bildungskarenzUnwirksam ⟨2027, 1, 1⟩ true true = some false ∧
    bildungskarenzUnwirksam ⟨2027, 1, 1⟩ false false = some false ∧
    bildungskarenzUnwirksam ⟨2015, 2, 28⟩ true false = none := by decide +kernel

/-! ## Pflegekarenz (§ 31) -/

/-- Lebensabschnitt des behinderten Kindes nach Abs 3 (die Altersobergrenze prüft `pflegekarenz`). -/
inductive Lebensabschnitt where
  /-- Z 1: Alter für den Beginn der Schulpflicht noch nicht erreicht. -/
  | vorSchulpflicht
  /-- Z 2: während der allgemeinen Schulpflicht. -/
  | schulpflicht
  /-- Z 3: nach Vollendung der Schulpflicht. -/
  | danach
  deriving DecidableEq, Repr

/-- § 31 Abs 3: Wann beansprucht das behinderte Kind die Arbeitskraft gänzlich? `befreit` ist die Befreiung vom Schulbesuch,
`pflege` der Bedarf an ständiger persönlicher Hilfe und Pflege.

@key 20001642/p31/abs3 -/
def gaenzlichBeansprucht (a : Lebensabschnitt) (befreit bettlaegerig pflege : Wertung) : Wertung :=
  match a with
  | .vorSchulpflicht => pflege
  | .schulpflicht => Wertung.oder befreit pflege
  | .danach => Wertung.oder bettlaegerig pflege

theorem stmk_gaenzliche_beanspruchung :
    gaenzlichBeansprucht .vorSchulpflicht .ja .ja .nein = .nein ∧
    gaenzlichBeansprucht .vorSchulpflicht .nein .nein .ja = .ja ∧
    gaenzlichBeansprucht .schulpflicht .ja .nein .nein = .ja ∧
    gaenzlichBeansprucht .schulpflicht .nein .ja .nein = .nein ∧
    gaenzlichBeansprucht .danach .nein .ja .nein = .ja ∧
    gaenzlichBeansprucht .danach .ja .nein .nein = .nein ∧
    gaenzlichBeansprucht .danach .nein .nein .ja = .ja := by decide +kernel

/-- Die drei Fälle des § 31 Abs 1. -/
inductive Pflegefall where
  /-- Z 1: behindertes Kind mit erhöhter Familienbeihilfe. `alter` in vollendeten Jahren. -/
  | kind (alter : Nat)
  /-- Z 2: naher Angehöriger in häuslicher Umgebung mit Pflegegeld der Stufe `stufe`. -/
  | angehoeriger (stufe : Nat)
  /-- Z 3: demenziell erkrankter oder minderjähriger naher Angehöriger mit Pflegegeld der Stufe `stufe`. -/
  | demenzOderMinderjaehrig (stufe : Nat)
  deriving DecidableEq, Repr

/-- § 31 Abs 1: Besteht der Anspruch auf Pflegekarenz? `haushalt` und `gaenzlich` (Abs 3 für Z 1, `gaenzlichBeansprucht`) gelten, wo der Text sie
verlangt. Bei Z 2 prüft das Modell die häusliche Umgebung nicht eigens, sie ist als gegeben angenommen. Dienstliche Interessen nennt der Text nicht. `none` vor dem 16. Juni 2023.

@key 20001642/p31/abs1 -/
def pflegekarenz (stichtag : Datum) (f : Pflegefall) (haushalt : Bool) (gaenzlich : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2023 then none
  else some (match f with
    | .kind alter => if !haushalt || 40 ≤ alter then .nein else gaenzlich
    | .angehoeriger stufe => if stufe < 3 then .nein else gaenzlich
    | .demenzOderMinderjaehrig stufe => if stufe < 1 then .nein else .ja)

/-- § 31 Abs 2: Zulässige Dauer in Monaten nach Z 3: ein bis drei Monate, einmal je Person, bei höherer Pflegestufe einmal mehr.
Für Z 1 und 2 nennt Abs 2 nichts (`none`).
`erhoehung` heißt: höhere Stufe seit der letzten Gewährung, und die einmalige neuerliche Gewährung ist noch offen.

@key 20001642/p31/abs2 -/
def dauerZulaessig (stichtag : Datum) (f : Pflegefall) (monate : Nat) (schonGewaehrt erhoehung : Bool) : Option Bool :=
  if Datum.lt stichtag seit2023 then none
  else match f with
  | .demenzOderMinderjaehrig _ =>
      some (decide (1 ≤ monate) && decide (monate ≤ 3) && (!schonGewaehrt || erhoehung))
  | _ => none

/-- § 31 Abs 4: Ist der Antrag am `antrag` für eine Karenz ab `beginn` rechtzeitig? Nur bei Z 1 und 2 mit mehr als drei Monaten
gibt es eine Frist, sonst `ja`.

@key 20001642/p31/abs4 -/
def antragRechtzeitig (k : Fristende.Fristkalender) (f : Pflegefall) (monate : Nat) (beginn antrag : Datum) :
    Option Wertung :=
  if Datum.lt antrag seit2023 then none
  else some (match f with
  | .demenzOderMinderjaehrig _ => .ja
  | _ => if monate ≤ 3 then .ja else Freistellung.bekanntgabeRechtzeitig k beginn antrag)

/-- § 31 Abs 5: Ist die Meldung am `tag` über den Wegfall am `wegfall` rechtzeitig (zwei Wochen)?

@key 20001642/p31/abs5 -/
def wegfallMeldung (k : Fristende.Fristkalender) (wegfall tag : Datum) : Option Wertung :=
  if Datum.lt wegfall seit2023 then none
  else some (if Datum.le tag (Datum.plusTage wegfall 14) then .ja
    else (Fristende.Regel.zivilrecht.ende k (Datum.plusTage wegfall 14).toTag).rechtzeitig tag.toTag)

/-! ## Grenzfälle und Sätze -/

/-- Beispiel eines Antrags: Voraussetzungen erfüllt, halbe Vollzeit für zwei Monate. -/
def beispielAntrag : PflegeAntrag :=
  { pflegevoraussetzung := .ja, z3 := false, beanspruchungGanz := .ja, dienstmonate := 12, dauerMonate := 2, wochenMinuten := 1200,
    bisherMinuten := 2400, vollMinuten := 2400, schonGewaehrt := false, erhoehung := false, interessen := .nein }

/-- Stehen wichtige dienstliche Interessen entgegen, ist die Pflegeteilzeit nie `ja`; die Pflegekarenz kennt diese Schranke
nicht. -/
theorem stmk_karenz_anspruch_teilzeit_nicht (tag : Datum) (a : PflegeAntrag) (h : a.interessen = .ja) :
    pflegeteilzeit tag a ≠ some .ja ∧
    pflegekarenz ⟨2027, 1, 1⟩ (.angehoeriger 3) true .ja = some .ja := by
  refine ⟨?_, by decide +kernel⟩
  unfold pflegeteilzeit
  split
  · simp
  · split
    · simp
    · rw [h]
      cases a.z3 <;> cases a.pflegevoraussetzung <;> cases a.beanspruchungGanz <;> simp [Wertung.und, Wertung.oder, Wertung.nicht]

example : pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with interessen := .ja } ≠ some .ja :=
  (stmk_karenz_anspruch_teilzeit_nicht ⟨2027, 1, 1⟩ { beispielAntrag with interessen := .ja } rfl).1

theorem stmk_pflegeteilzeit_grenze :
    pflegeteilzeit ⟨2027, 1, 1⟩ beispielAntrag = some .ja ∧
    pflegeteilzeit ⟨2015, 2, 28⟩ beispielAntrag = none ∧
    pflegeteilzeit ⟨2015, 3, 1⟩ beispielAntrag = some .ja ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with dienstmonate := 2 } = some .nein ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with dienstmonate := 3 } = some .ja ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with dauerMonate := 0 } = some .nein ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with dauerMonate := 3 } = some .ja ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with dauerMonate := 4 } = some .nein ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with wochenMinuten := 600 } = some .ja ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with wochenMinuten := 599 } = some .nein ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with schonGewaehrt := true } = some .nein ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with schonGewaehrt := true, erhoehung := true } = some .ja ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with beanspruchungGanz := .offen } = some .offen ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with beanspruchungGanz := .nein } = some .offen ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with beanspruchungGanz := .nein, z3 := true } = some .ja ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with wochenMinuten := 2399 } = some .ja ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with wochenMinuten := 2400 } = some .nein ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with bisherMinuten := 1200, wochenMinuten := 1800 } = some .nein ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with bisherMinuten := 1200, wochenMinuten := 1199 } = some .ja ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with bisherMinuten := 2401 } = some .nein ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ { beispielAntrag with pflegevoraussetzung := .nein } = some .nein := by decide +kernel

theorem stmk_bildungsteilzeit_grenzen :
    bildungsteilzeitRahmen ⟨2027, 1, 1⟩ 2400 1800 4 6 .nein true = some .ja ∧
    bildungsteilzeitRahmen ⟨2027, 1, 1⟩ 2400 1801 4 6 .nein true = some .nein ∧
    bildungsteilzeitRahmen ⟨2027, 1, 1⟩ 2400 1200 24 6 .nein true = some .ja ∧
    bildungsteilzeitRahmen ⟨2027, 1, 1⟩ 2400 1199 24 6 .nein true = some .nein ∧
    bildungsteilzeitRahmen ⟨2027, 1, 1⟩ 1200 600 4 6 .nein true = some .ja ∧
    bildungsteilzeitRahmen ⟨2027, 1, 1⟩ 1100 599 4 6 .nein true = some .nein ∧
    bildungsteilzeitRahmen ⟨2027, 1, 1⟩ 2400 1200 3 6 .nein true = some .nein ∧
    bildungsteilzeitRahmen ⟨2027, 1, 1⟩ 2400 1200 25 6 .nein true = some .nein ∧
    bildungsteilzeitRahmen ⟨2027, 1, 1⟩ 2400 1200 4 5 .nein true = some .nein ∧
    bildungsteilzeitRahmen ⟨2015, 2, 28⟩ 2400 1200 4 6 .nein true = none ∧
    neuerlicheBildungsteilzeit ⟨2022, 3, 1⟩ ⟨2026, 2, 28⟩ = some .nein ∧
    neuerlicheBildungsteilzeit ⟨2022, 3, 1⟩ ⟨2026, 3, 1⟩ = some .offen ∧
    neuerlicheBildungsteilzeit ⟨2022, 3, 1⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    neuerlicheBildungsteilzeit ⟨2010, 1, 1⟩ ⟨2015, 2, 28⟩ = none ∧
    teileZulaessig ⟨2027, 1, 1⟩ [4, 8, 12] = some true ∧ teileZulaessig ⟨2027, 1, 1⟩ [3, 8] = some false ∧
    teileZulaessig ⟨2027, 1, 1⟩ [12, 13] = some false ∧ teileZulaessig ⟨2015, 2, 28⟩ [4] = none ∧
    wechselZurKarenz ⟨2027, 1, 1⟩ 14 5 false = some true ∧ wechselZurKarenz ⟨2027, 1, 1⟩ 14 6 false = some false ∧
    wechselZurKarenz ⟨2027, 1, 1⟩ 14 1 false = some false ∧ wechselZurKarenz ⟨2027, 1, 1⟩ 14 2 false = some true ∧
    wechselZurKarenz ⟨2027, 1, 1⟩ 24 2 false = some false ∧ wechselZurKarenz ⟨2015, 2, 28⟩ 14 2 false = none ∧
    wechselZurKarenz ⟨2027, 1, 1⟩ 14 2 true = some false ∧
    bildungsteilzeitRahmen ⟨2027, 1, 1⟩ 2400 1200 4 6 .ja true = some .nein ∧
    bildungsteilzeitRahmen ⟨2027, 1, 1⟩ 2400 1200 4 6 .offen true = some .offen ∧
    bildungsteilzeitRahmen ⟨2027, 1, 1⟩ 2400 1200 4 6 .nein false = some .nein := by
  decide +kernel

theorem stmk_pflegekarenz_grenze :
    pflegekarenz ⟨2027, 1, 1⟩ (.kind 39) true .ja = some .ja ∧
    pflegekarenz ⟨2027, 1, 1⟩ (.kind 40) true .ja = some .nein ∧
    pflegekarenz ⟨2027, 1, 1⟩ (.kind 10) false .ja = some .nein ∧
    pflegekarenz ⟨2027, 1, 1⟩ (.angehoeriger 2) true .ja = some .nein ∧
    pflegekarenz ⟨2027, 1, 1⟩ (.angehoeriger 3) false .offen = some .offen ∧
    pflegekarenz ⟨2027, 1, 1⟩ (.demenzOderMinderjaehrig 1) false .nein = some .ja ∧
    pflegekarenz ⟨2027, 1, 1⟩ (.demenzOderMinderjaehrig 0) true .ja = some .nein ∧
    pflegekarenz ⟨2023, 6, 15⟩ (.angehoeriger 3) true .ja = none ∧
    dauerZulaessig ⟨2027, 1, 1⟩ (.demenzOderMinderjaehrig 1) 3 false false = some true ∧
    dauerZulaessig ⟨2027, 1, 1⟩ (.demenzOderMinderjaehrig 1) 4 false false = some false ∧
    dauerZulaessig ⟨2027, 1, 1⟩ (.demenzOderMinderjaehrig 1) 0 false false = some false ∧
    dauerZulaessig ⟨2027, 1, 1⟩ (.demenzOderMinderjaehrig 1) 1 true false = some false ∧
    dauerZulaessig ⟨2027, 1, 1⟩ (.demenzOderMinderjaehrig 1) 1 true true = some true ∧
    dauerZulaessig ⟨2023, 6, 15⟩ (.demenzOderMinderjaehrig 1) 1 false false = none ∧
    dauerZulaessig ⟨2027, 1, 1⟩ (.kind 5) 12 false false = none := by decide +kernel

/-- Antrag für eine lange Karenz: zwei Monate vor dem 15. Juli 2027. -/
theorem stmk_antrag_und_meldung :
    antragRechtzeitig Fristende.argKalender (.angehoeriger 3) 4 ⟨2027, 7, 15⟩ ⟨2027, 5, 16⟩ = some .nein ∧
    antragRechtzeitig Fristende.argKalender (.angehoeriger 3) 3 ⟨2027, 7, 15⟩ ⟨2027, 7, 14⟩ = some .ja ∧
    antragRechtzeitig Fristende.argKalender (.demenzOderMinderjaehrig 1) 4 ⟨2027, 7, 15⟩ ⟨2027, 7, 14⟩ = some .ja ∧
    antragRechtzeitig Fristende.argKalender (.angehoeriger 3) 4 ⟨2023, 7, 15⟩ ⟨2023, 5, 1⟩ = none ∧
    wegfallMeldung Fristende.argKalender ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = some .ja ∧
    wegfallMeldung Fristende.argKalender ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ = some .nein ∧
    wegfallMeldung Fristende.argKalender ⟨2027, 3, 7⟩ ⟨2027, 3, 22⟩ = some .ja ∧
    wegfallMeldung Fristende.argKalender ⟨2023, 6, 15⟩ ⟨2023, 6, 20⟩ = none := by decide +kernel

theorem stmk_nebenbeschaeftigung_grenze :
    meldepflichtig ⟨2027, 1, 1⟩ ⟨true, 28, false, false⟩ = some false ∧
    meldepflichtig ⟨2027, 1, 1⟩ ⟨true, 29, false, false⟩ = some true ∧
    meldepflichtig ⟨2027, 1, 1⟩ ⟨false, 90, false, false⟩ = some false ∧
    meldepflichtig ⟨2027, 1, 1⟩ ⟨false, 1, false, true⟩ = some true ∧
    meldepflichtig ⟨2023, 6, 15⟩ ⟨true, 29, false, false⟩ = none ∧
    genehmigungsbeduerftig ⟨2027, 1, 1⟩ ⟨true, 1, true, false⟩ = some true ∧
    genehmigungsbeduerftig ⟨2027, 1, 1⟩ ⟨false, 90, true, false⟩ = some false ∧
    genehmigungsbeduerftig ⟨2027, 1, 1⟩ ⟨true, 90, false, false⟩ = some false ∧
    verbotenAbs2 ⟨2027, 1, 1⟩ .nein .nein .nein = some .nein ∧
    verbotenAbs2 ⟨2027, 1, 1⟩ .nein .ja .nein = some .ja ∧
    verbotenAbs2 ⟨2027, 1, 1⟩ .nein .nein .offen = some .offen := by decide +kernel

/-! ## Vorzeitiges Ende (§§ 30e Abs 3, 30f Abs 4, 31 Abs 6 und 8) -/

/-- § 30e Abs 3: Liegt ein Grund vor, aus dem der Dienstgeber auf Antrag die vorzeitige Rückkehr verfügen kann? Stationäre
Aufnahme, nicht nur vorübergehende Übernahme der Pflege durch andere oder Tod. `ja` heißt nur: die Befugnis besteht.
`none` vor dem 1. März 2015.

@key 20001642/p30e/abs3 -/
def rueckkehrGrund (stichtag : Datum) (stationaer uebernahme tod : Bool) : Option Bool :=
  if Datum.lt stichtag seit2015 then none else some (stationaer || uebernahme || tod)

/-- § 30f Abs 4: Wird die vereinbarte Bildungsteilzeit unwirksam (Beschäftigungsverbot, Karenz nach dem St. MSchKG,
Präsenz-, Ausbildungs- oder Zivildienst)? `none` vor dem 1. März 2015.

@key 20001642/p30f/abs4 -/
def bildungsteilzeitUnwirksam (stichtag : Datum) (beschaeftigungsverbot karenz praesenz ausbildung zivildienst : Bool) :
    Option Bool :=
  if Datum.lt stichtag seit2015 then none
  else some (beschaeftigungsverbot || karenz || praesenz || ausbildung || zivildienst)

/-- § 31 Abs 6: Kann der Dienstgeber auf Antrag die Pflegekarenz vorzeitig beenden? Die Z 1 bis 3 gelten zusammen: Grund
weggefallen, Ausschöpfen wäre eine Härte, keine wichtigen dienstlichen Interessen entgegen. `none` vor dem 16. Juni 2023.

@key 20001642/p31/abs6 -/
def beendigungZulaessig (stichtag : Datum) (grundWeg : Bool) (haerte interessen : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2023 then none
  else some (Wertung.und (Wertung.ofBool grundWeg) (Wertung.und haerte (Wertung.nicht interessen)))

/-- § 31 Abs 8: Mit diesem Tag endet die Berücksichtigung als ruhegenussfähige Gemeindedienstzeit: Ende des Kalendermonats, in
dem eine Voraussetzung wegfällt. `none` vor dem 16. Juni 2023.

@key 20001642/p31/abs8 -/
def ruhegenussBis (wegfall : Datum) : Option Datum :=
  if Datum.lt wegfall seit2023 then none
  else some ⟨wegfall.jahr, wegfall.monat, Datum.tageImMonat wegfall.jahr wegfall.monat⟩

theorem stmk_vorzeitiges_ende :
    rueckkehrGrund ⟨2027, 1, 1⟩ false false false = some false ∧ rueckkehrGrund ⟨2027, 1, 1⟩ true false false = some true ∧
    rueckkehrGrund ⟨2027, 1, 1⟩ false true false = some true ∧ rueckkehrGrund ⟨2027, 1, 1⟩ false false true = some true ∧
    rueckkehrGrund ⟨2015, 2, 28⟩ true true true = none ∧
    bildungsteilzeitUnwirksam ⟨2027, 1, 1⟩ false false false false false = some false ∧
    bildungsteilzeitUnwirksam ⟨2027, 1, 1⟩ true false false false false = some true ∧
    bildungsteilzeitUnwirksam ⟨2027, 1, 1⟩ false true false false false = some true ∧
    bildungsteilzeitUnwirksam ⟨2027, 1, 1⟩ false false true false false = some true ∧
    bildungsteilzeitUnwirksam ⟨2027, 1, 1⟩ false false false true false = some true ∧
    bildungsteilzeitUnwirksam ⟨2027, 1, 1⟩ false false false false true = some true ∧
    bildungsteilzeitUnwirksam ⟨2015, 2, 28⟩ true true true true true = none ∧
    beendigungZulaessig ⟨2027, 1, 1⟩ true .ja .nein = some .ja ∧
    beendigungZulaessig ⟨2027, 1, 1⟩ false .ja .nein = some .nein ∧
    beendigungZulaessig ⟨2027, 1, 1⟩ true .nein .nein = some .nein ∧
    beendigungZulaessig ⟨2027, 1, 1⟩ true .ja .ja = some .nein ∧
    beendigungZulaessig ⟨2027, 1, 1⟩ true .offen .nein = some .offen ∧
    beendigungZulaessig ⟨2023, 6, 15⟩ true .ja .nein = none ∧
    ruhegenussBis ⟨2028, 2, 3⟩ = some ⟨2028, 2, 29⟩ ∧ ruhegenussBis ⟨2023, 6, 15⟩ = none := by decide +kernel

end AustrianLawLean.StmkGVBG.Teilzeit
