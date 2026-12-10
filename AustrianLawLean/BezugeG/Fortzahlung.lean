import AustrianLawLean.BezugeG.Pyramide

/-!
# Bezugsfortzahlung nach dem Ende der Funktion (BBezG § 6)

Fassung: RIS, Fassung vom 10. Dezember 2026, CC BY 4.0. Bundesbezügegesetz (BBezG, Gesetzesnummer 10001475) § 6 (`NOR40166616`). Die Abfrage mit dem
Fassungsdatum 1. Jänner 2028 liefert dieselbe Dokumentnummer: **Eine Fassung ab 2027 ist im RIS nicht kundgemacht.**

Zitate:
* **§ 6 Abs 1 BBezG:** „Haben Organe keinen Anspruch auf die Fortsetzung einer Erwerbstätigkeit, gebührt ihnen bei Beendigung ihrer Funktionsausübung auf Antrag eine Fortzahlung von 75% der monatlichen Bezüge unter anteilsmäßiger Berücksichtigung der Sonderzahlungen.“
* **§ 6 Abs 1a BBezG:** „Bestehen Einkünfte nach § 2 Abs. 3 Z 5 bis 7 des Einkommensteuergesetzes 1988, BGBl. Nr. 400/1988, bzw. Ansprüche auf solche Einkünfte, ist jeweils ein Zwölftel dieser Jahreseinkünfte von den monatlichen Bezugsfortzahlungsansprüchen nach Abs. 1 in Abzug zu bringen.“
* **§ 6 Abs 2 BBezG:** „Der Anspruch auf Bezugsfortzahlung besteht nur solange, als nicht ein Anspruch auf Geldleistungen 1. für die Ausübung einer neuerlichen Funktion nach diesem Bundesgesetz, nach vergleichbaren bundes- oder landesrechtlichen Vorschriften oder für eine Funktion im Rahmen der Europäischen Gemeinschaften, 2. für eine sonstige Erwerbstätigkeit oder 3. aus einer Pension besteht.“
* **§ 6 Abs 3 BBezG:** „Die Bezugsfortzahlung gebührt 1. Anspruchsberechtigten, die nach dem § 2 des Unvereinbarkeits- und Transparenz-Gesetzes 1983, BGBl. Nr. 330/1983, keinen anderen Beruf ausüben dürfen, für die Dauer von höchstens 6 Monaten, 2. sonstigen Anspruchsberechtigten für die Dauer von höchstens 3 Monaten.“
* **§ 6 Abs 4 BBezG:** „Der Anspruch auf Bezugsfortzahlung besteht nicht, wenn ein Anspruch 1. auf eine Geldleistung nach Abs. 2 Z 1 bis 3 deswegen nicht besteht, weil das Organ darauf verzichtet hat, oder 2. ein Anspruch auf Pension deswegen nicht besteht, weil das Organ einen hiefür erforderlichen Antrag nicht gestellt hat.“
* **§ 6 Abs 5 BBezG:** „Hat ein Anspruchsberechtigter auf Grund einer früheren Tätigkeit eine dem Abs. 1 vergleichbare Leistung nach diesem Bundesgesetz, nach anderen bundesrechtlichen Vorschriften, nach landesrechtlichen Vorschriften oder nach Vorschriften der Europäischen Gemeinschaften erhalten, ist diese auf den nunmehr gebührenden Anspruch anzurechnen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**§ 2 Abs 3 EStG 1988** (NOR40246516, ebenso in der Fassung vom 1. 9. 2003, NOR40043539): „Der Einkommensteuer unterliegen nur: 1. Einkünfte aus Land- und Forstwirtschaft (§ 21), 2. Einkünfte aus selbständiger Arbeit (§ 22), 3. Einkünfte aus Gewerbebetrieb (§ 23), 4. Einkünfte aus nichtselbständiger Arbeit (§ 25), 5. Einkünfte aus Kapitalvermögen (§ 27), 6. Einkünfte aus Vermietung und Verpachtung (§ 28), 7. sonstige Einkünfte im Sinne des § 29.“ Abs 1a verweist auf **Z 5 bis 7**, also nicht auf Z 1 bis 3 (Land- und Forstwirtschaft, selbständige Arbeit, Gewerbebetrieb).

## Rechtsprechung

**Issue #362 (Stand 10. 12. 2026), Materialien zu § 6 Abs 1a:** Der Bericht des Budgetausschusses 116 d.B. XXII. GP (Initiativantrag 132/A, BGBl. I Nr. 38/2003, www.parlament.gv.at/dokument/XXII/I/116/fnameorig_004365.html) sagt zur Bezugsfortzahlung: „Darüber hinaus werden auf die Bezugsfortzahlung auch Einkünfte nach § 2 Abs. 3 Z 5 bis 7 des Einkommenssteuergesetzes 1988, z.B. aus Kapitalvermögen, aus Vermietung und Verpachtung, angerechnet.“ Der Initiativantrag 132/A (fnameorig_003954.html) nennt in der Begründung dieselbe Anrechnung. Der Wortlaut von Abs 1a (mit „bzw. Ansprüche auf solche Einkünfte“) stammt aus dem Abänderungsantrag im Ausschuss (Beschluss mit dem Text in 116 d.B.). Die Materialien nennen als Beispiele Kapitalvermögen sowie Vermietung und Verpachtung, nicht die selbständige Arbeit. Das bestätigt den Wortlaut des § 2 Abs 3 EStG 1988 (oben): Z 5 bis 7 sind Kapitalvermögen, Vermietung und Verpachtung und sonstige Einkünfte. Materialien binden Gerichte nicht.

Abgefragt (10. 12. 2026): `ris.py judikatur "BBezG §6"` beim VfGH und beim VwGH, je 0 Treffer; Websuche (Initiativantrag, Budgetausschuss, Parlamentskorrespondenz) nur als Wegweiser, ein Rundschreiben oder ein Bericht des Rechnungshofs zur Auslegung wurde nicht gefunden. Zum früheren Recht gibt es Rechtsprechung zu § 14 Abs 2 Bezügegesetz 1972 (einmalige Entschädigung der Mitglieder des Nationalrates;
Abschnitt I des Bezügegesetzes 1972 ist nach § 49e Abs 4 nicht mehr anzuwenden, siehe `BezugeG/Ruhebezug.lean`): VwGH 2006/15/0295 vom 28. 10. 2010 (ECLI:AT:VWGH:2010:2006150295.X02): „Voraussetzung für die einmalige Entschädigung/Zuwendung ist demnach, dass die Funktion über einen Mindestzeitraum ausgeübt wurde und der jeweilige Funktionär aus der Funktion ausgeschieden ist“. Der Rechtssatz betrifft die Steuerfreiheit nach § 67 Abs 3 EStG 1988 und nicht die Bezugsfortzahlung des BBezG; es trägt zum Modell nichts bei.

## Befunde

* **Höhe der monatlichen Fortzahlung (`fortzahlungMonat`, `fortzahlung_beispiel`):** 75% des Monatsbezuges „unter anteilsmäßiger Berücksichtigung der Sonderzahlungen“; Lesart: Die zwei Sonderzahlungen eines Jahres (§ 5) werden auf zwölf Monate verteilt, der Satz ist daher 75% mal 14/12 = 87,5% des Monatsbezuges. Mit dem Monatsbezug 7 418,60 € ergibt das 6 491,30 € im Monat, mit 24 000 € Jahreseinkünften nach § 2 Abs 3 Z 5 bis 7 EStG (ein Zwölftel = 2 000 €) 4 491,30 €.
* **Dauer (`hoechstdauer`, `hoechstdauer_sechs_oder_drei`):** Sechs Monate für Organe, die nach § 2 UTG keinen anderen Beruf ausüben dürfen, sonst drei Monate; der Anspruch endet früher, sobald ein Anspruch auf Geldleistung nach Abs 2 besteht (`fortzahlungsMonate`). Im Beispiel: sechs Monate, 38 947,80 €; mit einer Pension nach zwei Monaten nur zwei Monate (`gesamtfortzahlung_beispiele`).
* **Verzicht (`gesamtFortzahlung`, `verzicht_schliesst_aus`):** Wer auf eine Geldleistung nach Abs 2 verzichtet oder einen erforderlichen Pensionsantrag nicht gestellt hat, hat keinen Anspruch (Abs 4); ohne Antrag oder bei einem Anspruch auf Fortsetzung der Erwerbstätigkeit gibt es auch nichts (Abs 1).
* **Nie mehr als der Monatsbezug (`fortzahlung_unter_bezug`, `einkuenfte_mindern`):** Die monatliche Fortzahlung übersteigt den Monatsbezug nicht (87,5% plus Rundung); sie sinkt mit steigenden Einkünften (Abs 1a).
* **Anrechnung früherer Leistungen (`nachAnrechnung`):** Eine frühere vergleichbare Leistung wird auf den Gesamtbetrag angerechnet (Abs 5). **Lesart:** Anrechnung des Gesamtbetrags; der Text sagt nicht, ob stattdessen die Monate verkürzt werden.

**Annahmen und Lesarten:** (1) Die Sonderzahlungen werden mit 14/12 berücksichtigt (oben). (2) Die Einkünfte nach § 2 Abs 3 Z 5 bis 7 EStG 1988 (Kapitalvermögen, Vermietung und Verpachtung, sonstige Einkünfte nach § 29; Parameter `einkuenfte`) sind Jahresbeträge in Cent. (2a) **Abs 1a gegen Abs 2 Z 2 (Issue #362, gelöst durch den Wortlaut des EStG und die Materialien):** Abs 1a erfasst nur die Einkünfte nach Z 5 bis 7; Einkünfte aus Land- und Forstwirtschaft, selbständiger Arbeit und Gewerbebetrieb sind Z 1 bis 3 und fallen nicht darunter. Eine selbständige Tätigkeit mindert die Fortzahlung daher nicht nach Abs 1a; das Modell nimmt sie als „sonstige Erwerbstätigkeit“ im Sinn von Abs 2 Z 2 (Lesart): Besteht ein Anspruch auf Geldleistungen dafür, endet die Fortzahlung (im Modell der Parameter `anderweitigNachMonaten`, bei Beginn der Tätigkeit mit Monat 0: `selbstaendig_beendet_fortzahlung`). Einkünfte nach Z 5 bis 7 beenden die Fortzahlung nicht, sondern mindern sie um ein Zwölftel (`einkuenfte_mindern`, `selbstaendig_beendet_fortzahlung`). Offen bleibt, ab welchem Monat ein „Anspruch auf Geldleistungen“ aus einer selbständigen Tätigkeit besteht (Parameter); keine Rechtsprechung (VfGH und VwGH zu § 6 BBezG: 0 Treffer; **nicht entschieden**). Berichtigung: Bis 10. 12. 2026 stand hier, Einkünfte aus selbständiger Arbeit minderten nur nach Abs 1a; das verwechselte Z 5 bis 7 mit Z 1 bis 3. (3) Das Modell prüft einen Anspruch je Antragsmonat nicht: Die Zahl der Monate bis zum Anspruch auf Geldleistung nach Abs 2 ist ein Parameter (`anderweitigNachMonaten`). (4) Rundung auf 10 Cent nach § 7 Abs 3 BBezG (kaufmännisch, `Pyramide.rundeZehn`); die Bestimmungen über die Bezüge gelten für die Fortzahlung (Abs 6, nicht modelliert: Auszahlung im Voraus, Sonderzahlung).

## Nicht modelliert

* Das Unvereinbarkeits- und Transparenz-Gesetz (welche Organe keinen anderen Beruf ausüben dürfen, § 2 UTG): Parameter `verbot`.
* Der Antrag, seine Frist und seine Form; die Abgrenzung der Einkünfte nach § 2 Abs 3 Z 5 bis 7 EStG; die Fortzahlung bei Wiederbestellung innerhalb eines Zeitraumes (Anrechnung nach Abs 5 nur als Betrag).
* Die einmalige Entschädigung der Mitglieder des Nationalrates (§ 14 Abs 2 Bezügegesetz 1972, ausgelaufen) und der Pensionsversicherungsbeitrag während der Fortzahlung (§ 12 Abs 1 BBezG, siehe `BezugeG/Pensionsbeitrag.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BezugeG.Fortzahlung

open Pyramide (rundeZehn)

/-- Monatliche Fortzahlung in Cent: 75% des Monatsbezuges `bezug` mal 14/12 (anteilsmäßige Sonderzahlungen), abzüglich
    eines Zwölftels der Jahreseinkünfte `einkuenfte` nach § 2 Abs 3 Z 5 bis 7 EStG 1988 (Kapitalvermögen, Vermietung und
    Verpachtung, sonstige Einkünfte; Cent; Abs 1a), nicht unter 0, gerundet auf 10 Cent. Einkünfte aus selbständiger Arbeit
    gehören nicht hierher (Z 2), sie wirken über Abs 2 Z 2 (`anderweitigNachMonaten`). -/
def fortzahlungMonat (bezug einkuenfte : Nat) : Nat := rundeZehn (bezug * 1050 - einkuenfte * 100) 1200

/-- Höchstdauer in Monaten: sechs, wenn das UTG einen anderen Beruf verbietet (Z 1), sonst drei (Z 2). -/
def hoechstdauer (verbot : Bool) : Nat := if verbot then 6 else 3

/-- Zahl der Monate der Fortzahlung: die Höchstdauer, gekürzt auf die Monate, nach denen ein Anspruch auf Geldleistung nach
    Abs 2 entsteht (`none`: kein solcher Anspruch). -/
def fortzahlungsMonate (verbot : Bool) (anderweitigNachMonaten : Option Nat) : Nat :=
  min (hoechstdauer verbot) (anderweitigNachMonaten.getD (hoechstdauer verbot))

/-- Der Gesamtbetrag (Cent): nur mit Antrag, ohne Anspruch auf Fortsetzung der Erwerbstätigkeit und ohne Ausschluss nach Abs 4
    (`ausgeschlossen`: Verzicht oder fehlender Pensionsantrag). -/
def gesamtFortzahlung (antrag keinAnspruchAufErwerb ausgeschlossen verbot : Bool) (anderweitigNachMonaten : Option Nat)
    (bezug einkuenfte : Nat) : Nat :=
  if antrag && keinAnspruchAufErwerb && !ausgeschlossen then
    fortzahlungsMonate verbot anderweitigNachMonaten * fortzahlungMonat bezug einkuenfte
  else 0

/-- Der Gesamtbetrag nach Anrechnung einer früheren vergleichbaren Leistung (Abs 5; Lesart: Anrechnung auf den Betrag). -/
def nachAnrechnung (gesamt frueher : Nat) : Nat := gesamt - frueher

/-- Monatsbezug 7 418,60 €: Fortzahlung 6 491,30 € ohne Einkünfte, 4 491,30 € mit Jahreseinkünften von 24 000 €. -/
theorem fortzahlung_beispiel :
    fortzahlungMonat 741860 0 = 649130 ∧ fortzahlungMonat 741860 2400000 = 449130 := by
  decide

/-- Issue #362: Eine selbständige Tätigkeit (Einkünfte nach Z 2, nicht Z 5 bis 7) ist eine „sonstige Erwerbstätigkeit“ nach Abs 2 Z 2;
    mit Anspruch auf Geldleistungen von Beginn an (`some 0`) bleiben null Monate und der Gesamtbetrag ist 0. Dagegen mindern
    Einkünfte nach Z 5 bis 7 (hier 24 000 € Jahreseinkünfte, etwa aus Vermietung) die Fortzahlung nur um 2 000 € im Monat:
    drei Monate zu 4 491,30 € = 13 473,90 €. -/
theorem selbstaendig_beendet_fortzahlung :
    fortzahlungsMonate false (some 0) = 0 ∧
    gesamtFortzahlung true true false false (some 0) 741860 0 = 0 ∧
    gesamtFortzahlung true true false false none 741860 2400000 = 1347390 := by
  decide

/-- Sechs Monate bei Berufsverbot, drei sonst. -/
theorem hoechstdauer_sechs_oder_drei : hoechstdauer true = 6 ∧ hoechstdauer false = 3 := by
  decide

/-- Beispiele: Antrag, kein Fortsetzungsanspruch, Berufsverbot, keine anderweitige Leistung: sechs Monate zu 6 491,30 € =
    38 947,80 €; nach zwei Monaten eine Pension: 12 982,60 €; ohne Berufsverbot drei Monate: 19 473,90 €; nach zehn Monaten
    eine Pension: die Höchstdauer gilt (sechs Monate). -/
theorem gesamtfortzahlung_beispiele :
    gesamtFortzahlung true true false true none 741860 0 = 3894780 ∧
    gesamtFortzahlung true true false true (some 2) 741860 0 = 1298260 ∧
    gesamtFortzahlung true true false false none 741860 0 = 1947390 ∧
    gesamtFortzahlung true true false true (some 10) 741860 0 = 3894780 := by
  decide

/-- Ohne Antrag, mit Anspruch auf Fortsetzung der Erwerbstätigkeit oder bei Ausschluss nach Abs 4 (Verzicht, fehlender
    Pensionsantrag) gebührt nichts. -/
theorem verzicht_schliesst_aus (verbot : Bool) (a : Option Nat) (b e : Nat) :
    gesamtFortzahlung false true false verbot a b e = 0 ∧ gesamtFortzahlung true false false verbot a b e = 0 ∧
    gesamtFortzahlung true true true verbot a b e = 0 := by
  simp [gesamtFortzahlung]

/-- Mehr als die Höchstdauer wird nie gezahlt (ausgewiesen: Definitionssatz, folgt aus der Definition von `fortzahlungsMonate`). -/
theorem monate_hoechstens_hoechstdauer (verbot : Bool) (a : Option Nat) :
    fortzahlungsMonate verbot a ≤ hoechstdauer verbot := by
  unfold fortzahlungsMonate
  exact Nat.min_le_left _ _

/-- Die monatliche Fortzahlung übersteigt den Monatsbezug nicht (ab einem Monatsbezug von 40 Cent; 87,5% plus Rundung). -/
theorem fortzahlung_unter_bezug (b e : Nat) (h : 40 ≤ b) : fortzahlungMonat b e ≤ b := by
  unfold fortzahlungMonat rundeZehn
  have hx : b * 1050 - e * 100 ≤ b * 1050 := Nat.sub_le _ _
  generalize b * 1050 - e * 100 = x at hx
  omega

/-- Höhere Einkünfte mindern die Fortzahlung (nicht höher als bei niedrigeren). -/
theorem einkuenfte_mindern (b e e' : Nat) (h : e ≤ e') : fortzahlungMonat b e' ≤ fortzahlungMonat b e := by
  unfold fortzahlungMonat rundeZehn
  have : b * 1050 - e' * 100 ≤ b * 1050 - e * 100 := by omega
  exact Nat.mul_le_mul_right 10 (Nat.div_le_div_right (by omega))

end AustrianLawLean.BezugeG.Fortzahlung
