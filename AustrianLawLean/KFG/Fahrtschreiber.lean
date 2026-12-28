import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fahrtschreiber und Fahrerkarte (§ 102 Abs 1a, 1b, §§ 102a bis 102d, § 103 Abs 4, § 103b KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 102 (`NOR40279609`), § 102a (`NOR40277045`), § 102b (`NOR40277046`), § 102c (`NOR40227860`), § 102d (`NOR40277047`), § 103 (`NOR40253991`), § 103b (`NOR40277048`).

* **Wer:** Lenker von Bussen und von Lastwagen mit mehr als 3.500 kg Eigengewicht müssen den Fahrtschreiber verwenden. In Fahrzeugen mit digitalem Kontrollgerät brauchen sie eine Fahrerkarte.
* **Mitführen:** die Aufzeichnungen des laufenden Tages und der 56 Tage davor. Bis 30. Dezember 2024 waren es 28 Tage.
* **Abgelaufene Fahrerkarte:** noch mindestens 56 Tage mitführen.
* **Fahrerkarte:** Man darf sie auch beantragen, während der Führerschein entzogen ist. Weitergeben darf man sie nie.
* **Unternehmen:** Schaublätter und Daten zwei Jahre lang aufbewahren.
* **Seit wann:** § 102 gilt in dieser Fassung seit 1. Oktober 2026, §§ 102a, 102b, 102d und 103b seit 24. April 2026, § 102c seit 16. Dezember 2020, § 103 seit 1. März 2024. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §102a` 2 Treffer, OGH `KFG 1967 §102a` 1 Treffer, alle gelesen.

* **VwGH Ra 2017/02/0222, 1. 2. 2018** (`ECLI:AT:VWGH:2018:RA2017020222.L01`): Wer Ausdrucke oder Aufzeichnungen nicht vorlegt, begeht die Tat bei der Kontrolle. Für welche Tage sie fehlen, ist dafür egal.
* **VwGH Ra 2017/02/0247, 11. 5. 2018** (`ECLI:AT:VWGH:2018:RA2017020247.L03`): Zeiten außerhalb des Fahrzeugs nicht einzutragen, ist ein Dauerdelikt.
* **OGH 9 ObA 92/06d, 18. 10. 2006** (RS0121359): Die Fahrerkarte dient auch dem Arbeitgeber. Er muss ihre Kosten vorschießen oder anteilig ersetzen.

## Zweifel

* **Anteil des Arbeitgebers:** Der OGH sagt »zu bevorschussen bzw anteilig zu ersetzen«. Wie hoch der Anteil ist, ist hier offen.

## Nicht modelliert

* @nicht-modelliert 10011384/p102/abs1a/satz2: ein Schaublatt je Person und Einsatzzeit.
* @nicht-modelliert 10011384/p102/abs1a/satz6: Bestätigung über die Kontrolle.
* @nicht-modelliert 10011384/p102/abs1a/satz8: Fahrten in das Vereinigte Königreich.
* @nicht-modelliert 10011384/p102/abs1b: Daten bei der Kontrolle.
* @nicht-modelliert 10011384/p102a/abs1/satz4: Unterlagen zum Antrag.
* @nicht-modelliert 10011384/p102a/abs1/satz5: Kostenersatz.
* @nicht-modelliert 10011384/p102a/abs1/satz6: Gebührenbefreiung.
* @nicht-modelliert 10011384/p102a/abs2: Prüfung des Antrags.
* @nicht-modelliert 10011384/p102a/abs3/satz1: Eintragung abgelehnter Anträge.
* @nicht-modelliert 10011384/p102a/abs3/satz2: Gründe der Ablehnung.
* @nicht-modelliert 10011384/p102a/abs3/satz4: Vermerk im Register.
* @nicht-modelliert 10011384/p102a/abs3/satz6: Eintragung der Einziehung.
* @nicht-modelliert 10011384/p102a/abs4/satz4: Bestätigung über die Kontrolle.
* @nicht-modelliert 10011384/p102a/abs4/satz6: Fahrten in das Vereinigte Königreich.
* @nicht-modelliert 10011384/p102a/abs4a: Daten bei der Kontrolle.
* @nicht-modelliert 10011384/p102a/abs8/satz1: Eingabe der Tätigkeiten vor der Fahrt.
* @nicht-modelliert 10011384/p102a/abs9: Verordnung zur Fahrerkarte.
* @nicht-modelliert 10011384/p102b/abs1: Register für Kontrollgerätekarten.
* @nicht-modelliert 10011384/p102b/abs2: Übermittlung an das Register.
* @nicht-modelliert 10011384/p102b/abs3: Inhalt des Registers.
* @nicht-modelliert 10011384/p102b/abs4: Zugriff auf das Register.
* @nicht-modelliert 10011384/p102b/abs6: Auskünfte aus dem Register.
* @nicht-modelliert 10011384/p102b/abs6a: Auskünfte über Karten anderer Staaten.
* @nicht-modelliert 10011384/p102b/abs7: Verarbeitung der Daten.
* @nicht-modelliert 10011384/p102c: Zertifizierungsstelle.
* @nicht-modelliert 10011384/p102d/abs1: Ermächtigung von Ausgabestellen.
* @nicht-modelliert 10011384/p102d/abs2/satz1: Voraussetzungen der Ermächtigung.
* @nicht-modelliert 10011384/p102d/abs2/z1: Tätigkeit im Verkehrsbereich.
* @nicht-modelliert 10011384/p102d/abs2/z2: Erfahrung mit Dokumenten.
* @nicht-modelliert 10011384/p102d/abs2/z3: geschultes Personal.
* @nicht-modelliert 10011384/p102d/abs2/z4: technische Ausstattung.
* @nicht-modelliert 10011384/p102d/abs2/z5: Niederlassungen.
* @nicht-modelliert 10011384/p102d/abs2/z6: dauerhafte Erfüllung.
* @nicht-modelliert 10011384/p102d/abs2/s1/satz1: Abgabe von 500 Euro für die Ermächtigung.
* @nicht-modelliert 10011384/p102d/abs2/s1/satz2: Meldung von Änderungen.
* @nicht-modelliert 10011384/p102d/abs3: Pflichten der Ausgabestellen.
* @nicht-modelliert 10011384/p102d/abs4: Aufsicht.
* @nicht-modelliert 10011384/p102d/abs5: Widerruf.
* @nicht-modelliert 10011384/p102d/abs6/satz1: Zurücklegung der Ermächtigung.
* @nicht-modelliert 10011384/p102d/abs7: abgelehnte Anträge.
* @nicht-modelliert 10011384/p102d/abs9: Abrechnung der Kostenersätze.
* @nicht-modelliert 10011384/p103/abs4/satz2: Eintragungen in die Schaublätter.
* @nicht-modelliert 10011384/p103/abs4/satz7: Abs 5 ist aufgehoben.
* @nicht-modelliert 10011384/p103b/abs1/satz2: mehrere Unternehmenskarten.
* @nicht-modelliert 10011384/p103b/abs1/satz3: Unterlagen zum Antrag.
* @nicht-modelliert 10011384/p103b/abs1/satz4: Kostenersatz.
* @nicht-modelliert 10011384/p103b/abs1/satz5: Gebührenbefreiung.
* @nicht-modelliert 10011384/p103b/abs2: Prüfung des Antrags.
* @nicht-modelliert 10011384/p103b/abs3: Register, Einziehung und Verlust der Unternehmenskarte.
* @nicht-modelliert 10011384/p103b/abs4: Gebrauch der Unternehmenskarte.
* @nicht-modelliert 10011384/p103b/abs5: Verordnung zur Unternehmenskarte.
* Lenk- und Ruhezeiten nach der Verordnung (EG) 561/2006.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 102 Abs 1a, §§ 102a bis 102d, § 103 Abs 4, § 103b KFG: Fahrtschreiber, Fahrerkarte beantragen und mitführen, 56 Tage, Unternehmenskarte, Aufbewahrung zwei Jahre | `fahrtschreiber_sechsundfuenfzig_tage`, `fahrerkarte_trotz_entzug`, `schaublaetter_zwei_jahre`

namespace AustrianLawLean.KFG.Fahrtschreiber

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

inductive Fahrzeug where
  /-- Lastkraftwagen oder Sattelzugfahrzeug mit seinem Eigengewicht in Kilogramm. -/
  | lastwagen (eigengewicht : Nat)
  | bus
  | anderes
  deriving DecidableEq, Repr

/-- Was eingebaut ist. -/
inductive Geraet where
  | analog
  | digital
  deriving DecidableEq, Repr

/-- § 102 Abs 1a Satz 1, § 103 Abs 4 Satz 1: Muss der Fahrtschreiber auf der Fahrt laufen? Der Lenker muss ihn verwenden, der Zulassungsbesitzer betriebsbereit halten. Mit digitalem Gerät gilt § 102a für jedes Fahrzeug.
    * @key 10011384/p102/abs1a/satz1
    * @key 10011384/p102/abs1a/satz7
    * @key 10011384/p102a/abs4/satz1
    * @key 10011384/p102a/abs4/satz2
    * @key 10011384/p103/abs4/satz1 -/
def fahrtschreiberpflicht (f : Fahrzeug) (g : Geraet) : Bool :=
  g == .digital || match f with
    | .lastwagen kg => decide (3500 < kg)
    | .bus => true
    | .anderes => false

/-- § 102 Abs 1a Satz 3, § 102a Abs 4 und 7: So viele Tage zurück muss man Aufzeichnungen mitführen. -/
def tageZurueck (heute : Datum) : Nat := if Datum.lt heute ⟨2024, 12, 31⟩ then 28 else 56

/-- § 102 Abs 1a Satz 3 und 5, § 102a Abs 4 Satz 3: Muss der Lenker die Aufzeichnungen dieses Tages heute mitführen und der Polizei geben?
    * @key 10011384/p102/abs1a/satz3
    * @key 10011384/p102/abs1a/satz5
    * @key 10011384/p102a/abs4/satz3 -/
def tagMitfuehren (tag heute : Datum) : Bool := Datum.le tag heute && Datum.le heute (tag.plusTage (tageZurueck heute))

/-- § 102 Abs 1a Satz 4, § 102a Abs 4 Satz 5: Braucht der Lenker für diesen Arbeitstag eine Bestätigung des Arbeitgebers? `aufKarte`: Der Tag ist auf der Fahrerkarte. `schaublatt`: Er führt dafür ein Schaublatt mit.
    * @key 10011384/p102/abs1a/satz4
    * @key 10011384/p102a/abs4/satz5 -/
def bestaetigungNoetig (tag heute : Datum) (aufKarte schaublatt : Bool) : Bool := tagMitfuehren tag heute && !aufKarte && !schaublatt

/-- § 102a Abs 7: Bis wann muss man eine abgelaufene Fahrerkarte mindestens noch mitführen? `ablauf`: letzter Tag ihrer Gültigkeit.
    * @key 10011384/p102a/abs7 -/
def abgelaufeneKarteBis (ablauf : Datum) : Datum := ablauf.plusTage (tageZurueck ablauf)

/-- § 102a Abs 8 Satz 2: Reicht das Druckerpapier? Vorgeschrieben ist geeignetes Papier in ausreichender Menge.
    * @key 10011384/p102a/abs8/satz2 -/
def papierReicht (geeignet genug : Bool) : Bool := geeignet && genug

/-- Wer eine Fahrerkarte beantragt. -/
structure Antrag where
  /-- Hauptwohnsitz in Österreich. -/
  wohnsitzInland : Bool
  /-- Hauptwohnsitz außerhalb von EU und EWR, aber rechtmäßig in Österreich beschäftigt. -/
  drittstaatMitArbeit : Bool
  /-- Lenkberechtigung für Fahrzeuge, die unter die EU-Regeln über Lenkzeiten fallen. Auch `true`, solange sie nur vorübergehend entzogen ist; `false`, wenn sie erloschen ist oder nie erteilt wurde. -/
  lenkberechtigung : Bool
  /-- Sie ist gerade vorübergehend entzogen. Nach Satz 2 hindert das den Antrag nicht. -/
  entzogen : Bool
  hatSchonKarte : Bool
  ersatzOderErneuerung : Bool
  deriving DecidableEq, Repr

/-- § 102a Abs 1: Darf diese Person eine Fahrerkarte beantragen?
    * @key 10011384/p102a/abs1/satz1
    * @key 10011384/p102a/abs1/satz2
    * @key 10011384/p102a/abs1/satz3
    * @key 10011384/p102a/abs1/satz7 -/
def antragErlaubt (a : Antrag) : Bool := (a.wohnsitzInland || a.drittstaatMitArbeit) && a.lenkberechtigung && (!a.hatSchonKarte || a.ersatzOderErneuerung)

/-- Was mit einer Fahrerkarte zu tun ist. -/
inductive Karte where
  | behalten
  /-- Sofort bei einer Ausgabestelle abgeben. -/
  | abgeben
  /-- Die Behörde oder die Polizei zieht sie ein. -/
  | einziehen
  deriving DecidableEq, Repr

/-- § 102a Abs 3 Satz 3 und 5, Abs 3a: Was gilt für die Karte? `arbeitWeg`: Die Karte wurde wegen einer Beschäftigung in Österreich ausgestellt, und diese ist zu Ende. `abgegeben`: Die Person hat sie deshalb abgegeben. `andereVoraussetzungFehlt`: Eine andere Voraussetzung hat von Anfang an gefehlt oder ist weggefallen. `vonAnderenBenuetzt`: Jemand anderer hat sie verwendet.
    * @key 10011384/p102a/abs3/satz3
    * @key 10011384/p102a/abs3/satz5
    * @key 10011384/p102a/abs3a -/
def karteBehalten (arbeitWeg abgegeben andereVoraussetzungFehlt vonAnderenBenuetzt : Bool) : Karte :=
  if andereVoraussetzungFehlt || vonAnderenBenuetzt then .einziehen else if arbeitWeg && !abgegeben then .abgeben else .behalten

/-- § 102b Abs 5: Wann sind die Unterlagen über den Kartenbesitzer spätestens zu vernichten? `todMitgeteilt`: Tag, an dem sein Tod mitgeteilt wurde.
    * @key 10011384/p102b/abs5 -/
def vernichtenBis (ersteKarte : Datum) (todMitgeteilt : Option Datum) : Datum :=
  let spaetestens := ersteKarte.plusJahre 60
  match todMitgeteilt with
  | none => spaetestens
  | some t => if Datum.lt (t.plusJahre 5) spaetestens then t.plusJahre 5 else spaetestens

/-- § 102d Abs 6: Ab wann gilt es, wenn eine Ausgabestelle ihre Ermächtigung zurücklegt? `spaeter`: ein in der Anzeige genannter späterer Tag.
    * @key 10011384/p102d/abs6/satz2 -/
def zuruecklegungWirksam (eingelangt : Datum) (spaeter : Option Datum) : Datum :=
  match spaeter with
  | some s => if Datum.lt (eingelangt.plusMonate 3) s then s else eingelangt.plusMonate 3
  | none => eingelangt.plusMonate 3

/-- § 103 Abs 4 Satz 3 und 6: Bis wann muss das Unternehmen Schaublätter oder digitale Daten aufbewahren? `letzte`: letzte Eintragung oder Aufzeichnung.
    * @key 10011384/p103/abs4/satz3
    * @key 10011384/p103/abs4/satz6 -/
def aufbewahrenBis (letzte : Datum) : Datum := letzte.plusJahre 2

/-- § 103 Abs 4 Satz 4 und 5: Hat das Unternehmen bei einem digitalen Gerät alles für den Lenker getan?
    * @key 10011384/p103/abs4/satz4
    * @key 10011384/p103/abs4/satz5 -/
def lenkerVorbereitet (karteGeprueft unterwiesen anleitung papier : Bool) : Bool := karteGeprueft && unterwiesen && anleitung && papier

/-- § 103b Abs 1 Satz 1 und 6: Darf ein Unternehmen eine Unternehmenskarte beantragen? `euRegeln`: Es setzt Fahrzeuge mit österreichischem Kennzeichen ein, die unter die EU-Regeln über Lenkzeiten fallen. `digitalesGeraet`: Ein Fahrzeug hat ein digitales Gerät. `bedarfGlaubhaft`: Es macht glaubhaft, dass es die Karte braucht.
    * @key 10011384/p103b/abs1/satz1
    * @key 10011384/p103b/abs1/satz6 -/
def unternehmenskarteErlaubt (euRegeln digitalesGeraet bedarfGlaubhaft : Bool) : Bool := euRegeln || (digitalesGeraet && bedarfGlaubhaft)

/-! ### Sätze -/

/-- **Wer den Fahrtschreiber verwenden muss:** Lastwagen über 3.500 kg Eigengewicht, Busse und alle mit digitalem Gerät. -/
theorem fahrtschreiber_wer :
    fahrtschreiberpflicht (.lastwagen 3500) .analog = false ∧ fahrtschreiberpflicht (.lastwagen 3501) .analog = true ∧ fahrtschreiberpflicht .bus .analog = true ∧ fahrtschreiberpflicht .anderes .analog = false ∧ fahrtschreiberpflicht .anderes .digital = true := by decide

/-- **56 Tage:** Am 1. März 2027 muss man die Aufzeichnungen ab 4. Jänner mitführen. Bis 30. Dezember 2024 waren es 28 Tage. -/
theorem fahrtschreiber_sechsundfuenfzig_tage :
    tagMitfuehren ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ = true ∧ tagMitfuehren ⟨2027, 1, 3⟩ ⟨2027, 3, 1⟩ = false ∧ tagMitfuehren ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧ tagMitfuehren ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = false ∧ tageZurueck ⟨2024, 12, 30⟩ = 28 ∧ tageZurueck ⟨2024, 12, 31⟩ = 56 ∧
    bestaetigungNoetig ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ false false = true ∧ bestaetigungNoetig ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ true false = false ∧ bestaetigungNoetig ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ false true = false ∧ bestaetigungNoetig ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ false false = false := by decide +kernel

/-- **Abgelaufene Karte:** Läuft sie am 1. März 2027 ab, bleibt sie bis 26. April im Fahrzeug. -/
theorem fahrerkarte_abgelaufen_mitfuehren :
    abgelaufeneKarteBis ⟨2027, 3, 1⟩ = ⟨2027, 4, 26⟩ ∧ papierReicht true true = true ∧ papierReicht true false = false ∧ papierReicht false true = false := by decide +kernel

/-- Wohnsitz in Österreich, passender Führerschein, noch keine Karte. -/
def antragBeispiel : Antrag := ⟨true, false, true, false, false, false⟩

/-- **Fahrerkarte trotz Entzug:** Der Antrag ist auch möglich, während der Führerschein entzogen ist. Wer keine Lenkberechtigung (mehr) hat, bekommt keine Karte. Eine zweite Karte gibt es nicht. -/
theorem fahrerkarte_trotz_entzug :
    antragErlaubt antragBeispiel = true ∧ (∀ a : Antrag, antragErlaubt { a with entzogen := true } = antragErlaubt { a with entzogen := false }) ∧ antragErlaubt { antragBeispiel with entzogen := true } = true ∧ antragErlaubt { antragBeispiel with lenkberechtigung := false } = false ∧ antragErlaubt { antragBeispiel with lenkberechtigung := false, entzogen := true } = false ∧ antragErlaubt { antragBeispiel with hatSchonKarte := true } = false ∧ antragErlaubt { antragBeispiel with hatSchonKarte := true, ersatzOderErneuerung := true } = true ∧
    antragErlaubt { antragBeispiel with wohnsitzInland := false } = false ∧ antragErlaubt { antragBeispiel with wohnsitzInland := false, drittstaatMitArbeit := true } = true := by
  refine ⟨by decide, fun _ => rfl, by decide⟩

/-- **Karte verlieren:** Verwendet sie jemand anderer, wird sie eingezogen. Endet die Arbeit in Österreich, muss sie zurückgeben, wer sie deswegen bekommen hat. -/
theorem fahrerkarte_zurueckgeben :
    karteBehalten false false false false = .behalten ∧ karteBehalten true false false false = .abgeben ∧ karteBehalten true true false false = .behalten ∧ karteBehalten false false true false = .einziehen ∧ karteBehalten false false false true = .einziehen := by decide

/-- **Zwei Jahre aufbewahren,** und den Lenker vorbereiten: Karte prüfen, einschulen, Anleitung und Papier geben. -/
theorem schaublaetter_zwei_jahre :
    aufbewahrenBis ⟨2027, 3, 1⟩ = ⟨2029, 3, 1⟩ ∧ lenkerVorbereitet true true true true = true ∧ lenkerVorbereitet false true true true = false ∧ lenkerVorbereitet true false true true = false ∧ lenkerVorbereitet true true false true = false ∧ lenkerVorbereitet true true true false = false := by decide +kernel

/-- **Fristen im Register:** fünf Jahre nach der Mitteilung des Todes, spätestens 60 Jahre nach der ersten Karte. Eine Ausgabestelle hört frühestens nach drei Monaten auf. -/
theorem fahrerkarte_register_fristen :
    vernichtenBis ⟨2010, 5, 1⟩ none = ⟨2070, 5, 1⟩ ∧ vernichtenBis ⟨2010, 5, 1⟩ (some ⟨2027, 3, 1⟩) = ⟨2032, 3, 1⟩ ∧ vernichtenBis ⟨2010, 5, 1⟩ (some ⟨2068, 3, 1⟩) = ⟨2070, 5, 1⟩ ∧ zuruecklegungWirksam ⟨2027, 1, 15⟩ none = ⟨2027, 4, 15⟩ ∧ zuruecklegungWirksam ⟨2027, 1, 15⟩ (some ⟨2027, 6, 1⟩) = ⟨2027, 6, 1⟩ ∧ zuruecklegungWirksam ⟨2027, 1, 15⟩ (some ⟨2027, 2, 1⟩) = ⟨2027, 4, 15⟩ ∧
    vernichtenBis ⟨2007, 3, 1⟩ (some ⟨2061, 9, 1⟩) = ⟨2066, 9, 1⟩ ∧ vernichtenBis ⟨2007, 3, 1⟩ (some ⟨2062, 9, 1⟩) = ⟨2067, 3, 1⟩ ∧
    zuruecklegungWirksam ⟨2027, 3, 1⟩ (some ⟨2027, 6, 15⟩) = ⟨2027, 6, 15⟩ ∧ zuruecklegungWirksam ⟨2027, 3, 1⟩ (some ⟨2027, 5, 15⟩) = ⟨2027, 6, 1⟩ := by decide +kernel

/-- **Unternehmenskarte:** Beispiele. -/
theorem unternehmenskarte_wer :
    unternehmenskarteErlaubt true false false = true ∧ unternehmenskarteErlaubt false true true = true ∧ unternehmenskarteErlaubt false true false = false ∧ unternehmenskarteErlaubt false false true = false := by decide

end AustrianLawLean.KFG.Fahrtschreiber
