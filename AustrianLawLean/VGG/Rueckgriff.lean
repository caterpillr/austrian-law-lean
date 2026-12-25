import AustrianLawLean.Grundlagen.Datum

/-!
# Rückgriff des gewährleistungspflichtigen Unternehmers (§ 933b ABGB)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Allgemeines bürgerliches Gesetzbuch (ABGB,
Gesetzesnummer `10001622`) § 933b (`NOR40237221`, seit 1. Jänner 2022). Eine Abfrage mit Stichtag 1. Jänner 2028
liefert dieselbe Dokumentnummer; eine kundgemachte künftige Fassung gibt es nicht. Der Rückgriff ergänzt die
Verbrauchergewährleistung des VGG (siehe `VGG.Frist`, `VGG.Behelfe`): Der Händler, der dem Verbraucher Gewähr geleistet hat, holt
sich seinen Aufwand bei seinem Vormann (Großhändler, Hersteller) zurück.

Zitate:
* **§ 933b Abs 1 ABGB:** „Hat ein Unternehmer einem Verbraucher Gewähr geleistet, so kann er von seinem Vormann, sofern
  auch dieser Unternehmer ist, auch nach Ablauf der Fristen des § 933 die Gewährleistung fordern. Dasselbe gilt für
  frühere Übergeber im Verhältnis zu ihren Vormännern, wenn sie selbst wegen der Gewährleistungsrechte des letzten
  Übernehmers ihrem Nachmann Gewähr geleistet haben. Der Anspruch ist mit den dem Übergeber aus dessen
  Gewährleistungspflicht entstandenen Nachteilen beschränkt.“
* **§ 933b Abs 2 ABGB:** „Hat der Übergeber durch Verbesserung oder Austausch Gewähr geleistet, so umfasst sein Anspruch
  nach Abs. 1 auch den Ersatz des ihm durch die Verbesserung oder den Austausch entstandenen Aufwands, sofern er
  unverzüglich nach Bekanntgabe des Mangels durch den Übernehmer seinen Vormann zur Herstellung des mangelfreien Zustands
  aufgefordert hat und der Vormann dieser Aufforderung nicht innerhalb einer angemessenen Frist nachgekommen ist.“
* **§ 933b Abs 3 ABGB:** „Ansprüche nach Abs. 1 verjähren drei Monate nach Erfüllung der eigenen Gewährleistungspflicht,
  spätestens aber fünf Jahre, nachdem der Rückgriffspflichtige seine Leistung erbracht hat. Die Verjährung wird durch eine
  Streitverkündigung für die Dauer des Rechtsstreits gehemmt.“
* **§ 933b Abs 4 ABGB:** „Eine Vereinbarung, mit der ein Anspruch nach Abs. 1 ausgeschlossen oder beschränkt wird, ist nur
  verbindlich, wenn sie im Einzelnen ausgehandelt worden ist und den Übergeber unter Berücksichtigung aller Umstände des
  Falles nicht gröblich benachteiligt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 25. 12. 2026, Justiz: `ris.py judikatur "ABGB § 933b"`, 2 Treffer, beide gelesen. Beide betreffen die Fassung vor
2022 (BGBl I 48/2001) und werden nicht in das Modell übernommen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0132537:** »§ 933b ABGB räumt dem Unternehmer, der einem Verbraucher Gewähr geleistet hat, keinen alle seine insofern getätigten Aufwendungen umfassenden Regressanspruch ein, sondern wahrt nur seinen eigenen Gewährleistungsanspruch gegenüber seinem Vormann trotz Fristablaufs.« Die geltende Fassung gibt in Abs 2 unter Voraussetzungen auch den Aufwand.
* **OGH RS0131099:** Zur absoluten Frist von fünf Jahren des früheren Abs 2 Satz 2: Sie beginne auch bei versteckten Mängeln mit der Übergabe der mangelhaften Sache an den Regressberechtigten.

## Befunde

* **Für den Rückgriff gelten eigene Fristen, nicht die des § 933 (Abs 1 und 3):** Das Modell prüft für den Anspruch nur die
  Verjährung nach Abs 3: drei Monate nach der Erfüllung der eigenen Gewährleistungspflicht, höchstens fünf Jahre nach der
  Leistung des Rückgriffspflichtigen (`verjaehrung_hoechstens_fuenf_jahre`, `verjaehrung_hoechstens_drei_monate`,
  `verjaehrung_beispiele_abs3`). Der Ablauf der 24 Monate des § 933 gegenüber dem Vormann kommt in `rueckgriffCent` nicht vor (Abs 1
  Satz 1 „auch nach Ablauf der Fristen des § 933“).
* **Den Aufwand bekommt der Händler nur, wenn er den Vormann sofort zur Abhilfe aufgefordert hat
  (`aufwand_nur_nach_aufforderung`).** Hat er einfach selbst repariert, bleiben ihm die Reparaturkosten.
* **In AGB kann man den Rückgriff nicht ausschließen (`agb_nie_verbindlich`):** Ein Ausschluss oder eine Beschränkung wirkt nur,
  wenn sie im Einzelnen ausgehandelt ist und den Übergeber nicht gröblich benachteiligt.
* **Ausgewiesen:** `aufwand_nur_nach_aufforderung`, `aufwand_erhoeht_anspruch` und `agb_nie_verbindlich` entfalten nur
  `rueckgriffCent` und `ausschlussVerbindlich`; `verjaehrung_hoechstens_fuenf_jahre` und `verjaehrung_hoechstens_drei_monate`
  sind die beiden Schranken aus `min`.
* **Auch frühere Übergeber der Kette haben den Anspruch, wenn sie wegen der Rechte des letzten Übernehmers selbst Gewähr geleistet haben
  (Abs 1 Satz 2, `fruehere_uebergeber_nur_nach_eigener_gewaehr`).**
* **Eine Streitverkündigung vor Ablauf hemmt die Verjährung für die Dauer des Rechtsstreits (Abs 3 Satz 2,
  `streitverkuendung_verlaengert`, `streitverkuendung_nach_ablauf_wirkungslos`).**

## Modellannahmen

* **Anspruchshöhe:** Das Modell trennt die „Nachteile“ des Abs 1 (Preisminderung, Rückerstattung, Schäden) vom Aufwand der
  Verbesserung oder des Austauschs (Abs 2); der Aufwand tritt hinzu, wenn Abs 2 erfüllt ist (Lesart des Wortlauts „umfasst …
  auch“).
* **Verjährung:** Beide Fristen laufen nebeneinander, die frühere gilt; die Monatsrechnung folgt § 902 Abs 2 ABGB
  (`Grundlagen.Datum.plusMonate`). Die Verschiebung eines auf einen freien Tag fallenden Endes ist nicht modelliert; die
  Tage sind rechnerisch.
* **Streitverkündigung:** Fortlaufshemmung: Das Ende rückt um die Dauer des Rechtsstreits ab der Streitverkündigung hinaus,
  wenn diese nicht nach dem Ende liegt (Lesart von ‚für die Dauer des Rechtsstreits gehemmt‘). Auch die Grenze von fünf Jahren
  wird gehemmt (der Satz steht nach beiden Fristen).
* **Zeitlich:** §§ 933 und 933b in dieser Fassung gelten für Verträge, die nach dem 31. Dezember 2021 geschlossen wurden
  (§ 1503 Abs 20 ABGB); ob das der Verbraucher- oder der Liefervertrag ist, sagt die Übergangsvorschrift nicht. Ältere Fälle
  sind nicht modelliert.

## Nicht modelliert

* Die Vorfrage, ob der Vormann Unternehmer ist und ob die Gewährleistung berechtigt war; die Höhe der Nachteile im Einzelnen.
* Ob die gesetzte Frist „angemessen“ und die Aufforderung „unverzüglich“ war (Eingaben).
* Die Nachteile je Glied der Kette, Zinsen; die Höchstgrenze des Abs 1 Satz 3 ist nur durch die Eingabe `nachteilCent`
  berücksichtigt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 933b ABGB (Rückgriff des Unternehmers gegen den Vormann: Anspruch, Aufwandsersatz, Verjährung, Ausschluss) | `aufwand_nur_nach_aufforderung`, `aufwand_erhoeht_anspruch`, `verjaehrung_hoechstens_fuenf_jahre`, `verjaehrung_hoechstens_drei_monate`, `agb_nie_verbindlich`

namespace AustrianLawLean.VGG.Rueckgriff

open AustrianLawLean.Grundlagen

/-- Rückgriffsanspruch des Übergebers in Cent (§ 933b Abs 1 und 2 ABGB): die Nachteile aus der Gewährleistung, dazu der
    Aufwand der Verbesserung oder des Austauschs, wenn der Übergeber durch Verbesserung oder Austausch Gewähr geleistet hat,
    unverzüglich nach Bekanntgabe des Mangels seinen Vormann zur Herstellung aufgefordert hat und der Vormann der Aufforderung
    nicht innerhalb einer angemessenen Frist nachgekommen ist. Ist der Vormann kein Unternehmer oder hat der Übergeber nicht
    als Unternehmer gegenüber einem Verbraucher geleistet, gibt es den Anspruch im Modell nicht (0). Das ist für den
    letzten Übergeber der Kette richtig (Abs 1 Satz 1); für frühere Übergeber siehe `kettenanspruch`. -/
def rueckgriffCent (vormannUnternehmer gewaehrAnVerbraucherGeleistet : Bool) (nachteilCent aufwandCent : Nat)
    (gewaehrDurchVerbesserungOderAustausch unverzueglichAufgefordert vormannNichtInFrist : Bool) : Nat :=
  if vormannUnternehmer && gewaehrAnVerbraucherGeleistet then
    nachteilCent +
      (if gewaehrDurchVerbesserungOderAustausch && unverzueglichAufgefordert && vormannNichtInFrist then aufwandCent else 0)
  else 0

/-- Ende der Verjährung des Rückgriffsanspruchs (§ 933b Abs 3 Satz 1): der frühere von zwei Tagen: drei Monate nach der
    Erfüllung der eigenen Gewährleistungspflicht und fünf Jahre nach der Leistung des Rückgriffspflichtigen. -/
def verjaehrungEndeTag (erfuellungDerEigenenGewaehrleistung leistungDesRueckgriffspflichtigen : Datum) : Nat :=
  min (Datum.plusMonate erfuellungDerEigenenGewaehrleistung 3).toTag
    (Datum.plusJahre leistungDesRueckgriffspflichtigen 5).toTag

/-- Ist der Rückgriff zum Tag `klage` (oder Geltendmachung) noch nicht verjährt? -/
def rechtzeitig (erfuellung leistung klage : Datum) : Bool :=
  decide (klage.toTag ≤ verjaehrungEndeTag erfuellung leistung)

/-- § 933b Abs 4: Ist ein Ausschluss oder eine Beschränkung des Rückgriffsanspruchs verbindlich? Nur wenn im Einzelnen
    ausgehandelt und den Übergeber nicht gröblich benachteiligend. -/
def ausschlussVerbindlich (imEinzelnenAusgehandelt groeblichBenachteiligend : Bool) : Bool :=
  imEinzelnenAusgehandelt && !groeblichBenachteiligend

/-- § 933b Abs 1 Satz 2: Ein früherer Übergeber kann von seinem Vormann, wenn dieser Unternehmer ist, die Gewährleistung auch
    nach Ablauf der Fristen fordern, wenn er selbst wegen der Gewährleistungsrechte des letzten Übernehmers seinem Nachmann Gewähr
    geleistet hat. -/
def kettenanspruch (vormannUnternehmer selbstGewaehrAnNachmannWegenLetztemUebernehmer : Bool) : Bool :=
  vormannUnternehmer && selbstGewaehrAnNachmannWegenLetztemUebernehmer

/-- Ende der Verjährung mit Streitverkündigung (§ 933b Abs 3 Satz 2): Liegt die Streitverkündigung nicht nach dem Ende, rückt
    dieses um die Dauer des Rechtsstreits ab der Streitverkündigung hinaus. -/
def verjaehrungEndeMitStreit (erfuellung leistung streitverkuendung streitende : Datum) : Nat :=
  let ende := verjaehrungEndeTag erfuellung leistung
  if streitverkuendung.toTag ≤ ende then ende + (streitende.toTag - streitverkuendung.toTag) else ende

/-! ## Sätze -/

/-- Befund (§ 933b Abs 1 Satz 2): Ein früherer Übergeber hat den Anspruch nicht, ohne selbst Gewähr geleistet zu haben. -/
theorem fruehere_uebergeber_nur_nach_eigener_gewaehr :
    kettenanspruch true false = false ∧ kettenanspruch true true = true ∧ kettenanspruch false true = false := by decide

/-- Befund (§ 933b Abs 3 Satz 2): Erfüllung am 20. Oktober 2027, Vormann geliefert am 30. Oktober 2026 (Ende 20. Jänner 2028);
    Streitverkündigung am 10. Jänner 2028, Rechtsstreit bis 10. März 2028: Ende 60 Tage später. -/
theorem streitverkuendung_verlaengert :
    verjaehrungEndeMitStreit ⟨2027, 10, 20⟩ ⟨2026, 10, 30⟩ ⟨2028, 1, 10⟩ ⟨2028, 3, 10⟩ =
      verjaehrungEndeTag ⟨2027, 10, 20⟩ ⟨2026, 10, 30⟩ + 60 := by decide

/-- Befund (§ 933b Abs 3 Satz 2): Eine Streitverkündigung nach Ablauf ändert nichts. -/
theorem streitverkuendung_nach_ablauf_wirkungslos :
    verjaehrungEndeMitStreit ⟨2027, 10, 20⟩ ⟨2026, 10, 30⟩ ⟨2028, 1, 21⟩ ⟨2028, 6, 1⟩ =
      verjaehrungEndeTag ⟨2027, 10, 20⟩ ⟨2026, 10, 30⟩ := by decide

/-- Befund (§ 933b Abs 2): Ohne unverzügliche Aufforderung oder wenn der Vormann rechtzeitig nachkommt, besteht der
    Aufwandsersatz nicht; der Anspruch umfasst dann nur die Nachteile. -/
theorem aufwand_nur_nach_aufforderung (n a : Nat) (v d : Bool) :
    rueckgriffCent true true n a d false v = n ∧ rueckgriffCent true true n a d true false = n := by
  simp [rueckgriffCent]

/-- Befund (§ 933b Abs 2): Sind die Voraussetzungen erfüllt, ist der Anspruch um den Aufwand höher, nie niedriger. -/
theorem aufwand_erhoeht_anspruch (n a : Nat) :
    rueckgriffCent true true n a true true true = n + a ∧
    rueckgriffCent true true n a true true true ≥ rueckgriffCent true true n a false true true := by
  simp [rueckgriffCent]

/-- Befund (§ 933b Abs 3): Die Verjährung endet nie nach fünf Jahren seit der Leistung des Rückgriffspflichtigen. -/
theorem verjaehrung_hoechstens_fuenf_jahre (e l : Datum) :
    verjaehrungEndeTag e l ≤ (Datum.plusJahre l 5).toTag :=
  Nat.min_le_right _ _

/-- Befund (§ 933b Abs 3): Die Verjährung endet nie nach drei Monaten seit der Erfüllung der eigenen
    Gewährleistungspflicht. -/
theorem verjaehrung_hoechstens_drei_monate (e l : Datum) :
    verjaehrungEndeTag e l ≤ (Datum.plusMonate e 3).toTag :=
  Nat.min_le_left _ _

/-- Befund (§ 933b Abs 4): Eine Klausel in AGB (nicht im Einzelnen ausgehandelt) ist nie verbindlich. -/
theorem agb_nie_verbindlich (g : Bool) : ausschlussVerbindlich false g = false := by
  simp [ausschlussVerbindlich]

/-- Befund (§ 933b Abs 3): Zwei Beispiele für die frühere der beiden Grenzen. Lieferte der Großhändler am 30. Oktober 2026
    und erfüllte der Händler seine Gewährleistung am 20. Oktober 2028, endet die Verjährung am 20. Jänner 2029 (drei
    Monate nach der Erfüllung; die Fünfjahresgrenze wäre der 30. Oktober 2031). Lieferte der Großhändler schon am 1. Jänner
    2020, gilt die Fünfjahresgrenze (1. Jänner 2025): der Anspruch ist dann schon verjährt, bevor der Händler erfüllt hat. -/
theorem verjaehrung_beispiele_abs3 :
    verjaehrungEndeTag ⟨2028, 10, 20⟩ ⟨2026, 10, 30⟩ = (Datum.mk 2029 1 20).toTag ∧
    verjaehrungEndeTag ⟨2028, 10, 20⟩ ⟨2020, 1, 1⟩ = (Datum.mk 2025 1 1).toTag := by
  decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beträge: Nachteil 150 Euro (Preisminderung), Aufwand 210 Euro: mit Aufforderung 360 Euro, ohne Aufforderung 150 Euro;
    kein Rückgriff, wenn der Vormann kein Unternehmer ist. -/
theorem beispiele_betraege :
    rueckgriffCent true true 15000 21000 true true true = 36000 ∧
    rueckgriffCent true true 15000 21000 true false true = 15000 ∧
    rueckgriffCent true true 15000 21000 false true true = 15000 ∧
    rueckgriffCent false true 15000 21000 true true true = 0 := by
  decide

/-- Rechtzeitigkeit: Erfüllung am 20. Oktober 2027, Leistung des Vormanns am 30. Oktober 2026: Verjährung am
    20. Jänner 2028; Klage am 20. Jänner 2028 rechtzeitig, am 21. Jänner 2028 nicht. Verbindlichkeit des Ausschlusses:
    nur ausgehandelt und nicht gröblich benachteiligend. -/
theorem beispiele_verjaehrung :
    rechtzeitig ⟨2027, 10, 20⟩ ⟨2026, 10, 30⟩ ⟨2028, 1, 20⟩ = true ∧
    rechtzeitig ⟨2027, 10, 20⟩ ⟨2026, 10, 30⟩ ⟨2028, 1, 21⟩ = false ∧
    ausschlussVerbindlich true false = true ∧ ausschlussVerbindlich true true = false ∧
    ausschlussVerbindlich false false = false := by
  decide

/-- Befund (§ 933b Abs 3 Satz 2): Eine Streitverkündigung am letzten Tag der Frist (hier 20. Jänner 2028) hemmt noch. -/
theorem streitverkuendung_am_letzten_tag :
    verjaehrungEndeMitStreit ⟨2027, 10, 20⟩ ⟨2026, 10, 30⟩ ⟨2028, 1, 20⟩ ⟨2028, 1, 30⟩ =
      verjaehrungEndeTag ⟨2027, 10, 20⟩ ⟨2026, 10, 30⟩ + 10 := by decide

end AustrianLawLean.VGG.Rueckgriff
