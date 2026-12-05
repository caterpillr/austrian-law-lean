import AustrianLawLean.BPGG.Pflegegeld
import AustrianLawLean.AZG.Arbeitszeit

/-!
# 24-Stunden-Betreuung: Hausbetreuungsgesetz (§§ 1, 3, 4, 5 HBeG; § 160 GewO 1994)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (keine künftige Fassung kundgemacht, geprüft mit
`--datum 2028-06-01`), CC BY 4.0. HBeG (Hausbetreuungsgesetz, Art. 1 BGBl. I Nr. 33/2007):
§ 1 (`NOR40097466`), § 3 (`NOR40088231`), § 4 (`NOR40097467`), § 5 (`NOR40088233`);
GewO 1994 § 160 (`NOR40172630`); AZG § 1 (`NOR40243238`).

Zitate:
* **§ 1 Abs 2 HBeG:** „Die Bestimmungen des zweiten Abschnittes dieses Bundesgesetzes gelten nur für
  Arbeitsverhältnisse 1. zwischen einer Betreuungskraft, die das 18. Lebensjahr vollendet hat, und a)
  der zu betreuenden Person oder einem/einer ihrer Angehörigen, oder b) einem/einer gemeinnützigen
  Anbieter/in sozialer und gesundheitlicher Dienste präventiver, betreuender oder rehabilitativer Art
  und 2. wenn die zu betreuende Person a) Anspruch auf Pflegegeld ab der Pflegestufe 3 gemäß dem
  Bundespflegegeldgesetz (BPGG), BGBl. Nr. 110/1993, oder gemäß den Pflegegeldgesetzen der
  Bundesländer oder eine gleichartige Leistung im selben Ausmaß hat oder b) die zu betreuende Person
  Anspruch auf Pflegegeld der Pflegestufen 1 oder 2 gemäß dem BPGG oder gemäß den Pflegegeldgesetzen
  der Bundesländer oder eine gleichartige Leistung im selben Ausmaß hat und für diese Person wegen
  einer nachweislichen Demenzerkrankung dennoch ein ständiger Betreuungsbedarf besteht, und 3. wenn
  nach einer Arbeitsperiode von höchstens 14 Tagen eine ununterbrochene Freizeit von mindestens der
  gleichen Dauer gewährt wird, und 4. wenn die vereinbarte Arbeitszeit mindestens 48 Stunden pro Woche
  beträgt, und 5. wenn die Betreuungskraft für die Dauer der Arbeitsperiode in die Hausgemeinschaft der
  zu betreuenden Person aufgenommen wird.“
* **§ 3 Abs 1 HBeG:** „Für Betreuungskräfte nach § 1 Abs. 2, die in einem Arbeitsverhältnis zu der zu
  betreuenden Person oder einem/einer ihrer Angehörigen stehen, ist das Hausgehilfen- und
  Hausangestelltengesetz (HGHAG), BGBl. Nr. 235/1962, mit Ausnahme der §§ 5 und 6 Abs. 1 bis 3
  anzuwenden.“
* **§ 3 Abs 2 HBeG:** „In zwei aufeinander folgenden Wochen darf die Arbeitszeit einschließlich der
  Zeiten von Arbeitsbereitschaft 128 Stunden nicht überschreiten. Allfällige über diese Höchstgrenze
  hinausgehende Zeiten der Arbeitsbereitschaft, die die Betreuungskraft vereinbarungsgemäß in ihrem
  Wohnraum oder in näherer häuslicher Umgebung verbringt und während der sie im Übrigen frei über ihre
  Zeit verfügen kann, gelten nicht als Arbeitszeit im Sinne dieses Bundesgesetzes.“
* **§ 3 Abs 3 HBeG:** „Die tägliche Arbeitszeit ist durch Ruhepausen von insgesamt mindestens drei
  Stunden zu unterbrechen, die auch frei von Arbeitsbereitschaft nach Abs. 2 bleiben müssen. Davon sind
  mindestens zwei Ruhepausen von 30 Minuten ununterbrochen zu gewähren.“
* **§ 3 Abs 4 HBeG:** „Darüber hinaus dürfen Arbeitnehmer/innen während jedes Zeitraumes von 24 Stunden
  insgesamt weitere zehn Stunden nicht in Anspruch genommen werden.“
* **§ 3 Abs 6 HBeG:** „Das Arbeitsverhältnis endet mit dem Tod der zu betreuenden Person auch dann,
  wenn ein/e Angehörige/r der zu betreuenden Person Arbeitgeber/in ist.“
* **§ 1 Abs 2 Z 4 AZG:** „Ausgenommen vom Geltungsbereich dieses Bundesgesetzes sind: […] 4. Arbeitnehmer,
  für die die Vorschriften des Hausgehilfen- und Hausangestelltengesetzes, BGBl. Nr. 235/1962, gelten;“
  (`NOR40243238`).
* **§ 4 Abs 1 HBeG:** „Für Betreuungskräfte nach § 1 Abs. 2, die in einem Arbeitsverhältnis zu einem/r
  gemeinnützigen Anbieter/in sozialer und gesundheitlicher Dienste präventiver, betreuender oder
  rehabilitativer Art stehen, gilt an Stelle des Arbeitszeitgesetzes (AZG), BGBl. Nr. 461/1969, und
  des Arbeitsruhegesetzes, BGBl. Nr. 144/1983, § 3 Abs. 2 bis 4 dieses Bundesgesetzes.“
* **§ 5 Abs 1 HBeG:** „Die selbständig tätige Betreuungskraft ist verpflichtet, entsprechend der
  getroffenen Vereinbarung über Handlungsleitlinien für den Alltag und Notfall (§ 160 Abs. 2 Z 1 der
  Gewerbeordnung 1994, BGBl. Nr. 194) vorzugehen.“
* **§ 160 Abs 2 GewO 1994:** „Die im § 159 genannten Gewerbetreibenden haben 1. mit der
  betreuungsbedürftigen Person oder deren gesetzlichem Vertreter eine Vereinbarung betreffend
  Handlungsleitlinien für den Alltag und den Notfall abzuschließen, insbesondere über die Verständigung
  bzw. Beiziehung von Angehörigen, Ärzten oder Einrichtungen, die mobile Dienste anbieten, im Falle
  erkennbarer Verschlechterung des Zustandsbildes und 2. das Haushaltsbuch zu führen und samt der
  Belegsammlung über einen Zeitraum von zwei Jahren aufzubewahren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "HBeG §3" --gericht Justiz` und `ris.py judikatur "Hausbetreuungsgesetz"
--gericht Justiz`, beide ohne Treffer. Keine Rechtsprechung im RIS (Justiz) zu den modellierten
Bestimmungen; das Modell setzt nur den Wortlaut um. Die Lesart zu § 3 Abs 4 (siehe Befunde) ist
deshalb eine **Lehre** des Modells, keine Rechtsprechung.

## Befunde

* **Geltung ist eine Liste fehlender Voraussetzungen (`fehlendes`, `gilt_gdw_nichts_fehlt`):** Der
  zweite Abschnitt gilt nur, wenn alle fünf Voraussetzungen des § 1 Abs 2 zusammenkommen; das Modell
  nennt, welche fehlen. Wer 14 Tage arbeitet, aber nur sieben Tage frei bekommt, fällt heraus
  (`freizeit_kuerzer_faellt_heraus`).
* **Demenz ersetzt die Pflegestufe 3 (`pflegevoraussetzung_demenz_hilft`, `pflegevoraussetzung_monoton`):**
  Ohne Demenz braucht es mindestens Stufe 3, mit nachweislicher Demenz und ständigem Betreuungsbedarf
  genügt Stufe 1. Mehr Pflegebedarf schadet nie.
* **Das HBeG erlaubt mehr, als das AZG erlauben würde (`woche_hbeg_ok_azg_verstoss`, ein Vergleich,
  kein Verstoß):** Zweimal 63 Stunden (7 mal 9 Stunden) blieben unter den 128 Stunden des § 3 Abs 2 HBeG,
  lägen aber über der Wochenhöchstgrenze von 60 Stunden nach § 9 Abs 1 AZG. Das AZG gilt für
  Betreuungskräfte nach dem HBeG aber nicht: Für Arbeitsverhältnisse zu Privathaushalten (§ 3 Abs 1 HBeG)
  nimmt § 1 Abs 2 Z 4 AZG die Arbeitnehmer nach dem HGHAG aus, und für gemeinnützige Träger setzt § 4 Abs 1
  HBeG § 3 Abs 2 bis 4 an die Stelle des AZG. Die 63-Stunden-Woche ist daher kein Gesetzesverstoß, sondern
  zeigt nur den Abstand zum Arbeitszeitgesetz.
* **Freie Bereitschaft erhöht die Grenze (`zweiWochen_iff`):** Die Arbeitszeit samt Bereitschaft
  ist zulässig genau dann, wenn sie die 128 Stunden um höchstens die freie Bereitschaft im eigenen
  Wohnraum überschreitet; die freie Bereitschaft zählt nur für den Überschuss.
* **Elf Stunden am Tag (`tag_nie_ueber_11_stunden`, Lehre):** Drei Stunden Ruhepausen und weitere
  zehn Stunden ergeben höchstens elf Stunden Inanspruchnahme in 24 Stunden (Lesart des Modells:
  Mindestpausen und weitere zehn Stunden werden addiert; kein RIS-Rechtssatz dazu gefunden).
* **Das Arbeitsverhältnis endet mit dem Tod (`endetMitTod`, `tod_beispiele`):** Bei der zu betreuenden Person und
  ihren Angehörigen als Arbeitgebern ausdrücklich nach § 3 Abs 6 HBeG; für den gemeinnützigen Träger
  trifft das HBeG keine Aussage (`none`).

**Annahmen:** (1) Zeiten sind Minuten; Pflegestufe ist die Nummer nach BPGG (`BPGG.Pflegegeld.stufenNr`)
oder dem Landesgesetz. (2) Der Zeitraum von 24 Stunden wird als Kalendertag modelliert.

## Nicht modelliert

* HGHAG selbst (Entgelt, Kündigung, Dienstzettel; § 3 Abs 1 verweist darauf) und das AZG außerhalb
  von § 4 Abs 2 Z 1 (§§ 19c, 19d, 26 AZG bleiben anwendbar); Strafen (§ 3 Abs 5 HBeG, § 23 HGHAG,
  § 28 Abs 2 AZG).
* Die Abgrenzung zwischen Arbeitsbereitschaft und Freizeit im Wohnraum (`freieBereitschaft` ist
  Parameter), „jedes Zeitraumes von 24 Stunden“ als gleitendes Fenster, die Handlungsleitlinien im
  Inhalt, die Betreuung nach § 1 Abs 3 bis 5 (Hilfestellung, GuKG-Tätigkeiten), §§ 6 und 7
  (Zusammenarbeit, Verschwiegenheit).
* Das Gewerbe Personenbetreuung (§§ 159, 161 GewO) und der Befähigungsnachweis; siehe `GewO.Gewerbe`
  für die allgemeine Einordnung. Die Verschwiegenheit (§ 7 HBeG, § 160 Abs 1 GewO).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.HBeG.Betreuung

open AZG.Arbeitszeit (summe)

/-- Der Arbeitgeber der Betreuungskraft (§ 1 Abs 2 Z 1 lit a und b HBeG). -/
inductive Arbeitgeber where
  /-- Die zu betreuende Person selbst (§ 1 Abs 2 Z 1 lit a). -/
  | zuBetreuendePerson
  /-- Ein Angehöriger der zu betreuenden Person (§ 1 Abs 2 Z 1 lit a). -/
  | angehoeriger
  /-- Ein gemeinnütziger Anbieter sozialer und gesundheitlicher Dienste (§ 1 Abs 2 Z 1 lit b). -/
  | gemeinnuetzigerAnbieter
  /-- Jeder andere Arbeitgeber; vom zweiten Abschnitt nicht erfasst. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Ein Arbeitsverhältnis einer Betreuungskraft mit den Merkmalen des § 1 Abs 2 HBeG. -/
structure Verhaeltnis where
  /-- Vollendete Lebensjahre der Betreuungskraft (Z 1: mindestens 18). -/
  alter : Nat := 30
  /-- Wer der Arbeitgeber ist (Z 1 lit a und b). -/
  arbeitgeber : Arbeitgeber
  /-- Pflegegeldstufe der zu betreuenden Person nach BPGG oder Landesgesetz (0 = keine; Z 2). -/
  pflegestufe : Nat
  /-- Z 2 lit b: Wegen einer nachweislichen Demenzerkrankung besteht ständiger Betreuungsbedarf. -/
  demenzStaendigerBedarf : Bool := false
  /-- Z 3: Länge der Arbeitsperiode in Tagen. -/
  arbeitsperiodeTage : Nat := 14
  /-- Z 3: Länge der anschließenden ununterbrochenen Freizeit in Tagen. -/
  freizeitTage : Nat := 14
  /-- Z 4: Vereinbarte Arbeitszeit in Stunden pro Woche. -/
  wochenstundenVereinbart : Nat := 48
  /-- Z 5: Die Betreuungskraft wird für die Arbeitsperiode in die Hausgemeinschaft aufgenommen. -/
  hausgemeinschaft : Bool := true
  deriving DecidableEq, Repr

/-- Eine Voraussetzung des § 1 Abs 2 HBeG, die nicht erfüllt ist. -/
inductive Fehlt where
  /-- Z 1: Die Betreuungskraft ist noch nicht 18. -/
  | alter
  /-- Z 1 lit a und b: Arbeitgeber ist weder die betreute Person oder ein Angehöriger noch ein
      gemeinnütziger Anbieter. -/
  | arbeitgeber
  /-- Z 2: Pflegegeld oder Demenz-Alternative fehlt. -/
  | pflegebedarf
  /-- Z 3: Arbeitsperiode über 14 Tage oder Freizeit kürzer als die Arbeitsperiode. -/
  | freizeit
  /-- Z 4: Vereinbarte Arbeitszeit unter 48 Stunden pro Woche. -/
  | wochenarbeitszeit
  /-- Z 5: Keine Aufnahme in die Hausgemeinschaft. -/
  | hausgemeinschaft
  deriving DecidableEq, Repr

/-- § 1 Abs 2 Z 2: Pflegegeld ab Stufe 3 (lit a), oder Stufe 1 oder 2 mit Demenz und ständigem
    Betreuungsbedarf (lit b). -/
def pflegevoraussetzung (stufe : Nat) (demenz : Bool) : Bool :=
  decide (3 ≤ stufe) || (decide (1 ≤ stufe) && demenz)

/-- § 1 Abs 2 Z 1 lit a und b: Arbeitgeber der betreuten Person, ihrer Angehörigen oder ein
    gemeinnütziger Anbieter. -/
def arbeitgeberErfasst : Arbeitgeber → Bool
  | .sonstiger => false
  | _ => true

/-- § 1 Abs 2: Alle nicht erfüllten Voraussetzungen, in der Reihenfolge der Ziffern. Leer heißt: Der
    zweite Abschnitt (§§ 3, 4) gilt. -/
def fehlendes (v : Verhaeltnis) : List Fehlt :=
  (if decide (18 ≤ v.alter) then [] else [Fehlt.alter]) ++
  (if arbeitgeberErfasst v.arbeitgeber then [] else [Fehlt.arbeitgeber]) ++
  (if pflegevoraussetzung v.pflegestufe v.demenzStaendigerBedarf then [] else [Fehlt.pflegebedarf]) ++
  (if decide (v.arbeitsperiodeTage ≤ 14 ∧ v.arbeitsperiodeTage ≤ v.freizeitTage) then []
   else [Fehlt.freizeit]) ++
  (if decide (48 ≤ v.wochenstundenVereinbart) then [] else [Fehlt.wochenarbeitszeit]) ++
  (if v.hausgemeinschaft then [] else [Fehlt.hausgemeinschaft])

/-- § 1 Abs 2: Der zweite Abschnitt gilt für das Arbeitsverhältnis. -/
def gilt (v : Verhaeltnis) : Bool := (fehlendes v).isEmpty

/-- Welche arbeitsrechtliche Regelung gilt. `keineSonderregeln` heißt nur: Der zweite Abschnitt des
    HBeG gilt nicht; was stattdessen gilt (AZG, ARG, HGHAG), ist nicht modelliert. -/
inductive Regelung where
  /-- § 3 Abs 1: HGHAG mit Ausnahme der §§ 5 und 6 Abs 1 bis 3, dazu § 3 Abs 2 bis 4 HBeG. -/
  | hghagMitHbegSonderregeln
  /-- § 4 Abs 1: Statt AZG und ARG gilt § 3 Abs 2 bis 4 HBeG (§§ 19c, 19d, 26 AZG bleiben, § 4
      Abs 2 Z 1). -/
  | traegerHbegStattAzg
  /-- Der zweite Abschnitt gilt nicht. -/
  | keineSonderregeln
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und § 4 Abs 1: Die Regelung je nach Arbeitgeber, sofern der zweite Abschnitt gilt. -/
def regelung (v : Verhaeltnis) : Regelung :=
  if gilt v then
    (match v.arbeitgeber with
     | .gemeinnuetzigerAnbieter => .traegerHbegStattAzg
     | _ => .hghagMitHbegSonderregeln)
  else .keineSonderregeln

/-! ## Arbeitszeit und Ruhepausen (§ 3 Abs 2 bis 4) -/

/-- § 3 Abs 2 Satz 1: Höchstgrenze in zwei aufeinander folgenden Wochen, in Minuten (128 Stunden). -/
def zweiWochenGrenze : Nat := 128 * 60

/-- § 3 Abs 2: Die als Arbeitszeit zählenden Minuten aus zwei Wochen. `gesamt` ist die Arbeitszeit
    einschließlich der Arbeitsbereitschaft, `frei` die Bereitschaft im eigenen Wohnraum oder in näherer
    häuslicher Umgebung, in der die Betreuungskraft sonst frei über ihre Zeit verfügt. Nur der Teil der
    Bereitschaft, der über die Höchstgrenze hinausgeht, gilt (Satz 2) nicht als Arbeitszeit. -/
def anrechenbar (gesamt frei : Nat) : Nat :=
  if gesamt ≤ zweiWochenGrenze then gesamt else gesamt - min (gesamt - zweiWochenGrenze) frei

/-- § 3 Abs 2: Die Arbeitszeit der zwei Wochen überschreitet die Höchstgrenze nicht. -/
def zweiWochenZulaessig (gesamt frei : Nat) : Bool := decide (anrechenbar gesamt frei ≤ zweiWochenGrenze)

/-- § 3 Abs 3: Die Ruhepausen eines Tages (Minuten je ununterbrochener Pause) betragen zusammen
    mindestens drei Stunden, und mindestens zwei davon dauern mindestens 30 Minuten. -/
def pausenOk (pausen : List Nat) : Bool :=
  decide (180 ≤ summe pausen) && decide (2 ≤ (pausen.filter (fun p => decide (30 ≤ p))).length)

/-- § 3 Abs 3 und 4 (Lesart des Modells): Höchstens `1440 - 180 - 600 = 660` Minuten Inanspruchnahme je
    24 Stunden: drei Stunden Mindestpausen und „weitere zehn Stunden“ werden addiert. -/
def tagGrenze : Nat := 1440 - 180 - 600

/-- Ein Tag der Betreuung. -/
structure Tag where
  /-- Inanspruchnahme (Arbeitszeit einschließlich Arbeitsbereitschaft) in Minuten. -/
  inanspruchnahme : Nat
  /-- Die Ruhepausen des Tages in Minuten. -/
  pausen : List Nat
  deriving DecidableEq, Repr

/-- § 3 Abs 3 und 4: Der Tag ist zulässig, wenn die Pausen reichen und höchstens `tagGrenze` Minuten
    in Anspruch genommen werden. -/
def tagZulaessig (t : Tag) : Bool := pausenOk t.pausen && decide (t.inanspruchnahme ≤ tagGrenze)

/-! ## Die Pflichten der selbständigen Betreuungskraft (§ 5 Abs 1 HBeG, § 160 Abs 2 GewO) -/

/-- Die Pflichten eines selbständigen Personenbetreuers. -/
structure Selbstaendig where
  /-- § 160 Abs 2 Z 1 GewO: Vereinbarung über Handlungsleitlinien mit der betreuten Person oder ihrem
      gesetzlichen Vertreter abgeschlossen. -/
  leitlinienVereinbart : Bool
  /-- § 160 Abs 2 Z 2 GewO: Haushaltsbuch geführt. -/
  haushaltsbuchGefuehrt : Bool
  /-- § 160 Abs 2 Z 2 GewO: Haushaltsbuch samt Belegsammlung wird so lange aufbewahrt (Monate). -/
  aufbewahrungMonate : Nat
  deriving DecidableEq, Repr

/-- § 160 Abs 2 GewO: Die Pflichten aus Z 1 und Z 2 sind erfüllt (Aufbewahrung zwei Jahre). Ob die
    Betreuungskraft die Leitlinien dann auch befolgt (§ 5 Abs 1 HBeG), ist nicht modelliert. -/
def pflichtenErfuellt (s : Selbstaendig) : Bool :=
  s.leitlinienVereinbart && s.haushaltsbuchGefuehrt && decide (24 ≤ s.aufbewahrungMonate)

/-! ## Ende bei Tod (§ 3 Abs 6) -/

/-- § 3 Abs 6: Das Arbeitsverhältnis endet mit dem Tod der zu betreuenden Person, auch wenn ein
    Angehöriger Arbeitgeber ist. `none` heißt: Das HBeG regelt es nicht (gemeinnütziger Anbieter,
    sonstiger Arbeitgeber). -/
def endetMitTod : Arbeitgeber → Option Bool
  | .zuBetreuendePerson => some true
  | .angehoeriger => some true
  | _ => none

/-! ## Sätze -/

/-- Der zweite Abschnitt gilt genau dann, wenn keine Voraussetzung fehlt. -/
theorem gilt_gdw_nichts_fehlt (v : Verhaeltnis) : gilt v = true ↔ fehlendes v = [] := by
  simp [gilt, List.isEmpty_iff]

/-- Mehr Pflegebedarf schadet nie: Wer bei Stufe `s` die Pflegevoraussetzung erfüllt, erfüllt sie bei
    jeder höheren Stufe. -/
theorem pflegevoraussetzung_monoton (s s' : Nat) (d : Bool) (h : s ≤ s')
    (hv : pflegevoraussetzung s d = true) : pflegevoraussetzung s' d = true := by
  cases d <;> simp [pflegevoraussetzung] at hv ⊢ <;> omega

/-- Demenz hilft: Wer die Voraussetzung ohne Demenz erfüllt, erfüllt sie auch mit Demenz; und mit
    Demenz genügt jede Pflegestufe ab 1, ohne Demenz braucht es mindestens 3. -/
theorem pflegevoraussetzung_demenz_hilft (s : Nat) :
    (pflegevoraussetzung s false = true → pflegevoraussetzung s true = true) ∧
    (1 ≤ s → pflegevoraussetzung s true = true) ∧
    (pflegevoraussetzung s false = true ↔ 3 ≤ s) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [pflegevoraussetzung] <;> omega

/-- Ist die Freizeit kürzer als die Arbeitsperiode, gilt der zweite Abschnitt nicht. -/
theorem freizeit_kuerzer_faellt_heraus (v : Verhaeltnis) (h : v.freizeitTage < v.arbeitsperiodeTage) :
    gilt v = false := by
  have : Fehlt.freizeit ∈ fehlendes v := by
    simp [fehlendes]
    omega
  simp only [gilt]
  cases hf : fehlendes v with
  | nil => rw [hf] at this; simp at this
  | cons _ _ => rfl

/-- § 3 Abs 2: Die Arbeitszeit samt Bereitschaft ist zulässig genau dann, wenn sie die 128 Stunden
    höchstens um die freie Bereitschaft im Wohnraum überschreitet. -/
theorem zweiWochen_iff (gesamt frei : Nat) :
    zweiWochenZulaessig gesamt frei = true ↔ gesamt ≤ zweiWochenGrenze + frei := by
  unfold zweiWochenZulaessig anrechenbar
  rw [decide_eq_true_iff]
  have hg : zweiWochenGrenze = 7680 := rfl
  split <;> omega

/-- Freie Bereitschaft macht nie unzulässig, was ohne sie zulässig war. -/
theorem freie_bereitschaft_monoton (gesamt f f' : Nat) (h : f ≤ f')
    (hz : zweiWochenZulaessig gesamt f = true) : zweiWochenZulaessig gesamt f' = true := by
  rw [zweiWochen_iff] at hz ⊢
  omega

/-- Ein zulässiger Tag hat höchstens elf Stunden Inanspruchnahme (Lehre des Modells, siehe Befunde). -/
theorem tag_nie_ueber_11_stunden (t : Tag) (h : tagZulaessig t = true) : t.inanspruchnahme ≤ 11 * 60 := by
  simp only [tagZulaessig, Bool.and_eq_true] at h
  have h2 := of_decide_eq_true h.2
  unfold tagGrenze at h2
  omega

/-- Ein zulässiger Tag hat Pausen von mindestens drei Stunden. -/
theorem tag_hat_drei_stunden_pausen (t : Tag) (h : tagZulaessig t = true) : 180 ≤ summe t.pausen := by
  simp [tagZulaessig, pausenOk] at h
  exact h.1.1

/-- Vergleich mit dem AZG, das für Betreuungskräfte nach dem HBeG nicht gilt (§ 1 Abs 2 Z 4 AZG, § 4 Abs 1
    HBeG): Ein Tag, der die Grenze des HBeG einhält, läge auch innerhalb der Tagesgrenze von zwölf Stunden
    des § 9 Abs 1 AZG (in vollen Stunden gerechnet). -/
theorem tag_hbeg_unter_azg_tagesgrenze (t : Tag) (h : tagZulaessig t = true) (stunden : Nat)
    (hs : t.inanspruchnahme ≤ stunden * 60) (hmin : stunden * 60 < t.inanspruchnahme + 60) :
    ¬ (12 < stunden) := by
  have := tag_nie_ueber_11_stunden t h
  omega

/-! ## Nicht-Leerheit: Beispiele -/

/-- Eine Betreuerin im Arbeitsverhältnis zum Sohn, Pflegestufe 3, 14 Tage am Stück, dann 14 Tage frei. -/
def beispiel : Verhaeltnis := { arbeitgeber := .angehoeriger, pflegestufe := 3 }

theorem geltung_beispiele :
    gilt beispiel = true ∧
    regelung beispiel = .hghagMitHbegSonderregeln ∧
    regelung { beispiel with arbeitgeber := .gemeinnuetzigerAnbieter } = .traegerHbegStattAzg ∧
    -- Stufe 2 ohne Demenz: Pflegebedarf reicht nicht
    fehlendes { beispiel with pflegestufe := 2 } = [Fehlt.pflegebedarf] ∧
    -- Stufe 2 mit Demenz genügt
    gilt { beispiel with pflegestufe := 2, demenzStaendigerBedarf := true } = true ∧
    -- 21 Tage am Stück sind zu lang, 7 Tage Freizeit zu kurz
    fehlendes { beispiel with arbeitsperiodeTage := 21, freizeitTage := 21 } = [Fehlt.freizeit] ∧
    fehlendes { beispiel with freizeitTage := 7 } = [Fehlt.freizeit] ∧
    -- Sonstiger Arbeitgeber, minderjährig, 40 Wochenstunden, ohne Hausgemeinschaft
    fehlendes { beispiel with alter := 17, arbeitgeber := .sonstiger, wochenstundenVereinbart := 40,
                              hausgemeinschaft := false }
      = [Fehlt.alter, Fehlt.arbeitgeber, Fehlt.wochenarbeitszeit, Fehlt.hausgemeinschaft] ∧
    regelung { beispiel with arbeitgeber := .sonstiger } = .keineSonderregeln := by
  decide

theorem arbeitszeit_beispiele :
    -- genau 128 Stunden: zulässig; eine Minute mehr: unzulässig
    zweiWochenZulaessig (128 * 60) 0 = true ∧
    zweiWochenZulaessig (128 * 60 + 1) 0 = false ∧
    -- 140 Stunden, davon 12 Stunden freie Bereitschaft im Wohnraum: zulässig; nur 11: unzulässig
    zweiWochenZulaessig (140 * 60) (12 * 60) = true ∧
    zweiWochenZulaessig (140 * 60) (11 * 60) = false ∧
    -- Pausen: 3 Stunden in drei Pausen; drei Stunden in einer Pause ist zu wenig Pausen
    pausenOk [60, 60, 60] = true ∧ pausenOk [180] = false ∧ pausenOk [30, 30, 30, 30, 30, 20] = false ∧
    pausenOk [30, 30, 120, 10] = true ∧
    -- Tag mit 11 Stunden: zulässig; 11 Stunden und eine Minute: nicht
    tagZulaessig { inanspruchnahme := 660, pausen := [60, 60, 60] } = true ∧
    tagZulaessig { inanspruchnahme := 661, pausen := [60, 60, 60] } = false ∧
    tagZulaessig { inanspruchnahme := 600, pausen := [180] } = false := by
  decide

/-- Vergleich mit dem AZG, das für Betreuungskräfte nach dem HBeG nicht gilt (§ 1 Abs 2 Z 4 AZG, § 4 Abs 1
    HBeG): Eine Woche mit täglich neun Stunden (inklusive Bereitschaft) läge über der 60-Stunden-Woche des
    § 9 AZG (63 Stunden), zwei solche Wochen (126 Stunden) bleiben aber unter den 128 Stunden des § 3
    Abs 2 HBeG, sind also nach dem HBeG zulässig. -/
theorem woche_hbeg_ok_azg_verstoss :
    AZG.Arbeitszeit.hoechstgrenzenVerstoesse [9, 9, 9, 9, 9, 9, 9] = [AZG.Arbeitszeit.Verstoss.wochenarbeitszeit] ∧
    zweiWochenZulaessig (2 * 63 * 60) 0 = true := by
  decide

theorem tod_beispiele :
    endetMitTod .angehoeriger = some true ∧ endetMitTod .gemeinnuetzigerAnbieter = none := by
  decide

theorem selbstaendig_beispiele :
    pflichtenErfuellt { leitlinienVereinbart := true, haushaltsbuchGefuehrt := true, aufbewahrungMonate := 24 }
      = true ∧
    pflichtenErfuellt { leitlinienVereinbart := true, haushaltsbuchGefuehrt := true, aufbewahrungMonate := 23 }
      = false ∧
    pflichtenErfuellt { leitlinienVereinbart := false, haushaltsbuchGefuehrt := true, aufbewahrungMonate := 36 }
      = false := by
  decide

/-- Anschluss an `BPGG.Pflegegeld`: Der Bedarf von 130 Stunden im Monat ergibt Stufe 3, und damit die
    Pflegevoraussetzung ohne Demenz; 80 Stunden ergeben Stufe 1, das genügt nur mit Demenz. -/
theorem anschluss_bpgg :
    pflegevoraussetzung (BPGG.Pflegegeld.stufenNr { minutenMonat := BPGG.Pflegegeld.stunden 130 }) false = true ∧
    pflegevoraussetzung (BPGG.Pflegegeld.stufenNr { minutenMonat := BPGG.Pflegegeld.stunden 80 }) false = false ∧
    pflegevoraussetzung (BPGG.Pflegegeld.stufenNr { minutenMonat := BPGG.Pflegegeld.stunden 80 }) true = true := by
  decide

end AustrianLawLean.HBeG.Betreuung
