import AustrianLawLean.SchBG.Anspruch

/-!
# Schülerbeihilfe: Schulbegriff, Semesterformen, außerordentliche Schüler (§ 1b SchBG, § 9 Abs 1 SchBG)

Fassung: RIS, Schülerbeihilfengesetz 1983, BGBl. Nr. 455/1983 (Gesetzesnummer `10009531`), Art. II § 1b
(`NOR40197035`, in dieser Fassung seit 16. September 2017) und § 9 (`NOR40247490`).

Zitate:
* **§ 1b Abs 1 SchBG:** „Als Polytechnische Schulen, Sonderschulen, mittlere Schulen und höhere Schulen im Sinne dieses
  Bundesgesetzes gelten 1. die entsprechenden öffentlichen oder mit dem Öffentlichkeitsrecht ausgestatteten Schulen
  einer im Schulorganisationsgesetz, BGBl. Nr. 242/1962, oder im Land- und forstwirtschaftlichen Bundesschulgesetz,
  BGBl. Nr. 175/1966, geregelten Schulart einschließlich der Sonderformen der mittleren und höheren Schulen, 2. die
  öffentlichen oder mit dem Öffentlichkeitsrecht ausgestatteten land- und forstwirtschaftlichen Fachschulen im Sinne
  des Art. 14a Abs. 2 lit. c des Bundes-Verfassungsgesetzes und des Bundesgesetzes betreffend die Grundsätze für
  land- und forstwirtschaftliche Fachschulen, BGBl. Nr. 320/1975, 3. die Forstfachschulen im Sinne des Forstgesetzes 1975,
  BGBl. Nr. 440, 4. die öffentlichen oder mit dem Öffentlichkeitsrecht ausgestatteten Schulen im Sinne des
  Bundesgesetzes über Schulen zur Ausbildung von Bewegungserziehern und Sportlehrern, BGBl. Nr. 140/1974, 5. die den
  mittleren und höheren Schulen vergleichbaren mit dem Öffentlichkeitsrecht ausgestatteten Privatschulen mit
  Organisationsstatut (§ 14 Abs. 2 des Privatschulgesetzes, BGBl. Nr. 244/1962), jeweils unter der Voraussetzung, dass
  sie entweder in einem Unterrichtsjahr mindestens acht Monate mit mindestens 30 Wochenstunden oder in mehreren
  Unterrichtsjahren insgesamt mindestens 1 200 Unterrichtsstunden, hievon in jedem vollen Unterrichtsjahr jedoch
  mindestens 500 Unterrichtsstunden, in den Pflichtgegenständen umfassen.“
* **§ 1b Abs 2 SchBG:** „Wenn für eine Privatschule 1. erstmals um das Öffentlichkeitsrecht angesucht wurde oder 2. im
  vorangegangenen Schuljahr das Öffentlichkeitsrecht verliehen und nicht gemäß § 16 Abs. 1 des Privatschulgesetzes
  entzogen worden ist sowie für das laufende Schuljahr um die Verleihung des Öffentlichkeitsrechtes angesucht wurde, ist
  sie bei der Anwendung dieses Bundesgesetzes so zu behandeln, als ob das Öffentlichkeitsrecht bereits verliehen wäre.“
* **§ 1b Abs 3 bis 3b SchBG:** „Sofern in diesem Bundesgesetz von Schülern die Rede ist, sind darunter auch Studierende
  an in Semester gegliederten Sonderformen zu verstehen.“ „An in Semester gegliederten Schulen (Schularten,
  Schulformen) entspricht ein Semester einer Schulstufe im Sinne dieses Bundesgesetzes.“ „An in Semester gegliederten
  Sonderformen mit modularer Unterrichtsorganisation entsprechen Module über Pflichtgegenstände und verbindliche Übungen
  in einem Gesamtausmaß, wie es der durchschnittlichen Gesamtwochenstundenzahl von Pflichtgegenständen und
  verbindlichen Übungen eines Semesters der Ausbildung entspricht, einer Schulstufe im Sinne dieses Bundesgesetzes.“
* **§ 1b Abs 4 SchBG:** „Schüler, die nur wegen mangelnder Kenntnis der Unterrichtssprache (§ 3 Abs. 1 lit. b des
  Schulunterrichtsgesetzes, BGBl. Nr. 472/1986, oder gleichartige Bestimmung) oder wegen Zulassung zur Ablegung einer
  Einstufungsprüfung (§ 3 Abs. 6 des Schulunterrichtsgesetzes oder gleichartige Bestimmung) oder wegen der Zulassung zur
  Ablegung einer Aufnahmsprüfung (§ 29 Abs. 5 des Schulunterrichtsgesetzes oder gleichartige Bestimmung) als
  außerordentliche Schüler aufgenommen wurden, sind ordentlichen Schülern gleichgestellt.“
* **§ 9 Abs 1 SchBG:** „Schulbeihilfe gebührt nach Maßgabe dieses Bundesgesetzes für den Besuch einer mittleren oder
  höheren Schule ab der 10. Schulstufe oder von in Semester gegliederten Sonderformen als ordentlicher Schüler oder einer
  Schule für medizinische Assistenzberufe im Rahmen einer Ausbildung in der medizinischen Fachassistenz.“

## Geltungsbeginn

§ 1b ist in der Fassung seit 16. September 2017 gerechnet (`giltAlsSchule` gibt für frühere Tage `none`). Die
Funktionen zu den Semester-Sonderformen haben keinen Stichtag und beschreiben nur die modellierte Fassung (§ 9 seit
1. September 2022, § 1b seit 16. September 2017).

## Rechtsprechung

Abfragen am 28. Dezember 2026 über die RIS-Webseite, Volltextsuche: VwGH ‚Schülerbeihilfengesetz Semester‘ 2 Treffer
(2011/10/0175 betrifft die Studienbeihilfe und sagt zum SchBG nichts; 96/10/0108 ist in `SchBG/Anspruch.lean` und
`SchUG/Wiederholen.lean` angeführt), BVwG ‚Schulbeihilfe Semester Sonderform‘ 7 Treffer. Von den BVwG-Treffern ist nur die
Liste gelesen; sie sind in anderen Modulen zum SchBG angeführt. Ob eine davon § 1b oder die Schulstufengrenze für
Semester-Sonderformen auslegt, ist nicht geprüft. Die Suche nach der Norm ‚SchBeihG 1983 §1b‘ (BVwG) liefert einen
Treffer: BVwG W128 2235160-2, 10. 11. 2020, mit § 1b Abs 3b (in `SchBG/Hoehe.lean` angeführt). Ob die Entscheidung zur
Schulstufe etwas sagt, ist nicht geprüft.

## Befunde

* **Eine Schule unter dem Stundenmaß ist keine Schule im Sinn des Gesetzes (`zu_wenige_stunden`).** Auch eine öffentliche
  Schule einer gesetzlich geregelten Schulart zählt nur, wenn sie das Stundenmaß des § 1b Abs 1 erreicht.
* **Semester-Sonderformen brauchen keine 10. Schulstufe (`semesterform_ohne_schulstufe`).** Der Wortlaut des § 9 Abs 1
  nennt sie neben der „10. Schulstufe“ eigens.

## Lesarten

* Der Schlussteil des § 1b Abs 1 („jeweils unter der Voraussetzung …“) gilt für alle fünf Ziffern, auch für die
  Forstfachschulen (Z 3), für die der Text kein Öffentlichkeitsrecht verlangt.
* § 9 Abs 1: „ab der 10. Schulstufe“ gehört nur zur „mittleren oder höheren Schule“, nicht zu den „in Semester
  gegliederten Sonderformen“, die mit „oder von“ eigens genannt sind. Andere Lesart: Die Grenze gilt auch für sie, ein
  Semester ist eine Schulstufe (§ 1b Abs 3a).
* § 1b Abs 4 „nur wegen“: Alle Gründe, aus denen jemand als außerordentlicher Schüler aufgenommen wurde, gehören zu den
  drei genannten.
* § 1b Abs 3b: Ein ganzzahliges Vielfaches der durchschnittlichen Wochenstundenzahl entspricht ebenso vielen
  Schulstufen (**Anwendung**).

## Nicht modelliert

* Schulversuche zur neuen Oberstufe (§ 23b): Für sie gilt das Gesetz in der Fassung BGBl. I Nr. 9/2012; die Antworten
  dieses Moduls sind dafür nicht geprüft.
* Wann eine Privatschule den mittleren und höheren Schulen „vergleichbar“ ist (Z 5): Wertung des Aufrufers.
* Ob ein Aufnahmegrund nach einer anderen Vorschrift „gleichartig“ ist (Abs 4): Eingabe.
* § 1b Abs 3b Satz 2: Die Über- oder Unterschreitung der durchschnittlichen Wochenstundenzahl „bildet die Grundlage für
  das prozentuelle Ausmaß“; eine Rechenformel nennt der Text nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1b, § 9 Abs 1 SchBG | `zu_wenige_stunden`, `fiktion_privatschule`, `semesterform_ohne_schulstufe`

namespace AustrianLawLean.SchBG.Schulbegriff

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SchBG.Anspruch (ausBool Schulart schuleFuerSchulbeihilfe schuleFuerHeimbeihilfe)

/-! ## Schultyp und Öffentlichkeitsrecht (§ 1b Abs 1 Z 1 bis 5, Abs 2) -/

/-- Die Schultypen des § 1b Abs 1. -/
inductive Typ where
  /-- Z 1: Schulart nach dem SchOG oder dem Land- und forstwirtschaftlichen Bundesschulgesetz, samt Sonderformen. -/
  | gesetzlicheSchulart
  /-- Z 2: land- und forstwirtschaftliche Fachschule. -/
  | luFFachschule
  /-- Z 3: Forstfachschule nach dem Forstgesetz 1975. -/
  | forstfachschule
  /-- Z 4: Schule zur Ausbildung von Bewegungserziehern und Sportlehrern. -/
  | sportlehrerschule
  /-- Z 5: Privatschule mit Organisationsstatut; ob sie mittleren und höheren Schulen „vergleichbar“ ist, ist eine
      Wertung. -/
  | statutschule (vergleichbar : Wertung)
  /-- keine der Z 1 bis 5 -/
  | sonstige
  deriving DecidableEq, Repr

/-- Rechtsstellung nach § 1b Abs 1 und 2. -/
inductive Status where
  /-- öffentliche Schule -/
  | oeffentlich
  /-- Privatschule mit Öffentlichkeitsrecht -/
  | oeffentlichkeitsrecht
  /-- Privatschule ohne verliehenes Recht: die Tatsachen des Abs 2. -/
  | privat (erstmalsAngesucht vorjahrVerliehen vorjahrEntzogen heuerAngesucht : Bool)
  deriving DecidableEq, Repr

/-- § 1b Abs 2: Die Schule ist öffentlich, hat das Öffentlichkeitsrecht oder ist so zu behandeln, als ob es verliehen
    wäre (Z 1: erstmals angesucht; Z 2: im Vorjahr verliehen, nicht entzogen und heuer angesucht). -/
def alsOeffentlich : Status → Bool
  | .oeffentlich => true
  | .oeffentlichkeitsrecht => true
  | .privat erstmals vorjahr entzogen heuer => erstmals || (vorjahr && !entzogen && heuer)

/-- **Satz:** Wer erstmals um das Öffentlichkeitsrecht ansucht, ist so zu behandeln, gleich was im Vorjahr war
    (§ 1b Abs 2 Z 1). -/
theorem erstmals_genuegt (vorjahr entzogen heuer : Bool) :
    alsOeffentlich (.privat true vorjahr entzogen heuer) = true := rfl

/-- **Satz (§ 1b Abs 2 Z 2):** Ohne erstmaliges Ansuchen zählt das Vorjahresrecht nur, wenn es nicht entzogen wurde und
    für das laufende Schuljahr angesucht wurde. -/
theorem vorjahr_braucht_beides (vorjahr entzogen heuer : Bool) :
    alsOeffentlich (.privat false vorjahr entzogen heuer) = (vorjahr && !entzogen && heuer) := rfl

/-- **Beispiel (beide Seiten):** Vorjahr verliehen und heuer angesucht: ja; entzogen oder nicht angesucht: nein. -/
theorem fiktion_privatschule :
    alsOeffentlich (.privat false true false true) = true ∧ alsOeffentlich (.privat false true true true) = false ∧
    alsOeffentlich (.privat false true false false) = false ∧
    alsOeffentlich (.privat false false false true) = false := by decide

/-! ## Stundenmaß (§ 1b Abs 1, Schlussteil) -/

/-- Umfang des Unterrichts in den Pflichtgegenständen. -/
inductive Umfang where
  /-- Ausbildung in einem Unterrichtsjahr: Monate und Wochenstunden. -/
  | einJahr (monate wochenstunden : Nat)
  /-- Ausbildung über Unterrichtsjahre hinweg: Unterrichtsstunden je vollem und je nicht vollem Unterrichtsjahr. -/
  | mehrJahre (volle nichtVolle : List Nat)
  deriving DecidableEq, Repr

/-- § 1b Abs 1: „entweder in einem Unterrichtsjahr mindestens acht Monate mit mindestens 30 Wochenstunden oder in
    mehreren Unterrichtsjahren insgesamt mindestens 1 200 Unterrichtsstunden, hievon in jedem vollen Unterrichtsjahr
    jedoch mindestens 500 Unterrichtsstunden“. -/
def genugStunden : Umfang → Bool
  | .einJahr monate wst => 8 ≤ monate && 30 ≤ wst
  | .mehrJahre v n => 2 ≤ v.length + n.length && 1200 ≤ v.sum + n.sum && v.all (500 ≤ ·)

/-- Grenzen für ein Unterrichtsjahr, beidseitig. -/
theorem ein_jahr_grenzen :
    genugStunden (.einJahr 8 30) = true ∧ genugStunden (.einJahr 7 30) = false ∧
    genugStunden (.einJahr 8 29) = false := by decide

/-- Grenzen für mehrere Unterrichtsjahre, beidseitig: insgesamt 1 200 und je volles Jahr 500 Stunden. -/
theorem mehr_jahre_grenzen :
    genugStunden (.mehrJahre [600, 600] []) = true ∧ genugStunden (.mehrJahre [600, 599] []) = false ∧
    genugStunden (.mehrJahre [700, 500] []) = true ∧ genugStunden (.mehrJahre [701, 499] []) = false ∧
    genugStunden (.mehrJahre [500, 500] [200]) = true ∧ genugStunden (.mehrJahre [1200] []) = false ∧
    genugStunden (.mehrJahre [] [1200]) = false ∧ genugStunden (.mehrJahre [] [600, 600]) = true := by decide

/-- **Satz:** Für jede mehrjährige Ausbildung gilt: Liegt ein volles Unterrichtsjahr unter 500 Stunden, genügt keine
    Gesamtzahl. -/
theorem volles_jahr_unter_500 (v nv : List Nat) (n : Nat) (h : n ∈ v) (hn : n < 500) :
    genugStunden (.mehrJahre v nv) = false := by
  have : v.all (500 ≤ ·) = false := by
    rw [List.all_eq_false]
    exact ⟨n, h, by simp; omega⟩
  simp only [genugStunden, this, Bool.and_false]

example : genugStunden (.mehrJahre [5000, 400] []) = false :=
  volles_jahr_unter_500 [5000, 400] [] 400 (by simp) (by omega)

/-- **Satz:** Ein einziges Unterrichtsjahr ist nie „mehrere“, gleich wie viele Stunden es hat (§ 1b Abs 1). -/
theorem ein_jahr_ist_nicht_mehrere (n : Nat) :
    genugStunden (.mehrJahre [n] []) = false ∧ genugStunden (.mehrJahre [] [n]) = false := by
  simp [genugStunden]

example : genugStunden (.mehrJahre [9999] []) = false := (ein_jahr_ist_nicht_mehrere 9999).1

/-! ## Schule im Sinn des Gesetzes (§ 1b Abs 1 und 2) -/

/-- Angaben zu einer Schule. -/
structure Schule where
  typ : Typ
  status : Status
  umfang : Umfang
  deriving DecidableEq, Repr

/-- Ob Typ und Rechtsstellung zu den Z 1 bis 5 gehören. Z 3 nennt kein Öffentlichkeitsrecht; Z 5 verlangt
    Organisationsstatut (im Typ) und Öffentlichkeitsrecht (samt Abs 2), keine öffentliche Schule. -/
def typErfasst : Typ → Status → Wertung
  | .gesetzlicheSchulart, s | .luFFachschule, s | .sportlehrerschule, s => ausBool (alsOeffentlich s)
  | .forstfachschule, _ => .ja
  | .statutschule v, s => Wertung.und v (ausBool (alsOeffentlich s && s != .oeffentlich))
  | .sonstige, _ => .nein

/-- Beginn der heutigen Fassung des § 1b (BGBl. I Nr. 138/2017). -/
def fassungAb : Datum := ⟨2017, 9, 16⟩

/-- § 1b Abs 1 und 2 am `stichtag`: Gilt die Schule als Polytechnische Schule, Sonderschule, mittlere oder höhere Schule?
    `none` vor der hier modellierten Fassung. -/
def giltAlsSchule (stichtag : Datum) (s : Schule) : Option Wertung :=
  if Datum.lt stichtag fassungAb then none
  else some (Wertung.und (typErfasst s.typ s.status) (ausBool (genugStunden s.umfang)))

/-- **Satz:** Für jede Schule gilt an jedem Tag ab dem 16. September 2017: Fehlen die Stunden, gilt sie nicht als
    Schule, auch wenn die Vergleichbarkeit offen ist. -/
theorem zu_wenige_stunden (t : Datum) (s : Schule) (ht : Datum.lt t fassungAb = false)
    (h : genugStunden s.umfang = false) : giltAlsSchule t s = some .nein := by
  have : ∀ w : Wertung, Wertung.und w (ausBool false) = .nein := by intro w; cases w <;> rfl
  simp only [giltAlsSchule, ht, Bool.false_eq_true, ite_false, h, this]

/-- Beispiel: öffentliche Handelsschule mit 2 mal 600 Stunden; vor dem 16. September 2017 nicht gerechnet. -/
def has : Schule := ⟨.gesetzlicheSchulart, .oeffentlich, .mehrJahre [600, 600] []⟩

/-- Jeder Ausgang von `giltAlsSchule`. -/
theorem schule_ausgaenge :
    giltAlsSchule ⟨2026, 9, 1⟩ has = some .ja ∧
    giltAlsSchule ⟨2026, 9, 1⟩ { has with status := .privat false false false false } = some .nein ∧
    giltAlsSchule ⟨2026, 9, 1⟩ { has with typ := .statutschule .offen, status := .oeffentlichkeitsrecht } =
      some .offen ∧
    giltAlsSchule ⟨2026, 9, 1⟩ { has with typ := .statutschule .ja, status := .oeffentlich } = some .nein ∧
    giltAlsSchule ⟨2026, 9, 1⟩ { has with typ := .forstfachschule, status := .privat false false false false } =
      some .ja ∧
    giltAlsSchule ⟨2026, 9, 1⟩ { has with typ := .sonstige } = some .nein ∧
    giltAlsSchule ⟨2026, 9, 1⟩ { has with umfang := .einJahr 10 29 } = some .nein ∧
    giltAlsSchule ⟨2017, 9, 15⟩ has = none ∧ giltAlsSchule ⟨2017, 9, 16⟩ has = some .ja := by decide

/-! ## Außerordentliche Schüler (§ 1b Abs 4) -/

/-- Grund der Aufnahme als außerordentlicher Schüler. -/
inductive Aufnahmegrund where
  /-- mangelnde Kenntnis der Unterrichtssprache (§ 3 Abs 1 lit b SchUG oder gleichartige Bestimmung) -/
  | unterrichtssprache
  /-- Zulassung zur Einstufungsprüfung (§ 3 Abs 6 SchUG oder gleichartige Bestimmung) -/
  | einstufungspruefung
  /-- Zulassung zur Aufnahmsprüfung (§ 29 Abs 5 SchUG oder gleichartige Bestimmung) -/
  | aufnahmspruefung
  /-- ein anderer Grund -/
  | anderer
  deriving DecidableEq, Repr

/-- Die Stellung an der Schule. -/
inductive Schuelerstatus where
  | ordentlich
  /-- außerordentlich, mit allen Gründen der Aufnahme (mindestens einem) -/
  | ausserordentlich (ersterGrund : Aufnahmegrund) (weitere : List Aufnahmegrund)
  deriving DecidableEq, Repr

/-- § 1b Abs 4: Zählt der Schüler wie ein ordentlicher Schüler? „nur wegen“: jeder Grund der Aufnahme ist einer der drei
    genannten (Lesart). -/
def wieOrdentlich : Schuelerstatus → Bool
  | .ordentlich => true
  | .ausserordentlich g gs => (g :: gs).all (· != .anderer)

/-- **Satz:** Für jede Liste von Gründen gilt: Ein anderer Grund neben den genannten nimmt die Gleichstellung. -/
theorem anderer_grund_schadet (g : Aufnahmegrund) (gs : List Aufnahmegrund) (h : .anderer ∈ g :: gs) :
    wieOrdentlich (.ausserordentlich g gs) = false := by
  simp only [wieOrdentlich]
  rw [List.all_eq_false]
  exact ⟨.anderer, h, by simp⟩

example : wieOrdentlich (.ausserordentlich .unterrichtssprache [.anderer]) = false :=
  anderer_grund_schadet _ _ (by simp)

/-- Beispiele: Deutschkenntnisse allein oder mit Aufnahmsprüfung: gleichgestellt; anderer Grund: nicht. -/
theorem ausserordentlich_ausgaenge :
    wieOrdentlich (.ausserordentlich .unterrichtssprache []) = true ∧
    wieOrdentlich (.ausserordentlich .einstufungspruefung [.aufnahmspruefung]) = true ∧
    wieOrdentlich (.ausserordentlich .anderer []) = false ∧ wieOrdentlich .ordentlich = true := by decide

/-! ## Semester-Sonderformen (§ 1b Abs 3a und 3b, § 9 Abs 1, § 11 Abs 1) -/

/-- § 1b Abs 3b: Module über Pflichtgegenstände und verbindliche Übungen im Gesamtausmaß der durchschnittlichen
    Wochenstundenzahl eines Semesters entsprechen einer Schulstufe. `none`, wenn das Ausmaß kein ganzes Vielfaches ist
    (nicht geregelt) oder der Durchschnitt null ist. -/
def schulstufenAusModulen (modulWochenstunden durchschnitt : Nat) : Option Nat :=
  if durchschnitt = 0 ∨ modulWochenstunden % durchschnitt ≠ 0 then none
  else some (modulWochenstunden / durchschnitt)

/-- Beispiele: genau ein Semester, zwei Semester, dazwischen nicht geregelt. -/
theorem module_ausgaenge :
    schulstufenAusModulen 30 30 = some 1 ∧ schulstufenAusModulen 60 30 = some 2 ∧
    schulstufenAusModulen 33 30 = none ∧ schulstufenAusModulen 30 0 = none := by decide

/-- § 9 Abs 1 samt Semester-Sonderformen: Die Schule berechtigt dem Grunde nach zur Schulbeihilfe. `semesterform` heißt:
    in Semester gegliederte Sonderform; für sie nennt der Text keine Schulstufe (Lesart, Kopf). -/
def schuleFuerSchulbeihilfeMitSemester (s : Schulart) (schulstufe : Nat) (semesterform : Bool) : Bool :=
  schuleFuerSchulbeihilfe s schulstufe || (s == .mittlereOderHoehere && semesterform)

/-- § 11 Abs 1 Satz 1: wie oben für die Heimbeihilfe; die Semester-Sonderformen sind in § 9 Abs 1 genannte Schulen. -/
def schuleFuerHeimbeihilfeMitSemester (s : Schulart) (schulstufe : Nat) (semesterform : Bool) : Bool :=
  schuleFuerHeimbeihilfe s schulstufe || (s == .mittlereOderHoehere && semesterform)

/-- **Satz:** Für jede Schulstufe gilt: An einer Semester-Sonderform einer mittleren oder höheren Schule hindert die
    Schulstufe weder Schul- noch Heimbeihilfe (im Modell, Lesart zu § 9 Abs 1). -/
theorem semesterform_ohne_schulstufe (n : Nat) :
    schuleFuerSchulbeihilfeMitSemester .mittlereOderHoehere n true = true ∧
    schuleFuerHeimbeihilfeMitSemester .mittlereOderHoehere n true = true := by
  simp [schuleFuerSchulbeihilfeMitSemester, schuleFuerHeimbeihilfeMitSemester]

example : schuleFuerSchulbeihilfeMitSemester .mittlereOderHoehere 1 true = true := (semesterform_ohne_schulstufe 1).1

/-- **Satz:** Ohne Semester-Sonderform bleibt es für jede Schulart und Schulstufe bei §§ 9 und 11. -/
theorem ohne_semester_wie_bisher (s : Schulart) (n : Nat) :
    schuleFuerSchulbeihilfeMitSemester s n false = schuleFuerSchulbeihilfe s n ∧
    schuleFuerHeimbeihilfeMitSemester s n false = schuleFuerHeimbeihilfe s n := by
  simp [schuleFuerSchulbeihilfeMitSemester, schuleFuerHeimbeihilfeMitSemester]

/-- **Satz (Unterschied der Lesarten):** In der 9. Schulstufe gibt die Semester-Sonderform nach der hier gewählten
    Lesart Schulbeihilfe, die Regel mit Schulstufengrenze (andere Lesart) nicht. -/
theorem semester_unterschied :
    schuleFuerSchulbeihilfeMitSemester .mittlereOderHoehere 9 true = true ∧
    schuleFuerSchulbeihilfe .mittlereOderHoehere 9 = false := by decide

example : giltAlsSchule ⟨2026, 9, 1⟩ { has with umfang := .einJahr 10 29 } = some .nein :=
  zu_wenige_stunden _ _ rfl rfl

end AustrianLawLean.SchBG.Schulbegriff
