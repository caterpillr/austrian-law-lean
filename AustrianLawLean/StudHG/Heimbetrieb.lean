import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Studentenheim: Zutritt, Heimvertretung, Kaution und Pflichten des Betreibers (§§ 6, 7, 8, 14, 15, 17a StudHG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Studentenheimgesetz (StudHG, BGBl. Nr. 291/1986, Gesetzesnummer
10009618, zuletzt geändert durch BGBl. I Nr. 15/2019): § 6 (`NOR40212077`), § 7 (`NOR40212078`), § 8 (`NOR40212079`), § 14
(`NOR40212085`), § 15 (`NOR40212086`), § 17a (`NOR40212088`), alle ab 1. 9. 2019. Eine künftige Fassung ist im RIS nicht angekündigt
(Gesamte Rechtsvorschrift, 13. 12. 2026).

Zitate:
* **§ 6 Abs 1 Z 2 StudHG:** „[…] das Recht, den Raum, in dem sich der Heimplatz befindet, jederzeit verschlossen zu halten. Für
  Reinigungs- oder Reparaturarbeiten ist der Zutritt für vom Heimträger bevollmächtigte Personen nach vorheriger Ankündigung zu
  gewähren. Die Ankündigung hat mindestens 48 Stunden im Voraus schriftlich zu erfolgen. Zur Abwendung einer unmittelbar drohenden
  Gefahr ist eine Ankündigung vor Betreten eines Heimplatzes nicht erforderlich; […]“
* **§ 7 Abs 1 Satz 1 und 2 StudHG:** „Die Heimbewohner eines Studentenheimes haben aus allen Heimbewohnern eine Heimvertretung und
  deren Vorsitzenden für eine Dauer von höchstens zwei Jahren zu wählen. Sie hat mindestens drei Personen zu umfassen.“
* **§ 7 Abs 2 Satz 1 StudHG:** „In Studentenheimen mit nicht mehr als 30 Heimplätzen kann der Studentenheimbetreiber die
  Einrichtung einer Heimvertretung durch die Heimbewohner untersagen.“
* **§ 7 Abs 5 Satz 1, 2 und 4 StudHG:** „Die Vorsitzenden der Heimvertretungen der Studentenheime eines Studentenheimbetreibers
  wählen für eine Dauer von höchstens zwei Jahren einen Sprecher der Heimvertretungen und einen Stellvertreter. Diese müssen
  Bewohner eines Studentenheimes des jeweiligen Studentenheimbetreibers und ordentliche Studierende sein. […] Gewählt ist jene
  Person, auf die die absolute Mehrheit der Stimmen aller Vorsitzenden entfällt.“
* **§ 8 Abs 2 Satz 1 StudHG:** „Ist in einem Studentenheim spätestens zwei Monate nach Beginn des Studentenheimjahres keine
  Heimvertretung eingerichtet, kann der Studentenheimbetreiber sämtliche Maßnahmen, bei denen die Mitwirkung der Heimvertretung
  vorgesehen ist, ohne diese vornehmen.“
* **§ 14 Abs 1 StudHG:** „Der Studentenheimbetreiber kann für die ihm aus dem Benützungsvertrag künftig entstehenden Ansprüche
  gegen den Heimbewohner eine Kaution verlangen, die die Höhe des zweifachen Benützungsentgelts nicht überschreiten darf.“
* **§ 15 Abs 3 Satz 3 und 4 StudHG:** „Sie werden, sofern nicht der Studentenheimbetreiber und die Heimvertretung einen früheren
  Zeitpunkt vereinbaren, mit Beginn des übernächsten Studentenheimjahres wirksam. Eine Änderung des Heimstatuts ist den
  Heimbewohnern vom Studentenheimbetreiber rechtzeitig vor Vertragsverlängerung zur Kenntnis zu bringen.“ („Sie“: Änderungen des
  Heimstatuts, Satz 1.)
* **§ 17a StudHG:** „Studentenheimbetreiber, die über mehr als 500 Heimplätze verfügen, sind verpflichtet, jährlich einen
  schriftlichen Jahresabschluss samt Prüfungsbericht durch einen Wirtschaftstreuhänder oder Wirtschaftsprüfer zu erstellen.“

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "StudHG"` beim OGH (`Justiz`), ein Treffer (RS0133964, nur zu § 12, siehe
`StudHG.Vertrag`); beim VwGH und VfGH je 0 Treffer. Zu den hier modellierten Bestimmungen wurde keine Entscheidung gefunden.

## Lesarten

* **Zweifaches Benützungsentgelt (§ 14 Abs 1):** Das Gesetz sagt nicht, welcher Zeitraum das „Benützungsentgelt“ umfasst. Das
  Modell nimmt das Entgelt, das je Zahlungszeitraum des Benützungsvertrags geschuldet wird (üblich: monatlich), als Eingabe
  (`entgelt`) und vergleicht die Kaution mit dem Doppelten dieses Betrags.
* **Zwei Monate nach Beginn (§ 8 Abs 2):** Das Modell lässt das Recht des Betreibers an dem Tag beginnen, der zwei Monate nach
  dem Beginntag des Studentenheimjahres liegt (Monatsfrist wie `Grundlagen.Datum.plusMonate`); das Wort „spätestens“ wird so
  gelesen, dass die Heimvertretung bis zum Vortag dieses Tages eingerichtet sein muss; an diesem Tag selbst darf der Betreiber ohne sie handeln.
* **Übernächstes Studentenheimjahr (§ 15 Abs 3):** Gezählt vom laufenden Studentenheimjahr, in dem die Änderung des Heimstatuts
  zustande kommt: Das Studentenheimjahr, das auf das nächste folgt. Der Beginn ist der Beginntag des laufenden Jahres plus 24 Monate.
* **Gefahr (§ 6 Abs 1 Z 2 Satz 4):** `zuGewaehren` bei Gefahr ist Lesart: Satz 4 nimmt der Gefahr nur die Pflicht zur Ankündigung; dass
  dann Zutritt zu gewähren ist, folgt aus Zweck und Zusammenhang, nicht ausdrücklich aus dem Wortlaut.
* **Zutritt (§ 6 Abs 1 Z 2):** `nichtZuGewaehren` bei fehlender Ankündigung ist die Lesart, dass das Recht auf Verschluss dann
  vorgeht; eine andere Rechtsfolge nennt das Gesetz nicht.

## Befunde

* **Absolute Mehrheit schließt Doppelwahl aus:** Auf zwei verschiedene Personen können nie zugleich mehr als die Hälfte aller
  Stimmen entfallen (`sprecher_hoechstens_einer`); bei Stimmengleichheit zweier Bewerber mit der Hälfte der Stimmen ist
  keiner gewählt (`sprecher_grenze`).
* **Die Grenze von 30 und 500 Plätzen liegt je auf einer Seite:** Ein Heim mit 30 Heimplätzen darf die Heimvertretung noch
  untersagen, eines mit 31 nicht; ein Betreiber mit 500 Heimplätzen braucht noch keinen Jahresabschluss, mit 501 schon
  (`untersagung_grenze`, `jahresabschluss_grenze`).
* **Kaution:** Das Doppelte des Entgelts ist zulässig, ein Cent mehr nicht (`kaution_grenze`); jeder zulässige Betrag liegt
  unter oder bei der Grenze (`kaution_monoton`: eine kleinere Kaution bleibt zulässig).

## Nicht modelliert

* § 6 Abs 1 Z 1, 3 und 4, Abs 2 und 3, § 7 Abs 3 und 4 (Heimvertretungsordnung, Unterstützung durch den Betreiber), § 8 Abs 1 und
  3 bis 6, § 8 Abs 2 Satz 3 (das Anhörungsrecht der Ombudsstelle für Studierende nach § 12 Abs 2 bleibt unberührt), § 8 Abs 2 Satz 2 (Maßnahmen bei Gefahr in Verzug oder ohne Heimvertretung nach § 7 Abs 2 „auch vor Ablauf des ersten
  Monats“; Satz 2 knüpft mit „auch“ an den ersten Monat an, Satz 1 dagegen an zwei Monate, sodass offen bleibt, was zwischen dem Ablauf
  des ersten und des zweiten Monats gilt; dieses Modul rechnet es nicht, `StudHG.Ausnahmen.mitwirkungEntbehrlich` liest die
  Befugnis bei Gefahr oder Untersagung als durchgehend), § 13 (Entgelt), § 14 Abs 2 und 3 (Veranlagung der Kaution nach § 16b MRG, Verbot nachteiliger Abweichungen von den
  §§ 1109, 1096 und 1111 ABGB), § 15 Abs 1, 2, 3 Satz 1, 2 und 4 (Heimstatut: Einvernehmen, Inhalt, frühere Vereinbarung, Mitteilung vor Vertragsverlängerung), § 17 und § 17b, § 18 (Schlichtung), § 20 (kirchliche Heime).
* Wer „Heimträger bevollmächtigte Personen“ sind und ob eine Ankündigung „schriftlich“ auch elektronisch sein kann.
* Ob eine Gefahr „unmittelbar drohend“ ist: Eingabe als Zweck `gefahr` (Tatsachenfeststellung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 8, 14, 15, 17a StudHG | `sprecher_hoechstens_einer`, `kaution_monoton`, `zutritt_frueher_genuegt`

namespace AustrianLawLean.StudHG.Heimbetrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum

/-! ## Zutritt zum Heimplatz (§ 6 Abs 1 Z 2) -/

/-- Zweck eines Zutritts zum Heimplatz. -/
inductive Zweck where
  /-- Reinigungs- oder Reparaturarbeiten (Satz 2). -/
  | reinigungReparatur
  /-- Abwendung einer unmittelbar drohenden Gefahr (Satz 4). -/
  | gefahr
  /-- Ein anderer Zweck: nicht geregelt. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Ergebnis der Frage, ob der Heimbewohner Zutritt gewähren muss. -/
inductive Zutritt where
  /-- Zutritt ist zu gewähren. -/
  | zuGewaehren
  /-- Das Recht, den Raum verschlossen zu halten, geht vor (Lesart, siehe Dateikopf). -/
  | nichtZuGewaehren
  /-- Das Gesetz regelt diesen Zweck in Z 2 nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 2: Zutritt für bevollmächtigte Personen zu einem verschlossenen Heimplatz. Für Reinigungs- oder
    Reparaturarbeiten ist er nach schriftlicher Ankündigung mindestens 48 Stunden im Voraus zu gewähren, zur Abwendung einer
    unmittelbar drohenden Gefahr auch ohne Ankündigung; zu anderen Zwecken sagt Z 2 nichts. -/
def zutritt (zweck : Zweck) (schriftlich : Bool) (stundenVorher : Nat) : Zutritt :=
  match zweck with
  | .gefahr => .zuGewaehren
  | .reinigungReparatur => if schriftlich && 48 ≤ stundenVorher then .zuGewaehren else .nichtZuGewaehren
  | .sonstiges => .nichtGeregelt

/-- Beide Seiten der 48-Stunden-Grenze und der Schriftform: 48 Stunden schriftlich genügen, 47 Stunden nicht, 48 Stunden
    mündlich nicht; bei Gefahr braucht es keine Ankündigung. -/
theorem zutritt_grenze :
    zutritt .reinigungReparatur true 48 = .zuGewaehren ∧
    zutritt .reinigungReparatur true 47 = .nichtZuGewaehren ∧
    zutritt .reinigungReparatur false 48 = .nichtZuGewaehren ∧
    zutritt .gefahr false 0 = .zuGewaehren ∧
    zutritt .sonstiges true 100 = .nichtGeregelt := by
  decide

/-- **Satz (§ 6 Abs 1 Z 2):** Je früher die Ankündigung, desto eher ist Zutritt zu gewähren: Genügt eine Ankündigung `h`
    Stunden vorher, genügt auch jede frühere (größeres `h`). -/
theorem zutritt_frueher_genuegt (h h' : Nat) (hh : h ≤ h') (s : Bool) :
    zutritt .reinigungReparatur s h = .zuGewaehren → zutritt .reinigungReparatur s h' = .zuGewaehren := by
  unfold zutritt
  cases s <;> simp <;> omega

/-! ## Heimvertretung und Sprecher (§ 7, § 8 Abs 2) -/

/-- § 7 Abs 1 Satz 2: Die Heimvertretung hat mindestens drei Personen. -/
def heimvertretungGroesseOk (mitglieder : Nat) : Bool := 3 ≤ mitglieder

/-- § 7 Abs 1 Satz 1: Die Wahl gilt für höchstens zwei Jahre (24 Monate). -/
def funktionsperiodeOk (monate : Nat) : Bool := monate ≤ 24

/-- § 7 Abs 2 Satz 1: Der Betreiber kann die Einrichtung einer Heimvertretung nur in Heimen mit nicht mehr als 30 Heimplätzen
    untersagen. -/
def heimvertretungUntersagbar (heimplaetze : Nat) : Bool := heimplaetze ≤ 30

/-- Beide Seiten der Grenze von 30 Heimplätzen und der Mindestzahl und Höchstdauer. -/
theorem untersagung_grenze :
    heimvertretungUntersagbar 30 = true ∧ heimvertretungUntersagbar 31 = false ∧
    heimvertretungGroesseOk 3 = true ∧ heimvertretungGroesseOk 2 = false ∧
    funktionsperiodeOk 24 = true ∧ funktionsperiodeOk 25 = false := by
  decide

/-- § 7 Abs 5 Satz 4: Gewählt ist, wer die absolute Mehrheit der Stimmen aller Vorsitzenden hat (mehr als die Hälfte von
    `vorsitzende`; die Stimmen werden als Zahl gegeben). -/
def sprecherGewaehlt (stimmen vorsitzende : Nat) : Bool := vorsitzende < 2 * stimmen

/-- **Satz (§ 7 Abs 5 Satz 4):** Zwei verschiedene Bewerber können nicht beide gewählt sein, wenn jeder Vorsitzende nur eine
    Stimme abgibt (zusammen höchstens `vorsitzende` Stimmen). -/
theorem sprecher_hoechstens_einer (a b vorsitzende : Nat) (h : a + b ≤ vorsitzende)
    (ha : sprecherGewaehlt a vorsitzende = true) : sprecherGewaehlt b vorsitzende = false := by
  simp only [sprecherGewaehlt, decide_eq_true_eq, decide_eq_false_iff_not] at ha ⊢
  omega

/-- Beide Seiten bei sechs Vorsitzenden: Vier Stimmen sind die absolute Mehrheit, drei (genau die Hälfte) nicht; bei fünf
    Vorsitzenden genügen drei Stimmen. -/
theorem sprecher_grenze :
    sprecherGewaehlt 4 6 = true ∧ sprecherGewaehlt 3 6 = false ∧ sprecherGewaehlt 3 5 = true ∧
    sprecherGewaehlt 2 5 = false := by
  decide

/-- § 8 Abs 2 Satz 1: Ab dem Tag, der zwei Monate nach dem Beginn des Studentenheimjahres liegt, kann der Betreiber ohne
    Mitwirkung der Heimvertretung handeln, wenn bis dahin keine Heimvertretung eingerichtet ist. `heute` ist der Tag, für den
    gefragt wird. -/
def ohneHeimvertretungHandeln (jahresbeginn heute : Datum) (eingerichtet : Bool) : Bool :=
  !eingerichtet && Datum.le (plusMonate jahresbeginn 2) heute

/-- Beide Seiten bei Studentenheimjahr ab 1. 9. 2026: Am 31. 10. 2026 noch nicht, am 1. 11. 2026 schon; mit eingerichteter
    Heimvertretung nie. -/
theorem ohneHeimvertretung_grenze :
    ohneHeimvertretungHandeln ⟨2026, 9, 1⟩ ⟨2026, 10, 31⟩ false = false ∧
    ohneHeimvertretungHandeln ⟨2026, 9, 1⟩ ⟨2026, 11, 1⟩ false = true ∧
    ohneHeimvertretungHandeln ⟨2026, 9, 1⟩ ⟨2026, 11, 1⟩ true = false := by
  decide

/-! ## Kaution und Jahresabschluss (§ 14 Abs 1, § 17a) -/

/-- § 14 Abs 1: Die Kaution (in Cent) darf das Zweifache des Benützungsentgelts (in Cent, Lesart: je Zahlungszeitraum) nicht
    überschreiten. -/
def kautionZulaessig (entgelt kaution : Nat) : Bool := kaution ≤ 2 * entgelt

/-- **Satz (§ 14 Abs 1):** Eine kleinere Kaution bleibt zulässig, wenn eine größere es ist. -/
theorem kaution_monoton (entgelt k k' : Nat) (h : k ≤ k') (hz : kautionZulaessig entgelt k' = true) :
    kautionZulaessig entgelt k = true := by
  simp only [kautionZulaessig, decide_eq_true_eq] at hz ⊢
  omega

/-- Beide Seiten bei einem Entgelt von 350 €: 700,00 € sind zulässig, 700,01 € nicht. -/
theorem kaution_grenze :
    kautionZulaessig 35000 70000 = true ∧ kautionZulaessig 35000 70001 = false := by
  decide

/-- § 17a: Betreiber mit mehr als 500 Heimplätzen müssen jährlich einen Jahresabschluss mit Prüfungsbericht erstellen. -/
def jahresabschlussPflicht (heimplaetze : Nat) : Bool := 500 < heimplaetze

/-- Beide Seiten: 500 Heimplätze noch nicht, 501 schon. -/
theorem jahresabschluss_grenze :
    jahresabschlussPflicht 500 = false ∧ jahresabschlussPflicht 501 = true := by
  decide

/-! ## Änderung des Heimstatuts (§ 15 Abs 3) -/

/-- § 15 Abs 3 Satz 3: Wirksamkeit einer Änderung des Heimstatuts ohne frühere Vereinbarung: der Beginn des übernächsten
    Studentenheimjahres (Lesart: Beginntag des laufenden Jahres plus 24 Monate). -/
def aenderungWirksam (laufendesJahrBeginn : Datum) : Datum := plusMonate laufendesJahrBeginn 24

/-- Beispiel: Wird das Heimstatut im Studentenheimjahr ab 1. 9. 2026 geändert, wirkt die Änderung ab 1. 9. 2028. -/
theorem aenderungWirksam_beispiel : aenderungWirksam ⟨2026, 9, 1⟩ = ⟨2028, 9, 1⟩ := by
  decide

end AustrianLawLean.StudHG.Heimbetrieb
