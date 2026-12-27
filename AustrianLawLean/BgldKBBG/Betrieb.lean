import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ARG.Feiertage

/-!
# Burgenländisches Kinderbildungs- und -betreuungsgesetz 2009: Schließtage, Öffnungszeiten, Kündigung und Strafen (§§ 16, 17, 23, 34)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20000713, abgerufen am 27. 12. 2026, CC BY 4.0. § 16 LBG40026982, § 17 LBG40026983,
§ 34 LBG40026993 (je seit 1. Oktober 2024), § 23 LBG40028879 (seit 1. Jänner 2026).

§ 16 Abs 2: Die Einrichtungen „sind an Sonntagen, an gesetzlichen Feiertagen sowie am Karfreitag, am 2. November, am
11. November, am 24. Dezember und am 31. Dezember geschlossen zu halten.“

§ 17 Abs 1: Wochenöffnungszeit „mindestens 20 Stunden (Horte mit vier Tagen Wochenöffnungszeit mindestens 16 Stunden)“.
Abs 2: Tagesöffnung von Kinderkrippen-, Kindergarten- und alterserweiterten Gruppen „mindestens von 8 Uhr bis 12 Uhr“, von
Hortgruppen „mindestens von 12 Uhr bis 16 Uhr“.

§ 23 Abs 1: Aufnahme nach Maßgabe des Raums, „wobei für ein Kind mindestens 2 m² Bodenfläche des Gruppenraums zu rechnen
sind“. Abs 2b: „Mangels abweichender Vereinbarung hat die ordentliche Kündigung ohne Angabe von Gründen binnen
achtwöchiger Frist zum Monatsletzten zu erfolgen.“

§ 34 Abs 1: Geldstrafe „bis zu 2 200 Euro, im Falle der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu vier Wochen“.
Abs 2: Elternteil, der gegen die Besuchspflicht verstößt: „Geldstrafe von 110 Euro bis 440 Euro“.

## Geltungsbeginn

Vor dem 1. Oktober 2024 (§§ 16, 17, 34) bzw. 1. Jänner 2026 (§ 23) antworten die Funktionen `none`; die früheren Fassungen
sind nicht verglichen. Feiertage nach § 7 Abs 2 ARG; **Lesart:** „gesetzliche Feiertage“ meint diese dreizehn.

## Lesarten

* **Acht Wochen** sind 56 Kalendertage: Die Kündigung wirkt zum ersten Monatsletzten, der mindestens 56 Tage nach dem Zugang
  der Erklärung liegt. Ob der Zugangstag mitzählt und ob eine andere Rechnung nach § 902 ABGB gilt, ist nicht entschieden; bei
  genau 56 Tagen Abstand reicht der Monatsletzte.
* **Vereinbarung.** Die Regel gilt nur mangels abweichender Vereinbarung (Eingabe `abweichendeVereinbarung`: dann `none`).

## Rechtsprechung

Abgefragt am 27. 12. 2026 (Norm ‚Kinderbildungs- und -betreuungsgesetz‘ und ‚Bgld KBBG‘): keine Entscheidung zu §§ 16, 17,
23, 34.

## Befunde

* Der 11. November und der 2. November sind Schließtage, obwohl sie keine gesetzlichen Feiertage sind.
* Eine ordentliche Kündigung, die am 6. Jänner 2027 zugeht, wirkt zum 31. März 2027.

## Nicht modelliert

* § 16 Abs 3 (Ferienkooperationen), § 17 Abs 3 bis 5 (Verlängerung bei Bedarf, Kern- und Randzeiten).
* § 23 Abs 2, 2a, 3 und 4 (Unbedenklichkeit, außerordentliche Kündigung, Einrichtungsordnung).
* § 34: welche Handlung eine Übertretung ist (Abs 1 Z 1 bis 5 und die Besuchspflicht sind nicht geprüft), die Subsidiarität
  gegenüber gerichtlich oder strenger bedrohten Taten, Verjährung und Verschulden. Abs 2 nennt keine Ersatzfreiheitsstrafe
  (`none`); ob eine nach § 16 VStG verhängt werden kann, ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 17, 23 und 34 Bgld. KBBG 2009 (Burgenland): Schließtage, Mindestöffnung, Kündigung der Betreuungsvereinbarung, 2 m² je Kind, Strafrahmen | `schliesstag_beispiele`, `bgld_kuendigung_beispiele`

namespace AustrianLawLean.BgldKBBG.Betrieb

open AustrianLawLean.Grundlagen

/-- Fassung der §§ 16, 17 und 34 ab 1. Oktober 2024. -/
def ab2024 (stichtag : Datum) : Bool := Datum.le ⟨2024, 10, 1⟩ stichtag

/-- § 16 Abs 2: Muss die Einrichtung am Tag `d` geschlossen sein? Sonntag, gesetzlicher Feiertag, Karfreitag (zwei Tage vor
dem Ostersonntag), 2. und 11. November, 24. und 31. Dezember. `none` vor der Fassung. -/
def schliesstag (d : Datum) : Option Bool :=
  if !ab2024 d then none
  else some (ARG.Feiertage.istSonntag d || ARG.Feiertage.istFeiertag d ||
    decide (d.toTag + 2 = ARG.Feiertage.osterTag d.jahr) ||
    decide ((d.monat = 11 ∧ (d.tag = 2 ∨ d.tag = 11)) ∨ (d.monat = 12 ∧ (d.tag = 24 ∨ d.tag = 31))))

/-- § 17 Abs 1: Mindestöffnung je Woche in Minuten: 20 Stunden; Horte mit vier Tagen 16. -/
def mindestWoche (stichtag : Datum) (hortMitVierTagen : Bool) (wocheMinuten : Nat) : Option Bool :=
  if !ab2024 stichtag then none else some (decide ((if hortMitVierTagen then 16 * 60 else 20 * 60) ≤ wocheMinuten))

/-- § 17 Abs 2: Deckt die Tagesöffnung von `beginn` bis `ende` (Minuten seit Mitternacht) die Mindestzeit ab? Horte 12 bis 16
Uhr, die übrigen 8 bis 12 Uhr. -/
def mindestTag (stichtag : Datum) (hort : Bool) (beginn ende : Nat) : Option Bool :=
  if !ab2024 stichtag || ende < beginn then none
  else some (if hort then decide (beginn ≤ 12 * 60 ∧ 16 * 60 ≤ ende) else decide (beginn ≤ 8 * 60 ∧ 12 * 60 ≤ ende))

/-- § 23 Abs 1: Höchstzahl der Kinder nach der Bodenfläche des Gruppenraums (in cm²): mindestens 2 m² je Kind. -/
def kinderNachFlaeche (stichtag : Datum) (flaecheCm2 : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2026, 1, 1⟩ then none else some (flaecheCm2 / 20000)

/-- Der letzte Tag des Monats von `d`. -/
def monatsletzter (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- § 23 Abs 2b: der Tag, zu dem eine am `zugang` zugegangene ordentliche Kündigung ohne abweichende Vereinbarung wirkt: der
erste Monatsletzte, der mindestens 56 Tage nach dem Zugang liegt. `none` bei abweichender Vereinbarung und vor 2026. -/
def kuendigungZum (abweichendeVereinbarung : Bool) (zugang : Datum) : Option Datum :=
  if abweichendeVereinbarung || Datum.lt zugang ⟨2026, 1, 1⟩ then none
  else some (monatsletzter (Datum.plusTage zugang 56))

/-- § 34: Strafrahmen in Cent (Mindeststrafe, Höchststrafe, Ersatzfreiheitsstrafe in Wochen). -/
def strafrahmen (tattag : Datum) (elternBesuchspflicht : Bool) : Option (Nat × Nat × Option Nat) :=
  if !ab2024 tattag then none
  else some (if elternBesuchspflicht then (11000, 44000, none) else (0, 220000, some 4))

/-! ## Beispiele -/

/-- Schließtage 2027: Karfreitag (26. März), 2. und 11. November, 24. Dezember, ein Sonntag, der Nationalfeiertag; ein
gewöhnlicher Mittwoch nicht. -/
theorem schliesstag_beispiele :
    schliesstag ⟨2027, 3, 26⟩ = some true ∧ schliesstag ⟨2027, 11, 2⟩ = some true ∧
    schliesstag ⟨2027, 11, 11⟩ = some true ∧ schliesstag ⟨2027, 12, 24⟩ = some true ∧
    schliesstag ⟨2027, 12, 31⟩ = some true ∧ schliesstag ⟨2027, 3, 28⟩ = some true ∧
    schliesstag ⟨2027, 10, 26⟩ = some true ∧ schliesstag ⟨2027, 3, 24⟩ = some false ∧
    schliesstag ⟨2027, 3, 27⟩ = some false ∧ schliesstag ⟨2024, 9, 29⟩ = none := by
  decide +kernel

/-- Mindestöffnung 20 Stunden (Hort mit vier Tagen 16) und Vormittag bzw. Nachmittag. -/
theorem bgld_oeffnung_grenzen :
    mindestWoche ⟨2026, 12, 27⟩ false 1200 = some true ∧ mindestWoche ⟨2026, 12, 27⟩ false 1199 = some false ∧
    mindestWoche ⟨2026, 12, 27⟩ true 960 = some true ∧ mindestWoche ⟨2026, 12, 27⟩ true 959 = some false ∧
    mindestTag ⟨2026, 12, 27⟩ false 480 720 = some true ∧ mindestTag ⟨2026, 12, 27⟩ false 481 720 = some false ∧
    mindestTag ⟨2026, 12, 27⟩ false 480 719 = some false ∧ mindestTag ⟨2026, 12, 27⟩ true 720 960 = some true ∧
    mindestTag ⟨2026, 12, 27⟩ true 720 959 = some false ∧ kinderNachFlaeche ⟨2026, 12, 27⟩ 500000 = some 25 ∧
    kinderNachFlaeche ⟨2026, 12, 27⟩ 499999 = some 24 := by
  decide

/-- Kündigung: Zugang 6. Jänner 2027 wirkt zum 31. März (56 Tage sind der 3. März); Zugang 3. Februar zum 31. März (31. März
ist genau 56 Tage später); 4. Februar zum 30. April. -/
theorem bgld_kuendigung_beispiele :
    kuendigungZum false ⟨2027, 1, 6⟩ = some ⟨2027, 3, 31⟩ ∧
    kuendigungZum false ⟨2027, 2, 3⟩ = some ⟨2027, 3, 31⟩ ∧
    kuendigungZum false ⟨2027, 2, 4⟩ = some ⟨2027, 4, 30⟩ ∧
    kuendigungZum true ⟨2027, 2, 4⟩ = none ∧ kuendigungZum false ⟨2025, 12, 31⟩ = none := by
  decide +kernel

/-- Strafrahmen: 2.200 Euro mit bis zu vier Wochen Ersatzfreiheitsstrafe; Eltern 110 bis 440 Euro. -/
theorem bgld_strafen_beispiele :
    strafrahmen ⟨2026, 12, 27⟩ false = some (0, 220000, some 4) ∧ strafrahmen ⟨2026, 12, 27⟩ true = some (11000, 44000, none) ∧
    strafrahmen ⟨2024, 9, 30⟩ true = none := by
  decide

end AustrianLawLean.BgldKBBG.Betrieb
