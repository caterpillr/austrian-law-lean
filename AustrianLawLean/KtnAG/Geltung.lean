import AustrianLawLean.KtnAG.Betrieb

/-!
# Kärntner Aufzugsgesetz (K-AG): Geltungsbereich, Anlagenarten und Behörden (§§ 1 bis 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Kärntner Landesrecht, Kärntner Aufzugsgesetz (K-AG) (Gesetzesnummer 20000019), Fassung vom 28. Dezember 2026, CC BY 4.0: § 1 (`LKT40009756`,
gültig ab 1. Februar 2014), § 2 (`LKT40006517`, ab 1. Juli 2011), § 4 (`LKT40009162`, ab 1. Jänner 2014). § 3
(`LKT40009757`, ab 1. Februar 2014).

Zitate (wörtlich):
* **§ 1 Abs 1:** „Dieses Gesetz gilt für überwachungsbedürftige Hebeanlagen.“
* **§ 1 Abs 2:** „Hebeanlagen mit Lastträgern, die sich zwar nicht an starren Führungen entlang, aber in einer räumlich vollständig festgelegten Bahn bewegen, gelten ebenfalls als überwachungsbedürftige Hebeanlage im Sinne dieses Gesetzes.“
* **§ 3 Abs 2:** „Ausgenommen von Abs. 1 sind die §§ 15 und 16.“
* **§ 4 Abs 1:** „Behörde erster Instanz in Angelegenheiten, die zum eigenen Wirkungsbereich der Gemeinde gehören, ist der Bürgermeister.“

## Annahmen und Lesarten

1. **Art der Anlage.** Ob eine Einrichtung an starren Führungen fährt, um wie viel Grad sie geneigt ist und ob der Lastträger
   betretbar ist, sind Tatsachen. Die Geschwindigkeit ist in Zentimetern je Sekunde anzugeben (0,15 m/s sind 15 cm/s).
2. **§ 2 lit b.** ‚bis zu 0,15 m/s‘ schließt 0,15 m/s ein (höchstens).
3. **§ 1 Abs 5 lit d und j.** Anlagen in Seilbahn- und Stationsgebäuden oder als Zubringer sind ausdrücklich nicht ausgenommen; sie
   gehen deshalb nicht unter die Ausnahme ‚seilgeführte Einrichtung‘ oder ‚Zahnradbahn‘.
4. **§ 1 Abs 2.** Eine räumlich vollständig festgelegte Bahn ersetzt im Modell die Voraussetzungen des Abs 1 (dauerhafte Verbindung
   und festgelegte Ebenen), weil Abs 2 solche Anlagen ‚ebenfalls‘ erfasst (Lesart; anders, wer Abs 2 nur für die starren Führungen
   liest).
5. **§ 1 Abs 4.** Für Treppenschrägaufzüge in nicht allgemein zugänglichen Bereichen gelten nur die aufgezählten Bestimmungen
   sinngemäß. ‚Im Übrigen unterliegen sie nicht den Bestimmungen dieses Gesetzes‘ liest das Modell auch für die §§ 1 bis 4 nicht als
   Ausschluss der Begriffe und Zuständigkeiten (Lesart; `bestimmungGilt` beantwortet nur die Paragraphen 5 bis 16).

## Geltungsbeginn

§ 1 lautet seit 1. Februar 2014 (LGBl. Nr. 3/2014, Wegfall der lit b in Abs 5); vor diesem Tag sagen die Funktionen zum
Geltungsbereich `none`. § 3 lautet seit 1. Februar 2014 (davor nahm Abs 2 lit b auch Akte der Vollziehung betreffend bundeseigene Gebäude aus), § 4 seit
1. Jänner 2014; `behoerde` rechnet deshalb ebenfalls ab 1. Februar 2014. Art VI Abs 2
LGBl. Nr. 48/2021 (anhängige Verfahren nach bisherigem Recht) betrifft Verfahren.

## Rechtsprechung

Abfragen im RIS am 28. Dezember 2026. Im Normfeld bei VwGH und LVwG unter ‚K-AG‘, ‚K-AG 2000‘, ‚AufzugsG Krnt‘ und ‚Aufzugsgesetz Krnt‘:
0 Treffer; welche Schreibweise das RIS führt, ist damit nicht belegt. Mit Suchworten: LVwG ‚K-AG‘ 27 Treffer, keiner nennt im Normenfeld
dieses Gesetz; VwGH ‚K-AG‘ 76 und VfGH ‚K-AG‘ 2 sowie ‚Aufzugsprüfer‘ 1 Treffer (nur Trefferlisten, nicht Text für Text gelesen). Eine
Entscheidung zu den hier modellierten Paragraphen ist darunter nicht bekannt.

## Spannungen

Keine bekannt.

## Befunde

* Ein Hubtisch, der nur Güter befördert, fällt nicht unter das Gesetz (`hubtisch_nur_gueter_nie`).
* Für den privaten Treppenschrägaufzug gilt zwar die Abnahmeprüfung (§ 7), nicht aber die Vorprüfung (§ 6) und die regelmäßige
  Überprüfung (§ 8) (`privater_treppenlift_ohne_regelpruefung`).

## Nicht modelliert

* § 1 Abs 2 (räumlich festgelegte Bahn) geht als Tatsache `festeBahn` ein; § 1 Abs 3 (Gliederung) und Abs 6 (Auslegung im
  Zweifel für die Zuständigkeit des Bundes).
* § 2 lit i und j (Lastträger, Betreiber): Begriffe ohne eigene Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 4 K-AG (überwachungsbedürftige Hebeanlagen, Ausnahmen, private Treppenschrägaufzüge, Behörden) | `hubtisch_nur_gueter_nie`, `privater_treppenlift_ohne_regelpruefung`

namespace AustrianLawLean.KtnAG.Geltung

open AustrianLawLean.Grundlagen

/-- Inkrafttreten der heutigen Fassung der §§ 1 und 3 (LGBl. Nr. 3/2014). -/
def fassungAb : Datum := ⟨2014, 2, 1⟩

/-! ## Anlagenarten (§ 2 Abs 1 lit a bis h) -/

/-- § 2 lit a bis h: die Hebezeuge und Fahrsteige, die das Gesetz unterscheidet. -/
inductive Art where
  | aufzug
  | hebeeinrichtungFuerPersonen
  | treppenschraegaufzug
  | gueteraufzug
  | kleingueteraufzug
  | fahrtreppe
  | hubtisch
  | fahrsteig
  deriving DecidableEq, Repr

/-- § 2 lit a und b: ein Hebezeug mit den Merkmalen des Aufzugs ist bis zu 0,15 m/s eine Hebeeinrichtung für Personen. -/
def aufzugOderHebeeinrichtung (cmProSekunde : Nat) : Art :=
  if cmProSekunde ≤ 15 then .hebeeinrichtungFuerPersonen else .aufzug

/-- § 2 lit a Z 3, lit d und e, für ein Hebezeug nur zur Güterbeförderung. Ist der Lastträger betretbar und liegen die
    Steuereinrichtungen innen oder in Reichweite, ist es ein Aufzug (lit a Z 3; bei bis zu 0,15 m/s `aufzugOderHebeeinrichtung`);
    betretbar mit Steuerung außen ein Güteraufzug; nicht betretbar ein Kleingüteraufzug. `none`: nicht betretbar und doch Steuerung
    innen, was lit a bis e nicht vorsehen. -/
def gueterArt (betretbar steuerungInnen : Bool) : Option Art :=
  match betretbar, steuerungInnen with
  | true, true => some .aufzug
  | true, false => some .gueteraufzug
  | false, false => some .kleingueteraufzug
  | false, true => none

/-! ## Ausnahmen (§ 1 Abs 5) und Geltung (§ 1 Abs 1 und 2) -/

/-- § 1 Abs 5 lit a bis j (lit b ist entfallen). -/
inductive Ausnahme where
  /-- lit a: Eisenbahn-, Luftfahrt-, öffentliche Schifffahrts-, Bergwerks-, militärische Anlagen und gewerbliche Betriebsanlagen. -/
  | verkehrsMilitaerGewerbeanlage
  /-- lit c. -/
  | baustellenaufzug
  /-- lit d: seilgeführte Einrichtungen einschließlich Seilbahnen. -/
  | seilgefuehrt
  /-- lit e: Arbeiten werden von der Anlage aus durchgeführt. -/
  | arbeitsbuehne
  /-- lit f. -/
  | schachtfoerderanlage
  /-- lit g: Beförderung von Darstellern während künstlerischer Vorführungen. -/
  | buehnenanlage
  /-- lit h. -/
  | inBefoerderungsmittel
  /-- lit i: nur Zugang zu Arbeitsplätzen an einer Maschine. -/
  | maschinenzugang
  /-- lit j. -/
  | zahnradbahn
  deriving DecidableEq, Repr

/-- Die Tatsachen zur einzelnen Anlage. -/
structure Anlage where
  art : Art
  /-- § 1 Abs 1: mit einem Gebäude oder einer baulichen Anlage dauerhaft verbunden. -/
  dauerhaftVerbunden : Bool
  /-- § 1 Abs 1: bedient festgelegte Ebenen. -/
  festgelegteEbenen : Bool
  /-- § 1 Abs 2: keine starren Führungen, aber eine räumlich vollständig festgelegte Bahn. -/
  festeBahn : Bool
  /-- § 2 lit g: befördert Personen (nur beim Hubtisch erheblich). -/
  befoerdertPersonen : Bool
  /-- § 1 Abs 5: zutreffende Ausnahme. -/
  ausnahme : Option Ausnahme
  /-- § 1 Abs 5 lit d und j, je zweiter Halbsatz: in einem Seilbahn- oder Stationsgebäude oder als Zubringer. -/
  imStationsgebaeudeOderZubringer : Bool

/-- § 1 Abs 5: greift die Ausnahme? Bei lit d und j nicht für Anlagen in Stationsgebäuden oder als Zubringer. -/
def ausgenommen (a : Anlage) : Bool :=
  match a.ausnahme with
  | none => false
  | some .seilgefuehrt => !a.imStationsgebaeudeOderZubringer
  | some .zahnradbahn => !a.imStationsgebaeudeOderZubringer
  | some _ => true

/-- § 1 Abs 1, 2 und 5, § 2 lit g: ist die Anlage eine überwachungsbedürftige Hebeanlage? `none` vor der gelesenen Fassung. -/
def ueberwachungsbeduerftig (stichtag : Datum) (a : Anlage) : Option Bool :=
  if stichtag.lt fassungAb then none
  else some (!ausgenommen a
    && !(a.art == .hubtisch && !a.befoerdertPersonen)
    && ((a.dauerhaftVerbunden && a.festgelegteEbenen) || a.festeBahn))

/-! ## Private Treppenschrägaufzüge (§ 1 Abs 4) -/

/-- Die Bestimmungen der Abschnitte 2 bis 5, deren Anwendung § 1 Abs 4 einschränkt. `p11abs1` und `p11abs2` sind die Absätze des
    § 11, `p11a` und `p11b` die §§ 11a und 11b. -/
inductive Bestimmung where
  | p5abs1 | p5abs2 | p5abs3 | p6 | p7 | p8 | p9abs1 | p9abs2 | p9abs3 | p10 | p11abs1 | p11abs2 | p11a | p11b | p12 | p13 | p14
  | p15b | p16
  deriving DecidableEq, Repr

/-- § 1 Abs 4: die Bestimmungen, die auch für den privaten Treppenschrägaufzug gelten. -/
def giltPrivatemTreppenlift : Bestimmung → Bool
  | .p5abs1 | .p7 | .p9abs1 | .p9abs3 | .p10 | .p11abs1 | .p14 | .p16 => true
  | _ => false

/-- § 1 Abs 4: gilt die Bestimmung für die Anlage? `privat`: Treppenschrägaufzug in einem nicht allgemein zugänglichen
    Bereich. -/
def bestimmungGilt (stichtag : Datum) (privat : Bool) (b : Bestimmung) : Option Bool :=
  if stichtag.lt fassungAb then none else some (!privat || giltPrivatemTreppenlift b)

/-! ## Behörden (§§ 3 und 4, § 16) -/

/-- Die zuständigen Behörden. -/
inductive Behoerde where
  /-- § 4 Abs 1: eigener Wirkungsbereich der Gemeinde. -/
  | buergermeister
  /-- § 4 Abs 2. -/
  | landesregierung
  /-- § 16 Abs 1 und 2: Verwaltungsstrafen. -/
  | bezirksverwaltungsbehoerde
  deriving DecidableEq, Repr

/-- § 3 Abs 2, § 4 und § 16: welche Behörde nach welchem Paragraphen (1 bis 19) zuständig ist. -/
def behoerde (stichtag : Datum) (paragraph : Nat) : Option Behoerde :=
  if stichtag.lt fassungAb || paragraph == 0 || 19 < paragraph then none
  else some (if paragraph = 15 then .landesregierung
    else if paragraph = 16 then .bezirksverwaltungsbehoerde
    else .buergermeister)

/-! ## Sätze -/

/-- § 2 lit g: Ein Hubtisch, der nur Güter befördert, ist nie überwachungsbedürftig. -/
theorem hubtisch_nur_gueter_nie (stichtag : Datum) (a : Anlage) (h : a.art = .hubtisch) (g : a.befoerdertPersonen = false)
    (ht : stichtag.lt fassungAb = false) : ueberwachungsbeduerftig stichtag a = some false := by
  simp [ueberwachungsbeduerftig, ht, h, g]

/-- § 1 Abs 4: Beim privaten Treppenschrägaufzug gilt die Abnahmeprüfung, aber weder die Vorprüfung noch die regelmäßige
    Überprüfung, noch Betriebskontrolle und Wärter. -/
theorem privater_treppenlift_ohne_regelpruefung (stichtag : Datum) (ht : stichtag.lt fassungAb = false) :
    bestimmungGilt stichtag true .p7 = some true ∧ bestimmungGilt stichtag true .p6 = some false ∧
      bestimmungGilt stichtag true .p8 = some false ∧ bestimmungGilt stichtag true .p11a = some false ∧
      bestimmungGilt stichtag true .p12 = some false := by
  simp [bestimmungGilt, ht, giltPrivatemTreppenlift]

/-- § 1 Abs 4: Für andere Anlagen schränkt Abs 4 nichts ein (ob das Gesetz für sie gilt, sagt `ueberwachungsbeduerftig`). -/
theorem sonst_alles (stichtag : Datum) (b : Bestimmung) (ht : stichtag.lt fassungAb = false) :
    bestimmungGilt stichtag false b = some true := by
  simp [bestimmungGilt, ht]

/-- § 1 Abs 5 lit d: Eine seilgeführte Einrichtung im Stationsgebäude wird wie eine Anlage ohne Ausnahme behandelt. -/
theorem stationsgebaeude_nicht_ausgenommen (stichtag : Datum) (a : Anlage) (h : a.imStationsgebaeudeOderZubringer = true)
    (s : a.ausnahme = some .seilgefuehrt) :
    ueberwachungsbeduerftig stichtag a = ueberwachungsbeduerftig stichtag { a with ausnahme := none } := by
  simp [ueberwachungsbeduerftig, ausgenommen, h, s]

/-! ## Beispiele -/

/-- Ein Personenaufzug im Wohnhaus. -/
def musterAufzug : Anlage :=
  { art := .aufzug, dauerhaftVerbunden := true, festgelegteEbenen := true, festeBahn := false, befoerdertPersonen := true,
    ausnahme := none, imStationsgebaeudeOderZubringer := false }

example : ueberwachungsbeduerftig ⟨2027, 1, 1⟩ musterAufzug = some true := by decide
example : ueberwachungsbeduerftig ⟨2027, 1, 1⟩ { musterAufzug with dauerhaftVerbunden := false } = some false := by decide
example : ueberwachungsbeduerftig ⟨2027, 1, 1⟩ { musterAufzug with festgelegteEbenen := false } = some false := by decide
example : ueberwachungsbeduerftig ⟨2027, 1, 1⟩ { musterAufzug with dauerhaftVerbunden := false, festeBahn := true } = some true := by decide
example : ueberwachungsbeduerftig ⟨2027, 1, 1⟩ { musterAufzug with ausnahme := some .baustellenaufzug } = some false := by decide
example : ueberwachungsbeduerftig ⟨2027, 1, 1⟩ { musterAufzug with ausnahme := some .zahnradbahn } = some false := by decide
example : ueberwachungsbeduerftig ⟨2027, 1, 1⟩ { musterAufzug with ausnahme := some .zahnradbahn, imStationsgebaeudeOderZubringer := true } = some true := by decide
example : ueberwachungsbeduerftig ⟨2027, 1, 1⟩ { musterAufzug with ausnahme := some .seilgefuehrt } = some false := by decide
example : ueberwachungsbeduerftig ⟨2027, 1, 1⟩ { musterAufzug with ausnahme := some .verkehrsMilitaerGewerbeanlage, imStationsgebaeudeOderZubringer := true } = some false := by decide
example : ueberwachungsbeduerftig ⟨2027, 1, 1⟩ { musterAufzug with art := .hubtisch } = some true := by decide
example : ueberwachungsbeduerftig ⟨2027, 1, 1⟩ { musterAufzug with art := .hubtisch, befoerdertPersonen := false } = some false :=
  hubtisch_nur_gueter_nie _ _ rfl rfl (by decide)
example : ueberwachungsbeduerftig ⟨2027, 1, 1⟩
    { musterAufzug with ausnahme := some .seilgefuehrt, imStationsgebaeudeOderZubringer := true } = some true :=
  (stationsgebaeude_nicht_ausgenommen _ _ rfl rfl).trans (by decide)
example : ueberwachungsbeduerftig ⟨2014, 1, 31⟩ musterAufzug = none := by decide
example : ueberwachungsbeduerftig ⟨2014, 2, 1⟩ musterAufzug = some true := by decide
example : aufzugOderHebeeinrichtung 15 = .hebeeinrichtungFuerPersonen := by decide
example : aufzugOderHebeeinrichtung 16 = .aufzug := by decide
example : gueterArt true false = some .gueteraufzug := by decide
example : gueterArt true true = some .aufzug := by decide
example : gueterArt false false = some .kleingueteraufzug := by decide
example : gueterArt false true = none := by decide
example : bestimmungGilt ⟨2027, 1, 1⟩ false .p6 = some true := sonst_alles _ .p6 (by decide)
example : bestimmungGilt ⟨2027, 1, 1⟩ true .p7 = some true := (privater_treppenlift_ohne_regelpruefung _ (by decide)).1
example : bestimmungGilt ⟨2027, 1, 1⟩ true .p5abs2 = some false := by decide
example : bestimmungGilt ⟨2014, 1, 31⟩ true .p7 = none := by decide
example : behoerde ⟨2027, 1, 1⟩ 7 = some .buergermeister := by decide
example : behoerde ⟨2027, 1, 1⟩ 15 = some .landesregierung := by decide
example : behoerde ⟨2027, 1, 1⟩ 16 = some .bezirksverwaltungsbehoerde := by decide
example : behoerde ⟨2014, 1, 31⟩ 7 = none := by decide
example : behoerde ⟨2027, 1, 1⟩ 99 = none := by decide

end AustrianLawLean.KtnAG.Geltung
