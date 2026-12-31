import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steirische Katastrophenhilfe-Medaille: Stufen, Mehrfachverleihung, Ausschluss durch Verurteilung (§ 1 Abs 2 bis 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, geltende Fassung am 31. Dezember 2026 (Gesetzesnummer 20000414). § 1 Abs 1 bis 4 gilt in dieser Fassung ab dem
4. Mai 2019 (`LST40024182`; Fassung LGBl. Nr. 39/2019, § 7a Abs 1). Die frühere Fassung (18. 7. 2009 bis 3. 5. 2019, RIS „Fassung vom 03.05.2019“) hat keinen Abs 4 und einen anderen Abs 1 (Naturkatastrophen).
Das Gesetz gilt seit dem 18. Juli 2009 (§ 7).

Zitate (wörtlich):
* **§ 1 Abs 1** (`LST40024182`): „… kann ein Ehrenzeichen des Landes mit der Bezeichnung „Steirische Katastrophenhilfe-Medaille“ verliehen werden.“
* **§ 1 Abs 2** (`LST40024182`): „Die Steirische Katastrophenhilfe-Medaille wird für mehrmaligen Einsatz in Bronze, für besondere Leistungen in Silber und für
  hervorragende Leistungen unter Lebensgefahr in Gold verliehen.“
* **§ 1 Abs 3** (`LST40024182`): „Die Steirische Katastrophenhilfe-Medaille in der jeweiligen Stufe kann an eine Person nur einmal verliehen werden.“
* **§ 1 Abs 4** (`LST40024182`): „Für die Verleihung der Steirischen Katastrophenhilfe-Medaille kommen Personen nicht in Betracht, die durch ein Gericht wegen einer
  oder mehrerer mit Vorsatz begangener und von Amts wegen zu verfolgender gerichtlich strafbarer Handlungen rechtskräftig zu einer unbedingten
  Freiheitsstrafe von mehr als einem Jahr verurteilt wurden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Maßgeblich ist der Tag der Verleihung (`stichtag`). Vor dem 4. 5. 2019 gab es in der gelesenen früheren Fassung keinen Ausschluss durch Verurteilung; die Ausschlussfunktion sagt dort `nein` (‚kein Ausschluss nach dieser Vorschrift‘). Der frühere Abs 1 (Tatbestand: Naturkatastrophen) ist für Verleihungen davor nicht gerechnet.
§ 3 ist seit 28. 6. 2023 geändert; das Modell übernimmt daraus nichts.

## Rechtsprechung

Am 31. Dezember 2026 im RIS nach ‚Katastrophenhilfe-Medaille‘ bei OGH, VwGH, VfGH, BVwG und LVwG gesucht: kein Treffer.

## Befunde

* **Bronze nur einmal, obwohl für mehrmaligen Einsatz (`verleihbar_bisher_nein`)**: § 1 Abs 3 gilt für jede Stufe.
* **Nie ein Ja (`verleihbar_nie_ja`)**: § 1 Abs 1 sagt „kann“, und Abs 2 verlangt weitere Voraussetzungen; aus der fehlenden früheren Verleihung folgt nicht,
  dass verliehen werden darf.
* **Eine getilgte Verurteilung schließt nicht aus (`ausschlussDurchStrafe`)**: Mit der Tilgung erlöschen die gesetzlichen Nachteile der
  Verurteilung (§ 1 Abs 2 Tilgungsgesetz 1972, Lesart für § 1 Abs 4). Alle Merkmale sind Pflichteingaben.

## Wortlautfrage ohne Rechtssatz

Die Bronze-Stufe gilt „für mehrmaligen Einsatz“, § 1 Abs 3 lässt sie aber nur einmal zu. Das Modell folgt dem Abs 3 (Wortlaut) und nimmt keine Ausnahme an.

## Nicht modelliert

* § 1 Abs 1 und 2: kein Anspruch („kann“); die Voraussetzungen der Stufen (mehrmaliger Einsatz, besondere Leistungen, Lebensgefahr) sind Wertungen.
* § 2 (Gestaltung, Band): keine Frist, keine Rechtsfolge.
* § 3 (Verleihung durch die Landesregierung, Vorschlag, Überreichung, Abs 5 entfallen): Zuständigkeit und Verfahren.
* § 3a (Verordnungsermächtigung): nur Ermächtigung.
* § 4 (Eigentum, Tragen, keine Rückgabepflicht nach dem Tod): Rechtsfolgen ohne Zahl.
* § 5 (Aberkennung, wenn später Tatsachen bekannt werden, die der Verleihung entgegenstanden): nicht gerechnet; die Eingabe hätte dieselben Merkmale wie § 1 Abs 4.
* § 6, § 6a (Gemeinde, Bezeichnungen) und § 8 (Außerkrafttreten des Hochwassermedaillen-Gesetzes 1965).
-/

-- Modultabelle: Stmk. Katastrophenhilfe-Medaille § 1 Abs 2 bis 4 (Stufen, eine Verleihung je Stufe, Ausschluss) | `verleihbar_bisher_nein`

namespace AustrianLawLean.StmkKatMedaille.Verleihung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Stufen des § 1 Abs 2: Bronze (mehrmaliger Einsatz), Silber (besondere Leistungen), Gold (hervorragende Leistungen unter Lebensgefahr). -/
inductive Stufe where
  | bronze
  | silber
  | gold
  deriving DecidableEq, Repr

/-- § 1 Abs 3: dieselbe Stufe nur einmal. `bisher` nennt die Stufen, die diese Person schon hat (Tatsache, Eingabe). Ohne frühere Verleihung `offen`:
Ob verliehen wird, ist Ermessen (Abs 1 „kann“) und hängt von den Leistungen nach Abs 2 ab.

@key 20000414/p1/abs1/satz1
@key 20000414/p1/abs3/satz1
@nicht-modelliert 20000414/p1/abs1/satz2: Zweck der Auszeichnung, keine Rechtsfolge
@nicht-modelliert 20000414/p1/abs2: Zuordnung der Stufen zu Leistungen, Wertung -/
def verleihbar (stufe : Stufe) (bisher : List Stufe) : Wertung :=
  if stufe ∈ bisher then .nein else .offen

/-- § 1 Abs 4: der Ausschluss gilt nur mit allen Merkmalen und nur, solange die Verurteilung nicht getilgt ist (§ 1 Abs 2 TilgG 1972). `stichtag` ist der Tag der Verleihung. Vor dem 4. 5. 2019 gab es die Vorschrift in der
gelesenen früheren Fassung nicht: `nein`. `nein` heißt hier nur ‚kein Ausschluss nach dieser Vorschrift‘.

@key 20000414/p1/abs4 -/
def ausschlussDurchStrafe (stichtag : Datum) (rechtskraeftig unbedingt ueberEinJahr vorsatz offizial getilgt : Bool) : Wertung :=
  if Datum.le stichtag ⟨2019, 5, 3⟩ then .nein
  else if rechtskraeftig && unbedingt && ueberEinJahr && vorsatz && offizial && !getilgt then .ja
  else .nein

/-- Eine schon verliehene Stufe wird nicht noch einmal verliehen. -/
theorem verleihbar_bisher_nein (stufe : Stufe) (bisher : List Stufe) (h : stufe ∈ bisher) : verleihbar stufe bisher = .nein := by
  simp [verleihbar, h]

/-- Aus der Verleihungsgeschichte allein folgt nie, dass verliehen werden darf. -/
theorem verleihbar_nie_ja (stufe : Stufe) (bisher : List Stufe) : verleihbar stufe bisher ≠ .ja := by
  unfold verleihbar
  split <;> decide

-- Ausgewiesen: Stufen und Mehrfachverleihung.
example : verleihbar .bronze [.silber] = .offen := by decide

example : verleihbar .bronze [.bronze, .gold] = .nein := by decide

example : verleihbar .gold [] = .offen := by decide

-- Ausschluss: alle Merkmale zugleich, und die Fassung ab 4. 5. 2019.
example : ausschlussDurchStrafe ⟨2020, 1, 1⟩ true true true true true false = .ja := by decide

example : ausschlussDurchStrafe ⟨2020, 1, 1⟩ true false true true true false = .nein := by decide

example : ausschlussDurchStrafe ⟨2020, 1, 1⟩ true true true true false false = .nein := by decide

example : ausschlussDurchStrafe ⟨2020, 1, 1⟩ true true true true true true = .nein := by decide

example : ausschlussDurchStrafe ⟨2019, 5, 3⟩ true true true true true false = .nein := by decide

example : ausschlussDurchStrafe ⟨2019, 5, 4⟩ true true true true true false = .ja := by decide

end AustrianLawLean.StmkKatMedaille.Verleihung
