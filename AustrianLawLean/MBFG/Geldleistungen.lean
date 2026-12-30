import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Militärberufsförderungsgesetz 2004: Geldleistungen (§ 6 MBFG 2004)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 20003064 (in Kraft 1. Jänner 2004, § 14 Abs 1 MBFG). Fassung des § 6 seit 1. Jänner 2004
(`NOR40047244`); im RIS keine ältere Fassung dieses Paragraphen gelistet.

## Geltungsbeginn

§ 6 gilt in der Fassung vom 1. Jänner 2004. Die Berufsförderung nach § 3 MBFG ist Voraussetzung (Eingabe). § 15 MBFG (Übergang:
Berufsförderungen vor dem 1. Jänner 2004 nach dem MilBFG in der bisherigen Fassung) betrifft Altfälle und ist als Eingabe nicht
geprüft; ein Altfall mit Berufsförderung vor 2004 ist nicht Gegenstand dieses Moduls.

## Zitate

* **§ 6 Abs 1 MBFG 2004:** „Der ehemaligen Militärperson auf Zeit gebührt zur Deckung ihres Lebensunterhaltes für die Dauer der
  Inanspruchnahme der Berufsförderung gemäß § 3 eine monatlich im Nachhinein auszuzahlende Beihilfe in der Höhe von 75% seines letzten
  Monatsbezuges als Militärperson auf Zeit.“
* **§ 6 Abs 2 MBFG 2004:** „Wenn die Ausbildungsstätte mehr als 50 km vom Hauptwohnsitz entfernt ist und die ehemalige Militärperson auf
  Zeit 1. diese Strecke während der Berufsförderung regelmäßig zurücklegt oder 2. für die Dauer der Berufsförderung am Ort der
  Ausbildungsstätte wohnt, gebührt neben der Beihilfe gemäß Abs. 1 zusätzlich ein monatlich im nachhinein auszuzahlender Zuschuss in
  Höhe von 20% des letzten Monatsbezuges als Militärperson auf Zeit.“
* **§ 6 Abs 5 MBFG 2004:** „Wird eine Berufsförderung gemäß § 3 im Rahmen eines entgeltlichen Dienstverhältnisses durchgeführt, erlischt
  der Anspruch gemäß Abs. 1 und 2. Unter entgeltlichen Dienstverhältnissen sind jene zu verstehen, die Einkünfte über der
  Geringfügigkeitsgrenze des § 5 Abs. 2 ASVG, BGBl. Nr. 189/1955, erzielen.“

## Rechtsprechung

Keine Entscheidung zu § 6 MBFG 2004 ist abgefragt; die Rechnung folgt dem Wortlaut.

## Befunde

* Die Beihilfe (75 vH) und der Zuschuss (20 vH) sind Prozentsätze des letzten Monatsbezuges. Das Gesetz rundet nicht. Wenn der
  Prozentsatz nicht in ganzen Cent aufgeht, ist der Betrag `none` (nicht gerundet): `beihilfe 1001 = none`.
* Der Zuschuss nach Abs 2 setzt drei Voraussetzungen voraus: Entfernung über 50 km **und** (regelmäßige Strecke **oder** Wohnen am
  Ort). Er gebührt „neben der Beihilfe“, also nur bei einem Anspruch nach Abs 1. Die Verknüpfung ist `und` mit einem `oder` innerhalb
  (Kleene-Logik, `offen` bleibt `offen`).
* Der Anspruch nach Abs 1 und 2 erlischt bei einem entgeltlichen Dienstverhältnis (Abs 5). Das Modell rechnet den Anspruch als
  ‚Berufsförderung läuft‘ und ‚kein entgeltliches Dienstverhältnis‘.

## Nicht modelliert

* @nicht-modelliert 20003064/p6/abs3: verhältnismäßiger Teil je Kalendertag, Nenner nicht genannt (Lesart offen)
* @nicht-modelliert 20003064/p6/abs4: Erhöhung mit den Beamtenbezügen (Beträge nicht als Tabelle modelliert)
* @nicht-modelliert 20003064/p6/abs5/satz2: Begriff des entgeltlichen Dienstverhältnisses (Eingabe `entgeltlich`)
* **§ 6 Abs 3 MBFG:** Teilmonate und Änderungen im Monat: der verhältnismäßige Teil je Kalendertag. Das Gesetz nennt den Nenner
  nicht (Monatslänge oder 30 Tage); Lesart offen, daher nicht gerechnet.
* **§ 6 Abs 4 MBFG:** Erhöhung im Ausmaß der Erhöhung der Monatsbezüge vergleichbarer Beamter. Der Zeitpunkt jeder Erhöhung
  ist eine Eingabe; die Beträge sind nicht als Tabelle modelliert.
* **Begriff der Einkünfte nach § 5 Abs 2 ASVG** (Geringfügigkeitsgrenze): Eingabe als `Wertung`, nicht als Betrag.
* **Entfernung über 50 km** (§ 6 Abs 2): Eingabe, nicht aus Wegstrecken berechnet.
* **§ 3 Abs 3 MBFG** (Verlust des Anspruchs auf Berufsförderung bei bestimmter vorzeitiger Beendigung des Dienstverhältnisses, auch durch
  Entlassung nach § 53 HDG), **§ 3 Abs 5** (der Bewilligungsbescheid tritt ohne Fortschrittsnachweis außer Kraft), **§ 5 Abs 3**
  (Ende des Kostenersatzes) und **§ 8 Abs 2** (Einstellung der Geldleistung bei Verhinderung): nicht modelliert. Ein Anspruch kann
  danach ruhen oder wegfallen, auch wenn die Eingaben ihn bejahen.
* **§ 7 MBFG** (Übergenüsse), **§ 9 bis § 11 MBFG** (Sozialversicherung, Überbrückungshilfe, Bundesrechenzentrum): nicht modelliert.

## Fassung und Rechnung

Cent. Bezug und Beihilfe in ganzen Cent als `Nat`. Die Verhältnisse werden über `Option Nat` ausgewiesen, damit eine nicht
ganze Zahl von Cent nicht stillschweigend gerundet wird.
-/

-- Modultabelle: § 6 Abs 1, 2 und 5 MBFG 2004 (Beihilfe, Zuschuss, Erlöschen) | `beihilfe_drei_viertel`

namespace AustrianLawLean.MBFG.Geldleistungen

open AustrianLawLean.Grundlagen

/-- Beihilfe nach § 6 Abs 1 MBFG 2004: 75 vH des letzten Monatsbezuges, in ganzen Cent; `none`, wenn nicht ganz.
    @key 20003064/p6/abs1 -/
def beihilfe (bezug : Nat) : Option Nat :=
  if (75 * bezug) % 100 = 0 then some (75 * bezug / 100) else none

/-- Zuschuss nach § 6 Abs 2 MBFG 2004: 20 vH des letzten Monatsbezuges, in ganzen Cent; `none`, wenn nicht ganz.
    @key 20003064/p6/abs2/z1
    @key 20003064/p6/abs2/z2
    @key 20003064/p6/abs2/s1 -/
def zuschuss (bezug : Nat) : Option Nat :=
  if (20 * bezug) % 100 = 0 then some (20 * bezug / 100) else none


/-- Anspruch auf die Beihilfe nach § 6 Abs 1 MBFG 2004 (und Abs 5): Berufsförderung nach § 3 läuft, und sie wird nicht im Rahmen
    eines entgeltlichen Dienstverhältnisses durchgeführt.
    @key 20003064/p6/abs5/satz1 -/
def beihilfeAnspruch (berufsfoerderung entgeltlich : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und berufsfoerderung (Grundlagen.Wertung.Wertung.nicht entgeltlich)

/-- Anspruch auf den Zuschuss nach § 6 Abs 2 MBFG 2004: ein Anspruch nach Abs 1 (der Zuschuss gebührt „neben der Beihilfe“, Abs 5),
    und Entfernung über 50 km **und** (regelmäßige Strecke **oder** Wohnen am Ort).
    @key 20003064/p6/abs2/satz1 -/
def zuschussAnspruch (berufsfoerderung entgeltlich entfernung regelmaessig wohnt : Grundlagen.Wertung.Wertung) :
    Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und (beihilfeAnspruch berufsfoerderung entgeltlich)
    (Grundlagen.Wertung.Wertung.und entfernung (Grundlagen.Wertung.Wertung.oder regelmaessig wohnt))

/-- Geltungsbeginn des § 6 MBFG 2004: 1. Jänner 2004 (§ 14 Abs 1). -/
def geltungsbeginn : Datum := ⟨2004, 1, 1⟩

/-- Beihilfe für einen Tag: nur ab dem Geltungsbeginn, davor `none` (nicht gerechnet, nicht „nein“). -/
def beihilfeAm (tag : Datum) (bezug : Nat) : Option Nat :=
  if Datum.le geltungsbeginn tag then beihilfe bezug else none

/-- Zuschuss für einen Tag: nur ab dem Geltungsbeginn, davor `none`. -/
def zuschussAm (tag : Datum) (bezug : Nat) : Option Nat :=
  if Datum.le geltungsbeginn tag then zuschuss bezug else none

/-! ## Beispiele -/

/-- Beispiel Geltungsbeginn: am 31. Dezember 2003 gibt es für § 6 keine Antwort (`none`), am 1. Jänner 2004 die Beihilfe. -/
example : beihilfeAm ⟨2003, 12, 31⟩ 1000 = none ∧ beihilfeAm ⟨2004, 1, 1⟩ 1000 = some 750 := by decide

/-- Beispiel: Bezug 2.000 Euro (200.000 Cent) ergibt 1.500 Euro Beihilfe. -/
example : beihilfe 200000 = some 150000 := by decide

/-- Beispiel: Bezug 1.001 Cent: 75 vH sind 750,75 Cent, nicht ganz; kein Rundungsgebot, also `none`. -/
example : beihilfe 1001 = none := by decide

/-- Beispiel: Zuschuss bei Bezug 1.000 Cent ist 200 Cent. -/
example : zuschuss 1000 = some 200 := by decide

/-- Beispiel Zuschussanspruch: Berufsförderung läuft, kein entgeltliches Dienstverhältnis, Entfernung über 50 km und regelmäßige Strecke
    ergibt `ja`; ein entgeltliches Dienstverhältnis lässt ihn erlöschen; ohne Strecke oder Wohnen am Ort `nein`. -/
example : zuschussAnspruch .ja .nein .ja .ja .nein = .ja ∧ zuschussAnspruch .ja .ja .ja .ja .nein = .nein ∧
    zuschussAnspruch .ja .nein .ja .nein .nein = .nein ∧ zuschussAnspruch .ja .nein .offen .ja .nein = .offen := by decide

/-- Beispiel Beihilfeanspruch: ein entgeltliches Dienstverhältnis lässt den Anspruch erlöschen. -/
example : beihilfeAnspruch .ja .nein = .ja ∧ beihilfeAnspruch .ja .ja = .nein := by decide

/-! ## Sätze -/

/-- **Satz (nicht-trivial):** Ist der Bezug durch vier teilbar, ist die Beihilfe genau drei Viertel davon, ganz in Cent. -/
theorem beihilfe_drei_viertel (b : Nat) (h : b % 4 = 0) : beihilfe b = some (3 * (b / 4)) := by
  unfold beihilfe
  have h1 : (75 * b) % 100 = 0 := by omega
  have h2 : 75 * b / 100 = 3 * (b / 4) := by omega
  simp [h1, h2]

/-- **Beispiel ohne Rundung:** Bezug 1.001 Cent ergibt `none`, Bezug 1.004 Cent (durch vier teilbar) ergibt 753 Cent. -/
example : beihilfe 1004 = some 753 := by decide

end AustrianLawLean.MBFG.Geldleistungen
