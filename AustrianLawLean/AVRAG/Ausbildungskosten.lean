/-!
# Ausbildungskostenrückersatz (§ 2d AVRAG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. AVRAG § 2d (`NOR40177161`, seit
29. Dezember 2015). Eine künftige Fassung ist im RIS (Abfrage mit `--datum 2027-06-01`) nicht
kundgemacht.

Zitate:
* **§ 2d Abs 1 AVRAG:** „Ausbildungskosten sind die vom Arbeitgeber tatsächlich aufgewendeten Kosten
  für jene erfolgreich absolvierte Ausbildung, die dem Arbeitnehmer Spezialkenntnisse theoretischer
  und praktischer Art vermittelt, die dieser auch bei anderen Arbeitgebern verwerten kann.
  Einschulungskosten sind keine Ausbildungskosten.“
* **§ 2d Abs 2 AVRAG:** „Eine Rückerstattung ist nur hinsichtlich von Ausbildungskosten nach Abs. 1
  in einer schriftlichen Vereinbarung zwischen Arbeitgeber und Arbeitnehmer zulässig. Die Vereinbarung
  der Rückforderung des während einer Ausbildung nach Abs. 1 fortgezahlten Entgelts ist hingegen
  zulässig, sofern der Arbeitnehmer für die Dauer der Ausbildung von der Dienstleistung freigestellt
  ist.“
* **§ 2d Abs 3 AVRAG:** „Eine Verpflichtung zur Rückerstattung von Ausbildungskosten besteht
  insbesondere dann nicht, wenn: 1. der Arbeitnehmer im Zeitpunkt des Abschlusses der Vereinbarung
  minderjährig ist und nicht die Zustimmung des gesetzlichen Vertreters des Minderjährigen dazu
  vorliegt; 2. das Arbeitsverhältnis nach mehr als vier Jahren, in besonderen Fällen nach mehr als
  acht Jahren nach dem Ende der Ausbildung nach Abs. 1 oder vorher durch Fristablauf (Befristung)
  geendet hat, und 3. die Höhe der Rückerstattungsverpflichtung nicht aliquot, berechnet für jedes
  zurückgelegte Monat vom Zeitpunkt der Beendigung der Ausbildung bis zum Ende der zulässigen
  Bindungsdauer, vereinbart wird.“
* **§ 2d Abs 4 AVRAG:** „Der Anspruch auf Ausbildungskostenrückersatz besteht dann nicht, wenn das
  Arbeitsverhältnis 1. während der Probezeit im Sinne des § 19 Abs. 2 AngG oder gleichlautender
  sonstiger gesetzlicher Regelungen, 2. durch unbegründete Entlassung, 3. durch begründeten
  vorzeitigen Austritt, 4. durch Entlassung wegen dauernder Arbeitsunfähigkeit nach § 27 Z 2 AngG oder
  § 82 lit. b. Gewerbeordnung 1859, RGBl. Nr. 227, oder 5. durch Kündigung durch den Arbeitgeber, es
  sei denn, der Arbeitnehmer hat durch schuldhaftes Verhalten dazu begründeten Anlass gegeben,
  endet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH, Abfrage `ris.py judikatur "AVRAG §2d" --gericht Justiz` (14 Treffer, die ersten zehn gelesen).
Die folgenden Rechtssätze stehen im Wortlaut.
* **RS0124682** (OGH, 9ObA126/08g u. a.): „Eine Vereinbarung über den Rückersatz von
  Ausbildungskosten, die die Höhe der Rückerstattungsverpflichtung nicht aliquot, berechnet vom
  Zeitpunkt der Beendigung der Ausbildung bis zum Ende der zulässigen Bindungsdauer, ausweist, ist
  nichtig und zur Gänze unwirksam.“ Ebenso **RS0133219** (8ObA33/20s): Eine von Abs 3 Z 3
  abweichende Ausgestaltung der zeitlichen Aliquotierung hat „die Unwirksamkeit der gesamten
  Rückzahlungsvereinbarung zur Folge“.
* **RS0127499** (OGH, 9ObA125/11i u. a.): „[…] so muss noch vor einer bestimmten Ausbildung eine
  schriftliche Vereinbarung darüber geschlossen werden, aus der auch die konkrete Höhe der zu
  ersetzenden Ausbildungskosten hervorgeht.“
* **RS0125435** (OGH, 9ObA53/09y u. a.): „Dass der Gesetzgeber in § 2d AVRAG von dem Arbeitnehmer
  vermittelten „Spezialkenntnissen“ spricht, schließt nicht aus, dass auch die Vermittlung
  allgemeiner Kenntnisse rückersatzfähig ist, sofern solche allgemeinen Kenntnisse auf dem
  Arbeitsmarkt verwertbar sind.“
* **RS0134745** (OGH, 8ObA82/23a): „Bei Fehlen eines erfolgreichen Ausbildungsabschlusses iSd
  § 2d Abs 1 AVRAG besteht eine Verpflichtung zur Rückzahlung der Kosten dann, wenn der
  Arbeitnehmer den Ausbildungserfolg schuldhaft vereitelt hat.“
* **RS0126389** (OGH, 8ObA70/09s u. a.): Für die Dienstfreistellung nach Abs 2 ist darauf
  abzustellen, „ob der Arbeitnehmer während der Ausbildung unter Fortzahlung des Entgelts von seinen
  üblichen betrieblichen Aufgaben gänzlich freigestellt ist und sich stattdessen der Ausbildung
  widmet.“
* **RS0133779** (OGH, 9ObA66/21b): Die Wirksamkeit der Vereinbarung eines Minderjährigen hängt
  von der Zustimmung des gesetzlichen Vertreters ab, „nicht aber von einer gerichtlichen
  Genehmigung“.
* **RS0132752** (OGH, 9ObA35/19s): Eine rückersatzschädliche Kündigung nach Abs 4 Z 5 liegt auch vor,
  wenn der Arbeitgeber „mit einer saisonbedingten Wiedereinstellungszusage“ kündigt.
Die Verbindung von RS0127499 mit dem Modell (Feld `vorAusbildungMitHoehe`) und die Anwendung der
Aliquotierung auch auf das fortgezahlte Entgelt (Annahme 3) sind **Lehre bzw. Annahme**, nicht
Wortlaut der Rechtssätze.

## Befunde

* **Der Rückersatz fällt mit jedem Monat (`rueckersatz_antiton`):** Bei aliquoter Vereinbarung ist
  der Betrag nach einem späteren Austritt nie höher als nach einem früheren.
* **Nie mehr als die Kosten (`rueckersatz_hoechstens_kosten`):** Der Rückersatz übersteigt nie die
  tatsächlich aufgewendeten Ausbildungskosten samt (freigestellt fortgezahltem) Entgelt.
* **Nach der Bindungsdauer nichts mehr (`nach_bindung_nichts`, `nach_bindung_besonderer_fall_nichts`):**
  Wer erst nach vier Jahren (48 Monate) nach dem Ende der Ausbildung ausscheidet, schuldet nichts; im
  „besonderen Fall“ gilt dasselbe nach acht Jahren (96 Monate).
* **Nicht aliquot heißt gar nichts (`nicht_aliquot_nichts`):** Eine Vereinbarung ohne Aliquotierung
  ist nach RS0124682 zur Gänze unwirksam, nicht bloß gekürzt.
* **Der Arbeitgeber schadet sich selbst (`ende_schliesst_aus_kein_rueckersatz`,
  `ag_kuendigung_kein_rueckersatz`, `probezeit_kein_rueckersatz`):** Bei Auflösung in der Probezeit,
  unbegründeter Entlassung, begründetem Austritt,
  Entlassung wegen dauernder Arbeitsunfähigkeit oder Arbeitgeberkündigung ohne Verschulden des
  Arbeitnehmers gibt es nichts zurück.

**Annahmen:** (1) Beträge in Cent, Zeiten in ganzen Monaten; der Rückersatz wird abgerundet (die
Rundung regelt das Gesetz nicht; abgerundet zugunsten des Arbeitnehmers). (2) Die längste zulässige
Bindungsdauer ist 48 Monate, in „besonderen Fällen“ 96 Monate (unbestimmter Begriff, Parameter
`besondererFall`). Eine vereinbarte Bindungsdauer darüber lässt die Aliquotierung „bis zum Ende der
zulässigen Bindungsdauer“ nicht zu und führt im Modell zu `nichtAliquot`. (3) Die Aliquotierung wird
auch auf das nach Abs 2 Satz 2 rückforderbare fortgezahlte Entgelt angewandt; der Gesetzestext nennt
Abs 3 Z 3 nur für die Rückerstattung der Ausbildungskosten (**Annahme**). (4) Die Auflösung durch
einvernehmliche Lösung, eigene Kündigung des Arbeitnehmers, berechtigte Entlassung und unbegründeten
Austritt steht nicht in Abs 4; das Modell behandelt sie als nicht ausgeschlossen. (5) Ob
Ausbildungskosten nach Abs 1 vorliegen (Spezialkenntnisse, verwertbar, nicht bloß Einschulung) und ob
die Ausbildung erfolgreich war, sind Parameter (Bool, RS0125435, RS0134745).

## Nicht modelliert

* Die Höhe der „tatsächlich aufgewendeten“ Kosten und ihre Abgrenzung von Einschulungskosten.
* Die Vereitelung des Ausbildungserfolgs durch den Arbeitnehmer (RS0134745) wird als erfolgreiche
  Ausbildung eingegeben.
* Übergangsrecht (§ 19 Abs 1 Z 18 AVRAG, Altvereinbarungen und Kollektivverträge), das richterliche
  Mäßigungsrecht (§ 2e AVRAG), Lehrlinge und Ausbildungen nach dem BAG, Rückforderung von Entgelt, das
  nicht freigestellt fortgezahlt wurde, Aufrechnung gegen das Entgelt (Lohnpfändungsgrenzen, siehe
  Fall 4.2 zur Lohnpfändung; nicht verbunden).
* Die Behandlung der Zeit einer Karenz oder Bildungsteilzeit in der Bindungsdauer (AVRAG §§ 11 ff
  gehören zu AP 59).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AVRAG.Ausbildungskosten

/-- Wie das Arbeitsverhältnis endete, soweit § 2d Abs 3 Z 2 und Abs 4 darauf abstellen. -/
inductive Ende where
  /-- Abs 4 Z 1: Auflösung während der Probezeit (§ 19 Abs 2 AngG oder gleichlautend). -/
  | probezeit
  /-- Abs 4 Z 2: unbegründete Entlassung. -/
  | unbegruendeteEntlassung
  /-- Abs 4 Z 3: begründeter vorzeitiger Austritt. -/
  | begruendeterAustritt
  /-- Abs 4 Z 4: Entlassung wegen dauernder Arbeitsunfähigkeit. -/
  | entlassungArbeitsunfaehigkeit
  /-- Abs 4 Z 5: Kündigung durch den Arbeitgeber; `anVerschuldet` heißt, der Arbeitnehmer hat durch
      schuldhaftes Verhalten begründeten Anlass gegeben. -/
  | kuendigungDurchAG (anVerschuldet : Bool)
  /-- Abs 3 Z 2: Ende vor der Bindungsdauer durch Fristablauf (Befristung). -/
  | befristungAblauf
  /-- Nicht in Abs 4: Kündigung durch den Arbeitnehmer. -/
  | kuendigungDurchAN
  /-- Nicht in Abs 4: einvernehmliche Auflösung. -/
  | einvernehmlich
  /-- Nicht in Abs 4: berechtigte Entlassung durch den Arbeitgeber. -/
  | berechtigteEntlassung
  /-- Nicht in Abs 4: unbegründeter vorzeitiger Austritt des Arbeitnehmers. -/
  | unbegruendeterAustritt
  deriving DecidableEq, Repr

/-- Vereinbarung und Ausbildung, soweit § 2d darauf abstellt. -/
structure Vereinbarung where
  /-- Abs 2 Satz 1: Es gibt eine schriftliche Vereinbarung. -/
  schriftlich : Bool
  /-- RS0127499: Die Vereinbarung wurde vor der Ausbildung geschlossen und nennt die konkrete Höhe
      der zu ersetzenden Kosten. -/
  vorAusbildungMitHoehe : Bool
  /-- Abs 1: Es handelt sich um Ausbildungskosten (Spezialkenntnisse, verwertbar, nicht bloß
      Einschulung) einer erfolgreich absolvierten Ausbildung (unbestimmte Begriffe, Parameter). -/
  ausbildungskosten : Bool
  /-- Abs 3 Z 1: Der Arbeitnehmer war beim Abschluss minderjährig. -/
  minderjaehrig : Bool
  /-- Abs 3 Z 1: Die Zustimmung des gesetzlichen Vertreters liegt vor. -/
  zustimmungVertreter : Bool
  /-- Abs 3 Z 3: Die Rückerstattungshöhe ist aliquot, monatsweise bis zum Ende der zulässigen
      Bindungsdauer berechnet, vereinbart. -/
  aliquotVereinbart : Bool
  /-- Vereinbarte Bindungsdauer in Monaten ab dem Ende der Ausbildung. -/
  bindungMonate : Nat
  /-- Abs 3 Z 2: „besonderer Fall“, in dem acht statt vier Jahre zulässig sind (Parameter). -/
  besondererFall : Bool
  /-- Tatsächlich aufgewendete Ausbildungskosten in Cent. -/
  kosten : Nat
  /-- Abs 2 Satz 2: Der Arbeitnehmer war für die Ausbildung von der Dienstleistung freigestellt. -/
  freigestellt : Bool
  /-- Abs 2 Satz 2: während der Ausbildung fortgezahltes Entgelt in Cent. -/
  fortgezahltesEntgelt : Nat
  deriving DecidableEq, Repr

/-- Gründe, aus denen nichts zurückzuerstatten ist. -/
inductive Grund where
  /-- Abs 2 Satz 1: keine schriftliche Vereinbarung. -/
  | nichtSchriftlich
  /-- RS0127499: nicht vor der Ausbildung oder ohne konkrete Höhe. -/
  | nichtVorAusbildungMitHoehe
  /-- Abs 1: keine Ausbildungskosten im Sinn des Gesetzes. -/
  | keineAusbildungskosten
  /-- Abs 3 Z 1: minderjährig ohne Zustimmung des gesetzlichen Vertreters. -/
  | minderjaehrigOhneZustimmung
  /-- Abs 3 Z 3: nicht aliquot (oder Bindung über der zulässigen Dauer); nach RS0124682 ist die
      ganze Vereinbarung unwirksam. -/
  | nichtAliquot
  /-- Abs 3 Z 2: Ende erst nach der zulässigen Bindungsdauer oder durch Befristung. -/
  | nachBindungOderBefristung
  /-- Abs 4: Das Ende des Arbeitsverhältnisses schließt den Rückersatz aus. -/
  | endeSchliesstAus
  deriving DecidableEq, Repr

/-- Ergebnis: ein Betrag in Cent oder ein Grund, warum nichts zu ersetzen ist. -/
inductive Rueckersatz where
  /-- Zu ersetzender Betrag in Cent (kann null sein, wenn die Bindungsdauer genau erreicht ist). -/
  | betrag (cent : Nat)
  /-- Nichts zu ersetzen, aus dem genannten Grund. -/
  | keiner (grund : Grund)
  deriving DecidableEq, Repr

/-- Abs 4: Beendigungsarten, die den Rückersatz ausschließen. -/
def endeSchliesstAus : Ende → Bool
  | .probezeit => true
  | .unbegruendeteEntlassung => true
  | .begruendeterAustritt => true
  | .entlassungArbeitsunfaehigkeit => true
  | .kuendigungDurchAG anVerschuldet => !anVerschuldet
  | .befristungAblauf => false
  | .kuendigungDurchAN => false
  | .einvernehmlich => false
  | .berechtigteEntlassung => false
  | .unbegruendeterAustritt => false

/-- Längste zulässige Bindungsdauer in Monaten (Abs 3 Z 2): vier Jahre, in besonderen Fällen acht. -/
def hoechstBindung (besondererFall : Bool) : Nat := if besondererFall then 96 else 48

/-- Der aliquote Rückersatz für `m` zurückgelegte Monate bei `b` Monaten Bindung (Abs 3 Z 3):
    `basis * (b - m) / b`, abgerundet. -/
def aliquot (basis b m : Nat) : Nat := basis * (b - m) / b

/-- Die Basis der Rückforderung (Abs 1 und Abs 2 Satz 2): die Ausbildungskosten, dazu das
    fortgezahlte Entgelt, wenn der Arbeitnehmer für die Ausbildung freigestellt war. -/
def basisOf (v : Vereinbarung) : Nat :=
  v.kosten + (if v.freigestellt then v.fortgezahltesEntgelt else 0)

/-- Prüfung des Rückersatzes nach § 2d AVRAG. `monate` sind die vollen Monate vom Ende der Ausbildung
    bis zum Ende des Arbeitsverhältnisses. Die Reihenfolge der Gründe bestimmt nur, welcher zuerst
    gemeldet wird. -/
def rueckersatz (v : Vereinbarung) (ende : Ende) (monate : Nat) : Rueckersatz :=
  if !v.schriftlich then .keiner .nichtSchriftlich
  else if !v.vorAusbildungMitHoehe then .keiner .nichtVorAusbildungMitHoehe
  else if !v.ausbildungskosten then .keiner .keineAusbildungskosten
  else if v.minderjaehrig && !v.zustimmungVertreter then .keiner .minderjaehrigOhneZustimmung
  else if !v.aliquotVereinbart || hoechstBindung v.besondererFall < v.bindungMonate ||
      v.bindungMonate = 0 then .keiner .nichtAliquot
  else if endeSchliesstAus ende then .keiner .endeSchliesstAus
  else if ende = .befristungAblauf || v.bindungMonate ≤ monate ||
      hoechstBindung v.besondererFall < monate then .keiner .nachBindungOderBefristung
  else .betrag (aliquot (basisOf v) v.bindungMonate monate)

/-- Der aliquote Betrag fällt mit jedem Monat nie: später ausgeschieden, nie mehr zu ersetzen. -/
theorem aliquot_antiton (basis b m1 m2 : Nat) (h : m1 ≤ m2) :
    aliquot basis b m2 ≤ aliquot basis b m1 := by
  unfold aliquot
  exact Nat.div_le_div_right (Nat.mul_le_mul_left basis (by omega))

/-- Der aliquote Betrag ist nie höher als die Basis. -/
theorem aliquot_le_basis (basis b m : Nat) : aliquot basis b m ≤ basis := by
  unfold aliquot
  exact Nat.div_le_of_le_mul (by
    rw [Nat.mul_comm b basis]; exact Nat.mul_le_mul_left _ (Nat.sub_le _ _))

/-- Hilfssatz: Jeder geschuldete Betrag ist der aliquote Betrag der Basis. -/
theorem betrag_ist_aliquot (v : Vereinbarung) (ende : Ende) (m c : Nat)
    (h : rueckersatz v ende m = .betrag c) : c = aliquot (basisOf v) v.bindungMonate m := by
  unfold rueckersatz at h
  repeat' split at h
  all_goals first | (cases h; rfl) | (exact absurd h (by simp))

/-- Hauptsatz: Je später das Arbeitsverhältnis (sonst gleich) endet, desto weniger ist zu ersetzen:
    sind beide Beträge geschuldet, ist der spätere nie höher. -/
theorem rueckersatz_antiton (v : Vereinbarung) (ende : Ende) (m1 m2 c1 c2 : Nat) (h : m1 ≤ m2)
    (h1 : rueckersatz v ende m1 = .betrag c1) (h2 : rueckersatz v ende m2 = .betrag c2) :
    c2 ≤ c1 := by
  rw [betrag_ist_aliquot v ende m1 c1 h1, betrag_ist_aliquot v ende m2 c2 h2]
  exact aliquot_antiton _ _ _ _ h

/-- Der Rückersatz übersteigt nie die Ausbildungskosten samt freigestellt fortgezahltem Entgelt. -/
theorem rueckersatz_hoechstens_kosten (v : Vereinbarung) (ende : Ende) (m c : Nat)
    (h : rueckersatz v ende m = .betrag c) :
    c ≤ v.kosten + v.fortgezahltesEntgelt := by
  rw [betrag_ist_aliquot v ende m c h]
  have h1 := aliquot_le_basis (basisOf v) v.bindungMonate m
  have h2 : basisOf v ≤ v.kosten + v.fortgezahltesEntgelt := by
    unfold basisOf; split <;> omega
  exact Nat.le_trans h1 h2

/-- Ohne aliquote Vereinbarung ist nichts zu ersetzen, sofern die vorherigen Hürden genommen sind
    (RS0124682: die ganze Vereinbarung ist unwirksam, nicht bloß gekürzt). -/
theorem nicht_aliquot_nichts (v : Vereinbarung) (ende : Ende) (m : Nat)
    (hs : v.schriftlich = true) (hv : v.vorAusbildungMitHoehe = true)
    (hk : v.ausbildungskosten = true) (hm : (v.minderjaehrig && !v.zustimmungVertreter) = false)
    (ha : v.aliquotVereinbart = false) :
    rueckersatz v ende m = .keiner .nichtAliquot := by
  simp [rueckersatz, hs, hv, hk, hm, ha]

/-- Nach Ablauf der längsten zulässigen Bindungsdauer (hier ohne besonderen Fall, also 48 Monate) ist
    nichts mehr zu ersetzen, sofern die Vereinbarung sonst wirksam ist. -/
theorem nach_bindung_nichts (v : Vereinbarung) (ende : Ende) (m : Nat)
    (hs : v.schriftlich = true) (hv : v.vorAusbildungMitHoehe = true)
    (hk : v.ausbildungskosten = true) (hm : (v.minderjaehrig && !v.zustimmungVertreter) = false)
    (ha : v.aliquotVereinbart = true) (hb : v.besondererFall = false)
    (hd : 48 < m) (hbm : v.bindungMonate ≤ 48) (hn : v.bindungMonate ≠ 0)
    (he : endeSchliesstAus ende = false) :
    rueckersatz v ende m = .keiner .nachBindungOderBefristung := by
  have h1 : ¬ (hoechstBindung v.besondererFall < v.bindungMonate) := by
    simp [hoechstBindung, hb]; omega
  have h2 : hoechstBindung v.besondererFall < m := by simp [hoechstBindung, hb]; omega
  simp [rueckersatz, hs, hv, hk, hm, ha, h1, hn, he, h2]

/-- Wie `nach_bindung_nichts` im besonderen Fall: nach 96 Monaten ist nichts mehr zu ersetzen. -/
theorem nach_bindung_besonderer_fall_nichts (v : Vereinbarung) (ende : Ende) (m : Nat)
    (hs : v.schriftlich = true) (hv : v.vorAusbildungMitHoehe = true)
    (hk : v.ausbildungskosten = true) (hm : (v.minderjaehrig && !v.zustimmungVertreter) = false)
    (ha : v.aliquotVereinbart = true) (hb : v.besondererFall = true)
    (hd : 96 < m) (hbm : v.bindungMonate ≤ 96) (hn : v.bindungMonate ≠ 0)
    (he : endeSchliesstAus ende = false) :
    rueckersatz v ende m = .keiner .nachBindungOderBefristung := by
  have h1 : ¬ (hoechstBindung v.besondererFall < v.bindungMonate) := by
    simp [hoechstBindung, hb]; omega
  have h2 : hoechstBindung v.besondererFall < m := by simp [hoechstBindung, hb]; omega
  simp [rueckersatz, hs, hv, hk, hm, ha, h1, hn, he, h2]

/-- Schließt das Ende des Arbeitsverhältnisses den Rückersatz aus (Abs 4 Z 1 bis 5), ist nichts zu
    ersetzen, sofern die vorherigen Hürden genommen sind. -/
theorem ende_schliesst_aus_kein_rueckersatz (v : Vereinbarung) (ende : Ende) (m : Nat)
    (hs : v.schriftlich = true) (hv : v.vorAusbildungMitHoehe = true)
    (hk : v.ausbildungskosten = true) (hm : (v.minderjaehrig && !v.zustimmungVertreter) = false)
    (ha : v.aliquotVereinbart = true) (hb : v.bindungMonate ≤ hoechstBindung v.besondererFall)
    (hn : v.bindungMonate ≠ 0) (he : endeSchliesstAus ende = true) :
    rueckersatz v ende m = .keiner .endeSchliesstAus := by
  have h1 : ¬ (hoechstBindung v.besondererFall < v.bindungMonate) := by omega
  simp [rueckersatz, hs, hv, hk, hm, ha, h1, hn, he]

/-- In der Probezeit ist nie etwas zu ersetzen, sofern die vorherigen Hürden genommen sind. -/
theorem probezeit_kein_rueckersatz (v : Vereinbarung) (m : Nat)
    (hs : v.schriftlich = true) (hv : v.vorAusbildungMitHoehe = true)
    (hk : v.ausbildungskosten = true) (hm : (v.minderjaehrig && !v.zustimmungVertreter) = false)
    (ha : v.aliquotVereinbart = true) (hb : v.bindungMonate ≤ hoechstBindung v.besondererFall)
    (hn : v.bindungMonate ≠ 0) :
    rueckersatz v .probezeit m = .keiner .endeSchliesstAus := by
  have h1 : ¬ (hoechstBindung v.besondererFall < v.bindungMonate) := by omega
  simp [rueckersatz, hs, hv, hk, hm, ha, h1, hn, endeSchliesstAus]

/-- Kündigt der Arbeitgeber, ohne dass der Arbeitnehmer schuldhaft Anlass gab, ist nichts zu ersetzen,
    sofern die vorherigen Hürden genommen sind (Abs 4 Z 5). -/
theorem ag_kuendigung_kein_rueckersatz (v : Vereinbarung) (m : Nat)
    (hs : v.schriftlich = true) (hv : v.vorAusbildungMitHoehe = true)
    (hk : v.ausbildungskosten = true) (hm : (v.minderjaehrig && !v.zustimmungVertreter) = false)
    (ha : v.aliquotVereinbart = true) (hb : v.bindungMonate ≤ hoechstBindung v.besondererFall)
    (hn : v.bindungMonate ≠ 0) :
    rueckersatz v (.kuendigungDurchAG false) m = .keiner .endeSchliesstAus := by
  have h1 : ¬ (hoechstBindung v.besondererFall < v.bindungMonate) := by omega
  simp [rueckersatz, hs, hv, hk, hm, ha, h1, hn, endeSchliesstAus]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Eine wirksame Vereinbarung: schriftlich vor der Ausbildung mit Höhe, Ausbildungskosten 6 000
    Euro, 36 Monate Bindung, aliquot, volljährig, nicht freigestellt. -/
def beispiel : Vereinbarung :=
  { schriftlich := true, vorAusbildungMitHoehe := true, ausbildungskosten := true,
    minderjaehrig := false, zustimmungVertreter := false, aliquotVereinbart := true,
    bindungMonate := 36, besondererFall := false, kosten := 600000, freigestellt := false,
    fortgezahltesEntgelt := 0 }

/-- Eigene Kündigung nach 12 Monaten: zwei Drittel, 4 000 Euro. -/
example : rueckersatz beispiel .kuendigungDurchAN 12 = .betrag 400000 := by decide

/-- Alle Gründe kommen vor. -/
example : rueckersatz { beispiel with schriftlich := false } .kuendigungDurchAN 12
    = .keiner .nichtSchriftlich := by decide
example : rueckersatz { beispiel with vorAusbildungMitHoehe := false } .kuendigungDurchAN 12
    = .keiner .nichtVorAusbildungMitHoehe := by decide
example : rueckersatz { beispiel with ausbildungskosten := false } .kuendigungDurchAN 12
    = .keiner .keineAusbildungskosten := by decide
example : rueckersatz { beispiel with minderjaehrig := true } .kuendigungDurchAN 12
    = .keiner .minderjaehrigOhneZustimmung := by decide
example : rueckersatz { beispiel with minderjaehrig := true, zustimmungVertreter := true }
    .kuendigungDurchAN 12 = .betrag 400000 := by decide
example : rueckersatz { beispiel with aliquotVereinbart := false } .kuendigungDurchAN 12
    = .keiner .nichtAliquot := by decide
example : rueckersatz { beispiel with bindungMonate := 60 } .kuendigungDurchAN 12
    = .keiner .nichtAliquot := by decide
example : rueckersatz { beispiel with bindungMonate := 60, besondererFall := true }
    .kuendigungDurchAN 12 = .betrag 480000 := by decide
example : rueckersatz beispiel .kuendigungDurchAN 36 = .keiner .nachBindungOderBefristung := by decide
example : rueckersatz beispiel .befristungAblauf 12 = .keiner .nachBindungOderBefristung := by decide
example : rueckersatz beispiel .probezeit 1 = .keiner .endeSchliesstAus := by decide
example : rueckersatz beispiel (.kuendigungDurchAG true) 12 = .betrag 400000 := by decide
example : rueckersatz beispiel (.kuendigungDurchAG false) 12 = .keiner .endeSchliesstAus := by decide

/-- Fortgezahltes Entgelt bei Freistellung (2 000 Euro) kommt dazu (Annahme 3, ebenfalls aliquot). -/
example : rueckersatz { beispiel with freigestellt := true, fortgezahltesEntgelt := 200000 }
    .einvernehmlich 12 = .betrag 533333 := by decide

/-- Beispiel für die Annahmen von `rueckersatz_antiton` (12 und 24 Monate: 4 000 und 2 000 Euro). -/
example : rueckersatz beispiel .kuendigungDurchAN 24 = .betrag 200000 := by decide

end AustrianLawLean.AVRAG.Ausbildungskosten
