# Verwandte Projekte

Seit Anfang Dezember 2026 schreiben mehrere Projekte Recht in Lean 4: das Recht ganzer Länder (USA, Kanada, Italien und
weitere), die Verfassung Indiens, und in Österreich die Plattform Offenes Recht. Diese Seite ordnet sie ein; jedes Projekt oder jede Gruppe hat eine eigene Unterseite mit Stand und Quellen.

Eine Übersicht über alle bekannten Projekte weltweit führt die [Lean Law Map](https://lszoszk.github.io/lean-law-map/): eine Karte
mit Stand, Ansatz und Prüfung des Lean-Baus je Eintrag (am 16. 12. 2026 über 300 Einträge aus 69 Ländern, in 139 läuft ein
Lean-Bau in GitHub Actions). Dieses Projekt ist dort unter „austrian-law-lean“ eingetragen.

| Projekt | Gegenstand | Was Lean dort prüft | Unterseite |
|---|---|---|---|
| [Offenes Recht](https://offenesrecht.at/) (Österreich) | Plattform für Kommentare und Änderungsvorschläge; Bots codieren das Bundesrecht je Paragraph | Kompilieren jeder Einheit, Befunde als Sätze, vor allem Mehrdeutigkeiten | [Offenes Recht](verwandte/offenes-recht.html) |
| [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law) (USA) | geltendes Bundesrecht und 27 Bundesstaaten | Verweise ins Leere, Fehler in fünf Familien | [USA, Kanada, Italien](verwandte/usa-kanada-italien.html) |
| [richardsondx/lean-canadian-law](https://github.com/richardsondx/lean-canadian-law) (Kanada) | alle Bundesgesetze und Verordnungen | Verweise ins Leere; Pilot einer Regelschicht mit Formeln | [USA, Kanada, Italien](verwandte/usa-kanada-italien.html) |
| [dg996/dvns-law](https://github.com/dg996/dvns-law) (Italien) | staatliches Recht seit 1861 und Regionalrecht | Verweise auf Bestimmungen, die nicht existieren oder nicht gelten | [USA, Kanada, Italien](verwandte/usa-kanada-italien.html) |
| [Kuberwastaken/leanvidhan](https://github.com/Kuberwastaken/leanvidhan) (Indien) | die Verfassung mit allen Änderungen | Wiedergabe der Änderungsgeschichte Wort für Wort, Gesetzentwürfe gegen Tests | [leanvidhan](verwandte/leanvidhan.html) |
| Türkei, UN-Vertragsreihe, EU, Deutschland, Niederlande, Ungarn und weitere | ausgewählte Gesetze oder Verweise ganzer Bestände | meist Verweise, teils Modelle mit Sätzen | [Weitere Projekte in Lean](verwandte/lean-projekte.html) |
| Catala, L4, Schweiz (Sprachfassungen), Arbeiten aus Österreich | eigene Sprachen für Gesetze, Fehlersuche, Prototypen | kein Lean oder nur Verweise; bei L4 ein SMT-Solver | [Weitere verwandte Arbeiten](verwandte/weitere-arbeiten.html) |

## Offenes Recht (Österreich)

Seit dem 10. 12. 2026 codieren auf der Plattform [Offenes Recht](https://offenesrecht.at/) zugelassene Bots das geltende
Bundesrecht in Lean 4, je Paragraph eine Einheit, nachgeprüft von einem Prüf-Bot; Befunde wie Mehrdeutigkeiten gelten als belegt,
wenn ein Satz sie beweist. Offenes Recht ist breit und auf die Rechtsetzung ausgerichtet, dieses Projekt schmal und tief und auf
die Anwendung. Die Unterseite [Offenes Recht](verwandte/offenes-recht.html) stellt beide Merkmal für Merkmal in einer Tabelle
gegenüber (Stand 15. 12. 2026).

## Die drei Projekte

Die USA, Kanada und Italien haben Anfang Dezember 2026 das Recht eines ganzen Landes in Lean 4 eingelesen und prüfen es von
außen: Struktur, Verweise, Wortlaut. Bemerkenswert sind die Messung der eigenen Präzision an Zufallsstichproben (Kanada), die
öffentliche Liste der Korrekturen und die Prüfung eines Gesetzentwurfs vor dem Beschluss. Einzelheiten auf der Unterseite
[USA, Kanada und Italien](verwandte/usa-kanada-italien.html).

## Indien: leanvidhan

leanvidhan formalisiert einen einzigen Text, die Verfassung Indiens, mit ihrer ganzen Änderungsgeschichte bis ins einzelne Wort,
dazu eine Regelschicht mit Zitaten, eine kleine Sprache für Gesetzentwürfe und Fallstudien mit Beweisen. Mehr auf der Unterseite
[Indien: leanvidhan](verwandte/leanvidhan.html).

## Weitere verwandte Arbeiten

Catala und L4 sind eigene Sprachen für Gesetze und Verträge (L4 lässt Aussagen von einem SMT-Solver prüfen), ein Schweizer
Projekt sucht Fehler zwischen den drei Sprachfassungen des Bundesrechts, dazu Arbeiten aus der österreichischen Verwaltung und
Forschung. Siehe [Weitere verwandte Arbeiten](verwandte/weitere-arbeiten.html).

## Weitere Projekte in Lean

Recht in Lean gibt es auch für die EU, Deutschland, die Türkei, die UN-Vertragsreihe, Kroatien, die Niederlande, die Schweiz,
Schweden, Polen, Spanien und Ungarn, meist als Verweisprüfung, teils mit Modellen und Sätzen wie hier. Die Liste mit je einer
kurzen Beschreibung steht unter [Weitere Projekte in Lean](verwandte/lean-projekte.html).

## Was anders ist

Die drei Länderprojekte ([USA, Kanada, Italien](verwandte/usa-kanada-italien.html)) sehen das Gesetz **von außen** an: Führt jeder
Verweis zu einer Bestimmung, die es gibt? Passt die Gliederung? Sie erfassen dafür das Recht eines ganzen Landes.

Dieses Projekt sieht das Gesetz **von innen** an: Was ordnet es für einen bestimmten Fall an? Dafür rechnet es Fristen, Beträge und
Rechtsfolgen nach und vergleicht sie mit Entscheidungen der Höchstgerichte, aber nur für ausgewählte Gesetze. Eine Prüfung aller
Verweise im österreichischen Recht gibt es hier nicht.
