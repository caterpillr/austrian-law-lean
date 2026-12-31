import AustrianLawLean.GesundheitsAnerkennung.Gemeinsam

/-!
# Nostrifikation ausländischer Massageausbildungen (§§ 11 bis 13, 41 bis 43 MMHmG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026. Medizinischer Masseur- und Heilmasseurgesetz (MMHmG),
Gesetzesnummer `20002351`. Dokumentnummern: § 11 (`NOR40097324`) und § 41 (`NOR40097328`) (seit 20. 10. 2007), § 12 (`NOR40161811`) und § 42
(`NOR40161815`) (seit 25. 4. 2014), § 13 (`NOR40037423`) und § 43 (`NOR40037453`) (seit 1. 4. 2003).

Zitate (am 31. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 12 Abs 6:** „Zur Beurteilung der ausländischen Ausbildung ist im Falle des Abs. 4 jedenfalls ein Sachverständigengutachten
  einzuholen.“
* **§ 42 Abs 9:** „Die Nostrifikation einer Ausbildung für Lehraufgaben setzt die Berufsberechtigung als Heilmasseur voraus.“
* **§ 13 Abs 3:** „Die Berechtigung zur Ausübung des Berufs des medizinischen Masseurs entsteht erst mit der Eintragung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen nehmen den Tag des Antrags (`antrag`) und antworten `none` vor dem Beginn der jeweiligen Fassung (§ 11/41:
20. 10. 2007, § 12/42: 25. 4. 2014, § 13/43: 1. 4. 2003). Frühere Fassungen sind nicht modelliert.

## Lesarten

* **Flucht.** Für Asylberechtigte, subsidiär Schutzberechtigte und Vertriebene gilt neben diesem Gesetz § 8 AuBG
  (`GesundheitsAnerkennung.mitAubg`): Können sie Unterlagen wegen der Flucht nicht vorlegen, ist die Unvollständigkeit nur `offen`.
* **Asyl.** Der Text nennt Asyl nach dem Asylgesetz 1997. `asylGewaehrt` ist eine Wertung; ob Asyl nach einem späteren
  Asylgesetz genügt, lässt das Modell offen.
* **Zuständigkeit.** „dann“ und „schließlich“ geben eine Rangfolge: Der erste vorhandene Anknüpfungspunkt entscheidet. Ein
  Ort im Ausland zählt nicht.
* **Ausbildung für Lehraufgaben.** § 42 Abs 1 nennt für Lehraufgaben nur „Dies gilt auch“; die Antragsberechtigung wird
  sinngemäß auf eine im Ausland anerkannte Lehraufgabenausbildung bezogen.
* **Berufserfahrung.** Wie bei Sanitätern: `erfahrungDecktAlles` meint alle fehlenden Inhalte.

## Rechtsprechung

Eine RIS-Abfrage nach dem Gesetzestitel ‚Medizinischer Masseur- und Heilmasseurgesetz‘ (VwGH, Verwaltungsgerichte, VfGH; 29. Dezember 2026) ergab keinen Rechtssatz zu diesem
Gesetz; die ordentlichen Gerichte wurden nicht abgefragt. Ein Rechtsprechungssatz fehlt daher.

## Nicht modelliert

* Ob die ausländische Ausbildung gleichwertig ist (Wertung, Eingabe).
* @nicht-modelliert 20002351/p12/abs3: Form der Unterlagen (Original oder beglaubigte Abschrift mit Übersetzung).
* @nicht-modelliert 20002351/p42/abs3: Form der Unterlagen (Original oder beglaubigte Abschrift mit Übersetzung).
* @nicht-modelliert 20002351/p13/abs1: wer über die Zulassung zur Ergänzung entscheidet.
* @nicht-modelliert 20002351/p13/abs2: Verweis auf die Ausbildungsregeln.
* @nicht-modelliert 20002351/p43/abs1: wer über die Zulassung zur Ergänzung entscheidet.
* @nicht-modelliert 20002351/p43/abs2: Verweis auf die Ausbildungsregeln (ohne die in § 13 Abs 2 Z 2 genannte Durchführung
  der Prüfungen).
* §§ 44 (Fortbildungsbewilligung) und 63 bis 66 (Spezialqualifikationen): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11 bis 13, 41 bis 43 MMHmG | `hauptwohnsitz_bestimmt_zustaendigkeit`, `lehraufgaben_ohne_berechtigung`

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

namespace AustrianLawLean.MMHmG.Nostrifikation

open AustrianLawLean.GesundheitsAnerkennung

/-- Beginn der Fassung der §§ 11 und 41. -/
def geltungsbeginn11 : Datum := ⟨2007, 10, 20⟩
/-- Beginn der Fassung der §§ 12 und 42. -/
def geltungsbeginn12 : Datum := ⟨2014, 4, 25⟩
/-- Beginn der Fassung der §§ 13 und 43. -/
def geltungsbeginn13 : Datum := ⟨2003, 4, 1⟩

/-- Welche Ausbildung nostrifiziert werden soll. -/
inductive Beruf where
  | medizinischerMasseur
  | heilmasseur
  | lehraufgaben
  deriving DecidableEq, Repr

/-- § 12 Abs 1, § 42 Abs 1: Antragsberechtigt ist, wer eine im Ausland staatlich anerkannte Ausbildung absolviert hat und
    beabsichtigt, in Österreich die Tätigkeit auszuüben. Bei Lehraufgaben kommt die Berufsberechtigung als Heilmasseur dazu
    (§ 41 Abs 2, § 42 Abs 9).
    @key 20002351/p12/abs1
    @key 20002351/p42/abs1
    @key 20002351/p41/abs2
    @key 20002351/p42/abs9 -/
def antragsberechtigt (beruf : Beruf) (antrag : Datum) (staatlichAnerkannt beabsichtigtAuszuueben
    heilmasseurBerechtigt : Bool) : Option Bool :=
  Berufsanerkennung.abFassung geltungsbeginn12 antrag
    (staatlichAnerkannt && beabsichtigtAuszuueben && (beruf != .lehraufgaben || heilmasseurBerechtigt))

/-- § 12 Abs 1: Zuständig ist der Landeshauptmann des Bundeslands des Hauptwohnsitzes, dann des in Aussicht genommenen
    Dienstorts (`α` ist das Bundesland; `none`: nicht in Österreich oder nicht vorhanden). -/
def zustaendigMasseur {α : Type} (hauptwohnsitz dienstort : Option α) : Option α := hauptwohnsitz <|> dienstort

/-- § 42 Abs 1: Hauptwohnsitz, dann Wohnsitz, Berufssitz, Dienstort und schließlich Tätigkeitsort. -/
def zustaendigHeilmasseur {α : Type} (hauptwohnsitz wohnsitz berufssitz dienstort taetigkeitsort : Option α) : Option α :=
  hauptwohnsitz <|> wohnsitz <|> berufssitz <|> dienstort <|> taetigkeitsort

/-- Die Nachweise des § 12 Abs 2 bzw. § 42 Abs 2. -/
structure Unterlagen where
  reisepass : Bool
  /-- § 12 Abs 2 Z 2: Hauptwohnsitz oder mögliche Anstellung. § 42 Abs 2 Z 2: Hauptwohnsitz oder
      Zustellungsbevollmächtigter. -/
  anknuepfung : Bool
  vergleichbarkeit : Bool
  lehrveranstaltungen : Bool
  abschlussurkunde : Bool

/-- § 12 Abs 5 Satz 2, § 42 Abs 5 Satz 2: Die bestandene Prüfung anstelle der Urkunde, wenn deren Vorlage unmöglich ist; bei
    gewährtem Asyl `ja`, sonst höchstens `offen`. -/
def ersatzpruefung (asylGewaehrt : Wertung) (urkundeUnmoeglich pruefungBestanden : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (urkundeUnmoeglich && pruefungBestanden)) (Wertung.oder asylGewaehrt .offen)

/-- § 12 Abs 2 und 5, § 42 Abs 2 und 5: Nachweise vollständig? Der Reisepass entfällt bei gewährtem Asyl; fehlt Z 3 oder 4,
    ist die Verzichtsentscheidung (`verzicht`, Abs 4) maßgeblich. Ist die Vorlage der Urkunde nach Z 5 unmöglich
    (`urkundeUnmoeglich`), tritt die bestandene kommissionelle Prüfung (§ 24 bzw. § 54) an ihre Stelle: bei gewährtem Asyl
    `ja`, sonst `offen` (Abs 5 Satz 2 steht beim Absatz über Flüchtlinge). Die Prüfung ist „der Nachweis der gleichwertigen
    Qualifikation“ und ersetzt darum auch Z 3; ob sie die Aufstellung nach Z 4 ersetzt, sagt der Text nicht (`offen`, soweit nicht
    schon davon abgesehen wird). Daneben gilt für Flüchtlinge § 8 AuBG (`GesundheitsAnerkennung.mitAubg`).
    @key 20002351/p12/abs2
    @key 20002351/p12/abs5
    @key 20002351/p42/abs2
    @key 20002351/p42/abs5 -/
def unterlagenVollstaendig (antrag : Datum) (schutz : Schutz) (nichtBeibringbar asylGewaehrt : Wertung) (u : Unterlagen) (verzicht : Wertung)
    (urkundeUnmoeglich pruefungBestanden : Bool) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn12 antrag
    (mitAubg antrag schutz nichtBeibringbar (Wertung.und
      (Wertung.und (Wertung.oder (Wertung.ofBool u.reisepass) (reisepassNoetig asylGewaehrt).nicht)
        (Wertung.und (Wertung.ofBool u.anknuepfung)
          (Wertung.oder (Wertung.ofBool u.abschlussurkunde)
            (ersatzpruefung asylGewaehrt urkundeUnmoeglich pruefungBestanden))))
      (if u.vergleichbarkeit && u.lehrveranstaltungen then .ja
       else if u.lehrveranstaltungen then Wertung.oder verzicht (ersatzpruefung asylGewaehrt urkundeUnmoeglich pruefungBestanden)
       else Wertung.oder verzicht (Wertung.und (ersatzpruefung asylGewaehrt urkundeUnmoeglich pruefungBestanden) .offen))))

/-- § 12 Abs 4, § 42 Abs 4: Absehen von Z 3 und 4 ist möglich, wenn die Nichtbeibringbarkeit glaubhaft ist und die übrigen
    Urkunden reichen; Ermessen.
    @key 20002351/p12/abs4
    @key 20002351/p42/abs4 -/
def unterlagenVerzichtbar (antrag : Datum) (nichtBeibringbarGlaubhaft restReicht : Wertung) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn12 antrag (unterlagenVerzicht nichtBeibringbarGlaubhaft restReicht)

/-- § 12 Abs 6 Satz 3, § 42 Abs 6 Satz 3: Wird von Unterlagen abgesehen, ist jedenfalls ein Sachverständigengutachten
    einzuholen. Aus dem Fehlen des Verzichts folgt nichts (`none` im inneren `Option`: nicht geregelt). -/
def gutachtenPflicht (antrag : Datum) (vonUnterlagenAbgesehen : Bool) : Option (Option Bool) :=
  Berufsanerkennung.abFassung geltungsbeginn12 antrag (if vonUnterlagenAbgesehen then some true else none)

/-- § 12 Abs 6 und 7, § 42 Abs 6 und 7: Gleichwertigkeit mit Berücksichtigung der Berufserfahrung. Wurde die Ersatzprüfung nach
    Abs 5 bestanden (`ersatzpruefungBestanden`), sind Bedingungen nicht sicher (Lesart: die Prüfung ist der Nachweis der
    gleichwertigen Qualifikation): statt `mitBedingungen` dann `offen`.
    @key 20002351/p12/abs6
    @key 20002351/p12/abs7
    @key 20002351/p42/abs6
    @key 20002351/p42/abs7 -/
def ergebnis (antrag : Datum) (nachAusbildung erfahrungDecktAlles : Wertung) (ersatzpruefungBestanden : Bool) :
    Option Gleichwertigkeit :=
  Berufsanerkennung.abFassung geltungsbeginn12 antrag
    (let g := gleichwertigkeit nachAusbildung erfahrungDecktAlles
     if ersatzpruefungBestanden && g = .mitBedingungen then .offen else g)

/-- § 12 Abs 8, § 42 Abs 8: Bei nicht gänzlicher Gleichwertigkeit eine oder beide Bedingungen (Ergänzungsprüfung,
    Praktikum).
    @key 20002351/p12/abs8
    @key 20002351/p42/abs8 -/
def bedingungZulaessig (antrag : Datum) (g : Gleichwertigkeit) (ergaenzungspruefung praktikum : Bool) : Option Bool :=
  (Berufsanerkennung.abFassung geltungsbeginn12 antrag
    (if g = .mitBedingungen then some (ergaenzungspruefung || praktikum) else none)).join

/-- § 11, § 41 Abs 1: Gilt die ausländische Urkunde als Qualifikationsnachweis? Für Urkunden, die unter die
    EWR-Regel fallen, sagt die Bestimmung nichts (`none`).
    @key 20002351/p11
    @key 20002351/p41/abs1 -/
def urkundeGilt (antrag : Datum) (faelltUnterEwrRegel festgestellt bedingungenVorgeschrieben bedingungenErfuellt : Bool) :
    Option Bool :=
  (Berufsanerkennung.abFassung geltungsbeginn11 antrag
    (if faelltUnterEwrRegel then none
     else some (drittlandUrkundeGilt festgestellt bedingungenVorgeschrieben bedingungenErfuellt))).join

/-- § 13 Abs 3, § 43 Abs 3: Die Berechtigung entsteht erst mit der Eintragung (vorausgesetzt ist, dass eine Maßnahme oder Bedingung vorgeschrieben wurde).
    @key 20002351/p13/abs3
    @key 20002351/p43/abs3 -/
def berechtigtNachBedingungen (antrag : Datum) (eingetragen : Bool) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn13 antrag (berechtigtNachAuflage eingetragen)

/-! ## Sätze -/

/-- Ein Hauptwohnsitz in Österreich geht allen anderen Anknüpfungspunkten vor. -/
theorem hauptwohnsitz_bestimmt_zustaendigkeit {α : Type} (h : α) (w b d t : Option α) :
    zustaendigHeilmasseur (some h) w b d t = some h ∧ zustaendigMasseur (some h) d = some h := ⟨rfl, rfl⟩

/-- Ohne Berufsberechtigung als Heilmasseur ist die Nostrifikation einer Lehraufgabenausbildung nicht antragsberechtigt. -/
theorem lehraufgaben_ohne_berechtigung (antrag : Datum) (h : Datum.le geltungsbeginn12 antrag = true) (a b : Bool) :
    antragsberechtigt .lehraufgaben antrag a b false = some false := by
  simp [antragsberechtigt, Berufsanerkennung.abFassung, h]

example : zustaendigMasseur (none : Option Nat) (some 4) = some 4 ∧ zustaendigMasseur (none : Option Nat) none = none ∧
    zustaendigHeilmasseur (none : Option Nat) none (some 3) (some 4) none = some 3 := by decide
example : antragsberechtigt .medizinischerMasseur ⟨2027, 1, 4⟩ true true false = some true ∧
    antragsberechtigt .heilmasseur ⟨2027, 1, 4⟩ true false true = some false ∧
    antragsberechtigt .lehraufgaben ⟨2027, 1, 4⟩ true true true = some true ∧
    antragsberechtigt .heilmasseur ⟨2014, 4, 24⟩ true true true = none := by decide
example : antragsberechtigt .lehraufgaben ⟨2027, 1, 4⟩ true true false = some false :=
  lehraufgaben_ohne_berechtigung ⟨2027, 1, 4⟩ (by decide) true true
example : unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .nein .ja ⟨false, true, true, true, true⟩ .nein false false = some .ja ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .nein .nein ⟨false, true, true, true, true⟩ .ja false false = some .nein ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .nein .nein ⟨true, true, false, true, true⟩ .offen false false = some .offen := by decide
example : unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .nein .ja ⟨true, true, true, true, false⟩ .nein true true = some .ja ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .nein .nein ⟨true, true, true, true, false⟩ .nein true true = some .offen ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .nein .ja ⟨true, true, true, true, false⟩ .nein true false = some .nein ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .nein .ja ⟨true, true, true, true, false⟩ .nein false true = some .nein := by decide
example : unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .nein .ja ⟨true, true, false, true, false⟩ .nein true true = some .ja ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .nein .ja ⟨true, true, false, false, false⟩ .nein true true = some .offen := by decide
example : unterlagenVollstaendig ⟨2027, 1, 4⟩ .vertrieben .ja .nein ⟨true, true, true, true, false⟩ .nein false false = some .offen ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .vertrieben .nein .nein ⟨true, true, true, true, false⟩ .nein false false = some .nein := by
  decide
example : unterlagenVerzichtbar ⟨2027, 1, 4⟩ .ja .ja = some .offen ∧
    unterlagenVerzichtbar ⟨2027, 1, 4⟩ .ja .nein = some .nein := by decide
example : gutachtenPflicht ⟨2027, 1, 4⟩ true = some (some true) ∧ gutachtenPflicht ⟨2027, 1, 4⟩ false = some none := by
  decide
example : ergebnis ⟨2027, 1, 4⟩ .nein .nein false = some .mitBedingungen ∧ ergebnis ⟨2027, 1, 4⟩ .nein .ja false = some .gegeben ∧
    ergebnis ⟨2027, 1, 4⟩ .nein .nein true = some .offen := by
  decide
example : bedingungZulaessig ⟨2027, 1, 4⟩ .mitBedingungen true false = some true ∧
    bedingungZulaessig ⟨2027, 1, 4⟩ .mitBedingungen false false = some false ∧
    bedingungZulaessig ⟨2027, 1, 4⟩ .offen true false = none := by decide
example : urkundeGilt ⟨2027, 1, 4⟩ false true true true = some true ∧
    urkundeGilt ⟨2027, 1, 4⟩ false false false true = some false ∧ urkundeGilt ⟨2027, 1, 4⟩ true true true true = none := by
  decide
example : berechtigtNachBedingungen ⟨2027, 1, 4⟩ false = some .nein ∧
    berechtigtNachBedingungen ⟨2027, 1, 4⟩ true = some .offen := by decide

example : zustaendigHeilmasseur (some 1) (some 2) (some 3) (some 4) (some 5) = some 1 ∧
    zustaendigMasseur (some 1) (some 4) = some 1 := hauptwohnsitz_bestimmt_zustaendigkeit 1 (some 2) (some 3) (some 4) (some 5)

example : unterlagenVollstaendig ⟨2014, 4, 24⟩ .keiner .nein .nein ⟨true, true, true, true, true⟩ .nein false false = none := by
  decide

end AustrianLawLean.MMHmG.Nostrifikation
