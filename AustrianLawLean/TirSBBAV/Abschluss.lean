import AustrianLawLean.TirSBBAV.Pruefungen

/-!
# Tiroler Sozialbetreuungsberufe: Fach- und Diplomprüfung, zusätzliche Teilprüfungen, Zeugnis

Keine Rechtsauskunft. Siehe README.

Fassung: Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung, Gesetzesnummer 20000433 (Tirol), RIS, gelesen am
31. Dezember 2026. Modelliert werden § 22 (LTI40052313), § 23 (LTI40052314), § 24 (LTI40029175), § 25 (LTI40029176),
§ 26 (LTI40029177), § 27 Abs 4 (LTI40029178), § 28 (LTI40029179), § 29 (LTI40029180), § 30 Abs 5 (LTI40042689) und
§ 31 Abs 4 (LTI40042690).

§ 22 Abs 5: „Die erste Wiederholungsprüfung ist innerhalb von acht Wochen nach der mündlichen Fachprüfung abzulegen,
die zweite innerhalb von vier Wochen nach der ersten Wiederholungsprüfung.“
§ 24 Abs 1: „Im Rahmen der Fach- oder Diplomprüfung dürfen insgesamt höchstens drei zusätzliche Teilprüfungen vor der
Prüfungskommission abgelegt werden.“

## Geltungsbeginn

Die Verordnung ist seit 23. Juli 2010 in Kraft. Ihre Fristen sind Fristen innerhalb einer Ausbildung; das COVID-19-Recht
des Frühjahrs 2020 über Verfahrensfristen ist darauf nicht angewendet (eine eigene Regel dafür ist nicht geprüft). §§ 22 und 23 gelten in der Fassung seit 31. Mai 2025; die Vorfassungen
(LTI40029173, LTI40029174) sagen „Pflegehilfe-Ausbildung“ statt „Pflegeassistenz-Ausbildung“ und haben dieselben Zahlen.
§§ 24 bis 29 gelten seit 23. Juli 2010 unverändert; § 31 Abs 4 (zwei Wochen) galt schon in der Fassung von 2010. Für
frühere Tage antworten die datierten Funktionen mit `offen`.

Art II Abs 2 der Novelle LGBl. Nr. 43/2025 (in Kraft seit 31. Mai 2025): Auf damals noch nicht abgeschlossene
Ausbildungen zum Fach-Sozialbetreuer BB ist die Verordnung in der Fassung LGBl. Nr. 107/2019 weiter anzuwenden. Die Zahlen der §§ 22 und 23 sind davon nicht berührt.

## Befunde

* **Lücke zwischen § 24 und § 21:** Zusammen mit denen nach § 19 Abs 3 sind höchstens drei Teilprüfungen möglich
  (§ 24 Abs 1 bis 4). Schon wer einen Gegenstand nach § 19 Abs 3 und drei nach § 20 Abs 2 offen hat (ebenso zwei und
  zwei), überschreitet das, erfüllt aber weder § 21 Abs 1 lit a (drei Gegenstände nach Wiederholung) noch lit b (mehr als
  drei nach Nachtragsprüfung). Was mit dem vierten Gegenstand geschieht, sagt der Text nicht (`luecke_vier_teilpruefungen`,
  `luecke_eine_und_drei`).
  Das gilt für die Gründe dieser Paragraphen; ein anderer Grund nach § 21 kann daneben vorliegen.
* **Beste Noten nach Wiederholung ausgeschlossen (§ 26 Abs 2):** Nach einer Wiederholung nach § 25 Abs 2 oder einer
  Teilprüfung nach § 19 Abs 3 ist höchstens „mit Erfolg bestanden“ möglich (`beste_note_nach_wiederholung`).
* **§ 21 Abs 2 und § 29:** § 29 ordnet die Wiederholung an, ohne sie zu begrenzen; § 21 Abs 2 (LTI40029172) sagt „Die Ausbildung darf
  höchstens einmal wiederholt werden“. Ob das auch für § 29 gilt, führt das Modell nach schon einmal wiederholter
  Ausbildung als `offen`.

## Rechtsprechung

* Suche im RIS (Stand 29. 12. 2026): zum Titel der Verordnung keine Entscheidung in VwGH, LVwG und VfGH.

## Nicht modelliert

* § 22 Abs 1, 2 und 6, § 23 Abs 1 und 6, § 24 Abs 5 und 6 (Aufbau, Betreuung, Termine): ohne eigene Zahl außer der
  fünfstündigen Klausur (`klausurStunden`).
* § 27 Abs 1 bis 3 (Inhalt des Protokolls), § 28 Abs 3 (wer entscheidet), § 30 Abs 1 bis 4 und § 31 Abs 2 und 3
  (Form von Bestätigung und Zeugnis), Anlagen 1 bis 4 (Vordrucke).

Stellen ohne Modell:

@nicht-modelliert 20000433/p22@LTI40052313/abs1, 20000433/p22@LTI40052313/abs6, 20000433/p23@LTI40052314/abs6: Bestandteile der Fachprüfung und Festsetzung der Termine.
@nicht-modelliert 20000433/p24@LTI40029175/abs5, 20000433/p24@LTI40029175/abs6: Zeitpunkt und Wirkung der Teilprüfung innerhalb der Prüfung; die Wirkung auf die Note steht in § 26 Abs 2.
@nicht-modelliert 20000433/p27@LTI40029178/abs1, 20000433/p27@LTI40029178/abs2, 20000433/p27@LTI40029178/abs3: Inhalt und Unterfertigung des Protokolls.
@nicht-modelliert 20000433/p28@LTI40029179/abs3: Entscheidung der Kommission nach Anhörung; die Verhinderung ist Eingabe.
@nicht-modelliert 20000433/p30@LTI40042689/abs1, 20000433/p30@LTI40042689/abs2, 20000433/p30@LTI40042689/abs3, 20000433/p30@LTI40042689/abs4: Inhalt und Form der Ausbildungsbestätigung (Vordruck).
@nicht-modelliert 20000433/p31@LTI40042690/abs2, 20000433/p31@LTI40042690/abs3: Form und Unterfertigung des Zeugnisses.

-/
-- Modultabelle: §§ 22 bis 31 Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung (Fach- und Diplomprüfung, Wiederholen, Teilprüfungen, Noten, Aufbewahrung, Zeugnis) | `luecke_vier_teilpruefungen`, `beste_note_nach_wiederholung`

namespace AustrianLawLean.TirSBBAV

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## §§ 22, 23 Fach- und Diplomprüfung -/

/-- Ein Versuch ist zulässig, solange höchstens zweimal wiederholt wurde: also nach null, einem oder zwei Fehlversuchen.
    Gilt für das Fachprojekt (§ 22 Abs 2), die mündliche Fachprüfung (Abs 4) und die Diplomprüfung (§ 23 Abs 4).

    @key 20000433/p22@LTI40052313/abs2, 20000433/p22@LTI40052313/abs4, 20000433/p23@LTI40052314/abs4 -/
def versuchZulaessig (fehlversuche : Nat) : Bool := decide (fehlversuche ≤ 2)

theorem versuch_grenze : versuchZulaessig 2 = true ∧ versuchZulaessig 3 = false := by decide

/-- Ausbildungsschwerpunkt. -/
inductive Schwerpunkt where
  | a
  | ba
  | bb
  | f
  deriving DecidableEq, Repr

/-- Voraussetzungen der mündlichen Fachprüfung (§ 22 Abs 3): Theorie und Praxis erfolgreich, beim Schwerpunkt BB das
    Modul Basisversorgung, bei A und BA die Pflegeassistenz-Ausbildung, dazu ein positives Fachprojekt. Eine
    Fach-Ausbildung mit Schwerpunkt F kennt die Verordnung nicht (`none`).

    @key 20000433/p22@LTI40052313/abs3 -/
def zulassungFachMuendlich (s : Schwerpunkt) (theorieUndPraxis basisversorgung pflegeassistenz projektPositiv : Bool) :
    Option Bool :=
  match s with
  | .f => none
  | .bb => some (theorieUndPraxis && basisversorgung && projektPositiv)
  | _ => some (theorieUndPraxis && pflegeassistenz && projektPositiv)

/-- Voraussetzung der Diplomprüfung (§ 23 Abs 2): Theorie und Praxis erfolgreich, beim Schwerpunkt F auch die
    Pflegeassistenz-Ausbildung.

    @key 20000433/p23@LTI40052314/abs2 -/
def zulassungDiplom (s : Schwerpunkt) (theorieUndPraxis pflegeassistenz : Bool) : Bool :=
  theorieUndPraxis && (s != .f || pflegeassistenz)

/-- Dauer der Klausur der schriftlichen Diplomprüfung in Stunden (§ 23 Abs 1 lit a).

    @key 20000433/p23@LTI40052314/abs1 -/
def klausurStunden : Nat := 5

/-- Höchstfrist der ersten Wiederholung, „innerhalb von acht Wochen“ nach der mündlichen Prüfung (§ 22 Abs 5, § 23 Abs 5).

    @key 20000433/p22@LTI40052313/abs5, 20000433/p23@LTI40052314/abs5 -/
def ersteWiederholungRechtzeitig (muendlich wiederholung : Datum) : Wertung :=
  if !inKraft muendlich || Datum.lt wiederholung muendlich then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage muendlich 56) wiederholung

example : ersteWiederholungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ = .offen := by decide

/-- Zweite Wiederholung „innerhalb von vier Wochen nach der ersten Wiederholungsprüfung“.

    @key 20000433/p22@LTI40052313/abs5, 20000433/p23@LTI40052314/abs5 -/
def zweiteWiederholungRechtzeitig (erste zweite : Datum) : Wertung :=
  if !inKraft erste || Datum.lt zweite erste then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage erste 28) zweite

example : zweiteWiederholungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ = .offen := by decide

/-- Die schriftliche Diplomprüfung ist „frühestens sechs Wochen“ vor dem Ende der Ausbildung abzulegen.

    @key 20000433/p23@LTI40052314/abs3 -/
def klausurNichtZuFrueh (klausur ende : Datum) : Wertung :=
  if !inKraft klausur then .offen else Wertung.ofBool (Datum.le (tageVor ende 42) klausur)

/-- Die mündliche Diplomprüfung liegt „innerhalb der letzten zwei Wochen vor dem Ende der Ausbildung“: die Tage
    dazwischen `ja`, der 14. Tag davor und der Tag des Endes selbst `offen`.

    @key 20000433/p23@LTI40052314/abs3 -/
def muendlichInLetztenZweiWochen (muendlich ende : Datum) : Wertung :=
  let grenze := tageVor ende 14
  if !inKraft muendlich then .offen
  else if Datum.lt muendlich grenze || Datum.lt ende muendlich then .nein
  else if muendlich = grenze || muendlich = ende then .offen else .ja

/-- Die drei Zeitvorgaben des § 23 Abs 3 zusammen (Abstand mindestens zwei Wochen).

    @key 20000433/p23@LTI40052314/abs3 -/
def diplomTermine (klausur muendlich ende : Datum) : Wertung :=
  if !inKraft klausur then .offen
  else
    (klausurNichtZuFrueh klausur ende).und
      ((Wertung.ofBool (Datum.le (Datum.plusTage klausur 14) muendlich)).und (muendlichInLetztenZweiWochen muendlich ende))

/-! ## §§ 24, 25 Zusätzliche Teilprüfungen -/

/-- Höchstzahl der Teilprüfungen nach § 20 Abs 2 neben `n19` Teilprüfungen nach § 19 Abs 3 (§ 24 Abs 2 bis 4); mehr als
    zwei nach § 19 Abs 3 gibt es nicht (§ 19 Abs 3).

    @key 20000433/p24@LTI40029175/abs2, 20000433/p24@LTI40029175/abs3, 20000433/p24@LTI40029175/abs4 -/
def hoechstzahlNach20 (n19 : Nat) : Option Nat := if n19 ≤ 2 then some (3 - n19) else none

/-- Passen `n19` und `n20` Teilprüfungen in die Grenzen des § 24?

    @key 20000433/p24@LTI40029175/abs1 -/
def teilpruefungenZulaessig (n19 n20 : Nat) : Bool :=
  match hoechstzahlNach20 n19 with
  | some m => decide (n20 ≤ m)
  | none => false

theorem teilpruefungen_hoechstens_drei (n19 n20 : Nat) (h : teilpruefungenZulaessig n19 n20 = true) :
    n19 + n20 ≤ 3 := by
  unfold teilpruefungenZulaessig hoechstzahlNach20 at h
  by_cases h19 : n19 ≤ 2
  · simp [h19] at h
    omega
  · simp [h19] at h

/-- Zwei Gegenstände aus § 19 Abs 3 und zwei aus § 20 Abs 2 passen nicht in § 24, lösen aber auch keine Wiederholung
    nach § 21 aus. -/
theorem luecke_vier_teilpruefungen :
    teilpruefungenZulaessig 2 2 = false ∧
    ausbildungWiederholen { musterStand with nachWiederholungNg := 2, nachNachtragNg := 2 } = .keinGrund := by decide

/-- Schon eine Teilprüfung nach § 19 Abs 3 und drei nach § 20 Abs 2 übersteigen die Grenze, ohne dass § 21 greift. -/
theorem luecke_eine_und_drei :
    teilpruefungenZulaessig 1 3 = false ∧
    ausbildungWiederholen { musterStand with nachWiederholungNg := 1, nachNachtragNg := 3 } = .keinGrund := by decide

/-- Die Prüfung ist abzubrechen, wenn eine Teilprüfung nach § 19 Abs 3 „nicht genügend“ ist (§ 25 Abs 1).

    @key 20000433/p25@LTI40029176/abs1 -/
def pruefungAbbrechen (teilpruefungen19 : List Teilnahme) : Bool := teilpruefungen19.any fun t => !t.positiv

/-- Teilprüfungen nach § 20 Abs 2 dürfen höchstens zweimal wiederholt werden (§ 25 Abs 2). Für die Termine gelten
    §§ 22 und 23 Abs 5 und 6 sinngemäß: `ersteWiederholungRechtzeitig` und `zweiteWiederholungRechtzeitig`.

    @key 20000433/p25@LTI40029176/abs2 -/
def teilpruefung20Wiederholbar (bisherigeWiederholungen : Nat) : Bool := decide (bisherigeWiederholungen < 2)

/-! ## § 26 Beurteilung -/

/-- Die Kommission entscheidet mit einfacher Mehrheit; eine Stimmenthaltung ist unzulässig (§ 26 Abs 1). `none` heißt:
    Enthaltung oder Stimmengleichheit, der Text gibt dafür kein Ergebnis.

    @key 20000433/p26@LTI40029177/abs1 -/
def kommissionsBeschluss (fuer gegen enthaltungen : Nat) : Option Bool :=
  if enthaltungen ≠ 0 then none
  else if gegen < fuer then some true else if fuer < gegen then some false else none

/-- Die Beurteilungsstufen des § 26 Abs 2. -/
inductive Erfolg where
  | ausgezeichnet
  | gut
  | erfolg
  | nichtBestanden
  deriving DecidableEq, Repr

/-- Nach Wiederholung nach § 25 Abs 2 oder einer Teilprüfung nach § 19 Abs 3 sind lit a und b ausgeschlossen.

    @key 20000433/p26@LTI40029177/abs2 -/
def stufeZulaessig (s : Erfolg) (wiederholtNach25 teilpruefungNach19 : Bool) : Bool :=
  match s with
  | .ausgezeichnet | .gut => !(wiederholtNach25 || teilpruefungNach19)
  | _ => true

theorem beste_note_nach_wiederholung (s : Erfolg) (w t : Bool) (hwt : (w || t) = true)
    (h : stufeZulaessig s w t = true) : s = .erfolg ∨ s = .nichtBestanden := by
  cases s <;> simp_all [stufeZulaessig]

/-! ## §§ 27 Abs 4, 30 Abs 5 Aufbewahrung -/

/-- Protokoll und Ausbildungsbestätigung sind „mindestens 50 Jahre nach Ablegung der Fach- oder Diplomprüfung
    aufzubewahren“. `ja` heißt, die Pflicht besteht am Tag noch (bis einschließlich Jahrestag); `nein` sagt nicht,
    dass vernichtet werden darf.

    @key 20000433/p27@LTI40029178/abs4, 20000433/p30@LTI40042689/abs5 -/
def aufbewahrungspflicht (pruefung tag : Datum) : Wertung :=
  if !inKraft pruefung then .offen else Wertung.ofBool (Datum.le tag (Datum.plusMonate pruefung 600))

/-! ## §§ 28, 29, 31 -/

/-- Folge des Nichtantretens zur Fach- oder Diplomprüfung. -/
inductive Hauptpruefungsfolge where
  | nachholen
  | nichtBestanden
  | offen
  deriving DecidableEq, Repr

/-- Nichtantreten zur Fach- oder Diplomprüfung: verhindert heißt Nachholen „zum ehestmöglichen Termin“, sonst „nicht
    bestanden“ (§ 28 Abs 1 und 2).

    @key 20000433/p28@LTI40029179/abs1, 20000433/p28@LTI40029179/abs2 -/
def nichtantretenHauptpruefung (verhindert : Wertung) : Hauptpruefungsfolge :=
  match verhindert with
  | .ja => .nachholen
  | .nein => .nichtBestanden
  | .offen => .offen

/-- Wiederholung der gesamten Ausbildung samt Prüfung nach § 29 lit a bis c. -/
def ausbildungWiederholenNach29 (abbruchNach25Abs1 teilpruefungEndgueltig hauptpruefungEndgueltig : Bool)
    (bisherWiederholt : Nat) : Wiederholung :=
  if abbruchNach25Abs1 || teilpruefungEndgueltig || hauptpruefungEndgueltig then
    if bisherWiederholt = 0 then .wiederholen else .offen
  else .keinGrund

/-- @key 20000433/p29@LTI40029180 -/
theorem abschnitt29_bei_abbruch (t h : Bool) : ausbildungWiederholenNach29 true t h 0 = .wiederholen := rfl

theorem abschnitt29_nach_wiederholung_nicht_entschieden :
    ausbildungWiederholenNach29 false false true 1 = .offen := by decide

/-- Das Zeugnis ist „spätestens zwei Wochen nach Abschluss der Fach- oder Diplomprüfung auszufolgen“.

    @key 20000433/p31@LTI40042690/abs4 -/
def zeugnisRechtzeitig (abschluss uebergabe : Datum) : Wertung :=
  if !inKraft abschluss || Datum.lt uebergabe abschluss then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage abschluss 14) uebergabe

example : zeugnisRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ = .offen := by decide

/-- Ein Zeugnis gibt es nur über eine erfolgreich abgelegte Prüfung (§ 31 Abs 1).

    @key 20000433/p31@LTI40042690/abs1 -/
def zeugnisAuszustellen (s : Erfolg) : Bool := s != .nichtBestanden

/-! ## Beispiele an beiden Seiten der Grenzen -/

-- §§ 22, 23: Zulassung.
example : zulassungFachMuendlich .bb true true false true = some true ∧
    zulassungFachMuendlich .a true true false true = some false ∧ zulassungFachMuendlich .ba true false true true = some true ∧
    zulassungFachMuendlich .f true true true true = none ∧ zulassungDiplom .a true false = true ∧
    zulassungDiplom .f true false = false ∧ zulassungDiplom .f true true = true ∧ klausurStunden = 5 := by decide

-- Acht und vier Wochen: 27. Juli und 24. August 2026 sind Montage.
example : ersteWiederholungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 7, 27⟩ = .ja ∧
    ersteWiederholungRechtzeitig ⟨2009, 6, 1⟩ ⟨2009, 7, 1⟩ = .offen ∧
    zweiteWiederholungRechtzeitig ⟨2026, 7, 27⟩ ⟨2026, 8, 24⟩ = .ja ∧
    zweiteWiederholungRechtzeitig ⟨2026, 7, 27⟩ ⟨2026, 8, 25⟩ = .nein := by decide +kernel

-- § 23 Abs 3 mit Ausbildungsende am 30. Juni 2026.
example : klausurNichtZuFrueh ⟨2026, 5, 19⟩ ⟨2026, 6, 30⟩ = .ja ∧ klausurNichtZuFrueh ⟨2026, 5, 18⟩ ⟨2026, 6, 30⟩ = .nein ∧
    klausurNichtZuFrueh ⟨2009, 5, 19⟩ ⟨2009, 6, 30⟩ = .offen ∧
    muendlichInLetztenZweiWochen ⟨2026, 6, 15⟩ ⟨2026, 6, 30⟩ = .nein ∧
    muendlichInLetztenZweiWochen ⟨2026, 6, 16⟩ ⟨2026, 6, 30⟩ = .offen ∧
    muendlichInLetztenZweiWochen ⟨2026, 6, 17⟩ ⟨2026, 6, 30⟩ = .ja ∧
    muendlichInLetztenZweiWochen ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ = .offen ∧
    muendlichInLetztenZweiWochen ⟨2026, 7, 1⟩ ⟨2026, 6, 30⟩ = .nein ∧
    diplomTermine ⟨2026, 5, 20⟩ ⟨2026, 6, 17⟩ ⟨2026, 6, 30⟩ = .ja ∧
    diplomTermine ⟨2026, 6, 5⟩ ⟨2026, 6, 17⟩ ⟨2026, 6, 30⟩ = .nein := by decide +kernel

-- §§ 24, 25, 26.
example : hoechstzahlNach20 0 = some 3 ∧ hoechstzahlNach20 1 = some 2 ∧ hoechstzahlNach20 2 = some 1 ∧
    hoechstzahlNach20 3 = none ∧ teilpruefungenZulaessig 1 2 = true ∧ teilpruefungenZulaessig 1 3 = false ∧
    pruefungAbbrechen [.erfolgreich, .nichtGenuegend] = true ∧ pruefungAbbrechen [.erfolgreich] = false ∧
    teilpruefung20Wiederholbar 1 = true ∧ teilpruefung20Wiederholbar 2 = false := by decide

example : 1 + 2 ≤ 3 := teilpruefungen_hoechstens_drei 1 2 (by decide)

example : kommissionsBeschluss 2 1 0 = some true ∧ kommissionsBeschluss 1 2 0 = some false ∧
    kommissionsBeschluss 2 2 0 = none ∧ kommissionsBeschluss 3 0 1 = none ∧
    stufeZulaessig .gut false false = true ∧ stufeZulaessig .gut false true = false ∧
    stufeZulaessig .erfolg true true = true := by decide

example : Erfolg.erfolg = .erfolg ∨ Erfolg.erfolg = .nichtBestanden := beste_note_nach_wiederholung .erfolg true false (by decide) (by decide)

-- §§ 27 Abs 4, 28, 29, 31.
example : aufbewahrungspflicht ⟨2026, 6, 30⟩ ⟨2076, 6, 30⟩ = .ja ∧ aufbewahrungspflicht ⟨2026, 6, 30⟩ ⟨2076, 7, 1⟩ = .nein ∧
    aufbewahrungspflicht ⟨2009, 6, 30⟩ ⟨2026, 6, 30⟩ = .offen ∧
    nichtantretenHauptpruefung .nein = .nichtBestanden ∧ nichtantretenHauptpruefung .ja = .nachholen ∧
    ausbildungWiederholenNach29 false false false 0 = .keinGrund ∧ zeugnisAuszustellen .nichtBestanden = false ∧
    zeugnisAuszustellen .erfolg = true := by decide +kernel

example : zeugnisRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = .ja ∧ zeugnisRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = .nein := by
  decide +kernel

end AustrianLawLean.TirSBBAV
