import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Fischereigesetz: Fischereiprüfung, Lizenz, Entzug der Karte und Fischbesatz

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 26. Dezember 2026, § 28b (`LWI40009797`), § 27a (`LWI40012565`), § 31 (`LWI40008663`), § 53
(`LWI40008686`), § 54 (`LWI40008687`), § 55 (`LWI40008688`); Gesetzesnummer `20000446`, ‚Gesetz betreffend das Fischereiwesen
im Gebiete der Stadt Wien (Wiener Fischereigesetz)‘, LGBl Nr 1/1948.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 28b Abs 1:** „Ein Wiederantritt bei Nichtbestehen der Prüfung ist frühestens nach zwei Monaten zulässig.“
* **§ 28b Abs 5:** „Für den die Eignung des Prüflings feststellenden Beschluss der Prüfungskommission ist Einstimmigkeit
  erforderlich.“
* **§ 55 Abs 1:** „Unmündige, denen das Fischen gestattet wurde, benötigen keine gesonderte Lizenz.“

## Geltungsbeginn

§§ 31, 53, 54 und 55 stehen im RIS seit 1. Jänner 2014 unverändert, § 28b gilt in dieser Fassung seit 16. April 2014, § 27a seit 14. April 2018. Für Tage
davor antworten die Funktionen mit `none`.

**Annahme:** Das Gesetz ist anwendbar (§ 1 Abs 5 nimmt etwa anerkannte Teichwirtschaften und Fischzuchtanstalten aus).

## Lesarten

* **Lizenz bei Assistenz (§ 27a):** § 27a Abs 1 verlangt die Lizenz von der assistierenden Person und befreit nur von der
  Kartenpflicht. Ob die unterstützte Person eine eigene Lizenz braucht, ist offen.

* **Wiederantritt „frühestens nach zwei Monaten“:** Die Monate werden nach § 902 Abs 2 ABGB zum gleich bezifferten Tag
  gerechnet. Dieser Tag selbst ist offen, erst der folgende ist sicher zulässig.
* **Entzug (§ 31):** Der Text knüpft an die Gründe des § 30; diese selbst sind hier Eingabe (`Fischkarte` prüft lit a).

## Rechtsprechung

Abfragen am 26. Dezember 2026 (VwGH, VfGH, LVwG, Justiz; Volltext „Wiener Fischereigesetz“): VwGH kein Treffer, VfGH zwei,
Justiz drei, LVwG fünf. Die drei Entscheidungen des OGH (1 Ob 68/74, 1 Ob 26/91, 5 Ob 193/01w) betreffen Fischereigesetze anderer
Länder. Von den LVwG führt nur LVwG-AV-555/001-2015 das Wiener Fischereigesetz unter seinen Normen (§§ 9, 10, 61 Abs 1); keine
Entscheidung zu diesen Bestimmungen.

## Befunde

* **Begleitung ersetzt die Lizenz, nicht die Karte (`begleitung_ohne_lizenz`):** Wer mit dem Ausübungsberechtigten oder dessen
  Aufseher fischt, braucht keine Lizenz; die Fischerkarte oder Gastkarte bleibt nötig (anders
  bei Assistenz nach § 27a und bei Unmündigen).

## Nicht modelliert

* @nicht-modelliert 20000446/p27a/abs3: Nachweis der Behinderung (‚insbesondere‘ ärztliches Attest) und seine Vorlage auf Verlangen; das Gesetz nennt an die Vorlage keine Rechtsfolge.
* @nicht-modelliert 20000446/p28b/abs2: Bestellung der Prüfungskommissionen.
* @nicht-modelliert 20000446/p28b/abs3: Zusammensetzung der Kommission.
* @nicht-modelliert 20000446/p28b/abs4: Prüfungsgebiete.
* @nicht-modelliert 20000446/p28b/abs5/satz2: Form und Zeitpunkt des Zeugnisses (Pflicht der Kommission, „unmittelbar“); das
  Ergebnis steht in `bestanden`.
* @nicht-modelliert 20000446/p28b/abs6: Verordnungsermächtigung.
* @nicht-modelliert 20000446/p53/abs1: Anordnung von Besatz oder Abfischung, Ermessen des Magistrats.
* @nicht-modelliert 20000446/p53/abs2: Vorgehen nach §§ 12, 13 und 16 bei Nichtbefolgung (Ermessen).
* @nicht-modelliert 20000446/p54/abs2/satz2: Verordnungsermächtigung.
* @nicht-modelliert 20000446/p55/abs2: Liste der Lizenzen und Einsicht; ohne Zahl oder Frist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27a, 28b, 31, 53 bis 55 Wiener Fischereigesetz: Fischereiprüfung, Lizenz, Entzug, Besatz | `begleitung_ohne_lizenz`

namespace AustrianLawLean.WrFischG.Lizenz

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

def stand2014 : Datum := ⟨2014, 1, 1⟩
def stand28b : Datum := ⟨2014, 4, 16⟩
def stand27a : Datum := ⟨2018, 4, 14⟩

/-! ## Fischereiprüfung (§ 28b) -/

/-- § 28b Abs 1: Wer den Kostenbeitrag erlegt und sich mit Lichtbildausweis ausgewiesen hat, ist innerhalb angemessener Frist
    zuzulassen.
    @key p28b/abs1/satz1 -/
def zuzulassen (tag : Datum) (beitragErlegt ausgewiesen : Bool) : Option Bool :=
  if Datum.lt tag stand28b then none else some (beitragErlegt && ausgewiesen)

/-- § 28b Abs 1: Darf man nach einem Nichtbestehen am `nichtBestanden` am `tag` wieder antreten? Zwei Monate zum gleich
    bezifferten Tag; dieser Tag ist offen. `none` auch, wenn der Tag vor dem Nichtbestehen liegt.
    @key p28b/abs1/satz2 -/
def wiederantritt (nichtBestanden tag : Datum) : Option Wertung :=
  if Datum.lt nichtBestanden stand28b || tag.jahr < 2000 || Datum.lt tag nichtBestanden then none else
    let g := (nichtBestanden.plusMonate 2).toTag
    some (if tag.toTag < g then nein else if tag.toTag = g then offen else ja)

/-- § 28b Abs 5: Bestanden ist nur bei Einstimmigkeit der zwei Prüforgane.
    @key p28b/abs5/satz1 -/
def bestanden (tag : Datum) (erstes zweites : Bool) : Option Bool :=
  if Datum.lt tag stand28b then none else some (erstes && zweites)

/-! ## Entzug der Fischerkarte (§ 31) -/

/-- § 31: Die Karte ist zu entziehen, ohne die Abgabe zurückzuzahlen, wenn ein Grund des § 30 schon bei der Ausstellung vorlag
    und erst danach bekannt wird, oder wenn er danach eintritt. Ein Grund, der schon bei der Ausstellung bekannt war, ist kein
    Fall des § 31 (`none`).
    @key p31 -/
def entziehen (tag : Datum) (grundBeiAusstellung beiAusstellungBekannt grundSpaeter : Bool) : Option Bool :=
  if Datum.lt tag stand2014 then none
  else if grundBeiAusstellung && beiAusstellungBekannt && !grundSpaeter then none
  else some ((grundBeiAusstellung && !beiAusstellungBekannt) || grundSpaeter)

/-! ## Lizenz (§ 55) -/

/-- Wer fischt. Annahme: Die Person ist nicht selbst Fischereiausübungsberechtigte (sie braucht für ihr eigenes Fischwasser
    keine Erlaubnis nach § 55). -/
structure Fischer where
  /-- In Gesellschaft des Fischereiausübungsberechtigten oder seines Fischereiaufsehers. -/
  inGesellschaft : Bool
  /-- Unmündige Person, der das Fischen gestattet wurde. -/
  unmuendigGestattet : Bool
  /-- Fischerkarte oder Fischergastkarte. -/
  karte : Bool
  /-- Auf den Namen lautende schriftliche Lizenz des Ausübungsberechtigten. -/
  lizenz : Bool
  /-- Angelt nach § 27a mit Assistenz: kann wegen Behinderung die Eignung nicht erwerben, und eine volljährige Person mit
      Fischerkarte und Lizenz unterstützt nur sie. -/
  assistiert27a : Bool
  /-- Die Berechtigung der unmündigen Person ist in der Lizenz der Aufsichtsperson vermerkt. -/
  vermerkt : Bool
  deriving DecidableEq, Repr

/-- § 27a Abs 2: Bleibt die assistierende Person innerhalb der Grenze, wenn sie neben den `schonUnterstuetzt` Personen noch eine
    weitere gleichzeitig unterstützt? Höchstens eine zur selben Zeit. `true` heißt nur, dass Abs 2 nicht verletzt ist.
    @key p27a/abs2 -/
def assistenzGrenzeEingehalten (tag : Datum) (schonUnterstuetzt : Nat) : Option Bool :=
  if Datum.lt tag stand27a then none else some (decide (schonUnterstuetzt = 0))

example : assistenzGrenzeEingehalten ⟨2018, 4, 14⟩ 0 = some true ∧ assistenzGrenzeEingehalten ⟨2026, 5, 1⟩ 1 = some false ∧
    assistenzGrenzeEingehalten ⟨2018, 4, 13⟩ 0 = none := by decide

/-- § 55 Abs 1: Braucht die Person eine eigene Lizenz? Bei Assistenz nach § 27a offen.
    @key p55/abs1 -/
def lizenzNoetig (tag : Datum) (f : Fischer) : Option Wertung :=
  if Datum.lt tag stand2014 then none
  else some (if f.inGesellschaft || f.unmuendigGestattet then nein
    else if f.assistiert27a && !Datum.lt tag stand27a then offen else ja)

/-- § 55 Abs 1 mit § 27a Abs 1: Sind die Ausweise vorhanden? Bei Unmündigen ohne eigene Lizenz ist die Vermerkpflicht Teil
    davon (Lesart: die Berechtigung besteht nach § 27 Abs 2, der Vermerk ist Ordnungspflicht, deshalb offen ohne Vermerk).
    Die Karte der unmündigen Person prüft das Modell nicht (§ 30 lit a schließt sie aus). Wer mit Assistenz angelt, braucht
    keine Karte; die eigene Lizenz ist offen.
    @key p55/abs1
    @key p27a/abs1 -/
def ausweise (tag : Datum) (f : Fischer) : Option Wertung :=
  if Datum.lt tag stand2014 then none
  else some <|
    if f.unmuendigGestattet then (if f.vermerkt || f.inGesellschaft then ja else offen)
    else if f.assistiert27a && !Datum.lt tag stand27a then (if f.inGesellschaft || f.lizenz then ja else offen)
    else if f.inGesellschaft then ofBool f.karte
    else ofBool (f.karte && f.lizenz)

/-- § 55 Abs 3: Wahrt eine weitere Lizenz die Höchstzahl? `hoechstzahl`: vom Magistrat festgesetzt, `none`, wenn keine
    festgesetzt ist. Die übrigen Voraussetzungen der Ausstellung (§ 27 Abs 4: Fischerkarte oder Gastkarte) prüft die Funktion
    nicht.
    @key p55/abs3 -/
def hoechstzahlGewahrt (tag : Datum) (ausgestellt : Nat) (hoechstzahl : Option Nat) : Option Bool :=
  if Datum.lt tag stand2014 then none
  else some (match hoechstzahl with | some h => decide (ausgestellt < h) | none => true)

/-! ## Fischbesatz mit nicht heimischen Arten (§ 53 Abs 3 und 4) -/

/-- § 53 Abs 3 und 4: Darf eine in Wiener Gewässern nicht heimische Art ausgesetzt werden? `bewilligt`: Bewilligung des Magistrats.
    Für heimische Arten ordnet Abs 3 nichts an (`none`).
    @key p53/abs3 -/
def aussetzenErlaubt (tag : Datum) (heimisch bewilligt : Bool) : Option Bool :=
  if Datum.lt tag stand2014 || heimisch then none else some bewilligt

/-- § 53 Abs 4: Darf die Bewilligung erteilt werden? Nur wenn sichergestellt ist, dass weder Lebensräume noch heimische Arten
    geschädigt werden und keine negativen Auswirkungen auf die Fischereiwirtschaft zu erwarten sind. „Nur, wenn“ ist eine
    notwendige Bedingung: fehlt sie, `nein`, sonst `offen`, nie `ja`.
    @key p53/abs4 -/
def bewilligungZulaessig (tag : Datum) (lebensraeumeUnversehrt artenUnversehrt fischereiUnberuehrt : Wertung) : Option Wertung :=
  if Datum.lt tag stand2014 then none
  else some (und lebensraeumeUnversehrt (und artenUnversehrt (und fischereiUnberuehrt offen)))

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

/-- **Satz (§ 55 Abs 1):** In Gesellschaft ist keine Lizenz nötig, die Karte bleibt nötig (anders bei Assistenz nach § 27a und bei
    Unmündigen, § 27 Abs 2 und 3, § 30 lit a). -/
theorem begleitung_ohne_lizenz (tag : Datum) (h : Datum.lt tag stand2014 = false) (l v : Bool) :
    lizenzNoetig tag ⟨true, false, true, l, false, v⟩ = some nein ∧
    ausweise tag ⟨true, false, false, l, false, v⟩ = some nein := by
  simp [lizenzNoetig, ausweise, h, ofBool]

example : lizenzNoetig ⟨2026, 5, 1⟩ ⟨true, false, true, false, false, false⟩ = some nein :=
  (begleitung_ohne_lizenz _ (by decide) _ _).1

example : lizenzNoetig ⟨2026, 5, 1⟩ ⟨false, false, true, false, false, false⟩ = some ja ∧
    lizenzNoetig ⟨2026, 5, 1⟩ ⟨false, true, false, false, false, false⟩ = some nein ∧
    lizenzNoetig ⟨2026, 5, 1⟩ ⟨false, false, false, false, true, false⟩ = some offen ∧
    ausweise ⟨2026, 5, 1⟩ ⟨false, false, true, true, false, false⟩ = some ja ∧
    ausweise ⟨2026, 5, 1⟩ ⟨false, false, true, false, false, false⟩ = some nein ∧
    ausweise ⟨2026, 5, 1⟩ ⟨false, false, false, true, true, false⟩ = some ja ∧
    ausweise ⟨2026, 5, 1⟩ ⟨false, false, false, false, true, false⟩ = some offen ∧
    ausweise ⟨2018, 4, 13⟩ ⟨false, false, false, true, true, false⟩ = some nein ∧
    ausweise ⟨2026, 5, 1⟩ ⟨false, true, false, false, false, true⟩ = some ja ∧
    ausweise ⟨2026, 5, 1⟩ ⟨false, true, false, false, false, false⟩ = some offen ∧
    ausweise ⟨2013, 5, 1⟩ ⟨false, true, false, false, false, false⟩ = none := by decide

example : zuzulassen ⟨2026, 5, 1⟩ true true = some true ∧ zuzulassen ⟨2026, 5, 1⟩ true false = some false ∧
    bestanden ⟨2026, 5, 1⟩ true true = some true ∧ bestanden ⟨2026, 5, 1⟩ true false = some false := by decide

-- Nicht bestanden am 31. Dezember 2025: der gleich bezifferte Tag im Februar fehlt, das Ende ist der 28. Februar 2026.
example : wiederantritt ⟨2025, 12, 31⟩ ⟨2026, 2, 27⟩ = some nein ∧ wiederantritt ⟨2025, 12, 31⟩ ⟨2026, 2, 28⟩ = some offen ∧
    wiederantritt ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ = some ja := by decide +kernel
example : wiederantritt ⟨2026, 5, 10⟩ ⟨2026, 7, 9⟩ = some nein ∧ wiederantritt ⟨2026, 5, 10⟩ ⟨2026, 7, 10⟩ = some offen ∧
    wiederantritt ⟨2026, 5, 10⟩ ⟨2026, 7, 11⟩ = some ja := by decide +kernel

example : entziehen ⟨2026, 5, 1⟩ true false false = some true ∧ entziehen ⟨2026, 5, 1⟩ false false true = some true ∧
    entziehen ⟨2026, 5, 1⟩ false false false = some false ∧ entziehen ⟨2026, 5, 1⟩ true true false = none := by decide

example : hoechstzahlGewahrt ⟨2026, 5, 1⟩ 9 (some 10) = some true ∧ hoechstzahlGewahrt ⟨2026, 5, 1⟩ 10 (some 10) = some false ∧
    hoechstzahlGewahrt ⟨2026, 5, 1⟩ 100 none = some true ∧ aussetzenErlaubt ⟨2026, 5, 1⟩ false false = some false ∧
    aussetzenErlaubt ⟨2026, 5, 1⟩ false true = some true ∧ aussetzenErlaubt ⟨2026, 5, 1⟩ true false = none ∧
    bewilligungZulaessig ⟨2026, 5, 1⟩ ja ja ja = some offen ∧ bewilligungZulaessig ⟨2026, 5, 1⟩ ja ja offen = some offen ∧
    bewilligungZulaessig ⟨2026, 5, 1⟩ nein ja ja = some nein := by decide

example : krankheitAnzeigen ⟨2026, 5, 1⟩ true true = some true ∧ krankheitAnzeigen ⟨2026, 5, 1⟩ false true = some false ∧
    einsenden ⟨2026, 5, 1⟩ true = some true ∧ schonzeitFangWegenKrankheit ⟨2026, 5, 1⟩ true true = some true ∧
    schonzeitFangWegenKrankheit ⟨2026, 5, 1⟩ true false = some false := by decide

-- Stichtage: am ersten Tag der Fassung und am Tag davor.
example : wiederantritt ⟨2014, 4, 16⟩ ⟨2014, 4, 16⟩ = some nein ∧ wiederantritt ⟨2014, 4, 15⟩ ⟨2014, 7, 1⟩ = none ∧
    wiederantritt ⟨2026, 5, 10⟩ ⟨2026, 5, 9⟩ = none ∧
    bewilligungZulaessig ⟨2014, 1, 1⟩ nein ja ja = some nein ∧ bewilligungZulaessig ⟨2013, 12, 31⟩ nein ja ja = none := by
  decide +kernel

end AustrianLawLean.WrFischG.Lizenz
