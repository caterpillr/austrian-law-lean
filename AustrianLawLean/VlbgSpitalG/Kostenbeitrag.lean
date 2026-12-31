import AustrianLawLean.Krankenanstalten.Kostenbeitrag
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberger Spitalgesetz (Spitalgesetz 2005): Kostenbeiträge je Pflegetag (§ 85)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (Gesetzesnummer 20000372): § 85 (`LVB40040902`, seit 1. Jänner 2020;
Fassung LGBl. Nr. 7/2011, 10/2018, 24/2020). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die älteren
Fassungen (`LVB40033289`, 1. Jänner 2017 bis 31. Dezember 2019; `LVB40005230`, 23. Februar 2011 bis 31. Dezember 2016) sind nicht
gelesen. Die Funktionen mit Stichtag (`…Am`) geben vor 2020 `keinBetragErfasst` aus.

Verordnete Jahresbeträge (RIS, CC BY 4.0, ohne konsolidierten Text): *LKF-Gebühren-, Pflege- und Sondergebührenverordnung
2026, LGBl. Nr. 95/2025* (die Änderung *LGBl. Nr. 19/2026* lässt § 9 unberührt) und *für 2027, LGBl. Nr. 65/2026*, jeweils § 9:
„Der von Patientinnen und Patienten der allgemeinen Pflegeklasse zu entrichtende Kostenbeitrag“ wird mit 13,40 Euro (2026)
bzw. 13,83 Euro (2027) festgesetzt. Von Patientinnen und Patienten der allgemeinen Gebührenklasse, „bei welchen das
durchschnittliche monatliche Nettoeinkommen der im gemeinsamen Haushalt lebenden Personen unter dem 1,5-fachen des
Richtsatzes gemäß § 293 ASVG liegt, kann auf Antrag ein verringerter Kostenbeitrag entrichtet werden“: 9,28 Euro (2026) bzw.
9,58 Euro (2027). „Als Pflegetag gilt jeder Tag eines stationären Aufenthaltes in einer Krankenanstalt. Ein Pflegetag dauert
von 0:00 bis 24:00 Uhr“ (§ 10). Für andere Jahre ist kein Betrag erfasst (`none`).

* **§ 85 Abs 1:** Der Rechtsträger hat von den Patienten gemäß Abs 4 „einen Kostenbeitrag in der Höhe von 7,82 Euro für jeden
  Pflegetag“ einzuheben. Die Landesregierung kann mit Verordnung bestimmen, dass Personen, für die dieser Betrag eine
  soziale Härte ist, „nur einen verringerten Kostenbeitrag in der Höhe von 5,42 Euro je Pflegetag“ leisten müssen. Die
  Jahresverordnung legt den verringerten Betrag fest (siehe oben); ob er gewährt wird, ist Ermessen (`haerteVerordnung`).
* **§ 85 Abs 2:** Dazu kommt „einen Finanzierungsbeitrag in der Höhe von 1,45 Euro für jeden Pflegetag“ von denselben Patienten.
* **§ 85 Abs 3:** Von Patienten gemäß Abs 4 und von Patienten der Sonderklasse ist „einen Beitrag von 73 Cent für jeden Pflegetag“
  einzuheben; er wird halbjährlich an die Patientenanwaltschaft überwiesen.
* **§ 85 Abs 4:** Zahlen müssen sozialversicherte Personen der allgemeinen Pflegeklasse, deren Anstaltsbehandlung entweder
  durch LKF-Gebührenersätze des Landesgesundheitsfonds oder durch Gebührenersätze eines Sozialversicherungsträgers oder einer
  Gebietskörperschaft mit Krankenfürsorge abgegolten wird. Der Text verlangt keine volle Deckung (anders als § 57 K-KAO,
  siehe `KKAO/Aufenthaltskostenbeitrag.lean`). Der Aufrufer gibt die Deckung als Tatsache ein.
* **§ 85 Abs 5:** Ausgenommen von der Beitragspflicht sind Patienten unter 18 Jahren (lit a), für die schon ein Kostenbeitrag
  nach § 447f ASVG geleistet wird (lit b), bei Mutterschaft (lit c), bei nachweislicher Rezeptgebührbefreiung (lit d), bei
  Aufnahme zur Organspende (lit e) und bei Entlassung aus organisatorischen Gründen vor dem geplanten Eingriff (lit f). Das
  Modell liest „Von der Beitragspflicht ausgenommen“ als Ausnahme von allen drei Beiträgen (Abs 1 bis 3), Lesart.
* **§ 85 Abs 6:** Die Beiträge dürfen pro Patient für höchstens 28 Kalendertage je Kalenderjahr eingehoben werden; für den Tag
  einer Überstellung nur von der übernehmenden Anstalt.
* **§ 85 Abs 7:** „Der Kostenbeitrag gemäß Abs. 1 vermindert oder erhöht sich zum 1. Jänner eines jeden Jahres“ nach dem
  Verbraucherpreisindex; die Landesregierung setzt ihn durch Verordnung fest.

Die Funktionen nehmen die Beträge als Eingaben. Angepasst wird nach Abs 7 nur der Kostenbeitrag nach Abs 1 (`satzVoll` und
`satzVerringert` sind die Ausgangsbeträge); die Beiträge nach Abs 2 und 3 (`satzAbs2`, `satzAbs3`) stehen fest im Text.

## Lesarten

* **Ausnahme für alle drei Beiträge (Lesart):** Abs 5 spricht von der „Beitragspflicht“ allgemein. Gegenlesart: die Ausnahme
  gälte nur für den Kostenbeitrag des Abs 1. Das Modell folgt der ersten Lesart.
* **Höchstdauer gemeinsam gezählt (Lesart):** Abs 6 nennt „Der Kostenbeitrag und die anderen Beiträge“ mit einer Höchstdauer,
  ohne zu sagen, ob sie gemeinsam oder je Beitrag gilt. Das Modell führt einen Zähler (`vorher`) für alle drei Beiträge.
  Gegenlesart: Zählung je Beitrag. Ein Unterschied entsteht beim Wechsel der Klasse im selben Jahr: Nach 28 Tagen in der
  Sonderklasse (nur Abs 3) fällt nach dem Modell in der allgemeinen Klasse kein Kostenbeitrag mehr an, bei Zählung je Beitrag
  schon.

## Geltungsbeginn

Die Fassung seit 1. Jänner 2020 (`LVB40040902`). Die Funktionen mit `…Am` geben für Stichtage vor 2020 `keinBetragErfasst` aus.

## Rechtsprechung

Gesucht im RIS: `judikatur "SpitalG Vlbg 2005"` Vwgh 24 Treffer (nur die ersten zehn gelesen, Rechtssätze zu § 36, § 115 und
§ 3, nicht zu § 85), Lvwg 5 Treffer; `judikatur "SpitalG Vlbg 2005 § 85"` Vwgh 1 Treffer (betrifft § 30 Abs 2), Lvwg 0 Treffer;
`judikatur "Kostenbeitrag Vorarlberg Krankenanstalt Pflegetag"` Vwgh und Lvwg je 0 Treffer. Keine Entscheidung betrifft § 85;
das Modell folgt dem Wortlaut.

## Befunde

* **Offene Härte: Geben voller und verringerter Satz verschiedene Beträge, bleibt der Kostenbeitrag offen
  (`vlbg_haerte_offen_verschieden`); ohne Pflicht bleibt er null (`vlbg_haerte_offen_null`).**
* **Die Sonderklasse zahlt nur den Beitrag nach Abs 3 (`vlbg_sonderklasse_nur_drei`).** Kostenbeitrag und Finanzierungsbeitrag
  gelten nach dem Wortlaut nur für die Patienten nach Abs 4.
* **Die Ausnahme nach Abs 5 erfasst alle drei Beiträge (`vlbg_ausgenommen_ohne_beitrag`), Lesart oben.**

## Nicht modelliert

* § 85 Abs 7 (Berechnung der Anpassung zum 1. Jänner): Die Beträge kommen aus den Verordnungen und werden nicht nachgerechnet.
* § 85 Abs 1 satz 3, Abs 2 satz 2, Abs 3 satz 2 (Einhebung für Fondskrankenanstalten, Überweisung an die Patientenanwaltschaft).
* § 85 Abs 4 zur Deckung: Das Modell fragt nur, ob ein Ersatz im Sinne von lit a oder lit b vorliegt.
* § 85 Abs 6 satz 2 (Überstellung): der Aufrufer gibt die Tage der übernehmenden Anstalt ein.
* § 85 Abs 8 (Anforderung der Daten von Krankenversicherungsträgern).
* § 88 (Tragung der Gebühren), § 89 (Vorschreibung, Fälligkeit am Tag der Vorschreibung, Verzugszinsen nach sechs Wochen,
  Teilzahlung) und § 90 (Zahlungsaufforderung nach vier Wochen Rückstand, Einwendungen binnen zwei Wochen nach Zustellung,
  Bescheid der Bezirkshauptmannschaft, Vollstreckung): Die Zweiwochenfrist folgt dem Verfahrensrahmen des Landes, den das
  Modell nicht gelesen hat; daher kein Fristende.
* § 82 (Begleitpersonen) und § 87 (ausländische Staatsangehörige): eigene Vorschriften. Nach § 87 Abs 2 können durch Verordnung
  bei bestimmten fremden Staatsangehörigen die tatsächlichen Behandlungskosten an die Stelle der Kostenbeiträge treten.
* Art. II des Gesetzes: eine bedingte spätere Fassung (ab Kundmachung des Außerkrafttretens der Vereinbarung nach Art. 15a
  B-VG), die auch § 85 ändert.
* Die Vorfassungen vor 1. Jänner 2020 und die Übergangsbestimmung des § 108 Abs 1 (Bewilligungen bleiben bestehen).
-/

-- Modultabelle: § 85 Spitalgesetz Vorarlberg (Kostenbeitrag je Pflegetag: 13,40 Euro 2026, 13,83 Euro 2027, Finanzierungsbeitrag 1,45 Euro, Beitrag 0,73 Euro, Härte) | `vlbg_haerte_offen_verschieden`, `vlbg_haerte_offen_null`

namespace AustrianLawLean.VlbgSpitalG.Kostenbeitrag

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Krankenanstalten.Kostenbeitrag

/-- Der Ausgangsbetrag des Abs 1 in Cent je Pflegetag (7,82 Euro, Textfassung). Jahresbetrag: Eingabe des Aufrufers.
@key 20000372/art1p85/abs1/satz1 -/
def satzVoll : Nat := 782

/-- Der verringerte Betrag des Abs 1 in Cent je Pflegetag bei sozialer Härte (5,42 Euro, Textfassung). Der Aufrufer gibt
ihn nur ein, wenn die Verordnung nach Abs 1 satz 2 gilt; sonst `none`. @key 20000372/art1p85/abs1/satz2 -/
def satzVerringert : Nat := 542

/-- Der Finanzierungsbeitrag des Abs 2 in Cent je Pflegetag (1,45 Euro, Textfassung). @key 20000372/art1p85/abs2/satz1 -/
def satzAbs2 : Nat := 145

/-- Der Beitrag des Abs 3 in Cent je Pflegetag (73 Cent, Textfassung). @key 20000372/art1p85/abs3/satz1 -/
def satzAbs3 : Nat := 73

/-- Die Tatsachen für einen Aufenthalt in einem Kalenderjahr. Jedes Feld ist eine Eingabe ohne Voreinstellung.
@key 20000372/art1p85/abs6/satz1 (Höchstdauer 28 Kalendertage)
@key 20000372/art1p85/abs4 (Pflicht nach Abs 4, als Tatsache)
@key 20000372/art1p85/abs5 (Ausnahme nach Abs 5, Minderjährige lit a)
@nicht-modelliert 20000372/art1p85/abs1/satz3: Einhebung bei Fondskrankenanstalten, die Summe bleibt gleich.
@nicht-modelliert 20000372/art1p85/abs2/satz2: Einhebung für den Landesgesundheitsfonds, die Summe bleibt gleich.
@nicht-modelliert 20000372/art1p85/abs3/satz2: halbjährliche Überweisung an die Patientenanwaltschaft.
@nicht-modelliert 20000372/art1p85/abs6/satz2: Überstellung; der Aufrufer gibt die Tage der übernehmenden Anstalt ein.
@nicht-modelliert 20000372/art1p85/abs7: Anpassung nach dem Verbraucherpreisindex und Verordnungen.
@nicht-modelliert 20000372/art1p85/abs8: Anforderung der Daten bei den Krankenversicherungsträgern (Verwaltung). -/
structure Tatsachen where
  /-- Pflegetage dieser Anstalt in diesem Kalenderjahr. -/
  tage : Nat
  /-- Tage desselben Patienten im selben Kalenderjahr, für die schon ein Beitrag angefallen ist. -/
  vorher : Nat
  /-- Der Patient ist sozialversichert (Abs 4). -/
  sozialversichert : Bool
  /-- Der Patient liegt in der allgemeinen Pflegeklasse (sonst in der Sonderklasse). -/
  allgemeineKlasse : Bool
  /-- Die Behandlung wird durch Gebührenersätze abgegolten: LKF-Gebührenersatz durch den Landesgesundheitsfonds oder
  Gebührenersatz durch einen Sozialversicherungsträger oder eine Gebietskörperschaft mit Krankenfürsorge (Abs 4 lit a und b).
  Der Text verlangt keine volle Deckung. -/
  gebuehrenersatz : Bool
  /-- Ausnahme nach Abs 5 lit b bis f liegt vor (§ 447f ASVG, Mutterschaft, Rezeptgebührbefreiung, Organspende, Entlassung). -/
  ausgenommen : Bool
  /-- Der Patient ist unter 18 Jahren (Abs 5 lit a). -/
  minderjaehrig : Bool

/-- Abs 4: sozialversichert, allgemeine Pflegeklasse und durch Gebührenersatz abgegolten. -/
def pflichtAbs4 (t : Tatsachen) : Bool :=
  t.sozialversichert && t.allgemeineKlasse && t.gebuehrenersatz

/-- Abs 3: Patienten gemäß Abs 4 und Patienten der Sonderklasse. -/
def pflichtAbs3 (t : Tatsachen) : Bool :=
  pflichtAbs4 t || !t.allgemeineKlasse

/-- Die Ausnahme nach Abs 5 als Wertung: eine Tatsache, also `ja` oder `nein`. -/
def befreit (t : Tatsachen) : Wertung :=
  if t.ausgenommen then .ja else .nein

/-- Die Eingabe der Rechnung für einen Beitrag mit gegebener Pflicht. -/
def jahresteil (t : Tatsachen) (pflicht : Bool) : Jahresteil :=
  { tage := t.tage, vorher := t.vorher, pflichtig := pflicht, minderjaehrig := t.minderjaehrig, befreit := befreit t }

/-- § 85 Abs 1: der Kostenbeitrag. Ist die soziale Härte `ja`, gilt der verringerte Satz; ist sie `nein`, der volle Satz; ist
sie `offen`, gibt es einen Betrag nur, wenn beide Sätze denselben Betrag ergeben oder der volle Satz null ergibt, sonst `offen`.
`none` bedeutet: der Satz ist für das Jahr nicht erfasst. `haerte` meint die soziale Härte nach der Verordnung: Gibt es keine
Verordnung nach Abs 1 satz 2, ist `.nein` einzugeben, denn dann gilt der volle Betrag. -/
def kostenbeitrag (voll verringert : Option Nat) (haerte : Wertung) (t : Tatsachen) : Beitrag :=
  match haerte with
  | .ja => betrag verringert 28 (jahresteil t (pflichtAbs4 t))
  | .nein => betrag voll 28 (jahresteil t (pflichtAbs4 t))
  | .offen =>
    match betrag voll 28 (jahresteil t (pflichtAbs4 t)) with
    | .cent 0 => .cent 0
    | a =>
      let b := betrag verringert 28 (jahresteil t (pflichtAbs4 t))
      if a = b then a else .offen

/-- § 85 Abs 2: der Finanzierungsbeitrag, an denselben Tagen wie der Kostenbeitrag. -/
def finanzierungsbeitrag (satz : Option Nat) (t : Tatsachen) : Beitrag :=
  betrag satz 28 (jahresteil t (pflichtAbs4 t))

/-- § 85 Abs 3: der Beitrag von 73 Cent, auch für Sonderklasse-Patienten. -/
def beitragAbs3 (satz : Option Nat) (t : Tatsachen) : Beitrag :=
  betrag satz 28 (jahresteil t (pflichtAbs3 t))

/-- Der verordnete Kostenbeitrag je Pflegetag in Cent nach Kalenderjahr (§ 9 Abs 1 der Jahresverordnungen *LGBl. Nr. 95/2025*
und *LGBl. Nr. 65/2026*). `none`: das Jahr ist nicht erfasst. -/
def satzVollVerordnet (jahr : Nat) : Option Nat :=
  if jahr = 2026 then some 1340 else if jahr = 2027 then some 1383 else none

/-- Der verordnete verringerte Kostenbeitrag je Pflegetag in Cent (§ 9 Abs 2 derselben Verordnungen). -/
def satzVerringertVerordnet (jahr : Nat) : Option Nat :=
  if jahr = 2026 then some 928 else if jahr = 2027 then some 958 else none

/-- § 9 Abs 2 der Jahresverordnung: der verringerte Beitrag kommt nur auf Antrag und bei einem monatlichen Haushaltsnettoeinkommen
unter dem 1,5-fachen Richtsatz in Betracht, und er „kann“ gewährt werden. `bewilligt`: die Entscheidung, `none` solange keine da
ist. `einkommenUnterGrenze`: `none`, wenn unbekannt. -/
def haerteVerordnung (antrag : Bool) (einkommenUnterGrenze bewilligt : Option Bool) : Wertung :=
  if !antrag || einkommenUnterGrenze == some false || bewilligt == some false then .nein
  else if einkommenUnterGrenze == some true && bewilligt == some true then .ja
  else .offen

/-- § 85 Abs 1 mit den verordneten Beträgen des Jahres des Pflegetags. -/
def kostenbeitragVerordnet (stichtag : AustrianLawLean.Grundlagen.Datum) (haerte : Wertung) (t : Tatsachen) : Beitrag :=
  kostenbeitrag (satzVollVerordnet stichtag.jahr) (satzVerringertVerordnet stichtag.jahr) haerte t

/-- Die Fassung gilt seit 1. Jänner 2020; für einen Stichtag davor sagt das Modell nichts (`keinBetragErfasst`). -/
def inFassung (stichtag : AustrianLawLean.Grundlagen.Datum) : Bool := 2020 ≤ stichtag.jahr

/-- § 85 Abs 1 an einem Stichtag (Pflegetag): vor der Fassung 2020 gibt es keinen Betrag, den das Modell kennt. -/
def kostenbeitragAm (stichtag : AustrianLawLean.Grundlagen.Datum) (voll verringert : Option Nat) (haerte : Wertung)
    (t : Tatsachen) : Beitrag :=
  if inFassung stichtag then kostenbeitrag voll verringert haerte t else .keinBetragErfasst

/-- Wer nach Abs 5 ausgenommen ist, zahlt keinen der drei Beiträge, egal welche Härte-Wertung gilt. -/
theorem vlbg_ausgenommen_ohne_beitrag (v w : Nat) (haerte : Wertung) (t : Tatsachen) (h : t.ausgenommen = true) :
    kostenbeitrag (some v) (some w) haerte t = .cent 0 ∧ finanzierungsbeitrag (some v) t = .cent 0 ∧
      beitragAbs3 (some v) t = .cent 0 := by
  have hb : befreit t = .ja := by simp [befreit, h]
  unfold kostenbeitrag finanzierungsbeitrag beitragAbs3 betrag
  cases haerte <;> cases pflichtAbs4 t <;> cases pflichtAbs3 t <;> simp [jahresteil, hb, zaehltage]

/-- Minderjährige zahlen keinen der drei Beiträge (Abs 5 lit a). -/
theorem vlbg_minderjaehrig_ohne_beitrag (v w : Nat) (haerte : Wertung) (t : Tatsachen) (h : t.minderjaehrig = true) :
    kostenbeitrag (some v) (some w) haerte t = .cent 0 ∧ finanzierungsbeitrag (some v) t = .cent 0 ∧
      beitragAbs3 (some v) t = .cent 0 := by
  unfold kostenbeitrag finanzierungsbeitrag beitragAbs3 betrag
  cases haerte <;> cases pflichtAbs4 t <;> cases pflichtAbs3 t <;> simp [jahresteil, h]

/-- Die Sonderklasse zahlt nur den Beitrag nach Abs 3: ohne allgemeine Pflegeklasse gibt es keinen Kostenbeitrag und keinen
Finanzierungsbeitrag (ausgewiesen: Folge der Definition von `pflichtAbs4`). -/
theorem vlbg_sonderklasse_nur_drei (v w : Nat) (haerte : Wertung) (t : Tatsachen) (h : t.allgemeineKlasse = false)
    (hx : t.ausgenommen = false) (hm : t.minderjaehrig = false) (hv : t.vorher = 0) :
    kostenbeitrag (some v) (some w) haerte t = .cent 0 ∧ finanzierungsbeitrag (some v) t = .cent 0 ∧
      beitragAbs3 (some satzAbs3) t = .cent (73 * min t.tage 28) := by
  have hp : pflichtAbs4 t = false := by simp [pflichtAbs4, h]
  have hq : pflichtAbs3 t = true := by simp [pflichtAbs3, h]
  have hb : befreit t = .nein := by simp [befreit, hx]
  refine ⟨?_, ?_, ?_⟩
  · unfold kostenbeitrag betrag
    cases haerte <;> simp [jahresteil, hp]
  · unfold finanzierungsbeitrag betrag
    simp [jahresteil, hp]
  · unfold beitragAbs3
    have := betrag_ohne_ausnahme satzAbs3 28 (jahresteil t (pflichtAbs3 t)) (by simp [jahresteil, hq])
      (by simp [jahresteil, hm]) (by simp [jahresteil, hb])
    rw [this]
    simp [jahresteil, zaehltage, satzAbs3, hv]

/-- Sind beide Sätze gleich, gibt offene Härte dasselbe Ergebnis wie `nein` (ausgewiesen: Folge der Definition). -/
theorem vlbg_haerte_offen_gleicher_betrag (v : Nat) (t : Tatsachen) :
    kostenbeitrag (some v) (some v) .offen t = kostenbeitrag (some v) (some v) .nein t := by
  unfold kostenbeitrag
  generalize betrag (some v) 28 (jahresteil t (pflichtAbs4 t)) = x
  cases x with
  | cent c => cases c <;> simp
  | offen => simp
  | keinBetragErfasst => simp

/-- Ergibt der volle Satz null (etwa ohne Pflicht oder bei Ausnahme), bleibt es bei null, auch wenn die Härte offen ist. -/
theorem vlbg_haerte_offen_null (v w : Nat) (t : Tatsachen) (h : betrag (some v) 28 (jahresteil t (pflichtAbs4 t)) = .cent 0) :
    kostenbeitrag (some v) (some w) .offen t = .cent 0 := by
  simp [kostenbeitrag, h]

/-- Geben beide Sätze verschiedene Beträge und der volle Satz nicht null, bleibt der Kostenbeitrag bei offener Härte offen. -/
theorem vlbg_haerte_offen_verschieden (v w : Nat) (t : Tatsachen)
    (h0 : betrag (some v) 28 (jahresteil t (pflichtAbs4 t)) ≠ .cent 0)
    (h : betrag (some v) 28 (jahresteil t (pflichtAbs4 t)) ≠ betrag (some w) 28 (jahresteil t (pflichtAbs4 t))) :
    kostenbeitrag (some v) (some w) .offen t = .offen := by
  unfold kostenbeitrag
  dsimp only
  split
  · rename_i hx
    exact absurd hx h0
  · exact ite_eq_right h

/-! Anwendungen mit den Zahlen des Textes. -/

/-- Muster: sozialversichert, allgemeine Klasse, durch Gebührenersatz abgegolten, nicht ausgenommen, volljährig. -/
def musterSv (tage vorher : Nat) : Tatsachen :=
  { tage := tage, vorher := vorher, sozialversichert := true, allgemeineKlasse := true,
    gebuehrenersatz := true, ausgenommen := false, minderjaehrig := false }

/-- Ein Stichtag vor 2020 ergibt keinen Betrag, ab 2020 gilt die Rechnung. -/
example : kostenbeitragAm { jahr := 2019, monat := 12, tag := 31 } (some satzVoll) (some satzVerringert) .nein (musterSv 5 0) = .keinBetragErfasst := by decide
example : kostenbeitragAm { jahr := 2020, monat := 1, tag := 1 } (some satzVoll) (some satzVerringert) .nein (musterSv 5 0) = .cent 3910 := by decide

/-- Zehn Tage ohne Härte: 10 × 7,82 Euro = 78,20 Euro. -/
example : kostenbeitrag (some satzVoll) (some satzVerringert) .nein (musterSv 10 0) = .cent 7820 := by decide

/-- Soziale Härte nach Verordnung: 10 × 5,42 Euro = 54,20 Euro. -/
example : kostenbeitrag (some satzVoll) (some satzVerringert) .ja (musterSv 10 0) = .cent 5420 := by decide

/-- Härte offen bei verschiedenen Sätzen: das Ergebnis ist offen. -/
example : kostenbeitrag (some satzVoll) (some satzVerringert) .offen (musterSv 10 0) = .offen := by decide

/-- Härte offen, aber ohne Pflicht: null. -/
example : kostenbeitrag (some satzVoll) (some satzVerringert) .offen { musterSv 10 0 with ausgenommen := true } = .cent 0 := by decide

/-- Der Finanzierungsbeitrag und der Beitrag nach Abs 3 an zehn Tagen: 14,50 Euro und 7,30 Euro. -/
example : finanzierungsbeitrag (some satzAbs2) (musterSv 10 0) = .cent 1450 := by decide
example : beitragAbs3 (some satzAbs3) (musterSv 10 0) = .cent 730 := by decide

/-- Nach 28 Tagen im Kalenderjahr zahlt man nichts mehr. -/
example : kostenbeitrag (some satzVoll) (some satzVerringert) .nein (musterSv 5 28) = .cent 0 := by decide

/-- Gemeinsame Zählung (Lesart): nach 28 Tagen Sonderklasse fällt kein Kostenbeitrag mehr an. -/
example : kostenbeitrag (some satzVoll) (some satzVerringert) .nein (musterSv 5 28) = .cent 0 := by decide

/-- Sonderklasse: keine Abs 1 und Abs 2, aber 73 Cent je Tag. -/
example : beitragAbs3 (some satzAbs3) { musterSv 4 0 with allgemeineKlasse := false, gebuehrenersatz := false } = .cent 292 := by decide

/-- Ohne einen Satz für das Jahr (`none`) entsteht kein Betrag. -/
example : kostenbeitrag none none .nein (musterSv 10 0) = .keinBetragErfasst := by decide

/-- Verordnete Beträge: 2026 13,40 und 9,28 Euro, 2027 13,83 und 9,58 Euro; 2025 und 2028 ist nichts erfasst. -/
theorem vlbg_jahresbetraege :
    satzVollVerordnet 2025 = none ∧ satzVollVerordnet 2026 = some 1340 ∧ satzVollVerordnet 2027 = some 1383 ∧
      satzVollVerordnet 2028 = none ∧ satzVerringertVerordnet 2025 = none ∧ satzVerringertVerordnet 2026 = some 928 ∧
      satzVerringertVerordnet 2027 = some 958 ∧ satzVerringertVerordnet 2028 = none := by decide

/-- Der verringerte Beitrag hängt am Antrag, am Einkommen und an der Entscheidung (§ 9 Abs 2: „kann“). -/
theorem vlbg_haerte_verordnung :
    haerteVerordnung false (some true) (some true) = .nein ∧ haerteVerordnung true (some false) (some true) = .nein ∧
      haerteVerordnung true (some true) (some false) = .nein ∧ haerteVerordnung true (some true) (some true) = .ja ∧
      haerteVerordnung true (some true) none = .offen ∧ haerteVerordnung true none (some true) = .offen ∧
      haerteVerordnung true none none = .offen ∧ haerteVerordnung true none (some false) = .nein := by decide

/-- 2027: fünf Tage kosten 69,15 Euro, verringert 47,90 Euro; 2026 sind es 67 Euro. -/
theorem vlbg_fuenf_tage_2027 :
    kostenbeitragVerordnet { jahr := 2027, monat := 1, tag := 1 } .nein (musterSv 5 0) = .cent 6915 ∧
      kostenbeitragVerordnet { jahr := 2027, monat := 1, tag := 1 } .ja (musterSv 5 0) = .cent 4790 ∧
      kostenbeitragVerordnet { jahr := 2026, monat := 12, tag := 31 } .nein (musterSv 5 0) = .cent 6700 ∧
      kostenbeitragVerordnet { jahr := 2028, monat := 1, tag := 1 } .nein (musterSv 5 0) = .keinBetragErfasst := by decide

/-- Höchstens 28 Tage je Kalenderjahr, auch beim verringerten Beitrag und beim Finanzierungsbeitrag. -/
theorem vlbg_hoechstens_28_tage :
    kostenbeitrag (some 1383) (some 958) .ja (musterSv 30 0) = .cent (958 * 28) ∧
    finanzierungsbeitrag (some satzAbs2) (musterSv 30 0) = .cent (145 * 28) := by decide

end AustrianLawLean.VlbgSpitalG.Kostenbeitrag
