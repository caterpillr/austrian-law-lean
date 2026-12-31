import AustrianLawLean.EStG.Wertpapiere

/-!
# Wegzug und Depotübertrag: Grundzüge (§ 27 Abs 6 Z 1 und 2, § 27a Abs 3 Z 2 lit b EStG 1988)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. EStG 1988 § 27 (`NOR40282696`), § 27a
(`NOR40263362`).
Zitate ohne Änderungsvermerk wurden am 5. Dezember 2026 gelesen, damals: § 27 `NOR40278425`.

Diese Datei legt nur die **Grundzüge** an (Tatbestand und Wert). Die Wegzugsbesteuerung im
Einzelnen (Nichtfestsetzung und Ratenzahlung bei EU und EWR, § 6 Z 6, Krypto, Nachweispflicht) kommt
in AP 88, das hier anschließt: `Ausscheiden`, `istVeraeusserung`, `wert`, `neueAnschaffungskosten`
sind die benannten Einstiegspunkte.

Zitate:
* **§ 27 Abs 6 Z 1 EStG** (gekürzt): „Als Veräußerung im Sinne der Abs. 3 und 4 gelten auch: 1. Umstände,
  die zu einer Einschränkung des Besteuerungsrechtes der Republik Österreich im Verhältnis zu anderen
  Staaten hinsichtlich eines Wirtschaftsgutes im Sinne des Abs. 3, eines Derivates im Sinne des Abs. 4
  oder einer Kryptowährung im Sinne des Abs. 4a führen.“
* **§ 27 Abs 6 Z 1 lit a Satz 1 EStG:** „Bei Wegzug einer natürlichen Person in einen EU/EWR-Staat ist
  auf Antrag über die dadurch entstandene Abgabenschuld im Abgabenbescheid nur abzusprechen, die
  Abgabenschuld jedoch bis zur tatsächlichen Veräußerung des Wirtschaftsgutes oder Derivates nicht
  festzusetzen.“
* **§ 27 Abs 6 Z 2 EStG** (Anfang): „Die Entnahme und das sonstige Ausscheiden aus dem Depot. Sofern
  nicht Z 1 anzuwenden ist, liegt in folgenden Fällen keine Veräußerung vor: – Bei der Übertragung auf
  ein anderes Depot desselben Steuerpflichtigen bei derselben depotführenden Stelle. – Bei der
  Übertragung von einer inländischen depotführenden Stelle auf ein Depot desselben Steuerpflichtigen bei
  einer anderen inländischen depotführenden Stelle, wenn der Steuerpflichtige die übertragende
  depotführende Stelle beauftragt, der übernehmenden depotführenden Stelle die Anschaffungskosten
  mitzuteilen.“
* **§ 27 Abs 6 Z 2 EStG** (unentgeltliche Übertragung, gekürzt): „– Bei der unentgeltlichen Übertragung
  von einer inländischen depotführenden Stelle auf das Depot eines anderen Steuerpflichtigen, wenn – der
  depotführenden Stelle anhand geeigneter Unterlagen (insbesondere Notariatsakt, Einantwortungsbeschluss,
  Schenkungsmeldung) die unentgeltliche Übertragung nachgewiesen wird, oder – der Steuerpflichtige die
  depotführende Stelle beauftragt, dem zuständigen Finanzamt innerhalb eines Monats seinen Namen und seine
  Steuer- oder Sozialversicherungsnummer, die übertragenen Wirtschaftsgüter, deren Anschaffungskosten und
  gegebenenfalls jene Stelle mitzuteilen, auf die die Übertragung erfolgt.“
* **§ 27a Abs 3 Z 2 lit b Satz 1 EStG:** „im Falle der Einschränkung des Besteuerungsrechts (§ 27 Abs.
  6 Z 1) sowie im Falle der Entnahme oder des sonstigen Ausscheidens aus dem Depot (§ 27 Abs. 6 Z 2) der
  Unterschiedsbetrag zwischen dem gemeinen Wert zum Zeitpunkt des Eintritts der Umstände, die zur
  Einschränkung des Besteuerungsrechts führen, bzw. der Entnahme oder des sonstigen Ausscheidens, und den
  Anschaffungskosten.“
* **§ 27 Abs 6 Z 1 lit e Satz 1 EStG:** „Im Falle der Entstehung des Besteuerungsrechts der Republik
  Österreich im Verhältnis zu anderen Staaten gilt der gemeine Wert als Anschaffungskosten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** **EStR 2000 Rz 6153** (BMF-Findok, Fassung 24 ab 21. 4. 2026, GZ 2026-0.265.879; Abschnitt 20.2.2.4.6, Kapitelfassung ab 14. 5. 2019; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/estr-2000/rz-6153`; Quelle: Bundesministerium für Finanzen, Findok): „Der Steuerpflicht unterliegt der Wertzuwachs der Wirtschaftsgüter und Derivate während der Dauer der inländischen Ansässigkeit (inklusive allfälliger Stückzinsen).“ Und: „Es ist dies der Unterschiedsbetrag zwischen dem gemeinen Wert zum Zeitpunkt der Einschränkung des Besteuerungsrechts (inklusive allfälliger Stückzinsen) und den Anschaffungskosten (§ 27a Abs. 3 Z 2 lit. b EStG 1988).“ Verhältnis zum modellierten Gesetz (§ 27a Abs 3 Z 2 lit b Satz 1 und § 27 Abs 6 Z 1 lit e Satz 1 EStG 1988, `NOR40263362`, `NOR40278425`): **deckt** den Wert als Unterschied zwischen gemeinem Wert und Anschaffungskosten (`wert`, `einkuenfte`) und den gemeinen Wert als Anschaffungskosten bei Zuzug (`neueAnschaffungskosten`). Die Randzahl **ergänzt** die Einbeziehung allfälliger Stückzinsen, die das Modell nicht kennt (**offen**).

## Rechtsprechung

Abfrage: `ris.py judikatur "EStG 1988 §27 Abs3" --gericht Vwgh` (siehe `EStG/Wertpapiere`).
* **VwGH Ro 2020/15/0016 (RS J03, ECLI:AT:VWGH:2020:RO2020150016.J03)**, im Wortlaut: »Als steuerpflichtiges
  Realisieren der Veräußerung gleichgestellt ist die Entnahme […] oder das sonstige Ausscheiden der
  Wertpapiere aus dem Depot. Die Übertragung auf ein anderes Depot desselben Steuerpflichtigen bei
  derselben depotführenden Stelle gilt aber nicht als Veräußerung.«
* **VwGH Ro 2020/15/0016 (RS J05, ECLI:AT:VWGH:2020:RO2020150016.J05)**, im Wortlaut: »[…] setzt § 27
  Abs. 6 Z 2 EStG 1988 betreffend die Ausnahme von der Veräußerungsfiktion (bei Entnahme oder
  Ausscheiden aus dem Depot) das Weiterbestehen der Steuerpflicht voraus.«

## Befunde

* **Ein Depotübertrag zu einer anderen Bank ist nur dann keine Veräußerung, wenn der Auftrag zur Mitteilung
  erteilt wird (`uebertrag_ohne_auftrag_ist_veraeusserung`)**; innerhalb derselben Bank nie
  (`gleiche_bank_nie_veraeusserung`). Ohne Auftrag gilt der Übertrag als Entnahme, und der Gewinn
  (gemeiner Wert minus Anschaffungskosten) wird besteuert (`entnahme_einkuenfte`).
* **Der Wegzug in einen anderen Staat ist eine Veräußerung, gleich ob Gewinn oder Verlust anfällt
  (`wegzug_ist_veraeusserung`)**; Wert ist der gemeine Wert minus Anschaffungskosten. Bei Wegzug in einen
  EU/EWR-Staat kann auf Antrag die Festsetzung unterbleiben (`wegzug_eu_antrag_nicht_festgesetzt`),
  die Einzelheiten stehen in AP 88.
* **Nach dem Wegzug oder der Übertragung eintretende Wertminderungen** werden bei nicht festgesetzter
  Schuld höchstens im Umfang der Bemessungsgrundlage berücksichtigt (§ 27a Abs 3 Z 2 lit b Satz 2): Das
  Modell kennt die Obergrenze nur als `min`, die Voraussetzung (nicht in einem anderen Staat berücksichtigt)
  ist Parameter.
* **Nach einem steuerpflichtigen Ausscheiden gilt im Modell der gemeine Wert als neuer Ausgangswert, bei
  nicht festgesetzter Schuld bleiben die ursprünglichen Kosten (`nicht_festgesetzt_kosten_bleiben`)**:
  Das ist **Annahme**, angelehnt an Z 1 lit e (dort nur für die Entstehung des Besteuerungsrechts und
  den Wiedereintritt geregelt), kein Wortlaut für Entnahme und Drittstaatswegzug.
* **Bei Altbestand (steuerfrei nach § 124b Z 185) gibt es im Modell keine Einkünfte aus Wegzug oder
  Entnahme (`altbestand_kein_wegzugstatbestand`)**. **Anwendung** (nicht im Wortlaut): Die Z 1 und Z 2
  des § 27 Abs 6 verweisen auf Veräußerungen „im Sinne der Abs. 3 und 4“; Altbestand fällt nach
  Z 185 nicht unter diese Absätze.

## Nicht modelliert

* Alles aus AP 88: Nichtfestsetzung und Wiedereintritt, Nachweispflicht über 100 000 Euro,
  Ratenzahlung, § 6 Z 6 lit c und d, Rückwirkungsregeln, Wegzug nicht natürlicher Personen.
* Weitere Ausnahmen der Z 2 (Auslandsdepots, Umgründungen, Erbschaft), Mitteilung an das Finanzamt
  innerhalb eines Monats; im Modell reicht `meldungErfolgt`.
* Unentgeltliche Übertragung an eine in der EU/EWR ansässige Person (Z 1 lit a Satz 2, ebenfalls
  Nichtfestsetzung auf Antrag), Abzug nachgewiesener Wertsteigerungen im EU/EWR-Raum (lit e letzter Satz).
* Z 3 (Untergang von Anteilen bei Liquidation), Z 4 (Dividendenscheine), Z 5 (Stückzinsen).
* Bestimmung des gemeinen Werts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 27 Abs 6 Z 1 und 2, § 27a Abs 3 Z 2 lit b EStG, VwGH Ro 2020/15/0016 | `wegzug_ist_veraeusserung`, `uebertrag_ohne_auftrag_ist_veraeusserung`, `neue_kosten_neutral`

namespace AustrianLawLean.EStG.Wegzug

open Altbestand

/-- Wie ein Wertpapier das Depot oder den Zugriff Österreichs verlässt (§ 27 Abs 6 Z 1 und 2). -/
inductive Ausscheiden where
  /-- Z 1: Umstand, der das Besteuerungsrecht Österreichs einschränkt, etwa der Wegzug. `euEwr`: lit a greift
      (natürliche Person, Wegzug oder unentgeltliche Übertragung in einen EU/EWR-Staat, siehe
      `WegzugFolgen.Anlass.ausscheiden`); nur dann ist Nichtfestsetzung auf Antrag möglich. -/
  | wegzug (euEwr : Bool)
  /-- Z 2 erster Teilstrich: Übertrag auf ein anderes Depot desselben Steuerpflichtigen bei derselben
      depotführenden Stelle. -/
  | gleicheBank
  /-- Z 2 zweiter Teilstrich: Übertrag von einer inländischen Stelle auf eine andere inländische;
      `meldungErfolgt`: der Steuerpflichtige hat die Mitteilung der Anschaffungskosten beauftragt. -/
  | inlandZuInland (meldungErfolgt : Bool)
  /-- Z 2, unentgeltliche Übertragung an einen anderen Steuerpflichtigen (Schenkung, Erbe);
      `nachweisOderAuftrag`: Nachweis der Unentgeltlichkeit oder Auftrag zur Mitteilung. -/
  | unentgeltlich (nachweisOderAuftrag : Bool)
  /-- Z 2 erster Satz: Entnahme oder sonstiges Ausscheiden aus dem Depot ohne eine der Ausnahmen. -/
  | entnahme
  deriving DecidableEq, Repr

/-- § 27 Abs 6: Gilt das Ausscheiden als Veräußerung? Z 1 geht vor (Wegzug immer), die Ausnahmen der
    Z 2 greifen nur mit der geforderten Mitteilung bzw. dem Nachweis. -/
def istVeraeusserung : Ausscheiden → Bool
  | .wegzug _ => true
  | .gleicheBank => false
  | .inlandZuInland m => !m
  | .unentgeltlich m => !m
  | .entnahme => true

/-- § 27a Abs 3 Z 2 lit b Satz 1: Wert der Veräußerung ist der Unterschiedsbetrag zwischen dem
    gemeinen Wert (Cent) und den Anschaffungskosten (Cent). -/
def wert (gemeinerWert ak : Nat) : Int := (gemeinerWert : Int) - ak

/-- Einkünfte (Cent) aus dem Ausscheiden: bei einer Veräußerung im Sinn von § 27 Abs 6 der Wert nach
    `wert`, sonst null (die Übertragung wird nicht erfasst, die Anschaffungskosten werden
    fortgeführt). -/
def einkuenfte (a : Ausscheiden) (gemeinerWert ak : Nat) : Int :=
  if istVeraeusserung a then wert gemeinerWert ak else 0

/-- Einkünfte mit Berücksichtigung des Altbestands: nur Neubestand ist Veräußerungsgegenstand im Sinn
    von § 27 Abs 3 und 4 (Anwendung, siehe Dateikopf); steuerfreier Altbestand hat keine. `none`: Das
    Modell rechnet es nicht aus (alte Spekulationsfrist, Forderungswertpapiere nach altem Recht). -/
def einkuenfteBeiBehandlung (b : Behandlung) (a : Ausscheiden) (gemeinerWert ak : Nat) : Option Int :=
  match b with
  | .kapitalvermoegen => some (einkuenfte a gemeinerWert ak)
  | .steuerfreiAltbestand => some 0
  | .spekulationsgeschaeftAlt => none
  | .altForderungswertpapier => none

/-- Nichtfestsetzung (Z 1 lit a): auf Antrag, wenn lit a greift (`wegzug true`). Die Unterscheidung nach Anlass
    (Wegzug, unentgeltliche Übertragung, sonstige Umstände) und Rechtsform leistet `WegzugFolgen.Anlass.ausscheiden`,
    das lit a als Argument von `wegzug` bildet; `WegzugFolgen.abgabenschuld` beruht auf dieser Funktion
    (`nichtfestsetzung_iff`). -/
def nichtFestgesetzt (a : Ausscheiden) (antrag : Bool) : Bool :=
  match a with
  | .wegzug true => antrag
  | _ => false

/-- Anschaffungskosten nach dem Ausscheiden (Annahme des Modells, angelehnt an § 27 Abs 6 Z 1 lit e):
    Wurde das Ausscheiden als Veräußerung zum gemeinen Wert besteuert, ist der gemeine Wert der neue
    Ausgangswert; sonst gelten die bisherigen Kosten fort. Bei nicht festgesetzter Schuld bleiben die
    ursprünglichen Anschaffungskosten maßgeblich (lit e Satz 2, „höchstens aber die gemeinen Werte“; im
    Modell vereinfacht: die ursprünglichen Kosten, weil die Schuld erst bei der tatsächlichen
    Veräußerung festgesetzt wird). -/
def neueAnschaffungskosten (a : Ausscheiden) (antrag : Bool) (gemeinerWert ak : Nat) : Nat :=
  if nichtFestgesetzt a antrag then ak
  else if istVeraeusserung a then gemeinerWert else ak

/-- § 27a Abs 3 Z 2 lit b Satz 2: Eine später eingetretene Wertminderung wird bei nicht festgesetzter
    Schuld höchstens im Umfang der Bemessungsgrundlage berücksichtigt (`wertminderung`,
    `bemessung` in Cent). -/
def beruecksichtigteWertminderung (wertminderung bemessung : Nat) : Nat := min wertminderung bemessung

/-! ## Sätze -/

/-- Innerhalb derselben Bank ist ein Übertrag nie eine Veräußerung. -/
theorem gleiche_bank_nie_veraeusserung : istVeraeusserung .gleicheBank = false := rfl

/-- Der Wegzug ist immer eine Veräußerung, in einen EU/EWR-Staat und anderswohin. -/
theorem wegzug_ist_veraeusserung (e : Bool) : istVeraeusserung (.wegzug e) = true := rfl

/-- Übertrag zu einer anderen inländischen Bank: mit Auftrag keine Veräußerung, ohne Auftrag schon. -/
theorem uebertrag_ohne_auftrag_ist_veraeusserung :
    istVeraeusserung (.inlandZuInland true) = false ∧
    istVeraeusserung (.inlandZuInland false) = true := by decide

/-- Entnahme: gemeiner Wert 1 500 Euro, Anschaffungskosten 1 000 Euro: 500 Euro Einkünfte; mit
    Übertrag und Auftrag keine. -/
theorem entnahme_einkuenfte :
    einkuenfte .entnahme 150000 100000 = 50000 ∧
    einkuenfte (.inlandZuInland false) 150000 100000 = 50000 ∧
    einkuenfte (.inlandZuInland true) 150000 100000 = 0 ∧
    einkuenfte (.wegzug false) 80000 100000 = -20000 := by decide

/-- Wer auf Antrag in den EU/EWR-Raum zieht, hat keine festgesetzte Schuld; in einen Drittstaat oder
    ohne Antrag schon. -/
theorem wegzug_eu_antrag_nicht_festgesetzt :
    nichtFestgesetzt (.wegzug true) true = true ∧ nichtFestgesetzt (.wegzug true) false = false ∧
    nichtFestgesetzt (.wegzug false) true = false := by decide

/-- Altbestand: keine Einkünfte aus Wegzug oder Entnahme. -/
theorem altbestand_kein_wegzugstatbestand (a : Ausscheiden) (w ak : Nat) :
    einkuenfteBeiBehandlung .steuerfreiAltbestand a w ak = some 0 := rfl

/-- Nach der Besteuerung des Ausscheidens sind die Anschaffungskosten der gemeine Wert; die Fortführung
    ändert die Einkünfte aus dem Ausscheiden nicht (Veräußerung zum selben Wert ergibt null). -/
theorem neue_kosten_neutral (a : Ausscheiden) (antrag : Bool) (w ak : Nat)
    (h : istVeraeusserung a = true) (hn : nichtFestgesetzt a antrag = false) :
    wert w (neueAnschaffungskosten a antrag w ak) = 0 := by
  simp [neueAnschaffungskosten, h, hn, wert]

/-- Bei nicht festgesetzter Schuld (EU/EWR-Wegzug auf Antrag) bleiben die ursprünglichen Kosten. -/
theorem nicht_festgesetzt_kosten_bleiben (w ak : Nat) :
    neueAnschaffungskosten (.wegzug true) true w ak = ak := by
  simp [neueAnschaffungskosten, nichtFestgesetzt]

/-- Wird nicht veräußert, bleiben die Anschaffungskosten erhalten. -/
theorem uebertrag_fuehrt_kosten_fort (a : Ausscheiden) (antrag : Bool) (w ak : Nat)
    (h : istVeraeusserung a = false) : neueAnschaffungskosten a antrag w ak = ak := by
  simp [neueAnschaffungskosten, h]

/-- Die Wertminderung wird nie über die Bemessungsgrundlage hinaus berücksichtigt. -/
theorem wertminderung_gedeckelt (w b : Nat) : beruecksichtigteWertminderung w b ≤ b :=
  Nat.min_le_right _ _

end AustrianLawLean.EStG.Wegzug
