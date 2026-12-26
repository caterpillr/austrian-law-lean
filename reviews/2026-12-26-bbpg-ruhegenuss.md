# Review: BB-PG, Ruhegenuss-Kern

## Umfang

`AustrianLawLean/BBPG/Ruhegenuss.lean`, `AustrianLawLean/Fragen/BundesbahnPensionen.lean`, geprüft gegen den abgelegten
RIS-Text (Fassung 26. 12. 2026) und die älteren Fassungen von § 5 und § 8. Kein RIS-Abruf, kein Build.

## Schritt 1: eigene Antworten (vor dem Öffnen des Moduls; die Signaturliste mit ihren Kurzkommentaren lag vor)

* 30 Jahre: Grundformel 40 + 20 × 1,229 = 64,58 %. Als „Ja“ nicht haltbar: 30 Jahre am 1. 9. 2026 enthalten notwendig Zeiten
  vor 2004 (§§ 64, 66, 53a ff.).
* 9 J 6 M: ja (§ 6 Abs 2, 10 Jahre). 9 J 5 M: nach der Grundregel nein, aber § 3a Abs 3 und 4.
* 31. 12. 1954: keine Kürzung nach Abs 2. 43 Monate: 15 %. § 2b, 29 Monate: 15,225 % gegen Deckel; offen, eher 15 %.
* Grenzen: 113/114 Monate = kein Anspruch/40 %; 42/43 = 14,70/15 %; § 2a 100/101 = 15/15,15 %; § 2b 28/29 = 14,70/15,225 %;
  44/45 Jahre = 81,79/83 % (83,015 gedeckelt); 1. 1. 1955: 0,35 % je Monat.
* 30. 7. und 31. 7. 2016: für § 3a, § 5 Abs 2, 3, 5, § 6 und § 8 kein Unterschied (nur § 5 Abs 4).
* Leicht zu übersehen: § 3a Abs 3, 4; Monatssatz § 8 Abs 1; § 9; §§ 53a bis 53d, 64, 66, 72; § 2a Abs 5; § 5 Abs 4; Kürzung
  auch bei Dienstunfähigkeit.

## Befunde

### Klasse 1 (falsche Aussage)

1. **Kürzung bei Dienstunfähigkeit ist geregelt.** `kuerzung` (Zweig `.gesundheit`), `VersetzungsArt`,
   `kuerzung_gesundheit_nicht_geregelt`, Befund „Versetzung nach § 2 Abs 1 Z 2“. § 5 Abs 2 Satz 1 erfasst jede „Versetzung in den
   Ruhestand“; § 2 Abs 1 Z 1 oder 3 bestimmt nur den Vergleichstag („frühestens … hätte bewirken können“). Ausgenommen sind
   nach Satz 3 nur Z 4 und Abs 2 Z 6. Fall: dienstunfähig, geboren 1965, 40 Monate vor dem Tag nach Z 1: Gesetz 14 % Kürzung,
   Modell `nichtGeregelt`. Dasselbe gilt für Versetzungen von Amts wegen (§ 2 Abs 2 Z 1 bis 5), für die ein Konstruktor fehlt;
   der Docstring von `allgemein` verengt Abs 2 auf Versetzungen „nach § 2 Abs 1 Z 1 oder 3“.
2. **Stichtag 31. Juli 2016 falsch begründet.** `fassungAb`, Dateikopf („Die Fassung … vor dem 31. Juli 2016 (ohne die
   Ausnahme des § 2 Abs 2 Z 6)“, „Geltungsbeginn“), `ruhegenuss_vor_fassung`, `ruhegenuss_fassung_grenze`. Die abgelegte
   Fassung zum 30. 7. 2016 (NOR40146274) enthält die Ausnahme nach § 2 Abs 2 Z 6 und 0,525 % bereits. Geändert hat sich in
   Abs 4 „Monatsletzten“ zu „Monatsersten“ (nicht modelliert). Fall: 30. 7. 2016, 43 Monate, geboren 1955: Gesetz 15 % wie am
   31. 7., Modell `nichtGeregelt`. Die Fassung von 2012 (ohne Z 6, 0,175 %) weicht wirklich ab; wann die spätere begann, ist zu
   belegen.
3. **Lesart Monatssatz: Richtung falsch.** Dateikopf, „Lesarten“: „höchstens so hoch, wie es die Jahre allein tragen; elf
   Monate über einem vollen Jahr würden … bis zu 1,1264 Punkte mehr bringen.“ Ab 6 Monaten rundet das Modell nach § 6 Abs 2 auf
   ein volles Jahr (+1,229), mehr als jeder Monatszuschlag. Fall 10 J 6 M: Modell 41,23 %, Monatslesart 40,61 % (niedriger).
   Fall 30 J 11 M: Modell 65,81 %, Monatslesart 65,71 %. Höher ist die Monatslesart nur bei 1 bis 5 Restmonaten (höchstens
   0,512 Punkte; 30 J 5 M: 65,09 statt 64,58 %).
4. **Jüngere und ältere Jahrgänge vertauscht.** Befunde, „Für jüngere Geburtsjahre gilt sie nicht“. § 5 Abs 5 nimmt die
   *älteren* (bis 31. 12. 1954 geborenen) aus; die jüngeren trifft die Kürzung.
5. **Frage 30 Jahre.** `frage_30_jahre`, ebenso `ruhegenuss_30_jahre`, `beispiel`-Fälle mit `.ohneUebergang`. `Lage.ohneUebergang`
   heißt laut Docstring „keine Zeiten vor 2004“. 360 Monate am 1. 9. 2026 ohne Zeiten vor 2004 gibt es nicht (höchstens 272
   Monate seit 1. 1. 2004). Die Frage nennt die Annahme nicht und antwortet „Ja“. Für diese Person gelten § 64 Abs 1 und 2 und,
   bei Jahrgang 1955 bis 1975 im Dienststand am 31. 12. 2004, § 66 Abs 2 (nur anteiliger Ruhebezug, daneben APG-Pension).
   Richtig wäre: Grundformel 64,58 %, für diesen Fall nicht der Ruhegenuss.

### Klasse 2 (fehlende Regel ändert das Ergebnis)

6. **§ 3a Abs 3 und 4.** `ruhegenuss`, `frage_neun_jahre_fuenf_monate`, Befund zu 9 J 5 M. Abs 3: unverschuldet krank oder
   geschädigt, 5 bis unter 10 Jahre: wie 10 Jahre. Abs 4: Arbeitsunfall, Berufskrankheit, Erblindung, Geistesstörung: ohne
   Mindestdauer. Fall: 113 Monate, Arbeitsunfall: Anspruch besteht, Modell `keinAnspruch`, Frage „Nein“. „Nicht modelliert“
   nennt die Absätze, das Ergebnis behauptet trotzdem „kein Anspruch“. Abhilfe: Eingabe oder offener Ausgang unter 10 Jahren.
7. **Monatssatz des § 8 Abs 1 fehlt.** `prozentJahre`. Der Text ordnet 0,1024 % je weiterem Dienstmonat ausdrücklich an. Das
   Modell entscheidet die Spannung zu § 6 Abs 2 im Code, obwohl der Kopf selbst „offen“ sagt, und kein Satz zeigt den
   Unterschied an einem Beispiel (AGENTS.md, offene Lesarten). Fall: 30 J 5 M: 64,58 oder 65,09 %. Abhilfe: `offen` bei
   abweichenden Lesarten oder ein Vergleichssatz.
8. **Geburtsgrenze bei § 2a und § 2b.** `kuerzung` (Zweige `.schwerarbeit`, `.vorzeitig`), Befund „Abs 5 gilt nur für Abs 2,
   nicht für Abs 3“. § 2a Abs 5 schließt vor dem 1. 1. 1955 Geborene ganz aus: `kuerzung … ⟨1954,12,31⟩ .schwerarbeit 10` gibt
   trotzdem 1,5 %. Bei § 2b ändert Abs 3 nur das „Ausmaß“ abweichend von Abs 2; dass Abs 5 dort nicht wirkt, ist eine
   unbelegte Lesart. Fall: geboren 1954, § 2b, 10 Monate: Modell 5,25 %, andere Lesart keine Kürzung. Nicht unter „Lesarten“.

### Klasse 3 (Überdehnung, Wortwahl)

9. `Lage` gilt auch für `kuerzung`: §§ 64 und 66 ändern die Kürzung nach § 5 nicht. Wer 1960 geboren und am 31. 12. 2004 im
   Dienst war, ist `uebergangsfall` und erhält `nichtGeregelt`; `frage_43_monate` setzt also still voraus, dass das nicht
   zutrifft.
10. Dateikopf „Jede Funktion gibt für Versetzungen davor `nichtGeregelt`“: `volleJahre`, `hatAnspruch`, `prozentJahre` haben
    kein Datum. Docstring von `beispiel_30_jahre` („steigt mit jedem Jahr“) sagt mehr als der Zahlenwert beweist und ist ab 45
    Jahren falsch.
11. Befunde „§ 72 ersetzt … den Ruhebezug durch eine Kontoerstgutschrift“: § 72 regelt die Ermittlung der Gutschrift; eine
    Ersetzung des Ruhebezugs steht dort nicht.

### Klasse 4 (Prosa, Tests)

12. Zwei Namen im Kopf existieren nicht: `prozent_45_jahre` (ist `prozent_44_und_45_jahre`), `kuerzung_gesundheit` (ist
    `kuerzung_gesundheit_nicht_geregelt`).
13. Befundtitel „Gleiche Dienstzeit, gleiches Ergebnis …“ und „am Monat abgeschnitten, nicht nach Jahren“ sind unverständlich;
    „genau nach 35 Jahren“: 40 + 35 × 1,229 = 83,015, also überschritten.
14. Kein Beispiel, in dem die Rundungsart entscheidet (15 Jahre: 46,145 %, `prozentJahre 15 = some 46150`).

## Ohne Befund

Zitate im Dateikopf (Teile um „[…]“ einzeln verglichen) stehen wörtlich im Text. Schwellen 113/114, 42/43, 100/101, 28/29,
44/45 und 31. 12. 1954/1. 1. 1955 rechnen wie Schritt 1. Kaufmännische Rundung ist als Lesart genannt und richtig umgesetzt.
`offen` über 15 % bei § 2a und § 2b ist vertretbar (Abs 3 weicht nur beim Ausmaß ab; dass der Deckel gilt, liegt näher).
Die Beispiele sind als Eingaben erfüllbar, außer den in Befund 5 genannten.

## Gesamturteil

Nicht reif. Vor dem Einreichen zu beheben: Befunde 1 bis 6; bei 7 und 8 die Lesart offen führen oder ausweisen und belegen.
Zahlen und Schwellen der Grundformel stimmen; falsch sind vor allem Anwendungsbereich (Dienstunfähigkeit, Stichtag,
Übergang) und mehrere Sätze der Prosa. Keine Rechtsauskunft.

## Erledigung

| Fund | Erledigung |
|---|---|
| K1.1 `kuerzung`, `.gesundheit` | Behoben: `VersetzungsArt.gesundheit` entfernt; Z 2 wird wie die übrigen Versetzungen gekürzt, die Monate zählen bis zum frühesten Zeitpunkt nach Z 1 oder 3 (Lesart, im Dateikopf und an `allgemein`). Der Test `kuerzung_gesundheit_nicht_geregelt` entfällt. |
| K1.2 `fassungAb`, Geltungsbeginn | Behoben: die Fassung vom 30. Juli 2016 hat die Ausnahme nach § 2 Abs 2 Z 6 schon; geändert hat sich dort Abs 4. Das Fenster bleibt ab 31. Juli 2016 als Stand der heutigen Fassung; 2012 hatte die Ausnahme noch nicht. Die Begründung ist korrigiert. |
| K1.3 Lesart Monatssatz | Behoben: 10 Jahre und 6 Monate ergeben nach § 6 Abs 2 elf Jahre (41,23 %); nur der Monatssatz allein ergäbe 40,61 %. Die falsche Aussage „höchstens so hoch“ ist gestrichen. |
| K1.4 Befund Geburtsjahr | Behoben: der Satz zu Geburtsjahren vor 1955 ist richtiggestellt. |
| K1.5 `frage_30_jahre`, `ruhegenuss_30_jahre` | Behoben: Die Frage nutzt jetzt 20 Jahre mit Dienstbeginn 2006 (52,29 %), also ohne Zeiten vor 2004. Die 30-Jahres-Formel bleibt als `beispiel_30_jahre` (reine Formel). |
| K2.6 § 3a Abs 3 und 4 | Behoben: neuer Fall `Lage.besondererFall`; damit `nichtGeregelt` (`uebergang_nicht_modelliert`). Die Frage zu 113 Monaten nennt die Annahme „kein Dienstunfall nach § 3a Abs 4“. |
| K2.7 Monatssatz im Code | Teilweise: Die Lesart steht jetzt an `prozentJahre` und im Dateikopf mit beiden Zahlen. Kein `offen`-Ausgang im Code; das bleibt offen für PR.md (Entscheidung des Maintainers). |
| K2.8 § 2a Abs 5, § 2b | Behoben für § 2a: Jahrgänge vor 1955 ergeben `nichtAnwendbar` (`kuerzung_schwer_grenze`). § 2b: der gelesene Text nennt keine Geburtsgrenze; das steht im Befund. |
| K3.9 `Lage` in `kuerzung` | Bewusst beibehalten: §§ 53a bis 72 werden für die Kürzung als Übergangsfall behandelt, weil der Text die Kürzung nicht von ihnen ausnimmt. Offen in PR.md. |
| K3.10 Dateikopf „Jede Funktion“ und `beispiel_30_jahre` | Behoben: der Kopf nennt nur `ruhegenuss` und `kuerzung`; der Docstring ist auf das Rechenbeispiel begrenzt. |
| K3.11 § 72 | Behoben: „stellt … auf eine Kontoerstgutschrift nach dem APG um“ statt „ersetzt den Ruhebezug“. |
| K4.12 Namen im Kopf | Behoben: `prozent_44_und_45_jahre` steht im Kopf; `kuerzung_gesundheit` ist entfallen. |
| K4.13 Befundtitel und „35 Jahre“ | Behoben: Titel umformuliert; „schon im 35. Jahr über den ersten zehn (83,015 %)“. |
| K4.14 Rundungsbeispiel | Behoben: `runde_halb_aufwaerts` (15 Jahre, 46,15 %). |
