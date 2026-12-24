import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NO.Disziplinar
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Notare: Löschung von Strafen in den Verzeichnissen (§ 179 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, NO (Gesetzesnummer `10001677`): § 179 (`NOR40015858`).

Zitate:
* **§ 179 NO:**
  * § 179 Abs 1: „In den Verzeichnissen der Notare und der Notariatskandidaten sind auf Antrag des Bestraften zu löschen:“
  * § 179 Abs 1 lit a: „Ordnungsstrafen und schriftliche Verweise nach dreijähriger tadelloser Führung,“
  * § 179 Abs 1 lit b: „andere Disziplinarstrafen mit Ausnahme der Amtsentsetzung oder der Streichung aus dem Verzeichnis der Notariatskandidaten nach zehnjähriger tadelloser Führung.“
  * § 179 Abs 2: „Die Entscheidung über die Löschung von Ordnungsstrafen steht der Notariatskammer zu, in deren Sprengel der Bestrafte seinen Amtssitz hat oder in deren Verzeichnis der Notariatskandidat eingetragen ist. Über die Löschung von Disziplinarstrafen hat nach Anhörung der Notariatskammer jenes Disziplinargericht zu entscheiden, das in erster Instanz eingeschritten ist; von der Löschung ist die Notariatskammer zu verständigen.“
  * § 179 Abs 3: „Auf eine gelöschte Strafe darf nicht mehr Bedacht genommen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, Rechtssätze: `NO §179` 6 Treffer (RS0045070, RS0045795, RS0045799, RS0071108, RS0071122, RS0029450). Sie betreffen einen früheren § 179
über die Gebühren des Notars und sind nicht auf die Löschung von Strafen anzuwenden.

## Spannungen

**Wortlautfragen:**
* Der Beginn der ‚tadellosen Führung‘ steht nicht im Gesetz (Tag der Verhängung, Rechtskraft oder Vollzug). Die Funktion nimmt den Beginn als Eingabe.
* Schriftliche Verweise sind Disziplinarstrafen (§ 158 Abs 1 Z 1), stehen aber mit den Ordnungsstrafen in lit a; über die Löschung eines Verweises entscheidet nach Abs 2 Satz 2 das
  Disziplinargericht, obwohl für ihn die dreijährige Frist gilt (`verweis_drei_jahre_disziplinargericht`).

## Befunde

* Entsetzung und Streichung werden nicht gelöscht: lit b nimmt sie aus und lit a nennt sie nicht (`entsetzung_nie_loeschbar`).
* Die Löschung ist ein Antragsrecht; von Amts wegen wird nicht gelöscht.
* Die Suspension (auch die verbüßte) ist eine andere Disziplinarstrafe und daher nach zehn Jahren löschbar.

**Annahmen:**
* Die Führung ist eine Wertung über den ganzen Zeitraum; ‚nach dreijähriger‘ ist erfüllt, wenn der Tag drei Jahre nach dem Beginn erreicht ist.

## Nicht modelliert

* Keine Bestimmung des § 179.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 179 NO (Löschung von Strafen: Fristen, Zuständigkeit, Wirkung) | `verweis_drei_jahre_disziplinargericht`, `entsetzung_nie_loeschbar`, `geloeschte_strafen_zaehlen_nicht`

namespace AustrianLawLean.NO.Loeschung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.Disziplinar (Disziplinarstrafe Ordnungsstrafe)

/-- Die eingetragene Strafe. -/
inductive Strafe179 where
  | ordnungsstrafe (s : Ordnungsstrafe)
  | disziplinarstrafe (s : Disziplinarstrafe)
  deriving DecidableEq, Repr

/-- § 179 Abs 1: Wie viele Jahre tadelloser Führung die Löschung verlangt; `none`, wenn die Strafe nicht gelöscht wird.
    @key 10001677/p179/abs1/lita
    @key 10001677/p179/abs1/litb -/
def jahre179 : Strafe179 → Option Nat
  | .ordnungsstrafe _ => some 3
  | .disziplinarstrafe .schriftlicherVerweis => some 3
  | .disziplinarstrafe .entsetzung => none
  | .disziplinarstrafe .streichung => none
  | .disziplinarstrafe _ => some 10

/-- § 179 Abs 1: Ist die Strafe zu löschen? Auf Antrag, wenn die Führung seit `tadellosSeit` tadellos war und die Jahre erreicht sind. `.nein`
    heißt nur, dass Abs 1 die Löschung nicht verlangt.
    @key 10001677/p179/abs1/satz1 -/
def zuLoeschen179 (s : Strafe179) (antrag : Bool) (tadellosSeit heute : Datum) (fuehrungTadellos : Wertung) : Wertung :=
  match jahre179 s with
  | none => .nein
  | some n =>
    Wertung.und (Wertung.ofBool (antrag && Datum.le (tadellosSeit.plusJahre n) heute)) fuehrungTadellos

/-- Wer über die Löschung entscheidet. -/
inductive Entscheidet179 where
  /-- Die Kammer des Amtssitzes bzw. der Eintragung. -/
  | notariatskammer
  /-- Das Disziplinargericht erster Instanz nach Anhörung der Kammer; die Kammer ist zu verständigen. -/
  | disziplinargerichtErsterInstanz
  deriving DecidableEq, Repr

/-- § 179 Abs 2: Zuständigkeit nach der Art der Strafe.
    @key 10001677/p179/abs2/satz1
    @key 10001677/p179/abs2/satz2 -/
def zustaendig179 : Strafe179 → Entscheidet179
  | .ordnungsstrafe _ => .notariatskammer
  | .disziplinarstrafe _ => .disziplinargerichtErsterInstanz

/-- § 179 Abs 3: Die Strafen, auf die noch Bedacht genommen werden darf (die gelöschten nicht). Ein Eintrag ist `(Strafe, gelöscht)`.
    @key 10001677/p179/abs3 -/
def beruecksichtigbar179 (eintraege : List (Strafe179 × Bool)) : List Strafe179 :=
  (eintraege.filter (fun e => !e.2)).map (·.1)

/-- Für den schriftlichen Verweis gilt die Dreijahresfrist, zuständig ist aber das Disziplinargericht. -/
theorem verweis_drei_jahre_disziplinargericht :
    jahre179 (.disziplinarstrafe .schriftlicherVerweis) = some 3 ∧
    zustaendig179 (.disziplinarstrafe .schriftlicherVerweis) = .disziplinargerichtErsterInstanz ∧
    zustaendig179 (.ordnungsstrafe .ruege) = .notariatskammer := by
  decide

/-- Entsetzung und Streichung werden auch nach beliebig langer tadelloser Führung nicht gelöscht. -/
theorem entsetzung_nie_loeschbar (antrag : Bool) (von bis : Datum) (w : Wertung) :
    zuLoeschen179 (.disziplinarstrafe .entsetzung) antrag von bis w = .nein ∧
    zuLoeschen179 (.disziplinarstrafe .streichung) antrag von bis w = .nein := by
  simp [zuLoeschen179, jahre179]

/-- Eine gelöschte Strafe fällt aus den berücksichtigbaren heraus, die anderen bleiben. -/
theorem geloeschte_strafen_zaehlen_nicht :
    beruecksichtigbar179 [(.ordnungsstrafe .mahnung, true), (.disziplinarstrafe (.suspension 3), false)]
      = [.disziplinarstrafe (.suspension 3)] := by
  decide

example : zuLoeschen179 (.ordnungsstrafe .ruege) true ⟨2023, 3, 1⟩ ⟨2026, 2, 28⟩ .ja = .nein ∧
    zuLoeschen179 (.ordnungsstrafe .ruege) true ⟨2023, 3, 1⟩ ⟨2026, 3, 1⟩ .ja = .ja ∧
    zuLoeschen179 (.ordnungsstrafe .ruege) false ⟨2023, 3, 1⟩ ⟨2026, 3, 1⟩ .ja = .nein := by
  decide

example : zuLoeschen179 (.disziplinarstrafe (.geldbusse 100)) true ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ .offen = .offen ∧
    zuLoeschen179 (.disziplinarstrafe (.suspension 3)) true ⟨2016, 3, 2⟩ ⟨2026, 3, 1⟩ .ja = .nein := by
  decide

end AustrianLawLean.NO.Loeschung
