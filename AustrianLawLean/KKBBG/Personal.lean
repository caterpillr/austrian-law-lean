import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# K-KBBG: Personalschlüssel, Leitung und Fortbildung (§§ 11 bis 13)

Wortlaut aus dem RIS, Fassung vom 26. Dezember 2026 (Gesetzesnummer 20000229), CC BY 4.0.

§ 11 Abs 6, Dokumentnummer LKT40019733:

„Im Falle einer Überziehung gemäß § 10 Abs. 4 bleibt die Erhöhung der Kinderzahl beim Personalschlüssel nach Abs. 2
unberücksichtigt.“

§ 12 Abs 1 Satz 1, Dokumentnummer LKT40017874:

„Das pädagogische Personal ist verpflichtet, regelmäßig, zumindest jedoch 24 Stunden pro Jahr bei Vollzeitbeschäftigung oder
in einem der jeweiligen Teilzeitbeschäftigung entsprechenden aliquoten Ausmaß, an Fortbildungsveranstaltungen teilzunehmen.“

LGBl. Nr. 13/2023, Art. II Abs. 6 (Anlage 1 zum K-KBBG, `LKT40021380`): „Abweichend von § 11 Abs. 2 lit. a und c K-KBBG erfolgt
die Bildung, Erziehung und Betreuung von Kindern in Gruppen in den Kindergartenjahren 2023/24 bis 2027/28 durch eine
pädagogische Fachkraft für höchstens zwölf Kinder und in den Kindergartenjahren 2028/29 und 2029/30 durch eine pädagogische
Fachkraft für höchstens elf Kinder.“

Fassung: § 11 (`LKT40019733`), § 12 (`LKT40017874`), § 13 (`LKT40011272`); Gesetzesnummer 20000229.

## Geltungsbeginn

§ 11 in dieser Fassung gilt seit 1. September 2024; die Übergangszahlen des Art. II Abs. 6 LGBl. Nr. 13/2023 gelten ab dem
Kindergartenjahr 2023/24. Das Modell antwortet für Kindergartenjahre ab 2024/25 (`none` davor). Für Gruppen, die am
1. September 2023 rechtmäßig betrieben wurden, galten lit b, d, e und g drei Jahre lang nicht (Art. II Abs. 7 und 8); für
diese Jahre antwortet das Modell bei Bestandsgruppen mit `none`.

## Rechtsprechung

Abgefragt am 26.12.2026 (Justiz, VwGH, VfGH, LVwG): ‚K-KBBG §11‘ sowie das Suchwort ‚K-KBBG‘ in den Entscheidungstexten, je 0 Treffer.

## Lesart

* **‚für höchstens n Kinder eine Fachkraft‘** wird als Zahl der nötigen Fachkräfte gelesen: je angefangene n Kinder eine, für
  eine Gruppe mit mindestens einem Kind also die aufgerundete Zahl.
* **Kindergartenjahr** nach seinem Beginnjahr (2028 für 2028/29).
* **Zwei Einrichtungen.** § 11 Abs 4 Satz 2 lässt am selben Standort eine gemeinsame Leitung zu; ob die Höchstzahl zwei des
  Satzes 1 dann gilt, sagt der Text nicht ausdrücklich. Das Modell wendet sie nur an verschiedenen Standorten an und
  antwortet am selben Standort `offen`, wenn mehr als zwei Einrichtungen gemeinsam geleitet werden.

## Befunde

* **Der Schlüssel im Kindergarten wird erst 2030/31 zehn** (`kindergarten_schluessel_stufen`): bis 2027/28 zwölf, 2028/29
  und 2029/30 elf.
* **Die Überziehung nach § 10 Abs 4 braucht kein zusätzliches Personal** (`ueberziehung_ohne_personal`).

## Nicht modelliert

* Die fachlichen Anstellungserfordernisse (§§ 26 bis 35) und die körperliche Eignung.
* Die Zusammensetzung in Inklusions-, Förder- und Hortgruppen (§ 11 Abs 2 lit d bis g): feste Besetzungen ohne Zahlenregel.
* § 11 Abs 3 (zweite Person oder Notfallplan), § 11 Abs 5, § 13 (Aufgaben der Leitung).
* § 11 Abs 1 (schriftliche Planung), Art. II Abs. 9 LGBl. Nr. 13/2023.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11 und 12 K-KBBG (Kärnten): Personalschlüssel mit Übergang 2023/24 bis 2029/30, Leitung, Fortbildung | `kindergarten_schluessel_stufen`, `ueberziehung_ohne_personal`

namespace AustrianLawLean.KKBBG.Personal

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Gruppenarten mit einem Zahlenschlüssel in § 11 Abs 2 (lit a, b, c und h). -/
inductive Gruppe where
  | kindergarten
  | alterserweitertAbEins
  | alterserweitertAbDrei
  | tagesstaette
  deriving DecidableEq, Repr

/-- § 11 Abs 2 lit a, b, c und h mit Art. II Abs. 6 LGBl. Nr. 13/2023: höchste Zahl der Kinder je pädagogischer Fachkraft im
Kindergartenjahr, das `jahr` beginnt. `none` vor 2024/25. -/
def kinderJeFachkraft (jahr : Nat) (g : Gruppe) : Option Nat :=
  if jahr < 2024 then none
  else some (match g with
    | .alterserweitertAbEins => 7
    | .tagesstaette => 5
    | _ => if jahr ≤ 2027 then 12 else if jahr ≤ 2029 then 11 else 10)

/-- Zahl der nötigen Fachkräfte für eine Gruppe: `kinder` ist die Gesamtzahl, `ueberzogen` davon die Zahl der Überziehung
nach § 10 Abs 4, die beim Schlüssel außer Betracht bleibt (§ 11 Abs 6). Ob die Gruppe nach § 10 so groß sein darf, prüft die
Funktion nicht. `bestandsgruppe` für lit b vor 2026/27 ohne Antwort. `none` auch, wenn `ueberzogen` größer als `kinder`
ist (unmögliche Eingabe). -/
def fachkraefte (jahr : Nat) (g : Gruppe) (kinder ueberzogen : Nat) (bestandsgruppe : Bool) : Option Nat :=
  if decide (kinder < ueberzogen) then none
  else if bestandsgruppe && decide (g = .alterserweitertAbEins) && decide (jahr < 2026) then none
  else (kinderJeFachkraft jahr g).map fun n => (kinder - ueberzogen + (n - 1)) / n

/-- Die Stufen im Kindergarten: 12 bis 2027/28, 11 in 2028/29 und 2029/30, dann 10. -/
theorem kindergarten_schluessel_stufen :
    kinderJeFachkraft 2023 .kindergarten = none ∧ kinderJeFachkraft 2024 .kindergarten = some 12 ∧
      kinderJeFachkraft 2027 .kindergarten = some 12 ∧ kinderJeFachkraft 2028 .kindergarten = some 11 ∧
      kinderJeFachkraft 2029 .kindergarten = some 11 ∧ kinderJeFachkraft 2030 .kindergarten = some 10 ∧
      kinderJeFachkraft 2028 .alterserweitertAbDrei = some 11 ∧ kinderJeFachkraft 2028 .alterserweitertAbEins = some 7 ∧
      kinderJeFachkraft 2028 .tagesstaette = some 5 := by
  decide

/-- Beispiele an den Grenzen: 24 Kinder brauchen 2027/28 zwei Fachkräfte, 2030/31 drei; 25 Kinder 2027/28 drei. -/
theorem fachkraefte_grenzen :
    fachkraefte 2027 .kindergarten 24 0 false = some 2 ∧ fachkraefte 2027 .kindergarten 25 0 false = some 3 ∧
      fachkraefte 2030 .kindergarten 24 0 false = some 3 ∧ fachkraefte 2030 .kindergarten 20 0 false = some 2 ∧
      fachkraefte 2026 .tagesstaette 15 0 false = some 3 ∧ fachkraefte 2025 .alterserweitertAbEins 20 0 true = none ∧
      fachkraefte 2026 .alterserweitertAbEins 20 0 true = some 3 := by
  decide

/-- § 11 Abs 6: Die überzogene Zahl ändert die Zahl der Fachkräfte nicht. -/
theorem ueberziehung_ohne_personal (jahr : Nat) (g : Gruppe) (k u : Nat) (b : Bool) :
    fachkraefte jahr g (k + u) u b = fachkraefte jahr g k 0 b := by
  simp [fachkraefte, Nat.add_sub_cancel, Nat.not_lt.mpr (Nat.le_add_left u k)]

example : fachkraefte 2027 .kindergarten 26 2 false = some 2 := by decide

/-- An der Grenze: Sind alle Kinder überzählig, braucht der Schlüssel keine Fachkraft; mehr überzählige als Kinder gibt es
nicht. -/
example : fachkraefte 2027 .kindergarten 2 2 false = some 0 ∧ fachkraefte 2027 .kindergarten 2 3 false = none := by decide

/-- § 11 Abs 4: Darf eine Leitung für `einrichtungen` Einrichtungen gemeinsam vorgesehen werden? -/
def gemeinsameLeitung (einrichtungen : Nat) (selberStandort : Bool) : Wertung :=
  if einrichtungen ≤ 2 then .ja else if selberStandort then .offen else .nein

theorem leitung_grenzen :
    gemeinsameLeitung 2 false = .ja ∧ gemeinsameLeitung 3 false = .nein ∧ gemeinsameLeitung 3 true = .offen := by
  decide

/-- § 12 Abs 1: Mindestfortbildung in Minuten pro Jahr bei einem Beschäftigungsausmaß in Prozent der Vollzeit. Die Rundung ist
nicht geregelt; das Modell gibt den genauen Anteil (24 Stunden sind 1440 Minuten). -/
def fortbildungMinuten (prozent : Nat) : Rat := 1440 * (prozent : Rat) / 100

theorem fortbildung_beispiele_kkbbg : fortbildungMinuten 100 = 1440 ∧ fortbildungMinuten 50 = 720 := by
  decide +kernel

end AustrianLawLean.KKBBG.Personal
