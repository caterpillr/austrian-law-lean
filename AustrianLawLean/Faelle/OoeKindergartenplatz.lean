import AustrianLawLean.OoeKBBG.Kindergartenpflicht
import AustrianLawLean.OoeKBBG.Gruppen
import AustrianLawLean.OoeKBBG.Betrieb

/-!
# Fall 2.30: Der Kindergartenplatz in Linz, die Abmeldung und die elf Krabbelstubenkinder (fiktiver Fall)

## Sachverhalt

Familie Berger (erfunden) wohnt mit Hauptwohnsitz in Linz. Tochter Lena ist am 1. September 2021 geboren, Sohn Jonas am 20. Februar
2025. Im Juli 2026 überlegen die Eltern, Lena vom Kindergarten abzumelden und zu Hause zu betreuen. Lena besucht die Schule nicht
vorzeitig; ob die häusliche Betreuung den „aktuellen Standards“ entspricht und ob Lena Sprachförderung braucht, hat noch niemand
beurteilt. Sie bliebe auch am Nachmittag (bis 14:00 Uhr) freiwillig in einem (weder freien noch betrieblichen) Kindergarten. Jonas soll im Dezember 2026 in die
Krabbelstube der Gemeinde: Für die Gruppe sind dann elf Kinder angemeldet, von denen nie mehr als zehn gleichzeitig da sind.

Ist Lena im Arbeitsjahr ab 1. September 2026 kindergartenpflichtig? Reicht eine Abmeldung am 16. Juli 2026? Was kostet der
Kindergarten am Nachmittag? Darf die Krabbelstube elf Kinder in einer Gruppe führen?

## Was der Fall zeigt

* **Der 1. September ist offen (`lena_pflicht`):** Nach der Ablaufregel für „bis zum 31. August“ (dafür spricht die neuere
  Rechtsprechung zum Alter, VwGH 95/08/0240, zu einem anderen Gesetz) wäre Lena 2026 pflichtig, zählt man erst mit dem Geburtstag, 2027. Eine am 2. September 2021 geborene Schwester wäre nach beiden Lesarten erst 2027 pflichtig
  (`lena_und_schwester`).
* **Die Frist läuft (`abmeldung_frist`):** Tritt die Pflicht 2026 ein, wäre die Abmeldung am 15. Juli 2026 noch fristgerecht, am
  16. Juli nach der Grundregel nicht mehr (§ 3b Abs 1: ‚grundsätzlich‘ bis 15. Juli; ob eine spätere Abmeldung zulässig ist, sagt das
  Gesetz nicht); nach der Gegenlesart (Pflicht ab 2027) wäre auch der 16. Juli 2026 rechtzeitig. Die Voraussetzungen
  (Unzumutbarkeit, Standards, Sprachförderung) sind unbestimmte Rechtsbegriffe und stehen auf `offen`, solange niemand sie entscheidet
  (`abmeldung_offen`).
* **Kein Beitrag in der Pflicht (`beitrag_lena`):** Für den verpflichtenden Besuch darf kein Elternbeitrag eingehoben werden; wer
  nachmittags freiwillig bleibt, zahlt ab 13:00 Uhr den Nachmittagstarif. Ob Lenas Besuch 2026 verpflichtend ist, ist offen
  (`lena_pflicht`); bis 13:00 Uhr zahlen die Eltern in beiden Lesarten nichts (§ 3 Abs 3a).
* **Elf angemeldete Krabbelstubenkinder (`jonas_krabbelstube`):** Ein geteilter Platz genügt (§ 7 Abs 5 Z 1). Wären alle elf
  gleichzeitig da, wäre die Höchstzahl überschritten (Zustimmung nach Abs 6); eine Teilung in zwei Krabbelstubengruppen ergäbe 6 und 5
  Kinder, die kleinere unter der Mindestzahl (Zustimmung nach Abs 8).

## Verwendete Normen

RIS, geltende Fassung am 13. Dezember 2026 (am 22. Dezember 2026 erneut verglichen), CC BY 4.0. Der Wortlaut steht in den importierten Modulen: Oö. Kinderbildungs- und
-betreuungsgesetz (Gesetzesnummer 20000460) § 3 (`LOO40024979`), § 3a (`LOO40019756`), § 3b (`LOO40024235`), § 7 (`LOO40024980`), § 8
(`LOO40024240`), § 9 (`LOO40024241`), § 11 (`LOO40027115`), § 27 (`LOO40024985`).

## Nicht modelliert

* Die Entscheidung der Bildungsdirektion über die Abmeldung (§ 3b Abs 2), die Höhe des Nachmittagstarifs (Elternbeitragsverordnung),
  die Zustimmung der Bildungsdirektion zur Überschreitung, Aufnahme, Bewilligung, Aufsicht, Finanzierung und Strafen, der Kindergarten der Hauptwohnsitzgemeinde, die Zusammensetzung der
  Gruppe (§ 7).
* Jonas ist 2026 noch nicht kindergartenpflichtig (`jonas_nicht_pflichtig`); die Krabbelstube ist für ihn freiwillig (§ 3 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 2.30 (fiktiv): Der Kindergartenplatz in Linz, die Abmeldung und die elf Krabbelstubenkinder (Oö. KBBG) | `lena_pflicht`, `abmeldung_frist`, `abmeldung_offen`, `jonas_krabbelstube`

namespace AustrianLawLean.Faelle.OoeKindergartenplatz

open AustrianLawLean.OoeKBBG

/-- Lena: Hauptwohnsitz in Oberösterreich, am 1. September 2021 geboren, kein vorzeitiger Schulbesuch. -/
def lena : Kindergartenpflicht.Kind := ⟨⟨2021, 9, 1⟩, true, false⟩

/-- Ob Lena im Arbeitsjahr ab 1. September 2026 kindergartenpflichtig ist, lässt das Gesetz offen; erst 2028 ist die Pflicht nach
    beiden Lesarten vorbei. -/
theorem lena_pflicht :
    Kindergartenpflicht.lage lena 2026 = .stichtagOffen ∧ Kindergartenpflicht.lage lena 2027 = .stichtagOffen ∧
    Kindergartenpflicht.lage lena 2028 = .pflichtBeendet := by decide

/-- Eine am 2. September 2021 geborene Schwester wäre erst im Arbeitsjahr 2027 pflichtig. -/
theorem lena_und_schwester :
    Kindergartenpflicht.lage ⟨⟨2021, 9, 2⟩, true, false⟩ 2026 = .nochNichtImPflichtalter ∧
    Kindergartenpflicht.lage ⟨⟨2021, 9, 2⟩, true, false⟩ 2027 = .pflichtig := by decide

/-- Die Frist der Abmeldung hängt am offenen Beginn: Tritt die Pflicht 2026 ein, ist der 16. Juli 2026 zu spät (der 15. nicht); tritt sie
    erst 2027 ein, ist er rechtzeitig (jeweils nach der Grundregel ‚grundsätzlich bis 15. Juli‘). -/
theorem abmeldung_frist :
    Kindergartenpflicht.abmeldungFristgerecht ⟨2026, 7, 15⟩ 2026 = .ja ∧
    Kindergartenpflicht.abmeldungFristgerecht ⟨2026, 7, 16⟩ 2026 = .nein ∧
    Kindergartenpflicht.abmeldungFristgerecht ⟨2026, 7, 16⟩ 2027 = .ja := by decide +kernel

/-- Die Voraussetzungen der Abmeldung sind offen, solange niemand die Wertungen entschieden hat; steht fest, dass kein Grund nach Z 1
    vorliegt und die Standards fehlen, ist es ‚nein‘. -/
theorem abmeldung_offen :
    ({} : Kindergartenpflicht.Abmeldung).voraussetzungen = .offen ∧
    ({ Kindergartenpflicht.beispielOhneZ1 with standardsSichergestellt := .nein } : Kindergartenpflicht.Abmeldung).voraussetzungen
      = .nein := by
  decide

/-- Was für Lena verlangt werden darf: im verpflichtenden Besuch am Vormittag nichts, bei freiwilligem Verbleib um 14:00 Uhr (Minute
    840) der Nachmittagstarif. -/
theorem beitrag_lena :
    Betrieb.beitragsart ⟨2026, 12, 13⟩ .sonstig .kindergarten true 600 true = .keinElternbeitragWegenPflicht ∧
    Betrieb.beitragsart ⟨2026, 12, 13⟩ .sonstig .kindergarten true 840 false = .nachmittagstarif := by decide

/-- Jonas’ Krabbelstube mit elf angemeldeten Kindern: elf Kinder auf zehn Plätzen brauchen einen geteilten Platz, mit zehn gleichzeitig
    Betreuten erlaubt; wären alle elf
    zugleich da, wäre die Höchstzahl überschritten und eine Teilung in zwei Gruppen ergäbe eine Gruppe unter der Mindestzahl. -/
theorem jonas_krabbelstube :
    Gruppen.teilungErlaubt .krabbelstube ⟨2026, 12, 13⟩ (11 - Gruppen.Form.hoechst .krabbelstube ⟨2026, 12, 13⟩) 10 .offen = .ja ∧
    Gruppen.belegung .krabbelstube ⟨2026, 12, 13⟩ true 11 = .ueberHoechstzahl ∧
    Gruppen.belegung .krabbelstube ⟨2026, 12, 13⟩ true (Gruppen.kleinsteGruppe 11 (Gruppen.gruppenzahl 11 10)) = .unterMindestzahl := by
  decide

/-- Jonas (geboren am 20. Februar 2025) ist im Arbeitsjahr 2026 noch nicht kindergartenpflichtig; die Pflicht besteht im Arbeitsjahr 2030. -/
theorem jonas_nicht_pflichtig :
    Kindergartenpflicht.lage ⟨⟨2025, 2, 20⟩, true, false⟩ 2026 = .nochNichtImPflichtalter ∧
    Kindergartenpflicht.lage ⟨⟨2025, 2, 20⟩, true, false⟩ 2030 = .pflichtig := by decide

end AustrianLawLean.Faelle.OoeKindergartenplatz
