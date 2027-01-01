import AustrianLawLean.FAGG.Begriffe
import AustrianLawLean.FAGG.Information

/-!
# FAGG: Was nach dem Rücktritt gilt (§§ 14, 16 und 17, ergänzend § 15 Abs 5)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0, Fern- und Auswärtsgeschäfte-Gesetz (FAGG, Gesetzesnummer `20008847`): § 14 (`NOR40245433`), § 15 (`NOR40162341`), § 16 (`NOR40245434`), § 17 (`NOR40162343`).

Zitate:
* **§ 14 Abs 1 FAGG:** „unverzüglich, spätestens jedoch binnen 14 Tagen ab Zugang der Rücktrittserklärung zu erstatten“.
* **§ 14 Abs 2 FAGG:** „so hat er keinen Anspruch auf Erstattung der ihm dadurch entstandenen Mehrkosten.“
* **§ 15 Abs 5 FAGG:** „Außer den in dieser Bestimmung angeführten Zahlungen und allfälligen Mehrkosten nach § 14 Abs. 2 dürfen dem Verbraucher wegen seines Rücktritts keine sonstigen Lasten auferlegt werden.“
* **§ 16 Abs 1 FAGG:** „… einen Betrag zu zahlen, der im Vergleich zum vertraglich vereinbarten Gesamtpreis verhältnismäßig den vom Unternehmer bis zum Rücktritt erbrachten Leistungen entspricht.“
* **§ 16 Abs 2 FAGG:** „Die anteilige Zahlungspflicht nach Abs. 1 besteht nicht, wenn der Unternehmer seiner Informationspflicht nach § 4 Abs. 1 Z 8 und 10 nicht nachgekommen ist.“
* **§ 17 FAGG:** „Tritt der Verbraucher nach § 11 Abs. 1 vom Vertrag zurück, so gilt der Rücktritt auch für einen akzessorischen Vertrag.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gelesen am 1. Jänner 2027 (RIS Justiz). OGH RS0132354 (`ECLI:AT:OGH0002:2018:RS0132354`): Für den anteiligen Betrag ist auf den Gesamtumfang der geschuldeten Leistung abzustellen und zu beurteilen, ob eine Menge oder die Zeit maßgebend ist; bei der Zeit gilt (RS0132354) »der pro rata temporis‑Grundsatz«.
Der erbrachte Anteil ist deshalb Eingabe (Menge oder Zeit). Zu §§ 14, 15 und 17: kein Rechtssatz (0 Treffer in den Rechtssätzen, Justiz; Entscheidungstexte nicht abgefragt).

## Spannungen

### § 16 Abs 2: eine oder beide Informationen

* **Art:** Unionsrecht.
* **Wortlaut:** „nach § 4 Abs. 1 Z 8 und 10 nicht nachgekommen“.
* **Rechtsprechung:** Keine zu dieser Frage gelesen. Die Richtlinie 2011/83/EU (Art 14 Abs 4 Buchstabe a) stellt darauf ab, ob Informationen nach Art 6 Abs 1 Buchstaben h oder j fehlen (‚oder‘).
* **Modell:** Fehlen beide, besteht keine Zahlungspflicht; fehlt nur eine, ist das Ergebnis offen.

## Annahmen

* Alle Funktionen setzen den Rücktritt nach § 11 Abs 1 voraus. Das Bestehen des Rechts rechnet `FAGG.Verbraucherkauf.hatRuecktrittsrecht`.
* ‚erbrachte Leistungen‘ im Verhältnis zum Gesamtumfang ist Eingabe (Menge oder Zeit, RS0132354). Gerundet wird nicht; die Rundung regelt das Gesetz nicht.
* Personenbezogene Daten richten sich nach der DSGVO (§ 14 Abs 5); das Modell gibt dafür keine Antwort.

## Nicht modelliert

Die Pflichten nach der DSGVO (§ 14 Abs 5). Die Rückzahlungsfrist und das Zurückbehaltungsrecht rechnen `FAGG.Verbraucherkauf.rueckabwicklungEnde` und `rueckzahlungZurueckhaltbar`, Rücksendung und Abholung dort ebenso. Finanzdienstleistungen: `FAGG.Finanzdienstleistungen`.

Keine Rechtsauskunft. Siehe README.
-/

/-! @nicht-modelliert 20008847/p14/abs5: Verweis auf die Pflichten nach der DSGVO. -/

-- Modultabelle: §§ 14, 16, 17 FAGG: Erstattung, anteilige Zahlung, digitale Leistungen, akzessorische Verträge | `fagg_anteil_beispiele`, `fagg_anteil_nie_ueber_preis`, `fagg_lasten`

set_option autoImplicit false

namespace AustrianLawLean.FAGG.Ruecktrittsfolgen

open Grundlagen.Wertung (Wertung)
open Information (Leistung)

/-! ## § 14: Rückzahlung -/

/-- § 14 Abs 1 und 2: Zu erstattender Betrag (alle Zahlungen samt Standard-Lieferkosten; ohne die Mehrkosten einer ausdrücklich gewählten anderen Lieferart). `none`: Mehrkosten größer als die Zahlungen.
    * @key 20008847/p14/abs1/satz1
    * @key 20008847/p14/abs2 -/
def erstattungCent (gezahltCent : Nat) (andereLieferartGewaehlt : Bool) (mehrkostenCent : Nat) : Option Nat :=
  if andereLieferartGewaehlt then (if mehrkostenCent ≤ gezahltCent then some (gezahltCent - mehrkostenCent) else none)
  else some gezahltCent

/-- § 14 Abs 1 Satz 2: Darf mit diesem Zahlungsmittel erstattet werden? Dasselbe immer; ein anderes nur, wenn es ausdrücklich vereinbart ist und dem Verbraucher keine Kosten entstehen.
    @key 20008847/p14/abs1/satz2 -/
def zahlungsmittelZulaessig (dasselbe ausdruecklichVereinbart keineKosten : Bool) : Bool :=
  dasselbe || (ausdruecklichVereinbart && keineKosten)

/-! ## § 14 Abs 4, 6, 7 und § 16 Abs 5: digitale Leistungen -/

/-- § 14 Abs 4: Der Unternehmer darf die weitere Nutzung unterbinden (`some true`); ohne Rücktritt sagt Abs 4 nichts.
    @key 20008847/p14/abs4 -/
def nutzungSperrbar (zurueckgetreten : Bool) : Option Bool := if zurueckgetreten then some true else none

/-- § 14 Abs 6: Darf der Unternehmer nicht personenbezogene Inhalte weiterverwenden? Nur in den vier Fällen; in einem davon sagt Abs 6 selbst nichts Weiteres (`none`).
    * @key 20008847/p14/abs6/satz1
    * @key 20008847/p14/abs6/z1
    * @key 20008847/p14/abs6/z2
    * @key 20008847/p14/abs6/z3
    * @key 20008847/p14/abs6/z4 -/
def inhalteVerwendbar (personenbezogen nurImZusammenhang nurNutzungDurchVerbraucher aggregiert gemeinsamErzeugtUndNutzbar : Bool) : Option Bool :=
  if personenbezogen then none
  else if nurImZusammenhang || nurNutzungDurchVerbraucher || aggregiert || gemeinsamErzeugtUndNutzbar then none
  else some false

/-- § 14 Abs 7: Muss der Unternehmer nicht personenbezogene Inhalte auf Verlangen herausgeben? Nicht in den Fällen des Abs 6 Z 1 bis 3 (Z 4 ist keine Ausnahme). Für personenbezogene Daten: DSGVO (`none`).
    @key 20008847/p14/abs7 -/
def herausgabePflicht (personenbezogen verlangt nurImZusammenhang nurNutzungDurchVerbraucher aggregiert : Bool) : Option Bool :=
  if personenbezogen then none
  else some (verlangt && !(nurImZusammenhang || nurNutzungDurchVerbraucher || aggregiert))

/-- § 16 Abs 5: Darf der Verbraucher die digitale Leistung noch nutzen oder weitergeben?
    @key 20008847/p16/abs5 -/
def weiterNutzungErlaubt (zurueckgetreten : Bool) : Option Bool := if zurueckgetreten then some false else none

/-- § 16 Abs 3: Für bereits erbrachte digitale Inhalte ohne körperlichen Datenträger keine Zahlungspflicht.
    @key 20008847/p16/abs3 -/
def digitaleInhalteZahlen (zurueckgetreten digitaleInhalteOhneTraeger : Bool) : Option Bool :=
  if zurueckgetreten && digitaleInhalteOhneTraeger then some false else none

/-! ## § 16 Abs 1 und 2: anteilige Zahlung -/

/-- § 16 Abs 1, 2: Muss der Verbraucher bei Dienstleistungen oder Energie- und Wasserlieferungen anteilig zahlen? Nur nach ausdrücklichem Verlangen (§ 10) und Beginn;
    nicht, wenn Information nach § 4 Abs 1 Z 8 und 10 fehlt. Fehlt nur eine der beiden, ist offen (Spannung oben).
    * @key 20008847/p16/abs1/satz1
    * @key 20008847/p16/abs2 -/
def anteilGeschuldet (l : Leistung) (verlangenErklaert begonnen informationZ8 informationZ10 : Bool) : Wertung :=
  if !(l != .andere && verlangenErklaert && begonnen) then .nein
  else if informationZ8 && informationZ10 then .ja
  else if !informationZ8 && !informationZ10 then .nein
  else .offen

/-- § 16 Abs 1: Höhe: verhältnismäßig zum Gesamtpreis; ist dieser überhöht, nach dem Marktwert der erbrachten Leistungen. `none` bei unmöglichem Anteil (Gesamtumfang 0 oder mehr erbracht als geschuldet).
    * @key 20008847/p16/abs1/satz1
    * @key 20008847/p16/abs1/satz2 -/
def anteilBetragCent (gesamtpreisCent erbracht gesamtumfang : Nat) (preisUeberhoeht : Bool) (marktwertErbrachtCent : Nat) : Option Rat :=
  if gesamtumfang = 0 ∨ gesamtumfang < erbracht then none
  else if preisUeberhoeht then some (marktwertErbrachtCent : Rat)
  else some (((gesamtpreisCent * erbracht : Nat) : Rat) / (gesamtumfang : Rat))

/-! ## § 15 Abs 5, § 16 Abs 4, § 17: Lasten und akzessorische Verträge -/

/-- Art des Vertrags, von dem zurückgetreten wird. -/
inductive Vertragsart where
  | ware
  | dienstOderVersorgung
  /-- Akzessorischer Vertrag (§ 17). -/
  | akzessorisch
  deriving DecidableEq, Repr

/-- Was der Unternehmer verlangt. -/
inductive Last where
  | ruecksendekosten
  | wertminderung
  | mehrkostenLieferart
  | anteiligerBetrag
  | sonstige
  deriving DecidableEq, Repr

/-- § 15 Abs 5, § 16 Abs 4, § 17 Satz 2: Darf diese Last auferlegt werden? Eine nicht genannte nie (`some false`); bei den genannten richtet es sich nach ihren eigenen Voraussetzungen (`none`).
    § 17 nennt die „in §§ 15 und 16 angeführten Zahlungen“; § 15 Abs 5 führt auch die Mehrkosten nach § 14 Abs 2 an.
    * @key 20008847/p15/abs5
    * @key 20008847/p16/abs4
    * @key 20008847/p17/t1/satz2 -/
def lastMoeglich (v : Vertragsart) (l : Last) : Option Bool :=
  match v, l with
  | .ware, .ruecksendekosten | .ware, .wertminderung | .ware, .mehrkostenLieferart => none
  | .dienstOderVersorgung, .anteiligerBetrag => none
  | .akzessorisch, .ruecksendekosten | .akzessorisch, .wertminderung | .akzessorisch, .anteiligerBetrag | .akzessorisch, .mehrkostenLieferart => none
  | _, _ => some false

/-- § 17 Satz 1: Gilt der Rücktritt auch für den zweiten Vertrag? Ja, wenn dieser akzessorisch ist (§ 3 Z 15); sonst sagt § 17 nichts.
    @key 20008847/p17/t1/satz1 -/
def giltAuchFuer (zurueckgetreten zusammenhang vomUnternehmer vomDrittenMitVereinbarung : Bool) : Option Bool :=
  if zurueckgetreten && Begriffe.akzessorisch zusammenhang vomUnternehmer vomDrittenMitVereinbarung then some true else none

/-- § 16 Abs 1, 2: Anteil eines Dienstleistungsvertrags über 1200,00 € nach 3 von 12 Monaten; überhöhter Preis: Marktwert; unmöglicher Anteil. -/
theorem fagg_anteil_beispiele :
    anteilBetragCent 120000 3 12 false 0 = some 30000 ∧ anteilBetragCent 120000 3 12 true 22000 = some 22000 ∧
    anteilBetragCent 120000 13 12 false 0 = none ∧ anteilBetragCent 120000 0 0 false 0 = none ∧ anteilBetragCent 120000 12 12 false 0 = some 120000 ∧
    anteilBetragCent 100 1 3 false 0 = some (100 / 3) ∧
    anteilGeschuldet .dienstleistung true true true true = .ja ∧ anteilGeschuldet .versorgung true true true true = .ja ∧
    anteilGeschuldet .andere true true true true = .nein ∧ anteilGeschuldet .dienstleistung false true true true = .nein ∧ anteilGeschuldet .dienstleistung true false true true = .nein ∧
    anteilGeschuldet .dienstleistung true true false false = .nein ∧ anteilGeschuldet .dienstleistung true true true false = .offen ∧ anteilGeschuldet .dienstleistung true true false true = .offen := by
  decide +kernel

/-- § 16 Abs 1: Bei angemessenem Preis und möglichem Anteil ist der Betrag das Verhältnis zum Gesamtpreis; beim vollen Umfang genau der Gesamtpreis. -/
theorem fagg_anteil_nie_ueber_preis (p g : Nat) (hg : 0 < g) : anteilBetragCent p g g false 0 = some (p : Rat) := by
  have h : ¬ (g = 0 ∨ g < g) := by omega
  have hg' : (g : Rat) ≠ 0 := by
    have : g ≠ 0 := by omega
    exact_mod_cast this
  unfold anteilBetragCent
  rw [ite_eq_right h, ite_eq_right (by decide)]
  refine congrArg some ?_
  rw [show ((p * g : Nat) : Rat) = (p : Rat) * (g : Rat) from by exact_mod_cast rfl, Rat.mul_div_cancel hg']

/-- §§ 15 bis 17: Welche Lasten überhaupt in Frage kommen. -/
theorem fagg_lasten :
    lastMoeglich .ware .sonstige = some false ∧ lastMoeglich .dienstOderVersorgung .ruecksendekosten = some false ∧ lastMoeglich .ware .anteiligerBetrag = some false ∧
    lastMoeglich .akzessorisch .sonstige = some false ∧ lastMoeglich .akzessorisch .mehrkostenLieferart = none ∧
    lastMoeglich .ware .ruecksendekosten = none ∧ lastMoeglich .ware .wertminderung = none ∧ lastMoeglich .ware .mehrkostenLieferart = none ∧
    lastMoeglich .dienstOderVersorgung .anteiligerBetrag = none ∧ lastMoeglich .akzessorisch .ruecksendekosten = none ∧ lastMoeglich .akzessorisch .wertminderung = none ∧
    lastMoeglich .akzessorisch .anteiligerBetrag = none ∧ lastMoeglich .dienstOderVersorgung .wertminderung = some false := by
  decide

/-- §§ 14, 16 Abs 3 und 5, 17: Erstattung, Zahlungsmittel, digitale Leistungen und akzessorischer Vertrag. -/
theorem fagg_folgen_beispiele :
    erstattungCent 12000 false 990 = some 12000 ∧ erstattungCent 12000 true 990 = some 11010 ∧ erstattungCent 500 true 990 = none ∧ erstattungCent 990 true 990 = some 0 ∧
    zahlungsmittelZulaessig true false false = true ∧ zahlungsmittelZulaessig false true true = true ∧ zahlungsmittelZulaessig false false true = false ∧ zahlungsmittelZulaessig false true false = false ∧
    nutzungSperrbar true = some true ∧ nutzungSperrbar false = none ∧
    inhalteVerwendbar false false false false false = some false ∧ inhalteVerwendbar false true false false false = none ∧ inhalteVerwendbar false false true false false = none ∧
    inhalteVerwendbar false false false true false = none ∧ inhalteVerwendbar false false false false true = none ∧ inhalteVerwendbar true false false false false = none ∧
    herausgabePflicht false true false false false = some true ∧ herausgabePflicht false false false false false = some false ∧
    herausgabePflicht false true true false false = some false ∧ herausgabePflicht false true false true false = some false ∧ herausgabePflicht false true false false true = some false ∧
    herausgabePflicht true true false false false = none ∧
    weiterNutzungErlaubt true = some false ∧ weiterNutzungErlaubt false = none ∧ digitaleInhalteZahlen true true = some false ∧ digitaleInhalteZahlen false true = none ∧ digitaleInhalteZahlen true false = none ∧
    giltAuchFuer true true true false = some true ∧ giltAuchFuer true true false true = some true ∧ giltAuchFuer false true true false = none ∧ giltAuchFuer true false true false = none := by
  decide

/-! Mutationsprüfung (`tools/mutiere.py`, 1. Jänner 2027): alle gültigen Mutanten getötet. -/

end AustrianLawLean.FAGG.Ruecktrittsfolgen
