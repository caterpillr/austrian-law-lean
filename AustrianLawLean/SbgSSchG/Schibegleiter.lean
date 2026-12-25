import AustrianLawLean.SbgSSchG.Erloeschen

/-!
# Salzburger Schischulgesetz: Schi- und Snowboardbegleiter (§§ 22 bis 26a)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 10001085. Dokumentnummern: § 22
`LSB40015426` und § 24 `LSB40015428` (ab 31. 12. 2013), § 23 `LSB40021507`, § 25 `LSB40021508`, § 26 `LSB40021509`,
§ 26a `LSB40021510` (ab 1. 12. 2018), § 26b `LSB40009590` (ab 1. 7. 2008).

* **§ 22 Abs 2 lit c SSchG:** „eine mindestens zehnwöchige Tätigkeit als Lehrkraft an einer Schischule oder Sportanstalt nach Ablegung der staatlichen Schilehrerprüfung oder der Prüfung zum Landesschilehrer aufweist, wobei mindestens zwei Drittel dieser Berufspraxis in einem Gebiet mit alpinem Charakter zurückgelegt worden sein müssen“.
* **§ 23 Abs 1 SSchG:** Die Unterlagen zu § 7 Abs 1 lit b und c „dürfen zum Zeitpunkt der Einbringung des Antrages nicht älter als drei Monate sein.“
* **§ 24 Abs 3 SSchG:** Mehr als zwölf Personen sind auf markierten Pisten grundsätzlich unzulässig; „nur ausnahmsweise und kurzfristig“ bis 15; abseits nahe der Bergstation „darf acht keinesfalls überschreiten“.
* **§ 26 Abs 2 lit b SSchG:** Die Bewilligung ist zu entziehen, wenn der Inhaber „während einer Wintersaison die Bewilligung nicht ausübt“.

## Geltungsbeginn

Die Funktionen geben für einen Tag vor der Fassung ihrer Bestimmung `none` aus (§§ 22, 24: 31. 12. 2013; §§ 23, 25, 26:
1. 12. 2018). Die früheren Fassungen sind nicht gelesen.

## Befunde

* **Der Alpinlehrgang erlaubt keine Schitouren (`sbg_alpinlehrgang_reichweite`):** Wer keine Schiführerprüfung hat, darf abseits
  der markierten Pisten nur in unmittelbarer Nähe der Bergstation und im Nahebereich der Piste begleiten (§ 24 Abs 1).
* **Die Gruppe abseits mit Schiführerprüfung hat keine Zahl (`sbg_begleiter_ohne_zahl`):** § 24 Abs 3 nennt acht nur für die
  Abfahrten in Bergstationsnähe; für darüber hinausgehende Touren ist die Zahl hier nicht geregelt (`none`).

## Nicht modelliert

* Verfahren, die beim Inkrafttreten der Novelle LGBl Nr 76/2018 (1. Dezember 2018) anhängig waren, sind nach altem Recht zu Ende
  zu führen (§ 37 Abs 9 SSchG); `erteilung` prüft den Tag der Entscheidung, nicht den des Antrags.
* § 23 Abs 2, 2a, 3 (Entscheidung, Stellungnahmen, Fiktion wie § 9 Abs 2a: `SbgSSchG.Erloeschen.giltAlsErteilt`), § 24 Abs 2,
  4, 5 (persönliche Ausübung, Rücksicht, Hilfeleistung), § 25 Abs 2, § 26 Abs 1 und 4.
* § 26b: §§ 23 bis 26 gelten für Snowboardbegleiter sinngemäß; die Funktionen sind für beide verwendbar.
* Ob Personen ungeeignet oder unzureichend ausgerüstet sind (§ 24 Abs 3 Satz 1) ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22 bis 26a Salzburger Schischulgesetz (Schi- und Snowboardbegleiter: Bewilligung, Gruppen, Fortbildung, Entziehung) | `sbg_begleiter_praxis_grenze`, `sbg_alpinlehrgang_reichweite`, `sbg_begleiter_ohne_zahl`

namespace AustrianLawLean.SbgSSchG.Schibegleiter

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.SbgSSchG.Befugnis (Sportart)

/-- § 9 Abs 1 und § 23 Abs 1: Ist eine am `ausgestellt` ausgestellte Unterlage am Tag `eingang` nicht älter als drei Monate? -/
def unterlagenAktuell (ausgestellt eingang : Datum) : Bool :=
  Datum.le eingang (ausgestellt.plusMonate 3)

/-- Die Voraussetzungen der §§ 22 Abs 2 und 26a Abs 2. -/
structure Bewerber where
  /-- lit a: § 7 Abs 1 lit a bis d erfüllt. -/
  grundvoraussetzungen : Wertung
  /-- lit b: Staatlich geprüfter Schilehrer oder Landesschilehrer (Snowboard: Diplom-Snowboardlehrer oder Snowboardlehrer). -/
  pruefung : Bool
  /-- lit b: vorgeschriebene Fortbildungskurse absolviert. -/
  fortbildung : Bool
  /-- lit b: Schiführerprüfung. -/
  schifuehrer : Bool
  /-- lit b: Alpinlehrgang. -/
  alpinlehrgang : Bool
  /-- lit c: Wochen der Lehrtätigkeit nach der Prüfung. -/
  wochen : Nat
  /-- lit c: mindestens zwei Drittel in einem Gebiet mit alpinem Charakter. -/
  alpin : Bool
  /-- lit d: Unternehmerprüfung. -/
  unternehmerpruefung : Bool

/-- §§ 22 Abs 2, 26a Abs 2: Ist die Bewilligung zu erteilen? Mindestens zehn Wochen. `none` vor dem 31. 12. 2013. -/
def erteilung (tag : Datum) (b : Bewerber) : Option Wertung :=
  if Datum.lt tag ⟨2013, 12, 31⟩ then none
  else some (und b.grundvoraussetzungen (ofBool (b.pruefung && b.fortbildung && (b.schifuehrer || b.alpinlehrgang)
    && decide (10 ≤ b.wochen) && b.alpin && b.unternehmerpruefung)))

/-- Wo ein Schibegleiter führt (§ 24 Abs 1). -/
inductive Gebiet where
  /-- Innerhalb des Bereiches markierter Pisten. -/
  | piste
  /-- Außerhalb, aber in unmittelbarer Nähe der Bergstation ausgehend und im Nahebereich einer markierten Piste. -/
  | naheBergstation
  /-- Darüber hinausgehende Schitouren. -/
  | tour
  deriving DecidableEq, Repr

/-- § 24 Abs 1: Darf der Begleiter im Gebiet führen? Mit Schiführerprüfung überall; mit Alpinlehrgang allein nicht auf Touren
    (deren Befugnis richtet sich nach dem Bergsportführergesetz). `none` vor dem 31. 12. 2013. -/
def gebietErlaubt (tag : Datum) (schifuehrer : Bool) (g : Gebiet) : Option Bool :=
  if Datum.lt tag ⟨2013, 12, 31⟩ then none
  else some (schifuehrer || decide (g ≠ .tour))

/-- § 24 Abs 3: Darf eine Gruppe von `personen` mitgenommen werden? `geeignet`: niemand ist augenscheinlich ungeeignet oder
    unzureichend ausgerüstet. Für Touren nennt der Text keine Zahl (`none`); ebenso vor dem 31. 12. 2013. -/
def gruppeZulaessig (tag : Datum) (g : Gebiet) (personen : Nat) (geeignet besondereGruende kurzfristig sicherheit : Wertung) :
    Option Wertung :=
  if Datum.lt tag ⟨2013, 12, 31⟩ then none
  else match g with
  | .piste => some (und geeignet (if personen ≤ 12 then ja else if personen ≤ 15 then und besondereGruende kurzfristig else nein))
  | .naheBergstation => some (und geeignet (if 8 < personen then nein else sicherheit))
  | .tour => none

/-- § 25 Abs 1: Ist die Fortbildungspflicht noch erfüllt? Alle drei Jahre (Aufschub ein Jahr), nicht für Inhaber einer
    Schischulbewilligung. Bis Ende des Kalenderjahres des Jahrestags `offen` wie in `SbgSSchG.Betrieb`. `none` vor dem
    1. 12. 2018. -/
def fortbildungErfuellt (letzter tag : Datum) (aufschub schischulbewilligung : Bool) : Option Wertung :=
  if Datum.lt tag ⟨2018, 12, 1⟩ then none
  else if schischulbewilligung then some ja
  else AustrianLawLean.SbgSSchG.Betrieb.fortbildungErfuellt letzter tag false aufschub

/-- § 26 Abs 2: Ist die Bewilligung zu entziehen? `none` vor dem 1. 12. 2018. -/
def entziehen (tag : Datum) (voraussetzungFehlt : Wertung) (saisonNichtAusgeuebt : Bool)
    (grobGeschaedigt wiederholterVerstoss : Wertung) : Option Wertung :=
  if Datum.lt tag ⟨2018, 12, 1⟩ then none
  else some (oder voraussetzungFehlt (oder (ofBool saisonNichtAusgeuebt) (oder grobGeschaedigt wiederholterVerstoss)))

/-! ## Sätze und Beispiele -/

/-- Muster: alle Voraussetzungen, zehn Wochen, mit Alpinlehrgang. -/
def musterBewerber : Bewerber := ⟨ja, true, true, false, true, 10, true, true⟩

/-- Zehn Wochen genügen, neun nicht; ohne Schiführerprüfung und Alpinlehrgang nie; die Unternehmerprüfung ist nötig. -/
theorem sbg_begleiter_praxis_grenze :
    erteilung ⟨2026, 1, 1⟩ musterBewerber = some ja ∧
    erteilung ⟨2026, 1, 1⟩ { musterBewerber with wochen := 9 } = some nein ∧
    erteilung ⟨2026, 1, 1⟩ { musterBewerber with alpinlehrgang := false } = some nein ∧
    erteilung ⟨2026, 1, 1⟩ { musterBewerber with alpinlehrgang := false, schifuehrer := true } = some ja ∧
    erteilung ⟨2026, 1, 1⟩ { musterBewerber with unternehmerpruefung := false } = some nein ∧
    erteilung ⟨2026, 1, 1⟩ { musterBewerber with alpin := false } = some nein ∧
    erteilung ⟨2026, 1, 1⟩ { musterBewerber with grundvoraussetzungen := offen } = some offen ∧
    erteilung ⟨2013, 12, 30⟩ musterBewerber = none := by
  decide

/-- Mit Alpinlehrgang keine Touren, aber Piste und Bergstationsnähe. -/
theorem sbg_alpinlehrgang_reichweite :
    gebietErlaubt ⟨2026, 1, 1⟩ false .piste = some true ∧ gebietErlaubt ⟨2026, 1, 1⟩ false .naheBergstation = some true ∧
    gebietErlaubt ⟨2026, 1, 1⟩ false .tour = some false ∧ gebietErlaubt ⟨2026, 1, 1⟩ true .tour = some true := by
  decide

/-- Zwölf auf der Piste, 15 nur mit Ausnahmegrund; nahe der Bergstation acht; für Touren keine Zahl. -/
theorem sbg_begleiter_ohne_zahl :
    gruppeZulaessig ⟨2026, 1, 1⟩ .piste 12 ja nein nein nein = some ja ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ .piste 13 ja ja ja nein = some ja ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ .piste 16 ja ja ja ja = some nein ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ .piste 5 nein ja ja ja = some nein ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ .naheBergstation 8 ja nein nein ja = some ja ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ .naheBergstation 9 ja ja ja ja = some nein ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ .tour 4 ja ja ja ja = none := by
  decide

/-- Unterlagen: am letzten Tag der drei Monate noch gültig, am Tag danach nicht. -/
theorem sbg_unterlagen_grenze :
    unterlagenAktuell ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = true ∧ unterlagenAktuell ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = false ∧
    unterlagenAktuell ⟨2025, 11, 30⟩ ⟨2026, 2, 28⟩ = true ∧ unterlagenAktuell ⟨2025, 11, 30⟩ ⟨2026, 3, 1⟩ = false := by
  decide +kernel

/-- Fortbildung alle drei Jahre; mit Schischulbewilligung entfällt sie. Entziehung bei nicht ausgeübter Saison. -/
example :
    fortbildungErfuellt ⟨2023, 3, 1⟩ ⟨2026, 3, 1⟩ false false = some ja ∧
    fortbildungErfuellt ⟨2023, 3, 1⟩ ⟨2027, 1, 1⟩ false false = some nein ∧
    fortbildungErfuellt ⟨2015, 3, 1⟩ ⟨2027, 1, 1⟩ false true = some ja ∧
    entziehen ⟨2026, 1, 1⟩ nein true nein nein = some ja ∧ entziehen ⟨2026, 1, 1⟩ nein false offen nein = some offen ∧
    entziehen ⟨2026, 1, 1⟩ nein false nein nein = some nein := by
  decide

end AustrianLawLean.SbgSSchG.Schibegleiter
