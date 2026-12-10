import AustrianLawLean.EO.Existenzminimum

/-!
# Allgemeine Voraussetzungen für einen Aufenthaltstitel (§ 11 NAG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. NAG § 11 (`NOR40239020`, in Kraft seit
7. März 2023). Den Richtsatz (§ 293 ASVG, `NOR40270820`) nennt das Modul mit den Beträgen der
Anmerkungen des RIS.

Zitate:
* **§ 11 Abs 1 NAG:** „Aufenthaltstitel dürfen einem Fremden nicht erteilt werden, wenn 1. gegen ihn ein
  aufrechtes Einreiseverbot gemäß § 53 FPG oder ein aufrechtes Aufenthaltsverbot gemäß § 67 FPG besteht;
  2. gegen ihn ein aufrechtes Einreiseverbot (Art. 3 Z 6 der Rückführungsrichtlinie) eines anderen
  EWR-Mitgliedstaats oder der Schweiz besteht; 2a. gegen ihn eine Rückkehrentscheidung (Art. 3 Z 4 der
  Rückführungsrichtlinie) eines anderen EWR-Mitgliedstaats oder der Schweiz besteht; 3. gegen ihn eine
  durchsetzbare Rückkehrentscheidung erlassen wurde und seit seiner Ausreise nicht bereits achtzehn
  Monate vergangen sind, sofern er nicht einen Antrag gemäß § 21 Abs. 1 eingebracht hat, nachdem er
  seiner Ausreiseverpflichtung freiwillig nachgekommen ist; 4. eine Aufenthaltsehe, Aufenthaltspartnerschaft
  oder Aufenthaltsadoption (§ 30 Abs. 1 oder 2) vorliegt; 5. eine Überschreitung der Dauer des erlaubten
  visumfreien oder visumpflichtigen Aufenthalts im Zusammenhang mit § 21 Abs. 6 vorliegt oder 6. er in
  den letzten zwölf Monaten wegen Umgehung der Grenzkontrolle oder nicht rechtmäßiger Einreise in das
  Bundesgebiet rechtskräftig bestraft wurde.“
* **§ 11 Abs 2 NAG:** „Aufenthaltstitel dürfen einem Fremden nur erteilt werden, wenn 1. der Aufenthalt
  des Fremden nicht öffentlichen Interessen widerstreitet; 2. der Fremde einen Rechtsanspruch auf eine
  Unterkunft nachweist, die für eine vergleichbar große Familie als ortsüblich angesehen wird; 3. der
  Fremde über einen alle Risken abdeckenden Krankenversicherungsschutz verfügt und diese Versicherung in
  Österreich auch leistungspflichtig ist; 4. der Aufenthalt des Fremden zu keiner finanziellen Belastung
  einer Gebietskörperschaft führen könnte; 5. durch die Erteilung eines Aufenthaltstitels die Beziehungen
  der Republik Österreich zu einem anderen Staat oder einem anderen Völkerrechtssubjekt nicht wesentlich
  beeinträchtigt werden; 6. der Fremde im Fall eines Verlängerungsantrages (§ 24) das Modul 1 der
  Integrationsvereinbarung gemäß § 9 Integrationsgesetz (IntG), BGBl. I Nr. 68/2017, rechtzeitig erfüllt
  hat, und 7. in den Fällen der §§ 58 und 58a seit der Ausreise in einen Drittstaat gemäß § 58 Abs. 5
  mehr als vier Monate vergangen sind.“
* **§ 11 Abs 3 Satz 1 NAG:** „Ein Aufenthaltstitel kann trotz Vorliegens eines Erteilungshindernisses
  gemäß Abs. 1 Z 2a, 3, 5 oder 6 sowie trotz Ermangelung einer Voraussetzung gemäß Abs. 2 Z 1 bis 7
  erteilt werden, wenn dies zur Aufrechterhaltung des Privat- und Familienlebens im Sinne des Art. 8 der
  Konvention zum Schutze der Menschenrechte und Grundfreiheiten (Europäische Menschenrechtskonvention –
  EMRK), BGBl. Nr. 210/1958, geboten ist.“
* **§ 11 Abs 4 NAG:** „Der Aufenthalt eines Fremden widerstreitet dem öffentlichen Interesse (Abs. 2
  Z 1), wenn 1. sein Aufenthalt die öffentliche Ordnung oder Sicherheit gefährden würde oder 2. der
  Fremde ein Naheverhältnis zu einer extremistischen oder terroristischen Gruppierung hat […]“
* **§ 11 Abs 5 Satz 1 und 2 NAG:** „Der Aufenthalt eines Fremden führt zu keiner finanziellen Belastung
  einer Gebietskörperschaft (Abs. 2 Z 4), wenn der Fremde feste und regelmäßige eigene Einkünfte hat, die
  ihm eine Lebensführung ohne Inanspruchnahme von Sozialhilfeleistungen der Gebietskörperschaften
  ermöglichen und der Höhe nach den Richtsätzen des § 293 des Allgemeinen Sozialversicherungsgesetzes
  (ASVG), BGBl. Nr. 189/1955, entsprechen. Feste und regelmäßige eigene Einkünfte werden durch
  regelmäßige Aufwendungen geschmälert, insbesondere durch Mietbelastungen, Kreditbelastungen,
  Pfändungen und Unterhaltszahlungen an Dritte nicht im gemeinsamen Haushalt lebende Personen.“
* **§ 11 Abs 5 Satz 3 NAG:** „Dabei bleibt einmalig ein Betrag bis zu der in § 292 Abs. 3 zweiter Satz
  ASVG festgelegten Höhe unberücksichtigt und führt zu keiner Erhöhung der notwendigen Einkünfte im
  Sinne des ersten Satzes.“
* **§ 293 Abs 1 lit a ASVG** (Richtsatz, `NOR40270820`): „wenn sie mit dem Ehegatten/der Ehegattin oder
  dem/der eingetragenen Partner/in, der/die seinen/ihren rechtmäßigen Aufenthalt im Inland hat, im
  gemeinsamen Haushalt leben 1751,56 € (Anm. 1)“ und „wenn die Voraussetzungen nach sublit. aa nicht
  zutreffen 1 110,26 € (Anm. 2)“; „Der Richtsatz nach lit. a erhöht sich um 171,31 € (Anm. 6) für jedes
  Kind (§ 252), dessen Nettoeinkommen den Richtsatz für einfach verwaiste Kinder bis zur Vollendung des
  24. Lebensjahres nicht erreicht“. Die Anmerkungen nennen für 2026: Anm. 1 „2 064,12 €“, Anm. 2
  „1 308,39 €“, Anm. 6 „201,88 €“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NAG §11" --gericht Vwgh`. Der VwGH-Rechtssatz zu Ra 2023/22/0151
(ECLI:AT:VWGH:2026:RA2023220151.L01) lautet im ersten Satz: „Der gemäß § 11 Abs. 2 Z 4 NAG 2005
geforderte Unterhalt darf grundsätzlich auch durch Sparguthaben gedeckt werden“; Guthaben dürfen nicht
aus illegalen Quellen stammen, die unbekannte Herkunft allein genügt aber nicht, ihnen die Eigenschaft
abzusprechen, zum Unterhalt herangezogen zu werden. Das Modul rechnet nur mit laufenden Einkünften
(Sparguthaben sind nicht modelliert). Ra 2024/22/0096 (ECLI:AT:VWGH:2026:RA2024220096.L01 ff.) betrifft
Art. 8 EMRK im Rahmen des § 11 Abs 3; nicht im Wortlaut zitiert.

Am 10. Dezember 2026 zusätzlich gesichtet (die zwei VwGH-Entscheidungen Ra 2024/22/0067 vom 4. 11. 2026 und Ra 2023/22/0017
vom 17. 11. 2026, je Rechtssätze mit Hinweis auf einen Stammrechtssatz):
* **Gefährdung nach § 11 Abs 4 Z 1** (Ra 2024/22/0067, ECLI:AT:VWGH:2026:RA2024220067.L01): „Bei der Prüfung, ob die Annahme, dass der
  (weitere) Aufenthalt des Fremden die öffentliche Ordnung oder Sicherheit gefährden würde, gerechtfertigt ist, muss eine das
  Gesamtverhalten des Fremden berücksichtigende Prognosebeurteilung vorgenommen werden.“ Und, im selben Rechtssatz: „Dabei hat die
  Behörde im Fall von strafgerichtlichen Verurteilungen gestützt auf das diesen zu Grunde liegende Fehlverhalten (zu ergänzen: unter
  Berücksichtigung der Art und Schwere der Straftat) eine Gefährdungsprognose zu treffen.“ Nach ECLI:AT:VWGH:2026:RA2024220067.L02
  (Ra 2024/22/0067): „[…] können durchaus auch länger zurückliegende Straftaten berücksichtigt werden, ebenso schließt eine schon
  erfolgte Tilgung einer Verurteilung deren Berücksichtigung nicht aus“. Das Modell rechnet die Gefährdung nicht aus, sie ist
  Parameter (`oeffentlichesInteresseGewahrt`); die Rechtssätze bestätigen, dass sie eine Prognose im Einzelfall ist, und
  widersprechen dem Modell nicht. Tilgung und Zeiträume kennt es nicht; wer den Parameter belegt, darf nach dem zweiten Rechtssatz
  eine getilgte oder länger zurückliegende Verurteilung nicht allein deshalb außer Acht lassen.
* **Erteilungshindernis nach § 11 Abs 1 Z 5** (Ra 2023/22/0017, ECLI:AT:VWGH:2026:RA2023220017.L10): „Nach den Gesetzesmaterialien
  (ErläutRV 952 BlgNR 22. GP) sollen in § 11 Abs. 1 Z 5 NAG jene Fälle erfasst werden, die zwar zur Inlandsantragstellung berechtigt
  sind, aber dann rechtswidrig länger im Bundesgebiet bleiben, um das Ergebnis des Niederlassungsverfahrens abzuwarten.“ Der
  Rechtssatz sagt nach den Materialien, was Z 5 erfassen soll; das Hindernis Z 5 bleibt im Modell ein Wahrheitswert, an ihm ändert
  sich nichts.
* **Abwägung nach § 11 Abs 3** (Ra 2023/22/0017, ECLI:AT:VWGH:2026:RA2023220017.L04): „Der Gesetzgeber verweist in § 21 Abs. 3 Z 2 NAG
  ausdrücklich auf § 11 Abs. 3 NAG, weshalb die diesbezüglichen Grundsätze auch in diesem Kontext zum Tragen kommen“; die Rechtsprechung
  zur Interessenabwägung ist demnach maßgeblich. Die Abwägung ist hier ein Eingabewert von `pruefen`; Rechtssätze derselben Entscheidung zu
  ihren Kriterien (Dauer und Unterbrechung des Aufenthalts, Trennung von Ehepartnern, länger zurückliegende Verurteilungen, jeweils
  zu § 9 Abs 2 BFA-VG) stehen in `BFAVG.Privatleben`. Der Rechtssatz ECLI:AT:VWGH:2026:RA2023220017.L03 zum Spruch bei einem Antrag
  nach § 21 Abs 3 NAG (Verfahrensfrage, § 21 ist nicht modelliert) ist gesichtet und nicht übernommen.

## Befunde

* **Art. 8 EMRK rettet nicht alles (`art8_rettet_nur_heilbares`):** Ein Einreiseverbot nach § 53 FPG oder
  Aufenthaltsverbot nach § 67 FPG (Z 1), das Verbot eines anderen EWR-Staats (Z 2) und die
  Aufenthaltsehe (Z 4) sind nicht überwindbar; die Ausnahme des Abs 3 nennt nur Z 2a, 3, 5 und 6 und die
  fehlenden Voraussetzungen des Abs 2.
* **Höhere Aufwendungen helfen nie (`hoehere_aufwendungen_nie_besser`):** Steigen Miete, Kredit,
  Pfändung oder Unterhaltszahlung an Dritte, wird der Nachweis der Unterhaltsmittel nach Abs 5 nie
  leichter.
* **Familie hebt die Schwelle an (`richtsatz_waechst_mit_haushalt`):** Mit Ehegatten im gemeinsamen
  Haushalt und mit jedem Kind steigt der Richtsatz (2026: 1 308,39 Euro für Alleinstehende, 2 064,12 Euro
  mit Ehegatten, dazu 201,88 Euro je Kind).
* **Genau am Richtsatz (`unterhalt_genau_am_richtsatz`):** Ein Ehepaar mit zwei Kindern braucht 2026
  monatlich 2 467,88 Euro nach Abzug der regelmäßigen Aufwendungen; ein Cent weniger genügt nicht.

**Annahmen:** (1) Die Einkünfte sind monatlich in Cent, die Aufwendungen ebenso; geprüft wird: Einkünfte
minus Aufwendungen, nach Abzug des unberücksichtigten Betrags, mindestens Richtsatz. (2) Der Richtsatz
ist der des § 293 Abs 1 lit a ASVG, bei Ehegatten im gemeinsamen Haushalt der höhere, plus ein Betrag je
Kind, dessen Nettoeinkommen den Waisenrichtsatz nicht erreicht (die Zahl der Kinder ist Parameter). (3)
Der einmalig unberücksichtigte Betrag nach § 292 Abs 3 zweiter Satz ASVG ist Parameter (nicht aus dem
RIS abgeleitet). (4) Der Rechtsanspruch auf Unterkunft, Krankenversicherung, öffentliche Interessen und
Beziehungen zu anderen Staaten sind Bool-Parameter.

## Nicht modelliert

* Die Beurteilung, ob ein Hindernis oder eine Voraussetzung im Einzelfall vorliegt (Parameter), die
  Abwägung nach Abs 3 (Satz 2, Ziffern 1 bis 9; die Frage „geboten“ ist Parameter), Abs 6 (Haftungserklärung),
  Abs 7 (Gesundheitszeugnis), Ermessen bei „kann“.
* Unterhaltsansprüche und Haftungserklärungen (Abs 5 Satz 4, Existenzminimum nach § 291a EO), soziale
  Leistungen bei Erstanträgen (Abs 5 Satz 5), Sparguthaben (siehe Rechtsprechung).
* Die Richtsätze künftiger Jahre (Parameter), die Waisenrichtsätze.
* § 21 NAG (Antragstellung vor der Einreise und im Inland, Abs 3 Z 2, Abs 4 und 6) und der Spruch über einen Antrag nach § 21 Abs 3.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NAG.Voraussetzungen

/-- Die Erteilungshindernisse des § 11 Abs 1 NAG, Z 1 bis 6 (jeweils: liegt vor). -/
structure Hindernisse where
  /-- Z 1: aufrechtes Einreiseverbot nach § 53 FPG oder Aufenthaltsverbot nach § 67 FPG. -/
  z1 : Bool := false
  /-- Z 2: aufrechtes Einreiseverbot eines anderen EWR-Mitgliedstaats oder der Schweiz. -/
  z2 : Bool := false
  /-- Z 2a: Rückkehrentscheidung eines anderen EWR-Mitgliedstaats oder der Schweiz. -/
  z2a : Bool := false
  /-- Z 3: durchsetzbare Rückkehrentscheidung, seit der Ausreise noch keine 18 Monate. -/
  z3 : Bool := false
  /-- Z 4: Aufenthaltsehe, Aufenthaltspartnerschaft oder Aufenthaltsadoption. -/
  z4 : Bool := false
  /-- Z 5: Überschreitung der Dauer des erlaubten Aufenthalts im Zusammenhang mit § 21 Abs 6. -/
  z5 : Bool := false
  /-- Z 6: in den letzten zwölf Monaten wegen Umgehung der Grenzkontrolle bestraft. -/
  z6 : Bool := false
  deriving DecidableEq, Repr

/-- Die Erteilungsvoraussetzungen des § 11 Abs 2 NAG, Z 1 bis 7 (jeweils: erfüllt). -/
structure Voraussetzungen where
  /-- Z 1: Aufenthalt widerstreitet nicht öffentlichen Interessen (Abs 4). -/
  z1 : Bool
  /-- Z 2: Rechtsanspruch auf ortsübliche Unterkunft. -/
  z2 : Bool
  /-- Z 3: alle Risken abdeckender, in Österreich leistungspflichtiger Krankenversicherungsschutz. -/
  z3 : Bool
  /-- Z 4: keine finanzielle Belastung einer Gebietskörperschaft (Abs 5). -/
  z4 : Bool
  /-- Z 5: Beziehungen Österreichs zu anderen Staaten nicht wesentlich beeinträchtigt. -/
  z5 : Bool
  /-- Z 6: bei Verlängerung Modul 1 der Integrationsvereinbarung rechtzeitig erfüllt. -/
  z6 : Bool := true
  /-- Z 7: in den Fällen der §§ 58, 58a mehr als vier Monate seit der Ausreise. -/
  z7 : Bool := true
  deriving DecidableEq, Repr

/-- Erteilung eines Aufenthaltstitels nach § 11. -/
inductive Ergebnis where
  /-- Ein nicht überwindbares Hindernis (Abs 1 Z 1, 2 oder 4) liegt vor. -/
  | zwingendesHindernis
  /-- Ein Hindernis nach Abs 1 Z 2a, 3, 5 oder 6 liegt vor und Abs 3 greift nicht. -/
  | hindernisOhneAusnahme
  /-- Eine Voraussetzung nach Abs 2 fehlt und Abs 3 greift nicht. -/
  | voraussetzungFehlt
  /-- Alle allgemeinen Voraussetzungen sind erfüllt (die besonderen des Titels sind eigens zu prüfen). -/
  | erteilbar
  /-- Hindernis oder fehlende Voraussetzung, aber wegen Art. 8 EMRK erteilbar (Abs 3). -/
  | erteilbarWegenArt8
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Z 1, 2 und 4: die nicht nach Abs 3 überwindbaren Hindernisse. „Zwingend“ ist hier
    Modellbegriff: § 41 Abs 3 Satz 2 NAG nennt alle Hindernisse des § 11 Abs 1 „zwingende
    Erteilungshindernisse“, auch Z 2a, 3, 5 und 6, die Abs 3 überwinden kann. -/
def Hindernisse.zwingend (h : Hindernisse) : Bool := h.z1 || h.z2 || h.z4

/-- § 11 Abs 1 Z 2a, 3, 5 und 6: die Hindernisse, die Abs 3 überwinden kann. -/
def Hindernisse.ueberwindbar (h : Hindernisse) : Bool := h.z2a || h.z3 || h.z5 || h.z6

/-- § 11 Abs 2: alle sieben Voraussetzungen erfüllt. -/
def Voraussetzungen.alle (v : Voraussetzungen) : Bool :=
  v.z1 && v.z2 && v.z3 && v.z4 && v.z5 && v.z6 && v.z7

/-- § 11 Abs 1 bis 3: Ob ein Aufenthaltstitel erteilt werden darf (allgemeine Voraussetzungen).
    `art8` heißt: Die Erteilung ist zur Aufrechterhaltung des Privat- und Familienlebens im Sinne des
    Art. 8 EMRK geboten (Abs 3, Beurteilung durch die Behörde). -/
def pruefen (h : Hindernisse) (v : Voraussetzungen) (art8 : Bool) : Ergebnis :=
  if h.zwingend then .zwingendesHindernis
  else if h.ueberwindbar then (if art8 then .erteilbarWegenArt8 else .hindernisOhneAusnahme)
  else if v.alle then .erteilbar
  else if art8 then .erteilbarWegenArt8 else .voraussetzungFehlt

/-- Befund: Art. 8 EMRK überwindet nur die in Abs 3 genannten Hindernisse; bei Z 1, 2 oder 4 des Abs 1
    bleibt es beim zwingenden Hindernis. -/
theorem art8_rettet_nur_heilbares (h : Hindernisse) (v : Voraussetzungen) (a : Bool)
    (hz : h.zwingend = true) : pruefen h v a = .zwingendesHindernis := by
  simp [pruefen, hz]

/-- Befund: Art. 8 EMRK macht nie etwas schlechter: Was ohne Art. 8 erteilbar ist, bleibt erteilbar. -/
theorem art8_nie_schlechter (h : Hindernisse) (v : Voraussetzungen)
    (he : pruefen h v false = .erteilbar) : pruefen h v true = .erteilbar := by
  unfold pruefen at *
  cases hz : h.zwingend <;> cases hu : h.ueberwindbar <;> cases hv : v.alle <;> simp_all

/-- § 11 Abs 4: Der Aufenthalt widerstreitet dem öffentlichen Interesse, wenn er die öffentliche
    Ordnung oder Sicherheit gefährden würde (Z 1) oder ein Naheverhältnis zu einer extremistischen
    oder terroristischen Gruppierung im Sinne der Z 2 besteht. Beide sind Parameter. -/
def oeffentlichesInteresseGewahrt (gefaehrdung extremistischesNaheverhaeltnis : Bool) : Bool :=
  !(gefaehrdung || extremistischesNaheverhaeltnis)

/-- Der Richtsatz des § 293 Abs 1 lit a ASVG für alleinstehende Pensionsberechtigte 2026 in Cent
    (Anm. 2: 1 308,39 Euro); der Wert steht auch in `EO.Existenzminimum`. -/
def richtsatzAlleinstehend2026 : Nat := EO.Existenzminimum.richtsatz2026

/-- Der Richtsatz des § 293 Abs 1 lit a sublit aa ASVG (Ehegatten im gemeinsamen Haushalt) 2026 in Cent
    (Anm. 1: 2 064,12 Euro, BGBl. II Nr. 263/2025). -/
def richtsatzEhepaar2026 : Nat := 206412

/-- Die Erhöhung des Richtsatzes je Kind 2026 in Cent (§ 293 Abs 1 ASVG, Anm. 6: 201,88 Euro). -/
def kinderzuschlag2026 : Nat := 20188

/-- Der Haushalt, für den der Unterhalt nachzuweisen ist. -/
structure Haushalt where
  /-- Ehegatte oder eingetragener Partner mit rechtmäßigem Aufenthalt im Inland im gemeinsamen
      Haushalt (§ 293 Abs 1 lit a sublit aa ASVG). -/
  mitEhegatte : Bool
  /-- Kinder (§ 252 ASVG), deren Nettoeinkommen den Waisenrichtsatz nicht erreicht. -/
  kinder : Nat
  deriving DecidableEq, Repr

/-- Richtsatz 2026 des Haushalts in Cent pro Monat (§ 11 Abs 5 NAG mit § 293 Abs 1 lit a ASVG). -/
def richtsatz (hh : Haushalt) : Nat :=
  (if hh.mitEhegatte then richtsatzEhepaar2026 else richtsatzAlleinstehend2026)
    + kinderzuschlag2026 * hh.kinder

/-- § 11 Abs 5 Satz 1 bis 3: Der Unterhalt ist gesichert, wenn die festen und regelmäßigen eigenen
    Einkünfte, vermindert um die regelmäßigen Aufwendungen (Miete, Kredit, Pfändung, Unterhalt an
    Dritte; einmalig ein Betrag bis `freibetrag` bleibt unberücksichtigt), dem Richtsatz entsprechen.
    Alle Beträge in Cent pro Monat. Ohne Kürzung der Aufwendungen:
    `richtsatz + (aufwendungen - freibetrag) ≤ einkuenfte`. -/
def unterhaltGesichert (richtsatzCent einkuenfte aufwendungen freibetrag : Nat) : Bool :=
  decide (richtsatzCent + (aufwendungen - freibetrag) ≤ einkuenfte)

/-- Befund: Höhere regelmäßige Aufwendungen machen den Nachweis nie leichter. -/
theorem hoehere_aufwendungen_nie_besser (r e a a' f : Nat) (h : a ≤ a')
    (hs : unterhaltGesichert r e a' f = true) : unterhaltGesichert r e a f = true := by
  simp only [unterhaltGesichert, decide_eq_true_eq] at *
  omega

/-- Befund: Mehr Einkünfte machen den Nachweis nie schwerer. -/
theorem hoehere_einkuenfte_nie_schlechter (r e e' a f : Nat) (h : e ≤ e')
    (hs : unterhaltGesichert r e a f = true) : unterhaltGesichert r e' a f = true := by
  simp only [unterhaltGesichert, decide_eq_true_eq] at *
  omega

/-- Befund: Der Richtsatz wächst mit dem Haushalt: Ehegatten und jedes weitere Kind erhöhen ihn. -/
theorem richtsatz_waechst_mit_haushalt (k : Nat) :
    richtsatz { mitEhegatte := false, kinder := k } < richtsatz { mitEhegatte := true, kinder := k } ∧
    richtsatz { mitEhegatte := true, kinder := k } < richtsatz { mitEhegatte := true, kinder := k + 1 } ∧
    richtsatz { mitEhegatte := false, kinder := k } < richtsatz { mitEhegatte := false, kinder := k + 1 } := by
  simp only [richtsatz, richtsatzEhepaar2026, richtsatzAlleinstehend2026, kinderzuschlag2026,
    EO.Existenzminimum.richtsatz2026]
  simp

/-- Befund: Ein Ehepaar mit zwei Kindern braucht 2026 genau 2 467,88 Euro (206 412 + 2 · 20 188 Cent)
    nach Abzug der Aufwendungen; ein Cent weniger genügt nicht. -/
theorem unterhalt_genau_am_richtsatz :
    richtsatz { mitEhegatte := true, kinder := 2 } = 246788 ∧
    unterhaltGesichert 246788 346788 100000 0 = true ∧
    unterhaltGesichert 246788 346787 100000 0 = false := by
  decide

/-- Beispiele für alle fünf Ausgänge von `pruefen`. -/
example :
    pruefen {} ⟨true, true, true, true, true, true, true⟩ false = .erteilbar ∧
    pruefen { z1 := true } ⟨true, true, true, true, true, true, true⟩ true = .zwingendesHindernis ∧
    pruefen { z3 := true } ⟨true, true, true, true, true, true, true⟩ false = .hindernisOhneAusnahme ∧
    pruefen {} ⟨true, false, true, true, true, true, true⟩ false = .voraussetzungFehlt ∧
    pruefen {} ⟨true, false, true, true, true, true, true⟩ true = .erteilbarWegenArt8 ∧
    pruefen { z3 := true } ⟨true, true, true, true, true, true, true⟩ true = .erteilbarWegenArt8 := by
  decide

end AustrianLawLean.NAG.Voraussetzungen
