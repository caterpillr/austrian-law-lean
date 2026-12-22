# Semantische Prüfung: Allaussagen KlGG (Fristen, Rückforderung), BPGG (§§ 14a bis 19, 38 bis 43), K-SHG 2021 § 12

Stand 22. 12. 2026. Geprüft gegen die Normtexte im Zwischenspeicher (`.ris-cache/`: NOR12146550, -551, -556, -557; NOR40130112, NOR40205188,
NOR40154074, NOR40277592, NOR12107014; NOR12107033 bis -037, NOR12110290; LKT40019897) und gegen die Definitionen der Ausgangsmodule.
Kein Lean-Bau, keine RIS-Abfrage. Nicht geprüft: § 13 K-SHG (Deckelung 175 v. H.), § 24 BPGG, die Rechtssätze.

In den Ungleichungen der Lean-Sätze selbst und in ihrer Richtung wurde kein Fehler gefunden. Die Funde betreffen die Prosa.

## Klasse 2: Widerspruch zum Normtext

1. **„Mindestens“ wird zu „kein Vorschuss“ und „höchstens“.** § 18a Abs 3 Satz 1: „Vorschüsse mindestens in Höhe des Pflegegeldes der Stufe 3 … bzw. 4“.
   `mindestvorschuss` und die Sätze `mindestvorschuss_2026_ab_stufe_4`, `mindestvorschuss_2026_stufe_3` betreffen nur den Mindestbetrag. Ist er null,
   folgt nicht, dass kein oder nur ein kleinerer Vorschuss gewährt wird.
   - Kopf von `BPGG/AnspruchsuebergangNachlassAllaussagen.lean`: „gibt es bei zuerkannter Stufe 4 bis 7 nie einen Vorschuss“ und „bei Stufe 3
     höchstens den Unterschied zur Stufe 4“.
   - Ebenda, `## Befunde`: „kommt bei Stufe 4 und höher kein Vorschuss nach § 18a vor“.
   - `Fragen/BPGGAnspruchsuebergang.lean`, `frage_vorschuss_stufe_4`: „Bekommt er einen Vorschuss …? Im Modell nein“; „Bei Stufe 3 bleiben 295,90 Euro“.
   - `site/befunde.md`, Zeile „Pflegegeld: Übergang an Dritte …“: „nie einen Vorschuss nach § 18a“.
   Vorschlag: überall „Mindestvorschuss null“ bzw. „der Mindestvorschuss ist 295,90 Euro“; dazu, dass das Modell über einen höheren Vorschuss nichts sagt.

## Klasse 3: Überzogen, Ausnahme fehlt

2. **§ 18a Abs 5 fehlt in der Frage zum Tod.** `frage_pflegender_allein`: „Wer … überwiegend ohne angemessenes Entgelt gepflegt hat (Z 1), geht den anderen
   Berechtigten vor … sein Antrag genügt“. Nach § 18a Abs 5 sind die in Abs 1 genannten Personen (Familienhospizkarenz) „vorrangig berechtigt“, also
   möglicherweise vor der Person nach Z 1. Das Modell kennt das nicht (im Kopf nur als „nicht modelliert“). Die Antwort und der Kopfpunkt zu § 19
   (`berechtigte_z1_vorrang`) sollten den Fall ausnehmen.
3. **`site/befunde.md`, Zeile „Je Person nie mehr, Alleinerziehende ab acht Kindern vorn“** nennt weder die Lesarten (Z 2, Z 3, Z 4 kumulativ) noch die
   nicht modellierte Deckelung nach § 13, die laut Modulkopf schon ab drei Erwachsenen greift und das Ergebnis ändern kann. So liest es sich als
   Aussage über die ausgezahlte Leistung. „liegen … über“ meint den Prozentsatz nach § 12.

## Klasse 4: Unschärfen

4. `AnspruchsuebergangNachlassAllaussagen`, Kopf und Docstring von `auszahlung_gdw_vorschuss_plus_eins`: „wenn der Antrag nicht vor dem Beginn der Karenz
   gestellt wurde“. Der Satz vergleicht Monate (`b ≤ a`). Ein Antrag am 1. eines Monats bei Karenzbeginn am 15. liegt vor dem Beginn und bringt trotzdem
   einen Monat Abstand. Richtig: „wenn der Karenzbeginn nicht in einem späteren Monat als der Antrag liegt“ (so in `## Befunde`).
5. Ebenda, Kopf: „Rest und Vorschuss ergeben mindestens das Gebührende, bei nicht überzahltem Vorschuss genau (`rest_nach_vorschuss_gdw`)“. Das „mindestens“
   beweist `rest_nach_vorschuss_le`, nicht der genannte Satz.
6. `site/befunde.md`, Zeile „Rückforderung …“: „14 Tage danach immer `nein`“. `verspaetet_nach_verschiebung` verlangt mehr als 14 Tage
   (`Ende + 14 < stichtag`). Richtig: „mehr als 14 Tage danach“. 14 ist dabei eine Grenze des Modells.
7. `Fragen/KleingartenFristen.lean`, `frage_abloese_pachtzins`: „Nein, die Frist beträgt nach § 11 Abs 5 KlGG ein Jahr“ steht ohne „im Modell“ und ohne
   die Lesart (Berechnung nach § 902 ABGB, Verschiebung). Der Satz belegt ein Datumspaar (10. 5. 2027, Stichtag 10. 5. 2029).
8. `KtnSHG/LebensunterhaltAllaussagen.lean`, Kopf: `gegenlesart_zuschlag_nur_letzte_stufe` gibt es nicht; es ist ein unbenanntes `example`. Die
   Namensauflösung beim Bau der Webseite dürfte daran scheitern. Außerdem zeigt das Beispiel nur die Gegenlesart zu Z 4, nicht zu Z 3, wie der Kopf sagt.

## Ohne Fund

`KlGG/FristenAllaussagen`, `KlGG/PachtzinsAllaussagen`, die geänderte Zeile in `KlGG/Pachtzins`, `Fragen/KleingartenRueckforderung`,
`BPGG/Uebergang1993BPGGAllaussagen` samt `Fragen/PflegegeldUeberleitung1993`, `Fragen/SozialhilfeKaernten` und die übrigen neuen Zeilen in
`site/befunde.md`.

## Zweites Review: nur die Lean-Aussagen

Ein zweiter, unabhängiger Durchgang (ohne Rechtsrecherche) fand keine falsche Aussage und keine unerfüllbare Voraussetzung. Funde:

| Nr. | Klasse | Fund |
|---|---|---|
| L1 | 2 | Kopf des Anspruchsübergang-Moduls: „Jeder Satz hat darunter ein `example`“ stimmt nicht. |
| L2 | 2 | Mindestvorschuss null wird als „kein Vorschuss“ wiedergegeben. |
| L3 | 2 | Befund zu § 12 K-SHG nennt Lesarten und § 13 nicht. |
| L4 | 3 | Veraltete Vermerke „nicht bewiesen“ in `KtnSHG/Lebensunterhalt.lean` und `KlGG/Kuendigung.lean`. |
| L5 bis L7 | 3 | Allgemeine Sätze ohne Anwendung auf Daten (`PachtzinsAllaussagen`, `LebensunterhaltAllaussagen`, `Uebergang1993BPGGAllaussagen`). |
| L8 | 3 | Entfaltungen nicht als „ausgewiesen“ gekennzeichnet. |
| L9 bis L14 | 4 | Wiederholte Beispiele in Fragen; fehlende Einschränkung „ab 2000“; Verweis auf `berechtigte_z1_vorrang`; „14 Tage danach“; Rundung nur für zwei Teilsummen; Fachjargon in einem Docstring. |

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| Klasse 2: Mindestvorschuss (auch L2) | Kopf, Befunde, Frage `frage_vorschuss_stufe_4` und `site/befunde.md` sagen „Mindestvorschuss null“ bzw. „295,90 Euro“; über höhere Vorschüsse sagt das Modell nichts. |
| Klasse 3: § 18a Abs 5 | Vorrang der Personen in Familienhospizkarenz bei `berechtigte_z1_vorrang` und in der Frage als nicht modelliert genannt. |
| Klasse 3: K-SHG-Befund (auch L3) | Lesarten und Deckelung nach § 13 in `site/befunde.md` genannt. |
| Klasse 4: Monatsvergleich, `rest_nach_vorschuss_le`, „mehr als 14 Tage“, „im Modell“ in der Frage, erfundener Satzname | Berichtigt. |
| L1, L5 bis L7 | Am Ende der vier Module wendet je ein `example` die allgemeinen Sätze auf Daten an; Kopfsätze angepasst. |
| L4 | Vermerke durch Verweis auf den jetzt bewiesenen Satz ersetzt. |
| L8 | Entfaltungen als ausgewiesen gekennzeichnet. |
| L10 bis L14 | Berichtigt. |
| L9 | Belassen: Fragen dürfen Beispiele des Grundmoduls wiederholen. |

## Dritte Durchsicht (ohne Vorwissen, nur Dateien und Normtexte)

Fand einen Fund der Klasse 1, drei der Klasse 2 und zwölf der Klasse 3. Jeder wurde gegen den Wortlaut geprüft.

| Fund | Klasse | Was geschehen ist |
|---|---|---|
| `KtnSHG.summe_steigt`: Docstring sagte „steigt nicht“, der Satz zeigt „sinkt nicht“ | 1 | berichtigt |
| § 43 Abs 2 Satz 1 zweiter Halbsatz (sinngemäße Geltung von § 38 Abs 1 erster Satz) fehlte; Prosa sagte „nie übergeleitet“ | 2 | Prosa auf § 38 Abs 1 Satz 1 eingeschränkt, Halbsatz unter ‚Nicht modelliert‘ genannt |
| § 19: bloß Beteiligte bei vorliegendem Überwiegen | 2 | Frage und Befund nennen, dass der Wortlaut eher zum Nachlass führt; die Definition des Ausgangsmoduls (`offen`) bleibt unverändert, offene Frage |
| `vorausschauRechtzeitig`: Auflage im Vorjahr gilt als rechtzeitig (`KlGG/Pachtzins.lean`) | 2 | nicht Teil dieses Beitrags (Definition bereits übernommen), offene Frage |
| `KlGG/Kuendigung.lean`: Ende von ‚länger als …‘ rückt auf den Werktag | 3 | wie oben, offene Frage |
| Annahme ‚am 30. Juni 1993 noch zuerkannt‘; ‚leistungsberechtigt‘ bei drei Erwachsenen; Ausnahmen des § 13 K-SHG | 3 | ergänzt |
| Vorschussfrage begann mit ‚Nein‘, obwohl der Wortlaut offen lässt, wie das Zuerkannte zu berücksichtigen ist | 3 | beginnt mit ‚Offen‘ |
| § 14a Satz 1 statt Satz 2; `@key` für § 18a Abs 3 Satz 5 ohne Aussage; ‚geleistet‘ statt ‚zu leisten‘; Gegenlesart Z 3; Rundungsfrage ohne Teilbarkeit; ‚steigt sogar streng‘; zwei Begründungen in `KlGG/Kuendigung.lean` | 3 | berichtigt |
