import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Ersatz der Ausbildungskosten (§ 59)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
26. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 59 (`LOO40025411`, seit
1. Oktober 2024); frühere Fassung `LOO40015985` (seit 2015), ohne Abs 7a und 7b.

Zitate:
* **§ 59 Abs 1**: „im Fall des Endens des Dienstverhältnisses durch einvernehmliche Auflösung, durch Kündigung oder durch vorzeitige
  Auflösung (Entlassung oder Austritt) sowie im Fall eines Abbruchs der Ausbildung ohne wichtigen Grund die Ausbildungskosten
  einschließlich der Reisegebühren zu ersetzen.“
* **§ 59 Abs 2**: „das Dreifache des Gehalts einer Landesbeamtin oder eines Landesbeamten der Allgemeinen Verwaltung der Gehaltsstufe
  2 der Dienstklasse V bzw. das Dreifache des Wertes gemäß § 32 Abs. 3 Z 2 Oö. GG 2001 übersteigen.“
* **§ 59 Abs 3**: „Der Ersatz der Ausbildungskosten reduziert sich um jeweils 1/60 nach Ablauf eines jeden Kalendermonats, das dem
  Monat, in dem die Ausbildung abgeschlossen wurde, folgt. Scheidet die oder der Vertragsbedienstete nach Ablauf von 60
  Kalendermonaten aus dem Dienstverhältnis aus, entfällt der Ersatz der Ausbildungskosten zur Gänze.“
* **§ 59 Abs 5 Z 5**: „die der oder dem Vertragsbediensteten während der Ausbildung zugeflossenen Bezüge.“ (keine Ausbildungskosten)

## Geltungsbeginn

`ersatz` nimmt den Tag des Ausscheidens und gibt vor dem 1. Jänner 2015 `none` (frühere Fassung nicht gelesen). Nach § 80 Abs 6
ist für Ausbildungen, die vor Ablauf des 30. September 2007 begonnen haben, § 59 in der Fassung LGBl. Nr. 49/2005 weiterhin
anzuwenden; für sie gibt `ersatz` ebenfalls `none`.

## Rechtsprechung

Abgefragt am 26. 12. 2026 (‚Oö. LVBG §59‘ bei Justiz, VwGH und LVwG; Suchworte ‚Oö. LVBG Ausbildungskosten‘): nichts gefunden. Auch die Suche in den Entscheidungstexten (‚Oö. LVBG‘) ergab zu § 59 nichts.

## Befunde

* **Die Bezüge zählen für die Schwelle, aber nicht für den Ersatz** (`bezuege_nur_schwelle`): Abs 2 rechnet sie ein, soweit die
  Ausbildung in oder unter Anrechnung auf die Dienstzeit lief; Abs 5 Z 5
  nimmt sie vom Ersatz aus.
* **Nach 60 Monaten ist nichts mehr zu ersetzen** (`sechzigstel_grenzen`).

## Lesarten

* „nach Ablauf eines jeden Kalendermonats, das dem Monat … folgt“: Jeder volle Kalendermonat nach dem Abschlussmonat, der vor dem
  Ausscheiden abgelaufen ist, zählt; das Ausscheiden am Monatsletzten zählt diesen Monat noch nicht. Der Ersatz ist auf ganze Cent
  abgerundet.

## Nicht modelliert

* Die COVID-19-Sondergesetze vom Frühjahr 2020 (Fristen) sind nicht berücksichtigt.
* § 2 (Anwendungsbereich): Das Gesetz gilt für privatrechtlich Bedienstete des Landes, aber etwa nicht für
  Landesvertragslehrpersonen, Land- und Forstarbeiter, Bedienstete mit vereinbartem Kollektivvertrag, Lehrlinge, Ferialkräfte
  und Praktikum (Abs 2 und 3); Beamtinnen und Beamte fallen nicht darunter. Die Funktionen setzen voraus, dass es gilt.
* Die Informationspflicht vor Ausbildungsbeginn (§ 59 Abs 1 Satz 2): ihre Folge nennt das Gesetz nicht.
* § 59 Abs 2 Satz 2 und Abs 5 Z 1 bis 4 (was Kosten sind): Die Beträge sind Eingaben.
* § 59 Abs 6 (Zeiten ohne Anrechnung): `monate` sind die zählenden Monate.
* § 59 Abs 7, 7a und 7b (Sondervertrag): `ersatz` gibt `none`; Abs 8 (Nachsicht wegen unbilliger Härte) ist Ermessen.

Zuordnung der übrigen Stellen:

* @nicht-modelliert 10000420/p59/abs1/satz2: Informationspflicht ohne genannte Rechtsfolge.
* @nicht-modelliert 10000420/p59/abs5/satz1: Einleitung der Aufzählung.
* @nicht-modelliert 10000420/p59/abs5/z1: Dienstausbildung ist keine Ausbildungskosten; die Kosten sind Eingabe.
* @nicht-modelliert 10000420/p59/abs5/z2: Grundausbildung; Eingabe.
* @nicht-modelliert 10000420/p59/abs5/z3: eigene Seminare; Eingabe.
* @nicht-modelliert 10000420/p59/abs5/z4: Vertretungskosten; Eingabe.
* @nicht-modelliert 10000420/p59/abs5/s1: Vermerk im RIS.
* @nicht-modelliert 10000420/p59/abs6: Zeiten ohne Anrechnung; die Monate sind Eingabe.
* @nicht-modelliert 10000420/p59/abs7: Sondervertrag: `ersatz` gibt `none`.
* @nicht-modelliert 10000420/p59/abs7a: Sondervertrag: `ersatz` gibt `none`.
* @nicht-modelliert 10000420/p59/abs7b: Weitergeltung von Sonderverträgen.
* @nicht-modelliert 10000420/p59/abs8: Nachsicht nach Ermessen.

-/

-- Modultabelle: § 59 Oö. LVBG (Ersatz der Ausbildungskosten, Sechzigstel, Ausnahmen) | `sechzigstel_grenzen`, `bezuege_nur_schwelle`

namespace AustrianLawLean.OoeLVBG.Ausbildungskosten

open AustrianLawLean.Grundlagen (Datum)

/-- Wie das Dienstverhältnis endet bzw. die Ausbildung abbricht. -/
inductive Ende where
  /-- Einvernehmliche Auflösung, Kündigung, Entlassung oder Austritt, oder Abbruch der Ausbildung ohne wichtigen Grund. -/
  | pflichtig
  /-- Anderes Ende (etwa Zeitablauf oder Tod): § 59 Abs 1 nennt es nicht. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 59 Abs 4: Gründe, bei denen der Ersatz entfällt: Z 1 Kündigung durch den Dienstgeber nach § 53 Abs 2 Z 2, 5, 7 oder 8, Z 2
Kündigung durch die Bediensteten aus den Gründen des § 56 Abs 3, 5 und 6, Z 3 Austritt aus wichtigen Gründen, Z 4 Entlassung ohne
Verschulden, Z 5 einvernehmliche Beendigung aus diesen Gründen. -/
inductive Befreiung where
  /-- Keiner der Fälle. -/
  | keine
  /-- Einer der Fälle Z 1 bis 5. -/
  | eine
  deriving DecidableEq, Repr

/-- § 59 Abs 3: der zu ersetzende Anteil in Cent nach `monate` vollen Kalendermonaten.
@key 10000420/p59/abs3 -/
def anteil (kostenCent monate : Nat) : Nat := kostenCent * (60 - monate) / 60

/-- Sechzigstel: sofort alles, nach 30 Monaten die Hälfte, nach 59 ein Sechzigstel, nach 60 nichts. -/
theorem sechzigstel_grenzen :
    anteil 600000 0 = 600000 ∧ anteil 600000 1 = 590000 ∧ anteil 600000 30 = 300000 ∧ anteil 600000 59 = 10000 ∧
    anteil 600000 60 = 0 ∧ anteil 600000 90 = 0 := by decide

/-- Mehr Monate erhöhen den Ersatz nie. -/
theorem anteil_antiton (k a b : Nat) (h : a ≤ b) : anteil k b ≤ anteil k a := by
  unfold anteil
  exact Nat.div_le_div_right (Nat.mul_le_mul_left k (by omega))

example : anteil 600000 40 ≤ anteil 600000 12 := anteil_antiton 600000 12 40 (by omega)

/-- § 59 Abs 2: Übersteigt der Aufwand einschließlich Reisegebühren und der während der Dienstzeit bezogenen Bezüge die Schwelle
(das Dreifache)? `bezuegeCent` sind die nach Abs 2 Satz 2 einzurechnenden.
@key 10000420/p59/abs2 -/
def ueberSchwelle (aufwandCent bezuegeCent schwelleCent : Nat) : Bool := decide (schwelleCent < aufwandCent + bezuegeCent)

/-- § 59 Abs 1 bis 4: Ersatz in Cent. `kostenCent` sind die Ausbildungskosten ohne Bezüge (Abs 5 Z 5), `monate` die vollen
Kalendermonate nach dem Abschlussmonat (Abs 6 berücksichtigt). `none` für Ausbildungen mit Beginn vor dem 1. Oktober 2007 (§ 80
Abs 6), vor 2015, bei einem Ausscheiden vor dem Beginn der Ausbildung und bei einem Sondervertrag (Abs 7, 7a).
@key 10000420/p59/abs1/satz1
@key 10000420/p59/abs4
@key 10000420/p59/abs5/z5 -/
def ersatz (ausbildungsBeginn ausscheiden : Datum) (sondervertrag : Bool) (art : Ende) (befreiung : Befreiung)
    (kostenCent bezuegeCent schwelleCent monate : Nat) : Option Nat :=
  if Datum.lt ausbildungsBeginn ⟨2007, 10, 1⟩ || Datum.lt ausscheiden ⟨2015, 1, 1⟩ || Datum.lt ausscheiden ausbildungsBeginn ||
      sondervertrag then none
  else if art = .sonstiges || befreiung = .eine then some 0
  else if !ueberSchwelle kostenCent bezuegeCent schwelleCent then some 0
  else some (anteil kostenCent monate)

/-- Kosten 6 000 Euro, Bezüge 5 000 Euro, Schwelle 10 000 Euro: Die Schwelle ist erreicht, ersetzt werden nur die 6 000 Euro. -/
theorem bezuege_nur_schwelle :
    ersatz ⟨2020, 1, 1⟩ ⟨2026, 6, 30⟩ false .pflichtig .keine 600000 500000 1000000 0 = some 600000 ∧
    ersatz ⟨2020, 1, 1⟩ ⟨2026, 6, 30⟩ false .pflichtig .keine 600000 0 1000000 0 = some 0 ∧
    ersatz ⟨2020, 1, 1⟩ ⟨2026, 6, 30⟩ false .pflichtig .keine 600000 400000 1000000 0 = some 0 ∧
    ersatz ⟨2020, 1, 1⟩ ⟨2026, 6, 30⟩ false .pflichtig .eine 600000 500000 1000000 0 = some 0 ∧
    ersatz ⟨2020, 1, 1⟩ ⟨2026, 6, 30⟩ false .sonstiges .keine 600000 500000 1000000 0 = some 0 ∧
    ersatz ⟨2020, 1, 1⟩ ⟨2026, 6, 30⟩ true .pflichtig .keine 600000 500000 1000000 0 = none ∧
    ersatz ⟨2020, 1, 1⟩ ⟨2014, 12, 31⟩ false .pflichtig .keine 600000 500000 1000000 0 = none ∧
    ersatz ⟨2020, 1, 1⟩ ⟨2019, 12, 31⟩ false .pflichtig .keine 600000 500000 1000000 0 = none := by decide

/-- § 80 Abs 6: Beginn am 30. September 2007 altes Recht, am 1. Oktober 2007 geltendes. -/
theorem uebergang_2007 :
    ersatz ⟨2007, 9, 30⟩ ⟨2015, 6, 30⟩ false .pflichtig .keine 600000 500000 1000000 0 = none ∧
    ersatz ⟨2007, 10, 1⟩ ⟨2015, 6, 30⟩ false .pflichtig .keine 600000 500000 1000000 0 = some 600000 := by decide

example : ersatz ⟨2014, 1, 1⟩ ⟨2015, 1, 1⟩ false .pflichtig .keine 600000 500000 1000000 30 = some 300000 ∧
    ersatz ⟨2014, 1, 1⟩ ⟨2014, 12, 31⟩ false .pflichtig .keine 600000 500000 1000000 30 = none := by decide

end AustrianLawLean.OoeLVBG.Ausbildungskosten
