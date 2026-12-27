import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.SbgGVBG.Freistellung
import AustrianLawLean.StmkGVBG.Teilzeit

/-!
# Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gem-VBG): Nebenbeschäftigung, Wiedereingliederungs- und Pflegeteilzeit, Pflegekarenz

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
27. Dezember 2026.

**§ 24 Gem-VBG (LSB40017935, in Kraft seit 1. Jänner 2016).** Abs 2: keine Nebenbeschäftigung, die behindert, „die Vermutung
ihrer Befangenheit hervorruft oder sonstige wesentliche dienstliche Interessen gefährdet.“ Abs 3: „jede erwerbsmäßige
Nebenbeschäftigung unverzüglich zu melden“; eine Organfunktion in einer auf Gewinn gerichteten juristischen Person „jedenfalls“.
Abs 4: während der Teilzeit nach MSchG oder VKG oder eines Karenzurlaubs nach § 53 nur mit Zustimmung der Gemeinde.

**§ 27a Gem-VBG (LSB40025866, in Kraft seit 1. April 2022).** Abs 1: Wiedereingliederungsteilzeit „von einem Monat bis zu höchstens
sechs Monaten“ nach mindestens sechs Wochen ununterbrochenem Krankenstand, drei Monaten Dienstverhältnis davor,
Dienstfähigkeit und arbeitsmedizinischer Empfehlung, Wiedereingliederungsplan, ohne entgegenstehende wichtige dienstliche
Interessen. Abs 2: nicht während Beschäftigungsverbot, Karenz, Präsenz-, Ausbildungs- oder Zivildienst, Altersteilzeit. Abs 3:
Herabsetzung „um mindestens ein Viertel und höchstens die Hälfte“, nicht unter zwölf Stunden, Entgelt über der
Geringfügigkeit; neuerlich „frühestens nach Ablauf von 18 Monaten“. Abs 5: Beginn frühestens am Tag nach Zustellung der
Bewilligung, „spätestens einen Monat nach dem Ende des Anlassfalles“; eine Verlängerung von einem bis drei Monaten;
vorzeitige Rückkehr „frühestens drei Wochen“ nach der Bekanntgabe.

**§ 37a Gem-VBG (LSB40027302, in Kraft seit 8. Juli 2023).** Abs 1: Pflegeteilzeit bei den Voraussetzungen des § 53 Abs 1 Z 2
oder 3, „für mindestens einen Monat und höchstens drei Monate bis auf ein Viertel“, ohne entgegenstehende wichtige dienstliche
Interessen; Abs 2: je Angehörigem einmal, bei höherer Pflegestufe einmal mehr.

**§ 53 Gem-VBG (LSB40017948, in Kraft seit 1. Jänner 2016).** Abs 1: Karenzurlaub „ist“ zu gewähren. Z 1: Kind mit Behinderung
mit erhöhter Familienbeihilfe im Haushalt, gänzliche Beanspruchung, „längstens jedoch bis zur Vollendung des 30. Lebensjahres“;
Z 2: Pflegegeld „ab der Stufe 3“; Z 3: demenziell erkrankte oder minderjährige Person ab Stufe 1. Abs 2: nach Z 3 „mindestens
einen Monat und höchstens drei Monate“. Abs 4: Ansuchen „spätestens zwei Monate vor dem angestrebten Wirksamkeitsbeginn“.

**Geltungsbereich (§ 1, § 2):** Gemeinden und Gemeindeverbände im Land Salzburg ohne die Landeshauptstadt Salzburg, mit den Ausnahmen des § 1 Abs 4 und allfälliger Verordnungen nach § 2. Ob jemand darunter fällt, prüft das Modell nicht.

## Geltungsbeginn

Jede Funktion mit Stichtag gibt vor der genannten Fassung `none`: §§ 24 und 53 ab 1. Jänner 2016 (§ 130 Abs 9), § 27a ab
1. April 2022 (§ 130 Abs 17), § 37a in der Fassung ab 8. Juli 2023 (Abs 1a, § 130 Abs 23;
die Stelle besteht seit 2016, § 130 Abs 9). Frühere Fassungen sind nicht modelliert.

## Lesarten

* **Pflegekarenz nach Z 3 (§ 53 Abs 1):** „Person gemäß Z 2“ kann die häusliche Umgebung und die gänzliche Beanspruchung
  mitmeinen; ohne festgestellte Beanspruchung ist die Antwort `offen`.

* **Ein Monat (§ 27a Abs 5):** Ende einen Monat nach dem Anlassfall. Fällt es auf einen freien Tag, ist der nach § 903 ABGB
  verschobene Tag `offen`, weil die Stelle keine Verschiebung anordnet.
* **18 Monate (§ 27a Abs 3):** Am Tag, an dem 18 Monate nach dem Ende erreicht sind, ist `offen`.
* **Antragsfrist (§ 53 Abs 2 und 4):** Abs 4 nennt die zwei Monate für jedes Ansuchen, Abs 2 für Karenzurlaube nach Z 1 und 2
  über drei Monate; das Modell prüft die Frist nach Abs 4 für jedes Ansuchen. Eine Rechtsfolge der Verspätung nennt der Text
  nicht; die Funktion sagt nur, ob die Frist gewahrt ist.

## Befunde

* **Meldung ohne Schwelle (`sbg_meldung_ohne_schwelle`):** In Salzburg ist jede erwerbsmäßige Nebenbeschäftigung zu melden, in
  der Steiermark erst ab mehr als vier Wochen.
* **Behindertes Kind bis 30 (`sbg_kind_bis_dreissig`):** Die Altersgrenze für das behinderte Kind liegt in Salzburg bei 30, in der
  Steiermark bei 40 Jahren.

## Rechtsprechung

Abfragen (RIS, 27. 12. 2026, Rechtssätze der Justiz): ‚Sbg Gem-VBG §24‘, ‚§27a‘, ‚§37a‘, ‚§53‘: keine Treffer.

## Nicht modelliert

@nicht-modelliert 20000153/p24/abs1: Begriff der Nebenbeschäftigung; ob eine Tätigkeit darunter fällt, ist Eingabe.
@nicht-modelliert 20000153/p27a/abs4: Entlohnung nach § 89 (Verweis) und Verbot der Anordnung von Mehrarbeit.
@nicht-modelliert 20000153/p37a/abs1a: Schriftliche Begründung der Ablehnung und Rückkehr am Ende der vereinbarten Zeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 27a, 37a, 53 Gem-VBG (Salzburg) | `sbg_meldung_ohne_schwelle`, `sbg_kind_bis_dreissig`

namespace AustrianLawLean.SbgGVBG.Teilzeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Nebenbeschäftigung (§ 24) -/

/-- § 24 Abs 3: Meldepflicht: jede erwerbsmäßige Nebenbeschäftigung, jedenfalls eine Organfunktion. `none` vor 2016.

@key 20000153/p24/abs3 -/
def meldepflichtig (stichtag : Datum) (erwerbsmaessig organ : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2016, 1, 1⟩ then none else some (erwerbsmaessig || organ)

/-- § 24 Abs 4: Braucht die erwerbsmäßige Nebenbeschäftigung die Zustimmung der Gemeinde (Teilzeit nach MSchG oder VKG,
Karenzurlaub nach § 53)? `none` vor 2016.

@key 20000153/p24/abs4 -/
def zustimmungNoetig (stichtag : Datum) (erwerbsmaessig elternTeilzeitOderPflegekarenz : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2016, 1, 1⟩ then none else some (erwerbsmaessig && elternTeilzeitOderPflegekarenz)

/-- § 24 Abs 4 Satz 2: Darf die Zustimmung erteilt werden? Nein, wenn die Nebenbeschäftigung dem Grund der Maßnahme
widerspricht. `none` vor 2016.

@key 20000153/p24/abs4 -/
def zustimmungErteilbar (stichtag : Datum) (widerspricht : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2016, 1, 1⟩ then none else some (Wertung.nicht widerspricht)

/-- § 24 Abs 2: Verbotene Nebenbeschäftigung.

@key 20000153/p24/abs2 -/
def verbotenAbs2 (stichtag : Datum) (behindert befangenheit gefaehrdet : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2016, 1, 1⟩ then none
  else some (Wertung.oder behindert (Wertung.oder befangenheit gefaehrdet))

/-! ## Wiedereingliederungsteilzeit (§ 27a) -/

/-- Antrag auf Wiedereingliederungsteilzeit. Zeiten in Minuten. -/
structure Wiedereingliederung where
  /-- Ununterbrochener Krankenstand in Tagen. -/
  krankTage : Nat
  /-- Dienstverhältnis vor Beginn des Krankenstands in Monaten. -/
  dienstMonate : Nat
  /-- Dienstfähig beim Antritt, arbeitsmedizinisch empfohlen, Plan liegt vor. -/
  medizinischUndPlan : Bool
  /-- Beschäftigungsverbot, Karenz, Präsenz-, Ausbildungs- oder Zivildienst oder Altersteilzeit. -/
  sperre : Bool
  /-- Wichtige dienstliche Interessen stehen entgegen. -/
  interessen : Wertung
  /-- Bisherige Wochendienstzeit. -/
  bisherMinuten : Nat
  /-- Neue Wochendienstzeit. -/
  neuMinuten : Nat
  /-- Entgelt über der Geringfügigkeitsgrenze. -/
  ueberGeringfuegigkeit : Bool
  /-- Dauer in Monaten. -/
  dauerMonate : Nat
  /-- Die Sperre von 18 Monaten nach einer früheren Wiedereingliederungsteilzeit steht nicht entgegen (`neuerlich`; ohne
  frühere `ja`). -/
  neuerlichZulaessig : Wertung

/-- § 27a Abs 1 bis 3: Kann die Wiedereingliederungsteilzeit vereinbart werden? Sechs Wochen sind 42 Tage. `none` vor dem
1. April 2022.

@key 20000153/p27a/abs1
@key 20000153/p27a/abs2
@key 20000153/p27a/abs3 -/
def vereinbar (stichtag : Datum) (w : Wiedereingliederung) : Option Wertung :=
  if Datum.lt stichtag ⟨2022, 4, 1⟩ then none
  else if w.krankTage < 42 || w.dienstMonate < 3 || !w.medizinischUndPlan || w.sperre
      || w.dauerMonate < 1 || 6 < w.dauerMonate || !w.ueberGeringfuegigkeit
      || 4 * (w.bisherMinuten - w.neuMinuten) < w.bisherMinuten || w.bisherMinuten < 2 * (w.bisherMinuten - w.neuMinuten)
      || w.neuMinuten < 720 then some .nein
  else some (Wertung.und w.neuerlichZulaessig (Wertung.nicht w.interessen))

/-- § 27a Abs 5: Ist der Antritt am `antritt` rechtzeitig: frühestens am Tag nach der Zustellung `zustellung` der Bewilligung,
spätestens einen Monat nach dem Ende `anlassEnde` des Anlassfalls. Rückt das Ende nach § 903 ABGB, ist der verschobene Tag
`offen` (die Stelle ordnet keine Verschiebung an).

@key 20000153/p27a/abs5 -/
def antrittZulaessig (k : Fristende.Fristkalender) (zustellung anlassEnde antritt : Datum) : Option Wertung :=
  if Datum.lt antritt ⟨2022, 4, 1⟩ then none
  else some (if Datum.le antritt zustellung then .nein
    else if Datum.lt (Datum.plusMonate anlassEnde 1) antritt then
      (match MaterielleFrist.inFrist k (Datum.plusMonate anlassEnde 1) antritt with
        | .nein => .nein
        | _ => .offen)
    else .ja)

/-- § 27a Abs 5: Verlängerung einmalig von einem bis drei Monaten, solange sie arbeitsmedizinisch zweckmäßig ist.

@key 20000153/p27a/abs5 -/
def verlaengerungZulaessig (stichtag : Datum) (schonVerlaengert : Bool) (monate : Nat) (zweckmaessig : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag ⟨2022, 4, 1⟩ then none
  else some (Wertung.und (Wertung.ofBool (!schonVerlaengert && decide (1 ≤ monate) && decide (monate ≤ 3))) zweckmaessig)

/-- § 27a Abs 5: Kann am `tag` vorzeitig zurückgekehrt werden? Nur wenn die Zweckmäßigkeit weggefallen ist (`entfallen`), und
frühestens drei Wochen nach der schriftlichen Bekanntgabe.

@key 20000153/p27a/abs5 -/
def rueckkehrZulaessig (bekanntgabe tag : Datum) (entfallen : Wertung) : Option Wertung :=
  if Datum.lt bekanntgabe ⟨2022, 4, 1⟩ then none
  else some (if Datum.lt tag (Datum.plusTage bekanntgabe 21) then .nein else entfallen)

/-- § 27a Abs 5 letzter Satz: Entfällt der Anspruch auf Wiedereingliederungsgeld, endet die Teilzeit mit dem der Entziehung
`entziehung` folgenden Tag. `none` vor dem 1. April 2022.

@key 20000153/p27a/abs5 -/
def endeBeiEntzug (entziehung : Datum) : Option Datum :=
  if Datum.lt entziehung ⟨2022, 4, 1⟩ then none else some (Datum.plusTage entziehung 1)

theorem sbg_ende_bei_entzug :
    endeBeiEntzug ⟨2027, 3, 31⟩ = some ⟨2027, 4, 1⟩ ∧ endeBeiEntzug ⟨2022, 3, 31⟩ = none := by decide +kernel

/-- § 27a Abs 3 letzter Satz: Kann nach dem Ende `ende` am `neu` eine weitere vereinbart werden (nach 18 Monaten)?

@key 20000153/p27a/abs3 -/
def neuerlich (ende neu : Datum) : Option Wertung :=
  if Datum.lt neu ⟨2022, 4, 1⟩ then none
  else if Datum.lt neu (Datum.plusMonate ende 18) then some .nein
  else if neu = Datum.plusMonate ende 18 then some .offen
  else some .ja

/-! ## Pflegeteilzeit und Pflegekarenz (§§ 37a, 53) -/

/-- § 37a Abs 1 und 2: Kommt die Pflegeteilzeit in Frage? `voraussetzungen` sind die des § 53 Abs 1 Z 2 oder 3; `erhoehung` heißt höhere
Pflegestufe, und die einmalige neuerliche Gewährung ist noch offen. Anders als in der Steiermark verlangt der Text keine Mindestdauer des
Dienstverhältnisses. `none` vor dem 8. Juli 2023.

@key 20000153/p37a/abs1
@key 20000153/p37a/abs2 -/
def pflegeteilzeit (stichtag : Datum) (voraussetzungen : Wertung) (dauerMonate neuMinuten bisherMinuten vollMinuten : Nat)
    (schonGewaehrt erhoehung : Bool) (interessen : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2023, 7, 8⟩ then none
  else if dauerMonate < 1 || 3 < dauerMonate || 4 * neuMinuten < vollMinuten
      || bisherMinuten ≤ neuMinuten || vollMinuten < bisherMinuten || (schonGewaehrt && !erhoehung) then some .nein
  else some (Wertung.und voraussetzungen (Wertung.nicht interessen))

/-- § 53 Abs 3: Gänzliche Beanspruchung wie in § 31 Abs 3 des steirischen Gesetzes (dieselben drei Lebensabschnitte; die
Altersgrenze von 30 Jahren prüft `pflegekarenz`).

@key 20000153/p53/abs3 -/
def gaenzlichBeansprucht (a : StmkGVBG.Teilzeit.Lebensabschnitt) (befreit bettlaegerig pflege : Wertung) : Wertung :=
  StmkGVBG.Teilzeit.gaenzlichBeansprucht a befreit bettlaegerig pflege

theorem sbg_gaenzliche_beanspruchung :
    gaenzlichBeansprucht .schulpflicht .ja .nein .nein = .ja ∧ gaenzlichBeansprucht .vorSchulpflicht .ja .nein .nein = .nein := by
  decide +kernel

/-- § 53 Abs 1: Anspruch auf Pflegekarenz; `gaenzlich` für Z 1 aus `gaenzlichBeansprucht`. Bei Z 2 ist die häusliche
Umgebung als gegeben angenommen. `none` vor 2016.

@key 20000153/p53/abs1 -/
def pflegekarenz (stichtag : Datum) (f : StmkGVBG.Teilzeit.Pflegefall) (haushalt : Bool) (gaenzlich : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag ⟨2016, 1, 1⟩ then none
  else some (match f with
    | .kind alter => if !haushalt || 30 ≤ alter then .nein else gaenzlich
    | .angehoeriger stufe => if stufe < 3 then .nein else gaenzlich
    | .demenzOderMinderjaehrig stufe => if stufe < 1 then .nein else
        (match gaenzlich with
          | .ja => .ja
          | _ => .offen))

/-- § 53 Abs 2: Dauer nach Z 3 ein bis drei Monate, je Angehörigem einmal, bei höherer Stufe einmal mehr; für Z 1 und 2 nennt
der Satz nichts (`none`).

@key 20000153/p53/abs2 -/
def dauerZulaessig (stichtag : Datum) (f : StmkGVBG.Teilzeit.Pflegefall) (monate : Nat) (schonGewaehrt erhoehung : Bool) :
    Option Bool :=
  if Datum.lt stichtag ⟨2016, 1, 1⟩ then none
  else match f with
  | .demenzOderMinderjaehrig _ =>
      some (decide (1 ≤ monate) && decide (monate ≤ 3) && (!schonGewaehrt || erhoehung))
  | _ => none

/-- § 53 Abs 4: Ist das Ansuchen am `antrag` für den Beginn `beginn` rechtzeitig (zwei Monate vorher)?

@key 20000153/p53/abs4 -/
def antragRechtzeitig (k : Fristende.Fristkalender) (beginn antrag : Datum) : Option Wertung :=
  if Datum.lt antrag ⟨2016, 1, 1⟩ then none else some (StmkGVBG.Freistellung.bekanntgabeRechtzeitig k beginn antrag)

/-! ## Sätze -/

/-- Salzburg verlangt die Meldung jeder erwerbsmäßigen Nebenbeschäftigung, die Steiermark erst ab mehr als vier Wochen. -/
theorem sbg_meldung_ohne_schwelle :
    meldepflichtig ⟨2027, 1, 1⟩ true false = some true ∧
    StmkGVBG.Teilzeit.meldepflichtig ⟨2027, 1, 1⟩ ⟨true, 28, false, false⟩ = some false ∧
    meldepflichtig ⟨2027, 1, 1⟩ false false = some false ∧
    meldepflichtig ⟨2027, 1, 1⟩ false true = some true ∧
    meldepflichtig ⟨2015, 12, 31⟩ true true = none ∧
    zustimmungErteilbar ⟨2027, 1, 1⟩ .ja = some .nein ∧ zustimmungErteilbar ⟨2027, 1, 1⟩ .nein = some .ja ∧
    zustimmungErteilbar ⟨2015, 12, 31⟩ .nein = none ∧
    zustimmungNoetig ⟨2027, 1, 1⟩ true true = some true ∧
    zustimmungNoetig ⟨2027, 1, 1⟩ true false = some false ∧
    zustimmungNoetig ⟨2027, 1, 1⟩ false true = some false ∧
    verbotenAbs2 ⟨2027, 1, 1⟩ .nein .nein .nein = some .nein ∧
    verbotenAbs2 ⟨2027, 1, 1⟩ .nein .offen .nein = some .offen ∧
    verbotenAbs2 ⟨2027, 1, 1⟩ .ja .nein .nein = some .ja := by decide +kernel

/-- Ein behindertes Kind mit 35 Jahren trägt die Pflegekarenz in der Steiermark, nicht in Salzburg. -/
theorem sbg_kind_bis_dreissig :
    pflegekarenz ⟨2027, 1, 1⟩ (.kind 29) true .ja = some .ja ∧
    pflegekarenz ⟨2027, 1, 1⟩ (.kind 30) true .ja = some .nein ∧
    StmkGVBG.Teilzeit.pflegekarenz ⟨2027, 1, 1⟩ (.kind 35) true .ja = some .ja ∧
    pflegekarenz ⟨2027, 1, 1⟩ (.kind 10) false .ja = some .nein ∧
    pflegekarenz ⟨2027, 1, 1⟩ (.angehoeriger 2) true .ja = some .nein ∧
    pflegekarenz ⟨2027, 1, 1⟩ (.angehoeriger 3) true .offen = some .offen ∧
    pflegekarenz ⟨2027, 1, 1⟩ (.demenzOderMinderjaehrig 1) false .nein = some .offen ∧
    pflegekarenz ⟨2027, 1, 1⟩ (.demenzOderMinderjaehrig 1) false .ja = some .ja ∧
    pflegekarenz ⟨2027, 1, 1⟩ (.demenzOderMinderjaehrig 0) true .ja = some .nein ∧
    pflegekarenz ⟨2015, 12, 31⟩ (.angehoeriger 3) true .ja = none ∧
    dauerZulaessig ⟨2027, 1, 1⟩ (.demenzOderMinderjaehrig 1) 3 false false = some true ∧
    dauerZulaessig ⟨2027, 1, 1⟩ (.demenzOderMinderjaehrig 1) 4 false false = some false ∧
    dauerZulaessig ⟨2027, 1, 1⟩ (.demenzOderMinderjaehrig 1) 0 false false = some false ∧
    dauerZulaessig ⟨2027, 1, 1⟩ (.demenzOderMinderjaehrig 1) 1 true false = some false ∧
    dauerZulaessig ⟨2027, 1, 1⟩ (.demenzOderMinderjaehrig 1) 1 true true = some true ∧
    dauerZulaessig ⟨2015, 12, 31⟩ (.demenzOderMinderjaehrig 1) 1 false false = none ∧
    dauerZulaessig ⟨2027, 1, 1⟩ (.angehoeriger 3) 12 false false = none := by decide +kernel

/-- Beispiel: sechs Wochen krank, halbe Zeit für sechs Monate. -/
def beispiel : Wiedereingliederung :=
  { krankTage := 42, dienstMonate := 3, medizinischUndPlan := true, sperre := false, interessen := .nein,
    bisherMinuten := 2400, neuMinuten := 1200, ueberGeringfuegigkeit := true, dauerMonate := 6,
    neuerlichZulaessig := .ja }

theorem sbg_wiedereingliederung_grenzen :
    vereinbar ⟨2027, 1, 1⟩ beispiel = some .ja ∧
    vereinbar ⟨2022, 3, 31⟩ beispiel = none ∧
    vereinbar ⟨2022, 4, 1⟩ beispiel = some .ja ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with krankTage := 41 } = some .nein ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with dienstMonate := 2 } = some .nein ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with medizinischUndPlan := false } = some .nein ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with sperre := true } = some .nein ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with dauerMonate := 0 } = some .nein ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with dauerMonate := 1 } = some .ja ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with dauerMonate := 7 } = some .nein ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with neuMinuten := 1800 } = some .ja ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with neuMinuten := 1801 } = some .nein ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with neuMinuten := 1199 } = some .nein ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with bisherMinuten := 1200, neuMinuten := 720 } = some .ja ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with bisherMinuten := 1200, neuMinuten := 719 } = some .nein ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with ueberGeringfuegigkeit := false } = some .nein ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with interessen := .offen } = some .offen ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with neuerlichZulaessig := .nein } = some .nein ∧
    vereinbar ⟨2027, 1, 1⟩ { beispiel with neuerlichZulaessig := .offen } = some .offen := by decide +kernel

theorem sbg_wiedereingliederung_fristen :
    antrittZulaessig Fristende.argKalender ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = some .nein ∧
    antrittZulaessig Fristende.argKalender ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = some .ja ∧
    antrittZulaessig Fristende.argKalender ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 4, 2⟩ = some .ja ∧
    antrittZulaessig Fristende.argKalender ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 4, 3⟩ = some .nein ∧
    antrittZulaessig Fristende.argKalender ⟨2022, 3, 1⟩ ⟨2022, 3, 2⟩ ⟨2022, 3, 31⟩ = none ∧
    verlaengerungZulaessig ⟨2027, 1, 1⟩ false 3 .ja = some .ja ∧ verlaengerungZulaessig ⟨2027, 1, 1⟩ false 4 .ja = some .nein ∧
    verlaengerungZulaessig ⟨2027, 1, 1⟩ false 0 .ja = some .nein ∧ verlaengerungZulaessig ⟨2027, 1, 1⟩ true 1 .ja = some .nein ∧
    verlaengerungZulaessig ⟨2022, 3, 31⟩ false 1 .ja = none ∧
    rueckkehrZulaessig ⟨2027, 3, 1⟩ ⟨2027, 3, 21⟩ .ja = some .nein ∧ rueckkehrZulaessig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ .ja = some .ja ∧
    rueckkehrZulaessig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ .nein = some .nein ∧ rueckkehrZulaessig ⟨2022, 3, 31⟩ ⟨2022, 5, 1⟩ .ja = none ∧
    antrittZulaessig Fristende.argKalender ⟨2027, 3, 1⟩ ⟨2027, 3, 25⟩ ⟨2027, 4, 26⟩ = some .offen ∧
    neuerlich ⟨2027, 1, 31⟩ ⟨2028, 7, 30⟩ = some .nein ∧
    neuerlich ⟨2027, 1, 31⟩ ⟨2028, 7, 31⟩ = some .offen ∧
    neuerlich ⟨2027, 1, 31⟩ ⟨2028, 8, 1⟩ = some .ja ∧
    neuerlich ⟨2020, 1, 1⟩ ⟨2022, 3, 31⟩ = none := by decide +kernel

theorem sbg_pflegeteilzeit_grenzen :
    pflegeteilzeit ⟨2027, 1, 1⟩ .ja 1 600 2400 2400 false false .nein = some .ja ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ .ja 1 599 2400 2400 false false .nein = some .nein ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ .ja 0 600 2400 2400 false false .nein = some .nein ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ .ja 4 600 2400 2400 false false .nein = some .nein ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ .ja 3 600 2400 2400 true false .nein = some .nein ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ .ja 3 600 2400 2400 true true .nein = some .ja ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ .ja 3 600 2400 2400 false false .ja = some .nein ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ .offen 3 600 2400 2400 false false .nein = some .offen ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ .ja 1 1800 1200 2400 false false .nein = some .nein ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ .ja 1 1199 1200 2400 false false .nein = some .ja ∧
    pflegeteilzeit ⟨2027, 1, 1⟩ .ja 1 600 2401 2400 false false .nein = some .nein ∧
    pflegeteilzeit ⟨2023, 7, 7⟩ .ja 1 600 2400 2400 false false .nein = none ∧
    antragRechtzeitig Fristende.argKalender ⟨2027, 7, 15⟩ ⟨2027, 5, 15⟩ = some .ja ∧
    antragRechtzeitig Fristende.argKalender ⟨2027, 7, 15⟩ ⟨2027, 5, 16⟩ = some .nein ∧
    antragRechtzeitig Fristende.argKalender ⟨2016, 3, 1⟩ ⟨2015, 12, 31⟩ = none := by decide +kernel

/-! ## Ende und Folgen (§§ 27a Abs 6, 37a Abs 3, 53 Abs 5 bis 7) -/

/-- § 27a Abs 6: Bei einem vom Dienstgeber verschuldeten vorzeitigen Austritt während der Wiedereingliederungsteilzeit ist dem
Ersatzanspruch das Entgelt `vorher` zugrunde zu legen. Für andere Beendigungen sagt die Stelle nichts (`none`), ebenso vor
dem 1. April 2022.

@key 20000153/p27a/abs6 -/
def ersatzBasis (stichtag : Datum) (dienstgeberVerschuldet : Bool) (vorher : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2022, 4, 1⟩ || !dienstgeberVerschuldet then none else some vorher

/-- § 37a Abs 3: Grund, aus dem eine vorzeitige Rückkehr vereinbart werden kann. `none` vor dem 8. Juli 2023.

@key 20000153/p37a/abs3 -/
def rueckkehrGrund (stichtag : Datum) (stationaer uebernahme tod : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 7, 8⟩ then none else some (stationaer || uebernahme || tod)

/-- § 53 Abs 5: Meldung des Wegfalls einer Voraussetzung binnen zwei Wochen (wie § 31 Abs 5 Stmk). `none` vor 2016.

@key 20000153/p53/abs5 -/
def wegfallMeldung (k : Fristende.Fristkalender) (wegfall tag : Datum) : Option Wertung :=
  if Datum.lt wegfall ⟨2016, 1, 1⟩ then none
  else some (if Datum.le tag (Datum.plusTage wegfall 14) then .ja
    else (Fristende.Regel.zivilrecht.ende k (Datum.plusTage wegfall 14).toTag).rechtzeitig tag.toTag)

/-- § 53 Abs 6: Die Karenz zählt nicht für Rechte nach der Dauer des Dienstverhältnisses, wird aber mit dem Wiederantritt zur
Gänze für die Vorrückung wirksam. Ergebnis in halben Tagen. `none` vor 2016.

@key 20000153/p53/abs6 -/
def vorrueckungHalbeTage (wiederantritt : Datum) (tage : Nat) : Option Nat :=
  if Datum.lt wiederantritt ⟨2016, 1, 1⟩ then none else some (2 * tage)

/-- § 53 Abs 7: Kann der Karenzurlaub auf Antrag vorzeitig beendet werden? Z 1 bis 3 gelten zusammen. `none` vor 2016.

@key 20000153/p53/abs7 -/
def beendigungZulaessig (stichtag : Datum) (grundWeg : Bool) (haerte interessen : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2016, 1, 1⟩ then none
  else some (Wertung.und (Wertung.ofBool grundWeg) (Wertung.und haerte (Wertung.nicht interessen)))

theorem sbg_ende_und_folgen :
    ersatzBasis ⟨2027, 1, 1⟩ true 300000 = some 300000 ∧ ersatzBasis ⟨2027, 1, 1⟩ false 300000 = none ∧
    ersatzBasis ⟨2022, 3, 31⟩ true 300000 = none ∧
    rueckkehrGrund ⟨2027, 1, 1⟩ false false false = some false ∧ rueckkehrGrund ⟨2027, 1, 1⟩ true false false = some true ∧
    rueckkehrGrund ⟨2027, 1, 1⟩ false true false = some true ∧ rueckkehrGrund ⟨2027, 1, 1⟩ false false true = some true ∧
    rueckkehrGrund ⟨2023, 7, 7⟩ true true true = none ∧
    wegfallMeldung Fristende.argKalender ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = some .ja ∧
    wegfallMeldung Fristende.argKalender ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ = some .nein ∧
    wegfallMeldung Fristende.argKalender ⟨2027, 3, 7⟩ ⟨2027, 3, 22⟩ = some .ja ∧
    wegfallMeldung Fristende.argKalender ⟨2015, 12, 31⟩ ⟨2016, 1, 1⟩ = none ∧
    vorrueckungHalbeTage ⟨2027, 1, 1⟩ 100 = some 200 ∧ vorrueckungHalbeTage ⟨2015, 12, 31⟩ 100 = none ∧
    beendigungZulaessig ⟨2027, 1, 1⟩ true .ja .nein = some .ja ∧
    beendigungZulaessig ⟨2027, 1, 1⟩ false .ja .nein = some .nein ∧
    beendigungZulaessig ⟨2027, 1, 1⟩ true .nein .nein = some .nein ∧
    beendigungZulaessig ⟨2027, 1, 1⟩ true .ja .ja = some .nein ∧
    beendigungZulaessig ⟨2015, 12, 31⟩ true .ja .nein = none := by decide +kernel

end AustrianLawLean.SbgGVBG.Teilzeit
