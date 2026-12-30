import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# IG-L 2027: Genehmigungsvoraussetzungen und Übergang für Anlagen und Straßen (§§ 32, 33, 34, 55 Abs 4)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Immissionsschutzgesetz – Luft 2027 (IG-L 2027, BGBl. I Nr. 125/2026, Gesetzesnummer `20013372`): § 32 (`NOR40283376`), § 33 (`NOR40283377`), § 34 (`NOR40283378`), § 55 (`NOR40283399`). In Kraft seit 29. Dezember 2026.

Zitate:
* **§ 32 Abs 1 und 2:** „Anlagen, die nach den anzuwendenden Verwaltungsvorschriften des Bundes einer Genehmigungspflicht unterliegen, und der Neubau einer straßenrechtlich genehmigungspflichtigen Straße oder eines Straßenabschnittes bedürfen keiner gesonderten luftreinhalterechtlichen Genehmigung und es gelten die Bestimmungen der Abs. 2 und 3 als zusätzliche Genehmigungsvoraussetzungen.“ „Emissionen von Luftschadstoffen sind nach dem Stand der Technik (§ 2 Abs. 8 Z 1 AWG 2002) zu begrenzen.“
* **§ 32 Abs 3:** „Sofern in dem Gebiet, in dem eine neue Anlage oder eine emissionserhöhende Anlagenerweiterung oder ein Neubau einer straßenrechtlich genehmigungspflichtigen Straße oder eines Straßenabschnittes genehmigt werden soll, eine Überschreitung der in Anlage 1 festgelegten Immissionsgrenzwerte vorliegt oder durch die Genehmigung zu erwarten ist, wobei“ bis 31. Dezember 2028 beim Tagesmittelwert für PM10 35 Überschreitungen und für Stickstoffdioxid der um 10 µg/m³ erhöhte Jahresmittelwert, zwischen 1. Jänner 2029 und 31. Dezember 2029 35 Überschreitungen und der um 5 µg/m³ erhöhte Jahresmittelwert heranzuziehen ist, „ist die Genehmigung nur dann zu erteilen, wenn“ 1. „die Emissionen keinen relevanten Beitrag zur Immissionsbelastung leisten oder“ 2. „der zusätzliche Beitrag durch emissionsbegrenzende Auflagen im technisch möglichen und wirtschaftlich zumutbaren Ausmaß beschränkt wird und die zusätzlichen Emissionen erforderlichenfalls durch Maßnahmen zur Senkung der Immissionsbelastung, insbesondere auf Grund eines Luftqualitätsplans gemäß dem 5. Abschnitt oder eines Programms gemäß § 9a des Immissionsschutzgesetzes – Luft (IG-L), BGBl. I Nr. 115/1997, in der Fassung BGBl. I Nr. 73/2018, ausreichend kompensiert werden, so dass in einem realistischen Szenario langfristig keine weiteren Überschreitungen der in diesem Absatz angeführten Werte anzunehmen sind, sobald diese Maßnahmen wirksam geworden sind.“
* **§ 32 Abs 4:** „Die Bestimmungen der Abs. 1 bis 3 gelten nicht für Anlagen, die der GewO 1994, dem EG-K 2013 oder dem MinroG unterliegen.“
* **§ 33 Abs 1 Satz 1:** „Anlagen gemäß § 2 Abs. 40 Z 1, die keiner bundesgesetzlichen Genehmigungspflicht unterliegen, jedoch geeignet sind, erhebliche Mengen an Luftschadstoffen zu emittieren, und unter eine Verordnung gemäß Abs. 2 fallen, bedürfen bei der Errichtung und Inbetriebnahme oder bei einer wesentlichen Änderung einer luftreinhalterechtlichen Genehmigung.“ **Abs 4:** „Die Bestimmungen der Abs. 1 bis 3 gelten nicht für Anlagen, die der GewO 1994, dem EG-K 2013 oder dem MinroG unterliegen.“
* **§ 34 Abs 1 Satz 1:** „Anlagen, die in Anhang I oder Anhang Ia der Richtlinie 2010/75/EU genannt sind und keiner bundesgesetzlichen Genehmigungspflicht hinsichtlich der Luftreinhaltung unterliegen, bedürfen bei Errichtung oder wesentlicher Änderung einer Genehmigung nach diesem Bundesgesetz.“
* **§ 55 Abs 4:** „Auf vor dem 20. November 2024 rechtskräftig genehmigte Anlagen oder emissionserhöhende Anlagenerweiterungen oder Neubauten einer straßenrechtlich genehmigungspflichtigen Straße oder eines Straßenabschnittes, auf die § 20 IG-L anzuwenden war, sind in einem bis zum 1. Jänner 2028 eingereichten Änderungsverfahren, in dem die in § 32 festgelegten Genehmigungsvoraussetzungen anzuwenden wären, die Genehmigungsvoraussetzungen des § 20 IG-L in der Fassung BGBl. I Nr. 73/2018 anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 30. Dezember 2026 (`tools/ris.py judikatur`, Norm und Suchworte ‚IG-L 2027‘): VwGH und VfGH, nur Rechtssätze, je 0 Treffer; LVwG Norm 0, Suchworte 4 Treffer, alle vor dem Inkrafttreten entschieden und nicht ausgewertet; OGH nicht abgefragt.

Zum neuen Gesetz ist keine Entscheidung ausgewertet. Die Rechtsprechung zu § 20 IG-L alt ist nicht übertragen: § 32 Abs 3 nennt andere Werte.

## Spannungen

**Offene Wortlautfragen:**
* § 32 Abs 3 nennt ‚den um 10 µg/m³ erhöhten Jahresmittelwert gemäß Anlage 1‘ für Stickstoffdioxid. Anlage 1 hat zwei Werte: 30 (Tabelle 1.1) und 20 (Tabelle 1.2, erst bis 2030 zu erreichen). Das Modell liest bis 2029 die Tabelle 1.1 als geltend; zwischen 30 und 40 µg/m³ (2029: 25 und 35) ist offen. Ab 2030 gilt der Wert 20.
* Ist eine Fristerstreckung nach § 5 gewährt, sagt der Text nicht, welcher Wert für § 32 Abs 3 an die Stelle des Wertes der Tabelle 1.2 tritt; verletzt ein Wert nur diesen, gibt das Modell `offen`.
* Zum Tagesmittelwert für PM10 nennt Abs 3 bis 2029 nur die Zahl der Überschreitungen (35), nicht die Höhe; das Modell zählt die Tage über 50 µg/m³ (Tabelle 1.1) und gibt `offen`, wenn erst die Tage über 45 µg/m³ (Tabelle 1.2) 35 übersteigen.

## Befunde

* **Gewerbliche Anlagen nimmt § 32 aus (`igl27_gewo_nicht`):** Für sie bleibt § 77 Abs 3 GewO, `GewO.Genehmigung77`.
* **Ohne Überschreitung im Gebiet hindert § 32 Abs 3 die Genehmigung nicht (`igl27_genehmigung`).**
* **Für am 20. November 2024 oder später rechtskräftig genehmigte Anlagen gibt es die alte Regel des § 20 IG-L nicht (`igl27_uebergang_55`).**

**Annahmen:** (1) Die Prognose der Überschreitungen (‚vorliegt oder durch die Genehmigung zu erwarten ist‘) ist Teil der Eingaben. (2) ‚Bis zum 1. Jänner 2028 eingereicht‘ umfasst diesen Tag; er ist ein Samstag, ob am 3. Jänner noch rechtzeitig eingereicht wird, bleibt offen. (3) ‚Erforderlichenfalls kompensiert‘ ist `ja`, wenn kompensiert wird oder nicht erforderlich ist.

## Mutationstest

Geprüft am 30. Dezember 2026 mit `tools/mutiere.py`: 147 gültige Mutanten, alle getötet.

## Nicht modelliert

* Die Irrelevanzkriterien der Verordnung (§ 32 Abs 5, als Wertung Eingabe), die Verordnung über Anlagenkategorien und die Auflagen (§ 33 Abs 2 und 3), das Verfahren und die sinngemäße Anwendung des AWG 2002 (§ 34 Abs 2 bis 5), die Kontrollbefugnisse (§ 35), die Genehmigung nach § 20 IG-L alt selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32, 33, 34, 55 Abs 4 IG-L 2027 | `igl27_genehmigung`, `igl27_no2_schwelle`, `igl27_gewo_nicht`, `igl27_uebergang_55`

namespace AustrianLawLean.IGL2027.Genehmigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 32 Abs 3 zum Stickstoffdioxid-Jahresmittelwert (µg/m³): Ist der für die Genehmigung maßgebliche Wert überschritten? `fristErstreckt`: Fristerstreckung nach § 5 gewährt; dann ist ab 2030 zwischen 20 und 35 offen. `none` vor dem 29. Dezember 2026. -/
def no2Belastet (tag : Datum) (jmw : Nat) (fristErstreckt : Bool) : Option Wertung :=
  if Datum.lt tag ⟨2026, 12, 29⟩ then none
  else
    let zuschlag : Option Nat :=
      if Datum.le tag ⟨2028, 12, 31⟩ then some 10 else if Datum.le tag ⟨2029, 12, 31⟩ then some 5 else none
    some (match zuschlag with
      | some z => if 30 + z < jmw then .ja else if 20 + z < jmw then .offen else .nein
      | none =>
        if fristErstreckt then (if 35 < jmw then .ja else if 20 < jmw then .offen else .nein)
        else if 20 < jmw then .ja else .nein)

/-- § 32 Abs 3 zum Tagesmittelwert für PM10: `tage50` Tage über 50 µg/m³ (Tabelle 1.1), `tage45` Tage über 45 µg/m³ (Tabelle 1.2). Jeder Tag über 50 ist auch ein Tag über 45: Bei `tage45 < tage50` und vor dem 29. Dezember 2026 `none`. `fristErstreckt`: ab 2030 ist eine Verletzung nur der Werte der Tabelle 1.2 offen. -/
def pm10Belastet (tag : Datum) (tage50 tage45 : Nat) (fristErstreckt : Bool) : Option Wertung :=
  if Datum.lt tag ⟨2026, 12, 29⟩ || decide (tage45 < tage50) then none
  else if Datum.le tag ⟨2029, 12, 31⟩ then
    some (if 35 < tage50 then .ja else if 35 < tage45 then .offen else .nein)
  else some (if 25 < tage50 then .ja else if 18 < tage45 then (if fristErstreckt then .offen else .ja) else .nein)

/-- Ergebnis der zusätzlichen Genehmigungsvoraussetzungen. -/
inductive Befund32 where
  /-- § 32 gilt nicht (GewO, EG-K, MinroG, Abs 4). -/
  | nichtAnwendbar
  /-- § 32 erfasst das Vorhaben nicht: weder genehmigungspflichtige Anlage des Bundes noch Neubau einer solchen Straße. -/
  | nichtErfasst
  /-- Die Genehmigung ist nach § 32 nicht zu erteilen. -/
  | versagen
  /-- Die Voraussetzungen des § 32 stehen nicht entgegen; die übrigen Voraussetzungen der Genehmigung bleiben offen. -/
  | keinHindernis
  | offen
  deriving DecidableEq, Repr

/-- Das Vorhaben. -/
structure Vorhaben where
  /-- Unterliegt die Anlage der GewO 1994, dem EG-K 2013 oder dem MinroG? -/
  gewoEgkMinro : Bool
  /-- Anlage mit Genehmigungspflicht nach Bundesrecht oder Neubau einer straßenrechtlich genehmigungspflichtigen Straße oder eines Abschnitts. -/
  genehmigungspflichtig : Bool
  /-- Neue Anlage, emissionserhöhende Erweiterung oder Straßenneubau (nur dann gilt Abs 3). -/
  neuOderErhoehend : Bool
  /-- Emissionen nach dem Stand der Technik begrenzt (Abs 2). -/
  standDerTechnik : Wertung
  /-- Überschreitung im Gebiet vorhanden oder durch die Genehmigung zu erwarten. -/
  gebietBelastet : Wertung
  /-- Z 1: kein relevanter Beitrag. -/
  keinRelevanterBeitrag : Wertung
  /-- Z 2: Beitrag durch Auflagen im möglichen und zumutbaren Ausmaß beschränkt. -/
  durchAuflagenBeschraenkt : Wertung
  /-- Z 2: erforderlichenfalls ausreichend kompensiert. -/
  kompensiert : Wertung
  deriving DecidableEq, Repr

/-- § 32 Abs 1 bis 4.

@key p32/abs1
@key p32/abs2
@key p32/abs3/satz1
@key p32/abs3/z1
@key p32/abs3/z2
@key p32/abs4 -/
def pruefe32 (v : Vorhaben) : Befund32 :=
  if v.gewoEgkMinro then .nichtAnwendbar
  else if !v.genehmigungspflichtig then .nichtErfasst
  else
    let beitrag := v.keinRelevanterBeitrag.oder (v.durchAuflagenBeschraenkt.und v.kompensiert)
    let abs3 := if v.neuOderErhoehend then v.gebietBelastet.nicht.oder beitrag else .ja
    match v.standDerTechnik.und abs3 with
    | .ja => .keinHindernis
    | .nein => .versagen
    | .offen => .offen

/-- § 33 Abs 1 und 4: Braucht die Anlage eine luftreinhalterechtliche Genehmigung? Nur Einrichtungen nach § 2 Abs 40 Z 1 ohne bundesgesetzliche Genehmigungspflicht, geeignet für erhebliche Mengen, in einer Verordnung nach Abs 2 erfasst und nicht GewO, EG-K oder MinroG.

@key p33/abs1/satz1
@key p33/abs4 -/
def luftGenehmigungNoetig (einrichtungZ1 bundesGenehmigungspflicht geeignetErheblich inVerordnung gewoEgkMinro : Bool) : Bool :=
  einrichtungZ1 && !bundesGenehmigungspflicht && geeignetErheblich && inVerordnung && !gewoEgkMinro

/-- § 33 Abs 3: Die Genehmigung nach § 33 ist zu erteilen, wenn die Voraussetzungen des § 32 Abs 2 und 3 erfüllt sind; sonst regelt Abs 3 nichts und die Antwort ist offen.

@key p33/abs3 -/
def genehmigung33 (abs2Erfuellt abs3Erfuellt : Wertung) : Wertung :=
  match abs2Erfuellt.und abs3Erfuellt with
  | .ja => .ja
  | _ => .offen

/-- § 34 Abs 1: Anlagen der Anhänge I oder Ia der Industrieemissionsrichtlinie ohne bundesgesetzliche Genehmigungspflicht hinsichtlich der Luftreinhaltung brauchen bei Errichtung oder wesentlicher Änderung eine Genehmigung.

@key p34/abs1/satz1 -/
def industrieGenehmigungNoetig (anhangAnlage luftGenehmigungspflichtNachBundesrecht errichtungOderWesentlicheAenderung : Bool) : Bool :=
  anhangAnlage && !luftGenehmigungspflichtNachBundesrecht && errichtungOderWesentlicheAenderung

/-- § 55 Abs 4: Sind im Änderungsverfahren die alten Voraussetzungen des § 20 IG-L anzuwenden? `rechtskraft`: Tag der rechtskräftigen Genehmigung; `par20War`: § 20 IG-L war darauf anzuwenden; `par32Waere`: § 32 wäre anzuwenden; `eingereicht`: Tag des Änderungsverfahrens. `nein` heißt: die alte Regel des § 20 gilt hier nicht.

@key p55/abs4 -/
def altesRechtImAenderungsverfahren (rechtskraft : Datum) (par20War par32Waere : Bool) (eingereicht : Datum) : Wertung :=
  if Datum.lt rechtskraft ⟨2024, 11, 20⟩ && par20War && par32Waere then
    if Datum.le eingereicht ⟨2028, 1, 1⟩ then .ja
    else if Datum.le eingereicht ⟨2028, 1, 3⟩ then .offen
    else .nein
  else .nein

/-! ## Sätze -/

/-- Grenztage 2028/2029/2030 beim Stickstoffdioxid: 40 (bis 2028), 35 (2029), 20 (ab 2030); dazwischen offen. -/
theorem igl27_no2_schwelle :
    no2Belastet ⟨2028, 12, 31⟩ 40 false = some .offen ∧ no2Belastet ⟨2028, 12, 31⟩ 41 false = some .ja ∧
    no2Belastet ⟨2028, 12, 31⟩ 30 false = some .nein ∧ no2Belastet ⟨2029, 1, 1⟩ 36 false = some .ja ∧
    no2Belastet ⟨2029, 12, 31⟩ 35 false = some .offen ∧ no2Belastet ⟨2029, 12, 31⟩ 25 false = some .nein ∧
    no2Belastet ⟨2030, 1, 1⟩ 20 false = some .nein ∧ no2Belastet ⟨2030, 1, 1⟩ 21 false = some .ja ∧
    no2Belastet ⟨2027, 6, 1⟩ 40 false = some .offen ∧ no2Belastet ⟨2026, 12, 28⟩ 99 false = none ∧
    no2Belastet ⟨2030, 1, 1⟩ 21 true = some .offen ∧ no2Belastet ⟨2030, 1, 1⟩ 35 true = some .offen ∧
    no2Belastet ⟨2030, 1, 1⟩ 36 true = some .ja ∧ no2Belastet ⟨2030, 1, 1⟩ 20 true = some .nein := by decide +kernel

/-- PM10: bis 2029 mehr als 35 Tage; ab 2030 mehr als 18 Tage über 45 µg/m³ oder 25 über 50 µg/m³. Mehr Tage über 50 als über 45 sind unmöglich. -/
theorem igl27_pm10_schwelle :
    pm10Belastet ⟨2029, 12, 31⟩ 35 35 false = some .nein ∧ pm10Belastet ⟨2029, 12, 31⟩ 36 36 false = some .ja ∧
    pm10Belastet ⟨2029, 12, 31⟩ 35 36 false = some .offen ∧ pm10Belastet ⟨2030, 1, 1⟩ 18 18 false = some .nein ∧
    pm10Belastet ⟨2030, 1, 1⟩ 0 19 false = some .ja ∧ pm10Belastet ⟨2030, 1, 1⟩ 26 26 false = some .ja ∧
    pm10Belastet ⟨2030, 1, 1⟩ 0 19 true = some .offen ∧ pm10Belastet ⟨2030, 1, 1⟩ 26 26 true = some .ja ∧
    pm10Belastet ⟨2030, 1, 1⟩ 25 26 true = some .offen ∧ pm10Belastet ⟨2030, 1, 1⟩ 26 0 false = none ∧
    pm10Belastet ⟨2027, 6, 1⟩ 36 35 false = none ∧ pm10Belastet ⟨2026, 12, 28⟩ 99 99 false = none := by decide +kernel

private def neubau : Vorhaben := ⟨false, true, true, .ja, .ja, .nein, .nein, .nein⟩

/-- In einem belasteten Gebiet: versagt ohne Ausnahme; mit fehlendem Beitrag oder mit Auflagen und Kompensation kein Hindernis; ohne Überschreitung kein Hindernis; eine Auflage ohne Kompensation genügt nicht; Stand der Technik ist immer nötig. -/
theorem igl27_genehmigung :
    pruefe32 neubau = .versagen ∧
    pruefe32 { neubau with keinRelevanterBeitrag := .ja } = .keinHindernis ∧
    pruefe32 { neubau with durchAuflagenBeschraenkt := .ja, kompensiert := .ja } = .keinHindernis ∧
    pruefe32 { neubau with durchAuflagenBeschraenkt := .ja } = .versagen ∧
    pruefe32 { neubau with kompensiert := .ja } = .versagen ∧
    pruefe32 { neubau with gebietBelastet := .nein } = .keinHindernis ∧
    pruefe32 { neubau with gebietBelastet := .offen } = .offen ∧
    pruefe32 { neubau with gebietBelastet := .nein, standDerTechnik := .nein } = .versagen ∧
    pruefe32 { neubau with neuOderErhoehend := false } = .keinHindernis ∧
    pruefe32 { neubau with genehmigungspflichtig := false } = .nichtErfasst := by decide

/-- GewO-, EG-K- und MinroG-Anlagen erfasst § 32 nicht. -/
theorem igl27_gewo_nicht :
    pruefe32 { neubau with gewoEgkMinro := true } = .nichtAnwendbar := by decide

/-- Genehmigungspflicht nach § 33 und § 34. -/
theorem igl27_genehmigungspflicht :
    luftGenehmigungNoetig true false true true false = true ∧ luftGenehmigungNoetig true true true true false = false ∧
    luftGenehmigungNoetig true false false true false = false ∧ luftGenehmigungNoetig true false true false false = false ∧
    luftGenehmigungNoetig true false true true true = false ∧ luftGenehmigungNoetig false false true true false = false ∧
    industrieGenehmigungNoetig true false true = true ∧ industrieGenehmigungNoetig true true true = false ∧
    industrieGenehmigungNoetig true false false = false := by decide

/-- Erster Tag des neuen Rechts, die untere Grenze des offenen Bereichs und die Einreichfrist am 2. Jänner 2028. -/
theorem igl27_grenztage_genehmigung :
    no2Belastet ⟨2026, 12, 29⟩ 41 false = some .ja ∧ no2Belastet ⟨2028, 6, 1⟩ 31 false = some .offen ∧
    pm10Belastet ⟨2026, 12, 29⟩ 36 36 false = some .ja ∧ pm10Belastet ⟨2027, 6, 1⟩ 36 36 false = some .ja ∧
    altesRechtImAenderungsverfahren ⟨2024, 1, 1⟩ true true ⟨2028, 1, 2⟩ = .offen := by decide +kernel

/-- § 33 Abs 3 verpflichtet zur Erteilung, wenn beide Absätze erfüllt sind; er sagt nicht, dass sonst zu versagen ist. -/
theorem igl27_genehmigung33 :
    genehmigung33 .ja .ja = .ja ∧ genehmigung33 .nein .ja = .offen ∧ genehmigung33 .ja .offen = .offen := by decide

/-- § 55 Abs 4: Grenztage der Rechtskraft (19. und 20. November 2024) und der Einreichung (1. und 4. Jänner 2028). -/
theorem igl27_uebergang_55 :
    altesRechtImAenderungsverfahren ⟨2024, 11, 19⟩ true true ⟨2028, 1, 1⟩ = .ja ∧
    altesRechtImAenderungsverfahren ⟨2024, 11, 20⟩ true true ⟨2027, 1, 1⟩ = .nein ∧
    altesRechtImAenderungsverfahren ⟨2024, 11, 19⟩ true true ⟨2028, 1, 3⟩ = .offen ∧
    altesRechtImAenderungsverfahren ⟨2024, 11, 19⟩ true true ⟨2028, 1, 4⟩ = .nein ∧
    altesRechtImAenderungsverfahren ⟨2024, 1, 1⟩ false true ⟨2027, 1, 1⟩ = .nein ∧
    altesRechtImAenderungsverfahren ⟨2024, 1, 1⟩ true false ⟨2027, 1, 1⟩ = .nein := by decide +kernel

/-! ## Stellen ohne Rechenregel

@nicht-modelliert p32/abs5: Verordnungsermächtigung
@nicht-modelliert p33/abs1/satz2: Zuständigkeit (Bezirksverwaltungsbehörde)
@nicht-modelliert p33/abs2: Verordnungsermächtigung (‚kann‘)
@nicht-modelliert p34/abs1/satz2: Zuständigkeit (Bezirksverwaltungsbehörde)
@nicht-modelliert p34/abs2: sinngemäße Anwendung von Verfahrensbestimmungen des AWG 2002
@nicht-modelliert p34/abs3: Koordinierung der Verfahren
@nicht-modelliert p34/abs4-5: sinngemäße Anwendung der Aufzeichnungspflichten und Fassungsverweis auf das AWG 2002
-/

end AustrianLawLean.IGL2027.Genehmigung
