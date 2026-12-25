# Review: Salzburger Gemeinde-Vertragsbedienstete, Bezüge bei Verhinderung, Urlaub, Ende (25. 12. 2026)

Gegenstand: `AustrianLawLean/SbgGVBG/Entgeltfortzahlung.lean`, `Urlaub.lean`, `Ende.lean`, `AustrianLawLean/GemVBG/Endtermin.lean`
und die Salzburger Fragen in `AustrianLawLean/Fragen/GemeindeBediensteteBezug.lean`. Maßstab: Gem-VBG 2001 (RIS, Stand
25. 12. 2026), für § 38 zusätzlich die Fassung bis 31. 12. 2015, für §§ 39, 43, 47, 120 die Fassung bis 15. 7. 2026. Die
Antworten auf die Fragen und die Randtage wurden vor dem Lesen der Module aus dem Gesetzestext bestimmt.

Ergebnis: Die fünf Salzburger Antworten in den Fragen stimmen. Sechs Funde der Klasse 1, fünf der Klasse 2, mehrere kleinere.
Die wörtlichen Zitate „…“ der vier Module stehen im geltenden Text.

## Klasse 1 (falsches Ergebnis)

### 1.1 `Urlaub.werktage`: § 130 Abs 9 ist falsch gelesen, die alte Staffel nach Dienstalter fehlt

§ 130 Abs 9 letzter Satz: Für Dienstverhältnisse, die vor dem 1. Jänner 2016 begonnen haben, bleibt § 38 Abs 2 „in der bisher
geltenden Fassung weiterhin mit der Maßgabe anwendbar“, dass 36 Werktage **spätestens** ab dem Jahr mit dem 43. Geburtstag
(bis 30. Juni) gebühren. Die bisherige Fassung (LSB40016139): 36 Werktage „bei einem Dienstalter von 25 Jahren“, erstmals in dem
Jahr, in dem dieses bis zum 30. September vollendet wird; Dienstalter ist die für die Vorrückung maßgebende Zeit.

Das Modul nennt das unter „Nicht modelliert“ als ‚entspricht dem Grundsatz‘ und lässt die 25-Jahre-Regel weg. Beispiel: Geburt
1. März 1987, Eintritt vor 2016, für die Vorrückung maßgebende Zeit ab 1. September 2002 (angerechnete Zeiten): 25 Jahre
Dienstalter am 1. September 2027, also 36 Werktage für 2027. `werktage 2027 ⟨1987, 3, 1⟩ false = some 30`. Dasselbe trifft
Altfälle mit `altfall = true` (32 statt 36). Auch der Befund ‚hat unter 43 zwei Werktage mehr‘ (`sbg_altfall_32`) ist so zu weit.
Nötig: Dienstbeginn bzw. Dienstalter als Eingabe, oder `none` für Eintritte vor 2016 unter 43.

### 1.2 `Urlaub.verfallen`: § 43 Abs 5 wirkt auf Urlaub zurück, der vor seinem Inkrafttreten verfallen war

Die Fassung bis 15. 7. 2026 (LSB40013217) hat keinen Abs 5. Geprüft wird nur `stichtag`, nicht der Verfallstag.
`verfallen ⟨2027, 1, 1⟩ 2024 false none none .nein = some .nein`, obwohl der Verfallstag (31. 12. 2025) vor dem 16. 7. 2026
liegt und nach dem damaligen Wortlaut Verfall eingetreten ist. Eine Übergangsregel, die verfallenen Urlaub wiederaufleben lässt,
ist in den §§ 129 und 130 nicht zu finden. Ob Unionsrecht den Verfall ohnehin hindert, ist eine eigene Frage. Vorschlag: liegt
`verfallstag` vor `geltungsbeginn` und ist `hingewirkt ≠ .ja`, `.offen` (oder `none`) statt `.nein`. `sbg_ohne_hinwirken_kein_verfall`
und der Befund dazu sind entsprechend einzuschränken.

### 1.3 `Urlaub.arbeitstage` nach `Urlaub.anteil`: doppelte Aufrundung

§ 40 Abs 2: Teile von Arbeitstagen werden aufgerundet, „§ 38 Abs 4 ist in diesem Fall nicht anzuwenden.“ `anteil` rundet immer
nach § 38 Abs 4 auf ganze Werktage, `arbeitstage` nimmt nur ganze Werktage. `arbeitstage (anteil 30 86 365) = 7`; richtig ist
30 · 86/365 = 7,07 Werktage, mal 5/6 = 5,89, also 6 Arbeitstage. Nötig: eine Funktion für den Anteil bei Fünftagewoche, die nur
einmal rundet.

### 1.4 `Ende.entschaedigung`: Entschädigung auch nach Amtsverlust

§ 119 Abs 3: Mit dem Amtsverlust ist „jeder Anspruch der oder des Vertragsbediensteten aus dem Dienstvertrag“ erloschen;
Abs 4: ‚Das Gleiche gilt‘ beim Verlust der Staatsbürgerschaft in vorbehaltener Verwendung und beim Wegfall nach § 8 Abs 1 Z 1
lit b. `entschaedigung` hat keine Eingabe zur Art der Beendigung und gibt `some true`; `urlaubVerloren .verlust = false`,
`grundlageStunden … .verlust` liefert den vollen Jahresurlaub. Vorschlag: `Beendigung` als Eingabe, `.verlust` ergibt `false`
(eine unionsrechtliche Gegenlesart allenfalls als offen ausweisen).

### 1.5 `Ende.innerhalbSechsMonate`: Fristende am Sonntag oder Samstag nicht verschoben

Die Kündigung ist eine Erklärung; § 903 Satz 3 ABGB (mit Art 5 EuFrÜb auch für Samstage, siehe `Grundlagen/Fristende.lean`)
schiebt den letzten Tag auf den nächsten Werktag. Geburt 11. 1. 2027: sechs Monate enden Sonntag, 11. 7. 2027; eine Kündigung am
Montag, 12. 7., ist rechtzeitig. `innerhalbSechsMonate ⟨2027, 1, 11⟩ ⟨2027, 7, 12⟩ = false`. Weder Lesart noch Annahme nennt das.
Nötig: das Ende über die Bausteine aus `Grundlagen/Fristende.lean` rechnen; dazu ein Grenzfall am Wochenende.

### 1.6 `Entgeltfortzahlung.anspruch`: Berufskrankheit ohne Wartezeit

§ 113 Abs 1: Anspruch bei Unfall nach Dienstantritt, bei Krankheit „frühestens 14 Tage nach Dienstantritt“. Eine
Berufskrankheit ist eine Krankheit. Die Wartezeit hängt im Modell nur an `u = .krankheit`:
`anspruch ⟨2027, 1, 1⟩ .arbeitsunfallOderBerufskrankheit 5 0 .nein = some (.kalendertage 56)`. Die Gegenlesart (Berufskrankheit
wie Arbeitsunfall) ist nirgends genannt. Nötig: Berufskrankheit vom Arbeitsunfall trennen (Wartezeit, oder `offen`).

## Klasse 2 (irreführend)

### 2.1 `Ursache.unfall`

Der Docstring sagt ‚Unfall oder Krankheit, die kein Arbeitsunfall und keine Berufskrankheit ist‘. Wer eine Krankheit so eingibt,
umgeht die Wartezeit. Es muss ‚Unfall, der kein Arbeitsunfall ist‘ heißen.

### 2.2 `Ende.entschaedigung`: Voraussetzungen des § 47 Abs 1 fehlen

Der Anspruch setzt voraus, dass das Dienstverhältnis „nach dem Entstehen des Urlaubsanspruchs, jedoch vor Verbrauch“ endet.
Beides ist weder Eingabe noch ausgewiesene Annahme; auch bei vollständig verbrauchtem Urlaub kommt `some true`.

### 2.3 `Urlaub.werktage`: `none` für `altfall` ab 43

§ 130 Abs 9 sagt, was ab dem 43. Lebensjahr gilt (spätestens dann 36 Werktage, für alle Eintritte vor 2016, also auch vor
Dezember 2006). Die Lesart ‚sagt sie nicht‘ und der Docstring ‚ab 43 ist offen‘ treffen nicht zu; das Ergebnis ist `some 36`.

### 2.4 `Ende.sterbekostenbeitragHalbe`: Anspruchsberechtigte fehlen

§ 120 Abs 12: Der Beitrag „gebührt nur den gesetzlichen Erben, zu deren Unterhalt der Erblasser gesetzlich verpflichtet war“;
sonst kann er (Ermessen) anderen gewährt werden. Die Funktion gibt die Höhe ohne diese Eingabe, und ‚Nicht modelliert‘ nennt
das nicht.

### 2.5 `Ende.abfertigungDemGrunde`: Ausschluss nach § 120 Abs 4 letzter Satz

Bei Eigenkündigung nach Abs 3 gebührt nichts, wenn ein weiteres Dienstverhältnis zu einer inländischen Gebietskörperschaft
besteht. ‚Nicht modelliert‘ nennt aus Abs 4 nur ‚ein Anspruch je Kind, Vorrang‘; `sonder = .ja` ergibt `.ja`. Den Ausschluss als
Eingabe führen oder im Docstring von `sonder` nennen.

## Klasse 3 und 4 (kleiner)

* `Beendigung` hat keinen Konstruktor für das Ende nach § 113 Abs 9 (§ 114 Abs 1 Z 3). § 120 Abs 2 schließt es nicht aus;
  `.zeitablauf` ist laut Docstring nur das befristete Dienstverhältnis und ergäbe fälschlich `nein`, wenn man es wählt.
* `zeitraum`: Bei genau fünf Jahren ist ‚91‘ fest verdrahtet; ‚bis zu fünf Jahren‘ spricht eher für 42. Die Lesart ist genannt,
  aber nicht als offen geführt, und volle Monate unterscheiden fünf Jahre nicht von fünf Jahren und einigen Tagen.
* `endeTag`: Dass ohne Verständigung nie ein Ende eintritt und dass eine Verständigung vor dem 270. Tag wirkt, sind Lesarten, die
  unter ‚Lesarten‘ fehlen.
* Kopf von `Urlaub.lean`, Befund zu § 43 Abs 5: ‚setzt die dortige Rechtsprechung des EuGH um‘ ist ohne gelesene Materialien
  nicht belegt.
* Köpfe von `Urlaub.lean` und `Ende.lean`: § 130 Abs 32 nennt § 43 und § 47 nicht und aus § 120 nur Abs 2 und 11. Die
  Dokumente gelten laut RIS seit 16. 7. 2026; welche Vorschrift das Inkrafttreten von §§ 43 und 47 anordnet, ist am RIS zu
  klären und die Fundstelle so anzugeben (oder nur das RIS-Datum zu nennen).
* § 120 weicht gegenüber der Fassung bis 15. 7. 2026 in den verglichenen Stellen nur sprachlich ab (‚einverständlich‘ zu
  ‚einvernehmlich‘); das `none` davor ist vorsichtig, nicht falsch. `urlaubVerloren` hat dagegen keinen Geltungsbeginn.

## Randtage ohne Fund

14. Tag nach Dienstantritt (Anspruch), 13. (keiner); Abstand 182/183 Tage; Verständigung am 270./271./300. Tag (365./366./395.);
Geburt 30. 6., 1. 7., 2. 7. für das 43. Lebensjahr; Abs 7 Tag 15/16/30/31; § 117 mit Zugang am Monatsletzten und in der
Wochenfrist (keine Verschiebung eines Endes am Wochenende, weil dort nichts zu erklären ist).

## Stichprobe zu ‚nicht modelliert‘ und ‚ohne Wirkung‘

* §§ 129 bis 131: § 130 Abs 9 wirkt stärker als angenommen (1.1, 2.3).
* § 27: Abs 3 (Verlust der Bezüge während der Säumnis) wirkt auf § 113; im Modul ausgewiesen, in Ordnung.
* § 121 (Sonderverträge): wirkt nur vertraglich; die Nichtmodellierung ist vertretbar.

## Rechtsprechung

Wiederholt: Rechtssätze Justiz zu ‚Gemeinde-Vertragsbedienstetengesetz AND Urlaub‘: 0 Treffer, wie im Modulkopf angegeben.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 | Geprüft (§ 38 Abs 2 alt, LSB40016139; § 129 Abs 9; im Review als § 130 Abs 9 bezeichnet, der Text steht in LSB40017982 = § 129). `werktage` nimmt jetzt den Eintritt (`Eintritt`) mit dem Dienstalter; `sbg_dienstalter_grenze`. |
| 1.2 | `verfallen`: Verfallstag vor dem 16. 7. 2026 ohne Hinwirken ist `offen`; Satz und Befund eingeschränkt. |
| 1.3 | `anteilArbeitstage` rundet nur einmal; `sbg_anteil_einmal_runden`. |
| 1.4 | `entschaedigung` nimmt die Beendigung; Amtsverlust ist `offen` (Wortlaut: erloschen; Unionsrecht), `urlaubVerloren` wahr. |
| 1.5 | `innerhalbSechsMonate` über `Grundlagen.Fristende` (`Regel.zivilrecht`), Grenzfall am Sonntag. |
| 1.6 | `Ursache` trennt Arbeitsunfall und Berufskrankheit; Berufskrankheit in den ersten 14 Tagen ist `offen`. |
| 2.1 | Docstring berichtigt. |
| 2.2 | Eingabe `unverbraucht`. |
| 2.3 | Altfall ab 43 ergibt 36. |
| 2.4 | Eingabe `unterhaltsErbe`, sonst `none`. |
| 2.5 | Im Docstring von `sonder` und unter „Nicht modelliert“ genannt. |
| 3/4 | Konstruktor `.verhinderung`; Lesarten zu Abs 9 ergänzt; Aussage zur EuGH-Umsetzung und Hinweis auf § 130 Abs 32 gestrichen; `urlaubVerloren` mit Stichtag. Die Lesart bei genau fünf Jahren bleibt, sie ist im Kopf genannt. |
