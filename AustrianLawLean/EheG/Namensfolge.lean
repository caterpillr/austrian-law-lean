import AustrianLawLean.ABGB.Name

/-!
# Familienname nach der Scheidung (§ 62 EheG, Art II BGBl 412/1975, § 93a ABGB)

§ 62 nennt nur die geschiedene Frau; seit 1975 gilt er sinngemäß auch für den geschiedenen Mann. Er ordnet an, dass der Name des
anderen behalten wird; § 93a Abs 2 ABGB erlaubt, stattdessen einen früher geführten Namen wieder anzunehmen.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 62 (`NOR12024802`), Art. 2 (`NOR40140928`)
(Art II BGBl 412/1975); ABGB § 93a (`NOR40146691`).

Zitate:
* **§ 62 EheG:** „Die geschiedene Frau behält den Familiennamen des Mannes.“
* **Art II BGBl 412/1975:** „Die folgenden Bestimmungen gelten sinngemäß auch für den geschiedenen Ehemann“, darunter die §§ 62
  bis 65 und 105.
* **§ 93a Abs 2 ABGB:** „Wird die Ehe aufgelöst, so können die Ehegatten jeden früher rechtmäßig geführten Familiennamen wieder
  annehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 62: 0 Treffer. Das heißt nur, dass unter dieser Norm nichts verzeichnet ist.

## Spannungen

### § 62 nennt nur die Frau, § 93a ABGB beide Ehegatten

**Art:** Ergänzung
**Wortlaut:** § 62 („die geschiedene Frau“); § 93a Abs 2 ABGB („die Ehegatten“).
**Rechtsprechung:** keine gefunden.
**Modell:** `nameNachScheidung` behandelt beide gleich (Art II BGBl 412/1975).

## Annahmen

* Die §§ 63 bis 65 (Verbot, Wiederannahme) sind aufgehoben (§ 65 durch BGBl 25/1995) und werden nicht gerechnet.
* Haben die Ehegatten nie einen gemeinsamen Namen geführt, hat § 62 nichts zu regeln: das Ergebnis ist der eigene Name.

## Nicht modelliert

* §§ 93 bis 93c ABGB im Übrigen (Wiederannahme, Erklärungen), siehe `ABGB.Name`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 62 EheG (Name nach Scheidung) | `ehegNameBleibtOhneErklaerung`

namespace AustrianLawLean.EheG.Namensfolge

open AustrianLawLean.ABGB.Name (Name wiederannahmeMoeglich)

/-- § 62 mit § 93a Abs 2 ABGB: Der Name nach der Scheidung. `gefuehrt`: der in der Ehe geführte Name; `frueher`: früher
    rechtmäßig geführte Namen; `wieder`: die Erklärung der Wiederannahme (`none`: keine). `none`: die verlangte Wiederannahme
    ist nicht möglich.
    * @key 10001871/p62/t1
    * @key 10001871/art2/t1/satz1
    * @key 10001871/art2/z1
    * @key 10001622/p93a/abs2
    * @nicht-modelliert 10001622/p93a/abs1: Neubestimmung bei Namensänderung eines Ehegatten; siehe `ABGB.Name`.
    * @nicht-modelliert 10001622/p93a/abs3: Anpassung an das Geschlecht; ohne Bezug zur Scheidung. -/
def nameNachScheidung (gefuehrt : Name) (frueher : List Name) (wieder : Option Name) : Option Name :=
  match wieder with
  | none => some gefuehrt
  | some n => if wiederannahmeMoeglich frueher n then some n else none

/-- Ohne Erklärung bleibt der in der Ehe geführte Name, mit Erklärung nur ein früher geführter. -/
theorem ehegNameBleibtOhneErklaerung :
    nameNachScheidung ["Huber"] [["Berger"]] none = some ["Huber"] ∧
    nameNachScheidung ["Huber"] [["Berger"]] (some ["Berger"]) = some ["Berger"] ∧
    nameNachScheidung ["Huber"] [["Berger"]] (some ["Mayer"]) = none := by decide

end AustrianLawLean.EheG.Namensfolge
