# Nationalratswahl: Auszählung und Wahlbehörden

[← Nationalratswahl](nationalratswahl.html)

Hier steht, wer die Wahl leitet, wann welche Stimmen gezählt werden und was gilt, wenn die Wahl wiederholt wird.

<div class="warnung">
<b>Inoffiziell, keine Rechtsauskunft.</b> Stand 28. Dezember 2026. Verbindlich ist nur der kundgemachte Text der Nationalrats-Wahlordnung 1992 (NRWO).
</div>

## Die Wahlbehörden

Die Wahl leiten Sprengel-, Gemeinde-, Bezirks-, Landes- und Bundeswahlbehörde. Sie haben einen Wahlleiter und
Beisitzer: in der Sprengelwahlbehörde drei, in der Gemeinde-, Bezirks- und Landeswahlbehörde je neun, in der
Bundeswahlbehörde 17, davon zwei Richter. Jeder Beisitzer hat einen Ersatzbeisitzer
([§ 6](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40271263/NOR40271263.html), [§ 8](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250813/NOR40250813.html) bis [§ 12](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40152556/NOR40152556.html); [Modell](AustrianLawLean/NRWO/Wahlbehoerden.lean)).

Beisitzer schlagen die Parteien vor, die sich an der Wahlbewerbung beteiligen wollen, und zwar bis zum zehnten Tag nach dem
Stichtag ([§ 14](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12013911/NOR12013911.html); [Modell](AustrianLawLean/NRWO/Beisitzer.lean)). Wer das Wahlrecht hat und in der Sitzgemeinde der Behörde seinen
Hauptwohnsitz hat, muss das Ehrenamt annehmen ([§ 6](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40271263/NOR40271263.html)).

Für die Arbeit am Wahltag sowie am ersten und vierten Tag danach gibt es eine Entschädigung, wenn Sie die Tätigkeit in vollem
Umfang ausüben: im Wahllokal oder in einer besonderen Wahlbehörde 33, 66 oder 100 Euro, je nach Dauer. In einer Bezirks-,
Landes- oder Bundeswahlbehörde gibt es 50 Euro, wenn Sie mehr als zwei Stunden Wahlkarten der Briefwahl auswerten. Die Beträge
ändern sich mit dem Verbraucherpreisindex, sobald er um mehr als zehn Prozent vom Stand Jänner 2024 (oder vom zuletzt
verwendeten Stand) abweicht ([§ 20](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250820/NOR40250820.html); [Modell](AustrianLawLean/NRWO/Beschluesse.lean)).

Kommt die Behörde trotz ordnungsgemäßer Einberufung nicht beschlussfähig zusammen und kann die Amtshandlung nicht warten,
führt der Wahlleiter sie selbst durch ([§ 18](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12013915/NOR12013915.html)). Der
Verfassungsgerichtshof hat 2016 zur Bundespräsidentenwahl, für die diese Bestimmung sinngemäß gilt, entschieden: Eine
Ermächtigung im Vorhinein scheidet für Amtshandlungen aus, die unmittelbar der Sicherung der Wahlgrundsätze dienen.

## Auszählung und die Tage nach der Wahl

| Wann | Was passiert | Bestimmung |
|---|---|---|
| Wahltag, nach Schluss | Stimmen werden gezählt; im Wahllokal bleiben Behörde, Hilfskräfte, Vertrauenspersonen, Wahlzeugen und akkreditierte Personen | [§ 84](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250859/NOR40250859.html) |
| Wahltag, nach Schluss | Örtliche Wahlbehörde zählt Wahlkarten der Briefwahl mit, die bis zum zweiten Tag vor der Wahl bei Gemeinde oder Bezirkswahlbehörde waren und bei der Gemeinde vorsortiert wurden | [§ 40](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250835/NOR40250835.html), [§ 84](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250859/NOR40250859.html) |
| Wahltag, frühestens 17 Uhr | Ergebnisse der Gemeinden mit Wahlsprengeln und der Städte mit eigenem Statut (außer Wien) werden veröffentlicht, sobald die Niederschriften fertig sind | [§ 86](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250861/NOR40250861.html) |
| 1 Tag danach, ab 9 Uhr | Bezirkswahlbehörde prüft und zählt die übrigen Wahlkarten der Briefwahl | [§ 90](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250865/NOR40250865.html) |
| 4 Tage danach, ab 9 Uhr | Landeswahlbehörde prüft die aus anderen Ländern weitergeleiteten Wahlkarten | [§ 96](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250866/NOR40250866.html) |
| 15 Tage danach | Zahl der verspäteten Wahlkarten wird festgestellt | [§ 90](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250865/NOR40250865.html) |

Die Ergebnisse werden in Niederschriften festgehalten und weitergemeldet ([Modell](AustrianLawLean/NRWO/Auszaehlung.lean), [Modell](AustrianLawLean/NRWO/Ermittlung.lean)).

## Wenn die Wahl wiederholt wird

Muss das Abstimmungsverfahren ganz oder teilweise wiederholt werden, schreibt die Bundesregierung die Wiederholungswahl
unverzüglich aus, für einen Sonntag oder Feiertag ([§ 116](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40188352/NOR40188352.html)). In der Regel ist wahlberechtigt, wer im abgeschlossenen
Wählerverzeichnis der ersten Wahl stand, und die Wahlbehörden bleiben so zusammengesetzt wie damals. Sind Verzeichnisse neu
zu erstellen, gilt das für die Wähler nicht. Sind Behörden neu zu bestellen, gilt es nicht für die Zusammensetzung. Außerdem
bindet die Rechtsansicht des Verfassungsgerichtshofs ([§ 115](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12014012/NOR12014012.html), [§ 116](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40188352/NOR40188352.html), [§ 117](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12014014/NOR12014014.html)). Werden nicht alle Wahlkreise wiederholt, kann mit
Wahlkarte im ganzen Bundesgebiet und im Ausland gewählt werden ([§ 116](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40188352/NOR40188352.html); [Modell](AustrianLawLean/NRWO/Wiederholung.lean)).
