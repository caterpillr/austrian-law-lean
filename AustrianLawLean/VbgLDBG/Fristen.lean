import AustrianLawLean.Berufsanerkennung.Fristen

/-!
# Vorarlberg: Fristen nach dem Landes-Dienstleistungs- und Berufsrechtsgesetz

Landesrecht Vorarlberg, Gesetzesnummer 20000091 (RIS: Landes-Dienstleistungs- und Berufsrechtsgesetz; im Text der
Novelle LGBl. Nr. 51/2020 Landes-Dienstleistungs- und Berufsqualifikationsgesetz). Modelliert sind die Fristen der
Genehmigungsanträge (§ 10), der Ausstellung des Europäischen Berufsausweises (§ 22 Abs 2, 3, 5 und 6) und der Ausstellung
nach einer Mängelfrist (§ 25 Abs 6).

## Geltungsbeginn

* § 10 in der Fassung, die seit 18. Jänner 2012 gilt (RIS-Dokumentnummer `LVB40001283`, unverändert).
* § 22 und § 25 in der Fassung LGBl. Nr. 58/2016, seit 13. Mai 2016 (`LVB40011740`, `LVB40011743`). Für Anträge, die
  früher eingelangt sind, gibt es nach diesen Vorschriften keine Antwort: `none`.
* Die Novelle LGBl. Nr. 51/2020 (§ 39) betrifft die hier modellierten Absätze nach der RIS-Fassung nicht.

## Lesarten

* **Entscheidungsfrist (§ 10 Abs 2).** Drei Monate, soweit das Gesetz, das den Beruf regelt, nichts anderes bestimmt;
  das Modell nimmt die Monatszahl als Eingabe. Die Frist beginnt mit dem mängelfreien Antrag (Abs 3). Eine Verlängerung
  um angemessene Zeit (einmal, mit Begründung vor Ablauf) ist eine Tatsache der Eingabe; danach ist das Ende offen.
  **Annahme:** Der Antrag ist schriftlich eingebracht (§ 10 Abs 3 Satz 1); der Tag `maengelfrei` ist der Tag, an dem er
  schriftlich und mängelfrei vorliegt. Für einen nur mündlichen Antrag rechnen die Funktionen nicht.
* **Genehmigungsfiktion (§ 10 Abs 1).** Gilt nur, soweit ein anderes Landesgesetz sie vorsieht. Das Modell nimmt das als
  Eingabe (`vorgesehen`, eine `Wertung`).
* **Ausstellungsfrist (§ 22 Abs 5).** Ein Monat ab Einlangen (Abs 2) oder zwei Monate ab Einlangen (Abs 3); beide
  Zeitpunkte sind das Einlangen. Verlängerung um höchstens zwei Wochen, die zweite nur aus besonderen Gründen.
* **Mängelfrist (§ 25 Abs 6).** Der Satz nennt „der, allenfalls verlängerten Frist nach Abs. 4“. Abs 4 setzt keine eigene
  Frist außer der Bestätigung binnen einer Woche; gemeint ist die Frist, die die Behörde mit dem Mängelbehebungsauftrag
  (§ 13 Abs 3 AVG) setzt. Das Modell nimmt deren Ablauf als Eingabe (**Lesart**).
* **Frühjahr 2020.** Nach dem COVID-19-Verwaltungsrechtlichen Begleitgesetz (`Berufsanerkennung.Fristen`).

## Nicht modelliert

* § 10 Abs 4: Die Bestätigung der Fiktion ist „so schnell wie möglich“ zu erteilen (keine Frist). Das Recht, binnen vier
  Wochen nach Zustellung einen Bescheid zu verlangen, steht als `bescheidbegehrenRechtzeitig` in diesem Modul.
* § 25 Abs 6 ohne Mängelbehebungsauftrag: nicht gerechnet.
* § 9: Empfangsbestätigung mit Angaben zur Frist (Pflichtangaben, keine Rechtsfolge).
* § 13 Abs 3 AVG: die Mängelbehebungsfrist selbst (von der Behörde gesetzt, Eingabe).
* § 22 Abs 2 bis 4 und § 24: Voraussetzungen des Europäischen Berufsausweises (gemeinsamer Ausbildungsrahmen,
  Anpassungslehrgang, Eignungsprüfung). Die Fristen des § 24 Abs 2 (eine Woche) und Abs 3 (ein Monat für die Prüfung der
  IMI-Dokumente) sind nicht gerechnet.
* § 29 Abs 2, 4 und 6 (Warnung über das IMI binnen drei Tagen nach der Entscheidung, Löschung der Daten binnen drei
  Tagen) und die Zweijahres-Erinnerung des § 26 Abs 1: nicht gerechnet.
* § 10 Abs 5: die §§ 68 bis 70 AVG (Abänderung und Wiederaufnahme von Bescheiden) für die fingierte Genehmigung:
  nicht gerechnet.
* § 23 und § 25 Abs 1 bis 5 mit Verweis auf das Recht des Herkunftsmitgliedstaates und auf Drittstaaten (§ 22 Abs 9,
  § 25 Abs 9): die Gleichstellung ist eine Tatsache der Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 22, 25 VbgLDBG | `fiktion_nur_nach_frist`

namespace AustrianLawLean.VbgLDBG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Berufsanerkennung

/-- Fassung des § 10 seit dem 18. Jänner 2012. -/
def inkraftGenehmigung : Datum := ⟨2012, 1, 18⟩

/-- Fassung der §§ 22 und 25 seit dem 13. Mai 2016 (LGBl. Nr. 58/2016). -/
def inkraftBerufsausweis : Datum := ⟨2016, 5, 13⟩

/-- § 10 Abs 2 Satz 1: die Frist, soweit das Landesgesetz des Berufs nichts anderes bestimmt. -/
def standardMonate : Nat := 3

/-- § 10 Abs 2 bis 3: rechtzeitig entschieden am Tag `tag`, Frist ab dem (schriftlichen, § 10 Abs 3 Satz 1) mängelfreien
    Antrag `maengelfrei`. Vor
    dem 18. Jänner 2012 `none`. -/
def genehmigungRechtzeitig (maengelfrei tag : Datum) (monate : Nat) (verlaengert : Bool) : Option Wertung :=
  abFassung inkraftGenehmigung maengelfrei (rechtzeitigEntschieden maengelfrei tag monate verlaengert)

/-- § 10 Abs 1 (Genehmigungsfiktion, nur wenn ein anderes Landesgesetz sie vorsieht): gilt die Genehmigung am Tag `tag`
    als erteilt? Vor dem 18. Jänner 2012 `none`. -/
def genehmigungFiktiv (vorgesehen : Wertung) (maengelfrei tag : Datum) (monate : Nat) (verlaengert : Bool) : Option Wertung :=
  abFassung inkraftGenehmigung maengelfrei (fiktionEingetreten vorgesehen maengelfrei tag monate verlaengert)

/-- § 10 Abs 4 Satz 2: Wer nach der Bestätigung einen Bescheid verlangen will, muss das binnen vier Wochen nach
    Zustellung tun. Frist der Partei nach `antragsfrist` (Werktagsregel), hier mit 28 Tagen statt Monaten; die Regel gilt,
    soweit das Landesgesetz nichts anderes bestimmt (Annahme: es bestimmt nichts anderes). Frühjahr 2020: Ob die Frist nach § 1
    Abs 1 COVID-19-VwBG unterbrochen wurde und am 1. Mai 2020 neu begann (Ende 29. Mai), ist nicht entschieden: bis dahin
    `offen`. -/
def bescheidbegehrenRechtzeitig (zustellung tag : Datum) : Option Wertung :=
  abFassung inkraftGenehmigung zustellung
    (AustrianLawLean.Grundlagen.GrundverkehrFrist.antragsfristAnhaengig zustellung (zustellung.plusTage 28) ⟨2020, 5, 29⟩ tag)

/-- § 22 Abs 2 und 5 erster Satz: Ausstellung binnen eines Monats nach dem Einlangen (Antrag über den Herkunftsstaat). -/
def ausstellungAbs2 (einlangen tag : Datum) (verlaengerungen : Nat) (zweiteBegruendet : Bool) : Option Wertung :=
  if Datum.le inkraftBerufsausweis einlangen then ausstellungRechtzeitig einlangen tag 1 verlaengerungen zweiteBegruendet
  else none

/-- § 22 Abs 3 und 5 zweiter Satz: Ausstellung oder anderes Vorgehen binnen zweier Monate nach dem Einlangen. -/
def ausstellungAbs3 (einlangen tag : Datum) (verlaengerungen : Nat) (zweiteBegruendet : Bool) : Option Wertung :=
  if Datum.le inkraftBerufsausweis einlangen then ausstellungRechtzeitig einlangen tag 2 verlaengerungen zweiteBegruendet
  else none

/-- § 22 Abs 6: gilt der Europäische Berufsausweis als ausgestellt, weil die Frist ohne Ausstellung abgelaufen ist?
    `vorgegangenInFrist`: Die Landesregierung ist innerhalb der (verlängerten) Frist sonst nach Abs 3 vorgegangen (etwa mit einer Anerkennung unter Auflagen); dann
    nicht. Ein Vorgehen erst nach Ablauf der Frist zählt nicht (`false`). `abgewiesenInFrist`: Die Landesregierung hat den
    Antrag innerhalb der (verlängerten) Frist nach Abs 4 Satz 2 mit Bescheid abgewiesen. Abs 6 nennt nur das Ausstellen und
    das Vorgehen nach Abs 3, nicht die Abweisung; ein fingierter Ausweis neben einem Abweisungsbescheid widerspräche aber dem
    Bescheid: `offen` (**Lesart**). Voraussetzung (nicht gerechnet): Sie hat den Ausweis auch nicht ausgestellt. -/
def ausstellungFiktivVbg (einlangen tag : Datum) (monate verlaengerungen : Nat)
    (zweiteBegruendet vorgegangenInFrist abgewiesenInFrist : Bool) : Option Wertung :=
  if Datum.le inkraftBerufsausweis einlangen then
    (ausstellungFiktiv einlangen tag monate verlaengerungen zweiteBegruendet).map fun w =>
      if vorgegangenInFrist then .nein else if abgewiesenInFrist then Wertung.und w .offen else w
  else none

/-- § 25 Abs 6: Ausstellung oder Abweisung binnen drei Wochen nach Ablauf der Mängelfrist `ablauf` (Lesart, siehe Kopf). -/
def ausstellungNachMangel (ablauf tag : Datum) : Option Wertung :=
  abFassung inkraftBerufsausweis ablauf
    (AustrianLawLean.Berufsanerkennung.verfahrensfrist ablauf (ablauf.plusTage 21) tag)

/-! ## Sätze -/

/-- Die Genehmigungsfiktion tritt nie vor dem Ende der Entscheidungsfrist ein: sie ist `ja` nur dort, wo die Entscheidung
    `nein` (verspätet) ist. -/
theorem fiktion_nur_nach_frist (m t : Datum) (n : Nat) (v : Bool) (h : genehmigungFiktiv .ja m t n v = some .ja) :
    genehmigungRechtzeitig m t n v = some .nein := by
  unfold genehmigungFiktiv genehmigungRechtzeitig abFassung at *
  by_cases hf : Datum.le inkraftGenehmigung m = true
  · simp only [hf, ↓reduceIte, Option.some.injEq] at h ⊢
    unfold fiktionEingetreten at h
    generalize rechtzeitigEntschieden m t n v = r at h ⊢
    cases r <;> simp_all [Wertung.nicht, Wertung.und]
  · simp only [hf] at h
    cases h

/-- Beispiel: Antrag mängelfrei am 31. Jänner 2026, drei Monate, Ende am 30. April 2026. Verlängerung und Fiktion
    wie im Kopf beschrieben. -/
example : genehmigungRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 4, 30⟩ standardMonate false = some .ja ∧
    genehmigungRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ standardMonate false = some .nein ∧
    genehmigungRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ standardMonate true = some .offen ∧
    genehmigungRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 4, 30⟩ standardMonate true = some .ja := by
  decide +kernel

/-- Beispiel (Fiktion): Hat das Gesetz die Fiktion vorgesehen, gilt die Genehmigung am 1. Mai 2026 als erteilt, am
    30. April 2026 noch nicht. Ohne Vorsehung gilt nichts; ist die Vorsehung ungeklärt, ist es `offen`. -/
example : genehmigungFiktiv .ja ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ standardMonate false = some .ja ∧
    genehmigungFiktiv .ja ⟨2026, 1, 31⟩ ⟨2026, 4, 30⟩ standardMonate false = some .nein ∧
    genehmigungFiktiv .nein ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ standardMonate false = some .nein ∧
    genehmigungFiktiv .offen ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ standardMonate false = some .offen := by
  decide +kernel

/-- Beispiel (Verschiebung): Das Ende fiel auf Samstag, den 15. August 2026; am Montag, dem 17. August,
    entscheidet die Behörde noch rechtzeitig (§ 33 Abs 2 AVG). -/
example : genehmigungRechtzeitig ⟨2026, 5, 15⟩ ⟨2026, 8, 14⟩ standardMonate false = some .ja ∧
    genehmigungRechtzeitig ⟨2026, 5, 15⟩ ⟨2026, 8, 17⟩ standardMonate false = some .ja ∧
    genehmigungRechtzeitig ⟨2026, 5, 15⟩ ⟨2026, 8, 18⟩ standardMonate false = some .nein := by
  decide +kernel

/-- Beispiel (vor der Fassung): Ein Antrag vor dem 18. Jänner 2012 hat keine Antwort nach diesem Gesetz. -/
example : genehmigungRechtzeitig ⟨2011, 12, 1⟩ ⟨2012, 1, 5⟩ standardMonate false = none := by
  decide +kernel

/-- Beispiel (Ausstellung nach Abs 2): Einlangen am 10. März 2026; ein Monat, Ende am 10. April 2026, mit einer
    Verlängerung bis höchstens 24. April 2026 ist das Ende offen bis zum 24. April. -/
example : ausstellungAbs2 ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 0 false = some .ja ∧
    ausstellungAbs2 ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ 0 false = some .nein ∧
    ausstellungAbs2 ⟨2026, 3, 10⟩ ⟨2026, 4, 24⟩ 1 false = some .offen ∧
    ausstellungAbs2 ⟨2026, 3, 10⟩ ⟨2026, 4, 25⟩ 1 false = some .nein := by
  decide +kernel

/-- Beispiel (Ausstellung nach Abs 3, Verschiebung): Einlangen am 10. März 2026, zwei Monate enden am Sonntag, dem
    10. Mai 2026; am Montag, dem 11. Mai, ist es noch rechtzeitig. -/
example : ausstellungAbs3 ⟨2026, 3, 10⟩ ⟨2026, 5, 10⟩ 0 false = some .ja ∧
    ausstellungAbs3 ⟨2026, 3, 10⟩ ⟨2026, 5, 11⟩ 0 false = some .ja ∧
    ausstellungAbs3 ⟨2026, 3, 10⟩ ⟨2026, 5, 12⟩ 0 false = some .nein := by
  decide +kernel

/-- Beispiel (Mängelfrist, § 25 Abs 6): Läuft die Mängelfrist am 1. Juni 2026 ab, sind drei Wochen bis zum 22. Juni 2026;
    am 22. Juni ist die Ausstellung noch rechtzeitig, am 23. Juni nicht. -/
example : ausstellungNachMangel ⟨2026, 6, 1⟩ ⟨2026, 6, 22⟩ = some .ja ∧
    ausstellungNachMangel ⟨2026, 6, 1⟩ ⟨2026, 6, 23⟩ = some .nein := by
  decide +kernel

/-- Beispiel (Bescheidbegehren, § 10 Abs 4): Zustellung der Bestätigung am 2. März 2026 (Montag); vier Wochen enden am
    30. März 2026 (Montag). -/
example : bescheidbegehrenRechtzeitig ⟨2020, 3, 6⟩ ⟨2020, 5, 20⟩ = some .offen ∧
    bescheidbegehrenRechtzeitig ⟨2020, 3, 6⟩ ⟨2020, 6, 2⟩ = some .nein ∧
    bescheidbegehrenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja ∧
    bescheidbegehrenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein := by
  decide +kernel

/-- Beispiel (Fiktion der Ausstellung, § 22 Abs 6): Einlangen am 10. März 2026, ein Monat; bis zum 10. April 2026 gilt der
    Ausweis nicht als ausgestellt, ab dem 11. April 2026 schon. -/
example : ausstellungFiktivVbg ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 1 0 false false false = some .nein ∧
    ausstellungFiktivVbg ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ 1 0 false false false = some .ja ∧
    ausstellungFiktivVbg ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ 1 0 false true false = some .nein ∧
    ausstellungFiktivVbg ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ 1 0 false false true = some .offen ∧
    ausstellungFiktivVbg ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 1 0 false false true = some .nein ∧
    ausstellungFiktivVbg ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ 1 0 false true true = some .nein := by
  decide +kernel

/-- Beispiel (Grenzen der Fiktion, § 22 Abs 6): am 13. Mai 2016 eingelangt gibt es eine Antwort, am Tag davor nicht; eine
    zweite Verlängerung wirkt nur, wenn sie begründet ist. -/
example : ausstellungFiktivVbg ⟨2016, 5, 13⟩ ⟨2016, 7, 1⟩ 1 0 false false false = some .ja ∧
    ausstellungFiktivVbg ⟨2016, 5, 12⟩ ⟨2016, 7, 1⟩ 1 0 false false false = none ∧
    ausstellungFiktivVbg ⟨2026, 3, 10⟩ ⟨2026, 4, 30⟩ 1 2 true false false = some .offen ∧
    ausstellungFiktivVbg ⟨2026, 3, 10⟩ ⟨2026, 4, 30⟩ 1 2 false false false = none := by
  decide +kernel

end AustrianLawLean.VbgLDBG
