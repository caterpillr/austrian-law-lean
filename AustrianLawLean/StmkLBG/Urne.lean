import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Leichenbestattungsgesetz 2010: Urne außerhalb des Friedhofs

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Leichenbestattungsgesetz 2010, Gesetzesnummer 20000024, Fassung vom 25. Dezember 2026,
CC BY 4.0: § 24 (`LST40000225`).

**§ 24 Abs 3:** „Mit Bewilligung der Gemeinde des Ortes, an dem die Urne beigesetzt bzw. verwahrt werden soll, können die
Aschenreste (Urne) auch außerhalb eines Friedhofes, eines Urnenhaines oder einer Urnenhalle beigesetzt bzw. verwahrt werden.
Diese Bewilligung ist zu erteilen, wenn mit Sicherheit erwartet werden kann, dass sie nicht missbraucht wird und die
beabsichtigte Beisetzungs- bzw. Verwahrungsart nicht gegen Anstand und gute Sitten verstößt.“

**§ 24 Abs 5:** „Das Vergraben oder Verstreuen der Asche von Verstorbenen ist nur in dafür genehmigten Bestattungsanlagen
zulässig“.

**Befund:** Die Urne daheim gibt es nur, wenn sicher kein Missbrauch zu erwarten ist und Anstand und gute Sitten gewahrt
bleiben (`stmk_urne_voraussetzungen`).

## Rechtsprechung

Zu diesem Gesetz wurde keine Entscheidung ausgewertet; wer ohne Landesregel entscheidet, siehe `Bestattung.Uebersicht`.

## Nicht modelliert

* § 24 Abs 3 letzte Sätze (§ 17 Abs 1 sinngemäß, Auflagen), Abs 1, 2 und 4, Überführung (§ 25).
* Eine Teilmenge der Asche, eine Mindestzeit und eine Zahl zur Ruhezeit nennt das Gesetz nicht (Negativbefund; § 36 lässt die
  Friedhofsordnung den Turnus der Wiederbelegung regeln).
-/

-- Modultabelle: § 24 Abs 3 und 5 Steiermärkisches Leichenbestattungsgesetz (Urne außerhalb, Verstreuen) | `verstreuen_nur_genehmigt`

namespace AustrianLawLean.StmkLBG.Urne

open AustrianLawLean.Grundlagen.Wertung Wertung

/-- § 24 Abs 3: Ist die Bewilligung der Gemeinde zu erteilen? -/
def urneBewilligungW (sicherKeinMissbrauch verstoesst : Wertung) : Wertung :=
  und sicherKeinMissbrauch (nicht verstoesst)

/-- § 24 Abs 5: Vergraben oder Verstreuen der Asche nur in dafür genehmigten Bestattungsanlagen. -/
def ascheAusbringenZulaessig (genehmigteBestattungsanlage : Bool) : Bool := genehmigteBestattungsanlage

/-- **§ 24 Abs 5:** Außerhalb einer genehmigten Bestattungsanlage darf die Asche nicht vergraben oder verstreut werden. -/
theorem verstreuen_nur_genehmigt : ascheAusbringenZulaessig false = false := rfl

/-- **§ 24 Abs 3:** Beide Voraussetzungen müssen erfüllt sein. -/
theorem stmk_urne_voraussetzungen :
    urneBewilligungW .ja .nein = .ja ∧ urneBewilligungW .nein .nein = .nein ∧ urneBewilligungW .ja .ja = .nein := by decide

end AustrianLawLean.StmkLBG.Urne
