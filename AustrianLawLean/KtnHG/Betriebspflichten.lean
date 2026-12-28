import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Heimgesetz (K-HG): Information, Betriebsrichtlinien, Qualitätssicherung, Verschwiegenheit (§§ 4, 14, 14a, 15 K-HG)

Fassung: RIS, Landesrecht Kärnten, Fassung vom 27. Dezember 2026 (CC BY 4.0). Gesetzesnummer `10000206`. § 4 `LKT12003931`
(seit 1. Februar 1996), § 14 `LKT40017107` und § 15 `LKT40007475` (§ 14 seit 12. November 2022, § 15 seit 1. September 2012),
§ 14a `LKT40019529` (seit 1. Mai 2024; davor `LKT40017102` seit 12. November 2022), Artikel II LGBl Nr 90/2022 in Anlage 1
(`LKT40019530`). Vor dem 12. November 2022 verlangte § 14 sechs Punkte (ohne das Sicherheitskonzept), Qualitätssicherung war
freiwillig (`LKT40011761`).

Zitate (wörtlich nach dem RIS-Text):
* **§ 4 Abs 1 K-HG:** „Der Träger hat den Bewohnern - unbeschadet bundesgesetzlicher Verpflichtungen - vor einem Vertragsabschluss allfällige allgemeine Geschäftsbedingungen und Tarife sowie die Informationen nach Abs 2 lit a zu übergeben.“
* **§ 4 Abs 3 K-HG:** „Der Träger einer Einrichtung nach § 16 Abs 2a hat in den Bewohnerzimmern Angaben nach Abs 1 lit a an gut sichtbarer Stelle durch Aushang bekannt zu geben.“
* **§ 14 Abs 1 K-HG:** „g) ein Sicherheitskonzept für den Fall eines Stromausfalles.“
* **§ 14a Abs 3 K-HG:** „Diese Bestimmung gilt nicht für Einrichtungen mit einer Bewilligung gemäß § 16 Abs. 2a oder Einrichtungen mit nicht mehr als neun bewilligten Bewohnerplätzen.“
* **§ 15 Abs 3 K-HG:** „Soweit keine gesetzliche Meldepflicht besteht, sind Auskünfte aus der Betreuungsdokumentation nur mit Zustimmung des Bewohners (des ehemaligen Bewohners) zulässig.“ „Besteht Gefahr für das Leben des Bewohners, und ist er nicht in der Lage, eine Zustimmung zu erteilen, sind Auskünfte im erforderlichen Ausmaß an Ärzte zu erteilen.“
* **Art II Abs 2 LGBl Nr 90/2022:** „Der Träger einer Einrichtung hat die Betriebsrichtlinien bis spätestens 1. Juli 2023 um ein Sicherheitskonzept gemäß § 14 Abs. 1 lit. g zu ergänzen.“
* **Art II Abs 3 LGBl Nr 90/2022:** „haben die Verpflichtungen gemäß Art. I Z 8 (betreffend § 14a K-HG) sowie einer allfälligen auf dieser Grundlage erlassenen Verordnung bis spätestens 31. Dezember 2024 zu erfüllen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verweis ins Leere (§ 4 Abs 3):** § 4 Abs 1 hat keine lit a; gemeint sein dürfte die Information nach Abs 2 lit a. Das Modell
entscheidet das nicht und gibt für den Aushang in den Bewohnerzimmern keinen Inhalt an (`none`).

Annahmen (Lesarten):
(1) „Bis spätestens 1. Juli 2023“: Der 1. Juli 2023 war ein Samstag. Ob das Ende auf Montag, den 3. Juli, rückt, sagt der Text nicht;
    dazwischen ist die Antwort offen.
(2) Ob Art II Abs 3 eine Einrichtung noch bindet, die bis zum Ablauf der Frist von § 14a ausgenommen wurde, sagt der Text nicht; die
    Funktion fragt nach der Pflicht am jeweiligen Stichtag.
(3) Nach § 15 Abs 3 Satz 1 sind Auskünfte ‚nur mit Zustimmung‘ zulässig; dass die Zustimmung auch genügt, ist eine Lesart.

## Rechtsprechung

Abgefragt im RIS am 27. Dezember 2026 unter der RIS-Abkürzung ‚HeimG Krnt 1996‘ (VwGH und LVwG). Zu §§ 4 und 15: 0 Rechtssätze. Zu § 14: zwei Rechtssätze (VwGH 28. 4. 2006, 2003/10/0274), die das
Bewilligungsverfahren nach einer früheren Fassung betreffen, nicht die Inhalte des Abs 1.

## Geltungsbeginn

§ 4 gilt seit 1. Februar 1996 unverändert, § 15 in der abgebildeten Fassung seit 1. September 2012 (die Vorfassung `LKT12003942`
unterschied sich nur in der Bezeichnung der Ersatzansprüche in Abs 2), § 14 seit 12. November 2022 und § 14a seit 1. Mai 2024
(Vorfassung seit 12. November 2022 mit sechs statt neun Plätzen). Wo sich das Ergebnis mit dem Tag ändert, nimmt die Funktion einen
Stichtag; für frühere Tage gibt sie `none`. Übergangsrecht: Art II LGBl Nr 90/2022 (Anlage 1).

## Befunde

* **Die Ausnahme wurde 2024 weiter (`ausnahme_weiter_seit_2024`, `sieben_bis_neun`):** Eine neue Einrichtung mit 7 bis 9 Plätzen
  war vom 12. November 2022 bis 30. April 2024 erfasst, seit 1. Mai 2024 nicht mehr.
* **Die Übergangsfrist traf diese Einrichtungen nicht mehr (`uebergang_sieben_bis_neun`):** Für Stichtage ab 1. Mai 2024 sind sie
  ausgenommen (im Modell, Annahme 2).
* **Ohne Zustimmung nur im Notfall und nur an Ärzte (`ohne_zustimmung_nur_notfall`).**

## Nicht modelliert

Der Inhalt der Aushänge und Unterlagen im Einzelnen, die Anzeige der Betriebsrichtlinien (§ 14 Abs 2), die Maßnahmen der
Qualitätssicherung (§ 14a Abs 1) und die Verordnung (Abs 2), die Ausnahmen von der Verschwiegenheit im Einzelnen (§ 15 Abs 2: die
Beurteilung des öffentlichen Interesses ist Eingabe). Die Pflichten zu ärztlicher Betreuung, Medikamenten (§ 11 Abs 2) und Hygiene
(§§ 9 bis 12), deren Verletzung § 20 Abs 1 lit c Z 5 bestraft, die Datenübermittlung (§ 21a Abs 2, lit c Z 7) sowie Personal und
Bauliches (§§ 7, 13) sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 14, 14a und 15 K-HG (Betriebspflichten; Landesrecht Kärnten) | `sieben_bis_neun`, `bestand_frist`, `ausnahme_weiter_seit_2024`, `uebergang_sieben_bis_neun`, `sicherheitskonzept_wochenende`, `ohne_zustimmung_nur_notfall`

namespace AustrianLawLean.KtnHG.Betriebspflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-! ## Information und Aushang (§ 4) -/

/-- Die Angaben des Aushangs nach § 4 Abs 2. -/
inductive Angabe where
  /-- lit a: die Einrichtung untersteht der Aufsicht der Landesregierung, mit Abteilung, Adresse, Telefon und E-Mail. -/
  | aufsicht
  /-- lit b: wer für Fragen des Heimbetriebs zur Verfügung steht. -/
  | ansprechperson
  /-- lit c: die Namen der Interessenvertreter oder der Bewohnerdelegation. -/
  | vertretung
  deriving DecidableEq, Repr

/-- § 4 Abs 2 und 3 K-HG: Welche Angaben sind auszuhängen? In einer Einrichtung nach § 16 Abs 2a (`kleinunterkunft`) verweist der
    Text auf eine Stelle, die es nicht gibt: `none`. -/
def aushang (kleinunterkunft : Bool) : Option (List Angabe) :=
  if kleinunterkunft then none else some [.aufsicht, .ansprechperson, .vertretung]

example : aushang false = some [.aufsicht, .ansprechperson, .vertretung] ∧ aushang true = none := by decide

/-- § 4 Abs 1 K-HG: Ist das nach § 4 Abs 1 K-HG Nötige übergeben? Geschäftsbedingungen und Tarife, soweit es sie gibt, und
    die Information nach Abs 2 lit a (Aufsicht). Bundesrecht (etwa § 27c KSchG) bleibt daneben. -/
def vorVertragUebergeben (agbOderTarifeVorhanden agbUndTarifeUebergeben aufsichtInformation : Bool) : Bool :=
  (!agbOderTarifeVorhanden || agbUndTarifeUebergeben) && aufsichtInformation

example : vorVertragUebergeben false false true = true ∧ vorVertragUebergeben true false true = false ∧
    vorVertragUebergeben true true true = true ∧ vorVertragUebergeben true true false = false := by decide

/-! ## Betriebsrichtlinien (§ 14) -/

/-- Die Punkte des § 14 Abs 1, lit a bis g. -/
inductive Inhalt where
  | personenkreis
  | dienstleistungsangebot
  | organisation
  | betreuungskonzept
  | kompetenzen
  | personalkonzept
  | sicherheitskonzept
  deriving DecidableEq, Repr

/-- § 14 Abs 1 K-HG: Was die Betriebsrichtlinien am Stichtag enthalten müssen. `bestand`: Die Einrichtung bestand schon am
    12. November 2022; sie musste das Sicherheitskonzept erst bis 1. Juli 2023 ergänzen (Art II Abs 2 LGBl Nr 90/2022, Annahme 1:
    am 2. und 3. Juli offen, `none`). Vor dem 12. November 2022 sagt das Modell nichts. -/
def pflichtInhalte (bestand : Bool) (stichtag : Datum) : Option (List Inhalt) :=
  let sechs : List Inhalt :=
    [.personenkreis, .dienstleistungsangebot, .organisation, .betreuungskonzept, .kompetenzen, .personalkonzept]
  if Datum.lt stichtag ⟨2022, 11, 12⟩ then none
  else if bestand && Datum.le stichtag ⟨2023, 7, 1⟩ then some sechs
  else if bestand && Datum.le stichtag ⟨2023, 7, 3⟩ then none
  else some (sechs ++ [.sicherheitskonzept])

/-- Welche Pflichtpunkte fehlen? Wo die Pflichtpunkte selbst offen sind (Bestand am 2. und 3. Juli 2023: nur das Sicherheitskonzept),
    gibt die Funktion `none`, auch wenn andere Punkte sicher fehlen. -/
def fehlendeInhalte (bestand : Bool) (stichtag : Datum) (vorhanden : List Inhalt) : Option (List Inhalt) :=
  (pflichtInhalte bestand stichtag).map fun p => p.filter (fun i => !vorhanden.contains i)

example : fehlendeInhalte false ⟨2027, 1, 4⟩ [.personenkreis, .dienstleistungsangebot, .organisation, .betreuungskonzept,
      .kompetenzen, .personalkonzept] = some [.sicherheitskonzept] ∧
    fehlendeInhalte true ⟨2027, 1, 4⟩ [.sicherheitskonzept] = some [.personenkreis, .dienstleistungsangebot, .organisation,
      .betreuungskonzept, .kompetenzen, .personalkonzept] ∧
    fehlendeInhalte true ⟨2023, 7, 1⟩ [.personenkreis, .dienstleistungsangebot, .organisation, .betreuungskonzept,
      .kompetenzen, .personalkonzept] = some [] ∧
    fehlendeInhalte true ⟨2023, 7, 3⟩ [] = none ∧
    (fehlendeInhalte false ⟨2023, 1, 9⟩ [] |>.map List.length) = some 7 ∧
    fehlendeInhalte false ⟨2022, 1, 3⟩ [] = none := by decide

/-- Art II Abs 2 LGBl Nr 90/2022: War das Sicherheitskonzept rechtzeitig ergänzt (Annahme 1)? -/
def sicherheitskonzeptRechtzeitig (ergaenzt : Datum) : Wertung :=
  if Datum.le ergaenzt ⟨2023, 7, 1⟩ then .ja
  else if Datum.lt ⟨2023, 7, 3⟩ ergaenzt then .nein else .offen

/-- **Die Frist fiel auf ein Wochenende:** bis Samstag, 1. Juli 2023 ja, am Sonntag und Montag offen, ab Dienstag nein. -/
theorem sicherheitskonzept_wochenende :
    sicherheitskonzeptRechtzeitig ⟨2023, 7, 1⟩ = .ja ∧ sicherheitskonzeptRechtzeitig ⟨2023, 7, 2⟩ = .offen ∧
      sicherheitskonzeptRechtzeitig ⟨2023, 7, 3⟩ = .offen ∧ sicherheitskonzeptRechtzeitig ⟨2023, 7, 4⟩ = .nein := by
  decide +kernel

/-! ## Qualitätsentwicklung (§ 14a) -/

/-- § 14a Abs 3 K-HG: die Zahl der Plätze, bis zu der die Pflicht nicht gilt: sechs ab 12. November 2022, neun ab 1. Mai 2024. -/
def platzGrenze (stichtag : Datum) : Option Nat :=
  if Datum.le ⟨2024, 5, 1⟩ stichtag then some 9
  else if Datum.le ⟨2022, 11, 12⟩ stichtag then some 6 else none

/-- § 14a Abs 1 und 3 K-HG: Muss die Einrichtung am Stichtag Qualitätssicherung betreiben? Nicht bei einer Bewilligung nach
    § 16 Abs 2a und nicht bis zur Platzgrenze. `bestandOhneMassnahmen`: am 12. November 2022 bewilligt und ohne solche Maßnahmen;
    sie hatte bis 31. Dezember 2024 Zeit (Art II Abs 3 LGBl Nr 90/2022). `none` vor dem 12. November 2022 (damals freiwillig). -/
def qmPflicht (stichtag : Datum) (bestandOhneMassnahmen bewilligungAbs2a : Bool) (plaetze : Nat) : Option Bool :=
  (platzGrenze stichtag).map fun g =>
    !bewilligungAbs2a && decide (g < plaetze) && !(bestandOhneMassnahmen && Datum.le stichtag ⟨2024, 12, 31⟩)

/-- **Sieben bis neun Plätze:** eine neue Einrichtung war bis 30. April 2024 erfasst, ab 1. Mai 2024 nicht mehr; zehn Plätze bleiben
    erfasst. -/
theorem sieben_bis_neun :
    qmPflicht ⟨2024, 4, 30⟩ false false 7 = some true ∧ qmPflicht ⟨2024, 5, 1⟩ false false 7 = some false ∧
      qmPflicht ⟨2024, 5, 1⟩ false false 9 = some false ∧ qmPflicht ⟨2024, 5, 1⟩ false false 10 = some true ∧
      qmPflicht ⟨2024, 4, 30⟩ false false 6 = some false ∧ qmPflicht ⟨2027, 1, 4⟩ false true 60 = some false ∧
      qmPflicht ⟨2022, 1, 3⟩ false false 60 = none := by
  decide

/-- **Bestand:** Eine Einrichtung ohne Maßnahmen war erst nach dem 31. Dezember 2024 erfasst. -/
theorem bestand_frist :
    qmPflicht ⟨2024, 12, 31⟩ true false 60 = some false ∧ qmPflicht ⟨2025, 1, 1⟩ true false 60 = some true ∧
      qmPflicht ⟨2023, 1, 9⟩ false false 60 = some true := by
  decide

/-- **Die Novelle 2024 hat nur entlastet:** Wer am 1. Mai 2024 erfasst war, war es auch am Tag davor. -/
theorem ausnahme_weiter_seit_2024 (a : Bool) (n : Nat) (h : qmPflicht ⟨2024, 5, 1⟩ false a n = some true) :
    qmPflicht ⟨2024, 4, 30⟩ false a n = some true := by
  have hn : platzGrenze ⟨2024, 5, 1⟩ = some 9 := by decide
  have ho : platzGrenze ⟨2024, 4, 30⟩ = some 6 := by decide
  simp only [qmPflicht, hn, ho, Option.map_some, Option.some.injEq, Bool.false_and, Bool.not_false, Bool.and_true,
    Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, by omega⟩

/-- **Sieben bis neun Plätze im Bestand: an Stichtagen ab 1. Mai 2024 keine Pflicht** (Annahme 2): Die Ausnahme kam vor dem Ende der Übergangsfrist. Die
    Gegenlesart: Art II Abs 3 verweist auf die Pflichten ‚gemäß Art. I Z 8‘ (damals ab sieben Plätzen) und bände diese Einrichtungen
    bis 31. Dezember 2024 trotz der späteren Ausnahme; dagegen spricht, dass § 14a seit 1. Mai 2024 für sie nicht gilt. -/
theorem uebergang_sieben_bis_neun (stichtag : Datum) (h : platzGrenze stichtag = some 9) (n : Nat) (hn : n ≤ 9) :
    qmPflicht stichtag true false n = some false := by
  have : ¬ 9 < n := by omega
  simp [qmPflicht, h, this]

example : platzGrenze ⟨2025, 1, 1⟩ = some 9 ∧ qmPflicht ⟨2025, 1, 1⟩ true false 9 = some false ∧
    qmPflicht ⟨2023, 1, 9⟩ true false 8 = some false ∧ qmPflicht ⟨2023, 1, 9⟩ false false 8 = some true := by decide

/-! ## Verschwiegenheit (§ 15) -/

/-- § 15 Abs 1 und 2 K-HG: Trifft eine Person **nach dem K-HG** die Verschwiegenheit über einen Umstand? Nur für Beschäftigte oder
    Tätige (auch ehemalige), nur für Umstände über Gesundheit und Verhältnisse der Bewohner, die sie ausschließlich aus der Tätigkeit
    kennt, und nicht, soweit eine Melde- oder Anzeigepflicht besteht oder ein öffentliches Interesse die Offenlegung rechtfertigt. `nein` heißt
    nicht, dass gesprochen werden darf: Besteht schon eine andere gesetzliche Verschwiegenheitspflicht, gilt diese (Abs 1). -/
def verschwiegenheit (andereGesetzlichePflicht taetigOderGewesen : Bool) (betrifftBewohner nurAusTaetigkeit : Wertung)
    (meldeOderAnzeigepflicht : Bool) (oeffentlichesInteresse : Wertung) : Wertung :=
  und (ofBool (!andereGesetzlichePflicht && taetigOderGewesen && !meldeOderAnzeigepflicht))
    (und (und betrifftBewohner nurAusTaetigkeit) (nicht oeffentlichesInteresse))

example : verschwiegenheit false true .ja .ja false .nein = .ja ∧
    verschwiegenheit true true .ja .ja false .nein = .nein ∧
    verschwiegenheit false false .ja .ja false .nein = .nein ∧
    verschwiegenheit false true .ja .ja true .nein = .nein ∧
    verschwiegenheit false true .ja .ja false .ja = .nein ∧
    verschwiegenheit false true .ja .nein false .nein = .nein ∧
    verschwiegenheit false true .nein .ja false .nein = .nein ∧
    verschwiegenheit false true .ja .ja false .offen = .offen := by decide

/-- § 15 Abs 3 Satz 1 und 2 K-HG: Ist eine Auskunft aus der Betreuungsdokumentation zulässig? Ja, wenn gerade diese Auskunft von einer
    gesetzlichen Meldepflicht verlangt ist (an die dort genannte Stelle) oder der Bewohner zustimmt (Annahme 3); ohne beides nur an
    Ärzte, wenn das Leben in Gefahr ist und der Bewohner nicht zustimmen kann, und nur im erforderlichen Ausmaß
    (`imErforderlichenAusmass`; dann ist sie zu erteilen). -/
def auskunftZulaessig (vonMeldepflichtErfasst zustimmung : Bool) (lebensgefahr kannNichtZustimmen : Wertung) (anArzt : Bool)
    (imErforderlichenAusmass : Wertung) : Wertung :=
  if vonMeldepflichtErfasst || zustimmung then .ja
  else und (ofBool anArzt) (und (und lebensgefahr kannNichtZustimmen) imErforderlichenAusmass)

/-- **Ohne Zustimmung und Meldepflicht** ist die Auskunft nie an jemand anderen als einen Arzt zulässig, und auch an Ärzte nicht,
    wenn keine Lebensgefahr besteht. -/
theorem ohne_zustimmung_nur_notfall (l k m : Wertung) :
    auskunftZulaessig false false l k false m = .nein ∧ auskunftZulaessig false false .nein k true m = .nein := by
  cases l <;> cases k <;> cases m <;> decide

example : auskunftZulaessig false false .ja .ja true .ja = .ja ∧ auskunftZulaessig false false .ja .nein true .ja = .nein ∧
    auskunftZulaessig false false .offen .ja true .ja = .offen ∧ auskunftZulaessig false false .ja .ja true .nein = .nein ∧
    auskunftZulaessig false true .nein .nein false .nein = .ja ∧ auskunftZulaessig true false .nein .nein false .nein = .ja := by decide

/-- § 15 Abs 3 Satz 3 K-HG: Haben Ärzte und Pflegepersonal der Einrichtung Einsicht in die Dokumentation? Soweit es für eine optimale
    Betreuung erforderlich ist. Für andere Personen sagt der Satz nichts (`none`). -/
def einsichtPersonal (arztOderPflegeDerEinrichtung : Bool) (erforderlich : Wertung) : Option Wertung :=
  if arztOderPflegeDerEinrichtung then some erforderlich else none

example : einsichtPersonal true .ja = some .ja ∧ einsichtPersonal true .nein = some .nein ∧ einsichtPersonal false .ja = none := by
  decide

end AustrianLawLean.KtnHG.Betriebspflichten
