import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.ASVG.Pflichtversicherung

/-!
# Beamten-Kranken- und Unfallversicherung: Beitragsgrundlage, Beitragssätze und Aufteilung (§§ 19, 20, 21, 22 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 19 (`NOR40243377`), § 20 (`NOR40269486`), § 21 (`NOR40174441`), § 22 (`NOR40211873`). Die Höchstbeitragsgrundlage 2027 (7 410 Euro je Monat) und der Betrag der Selbstversicherung 2027 (24,74 Euro) stehen in
der Kundmachung BGBl. II Nr. 386/2026 (§§ 7 und 8); die Anmerkungen zum Gesetzestext führen sie noch nicht.

Zitate:
* **§ 19 Abs 1 Z 1:** „für die in § 1 Abs. 1 Z. 1 bis 5 und 14 lit. a genannten Versicherten a) das Gehalt oder der sonstige monatliche Bezug, b) die Haushaltszulage sowie Kinderzulage und Kinderzuschuss,
  c) die ruhegenußfähigen (pensionsfähigen) Zulagen“
* **§ 19 Abs 6:** „Die allgemeine Beitragsgrundlage, die im Durchschnitt des Beitragszeitraumes oder des Teiles des Beitragszeitraumes, in dem Beitragspflicht bestanden hat, auf den Kalendertag
  entfällt, darf die Höchstbeitragsgrundlage (Anm. 1) nicht überschreiten. Als Höchstbeitragsgrundlage gilt der gemäß § 108 Abs. 1 und 3 ASVG festgestellte Betrag. Beitragszeitraum ist der Kalendermonat,
  der einheitlich mit 30 Tagen anzunehmen ist.“ Anm. 1: „die Höchstbeitragsgrundlage beträgt gemäß BGBl. II Nr. 459/2022 für 2023: 5 850,00 € […] gemäß BGBl. II Nr. 263/2025 für 2026: 6 930,00 €“
* **§ 20 Abs 1:** „Als allgemeiner Beitrag sind, sofern sich nicht aus den Abs. 1a bis 1d, 2 und 2a etwas anderes ergibt, 7,635% der Beitragsgrundlage (§ 19) zu leisten.“
* **§ 20 Abs 1a:** „[…] sowie Versicherte nach § 1 Abs. 1 Z 25 bis 28 und 31 bis 33 und 37 haben als allgemeinen Beitrag 7,65% der Beitragsgrundlage (§ 19) zu leisten.“
* **§ 20 Abs 1b:** „[…] sowie Versicherte nach § 1 Abs. 1 Z 34 bis 36 haben als allgemeinen Beitrag 9,05% der Beitragsgrundlage (§ 19) zu leisten.“
* **§ 20 Abs 1c:** „Versicherte nach § 1 Abs. 1 Z 38 haben als allgemeinen Beitrag 3,35% der Beitragsgrundlage (§ 19) zu leisten.“
* **§ 20 Abs 2:** „Versicherte gemäß § 1 Abs. 1 Z 7, 12 und 14 lit. b haben zusätzlich 1,9% der Beitragsgrundlage (Abs. 1) als Beitrag zu leisten.“
* **§ 20 Abs 3:** „Der monatliche Beitrag für Selbstversicherte nach § 7a beträgt hinsichtlich der Krankenversicherung 16,24 Euro (Anm. 1) . An die Stelle dieses Betrages tritt ab 1. Jänner eines jeden Jahres,
  erstmals ab 1. Jänner 2016, der unter Bedachtnahme auf § 108 Abs. 6 ASVG mit der jeweiligen Aufwertungszahl (§ 108a Abs. 1 ASVG) vervielfachte Betrag.“ Anm. 1: „gemäß BGBl. II Nr. 417/2024 für 2025: 22,04 €
  gemäß BGBl. II Nr. 263/2025 für 2026: 23,65 €“
* **§ 21 Abs 1:** „Von den Sonderzahlungen, das sind Zahlungen, die in größeren Zeiträumen als Kalendermonaten gewährt werden, wie zum Beispiel ein 13. oder 14. Monatsbezug, Weihnachts- oder Urlaubsgeld,
  Gewinnanteile oder Bilanzgeld, sind unbeschadet der Bestimmung des § 19 Abs. 3 Beiträge mit dem gleichen Hundertsatz wie für die allgemeinen Beiträge (§ 20) zu leisten. Hiebei sind die in einem Kalenderjahr
  fällig werdenden Sonderzahlungen bis zum doppelten Betrag der für Jänner dieses Jahres geltenden Höchstbeitragsgrundlage (§ 19 Abs. 6) zu berücksichtigen.“
* **§ 22 Abs 1:** „Von den nach den §§ 20 Abs. 1 und 21 festgesetzten Beiträgen entfallen, sofern in den Abs. 1a bis 1d nichts anderes bestimmt ist, auf den Versicherten 4,1% der Beitragsgrundlage und auf den
  Dienstgeber 3,535% der Beitragsgrundlage; ist die Beitragsgrundlage ein Waisenversorgungsgenuss, so hat der Dienstgeber den Beitrag zur Gänze allein zu tragen.“
* **§ 22 Abs 1a:** „[…] entfallen auf den Versicherten 3,87% der Beitragsgrundlage und auf den Dienstgeber 3,78% der Beitragsgrundlage.“
* **§ 22 Abs 1b:** „[…] entfallen auf den Versicherten 4,75% der Beitragsgrundlage und auf den Dienstgeber 4,30% der Beitragsgrundlage.“
* **§ 22 Abs 1c:** „Bei den nach § 1 Abs. 1 Z 38 Versicherten entfallen auf den Versicherten 1,67% der Beitragsgrundlage und auf den Dienstgeber 1,68% der Beitragsgrundlage.“
* **§ 22 Abs 6:** „Die auf die Versicherten und deren Dienstgeber entfallenden Beitragsteile sind auf Cent zu runden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu `"B-KUVG §19"`, `"§20"`, `"§20b"`, `"§21"` und `"§22"` beim Obersten Gerichtshof und beim Verwaltungsgerichtshof: keine Treffer.

## Befunde

* **Die Anteile ergeben den Gesamtsatz (`anteile_summe_gleich_gesamtsatz`):** Für jede der vier Beitragsarten ist Versichertenanteil plus Dienstgeberanteil gleich dem Beitragssatz (7,635 = 4,1 + 3,535; 7,65 = 3,87 + 3,78; 9,05 = 4,75 + 4,30; 3,35 = 1,67 + 1,68).
* **Das Runden der Teile kann einen Cent kosten (`gerundete_teile_nahe_gesamt`):** Weil § 22 Abs 6 jeden Teil auf Cent rundet, weicht die Summe der gerundeten Teile vom gerundeten Gesamtbeitrag um höchstens einen Cent ab.
* **Oberhalb der Höchstbeitragsgrundlage ändert mehr Bezug nichts (`ueber_hoechstgrundlage_gleich`):** Beitrag und Anteile hängen nur vom gekappten Bezug ab. Bei 30 Tagen ist die Grenze für 2026 6 930 Euro (`hoechstgrundlage_2026`).
* **Sonderzahlungen werden bis zum Doppelten der Jänner-Höchstbeitragsgrundlage berücksichtigt (`sonderzahlung_gedeckelt`).**
* **Der Betrag der Selbstversicherung 2026 folgt aus 2025 und der Aufwertungszahl (`selbstversicherung_2026_nachgerechnet`), der Betrag 2027 aus 2026 (`bkuvg_selbstversicherung_2027_nachgerechnet`).**

Als „ausgewiesen“ gekennzeichnete Befunde entfalten nur die Definition (`decide` oder Umformung der Definition); sie sind keine zusätzliche Aussage über das Gesetz. Mehr als die Definition zeigen: `beitrag_monoton`, `ueber_hoechstgrundlage_gleich`, `gerundete_teile_nahe_gesamt` und die Beispiele.

**Annahmen und Lesarten:**
* Rundung auf Cent: Das Modell rundet kaufmännisch (halbe Cent nach oben). Der Wortlaut des § 22 Abs 6 sagt nur „auf Cent zu runden“ (Lesart). Der Gesamtbeitrag (nicht gesetzlich gerundet) wird in `beitrag` ebenso gerundet.
* Die Höchstbeitragsgrundlage je Kalendertag ist ein Parameter (23 100 Cent für 2026, 24 700 Cent für 2027 aus `ASVG.Beitragsgrundlage.hbgTag2027`); das Modell prüft, dass 30 Tage 6 930 Euro ergeben (Anmerkung zu § 19).
* Der Beitrag auf Sonderzahlungen rechnet mit demselben Satz auf die bis zum Doppelten der Jänner-Höchstbeitragsgrundlage gedeckelte Summe aller im Kalenderjahr fälligen Sonderzahlungen (§ 21 Abs 1).
* Für die Beitragsgrundlage nimmt das Modell den Bezug (Cent je Beitragszeitraum) als gegeben; welche Bezugsbestandteile dazugehören (§ 19 Abs 1), ist Eingabe.

## Nicht modelliert

* In diesem Modul nicht: die Beitragsgrundlagen der anderen Gruppen und die übrigen Fälle der §§ 19 bis 22 und 23 bis 24b (Karenzurlaub, Kürzung, Mehrfachversicherung, Zusatzbeitrag, Einzahlung): siehe `BKUVG.BeitraegeKrankenversicherung`.
* Beiträge der Unfallversicherung: siehe `BKUVG.Unfallbeitraege`.
* Das Zusammentreffen des Waisenversorgungsgenusses mit den Beitragsarten der Abs 1a bis 1c (der Wortlaut nennt es nur in Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 20, 21, 22 B-KUVG (Beitragsgrundlage, Höchstbeitragsgrundlage 2026, Beitragssätze, Aufteilung, Sonderzahlungen, Selbstversicherung) | `hoechstgrundlage_2026`, `anteile_summe_gleich_gesamtsatz`, `gerundete_teile_nahe_gesamt`, `waise_dienstgeber_traegt_alles`, `beitrag_monoton`, `sonderzahlung_gedeckelt`, `selbstversicherung_2026_nachgerechnet`, `bkuvg_selbstversicherung_2027_nachgerechnet`

namespace AustrianLawLean.BKUVG.Beitraege

/-- Kaufmännisch gerundete Division `z / n` auf eine ganze Zahl (halbe nach oben); `n > 0`. -/
def rundeKaufm (z n : Nat) : Nat := (2 * z + n) / (2 * n)

/-! ## Beitragsgrundlage und Höchstbeitragsgrundlage (§ 19) -/

/-- § 19 Abs 6 Satz 3: Beitragszeitraum ist der Kalendermonat, „einheitlich mit 30 Tagen anzunehmen“. -/
def beitragszeitraumTage : Nat := 30

/-- § 19 Abs 6 mit Anm. 1: Höchstbeitragsgrundlage je Beitragszeitraum von 30 Tagen im Jahr 2026 in Cent: 6 930,00 Euro. -/
def hoechstgrundlageMonat2026 : Nat := 693000

/-- Die Höchstbeitragsgrundlage 2026 je Kalendertag (`ASVG.Beitragsgrundlage.hbgTag2026`, 231 Euro) mal 30 Tage ergibt die 6 930 Euro der Anmerkung. -/
theorem hoechstgrundlage_2026 :
    ASVG.Beitragsgrundlage.hbgTag2026 * beitragszeitraumTage = hoechstgrundlageMonat2026 := by
  decide

/-- § 19 Abs 6 Satz 1: Die allgemeine Beitragsgrundlage, die im Durchschnitt auf den Kalendertag entfällt, darf die Höchstbeitragsgrundlage nicht überschreiten. Für einen Zeitraum mit
    `tage` Tagen Beitragspflicht (30 bei einem vollen Kalendermonat) ist das der Bezug `bezug` (Cent), höchstens `hbgTag * tage`. -/
def beitragsgrundlage (hbgTag tage bezug : Nat) : Nat := min bezug (hbgTag * tage)

/-- Befund (ausgewiesen: entfaltet die Definition): Die gekappte Beitragsgrundlage überschreitet die Höchstbeitragsgrundlage nie. -/
theorem beitragsgrundlage_hoechstens (hbgTag tage bezug : Nat) : beitragsgrundlage hbgTag tage bezug ≤ hbgTag * tage := by
  unfold beitragsgrundlage
  omega

/-! ## Beitragssätze und Aufteilung (§§ 20, 22) -/

/-- Die vier Beitragsarten der Krankenversicherung nach § 20 Abs 1 bis 1c. -/
inductive Beitragsart where
  /-- § 20 Abs 1 und § 22 Abs 1: 7,635 %, davon Versicherter 4,1 % und Dienstgeber 3,535 %. -/
  | allgemein
  /-- § 20 Abs 1a und § 22 Abs 1a: Versicherte nach Z 25 bis 28, 31 bis 33, 37 (und bestimmte Bedienstete der VAEB): 7,65 %. -/
  | abs1a
  /-- § 20 Abs 1b und § 22 Abs 1b: Versicherte nach Z 34 bis 36 (und bestimmte Bedienstete der VAEB): 9,05 %. -/
  | abs1b
  /-- § 20 Abs 1c und § 22 Abs 1c: Lehrlinge (Z 38): 3,35 %. -/
  | abs1c
  deriving DecidableEq, Repr

/-- § 20 Abs 1, 1a, 1b, 1c: der allgemeine Beitrag in Hunderttausendsteln der Beitragsgrundlage (7,635 % ist 7635). -/
def satzGesamt : Beitragsart → Nat
  | .allgemein => 7635
  | .abs1a => 7650
  | .abs1b => 9050
  | .abs1c => 3350

/-- § 22 Abs 1, 1a, 1b, 1c: der auf den Versicherten entfallende Teil in Hunderttausendsteln (4,1 % ist 4100). -/
def satzVersicherter : Beitragsart → Nat
  | .allgemein => 4100
  | .abs1a => 3870
  | .abs1b => 4750
  | .abs1c => 1670

/-- § 22 Abs 1, 1a, 1b, 1c: der auf den Dienstgeber entfallende Teil in Hunderttausendsteln (3,535 % ist 3535). -/
def satzDienstgeber : Beitragsart → Nat
  | .allgemein => 3535
  | .abs1a => 3780
  | .abs1b => 4300
  | .abs1c => 1680

/-- Befund: Für jede Beitragsart ergeben die Anteile von Versichertem und Dienstgeber den Beitragssatz des § 20. -/
theorem anteile_summe_gleich_gesamtsatz (a : Beitragsart) : satzVersicherter a + satzDienstgeber a = satzGesamt a := by
  cases a <;> rfl

/-- § 20 Abs 1 bis 1c: der allgemeine Beitrag in Cent, aus dem Bezug (Beitragsgrundlage in Cent), kaufmännisch auf Cent gerundet (Lesart). -/
def beitrag (a : Beitragsart) (bgl : Nat) : Nat := rundeKaufm (bgl * satzGesamt a) 100000

/-- Die Beitragslast: Anteil des Versicherten und des Dienstgebers in Cent. -/
structure Anteile where
  /-- Der auf den Versicherten entfallende Beitragsteil in Cent. -/
  versicherter : Nat
  /-- Der auf den Dienstgeber entfallende Beitragsteil in Cent. -/
  dienstgeber : Nat
  deriving DecidableEq, Repr

/-- § 22 Abs 1, 1a bis 1c, 6: Aufteilung der Beitragslast mit Rundung jedes Teils auf Cent. Ist die Beitragsgrundlage ein Waisenversorgungsgenuss
    (`waise`), trägt der Dienstgeber den Beitrag der Art `allgemein` allein (§ 22 Abs 1 zweiter Halbsatz).
    @key p22/abs1 @key p22/abs1a @key p22/abs1b @key p22/abs1c @key p22/abs6 -/
def anteile (a : Beitragsart) (waise : Bool) (bgl : Nat) : Anteile :=
  if waise && a == .allgemein then
    { versicherter := 0, dienstgeber := beitrag .allgemein bgl }
  else
    { versicherter := rundeKaufm (bgl * satzVersicherter a) 100000,
      dienstgeber := rundeKaufm (bgl * satzDienstgeber a) 100000 }

/-- Befund: Wegen der Rundung jedes Teils auf Cent (§ 22 Abs 6) weicht die Summe der beiden Teile vom gerundeten Gesamtbeitrag um höchstens einen Cent ab
    (ohne Waisenversorgungsgenuss). -/
theorem gerundete_teile_nahe_gesamt (a : Beitragsart) (bgl : Nat) :
    (anteile a false bgl).versicherter + (anteile a false bgl).dienstgeber ≤ beitrag a bgl + 1 ∧
    beitrag a bgl ≤ (anteile a false bgl).versicherter + (anteile a false bgl).dienstgeber + 1 := by
  cases a <;> simp [anteile, beitrag, rundeKaufm, satzGesamt, satzVersicherter, satzDienstgeber] <;> omega

/-- Befund (ausgewiesen: entfaltet die Definition): Beim Waisenversorgungsgenuss trägt der Versicherte nichts (§ 22 Abs 1 zweiter Halbsatz). -/
theorem waise_dienstgeber_traegt_alles (bgl : Nat) :
    (anteile .allgemein true bgl).versicherter = 0 ∧ (anteile .allgemein true bgl).dienstgeber = beitrag .allgemein bgl := by
  simp [anteile]

/-- Befund: Der Beitrag ist monoton im Bezug: ein höherer Bezug (bei gleicher Höchstbeitragsgrundlage) bringt nie weniger Beitrag. -/
theorem beitrag_monoton (a : Beitragsart) (hbgTag tage b b' : Nat) (h : b ≤ b') :
    beitrag a (beitragsgrundlage hbgTag tage b) ≤ beitrag a (beitragsgrundlage hbgTag tage b') := by
  unfold beitrag beitragsgrundlage rundeKaufm
  have : min b (hbgTag * tage) ≤ min b' (hbgTag * tage) := by omega
  have h2 : min b (hbgTag * tage) * satzGesamt a ≤ min b' (hbgTag * tage) * satzGesamt a := Nat.mul_le_mul_right _ this
  omega

/-- Befund: Oberhalb der Höchstbeitragsgrundlage ändert mehr Bezug am Beitrag nichts: Liegen beide Bezüge bei oder über der Grenze, ist der Beitrag derselbe. -/
theorem ueber_hoechstgrundlage_gleich (a : Beitragsart) (hbgTag tage b b' : Nat) (h : hbgTag * tage ≤ b) (h' : hbgTag * tage ≤ b') :
    beitrag a (beitragsgrundlage hbgTag tage b) = beitrag a (beitragsgrundlage hbgTag tage b') := by
  unfold beitragsgrundlage
  have e1 : min b (hbgTag * tage) = hbgTag * tage := by omega
  have e2 : min b' (hbgTag * tage) = hbgTag * tage := by omega
  rw [e1, e2]

/-- § 20 Abs 2: der zusätzliche Beitrag von 1,9 % der Beitragsgrundlage für Versicherte nach § 1 Abs 1 Z 7, 12 und 14 lit b (Ruhe- und Versorgungsbezieher),
    kaufmännisch auf Cent gerundet (Lesart). -/
def zusatzbeitragRuhebezug (bgl : Nat) : Nat := rundeKaufm (bgl * 1900) 100000

/-! ## Sonderzahlungen (§ 21) -/

/-- § 21 Abs 1 Satz 2: Die in einem Kalenderjahr fällig werdenden Sonderzahlungen werden bis zum doppelten Betrag der für Jänner dieses Jahres geltenden
    Höchstbeitragsgrundlage (je Beitragszeitraum, `hbgJaenner`) berücksichtigt. -/
def sonderzahlungsGrundlage (hbgJaenner summe : Nat) : Nat := min summe (2 * hbgJaenner)

/-- Befund (ausgewiesen: entfaltet die Definition): Die berücksichtigte Sonderzahlung ist nie größer als das Doppelte der Jänner-Höchstbeitragsgrundlage (`sonderzahlung_gedeckelt`). -/
theorem sonderzahlung_gedeckelt (hbgJaenner summe : Nat) : sonderzahlungsGrundlage hbgJaenner summe ≤ 2 * hbgJaenner := by
  unfold sonderzahlungsGrundlage
  omega

/-- Der Beitrag auf Sonderzahlungen: derselbe Satz wie der allgemeine Beitrag (§ 21 Abs 1 Satz 1), angewandt auf die gedeckelte Sonderzahlung. -/
def sonderzahlungsBeitrag (a : Beitragsart) (hbgJaenner summe : Nat) : Nat := beitrag a (sonderzahlungsGrundlage hbgJaenner summe)

/-! ## Selbstversicherung (§ 20 Abs 3) -/

/-- § 20 Abs 3 mit Anm. 1: der monatliche Krankenversicherungsbeitrag für Selbstversicherte nach § 7a im Jahr 2025 in Cent (22,04 Euro). -/
def selbstversicherung2025 : Nat := 2204

/-- § 20 Abs 3 mit Anm. 1: derselbe Beitrag für 2026 in Cent (23,65 Euro). -/
def selbstversicherung2026 : Nat := 2365

/-- § 20 Abs 3 Satz 2: der Beitrag des Folgejahres aus dem des Vorjahres mal Aufwertungszahl (Tausendstel), auf Cent gerundet (kaufmännisch; Lesart,
    der Wortlaut verweist auf § 108 Abs 6 ASVG). -/
def selbstversicherungFolgejahr (vorjahr zahl : Nat) : Nat := ASVG.Pflichtversicherung.aufgewertet vorjahr zahl

/-- Der Betrag 2026 folgt aus dem Betrag 2025 und der Aufwertungszahl 2026 (1,073): 22,04 Euro mal 1,073 gerundet ergibt 23,65 Euro. -/
theorem selbstversicherung_2026_nachgerechnet :
    selbstversicherungFolgejahr selbstversicherung2025 ASVG.Pflichtversicherung.aufwertungszahl2026 = selbstversicherung2026 := by
  decide

/-- § 19 Abs 6 mit § 7 der Kundmachung BGBl. II Nr. 386/2026: Höchstbeitragsgrundlage je Monat 2027 in Cent: 7 410,00 Euro. -/
def hoechstgrundlageMonat2027 : Nat := 741000

/-- § 20 Abs 3 mit § 8 Z 1 der Kundmachung BGBl. II Nr. 386/2026: Selbstversicherungsbeitrag 2027 in Cent (24,74 Euro). -/
def selbstversicherung2027 : Nat := 2474

/-- Die kundgemachten 7 410 Euro sind 30 Tage zu 247 Euro. -/
theorem bkuvg_hoechstgrundlage_2027 :
    ASVG.Beitragsgrundlage.hbgTag2027 * beitragszeitraumTage = hoechstgrundlageMonat2027 := by
  decide

/-- Der Betrag 2027 folgt aus dem Betrag 2026 und der Aufwertungszahl 2027 (1,046). -/
theorem bkuvg_selbstversicherung_2027_nachgerechnet :
    selbstversicherungFolgejahr selbstversicherung2026 ASVG.Beitragsgrundlage.aufwertungszahl2027 = selbstversicherung2027 := by
  decide

/-! ## Beispiele -/

/-- Nicht-Leerheit: Ein Beamter mit 4 000 Euro Monatsbezug (400 000 Cent, unter der Höchstbeitragsgrundlage) zahlt 7,635 %: 30 540 Cent, davon trägt er
    16 400 Cent (4,1 %), der Dienstgeber 14 140 Cent (3,535 %). -/
theorem beispiel_4000_euro :
    beitrag .allgemein (beitragsgrundlage ASVG.Beitragsgrundlage.hbgTag2026 beitragszeitraumTage 400000) = 30540 ∧
    anteile .allgemein false 400000 = { versicherter := 16400, dienstgeber := 14140 } := by
  decide

/-- Beispiel (über der Höchstbeitragsgrundlage): Ein Bezug von 8 000 Euro wird auf 6 930 Euro gekappt; der Beitrag ist derselbe wie bei 9 000 Euro
    (693 000 Cent mal 7,635 % ergibt 52 910,55, gerundet 52 911 Cent). -/
theorem beispiel_ueber_hoechstgrundlage :
    beitrag .allgemein (beitragsgrundlage ASVG.Beitragsgrundlage.hbgTag2026 beitragszeitraumTage 800000) = 52911 ∧
    beitrag .allgemein (beitragsgrundlage ASVG.Beitragsgrundlage.hbgTag2026 beitragszeitraumTage 900000) = 52911 := by
  decide

/-- Beispiel (Rundung): Bei einer Beitragsgrundlage von 3 333,33 Euro (333 333 Cent) ergibt 7,635 % gerundet 25 450 Cent, die Teile 13 667 und 11 783 summieren sich auf
    ebenfalls 25 450. Bei 1 000,07 Euro (100 007 Cent) rundet der Gesamtbeitrag auf 7 636 Cent (7 635,53), die Teile aber auf 4 100 (4 100,29) und 3 535 (3 535,25),
    zusammen 7 635: ein Cent weniger als der gerundete Gesamtbeitrag. -/
theorem beispiel_rundung :
    anteile .allgemein false 333333 = { versicherter := 13667, dienstgeber := 11783 } ∧
    beitrag .allgemein 333333 = 25450 ∧
    anteile .allgemein false 100007 = { versicherter := 4100, dienstgeber := 3535 } ∧
    beitrag .allgemein 100007 = 7636 := by
  decide

/-- Beispiel (Sonderzahlungen): Bei Höchstbeitragsgrundlage 6 930 Euro im Jänner werden Sonderzahlungen bis 13 860 Euro berücksichtigt; 12 000 Euro bleiben ganz,
    16 000 Euro werden auf 13 860 Euro gekappt. -/
theorem beispiel_sonderzahlung :
    sonderzahlungsGrundlage hoechstgrundlageMonat2026 1200000 = 1200000 ∧
    sonderzahlungsGrundlage hoechstgrundlageMonat2026 1600000 = 1386000 := by
  decide

/-- Beispiel (Ruhebezug): Ein Ruhegenuss von 3 000 Euro (300 000 Cent): Beitrag 22 905 Cent (7,635 %) plus Zusatzbeitrag 5 700 Cent (1,9 %, § 20 Abs 2). -/
theorem beispiel_ruhegenuss :
    beitrag .allgemein 300000 = 22905 ∧ zusatzbeitragRuhebezug 300000 = 5700 := by
  decide

/-- Der Zusatzbeitrag von 1,9 % auf den Cent, an einem großen Betrag. -/
theorem bkuvg_zusatzbeitrag_satz : zusatzbeitragRuhebezug 1000000000000 = 19000000000 := by decide

end AustrianLawLean.BKUVG.Beitraege
