import AustrianLawLean.VbgFischG.Fischkarte

/-!
# Vorarlberger Fischereigesetz: Erlaubnis, Dokumente, Fischerausweis und Betreten fremder Grundstücke

Keine Rechtsauskunft. Siehe README.

Fassung: Gesetzesnummer 20000571, ‚Gesetz über die Fischerei in Binnengewässern‘, LGBl Nr 47/2000; RIS, geltende Fassung und, wo genannt,
Vorfassungen, abgerufen am 28. Dezember 2026. § 12 (`LVB40045593`, ab 19. Februar 2026), § 14 (`LVB40045594`, ab 20. Februar 2026),
§ 23 (`LVB40007525`, ab 1. Jänner 2014), § 27 (`LVB40045597`, ab 20. Februar 2026), § 32b (`LVB40041925`), § 34 (`LVB40045599`).

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 12 Abs 1:** „Der Fischfang in einem Fischereirevier darf, soweit er nicht vom Bewirtschafter des Fischereireviers selbst
  ausgeübt wird, nur aufgrund einer vom Bewirtschafter des Fischereireviers erteilten privatrechtlichen Erlaubnis ausgeübt werden.“
* **§ 12 Abs 4 Satz 1:** „Über die erteilten Erlaubnisse sind Aufzeichnungen zu führen, in die der Behörde und dem Fischereiaufseher
  auf Verlangen Einsicht zu gewähren ist.“
* **§ 12 Abs 5 Satz 1:** „Bei der Ausübung des Fischfangs ist die Erlaubnis und, soweit sie kein Lichtbild enthält, ein amtlicher
  Lichtbildausweis mitzuführen bzw. abrufbar zu halten.“
* **§ 14 Abs 2 Satz 2:** „Die Interessenvertretung der Fischer ist jedoch berechtigt, für diese Tätigkeit einen Kostenersatz bis zu
  einer Höhe von 20 Euro einzuheben.“
* **§ 14 Abs 4 Satz 2:** „Im Falle des Entzuges eines physisch ausgestellten Fischerausweises ist dieser unverzüglich der Behörde
  zurückzustellen.“
* **§ 23 Abs 2:** „Personen, die zur Ausübung des Fischfangs berechtigt sind, dürfen zur Ausübung des Fischfangs fremde Grundstücke und
  Anlagen im notwendigen Ausmaß betreten, wenn der Zugang zum betreffenden Fischgewässer auf einem jedermann zugänglichen Weg nicht
  oder nur auf einem unzumutbar langen Umweg möglich ist.“
* **§ 23 Abs 3 Satz 3:** „Die Inanspruchnahme von eingefriedeten Grundstücken und Anlagen ist nur nach vorheriger Verständigung des
  Eigentümers zulässig.“

## Geltungsbeginn

§ 12 Abs 1 und 5 gelten nach § 34 Abs 1 rückwirkend ab 1. Jänner 2026; in der Fassung von 2017 bis 2025 sprach Abs 1 von
einer ‚schriftlich erteilten‘ Erlaubnis. § 12 Abs 2 bis 4: gerechnet ab 20. Februar 2026. Das RIS führt die geltende Fassung
ab 19. Februar 2026 und die vorige ‚bis 19.02.2026‘, die übrigen Änderungen derselben Novelle ab 20. Februar; für den 19. Februar
gibt das Modell deshalb `none` (Kundmachung nicht gelesen). § 14 Abs 1 bis 4: seit 1. Jänner 2017 im hier
gerechneten Teil gleich, nur Abs 4 Satz 2 sagt erst seit 20. Februar 2026 ‚physisch ausgestellt‘ (davor war jeder Ausweis
zurückzustellen). § 23 Abs 1 bis 3 gelten im Wortlaut seit 2001. Vor der jeweiligen Grenze geben die Funktionen `none`.

## Lesarten

* **Fischerausweis bei Vermerk:** Abs 5 Satz 2 verlangt den Fischerausweis bei jeder Erlaubnis über zwei Wochen; eine Person nach
  Abs 2 Satz 2 kann die Eignung aber gerade nicht durch den Ausweis nachweisen. Ob sie ihn mitzuführen hat, ist `offen`.
* **Höchstbetrag:** Die Indexänderung des zweitvorangegangenen Jahres ist Eingabe (eine je Kalenderjahr ab 2018, in Zehntelprozent); eine Rundung nennt § 14 Abs 2 nicht, der Betrag bleibt eine Bruchzahl.
* **§ 23:** Befahren und Benützen gibt Abs 2 den Fischfangberechtigten nicht. Das ist kein Verbot aus anderem Grund, deshalb
  `none` und nicht „nein“.

## Rechtsprechung

Keine Entscheidung zu §§ 12, 14 oder 23 in der geltenden Fassung gefunden (Abfragen am 28. Dezember 2026: VwGH und
Landesverwaltungsgerichte zur Norm ‚Vlbg FischereiG‘, Landesverwaltungsgerichte Volltext ‚Fischereigesetz‘, Justiz Volltext
‚Vorarlberg Fischereigesetz‘; VfGH nicht abgefragt). Die 13 Treffer des VwGH betreffen das Fischereirecht als Privatrecht, Verfahren
und das alte Gesetz; der eine Treffer der Justiz (OGH 1 Ob 26/91) ist nicht gelesen.

## Befunde

* **Eingefriedete Grundstücke (`eingefriedet_ohne_verstaendigung`):** Nach § 23 dürfen weder der Bewirtschafter noch
  Fischfangberechtigte ein eingefriedetes Grundstück ohne vorherige Verständigung des Eigentümers in Anspruch nehmen.
* **Fischfangberechtigte nur zu Fuß (`inanspruchnahme`):** § 23 Abs 2 gibt ihnen das Betreten, nicht das Befahren.

## Nicht modelliert

* Die Verordnung nach § 12 Abs 6 (Form und Inhalt der Erlaubnis, fachliche Eignung, Gleichwertigkeit anderer Prüfungen) und nach § 14 Abs 3.
* § 12 Abs 2 (Ausweis, Alter, Behinderung): `VbgFischG.erlaubnisAbs2Erfuellt`; § 14 Abs 1 Satz 3: `VbgFischG.satz3LaesstGueltig`.
-/

-- Modultabelle: Fischereigesetz §§ 12, 14, 23 (Erlaubnis, Dokumente, Fischerausweis, fremde Grundstücke) | `fischfangGedeckt`, `mussMitfuehren`, `inanspruchnahme`

namespace AustrianLawLean.VbgFischG.Erlaubnis

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Braucht es eine Erlaubnis? (§ 12 Abs 1) -/

/-- Seit diesem Tag gelten § 12 Abs 1 und 5 und § 34 in der gelesenen Fassung (§ 34 Abs 1: rückwirkend).

@nicht-modelliert 20000571/p12/abs2: hier nicht; siehe `VbgFischG.erlaubnisAbs2Erfuellt`.
@nicht-modelliert 20000571/p12/abs6: Verordnungsermächtigung; der Inhalt steht in der Verordnung.
@nicht-modelliert 20000571/p14/abs1/satz3: hier nicht; siehe `VbgFischG.satz3LaesstGueltig`.
@nicht-modelliert 20000571/p14/abs2/satz1: Befreiung von Landesverwaltungsabgaben ohne Voraussetzung, nichts zu prüfen.
@nicht-modelliert 20000571/p14/abs3: Verordnungsermächtigung zu Form und Inhalt des Ausweises.
@nicht-modelliert 20000571/p14/abs4/satz3: Befugnis zur unmittelbaren Befehls- und Zwangsgewalt; ihre Schranken stehen nicht in diesem Gesetz.
@nicht-modelliert 20000571/p14/abs5: Geltung nach dem Bodenseefischereigesetz, das hier nicht modelliert ist. -/
def standErlaubnis : Datum := ⟨2026, 1, 1⟩
/-- Seit diesem Tag gelten § 12 Abs 2 bis 4 und 6 in der gelesenen Fassung. -/
def standInhalt : Datum := ⟨2026, 2, 20⟩
/-- Seit diesem Tag ist § 14 Abs 4 Satz 2 auf physisch ausgestellte Ausweise beschränkt, und § 27 Abs 2 gilt in der gelesenen Fassung. -/
def standNovelle2026 : Datum := ⟨2026, 2, 20⟩
/-- Beginn der Fassung von § 14 Abs 1 bis 4 nach LGBl Nr 80/2016 (Vorfassung, soweit hier gerechnet, gleich). -/
def standAusweis : Datum := ⟨2017, 1, 1⟩

/-- § 12 Abs 1: Ist die Ausübung des Fischfangs in einem Fischereirevier gedeckt? Der Bewirtschafter braucht für den eigenen Fang
keine Erlaubnis; alle anderen brauchen eine, die der Bewirtschafter erteilt hat. `none`: außerhalb eines Fischereireviers regelt § 12
Abs 1 nichts. `true` heißt nur, dass § 12 Abs 1 nicht entgegensteht (Schonzeiten, Fischerausweis und anderes sind nicht geprüft). `none` ebenso vor dem 1. Jänner 2026 (frühere Fassung nicht abgebildet).

@key 20000571/p12/abs1 -/
def fischfangGedeckt (stichtag : Datum) (imRevier istBewirtschafter erlaubnisVomBewirtschafter : Bool) : Option Bool :=
  if Datum.lt stichtag standErlaubnis || !imRevier then none else some (istBewirtschafter || erlaubnisVomBewirtschafter)

example : fischfangGedeckt ⟨2026, 6, 1⟩ true true false = some true ∧ fischfangGedeckt ⟨2026, 6, 1⟩ true false true = some true ∧
    fischfangGedeckt ⟨2026, 6, 1⟩ true false false = some false ∧ fischfangGedeckt ⟨2026, 6, 1⟩ false false false = none ∧
    fischfangGedeckt ⟨2025, 12, 31⟩ true false true = none := by decide

/-- Wer weder Bewirtschafter ist noch dessen Erlaubnis hat, ist im Revier nicht gedeckt. -/
theorem fischfang_ohne_erlaubnis (t : Datum) (h : Datum.lt t standErlaubnis = false) :
    fischfangGedeckt t true false false = some false := by
  simp [fischfangGedeckt, h]

example : fischfangGedeckt ⟨2027, 5, 1⟩ true false false = some false := fischfang_ohne_erlaubnis _ (by decide)

/-! ## Inhalt der Erlaubnis (§ 12 Abs 3) -/

/-- Die sechs Angaben, die die Erlaubnis nach § 12 Abs 3 Satz 1 zu enthalten hat. -/
structure Angaben where
  name : Bool
  geburtsdatum : Bool
  wohnort : Bool
  bewirtschafter : Bool
  zeitraum : Bool
  gebiet : Bool

/-- § 12 Abs 3 und Abs 2 Satz 2: Ist die Erlaubnis inhaltlich vollständig? Gilt sie länger als zwei Wochen (14 Tage, Annahme wie in
`VbgFischG.erlaubnisAbs2Erfuellt`) und wurde sie nach Abs 2 Satz 2 erteilt (Behinderung ohne Ausweis), braucht sie zusätzlich den
Begleitvermerk.

@key 20000571/p12/abs3 -/
def erlaubnisVollstaendig (stichtag : Datum) (a : Angaben) (dauerTage : Nat) (nachSatz2 vermerk : Bool) : Option Bool :=
  if Datum.lt stichtag standInhalt then none else
    some (a.name && a.geburtsdatum && a.wohnort && a.bewirtschafter && a.zeitraum && a.gebiet &&
      (!(decide (14 < dauerTage) && nachSatz2) || vermerk))

def musterAngaben : Angaben := ⟨true, true, true, true, true, true⟩

example : erlaubnisVollstaendig ⟨2026, 3, 1⟩ musterAngaben 15 true false = some false ∧
    erlaubnisVollstaendig ⟨2026, 3, 1⟩ musterAngaben 15 true true = some true ∧
    erlaubnisVollstaendig ⟨2026, 3, 1⟩ musterAngaben 14 true false = some true ∧
    erlaubnisVollstaendig ⟨2026, 3, 1⟩ musterAngaben 15 false false = some true ∧
    erlaubnisVollstaendig ⟨2026, 3, 1⟩ { musterAngaben with gebiet := false } 1 false false = some false ∧
    erlaubnisVollstaendig ⟨2026, 3, 1⟩ { musterAngaben with wohnort := false } 1 false false = some false ∧
    erlaubnisVollstaendig ⟨2026, 2, 20⟩ musterAngaben 1 false false = some true ∧
    erlaubnisVollstaendig ⟨2026, 2, 19⟩ musterAngaben 1 false false = none := by decide

/-- § 12 Abs 4: Die Aufzeichnungen müssen die Angaben des Abs 3 enthalten, und Behörde wie Aufseher ist auf Verlangen Einsicht zu
gewähren. Ob zu den „Angaben“ auch der Begleitvermerk (Abs 3 Satz 2) gehört, sagt der Text nicht eindeutig: Fehlt nur er, ist das
Ergebnis `offen`.

@key 20000571/p12/abs4 -/
def aufzeichnungGenuegt (stichtag : Datum) (eintrag : Angaben) (vermerkNoetig vermerk einsichtBeiVerlangen : Bool) : Option Wertung :=
  if Datum.lt stichtag standInhalt then none else
    some (und (ofBool (eintrag.name && eintrag.geburtsdatum && eintrag.wohnort && eintrag.bewirtschafter && eintrag.zeitraum &&
      eintrag.gebiet && einsichtBeiVerlangen)) (if vermerkNoetig && !vermerk then offen else ja))

example : aufzeichnungGenuegt ⟨2026, 3, 1⟩ musterAngaben false false true = some ja ∧
    aufzeichnungGenuegt ⟨2026, 3, 1⟩ musterAngaben false false false = some nein ∧
    aufzeichnungGenuegt ⟨2026, 3, 1⟩ { musterAngaben with name := false } false false true = some nein ∧
    aufzeichnungGenuegt ⟨2026, 3, 1⟩ musterAngaben true false true = some offen ∧
    aufzeichnungGenuegt ⟨2026, 3, 1⟩ musterAngaben true true true = some ja ∧
    aufzeichnungGenuegt ⟨2026, 2, 19⟩ musterAngaben false false true = none := by decide

/-! ## Was beim Fischen mitzuführen ist (§ 12 Abs 5) -/

/-- Die Dokumente des § 12 Abs 5. -/
inductive Dokument where
  | erlaubnis | lichtbildausweis | fischerausweis
  deriving DecidableEq, Repr

/-- § 12 Abs 5 Satz 1 und 2: Was ist mitzuführen oder abrufbar zu halten? Mit Erlaubnis immer die Erlaubnis; ohne Lichtbild darauf
zusätzlich ein amtlicher Lichtbildausweis; bei einer Erlaubnis für mehr als zwei Wochen der Fischerausweis.

`istBewirtschafter`: Der Bewirtschafter, der den Fischfang selbst ausübt, braucht keine Erlaubnis (Abs 1); zu seinen Dokumenten
sagt Abs 5 nichts (`none`).

`mitVermerk`: die Erlaubnis trägt den Begleitvermerk nach Abs 2 Satz 2. Diese Personen können den Fischerausweis nicht vorweisen;
ob Satz 2 sie dennoch verpflichtet, ist eine Frage des Wortlauts, die das Modell offen lässt (`offen` für den Ausweis).

@key 20000571/p12/abs5/satz1
@key 20000571/p12/abs5/satz2 -/
def mussMitfuehren (stichtag : Datum) (d : Dokument) (istBewirtschafter lichtbildAufErlaubnis mitVermerk : Bool)
    (dauerTage : Nat) : Option Wertung :=
  if Datum.lt stichtag standErlaubnis || istBewirtschafter then none else
    some <| match d with
    | .erlaubnis => ja
    | .lichtbildausweis => ofBool (!lichtbildAufErlaubnis)
    | .fischerausweis => if 14 < dauerTage then (if mitVermerk then offen else ja) else nein

example : mussMitfuehren ⟨2026, 3, 1⟩ .erlaubnis false true false 1 = some ja ∧
    mussMitfuehren ⟨2026, 3, 1⟩ .lichtbildausweis false true false 1 = some nein ∧
    mussMitfuehren ⟨2026, 3, 1⟩ .lichtbildausweis false false false 1 = some ja ∧
    mussMitfuehren ⟨2026, 3, 1⟩ .fischerausweis false false false 14 = some nein ∧
    mussMitfuehren ⟨2026, 3, 1⟩ .fischerausweis false false false 15 = some ja ∧
    mussMitfuehren ⟨2026, 3, 1⟩ .fischerausweis false false true 15 = some offen ∧
    mussMitfuehren ⟨2026, 1, 1⟩ .erlaubnis false true false 1 = some ja ∧
    mussMitfuehren ⟨2025, 12, 31⟩ .erlaubnis false true false 1 = none ∧
    mussMitfuehren ⟨2026, 3, 1⟩ .erlaubnis true false false 365 = none ∧
    mussMitfuehren ⟨2026, 3, 1⟩ .fischerausweis true false false 365 = none := by decide

/-- § 12 Abs 5 Satz 4: Ein mitzuführendes Dokument (`mitzufuehren`, siehe `mussMitfuehren`) ist dem Fischereiaufseher auf Verlangen
vorzuweisen.

@key 20000571/p12/abs5/satz4 -/
def mussVorweisen (verlangt : Bool) (mitzufuehren : Wertung) : Wertung := und (ofBool verlangt) mitzufuehren

example : mussVorweisen true ja = ja ∧ mussVorweisen false ja = nein ∧ mussVorweisen true nein = nein ∧
    mussVorweisen true offen = offen := by decide

/-- § 12 Abs 5 Satz 3: Mit Begleitvermerk darf der Fischfang nur in Begleitung einer zur Ausübung des Fischfangs fachlich geeigneten
Person ausgeübt werden. `none`: ohne Vermerk ordnet Satz 3 keine Begleitung an.

@key 20000571/p12/abs5/satz3 -/
def begleitungErfuellt (stichtag : Datum) (mitVermerk : Bool) (begleiterFachlichGeeignet : Bool) : Option Bool :=
  if Datum.lt stichtag standErlaubnis || !mitVermerk then none else some begleiterFachlichGeeignet

example : begleitungErfuellt ⟨2026, 3, 1⟩ true false = some false ∧ begleitungErfuellt ⟨2026, 3, 1⟩ true true = some true ∧
    begleitungErfuellt ⟨2026, 3, 1⟩ false false = none ∧ begleitungErfuellt ⟨2025, 3, 1⟩ true true = none := by decide

/-- § 34 Abs 2: Schriftlich oder elektronisch, sofern die Verordnung nach § 12 Abs 6 nichts anderes bestimmt. `andereForm`: die
Verordnung bestimmt für die gewählte Form etwas anderes. Eine mündliche Erlaubnis nennt Abs 2 nicht; dort `none`.

@key 20000571/p34/abs2 -/
def formZugelassen (stichtag : Datum) (schriftlichOderElektronisch : Bool) (andereForm : Wertung) : Option Wertung :=
  if Datum.lt stichtag standErlaubnis || !schriftlichOderElektronisch then none else some (nicht andereForm)

example : formZugelassen ⟨2026, 3, 1⟩ true nein = some ja ∧ formZugelassen ⟨2026, 3, 1⟩ true ja = some nein ∧
    formZugelassen ⟨2026, 3, 1⟩ false nein = none ∧ formZugelassen ⟨2025, 3, 1⟩ true nein = none := by decide

/-! ## Fischerausweis (§ 14 und § 32b Abs 2) -/

/-- § 14 Abs 1 Satz 1: Ausstellung durch den Fischereiverband, auf Antrag, an Personen, die die fachliche Eignung nachweisen
können.

@key 20000571/p14/abs1/satz1 -/
def ausweisAuszustellen (stichtag : Datum) (antrag : Bool) (eignungNachgewiesen : Wertung) : Option Wertung :=
  if Datum.lt stichtag standAusweis then none else some (und (ofBool antrag) eignungNachgewiesen)

example : ausweisAuszustellen ⟨2026, 3, 1⟩ true ja = some ja ∧ ausweisAuszustellen ⟨2026, 3, 1⟩ false ja = some nein ∧
    ausweisAuszustellen ⟨2026, 3, 1⟩ true offen = some offen ∧ ausweisAuszustellen ⟨2017, 1, 1⟩ true nein = some nein ∧
    ausweisAuszustellen ⟨2016, 12, 31⟩ true ja = none := by decide

/-- § 14 Abs 1 Satz 2: Der Ausweis trägt den Zusatz, wenn er für eine Person unter 16 oder für eine Person mit Behinderung
(§ 12 Abs 6 lit b) ausgestellt ist. Am 16. Geburtstag gehen die Vollendungsregeln auseinander (`Fischerei.unterBisVollendet`).

@key 20000571/p14/abs1/satz2 -/
def zusatzNoetig (geburt ausstellung : Datum) (behinderungLitB : Bool) : Option Wertung :=
  if Datum.lt ausstellung standAusweis || Datum.lt ausstellung geburt then none else
    some (oder (ofBool behinderungLitB) (Fischerei.unterBisVollendet geburt ausstellung 16))

example : zusatzNoetig ⟨2010, 3, 1⟩ ⟨2026, 2, 28⟩ false = some ja ∧ zusatzNoetig ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ false = some offen ∧
    zusatzNoetig ⟨2010, 3, 1⟩ ⟨2026, 3, 2⟩ false = some nein ∧ zusatzNoetig ⟨1990, 3, 1⟩ ⟨2026, 3, 1⟩ true = some ja ∧
    zusatzNoetig ⟨2005, 3, 1⟩ ⟨2016, 12, 31⟩ false = none ∧
    zusatzNoetig ⟨2030, 1, 1⟩ ⟨2026, 1, 1⟩ false = none := by decide

/-- § 14 Abs 2 Satz 3: Höchstbetrag des Kostenersatzes in Cent (nicht gerundet) nach einer Kette von Indexänderungen. Jeder Eintrag
ist die durchschnittliche Änderung des Lebenshaltungskostenindex im zweitvorangegangenen Jahr in Zehntelprozent, der erste für 2018,
dann je Jahr einer. 2017 gilt der Ausgangsbetrag von 20 Euro. Fällt der Index in einem Jahr, ist offen, ob der Betrag sinkt (das
Gesetz sagt, der Betrag „erhöht sich“): `none`.

@key 20000571/p14/abs2/satz2
@key 20000571/p14/abs2/satz3 -/
def hoechstbetragCent : List Int → Option Rat
  | [] => some 2000
  | p :: ps => if p < 0 then none else (hoechstbetragCent ps).map (· * ((1000 + p : Int) : Rat) / 1000)

example : hoechstbetragCent [] = some 2000 := by decide
example : hoechstbetragCent [20] = some 2040 := by decide +kernel
example : hoechstbetragCent [20, 30] = some (10506 / 5) := by decide +kernel
example : hoechstbetragCent [-10] = none := by decide
example : hoechstbetragCent [20, -10] = none := by decide +kernel

/-- § 14 Abs 2: Ist der verlangte Betrag zulässig? Die leere Liste heißt: keine Indexänderung seit dem Ausgangsbetrag; ohne die
Änderungen bis zum Tag der Einhebung ist das kein Höchstbetrag von heute. Verwaltungsabgaben des Landes sind nicht zu entrichten (Satz 1); der Verband darf
einen Kostenersatz bis zum Höchstbetrag einheben (Satz 2 und 3). `indexaenderungen` wie bei `hoechstbetragCent`. -/
def kostenersatzZulaessig (betragCent : Nat) (indexaenderungen : List Int) : Option Bool :=
  (hoechstbetragCent indexaenderungen).map fun h => decide (((betragCent : Int) : Rat) ≤ h)

example : kostenersatzZulaessig 2000 [] = some true ∧ kostenersatzZulaessig 2001 [] = some false ∧
    kostenersatzZulaessig 2040 [20] = some true ∧ kostenersatzZulaessig 2041 [20] = some false ∧
    kostenersatzZulaessig 2000 [-1] = none := by decide +kernel

/-- § 14 Abs 4 Satz 1: Die Behörde hat den Ausweis mit Bescheid zu entziehen, wenn die Voraussetzungen für die Ausstellung
nachträglich weggefallen sind. Ausgenommen ist der Fall des Abs 1 letzter Satz: Dort verliert der Ausweis seine Gültigkeit von selbst
(`VbgFischG.satz3LaesstGueltig`), ein Entzugsbescheid ist nicht vorgesehen.

@key 20000571/p14/abs4/satz1 -/
def mitBescheidZuEntziehen (stichtag : Datum) (weggefallen : Wertung) (nurAblaufNachAbs1 : Bool) : Option Wertung :=
  if Datum.lt stichtag standAusweis then none else some (if nurAblaufNachAbs1 then nein else weggefallen)

example : mitBescheidZuEntziehen ⟨2026, 3, 1⟩ ja false = some ja ∧ mitBescheidZuEntziehen ⟨2026, 3, 1⟩ ja true = some nein ∧
    mitBescheidZuEntziehen ⟨2026, 3, 1⟩ nein false = some nein ∧ mitBescheidZuEntziehen ⟨2026, 3, 1⟩ offen false = some offen ∧
    mitBescheidZuEntziehen ⟨2016, 3, 1⟩ ja false = none := by decide

/-- § 14 Abs 4 Satz 2: Nach dem Entzug ist der Ausweis unverzüglich zurückzustellen; seit 20. Februar 2026 nur ein physisch
ausgestellter, davor nach dem Wortlaut jeder. `tag`: Tag des Entzugs.

@key 20000571/p14/abs4/satz2 -/
def zurueckzustellen (stichtag : Datum) (entzogen physisch : Bool) : Option Bool :=
  if Datum.lt stichtag standAusweis then none else
    some (entzogen && (physisch || Datum.lt stichtag standNovelle2026))

example : zurueckzustellen ⟨2026, 3, 1⟩ true true = some true ∧ zurueckzustellen ⟨2026, 2, 20⟩ true false = some false ∧
    zurueckzustellen ⟨2026, 2, 19⟩ true false = some true ∧ zurueckzustellen ⟨2026, 3, 1⟩ false true = some false ∧
    zurueckzustellen ⟨2016, 3, 1⟩ true true = none := by decide

/-- Die für den Entzug örtlich zuständige Bezirkshauptmannschaft. -/
inductive EntzugsBehoerde where
  | bregenz
  deriving DecidableEq, Repr

/-- § 27 Abs 2 Satz 2: Ohne Hauptwohnsitz in Vorarlberg ist für den Entzug die Bezirkshauptmannschaft Bregenz zuständig. `none`: für
Personen mit Hauptwohnsitz im Land nennt das Gesetz keine bestimmte Bezirkshauptmannschaft; ebenso vor dem 20. Februar 2026
(Vorfassung nicht gelesen).

@key 20000571/p27/abs2/satz2 -/
def entzugsBehoerde (stichtag : Datum) (hauptwohnsitzInVorarlberg : Bool) : Option EntzugsBehoerde :=
  if Datum.lt stichtag standNovelle2026 || hauptwohnsitzInVorarlberg then none else some .bregenz

example : entzugsBehoerde ⟨2026, 3, 1⟩ false = some .bregenz ∧ entzugsBehoerde ⟨2026, 3, 1⟩ true = none ∧
    entzugsBehoerde ⟨2026, 2, 19⟩ false = none := by decide

/-- § 32b Abs 2: Ein vor dem 1. Jänner 2022 ausgestellter Ausweis einer Person, die die fachliche Eignung nach § 13 Abs 3 (alte
Zählung) nachgewiesen hatte, gilt weiterhin als Nachweis der fachlichen Eignung zur Ausübung des Fischfangs. `abgelaufen`: Der
Ausweis hat seine Gültigkeit nach § 14 Abs 1 letzter Satz verloren; ob er dann noch als Nachweis gilt, sagt § 32b nicht (`none`). `entzogen`: nach § 14 Abs 4 entzogen; auch dafür sagt § 32b nichts (`none`).
`none` auch, wenn die Regel den Ausweis nicht erfasst.

@key 20000571/p32b/abs2
@nicht-modelliert 20000571/p32b/abs1: Inkrafttreten der Novelle und Verordnungserlassung.
@nicht-modelliert 20000571/p34/abs1: Inkrafttreten; als Stichtag `standErlaubnis` verwendet. -/
def altausweisGiltAlsNachweis (ausstellung : Datum) (eignungNachAltemAbs3 abgelaufen entzogen : Bool) : Option Bool :=
  if Datum.lt ausstellung ⟨2022, 1, 1⟩ && eignungNachAltemAbs3 && !abgelaufen && !entzogen then some true else none

example : altausweisGiltAlsNachweis ⟨2021, 12, 31⟩ true false false = some true ∧
    altausweisGiltAlsNachweis ⟨2022, 1, 1⟩ true false false = none ∧ altausweisGiltAlsNachweis ⟨2018, 5, 1⟩ true true false = none ∧
    altausweisGiltAlsNachweis ⟨2015, 5, 1⟩ false false false = none ∧
    altausweisGiltAlsNachweis ⟨2018, 5, 1⟩ true false true = none := by decide

/-! ## Fremde Grundstücke und Anlagen (§ 23) -/

/-- Wer das fremde Grundstück in Anspruch nehmen will. -/
inductive Wer where
  | bewirtschafter
  | fischfangberechtigte
  deriving DecidableEq, Repr

/-- Die Art der Inanspruchnahme. -/
inductive Art where
  | betreten | befahren | benuetzen
  deriving DecidableEq, Repr

/-- Die Umstände. `erforderlich`: Abs 1, die Tätigkeit ist für die Ausübung der Fischerei erforderlich, bzw. Abs 2, der Zutritt dient
der Ausübung des Fischfangs. `sonstNichtZumutbar`: Abs 1, sonst nicht oder nur mit unverhältnismäßig großem Aufwand durchführbar; bei
Abs 2, das Gewässer ist auf einem jedermann zugänglichen Weg nicht oder nur auf unzumutbar langem Umweg erreichbar.
`imNotwendigenAusmass`: Abs 1 und 2. -/
structure Lage where
  erforderlich : Wertung
  sonstNichtZumutbar : Wertung
  imNotwendigenAusmass : Wertung
  /-- Abs 3 Satz 2: unter möglichster Schonung der Interessen der Eigentümer. -/
  schonend : Wertung
  eingefriedet : Bool
  verstaendigt : Bool

/-- § 23 Abs 1 bis 3: Darf die Person das fremde Grundstück so in Anspruch nehmen? Der Bewirtschafter darf betreten, befahren und
benützen (Abs 1); Fischfangberechtigte dürfen nach Abs 2 nur betreten. Eingefriedete Grundstücke erst nach Verständigung des
Eigentümers (Abs 3). Der Eigentümer hat eine zulässige Inanspruchnahme zu dulden. `none`: Für das Befahren und Benützen durch
Fischfangberechtigte gibt § 23 kein Recht (ein anderer Titel, etwa die Zustimmung, bleibt möglich); ebenso vor dem 1. Jänner 2001.

@key 20000571/p23/abs1
@key 20000571/p23/abs2
@key 20000571/p23/abs3 -/
def inanspruchnahme (stichtag : Datum) (w : Wer) (a : Art) (l : Lage) : Option Wertung :=
  if Datum.lt stichtag ⟨2001, 1, 1⟩ || (w == .fischfangberechtigte && a != .betreten) then none else
    some (und (und l.erforderlich l.sonstNichtZumutbar)
      (und l.imNotwendigenAusmass (und l.schonend (ofBool (!l.eingefriedet || l.verstaendigt)))))

def musterLage : Lage := ⟨ja, ja, ja, ja, false, false⟩

example : inanspruchnahme ⟨2026, 3, 1⟩ .bewirtschafter .befahren musterLage = some ja ∧
    inanspruchnahme ⟨2026, 3, 1⟩ .fischfangberechtigte .betreten musterLage = some ja ∧
    inanspruchnahme ⟨2026, 3, 1⟩ .fischfangberechtigte .befahren musterLage = none ∧
    inanspruchnahme ⟨2026, 3, 1⟩ .fischfangberechtigte .benuetzen musterLage = none ∧
    inanspruchnahme ⟨2026, 3, 1⟩ .fischfangberechtigte .betreten { musterLage with eingefriedet := true } = some nein ∧
    inanspruchnahme ⟨2026, 3, 1⟩ .fischfangberechtigte .betreten
      { musterLage with eingefriedet := true, verstaendigt := true } = some ja ∧
    inanspruchnahme ⟨2026, 3, 1⟩ .fischfangberechtigte .betreten { musterLage with sonstNichtZumutbar := nein } = some nein ∧
    inanspruchnahme ⟨2026, 3, 1⟩ .bewirtschafter .betreten { musterLage with schonend := nein } = some nein ∧
    inanspruchnahme ⟨2001, 1, 1⟩ .bewirtschafter .betreten { musterLage with erforderlich := offen } = some offen ∧
    inanspruchnahme ⟨2000, 12, 31⟩ .bewirtschafter .betreten musterLage = none := by decide

/-- Nach § 23 darf ein eingefriedetes Grundstück ohne Verständigung nicht in Anspruch genommen werden, gleich wie dringend. -/
theorem eingefriedet_ohne_verstaendigung (t : Datum) (w : Wer) (a : Art) (l : Lage) (h : l.eingefriedet = true)
    (hv : l.verstaendigt = false) (r : Wertung) (e : inanspruchnahme t w a l = some r) : r = nein := by
  unfold inanspruchnahme at e
  split at e
  · simp at e
  · simp only [h, hv, Bool.not_true, Bool.or_self, ofBool, Option.some.injEq] at e
    subst e
    cases l.erforderlich <;> cases l.sonstNichtZumutbar <;> cases l.imNotwendigenAusmass <;> cases l.schonend <;> rfl

example : ∀ r, inanspruchnahme ⟨2026, 3, 1⟩ .bewirtschafter .betreten { musterLage with eingefriedet := true } = some r →
    r = nein := fun r e => eingefriedet_ohne_verstaendigung _ _ _ _ rfl rfl r e

/-- § 23 Abs 4: Verweigert der Eigentümer die Inanspruchnahme, entscheidet die Behörde mit Bescheid über Zulässigkeit und Umfang.
Solange es keinen Bescheid gibt, ist offen, ob die Person gegen den Widerspruch handeln darf (Lesart); mit Bescheid gilt dieser.

@key 20000571/p23/abs4 -/
def beiVerweigerung (gesetzlich : Wertung) (bescheid : Option Bool) : Wertung :=
  match bescheid with
  | some b => ofBool b
  | none => und gesetzlich offen

example : beiVerweigerung ja none = offen ∧ beiVerweigerung nein none = nein ∧ beiVerweigerung nein (some true) = ja ∧
    beiVerweigerung ja (some false) = nein := by decide

end AustrianLawLean.VbgFischG.Erlaubnis
