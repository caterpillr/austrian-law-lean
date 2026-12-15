/-!
# Landes-Polizeistrafrecht: gemeinsamer Rahmen für Geldstrafe und Ersatzfreiheitsstrafe

Gemeinsame Typen für die Strafrahmen dreier Landesgesetze (Module `WLSG`, `StLSG`, `OoePolStG`).
Die Grenzen kommen aus dem Bundesrecht, nicht aus den Landesgesetzen: Die Landesgesetze sagen
Geldstrafen und (teils) Ersatzfreiheitsstrafen; was sie nicht sagen, bestimmt § 16 Abs 2 VStG.

Fassung VStG 1991, Gesetzesnummer 10005770, RIS, Stand 15. Dezember 2026, CC BY 4.0. § 16 Abs 2
(`NOR12063098`, gültig ab 1. Februar 1991):
* **§ 16 Abs 2 VStG:** „Die Ersatzfreiheitsstrafe darf das Höchstmaß der für die
  Verwaltungsübertretung angedrohten Freiheitsstrafe und, wenn keine Freiheitsstrafe angedroht und
  nicht anderes bestimmt ist, zwei Wochen nicht übersteigen. Eine Ersatzfreiheitsstrafe von mehr als
  sechs Wochen ist nicht zulässig.“

Die Aussage, dass ohne angedrohte Freiheitsstrafe zwei Wochen gelten, ist eine Anwendung des § 16 Abs 2 auf
Landesgesetze. Die Annahme, dass das VStG auf Übertretungen nach Landesrecht anzuwenden ist, ist nicht geprüft:
VStG § 1 und die Vorschrift, die den Anwendungsbereich für die Landesverwaltung regelt, wurden nicht abgerufen.

Keine Rechtsprechung abgefragt (VwGH, 15. Dezember 2026): Suche „Landes-Sicherheitsgesetz“ nur
Rechtssätze ohne Treffer; Suche „Polizeistrafgesetz“ nur Rechtssätze: 24 Treffer, keiner zur
Strafbestimmung des Oö. Polizeistrafgesetzes (VwGH 2002/09/0156 betrifft §§ 58, 60 AVG).

## Befunde

* `essZulaessig_wochen_iff`: Eine Ersatzfreiheitsstrafe von `n` Wochen ist genau dann zulässig, wenn
  `n ≤ 6`; die Grenze liegt bei sechs Wochen, bei sieben nicht mehr.
* `Ersatz.hoechstWochen_nichtBestimmt`: Ohne Regelung im Landesgesetz sind es zwei Wochen (ausgewiesen).

## Nicht modelliert

* Die Ersatzfreiheitsstrafe bei Uneinbringlichkeit wird nicht berechnet, nur ihre Höchstdauer.
* Die Bemessung der Strafe innerhalb des Rahmens (§ 19 VStG) steht nicht hier.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Landespolizeistrafrecht.Rahmen

/-- Die Ersatzfreiheitsstrafe, die ein Landesgesetz für den Fall der Uneinbringlichkeit einer
Geldstrafe anordnet. -/
inductive Ersatz where
  /-- Das Landesgesetz regelt es nicht: es gilt § 16 Abs 2 VStG (zwei Wochen). -/
  | nichtBestimmt
  /-- Das Landesgesetz droht eine Ersatzfreiheitsstrafe bis zu `n` Wochen an. -/
  | wochen (n : Nat)
  /-- Das Landesgesetz schließt sie aus (§ 4a Abs 3 Steiermärkisches Landes-Sicherheitsgesetz). -/
  | verboten
  deriving DecidableEq, Repr

/-- Höchstdauer in Wochen; `none` heißt: keine Ersatzfreiheitsstrafe. Ausgewiesen: die Zuordnung
folgt unmittelbar aus den Konstruktoren. -/
def Ersatz.hoechstWochen : Ersatz → Option Nat
  | .nichtBestimmt => some 2
  | .wochen n => some n
  | .verboten => none

/-- Ein Strafrahmen einer Verwaltungsübertretung: Geldstrafe in ganzen Euro (Höchstbetrag) und die
Ersatzfreiheitsstrafe. -/
structure Strafrahmen where
  geldstrafeEuro : Nat
  ersatz : Ersatz
  deriving DecidableEq, Repr

/-- § 16 Abs 2 VStG: die Ersatzfreiheitsstrafe übersteigt sechs Wochen nie. -/
def Strafrahmen.essZulaessig (r : Strafrahmen) : Bool :=
  match r.ersatz.hoechstWochen with
  | none => true
  | some w => decide (w ≤ 6)

/-- Ausgewiesen: ohne Regelung im Landesgesetz gelten zwei Wochen. -/
theorem Ersatz.hoechstWochen_nichtBestimmt : Ersatz.hoechstWochen .nichtBestimmt = some 2 := rfl

/-- § 16 Abs 2 VStG, beidseitig an der Grenze: sechs Wochen sind zulässig, sieben nicht. -/
theorem essZulaessig_wochen_iff (g n : Nat) :
    (Strafrahmen.mk g (.wochen n)).essZulaessig = true ↔ n ≤ 6 := by
  unfold Strafrahmen.essZulaessig Ersatz.hoechstWochen
  simp

/-- Beispiel für die Grenze: sechs Wochen (zulässig) und sieben Wochen (unzulässig). -/
example : (Strafrahmen.mk 700 (.wochen 6)).essZulaessig = true := by decide

example : (Strafrahmen.mk 700 (.wochen 7)).essZulaessig = false := by decide

/-- Beispiel: der Ausschluss ist kein Verstoß gegen § 16 Abs 2 VStG. -/
example : (Strafrahmen.mk 218 .verboten).essZulaessig = true := by decide

end AustrianLawLean.Landespolizeistrafrecht.Rahmen
