# Review vor dem PR: Abschussplan und Jagdverbote Salzburg, Wien, Kärnten (27. 12. 2026)

## Umfang und Vorgehen

Geprüft: die Module `SbgJagdG/{Abschuss,Verbote}`, `WrJagdG/{Abschuss,Verbote}`, `KtnJG/{Abschuss,Verbote}`, die Fragendatei, die zwei neuen Zeilen in `site/meldepflichten.md`
samt Sätzen in `Meldepflichten/Uebersicht.lean`. Zuerst Gesetzestexte, Fragen und Signaturen mit eigenen Grenztagen, dann das Modell. Besonderes Augenmerk auf den Code,
der nach dem ersten Review dazugekommen ist. Kein `lake build`: Die Beispiele unten sind aus den Definitionen gelesen, nicht ausgeführt. Keine neue Judikaturabfrage;
das zitierte Erkenntnis 2004/03/0182 (Kärnten, Hochsitz) wurde nicht am Rechtssatz nachgeprüft.

Stichproben im Prüfblatt („ohne Wirkung“): Kärnten § 61a (**falsch eingeordnet**, Fund 1), Kärnten § 53 (Einschränkung des Abschusses durch Verfügung; für die
modellierten Ergebnisse vertretbar) und Wien § 86 (örtliche und zeitliche Jagdverbote; ändert keine Zahl des Pakets, begrenzt aber jedes „nicht verboten“).

## Klasse 1: falsches Ergebnis

1. **Kärnten, Fütterungsbescheid nach § 61a Abs 3** (`KtnJG.Verbote.fuetterungVerboten`). § 68 Abs 1 Z 13 sagt „sofern nicht § 61a Abs. 3 anzuwenden ist“. § 61a
   Abs 3 ist keine Erlaubnis, sondern die **strengere** Regel: im Umkreis von 400 m um die Rotwildfütterung darf nur Wild erlegt oder gefangen werden, das große
   Qualen oder Siechtum leidet, krank oder seuchenverdächtig ist. Das Modell gibt bei `ausnahme61a = true` immer `some false`, auch für ein gesundes Stück in 50 m.
   Behebung: in diesem Fall 400 m (auch anderes als Schalenwild) und Eingabe `kranke`; sonst `none`. § 61a im Prüfblatt und im Dateikopf nachtragen.
2. **Wien, halbautomatisches Gewehr auf Schalenwild** (`WrJagdG.Verbote.Waffe.halbautomat`, `waffeVerboten`). § 88 Abs 2 verbietet auf Schalenwild jedes Gewehr mit
   Patronenhülse unter 40 mm. Die Konstruktoren schließen sich aus: `.halbautomat false` hat keine Hülsenlänge und gibt auf Schalenwild `some false`. Behebung:
   `halbautomat (huelseMm : Nat) (grossesMagazinMoeglich : Bool)` und beide Bedingungen prüfen.
3. **Salzburg, Mitteilung vor dem 15. April** (`SbgJagdG.Abschuss.mitteilungNoetig`). § 60 Abs 4 Satz 3: erst wenn das Einvernehmen **bis 15. April** nicht erzielt
   werden kann. `stichtag` dient nur dem Geltungsbeginn; `mitteilungNoetig 2026 ⟨2026, 3, 1⟩ none = some ja`. Behebung: bei `none` und Stichtag bis 15. April `nein`
   oder `offen` (Verschiebung am freien Tag beachten), Satz zum Grenztag.
4. **Salzburg, Abschüsse ohne Plan vor dem 15. April** (`SbgJagdG.Abschuss.freiOhnePlan`). § 61 Abs 1 Satz 3 greift erst, wenn der Plan nicht bis 15. April erlassen
   ist. `freiOhnePlan ⟨2026, 3, 1⟩ false 12 = some 12`. Behebung: bis 15. April `none` (bzw. `offen`), Satz zum 15./16. April.
5. **Kärnten, krankes Wild über den Abschussplan hinaus** (`KtnJG.Abschuss.vomAbschussrechtGedeckt`). § 52 Abs 4: Wild, das infolge
   einer Verletzung großen Qualen ausgesetzt, krank oder seuchenverdächtig ist, ist „auch während der Schonzeit und über den Abschußplan (§ 57) hinaus zu erlegen“. Die Funktion kennt Plan, Freizone, § 57b und §§ 72, 72a, nicht
   diese Pflicht, und sagt für das kranke Stück `some false`. Behebung: eigene Eingabe `notfall` (mit Anzeigepflicht im Docstring; § 98 Abs 1 Z 16 nennt sie).

## Klasse 2: zu fest oder irreführend

6. **„nur … wenn“ als „ja“** (`SbgJagdG.Verbote.treiberZulaessig`, `falleZulaessig`). § 71 Abs 2 („dürfen … nur eingesetzt werden, wenn“) und § 72a Abs 1 („nur
   solche Vorrichtungen“) nennen notwendige Bedingungen. Beide Funktionen heißen „zulässig“ und geben `ja`. Nach der Hausregel: bei erfüllten Bedingungen `offen`,
   oder Namen und Docstring auf „Bedingungen des Absatzes erfüllt“ ändern.
7. **Wien, Treibjagd vor dem 15. September** (`WrJagdG.Verbote.treibjagdZuFrueh`). Nur der Jänner ist `offen`, der 1. Februar bis 14. September `ja`. Der Grund im
   Docstring (Bezugsjahr) gälte für den Februar ebenso. Das Gesetz sagt an anderer Stelle: „Das einzelne Jagdjahr läuft vom 1. Jänner bis zum 31. Dezember.“ Behebung:
   Jänner `ja` mit dieser Fundstelle, oder die offene Lesart für die ganze Zeit nach dem Ende der Vorsaison begründen.

## Klasse 3: fehlende Prüfung

8. **Wien, § 74 ohne Vorjahre** (`pachtAbschussUeberschritten`): `jahreVorher = 0` ergibt `some false` (es gibt keinen Durchschnitt); auch Summe größer 0 bei 0 Jahren
   geht durch. Behebung: `none`.
9. **Unmögliche Zeitfolge** (`meldungRechtzeitig` in Salzburg und Kärnten, `gruenvorlageNoetig`): Eine Meldung vor der Erlegung ist „rechtzeitig“ bzw. befreit von der
   Grünvorlage. Behebung: `none`, wenn der Meldetag vor dem Erlegungstag liegt (bei Fallwild ist der Auffindungstag gemeint, so benennen).
10. **Wien, Treibjagd-Begriff** (`treibjagdGottesdienstVerboten`, `treibjagdZuFrueh`): § 87 Abs 3 (mehr als vier Schützen und Treiber) wird nicht geprüft, die
    Docstrings sagen nicht, dass eine Treibjagd vorausgesetzt ist (anders `treiberUnmuendigVerboten`). Behebung: Eingabe wie dort oder die Annahme im Docstring.
11. **Salzburg, Ausnahmebewilligung § 56 Abs 2** (`schonzeitVerstoss`): § 54 Abs 1 nimmt die „Fälle der §§ 56“ aus, also auch die Bewilligung nach Abs 2. Die Eingaben
    sind `notfall` (Abs 1) und `ausnahme` (laut Docstring „die im Satz genannten anderen Ausnahmen“); für Abs 2 ist keine genannt. Behebung: Docstring von `ausnahme`
    und Dateikopf um § 56 Abs 2 ergänzen.

## Klasse 4: Text

12. `Fragen.JagdAbschussSbgWienKtn.frage_sbg_jaehrling_2026`: Die Frage nennt kein Land. „Müssen Sie 2026 in Salzburg in einer Rotwild-Kernzone …“.
13. `frage_sbg_krankes_reh`: „Die Meldung an den Hegemeister bleibt Pflicht“ steht nicht im Satz (nur Erlegungspflicht und Schonzeit).
14. `SbgJagdG/Verbote.lean`, „Nicht modelliert“: „Die Strafen (§ 158 Abs 1 Z 17 bis 19 …) stehen in `SbgJagdG.Abschuss` nicht als eigener Verstoß“ ist überholt
    (`Verstoss.weidverbot`, `.treibjagd`, `.fallen`).
15. `WrJagdG/Abschuss.lean`, „Geltungsbeginn“: §§ 74 und 77 fehlen, obwohl die Funktionen ab 1. Jänner 2014 antworten.

## Ohne Fund

Grenztage der Fristen (Salzburg fünf Tage, Kärnten eine Woche, 28. April, 31. März), die Schonzeit-Wildartlisten in Salzburg § 54 und Kärnten § 51 Abs 1, die
Jährlinge ab 1. Jänner 2027, die Strafrahmen, die Nachtzeit-Regeln der drei Länder und die zwei neuen Zeilen der Meldepflichten samt Sätzen.

## Erledigung

Jeder Fund wurde gegen den Gesetzestext geprüft.

| Fund | Erledigt durch |
|---|---|
| 1 | `KtnJG.Verbote.fuetterungVerboten` bildet § 61a Abs 3 als eigene, strengere Regel ab (400 m, nur krankes, leidendes oder seuchenverdächtiges Wild). |
| 2 | `WrJagdG.Verbote.Waffe.halbautomat` hat die Hülsenlänge; auf Schalenwild gilt die 40-mm-Grenze. |
| 3 | `mitteilungNoetig` verlangt die Mitteilung erst nach dem 15. April. |
| 4 | `freiOhnePlan` gibt bis zum 15. April `none`. |
| 5 | `KtnJG.Abschuss.vomAbschussrechtGedeckt` hat die Eingabe `notfall` (§ 52 Abs 4). |
| 6 | Docstrings von `treiberZulaessig` und `falleZulaessig`: `ja` heißt nur, dass dieser Satz nicht hindert. |
| 7 | `treibjagdZuFrueh`: Jänner liegt im Jagdjahr vor dem 15. September. |
| 8 | `pachtAbschussUeberschritten` gibt ohne vorangegangenes Jagdjahr `none`. |
| 9 | Meldungen vor der Erlegung geben `none`. |
| 10 | Docstrings nennen die Annahme bzw. `istTreibjagd`. |
| 11 | Docstring von `schonzeitVerstoss` nennt die Bewilligung nach § 56 Abs 2. |
| 12 bis 15 | Texte berichtigt. |

## Nachtrag: letzte Durchsicht vor dem PR (27. 12. 2026)

Alle Definitionen wurden noch einmal Satz für Satz mit den Gesetzestexten verglichen, die Rechtssätze zu Salzburg § 158 und Kärnten § 68 im RIS nachgelesen.

| Fund | Erledigt durch |
|---|---|
| Wien: Die Ausnahme des § 89 Abs 2 (Zielbeleuchtung bei Schwarzwild) galt im Modell schon ab 2014, die Fassung aber erst ab 23. 7. 2020. | `WrJagdG.Verbote.methodeVerboten` gibt davor `none`; Grenztag in `nachtzielhilfe_schwarzwild`. |
| Salzburg: VwGH Ra 2018/03/0133 erging zur früheren Fassung (Auffangtatbestand damals Z 8d, heute Z 8c); das stand nicht dabei. | Als Lesart gekennzeichnet, Gegenlesart `mindestStrafbarMitAuffang` mit `auffangtatbestand_unterschied`; Hinweis in der Frage. |
| Salzburg: Zur Unmöglichkeit gibt es VwGH Ra 2025/03/0046 (11. 8. 2026), im RIS auch zu Z 8a geführt. | Im Kopf ergänzt. |
| Salzburg: Der Rechtssatz zu Ra 2015/03/0008 betrifft den Höchstabschuss, nicht nur die Schonzeit. | Kopf und Docstring von `hoechstUeberschritten`. |
| Wien: Treibjagd im Jänner beruht auf einer Lesart. | In `treibjagdZuFrueh` als Lesart mit Gegenlesart genannt. |
| Befundzeile der Webseite war ungenau. | Ersetzt durch die Zustellgrenze 28. April in Kärnten (`zustellung_grenze`). |
