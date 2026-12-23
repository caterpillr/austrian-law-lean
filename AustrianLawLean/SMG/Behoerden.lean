import AustrianLawLean.SMG.Geltung

/-!
# Suchtmittelgesetz: Überwachungsbehörden (§ 23 SMG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 23 (`NOR40203912`).

Zitate:
* **§ 23 SMG:**
  * § 23 Abs 1 Satz 1: „Dem Bundesminister oder der Bundesministerin für Gesundheit obliegt die Besorgung der Geschäfte einer besonderen Verwaltungsdienststelle zur Überwachung des Verkehrs und der Gebarung mit Suchtmitteln nach Art. 17 der Einzigen Suchtgiftkonvention und Art. 6 des Übereinkommens über psychotrope Stoffe einschließlich der Evidenthaltung der dafür erforderlichen Daten.“
  * § 23 Abs 1 Satz 2: „Bundesgesetzliche Bestimmungen, mit denen Aufgaben der Überwachung im Hinblick auf Suchtmittel anderen Behörden übertragen werden, bleiben unberührt.“
  * § 23 Abs 2 Satz 1: „Dem Bundesminister oder der Bundesministerin für Gesundheit obliegt ferner die Überwachung des Verkehrs und der Gebarung mit Drogenausgangsstoffen.“
  * § 23 Abs 2 Satz 2: „Bundesgesetzliche Bestimmungen, mit denen Aufgaben der Überwachung im Hinblick auf Drogenausgangsstoffe anderen Behörden übertragen werden, bleiben unberührt.“
  * § 23 Abs 2 Satz 3: „Die Bezirksverwaltungsbehörden haben über Ersuchen des Bundesministeriums für Gesundheit, Familie und Jugend bei der Überwachung des Verkehrs und der Gebarung mit Drogenausgangsstoffen gemäß den §§ 19 bis 21 mitzuwirken.“
  * § 23 Abs 3 Satz 1: „Die Geschäfte der zuständigen nationalen Behörde nach der Verordnung (EG) Nr. 273/2004 betreffend Drogenausgangsstoffe obliegen“
  * § 23 Abs 3 Z 1: „hinsichtlich Art. 3 Abs. 1, 2, 4, 5, 6, 6b, 6c und 7, Art. 8 Abs. 2, Art. 11 Abs. 1 und 2, Art. 13 bis 13b sowie Art. 16 in Verbindung mit Art. 12, Art. 13 bis 13b sowie Art. 16 dem Bundesminister oder der Bundesministerin für Gesundheit,“
  * § 23 Abs 3 Z 2: „hinsichtlich Art. 4 Abs. 3 in seinem jeweiligen Wirkungsbereich dem Bundesminister oder der Bundesministerin für Finanzen oder für Inneres,“
  * § 23 Abs 3 Z 3: „hinsichtlich Art. 5 Abs. 5, Art. 8 Abs. 4, Art. 9 Abs. 3 sowie Art. 10 im jeweiligen Wirkungsbereich dem Bundesminister oder der Bundesministerin für Gesundheit, für Finanzen oder für Inneres,“
  * § 23 Abs 3 Z 4: „hinsichtlich Art. 8 Abs. 1 dem Bundesminister oder der Bundesministerin für Inneres.“
  * § 23 Abs 3 Schlussteil: „Der Bundesminister oder die Bundesministerin für Finanzen und für Inneres haben dem Bundesminister oder der Bundesministerin für Gesundheit alle für die Vollziehung des Art. 16 Abs. 1 erforderlichen Informationen zu übermitteln.“
  * § 23 Abs 4 Satz 1: „Die Geschäfte der zuständigen nationalen Behörde nach der Verordnung (EG) Nr. 111/2005 zur Festlegung von Vorschriften für die Überwachung des Handels mit Drogenausgangsstoffen zwischen der Union und Drittländern obliegen“
  * § 23 Abs 4 Z 1 Satz 1: „hinsichtlich Art. 4, Art. 10 Abs. 1 und.“
  * § 23 Abs 4 Z 1 Satz 2: „3, Art. 26 Abs. 1 und 3a sowie Art. 27 im jeweiligen Wirkungsbereich dem Bundesminister oder der Bundesministerin für Gesundheit, für Finanzen oder für Inneres,“
  * § 23 Abs 4 Z 2: „hinsichtlich Art. 6 Abs. 1 und 2, Art. 7 Abs. 1 und 2, Art. 9 Abs. 2, Art. 11, Art. 12, Art. 13 Abs. 2, Art. 16, Art. 19, Art. 21 Abs. 2, Art. 24, Art. 26 Abs. 5, Art. 32, Art. 32a sowie Art. 33 dem Bundesminister oder der Bundesministerin für Gesundheit,“
  * § 23 Abs 4 Z 3: „hinsichtlich Art. 8 Abs. 1 sowie Art. 26 Abs. 2 im jeweiligen Wirkungsbereich dem Bundesminister oder der Bundesministerin für Finanzen oder für Inneres,“
  * § 23 Abs 4 Z 4: „hinsichtlich Art. 9 Abs. 1 dem Bundesminister oder der Bundesministerin für Inneres,“
  * § 23 Abs 4 Z 5: „hinsichtlich Art. 14 Abs. 1 und 2 dem Bundesminister oder der Bundesministerin für Finanzen.“
  * § 23 Abs 4 Schlussteil: „Der Bundesminister oder die Bundesministerin für Finanzen und der Bundesminister oder die Bundesministerin für Inneres haben dem Bundesminister oder der Bundesministerin für Gesundheit alle für die Vollziehung des Art. 32 erforderlichen Informationen zu übermitteln.“
  * § 23 Abs 5 Satz 1: „Die Geschäfte der zuständigen nationalen Behörde im Sinne der Delegierten Verordnung (EU) 2015/1011 der Kommission, ABl. Nr. L 162/12 vom 27.6.2015, zur Ergänzung der Verordnungen (EG) Nr. 273/2004 sowie Nr. 111/2005 obliegen, soweit darin nicht auf die sich bereits aus Abs. 3 oder 4 ergebenden Zuständigkeiten Bezug genommen wird, dem Bundesminister oder der Bundesministerin für Gesundheit.“
  * § 23 Abs 5 Satz 2: „Der Bundesminister oder die Bundesministerin für Inneres und der Bundesminister oder die Bundesministerin für Finanzen haben dem Bundesminister oder der Bundesministerin für Gesundheit die im Art. 13 bezeichneten Informationen über die Anwendung von Überwachungsmaßnahmen in ihrem jeweiligen Wirkungsbereich bis zum 10. Jänner, 10. April, 10. Juli und 10. Oktober jedes Jahres für das jeweils vorausgegangene Kalendervierteljahr zu melden.“
  * § 23 Abs 6: „Die Geschäfte der zuständigen nationalen Behörde im Sinne der Durchführungsverordnung (EU) 2015/1013 der Kommission, ABl. Nr. L 162/33 vom 27.6.2015 obliegen, soweit darin nicht auf die sich bereits aus Abs. 3 oder 4 ergebenden Zuständigkeiten Bezug genommen wird, dem Bundesminister oder der Bundesministerin für Gesundheit.“
  * § 23 Abs 7: „Der Bundesminister oder die Bundesministerin für Gesundheit hat Formblätter für die Aus- und Einfuhrgenehmigung von Drogenausgangsstoffen aufzulegen.“
  * § 23 Abs 8: „Die zur Anwendung dieses Bundesgesetzes erforderlichen Daten dürfen zum Zweck des automationsunterstützten Datenverkehrs ermittelt und verarbeitet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (Rechtssätze zu § 23): 0 Treffer.

## Spannungen

* **Art:** Unstimmigkeit im Wortlaut.
  **Wortlaut:** § 23 Abs 4 Z 1 lautet „hinsichtlich Art. 4, Art. 10 Abs. 1 und.“ und setzt mit „3, Art. 26 Abs. 1 und 3a sowie Art. 27“ fort.
  **Rechtsprechung:** keine gefunden.
  **Modell:** Die Lesart ist Art 10 Abs 1 und 3 (Schreibversehen im RIS-Text).
* **Art:** Unstimmigkeit im Wortlaut.
  **Wortlaut:** § 23 Abs 3 Z 1 nennt „Art. 13 bis 13b sowie Art. 16“ zweimal, die zweite Nennung nach „in Verbindung mit Art. 12,“.
  **Rechtsprechung:** keine gefunden.
  **Modell:** Das Ergebnis ändert sich nicht; Art 12 allein ist nicht genannt.
* **Art:** Verweis ins Ungefähre.
  **Wortlaut:** § 23 Abs 2 Satz 3 nennt das „Bundesministeriums für Gesundheit, Familie und Jugend“.
  **Rechtsprechung:** keine gefunden.
  **Modell:** Die heutige Zuständigkeit nach dem Bundesministeriengesetz ist nicht gelesen; das Modell nennt das Ministerium wie der Text.

## Befunde

* **Die Zuständigkeit hängt vom Artikel und Absatz der jeweiligen EU-Verordnung ab (`smgZustaendig273`, `smgZustaendig111`).**
* **Die Meldung über Überwachungsmaßnahmen ist vierteljährlich an festen Tagen fällig (`smgMeldestichtage`).**

**Annahmen:** Die Zuständigkeiten ‚im jeweiligen Wirkungsbereich‘ führt das Modell als Liste aller genannten Ressorts; welches davon im Einzelfall betroffen ist, sagt der Text nicht.

## Nicht modelliert

* Die Verordnungen (EG) Nr. 273/2004, (EG) Nr. 111/2005 und die Verordnungen (EU) 2015/1011 und 2015/1013 selbst.
* @nicht-modelliert p23/abs1/satz1: Organisation der Verwaltungsdienststelle.
* @nicht-modelliert p23/abs1/satz2: Vorbehalt anderer Zuständigkeiten.
* @nicht-modelliert p23/abs2/satz1: Ressortzuweisung der Überwachung der Drogenausgangsstoffe ohne weitere Unterscheidung.
* @nicht-modelliert p23/abs2/satz2: Vorbehalt anderer Zuständigkeiten.
* @nicht-modelliert p23/abs2/satz3: Amtshilfe der Bezirksverwaltungsbehörden auf Ersuchen.
* @nicht-modelliert p23/abs7: Organisatorische Pflicht zu Formblättern.
* @nicht-modelliert p23/abs8: Allgemeine Datenverarbeitungsermächtigung.
* @nicht-modelliert p23/abs3/s1: Informationspflicht zwischen Ressorts.
* @nicht-modelliert p23/abs4/s1: Informationspflicht zwischen Ressorts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 SMG (zuständige Behörden für Drogenausgangsstoffe) | `smgZustaendig273`, `smgZustaendig111`, `smgMeldestichtage`

namespace AustrianLawLean.SMG.Behoerden

open AustrianLawLean.Grundlagen

def heute : Datum := ⟨2026, 12, 23⟩

/-- Die in § 23 genannten Ressorts. -/
inductive Ressort where
  | gesundheit
  | finanzen
  | inneres
  deriving DecidableEq, Repr

/-- Die drei Ressorts, „im jeweiligen Wirkungsbereich“. -/
def alle : List Ressort := [.gesundheit, .finanzen, .inneres]

/-- § 23 Abs 3 (Verordnung (EG) Nr. 273/2004): Wer ist für den Artikel und Absatz zuständig? Leere Liste: § 23 Abs 3 nennt ihn nicht.

    @key p23/abs3/satz1
    @key p23/abs3/z1
    @key p23/abs3/z2
    @key p23/abs3/z3
    @key p23/abs3/z4 -/
def regel273 (artikel absatz : String) : List Ressort :=
  match artikel, absatz with
  | "3", "1" | "3", "2" | "3", "4" | "3", "5" | "3", "6" | "3", "6b" | "3", "6c" | "3", "7" | "8", "2" | "11", "1"
  | "11", "2" => [.gesundheit]
  | "13", _ | "13a", _ | "13b", _ | "16", _ => [.gesundheit]
  | "4", "3" => [.finanzen, .inneres]
  | "5", "5" | "8", "4" | "9", "3" => alle
  | "10", _ => alle
  | "8", "1" => [.inneres]
  | _, _ => []

/-- § 23 Abs 4 (Verordnung (EG) Nr. 111/2005).

    @key p23/abs4/satz1
    @key p23/abs4/z1/satz1
    @key p23/abs4/z1/satz2
    @key p23/abs4/z2
    @key p23/abs4/z3
    @key p23/abs4/z4
    @key p23/abs4/z5 -/
def regel111 (artikel absatz : String) : List Ressort :=
  match artikel, absatz with
  | "4", _ | "10", "1" | "10", "3" | "26", "1" | "26", "3a" | "27", _ => alle
  | "6", "1" | "6", "2" | "7", "1" | "7", "2" | "9", "2" | "11", _ | "12", _ | "13", "2" | "16", _ | "19", _ | "21", "2"
  | "24", _ | "26", "5" | "32", _ | "32a", _ | "33", _ => [.gesundheit]
  | "8", "1" | "26", "2" => [.finanzen, .inneres]
  | "9", "1" => [.inneres]
  | "14", "1" | "14", "2" => [.finanzen]
  | _, _ => []

/-- Zuständige Ressorts nach § 23 Abs 3 an einem Tag. -/
def zustaendig273 (tag : Datum) (artikel absatz : String) : Option (List Ressort) :=
  Geltung.ab Geltung.ab2018 tag (regel273 artikel absatz)

def zustaendig111 (tag : Datum) (artikel absatz : String) : Option (List Ressort) :=
  Geltung.ab Geltung.ab2018 tag (regel111 artikel absatz)

/-- Worauf die Delegierte Verordnung 2015/1011 oder die Durchführungsverordnung 2015/1013 verweist. -/
inductive Bezug where
  /-- Kein Bezug auf Zuständigkeiten aus Abs 3 oder 4. -/
  | keiner
  | verordnung273 (artikel absatz : String)
  | verordnung111 (artikel absatz : String)
  deriving DecidableEq, Repr

/-- § 23 Abs 5 Satz 1 und Abs 6: Soweit sich nicht aus Abs 3 oder 4 eine Zuständigkeit ergibt, ist es das
    Gesundheitsministerium. Ein Bezug auf eine Stelle, die Abs 3 oder 4 nicht nennt, gilt wie keiner (Lesart).

    @key p23/abs5/satz1
    @key p23/abs6 -/
def zustaendigDurchfuehrung (tag : Datum) (b : Bezug) : Option (List Ressort) :=
  let aus : List Ressort := match b with
    | .keiner => []
    | .verordnung273 a c => regel273 a c
    | .verordnung111 a c => regel111 a c
  Geltung.ab Geltung.ab2018 tag (if aus.isEmpty then [.gesundheit] else aus)

/-- § 23 Abs 5 Satz 2: Bis wann Inneres und Finanzen über das Kalendervierteljahr `quartal` (1 bis 4) des Jahres `jahr` melden.

    @key p23/abs5/satz2 -/
def meldefrist (tag : Datum) (jahr quartal : Nat) : Option (Option Datum) :=
  Geltung.ab Geltung.ab2018 tag
    (match quartal with
     | 1 => some ⟨jahr, 4, 10⟩
     | 2 => some ⟨jahr, 7, 10⟩
     | 3 => some ⟨jahr, 10, 10⟩
     | 4 => some ⟨jahr + 1, 1, 10⟩
     | _ => none)

theorem smgZustaendig273 :
    ([("3", "1"), ("3", "2"), ("3", "4"), ("3", "5"), ("3", "6"), ("3", "6b"), ("3", "6c"), ("3", "7"), ("8", "2"),
        ("11", "1"), ("11", "2"), ("13", "1"), ("13a", ""), ("13b", ""), ("16", "1")].map fun p => regel273 p.1 p.2)
      = List.replicate 15 [.gesundheit]
      ∧ regel273 "4" "3" = [.finanzen, .inneres]
      ∧ alle = [.gesundheit, .finanzen, .inneres]
      ∧ [regel273 "5" "5", regel273 "8" "4", regel273 "9" "3", regel273 "10" "1"] = List.replicate 4 alle
      ∧ regel273 "8" "1" = [.inneres]
      ∧ regel273 "3" "3" = [] ∧ regel273 "12" "1" = [] ∧ regel273 "14" "" = []
      ∧ zustaendig273 heute "8" "1" = some [.inneres] ∧ zustaendig273 ⟨2018, 5, 24⟩ "8" "1" = none := by decide

theorem smgZustaendig111 :
    ([("4", ""), ("10", "1"), ("10", "3"), ("26", "1"), ("26", "3a"), ("27", "")].map fun p => regel111 p.1 p.2)
        = List.replicate 6 alle
      ∧ ([("6", "1"), ("6", "2"), ("7", "1"), ("7", "2"), ("9", "2"), ("11", ""), ("12", ""), ("13", "2"), ("16", ""),
          ("19", ""), ("21", "2"), ("24", ""), ("26", "5"), ("32", ""), ("32a", ""), ("33", "")].map
          fun p => regel111 p.1 p.2) = List.replicate 16 [.gesundheit]
      ∧ regel111 "8" "1" = [.finanzen, .inneres] ∧ regel111 "26" "2" = [.finanzen, .inneres]
      ∧ regel111 "9" "1" = [.inneres] ∧ regel111 "14" "1" = [.finanzen] ∧ regel111 "14" "2" = [.finanzen]
      ∧ regel111 "10" "2" = [] ∧ regel111 "14" "3" = []
      ∧ zustaendig111 heute "9" "1" = some [.inneres] ∧ zustaendig111 ⟨2018, 5, 24⟩ "9" "1" = none := by decide

theorem smgDurchfuehrung :
    zustaendigDurchfuehrung heute .keiner = some [.gesundheit]
      ∧ zustaendigDurchfuehrung heute (.verordnung273 "8" "1") = some [.inneres]
      ∧ zustaendigDurchfuehrung heute (.verordnung111 "14" "1") = some [.finanzen]
      ∧ zustaendigDurchfuehrung heute (.verordnung273 "12" "1") = some [.gesundheit]
      ∧ zustaendigDurchfuehrung ⟨2018, 5, 24⟩ .keiner = none := by decide

/-- Die Stichtage sind fest; das vierte Quartal ist im Jänner des Folgejahres fällig. -/
theorem smgMeldestichtage :
    meldefrist heute 2026 1 = some (some ⟨2026, 4, 10⟩) ∧ meldefrist heute 2026 2 = some (some ⟨2026, 7, 10⟩)
      ∧ meldefrist heute 2026 3 = some (some ⟨2026, 10, 10⟩) ∧ meldefrist heute 2026 4 = some (some ⟨2027, 1, 10⟩)
      ∧ meldefrist heute 2026 5 = some none ∧ meldefrist ⟨2018, 5, 24⟩ 2026 1 = none := by decide

end AustrianLawLean.SMG.Behoerden
