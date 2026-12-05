import AustrianLawLean.EStG.Tarif

/-!
# Sonderausgaben (§ 18 EStG 1988)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. EStG 1988 § 18 (`NOR40263359`).

Zitate:
* **§ 18 Abs 1 EStG** (Auszug): „Folgende Ausgaben sind bei der Ermittlung des Einkommens als
  Sonderausgaben abzuziehen, soweit sie nicht Betriebsausgaben oder Werbungskosten sind: […] 5.
  Verpflichtende Beiträge an Kirchen und Religionsgesellschaften, die in Österreich gesetzlich
  anerkannt sind, höchstens jedoch 600 Euro jährlich. […] 6. Steuerberatungskosten, die an
  berufsrechtlich befugte Personen geleistet werden. 7. Freigebige Geldzuwendungen an
  spendenbegünstigte Einrichtungen gemäß § 4a insoweit, als sie zusammen mit derartigen Zuwendungen
  aus dem Betriebsvermögen insgesamt 10% des sich nach Verlustausgleich ergebenden Gesamtbetrages der
  Einkünfte vor Berücksichtigung von Zuwendungen gemäß Z 8 und Z 9 nicht übersteigen.“
* **§ 18 Abs 2 EStG:** „Für Sonderausgaben im Sinne des Abs. 1 Z 2 bis 4 mit Ausnahme der Beiträge für
  eine freiwillige Weiterversicherung einschließlich des Nachkaufs von Versicherungszeiten in der
  gesetzlichen Pensionsversicherung und vergleichbarer Beiträge an Versorgungs- und
  Unterstützungseinrichtungen der Kammern der selbständig Erwerbstätigen ist ohne besonderen Nachweis
  ein Pauschbetrag von 60 Euro jährlich abzusetzen.“
* **§ 18 Abs 3 Z 2 EStG:** „Für Ausgaben im Sinne des Abs. 1 Z 2 bis 4 mit Ausnahme der Beiträge für
  eine freiwillige Weiterversicherung […] besteht ein einheitlicher Höchstbetrag von 2 920 Euro
  jährlich. Dieser Betrag erhöht sich – um 2 920 Euro, wenn dem Steuerpflichtigen der
  Alleinverdiener- oder der Alleinerzieherabsetzbetrag zusteht und/oder – um 2 920 Euro, wenn dem
  Steuerpflichtigen kein Alleinverdiener- oder Alleinerzieherabsetzbetrag zusteht, er aber mehr als sechs Monate im
  Kalenderjahr verheiratet oder eingetragener Partner ist und vom (Ehe-)Partner nicht dauernd getrennt
  lebt und der (Ehe-)Partner Einkünfte im Sinne des § 33 Abs. 4 Z 1 von höchstens 6 000 Euro jährlich
  erzielt. Sind diese Ausgaben insgesamt – niedriger als der jeweils maßgebende Höchstbetrag, so ist
  ein Viertel der Ausgaben, mindestens aber der Pauschbetrag nach Abs. 2, als Sonderausgaben
  abzusetzen, – gleich hoch oder höher als der jeweils maßgebende Höchstbetrag, so ist ein Viertel
  des Höchstbetrags als Sonderausgaben abzusetzen (Sonderausgabenviertel). Beträgt der Gesamtbetrag
  der Einkünfte mehr als 36 400 Euro, vermindert sich das Sonderausgabenviertel gleichmäßig in einem
  solchen Ausmaß, dass sich bei einem Gesamtbetrag der Einkünfte von 60 000 Euro ein absetzbarer
  Betrag in Höhe des Pauschbetrages nach Abs. 2 ergibt.“
* **§ 18 Abs 1 Z 2 Satz 1 EStG** (nur der Kern der Altverträge): „Beiträge und Versicherungsprämien,
  wenn der der Zahlung zugrundeliegende Vertrag vor dem 1. Jänner 2016 abgeschlossen worden ist
  […]“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EStG 1988 §18" --gericht Vwgh` (256 Treffer, die ersten zehn gesichtet).
Sie betreffen Renten und dauernde Lasten (Z 1, etwa Ra 2026/15/0091) und die Datenübermittlung (Abs 8,
Ro 2022/15/0018), also Bestimmungen, die das Modell nicht umsetzt. Zu Abs 2, Abs 3 Z 2 und Z 5 bis 7
wurde im gesichteten Teil nichts gefunden; das Modell setzt nur den Wortlaut um.

## Befunde

* **Das Sonderausgabenviertel schrumpft nie unter den Pauschbetrag
  (`viertel_mindestens_pauschbetrag`) und nie über ein Viertel des Höchstbetrags
  (`viertel_hoechstens`).**
* **Ab 60 000 Euro Gesamtbetrag der Einkünfte bleibt nur der Pauschbetrag (`ab_60000_nur_pauschbetrag`)**,
  auch wenn die Ausgaben über dem Höchstbetrag liegen. Mehr Einkünfte bedeuten nie ein größeres Viertel
  (`viertel_antiton_einkuenfte`).
* **Die Topf-Sonderausgaben (Z 2 bis 4) gibt es nur für Altverträge vor 2016** (Wortlaut Z 2, Z 3 und
  Z 4); für den Alltag sind Kirchenbeitrag, Steuerberatung und Spenden die wichtigen Sonderausgaben.
* **Kirchenbeitrag und Spenden sind gedeckelt (`kirchenbeitrag_hoechstens_600`,
  `spenden_hoechstens_zehn_prozent`).** Spenden bis 10 % des Gesamtbetrags der Einkünfte.
* **Der Pauschbetrag wird auch ohne Ausgaben gewährt (`beispiel_ohne_ausgaben`).** Der Wortlaut „ohne
  besonderen Nachweis“ gilt auch, wenn gar nichts bezahlt wurde.

**Annahmen:** Die Verminderung „gleichmäßig“ ist linear zwischen 36 400 Euro und 60 000 Euro
Gesamtbetrag der Einkünfte; der abzuziehende Teil wird auf ganze Cent abgerundet, das Viertel also
aufgerundet (der Wortlaut sagt zur Rundung nichts). Der Gesamtbetrag der Einkünfte ist ein Parameter.
Der Pauschbetrag von 60 Euro steht im Modell auch zu, wenn es keine Ausgaben nach Z 2 bis 4 gibt (der
Wortlaut von Abs 3 Z 2 sagt „mindestens aber der Pauschbetrag“ für „diese Ausgaben“; ob er ohne solche
Ausgaben zusteht, ist offen, im RIS gibt es keine Rechtsprechung dazu), siehe Fall 2.6.

## Nicht modelliert

* Die Einzelheiten der Z 1 bis 4 (Renten, Versicherungen, Wohnraum, junge Aktien), Z 8 bis 11 (Zuwendungen
  zur Vermögensausstattung, an Feuerwehren, Klima-Sonderausgaben) und Abs 4 (Nachversteuerung) bis 8
  (Datenübermittlung). Die Spendenbegünstigung der Einrichtung (§ 4a) ist eine Annahme des Aufrufers.
* Die Voraussetzung, dass Beiträge für die Kinder oder den Partner geleistet werden (Abs 3 Z 1).
* Der Verlustausgleich im Gesamtbetrag der Einkünfte und Zuwendungen aus dem Betriebsvermögen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EStG.Sonderausgaben

/-- § 18 Abs 2: Pauschbetrag 60 Euro in Cent. -/
def pauschbetragCent : Nat := 6000

/-- § 18 Abs 3 Z 2: Grundhöchstbetrag 2 920 Euro in Cent. -/
def grundHoechstbetragCent : Nat := 292000

/-- Zusätze, die den Höchstbetrag verdoppeln. -/
structure Familie where
  /-- Alleinverdiener- oder Alleinerzieherabsetzbetrag steht zu. -/
  avabOderAeab : Bool := false
  /-- Kein AVAB/AEAB, aber mehr als sechs Monate verheiratet, nicht dauernd getrennt, und der
      Partner erzielt Einkünfte von höchstens 6 000 Euro (§ 33 Abs 4 Z 1). -/
  partnerUnter6000 : Bool := false

/-- § 18 Abs 3 Z 2: Der maßgebende Höchstbetrag in Cent. Die beiden Erhöhungen schließen einander aus
    (die zweite setzt voraus, dass kein AVAB oder AEAB zusteht); im Modell erhöht jede der beiden Bedingungen
    um 2 920 Euro, höchstens jedoch um einmal. -/
def hoechstbetragCent (f : Familie) : Nat :=
  if f.avabOderAeab || f.partnerUnter6000 then 2 * grundHoechstbetragCent else grundHoechstbetragCent

/-- § 18 Abs 3 Z 2 Satz 5 bis 6: Das Viertel vor der Abschmelzung (Cent). Niedrigere Ausgaben: ein
    Viertel der Ausgaben, mindestens der Pauschbetrag; sonst ein Viertel des Höchstbetrags. -/
def viertelOhneAbschmelzungCent (ausgabenCent hoechstCent : Nat) : Nat :=
  if ausgabenCent < hoechstCent then max (ausgabenCent / 4) pauschbetragCent else hoechstCent / 4

/-- Der Anteil der Abschmelzung (Zähler von 0 bis 2 360 000): so viel vom Bereich zwischen 36 400 und
    60 000 Euro Gesamtbetrag der Einkünfte (in Cent) ist erreicht. -/
def abschmelzAnteil (gdeCent : Nat) : Nat := min (gdeCent - 3640000) 2360000

/-- § 18 Abs 3 Z 2 Satz 7: Das Sonderausgabenviertel in Cent bei einem Gesamtbetrag der Einkünfte
    von `gdeCent`: bis 36 400 Euro unverändert, ab 60 000 Euro nur noch der Pauschbetrag, dazwischen
    linear (der Abzug vom Viertel auf ganze Cent abgerundet). -/
def viertelCent (ausgabenCent hoechstCent gdeCent : Nat) : Nat :=
  let v := viertelOhneAbschmelzungCent ausgabenCent hoechstCent
  v - (v - pauschbetragCent) * abschmelzAnteil gdeCent / 2360000

theorem abschmelz_hoechstens (g : Nat) : abschmelzAnteil g ≤ 2360000 := by
  unfold abschmelzAnteil; omega

theorem viertel_ohne_abschmelzung_mindestens (a h : Nat) :
    pauschbetragCent ≤ viertelOhneAbschmelzungCent a h ∨ h / 4 < pauschbetragCent := by
  unfold viertelOhneAbschmelzungCent pauschbetragCent
  split <;> omega

/-- Das Viertel ist nie kleiner als der Pauschbetrag, wenn der Höchstbetrag mindestens vier mal den
    Pauschbetrag beträgt (bei 2 920 Euro und 5 840 Euro so). -/
theorem viertel_mindestens_pauschbetrag (a h g : Nat) (hh : 4 * pauschbetragCent ≤ h) :
    pauschbetragCent ≤ viertelCent a h g := by
  have hv : pauschbetragCent ≤ viertelOhneAbschmelzungCent a h := by
    rcases viertel_ohne_abschmelzung_mindestens a h with h1 | h1
    · exact h1
    · unfold pauschbetragCent at *; omega
  have h1 : (viertelOhneAbschmelzungCent a h - pauschbetragCent) * abschmelzAnteil g / 2360000
      ≤ viertelOhneAbschmelzungCent a h - pauschbetragCent := by
    apply Nat.div_le_of_le_mul
    calc (viertelOhneAbschmelzungCent a h - pauschbetragCent) * abschmelzAnteil g
        ≤ (viertelOhneAbschmelzungCent a h - pauschbetragCent) * 2360000 :=
          Nat.mul_le_mul_left _ (abschmelz_hoechstens g)
      _ = 2360000 * (viertelOhneAbschmelzungCent a h - pauschbetragCent) := Nat.mul_comm _ _
  unfold viertelCent
  dsimp only
  omega

/-- Das Viertel ist nie größer als das Viertel des Höchstbetrags (für Höchstbeträge ab 4 mal
    Pauschbetrag). -/
theorem viertel_hoechstens (a h g : Nat) (hh : 4 * pauschbetragCent ≤ h) :
    viertelCent a h g ≤ h / 4 := by
  have hv : viertelOhneAbschmelzungCent a h ≤ h / 4 := by
    unfold viertelOhneAbschmelzungCent pauschbetragCent at *
    split <;> omega
  unfold viertelCent
  dsimp only
  omega

/-- Ab 60 000 Euro Gesamtbetrag der Einkünfte bleibt nur der Pauschbetrag, wenn der Höchstbetrag
    mindestens vier mal den Pauschbetrag beträgt. -/
theorem ab_60000_nur_pauschbetrag (a h : Nat) {g : Nat} (hg : 6000000 ≤ g)
    (hh : 4 * pauschbetragCent ≤ h) : viertelCent a h g = pauschbetragCent := by
  have hv : pauschbetragCent ≤ viertelOhneAbschmelzungCent a h := by
    rcases viertel_ohne_abschmelzung_mindestens a h with h1 | h1
    · exact h1
    · unfold pauschbetragCent at *; omega
  have hA : abschmelzAnteil g = 2360000 := by unfold abschmelzAnteil; omega
  unfold viertelCent
  dsimp only
  rw [hA, Nat.mul_div_cancel _ (by omega : 0 < 2360000)]
  omega

/-- Bis 36 400 Euro Gesamtbetrag der Einkünfte keine Abschmelzung. -/
theorem bis_36400_unveraendert (a h : Nat) {g : Nat} (hg : g ≤ 3640000) :
    viertelCent a h g = viertelOhneAbschmelzungCent a h := by
  have hA : abschmelzAnteil g = 0 := by unfold abschmelzAnteil; omega
  unfold viertelCent
  dsimp only
  rw [hA]
  simp

/-- Mehr Einkünfte bedeuten nie ein größeres Viertel. -/
theorem viertel_antiton_einkuenfte (a h : Nat) {g g' : Nat} (hg : g ≤ g') :
    viertelCent a h g' ≤ viertelCent a h g := by
  have hA : abschmelzAnteil g ≤ abschmelzAnteil g' := by unfold abschmelzAnteil; omega
  unfold viertelCent
  dsimp only
  apply Nat.sub_le_sub_left
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul_left _ hA

/-! ## Die Sonderausgaben im Ganzen -/

/-- Eingaben (alle in Cent). -/
structure Eingabe where
  /-- Topf-Sonderausgaben nach Abs 1 Z 2 bis 4 (nur Altverträge vor 2016), ohne
      Weiterversicherung. -/
  topfCent : Nat := 0
  /-- Weiterversicherung und Nachkauf nach Abs 1 Z 1a (voll abzugsfähig, ohne Höchstbetrag). -/
  weiterversicherungCent : Nat := 0
  /-- Verpflichtende Kirchenbeiträge (Z 5). -/
  kirchenbeitragCent : Nat := 0
  /-- Steuerberatungskosten (Z 6). -/
  steuerberatungCent : Nat := 0
  /-- Freigebige Geldzuwendungen an spendenbegünstigte Einrichtungen (Z 7). -/
  spendenCent : Nat := 0
  /-- Familienverhältnisse für den Höchstbetrag. -/
  familie : Familie := {}

/-- § 18 Abs 1 Z 5: Kirchenbeiträge, höchstens 600 Euro. -/
def kirchenbeitragAbzugCent (beitragCent : Nat) : Nat := min beitragCent 60000

/-- § 18 Abs 1 Z 7: Spenden bis zu 10 % des Gesamtbetrags der Einkünfte. -/
def spendenAbzugCent (spendenCent gdeCent : Nat) : Nat := min spendenCent (gdeCent / 10)

/-- Kirchenbeiträge werden nie mit mehr als 600 Euro berücksichtigt. -/
theorem kirchenbeitrag_hoechstens_600 (b : Nat) : kirchenbeitragAbzugCent b ≤ 60000 := by
  unfold kirchenbeitragAbzugCent
  omega

/-- Spenden werden nie über 10 % des Gesamtbetrags der Einkünfte berücksichtigt. -/
theorem spenden_hoechstens_zehn_prozent (s g : Nat) : 10 * spendenAbzugCent s g ≤ g := by
  unfold spendenAbzugCent
  omega

/-- Die Sonderausgaben in Cent bei einem Gesamtbetrag der Einkünfte von `gdeCent`: das
    Sonderausgabenviertel der Topf-Ausgaben (mit Pauschbetrag), dazu Weiterversicherung,
    Kirchenbeitrag, Steuerberatung und Spenden. -/
def abzugCent (e : Eingabe) (gdeCent : Nat) : Nat :=
  viertelCent e.topfCent (hoechstbetragCent e.familie) gdeCent + e.weiterversicherungCent
    + kirchenbeitragAbzugCent e.kirchenbeitragCent + e.steuerberatungCent
    + spendenAbzugCent e.spendenCent gdeCent

/-- Beispiel für alle Ausgänge bei 30 000 Euro Einkünften: ohne jede Ausgabe nur der Pauschbetrag
    (60 Euro); Kirchenbeitrag 750 Euro: 600 Euro plus 60 Euro Pauschbetrag; Spenden 4 000 Euro:
    3 000 Euro (10 %), plus Pauschbetrag. -/
theorem beispiel_ohne_ausgaben :
    abzugCent {} 3000000 = 6000 ∧
    abzugCent { kirchenbeitragCent := 75000 } 3000000 = 66000 ∧
    abzugCent { spendenCent := 400000 } 3000000 = 306000 := by
  decide

/-- Beispiel für das Viertel: Altvertrag-Prämien 2 000 Euro, Höchstbetrag 2 920 Euro: ein Viertel,
    500 Euro; Prämien 4 000 Euro (über dem Höchstbetrag): 730 Euro; mit Einkünften von 48 200 Euro
    (halbe Strecke zwischen 36 400 und 60 000) dazwischen: 730 minus 335 Euro, also 395 Euro; ab 60 000
    Euro nur 60 Euro; Alleinverdiener doppelter Höchstbetrag: 1 460 Euro. -/
theorem beispiel_viertel :
    viertelCent 200000 292000 3000000 = 50000 ∧
    viertelCent 400000 292000 3000000 = 73000 ∧
    viertelCent 400000 292000 4820000 = 39500 ∧
    viertelCent 400000 292000 6000000 = 6000 ∧
    viertelCent 800000 (hoechstbetragCent { avabOderAeab := true }) 3000000 = 146000 := by
  decide

end AustrianLawLean.EStG.Sonderausgaben
