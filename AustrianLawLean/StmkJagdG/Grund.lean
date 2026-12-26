import AustrianLawLean.JagdFischerei.Grundstueck

/-!
# Steiermärkisches Jagdgesetz 1986: Ruhen der Jagd auf umschlossenen Grundstücken (§ 55)

Fassung: RIS, Landesrecht Steiermark, geltende Fassung am 25. Dezember 2026. Steiermärkisches Jagdgesetz 1986, Gesetzesnummer 20000850.
Dokumentnummer: § 55 (`LST40032045`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 55 Abs 3 (Auszug):** „Auf Grundstücken, welche zu einem Gemeindejagdgebiet gehören und durch eine natürliche oder künstliche, ständige Umfriedung
  (Hecke, Gitter, Mauer u. dgl.) derart umschlossen sind, dass der Zutritt dritter Personen ohne Verletzung oder Übersetzung der
  Umfriedung auf keinem anderen Weg als durch die angebrachten schließbaren Türen oder Tore möglich erscheint, ruht die Jagd während der
  Jagdpachtzeit, […]“
* **§ 55 Abs 4:** „Zu den vorbezeichneten Grundstücken sind jene nicht zu rechnen, welche durch landesübliche Zäune gegen den Eintritt oder den
  Austritt des Weideviehes verhagt sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (Norm „JagdG Stmk 1986 §55“): 3 Rechtssätze des VwGH, 1 Entscheidung eines Landesverwaltungsgerichts (nicht
ausgewertet).

## Befunde

* **Nur im Gemeindejagdgebiet (`eigenjagd_nicht`):** Abs 3 nennt nur Grundstücke eines Gemeindejagdgebiets.
* **Zaun mit Toren reicht (`gemeindejagd_reicht`):** Ein Weidezaun genügt nicht (`stmk_weidezaun_ruht_nicht`).

## Nicht modelliert

* Friedhöfe, öffentliche Anlagen, Verkehrswege, Sportplätze und Gehege; Ausnahmen, die die Behörde anordnet; die Folgen des Ruhens für Wild und Jagdberechtigte.
* § 55 Abs 1 (Schießverbot nahe Häusern und Ortschaften, kein Ruhen) und die Verständigung im Wege des Gemeindeamts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 55 Steiermärkisches Jagdgesetz 1986: Ruhen der Jagd auf umschlossenen Grundstücken im Gemeindejagdgebiet | `eigenjagd_nicht`

namespace AustrianLawLean.StmkJagdG.Grund

open AustrianLawLean.JagdFischerei.Grundstueck

/-- § 55 Abs 3 und 4. `gemeindejagd`: Das Grundstück gehört zu einem Gemeindejagdgebiet. -/
def ruhen (g : Grundstueck) (gemeindejagd : Bool) : Ruhen :=
  if gemeindejagd && g.fest && g.nurDurchTore && !g.nurWeidezaun then .nachVerstaendigung
  else .keines

theorem eigenjagd_nicht (g : Grundstueck) : ruhen g false = .keines := by simp [ruhen]

/-- § 55 Abs 4: Ein Weidezaun genügt nicht. -/
theorem stmk_weidezaun_ruht_nicht (g : Grundstueck) (j : Bool) (hw : g.nurWeidezaun = true) : ruhen g j = .keines := by
  simp [ruhen, hw]

/-- Gegenprobe: Ohne Tore (nurDurchTore fehlt) kein Ruhen. -/
theorem ohne_tore_ruht_nicht (g : Grundstueck) (j : Bool) (ht : g.nurDurchTore = false) : ruhen g j = .keines := by
  simp [ruhen, ht]

/-- Im Gemeindejagdgebiet reicht ein fester Zaun mit Toren. -/
theorem gemeindejagd_reicht :
    ruhen { leer with fest := true, nurDurchTore := true } true = .nachVerstaendigung := by decide

end AustrianLawLean.StmkJagdG.Grund
