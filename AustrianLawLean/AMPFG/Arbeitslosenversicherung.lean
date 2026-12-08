import AustrianLawLean.GSVG.Beitragsgrundlage

/-!
# Arbeitslosenversicherungsbeitrag, Geringverdienerstaffel und Übergang (§§ 2, 2a, 11 Abs 6 AMPFG)

Fassung: RIS, geltende Fassung am 7. Dezember 2026, CC BY 4.0. AMPFG § 2 (`NOR40257466`, ab 1. Jänner 2027 im RIS
gleichlautend), § 2a (`NOR40227682`, tritt mit Ablauf des 31. Dezember 2026 außer Kraft, ab 1. Jänner 2027 im RIS nicht mehr
abrufbar), § 11 Abs 6 (`NOR40280212`, Übergang). Beide Rechtslagen sind modelliert: 2026 die Staffel nach § 2a, ab 2027
die Übergangsregel nach § 11 Abs 6 (Muster `Aenderungen`). Der Zuschlag zum Dienstgeberanteil nach dem IESG steht in
`IESG.Zuschlag`.

Zitate:
* **§ 2 Abs 1 Satz 1 und 2 AMPFG:** „Zur Finanzierung der Arbeitsmarktpolitik des Bundes wird ein
  Arbeitslosenversicherungsbeitrag von allen Personen, die der Arbeitslosenversicherungspflicht gemäß § 1 des
  Arbeitslosenversicherungsgesetzes 1977 (AlVG) oder der Arbeitslosenversicherung gemäß § 3 AlVG unterliegen, und den
  Dienstgebern pflichtversicherter Personen eingehoben. Der Arbeitslosenversicherungsbeitrag beträgt für Lehrlinge 2,3 vH
  und für die übrigen Versicherten 5,9 vH der Beitragsgrundlage.“
* **§ 2 Abs 1 Satz 3 und 4 AMPFG:** „Die Beitragsgrundlage für Pflichtversicherte entspricht der nach dem Allgemeinen
  Sozialversicherungsgesetz (ASVG), BGBl. Nr. 189/1955, geltenden allgemeinen Beitragsgrundlage bis zur Höhe der gemäß § 45
  ASVG festgelegten Höchstbeitragsgrundlage. Beitragsgrundlage für gemäß § 3 Abs. 1 AlVG versicherte Personen ist nach Wahl
  der versicherten Person ein Viertel, die Hälfte oder drei Viertel der Höchstbeitragsgrundlage gemäß § 48 des Gewerblichen
  Sozialversicherungsgesetzes (GSVG), BGBl. Nr. 560/1978.“
* **§ 2 Abs 3 Satz 1 AMPFG:** „Der Arbeitslosenversicherungsbeitrag (Sonderbeitrag) ist vom Versicherten und vom Dienstgeber,
  soweit in den Abs. 4 bis 6 nichts anderes bestimmt ist, zu gleichen Teilen zu tragen.“
* **§ 2 Abs 5 Satz 1 AMPFG:** „Der Arbeitslosenversicherungsbeitrag ist vom selbständig Erwerbstätigen und von sonstigen
  gemäß § 3 AlVG Versicherten zur Gänze zu tragen.“
* **§ 2a Abs 1 bis 3 AMPFG (bis 31. Dezember 2026):** „Abweichend von § 2 beträgt der vom Arbeitnehmer zu tragende Anteil des
  Arbeitslosenversicherungsbeitrages bei einer monatlichen Beitragsgrundlage 1. bis 1 648 € 0 vH, 2. über 1 648 bis 1 798 €
  1 vH, 3. über 1 798 bis 1 948 € 2 vH. (2) Die Beträge gemäß Abs. 1 Z 1 bis 3 sind jährlich mit der Aufwertungszahl gemäß
  § 108a ASVG zu vervielfachen und kaufmännisch auf volle Eurobeträge zu runden. (3) Der vom Dienstgeber zu tragende Anteil
  beträgt abweichend von § 2 Abs. 3 die Hälfte des gemäß § 2 Abs. 1 und 2 geltenden Arbeitslosenversicherungsbeitrages
  (Sonderbeitrages).“
* **§ 2a Abs 5 AMPFG:** „Abs. 1 und 2 gelten für selbständig Erwerbstätige und sonstige gemäß § 3 AlVG Versicherte mit der
  Maßgabe, dass bei einer innerhalb der jeweiligen Betragsgrenzen liegenden Beitragsgrundlage an Stelle des vom
  Arbeitnehmer zu tragenden Anteils die Hälfte des Arbeitslosenversicherungsbeitrages entsprechend vermindert wird.“
* **§ 11 Abs 6 AMPFG:** „§ 2a samt Überschrift tritt mit Ablauf des 31. Dezember 2026 außer Kraft. § 2a Abs. 1 bis 4 und 7 ist
  für zum 31. Dezember 2026 aufrechte Dienstverhältnisse weiterhin mit der Maßgabe anzuwenden, dass der gemäß § 2a Abs. 1 zum
  31. Dezember 2026 geltende Beitragssatz im jeweiligen Kalenderjahr wie folgt beträgt: 1. Beitragssatz gemäß Z 1 für zum
  31. Dezember 2026 aufrechte Dienstverhältnisse 2027 0,5 vH 2028 1,0 vH 2029 1,5 vH 2030 2,0 vH 2031 2,5 vH; 2. Beitragssatz
  gemäß Z 2 für zum 31. Dezember 2026 aufrechte Dienstverhältnisse 2027 1,5 vH 2028 2,0 vH 2029 2,5 vH; 3. Beitragssatz gemäß
  Z 3 für zum 31. Dezember 2026 aufrechte Dienstverhältnisse 2027 2,5 vH. § 2a Abs. 1 bis 4 und 7 ist für nach dem
  31. Dezember 2026 beginnende Dienstverhältnisse weiterhin mit der Maßgabe anzuwenden, dass der Beitragssatz gemäß Z 1 im
  Jahr 2027 1,0 vH und im Jahr 2028 2,0 vH beträgt und der Beitragssatz gemäß Z 2 im Jahr 2027 2,0 vH beträgt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "AMPFG §2a" --gericht Vwgh --text` (2 Treffer): VwGH 3. 7. 2026, Ra 2023/08/0148
(ECLI:AT:VWGH:2026:RA2023080148.L02), wörtlich: „Dem Zweck des § 21 Abs. 3 AlVG (der Orientierung am tatsächlichen
Nettoeinkommen des Arbeitslosen) trägt es Rechnung, beim Abzug der ‚sozialen Abgaben‘, soweit es sich um den
Arbeitslosenversicherungsbeitrag handelt, den für die jeweilige Höhe dieser Beitragsgrundlagen anwendbaren
Arbeitslosenversicherungsbeitragssatz heranzuziehen und damit - im Fall entsprechend geringer Höhe - den relevanten in § 2a
AMPFG normierten Satz zu veranschlagen.“ (Die Anführungszeichen um „soziale Abgaben“ sind im Original gerade.) Die
Entscheidung betrifft die Bemessung des Arbeitslosengeldes; das Modell berechnet nur den Beitrag.
Abfrage `"AMPFG §2"` (10 Treffer, die ersten zehn gesehen, drei gelesen): VwGH 14. 5. 2024, Ro 2022/08/0014
(ECLI:AT:VWGH:2024:RO2022080014.J01): Für Personen, die der Pensionsversicherung nach dem GSVG unterliegen oder nach § 5 GSVG
ausgenommen sind, tritt die Arbeitslosenversicherung nicht von Gesetzes wegen ein, sondern setzt eine Eintrittserklärung („Opting-in“)
voraus; wörtlich: „Rechtsfolge des Opting-in ist die Verpflichtung zur Leistung von Beiträgen zur Arbeitslosenversicherung nach § 2 AMPFG.“
Das Modell nimmt die Wahl nach § 3 AlVG als
Eingabe (`Wahl`). VwGH 13. 9. 2022, Ra 2018/08/0197 (ECLI:AT:VWGH:2022:RA2018080197.L02): Die Beitragsgrundlage umfasse „neben dem
laufenden Entgelt […] auch die Sonderzahlungen (§ 49 Abs. 2 ASVG)“; die Sonderbeiträge sind nicht modelliert. Zum Übergang nach § 11
Abs 6 wurde keine Entscheidung gelesen.

## Spannungen

### AMPFG: Für Jahre, die § 11 Abs 6 nicht nennt, sagt das Gesetz nicht ausdrücklich, welcher Satz gilt
**Art:** Lesart

**Wortlaut:** § 11 Abs 6 AMPFG (`NOR40280212`): „§ 2a samt Überschrift tritt mit Ablauf des 31. Dezember 2026 außer Kraft.“ Die
Tabellen nennen für bestehende Dienstverhältnisse Z 1 die Jahre 2027 bis 2031, Z 2 die Jahre 2027 bis 2029, Z 3 nur 2027; für
neue Dienstverhältnisse Z 1 die Jahre 2027 und 2028, Z 2 nur 2027 und Z 3 gar kein Jahr.

**Modell:** In den nicht genannten Jahren und Stufen gilt der Satz nach § 2 Abs 3 (2,95 Prozent, Hälfte von 5,9 Prozent), weil § 2a
dann nicht mehr anzuwenden ist (Lesart; `nicht_genannt_normal`). Keine Rechtsprechung gelesen.

## Befunde

* **Der Arbeitslosenversicherungsbeitrag ist 5,9 Prozent, je zur Hälfte Dienstnehmer und Dienstgeber (`satz_summe`):** Jeder
  trägt 2,95 Prozent; bei Lehrlingen 2,3 Prozent, je 1,15 Prozent. Bei einer Beitragsgrundlage von 3 000 Euro sind das 88,50
  Euro je Seite (`beispiel_3000`); auf der Höchstbeitragsgrundlage von 6 930 Euro (2026) 204,43 Euro je Seite
  (`hoechst2026`).
* **Geringverdiener zahlen 2026 weniger (`staffel_monoton`):** Der Dienstnehmeranteil beträgt je nach monatlicher
  Beitragsgrundlage 0, 1 oder 2 Prozent statt 2,95 Prozent; der Anteil des Dienstgebers bleibt 2,95 Prozent
  (`dienstgeber_bleibt`). Die Grenzen sind jährlich mit der Aufwertungszahl vervielfachte Beträge; die Beträge für 2026 sind
  nicht kundgemacht und deshalb Parameter. Die Zahlen 1 648, 1 798 und 1 948 Euro im Gesetzestext sind Grundbeträge, kein
  Wert eines Kalenderjahres.
* **Ab 2027 läuft die Staffel aus, die Dienstnehmer zahlen schrittweise mehr (`uebergang_bestehend_stufen`,
  `uebergang_hoeher_als_2026`):** Für am 31. Dezember 2026 bestehende Dienstverhältnisse steigt der Satz der untersten Stufe von 0 Prozent
  auf 0,5 Prozent (2027) bis 2,5 Prozent (2031), danach 2,95 Prozent. Für neue Dienstverhältnisse ab 2027 gilt in der untersten
  Stufe 1,0 Prozent (2027), 2,0 Prozent (2028), danach 2,95 Prozent; in der dritten Stufe sofort 2,95 Prozent
  (`uebergang_neu`). Der Satz sinkt nie von Jahr zu Jahr (`uebergang_nie_sinkend`).
* **Selbständige mit freiwilliger Arbeitslosenversicherung tragen den Beitrag zur Gänze (`selbstaendig_wahl`):** Zur Wahl stehen
  ein Viertel, die Hälfte oder drei Viertel der Höchstbeitragsgrundlage nach § 48 GSVG (2026: 8 085 Euro, also 2 021,25, 4 042,50 oder
  6 063,75 Euro). Der Beitrag beträgt dann (5,9 Prozent, ohne Staffel) 119,25, 238,50 oder 357,76 Euro im Monat. Liegt die
  Beitragsgrundlage innerhalb der Grenzen des § 2a (2026 nicht kundgemacht), mindert § 2a Abs 5 den Beitrag
  (`selbstaendig_staffel`, Lesart); ob schon das Viertel dort liegt, ist ohne die Grenzen nicht zu sagen.

**Annahmen:** (1) Beträge in Cent, Sätze in Hundertstel Prozent. (2) Der Beitrag wird auf Cent abgerundet (der Normtext regelt die
Rundung nicht, Annahme). (3) Die Beitragsgrundlage ist die allgemeine Beitragsgrundlage bis zur Höchstbeitragsgrundlage (30 mal
tägliche Höchstbeitragsgrundlage je Monat), Sonderzahlungen sind nicht modelliert. (4) Die Grenzen der Staffel 2026 sind
Parameter (`Grenzen`), ebenso die für die Jahre nach 2026 weiter nach § 2a Abs 2 aufzuwertenden Grenzen. (5) **Lesart:** Für
Selbständige und sonstige Versicherte nach § 3 AlVG gilt § 2a Abs 5: Innerhalb der Grenzen wird die Hälfte des Beitrags
(2,95 Prozent) durch den Satz der Stufe ersetzt; sie zahlen also die andere Hälfte (2,95 Prozent) und den Satz der Stufe
(`selbstaendig_staffel`). Der Wortlaut („an Stelle des vom Arbeitnehmer zu tragenden Anteils die Hälfte des
Arbeitslosenversicherungsbeitrages entsprechend vermindert wird“) lässt auch andere Lesarten zu; keine Rechtsprechung gelesen.
(6) Ob ein Dienstverhältnis am 31. Dezember 2026 bestand oder später begann, ist Eingabe.

## Nicht modelliert

* Sonderbeiträge von Sonderzahlungen (Abs 2, bis zur Höchstbeitragsgrundlage nach § 54 Abs 1 ASVG), Beitragsgrundlage bei Versicherten
  nach § 3 Abs 8 AlVG ohne Entgelt (Abs 1 Satz 5), Abs 4 (nur Sachbezüge: der Dienstgeber trägt auch den Anteil des Versicherten),
  Abs 6 (Versicherte tragen zur Gänze: exterritoriale Dienstgeber, kein inländischer Betrieb, Urlaub ohne Entgelt), Abs 7
  (Lehrlinge in Ausbildungseinrichtungen).
* § 2a Abs 4 (Nachverrechnung) und Abs 7 (Kurzarbeit), § 2a Abs 6 (Lehrlinge nach Lehrverträgen ab 2016: keine dritte Stufe),
  die Beiträge der Lehrlinge in der Übergangszeit („höchstens 1,15 Prozent“ in § 11 Abs 6 letzter Satz).
* Das Arbeitslosenversicherungsgesetz (Versicherungspflicht § 1, freiwillige Versicherung § 3 AlVG): gelesen nur über § 2 AMPFG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AMPFG.Arbeitslosenversicherung

open AustrianLawLean.ASVG

/-- Beitrag in Cent aus Beitragsgrundlage (Cent) und Satz in Hundertstel Prozent, abgerundet (Annahme). -/
def beitrag (bgl bp : Nat) : Nat := bgl * bp / 10000

/-- Die Art der versicherten Person. -/
inductive Art where
  /-- § 2 Abs 1: Lehrlinge, 2,3 vH. -/
  | lehrling
  /-- § 2 Abs 1: übrige Versicherte, 5,9 vH. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Der Gesamtsatz in Hundertstel Prozent (§ 2 Abs 1): 2,3 vH für Lehrlinge, 5,9 vH für die übrigen. -/
def satz : Art → Nat
  | .lehrling => 230
  | .uebrige => 590

/-- Die Hälfte des Gesamtsatzes (§ 2 Abs 3: zu gleichen Teilen): 1,15 vH bzw. 2,95 vH. -/
def satzHaelfte (a : Art) : Nat := satz a / 2

/-- Die Beitragsgrundlage eines Monats (§ 2 Abs 1 Satz 3): die allgemeine Beitragsgrundlage (laufendes Entgelt) bis zur
    Höchstbeitragsgrundlage (30 mal `hbgTag`, Cent). -/
def bgl (hbgTag : Nat) (laufendesEntgelt : Nat) : Nat :=
  ASVG.Beitragsgrundlage.beitragsgrundlageMonat hbgTag { laufend := laufendesEntgelt }

/-- Die Grenzen der Staffel nach § 2a Abs 1 in Euro (monatliche Beitragsgrundlage): bis `g1` 0 vH, über `g1` bis `g2`
    1 vH, über `g2` bis `g3` 2 vH. Sie sind jährlich mit der Aufwertungszahl zu vervielfachen und auf volle Euro zu
    runden (Abs 2); die Beträge der Jahre sind nicht kundgemacht (Parameter). -/
structure Grenzen where
  /-- Obere Grenze der ersten Stufe (Euro). -/
  g1 : Nat
  /-- Obere Grenze der zweiten Stufe (Euro). -/
  g2 : Nat
  /-- Obere Grenze der dritten Stufe (Euro). -/
  g3 : Nat
  deriving DecidableEq, Repr

/-- Die Grundbeträge des Gesetzestextes (§ 2a Abs 1: 1 648, 1 798 und 1 948 Euro). Kein Wert eines Kalenderjahres, nur
    Beispiel für Parameter. -/
def grundbetraege : Grenzen := ⟨1648, 1798, 1948⟩

/-- Die Stufe der Staffel für eine monatliche Beitragsgrundlage (Cent) bei den Grenzen `g`. -/
inductive Stufe where
  /-- Bis zur ersten Grenze. -/
  | eins
  /-- Über der ersten bis zur zweiten Grenze. -/
  | zwei
  /-- Über der zweiten bis zur dritten Grenze. -/
  | drei
  /-- Über der dritten Grenze: kein Satz nach § 2a. -/
  | keine
  deriving DecidableEq, Repr

/-- Die Stufe der Beitragsgrundlage `bgl` (Cent) bei Grenzen `g` (Euro). -/
def stufe (g : Grenzen) (b : Nat) : Stufe :=
  if b ≤ 100 * g.g1 then .eins
  else if b ≤ 100 * g.g2 then .zwei
  else if b ≤ 100 * g.g3 then .drei
  else .keine

/-- Der Dienstnehmeranteil 2026 nach § 2a Abs 1 in Hundertstel Prozent: 0, 1 oder 2 vH; über der dritten Stufe der
    Satz nach § 2 Abs 3 (2,95 vH). -/
def anteilDn2026 : Stufe → Nat
  | .eins => 0
  | .zwei => 100
  | .drei => 200
  | .keine => 295

/-- Der Dienstgeberanteil nach § 2a Abs 3 (und § 2 Abs 3): die Hälfte des Beitrages nach § 2 Abs 1 und 2, 2,95 vH. -/
def anteilDg : Nat := satzHaelfte .uebrige

/-- Lage des Dienstverhältnisses für den Übergang nach § 11 Abs 6. -/
inductive Dv where
  /-- Am 31. Dezember 2026 aufrechtes Dienstverhältnis. -/
  | bestehend
  /-- Nach dem 31. Dezember 2026 beginnendes Dienstverhältnis. -/
  | neu
  deriving DecidableEq, Repr

/-- Der Dienstnehmeranteil nach § 11 Abs 6 in Hundertstel Prozent für das Jahr `jahr` (ab 2027), die Stufe und die
    Lage; für nicht genannte Jahre und Stufen der Satz nach § 2 Abs 3 (2,95 vH, Lesart). -/
def anteilDnUebergang (dv : Dv) (st : Stufe) (jahr : Nat) : Nat :=
  match dv, st, jahr with
  | .bestehend, .eins, 2027 => 50
  | .bestehend, .eins, 2028 => 100
  | .bestehend, .eins, 2029 => 150
  | .bestehend, .eins, 2030 => 200
  | .bestehend, .eins, 2031 => 250
  | .bestehend, .zwei, 2027 => 150
  | .bestehend, .zwei, 2028 => 200
  | .bestehend, .zwei, 2029 => 250
  | .bestehend, .drei, 2027 => 250
  | .neu, .eins, 2027 => 100
  | .neu, .eins, 2028 => 200
  | .neu, .zwei, 2027 => 200
  | _, _, _ => 295

/-- Die Wahl der Beitragsgrundlage bei Versicherten nach § 3 Abs 1 AlVG (§ 2 Abs 1 Satz 4). -/
inductive Wahl where
  /-- Ein Viertel der Höchstbeitragsgrundlage nach § 48 GSVG. -/
  | viertel
  /-- Die Hälfte. -/
  | haelfte
  /-- Drei Viertel. -/
  | dreiViertel
  deriving DecidableEq, Repr

/-- Die Beitragsgrundlage der nach § 3 Abs 1 AlVG Versicherten in Cent: ein Viertel, die Hälfte oder drei Viertel der
    Höchstbeitragsgrundlage nach § 48 GSVG (`hbgMonat`, Cent). -/
def bglSelbst (w : Wahl) (hbgMonat : Nat) : Nat :=
  match w with
  | .viertel => hbgMonat / 4
  | .haelfte => hbgMonat / 2
  | .dreiViertel => hbgMonat * 3 / 4

/-- Der Beitrag der Selbständigen (§ 2 Abs 5: zur Gänze, 5,9 vH) ohne Staffel. -/
def beitragSelbst (w : Wahl) (hbgMonat : Nat) : Nat := beitrag (bglSelbst w hbgMonat) (satz .uebrige)

/-- Der Beitrag der Selbständigen mit Staffel nach § 2a Abs 5 (Lesart): Innerhalb der Grenzen die andere Hälfte
    (2,95 vH) und der Satz der Stufe an Stelle des Arbeitnehmeranteils. -/
def beitragSelbstStaffel (g : Grenzen) (b : Nat) : Nat :=
  match stufe g b with
  | .keine => beitrag b (satz .uebrige)
  | st => beitrag b (satzHaelfte .uebrige + anteilDn2026 st)

/-- Befund: Die Hälften ergeben den Gesamtsatz (Lehrlinge 2,3 vH, übrige 5,9 vH). -/
theorem satz_summe :
    satzHaelfte .lehrling + satzHaelfte .lehrling = satz .lehrling ∧
    satzHaelfte .uebrige + satzHaelfte .uebrige = satz .uebrige ∧ satzHaelfte .uebrige = 295 := by
  decide

/-- Befund: Bei 3 000 Euro laufendem Entgelt zahlen Dienstnehmer und Dienstgeber je 88,50 Euro, zusammen 177 Euro. -/
theorem beispiel_3000 :
    beitrag (bgl ASVG.Beitragsgrundlage.hbgTag2026 300000) (satzHaelfte .uebrige) = 8850 ∧
    beitrag (bgl ASVG.Beitragsgrundlage.hbgTag2026 300000) (satz .uebrige) = 17700 := by
  decide

/-- Befund: Auf der Höchstbeitragsgrundlage eines Monats (6 930 Euro, 2026) zahlt jede Seite 204,43 Euro (abgerundet). -/
theorem hoechst2026 :
    bgl ASVG.Beitragsgrundlage.hbgTag2026 1000000 = 693000 ∧
    beitrag (bgl ASVG.Beitragsgrundlage.hbgTag2026 1000000) (satzHaelfte .uebrige) = 20443 := by
  decide

/-- Befund: Auf Cent abgerundet sind die Hälften zusammen nie mehr als der Gesamtbeitrag. -/
theorem haelften_nie_mehr (b : Nat) :
    beitrag b (satzHaelfte .uebrige) + beitrag b (satzHaelfte .uebrige) ≤ beitrag b (satz .uebrige) := by
  simp only [beitrag, satzHaelfte, satz]
  omega

/-- Befund: Der Dienstnehmeranteil 2026 steigt mit der Stufe (0, 1, 2 vH, dann 2,95 vH) und liegt nie über dem normalen
    Anteil. -/
theorem staffel_monoton :
    anteilDn2026 .eins ≤ anteilDn2026 .zwei ∧ anteilDn2026 .zwei ≤ anteilDn2026 .drei ∧
    anteilDn2026 .drei ≤ anteilDn2026 .keine ∧ anteilDn2026 .keine = satzHaelfte .uebrige := by
  decide

/-- Befund: Der Dienstgeberanteil bleibt in der Staffel bei 2,95 vH, auch wenn der Dienstnehmer 0 vH zahlt. -/
theorem dienstgeber_bleibt : anteilDg = 295 ∧ anteilDn2026 .eins = 0 := by
  decide

/-- Befund: Die Stufe hängt von der monatlichen Beitragsgrundlage ab (Grenzen als Beispiel die Grundbeträge des Gesetzestextes,
    kein Kalenderjahr): bis 1 648 Euro erste Stufe, ein Cent mehr zweite, über 1 948 Euro keine Stufe. -/
theorem stufe_beispiel :
    stufe grundbetraege 164800 = .eins ∧ stufe grundbetraege 164801 = .zwei ∧
    stufe grundbetraege 179800 = .zwei ∧ stufe grundbetraege 179801 = .drei ∧
    stufe grundbetraege 194800 = .drei ∧ stufe grundbetraege 194801 = .keine := by
  decide

/-- Befund: Für bestehende Dienstverhältnisse steigt der Satz der untersten Stufe von 0,5 vH (2027) in Schritten von 0,5 Prozentpunkten
    auf 2,5 vH (2031) und danach auf 2,95 vH. -/
theorem uebergang_bestehend_stufen :
    anteilDnUebergang .bestehend .eins 2027 = 50 ∧ anteilDnUebergang .bestehend .eins 2028 = 100 ∧
    anteilDnUebergang .bestehend .eins 2029 = 150 ∧ anteilDnUebergang .bestehend .eins 2030 = 200 ∧
    anteilDnUebergang .bestehend .eins 2031 = 250 ∧ anteilDnUebergang .bestehend .eins 2032 = 295 := by
  decide

/-- Befund: Der Dienstnehmeranteil ist 2027 in jeder Stufe höher als 2026 (0, 1, 2 vH gegenüber 0,5, 1,5, 2,5 vH bei bestehenden
    Dienstverhältnissen). -/
theorem uebergang_hoeher_als_2026 :
    anteilDn2026 .eins < anteilDnUebergang .bestehend .eins 2027 ∧
    anteilDn2026 .zwei < anteilDnUebergang .bestehend .zwei 2027 ∧
    anteilDn2026 .drei < anteilDnUebergang .bestehend .drei 2027 := by
  decide

/-- Befund: Für neue Dienstverhältnisse ab 2027 gelten in der untersten Stufe 1,0 vH (2027) und 2,0 vH (2028), in der
    mittleren 2,0 vH (2027), in der dritten sofort 2,95 vH. -/
theorem uebergang_neu :
    anteilDnUebergang .neu .eins 2027 = 100 ∧ anteilDnUebergang .neu .eins 2028 = 200 ∧
    anteilDnUebergang .neu .zwei 2027 = 200 ∧ anteilDnUebergang .neu .drei 2027 = 295 := by
  decide

/-- Befund (Lesart): In nicht genannten Jahren und Stufen gilt der normale Satz von 2,95 vH. -/
theorem nicht_genannt_normal :
    anteilDnUebergang .bestehend .zwei 2030 = 295 ∧ anteilDnUebergang .neu .eins 2029 = 295 ∧
    anteilDnUebergang .bestehend .keine 2027 = 295 := by
  decide

/-- Befund: Der Satz des Übergangs sinkt nie von Jahr zu Jahr (für alle Lagen und Stufen, 2027 bis 2040) und liegt nie
    über 2,95 vH. -/
theorem uebergang_nie_sinkend :
    ∀ dv ∈ [Dv.bestehend, Dv.neu], ∀ st ∈ [Stufe.eins, Stufe.zwei, Stufe.drei, Stufe.keine],
      ∀ j ∈ List.range 14,
        anteilDnUebergang dv st (2027 + j) ≤ anteilDnUebergang dv st (2027 + j + 1) ∧
        anteilDnUebergang dv st (2027 + j) ≤ 295 := by
  decide

/-- Befund: Die Selbständigen mit freiwilliger Arbeitslosenversicherung wählen ein Viertel, die Hälfte oder drei Viertel der
    Höchstbeitragsgrundlage nach § 48 GSVG (2026): 2 021,25, 4 042,50, 6 063,75 Euro; Beitrag ohne Staffel (`beitragSelbst`) 119,25,
    238,50, 357,76 Euro im Monat. -/
theorem selbstaendig_wahl :
    bglSelbst .viertel GSVG.Beitragsgrundlage.hbgMonat2026 = 202125 ∧
    bglSelbst .haelfte GSVG.Beitragsgrundlage.hbgMonat2026 = 404250 ∧
    bglSelbst .dreiViertel GSVG.Beitragsgrundlage.hbgMonat2026 = 606375 ∧
    beitragSelbst .viertel GSVG.Beitragsgrundlage.hbgMonat2026 = 11925 ∧
    beitragSelbst .haelfte GSVG.Beitragsgrundlage.hbgMonat2026 = 23850 ∧
    beitragSelbst .dreiViertel GSVG.Beitragsgrundlage.hbgMonat2026 = 35776 := by
  decide

/-- Befund (Lesart): Innerhalb der Staffel zahlt ein Selbständiger nach § 2a Abs 5 weniger als ohne Staffel, aber nie
    weniger als die Hälfte des Beitrags (Beispiel mit den Grundbeträgen als Grenzen, 1 600 Euro: 2,95 vH statt 5,9 vH;
    1 700 Euro: 3,95 vH). -/
theorem selbstaendig_staffel :
    beitragSelbstStaffel grundbetraege 160000 = 4720 ∧ beitragSelbstStaffel grundbetraege 170000 = 6715 ∧
    beitragSelbstStaffel grundbetraege 160000 < beitrag 160000 (satz .uebrige) ∧
    beitragSelbstStaffel grundbetraege 200000 = beitrag 200000 (satz .uebrige) := by
  decide

/-- Beispiel (Nicht-Leerheit): Ein Dienstnehmer mit 1 600 Euro im Monat (erste Stufe bei den Grundbeträgen, zur
    Veranschaulichung; die Grenzen des Jahres sind Parameter) zahlt keinen Arbeitslosenversicherungsbeitrag, der Dienstgeber
    47,20 Euro. -/
example :
    beitrag 160000 (anteilDn2026 (stufe grundbetraege 160000)) = 0 ∧ beitrag 160000 anteilDg = 4720 := by
  decide

end AustrianLawLean.AMPFG.Arbeitslosenversicherung
