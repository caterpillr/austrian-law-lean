import AustrianLawLean.StBSpGDVO.Ausbildung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkische Bergsportgesetz-Durchführungsverordnung: Ausschreibung, Zulassung und Wiederholung der Prüfungen (§§ 9, 10, 16, 17, 19, 23, 24, 26, 30, 31, 33)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark (Gesetzesnummer 20001769, Zitat „StBSpG-DVO“), Gesamtfassung abgerufen am 29. Dezember 2026,
in Kraft seit 13. November 2023 (§ 45). Dokumente: § 9 (`LST40031405`), § 10 (`LST40031406`), § 16 (`LST40031412`), § 17
(`LST40031413`), § 19 (`LST40031415`), § 23 (`LST40031419`), § 24 (`LST40031420`), § 26 (`LST40031422`), § 30 (`LST40031426`),
§ 31 (`LST40031427`), § 33 (`LST40031429`).

Zitate (wörtlich):
* **§ 9 Abs 1** (ebenso § 23): „Die Ausschreibung ist spätestens einen Monat vor dem Prüfungstermin auf der Homepage des Bergsportverbandes kundzumachen.“
* **§ 30**: „Die Ausschreibung hat Zeit und Ort der Prüfung, die Zulassungsvoraussetzungen und die Anmeldungsfrist zu enthalten.“ Eine Frist vor dem Termin nennt § 30 nicht.
* **§ 24 Abs 2**: „die die Voraussetzungen nach § 4 StBSpG erfüllen und einen vom Bergsportführerverband durchgeführten Ausbildungslehrgang zur Vorbereitung auf die Sportkletterlehrerprüfung erfolgreich absolviert haben oder deren Ausbildung im Sinne des § 38 anerkannt ist.“
* **§ 31**: „Zur Bergwanderführerprüfung dürfen nur Personen zugelassen werden, die die Voraussetzungen nach § 22 Abs. 1 StBSpG erfüllen und einen vom Bergsportführerverband durchgeführten Ausbildungskurs oder eine nach dieser Verordnung anerkannte Ausbildung absolviert haben.“
* **§ 26 Abs 5**: „Wurde bei der praktischen Prüfung eine Teilprüfung negativ beurteilt, muss die gesamte Prüfung wiederholt werden.“

RIS-Judikatur: Abfragen nach „StBSpG-DVO“ (LVwG) und „StBSpG“ (VwGH) am 30. Dezember 2026, je null Rechtssätze.

## Geltungsbeginn

§ 45: Inkrafttreten am 13. November 2023 (`Ausbildung.fassungAb`). `kundmachungRechtzeitig` gibt für einen Termin davor keine Aussage,
`zulassungAm` und `folgeBerufAm` führen den Stichtag der Entscheidung bzw. der Prüfung; die übrigen Funktionen beschreiben den Wortlaut dieser
Fassung. Übergangsbestimmungen enthält die Verordnung nicht.

## Annahmen und Lesarten

1. **„spätestens einen Monat vor dem Prüfungstermin“ (§§ 9, 16, 23)** ist eine rückwärts gerechnete Frist. Der Text ordnet keine Berechnung an.
   Gerechnet wird der gleiche Tag im Vormonat (fehlt er, dessen letzter Tag); ist der Termin der letzte Tag seines Monats, kommt auch der letzte Tag
   des Vormonats in Betracht. Fällt der frühere Tag auf einen Samstag, Sonntag oder Feiertag, ist offen, ob die Kundmachung schon am Werktag davor
   geschehen muss (die Kundmachung auf einer Homepage wäre auch am freien Tag möglich). Zwischen dem früheren und dem späteren Tag: `offen`.
2. **Zulassung:** §§ 10, 17 und 24 ordnen an, wer zuzulassen ist („sind zuzulassen“); § 31 („dürfen nur“) nennt nur notwendige Bedingungen.
   Die Voraussetzungen des § 4 bzw. § 22 Abs 1 StBSpG sind nicht gelesen und eine Eingabe (`Wertung`).
3. **§ 10 Abs 2:** Verlangt werden ein Kurs (Vorbereitungskurs des Bergsportführerverbandes oder der genannte Schullehrgang), der positive
   Kursabschluss des Moduls Hochtouren II und die Praxis nach § 6 Abs 2. Ob eine nach § 34 anerkannte Ausbildung den Kurs ersetzt, ergibt sich aus
   § 34 („ersetzt die Teilnahme“); § 17 nennt § 36 nicht ausdrücklich, § 36 sagt aber „ersetzt“ (Anwendung).
4. **Wiederholung:** §§ 19 Abs 4 und 33 Abs 4 gleichen § 12 Abs 4 (`Ausbildung.folge`); bei der Sportkletterlehrerprüfung (§ 26) gilt die
   Wiederholung einzelner Gegenstände nur für die theoretische Prüfung, und eine negative praktische Teilprüfung führt zur Wiederholung der
   gesamten Prüfung (Abs 5).

## Nicht modelliert

* §§ 9, 16, 23, 30: Inhalt der Ausschreibung (Ort, Zeit, Voraussetzungen, Anmeldungsfrist) und Teilprüfungen (§ 9 Abs 2).
* § 10 Abs 1 und 3, § 17 Abs 1 und 3, § 24 Abs 1 und 3: Antragstelle und Versagung durch schriftlichen Bescheid.
* §§ 11, 18, 25, 32: Durchführung, Protokoll, mündliche Ablegung durch Beschluss der Prüfungskommission, Prüfungstage, Akteneinsicht; die
  Notenstufen der §§ 19, 26, 33 wie in `Ausbildung.Note`, die Zeugnisse.
* § 26 Abs 4 Z 1 und 2 nach einer Wiederholung der gesamten theoretischen Prüfung: wie § 12 (`Ausbildung.folgeNachGesamt`).
-/
-- Modultabelle: §§ 9, 10, 16, 17, 19, 23, 24, 26, 30, 31, 33 StBSpG-DVO (Ausschreibung, Zulassung, Wiederholung) | `stmk_kundmachung_mit_abstand`, `stmk_praktisch_negativ_ganze`

namespace AustrianLawLean.StBSpGDVO.Pruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.StBSpGDVO.Ausbildung

/-- Die vier Prüfungen der Verordnung. -/
inductive Beruf where
  | bergfuehrer | canyoning | sportklettern | bergwandern
  deriving DecidableEq, Repr

/-- §§ 9, 16, 23: die Ausschreibung ist spätestens einen Monat vorher kundzumachen. § 30 nennt für die Bergwanderführerprüfung keine Frist. -/
def Beruf.kundmachungsfrist : Beruf → Bool
  | .bergwandern => false
  | _ => true

/-- Der gleiche Tag im Vormonat von `termin`, geklemmt auf das Monatsende. -/
def vormonatstag (termin : Datum) : Datum :=
  let j := if termin.monat == 1 then termin.jahr - 1 else termin.jahr
  let m := if termin.monat == 1 then 12 else termin.monat - 1
  ⟨j, m, min termin.tag (Datum.tageImMonat j m)⟩

/-- Die späteste in Betracht kommende Kundmachung: ist der Termin der letzte Tag seines Monats, der letzte Tag des Vormonats (Lesart 1). -/
def vormonatsSpaet (termin : Datum) : Datum :=
  let v := vormonatstag termin
  if termin.tag == Datum.tageImMonat termin.jahr termin.monat then ⟨v.jahr, v.monat, Datum.tageImMonat v.jahr v.monat⟩ else v

/-- Der früheste in Betracht kommende letzte Tag: der gleiche Tag im Vormonat, oder, wenn dieser arbeitsfrei ist, der Werktag davor. -/
def vormonatsFrueh (termin : Datum) : Nat :=
  (Fristfunktion.rueckwaerts.ende (argKalender .offen) (vormonatstag termin).toTag).frueh

/-- §§ 9 Abs 1, 16, 23: ist die Kundmachung am Tag `kund` rechtzeitig? `none`: keine Aussage (Termin vor Inkrafttreten, oder die Prüfung kennt
keine Frist wie bei den Bergwanderführern). -/
def kundmachungRechtzeitig (b : Beruf) (termin kund : Datum) : Option Wertung :=
  if !b.kundmachungsfrist || Datum.lt termin fassungAb || kund.jahr < 2000 then none
  else if kund.toTag ≤ vormonatsFrueh termin then some .ja
  else if (vormonatsSpaet termin).toTag < kund.toTag then some .nein
  else some .offen

/-- **Satz (Abstand):** Wer rechtzeitig (`ja`) kundmacht, macht nicht nach dem gleichen Tag im Vormonat kund; verspätet (`nein`) ist eine
Kundmachung erst nach dem spätesten in Betracht kommenden Tag. -/
theorem stmk_kundmachung_mit_abstand (b : Beruf) (termin kund : Datum) :
    (kundmachungRechtzeitig b termin kund = some .ja → kund.toTag ≤ vormonatsFrueh termin) ∧
    (kundmachungRechtzeitig b termin kund = some .nein → (vormonatsSpaet termin).toTag < kund.toTag) := by
  unfold kundmachungRechtzeitig
  constructor <;> intro h <;> split at h <;> (try contradiction) <;> split at h <;> (try assumption) <;>
    (try split at h) <;> simp_all

/-! ## Zulassung -/

/-- Die Voraussetzungen der Zulassung zur Berg- und Schiführerprüfung (§ 10 Abs 2). -/
structure ZulassungBergfuehrer where
  /-- § 4 StBSpG (nicht gelesen). -/
  stbspg4 : Wertung
  /-- Vorbereitungskurs, Schullehrgang oder anerkannte Ausbildung besucht. -/
  kurs : Bool
  /-- Positiver Kursabschluss des Moduls Hochtouren II. -/
  hochtouren2Positiv : Bool
  /-- Die erforderliche Praxis nach § 6 Abs 2 ist nachgewiesen. -/
  praxisNachgewiesen : Bool

/-- § 10 Abs 2: zuzulassen sind Personen, die alle Voraussetzungen erfüllen. -/
def zulassungBergfuehrer (z : ZulassungBergfuehrer) : Wertung :=
  if !z.kurs || !z.hochtouren2Positiv || !z.praxisNachgewiesen then .nein else z.stbspg4

/-- § 17 Abs 2: Voraussetzungen nach § 4 StBSpG, Kurs und Praxis nach § 15 Abs 2. -/
def zulassungCanyoning (stbspg4 : Wertung) (kurs praxisNachgewiesen : Bool) : Wertung :=
  if !kurs || !praxisNachgewiesen then .nein else stbspg4

/-- § 24 Abs 2: Voraussetzungen nach § 4 StBSpG und erfolgreicher Lehrgang oder Anerkennung nach § 38. -/
def zulassungSportklettern (stbspg4 : Wertung) (lehrgangErfolgreich anerkannt38 : Bool) : Wertung :=
  if !lehrgangErfolgreich && !anerkannt38 then .nein else stbspg4

/-- § 31: „dürfen nur“: fehlt eine Voraussetzung, ist die Zulassung ausgeschlossen; sind alle erfüllt, sagt § 31 nicht, dass zuzulassen ist
(`offen`). -/
def zulassungBergwandern (stbspg22 : Wertung) (kursOderAnerkannt : Bool) : Wertung :=
  if !kursOderAnerkannt then .nein else match stbspg22 with
    | .nein => .nein
    | _ => .offen

/-! ## Wiederholung -/

/-- § 19 Abs 4 (Canyoningführer), § 33 Abs 4 (Bergwanderführer), § 26 Abs 4 und 5 (Sportkletterlehrer): die Folge der Beurteilungen. `praktischNegativ`
ist nur bei der Sportkletterlehrerprüfung von Belang (§ 26 Abs 5). -/
def folgeBeruf (b : Beruf) (theorie : List Beurteilung) (praktischNegativ : Bool) : Folge :=
  if b == .sportklettern && praktischNegativ then .ganzeWiederholen else folge theorie

/-- **Satz (§ 26 Abs 5):** Eine negativ beurteilte praktische Teilprüfung der Sportkletterlehrerprüfung führt zur Wiederholung der gesamten
Prüfung, unabhängig von den Noten der übrigen Gegenstände. -/
theorem stmk_praktisch_negativ_ganze (theorie : List Beurteilung) : folgeBeruf .sportklettern theorie true = .ganzeWiederholen := rfl

/-- **Satz (nur beim Sportklettern):** Bei den anderen Berufen ändert eine negative praktische Teilprüfung die Folge nicht: § 19 und § 33
haben keine Regel wie § 26 Abs 5. -/
theorem stmk_praktisch_unerheblich (b : Beruf) (h : b ≠ .sportklettern) (theorie : List Beurteilung) :
    folgeBeruf b theorie true = folgeBeruf b theorie false := by
  cases b <;> first | exact absurd rfl h | rfl

/-! ## Stichtag -/

/-- §§ 10, 17, 24, 31 mit Stichtag (Tag der Entscheidung über die Zulassung): vor dem 13. November 2023 keine Aussage. -/
def zulassungAm (stichtag : Datum) (w : Wertung) : Option Wertung :=
  if Datum.lt stichtag fassungAb then none else some w

/-- §§ 19, 26, 33 mit Stichtag (Tag der Prüfung): vor dem 13. November 2023 keine Aussage. -/
def folgeBerufAm (stichtag : Datum) (b : Beruf) (theorie : List Beurteilung) (praktischNegativ : Bool) : Option Folge :=
  if Datum.lt stichtag fassungAb then none else some (folgeBeruf b theorie praktischNegativ)

/-! ## Beispiele -/

example : kundmachungRechtzeitig .bergfuehrer ⟨2024, 6, 15⟩ ⟨2024, 5, 15⟩ = some .ja := by decide +kernel
example : kundmachungRechtzeitig .bergfuehrer ⟨2024, 6, 15⟩ ⟨2024, 5, 16⟩ = some .nein := by decide +kernel
example : kundmachungRechtzeitig .canyoning ⟨2024, 3, 31⟩ ⟨2024, 2, 29⟩ = some .ja := by decide +kernel
example : kundmachungRechtzeitig .canyoning ⟨2024, 3, 31⟩ ⟨2024, 3, 1⟩ = some .nein := by decide +kernel
/-- Termin 30. April 2024: der 30. März ist ein Samstag, der Werktag davor ist der Karfreitag (29. März). -/
example : kundmachungRechtzeitig .sportklettern ⟨2024, 4, 30⟩ ⟨2024, 3, 29⟩ = some .ja := by decide +kernel
example : kundmachungRechtzeitig .sportklettern ⟨2024, 4, 30⟩ ⟨2024, 3, 31⟩ = some .offen := by decide +kernel
example : kundmachungRechtzeitig .sportklettern ⟨2024, 4, 30⟩ ⟨2024, 4, 1⟩ = some .nein := by decide +kernel
example : kundmachungRechtzeitig .bergwandern ⟨2024, 6, 15⟩ ⟨2024, 6, 14⟩ = none := by decide +kernel
example : kundmachungRechtzeitig .bergfuehrer ⟨2023, 11, 12⟩ ⟨2023, 10, 1⟩ = none := by decide +kernel
example : kundmachungRechtzeitig .bergfuehrer ⟨2025, 1, 15⟩ ⟨2024, 12, 16⟩ = some .nein := by decide +kernel

example : zulassungBergfuehrer ⟨.ja, true, true, true⟩ = .ja := by decide
example : zulassungBergfuehrer ⟨.offen, true, true, true⟩ = .offen := by decide
example : zulassungBergfuehrer ⟨.ja, true, false, true⟩ = .nein := by decide
example : zulassungCanyoning .ja true true = .ja ∧ zulassungCanyoning .ja true false = .nein := by decide
example : zulassungSportklettern .ja false true = .ja ∧ zulassungSportklettern .ja false false = .nein := by decide
example : zulassungBergwandern .ja true = .offen ∧ zulassungBergwandern .nein true = .nein ∧ zulassungBergwandern .ja false = .nein := by decide

example : folgeBeruf .sportklettern [(Note.nichtGenuegend, 0)] false = .gegenstandWiederholen := by decide
example : folgeBeruf .canyoning [(Note.nichtGenuegend, 0)] true = .gegenstandWiederholen := by decide
example : folgeBeruf .bergwandern [(Note.nichtGenuegend, 0), (Note.nichtGenuegend, 0)] false = .ganzeWiederholen := by decide
example : folgeBeruf .canyoning [(Note.nichtGenuegend, 2)] false = .keineWiederholungMehr := by decide

example : zulassungAm ⟨2023, 11, 12⟩ (zulassungCanyoning .ja true true) = none := by decide
example : zulassungAm ⟨2023, 11, 13⟩ (zulassungCanyoning .ja true true) = some .ja := by decide
example : folgeBerufAm ⟨2023, 11, 12⟩ .sportklettern [] true = none := by decide
example : folgeBerufAm ⟨2023, 11, 13⟩ .sportklettern [] true = some .ganzeWiederholen := by decide

end AustrianLawLean.StBSpGDVO.Pruefung
