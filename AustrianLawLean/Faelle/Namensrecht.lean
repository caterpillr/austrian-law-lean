import AustrianLawLean.ABGB.Name
import AustrianLawLean.NAeG.Namensaenderung

/-!
# Fall 1.9: Berger heiratet Wieser-Hofer, und das Kind braucht einen Namen

## Sachverhalt

Anna Berger und Ben Wieser-Hofer heiraten im Frühjahr 2027. Anna möchte den Namen Berger behalten, Ben
den Namen Wieser-Hofer ungern aufgeben. Sie überlegen drei Möglichkeiten: nichts erklären, „Berger“ als
gemeinsamen Namen wählen oder „Berger-Wieser“ als gemeinsamen Namen. Ben fragt außerdem, ob er statt
„Wieser-Hofer“ „Berger-Wieser“ führen darf, wenn sie „Berger“ wählen, und ob auch „Berger-Wieser-Hofer“
ginge. Später kommt Mia zur Welt. Dann fragt Annas Freundin Clara Huber, die mit ihrer Partnerin Dora Moser in
einer eingetragenen Partnerschaft lebt, ob die beiden einen gemeinsamen Namen führen dürfen. Annas Bruder
Emil, Staatsbürger, möchte schließlich seinen Familiennamen (den er vor fünf Jahren auf eigenen Antrag
erhalten hat) schon wieder ändern: einmal aus Lust an einem neuen Namen, einmal um zum früheren Namen
„Brandl-Kogler“ zurückzukehren.

## Was der Fall zeigt

* **Drei Wege bei der Heirat (`ohne_erklaerung`, `gemeinsam_berger`, `gemeinsam_doppelname`):** Ohne
  Erklärung behält jeder seinen Namen (§ 93 Abs 1 ABGB). Wählen sie „Berger“, führen beide Berger. Wählen sie
  „Berger-Wieser“, ist das ein Doppelname aus je einem Teil beider Namen mit zwei Teilen (§ 93 Abs 2 ABGB).
* **Doppelname für den anderen (`ben_haengt_an`, `drei_teile_nein`):** Wählen sie „Berger“, kann Ben nach
  § 93 Abs 3 ABGB „Berger-Wieser“ führen (nur einen Teil seines mehrteiligen Namens), aber nicht
  „Berger-Wieser-Hofer“: Ben darf von seinem mehrteiligen Namen nur einen Teil verwenden, der Doppelname
  hat also höchstens zwei Teile (`ben_haengt_an`, `drei_teile_nein`). Als gemeinsamer Name wären drei Teile
  ebenfalls unzulässig (`ehenamen`).
* **Einmaligkeit (`einmalig`):** Haben sie einmal bestimmt, ist eine weitere Bestimmung nach §§ 93, 93a
  ABGB nicht zulässig (§ 93b ABGB). Ob nach einer späteren Scheidung jeder noch einen früher rechtmäßig geführten
  Namen wieder annehmen könnte (§ 93a Abs 2), obwohl schon bestimmt wurde, hängt davon ab, ob § 93b die
  Wiederannahme neben der Bestimmung zählt; das Modell zählt beides zusammen (offen).
* **Das Kind (`mia_*`):** Ohne Bestimmung heißt Mia wie ihre Mutter (§ 155 Abs 3). Führen die Eltern den gemeinsamen
  Namen Berger, heißt Mia Berger (§ 155 Abs 1). Hat Ben den Doppelnamen „Berger-Wieser“, kann dieser auch zu
  Mias Namen bestimmt werden (§ 155 Abs 1 Satz 2). Eine zweite Bestimmung geht nur aus einem Anlass nach § 157
  Abs 2 (etwa weil die Eltern einander heiraten).
* **Eingetragene Partnerschaft (`clara_dora`):** Eingetragene Partner behalten ihren Namen (§ 7 EPG); im
  Modell gibt es keinen gemeinsamen Familiennamen.
* **Namensänderung auf Antrag (`emil_*`):** Der bloße Wunsch (§ 2 Abs 1 Z 11 NÄG) genügt als Grund, aber die
  eigene Änderung vor fünf Jahren sperrt ihn (§ 3 Abs 1 Z 8). Die Rückkehr zum früheren Namen „Brandl-Kogler“
  (§ 2 Abs 1 Z 5) ist von dieser Sperre ausgenommen und wird auch nicht an den zwei Namen scheitern (§ 3
  Abs 2 Z 1), die in Emils beantragtem Namen stecken.

## Verwendete Normen

RIS, Fassung vom 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
ABGB §§ 93 (`NOR40146690`), 93a (`NOR40146691`), 93b (`NOR40146692`), 93c (`NOR40146693`), 155
(`NOR40146742`), 156 (`NOR40192984`), 157 (`NOR40146752`); EPG § 7 (`NOR40112708`); NÄG § 1
(`NOR40257127`), § 2 (`NOR40217799`), § 3 (`NOR40217800`).

## Nicht modelliert

* Die Reihenfolge der Teile im Doppelnamen (im Gesetz nicht geregelt) und die Schreibweise im Einzelnen.
* Die Erklärung vor dem Standesbeamten im Einzelnen (§ 93c ABGB), Verfahren, Behörde und Gebühren des
  Namensänderungsverfahrens (im RIS-Text der §§ 1 bis 3 NÄG nicht enthalten).
* Dass „Brandl-Kogler“ im Inland üblich ist (§ 3 Abs 1 Z 2); angenommen, kein weiteres Hindernis.
* Vornamen, Ehegattenname nach der Scheidung im Einzelnen, Auswirkungen auf Mias Namen, wenn Emil Vater
  wäre.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Namensrecht

open ABGB.Name NAeG.Namensaenderung

def anna : Name := ["Berger"]
def ben : Name := ["Wieser", "Hofer"]

/-- Ohne Erklärung behält jeder seinen Namen. -/
theorem ohne_erklaerung : ehenamen anna ben .keine = some (anna, ben) := by decide

/-- Gemeinsamer Name Berger. -/
theorem gemeinsam_berger : ehenamen anna ben (.gemeinsam ["Berger"]) = some (["Berger"], ["Berger"]) := by
  decide

/-- Gemeinsamer Doppelname Berger-Wieser (je ein Teil beider Namen, zwei Teile). -/
theorem gemeinsam_doppelname :
    ehenamen anna ben (.gemeinsam ["Berger", "Wieser"]) =
      some (["Berger", "Wieser"], ["Berger", "Wieser"]) ∧
    anzeige ["Berger", "Wieser"] = "Berger-Wieser" := by
  decide

/-- Ben führt bei gemeinsamem Namen Berger den Doppelnamen Berger-Wieser (§ 93 Abs 3 ABGB); bei
    mehrteiligem eigenem Namen muss er einen Teil wählen. -/
theorem ben_haengt_an :
    ehegattenDoppelname ["Berger"] ben (some "Wieser") true = some ["Berger", "Wieser"] ∧
    ehegattenDoppelname ["Berger"] ben none true = none := by
  decide

/-- Drei Teile gehen nicht, weder als gemeinsamer Name noch als Doppelname nach Abs 3. -/
theorem drei_teile_nein :
    ehenamen anna ben (.gemeinsam ["Berger", "Wieser", "Hofer"]) = none ∧
    ehegattenDoppelname ["Berger", "Wieser"] ben (some "Hofer") true = none ∧
    (ehegattenDoppelname ["Berger"] ben (some "Hofer") true).map List.length = some 2 := by
  decide

/-- Eine zweite Bestimmung ist nach § 93b ABGB ausgeschlossen. -/
theorem einmalig : bestimmungZulaessig 0 = true ∧ bestimmungZulaessig 1 = false := by decide

/-- Mia heißt ohne Bestimmung wie ihre Mutter, mit gemeinsamem Namen wie die Eltern. -/
theorem mia_ohne_bestimmung : kindName none [] anna ben none = some anna := by decide

theorem mia_gemeinsamer_name : kindName (some ["Berger"]) [] anna ben none = some ["Berger"] := by decide

/-- Der Doppelname eines Elternteils kann zum Namen des Kindes bestimmt werden. -/
theorem mia_doppelname_eines_elternteils :
    kindName (some ["Berger"]) [["Berger", "Wieser"]] anna ben (some ["Berger", "Wieser"]) =
      some ["Berger", "Wieser"] ∧
    kindName (some ["Berger"]) [] anna ben (some ["Berger", "Wieser"]) = none := by
  decide

/-- Neubestimmung nur aus Anlass (§ 157 Abs 2 ABGB), hier die Heirat der Eltern. -/
theorem mia_neubestimmung :
    kindNeubestimmungZulaessig true false true false = true ∧
    kindNeubestimmungZulaessig true false false false = false := by
  decide

/-- Clara und Dora behalten ihre Namen (§ 7 EPG). -/
theorem clara_dora : epgNamen ["Huber"] ["Moser"] = (["Huber"], ["Moser"]) := by decide

/-- Emil, Staatsbürger, hat seinen Namen vor 60 Monaten auf eigenen Antrag erhalten (Hindernis Z 8). -/
def emilHindernis : Hindernisse := { monateSeitEigenerAenderung := some 60 }

/-- Der Wunsch allein scheitert an der Zehn-Jahres-Sperre. -/
theorem emil_wunsch :
    entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z11], hindernisse := emilHindernis } =
      .versagt [Versagung.z8] := by
  decide

/-- Die Rückkehr zum früheren Namen Brandl-Kogler (zwei Namen) wird bewilligt: Z 5 ist von der Sperre und
    von Z 4 ausgenommen. -/
theorem emil_rueckkehr :
    entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z5],
                 hindernisse := { emilHindernis with mehrereNamen := true } } = .bewilligen := by
  decide

end AustrianLawLean.Faelle.Namensrecht
