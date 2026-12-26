import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Fischereigesetz: Fischereiprüfung, Lizenz, Entzug der Karte und Fischbesatz

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 26. Dezember 2026, § 28b (`LWI40009797`), § 31 (`LWI40008663`), § 53
(`LWI40008686`), § 54 (`LWI40008687`), § 55 (`LWI40008688`); Gesetzesnummer `20000446`, ‚Gesetz betreffend das Fischereiwesen
im Gebiete der Stadt Wien (Wiener Fischereigesetz)‘, LGBl Nr 1/1948.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 28b Abs 1:** „Ein Wiederantritt bei Nichtbestehen der Prüfung ist frühestens nach zwei Monaten zulässig.“
* **§ 28b Abs 5:** „Für den die Eignung des Prüflings feststellenden Beschluss der Prüfungskommission ist Einstimmigkeit
  erforderlich.“
* **§ 55 Abs 1:** „Unmündige, denen das Fischen gestattet wurde, benötigen keine gesonderte Lizenz.“

## Geltungsbeginn

§§ 31, 53, 54 und 55 stehen im RIS seit 1. Jänner 2014 unverändert, § 28b gilt in dieser Fassung seit 16. April 2014. Für Tage
davor antworten die Funktionen mit `none`.

## Lesarten

* **Wiederantritt „frühestens nach zwei Monaten“:** Die Monate werden nach § 902 Abs 2 ABGB zum gleich bezifferten Tag
  gerechnet. Dieser Tag selbst ist offen, erst der folgende ist sicher zulässig.
* **Entzug (§ 31):** Der Text knüpft an die Gründe des § 30; diese selbst sind hier Eingabe (`Fischkarte` prüft lit a).

## Rechtsprechung

Abfragen am 26. Dezember 2026 (VwGH, VfGH, LVwG, Justiz; Volltext „Wiener Fischereigesetz“): keine Entscheidung zu diesen
Bestimmungen.

## Befunde

* **Begleitung ersetzt die Lizenz, nicht die Karte (`begleitung_ohne_lizenz`):** Wer mit dem Ausübungsberechtigten oder dessen
  Aufseher fischt, braucht keine Lizenz; die Fischerkarte oder Gastkarte bleibt nötig.

## Nicht modelliert

* @nicht-modelliert 20000446/p28b/abs2: Bestellung der Prüfungskommissionen.
* @nicht-modelliert 20000446/p28b/abs3: Zusammensetzung der Kommission.
* @nicht-modelliert 20000446/p28b/abs4: Prüfungsgebiete.
* @nicht-modelliert 20000446/p28b/abs6: Verordnungsermächtigung.
* @nicht-modelliert 20000446/p53/abs1: Anordnung von Besatz oder Abfischung, Ermessen des Magistrats.
* @nicht-modelliert 20000446/p53/abs2: Vorgehen nach §§ 12, 13 und 16 bei Nichtbefolgung (Ermessen).
* @nicht-modelliert 20000446/p55/abs2: Liste der Lizenzen und Einsicht; ohne Zahl oder Frist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28b, 31, 53 bis 55 Wiener Fischereigesetz: Fischereiprüfung, Lizenz, Entzug, Besatz | `begleitung_ohne_lizenz`

namespace AustrianLawLean.WrFischG.Lizenz

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

def stand2014 : Datum := ⟨2014, 1, 1⟩
def stand28b : Datum := ⟨2014, 4, 16⟩

/-! ## Fischereiprüfung (§ 28b) -/

/-- § 28b Abs 1: Wer den Kostenbeitrag erlegt und sich mit Lichtbildausweis ausgewiesen hat, ist innerhalb angemessener Frist
    zuzulassen.
    @key p28b/abs1/satz1 -/
def zuzulassen (tag : Datum) (beitragErlegt ausgewiesen : Bool) : Option Bool :=
  if Datum.lt tag stand28b then none else some (beitragErlegt && ausgewiesen)

/-- § 28b Abs 1: Darf man nach einem Nichtbestehen am `nichtBestanden` am `tag` wieder antreten? Zwei Monate zum gleich
    bezifferten Tag; dieser Tag ist offen.
    @key p28b/abs1/satz2 -/
def wiederantritt (nichtBestanden tag : Datum) : Option Wertung :=
  if Datum.lt nichtBestanden stand28b then none else
    let g := (nichtBestanden.plusMonate 2).toTag
    some (if tag.toTag < g then nein else if tag.toTag = g then offen else ja)

/-- § 28b Abs 5: Bestanden ist nur bei Einstimmigkeit der zwei Prüforgane.
    @key p28b/abs5/satz1 -/
def bestanden (tag : Datum) (erstes zweites : Bool) : Option Bool :=
  if Datum.lt tag stand28b then none else some (erstes && zweites)

/-! ## Entzug der Fischerkarte (§ 31) -/

/-- § 31: Die Karte ist zu entziehen, ohne die Abgabe zurückzuzahlen, wenn ein Grund des § 30 schon bei der Ausstellung vorlag
    und erst danach bekannt wird, oder wenn er danach eintritt. Ein Grund, der schon bei der Ausstellung bekannt war, ist kein
    Fall des § 31 (`nichtGeregelt` wäre hier `none`).
    @key p31 -/
def entziehen (tag : Datum) (grundBeiAusstellung beiAusstellungBekannt grundSpaeter : Bool) : Option Bool :=
  if Datum.lt tag stand2014 then none
  else if grundBeiAusstellung && beiAusstellungBekannt && !grundSpaeter then none
  else some ((grundBeiAusstellung && !beiAusstellungBekannt) || grundSpaeter)

/-! ## Lizenz (§ 55) -/

/-- Wer fischt. -/
structure Fischer where
  /-- In Gesellschaft des Fischereiausübungsberechtigten oder seines Fischereiaufsehers. -/
  inGesellschaft : Bool
  /-- Unmündige Person, der das Fischen gestattet wurde. -/
  unmuendigGestattet : Bool
  /-- Fischerkarte oder Fischergastkarte. -/
  karte : Bool
  /-- Auf den Namen lautende schriftliche Lizenz des Ausübungsberechtigten. -/
  lizenz : Bool
  /-- Die Berechtigung der unmündigen Person ist in der Lizenz der Aufsichtsperson vermerkt. -/
  vermerkt : Bool
  deriving DecidableEq, Repr

/-- § 55 Abs 1: Braucht die Person eine eigene Lizenz?
    @key p55/abs1 -/
def lizenzNoetig (tag : Datum) (f : Fischer) : Option Bool :=
  if Datum.lt tag stand2014 then none else some (!f.inGesellschaft && !f.unmuendigGestattet)

/-- § 55 Abs 1: Sind die Ausweise des § 55 vorhanden? Bei Unmündigen ohne eigene Lizenz ist die Vermerkpflicht Teil davon
    (Lesart: die Berechtigung besteht nach § 27 Abs 2, der Vermerk ist Ordnungspflicht, deshalb offen ohne Vermerk). Die
    Karte der unmündigen Person prüft das Modell nicht (§ 30 lit a schließt sie aus).
    @key p55/abs1 -/
def ausweise (tag : Datum) (f : Fischer) : Option Wertung :=
  if Datum.lt tag stand2014 then none
  else some <|
    if f.unmuendigGestattet then (if f.vermerkt || f.inGesellschaft then ja else offen)
    else if f.inGesellschaft then ofBool f.karte
    else ofBool (f.karte && f.lizenz)

/-- § 55 Abs 3: Ist die Ausstellung einer weiteren Lizenz zulässig? `hoechstzahl`: vom Magistrat festgesetzt, `none`, wenn keine
    festgesetzt ist.
    @key p55/abs3 -/
def weitereLizenz (tag : Datum) (ausgestellt : Nat) (hoechstzahl : Option Nat) : Option Bool :=
  if Datum.lt tag stand2014 then none
  else some (match hoechstzahl with | some h => decide (ausgestellt < h) | none => true)

/-! ## Fischbesatz mit nicht heimischen Arten (§ 53 Abs 3 und 4) -/

/-- § 53 Abs 3 und 4: Darf eine in Wiener Gewässern nicht heimische Art ausgesetzt werden? `bewilligt`: Bewilligung des Magistrats.
    @key p53/abs3 -/
def aussetzenErlaubt (tag : Datum) (heimisch bewilligt : Bool) : Option Bool :=
  if Datum.lt tag stand2014 then none else some (heimisch || bewilligt)

/-- § 53 Abs 4: Darf die Bewilligung erteilt werden? Nur wenn sichergestellt ist, dass weder Lebensräume noch heimische Arten
    geschädigt werden und keine negativen Auswirkungen auf die Fischereiwirtschaft zu erwarten sind.
    @key p53/abs4 -/
def bewilligungZulaessig (tag : Datum) (lebensraeumeUnversehrt artenUnversehrt fischereiUnberuehrt : Wertung) : Option Wertung :=
  if Datum.lt tag stand2014 then none
  else some (und lebensraeumeUnversehrt (und artenUnversehrt fischereiUnberuehrt))

/-! ## Ansteckende Krankheiten (§ 54) -/

/-- § 54 Abs 1: Trifft die Anzeigepflicht den Inhaber einer Fischerkarte?
    @key p54/abs1/satz1 -/
def krankheitAnzeigen (tag : Datum) (fischerkarte aufgetreten : Bool) : Option Bool :=
  if Datum.lt tag stand2014 then none else some (fischerkarte && aufgetreten)

/-- § 54 Abs 1 Satz 2: Ein verdächtiger gefangener Fisch oder Kadaver ist verpackt zur Untersuchung einzusenden.
    @key p54/abs1/satz2 -/
def einsenden (tag : Datum) (verdacht : Bool) : Option Bool :=
  if Datum.lt tag stand2014 then none else some verdacht

/-- § 54 Abs 2: Der Fang während der Schonzeit ist zulässig, wenn der Magistrat ihn wegen bedrohlich auftretender Krankheiten
    anordnet oder selbst durchführt.
    @key p54/abs2/satz1 -/
def schonzeitFangWegenKrankheit (tag : Datum) (bedrohlich angeordnet : Bool) : Option Bool :=
  if Datum.lt tag stand2014 then none else some (bedrohlich && angeordnet)

/-! ## Sätze und Beispiele -/

/-- **Satz (§ 55 Abs 1):** In Gesellschaft ist keine Lizenz nötig, die Karte bleibt nötig. -/
theorem begleitung_ohne_lizenz (tag : Datum) (h : Datum.lt tag stand2014 = false) (l v : Bool) :
    lizenzNoetig tag ⟨true, false, true, l, v⟩ = some false ∧ ausweise tag ⟨true, false, false, l, v⟩ = some nein := by
  simp [lizenzNoetig, ausweise, h, ofBool]

example : lizenzNoetig ⟨2026, 5, 1⟩ ⟨true, false, true, false, false⟩ = some false :=
  (begleitung_ohne_lizenz _ (by decide) _ _).1

example : lizenzNoetig ⟨2026, 5, 1⟩ ⟨false, false, true, false, false⟩ = some true ∧
    lizenzNoetig ⟨2026, 5, 1⟩ ⟨false, true, false, false, false⟩ = some false ∧
    ausweise ⟨2026, 5, 1⟩ ⟨false, false, true, true, false⟩ = some ja ∧
    ausweise ⟨2026, 5, 1⟩ ⟨false, false, true, false, false⟩ = some nein ∧
    ausweise ⟨2026, 5, 1⟩ ⟨false, true, false, false, true⟩ = some ja ∧
    ausweise ⟨2026, 5, 1⟩ ⟨false, true, false, false, false⟩ = some offen ∧
    ausweise ⟨2013, 5, 1⟩ ⟨false, true, false, false, false⟩ = none := by decide

example : zuzulassen ⟨2026, 5, 1⟩ true true = some true ∧ zuzulassen ⟨2026, 5, 1⟩ true false = some false ∧
    bestanden ⟨2026, 5, 1⟩ true true = some true ∧ bestanden ⟨2026, 5, 1⟩ true false = some false := by decide

-- Nicht bestanden am 31. Dezember 2025: der gleich bezifferte Tag im Februar fehlt, das Ende ist der 28. Februar 2026.
example : wiederantritt ⟨2025, 12, 31⟩ ⟨2026, 2, 27⟩ = some nein ∧ wiederantritt ⟨2025, 12, 31⟩ ⟨2026, 2, 28⟩ = some offen ∧
    wiederantritt ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ = some ja := by decide +kernel
example : wiederantritt ⟨2026, 5, 10⟩ ⟨2026, 7, 9⟩ = some nein ∧ wiederantritt ⟨2026, 5, 10⟩ ⟨2026, 7, 10⟩ = some offen ∧
    wiederantritt ⟨2026, 5, 10⟩ ⟨2026, 7, 11⟩ = some ja := by decide +kernel

example : entziehen ⟨2026, 5, 1⟩ true false false = some true ∧ entziehen ⟨2026, 5, 1⟩ false false true = some true ∧
    entziehen ⟨2026, 5, 1⟩ false false false = some false ∧ entziehen ⟨2026, 5, 1⟩ true true false = none := by decide

example : weitereLizenz ⟨2026, 5, 1⟩ 9 (some 10) = some true ∧ weitereLizenz ⟨2026, 5, 1⟩ 10 (some 10) = some false ∧
    weitereLizenz ⟨2026, 5, 1⟩ 100 none = some true ∧ aussetzenErlaubt ⟨2026, 5, 1⟩ false false = some false ∧
    aussetzenErlaubt ⟨2026, 5, 1⟩ false true = some true ∧ aussetzenErlaubt ⟨2026, 5, 1⟩ true false = some true ∧
    bewilligungZulaessig ⟨2026, 5, 1⟩ ja ja ja = some ja ∧ bewilligungZulaessig ⟨2026, 5, 1⟩ ja ja offen = some offen ∧
    bewilligungZulaessig ⟨2026, 5, 1⟩ nein ja ja = some nein := by decide

example : krankheitAnzeigen ⟨2026, 5, 1⟩ true true = some true ∧ krankheitAnzeigen ⟨2026, 5, 1⟩ false true = some false ∧
    einsenden ⟨2026, 5, 1⟩ true = some true ∧ schonzeitFangWegenKrankheit ⟨2026, 5, 1⟩ true true = some true ∧
    schonzeitFangWegenKrankheit ⟨2026, 5, 1⟩ true false = some false := by decide

end AustrianLawLean.WrFischG.Lizenz
