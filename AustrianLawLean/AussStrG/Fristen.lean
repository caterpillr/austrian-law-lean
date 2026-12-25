import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Fristberechnung125
import AustrianLawLean.ZPO.FristenFestsetzung
import AustrianLawLean.AussStrG.Geltung

/-!
# Fristen im Außerstreitverfahren (§ 23 AußStrG)

**Die eine Fristberechnung im Außerstreitverfahren.** § 23 Abs 1 verweist auf die ZPO-Fristen ohne § 222 (keine Hemmung): §§ 123 bis 129, mit dem Fristende nach § 126 Abs 2 (Samstag, Sonntag, Feiertag, Karfreitag). Spätere Module benützen diese Funktionen (`UbG.Fristen` leitet sich davon ab).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 23 (`NOR40124990`).

Zitate:
* **§ 23 AußStrG:**
  * § 23 Abs 1: „Die Bestimmungen der Zivilprozessordnung über die Fristen, ausgenommen § 222 ZPO, sind sinngemäß anzuwenden.“
  * § 23 Abs 2: „Die Fristen für die Einbringung und Beantwortung eines Rechtsmittels und die Anbringung eines Abänderungsantrags sind Notfristen.“

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz und VfGH, mit Text, je Paragraf die ersten 50 Treffer (Justiz) bzw. 20 (VfGH). Die Trefferlisten sind nicht vollständig gelesen, wo mehr als 50 Treffer bestehen. Rechtssätze im Wortlaut (Anfang):
* § 23, OGH **RS0070495** (`ECLI:AT:OGH0002:1993:RS0070495`, 5Ob1009/93; 5Ob23/03y; 5Ob239/04i; 2025-11-26): »Die Bestimmung der ZPO über die Gerichtsferien gelten hier nicht.« Einordnung: nicht modelliert: älteres Recht (MRG); dieselbe Folge: keine Hemmung.
* § 23, OGH **RS0006096** (`ECLI:AT:OGH0002:1969:RS0006096`, 5Ob252/69; 6Ob184/70; 3Ob545/77; 2026-09-24): »Auch im Außerstreitverfahren sind die Tage des Postlaufs nur dann nicht in die Rechtsmittelfrist einzurechnen, wenn das Rechtsmittel an das zuständige Gericht adressiert ist.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Fristen.rechtzeitigBeiPost`.

## Befunde

* **Keine Hemmung: im Sommer läuft die Frist weiter (`keine_hemmung`, `keine_hemmung_sommer`).**
* **Der 24. Dezember verschiebt nicht, der Karfreitag schon (`freie_tage`).**

## Annahmen

* Fristlängen sind Kalendertage; Beginn und Ereignistag nach § 125 ZPO.
* Die Feiertage kommen aus `Grundlagen.Fristende`.

## Nicht modelliert

* **§§ 124, 125, 127 bis 129 ZPO im Übrigen** (`ZPO.Fristberechnung125`, `ZPO.FristenFestsetzung`, `ZPO.FristenTagsatzungenGemeinsam`).
* **§ 89 GOG** (Postlauf, elektronische Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 AußStrG, §§ 125, 126 ZPO, OGH RS0006096 (Fristen, Notfristen, ohne Hemmung) | `keine_hemmung`, `freie_tage`

namespace AustrianLawLean.AussStrG.Fristen

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.Fristberechnung125 (notfristEndeTag Notfristlage Rechtsmittelverfahren Fristbestimmung)
open AustrianLawLean.ZPO.FristenFestsetzung (gerichtlicheVerlaengerung)

/-- **§ 23 Abs 1 mit § 126 Abs 2 ZPO:** Ein rechnerisches Fristende an einem Samstag, Sonntag, Feiertag oder Karfreitag rückt auf den nächsten anderen Tag.
    * @key 20003047/p23/abs1 -/
def verschoben (k : Fristkalender) (t : Tag) : Tag := Regel.zpo126.verschiebe k false t

/-- **§ 23 Abs 1 mit §§ 125, 126 ZPO:** Letzter Tag einer nach Tagen bestimmten Frist (der Ereignistag zählt nicht).
    * @key 20003047/p23/abs1 -/
def tagesfrist23 (k : Fristkalender) (ereignis : Tag) (tage : Nat) : Tag := tagesfristEnde k ereignis tage

/-- **§ 23 Abs 1 mit § 125 Abs 2, § 126 ZPO:** Letzter Tag einer nach Wochen bestimmten Frist.
    * @key 20003047/p23/abs1 -/
def wochenfrist23 (k : Fristkalender) (beginn : Tag) (wochen : Nat) : Tag := verschoben k (beginn + 7 * wochen)

/-- **§ 23 Abs 1 mit § 125 Abs 2, § 126 ZPO:** Letzter Tag einer nach Monaten bestimmten Frist (fehlt der Tag im Zielmonat, der letzte Tag).
    * @key 20003047/p23/abs1 -/
def monatsfrist23 (k : Fristkalender) (beginn : Datum) (monate : Nat) : Tag := verschoben k (beginn.plusMonate monate).toTag

/-- **§ 23:** Letzter Tag einer Frist im Verfahren am Tag `verfahrenstag` (`Geltung`). Ohne Ergebnis vor der gelesenen Fassung und für eine unmögliche Frist
    (null Tage oder Wochen).
    * @key 20003047/p23/abs1 -/
def frist23 (k : Fristkalender) (verfahrenstag : Datum) (f : Fristbestimmung) : Option Tag :=
  (Geltung.nurGeltend 23 1 verfahrenstag (f.letzterTag.map (verschoben k))).join

/-- Wozu die Frist dient (§ 23 Abs 2). -/
inductive Fristzweck where
  /-- Einbringung eines Rechtsmittels. -/
  | rechtsmittelEinbringen
  /-- Beantwortung eines Rechtsmittels. -/
  | rechtsmittelBeantworten
  /-- Anbringung eines Abänderungsantrags. -/
  | abaenderungsantrag
  /-- Ein anderer Zweck. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 23 Abs 2:** Ist die Frist eine Notfrist? Für die genannten ja; für andere sagt Abs 2 nichts (Notfristen können sich aus der ZPO oder anderen Gesetzen ergeben).
    * @key 20003047/p23/abs2 -/
def notfrist23 : Fristzweck → Ausgang
  | .anderes => .nichtGeregelt
  | _ => .besteht

/-- Kann das Gericht die Frist verlängern? Eine Notfrist nicht (`ZPO.FristenFestsetzung.gerichtlicheVerlaengerung`, § 128 ZPO sinngemäß, § 23 Abs 1); sonst hier nicht entschieden.
    * @key 20003047/p23/abs2 -/
def verlaengerung23 (z : Fristzweck) : Ausgang :=
  match notfrist23 z with
  | .besteht => gerichtlicheVerlaengerung .notfrist
  | _ => .nichtGeregelt

/-- **RS0006096:** Die Tage des Postlaufs zählen nur dann nicht, wenn das Rechtsmittel an das zuständige Gericht adressiert ist. Aufgabe und Einlangen rechtzeitig: ja;
    Aufgabe nach dem Ende: nein; sonst ohne richtige Adresse nein (der Postlauf zählt), mit richtiger Adresse offen (§ 89 GOG ist nicht gelesen, der Rechtssatz nennt nur die notwendige Bedingung).
    * @key 20003047/p23/abs1 -/
def rechtzeitigBeiPost (ende aufgabe einlangen : Tag) (anZustaendigesGerichtAdressiert : Bool) : Wertung :=
  if ende < aufgabe then .nein
  else if einlangen ≤ ende then .ja
  else if anZustaendigesGerichtAdressiert then .offen
  else .nein

/-- § 222 ZPO ist ausgenommen: Kein Zeitraum hemmt. Die Tagesfrist, mit dem Neubeginn nach § 1 1. COVID-19-JuBG (`letzterTag`), ist genau das
Notfristende der ZPO ohne Hemmung. `tagesfrist23` selbst rechnet den Neubeginn nicht: Die Module zum Freiheitsentzug, auf die § 1 Abs 1 nicht
anzuwenden ist, benützen sie. -/
theorem keine_hemmung (k : Fristkalender) (v : Rechtsmittelverfahren) (b tage : Tag) :
    Grundlagen.GerichtsfristFruehjahr2020.letzterTag (fun a => tagesfrist23 k a tage) b = notfristEndeTag k v Notfristlage.ohneHemmung b tage := by
  cases v <;> rfl

/-- Vierzehn Tage ab dem 10. Juli 2026: im Außerstreitverfahren endet die Frist am 24. Juli; ein Revisionsrekurs der ZPO (mit § 222) endete erst nach dem 17. August. -/
theorem keine_hemmung_sommer :
    tagesfrist23 kalender2026 (tagNr 2026 7 10) 14 = tagNr 2026 7 24 ∧
    tagNr 2026 8 17 < notfristEndeTag kalender2026 .revisionsrekurs Notfristlage.gewoehnlich (tagNr 2026 7 10) 14 := by decide

/-- Ein Ende am Karfreitag (3. April 2026) rückt auf den Dienstag nach Ostern, ein Ende am 24. Dezember nicht (die ZPO kennt ihn nicht als freien Tag). -/
theorem freie_tage :
    tagesfrist23 kalender2026 (tagNr 2026 3 20) 14 = tagNr 2026 4 7 ∧
    tagesfrist23 kalender2026 (tagNr 2026 12 10) 14 = tagNr 2026 12 24 ∧
    wochenfrist23 kalender2026 (tagNr 2026 3 6) 4 = tagNr 2026 4 7 ∧
    wochenfrist23 kalender2026 (tagNr 2026 3 5) 4 = tagNr 2026 4 2 ∧
    monatsfrist23 kalender2026 ⟨2026, 3, 3⟩ 1 = tagNr 2026 4 7 ∧
    monatsfrist23 kalender2026 ⟨2026, 1, 31⟩ 1 = tagNr 2026 3 2 := by decide

theorem frist23_beispiele :
    frist23 kalender2026 ⟨2026, 3, 1⟩ (.tage (tagNr 2026 3 20) 14) = some (tagNr 2026 4 7) ∧
    frist23 kalender2026 ⟨2011, 4, 30⟩ (.tage (tagNr 2026 3 20) 14) = none ∧
    frist23 kalender2026 ⟨2026, 3, 1⟩ (.tage (tagNr 2026 3 20) 0) = none := by decide

theorem notfrist23_beispiele :
    notfrist23 .rechtsmittelEinbringen = .besteht ∧ notfrist23 .rechtsmittelBeantworten = .besteht ∧ notfrist23 .abaenderungsantrag = .besteht ∧
    notfrist23 .anderes = .nichtGeregelt ∧ verlaengerung23 .rechtsmittelEinbringen = .ausgeschlossen ∧ verlaengerung23 .anderes = .nichtGeregelt := by decide

theorem rechtzeitigBeiPost_grenzen :
    rechtzeitigBeiPost 100 100 103 true = .offen ∧ rechtzeitigBeiPost 100 100 103 false = .nein ∧ rechtzeitigBeiPost 100 99 100 false = .ja ∧
    rechtzeitigBeiPost 100 101 101 true = .nein := by decide

end AustrianLawLean.AussStrG.Fristen
