import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NOeVKG.Teilzeit

/-!
# NÖ Mutterschutz-Landesgesetz: Nachtarbeit, Sonn- und Feiertage, Überstunden, Stillzeit (§§ 5 bis 8)

Keine Rechtsauskunft. Siehe README.

Annahme (§ 1, nicht geprüft): Die Bedienstete steht in einem Dienstverhältnis zum Land, zu einer Gemeinde oder einem
Gemeindeverband in Niederösterreich und ist nicht in einem Betrieb tätig; keine Ausnahme des § 1 Abs 3 greift.

Fassung: RIS, Landesrecht Niederösterreich, NÖ Mutterschutz-Landesgesetz, Gesetzesnummer 20000554, Abruf am 28. Dezember 2026,
Fassung am 29. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Dokumentnummern:
§ 5 (`LNO40003719`), § 6 (`LNO40057627`), § 7 (`LNO40003721`), § 8 (`LNO40003723`). § 6 gilt seit 18. August 2021, die
übrigen seit 1. Jänner 2015.

Zitate (Wortlaut der Fassung):
* **§ 5 Abs 1**: „Werdende und stillende Mütter dürfen – abgesehen von den durch die Abs. 2 und 3 zugelassenen Ausnahmen – in der Zeit
  von zwanzig bis sechs Uhr nicht beschäftigt werden.“
* **§ 7**: „Keinesfalls darf die tägliche Arbeitszeit neun Stunden, die wöchentliche Arbeitszeit 40 Stunden übersteigen.“
* **§ 8 Abs 1**: „Diese Freizeit hat an Tagen, an denen die Bedienstete mehr als viereinhalb Stunden arbeitet, fünfundvierzig Minuten
  zu betragen“

Uhrzeiten sind Minuten ab Mitternacht (0 bis 1439), Dauern Minuten. Die Funktionen prüfen nur, ob diese Bestimmungen
entgegenstehen; andere Verbote sind die Eingabe `andereVerbieten`.

Rechtsprechung: RIS-Abfragen am 30. Dezember 2026 nach ‚NÖ Mutterschutz-Landesgesetz‘ (VwGH) und ‚MSchLG‘ (VwGH, LVwG, VfGH) sowie
‚Mutterschutz-Landesgesetz‘ (LVwG): Die Treffer betreffen den Geltungsbereich (§ 1) und eine Regelung über den Rückersatz von
Ausbildungskosten, keine der hier gerechneten Bestimmungen. Der VfGH wurde nach dem vollen Titel nicht abgefragt.

## Geltungsbeginn

§§ 5, 7 und 8 stehen in der gerechneten Fassung seit 1. Jänner 2015, § 6 seit 18. August 2021. Die Vorfassung von § 6 bis 17. August 2021
(`LNO40003720`) kannte die Ausnahme des Abs 2 Z 3 (bisherige Sonn- und Feiertagsbeschäftigung) nicht. Sie ist nicht gerechnet; die Funktionen mit Datum geben davor `none`.

## Befunde

* **Nachtarbeit: Die Ausnahme für Theater und Pflege reicht nur bis 22 Uhr, nicht in die Frühstunden** (§ 5 Abs 2,
  `noemschlg_nachtarbeit_grenzen`).
* **Überstunden: Nie mehr als neun Stunden am Tag, auch wenn die Normalarbeitszeit länger ist** (§ 7, `ueberstunden_neun`).

## Nicht modelliert

* § 6 Abs 3 ist nur als Eingabe (`bewilligt`) geführt; das Ermessen der Landesregierung nicht.
* § 8 Abs 2 und 3 (Verdienstausfall, Anrechnung, Anordnungen der Landesregierung): keine Rechnung.
-/

-- Modultabelle: §§ 5 bis 8 NÖ MSchLG (Nachtarbeit, Sonn- und Feiertagsarbeit, Überstunden, Stillzeit), keine Entscheidung | `noemschlg_nachtarbeit_grenzen`, `ueberstunden_neun`

namespace AustrianLawLean.NoeMSchLG.Arbeitszeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.NOeVKG.Teilzeit (geltungsbeginnElternteil)

/-! ## Nachtarbeit (§ 5) -/

/-- Tatsachen zu § 5. -/
structure Nachtdienst where
  /-- § 5 Abs 1: werdende oder stillende Mutter. -/
  werdendOderStillend : Bool
  /-- § 5 Abs 2: Musikaufführung, Theatervorstellung, Filmaufnahme oder Krankenpflegepersonal. -/
  abs2Taetigkeit : Bool
  /-- § 5 Abs 2: ununterbrochene Ruhezeit im Anschluss, in Minuten. -/
  ruheDanach : Nat
  /-- § 5 Abs 3: Katastrophe oder Gefahr im Verzug. -/
  katastropheOderGefahr : Bool
  /-- § 5 Abs 3: kein anderer Bediensteter kann die erforderlichen Aufgaben wahrnehmen. -/
  keinAnderer : Bool
  /-- § 5 Abs 4: Nachtarbeit ist auf Grund anderer Vorschriften verboten. -/
  andereVerbieten : Wertung.Wertung

/-- Verbietet § 5 die Beschäftigung in der Minute `minute`? `nein` heißt nur, dass § 5 nicht entgegensteht. `none` für eine Minute
außerhalb eines Tages.

@key 20000554/p5@LNO40003719/abs1
@key 20000554/p5@LNO40003719/abs2
@key 20000554/p5@LNO40003719/abs3
@key 20000554/p5@LNO40003719/abs4 -/
def nachtarbeitVerboten (d : Nachtdienst) (minute : Nat) : Option Wertung.Wertung :=
  if 1440 ≤ minute then none
  else if !d.werdendOderStillend || (360 ≤ minute && minute < 1200) then some .nein
  else if (d.abs2Taetigkeit && 1200 ≤ minute && minute < 1320 && 660 ≤ d.ruheDanach)
      || (d.katastropheOderGefahr && d.keinAnderer) then some d.andereVerbieten
  else some .ja

/-- Krankenpflege mit elf Stunden Ruhe danach, keine Katastrophe, keine anderen Verbote. -/
def musterPflege : Nachtdienst := ⟨true, true, 660, false, false, .nein⟩

theorem noemschlg_nachtarbeit_grenzen :
    nachtarbeitVerboten musterPflege 1199 = some .nein ∧
    nachtarbeitVerboten musterPflege 1319 = some .nein ∧
    nachtarbeitVerboten musterPflege 1320 = some .ja ∧
    nachtarbeitVerboten musterPflege 359 = some .ja ∧
    nachtarbeitVerboten musterPflege 360 = some .nein ∧
    nachtarbeitVerboten { musterPflege with ruheDanach := 659 } 1200 = some .ja ∧
    nachtarbeitVerboten { musterPflege with abs2Taetigkeit := false } 1200 = some .ja ∧
    nachtarbeitVerboten { musterPflege with abs2Taetigkeit := false, katastropheOderGefahr := true, keinAnderer := true } 100 = some .nein ∧
    nachtarbeitVerboten { musterPflege with abs2Taetigkeit := false, katastropheOderGefahr := true } 100 = some .ja ∧
    nachtarbeitVerboten { musterPflege with andereVerbieten := .ja } 1200 = some .ja ∧
    nachtarbeitVerboten { musterPflege with werdendOderStillend := false } 100 = some .nein ∧
    nachtarbeitVerboten musterPflege 1440 = none := by decide +kernel

/-! ## Sonn- und Feiertagsarbeit (§ 6) -/

/-- Tatsachen zu § 6. -/
structure Sonntagsdienst where
  werdendOderStillend : Bool
  sonnOderFeiertag : Bool
  /-- § 6 Abs 2 Z 1: eine der genannten Tätigkeiten oder eine Dienststelle mit ständigem Turnus- oder Wechseldienst. -/
  abs2Z1 : Bool
  /-- § 6 Abs 2 Z 2: Katastrophe oder Gefahr im Verzug. -/
  katastropheOderGefahr : Bool
  keinAnderer : Bool
  /-- § 6 Abs 2 Z 3: vor der Meldung der Schwangerschaft ausschließlich sonn- oder feiertags beschäftigt, und die Arbeit bleibt
  im bisherigen Ausmaß. -/
  nurSonnUndFeiertagImBisherigenAusmass : Bool
  /-- § 6 Abs 3: Ausnahme der Landesregierung im Einzelfall. -/
  bewilligt : Bool
  /-- § 6 Abs 5: auf Grund anderer Vorschriften verboten. -/
  andereVerbieten : Wertung.Wertung

/-- Verbietet § 6 die Beschäftigung am Tag `tag`? `none` vor dem 18. August 2021.

@key 20000554/p6@LNO40057627/abs1
@key 20000554/p6@LNO40057627/abs2
@key 20000554/p6@LNO40057627/abs3
@key 20000554/p6@LNO40057627/abs5 -/
def sonntagsarbeitVerboten (d : Sonntagsdienst) (tag : Datum) : Option Wertung.Wertung :=
  if Datum.lt tag geltungsbeginnElternteil then none
  else if !d.werdendOderStillend || !d.sonnOderFeiertag then some .nein
  else if d.abs2Z1 || (d.katastropheOderGefahr && d.keinAnderer) || d.nurSonnUndFeiertagImBisherigenAusmass || d.bewilligt then
    some d.andereVerbieten
  else some .ja

/-- Sonntag, keine Ausnahme. -/
def musterSonntag : Sonntagsdienst := ⟨true, true, false, false, false, false, false, .nein⟩

theorem sonntagsarbeit_ausnahmen :
    sonntagsarbeitVerboten musterSonntag ⟨2027, 3, 7⟩ = some .ja ∧
    sonntagsarbeitVerboten { musterSonntag with abs2Z1 := true } ⟨2027, 3, 7⟩ = some .nein ∧
    sonntagsarbeitVerboten { musterSonntag with nurSonnUndFeiertagImBisherigenAusmass := true } ⟨2027, 3, 7⟩ = some .nein ∧
    sonntagsarbeitVerboten { musterSonntag with bewilligt := true } ⟨2027, 3, 7⟩ = some .nein ∧
    sonntagsarbeitVerboten { musterSonntag with katastropheOderGefahr := true, keinAnderer := true } ⟨2027, 3, 7⟩ = some .nein ∧
    sonntagsarbeitVerboten { musterSonntag with katastropheOderGefahr := true } ⟨2027, 3, 7⟩ = some .ja ∧
    sonntagsarbeitVerboten { musterSonntag with abs2Z1 := true, andereVerbieten := .offen } ⟨2027, 3, 7⟩ = some .offen ∧
    sonntagsarbeitVerboten { musterSonntag with sonnOderFeiertag := false } ⟨2027, 3, 8⟩ = some .nein ∧
    sonntagsarbeitVerboten musterSonntag ⟨2021, 8, 17⟩ = none := by decide +kernel

/-- § 6 Abs 4 Satz 1: Ununterbrochene Ruhezeit in Minuten in der Folgewoche: nach Sonntagsarbeit mindestens 36 Stunden
(Wochenruhe), nach Feiertagsarbeit mindestens 24 Stunden im Anschluss an eine Nachtruhe. Fiel die Arbeit auf einen Feiertag,
der zugleich ein Sonntag ist, gelten die 36 Stunden (`warSonntag`); sonst ist die Arbeit Feiertagsarbeit.

@key 20000554/p6@LNO40057627/abs4 -/
def mindestruheNachArbeit (warSonntag : Bool) : Nat := if warSonntag then 2160 else 1440

/-- § 6 Abs 4: Die Ruhezeit reicht, wenn sie lang genug ist, einen ganzen Wochentag einschließt und bei Feiertagsarbeit an eine
Nachtruhe anschließt. Annahme: Gemeint ist die Ruhe in der Kalenderwoche nach der Arbeit; `minuten` misst nur diese. Wurde weder
an einem Sonntag noch an einem Feiertag gearbeitet, gibt es diesen Anspruch nicht: `none`.

@key 20000554/p6@LNO40057627/abs4 -/
def ruheErfuellt (warSonntag warFeiertag : Bool) (minuten : Nat) (ganzerWochentag nachNachtruhe : Bool) : Option Bool :=
  if !warSonntag && !warFeiertag then none
  else some (decide (mindestruheNachArbeit warSonntag ≤ minuten) && ganzerWochentag && (!warFeiertag || nachNachtruhe))

example : ruheErfuellt true false 2160 true false = some true ∧ ruheErfuellt true false 2159 true true = some false ∧
    ruheErfuellt false true 1440 true true = some true ∧ ruheErfuellt false true 1440 true false = some false ∧
    ruheErfuellt true false 2160 false true = some false ∧ ruheErfuellt true true 1440 true true = some false ∧
    ruheErfuellt true true 2160 true true = some true ∧ ruheErfuellt false false 1000 true true = none := by decide +kernel

/-! ## Überstunden (§ 7) -/

/-- § 7: Verboten ist, wer über die gesetzliche oder kollektivvertragliche tägliche Normalarbeitszeit (`normalTag`) hinaus, mehr als
neun Stunden am Tag oder mehr als 40 Stunden in der Woche beschäftigt wird. `nein` heißt nur, dass § 7 nicht entgegensteht.

@key 20000554/p7@LNO40003721 -/
def arbeitszeitVerboten (werdendOderStillend : Bool) (normalTag tagesMinuten wochenMinuten : Nat) : Bool :=
  werdendOderStillend && (decide (normalTag < tagesMinuten) || decide (540 < tagesMinuten) || decide (2400 < wochenMinuten))

/-- Auch bei einer längeren Normalarbeitszeit gilt die Grenze von neun Stunden. -/
theorem ueberstunden_neun (normal woche : Nat) : arbeitszeitVerboten true normal 541 woche = true := by
  simp [arbeitszeitVerboten]

example : arbeitszeitVerboten true 600 540 2400 = false ∧ arbeitszeitVerboten true 600 541 2400 = true ∧
    arbeitszeitVerboten true 480 481 2400 = true ∧ arbeitszeitVerboten true 480 480 2401 = true ∧
    arbeitszeitVerboten false 480 600 3000 = false := by decide +kernel

/-! ## Stillzeit (§ 8 Abs 1)

@nicht-modelliert 20000554/p8@LNO40003723/abs2: kein Verdienstausfall, nicht vor- oder nacharbeiten, nicht auf Pausen anrechnen; Besoldung.
@nicht-modelliert 20000554/p8@LNO40003723/abs3: Anordnungen der Landesregierung im Einzelfall, Ermessen.
-/

/-- § 8 Abs 1: Stillzeit in Minuten an einem Arbeitstag, wenn die Mutter sie verlangt: mehr als viereinhalb Stunden Arbeit 45,
ab acht Stunden 90 (zweimal 45 oder, ohne Stillgelegenheit in der Nähe, einmal 90). Bis viereinhalb Stunden sagt der Satz keine
Dauer (`none`). Ohne Verlangen 0.

@key 20000554/p8@LNO40003723/abs1 -/
def stillzeitMinuten (verlangt : Bool) (arbeitsMinuten : Nat) : Option Nat :=
  if !verlangt then some 0
  else if 480 ≤ arbeitsMinuten then some 90
  else if 270 < arbeitsMinuten then some 45
  else none

/-- § 8 Abs 1: Eine einzige Stillzeit von 90 Minuten nur ab acht Stunden, wenn keine Stillgelegenheit in der Nähe ist. -/
def eineStillzeitVonNeunzig (arbeitsMinuten : Nat) (stillgelegenheitNah : Bool) : Bool :=
  decide (480 ≤ arbeitsMinuten) && !stillgelegenheitNah

example : stillzeitMinuten true 270 = none ∧ stillzeitMinuten true 271 = some 45 ∧ stillzeitMinuten true 479 = some 45 ∧
    stillzeitMinuten true 480 = some 90 ∧ stillzeitMinuten false 480 = some 0 := by decide +kernel

example : eineStillzeitVonNeunzig 480 false = true ∧ eineStillzeitVonNeunzig 480 true = false ∧
    eineStillzeitVonNeunzig 479 false = false := by decide +kernel

end AustrianLawLean.NoeMSchLG.Arbeitszeit
