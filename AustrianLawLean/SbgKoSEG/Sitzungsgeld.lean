import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Rundung
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Salzburger Kollegialorgane-Sitzungsentschädigungsgesetz: Sitzungsgeld und Ausschluss (§§ 1 Abs 4, 2)

@nicht-modelliert p1/abs1: Umschreibung des Kreises der Kollegialorgane
@nicht-modelliert p1/abs2: Bestandteile der Entschädigung
@nicht-modelliert p1/abs3: Kostentragung durch das Land
@nicht-modelliert p2/abs1/satz1: Teilnahme und Sitzungstag sind Tatsachen; die Funktion rechnet den Betrag je Sitzungstag
@nicht-modelliert p2/abs1/satz2: Begriff der Sitzung
@nicht-modelliert p2/abs3/satz3: Entschädigung nach dem Grundverkehrsgesetz, nicht gelesen; die Funktion gibt kein Ergebnis
@nicht-modelliert p2/abs3/satz4: Sitzungsgeld nach dem Landesvergabegesetz, nicht gelesen; die Funktion gibt kein Ergebnis
@nicht-modelliert p2/abs5: Anweisung von Amts wegen

Keine Rechtsauskunft. Siehe README.

Gesetz: Kollegialorgane-Sitzungsentschädigungsgesetz (Salzburg), LGBl. Nr. 40/1975, Gesetzesnummer `10000250`. Fassung: RIS,
Stand 30. Dezember 2026 (zuletzt geändert durch LGBl. Nr. 16/2025): § 1 (`LSB40029179`), § 2 (`LSB40029180`). Fassungen, die das Modell unterscheidet:

* § 2 ab 18. 2. 2025 (Abs 4: Auszahlungsbetrag auf volle Cent).
* § 2 vom 28. 8. 2018 bis 17. 2. 2025 (Abs 4 wortgleich mit 2002: Sitzungsgeld auf den nächsten durch 10 teilbaren Centbetrag).
* § 2 vom 1. 1. 2002 bis 27. 8. 2018 (Abs 2 lit a nennt noch den Vergabekontrollsenat; Abs 4 wie oben).
* § 1 Abs 4 vom 1. 7. 1998 bis 17. 2. 2025 (Landesbedienstete ohne Einschränkung).
* § 1 Abs 4 ab 18. 2. 2025 (nur Landesbedienstete des Dienststandes in dienstlicher Funktion).
* § 2 Abs 2 und 3 und § 1 Abs 4 vor 1. 1. 2002 und die Fassung 1975 bis 1998 sind nicht gelesen; die Funktionen geben dafür `none`.

Eingaben (Tatsachen, keine Voreinstellung): die volle Tagesgebühr für Landesbeamte nach den reisegebührenrechtlichen Vorschriften in
Cent (`tagesgebuehrCent`); die Stellung der Person und ihre Eigenschaften (`Person`). Das Modell kennt die Tagesgebühr nicht.

Annahmen und Lesarten:
* Stichtag der Rundung und der Prozentsätze ist der Sitzungstag (§ 2 Abs 1: „für jeden Tag, an welchem … Sitzungen … stattfinden“).
  Ob eine Auszahlung nach dem Stichtag 18. 2. 2025 die neue Rundung bekommt, sagt das Gesetz nicht (Lesart: nein, der Sitzungstag zählt).
* Gerundet wird der Betrag je Sitzungstag und je teilnehmendem Mitglied (Lesart: seit 2025 heißt es „Auszahlungsbetrag“, nicht „Sitzungsgeld“;
  ob die Rundung auf die Summe mehrerer Tage zielt, sagt der Text nicht). Die Eingabe `tagesgebuehrCent` ist der Betrag für einen Tag.
* Ob ein Mitglied teilnimmt und nicht nach § 1 Abs 4 ausgeschlossen ist, prüft die Funktion nicht; `ausgeschlossen` ist vorher zu rechnen.
* „Dienststand“ (§ 1 Abs 4 Z 2 ab 2025) wird als aktives Dienstverhältnis gelesen (Lesart; der Wortlaut sagt es nicht).
* Der Vergabekontrollsenat ist seit 28. 8. 2018 weder in § 2 Abs 2 lit a noch lit b genannt. Ob er als ‚sonstiges Kollegialorgan‘
  (65 v.H.) gilt, ist offen; die Funktion gibt dafür `none`.
* Ein Richter als Vorsitzender: § 2 Abs 3 Satz 2 nennt „Mitglieder, die dem richterlichen Stand angehören und als solche zu Mitgliedern
  bestellt worden sind“; „eine Erhöhung nach dem ersten Satz findet nicht statt“. Die Vorsitzenden sind Mitglieder, deshalb gilt 200 v.H.
  ohne Drittel. Ausgenommen sind die Richter als Vorsitzende (Stellvertreter) der Grundverkehrskommissionen und der
  Grundverkehrslandeskommission (statt des Sitzungsgeldes eine Entschädigung nach dem Grundverkehrsgesetz) und der dem Richterstand
  angehörende Vorsitzende (Stellvertreter) des Vergabekontrollsenates (Landesvergabegesetz): `none`.
* Die Grundverkehrskommissionen nennt § 2 Abs 2 lit a nicht (dort nur die Grundverkehrslandeskommission). Lesart: Sie sind eine
  ‚andere Landesbehörde‘ nach lit b (100 v.H.).
  Wie der Landesagrarsenat zu behandeln ist, nennt der Text nicht; hier wie die übrigen Behörden (Lesart).

Rechtsprechung: im RIS nach dem Titel des Gesetzes gesucht (Justiz, Vwgh, Lvwg, Vfgh, 30. 12. 2026): keine Treffer in den
Rechtssätzen. Nach § 2 wurde nicht eigens abgefragt.

Befunde:
* Die Rundung hat sich am 18. 2. 2025 geändert (von 10 Cent auf volle Cent): § 2 Abs 4 ist 2002 und 2018 wortgleich und wurde 2025
  neu gefasst; Abs 1, 3 und 5 blieben gleich. Am 28. 8. 2018 änderte sich nur lit a (Vergabekontrollsenat). `kosb_grenze_2025`
  zeigt die Änderung am Tag.
* Wer im Ruhestand ist (kein Dienststand), ist seit 18. 2. 2025 nach § 1 Abs 4 Z 2 nicht ausgeschlossen (Z 1, der Bezug nach
  bezügerechtlichen Regelungen des Landes oder Bundes, kann trotzdem greifen), vorher schon, sofern ‚Bedienstete des Landes‘ auch
  Ruheständler umfasst (Lesart; `kosb_ausschluss_vorher`, `kosb_ausschluss_nachher`).
* Richter als Vorsitzende bekommen 200 v.H. ohne Drittel (`kosb_richter_vorsitz`), außer bei den Grundverkehrskommissionen, der
  Grundverkehrslandeskommission und dem Vergabekontrollsenat.

## Geltungsbeginn

Gelesen sind § 2 ab 1. 1. 2002 und § 1 Abs 4 ab 1. 7. 1998. Vor dem 1. 1. 2002 gibt `sitzungsgeldCent` `none`, und die Frage,
ob die Rundung von 1975 bis 2001 anders war, ist nicht beantwortet; `ausgeschlossen` gibt vor dem 1. 7. 1998 `none`. Die Stichtage
28. 8. 2018 (Vergabekontrollsenat) und 18. 2. 2025 (Rundung und Ausschluss) stehen oben im Kopf; das Beispiel ‚kosb_grenze_2025‘ zeigt den zweiten.

## Nicht modelliert

* § 1 Abs 1 bis 3 (Anspruch auf Entschädigung, Gleichstellung der Organe, Bestandteile): Umschreibung, kein Rechenwert.
* § 3 Barauslagenersatz: Die Frist des Abs 3 (bis zum Ablauf des auf den Sitzungstag folgenden Kalendermonats) ist nicht gerechnet, weil
  das Gesetz nicht sagt, ob ein Samstag, Sonntag oder Feiertag am Monatsende verschiebt; das Monatsende selbst ist rechenbar, die Verschiebung
  ist offen. Die Grenze des Abs 4 (höchstens das Doppelte des Sitzungsgeldes lit a) ist als Zahl im Text, aber die Pauschalsätze setzt die
  Landesregierung per Verordnung fest, die hier nicht gelesen ist. Belege, Antrag und Verdienstentgang sind Verfahrensfragen.
* § 4 (Entscheidung über Streitfälle durch die Landesregierung): Zuständigkeit, kein Rechenwert.
* § 5 (Ausnahme für den Wohnbauförderungsbeirat und die Organe landesgesetzlich eingerichteter Körperschaften): Anwendungsbereich,
  nicht gerechnet.
* § 6 Abs 2 bis 10 (Übergangsbestimmungen 1993 bis 2025): nur der Stichtag der Änderungen ist oben berücksichtigt.
-/
-- Modultabelle: § 1 Abs 4 und § 2 Kollegialorgane-Sitzungsentschädigungsgesetz (Salzburg): Sitzungsgeld, Ausschluss | `kosb_grenze_2025`, `kosb_richter_vorsitz_gvk_nicht_hier`

namespace AustrianLawLean.SbgKoSEG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag)

/-- Die Gruppen des § 2 Abs 2 (Prozent der vollen Tagesgebühr). -/
inductive Organ where
  /-- § 2 Abs 2 lit a: Landesagrarsenat (130 v.H.). -/
  | landesagrarsenat
  /-- § 2 Abs 2 lit a: Grundverkehrslandeskommission (130 v.H.). -/
  | grundverkehrslandeskommission
  /-- Eine Grundverkehrskommission: als andere Landesbehörde nach § 2 Abs 2 lit b (100 v.H., Lesart); für Richter als
  Vorsitzende gilt § 2 Abs 3 Satz 3. -/
  | grundverkehrskommission
  /-- § 2 Abs 2 lit b: eine andere Landesbehörde (100 v.H.). -/
  | andereLandesbehoerde
  /-- § 2 Abs 2 lit c: ein sonstiges Kollegialorgan (65 v.H.). -/
  | sonstiges
  /-- Der Vergabekontrollsenat: bis 27. 8. 2018 in lit a genannt (130 v.H.), danach nicht mehr. -/
  | vergabekontrollsenat
  deriving DecidableEq, Repr

/-- Die Stellung eines Mitglieds (§ 2 Abs 3). -/
inductive Stellung where
  /-- Mitglied ohne besondere Stellung. -/
  | mitglied
  /-- Vorsitz: Sitzungsgeld erhöht sich um ein Drittel (§ 2 Abs 3 Satz 1). -/
  | vorsitz
  /-- Mitglied aus dem richterlichen Stand, als solches bestellt: 200 v.H. der vollen Tagesgebühr, keine Erhöhung (§ 2 Abs 3 Satz 2). -/
  | richterMitglied
  /-- Richter als Vorsitzender (Stellvertreter): 200 v.H. ohne Drittel, außer bei den Grundverkehrskommissionen, der
  Grundverkehrslandeskommission und dem Vergabekontrollsenat (siehe Kopf). -/
  | richterVorsitz
  deriving DecidableEq, Repr

/-- Tatsachen einer Person für § 1 Abs 4. Alle Felder sind Pflichtangaben, keine Voreinstellung. -/
structure Person where
  /-- Erhält Bezüge nach dem Salzburger Bezügegesetz oder anderen bezügerechtlichen Regelungen des Landes oder Bundes (§ 1 Abs 4 Z 1). -/
  bezuegeBezogen : Bool
  /-- Landesbediensteter (§ 1 Abs 4 Z 2). -/
  landesbediensteter : Bool
  /-- Im Dienststand, also im aktiven Dienstverhältnis (Lesart; ab 18. 2. 2025 Voraussetzung in Z 2). Vor 2025 sagt der Text nicht, ob ein Landesbediensteter im Ruhestand erfasst ist (Lesart: ja). -/
  imDienststand : Bool
  /-- Nimmt die Mitgliedschaft in dienstlicher Funktion wahr (§ 1 Abs 4 Z 2). -/
  inDienstlicherFunktion : Bool

/-- Prozent der vollen Tagesgebühr nach § 2 Abs 2 zum Stichtag `d`. `none`: nicht geregelt (vor 1. 1. 2002 nicht gelesen). -/
def prozentOrgan (d : Datum) : Organ → Option Nat
  | .landesagrarsenat => abStichtag ⟨2002, 1, 1⟩ d 130
  | .grundverkehrslandeskommission => abStichtag ⟨2002, 1, 1⟩ d 130
  | .grundverkehrskommission => abStichtag ⟨2002, 1, 1⟩ d 100
  | .andereLandesbehoerde => abStichtag ⟨2002, 1, 1⟩ d 100
  | .sonstiges => abStichtag ⟨2002, 1, 1⟩ d 65
  | .vergabekontrollsenat =>
      if d.lt ⟨2002, 1, 1⟩ then none
      else if d.lt ⟨2018, 8, 28⟩ then some 130
      else none

/-- Rundung eines Betrags `n / den` (in Cent) zum Stichtag `d`: bis 27. 8. 2018 und vom 28. 8. 2018 bis 17. 2. 2025 auf
den nächsten durch 10 teilbaren Centbetrag (ab 5 Cent aufwärts), ab 18. 2. 2025 auf volle Cent (ab 0,5 Cent aufwärts).
Vor 2002 nicht gelesen.
    @key p2/abs4 -/
def rundenCent (d : Datum) (n den : Nat) : Option Nat :=
  if d.lt ⟨2002, 1, 1⟩ then none
  else if d.lt ⟨2025, 2, 18⟩ then some (rundeKaufmaennisch n den 10)
  else some (rundeKaufmaennisch n den 1)

/-- Sitzungsgeld in Cent nach § 2 Abs 2 und 3 für den Sitzungstag `d`. `none`: nicht geregelt oder Stellung offen.
Nicht für den Wohnbauförderungsbeirat und die Organe landesgesetzlich eingerichteter Körperschaften, Fonds, Stiftungen und
Anstalten (§ 5); das prüft die Funktion nicht.
    @key p2/abs2 @key p2/abs3/satz1 @key p2/abs3/satz2 -/
def sitzungsgeldCent (d : Datum) (tagesgebuehrCent : Nat) (o : Organ) (s : Stellung) : Option Nat :=
  match s with
  | .richterVorsitz =>
      match o with
      | .grundverkehrskommission => none
      | .grundverkehrslandeskommission => none
      | .vergabekontrollsenat => none
      | _ => rundenCent d (tagesgebuehrCent * 200) 100
  | .richterMitglied => rundenCent d (tagesgebuehrCent * 200) 100
  | .mitglied => (prozentOrgan d o).bind fun p => rundenCent d (tagesgebuehrCent * p) 100
  | .vorsitz => (prozentOrgan d o).bind fun p => rundenCent d (tagesgebuehrCent * p * 4) 300

/-- Ausschluss nach § 1 Abs 4 zum Stichtag `d`. `none`: vor 1. 7. 1998 nicht gelesen.
    @key p1/abs4 -/
def ausgeschlossen (d : Datum) (p : Person) : Option Bool :=
  if d.lt ⟨1998, 7, 1⟩ then none
  else if d.lt ⟨2025, 2, 18⟩ then some (p.bezuegeBezogen || p.landesbediensteter)
  else some (p.bezuegeBezogen || (p.landesbediensteter && p.imDienststand && p.inDienstlicherFunktion))

/-! ### Sätze und Beispiele -/

/-- Ausgewiesen: die Prozentsätze des § 2 Abs 2 vor dem Vergabekontrollsenat. -/
theorem kosb_prozent_landesagrar : prozentOrgan ⟨2026, 3, 10⟩ .landesagrarsenat = some 130 := by decide +kernel

/-- Der Vorsitz bekommt ein Drittel mehr: 390 Euro mal 4/3 sind 520 Euro (Nicht-Leerheit). -/
theorem kosb_vorsitz_drittel :
    sitzungsgeldCent ⟨2026, 3, 10⟩ 30000 .landesagrarsenat .vorsitz = some 52000 := by decide +kernel

/-- Ein Mitglied eines sonstigen Kollegialorgans: 65 v.H. von 300 Euro sind 195 Euro. -/
theorem kosb_beirat_65 :
    sitzungsgeldCent ⟨2026, 3, 10⟩ 30000 .sonstiges .mitglied = some 19500 := by decide +kernel

/-- Richter als Mitglied: 200 v.H., ohne Erhöhung (300 Euro × 2 = 600 Euro). -/
theorem kosb_richter_200 :
    sitzungsgeldCent ⟨2026, 3, 10⟩ 30000 .sonstiges .richterMitglied = some 60000 := by decide +kernel

/-- Der Richter als Vorsitzender bekommt 200 v.H. ohne Drittel (300 Euro × 2 = 600 Euro). -/
theorem kosb_richter_vorsitz :
    sitzungsgeldCent ⟨2026, 3, 10⟩ 30000 .sonstiges .richterVorsitz = some 60000 := by decide +kernel

/-- Richter als Vorsitzender der Grundverkehrslandeskommission: anderes Sitzungsgeld nach dem Grundverkehrsgesetz, hier `none`. -/
theorem kosb_richter_vorsitz_gvk_nicht_hier :
    sitzungsgeldCent ⟨2026, 3, 10⟩ 30000 .grundverkehrslandeskommission .richterVorsitz = none := by decide +kernel

/-- Rundung 2020: 650,65 Cent (1.001 Cent × 65 %) auf den nächsten durch 10 teilbaren Centbetrag sind 650 Cent (Rest 0,65 Cent abgerundet). -/
theorem kosb_runden_2020 :
    sitzungsgeldCent ⟨2020, 3, 10⟩ 1001 .sonstiges .mitglied = some 650 := by decide +kernel

/-- Rundung 2026 derselbe Betrag: 650,65 Cent auf volle Cent sind 651 Cent. -/
theorem kosb_runden_2026 :
    sitzungsgeldCent ⟨2026, 3, 10⟩ 1001 .sonstiges .mitglied = some 651 := by decide +kernel

/-- Die Grenze 18. 2. 2025: am 17. 2. gilt die Rundung auf 10 Cent, am 18. 2. die auf volle Cent. -/
theorem kosb_grenze_2025 :
    sitzungsgeldCent ⟨2025, 2, 17⟩ 1001 .sonstiges .mitglied = some 650
    ∧ sitzungsgeldCent ⟨2025, 2, 18⟩ 1001 .sonstiges .mitglied = some 651 := by decide +kernel

/-- Der Vergabekontrollsenat im Jahr 2019 ist nicht geregelt: nach 2018 steht er nicht mehr in § 2 Abs 2 lit a. -/
theorem kosb_vergabe_nach_2018_offen :
    sitzungsgeldCent ⟨2019, 3, 10⟩ 30000 .vergabekontrollsenat .mitglied = none := by decide +kernel

/-- Der Vergabekontrollsenat 2017 bekam 130 v.H. (bis 27. 8. 2018 in lit a). -/
theorem kosb_vergabe_2017 :
    sitzungsgeldCent ⟨2017, 3, 10⟩ 30000 .vergabekontrollsenat .mitglied = some 39000 := by decide +kernel

/-- Vor dem Jahr 2002 ist nichts gelesen: `none`. -/
theorem kosb_vor_2002_nicht_gelesen :
    sitzungsgeldCent ⟨2001, 3, 10⟩ 30000 .sonstiges .mitglied = none := by decide +kernel

/-- Ein Landesbediensteter im Ruhestand war vor dem 18. 2. 2025 ausgeschlossen, danach nicht. -/
theorem kosb_ausschluss_vorher :
    ausgeschlossen ⟨2024, 6, 1⟩ ⟨false, true, false, false⟩ = some true := by decide +kernel

theorem kosb_ausschluss_nachher :
    ausgeschlossen ⟨2025, 6, 1⟩ ⟨false, true, false, false⟩ = some false := by decide +kernel

/-- Wer Bezüge nach dem Bezügegesetz erhält, ist in jeder Fassung ausgeschlossen (Nicht-Leerheit für den Ausschluss). -/
theorem kosb_ausschluss_bezuege :
    ausgeschlossen ⟨2026, 6, 1⟩ ⟨true, false, false, false⟩ = some true := by decide +kernel

/-- Richter als Vorsitzender einer Grundverkehrskommission: kein Sitzungsgeld; ein Mitglied ohne Vorsitz bekommt 100 v.H. -/
theorem kosb_richter_vorsitz_grundverkehrskommission :
    sitzungsgeldCent ⟨2026, 3, 10⟩ 30000 .grundverkehrskommission .richterVorsitz = none
    ∧ sitzungsgeldCent ⟨2026, 3, 10⟩ 30000 .grundverkehrskommission .mitglied = some 30000 := by decide +kernel

/-- § 1 Abs 4 Z 2 ab 2025: Dienststand und dienstliche Funktion schließen aus, eines allein nicht. -/
example : ausgeschlossen ⟨2026, 6, 1⟩ ⟨false, true, true, true⟩ = some true := by decide +kernel
example : ausgeschlossen ⟨2026, 6, 1⟩ ⟨false, true, true, false⟩ = some false := by decide +kernel
example : ausgeschlossen ⟨2026, 6, 1⟩ ⟨false, true, false, true⟩ = some false := by decide +kernel
/-- Vor dem 1. 7. 1998 nicht gelesen. -/
example : ausgeschlossen ⟨1998, 6, 30⟩ ⟨true, false, false, false⟩ = none := by decide +kernel
example : ausgeschlossen ⟨1998, 7, 1⟩ ⟨true, false, false, false⟩ = some true := by decide +kernel

/-- lit b (100 v.H.) und Grundverkehrslandeskommission (130 v.H.). -/
example : sitzungsgeldCent ⟨2026, 3, 10⟩ 30000 .andereLandesbehoerde .mitglied = some 30000 := by decide +kernel
example : sitzungsgeldCent ⟨2026, 3, 10⟩ 30000 .grundverkehrslandeskommission .mitglied = some 39000 := by decide +kernel
/-- Vergabekontrollsenat: am 27. 8. 2018 noch in lit a, am 28. 8. 2018 nicht mehr. -/
example : sitzungsgeldCent ⟨2018, 8, 27⟩ 30000 .vergabekontrollsenat .mitglied = some 39000 := by decide +kernel
example : sitzungsgeldCent ⟨2018, 8, 28⟩ 30000 .vergabekontrollsenat .mitglied = none := by decide +kernel
example : sitzungsgeldCent ⟨2017, 3, 10⟩ 30000 .vergabekontrollsenat .richterVorsitz = none := by decide +kernel
/-- Vorsitz mit nicht aufgehendem Drittel: 1.000 Cent × 65 v.H. × 4/3. -/
example : sitzungsgeldCent ⟨2025, 2, 17⟩ 1000 .sonstiges .vorsitz = some 870 := by decide +kernel
example : sitzungsgeldCent ⟨2025, 2, 18⟩ 1000 .sonstiges .vorsitz = some 867 := by decide +kernel

end AustrianLawLean.SbgKoSEG
