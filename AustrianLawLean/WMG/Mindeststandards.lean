import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Mindestsicherung: Mindeststandards (§§ 4, 8 WMG, WMG-VO 2026 und 2027)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, für die WMG-VO 2027 am 1. Jänner 2027, CC BY 4.0. Wiener Mindestsicherungsgesetz (WMG,
Gesetzesnummer 20000246) § 4 (`LWI40012397`), § 8 (`LWI40017903`); Verordnung „Mindestsicherung in Wien
(WMG-VO 2026)“ (Gesetzesnummer 20000740) Art. 1 § 1 (`LWI40017914`); WMG-VO 2027 (LGBl. für Wien Nr. 54/2026,
ausgegeben am 10. Dezember 2026; Gesetzesnummer 20000764) Art. 1 § 1 (`LWI40018500`) und § 4 (`LWI40018503`); WMG-VO 2026
Art. 1 § 4 (`LWI40017917`); WMG § 17 (`LWI40012400`). Wien führt das Sozialhilfe-Grundsatzgesetz
im Wiener Mindestsicherungsgesetz aus.

Zitate:
* **§ 4 Abs 2 WMG:** „Ein Anspruch auf Mindestsicherung des Lebensunterhalts und Wohnbedarfs einschließlich
  Mietbeihilfe besteht ab einem errechneten Mindestbetrag von fünf Euro monatlich.“
* **§ 8 Abs 1 WMG:** „Die Bemessung der Leistungen zur Deckung des Lebensunterhalts und Wohnbedarfs erfolgt
  auf Grund der Mindeststandards gemäß Abs. 2, die auch einen Grundbetrag zur Deckung des Wohnbedarfs im
  Ausmaß von 25 vH des jeweiligen Mindeststandards enthalten.“
* **§ 8 Abs 2 WMG** (Auszug): „Die Mindeststandards für den Bemessungszeitraum von einem Monat betragen: 1.
  100 vH des Ausgleichszulagenrichtsatzes nach § 293 Abs. 1 lit. a sublit. bb ASVG abzüglich des Betrages
  für die Krankenversicherung a) für volljährige Personen ab dem vollendeten 25. Lebensjahr, die alleine in
  der Wohnung leben; […] 2. 70 vH des Wertes nach Z 1 a) für volljährige Personen ab dem vollendeten 25.
  Lebensjahr, die mit anderen Personen in einer Ehe, eingetragenen Partnerschaft oder Lebensgemeinschaft
  (Bedarfsgemeinschaft gemäß § 7 Abs. 2 Z 2) leben; b) für volljährige Personen ab dem vollendeten 25.
  Lebensjahr, die mit anderen volljährigen Personen in einer Wohngemeinschaft im Sinne des § 7 Abs. 2 Z 1
  leben. 2a. 75 vH des Wertes nach Z 1 für volljährige Personen, die die Voraussetzungen des § 8 Abs. 3 Z 1,
  2 oder 3 erfüllen und die mit anderen Personen in einer Ehe, eingetragenen Partnerschaft oder
  Lebensgemeinschaft (Bedarfsgemeinschaft gemäß § 7 Abs. 2 Z 2) leben. 3. 100 vH des Wertes nach Z 1 für
  alleinstehende volljährige Personen bis zum vollendeten 25. Lebensjahr, die alleine in der Wohnung leben,
  unter der Voraussetzung, dass sich diese Personen in diesem Monat in einer Schul- oder Erwerbsausbildung,
  oder in einem die Geringfügigkeit übersteigenden Beschäftigungsverhältnis befinden oder befunden haben.
  4. 75 vH des Wertes nach Z 1 für alleinstehende volljährige Personen bis zum vollendeten 25. Lebensjahr, die
  alleine in der Wohnung leben, wenn sich diese Personen in diesem Monat zu keiner Zeit in einer Schul- oder
  Erwerbsausbildung oder in einem die Geringfügigkeit übersteigenden Beschäftigungsverhältnis befinden oder
  befunden haben und keine der Ausnahmen gemäß § 14 Abs. 4 zur Anwendung kommt. […] 7. 27 vH des Wertes nach
  Z 1 für minderjährige Personen in einer Bedarfsgemeinschaft gemäß § 7 Abs. 2 Z 3.“
* **§ 8 Abs 5 WMG:** „Für zu einer Bedarfsgemeinschaft gehörende minderjährige und volljährige Personen
  gebührt zum monatlichen Mindeststandard ein Zuschlag in Höhe von 18 vH des Wertes nach Abs. 2 Z 1 pro
  Monat, wenn ihnen ein Behindertenpass gemäß § 40 Abs. 1 und 2 Bundesbehindertengesetz – BBG ausgestellt
  wurde.“
* **§ 8 Abs 6 WMG:** „Die Beträge der Mindeststandards werden durch Verordnung der Landesregierung,
  allenfalls auch rückwirkend, kundgemacht.“
* **WMG-VO 2026 Art. 1 § 1 Abs 1:** „Für volljährige Personen ab dem vollendeten 25. Lebensjahr, die alleine
  in der Wohnung leben, beträgt der Mindeststandard EUR 1.229,89. Dieser enthält einen Grundbetrag zur
  Deckung des Wohnbedarfs in der Höhe von EUR 307,47.“
* **WMG-VO 2026 Art. 1 § 1 Abs 5:** „Für volljährige Personen ab dem vollendeten 25. Lebensjahr, die mit
  anderen Personen in einer Ehe, eingetragenen Partnerschaft oder Lebensgemeinschaft (Bedarfsgemeinschaft
  gemäß § 7 Abs. 2 Z 2 WMG) leben, beträgt der Mindeststandard EUR 860,92. Dieser enthält einen Grundbetrag
  zur Deckung des Wohnbedarfs in der Höhe von EUR 215,23.“
* **WMG-VO 2026 Art. 1 § 1 Abs 12 und 13:** „Für minderjährige Personen gemäß § 7 Abs. 2 Z 3 WMG beträgt der
  Mindeststandard EUR 332,07. Dieser enthält einen Grundbetrag zur Deckung des Wohnbedarfs in der Höhe von EUR
  83,02. (13) Der Zuschlag gemäß § 8 Abs. 5 WMG für zu einer Bedarfsgemeinschaft gehörende minderjährige und
  volljährige Personen, denen ein Behindertenpass gemäß § 40 Abs. 1 und 2 Bundesbehindertengesetz – BBG,
  BGBl. Nr. 283/1990 in der Fassung BGBl. I Nr. 50/2025, ausgestellt wurde, beträgt EUR 221,38.“

* **WMG-VO 2027 Art. 1 § 1 Abs 1:** „Für volljährige Personen ab dem vollendeten 25. Lebensjahr, die alleine
  in der Wohnung leben, beträgt der Mindeststandard EUR 1.270,48. Dieser enthält einen Grundbetrag zur
  Deckung des Wohnbedarfs in der Höhe von EUR 317,62.“

* **§ 17 Abs 3 Satz 1 und 2 WMG:** „Während eines Aufenthaltes in einer Krankenanstalt, einem Wohn- oder
  Pflegeheim oder einer Therapieeinrichtung ist zur Deckung kleinerer persönlicher Bedürfnisse darüber hinaus ein
  angemessener Betrag (Taschengeld) vom Ruhen ausgeschlossen, soweit diese Bedürfnisse nicht anderweitig abgedeckt
  sind. Dieser Betrag ist durch Verordnung der Landesregierung festzusetzen.“
* **WMG-VO 2026 Art. 1 § 4:** „Das Taschengeld gemäß § 17 Abs. 3 WMG beträgt EUR 184,48.“
* **WMG-VO 2027 Art. 1 § 4:** „Das Taschengeld gemäß § 17 Abs. 3 WMG beträgt EUR 190,57.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die übrigen Beträge der WMG-VO
2026 (Abs 2 bis 4, 6 bis 11) stehen im Modell in `vo2026`, die der WMG-VO 2027 in `vo2027`; der Wortlaut ist
dort nicht wiederholt. Die Verordnungen sind auf Sachverhalte des jeweiligen Kalenderjahres anzuwenden; die
Funktionen mit Tag (`mindeststandardAm`, `grundbetragAm`, `behindertenzuschlagAm`, `taschengeldAm`) geben für andere Jahre `none`.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WMG §8" --gericht Lvwg`: 124 Treffer; die ersten zehn Rechtssätze betreffen die
Grundversorgung und subsidiär Schutzberechtigte (§ 8 Abs 2 Z 5 in alter Fassung) und Einzelfälle der
Bemessung; sie ändern an den hier modellierten Beträgen und Prozentsätzen nichts und sind nicht ausgewertet.

Außerdem gefunden mit `ris.py judikatur "Sozialhilfe-GrundsatzG §5" --gericht Vfgh`: **VfGH G 270/2022 u. a.**
(`ECLI:AT:VFGH:2023:G270.2022`) hob »§8 Abs2 Z2 Wr MindestsicherungsG« (damals 75 % für Personen in Ehe oder Lebensgemeinschaft) auf; Leitsatz: »kein Spielraum für Landesgesetzgeber, die im Grundsatzgesetz
festgelegten Höchstsätze zu überschreiten«. Die heutigen Z 2a und Z 5 enthalten wieder 75 %; siehe
`Sozialhilfe.lean` (`wien_75_ueber_grundsatzhoechstsatz`).

## Befunde

* **Verordnung und Prozentsätze stimmen überein (`vo2026_stimmt_mit_prozentsaetzen`):** Für alle neun
  Konstellationen entspricht der Betrag der WMG-VO 2026 den Prozentsätzen des § 8 Abs 2 WMG vom Wert nach Z 1
  (1 229,89 Euro), auf ganze Cent gerundet (kaufmännisch), ebenso der Grundbetrag mit 25 %
  (`grundbetrag_ist_ein_viertel`) und der Zuschlag für Behinderung mit 18 % (`behindertenzuschlag_18_prozent`).
* **Ein Kind kostet 27 % (`minderjaehrig_27_prozent`):** Der Mindeststandard einer minderjährigen Person in
  der Bedarfsgemeinschaft beträgt 332,07 Euro. Das Grundsatzgesetz regelt Minderjährige nicht mehr (Z 3
  aufgehoben); die Staffelung nach der Kinderzahl fehlt in Wien (Gegensatz: Oberösterreich, siehe
  `Sozialhilfe.lean`).
* **Unter fünf Euro gibt es nichts (`unter_fuenf_euro_nichts`):** Die Leistung beträgt entweder null oder
  mindestens fünf Euro; sie sinkt nie, wenn das Einkommen steigt (`leistung_antiton`). Das gilt ohne Mietbeihilfe; mit ihr
  kann das Ergebnis im Fenster unter fünf Euro offen sein (`WMG.Gesamtleistung.offen_gdw`).

* **2027 (`vo2027_stimmt_mit_prozentsaetzen`, `grundbetrag2027_ist_ein_viertel`):** Auch die Beträge der WMG-VO
  2027 folgen den Prozentsätzen vom Wert nach Z 1 (1 270,48 Euro).

**Annahmen:** (1) Die Konstellation der Person (Alter, Bedarfsgemeinschaft, Ausbildung) ist Parameter; die
Zuordnung nach § 7 Abs 2 WMG wird nicht geprüft. (2) Die Beträge stammen aus der WMG-VO 2026 und der
WMG-VO 2027. Mietbeihilfenobergrenzen und Vermögensfreibetrag beider Jahre stehen in `WMG.Mietbeihilfe` und
`WMG.Anrechnung`.

## Nicht modelliert

* Zurechnung zur Bedarfsgemeinschaft (§ 7 Abs 2), Sonderzahlungen im April und Oktober (§ 8 Abs 4),
  Mindeststandard bei stationärer Betreuung, Mindeststandards außerhalb des Abs 2 Z 1 bis 7 (etwa Z 1 lit b
  bis d im Einzelnen), die Kürzungen bei Pflichtverletzung (§ 14), die Voraussetzungen des Taschengelds (§ 17 Abs 3:
  Ruhen, Aufenthalt in Anstalt, Heim oder Einrichtung, anderweitige Deckung); hier steht nur der Betrag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 8 WMG, WMG-VO 2026 und 2027 (Mindeststandards Wien) | `vo2026_stimmt_mit_prozentsaetzen`, `grundbetrag_ist_ein_viertel`, `unter_fuenf_euro_nichts`, `mindeststandard_jahreswechsel_2027`

namespace AustrianLawLean.WMG.Mindeststandards

open AustrianLawLean.Grundlagen (Datum)

/-- Konstellationen des § 8 Abs 2 WMG, soweit sie das Modell unterscheidet. -/
inductive Konstellation where
  /-- Z 1 lit a: volljährig, ab 25, allein in der Wohnung (auch lit b bis d, § 8 Abs 3 Z 1 bis 3 allein). -/
  | alleinstehend
  /-- Z 2 lit a: ab 25 in Ehe, eingetragener Partnerschaft oder Lebensgemeinschaft. -/
  | paar
  /-- Z 2 lit b: ab 25 in Wohngemeinschaft mit anderen Volljährigen. -/
  | wohngemeinschaft
  /-- Z 2a: dauerhaft arbeitsunfähig, Regelpensionsalter u. a. (§ 8 Abs 3) im Paar. -/
  | paarDauerhaft
  /-- Z 3: allein lebend unter 25, in Ausbildung oder Beschäftigung. -/
  | unter25AlleinAusbildung
  /-- Z 4: allein lebend unter 25, ohne Ausbildung oder Beschäftigung. -/
  | unter25AlleinOhne
  /-- Z 5: unter 25 in Gemeinschaft, in Ausbildung oder Beschäftigung. -/
  | unter25GemeinschaftAusbildung
  /-- Z 6: unter 25 in Gemeinschaft, ohne Ausbildung oder Beschäftigung. -/
  | unter25GemeinschaftOhne
  /-- Z 7: minderjährige Person in der Bedarfsgemeinschaft. -/
  | minderjaehrig
  deriving DecidableEq, Repr

/-- Alle Konstellationen, für Aussagen über jede. -/
def Konstellation.alle : List Konstellation :=
  [.alleinstehend, .paar, .wohngemeinschaft, .paarDauerhaft, .unter25AlleinAusbildung,
   .unter25AlleinOhne, .unter25GemeinschaftAusbildung, .unter25GemeinschaftOhne, .minderjaehrig]

/-- § 8 Abs 2 WMG: Prozentsatz vom Wert nach Z 1 in Promille. -/
def Konstellation.promille : Konstellation → Nat
  | .alleinstehend => 1000
  | .paar => 700
  | .wohngemeinschaft => 700
  | .paarDauerhaft => 750
  | .unter25AlleinAusbildung => 1000
  | .unter25AlleinOhne => 750
  | .unter25GemeinschaftAusbildung => 750
  | .unter25GemeinschaftOhne => 500
  | .minderjaehrig => 270

/-- WMG-VO 2026 Art. 1 § 1: Mindeststandard je Monat in Cent (Abs 1, 5, 6, 7, 8, 9, 10, 11, 12). -/
def vo2026 : Konstellation → Nat
  | .alleinstehend => 122989
  | .paar => 86092
  | .wohngemeinschaft => 86092
  | .paarDauerhaft => 92242
  | .unter25AlleinAusbildung => 122989
  | .unter25AlleinOhne => 92242
  | .unter25GemeinschaftAusbildung => 92242
  | .unter25GemeinschaftOhne => 61495
  | .minderjaehrig => 33207

/-- WMG-VO 2026 Art. 1 § 1: Grundbetrag zur Deckung des Wohnbedarfs (25 % des Mindeststandards) in Cent. -/
def grundbetrag2026 : Konstellation → Nat
  | .alleinstehend => 30747
  | .paar => 21523
  | .wohngemeinschaft => 21523
  | .paarDauerhaft => 23061
  | .unter25AlleinAusbildung => 30747
  | .unter25AlleinOhne => 23061
  | .unter25GemeinschaftAusbildung => 23061
  | .unter25GemeinschaftOhne => 15374
  | .minderjaehrig => 8302

/-- WMG-VO 2026 Art. 1 § 1 Abs 13: Zuschlag für Behindertenpass in Cent (18 % vom Wert nach Z 1). -/
def behindertenzuschlag2026 : Nat := 22138

/-- Der Wert nach § 8 Abs 2 Z 1 WMG 2026 in Cent (WMG-VO 2026 Art. 1 § 1 Abs 1). -/
def wertZ1 : Nat := 122989

/-- Kaufmännisch gerundeter Promilleanteil (halbe Cent aufwärts). -/
def rund (basis promille : Nat) : Nat := (basis * promille + 500) / 1000

/-- WMG-VO 2027 Art. 1 § 1: Mindeststandard je Monat in Cent (Abs 1, 5, 6, 7, 8, 9, 10, 11, 12). -/
def vo2027 : Konstellation → Nat
  | .alleinstehend => 127048
  | .paar => 88934
  | .wohngemeinschaft => 88934
  | .paarDauerhaft => 95286
  | .unter25AlleinAusbildung => 127048
  | .unter25AlleinOhne => 95286
  | .unter25GemeinschaftAusbildung => 95286
  | .unter25GemeinschaftOhne => 63524
  | .minderjaehrig => 34303

/-- WMG-VO 2027 Art. 1 § 1: Grundbetrag zur Deckung des Wohnbedarfs in Cent. -/
def grundbetrag2027 : Konstellation → Nat
  | .alleinstehend => 31762
  | .paar => 22234
  | .wohngemeinschaft => 22234
  | .paarDauerhaft => 23822
  | .unter25AlleinAusbildung => 31762
  | .unter25AlleinOhne => 23822
  | .unter25GemeinschaftAusbildung => 23822
  | .unter25GemeinschaftOhne => 15881
  | .minderjaehrig => 8576

/-- WMG-VO 2027 Art. 1 § 1 Abs 13: Zuschlag für Behindertenpass in Cent. -/
def behindertenzuschlag2027 : Nat := 22869

/-- Der Wert nach § 8 Abs 2 Z 1 WMG 2027 in Cent (WMG-VO 2027 Art. 1 § 1 Abs 1). -/
def wertZ1_2027 : Nat := 127048

/-- Mindeststandard je Monat in Cent am Tag `am`: 2026 nach der WMG-VO 2026, 2027 nach der WMG-VO 2027, sonst
    `none` (nicht „null Euro“). -/
def mindeststandardAm (am : Datum) (k : Konstellation) : Option Nat :=
  if am.jahr = 2026 then some (vo2026 k)
  else if am.jahr = 2027 then some (vo2027 k)
  else none

/-- Grundbetrag zur Deckung des Wohnbedarfs in Cent am Tag `am`; außerhalb 2026 und 2027 `none`. -/
def grundbetragAm (am : Datum) (k : Konstellation) : Option Nat :=
  if am.jahr = 2026 then some (grundbetrag2026 k)
  else if am.jahr = 2027 then some (grundbetrag2027 k)
  else none

/-- Zuschlag für den Behindertenpass in Cent am Tag `am`; außerhalb 2026 und 2027 `none`. -/
def behindertenzuschlagAm (am : Datum) : Option Nat :=
  if am.jahr = 2026 then some behindertenzuschlag2026
  else if am.jahr = 2027 then some behindertenzuschlag2027
  else none

/-- WMG-VO 2026 Art. 1 § 4: Taschengeld nach § 17 Abs 3 WMG in Cent. -/
def taschengeld2026 : Nat := 18448

/-- WMG-VO 2027 Art. 1 § 4: Taschengeld nach § 17 Abs 3 WMG in Cent. -/
def taschengeld2027 : Nat := 19057

/-- Betrag des Taschengelds in Cent am Tag `am` (2026 und 2027), sonst `none`. Ob es zusteht (§ 17 Abs 3), ist nicht
    geprüft. -/
def taschengeldAm (am : Datum) : Option Nat :=
  if am.jahr = 2026 then some taschengeld2026
  else if am.jahr = 2027 then some taschengeld2027
  else none

/-- Summe der Mindeststandards der Personen `l` am Tag `am` in Cent, ohne Zuschläge; außerhalb 2026 und 2027 `none`. -/
def mindeststandardSummeAm (am : Datum) (l : List Konstellation) : Option Nat :=
  l.foldr (fun k s => (mindeststandardAm am k).bind (fun x => s.map (x + ·))) (some 0)

/-- Summe der Grundbeträge der Personen `l` am Tag `am` in Cent; außerhalb 2026 und 2027 `none`. -/
def grundbetragSummeAm (am : Datum) (l : List Konstellation) : Option Nat :=
  l.foldr (fun k s => (grundbetragAm am k).bind (fun x => s.map (x + ·))) (some 0)

/-- Beispiele: Taschengeld 184,48 Euro bis Silvester 2026, 190,57 Euro ab Neujahr 2027; die Summen für eine
    alleinerziehende Person mit einem Kind. -/
theorem mindeststandard_taschengeld_und_summen :
    taschengeldAm ⟨2026, 12, 31⟩ = some 18448 ∧ taschengeldAm ⟨2027, 1, 1⟩ = some 19057 ∧
    taschengeldAm ⟨2025, 12, 31⟩ = none ∧ taschengeldAm ⟨2028, 1, 1⟩ = none ∧
    mindeststandardSummeAm ⟨2026, 12, 31⟩ [.alleinstehend, .minderjaehrig] = some 156196 ∧
    mindeststandardSummeAm ⟨2027, 1, 1⟩ [.alleinstehend, .minderjaehrig] = some 161351 ∧
    mindeststandardSummeAm ⟨2028, 1, 1⟩ [.paar] = none ∧ mindeststandardSummeAm ⟨2027, 1, 1⟩ [] = some 0 ∧
    grundbetragSummeAm ⟨2026, 12, 31⟩ [.alleinstehend, .minderjaehrig] = some 39049 ∧
    grundbetragSummeAm ⟨2027, 1, 1⟩ [.alleinstehend, .minderjaehrig] = some 40338 ∧
    grundbetragSummeAm ⟨2025, 12, 31⟩ [.paar] = none := by
  decide

/-- Befund: Mit dem 1. Jänner 2027 gelten die Beträge der WMG-VO 2027; vor 2026 und ab 2028 ist nichts kundgemacht
    oder hier nicht erfasst. -/
theorem mindeststandard_jahreswechsel_2027 :
    mindeststandardAm ⟨2026, 12, 31⟩ .alleinstehend = some 122989 ∧
    mindeststandardAm ⟨2027, 1, 1⟩ .alleinstehend = some 127048 ∧
    mindeststandardAm ⟨2027, 12, 31⟩ .minderjaehrig = some 34303 ∧
    mindeststandardAm ⟨2025, 12, 31⟩ .alleinstehend = none ∧
    mindeststandardAm ⟨2028, 1, 1⟩ .alleinstehend = none ∧
    grundbetragAm ⟨2026, 12, 31⟩ .paar = some 21523 ∧ grundbetragAm ⟨2027, 1, 1⟩ .paar = some 22234 ∧
    grundbetragAm ⟨2028, 1, 1⟩ .paar = none ∧
    behindertenzuschlagAm ⟨2026, 12, 31⟩ = some 22138 ∧ behindertenzuschlagAm ⟨2027, 1, 1⟩ = some 22869 ∧
    behindertenzuschlagAm ⟨2028, 1, 1⟩ = none := by
  decide

/-- Befund: Die Beträge der WMG-VO 2027 entsprechen den Prozentsätzen des § 8 Abs 2 WMG vom Wert nach Z 1,
    kaufmännisch auf ganze Cent gerundet. -/
theorem vo2027_stimmt_mit_prozentsaetzen :
    Konstellation.alle.all (fun k => vo2027 k == rund wertZ1_2027 k.promille) = true := by
  decide +kernel

/-- Befund: Auch 2027 ist der Grundbetrag 25 % des Mindeststandards und der Zuschlag für den Behindertenpass 18 %
    vom Wert nach Z 1. -/
theorem grundbetrag2027_ist_ein_viertel :
    Konstellation.alle.all (fun k => grundbetrag2027 k == rund (vo2027 k) 250) = true ∧
    behindertenzuschlag2027 = rund wertZ1_2027 180 := by
  decide +kernel

/-- § 4 Abs 2 WMG: Monatsleistung in Cent bei Mindeststandard `ms` und anzurechnendem Einkommen `e`: der
    Unterschied, wenn er mindestens fünf Euro beträgt, sonst nichts. -/
def monatsleistung (ms e : Nat) : Nat := if 500 ≤ ms - e then ms - e else 0

/-- Beispiele: Alleinstehende 1 229,89 Euro, Paar je 860,92 Euro, Kind 332,07 Euro; bei 1 000 Euro
    Einkommen bleiben 229,89 Euro; bei 1 226 Euro Einkommen wären es nur 3,89 Euro, also nichts (ohne Mietbeihilfe; mit ihr siehe
    `WMG.Gesamtleistung.fenster_beispiel`). -/
example :
    vo2026 .alleinstehend = 122989 ∧ vo2026 .paar = 86092 ∧ vo2026 .minderjaehrig = 33207 ∧
    monatsleistung (vo2026 .alleinstehend) 100000 = 22989 ∧
    monatsleistung (vo2026 .alleinstehend) 122600 = 0 ∧
    monatsleistung (vo2026 .alleinstehend) 122400 = 589 := by
  decide

/-- Befund: Die Beträge der WMG-VO 2026 entsprechen den Prozentsätzen des § 8 Abs 2 WMG vom Wert nach Z 1,
    kaufmännisch auf ganze Cent gerundet. -/
theorem vo2026_stimmt_mit_prozentsaetzen :
    Konstellation.alle.all (fun k => vo2026 k == rund wertZ1 k.promille) = true := by
  decide

/-- Befund: Der Grundbetrag zur Deckung des Wohnbedarfs ist 25 % des jeweiligen Mindeststandards (§ 8
    Abs 1 WMG), kaufmännisch gerundet. -/
theorem grundbetrag_ist_ein_viertel :
    Konstellation.alle.all (fun k => grundbetrag2026 k == rund (vo2026 k) 250) = true := by
  decide

/-- Befund: Der Zuschlag für den Behindertenpass sind 18 % vom Wert nach Z 1 (§ 8 Abs 5 WMG). -/
theorem behindertenzuschlag_18_prozent : behindertenzuschlag2026 = rund wertZ1 180 := by decide

/-- Befund: Ein Kind in der Bedarfsgemeinschaft hat einen Mindeststandard von 27 % des Werts nach Z 1:
    332,07 Euro (§ 8 Abs 2 Z 7 WMG). -/
theorem minderjaehrig_27_prozent :
    Konstellation.minderjaehrig.promille = 270 ∧ vo2026 .minderjaehrig = 33207 := by decide

/-- Befund: Unter fünf Euro gibt es nichts: die Monatsleistung ist null oder mindestens 500 Cent. -/
theorem unter_fuenf_euro_nichts (ms e : Nat) :
    monatsleistung ms e = 0 ∨ 500 ≤ monatsleistung ms e := by
  unfold monatsleistung; split <;> omega

/-- Befund: Steigt das Einkommen, sinkt die Monatsleistung nie. -/
theorem leistung_antiton (ms e e' : Nat) (h : e ≤ e') : monatsleistung ms e' ≤ monatsleistung ms e := by
  unfold monatsleistung
  split <;> split <;> omega

end AustrianLawLean.WMG.Mindeststandards
