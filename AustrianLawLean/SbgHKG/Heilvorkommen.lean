import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Heilvorkommen- und Kurortegesetz 1997 (Sbg. HKG): Nutzungsbewilligung, Nachweise, Fiktion, Klimagutachten, Strafe

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `10001039`, Stand der Abfrage 29. Dezember 2026.
Dokumentnummern: § 6 `LSB40011362` (seit 28. Dezember 2009), § 16 `LSB12012274` (seit 31. Dezember 1997),
§ 31 `LSB40008457` (seit 1. Juni 2007).

Zitate (wörtlich nach dem RIS-Text):
* **§ 6 Abs 3 Sbg. HKG:** „Die Nachweise dürfen nicht älter als ein Jahr sein.“
* **§ 6 Abs 4 Sbg. HKG:** „Die Nutzungsbewilligung im Sinn des Abs. 1 darf nur erteilt werden, wenn insbesondere a) die Anerkennung (§ 2) ausgesprochen worden ist;“ sowie b) hygienisch und technisch einwandfreie Fassung und Gewinnung, c) Mindestgehalt am Ort der Anwendung bei ortsgebundener Nutzung, d) Entzug von Inhaltsstoffen nur ohne Veränderung der maßgeblichen Merkmale.
* **§ 6 Abs 4a Sbg. HKG:** „Die Nutzungsbewilligung gilt als erteilt, wenn nicht binnen einer Entscheidungsfrist von drei Monaten der Bescheid erlassen wird.“
* **§ 16 Abs 1 Sbg. HKG:** „haben alle zehn Jahre ein Gutachten vorzulegen, aus dem ersichtlich ist, daß sich die klimatischen Faktoren (§ 14 Abs. 2 und 3) nicht wesentlich geändert haben.“
* **§ 31 Abs 1 Sbg. HKG:** „sind als Verwaltungsübertretungen mit Geld bis zu 7.300 € zu bestrafen.“

Annahmen (Lesarten):
(1) § 6 Abs 3 nennt keinen Zeitpunkt für „nicht älter als ein Jahr“. Der Bezugstag ist daher eine Eingabe ohne Voreinstellung (wie im Oö. HKG).
(2) § 6 Abs 4 nennt die Voraussetzungen mit „insbesondere“. Eine nicht genannte Voraussetzung kann also hinzukommen. Fehlt eine genannte, darf die Bewilligung nicht erteilt werden; sind alle genannten erfüllt, folgt daraus nur, dass aus diesen Punkten kein Hindernis besteht.
(3) § 6 Abs 4a (Fiktion nach drei Monaten) und § 6 Abs 4 (darf nur erteilt werden) stehen nebeneinander. Der Text sagt nicht, ob die Fiktion die Voraussetzungen des Abs 4 ersetzt. Das Modell gibt deshalb nur den frühesten Zeitpunkt der Fiktion an, nie einen Ausgang „erteilt“ (Spannung zum Text, offen).
(4) Monate und Jahre sind kalendarisch gerechnet (Klemmregel des Grundlagenmoduls); die Entscheidungsfrist beginnt mit dem Eingang des Antrags (Annahme).
(5) § 16 Abs 1 nennt keinen Anfangszeitpunkt der Zehn-Jahres-Frist. Der Bezugstag ist eine Eingabe.
(6) Die Fassungen gelten seit den genannten Daten; für frühere Taten und Anträge gibt das Modell `none` aus.

## Geltungsbeginn

§ 6 gilt in der Fassung seit 28. Dezember 2009 (LSB40011362), § 16 seit 31. Dezember 1997 (LSB12012274), § 31 seit 1. Juni 2007 (LSB40008457). Nachweis (über den Bezugstag, `nachweisAktuell`) und Strafe (`strafrahmen`) prüfen den Stichtag und geben für ältere Fälle `none` aus; die Zehn-Jahres-Frist des § 16 (`klimagutachtenFaellig`) hat keinen Stichtag, sie rechnet nur ab der Eingabe.

## Rechtsprechung

Im RIS unter dem Titel des Gesetzes abgefragt (Stand 29. Dezember 2026): keine Entscheidung, auf die ein Satz dieses Moduls gestützt ist.

## Befunde

* **Die Fiktion des § 6 Abs 4a ist frühestens nach drei Monaten ab Eingang denkbar, aber das Modell gibt keinen Ausgang an**, weil der Text ihr Verhältnis zu den Voraussetzungen des Abs 4 offen lässt (`fiktionFrueheste_grenze`).
* **„Darf nur erteilt werden, wenn insbesondere“ ist eine notwendige Bedingung, keine vollständige Liste** (`nutzung_hindernis_nur_bei_fehlen`).
* **Die Strafe für den Betrieb ohne Bewilligung ist bis 7.300 Euro, das Modell gibt für frühere Taten `none` aus** (`strafrahmen_vor_fassung`).

## Nicht modelliert

* § 1 bis § 5 (Anerkennung von Heilquelle, Peloid, sonstigem Vorkommen, Anhänge 1 bis 7): Analysen und Tatsachen, nicht modelliert.
* § 6 Abs 4 lit c und d sowie die Analysen des § 9: nicht modelliert, die Mindestgehalte sind Tatsachen.
* § 6 Abs 5 bis 6 (Vertriebsbewilligung): nicht modelliert.
* § 7 (Regelung des Thermalwasserbezugs in Bad Hofgastein und Bad Gastein), § 8 bis § 10 (Bezeichnung, Indikationen, Vertrieb): nicht modelliert.
* § 11 bis § 15 (Kurorte, Anerkennung, Bezeichnung, Kurbezirk): nicht modelliert; für die Anerkennung als heilklimatischer Kurort fehlt der Klimanachweis des § 14.
* § 16 außer der Zehn-Jahres-Frist: das Gutachten selbst ist Wertung.
* § 17 bis § 23 (Kurfonds, Kurkommission, Kurordnung, Schutz des Kurortes): nicht modelliert. Die Sperre nach § 25 Abs 2 ff. ist nicht gelesen.
* § 24 (Zurücknahme der Kurort-Anerkennung mit Auflösung des Kurfonds): nicht modelliert.
* § 25 Abs 1 bis 3 (Betriebsbewilligung, Pläne): nicht modelliert, Sperre nicht gelesen.
* § 31 Abs 1 Tatbestände (Verweise auf §§ 6 Abs 5, 8, 11, 15, 21, 23, 25, 26, 28) und Abs 2 (2.200 Euro für Verordnungen): nicht modelliert; Abs 3 (Verfall) ebenso.
* § 32 bis § 35 (Verweise auf Bundesrecht, Übergangs- und Inkrafttretensbestimmungen): nicht gelesen.
Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 6 Abs 3, 4 und 4a, § 16 Abs 1, § 31 Abs 1 Sbg. HKG | `fiktionFrueheste_grenze`, `nutzung_hindernis_nur_bei_fehlen`

namespace AustrianLawLean.SbgHKG.Heilvorkommen

open AustrianLawLean.Grundlagen

/-- Geltungsbeginn der Fassung der Nachweisregel (Dokumentnummer und Fassungsdatum siehe Dateikopf). -/
def geltungsbeginnNachweis : Datum := ⟨2009, 12, 28⟩

/-- Geltungsbeginn der Fassung der Strafvorschrift (Dokumentnummer und Fassungsdatum siehe Dateikopf). -/
def geltungsbeginnStrafe : Datum := ⟨2007, 6, 1⟩

/-- § 6 Abs 3 Sbg. HKG: Nachweise nicht älter als ein Jahr; der Bezugstag ist eine Eingabe (Annahme 1). -/
def nachweisAktuell (bezugstag nachweis : Datum) : Option Bool :=
  if Datum.le geltungsbeginnNachweis bezugstag && Datum.le nachweis bezugstag then
    some (Datum.le bezugstag (Datum.plusJahre nachweis 1))
  else none

/-- Grenze am Jahrestag mit dem Bezugstag als Eingabe. -/
theorem nachweisAktuell_grenze :
    nachweisAktuell ⟨2027, 3, 1⟩ ⟨2026, 3, 1⟩ = some true ∧
    nachweisAktuell ⟨2027, 3, 2⟩ ⟨2026, 3, 1⟩ = some false := by decide

/-- § 6 Abs 4 Sbg. HKG: „darf nur erteilt werden, wenn insbesondere“ a) bis d). Eine fehlende genannte Voraussetzung
verbietet die Erteilung; sind alle genannten erfüllt, folgt nur, dass aus diesen Punkten kein Hindernis besteht. -/
inductive NutzungAbs4 where
  | nichtErteilbar
  | keinHindernisAusAbs4
  deriving DecidableEq, Repr

/-- Die vier genannten Voraussetzungen des § 6 Abs 4 lit a bis d sind Tatsachen oder Wertungen der Eingabe. -/
def nutzungAbs4 (anerkannt hygiene mindestgehalt entzugOhneVeraenderung : Bool) : NutzungAbs4 :=
  if anerkannt && hygiene && mindestgehalt && entzugOhneVeraenderung then .keinHindernisAusAbs4
  else .nichtErteilbar

/-- Fehlt die Anerkennung (lit a), darf die Nutzungsbewilligung nicht erteilt werden. -/
theorem nutzung_hindernis_nur_bei_fehlen : ∀ x y z : Bool, nutzungAbs4 false x y z = .nichtErteilbar := by decide

/-- Beispiel: alle vier genannten Punkte erfüllt. -/
example : nutzungAbs4 true true true true = .keinHindernisAusAbs4 := by decide

/-- Beispiel: nur der Mindestgehalt fehlt, schon das genügt für „nichtErteilbar“. -/
example : nutzungAbs4 true true false true = .nichtErteilbar := by decide

/-- § 6 Abs 4a Sbg. HKG: die Nutzungsbewilligung gilt als erteilt, wenn nicht binnen drei Monaten der Bescheid erlassen wird.
Das Modell gibt nur den frühesten Zeitpunkt an (drei Monate nach Eingang, Klemmregel), nie einen Ausgang (Annahme 3). -/
def fiktionFrueheste (eingang : Datum) : Datum := Datum.plusMonate eingang 3

/-- Grenzen der Entscheidungsfrist: 31. März plus drei Monate ist der 30. Juni (Klemmregel). -/
theorem fiktionFrueheste_grenze :
    fiktionFrueheste ⟨2026, 3, 31⟩ = ⟨2026, 6, 30⟩ ∧
    fiktionFrueheste ⟨2026, 3, 30⟩ = ⟨2026, 6, 30⟩ := by decide

/-- § 16 Abs 1 Sbg. HKG: Gutachten alle zehn Jahre; der Bezugstag ist eine Eingabe (Annahme 5). -/
def klimagutachtenFaellig (bezugstag : Datum) : Datum := Datum.plusJahre bezugstag 10

/-- Schaltjahr: vom 29. Februar 2016 sind zehn Jahre später der 28. Februar 2026 (Klemmregel). -/
theorem klimagutachten_schaltjahr : klimagutachtenFaellig ⟨2016, 2, 29⟩ = ⟨2026, 2, 28⟩ := by decide

/-- § 31 Abs 1 Sbg. HKG: Geld bis zu 7.300 Euro (in Cent) für Taten ab dem 1. Juni 2007; davor `none`. -/
def strafrahmen (tat : Datum) : Option Nat :=
  if Datum.le geltungsbeginnStrafe tat then some 730000 else none

/-- Vor dem 1. Juni 2007 ist der Strafrahmen im Modell nicht angegeben (frühere Fassung nicht gelesen). -/
theorem strafrahmen_vor_fassung : strafrahmen ⟨2007, 5, 31⟩ = none := by decide

/-- Beispiel: Tat am 1. Juni 2007. -/
example : strafrahmen ⟨2007, 6, 1⟩ = some 730000 := by decide

end AustrianLawLean.SbgHKG.Heilvorkommen
