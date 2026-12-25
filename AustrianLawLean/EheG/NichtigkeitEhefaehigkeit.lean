import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EheG.Ehefaehigkeit
import AustrianLawLean.EheG.Geltung
import AustrianLawLean.EheG.Geltung

/-!
# Nichtigkeit wegen mangelnder Ehefähigkeit und ihre Heilung (§ 22 EheG)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, Ehegesetz (EheG, Gesetzesnummer `10001871`): § 22 (`NOR40270604`, seit 1. August 2025). Frühere Fassungen: § 22 (`NOR40192560`), 1. Juli 2018 bis 31. Juli 2025, und § 22 (`NOR12024737`), bis 30. Juni 2018.

Zitate:
* **§ 22 Abs 1 EheG:** „Eine Ehe ist nichtig, wenn einer der Ehegatten zur Zeit der Eheschließung nicht ehefähig war.“
* **§ 22 Abs 2 EheG:** „Die Ehe ist jedoch als von Anfang an gültig anzusehen, wenn der Ehegatte nach Eintritt der Ehefähigkeit zu erkennen gibt, dass er die Ehe fortsetzen will.“
* **§ 22 Abs 1 EheG in der Fassung 1. Juli 2018 bis 31. Juli 2025** (`NOR40192560`): „Eine Ehe ist nichtig, wenn einer der Ehegatten zur Zeit der Eheschließung nicht ehefähig war und nicht der Aufhebungsgrund des § 35 vorliegt.“
* **§ 22 EheG in der Fassung bis 30. Juni 2018** (`NOR12024737`): „(1) Eine Ehe ist nichtig, wenn einer der Ehegatten zur Zeit der Eheschließung geschäftsunfähig war oder sich im Zustand der Bewußtlosigkeit oder vorübergehenden Störung der Geistestätigkeit befand. (2) Die Ehe ist jedoch als von Anfang an gültig anzusehen, wenn der Ehegatte nach dem Wegfall der Geschäftsunfähigkeit, der Bewußtlosigkeit oder der Störung der Geistestätigkeit zu erkennen gibt, daß er die Ehe fortsetzen will.“
* **§ 131 Abs 1 Z 2 Satz 1 und Abs 2 Z 2 EheG** (`NOR40270609`): „§§ 1 und 22 in der Fassung des 2. ErwSchG sind anzuwenden, wenn die Ehe nach dem 30. Juni 2018 begründet wird.“ und „Die §§ 1 und 6, 10, 22, 35, 40 und 42 sind in der Fassung vor dem EPaRÄG 2025 anzuwenden, wenn die Ehe vor Inkrafttreten des EPaRÄG 2025 geschlossen wurde.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verhältnis zu vorhandenen Modulen

Ehefähigkeit nach der geltenden Fassung rechnet `EheG.Ehefaehigkeit.ehefaehig` (§ 1); die Klageberechtigung in `EheG.Nichtigkeitsklage`; § 27 EheG verlangt für die Berufung auf die Nichtigkeit ein gerichtliches Urteil (dort). Die Fassung folgt aus dem Tag der Eheschließung mit den Weichen aus `EheG.Geltung` (wie in `EheG.Aufhebung`).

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
* **Welches Recht gilt, hängt am Hochzeitstag (§ 131): bis 30. Juni 2018 zählen Geschäfts- und Urteilsfähigkeit, danach die Ehefähigkeit, bis 31. Juli 2025 mit der Ausnahme des § 35 (`fassung22_grenzen`, `alte_fassung_paragraf35`, `vor_2018_geschaeftsunfaehigkeit`).**

**Annahmen:** (1) Die Ehefähigkeit bei der Eheschließung, der Mangel der Geschäfts- oder Urteilsfähigkeit (Fassung bis 2018), der Eintritt der Ehefähigkeit und der Fortsetzungswille sind Eingaben. (2) In der Fassung bis 2018 meint die Eingabe ‚Ehefähigkeit erlangt‘ den Wegfall der Geschäftsunfähigkeit, der Bewusstlosigkeit oder der Störung.

## Nicht modelliert

* Das Verfahren, die Folgen der Nichtigkeit (§§ 31 ff), § 35, ausländische Ehen und ihr Kollisionsrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 EheG (Nichtigkeit mangels Ehefähigkeit, Heilung; drei Fassungen nach § 131), OGH RS0128946 | `fassung22_grenzen`, `minderjaehrig_nichtig`, `vor_2018_geschaeftsunfaehigkeit`

namespace AustrianLawLean.EheG.NichtigkeitEhefaehigkeit

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-- Welche Fassung des § 22 gerechnet wird. -/
inductive Fassung22 where
  /-- Bis 30. Juni 2018 (Geschäfts- oder Urteilsfähigkeit). -/
  | bis2018
  /-- 1. Juli 2018 bis 31. Juli 2025. -/
  | bisJuli2025
  /-- Seit 1. August 2025. -/
  | abAugust2025
  deriving DecidableEq, Repr

/-- § 131 Abs 1 Z 2 Satz 1 und Abs 2 Z 2: die Fassung nach dem Tag der Eheschließung (`EheG.Geltung`).
    * @key 10001871/p131/abs1/z2/satz1
    * @key 10001871/p131/abs2/z2 -/
def fassung22 (geschlossen : Datum) : Fassung22 :=
  if !Geltung.ehefaehigkeit2018 geschlossen then .bis2018
  else match Geltung.ehefassung geschlossen with
    | .vor2025 => .bisJuli2025
    | .ab2025 => .abAugust2025

/-- § 22 Abs 2: Ist die Ehe geheilt? Der Ehegatte muss die Ehefähigkeit erlangt haben (bis 2018: die Geschäftsunfähigkeit,
    Bewusstlosigkeit oder Störung muss weggefallen sein) und danach zu erkennen geben, die Ehe fortsetzen zu wollen
    (`erklaertNachEintritt`).
    * @key 10001871/p22/abs2 -/
def geheilt (ehefaehigGeworden erklaertNachEintritt : Wertung) : Wertung := ehefaehigGeworden.und erklaertNachEintritt

/-- § 22 Abs 1 mit Abs 2: Ist die Ehe nichtig? Fassung nach dem Tag der Eheschließung (`geschlossen`).
    `ehefaehigBeiSchliessung` und `aufhebungsgrund35` werden erst ab 1. Juli 2018 gelesen (`aufhebungsgrund35` nur bis
    31. Juli 2025), `mangelGeschaeftsOderUrteilsfaehigkeit` nur bis 30. Juni 2018.
    * @key 10001871/p22/abs1 -/
def nichtig (geschlossen : Datum)
    (ehefaehigBeiSchliessung aufhebungsgrund35 mangelGeschaeftsOderUrteilsfaehigkeit ehefaehigGeworden
      erklaertNachEintritt : Wertung) : Wertung :=
  let grund := match fassung22 geschlossen with
    | .bis2018 => mangelGeschaeftsOderUrteilsfaehigkeit
    | .bisJuli2025 => ehefaehigBeiSchliessung.nicht.und aufhebungsgrund35.nicht
    | .abAugust2025 => ehefaehigBeiSchliessung.nicht
  grund.und (geheilt ehefaehigGeworden erklaertNachEintritt).nicht

/-- **Befund:** Die drei Zeiträume mit den Grenztagen: 30. Juni und 1. Juli 2018, 31. Juli und 1. August 2025. -/
theorem fassung22_grenzen :
    fassung22 ⟨2018, 6, 30⟩ = .bis2018 ∧ fassung22 ⟨2018, 7, 1⟩ = .bisJuli2025 ∧
    fassung22 ⟨2025, 7, 31⟩ = .bisJuli2025 ∧ fassung22 ⟨2025, 8, 1⟩ = .abAugust2025 := by decide

/-- **Befund:** Eine mit 17 nach dem 31. Juli 2025 geschlossene Ehe ist nichtig, solange nicht geheilt. -/
theorem minderjaehrig_nichtig :
    nichtig ⟨2026, 5, 1⟩ (Wertung.ofBool (Ehefaehigkeit.ehefaehig 17 true)) .nein .nein .nein .nein = .ja := by decide

/-- **Befund:** Volljährig, entscheidungsfähig und ohne Mangel der Geschäftsfähigkeit: nicht nichtig. -/
theorem volljaehrig_entscheidungsfaehig_nicht_nichtig (d : Datum) (a b c : Wertung) :
    nichtig d (Wertung.ofBool (Ehefaehigkeit.ehefaehig 18 true)) a .nein b c = .nein := by
  unfold nichtig
  cases fassung22 d <;> cases a <;> cases b <;> cases c <;> decide

/-- **Befund (Abs 2):** Nach Volljährigkeit erklärter Fortsetzungswille heilt. -/
theorem heilung_nach_volljaehrigkeit : nichtig ⟨2026, 5, 1⟩ .nein .nein .nein .ja .ja = .nein := by decide

/-- **Befund (Abs 2):** Ohne Fortsetzungswillen keine Heilung; bleibt er offen, ist auch das Ergebnis offen. -/
theorem ohne_erklaerung_keine_heilung :
    nichtig ⟨2026, 5, 1⟩ .nein .nein .nein .ja .nein = .ja ∧
    nichtig ⟨2026, 5, 1⟩ .nein .nein .nein .ja .offen = .offen := by decide

/-- **Befund (Abs 2):** Eine Erklärung, bevor die Ehefähigkeit eingetreten ist, heilt nicht. -/
theorem erklaerung_vor_ehefaehigkeit_laesst_nichtig : nichtig ⟨2026, 5, 1⟩ .nein .nein .nein .nein .ja = .ja := by decide

/-- **Befund (Fassung 2018 bis Juli 2025):** Mit Aufhebungsgrund nach § 35 ist die Ehe nicht nichtig, bei einer ab August
    2025 geschlossenen Ehe schon. -/
theorem alte_fassung_paragraf35 :
    nichtig ⟨2025, 7, 31⟩ .nein .ja .nein .nein .nein = .nein ∧
    nichtig ⟨2025, 8, 1⟩ .nein .ja .nein .nein .nein = .ja := by decide

/-- **Befund (Fassung bis 2018):** Bis 30. Juni 2018 zählt die Geschäfts- oder Urteilsfähigkeit, nicht die Ehefähigkeit. -/
theorem vor_2018_geschaeftsunfaehigkeit :
    nichtig ⟨2018, 6, 30⟩ .ja .nein .ja .nein .nein = .ja ∧ nichtig ⟨2018, 6, 30⟩ .nein .nein .nein .nein .nein = .nein ∧
    nichtig ⟨2018, 7, 1⟩ .ja .nein .ja .nein .nein = .nein := by decide

end AustrianLawLean.EheG.NichtigkeitEhefaehigkeit
