import AustrianLawLean.OoeKBBG.Kindergartenpflicht
import AustrianLawLean.OoeKBBG.Gruppen
import AustrianLawLean.OoeKBBG.Betrieb

/-!
# Fall 2.30: Der Kindergartenplatz in Linz, die Abmeldung und die elf Krabbelstubenkinder (fiktiver Fall)

## Sachverhalt

Familie Berger (erfunden) wohnt mit Hauptwohnsitz in Linz. Tochter Lena ist am 1. September 2021 geboren, Sohn Jonas am 20. Februar
2025. Am 12. Juli 2026 überlegen die Eltern, Lena vom Kindergarten abzumelden und zu Hause zu betreuen, weil sie nicht
einsehen, warum das Kind schon mit fünf Jahren verpflichtet sein soll. Das Kind besucht die Schule nicht vorzeitig und würde auch am Nachmittag (14:00 Uhr), außerhalb der Pflichtzeit, freiwillig im Kindergarten bleiben; ob die häusliche
Betreuung den „aktuellen Standards“ entspricht und ob Lena Sprachförderung braucht, hat noch niemand beurteilt. Jonas soll in die
Krabbelstube der Gemeinde: Dort sind im Dezember 2026 bereits elf Kinder angemeldet, die Leiterin will eine zweite Gruppe teilen.

Ist Lena im Arbeitsjahr ab 1. September 2026 kindergartenpflichtig? Reicht eine Abmeldung am 16. Juli 2026? Sind die Voraussetzungen
der Abmeldung gegeben? Was kostet der Kindergarten um 14:00 Uhr? Darf die Krabbelstube elf Kinder in einer Gruppe führen oder muss
sie teilen?

## Was der Fall zeigt

* **Der 1. September entscheidet (`lena_pflicht`):** Nach der Ablaufregel für „bis zum 31. August“ hat Lena das 5. Lebensjahr bis zum
  31. August 2026 vollendet; eine am 2. September 2021 geborene Schwester wäre erst 2027 pflichtig (`lena_und_schwester`).
* **Die Frist läuft (`abmeldung_frist`):** Am 15. Juli 2026 wäre die Abmeldung noch fristgerecht, am 16. Juli nicht (die Frist gilt „grundsätzlich“; ob das Gesetz eine spätere Abmeldung zulässt, modelliert der Fall nicht); die Voraussetzungen
  (Unzumutbarkeit, Standards, Sprachförderung) sind unbestimmte Rechtsbegriffe und stehen auf `offen`, solange niemand sie entscheidet
  (`abmeldung_offen`): „Ja“ ließe sich nur mit einer entschiedenen Wertung beantworten.
* **Kein Beitrag in der Pflicht (`beitrag_lena`):** Der verpflichtende Besuch am Vormittag ist beitragsfrei; wer nachmittags freiwillig dort
  bleibt, zahlt den Nachmittagstarif.
* **Elf Krabbelstubenkinder (`jonas_krabbelstube`):** Die Höchstzahl der Krabbelstubengruppe ist zehn. Eine Teilung in Gruppen zu 6 und 5
  unterschreitet die Mindestzahl 6; eine Gruppe mit elf Kindern ist nur mit Zustimmung der Bildungsdirektion (Abs 6) zulässig.

## Verwendete Normen

RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: Oö. Kinderbildungs- und
-betreuungsgesetz (Gesetzesnummer 20000460) § 3 (`LOO40024979`), § 3a (`LOO40019756`), § 3b (`LOO40024235`), § 7 (`LOO40024980`), § 8
(`LOO40024240`), § 9 (`LOO40024241`), § 11 (`LOO40027115`), § 27 (`LOO40024985`).

## Nicht modelliert

* Die Entscheidung der Bildungsdirektion über die Abmeldung (§ 3b Abs 2), die Höhe des Nachmittagstarifs (Elternbeitragsverordnung),
  die Zustimmung der Bildungsdirektion zur Überschreitung, der Kindergarten der Hauptwohnsitzgemeinde.
* Jonas ist 2026 noch nicht kindergartenpflichtig (`jonas_nicht_pflichtig`); die Krabbelstube ist für ihn freiwillig (§ 3 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.OoeKindergartenplatz

open AustrianLawLean.OoeKBBG

/-- Lena: Hauptwohnsitz in Oberösterreich, am 1. September 2021 geboren, kein vorzeitiger Schulbesuch. -/
def lena : Kindergartenpflicht.Kind := ⟨⟨2021, 9, 1⟩, true, false⟩

/-- Lena ist im Arbeitsjahr ab 1. September 2026 kindergartenpflichtig. -/
theorem lena_pflicht : Kindergartenpflicht.lage lena 2026 = .pflichtig := by decide

/-- Eine am 2. September 2021 geborene Schwester wäre erst im Arbeitsjahr 2027 pflichtig. -/
theorem lena_und_schwester :
    Kindergartenpflicht.lage ⟨⟨2021, 9, 2⟩, true, false⟩ 2026 = .nochNichtImPflichtalter ∧
    Kindergartenpflicht.lage ⟨⟨2021, 9, 2⟩, true, false⟩ 2027 = .pflichtig := by decide

/-- Die Frist der Abmeldung: 15. Juli 2026 fristgerecht, 16. Juli nicht. -/
theorem abmeldung_frist :
    Kindergartenpflicht.abmeldungFristgerecht ⟨2026, 7, 15⟩ 2026 = true ∧
    Kindergartenpflicht.abmeldungFristgerecht ⟨2026, 7, 16⟩ 2026 = false := by decide

/-- Die Voraussetzungen der Abmeldung sind offen, solange niemand die Wertungen entschieden hat; sicher „nein“ erst, wenn feststeht,
    dass Z 1 nicht vorliegt und die Standards fehlen oder ein Förderbedarf besteht. -/
theorem abmeldung_offen :
    ({} : Kindergartenpflicht.Abmeldung).voraussetzungen = .offen ∧
    ({ besuchUnzumutbar := .nein, standardsSichergestellt := .nein } : Kindergartenpflicht.Abmeldung).voraussetzungen = .nein := by
  decide

/-- Was Lena zahlt: im verpflichtenden Besuch nichts, bei freiwilligem Verbleib um 14:00 Uhr (Minute 840) den Nachmittagstarif. -/
theorem beitrag_lena :
    Betrieb.beitragsart .kindergarten true 600 true = .keinElternbeitragWegenPflicht ∧
    Betrieb.beitragsart .kindergarten true 840 false = .nachmittagstarif := by decide

/-- Jonas’ Krabbelstube mit elf Kindern: Höchstzahl überschritten; zwei Gruppen ergeben 6 und 5, die kleinere unter der Mindestzahl; eine
    Gruppe mit elf Kindern braucht die Zustimmung nach Abs 6. -/
theorem jonas_krabbelstube :
    Gruppen.belegung .krabbelstube ⟨2026, 12, 13⟩ 11 = .ueberHoechstzahl ∧
    Gruppen.kleinsteGruppe 11 (Gruppen.gruppenzahl 11 10) = 5 ∧
    Gruppen.belegung .krabbelstube ⟨2026, 12, 13⟩ (Gruppen.kleinsteGruppe 11 (Gruppen.gruppenzahl 11 10)) = .unterMindestzahl := by decide

/-- Jonas (geboren am 20. Februar 2025) ist im Arbeitsjahr 2026 noch nicht kindergartenpflichtig; die Pflicht beginnt im Arbeitsjahr 2030. -/
theorem jonas_nicht_pflichtig :
    Kindergartenpflicht.lage ⟨⟨2025, 2, 20⟩, true, false⟩ 2026 = .nochNichtImPflichtalter ∧
    Kindergartenpflicht.lage ⟨⟨2025, 2, 20⟩, true, false⟩ 2030 = .pflichtig := by decide

end AustrianLawLean.Faelle.OoeKindergartenplatz
