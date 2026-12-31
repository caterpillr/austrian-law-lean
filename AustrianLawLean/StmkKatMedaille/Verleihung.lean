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

Maßgeblich ist der Tag der Verleihung (`stichtag`). Vor dem 4. 5. 2019 gab es in der gelesenen früheren Fassung keinen Ausschluss durch Verurteilung; die Ausschlussfunktion sagt dort `nein` („kein Ausschluss nach dieser Vorschrift“). Der frühere Abs 1 (Tatbestand: Naturkatastrophen) ist für Verleihungen davor nicht gerechnet.
§ 3 ist seit 28. 6. 2023 geändert; das Modell übernimmt daraus nichts.

## Rechtsprechung

Keine Entscheidung zur Medaille im Modell; die Abfrage ist ausstehend (Prüfblatt Abschnitt 3).

## Befunde

* **Eine Stufe nur einmal (`verleihbar`)**: Die Stufe ist das Merkmal; ist sie schon einmal verliehen, ist eine weitere Verleihung in dieser Stufe `nein`.
  Die anderen Stufen bleiben davon unberührt. Das Modell prüft nur diese Grenze; ob die Bedingungen der Stufe (mehrmaliger Einsatz, besondere
  Leistungen, Lebensgefahr) erfüllt sind, ist eine Tatsache des Einzelfalls und nicht eingerechnet.
* **Der Ausschluss braucht fünf Merkmale zugleich (`ausschlussDurchStrafe`)**: rechtskräftig, unbedingt, mehr als ein Jahr, Vorsatz und Offizialdelikt.
  Fehlt eines, schließt die Verurteilung die Verleihung nach dieser Vorschrift nicht aus. Jedes Merkmal ist eine Eingabe, keine Voreinstellung.
* **„Mehr als einem Jahr“ wird als Tatsache eingegeben**: Ob eine Strafe länger als ein Jahr ist, entscheidet der Aufrufer nach dem Urteil.

## Wortlautfrage ohne Rechtssatz

Die Bronze-Stufe gilt „für mehrmaligen Einsatz“, § 1 Abs 3 lässt sie aber nur einmal zu. Das Modell folgt dem Abs 3 (Wortlaut) und nimmt keine Ausnahme an.

## Nicht modelliert

* § 1 Abs 1: kein Anspruch („kann“); das Gesetz gibt kein Recht auf Verleihung.
* § 2 (Gestaltung, Band): keine Frist, keine Rechtsfolge.
* § 3 (Verleihung durch die Landesregierung, Vorschlag, Überreichung, Abs 5 entfallen): Zuständigkeit und Verfahren.
* § 3a (Verordnungsermächtigung): nur Ermächtigung.
* § 4 (Eigentum, Tragen, keine Rückgabepflicht nach dem Tod): Rechtsfolgen ohne Zahl.
* § 5 (Aberkennung, wenn später Tatsachen bekannt werden, die der Verleihung entgegenstanden): nicht gerechnet; die Eingabe hätte dieselben Merkmale wie § 1 Abs 4.
* § 6, § 6a (Gemeinde, Bezeichnungen) und § 8 (Außerkrafttreten des Hochwassermedaillen-Gesetzes 1965).
-/

namespace AustrianLawLean.StmkKatMedaille.Verleihung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Stufen des § 1 Abs 2: Bronze (mehrmaliger Einsatz), Silber (besondere Leistungen), Gold (hervorragende Leistungen unter Lebensgefahr). -/
inductive Stufe where
  | bronze
  | silber
  | gold
  deriving DecidableEq, Repr

/-- § 1 Abs 3: dieselbe Stufe nur einmal. `bisher` nennt die Stufen, die diese Person schon hat (Tatsache, Eingabe). -/
def verleihbar (stufe : Stufe) (bisher : List Stufe) : Wertung :=
  if stufe ∈ bisher then .nein else .ja

/-- § 1 Abs 4: der Ausschluss gilt nur mit allen fünf Merkmalen. `stichtag` ist der Tag der Verleihung. Vor dem 4. 5. 2019 gab es die Vorschrift in der
gelesenen früheren Fassung nicht: `nein`. `nein` heißt hier nur „kein Ausschluss nach dieser Vorschrift“. -/
def ausschlussDurchStrafe (stichtag : Datum) (rechtskraeftig unbedingt ueberEinJahr vorsatz offizial : Bool) : Wertung :=
  if Datum.le stichtag ⟨2019, 5, 3⟩ then .nein
  else if rechtskraeftig && unbedingt && ueberEinJahr && vorsatz && offizial then .ja
  else .nein

/-- Verleihung nur bei einer Stufe, die noch nicht verliehen ist: ein Ergebnis `ja` setzt voraus, dass die Stufe nicht in `bisher` steht. -/
theorem verleihbar_ja_nicht_bisher (stufe : Stufe) (bisher : List Stufe) (h : verleihbar stufe bisher = .ja) : stufe ∉ bisher := by
  intro hm
  unfold verleihbar at h
  simp [hm] at h

-- Ausgewiesen: Stufen und Mehrfachverleihung.
example : verleihbar .bronze [.silber] = .ja := by decide

example : verleihbar .bronze [.bronze, .gold] = .nein := by decide

example : verleihbar .gold [] = .ja := by decide

-- Ausschluss: alle fünf Merkmale zugleich, und die Fassung ab 4. 5. 2019.
example : ausschlussDurchStrafe ⟨2020, 1, 1⟩ true true true true true = .ja := by decide

example : ausschlussDurchStrafe ⟨2020, 1, 1⟩ true false true true true = .nein := by decide

example : ausschlussDurchStrafe ⟨2020, 1, 1⟩ true true true true false = .nein := by decide

example : ausschlussDurchStrafe ⟨2019, 5, 3⟩ true true true true true = .nein := by decide

example : ausschlussDurchStrafe ⟨2019, 5, 4⟩ true true true true true = .ja := by decide

end AustrianLawLean.StmkKatMedaille.Verleihung
