import AustrianLawLean.HGG.Bezuege
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Fristende

/-!
# Heeresgebühren: Einsatzmonatsgeld, Besoldung länger dienender Soldaten, Milizprämie und Milizausbildungsvergütung (§§ 3, 6, 9a, 9b HGG 2001)

Fassung: RIS, Gesamtfassung zum 24. Dezember 2026, CC BY 4.0. Heeresgebührengesetz 2001 (HGG 2001), BGBl. I Nr. 31/2001,
Gesetzesnummer `20001214`: § 3 (`NOR40249191`), § 6 (`NOR40235225`), § 9a (`NOR40235226`), § 9b (`NOR40262489`), § 61
(`NOR40262487`). Beträge: BGBl. II Nr. 220/2026 (Gesetzesnummer `20013253`, § 1, ab 1. 7. 2026).

## Geltungsbeginn

Nach § 60: § 3 Abs 2 in der Gestalt der Tabelle seit 1. 8. 2021 (Abs 2v, BGBl. I Nr. 126/2021; Abs 2w änderte 2023 nur
die Zitierung), § 6 Abs 1, 1a, 1b und 4 seit 1. 1. 2011 (Abs 2l), § 9a seit 1. 8. 2021 (Abs 2v), § 9b seit 1. 9. 2024
(Abs 2x, BGBl. I Nr. 77/2024). Für frühere Tage geben die Funktionen zu §§ 3, 6 und 9a
(`einsatzmonatsgeld`, `monatspraemie`, `ausbildungspraemie`, `journaldienstverguetung`, `erstattung`, `milizpraemie`)
`.fruehereFassung` zurück. § 9b gab es vorher nicht: `anspruch` antwortet für Anträge vor dem 1. 9. 2024 `.nein`
(`anspruch_inkrafttreten_grenze`); `verguetung` ergibt dann 0, weil noch keine Übungstage ab diesem Tag geleistet sind.
`anspruchOffen` prüft nur das Ende des Anspruchs und führt keinen Stichtag.

Zitate:
* **§ 3 Abs 2 (erster Satz und letzter Satz):** „Für die Kalendermonate, in denen Anspruchsberechtigte, die nicht den
  Grundwehrdienst leisten, zu einem Einsatz nach § 2 Abs. 1 lit. a bis c WG 2001 herangezogen werden, gebührt an Stelle des
  Monatsgeldes nach Abs. 1 das Einsatzmonatsgeld.“ „Als Beginn der unmittelbaren Vorbereitung eines Einsatzes gilt die
  Alarmierung zur sofortigen Herstellung der Bereitschaft der Truppe zum Einsatz.“
* **§ 6 Abs 4 Einleitung:** „Endet der Ausbildungsdienst eines Wehrpflichtigen vor Ablauf des zwölften Monats dieser
  Wehrdienstleistung vorzeitig, so gilt Folgendes:“
* **§ 9a letzter Satz:** „Eine Milizprämie gebührt nicht während der Heranziehung zu einem Einsatz nach § 2 Abs. 1 lit. a
  bis c WG 2001 oder der unmittelbaren Vorbereitung eines solchen Einsatzes.“
* **§ 9b (Sätze 4 und 5):** „Die Milizausbildungsvergütung ist spätestens innerhalb von sechs Monaten nach Abschluss der
  jeweiligen zivilen Ausbildungs-, Fortbildungs- oder Umschulungsmaßnahme zu beantragen. Der Anspruch auf eine
  Milizausbildungsvergütung endet mit Ablauf des vierten Jahres nach dem letzten Tag der jeweiligen Heranziehbarkeit zu
  Milizübungen.“
* **§ 61 Abs 20:** „Die Milizausbildungsvergütung nach § 9b gebührt für Milizübungen, die ab 1. Jänner 2020 geleistet
  wurden, sofern nach dem Inkrafttreten dieses Bundesgesetzes Milizübungen in der Dauer von mindestens fünf Tagen
  geleisteten wurden.“

Lesarten:
1. Beträge sind der Hundertsatz vom Bezugsansatz, kaufmännisch auf Cent gerundet (§ 54 Abs 3); bei der halben Höhe in der
   Vorbereitung wird der gerundete Einsatzbetrag halbiert und wieder gerundet.
2. § 6 Abs 4 Z 1: „für jede vollständig angefallene Monatsprämie“ wird je Prämie gerundet; der „fiktive Betrag nach Z 1“ der
   Z 2 ist die Rechnung der Z 1 über die angefallenen Prämien der ersten sechs Monate.
3. Der Ablauf des n-ten Monats ist der Tag vor dem gleichbezifferten Tag n Monate nach Dienstbeginn (§ 902 ABGB).
4. § 9b: Der Tagessatz wird auf Cent gerundet, dann mit den Tagen vervielfacht, höchstens die Kosten.
5. § 61 Abs 20: „nach dem Inkrafttreten dieses Bundesgesetzes“ meint BGBl. I Nr. 77/2024, also ab 1. 9. 2024.
6. § 61 Abs 20: Die Tage einer Übung zählen einzeln nach ihrem Datum (Übungstage aufeinanderfolgend).
7. § 9b: „geleistet“ sind von einer Übung die Tage bis einschließlich des Antragstags; ob der Antragstag selbst schon zählt,
   sagt der Text nicht.
8. Ein Monatsablauf, dessen Tag im Zielmonat fehlt, fällt auf dessen letzten Tag.
9. § 61 Abs 20: Die fünf Tage dürfen aus mehreren Übungen zusammenkommen; der Text („Milizübungen in der Dauer von mindestens
   fünf Tagen“) ließe sich auch so lesen, dass eine einzelne Übung fünf Tage dauern muss (`fuenf_tage_lesarten`).

## Rechtsprechung

Abgefragt auf der RIS-Webseite (24. 12. 2026): VwGH, Norm HGG 2001 § 6 (11 Treffer, fünf Geschäftszahlen), § 9a (0 Treffer).

* **VwGH 20. 5. 2008, 2006/11/0124** (ECLI:AT:VWGH:2008:2006110124.X01): »Weder nach § 6 Abs. 4 HGG 2001 noch nach § 6 Abs. 5
  HGG 2001 kommt es auf den guten Glauben des Betreffenden bei Empfangnahme der Bezüge an.« **Rechtsprechungssatz**:
  Der Rechtssatz erging zu § 6 idF BGBl. I Nr. 58/2005.
  `erstattung` hat keine Eingabe zum guten Glauben, anders als `HGG.Verjaehrung.ersatzpflichtig` (§ 55 Abs 1).

## Befunde

* Die Verordnung 2026 rechnet die neuen Hundertsätze exakt nach (`verordnung_2026_nachgerechnet`).
* Je Monatsprämie wird nie mehr erstattet, als sie betrug (`erstattung_kleiner_als_praemien`); wer mit Ablauf des zwölften Monats ausscheidet, erstattet nichts, einen Tag davor noch 14 vH
  des fiktiven Betrags (`zwoelfter_monat_grenze`).
* Einsatzmonatsgeld: Offiziere vor Unteroffizieren vor Rekruten und Chargen, lit. a nie weniger als lit. b und c
  (`einsatzsatz_ordnung`).
* **Zum „Inkrafttreten“ in § 61 Abs 20** (`inkrafttreten_lesarten`): Meint der Satz das Stammgesetz von 2001 statt die Novelle,
  zählen Übungen ab 2020 auch ohne fünf Tage seit September 2024.

## Nicht modelliert

* Ob ein Einsatz unter lit. a, b oder c fällt, wann eine Truppe alarmiert wurde und welche Dienstgradgruppe jemand hat: Eingaben.
* Ob bereits vergütete Übungstage (§ 9b) bei einer weiteren Maßnahme noch einmal zählen, sagt der Text nicht; die
  Funktion rechnet eine Maßnahme.
* § 6 Abs 4 Z 1 bei Dienstbeginn während eines Kalendermonats: Dann können zwei Teilprämien anfallen; `erstattung` nimmt nur
  eine Teilprämie entgegen.
* § 6 Abs 4 setzt Wehrpflichtige voraus; ob jemand wehrpflichtig ist, prüft das Modell nicht.
* Der Aufschubpräsenzdienst nach § 52 (`HGG.Pflichten.aufschub`); was für ihn statt „Grundwehrdienst“ gilt: Die Eingabe `grundwehrdiener` des
  Einsatzmonatsgeldes entscheidet der Aufrufer.
* Die Fahrt-, Sach- und Gesundheitsleistungen (§§ 8a, 10, 12 bis 15, 17 bis 21) stehen in `HGG.Sachleistungen` und `HGG.Gesundheit`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 Abs 2, 6, 9a, 9b, 61 Abs 20 HGG 2001 | `verordnung_2026_nachgerechnet`, `zwoelfter_monat_grenze`, `milizuebung_fuenf_tage_grenze`

namespace AustrianLawLean.HGG.Besoldung

open Grundlagen Grundlagen.Datum Grundlagen.Wertung Grundlagen.Fristende
open GehG.Bezuege (rundeKaufm)
open HGG.Bezuege (betrag anteil)

/-- Ergebnis einer Bezugsrechnung: ein Betrag in Cent, kein Anspruch nach dem Wortlaut, oder ein Tag vor der modellierten
    Fassung. -/
inductive Leistung where
  | betrag (cent : Nat)
  | kein
  | fruehereFassung
  deriving DecidableEq, Repr

/-! ## § 3 Abs 2: Einsatzmonatsgeld -/

/-- § 9a und § 3 Abs 2: die drei Dienstgradgruppen. -/
inductive Gruppe where
  | rekrutenChargen
  | unteroffiziere
  | offiziere
  deriving DecidableEq, Repr

/-- § 2 Abs 1 WG 2001: lit. a oder lit. b und c. -/
inductive Einsatzart where
  | litA
  | litBC
  deriving DecidableEq, Repr

/-- Die Heranziehung selbst oder die unmittelbare Vorbereitung. -/
inductive Phase where
  | einsatz
  | vorbereitung
  deriving DecidableEq, Repr

/-- § 3 Abs 2: Hundertsätze (in Hundertstel vH).
    @key 20001214/p3/abs2
    @nicht-modelliert 20001214/p3/abs1: das Monatsgeld für jeden Kalendermonat steht in `HGG.Bezuege`.
    @nicht-modelliert 20001214/p61/t1: nur Anmerkungen über aufgehobene Absätze.
    @nicht-modelliert 20001214/p61/abs5: ärztliche Behandlung durch Dentisten, eine Gesundheitsleistung; diese sind nicht Teil dieses Moduls.
    @nicht-modelliert 20001214/p61/abs17: Weitergeltung alter Fassungen für ehemalige Zeitsoldaten; die frühere Fassung ist nicht gelesen.
    @nicht-modelliert 20001214/p61/abs18: keine rückwirkende Freiwilligenprämie; die Prämie steht in `HGG.Bezuege`, dessen Beispiele nach dem 1. 1. 2023 liegen.
    @nicht-modelliert 20001214/p61/abs19: zeitliche Anwendung zur Kaderausbildungsprämie; die Prämie steht in `HGG.Bezuege`, dessen Beispiele nach dem 1. 1. 2023 liegen. -/
def einsatzSatz : Einsatzart → Gruppe → Nat
  | .litA, .rekrutenChargen => 7374
  | .litA, .unteroffiziere => 8924
  | .litA, .offiziere => 10992
  | .litBC, .rekrutenChargen => 6806
  | .litBC, .unteroffiziere => 8098
  | .litBC, .offiziere => 9958

/-- Beginn der Tabelle des § 3 Abs 2 (§ 60 Abs 2v). -/
def beginnEinsatzmonatsgeld : Datum := ⟨2021, 8, 1⟩

/-- § 3 Abs 2: Einsatzmonatsgeld eines Kalendermonats an Stelle des Monatsgeldes; `r` ist der Bezugsansatz. Grundwehrdiener
    sind ausgenommen (für sie gilt § 5 Abs 1 Z 2).
    @key 20001214/p3/abs2 -/
def einsatzmonatsgeld (stichtag : Datum) (grundwehrdiener : Bool) (a : Einsatzart) (g : Gruppe) (p : Phase) (r : Nat) :
    Leistung :=
  if lt stichtag beginnEinsatzmonatsgeld then .fruehereFassung
  else if grundwehrdiener then .kein
  else match p with
    | .einsatz => .betrag (betrag (einsatzSatz a g) r)
    | .vorbereitung => .betrag (rundeKaufm (betrag (einsatzSatz a g) r) 2)

/-- Die Reihenfolge der Sätze: Offiziere vor Unteroffizieren vor Rekruten und Chargen, lit. a nie weniger als lit. b und c.
    @key 20001214/p3/abs2 -/
theorem einsatzsatz_ordnung (a : Einsatzart) (g : Gruppe) :
    einsatzSatz a .rekrutenChargen < einsatzSatz a .unteroffiziere ∧
    einsatzSatz a .unteroffiziere < einsatzSatz a .offiziere ∧
    einsatzSatz .litBC g < einsatzSatz .litA g := by
  cases a <;> cases g <;> decide

example : einsatzSatz .litA .rekrutenChargen < einsatzSatz .litA .unteroffiziere :=
  (einsatzsatz_ordnung .litA .rekrutenChargen).1

/-- Grenze des Geltungsbeginns: am 31. 7. 2021 frühere Fassung, am 1. 8. 2021 die Tabelle; Grundwehrdiener nie. -/
theorem einsatzmonatsgeld_grenzen :
    einsatzmonatsgeld ⟨2021, 7, 31⟩ false .litA .offiziere .einsatz 352235 = .fruehereFassung ∧
    einsatzmonatsgeld ⟨2021, 8, 1⟩ false .litA .offiziere .einsatz 352235 = .betrag 387177 ∧
    einsatzmonatsgeld ⟨2026, 7, 1⟩ true .litA .offiziere .einsatz 352235 = .kein ∧
    einsatzmonatsgeld ⟨2026, 7, 1⟩ false .litA .rekrutenChargen .vorbereitung 352235 = .betrag 129869 := by decide

/-! ## § 6: Monatsprämie, Ausbildungsprämie, Journaldienstvergütung -/

/-- § 6 Abs 1: wer länger dient. `monat` ist die Ordnungszahl des Monats der Wehrdienstleistung (ab 1). -/
inductive Status where
  | ausbildungsdienst (monat : Nat)
  | zeitsoldat
  deriving DecidableEq, Repr

/-- § 6 Abs 1: Hundertsatz der Monatsprämie.
    @key 20001214/p6/abs1 -/
def praemienSatz : Status → Nat
  | .ausbildungsdienst m => if m ≤ 12 then 3299 else 4823
  | .zeitsoldat => 3299

/-- Beginn der Fassung des § 6 Abs 1, 1a, 1b und 4 (§ 60 Abs 2l). -/
def beginnPraemien : Datum := ⟨2011, 1, 1⟩

/-- § 6 Abs 1: Monatsprämie.
    @key 20001214/p6/abs1 -/
def monatspraemie (stichtag : Datum) (s : Status) (r : Nat) : Leistung :=
  if lt stichtag beginnPraemien then .fruehereFassung else .betrag (betrag (praemienSatz s) r)

/-- § 6 Abs 1a: Art der Ausbildung im Ausbildungsdienst. -/
inductive Ausbildung where
  | truppenoffizier
  | unteroffizier
  | andere
  deriving DecidableEq, Repr

/-- § 6 Abs 1a: Ausbildungsprämie je Kalendermonat, nur im Ausbildungsdienst ab dem 13. Monat.
    @key 20001214/p6/abs1a -/
def ausbildungspraemie (stichtag : Datum) (s : Status) (a : Ausbildung) (r : Nat) : Leistung :=
  if lt stichtag beginnPraemien then .fruehereFassung
  else match s, a with
    | .zeitsoldat, _ => .kein
    | .ausbildungsdienst m, a =>
      if m ≤ 12 then .kein
      else match a with
        | .truppenoffizier => .betrag (betrag 1260 r)
        | .unteroffizier => .betrag (betrag 436 r)
        | .andere => .kein

/-- Ein Tag, der Sonntag oder gesetzlicher Feiertag ist (§ 7 Abs 2 ARG; der Karfreitag zählt nicht). -/
def sonnOderFeiertag (d : Datum) : Bool := wochentag d == 6 || ARG.Feiertage.istFeiertag d

/-- § 6 Abs 1b: Journaldienstvergütung je Journaldienst, Beginn und Ende als Tage. Z 2 gilt, wenn er an einem Sonn- oder Feiertag
    beginnt oder endet, sonst Z 1.
    @key 20001214/p6/abs1b -/
def journaldienstverguetung (s : Status) (beginn ende : Datum) (r : Nat) : Leistung :=
  if lt beginn beginnPraemien then .fruehereFassung
  else match s with
    | .zeitsoldat => .kein
    | .ausbildungsdienst m =>
      if m ≤ 12 then .kein
      else if sonnOderFeiertag beginn || sonnOderFeiertag ende then .betrag (betrag 1152 r)
      else .betrag (betrag 576 r)

/-- § 6 Abs 1b: vom Samstag 9. 1. auf Sonntag 10. 1. 2027 der doppelte Satz, vom Freitag 8. 1. auf Samstag 9. 1. der einfache;
    am Feiertag 6. 1. 2027 der doppelte; im zwölften Monat nichts. -/
theorem journaldienst_beispiele :
    journaldienstverguetung (.ausbildungsdienst 13) ⟨2027, 1, 9⟩ ⟨2027, 1, 10⟩ 352235 = .betrag 40577 ∧
    journaldienstverguetung (.ausbildungsdienst 13) ⟨2027, 1, 8⟩ ⟨2027, 1, 9⟩ 352235 = .betrag 20289 ∧
    journaldienstverguetung (.ausbildungsdienst 13) ⟨2027, 1, 5⟩ ⟨2027, 1, 6⟩ 352235 = .betrag 40577 ∧
    journaldienstverguetung (.ausbildungsdienst 12) ⟨2027, 1, 9⟩ ⟨2027, 1, 10⟩ 352235 = .kein := by decide

/-! ## § 6 Abs 4 und 5: Erstattung bei vorzeitigem Ende des Ausbildungsdienstes -/

/-- Ablauf des `n`-ten Monats der Wehrdienstleistung (Lesart 3). -/
def ablauf (beginn : Datum) (n : Nat) : Datum :=
  let z := plusMonate beginn n
  if z.tag < beginn.tag then z else vortag z

/-- § 6 Abs 5: die Ausnahmen. -/
inductive Grund where
  | dienstunfaehigkeit
  | geburt
  | anschlussDienstverhaeltnis
  | sonstig
  deriving DecidableEq, Repr

/-- § 6 Abs 4 Z 2: Faktor (in Hundertstel) nach dem Ende `ende`; `100` ist der Fall der Z 1 (vor Ablauf des sechsten Monats),
    `none` kein Fall des Abs 4 (nicht vor Ablauf des zwölften Monats).
    @key 20001214/p6/abs4/z2 -/
def faktor (beginn ende : Datum) : Option Nat :=
  if lt ende (ablauf beginn 6) then some 100
  else if le ende (ablauf beginn 7) then some 86
  else if le ende (ablauf beginn 8) then some 71
  else if le ende (ablauf beginn 9) then some 57
  else if le ende (ablauf beginn 10) then some 42
  else if le ende (ablauf beginn 11) then some 29
  else if lt ende (ablauf beginn 12) then some 14
  else none

/-- § 6 Abs 4 Z 1: eine vollständig angefallene Monatsprämie von 28,58 vH.
    @key 20001214/p6/abs4/z1 -/
def rueckSatzJePraemie (r : Nat) : Nat := betrag 2858 r

/-- § 6 Abs 4 und 5: Erstattungsbetrag. `volle` sind die vollständig angefallenen
    Monatsprämien (höchstens sechs zählen), `teilTage` von `monatsTage` die angefallene Teilprämie, solange weniger als sechs voll
    sind; der Faktor des `ende` gilt für diesen Betrag (Lesart 2). `.kein`: Ausnahme des Abs 5 oder kein Fall des Abs 4. Der Betrag ist wie ein Übergenuss
    hereinzubringen (§ 6 Abs 4 Z 3).
    @key 20001214/p6/abs4
    @key 20001214/p6/abs5 -/
def erstattung (beginn ende : Datum) (grund : Grund) (volle teilTage monatsTage r : Nat) : Leistung :=
  if lt beginn beginnPraemien then .fruehereFassung
  else if grund ≠ .sonstig then .kein
  else match faktor beginn ende with
    | none => .kein
    | some f =>
      let nachZ1 := min volle 6 * rueckSatzJePraemie r +
        if volle < 6 then anteil (rueckSatzJePraemie r) teilTage monatsTage else 0
      .betrag (rundeKaufm (nachZ1 * f) 100)

/-- § 6 Abs 4: Beginn 1. 3. 2027. Der sechste Monat läuft am 31. 8. 2027 ab: Ende am 30. 8. ist Z 1, Ende am 31. 8. fällt
    unter „bis zum Ablauf des 7. Monates“ (86 vH). Der zwölfte Monat läuft am 29. 2. 2028 ab: am 28. 2. noch 14 vH, am
    29. 2. kein Fall.
    @key 20001214/p6/abs4 -/
theorem zwoelfter_monat_grenze :
    faktor ⟨2027, 3, 1⟩ ⟨2027, 8, 30⟩ = some 100 ∧ faktor ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ = some 86 ∧
    faktor ⟨2027, 3, 1⟩ ⟨2027, 9, 30⟩ = some 86 ∧ faktor ⟨2027, 3, 1⟩ ⟨2027, 10, 1⟩ = some 71 ∧
    faktor ⟨2027, 3, 1⟩ ⟨2028, 2, 28⟩ = some 14 ∧ faktor ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ = none := by decide

/-- § 6 Abs 4: Beginn am 31. 8. 2027: der sechste Monat läuft am 29. 2. 2028 ab. -/
theorem ablauf_monatsende : ablauf ⟨2027, 8, 31⟩ 6 = ⟨2028, 2, 29⟩ ∧ faktor ⟨2027, 8, 31⟩ ⟨2028, 2, 28⟩ = some 100 := by decide

/-- § 6 Abs 4 und 5 an Zahlen (Bezugsansatz 2026): nach drei vollen Prämien und 15 von 30 Tagen; im neunten Monat 57 vH von
    sechs Prämien; bei Geburt nichts. -/
theorem hgg_erstattung_beispiele :
    erstattung ⟨2027, 3, 1⟩ ⟨2027, 6, 15⟩ .sonstig 3 15 30 352235 = .betrag 352342 ∧
    erstattung ⟨2027, 3, 1⟩ ⟨2027, 11, 15⟩ .sonstig 6 0 30 352235 = .betrag 344288 ∧
    erstattung ⟨2027, 3, 1⟩ ⟨2027, 11, 15⟩ .geburt 6 0 30 352235 = .kein := by decide

/-- Die Erstattung je Monatsprämie (28,58 vH) ist nie größer als die Prämie (32,99 vH), bei jedem Bezugsansatz. -/
theorem erstattung_kleiner_als_praemien (r : Nat) :
    rueckSatzJePraemie r ≤ betrag (praemienSatz (.ausbildungsdienst 1)) r := by
  unfold rueckSatzJePraemie betrag praemienSatz rundeKaufm
  exact Nat.div_le_div_right (by simp; omega)

example : rueckSatzJePraemie 36000 ≤ betrag (praemienSatz (.ausbildungsdienst 1)) 36000 :=
  erstattung_kleiner_als_praemien 36000

/-! ## § 9a: Milizprämie -/

/-- § 9a: Hundertsatz der Milizprämie eines Kalendermonats.
    @key 20001214/p9a -/
def milizSatz : Gruppe → Nat
  | .rekrutenChargen => 1434
  | .unteroffiziere => 1836
  | .offiziere => 2366

/-- § 9a: Milizprämie für `tage` von `monatsTage` eines Monats (§ 54 Abs 2). `imEinsatz`: Heranziehung zu einem Einsatz
    nach § 2 Abs 1 lit. a bis c WG 2001 oder dessen unmittelbare Vorbereitung.
    @key 20001214/p9a -/
def milizpraemie (stichtag : Datum) (g : Gruppe) (imEinsatz : Bool) (tage monatsTage r : Nat) : Leistung :=
  if lt stichtag ⟨2021, 8, 1⟩ then .fruehereFassung
  else if imEinsatz then .kein
  else .betrag (anteil (betrag (milizSatz g) r) tage monatsTage)

/-- Verordnung BGBl. II Nr. 220/2026: Die Hundertsätze der §§ 3 Abs 2, 6, 9a ergeben die festgestellten Beträge
    (Einsatzmonatsgeld, Monats- und Ausbildungsprämie, Milizprämie). -/
theorem verordnung_2026_nachgerechnet :
    betrag (einsatzSatz .litA .rekrutenChargen) 352235 = 259738 ∧ betrag (einsatzSatz .litA .offiziere) 352235 = 387177 ∧ betrag (einsatzSatz .litA .unteroffiziere) 352235 = 314335 ∧
    betrag (einsatzSatz .litBC .rekrutenChargen) 352235 = 239731 ∧ betrag (einsatzSatz .litBC .unteroffiziere) 352235 = 285240 ∧
    betrag (einsatzSatz .litBC .offiziere) 352235 = 350756 ∧
    betrag (praemienSatz .zeitsoldat) 352235 = 116202 ∧ betrag (praemienSatz (.ausbildungsdienst 13)) 352235 = 169883 ∧
    betrag 1260 352235 = 44382 ∧ betrag 436 352235 = 15357 ∧
    betrag (milizSatz .rekrutenChargen) 352235 = 50510 ∧ betrag (milizSatz .unteroffiziere) 352235 = 64670 ∧
    betrag (milizSatz .offiziere) 352235 = 83339 := by decide

/-! ## § 9b mit § 61 Abs 20: Milizausbildungsvergütung -/

/-- Eine geleistete Milizübung: erster Tag und Zahl der Tage. -/
structure Uebung where
  beginn : Datum
  tage : Nat
  deriving DecidableEq, Repr

/-- Tage einer Übung, die am oder nach `ab` liegen (Übungstage aufeinanderfolgend, Lesart 6). -/
def tageAb (ab : Datum) (u : Uebung) : Nat :=
  if le ab u.beginn then u.tage
  else if lt u.beginn ⟨2000, 1, 1⟩ then 0
  else u.beginn.toTag + u.tage - ab.toTag |> min u.tage

/-- § 61 Abs 20: Tage ab 1. 1. 2020, die für die Vergütung zählen; sie zählen nur, wenn ab 1. 9. 2024 Übungstage von
    zusammen mindestens fünf geleistet wurden (Lesarten 5 und 9).
    @key 20001214/p61/abs20 -/
def anrechenbareTage (uebungen : List Uebung) : Nat :=
  if (uebungen.map (tageAb ⟨2024, 9, 1⟩)).sum < 5 then 0 else (uebungen.map (tageAb ⟨2020, 1, 1⟩)).sum

/-- § 9b Satz 2 („einer geleisteten Milizübung“) und § 61 Abs 20: Von einer Übung zählen nur die Tage bis einschließlich
    `antrag` als geleistet (Lesart 7).
    @key 20001214/p9b/t1/satz2 -/
def geleistetBis (antrag : Datum) (u : Uebung) : Uebung :=
  if lt antrag u.beginn then { u with tage := 0 }
  else if lt u.beginn ⟨2000, 1, 1⟩ then u
  else { u with tage := min u.tage (antrag.toTag + 1 - u.beginn.toTag) }

/-- § 9b Satz 2 und 3: 3,31 vH des Bezugsansatzes zum Antrag je anrechenbarem Tag, höchstens die Kosten der Maßnahme.
    @key 20001214/p9b/t1/satz2
    @key 20001214/p9b/t1/satz3 -/
def verguetung (antrag : Datum) (uebungen : List Uebung) (kosten rBeiAntrag : Nat) : Nat :=
  min kosten (betrag 331 rBeiAntrag * anrechenbareTage (uebungen.map (geleistetBis antrag)))

/-- § 9b Satz 4: letzter Tag der Antragsfrist, sechs Monate nach Abschluss der Maßnahme. Ob § 33 Abs 2 AVG oder Art 5 EuFrÜb
    verschiebt, ist nicht entschieden (`Grundlagen.Fristende.endeAvgOderArt5`).
    @key 20001214/p9b/t1/satz4 -/
def antragsEnde (abschluss : Datum) : Ende := endeAvgOderArt5 (plusMonate abschluss 6)

/-- § 9b Satz 5: Ende des Anspruchs, „Ablauf des vierten Jahres nach dem letzten Tag“. Zwei Lesarten: vier Jahre ab dem Tag
    (`jahrestag`) oder das Ende des vierten folgenden Kalenderjahres (`kalenderjahr`).
    @key 20001214/p9b/t1/satz5 -/
structure AnspruchsEnde where
  jahrestag : Datum
  kalenderjahr : Datum
  deriving DecidableEq, Repr

def anspruchsEnde (letzterTag : Datum) : AnspruchsEnde :=
  { jahrestag := plusJahre letzterTag 4, kalenderjahr := ⟨letzterTag.jahr + 4, 12, 31⟩ }

/-- § 9b Satz 5: Ist ein Antrag am Tag `antrag` noch vom Anspruch erfasst? Offen zwischen den beiden Lesarten.
    @key 20001214/p9b/t1/satz5 -/
def anspruchOffen (letzterTag antrag : Datum) : Wertung :=
  if le antrag (anspruchsEnde letzterTag).jahrestag then .ja
  else if lt (anspruchsEnde letzterTag).kalenderjahr antrag then .nein
  else .offen

/-- § 9b Satz 1: Anspruch auf Antrag für eine zivile Ausbildung, Fortbildung oder Umschulung, und Satz 4 und 5: die Fristen.
    `maszZivil`: die Maßnahme ist eine solche nach § 1 Abs 1 zweiter Satz MilBFG 2004 (Wertung).
    @key 20001214/p9b/t1/satz1 -/
def anspruch (antrag abschluss letzterTag : Datum) (maszZivil : Wertung) (uebungen : List Uebung) : Wertung :=
  if lt antrag ⟨2024, 9, 1⟩ then .nein
  else if anrechenbareTage (uebungen.map (geleistetBis antrag)) = 0 then .nein
  else Wertung.und maszZivil (Wertung.und ((antragsEnde abschluss).rechtzeitig antrag.toTag) (anspruchOffen letzterTag antrag))

/-- § 61 Abs 20: fünf Tage ab 1. 9. 2024 sind nötig; mit ihnen zählen auch die Übungen ab 2020. -/
theorem milizuebung_fuenf_tage_grenze :
    anrechenbareTage [⟨⟨2021, 5, 3⟩, 12⟩, ⟨⟨2024, 10, 7⟩, 4⟩] = 0 ∧
    anrechenbareTage [⟨⟨2021, 5, 3⟩, 12⟩, ⟨⟨2024, 10, 7⟩, 5⟩] = 17 ∧
    anrechenbareTage [⟨⟨2019, 12, 30⟩, 12⟩, ⟨⟨2024, 9, 1⟩, 5⟩] = 15 ∧
    anrechenbareTage [⟨⟨2024, 8, 31⟩, 10⟩] = 10 ∧ anrechenbareTage [⟨⟨2024, 8, 27⟩, 9⟩] = 0 := by decide

/-- § 9b Satz 3: nie mehr als die Kosten. -/
theorem verguetung_hoechstens_kosten (antrag : Datum) (u : List Uebung) (k r : Nat) : verguetung antrag u k r ≤ k :=
  Nat.min_le_left _ _

example : verguetung ⟨2027, 3, 1⟩ [⟨⟨2026, 5, 4⟩, 12⟩] 150000 36000 ≤ 150000 :=
  verguetung_hoechstens_kosten ⟨2027, 3, 1⟩ _ 150000 36000

/-- § 9b: 17 Tage beim Bezugsansatz 2026 (1.982,03 €); Kosten von 1.500 € begrenzen die Vergütung. -/
theorem milizverguetung_beispiel :
    verguetung ⟨2025, 1, 7⟩ [⟨⟨2021, 5, 3⟩, 12⟩, ⟨⟨2024, 10, 7⟩, 5⟩] 500000 352235 = 198203 ∧
    verguetung ⟨2025, 1, 7⟩ [⟨⟨2021, 5, 3⟩, 12⟩, ⟨⟨2024, 10, 7⟩, 5⟩] 150000 352235 = 150000 := by decide

/-- § 9b Satz 1 und 2 mit § 61 Abs 20: Eine erst bevorstehende Übung zählt nicht. Beginn am 3. 3. 2025, fünf Tage: Antrag am
    6. 3. ergibt vier geleistete Tage und keinen Anspruch, am 7. 3. fünf. -/
theorem geleistet_grenze :
    anspruch ⟨2024, 10, 1⟩ ⟨2024, 9, 15⟩ ⟨2027, 6, 30⟩ .ja [⟨⟨2025, 3, 3⟩, 5⟩] = .nein ∧
    anspruch ⟨2025, 3, 6⟩ ⟨2025, 3, 1⟩ ⟨2027, 6, 30⟩ .ja [⟨⟨2025, 3, 3⟩, 5⟩] = .nein ∧
    anspruch ⟨2025, 3, 7⟩ ⟨2025, 3, 1⟩ ⟨2027, 6, 30⟩ .ja [⟨⟨2025, 3, 3⟩, 5⟩] = .ja ∧
    verguetung ⟨2025, 3, 6⟩ [⟨⟨2025, 3, 3⟩, 5⟩] 500000 352235 = 0 := by decide

/-- § 9b und § 61 Abs 20 am Beginn des § 9b: Am 31. 8. 2024 gab es § 9b nicht, am 1. 9. 2024 sind noch keine fünf Tage seit
    dem Inkrafttreten geleistet; bei einer Übung ab 1. 9. 2024 entsteht der Anspruch erst mit dem fünften Tag (5. 9.). -/
theorem anspruch_inkrafttreten_grenze :
    anspruch ⟨2024, 8, 31⟩ ⟨2024, 8, 1⟩ ⟨2027, 6, 30⟩ .ja [⟨⟨2021, 5, 3⟩, 12⟩, ⟨⟨2024, 9, 1⟩, 5⟩] = .nein ∧
    anspruch ⟨2024, 9, 1⟩ ⟨2024, 8, 1⟩ ⟨2027, 6, 30⟩ .ja [⟨⟨2021, 5, 3⟩, 12⟩, ⟨⟨2024, 9, 1⟩, 5⟩] = .nein ∧
    anspruch ⟨2024, 9, 4⟩ ⟨2024, 8, 1⟩ ⟨2027, 6, 30⟩ .ja [⟨⟨2021, 5, 3⟩, 12⟩, ⟨⟨2024, 9, 1⟩, 5⟩] = .nein ∧
    anspruch ⟨2024, 9, 5⟩ ⟨2024, 8, 1⟩ ⟨2027, 6, 30⟩ .ja [⟨⟨2021, 5, 3⟩, 12⟩, ⟨⟨2024, 9, 1⟩, 5⟩] = .ja := by decide

/-- § 9b Satz 1, 4 und 5: Ohne zivile Maßnahme, nach Ablauf der sechs Monate oder nach Ende des Anspruchs `.nein`. -/
theorem milizanspruch_voraussetzungen :
    anspruch ⟨2025, 3, 7⟩ ⟨2025, 3, 1⟩ ⟨2027, 6, 30⟩ .nein [⟨⟨2025, 3, 3⟩, 5⟩] = .nein ∧
    anspruch ⟨2025, 10, 1⟩ ⟨2025, 3, 1⟩ ⟨2027, 6, 30⟩ .ja [⟨⟨2025, 3, 3⟩, 5⟩] = .nein ∧
    anspruch ⟨2032, 1, 1⟩ ⟨2031, 10, 1⟩ ⟨2027, 6, 30⟩ .ja [⟨⟨2025, 3, 3⟩, 5⟩] = .nein := by decide

/-! ## § 61 Abs 20: die Gegenlesart zum „Inkrafttreten“ -/

/-- Gegenlesart zu Lesart 5: „nach dem Inkrafttreten dieses Bundesgesetzes“ meint das Stammgesetz (1. April 2001, § 60
    Abs 1); dann zählt die Fünf-Tage-Schwelle schon seit 2001. -/
def anrechenbareTageGegenlesart (uebungen : List Uebung) : Nat :=
  if (uebungen.map (tageAb ⟨2001, 4, 1⟩)).sum < 5 then 0 else (uebungen.map (tageAb ⟨2020, 1, 1⟩)).sum

/-- § 61 Abs 20: Zwölf Tage 2021 und vier Tage im Oktober 2024: nach der Lesart des Moduls keiner, nach der Gegenlesart 16. -/
theorem inkrafttreten_lesarten :
    anrechenbareTage [⟨⟨2021, 5, 3⟩, 12⟩, ⟨⟨2024, 10, 7⟩, 4⟩] = 0 ∧
    anrechenbareTageGegenlesart [⟨⟨2021, 5, 3⟩, 12⟩, ⟨⟨2024, 10, 7⟩, 4⟩] = 16 := by decide

/-- Gegenlesart zu Lesart 9: Die fünf Tage muss eine einzelne Übung seit 1. 9. 2024 erreichen. -/
def anrechenbareTageEinzeln (uebungen : List Uebung) : Nat :=
  if uebungen.any (fun u => decide (5 ≤ tageAb ⟨2024, 9, 1⟩ u)) then (uebungen.map (tageAb ⟨2020, 1, 1⟩)).sum else 0

/-- § 61 Abs 20: Zwei Übungen zu drei Tagen seit September 2024 ergeben nach Lesart 9 sechs Tage, nach der Gegenlesart keinen;
    bei einer Übung von fünf Tagen gehen beide gleich aus. -/
theorem fuenf_tage_lesarten :
    anrechenbareTage [⟨⟨2024, 10, 7⟩, 3⟩, ⟨⟨2025, 3, 3⟩, 3⟩] = 6 ∧
    anrechenbareTageEinzeln [⟨⟨2024, 10, 7⟩, 3⟩, ⟨⟨2025, 3, 3⟩, 3⟩] = 0 ∧
    anrechenbareTageEinzeln [⟨⟨2021, 5, 3⟩, 12⟩, ⟨⟨2024, 10, 7⟩, 5⟩] = 17 := by decide

/-- § 9b Satz 5: letzter Tag der Heranziehbarkeit 30. 6. 2027: bis 30. 6. 2031 ja, ab 1. 1. 2032 nein, dazwischen offen. -/
theorem anspruchsende_grenzen :
    anspruchOffen ⟨2027, 6, 30⟩ ⟨2031, 6, 30⟩ = .ja ∧ anspruchOffen ⟨2027, 6, 30⟩ ⟨2031, 7, 1⟩ = .offen ∧
    anspruchOffen ⟨2027, 6, 30⟩ ⟨2031, 12, 31⟩ = .offen ∧ anspruchOffen ⟨2027, 6, 30⟩ ⟨2032, 1, 1⟩ = .nein := by decide

end AustrianLawLean.HGG.Besoldung
