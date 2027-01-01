import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.FristendeWerktag

/-!
# Tiroler Gebäudenummerierung: Nummern, Wohnungsbezeichnung, Beitrag, Strafen

Keine Rechtsauskunft. Siehe README.

Gesetz: Tiroler Gesetz über die Bezeichnung von Verkehrsflächen und die Nummerierung von Gebäuden (Gesetzesnummer 20000171,
RIS, Landesrecht Tirol), Fassung in Kraft am 1. Jänner 2027. Dokumentnummern der hier modellierten Stellen:
Fassung: § 4 (`LTI40049604`), § 5 (`LTI40049605`), § 9 (`LTI40049606`), seit 17. November 2023. Früher: § 4 `LTI40046980` (31. Dezember 2021 bis
16. November 2023) und `LTI40043285` (1. Jänner 2020 bis 30. Dezember 2021, ohne Abs 7 und 8); § 9 `LTI40046984` (31. Dezember 2021 bis
16. November 2023) und `LTI40039733` (1. Mai 2017 bis 30. Dezember 2021, ohne lit b und c). Die Fassung von § 4 Abs 7 und 8 von 2021 bis 2023 ist
nicht im Wortlaut geprüft; § 9 verweist in der Fassung 2022 darauf.

Zitate (wörtlich, gekürzt):
* **§ 4 Abs 1:** „Nebengebäude, wie Garagen, Gartenhäuser und dergleichen, sowie sonstige Gebäude, deren Bezeichnung auf Grund ihres
  Verwendungszweckes nicht erforderlich ist, sind nicht zu bezeichnen.“
* **§ 4 Abs 3 Satz 2:** „fortlaufend ungerade Nummern“ (auf der einen Seite), „fortlaufend gerade Nummern“ (auf der anderen Seite),
  beginnend mit der Nummer eins bzw. zwei.
* **§ 4 Abs 8 Satz 1:** „binnen einem Monat ab Kenntlichmachung der Gemeinde mitzuteilen“.
* **§ 5 Abs 5:** „höchstens kostendeckenden Beitrag“.
* **§ 9 Abs 1:** „mit einer Geldstrafe bis zu 720,- Euro zu bestrafen“.

Annahmen (Lesarten, im Modell ausdrücklich):
* **§ 4 Abs 1 (Pflicht):** Die Gemeinde „hat“ zu bezeichnen. Ob ein Gebäude unter die Ausnahme für Verwendungszweck fällt, ist eine
  Wertung des Aufrufers (`bezeichnungErforderlich`). Die Ausnahme für Nebengebäude ist eine Tatsache (`nebengebaeude`).
* **§ 4 Abs 3 (Seiten):** Das Modell zählt die Gebäude einer Seite in der Reihenfolge, die die Eingabe `k` angibt (von 1 an).
  Das Zählen nach der Lage und die Plätze (eigene Reihe nach Lage) sind nicht modelliert.
* **§ 4 Abs 8 (Mitteilungsfrist):** Der Tag der Kenntlichmachung zählt nicht mit; das rechnerische Ende ist der Tag des Folgemonats
  mit derselben Zahl (Klemmregel aus `Datum.plusMonate`). Der Text sagt nicht, ob eine Frist, die auf einen Samstag, Sonntag oder Feiertag
  fällt, verschoben wird. Das Modell nimmt die Verschiebung als Parameter (`verschiebung`) und zeigt die Werktagsregel des § 33 Abs 2 AVG
  als eine Lesart (`mitteilungRechtzeitigWerktag`). Zwischen dem rechnerischen Ende und dem verschobenen Tag ist das Ergebnis `offen`.
* **§ 9 Abs 1 lit b und c (Stichtag):** Beide Tatbestände gibt es erst seit 31. Dezember 2021 (Fassung `LTI40046984`). Die Pflicht
  nach lit c beruht auf der Kenntlichmachung und der Frist des § 4 Abs 8; ob die Frist versäumt ist, ist eine Eingabe (`versaeumt`).
* **§ 9 (Fassungen vor 1. Mai 2017):** Nicht gelesen; das Ergebnis ist dort `offen`, nicht `nein`.

## Nicht modelliert

* § 4 Abs 2 (Reihenfolge nach der Errichtung) und Abs 4 (anderes System durch Verordnung): Verwaltungsermessen, keine Rechnung.
* § 4 Abs 5 (Buchstabenzusatz), Abs 6 (Umnummerierung), Abs 7 (Verordnung über die Bezeichnung von Wohnungen): Ermessen oder Verordnungsinhalt.
* § 5 Abs 1 bis 4 (Anbringung der Nummernschilder, Mitteilung, Duldung): ohne Frist; § 2 Abs 3 gilt sinngemäß.
* § 6 (Erneuerung, Austausch, Entfernung): Abs 3 gibt dem Eigentümer ein Entfernungsrecht mit unverzüglicher Anzeigepflicht, nicht modelliert. § 7 (Verständigung der Behörden, Vermessungsamt, Finanzamt): Pflichten ohne Frist.
* § 9 Abs 1 lit c, zweiter Teil (Aufforderung der Gemeinde nach § 4 Abs 8 Satz 2), und die Verordnung nach § 4 Abs 7 als Voraussetzung der Kenntlichmachung (lit b, lit c): nicht modelliert; `versaeumt` und `verordnung` sind die Eingaben dafür. Die Kenntlichmachung selbst und ihr Zeitpunkt sind keine Eingabe des Modells (die Frist beginnt mit der Eingabe `kenntlich`).
* Vorbehaltene Nummern (§ 4 Abs 3 letzter Satz), die Reihe für Plätze nach Lage und die Voraussetzung einer benannten Verkehrsfläche (§ 4 Abs 3 Satz 1): nicht modelliert; `seitenNummer` setzt eine benannte Verkehrsfläche mit fortlaufender Reihe voraus.
* § 9 Abs 2 (Zufluss der Geldstrafe an die Gemeinde) und die Verwaltungsstrafverfahren nach dem VStG (Verjährung, Strafbemessung):
  nicht in diesem Modul; die Obergrenze gilt „bis zu“.

## Rechtsprechung

Keine Treffer in den RIS-Suchen vom 1. Jänner 2027 (Lvwg, Vwgh; Stichworte Hausnummer, Straßentafel, Gebäudenummerierung). Es ist kein Rechtssatz zugeschrieben.

## Geltungsbeginn

Die Regeln gelten für die Fassung in Kraft am 1. Jänner 2027. Die Nummernreihen nach § 4 Abs 3 sind in den Fassungen 2020 und 2024 gleich,
die Wohnungsregeln nach § 4 Abs 7 und 8 seit 31. Dezember 2021, die Strafobergrenze von 720 Euro seit 1. Mai 2017.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TirolStrassenNum.Nummerierung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 4 Abs 1 (Satz 1 und Satz 4): Gebäude sind zu bezeichnen. Nebengebäude und sonstige Gebäude, deren Bezeichnung nach dem Verwendungszweck nicht
    erforderlich ist, sind nicht zu bezeichnen: dann `nein`. Sonst gilt die Wertung des Aufrufers. -/
def nummerPflicht (nebengebaeude : Bool) (bezeichnungErforderlich : Wertung) : Wertung :=
  if nebengebaeude then .nein else bezeichnungErforderlich

/-- Die Seite einer Verkehrsfläche, für die § 4 Abs 3 Satz 2 eine eigene Nummernreihe vorsieht. -/
inductive Seite where
  /-- Die eine Seite: ungerade Nummern. -/
  | ungerade
  /-- Die andere Seite: gerade Nummern. -/
  | gerade

/-- § 4 Abs 3 Satz 2: Auf der einen Seite fortlaufend ungerade, auf der anderen fortlaufend gerade Nummern, beginnend mit 1 bzw. 2.
    Vorbehaltene Nummern (letzter Satz des Absatzes) und die Reihe nach Lage für Plätze sind nicht erfasst.
    `k` ist der Platz des Gebäudes auf seiner Seite, von 1 an gezählt. -/
def seitenNummer : Seite → Nat → Nat
  | .ungerade, k => 2 * k - 1
  | .gerade, k => 2 * k

theorem seitenNummer_ungerade (k : Nat) : seitenNummer .ungerade k = 2 * k - 1 := rfl

theorem seitenNummer_gerade (k : Nat) : seitenNummer .gerade k = 2 * k := rfl

/-- Eine ungerade Nummer ist ungerade (für jeden Platz von 1 an). -/
theorem seitenNummer_ungerade_odd (k : Nat) (hk : 1 ≤ k) : seitenNummer .ungerade k % 2 = 1 := by
  rw [seitenNummer_ungerade]
  omega

/-- Eine gerade Nummer ist gerade. -/
theorem seitenNummer_gerade_even (k : Nat) : seitenNummer .gerade k % 2 = 0 := by
  rw [seitenNummer_gerade]
  omega

/-- Gebäude auf verschiedenen Seiten bekommen nie dieselbe Nummer. -/
theorem seiten_nummern_verschieden (a b : Nat) (ha : 1 ≤ a) :
    seitenNummer .ungerade a ≠ seitenNummer .gerade b := by
  rw [seitenNummer_ungerade, seitenNummer_gerade]
  omega

/-- Auf der ungeraden Seite ist die Zuordnung Platz zu Nummer umkehrbar: keine ungerade Nummer wird zweimal vergeben. (Für die gerade Seite
    gilt dasselbe mit `2 * k`; der Satz ist hier nicht eigens bewiesen.) -/
theorem seitenNummer_ungerade_injektiv (a b : Nat)
    (h : seitenNummer .ungerade a = seitenNummer .ungerade b) : a = b := by
  rw [seitenNummer_ungerade, seitenNummer_ungerade] at h
  omega

example : seitenNummer .ungerade 1 = 1 := rfl
example : seitenNummer .ungerade 3 = 5 := rfl
example : seitenNummer .gerade 1 = 2 := rfl
example : seitenNummer .gerade 3 = 6 := rfl

/-- Die Fassung der Tatbestände seit 1. Mai 2017 (`LTI40039733`); davor ist sie nicht gelesen. -/
def fassungAb2017 : Datum := ⟨2017, 5, 1⟩

/-- Lit b und c gibt es seit 31. Dezember 2021 (`LTI40046984`); die Fassung 2017 bis 2021 hat sie nicht. Die Mitteilungspflicht nach
    § 4 Abs 8 gibt es seit diesem Tag ebenfalls; vorher wird ihre Frist nicht berechnet. -/
def wohnungsStichtag : Datum := ⟨2021, 12, 31⟩

/-- Das rechnerische Ende der Mitteilungsfrist des § 4 Abs 8: ein Monat nach der Kenntlichmachung (Tag nicht mitgezählt,
    Klemmregel aus `Datum.plusMonate`). Das Ende ist ein einzelner Tag, wenn die Verschiebung ihn nicht ändert, sonst ein Ende
    zwischen zwei Tagen. `verschiebung` ist der Rahmen der Verschiebung auf den nächsten Werktag (ein Parameter). -/
def mitteilungsEnde (verschiebung : Nat → Nat) (kenntlich : Datum) : Ende :=
  Ende.aus ((kenntlich.plusMonate 1).toTag) (verschiebung ((kenntlich.plusMonate 1).toTag))

/-- § 4 Abs 8 Satz 1: Die Mitteilung ist rechtzeitig (`ja`), wenn sie am rechnerischen Tag oder davor kommt; nach dem verschobenen
    Tag ist sie verspätet (`nein`); dazwischen (Verschiebung strittig) ist das Ergebnis `offen`. Vor 31. Dezember 2021 (keine Pflicht) und
    für Tage vor 2000 (`Datum.toTag` zählt ab 2000) ist das Ergebnis `offen`. -/
def mitteilungRechtzeitig (verschiebung : Nat → Nat) (kenntlich mitteilung : Datum) : Wertung :=
  if Datum.lt kenntlich wohnungsStichtag || Datum.lt mitteilung ⟨2000, 1, 1⟩ then .offen
  else match mitteilungsEnde verschiebung kenntlich with
    | .am e => if mitteilung.toTag ≤ e then .ja else .nein
    | .offen f s =>
        if mitteilung.toTag ≤ f then .ja
        else if mitteilung.toTag ≤ s then .offen
        else .nein

/-- Die Lesart mit der Werktagsregel des § 33 Abs 2 AVG (eine Lesart: das Landesgesetz sagt nicht, ob und wie es verschiebt). -/
def mitteilungRechtzeitigWerktag (kenntlich mitteilung : Datum) : Wertung :=
  mitteilungRechtzeitig werktagAvg kenntlich mitteilung

/-- Lesart AVG: Kenntlichmachung am Donnerstag, 15. April 2027; der rechnerische Tag ist Samstag, 15. Mai 2027, und die Verschiebung
    geht über Sonntag und den Pfingstmontag (17. Mai 2027) auf Dienstag, 18. Mai. -/
example : mitteilungRechtzeitigWerktag ⟨2027, 4, 15⟩ ⟨2027, 5, 14⟩ = .ja := by decide

/-- Am Sonntag, 16. Mai 2027, und am Dienstag, 18. Mai 2027, ist die Mitteilung offen: Pfingstmontag (17. Mai) verschiebt auf den 18. Mai,
    die Lesart ohne Verschiebung wäre dagegen `nein`. -/
example : mitteilungRechtzeitigWerktag ⟨2027, 4, 15⟩ ⟨2027, 5, 16⟩ = .offen := by decide

example : mitteilungRechtzeitigWerktag ⟨2027, 4, 15⟩ ⟨2027, 5, 18⟩ = .offen := by decide

/-- Am 19. Mai 2027 ist die Mitteilung in jeder Lesart verspätet. -/
example : mitteilungRechtzeitigWerktag ⟨2027, 4, 15⟩ ⟨2027, 5, 19⟩ = .nein := by decide

/-- § 5 Abs 5: Der Beitrag für Herstellung und Anbringung eines Nummernschildes ist höchstens kostendeckend (Beträge in Cent). -/
def beitragHoechstens (kostenCent beitragCent : Nat) : Bool :=
  decide (beitragCent ≤ kostenCent)

example : beitragHoechstens 12000 12000 = true := by decide
example : beitragHoechstens 12000 12001 = false := by decide

/-- Die Tatbestände des § 9 Abs 1. Lit a: Straßentafeln und Nummernschilder beschädigen, unbefugt entfernen oder verstellen;
    lit b: Kenntlichmachung der Wohnung trotz Verordnung nach § 4 Abs 7 unterlassen; lit c: Mitteilung nach § 4 Abs 8 nicht
    rechtzeitig. -/
inductive Tat where
  /-- § 9 Abs 1 lit a. -/
  | straßentafelOderNummernschild
  /-- § 9 Abs 1 lit b. -/
  | wohnungNichtKenntlich
  /-- § 9 Abs 1 lit c. -/
  | mitteilungNicht

/-- § 9 Abs 1: Ist der Tatbestand der Tat zum Tatzeitpunkt erfüllt? `verordnung`: die Verordnung nach § 4 Abs 7 ist erlassen (Tatsache).
    `versaeumt`: die Mitteilungsfrist des § 4 Abs 8 ist versäumt (Wertung des Aufrufers). Vor 1. Mai 2017 ist das `offen`. -/
def strafbar (verordnung : Bool) (versaeumt : Wertung) (tatzeit : Datum) (tat : Tat) : Wertung :=
  if !Datum.le fassungAb2017 tatzeit then .offen
  else match tat with
    | .straßentafelOderNummernschild => .ja
    | .wohnungNichtKenntlich =>
        if verordnung && Datum.le wohnungsStichtag tatzeit then .ja else .nein
    | .mitteilungNicht =>
        if Datum.lt tatzeit wohnungsStichtag then .nein else versaeumt

/-- § 9 Abs 1: „mit einer Geldstrafe bis zu 720,- Euro“, Obergrenze in Cent (seit 1. Mai 2017 unverändert). -/
def strafObergrenzeCent : Nat := 72000

def strafeZulaessig (betragCent : Nat) : Bool :=
  decide (betragCent ≤ strafObergrenzeCent)

example : strafeZulaessig 72000 = true := by decide
example : strafeZulaessig 72001 = false := by decide

/-- Lit a gilt auch vor dem Stichtag der Wohnungsregeln (Lesart: Fassung ab 2017). -/
example : strafbar false .nein ⟨2018, 6, 1⟩ .straßentafelOderNummernschild = .ja := by decide

/-- Lit b vor dem 31. Dezember 2021: nicht strafbar, auch bei Verordnung (die Fassung 2017 bis 2021 hat keine lit b). -/
example : strafbar true .nein ⟨2020, 6, 1⟩ .wohnungNichtKenntlich = .nein := by decide

/-- Lit b nach dem Stichtag ohne Verordnung: nicht strafbar. -/
example : strafbar false .nein ⟨2023, 6, 1⟩ .wohnungNichtKenntlich = .nein := by decide

/-- Lit b nach dem Stichtag mit Verordnung: strafbar. -/
example : strafbar true .nein ⟨2023, 6, 1⟩ .wohnungNichtKenntlich = .ja := by decide

/-- Lit c nach dem Stichtag: die Versäumnis der Frist ist die Eingabe; ist sie offen, ist es offen. -/
example : strafbar false .offen ⟨2023, 6, 1⟩ .mitteilungNicht = .offen := by decide

/-- Vor 1. Mai 2017 ist nichts gelesen: `offen`, nicht `nein`. -/
example : strafbar true .nein ⟨2010, 6, 1⟩ .wohnungNichtKenntlich = .offen := by decide

/-- Grenzfall Stichtag: am 30. Dezember 2021 gibt es lit b noch nicht, am 31. Dezember 2021 schon. -/
example : strafbar true .nein ⟨2021, 12, 30⟩ .wohnungNichtKenntlich = .nein := by decide

example : strafbar true .nein ⟨2021, 12, 31⟩ .wohnungNichtKenntlich = .ja := by decide

/-- Grenzfall Fassung: am 30. April 2017 ist nichts gelesen, am 1. Mai 2017 gilt die Fassung `LTI40039733`. -/
example : strafbar false .nein ⟨2017, 4, 30⟩ .straßentafelOderNummernschild = .offen := by decide

example : strafbar false .nein ⟨2017, 5, 1⟩ .straßentafelOderNummernschild = .ja := by decide

end AustrianLawLean.TirolStrassenNum.Nummerierung
