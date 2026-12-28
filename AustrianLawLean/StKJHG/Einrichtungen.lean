import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Kinder- und Jugendhilfegesetz (StKJHG): private Einrichtungen und Personal (§§ 7, 9, 32, 50 Abs 3 bis 5)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026. Gesetzesnummer 20001012. Dokumentnummern: § 7 `LST40022781` (ab
10. 7. 2018; davor `LST40014793`), § 9 `LST40014795`, § 32 `LST40014818`, § 50 `LST40014836` (ab 31. 12. 2013). Quelle:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wortlaut

§ 7 Abs 1: „Private Kinder- und Jugendhilfeeinrichtungen können vom Kinder- und Jugendhilfeträger mit der Erbringung bestimmter
Leistungen des 3. Teiles beauftragt werden, wenn dies im Sinne der Grundsätze und Ziele zweckmäßig ist und sie zur Erbringung
dieser Leistungen geeignet sind.“

§ 7 Abs 3 Satz 1 (Auszug): „Bei der Eignungsfeststellung ist insbesondere zu prüfen, ob die private Kinder- und
Jugendhilfeeinrichtung im Hinblick auf die Leistung über“ (Z 1) „ein fachlich fundiertes sozialpädagogisches und/oder
psychosoziales sowie ein organisatorisches Konzept“, (Z 2) „Fachkräfte und sonstige geeignete Personen (§ 9) in der jeweils
erforderlichen Anzahl“, (Z 3) „geeignete Räumlichkeiten“ und (Z 4) „ausreichende wirtschaftliche Voraussetzungen verfügt“.

§ 7 Abs 4 (Auszug): „Beauftragungen nach Abs. 1 haben mittels schriftlicher Leistungsverträge zu erfolgen. Darin sind jedenfalls
festzulegen:“ (Z 1) „Art, Umfang und Grundsätze sowie sonstige Bedingungen der Leistungserbringung“, (Z 2) „Höhe der
Auftragsentgelte und die Grundlagen für deren Bemessung“, (Z 3) „Art und Umfang von Auskunfts- und Kontrollmöglichkeiten des
Auftraggebers in Bezug auf die erbrachten Hilfen und die sparsame, wirtschaftliche und zweckmäßige Mittelverwendung“, (Z 4)
„Geltungsdauer des Vertrags“.

§ 7 Abs 5 Satz 2 und 3: „Die Behebung von Mängeln ist mit Bescheid aufzutragen. Liegen die Eignungsvoraussetzungen nicht mehr
vor, ist die Bewilligung zu widerrufen.“

§ 9 Abs 1: „Für die Erbringung der Leistungen der Kinder- und Jugendhilfe dürfen nur Fachkräfte eingesetzt werden, die für den
jeweiligen Tätigkeitsbereich ausgebildet und persönlich geeignet sind. Der Einsatz sonstiger geeigneter Personen ist unter
Anleitung einer Fachkraft zulässig, sofern Art und Umfang der Tätigkeit keine Fachausbildung erfordern.“

## Rechtsprechung

* LVwG Steiermark 40.14-2407/2025 (11. 7. 2025), ECLI:AT:LVWGST:2025:LVwG.40.14.2407.2025.5 (Rechtssatz): Nach den
  Erläuterungen ist unter anderem »die Bewilligung und Beaufsichtigung von privaten Kinder- und Jugendhilfeeinrichtungen« eine
  behördliche Aufgabe. Die Bewilligung ergeht mit Bescheid (§ 7 Abs 2).
* VwGH Ra 2020/11/0227 (4. 5. 2023), ECLI:AT:VWGH:2023:RA2020110227.L01 (Rechtssatz): Obwohl § 7 keinen Antrag nennt, ergeht
  die Bewilligung nur auf Antrag (Auslegung nach dem Grundsatzgesetz); festgestellt wird die Eignung nur für die Leistung, die
  tatsächlich erbracht werden soll (`bewilligungMoeglich`).
* VwGH 2001/11/0158 (14. 9. 2004), ECLI:AT:VWGH:2004:2001110158.X01 (Rechtssatz, zum früheren Jugendwohlfahrtsgesetz 1991):
  Liegen die Voraussetzungen der Bewilligung nicht mehr vor, ist sie zu widerrufen, ohne dass ein Mängelbehebungsbescheid
  vorgesehen wäre. Für § 7 Abs 5 nur eine Analogie; sie stützt `stkjhg_widerruf_geht_maengeln_vor`.
* VwGH 2001/11/0158 (14. 9. 2004), ECLI:AT:VWGH:2004:2001110158.X02 (Rechtssatz, zum früheren Jugendwohlfahrtsgesetz 1991):
  Ein zwingend vorgesehener Mängelbehebungsbescheid kann nicht durch Empfehlungen ersetzt werden. Für § 7 Abs 5 nur eine
  Analogie.
* VwGH Ra 2020/11/0227 (4. 5. 2023), ECLI:AT:VWGH:2023:RA2020110227.L02 und .L03 (Rechtssätze): Beschäftigte Fachkräfte
  (§ 9) sind keine nach § 7 zu bewilligenden Einzelpersonen; eine bescheidmäßige Feststellung der Eignung als Fachkraft war im
  entschiedenen Fall nicht zulässig. Keine Rechtsfolge zu § 9 Abs 1 darüber hinaus.
* Suchen (28. 12. 2026) nach den Normen `KJHG Stmk 2013` (Vwgh, Lvwg) und `JWG Stmk 1991` (Vwgh): keine Entscheidung zu § 32.

## Lesarten

* **Eignung.** Abs 3 nennt die vier Merkmale mit „insbesondere“: Fehlt eines, ist die Einrichtung nicht geeignet; liegen alle
  vor, bleibt das Ergebnis `offen`, weil weitere Umstände zu prüfen sind.
* **Widerruf und Mängel.** Liegen die Voraussetzungen nicht mehr vor, ist zu widerrufen, auch wenn zugleich ein Mangel besteht.
* **Beauftragung.** Zweckmäßigkeit und Eignung sind notwendig („wenn“); beide erfüllt heißt nur, dass beauftragt werden darf.

## Geltungsbeginn

§ 7 seit 31. 12. 2013. Die frühere Fassung (`LST40014793`, bis 9. 7. 2018) wurde gelesen; sie unterscheidet sich nur in
Abs 6 (Datenbank statt Dateisystem), der nicht modelliert ist. § 9, § 32 seit
31. 12. 2013. § 50 Abs 3 und 4: Bewilligungen für Heime und sonstige Einrichtungen (§ 29 Abs 1 StJWG 1991) und
Anerkennungen von Einrichtungen der freien Jugendwohlfahrt (§ 10a Abs 1) „bleiben aufrecht und gelten als Bewilligungen gemäß
§ 7 Abs. 2 und 3“; Abs 5: ältere Verträge gelten als Leistungsverträge (`altvertragGilt`).

## Nicht modelliert

* § 7 Abs 2 Satz 3 (neuerliche Prüfung bei geänderten Voraussetzungen), Abs 3 Satz 2 (Pflegepersonen) und § 32 Abs 1 und 2
  (Begriff und Arten sozialpädagogischer Einrichtungen).
* § 7 Abs 6 (Auskunfts-, Vorlage- und Übermittlungspflichten): Pflichten ohne eigene Zahl; die Strafe in `Strafen`.
* § 9 Abs 2 (Verordnung über Ausbildung und Zahl der Fachkräfte) und Abs 3 (Fortbildung, Supervision).
* § 50 Abs 3 Satz 3 (ergänzende Auflagen bei Abweichungen) ist nur als Befugnis erwähnt; § 8 (fachliche Ausrichtung).
-/

-- Modultabelle: §§ 7, 9, 32, 50 Abs 3 bis 5 StKJHG | `stkjhg_ein_fehlendes_merkmal_nicht_geeignet`, `stkjhg_widerruf_geht_maengeln_vor`, `stkjhg_ohne_antrag_keine_bewilligung`

namespace AustrianLawLean.StKJHG.Einrichtungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 7 Abs 3 Z 1 bis 4: die Merkmale der Eignung, je als Wertung für die konkrete Leistung. -/
structure Merkmale where
  /-- Z 1: fachlich fundiertes Konzept samt organisatorischem Konzept. -/
  konzept : Wertung
  /-- Z 2: Fachkräfte und geeignete Personen in der erforderlichen Anzahl. -/
  personal : Wertung
  /-- Z 3: geeignete Räumlichkeiten. -/
  raeume : Wertung
  /-- Z 4: ausreichende wirtschaftliche Voraussetzungen. -/
  wirtschaft : Wertung

/-- § 7 Abs 3 Satz 1: Ist die Einrichtung geeignet? Fehlt eines der vier Merkmale, nein; sonst `offen` („insbesondere“). -/
def geeignet (stichtag : Datum) (m : Merkmale) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen
  else Wertung.und (Wertung.und (Wertung.und m.konzept m.personal) (Wertung.und m.raeume m.wirtschaft)) .offen

/-- § 7 Abs 2 mit VwGH Ra 2020/11/0227: Kann die Bewilligung (Eignungsfeststellung) ergehen? Nur auf Antrag, und nur, wenn die
Einrichtung geeignet ist. -/
def bewilligungMoeglich (stichtag : Datum) (antrag : Bool) (m : Merkmale) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen else Wertung.und (.ofBool antrag) (geeignet stichtag m)

/-- § 7 Abs 1: Darf der Träger die Einrichtung beauftragen? Zweckmäßigkeit und Eignung sind notwendig. -/
def beauftragungZulaessig (stichtag : Datum) (zweckmaessig eignung : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen else Wertung.und zweckmaessig eignung

/-- § 7 Abs 4 Z 1 bis 4: Was im Leistungsvertrag festzulegen ist. -/
inductive Vertragsinhalt where
  | leistung
  | entgelt
  | kontrolle
  | geltungsdauer
  deriving DecidableEq, Repr

def pflichtinhalte : List Vertragsinhalt := [.leistung, .entgelt, .kontrolle, .geltungsdauer]

/-- § 7 Abs 4: Welche Pflichtinhalte fehlen? -/
def fehlendeInhalte (inhalte : List Vertragsinhalt) : List Vertragsinhalt :=
  pflichtinhalte.filter (fun i => !inhalte.contains i)

/-- § 7 Abs 4: Entspricht der Vertrag der Form und enthält er alle Pflichtinhalte? Weitere Inhalte sind möglich
(„jedenfalls“). -/
def vertragVollstaendig (schriftlich : Bool) (inhalte : List Vertragsinhalt) : Bool :=
  schriftlich && (fehlendeInhalte inhalte).isEmpty

/-- Folge der Aufsicht (§ 7 Abs 5). -/
inductive Aufsichtsfolge where
  /-- „Liegen die Eignungsvoraussetzungen nicht mehr vor“: Widerruf. -/
  | widerruf
  /-- Behebung von Mängeln mit Bescheid auftragen. -/
  | maengelauftrag
  /-- Kein Mangel, Voraussetzungen liegen vor. -/
  | keine
  /-- Ob die Voraussetzungen noch vorliegen, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 7 Abs 5 Satz 2 und 3. -/
def aufsichtsfolge (stichtag : Datum) (voraussetzungenNochErfuellt : Wertung) (mangel : Bool) : Option Aufsichtsfolge :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then none
  else some (match voraussetzungenNochErfuellt with
    | .nein => .widerruf
    | .ja => if mangel then .maengelauftrag else .keine
    | .offen => .offen)

/-- § 7 Abs 7 und 8: Kann von Eignungsfeststellung und Leistungsvertrag abgesehen werden? Für Einzelpersonen, deren Eignung
berufsrechtlich vorliegt (Abs 7), und für Einrichtungen, die Kinder und Jugendliche betreuen und eine
adäquate Bewilligung nach einem anderen Gesetz haben (Abs 8). Ob eine Einzelperson eine Einrichtung im Sinn des Abs 8 ist, ist
`offen` (nach VwGH Ra 2020/11/0227 nur ‚in Ausnahmefällen‘).
`ja` heißt: Der Träger kann absehen, muss es aber nicht. -/
def absehenMoeglich (stichtag : Datum) (einzelperson : Bool) (berufsrechtlichGeeignet : Wertung)
    (betreutKinder : Bool) (adaequateAndereBewilligung : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen
  else Wertung.oder (Wertung.und (.ofBool einzelperson) berufsrechtlichGeeignet)
    (Wertung.und (.ofBool betreutKinder)
      (Wertung.und (if einzelperson then .offen else .ja) adaequateAndereBewilligung))

/-- § 32 Abs 3: Darf der Träger eine eigene sozialpädagogische Einrichtung betreiben? Die Voraussetzungen für eine
Eignungsfeststellung „müssen“ vorliegen. Ausgewiesen: gibt bis auf den Stichtag die Eingabe weiter. -/
def eigeneEinrichtungZulaessig (stichtag : Datum) (eignung : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen else eignung

/-- Wer eingesetzt wird (§ 9 Abs 1). -/
structure Einsatz where
  fachkraft : Bool
  /-- Für den Tätigkeitsbereich ausgebildet. -/
  ausgebildet : Wertung
  persoenlichGeeignet : Wertung
  /-- Sonstige geeignete Person: geeignet. -/
  sonstigeGeeignet : Wertung
  unterAnleitungFachkraft : Bool
  /-- Die Tätigkeit erfordert keine Fachausbildung. -/
  ohneFachausbildung : Wertung

/-- § 9 Abs 1: Darf die Person die Leistung erbringen? Es genügt einer der zwei Wege: als ausgebildete und persönlich
geeignete Fachkraft, oder als sonstige geeignete Person unter Anleitung bei einer Tätigkeit ohne Fachausbildung (auch eine
Fachkraft eines anderen Gebiets). -/
def einsatzZulaessig (stichtag : Datum) (e : Einsatz) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen
  else Wertung.oder (Wertung.und (Wertung.und (.ofBool e.fachkraft) e.ausgebildet) e.persoenlichGeeignet)
    (Wertung.und (Wertung.und e.sonstigeGeeignet (.ofBool e.unterAnleitungFachkraft)) e.ohneFachausbildung)

/-- Art des Altbestands nach dem Jugendwohlfahrtsgesetz 1991. -/
inductive Altbestand where
  /-- Bewilligung für Heime und sonstige Einrichtungen, § 29 Abs 1 StJWG 1991. -/
  | heimbewilligung
  /-- Anerkennung einer Einrichtung der freien Jugendwohlfahrt, § 10a Abs 1 StJWG 1991. -/
  | anerkennung
  /-- Vertrag (§ 8, § 10a Abs 1 oder § 29 StJWG 1991), bestehend beim Inkrafttreten. -/
  | vertrag
  deriving DecidableEq, Repr

/-- § 50 Abs 3 und 4: Gilt die alte Bewilligung oder Anerkennung als Bewilligung nach § 7 Abs 2 und 3? Verträge nicht
(sie gelten als Leistungsverträge, `altvertragGilt`). -/
def altbewilligungGilt : Altbestand → Bool
  | .heimbewilligung | .anerkennung => true
  | .vertrag => false

/-- § 50 Abs 5: Gilt der alte Vertrag als Leistungsvertrag nach § 7 Abs 4 (und 7)? Nur wenn er beim Inkrafttreten bestanden
hat. -/
def altvertragGilt (art : Altbestand) (bestandBeimInkrafttreten : Bool) : Bool :=
  art == .vertrag && bestandBeimInkrafttreten

/-! ## Sätze und Beispiele -/

/-- Fehlt eines der vier Merkmale, ist die Einrichtung nicht geeignet, was immer für die anderen gilt. -/
theorem stkjhg_ein_fehlendes_merkmal_nicht_geeignet (stichtag : Datum) (h : Datum.lt stichtag ⟨2013, 12, 31⟩ = false)
    (m : Merkmale) (f : m.konzept = .nein ∨ m.personal = .nein ∨ m.raeume = .nein ∨ m.wirtschaft = .nein) :
    geeignet stichtag m = .nein := by
  obtain ⟨k, p, r, w⟩ := m
  cases k <;> cases p <;> cases r <;> cases w <;> simp_all [geeignet, Wertung.und]

/-- Auch wenn alle vier Merkmale vorliegen, folgt die Eignung nicht allein daraus. -/
theorem stkjhg_merkmale_allein_nie_ja (stichtag : Datum) (m : Merkmale) : geeignet stichtag m ≠ .ja := by
  obtain ⟨k, p, r, w⟩ := m
  unfold geeignet
  split
  · decide
  · cases k <;> cases p <;> cases r <;> cases w <;> decide

/-- Ohne Antrag keine Bewilligung, auch wenn alle Merkmale vorliegen (VwGH Ra 2020/11/0227). -/
theorem stkjhg_ohne_antrag_keine_bewilligung (stichtag : Datum) (h : Datum.lt stichtag ⟨2013, 12, 31⟩ = false) (m : Merkmale) :
    bewilligungMoeglich stichtag false m = .nein := by
  simp only [bewilligungMoeglich, h, Bool.false_eq_true, ite_false, Wertung.ofBool]
  cases geeignet stichtag m <;> rfl

example : bewilligungMoeglich ⟨2026, 1, 1⟩ false ⟨.ja, .ja, .ja, .ja⟩ = .nein :=
  stkjhg_ohne_antrag_keine_bewilligung _ (by decide) _
example : bewilligungMoeglich ⟨2026, 1, 1⟩ true ⟨.ja, .ja, .ja, .ja⟩ = .offen := by decide

/-- Der Widerruf geht dem Mängelauftrag vor. -/
theorem stkjhg_widerruf_geht_maengeln_vor (stichtag : Datum) (h : Datum.lt stichtag ⟨2013, 12, 31⟩ = false) (mangel : Bool) :
    aufsichtsfolge stichtag .nein mangel = some .widerruf := by
  simp [aufsichtsfolge, h]

/-- Muster: eine Einrichtung ohne geeignete Räume. -/
def musterOhneRaeume : Merkmale := ⟨.ja, .ja, .nein, .ja⟩

example : geeignet ⟨2026, 1, 1⟩ musterOhneRaeume = .nein :=
  stkjhg_ein_fehlendes_merkmal_nicht_geeignet ⟨2026, 1, 1⟩ (by decide) musterOhneRaeume (Or.inr (Or.inr (Or.inl rfl)))
example : geeignet ⟨2026, 1, 1⟩ ⟨.ja, .ja, .ja, .ja⟩ = .offen := by decide
example : geeignet ⟨2013, 12, 30⟩ musterOhneRaeume = .offen := by decide
example : beauftragungZulaessig ⟨2026, 1, 1⟩ .ja .nein = .nein := by decide
example : beauftragungZulaessig ⟨2026, 1, 1⟩ .ja .ja = .ja := by decide
example : vertragVollstaendig true pflichtinhalte = true := by decide
example : vertragVollstaendig false pflichtinhalte = false := by decide
example : fehlendeInhalte [.leistung, .entgelt, .kontrolle] = [.geltungsdauer] := by decide
example : aufsichtsfolge ⟨2026, 1, 1⟩ .nein true = some .widerruf := stkjhg_widerruf_geht_maengeln_vor _ (by decide) _
example : aufsichtsfolge ⟨2026, 1, 1⟩ .ja true = some .maengelauftrag := by decide
example : aufsichtsfolge ⟨2026, 1, 1⟩ .ja false = some .keine := by decide
example : aufsichtsfolge ⟨2026, 1, 1⟩ .offen true = some .offen := by decide
example : absehenMoeglich ⟨2026, 1, 1⟩ true .ja false .nein = .ja := by decide
example : absehenMoeglich ⟨2026, 1, 1⟩ false .ja true .nein = .nein := by decide
example : absehenMoeglich ⟨2026, 1, 1⟩ false .nein true .ja = .ja := by decide
example : absehenMoeglich ⟨2026, 1, 1⟩ false .nein false .ja = .nein := by decide
example : absehenMoeglich ⟨2026, 1, 1⟩ true .nein true .ja = .offen := by decide
example : absehenMoeglich ⟨2026, 1, 1⟩ true .nein false .ja = .nein := by decide
example : eigeneEinrichtungZulaessig ⟨2026, 1, 1⟩ .nein = .nein := by decide
/-- Muster: eine sonstige geeignete Person ohne Anleitung. -/
def musterOhneAnleitung : Einsatz := ⟨false, .nein, .nein, .ja, false, .ja⟩
example : einsatzZulaessig ⟨2026, 1, 1⟩ musterOhneAnleitung = .nein := by decide
example : einsatzZulaessig ⟨2026, 1, 1⟩ { musterOhneAnleitung with unterAnleitungFachkraft := true } = .ja := by decide
example : einsatzZulaessig ⟨2026, 1, 1⟩ { musterOhneAnleitung with fachkraft := true } = .nein := by decide
/-- Eine Fachkraft eines anderen Gebiets darf unter Anleitung mittun. -/
example : einsatzZulaessig ⟨2026, 1, 1⟩ { musterOhneAnleitung with fachkraft := true, unterAnleitungFachkraft := true } = .ja := by
  decide
example : altbewilligungGilt .heimbewilligung = true := by decide
example : altbewilligungGilt .vertrag = false := by decide
example : altvertragGilt .vertrag true = true := by decide
example : altvertragGilt .vertrag false = false := by decide

end AustrianLawLean.StKJHG.Einrichtungen
