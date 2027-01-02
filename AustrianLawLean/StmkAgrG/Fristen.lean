import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Steiermärkisches Agrargemeinschaftengesetz 1985: Fristen für den Ausgleichungsantrag und die Umlage der Kosten (§ 25 Abs 1, § 62 Abs 3)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Agrargemeinschaftengesetz 1985 (Steiermark, Gesetzesnummer `20000882`), Gesamtfassung abgerufen am 2. Jänner 2027
(Zwischenspeicher `.ris-cache/GF_LrStmk_20000882_2027-01-02.html`).
Fassung: § 25 (`LST40012633`, seit 23. Jänner 1986, unverändert), § 62 (`LST40015402`, seit 1. Jänner 2014; die Fassung vom
16. November 2001 bis 31. Dezember 2013, `LST40012670`, ist nicht gelesen), § 63 (`LST40012671`, seit 23. Jänner 1986).

Wortlaut (Auszug):

* § 25 Abs 1: Die Parteianträge „sind binnen zwei Monaten nach vorläufiger Übernahme der Abfindungsgrundstücke und, wenn eine solche nicht
  stattfindet, binnen zwei Monaten nach Rechtskraft des Teilungsplanes … zu stellen.“
* § 62 Abs 3: Erklärt der Ausschuss, dass die Agrargemeinschaft außerstande ist, die Umlage der Kosten vorzunehmen, oder nimmt er sie nicht
  „innerhalb von 6 Monaten nach Rechtskraft des Kostenvorschreibungsbescheides gemäß Abs. 1“ vor, so entscheidet die Agrarbehörde.

## Geltungsbeginn

§ 25 gilt seit 23. Jänner 1986 unverändert. § 62 Abs 3 gilt in der Fassung seit 1. Jänner 2014; für einen Tag davor sagt `umlageRechtzeitigAm`
`offen`, weil der ältere Wortlaut nicht gelesen ist.

## Lesarten und Annahmen

* **Beginn (§ 25 Abs 1).** Gibt es eine vorläufige Übernahme, beginnt die Frist mit ihr; sonst mit der Rechtskraft des Teilungsplans. Das
  sagt der Text ausdrücklich.
* **Antrag vor dem Beginn.** Der Text setzt nur eine Frist nach oben; ob ein früher gestellter Antrag rechtzeitig ist, sagt er nicht. Das
  Modell gibt dafür `offen`.
* **Zählung und Verschiebung.** Zwei und sechs Monate rechnet `Datum.plusMonate`; ob ein Fristende auf einen Samstag, Sonntag oder
  Feiertag rückt (§ 33 Abs 2 AVG oder anderes Verfahrensrecht), ist nicht festgelegt. Die Bausteine von `GrundverkehrFrist` geben dafür
  `offen`, wo die Lesarten auseinandergehen.
* **Frühjahr 2020.** Das COVID-19-Verwaltungsverfahrensbegleitgesetz ist über `antragsfrist` berücksichtigt, weil eine Frist der Parteien
  betroffen sein kann.
* **Umlage (§ 62 Abs 3).** Der Ausschuss ist in der Frist zuständig; nach ihrem Ablauf entscheidet die Agrarbehörde. `ja`: der Ausschuss
  kann noch rechtzeitig handeln; `nein`: die Frist ist verstrichen.
* **Zahlungsfrist (§ 62 Abs 2, drei Monate).** Der Text nennt keinen Beginn für die Dreimonatsfrist. Sie ist nicht gebaut.

## Befunde

* Der Ausgleichungsantrag nach § 25 Abs 1 ist nur bis zum Ende der zwei Monate rechtzeitig; das Ende ist der Monatstag, nicht `Tag + n`.
* Erst nach dem Ende der Sechsmonatsfrist des § 62 Abs 3 entscheidet die Agrarbehörde; davor bleibt der Ausschuss zuständig.

## Rechtsprechung

* Zu § 25 ergab die Abfrage im RIS nur Rechtssätze zu § 25 Abs 4 (Abstimmung nach Köpfen, VwGH Ra 2015/07/0076, 2015-07-29, und 2009/07/0015,
  2009-01-29); zu Abs 1 (Frist) keinen Rechtssatz (Lvwg 0 Treffer).
* Zu § 62 ergab die Abfrage im RIS nur einen Rechtssatz zur Einleitung und Zuständigkeit im Regulierungsverfahren (VwGH Ra 2019/07/0072,
  2019-07-30); zur Umlage und den Fristen des Abs 3 keinen (Lvwg 0 Treffer).

## Nicht modelliert

* @nicht-modelliert 20000882/p25/abs2: Übernahme von Obstbäumen und Holzbeständen um den Schätzwert, Abstockung; Wertung und Schätzung.
* @nicht-modelliert 20000882/p25/abs3: Vorrichtungen nach Wahl des Übernehmers; Wahlrecht, keine Frist im Text.
* @nicht-modelliert 20000882/p62/abs1: Kostenarten der Parteien (Bewertung, Vermessung, gemeinsame Anlagen); Kostenrechnung, keine Zahl.
* @nicht-modelliert 20000882/p62/abs2: Dreimonatsfrist für die Zahlung der vorgeschriebenen Kosten; der Text nennt den Beginn nicht.
* @nicht-modelliert 20000882/p25/abs4: Vertretung der Gemeinschaft durch einen gewählten Vertreter (Stimmenmehrheit der Parteien); Verfahrensregel.
* @nicht-modelliert 20000882/p25/abs5: Bewertung durch Amtssachverständige; Verfahrensregel, keine Frist.
* @nicht-modelliert 20000882/p63/abs1: Vorschüsse und vorläufiger Beitragsschlüssel; Ermessen, keine Frist.
* @nicht-modelliert 20000882/p63/abs2: Verrechnung der Vorschüsse nach dem endgültigen Beitragsschlüssel; keine Frist.
* @nicht-modelliert 20000882/p63/abs3: Beitragsschlüssel für die Vermessungskosten; Rechenregel ohne Zahl.

-/

namespace AustrianLawLean.StmkAgrG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist)

/-- Erster Tag der Fassung von § 62 Abs 3 (1. Jänner 2014). -/
def geltungsbeginn62 : Datum := ⟨2014, 1, 1⟩

/-- § 25 Abs 1: Der Ausgleichungsantrag ist binnen zwei Monaten nach der vorläufigen Übernahme zu stellen; gibt es keine, binnen zwei Monaten
    nach der Rechtskraft des Teilungsplans. `uebernahme` ist die vorläufige Übernahme, falls es sie gibt; `rechtskraft` der Teilungsplan.
    Das Ende rechnet der Baustein `GrundverkehrFrist.antragsfrist` (Verschiebung und Frühjahr 2020 eingeschlossen). Ein Antrag vor dem
    Beginn ist `offen`, weil der Text nur eine Frist nach oben setzt.
    @key p25/abs1
    -/
def ausgleichungsantrag (uebernahme : Option Datum) (rechtskraft antrag : Datum) : Wertung :=
  let beginn := uebernahme.getD rechtskraft
  if Datum.lt antrag beginn then .offen
  else antragsfrist beginn (Datum.plusMonate beginn 2) antrag

/-- § 62 Abs 3: Der Ausschuss muss die Umlage innerhalb von sechs Monaten nach der Rechtskraft des Kostenvorschreibungsbescheids vornehmen;
    sonst entscheidet die Agrarbehörde. `ja`: der Ausschuss handelt am Tag `tag` noch rechtzeitig; `nein`: die Frist ist verstrichen, die
    Agrarbehörde entscheidet. Vor dem 1. Jänner 2014 (ältere Fassung nicht gelesen): `offen`.
    @key p62/abs3
    -/
def umlageRechtzeitigAm (rechtskraft tag : Datum) : Wertung :=
  if Datum.lt rechtskraft geltungsbeginn62 then .offen
  else antragsfrist rechtskraft (Datum.plusMonate rechtskraft 6) tag

/-! ## Sätze -/

/-- Beispiel: Ein Antrag vor dem Beginn der Frist (vorläufige Übernahme am 15. März 2027) ist `offen`, nicht `nein`. -/
example : ausgleichungsantrag (some ⟨2027, 3, 15⟩) ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ = .offen := by decide

/-- Beispiel: Antrag drei Monate nach der vorläufigen Übernahme am 15. März 2027 ist `nein` (Frist bis 15. Mai 2027). -/
example : ausgleichungsantrag (some ⟨2027, 3, 15⟩) ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ = .nein := by decide

/-- Beispiel: Ohne vorläufige Übernahme beginnt die Frist mit der Rechtskraft des Teilungsplans am 1. März 2027. -/
example : ausgleichungsantrag none ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ = .ja := by decide

/-- Beispiel: Umlage-Frist nach Rechtskraft am 10. Jänner 2027: Am 1. Juni 2027 ist der Ausschuss noch rechtzeitig, am 20. Juli 2027
    ist die Frist verstrichen. -/
example : umlageRechtzeitigAm ⟨2027, 1, 10⟩ ⟨2027, 6, 1⟩ = .ja ∧ umlageRechtzeitigAm ⟨2027, 1, 10⟩ ⟨2027, 7, 20⟩ = .nein := by
  decide

/-- Beispiel: Vor dem 1. Jänner 2014 gibt die Umlagefrist `offen`. -/
example : umlageRechtzeitigAm ⟨2013, 6, 1⟩ ⟨2013, 6, 2⟩ = .offen := by decide

/-- Vor dem Beginn der Frist ist der Ausgleichungsantrag nie `nein`: der Text verlangt nur, dass er spätestens in den zwei Monaten kommt. -/
theorem stmk_ausgleichung_vor_beginn_offen (u : Option Datum) (r a : Datum) (h : Datum.lt a (u.getD r) = true) :
    ausgleichungsantrag u r a = .offen := by
  unfold ausgleichungsantrag
  simp [h]

end AustrianLawLean.StmkAgrG.Fristen
