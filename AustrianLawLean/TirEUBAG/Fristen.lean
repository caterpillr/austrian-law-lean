import AustrianLawLean.Berufsanerkennung.Fristen

/-!
# Tirol: Fristen nach dem EU-Berufsangelegenheiten-Gesetz

Landesrecht Tirol, Gesetzesnummer 20000613 (RIS: EU-Berufsangelegenheiten-Gesetz, Tiroler). Modelliert sind die Fristen
der Anerkennung beruflicher Qualifikationen (§ 8 Abs 6 und 7), der Ergänzungsprüfung und des Anpassungslehrgangs (§ 9 Abs 2
und 4) und der Ausstellung des Europäischen Berufsausweises (§ 16 Abs 7 und 8).

## Geltungsbeginn

Die Fassung der §§ 8, 9, 15 und 16 gilt nach der RIS-Liste der Fassungen seit 1. Jänner 2016 (`LTI40037771`,
`LTI40037772`, `LTI40037778`, `LTI40037779`; § 35 Abs 1: Inkrafttreten 1. Jänner 2016). Für Verfahren, die früher
eingelangt oder beantragt sind, gibt es nach diesem Gesetz keine Antwort: `none`.

## Lesarten

* **Entscheidung (§ 8 Abs 7).** „spätestens aber innerhalb von vier Monaten nach Vorliegen der vollständigen Unterlagen“:
  vier Monate ab dem Tag, an dem sie vollständig vorliegen (`Berufsanerkennung.entscheidungsEnde`). Das Gesetz kennt
  keine Verlängerung dieser Frist; das Modell lässt keine zu.
* **Bestätigung des Einlangens (§ 8 Abs 6).** „längstens jedoch innerhalb eines Monats“ zu bestätigen: eine Frist der Behörde
  ab dem Einlangen. Ob die Behörde sie einhält, ist keine Rechtsfolge des Gesetzes; das Modell rechnet nur die Frist.
* **Ergänzungsprüfung (§ 9 Abs 2).** „Dem Antragsteller ist die Gelegenheit zu geben, die Ergänzungsprüfung innerhalb
  von sechs Monaten nach der Anerkennung der beruflichen Qualifikation abzulegen.“ Der Wortlaut verpflichtet die Behörde, die Gelegenheit in diesem
  Zeitraum zu geben. Ob der Antragsteller daran gebunden ist, sagt der Text nicht. Das Modell rechnet die sechs Monate
  als Frist der Behörde (`behoerdenfrist`, **Lesart**; Tag des Bescheids als Eingabe). Für die Ablegung selbst gibt Abs 4 dem
  Antragsteller vier Jahre; die sechs Monate liest das Modell nicht als Ausschlussfrist gegen ihn.
* **Absolvierung (§ 9 Abs 4).** „Die Absolvierung des Anpassungslehrganges oder die Ablegung der Ergänzungsprüfung hat
  innerhalb von vier Jahren nach der Anerkennung der Ausbildung zu erfolgen.“ Wird diese Frist nicht eingehalten, „ist die
  Anerkennung für erloschen zu erklären“; das ist eine Pflicht der Behörde, die durch Bescheid geschieht. Das Modell
  rechnet nur, ob die Absolvierung rechtzeitig war; das Erlöschen selbst ist nicht gerechnet.
* **Ausstellung des Europäischen Berufsausweises (§ 16 Abs 7).** Wie im Modell der Vorarlberger Ausstellung: ein Monat
  ab dem Einlangen (Abs 4) oder zwei Monate (Abs 5), Verlängerung um höchstens zwei Wochen, die zweite nur aus einem
  Grund, der zwingend notwendig ist (`Berufsanerkennung.ausstellungRechtzeitig`).
* **Frühjahr 2020.** Nach dem COVID-19-Verwaltungsrechtlichen Begleitgesetz (`Berufsanerkennung.Fristen`).

## Nicht modelliert

* § 8 Abs 1 bis 5: Voraussetzungen der Anerkennung und Auflagen (Anpassungslehrgang oder Ergänzungsprüfung nach Wahl
  des Antragstellers, Abweisung bei Niveau nach Art 11 lit e der Richtlinie 2005/36/EG). Keine Frist; im Modell nicht.
* § 8 Abs 2 bis 4 und § 9 Abs 1, 3 und 5: Umfang des Lehrgangs und der Prüfung (Eingabe), Verordnung nach § 9 Abs 5.
* § 15 Abs 2: Bestätigung und Mängelbehebungsauftrag nach § 13 Abs 3 AVG; die Mängelfrist ist eine Eingabe.
* § 16 Abs 1 bis 6 und § 17: Voraussetzungen und das Verfahren des Europäischen Berufsausweises. Die Frist von drei
  Wochen nach der Frist des § 15 Abs 2 (§ 17 Abs 3) ist nicht gerechnet: deren Ende ist im Gesetz nicht zahlenmäßig
  bestimmt (Lesart wie in `VbgLDBG`, § 25 Abs 6); ohne Mängelbehebungsauftrag (eine Woche nach § 15 Abs 2) ist er ebenfalls
  nicht gerechnet. Nicht gerechnet ist auch die Entscheidungsfrist des
  Landesverwaltungsgerichts von sechs Wochen (§ 17 Abs 5, Beschwerde ohne Beschwerdevorentscheidung).
* § 19 Abs 1: die Monatsfrist für die Prüfung der IMI-Dokumente bei Anträgen nach Art 4d der Richtlinie
  2005/36/EG ist nicht gerechnet.
* § 8 Abs 6: das Wort „unverzüglich“ vor der Monatsfrist und der Mängelbehebungsauftrag in derselben Frist sind nicht
  gerechnet; die Monatsfrist ist nur die Obergrenze.
* §§ 20 bis 23: die Vorwarnung über das IMI binnen drei Tagen (§ 22 Abs 2 und 4) ist nicht gerechnet; die übrigen
  Verwaltungszusammenarbeits-Pflichten haben keine Frist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9, 16 TirEUBAG | `entscheidungRechtzeitig`, `absolvierungRechtzeitig`

namespace AustrianLawLean.TirEUBAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Berufsanerkennung

/-- Fassung der §§ 8, 9, 15 und 16 seit dem 1. Jänner 2016 (§ 35 Abs 1). -/
def inkraft : Datum := ⟨2016, 1, 1⟩

/-- § 8 Abs 7: Entscheidung über den Anerkennungsantrag spätestens vier Monate nach Vorliegen der vollständigen Unterlagen.
    Vor dem 1. Jänner 2016 `none`. -/
def entscheidungRechtzeitig (vollstaendig tag : Datum) : Option Wertung :=
  abFassung inkraft vollstaendig (rechtzeitigEntschieden vollstaendig tag 4 false)

/-- § 8 Abs 6 (Bestätigung des Einlangens „längstens … innerhalb eines Monats“, Frist der Behörde). -/
def einlangenBestaetigt (einlangen tag : Datum) : Option Wertung :=
  abFassung inkraft einlangen
    (AustrianLawLean.Berufsanerkennung.verfahrensfrist einlangen (einlangen.plusMonate 1) tag)

/-- § 9 Abs 2: die Behörde hat dem Antragsteller die Gelegenheit zur Ergänzungsprüfung innerhalb von sechs Monaten nach
    der Anerkennung zu geben. Gerechnet als Frist der Behörde (Lesart; `anerkennung` ist der Tag des Bescheids). Ob der
    Antragsteller daran gebunden ist, sagt der Wortlaut nicht; das Modell lässt es offen. -/
def ergaenzungspruefungRechtzeitig (anerkennung tag : Datum) : Option Wertung :=
  abFassung inkraft anerkennung
    (AustrianLawLean.Grundlagen.GrundverkehrFrist.behoerdenfrist anerkennung (anerkennung.plusMonate 6) tag)

/-- § 9 Abs 4: der Anpassungslehrgang oder die Ergänzungsprüfung innerhalb von vier Jahren nach der Anerkennung
    absolviert (Tag der Absolvierung `absolviert`, Eingabe). Das Erlöschen der Anerkennung ist eine Pflicht der Behörde
    durch Bescheid und nicht gerechnet. Die Absolvierung ist kein Antrag: Ob das Ende an einem freien Tag rückt, sagen weder
    Text noch ein gelesener Rechtssatz, der Tag dazwischen ist `offen` (**Lesart**, `behoerdenfrist`). -/
def absolvierungRechtzeitig (anerkennung absolviert : Datum) : Option Wertung :=
  abFassung inkraft anerkennung
    (AustrianLawLean.Grundlagen.GrundverkehrFrist.behoerdenfrist anerkennung (anerkennung.plusJahre 4) absolviert)

/-- § 16 Abs 8: gilt der Europäische Berufsausweis als ausgestellt, weil die Frist ohne Ausstellung abgelaufen ist?
    `vorgegangenInFrist`: Die Behörde ist innerhalb der (verlängerten) Frist sonst nach Abs 5 lit a oder b vorgegangen; dann
    nicht. Ein Vorgehen erst nach Ablauf der Frist zählt nicht (`false`). `abgewiesenInFrist`: Die Behörde hat den Antrag
    innerhalb der (verlängerten) Frist nach Abs 6 abgewiesen. Abs 8 nennt nur das Ausstellen und das Vorgehen nach Abs 5 lit a
    oder b, nicht die Abweisung; ein fingierter Ausweis neben der Abweisung widerspräche ihr aber: `offen` (**Lesart**). -/
def ausstellungFiktivTir (einlangen tag : Datum) (monate verlaengerungen : Nat)
    (zweiteBegruendet vorgegangenInFrist abgewiesenInFrist : Bool) : Option Wertung :=
  if Datum.le inkraft einlangen then
    (ausstellungFiktiv einlangen tag monate verlaengerungen zweiteBegruendet).map fun w =>
      if vorgegangenInFrist then .nein else if abgewiesenInFrist then Wertung.und w .offen else w
  else none

/-- § 16 Abs 7: Ausstellung des Europäischen Berufsausweises binnen `monate` Monaten nach dem Einlangen (1 nach Abs 4,
    2 nach Abs 5), mit höchstens zwei Verlängerungen um zwei Wochen. -/
def ausstellungRechtzeitigTir (einlangen tag : Datum) (monate verlaengerungen : Nat) (zweiteBegruendet : Bool) : Option Wertung :=
  if Datum.le inkraft einlangen then ausstellungRechtzeitig einlangen tag monate verlaengerungen zweiteBegruendet
  else none

/-! ## Sätze -/

/-- Ausgewiesen (entfaltet die Definition): Vor dem 1. Jänner 2016 gibt es für den Anerkennungsantrag keine Antwort nach diesem Gesetz. -/
theorem entscheidung_vor_inkraft_keine_antwort (v t : Datum) (h : Datum.le inkraft v = false) :
    entscheidungRechtzeitig v t = none := by
  simp [entscheidungRechtzeitig, abFassung, h]

/-- Beispiel: Ein Antrag vor dem 1. Jänner 2016 ist nach diesem Gesetz nicht zu entscheiden. -/
example : entscheidungRechtzeitig ⟨2015, 6, 1⟩ ⟨2015, 9, 1⟩ = none :=
  entscheidung_vor_inkraft_keine_antwort ⟨2015, 6, 1⟩ ⟨2015, 9, 1⟩ (by decide +kernel)

/-- Beispiel: Vier Monate ab dem 15. Jänner 2026 enden am Freitag, dem 15. Mai 2026; danach ist es verspätet. -/
example : entscheidungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 5, 15⟩ = some .ja ∧
    entscheidungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 5, 16⟩ = some .nein := by
  decide +kernel

/-- Beispiel (Verschiebung): Vier Monate ab dem 10. Jänner 2026 enden am Sonntag, dem 10. Mai 2026; am 11. Mai ist es
    noch rechtzeitig (§ 33 Abs 2 AVG), am 12. Mai verspätet. -/
example : entscheidungRechtzeitig ⟨2026, 1, 10⟩ ⟨2026, 5, 10⟩ = some .ja ∧
    entscheidungRechtzeitig ⟨2026, 1, 10⟩ ⟨2026, 5, 11⟩ = some .ja ∧
    entscheidungRechtzeitig ⟨2026, 1, 10⟩ ⟨2026, 5, 12⟩ = some .nein := by
  decide +kernel

/-- Beispiel: Die Bestätigung des Einlangens am 10. Februar 2026 ist bis zum 10. März 2026 zu geben, danach nicht mehr. -/
example : einlangenBestaetigt ⟨2026, 2, 10⟩ ⟨2026, 3, 10⟩ = some .ja ∧
    einlangenBestaetigt ⟨2026, 2, 10⟩ ⟨2026, 3, 11⟩ = some .nein := by
  decide +kernel

/-- Beispiel: Nach einer Anerkennung am 10. Februar 2026 ist die Gelegenheit zur Ergänzungsprüfung bis zum 10. August 2026
    zu geben. -/
example : ergaenzungspruefungRechtzeitig ⟨2026, 2, 10⟩ ⟨2026, 8, 10⟩ = some .ja ∧
    ergaenzungspruefungRechtzeitig ⟨2026, 2, 10⟩ ⟨2026, 8, 11⟩ = some .nein := by
  decide +kernel

/-- Beispiel (Schaltjahr): Vier Jahre nach dem 29. Februar 2024 enden am Dienstag, dem 29. Februar 2028, die vier Jahre. -/
example : absolvierungRechtzeitig ⟨2024, 2, 29⟩ ⟨2028, 2, 29⟩ = some .ja ∧
    absolvierungRechtzeitig ⟨2024, 2, 29⟩ ⟨2028, 3, 1⟩ = some .nein := by
  decide +kernel

/-- Beispiel (freier Tag, § 9 Abs 4): Vier Jahre nach dem 8. Februar 2022 enden am Sonntag, dem 8. Februar 2026. -/
example : absolvierungRechtzeitig ⟨2022, 2, 8⟩ ⟨2026, 2, 8⟩ = some .ja ∧
    absolvierungRechtzeitig ⟨2022, 2, 8⟩ ⟨2026, 2, 9⟩ = some .offen ∧
    absolvierungRechtzeitig ⟨2022, 2, 8⟩ ⟨2026, 2, 10⟩ = some .nein := by
  decide +kernel

/-- Beispiel (Ausstellung, § 16 Abs 7): Einlangen am 10. März 2026, ein Monat; vor dem Inkrafttreten gibt es keine Antwort. -/
example : ausstellungRechtzeitigTir ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 1 0 false = some .ja ∧
    ausstellungRechtzeitigTir ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ 1 0 false = some .nein ∧
    ausstellungRechtzeitigTir ⟨2015, 12, 1⟩ ⟨2015, 12, 2⟩ 1 0 false = none := by
  decide +kernel

/-- Beispiel (Fiktion der Ausstellung, § 16 Abs 8): Einlangen am 10. März 2026, ein Monat. Ohne Vorgehen gilt der Ausweis
    ab dem 11. April 2026 als ausgestellt; eine Abweisung innerhalb der Frist macht das offen, ein Vorgehen nach Abs 5
    schließt es aus. -/
example : ausstellungFiktivTir ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 1 0 false false false = some .nein ∧
    ausstellungFiktivTir ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ 1 0 false false false = some .ja ∧
    ausstellungFiktivTir ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ 1 0 false false true = some .offen ∧
    ausstellungFiktivTir ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 1 0 false false true = some .nein ∧
    ausstellungFiktivTir ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ 1 0 false true false = some .nein := by
  decide +kernel

/-- Beispiel (Grenzen der Fiktion, § 16 Abs 8): am 1. Jänner 2016 eingelangt gibt es eine Antwort, am Tag davor nicht; eine
    zweite Verlängerung wirkt nur, wenn sie begründet ist. -/
example : ausstellungFiktivTir ⟨2016, 1, 1⟩ ⟨2016, 3, 1⟩ 1 0 false false false = some .ja ∧
    ausstellungFiktivTir ⟨2015, 12, 31⟩ ⟨2016, 3, 1⟩ 1 0 false false false = none ∧
    ausstellungFiktivTir ⟨2026, 3, 10⟩ ⟨2026, 4, 30⟩ 1 2 true false false = some .offen ∧
    ausstellungFiktivTir ⟨2026, 3, 10⟩ ⟨2026, 4, 30⟩ 1 2 false false false = none := by
  decide +kernel

end AustrianLawLean.TirEUBAG
