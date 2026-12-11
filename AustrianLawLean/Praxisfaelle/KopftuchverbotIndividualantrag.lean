import AustrianLawLean.BVG.Individualantrag
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.SchUG.Kopftuchverbot

/-!
# Praxisfall 29: Kopftuchverbot, Individualanträge vor dem Inkrafttreten (VfGH G76/2026 ua, § 43a SchUG neu)

Der VfGH weist Individualanträge gegen den neuen § 43a SchUG, § 80b Abs 2 Z 3 und Z 4 SchUG (jeweils Fassung BGBl. I Nr. 117/2025) und gegen Bestimmungen des Privatschulgesetzes zurück, weil die Regelungen am Tag der Entscheidung noch nicht in Kraft waren und die Antragsteller (minderjährige Mädchen und ihre
Erziehungsberechtigten) nicht aktuell betroffen waren. **Eine Entscheidung zur Verfassungsmäßigkeit ist das nicht**: Der VfGH hat über die Zulässigkeit entschieden, nicht über die Sache. Der Fall hält keine Meinung zum Kopftuch oder zu einer Religion; er rechnet nach, was der Rechtssatz zur Zulässigkeit enthält
(`BVG/Individualantrag.lean`) und was das Verbot am Tag der Entscheidung nach seinem Wortlaut bewirkte (`SchUG/Kopftuchverbot.lean`).

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VfGH G76/2026 ua, 25. 6. 2026 (ein Donnerstag)
* **ECLI:** ECLI:AT:VFGH:2026:G76.2026
* **RIS-Dokumentnummer:** JFT_20260625_26G00076_00 (Rechtssatz: JFR_20260625_26G00076_01)
* **Angewandter Rechtssatz (RIS):** „Nach stRsp des VfGH kann eine Regelung, die entweder überhaupt noch nicht in Kraft steht oder zumindest für den Antragsteller (nach seinen persönlichen Verhältnissen) noch nicht wirksam geworden ist, nicht bekämpft werden. Eine Ausnahme ist insbesondere dann anzunehmen, wenn Bestimmungen erhebliche Vorwirkungen entfalten und den Antragstellern ein Abwarten des Inkrafttretens daher nicht zumutbar ist.“
* **Tragende Stellen (RIS-Rechtssatz):** „Die Verbotsregelungen sind im vorliegenden Fall noch nicht in Kraft getreten. Die minderjährigen Antragstellerinnen können wie bisher ungehindert in der Schule ein Kopftuch tragen.“ Und: „Alleine die Möglichkeit einer Verwaltungsstrafe ohne Hinzutreten etwaiger Verpflichtungen, mit denen ein Aufwand oder umfangreiche Vorbereitungen … einhergehen, reicht nicht aus, um Vorwirkungen iSd Judikatur des VfGH zu begründen.“
* **Leitsatz:** „… mangels Vorliegens der aktuellen Betroffenheit; keine Vorwirkungen für die antragstellenden Parteien durch die noch nicht in Kraft getretenen Verbotsregelungen“.
* **Spruch:** „Die Anträge werden zurückgewiesen.“

## Sachverhalt

Nach der Darstellung der Entscheidung (Vorbringen der Antragsteller; keine eigenen Feststellungen des VfGH): Die Erstantragstellerin und die Zweitantragstellerin sind schulpflichtig und haben das 14. Lebensjahr noch nicht vollendet („derzeit 12 Jahre alt“); die Antragsteller tragen vor, sie nähmen eine Veränderung in der öffentlichen Wahrnehmung ihrer Kleidungsgewohnheiten wahr, fühlten sich diskriminiert, machten sich
Sorgen und müssten sich bereits jetzt damit auseinandersetzen, wie sie sich nach dem Inkrafttreten verhalten müssten. § 82 Abs 29 Z 1 SchUG bestimmt nach der Wiedergabe im Volltext (Rn 36), dass die §§ 43a und 80b SchUG mit 1. September 2026 in Kraft treten; die Bundesregierung weist in ihrer Äußerung darauf hin, dass das Schuljahr 2026/27 nach § 2 Abs 1 SchZG am 7. September 2026 beginnt.

## Wertungen des Gerichts

* **Inkrafttreten und Wirksamkeit (Wertung des VfGH):** Die Verbotsregelungen waren am 25. 6. 2026 noch nicht in Kraft (Inkrafttreten 1. 9. 2026, nach der Wiedergabe im Volltext, Rn 36); die Antragstellerinnen konnten „wie bisher ungehindert in der Schule ein Kopftuch tragen“. Das Modell rechnet: § 43a war am 25. 6. 2026 nicht in Kraft (`nichtErfasst .nochNichtInKraft`).
* **Vorwirkungen (Wertung des VfGH zu diesem Vorbringen):** Veränderte Wahrnehmung, Sorgen und Diskriminierungsgefühl begründen keine aktuelle Betroffenheit; die bloße Möglichkeit einer Verwaltungsstrafe reicht ohne Aufwand oder umfangreiche Vorbereitungen nicht für Vorwirkungen. Das Modell setzt dafür `nein` (`vorwirkungenAus`).
* **Ergebnis der Zulässigkeit:** Die Voraussetzung „wirksam“ fehlt (`nein`): `unzulaessig`. Die Entscheidung des VfGH lautet „zurückgewiesen“.

## Ergebnis

Spruch: Die Anträge werden zurückgewiesen. Das Modell kommt mit den Wertungen des VfGH zum selben Ergebnis: `unzulaessig`, Voraussetzung „wirksam“ (am 25. 6. 2026, 68 Tage vor dem Inkrafttreten). **Mit dem Inkrafttreten ändert sich die Lage**: Eine Entscheidung zur Sache gibt es nicht, ein neuer Antrag nach dem Inkrafttreten bleibt nach dem Modell `offen` oder
`zulaessig`, je nach Wertung des zumutbaren Weges (`Fragen/Kopftuchverbot.lean`, `Faelle/SchuleKopftuchRechtsweg.lean`).

## Verwendete Module

* `AustrianLawLean.BVG.Individualantrag`: `pruefe`, `vorwirkungenAus`
* `AustrianLawLean.SchUG.Kopftuchverbot`: `pruefe`, `inkrafttreten`, `inKraftAm`, `schulbeginn`
* `AustrianLawLean.Grundlagen.Datum`: `toTag`, `wochentag`

## Nicht nachgerechnet

* Die weiteren Zulässigkeitsfragen (Anwaltspflicht, Gebühr, Bezeichnung der Bestimmungen), die Zurückweisung der Anträge gegen die Bestimmungen des Privatschulgesetzes im Einzelnen, die Behauptungen der Antragsteller zu Art 9 EMRK, Art 14 StGG, dem Gleichheitssatz und dem Elternrecht (nicht Gegenstand der Entscheidung).
* Der Rundschreiben-Erlass des Bildungsministeriums (im Volltext erwähnt, nicht gelesen) und alles, was nach der Entscheidung geschah; die Entscheidung G4/2020 zur früheren Fassung (`Praxisfaelle/KopftuchverbotVolksschule.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.KopftuchverbotIndividualantrag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.SchUG.Kopftuchverbot (inKraftAm inkrafttreten)

/-- Tag der Entscheidung. -/
def entscheidung : Datum := ⟨2026, 6, 25⟩

/-- Der Entscheidungstag war ein Donnerstag (`Datum.wochentag` 3). Das Inkrafttreten (1. 9. 2026) ein Dienstag (1), der Schulbeginn in Wien (7. 9. 2026) ein Montag (0). -/
theorem wochentage :
    entscheidung.wochentag = 3 ∧ inkrafttreten.wochentag = 1 ∧ (Datum.mk 2026 9 7).wochentag = 0 := by
  decide

/-- Die Zahlen: 68 Tage von der Entscheidung bis zum Inkrafttreten; Alter 12 nach dem Vorbringen (unter 14); Strafrahmen 150 € bis 800 € (15 000 bis 80 000 Cent). Grenzen: 67 Tage vor dem Inkrafttreten ist der 26. 6. 2026,
    der 1. 9. 2026 ist der erste Tag der Geltung. -/
theorem zahlen_der_entscheidung :
    inkrafttreten.toTag - entscheidung.toTag = 68 ∧ inKraftAm entscheidung = false ∧ inKraftAm ⟨2026, 8, 31⟩ = false ∧
    inKraftAm ⟨2026, 9, 1⟩ = true ∧ decide (12 < 14) = true := by
  decide

/-- Der Sachverhalt des Antrags am Tag der Entscheidung: nicht in Kraft, für die Antragstellerinnen nicht wirksam, mit den Vorbringen aus G76/2026 (Wahrnehmung, Sorge, bloße Strafmöglichkeit) ohne Vorwirkungen, nicht aktuell betroffen.
    `wirksamOhneEntscheidung := .ja` ist eine Annahme des Modells (der VfGH prüft es nicht, weil schon die aktuelle Betroffenheit fehlt). -/
def sachverhaltAntrag : BVG.Individualantrag.Sachverhalt :=
  { behauptung := true, wirksamOhneEntscheidung := .ja, inKraft := inKraftAm entscheidung, wirksamFuerAntragsteller := .nein,
    vorwirkungen := BVG.Individualantrag.vorwirkungenAus [.veraenderteWahrnehmungUndSorge, .moeglichkeitVerwaltungsstrafe],
    aktuellBeeintraechtigt := .nein, keinAndererWeg := .offen }

/-- Das Ergebnis nach den Wertungen des VfGH: unzulässig, Voraussetzung „wirksam“. Und das Verbot erfasste die Schülerin am Tag der Entscheidung nicht (nicht in Kraft): ungehindert wie bisher. Die Schülerin im zweiten Teil ist 12 Jahre alt am Tag der
    Entscheidung (Geburtsdatum nur so gewählt: Annahme, die Entscheidung nennt „derzeit 12 Jahre alt“), besucht eine öffentliche Schule in Niederösterreich (so der Antrag G76/2026, Rn 17: „Niederösterreichische Mittelschule“). -/
theorem ergebnis_nach_g76 :
    BVG.Individualantrag.pruefe sachverhaltAntrag = .unzulaessig .wirksam ∧
    SchUG.Kopftuchverbot.pruefe
      { bundesland := .niederoesterreich, schule := .oeffentlichOderMitOeffentlichkeitsrecht, schuelerin := true, geburtsdatum := ⟨2014, 6, 25⟩,
        tag := entscheidung, ort := .inDerSchule, kopftuch := .ja } = .nichtErfasst .nochNichtInKraft := by
  decide

/-- Gegenprobe: Nähme man das Vorbringen „Aufwand oder umfangreiche Vorbereitungen“ hinzu (und ließe die aktuelle Beeinträchtigung offen), bliebe das Ergebnis `offen` (der Rechtssatz sagt nur, dass die Strafmöglichkeit **allein** nicht genügt; Umkehrschluss: Lesart); nach dem Inkrafttreten mit den übrigen
    Wertungen auf `ja` ist die Voraussetzung „wirksam“ nicht mehr das Hindernis. -/
theorem gegenprobe :
    BVG.Individualantrag.pruefe
      { sachverhaltAntrag with vorwirkungen := BVG.Individualantrag.vorwirkungenAus [.moeglichkeitVerwaltungsstrafe, .aufwandOderVorbereitungen],
                               aktuellBeeintraechtigt := .offen } = .offen .wirksam ∧
    BVG.Individualantrag.pruefe
      { sachverhaltAntrag with inKraft := inKraftAm ⟨2026, 9, 1⟩, wirksamFuerAntragsteller := .ja, aktuellBeeintraechtigt := .ja,
                               keinAndererWeg := BVG.Individualantrag.keinWegNachG4Analogie } = .zulaessig := by
  decide

end AustrianLawLean.Praxisfaelle.KopftuchverbotIndividualantrag
