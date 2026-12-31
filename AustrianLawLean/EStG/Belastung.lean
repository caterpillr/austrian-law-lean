import AustrianLawLean.EStG.Absetzbetraege

/-!
# Außergewöhnliche Belastung und Behindertenfreibetrag (§§ 34, 35 EStG 1988)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. EStG 1988 § 34 (`NOR40274869`), § 35
(`NOR40274878`); für 2027 Inflationsanpassungsverordnung 2027, BGBl. II Nr. 260/2026, § 3
(`NOR40280617`: 7 579 Euro bei § 34 Abs 4 und § 35 Abs 1; im Modell `Absetzbetraege.betraege2027`).

Zitate:
* **§ 34 Abs 1 EStG:** „Bei der Ermittlung des Einkommens (§ 2 Abs. 2) eines unbeschränkt
  Steuerpflichtigen sind nach Abzug der Sonderausgaben (§ 18) außergewöhnliche Belastungen
  abzuziehen. Die Belastung muß folgende Voraussetzungen erfüllen: 1. Sie muß außergewöhnlich sein
  (Abs. 2). 2. Sie muß zwangsläufig erwachsen (Abs. 3). 3. Sie muß die wirtschaftliche
  Leistungsfähigkeit wesentlich beeinträchtigen (Abs. 4).“
* **§ 34 Abs 4 EStG:** „Die Belastung beeinträchtigt wesentlich die wirtschaftliche
  Leistungsfähigkeit, soweit sie einen vom Steuerpflichtigen von seinem Einkommen (§ 2 Abs. 2 in
  Verbindung mit Abs. 5) vor Abzug der außergewöhnlichen Belastungen zu berechnenden Selbstbehalt
  übersteigt. Der Selbstbehalt beträgt bei einem Einkommen von höchstens 7 300 Euro 6%. mehr als
  7 300 Euro bis 14 600 Euro 8%. mehr als 14 600 Euro bis 36 400 Euro 10%. mehr als 36 400 Euro 12%.
  Der Selbstbehalt vermindert sich um je einen Prozentpunkt – wenn dem Steuerpflichtigen der
  Alleinverdienerabsetzbetrag oder der Alleinerzieherabsetzbetrag zusteht – wenn dem Steuerpflichtigen
  kein Alleinverdiener- oder Alleinerzieherabsetzbetrag zusteht, er aber mehr als sechs Monate im
  Kalenderjahr verheiratet oder eingetragener Partner ist und vom (Ehe-)Partner nicht dauernd getrennt
  lebt und der (Ehe-)Partner Einkünfte im Sinne des § 33 Abs. 4 Z 1 von höchstens 7 411 Euro
  (Anm. 1) jährlich erzielt – für jedes Kind (§ 106).“ Anmerkung 1: für 2027 7 579 Euro.
* **§ 34 Abs 5 EStG:** „Sind im Einkommen sonstige Bezüge im Sinne des § 67 enthalten, dann sind als
  Einkünfte aus nichtselbständiger Arbeit für Zwecke der Berechnung des Selbstbehaltes die zum
  laufenden Tarif zu versteuernden Einkünfte aus nichtselbständiger Arbeit, erhöht um die sonstigen
  Bezüge gemäß § 67 Abs. 1 und 2, anzusetzen.“
* **§ 34 Abs 6 EStG** (Auszug): „Folgende Aufwendungen können ohne Berücksichtigung des
  Selbstbehaltes abgezogen werden: – Aufwendungen zur Beseitigung von Katastrophenschäden […] – Kosten
  einer auswärtigen Berufsausbildung nach Abs. 8. […] – Aufwendungen im Sinne des § 35, die an Stelle
  der Pauschbeträge geltend gemacht werden (§ 35 Abs. 5).“
* **§ 34 Abs 7 Z 1 EStG:** „Unterhaltsleistungen für ein Kind sind durch die Familienbeihilfe, den
  Familienbonus Plus gemäß § 33 Abs. 3a, den Kindermehrbetrag gemäß § 33 Abs. 7 sowie gegebenenfalls
  den Kinderabsetzbetrag gemäß § 33 Abs. 3 abgegolten, und zwar auch dann, wenn nicht der
  Steuerpflichtige selbst, sondern sein mit ihm im gemeinsamen Haushalt lebender (Ehe)Partner (§ 106
  Abs. 3) Anspruch auf diese Beträge hat.“
* **§ 34 Abs 8 EStG:** „Aufwendungen für eine Berufsausbildung eines Kindes außerhalb des Wohnortes
  gelten dann als außergewöhnliche Belastung, wenn im Einzugsbereich des Wohnortes keine entsprechende
  Ausbildungsmöglichkeit besteht. Diese außergewöhnliche Belastung wird durch Abzug eines
  Pauschbetrages von 110 Euro pro Monat der Berufsausbildung berücksichtigt.“
* **§ 35 Abs 1 EStG** (Auszug): „Hat der Steuerpflichtige außergewöhnliche Belastungen – durch eine
  eigene körperliche oder geistige Behinderung, […] und erhält weder der Steuerpflichtige noch sein
  (Ehe-)Partner noch sein Kind eine pflegebedingte Geldleistung (Pflegegeld, Pflegezulage, Blindengeld
  oder Blindenzulage), so steht ihm jeweils ein Freibetrag (Abs. 3) zu.“
* **§ 35 Abs 3 EStG:** „Es wird jährlich gewährt bei einer Minderung der Erwerbsfähigkeit von ein
  Freibetrag von Euro 25% bis 34% 124 35% bis 44% 164 45% bis 54% 401 55% bis 64% 486 65% bis 74% 599
  75% bis 84% 718 85% bis 94% 837 ab 95% 1.198.“
* **§ 35 Abs 5 EStG:** „Anstelle des Freibetrages können auch die tatsächlichen Kosten aus dem Titel
  der Behinderung geltend gemacht werden (§ 34 Abs. 6).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** LStR 2002 Rz 835 und 873 (BMF-Findok, Fassung 26 ab 18. 12. 2025, GZ 2025-0.951.634; Kapitelfassung jeweils ab 4. 12. 2024; abgerufen am 14. 12. 2026; Quelle: Bundesministerium für Finanzen, Findok):
* **LStR 2002 Rz 835** (Abschnitt 12.3.6; Register-Id `bmf-findok/lstr-2002/rz-835`): „Die Höhe des Selbstbehaltes wird durch Anwendung des jeweils zutreffenden Prozentsatzes nach § 34 Abs. 4 EStG 1988 auf die Bemessungsgrundlage ermittelt.“ Und: „Der Selbstbehalt vermindert sich um je einen Prozentpunkt, wenn dem Steuerpflichtigen der Alleinverdienerabsetzbetrag oder der Alleinerzieherabsetzbetrag zusteht, und/oder für jedes Kind (§ 106 EStG 1988)“. Verhältnis zum modellierten Gesetz (§ 34 Abs 4 EStG 1988, `NOR40274869`): **deckt** die Staffel 6, 8, 10 und 12 Prozent bei 7 300, 14 600 und 36 400 Euro (`grundProzent`) und die Verminderung um je einen Prozentpunkt (`verminderung`, `prozent`, `selbstbehaltCent`). Die Randzahl nennt auch die Verminderung für den Partner, dessen Einkünfte den Höchstbetrag nach § 33 Abs 4 Z 1 nicht übersteigen, nur mit Verweis auf Rz 773 und 774 (im Modell `partnerUnterGrenze`).
* **LStR 2002 Rz 873** (Abschnitt 12.7.1; Register-Id `bmf-findok/lstr-2002/rz-873`): „Bei Vorliegen dieser Voraussetzungen wird die außergewöhnliche Belastung durch einen Pauschbetrag von 110 Euro monatlich (1.320 Euro jährlich) berücksichtigt.“ Und: „Der Pauschbetrag ist nicht um den Selbstbehalt zu kürzen“. Verhältnis zum modellierten Gesetz (§ 34 Abs 8 und Abs 6 EStG 1988, `NOR40274869`): **deckt** den Pauschbetrag von 110 Euro je Monat (`auswaertigeAusbildungCent`) und den Abzug ohne Selbstbehalt (Abs 6). Die Randzahl **ergänzt**, dass höhere tatsächlich nachgewiesene Kosten nicht berücksichtigt werden (das Modell kennt keinen Nachweis höherer Kosten) und dass die Gewährung nicht auf Kinder im Sinn des § 106 EStG beschränkt ist (nicht auf die Zeit des Familienbeihilfebezugs). Die Randzahl stützt sich dafür auf Rechtsprechung des VwGH, die hier nicht gelesen ist (**offen**).

## Rechtsprechung

Abgefragt: `ris.py judikatur "EStG 1988 §34 Abs4" --gericht Vwgh` (12 Treffer, die ersten zehn
gesichtet).
* VwGH 19.2.2025, Ra 2024/13/0110, ECLI:AT:VWGH:2025:RA2024130110.L02: »Diesfalls hat der
  Steuerpflichtige die Wahl, entweder die Freibeträge gemäß § 35 Abs. 3 EStG 1988 oder seine
  tatsächlichen Aufwendungen (dann ohne Selbstbehalt) geltend zu machen.« Umgesetzt in
  `behinderungAbzugCent`. Der Rechtssatz verlangt dafür die amtliche Bescheinigung der Behinderung
  (§ 35 Abs 2); sie ist hier Teil der Annahme „Freibetrag steht zu“.
* VwGH 18.2.2021, Ra 2019/15/0113, ECLI:AT:VWGH:2021:RA2019150113.L03: »Gemäß § 35 Abs. 1 EStG 1988
  kann auch der (Ehe-)Partner die behinderungsbedingten Mehraufwendungen geltend machen, sofern entweder
  Anspruch auf den Alleinverdienerabsetzbetrag besteht oder die Einkünfte des (Ehe-)Partners höchstens
  6.000 Euro jährlich betragen.« (Nicht modelliert; die Zahl 6 000 Euro steht im Rechtssatz noch als
  Grenze, der Gesetzestext nennt heute 7 411 Euro.)

## Befunde

* **Der Selbstbehalt ist ein Satz auf das ganze Einkommen, nicht gestaffelt (`selbstbehalt_sprung`):**
  Bei 7 300,00 Euro Einkommen sind es 438 Euro, bei 7 300,01 Euro schon 584 Euro. Ein Cent mehr Einkommen
  kostet 146 Euro Selbstbehalt. So liest das Modell den Wortlaut „bei einem Einkommen von höchstens … 6%“.
* **Der Selbstbehalt wächst mit dem Einkommen (`selbstbehalt_monoton`) und sinkt mit jedem Kind
  (`kind_senkt_selbstbehalt`).** Der Prozentsatz kann nicht unter null fallen (Modell, der Wortlaut sagt
  dazu nichts): 12 % und mehr als zwölf Prozentpunkte Verminderung gibt es nicht.
* **Der abzugsfähige Betrag sinkt mit steigendem Einkommen (`abzug_antiton_einkommen`)** und ist nie
  höher als die Belastung (`abzug_hoechstens_belastung`).
* **Die Freibeträge für Behinderte wachsen mit dem Grad (`freibetrag_monoton`),** gibt es aber nicht bei
  Pflegegeld der behinderten Person (`freibetrag_nicht_bei_pflegegeld`). Der Freibetrag und die tatsächlichen
  Kosten sind eine Wahl, kein Zusammenzählen (`behinderung_ist_wahl`).
* **Ob das Pflegegeld einer anderen Person den Freibetrag ausschließt, ist offen (Offenes Recht Befund 18).** Der
  Schlussteil verneint für drei Personen zusammen („weder der Steuerpflichtige noch sein (Ehe-)Partner noch sein
  Kind“) und gibt dann „jeweils“ einen Freibetrag. Die Lesarten weichen ab genau dann, wenn nur eine andere Person
  Pflegegeld bezieht (`freibetrag_lesarten_weichen_ab_gdw`); das Modell rechnete bisher still mit dem Ausschluss
  für alle und liefert jetzt kein Ergebnis. **LStR 2002 Rz 852** (Register-Id `bmf-findok/lstr-2002/rz-852`) liest
  für Kinder je Person: „Voraussetzung dafür ist, dass für dieses Kind keine pflegebedingte Geldleistung bezogen
  wird.“ VwGH: Rechtssätze zu § 35 mit dem Suchwort Pflegegeld (7 Treffer, 28. Dezember 2026), keiner zu dieser
  Frage.
* **Kindesunterhalt ist nie eine außergewöhnliche Belastung (`kindesunterhalt_abgegolten`)** (Abs 7 Z 1).

**Annahmen:** Das Einkommen ist in Cent und enthält die Sechstel-Bezüge (Abs 5) schon (Parameter);
die Selbstbehalt-Prozente bilden das Modell als ganze Prozente, der Betrag wird auf ganze Cent
abgerundet.

## Nicht modelliert

* Die Prüfung der drei Voraussetzungen (außergewöhnlich, zwangsläufig, wesentlich beeinträchtigend:
  Abs 2 bis 3, Rechtsprechung dazu), die Zuordnung (kein Abzug als Betriebsausgabe, Werbungskosten,
  Sonderausgabe) und der Abzug „nach Abzug der Sonderausgaben“ (Reihenfolge im Aufrufer).
* Abs 6 im Einzelnen (Katastrophenschäden nur als Parameter ohne Selbstbehalt, Mehraufwendungen bei
  erhöhter Familienbeihilfe), Abs 7 Z 2 bis 5 (Unterhalt an Ex-Partner und andere), die Einzugsbereichs-Prüfung
  der Berufsausbildung (Abs 8), die Verordnung nach § 34 Abs 6 und § 35 Abs 7 (Krankendiätverpflegung,
  Hörgeräte u. a.).
* Der Grad der Behinderung und seine Bescheinigung (§ 35 Abs 2), die Aufteilung bei mehreren
  Berechtigten (Abs 4), mehrere Arbeitgeber (Abs 6) und die Datenübermittlung (Abs 8).

**Ab 1. Jänner 2027** (BGBl. I Nr. 129/2026, § 124b Z 505 und 509): § 34 Abs 4 nennt 7 579 Euro, § 35 Abs 1 und 7 sprechen nur noch von „Behinderung“. Die Grenze des Partners ist im Modell Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34, 35 EStG, VwGH Ra 2024/13/0110, Ra 2019/15/0113 | `selbstbehalt_sprung`, `selbstbehalt_monoton`, `kind_senkt_selbstbehalt`, `abzug_antiton_einkommen`, `behinderung_ist_wahl`

namespace AustrianLawLean.EStG.Belastung

open Absetzbetraege (Betraege)

/-! ## Der Selbstbehalt (§ 34 Abs 4) -/

/-- § 34 Abs 4 Satz 2: Der Grundsatz des Selbstbehalts in ganzen Prozent bei einem Einkommen von
    `einkommenCent` Cent: bis 7 300 Euro 6, bis 14 600 Euro 8, bis 36 400 Euro 10, darüber 12. -/
def grundProzent (einkommenCent : Nat) : Nat :=
  if einkommenCent ≤ 730000 then 6
  else if einkommenCent ≤ 1460000 then 8
  else if einkommenCent ≤ 3640000 then 10 else 12

/-- Die Verhältnisse, die den Selbstbehalt vermindern. -/
structure Verhaeltnisse where
  /-- Der Alleinverdiener- oder Alleinerzieherabsetzbetrag steht zu. -/
  avabOderAeab : Bool := false
  /-- Kein AVAB/AEAB, aber mehr als sechs Monate verheiratet, nicht dauernd getrennt, und der Partner
      erzielt Einkünfte im Sinne des § 33 Abs 4 Z 1 von höchstens `partnerGrenze` Euro. -/
  partnerUnterGrenze : Bool := false
  /-- Die Zahl der Kinder (§ 106). -/
  kinder : Nat := 0

/-- Die Zahl der Prozentpunkte, um die sich der Selbstbehalt vermindert: je einer für AVAB/AEAB oder
    (wenn der nicht zusteht) für den einkommensschwachen Partner, dazu einer je Kind. -/
def verminderung (v : Verhaeltnisse) : Nat :=
  (if v.avabOderAeab || v.partnerUnterGrenze then 1 else 0) + v.kinder

/-- Der Prozentsatz des Selbstbehalts (nicht unter null, Annahme des Modells). -/
def prozent (v : Verhaeltnisse) (einkommenCent : Nat) : Nat := grundProzent einkommenCent - verminderung v

/-- Der Selbstbehalt in Cent. -/
def selbstbehaltCent (v : Verhaeltnisse) (einkommenCent : Nat) : Nat :=
  einkommenCent * prozent v einkommenCent / 100

/-- Der Grundsatz ist nie höher als 12 und nie niedriger als 6. -/
theorem grundProzent_schranken (e : Nat) : 6 ≤ grundProzent e ∧ grundProzent e ≤ 12 := by
  unfold grundProzent
  (repeat' split) <;> omega

/-- Der Grundsatz wächst mit dem Einkommen. -/
theorem grundProzent_monoton {a b : Nat} (h : a ≤ b) : grundProzent a ≤ grundProzent b := by
  unfold grundProzent
  (repeat' split) <;> omega

/-- Der Selbstbehalt wächst mit dem Einkommen. -/
theorem selbstbehalt_monoton (v : Verhaeltnisse) {a b : Nat} (h : a ≤ b) :
    selbstbehaltCent v a ≤ selbstbehaltCent v b := by
  unfold selbstbehaltCent prozent
  apply Nat.div_le_div_right
  have h1 := grundProzent_monoton h
  calc a * (grundProzent a - verminderung v) ≤ b * (grundProzent a - verminderung v) :=
        Nat.mul_le_mul_right _ h
    _ ≤ b * (grundProzent b - verminderung v) := Nat.mul_le_mul_left _ (by omega)

/-- Jedes weitere Kind senkt den Selbstbehalt nie. -/
theorem kind_senkt_selbstbehalt (v : Verhaeltnisse) (e : Nat) :
    selbstbehaltCent { v with kinder := v.kinder + 1 } e ≤ selbstbehaltCent v e := by
  have hv : verminderung { v with kinder := v.kinder + 1 } = verminderung v + 1 := by
    simp only [verminderung]
    omega
  unfold selbstbehaltCent prozent
  rw [hv]
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  omega

/-- Der Sprung bei 7 300 Euro: 438 Euro Selbstbehalt bei 7 300,00 Euro, 584 Euro bei 7 300,01 Euro. -/
theorem selbstbehalt_sprung :
    selbstbehaltCent {} 730000 = 43800 ∧ selbstbehaltCent {} 730001 = 58400 := by
  decide

/-- Die Verminderung gibt es nur einmal für Alleinverdiener (oder Partner), dazu je Kind: Bei
    20 000 Euro Einkommen (10 %), AVAB und zwei Kindern bleiben 7 %, 1 400 Euro. -/
theorem beispiel_verminderung :
    prozent { avabOderAeab := true, kinder := 2 } 2000000 = 7 ∧
    selbstbehaltCent { avabOderAeab := true, kinder := 2 } 2000000 = 140000 ∧
    prozent {} 2000000 = 10 ∧
    prozent { partnerUnterGrenze := true } 2000000 = 9 ∧
    prozent { kinder := 20 } 2000000 = 0 := by
  decide

/-- Die Partnergrenze in Cent nach den Beträgen des Jahres (7 411 Euro 2026, 7 579 Euro 2027):
    Der Partner erzielt Einkünfte von höchstens dieser Grenze. -/
def partnerUnterGrenze (b : Betraege) (partnerEinkuenfteCent : Nat) : Bool :=
  partnerEinkuenfteCent ≤ 100 * b.partnerGrenze

/-- Die Partnergrenze 2027 liegt über der von 2026: Wer 2026 knapp darüber lag (7 500 Euro), kann 2027
    darunter liegen. -/
theorem partnergrenze_2026_2027 :
    partnerUnterGrenze Absetzbetraege.betraege2026 750000 = false ∧
    partnerUnterGrenze Absetzbetraege.betraege2027 750000 = true := by
  decide

/-! ## Der Abzug (§ 34 Abs 1 und 4) -/

/-- § 34 Abs 4: Als außergewöhnliche Belastung abzugsfähig ist, was den Selbstbehalt übersteigt. -/
def abzugCent (v : Verhaeltnisse) (einkommenCent belastungCent : Nat) : Nat :=
  belastungCent - min belastungCent (selbstbehaltCent v einkommenCent)

/-- Der Abzug ist nie höher als die Belastung. -/
theorem abzug_hoechstens_belastung (v : Verhaeltnisse) (e b : Nat) : abzugCent v e b ≤ b := by
  unfold abzugCent
  omega

/-- Ein höheres Einkommen bedeutet nie einen höheren Abzug. -/
theorem abzug_antiton_einkommen (v : Verhaeltnisse) {a b : Nat} (h : a ≤ b) (belastung : Nat) :
    abzugCent v b belastung ≤ abzugCent v a belastung := by
  have := selbstbehalt_monoton v h
  unfold abzugCent
  omega

/-- Bis zum Selbstbehalt gibt es nichts. -/
theorem unter_selbstbehalt_nichts (v : Verhaeltnisse) (e b : Nat) (h : b ≤ selbstbehaltCent v e) :
    abzugCent v e b = 0 := by
  unfold abzugCent
  omega

/-- Beispiel für beide Ausgänge: Einkommen 30 000 Euro, kinderlos, ledig: Selbstbehalt 3 000 Euro;
    eine Belastung von 2 500 Euro: nichts; von 5 000 Euro: 2 000 Euro abziehbar. -/
theorem beispiel_abzug :
    abzugCent {} 3000000 250000 = 0 ∧ abzugCent {} 3000000 500000 = 200000 := by
  decide

/-- § 34 Abs 8: Kosten einer auswärtigen Berufsausbildung eines Kindes: Pauschbetrag 110 Euro je Monat
    der Berufsausbildung (ohne Selbstbehalt), in Cent. Dass im Einzugsbereich keine entsprechende
    Ausbildung besteht, ist `keineAusbildungImEinzugsbereich`. -/
def auswaertigeAusbildungCent (keineAusbildungImEinzugsbereich : Bool) (monate : Nat) : Nat :=
  if keineAusbildungImEinzugsbereich then 11000 * monate else 0

/-- § 34 Abs 7 Z 1: Unterhaltsleistungen für ein Kind sind durch Familienbeihilfe und die
    Absetzbeträge abgegolten; als außergewöhnliche Belastung (Cent) zählt dafür nichts. -/
def kindesunterhaltAbzugCent (_unterhaltCent : Nat) : Nat := 0

/-- Kindesunterhalt ist nie abzugsfähig. -/
theorem kindesunterhalt_abgegolten (u : Nat) : kindesunterhaltAbzugCent u = 0 := rfl

/-! ## Freibetrag für Behinderte (§ 35) -/

/-- § 35 Abs 3: Der jährliche Freibetrag in ganzen Euro nach dem Grad der Behinderung in Prozent
    (Minderung der Erwerbsfähigkeit); unter 25 % keiner. -/
def freibetragEuro (grad : Nat) : Nat :=
  if grad < 25 then 0 else if grad < 35 then 124 else if grad < 45 then 164
  else if grad < 55 then 401 else if grad < 65 then 486 else if grad < 75 then 599
  else if grad < 85 then 718 else if grad < 95 then 837 else 1198

/-- Lesart A zu § 35 Abs 1 Schlussteil (Wortlaut, „weder … noch … noch“): Bezieht irgendeine der drei Personen
    (Steuerpflichtiger, (Ehe-)Partner, Kind) eine pflegebedingte Geldleistung, steht kein Freibetrag zu. `eigene`:
    die Person, für deren Behinderung der Freibetrag geltend gemacht wird, bezieht sie; `andere`: eine der anderen. -/
def freibetragLesartGesamtCent (grad : Nat) (eigene andere : Bool) : Nat :=
  if eigene || andere then 0 else 100 * freibetragEuro grad

/-- Lesart B zu § 35 Abs 1 Schlussteil (je Person): Nur die Leistung der behinderten Person schadet. -/
def freibetragLesartPersonCent (grad : Nat) (eigene : Bool) : Nat :=
  if eigene then 0 else 100 * freibetragEuro grad

/-- Die Lesarten weichen genau dann ab, wenn nur eine andere Person die Geldleistung bezieht und der Grad der
    Behinderung einen Freibetrag gibt. -/
theorem freibetrag_lesarten_weichen_ab_gdw (grad : Nat) (eigene andere : Bool) :
    freibetragLesartGesamtCent grad eigene andere ≠ freibetragLesartPersonCent grad eigene ↔
      eigene = false ∧ andere = true ∧ 0 < freibetragEuro grad := by
  unfold freibetragLesartGesamtCent freibetragLesartPersonCent
  cases eigene <;> cases andere <;> simp <;> omega

/-- § 35 Abs 1 und 3: Der Freibetrag in Cent. Stimmen die beiden Lesarten des Schlussteils nicht überein, ist das
    Ergebnis `none`. -/
def freibetragCent (grad : Nat) (eigene andere : Bool) : Option Nat :=
  if freibetragLesartGesamtCent grad eigene andere = freibetragLesartPersonCent grad eigene then
    some (freibetragLesartPersonCent grad eigene)
  else none

set_option maxHeartbeats 1000000 in
/-- Ein höherer Grad gibt nie einen niedrigeren Freibetrag (in Euro). -/
theorem freibetragEuro_monoton {a b : Nat} (h : a ≤ b) : freibetragEuro a ≤ freibetragEuro b := by
  unfold freibetragEuro
  (repeat' split) <;> omega

/-- Ein höherer Grad gibt nie einen niedrigeren Freibetrag, wo beide bestimmt sind. -/
theorem freibetrag_monoton {a b : Nat} (h : a ≤ b) (eigene andere : Bool) (x y : Nat)
    (hx : freibetragCent a eigene andere = some x) (hy : freibetragCent b eigene andere = some y) : x ≤ y := by
  have := freibetragEuro_monoton h
  unfold freibetragCent freibetragLesartGesamtCent freibetragLesartPersonCent at hx hy
  cases eigene <;> cases andere <;> simp at hx hy <;> omega

/-- Bezieht die behinderte Person selbst Pflegegeld, gibt es keinen Freibetrag, in beiden Lesarten. -/
theorem freibetrag_nicht_bei_pflegegeld (grad : Nat) (andere : Bool) : freibetragCent grad true andere = some 0 := by
  simp [freibetragCent, freibetragLesartGesamtCent, freibetragLesartPersonCent]

/-- § 35 Abs 5 und § 34 Abs 6: Der Steuerpflichtige wählt den Freibetrag oder die tatsächlichen
    Kosten (ohne Selbstbehalt), im Modell das Größere von beiden; die Kosten vermindert um die
    pflegebedingten Geldleistungen (Abs 6 Teilstrich 5, hier schon abgezogen). Ist der Freibetrag offen, ist das
    Ergebnis nur bestimmt, wenn die Kosten ihn in jeder Lesart erreichen. -/
def behinderungAbzugCent (grad : Nat) (eigene andere : Bool) (tatsaechlichCent : Nat) : Option Nat :=
  match freibetragCent grad eigene andere with
  | some f => some (max f tatsaechlichCent)
  | none => if freibetragLesartPersonCent grad eigene ≤ tatsaechlichCent then some tatsaechlichCent else none

/-- Es ist eine Wahl, kein Zusammenzählen: Ein bestimmter Abzug ist genau eine der beiden Größen. -/
theorem behinderung_ist_wahl (g : Nat) (e o : Bool) (t v : Nat) (h : behinderungAbzugCent g e o t = some v) :
    freibetragCent g e o = some v ∨ v = t := by
  unfold behinderungAbzugCent at h
  split at h
  · rename_i f hf
    simp only [Option.some.injEq] at h
    have : v = f ∨ v = t := by omega
    rcases this with h1 | h1
    · left; rw [hf, h1]
    · exact Or.inr h1
  · split at h
    · simp only [Option.some.injEq] at h
      exact Or.inr h.symm
    · simp at h

/-- Beispiele: Grad 60 %: 486 Euro; Grad 100 %: 1 198 Euro; bei eigenem Pflegegeld keiner; bezieht nur eine andere
    Person Pflegegeld, ist er offen, außer die tatsächlichen Kosten erreichen ihn; unter 25 % gibt es nichts, auch dann. -/
theorem beispiele_freibetrag :
    freibetragCent 60 false false = some 48600 ∧ freibetragCent 100 false false = some 119800 ∧
    freibetragCent 60 true false = some 0 ∧ freibetragCent 60 false true = none ∧
    freibetragCent 24 false true = some 0 ∧
    behinderungAbzugCent 60 false false 200000 = some 200000 ∧
    behinderungAbzugCent 60 false false 10000 = some 48600 ∧
    behinderungAbzugCent 60 false true 48600 = some 48600 ∧
    behinderungAbzugCent 60 false true 48599 = none := by
  decide

end AustrianLawLean.EStG.Belastung
