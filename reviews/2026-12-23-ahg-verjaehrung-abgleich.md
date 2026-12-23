# Review: § 6 AHG, Verjährung (`AHG/Haftung.lean`, `Fragen/Amtshaftung.lean`, `Faelle/Betriebsuntersagung.lean`)

23. Dezember 2026. Unabhängige Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Geprüft gegen
§§ 6 und 8 AHG (`NOR40153328`, `NOR40270761`), die 54 Rechtssätze zu `AHG §6`, RS0017550 und die Entscheidungstexte
1 Ob 55/04a, 1 Ob 373/98d, 1 Ob 53/07m, 1 Ob 8/02m, 1 Ob 41/15h (für die Reichweite von RS0130160 auch die
Trefferstellen in 1 Ob 183/16t und 1 Ob 169/15g).

## Ergebnis

Die Wortlaute von RS0050336, RS0130160, RS0050392, RS0017550 und die Stellen aus 1 Ob 55/04a und 1 Ob 8/02m stimmen.
Die Rechnung zu Zehnjahresschranke, Jahr nach Rechtskraft, freien Tagen und Rückersatz ergibt in den geprüften Fällen
das Erwartete. Ein sachlicher Fund betrifft die Aufforderung innerhalb des Jahres nach Rechtskraft: Dazu gibt es
Rechtsprechung, die das Modell übersieht und deren Fehlen es ausdrücklich behauptet.

## Klasse 1 (verdrehte Ungleichung, falsche Rundung)

Kein Fund.

## Klasse 2 (Widerspruch zu Rechtsprechung)

### 2.1 `AHG.Haftung.endeUnter` (`voll = true`), `klagefrist`: Aufforderung ganz innerhalb des Jahres nach Rechtskraft

* **1 Ob 373/98d** (23. 3. 1999, SZ 72/51): »Deshalb ist das Aufforderungsschreiben vom 4. Juni 1996, dessen Zugang in den
  Zeitraum einer noch mehr als drei Monate wirksamen Ablaufhemmung fiel, für die Klärung der Verjährungsfrage
  bedeutungslos.« Die Ablaufhemmung war das Jahr nach Zustellung des VwGH-Erkenntnisses.
* **1 Ob 53/07m** (26. 6. 2007) bestätigt das: Es gibt keine Addition, die kürzere Hemmung geht in der längeren auf
  (**RS0122387**, unter den 54 Rechtssätzen). Zu 1 Ob 55/04a sagt es, dort habe die Frist wegen des
  Aufforderungsverfahrens über die Frist nach § 6 Abs 1 Satz 1 hinaus gedauert.
* **Modell:** `voll = true` rechnet `max grund (fristMindest v) + hemmungTage …`, gleich wann die Aufforderung erging.
* **Gegenbeispiel** (mit `#eval` nachgerechnet): Kenntnis 1. 3. 2023, Rechtskraft 2. 11. 2025, Aufforderung 4. 6. 2026,
  Klage 1. 12. 2026. `beispielVerjaehrt` liefert `offen`. Nach 1 Ob 373/98d hat die Aufforderung keine Wirkung, das Ende
  ist der 2. 11. 2026, also verjährt (ohne andere Hemmungsgründe). Ebenso: Aufforderung am 1. 6. 2026, Rechtskraft erst
  am 2. 2. 2032, Klage am 1. 3. 2033: Modell `offen`.
* **Folgeaussagen, die so nicht stimmen:** im Kopf »Zur Frage, ob die Aufforderung das Jahr nach Rechtskraft verlängert,
  wurde sonst nichts gefunden«; der Befund »Zwei offene Lesarten«; der Docstring von `endeUnter`;
  `frage_aufforderung_im_mindestjahr` (die Antwort »Offen« nennt den Fall ohne Wirkung nicht); `CORRECTIONS.md`.
* **Vorschlag:** Liegt `aufforderungsfristEnde a ≤ fristMindest v`, verlängert die Aufforderung das Mindestjahr auch in
  der großzügigen Lesart nicht: `max (grund + hemmungTage …) (fristMindest v)`. Offen bleibt nur die Überschneidung
  (die drei Monate reichen über das Jahr hinaus). `beispielAufforderungImMindestjahr` (Aufforderung einen Tag vor Ende
  des Jahres) ist so ein Fall und kann `offen` bleiben. 1 Ob 373/98d und RS0122387 in den Kopf, dazu ein Satz mit
  dem Gegenbeispiel.

## Klasse 3 (still entschieden, überzogen)

### 3.1 Annahme (6), `fristLaufend` mit `zehnJahre`: drei Jahre ab Kenntnis bei strafbarer Handlung

RS0130160 sagt allgemein »sofern die dreijährige (subjektive) Frist nicht noch früher abläuft und die Verjährung
herbeiführt«. Das Modell lässt bei `zehnJahre` (auch beim Straftat-Fall) die drei Jahre nie früher ablaufen. 1 Ob 41/15h
betraf den Fall des nicht bekannt gewordenen Schadens; eine Entscheidung zum Straftat-Fall des AHG ist damit nicht
belegt, und der Wortlaut (»erst nach zehn Jahren«) trägt die Lesart des Modells. Sie ist aber fest verdrahtet, ohne
Satz, der den Unterschied an einem Beispiel zeigt, und RS0130160 wird an der Stelle nicht als Gegenlesart genannt.
Vorschlag: Gegenlesart nennen und ein Beispiel führen, oder beim Straftat-Fall mit früher Kenntnis `offen`.

### 3.2 Annahme (6): Verweis auf ein Modell, das es in diesem Baum nicht gibt

»Das neuere Modell zur Haftentschädigung nach § 8 StEG 2005 liest den ähnlich lautenden Satz als das spätere der beiden
Enden.« Ein Verzeichnis `AustrianLawLean/StEG` gibt es hier nicht; es liegt nur auf einem nicht gemergten Zweig. Den Satz
streichen.

### 3.3 `hemmungEnde`: Ende der drei Monate auf einem freien Tag

Das Ende rückt nicht (Annahme 1, Docstring). Ob »für die dort bestimmte Frist« die nach § 903 ABGB bzw. Art 5 EuFrÜb
verlängerte Frist meint, ist offen; die Wahl ändert die Hemmungsdauer um ein bis mehrere Tage und damit `.ja` oder
`.nein` am Grenztag. Sie ist nur als »Anwendung« genannt, ohne Beispiel. Vorschlag: in die großzügige Lesart aufnehmen
oder als Lesart mit Beispiel führen.

## Klasse 4 (Unschärfen)

1. Kopf von `AHG/Haftung.lean`, Punkt zu 1 Ob 8/02m: nennt noch `klagefristEnde`; die Deklaration gibt es nicht mehr
   (der Webseitenbau löst Namen in Code-Schrift auf).
2. `verjaehrung_beispiele`: Der Docstring nennt »ohne Antwort 90 Tage später (7. Jänner 2030)«, kein Konjunkt prüft das.
3. Die entfernten Zeilen prüften `klageVorFristablauf ⟨2026, 12, 5⟩ (tagNr 2027 3 5) = true`. Übrig sind nur die
   `false`-Seiten (`Fragen`, `Faelle`); die Grenze ist nicht mehr beidseitig abgesichert.
4. `frage_spaete_kenntnis`: Die Antwort nennt das Ende 1. 3. 2027, der Satz beweist nur `.ja` am 2. 3.; die andere
   Seite steht in `beispiel_zehnjahresschranke`.
5. Annahme (1) stützt das Rücken auf § 903 ABGB und RS0017550; die Beispiele rechnen `Regel.zivilrecht`, das auch den
   Samstag verschiebt (Art 5 EuFrÜb). Das sollte dort genannt sein.
6. Die Annahmen stehen in der Reihenfolge (1), (2), (6), (3), (4), (5).

## Geprüft ohne Fund

* Wochentage und Feiertage der Beispiele (u. a. 2. 11. 2029, 2. 1. 2023, Ostern 2029 mit 3. 4. und 10. 4., 2. 5. 2029).
* `rechtskraft_haelt_verjaehrung_offen`, `mindestjahr_le_endeUnter`, `zehnjahresschranke`, `aufforderung_verlaengert`:
  Aussage und Docstring passen; die Voraussetzungen sind durch Anwendungsbeispiele belegt.
* `verjaehrt`: Die Spanne zwischen `voll = false` und `voll = true` ist richtig geordnet; der Karfreitag bleibt offen.
* RS0126070 nennt auch `AHG §6` und `§8`. Da die Antwort eine Eingabe ist, ändert das die Rechnung nicht; die Wendung
  »die zum StEG ergangene RS0126070 … wird nicht übertragen« sollte aber sagen, dass das RIS sie auch zu § 6 AHG führt.
* Nicht modelliert und so genannt: Vergleichsverhandlungen (RS0034526), §§ 1494 ff ABGB (RS0109755).

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 2.1 | Am Text von 1 Ob 53/07m nachgelesen und bestätigt (dort auch die Ablehnung von OLG Wien 14 R 155/02w). `endeUnter`: Endet die Hemmung spätestens mit dem Jahr nach Rechtskraft, verlängert sie es nicht. Satz `aufforderung_im_mindestjahr_bedeutungslos`, Grenzbeispiel, Kopf, Befund, Frage und `CORRECTIONS.md` angepasst. |
| 3.1 | Als Lesart im Kopf (Annahme 6), Satz `beispiel_straftat_lesart`. |
| 3.2 | Satz über das StEG-Modell gestrichen. |
| 3.3 | Als Anwendung im Kopf (Annahme 7), Satz `beispiel_ende_drei_monate_lesart`. |
| 4.1 bis 4.6 | Name berichtigt; 7. Jänner 2030 und beide Seiten von `klageVorFristablauf` geprüft; `frage_spaete_kenntnis` beidseitig; Samstag in Annahme 1 genannt; Annahmen geordnet. Satz zu RS0126070 ergänzt. |

