import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EheG.Ehefaehigkeit

/-!
# Nichtigkeit wegen mangelnder Ehefähigkeit und ihre Heilung (§ 22 EheG)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, Ehegesetz (EheG, Gesetzesnummer `10001871`): § 22 (`NOR40270604`, seit 1. August 2025). Frühere Fassungen: § 22 (`NOR40192560`), 1. Juli 2018 bis 31. Juli 2025, und § 22 (`NOR12024737`), bis 30. Juni 2018.

Zitate:
* **§ 22 Abs 1 EheG:** „Eine Ehe ist nichtig, wenn einer der Ehegatten zur Zeit der Eheschließung nicht ehefähig war.“
* **§ 22 Abs 2 EheG:** „Die Ehe ist jedoch als von Anfang an gültig anzusehen, wenn der Ehegatte nach Eintritt der Ehefähigkeit zu erkennen gibt, dass er die Ehe fortsetzen will.“
* **§ 22 Abs 1 EheG in der Fassung 1. Juli 2018 bis 31. Juli 2025** (`NOR40192560`): „Eine Ehe ist nichtig, wenn einer der Ehegatten zur Zeit der Eheschließung nicht ehefähig war und nicht der Aufhebungsgrund des § 35 vorliegt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verhältnis zu vorhandenen Modulen

Ehefähigkeit nach der geltenden Fassung rechnet `EheG.Ehefaehigkeit.ehefaehig` (§ 1); die Klageberechtigung in `EheG.Nichtigkeitsklage`; § 27 EheG verlangt für die Berufung auf die Nichtigkeit ein gerichtliches Urteil (dort). Die Fassung bis 30. Juni 2018 (Geschäfts- und Urteilsfähigkeit) wird hier nicht gerechnet.

## Rechtsprechung

Abfrage am 25. 12. 2026, Justiz: `ris.py judikatur "EheG § 22"`, 4 Treffer. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0128946:** »Die schon zu Beginn der Ehe bestehende Unfähigkeit zum Vollzug des Geschlechtsverkehrs ist kein gesetzlicher Nichtigkeitsgrund.«
* **OGH RS0056335** (zur früheren Fassung: Geschäftsunfähigkeit bei an Imbezillität grenzendem Schwachsinn).
* **Zum Zeitpunkt:** Die Entscheidung des OGH 7 Ob 92/13z stellt auf den Zeitpunkt der Eheschließung ab.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung, die sich aus den gelesenen Rechtssätzen belegen ließe.

## Befunde

* **§ 22 Abs 1: War ein Ehegatte bei der Eheschließung nicht ehefähig, ist die Ehe nichtig, außer sie ist nach Abs 2 geheilt (`minderjaehrig_nichtig`, `volljaehrig_entscheidungsfaehig_nicht_nichtig`).**
* **§ 22 Abs 2: Die Ehe wird geheilt, wenn der betroffene Ehegatte nach Eintritt der Ehefähigkeit zu erkennen gibt, die Ehe fortsetzen zu wollen (`heilung_nach_volljaehrigkeit`, `ohne_erklaerung_keine_heilung`, `erklaerung_vor_ehefaehigkeit_laesst_nichtig`).**
* **Fassung 2018 bis Juli 2025: Liegt der Aufhebungsgrund des § 35 vor, ist die Ehe nicht nichtig (`alte_fassung_paragraf35`).**

**Annahmen:** (1) Die Ehefähigkeit bei der Eheschließung, der Eintritt der Ehefähigkeit und der Fortsetzungswille sind Eingaben. (2) Welche Fassung für eine vor August 2025 geschlossene Ehe nach dem 31. Juli 2025 gilt, ist nicht geklärt; die Fassung ist eine Eingabe (`Fassung22`).

## Nicht modelliert

* Das Verfahren, die Folgen der Nichtigkeit (§§ 31 ff), § 35, ausländische Ehen und ihr Kollisionsrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 EheG (Nichtigkeit mangels Ehefähigkeit, Heilung), OGH RS0128946 | `minderjaehrig_nichtig`, `heilung_nach_volljaehrigkeit`, `alte_fassung_paragraf35`

namespace AustrianLawLean.EheG.NichtigkeitEhefaehigkeit

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Welche Fassung des Abs 1 gerechnet wird. -/
inductive Fassung22 where
  /-- 1. Juli 2018 bis 31. Juli 2025. -/
  | bisJuli2025
  /-- Seit 1. August 2025. -/
  | abAugust2025
  deriving DecidableEq, Repr

/-- § 22 Abs 2: Ist die Ehe geheilt? Der Ehegatte muss die Ehefähigkeit erlangt haben und danach zu erkennen geben, die
    Ehe fortsetzen zu wollen (`erklaertNachEintritt`).
    * @key 10001871/p22/abs2 -/
def geheilt (ehefaehigGeworden erklaertNachEintritt : Wertung) : Wertung := ehefaehigGeworden.und erklaertNachEintritt

/-- § 22 Abs 1 mit Abs 2: Ist die Ehe nichtig? `ehefaehigBeiSchliessung` für den betroffenen Ehegatten;
    `aufhebungsgrund35` wird nur in der Fassung bis Juli 2025 gelesen.
    * @key 10001871/p22/abs1 -/
def nichtig (f : Fassung22) (ehefaehigBeiSchliessung aufhebungsgrund35 ehefaehigGeworden erklaertNachEintritt : Wertung) :
    Wertung :=
  let grund := ehefaehigBeiSchliessung.nicht.und (match f with
    | .bisJuli2025 => aufhebungsgrund35.nicht
    | .abAugust2025 => .ja)
  grund.und (geheilt ehefaehigGeworden erklaertNachEintritt).nicht

/-- **Befund:** Eine mit 17 geschlossene Ehe ist nach geltender Fassung nichtig, solange nicht geheilt. -/
theorem minderjaehrig_nichtig :
    nichtig .abAugust2025 (Wertung.ofBool (Ehefaehigkeit.ehefaehig 17 true)) .nein .nein .nein = .ja := by decide

/-- **Befund:** Volljährig und entscheidungsfähig: nicht nichtig, was immer sonst vorliegt. -/
theorem volljaehrig_entscheidungsfaehig_nicht_nichtig (a b c : Wertung) (f : Fassung22) :
    nichtig f (Wertung.ofBool (Ehefaehigkeit.ehefaehig 18 true)) a b c = .nein := by
  cases f <;> cases a <;> cases b <;> cases c <;> decide

/-- **Befund (Abs 2):** Nach Volljährigkeit erklärter Fortsetzungswille heilt. -/
theorem heilung_nach_volljaehrigkeit : nichtig .abAugust2025 .nein .nein .ja .ja = .nein := by decide

/-- **Befund (Abs 2):** Ohne Fortsetzungswillen keine Heilung; bleibt er offen, ist auch das Ergebnis offen. -/
theorem ohne_erklaerung_keine_heilung :
    nichtig .abAugust2025 .nein .nein .ja .nein = .ja ∧ nichtig .abAugust2025 .nein .nein .ja .offen = .offen := by decide

/-- **Befund (Abs 2):** Eine Erklärung, bevor die Ehefähigkeit eingetreten ist, heilt nicht. -/
theorem erklaerung_vor_ehefaehigkeit_laesst_nichtig : nichtig .abAugust2025 .nein .nein .nein .ja = .ja := by decide

/-- **Befund (alte Fassung):** Mit Aufhebungsgrund nach § 35 war die Ehe nicht nichtig, heute ist sie es. -/
theorem alte_fassung_paragraf35 :
    nichtig .bisJuli2025 .nein .ja .nein .nein = .nein ∧ nichtig .abAugust2025 .nein .ja .nein .nein = .ja := by decide

end AustrianLawLean.EheG.NichtigkeitEhefaehigkeit
