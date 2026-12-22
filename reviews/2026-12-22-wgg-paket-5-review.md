# Review WGG Paket 5 (Commit 614d8b51, Worktree wgg-5 bei 0d9cb24b)

## Befunde

1. **Klasse 2, § 35 Abs 3 (`p35/abs3`), `AustrianLawLean/WGG/EntziehungAnerkennung.lean`, `absehenVoraussetzung35`.** Ist bei allen Personen das Verschulden offen (`betroffen35 = .offen`) und sind sie fristgerecht enthoben, kommt `.ja` heraus. Damit liefert `folge35` `.absehenMoeglich`, obwohl möglicherweise niemand betroffen ist, und genau diesen Leerfall führt das Modul selbst als offen. Richtig: `.ja` nur, wenn mindestens eine Person sicher betroffen ist (sonst `.offen`), oder die Lesart ausdrücklich nennen. Kein Satz deckt den Fall (siehe Eigene Mutanten, M1 überlebt; zugleich Klasse 3).
2. **Klasse 2, § 37 Abs 1 (`p37/abs1/satz1`, `satz2`), `BezeichnungAufhebung.lean`, `bezeichnungVerboten37`, `firmaVerboten37`.** Beide antworten `.verboten`, ohne das Tatbestandsmerkmal „Bauvereinigung“ abzufragen (über `zuwiderhandlung38` folgt daraus auch die Strafbarkeit nach § 38), obwohl die Spannung im Modulkopf sagt, wer keine Bauvereinigung ist, sei nicht genannt. Richtig: Eingabe `istBauvereinigung`, sonst `.nichtGeregelt`.
3. **Klasse 2, § 34 Abs 2 (`p34/abs2`), `AnerkennungVerfahren.lean`, `rueckwirkung34`.** Fehlt nur noch die Anhörung (`anerkennung34 = .erstNachAnhoerung`), ergibt der Fangzweig `_` das Ergebnis `.nichtGeregelt`, obwohl Abs 2 den Fall regelt, sobald anerkannt wird; `rueckwirkung34_faelle` schreibt das fest. Richtig: `.offen` oder ein eigener Wert „erst nach Anhörung“.
4. **Klasse 2, § 40 Abs 1 Z 2 mit § 39 Abs 10 (`p40/abs1/z2`), `BezeichnungAufhebung.lean`, `ausserKraft40`.** § 39 Abs 10 ordnet für Grundstückserwerb vor dem 1. Juli 1979 an, dass § 11 **Abs 2** erster bis dritter Satz WGGDV weiter gilt; § 40 und § 39 Abs 8 nennen **Abs 3**. `ausserKraft40 (.wggdv1940 11 2 1) = .ja` (in `aufgehoben40_ausnahmen` festgeschrieben) steht ohne jeden Hinweis da. Richtig: die Stelle als Wortlautfrage nennen und für § 11 Abs 2 Satz 1 bis 3 `.offen` liefern oder die Weitergeltung nach § 39 Abs 10 ausdrücklich abgrenzen. (Die Abweichung Abs 2/Abs 3 ist ein möglicher Eintrag für die RIS-Kandidaten, am PDF nicht geprüft.)
5. **Klasse 4, Übergangsrecht, Modulköpfe `EntziehungAnerkennung.lean` und `BezeichnungAufhebung.lean`.** § 39 wird nirgends genannt, ist in keinem WGG-Modul erfasst und steht in keinem Paket der Paketliste. Richtig wäre, die Grenzen zu nennen: § 39 Abs 2 Satz 2 (Vorgehen nach § 35 bei Altvereinigungen), § 39 Abs 6a (Ende der Anerkennung kraft Gesetzes ab 1. April 2001 ohne Bescheid, gegenüber § 35 Abs 1 Satz 1 „nur mit Bescheid“) sowie § 39 Abs 8 und 10 (Weitergeltung des alten Rechts trotz § 40).
6. **Klasse 4, `AustrianLawLean/WGG/AufsichtRegierungskommissaer.lean:56` und `:65` (Paket 4).** „Die §§ 35, 35a und 36 sind noch nicht modelliert“ ist durch dieses Paket veraltet. Richtig: auf `EntziehungAnerkennung` und `EntziehungFolgen` verweisen (`vorgehenNach35` mit `folge35`).
7. **Klasse 4, § 33 Abs 3 (`p33/abs3/satz1`), `AnerkennungVerfahren.lean`, `fristgerecht33`.** Die Frist läuft „nach § 33 Abs 2 AVG“, der Postlauf (§ 33 Abs 3 AVG) wird weder gerechnet noch erwähnt. Richtig: in den Annahmen sagen, dass `vorgelegt` der nach § 33 Abs 3 AVG maßgebliche Tag ist.

## Werkzeuge

* `stellen --streng`: 29/29 Absätze, 53/53 Sätze, 0 Fehler, 0 Warnungen. Keine `@nicht-modelliert`.
* `hinweise`: 0 Fehler, 0 Hinweise.
* `mutiere` (Berichte `~/scratch/mut/wgg5/mutiere.json`, `mutiere2.json`, nicht neu gerechnet; spätester Stand je Modul): 311 Mutanten, 283 gültig, 275 getötet, 8 überlebt. Die Überlebenden sind gleichwertig bzw. unerheblich (0 gegen 1 Cent). Sätze ohne brechenden Mutanten (`vorteil36_nie_ueber`, `grenzen36_gleich`) und Definitionen ohne gültigen Mutanten (`entziehungsForm35`, `uebernahmeDurchBescheid36b`) sind im Paketbericht behandelt; die Mutanten von Hand habe ich nicht nachgerechnet.

## Satz für Satz

* §§ 31, 32: in Ordnung.
* § 33: Abs 1, Abs 2 in Ordnung; Abs 3 Befund 7.
* § 34: Abs 1 in Ordnung; Abs 2 Befund 3.
* § 35: Abs 1, 2, 4 in Ordnung; Abs 3 Befund 1. „hat“ (§ 35a) vor „kann“ (Abs 3) ist in `folge35` richtig; die vier Gründe sind alternativ.
* § 35a: in Ordnung (geringerer Ersatz offen, größerer genügt nicht, angemessene Frist als Wertung, „alle Eigentümer“, „an das Land“).
* § 36: Abs 1, 3, 4, 5 in Ordnung. Abs 2: in Ordnung als ausgewiesene Annahme.
* §§ 36a, 36b: in Ordnung (Zweck in § 36b Abs 1 als Zweck gelesen, vertretbar und benannt).
* § 37: Abs 1 Befund 2; Abs 2, 3 in Ordnung.
* § 38: in Ordnung.
* § 40: Abs 1 Befund 4; Abs 2 in Ordnung.

## Zusatzfragen

1. **Übergangsrecht:** § 39 Abs 1 (Altvereinigungen gelten als anerkannt) ist durch die Eingabe `anerkannt` verträglich. Einschränkend oder ergänzend zu diesem Paket sind Abs 2 Satz 2, Abs 6a und Abs 8/10 (Befunde 4, 5). In den übrigen Absätzen habe ich keine Einschränkung der §§ 31 bis 38 gefunden. In der Gesamtfassung (Zwischenspeicher 13. 12. 2026) fand die Suche nach §§ 31 bis 38 in den nachfolgenden Übergangsartikeln keinen Treffer. § 40 selbst: Aufhebung mit zwei Ausnahmen und „soweit noch in Kraft“ ist abgebildet; Abs 2 mit GrEStG-Ausnahme ebenso.
2. **§§ 31 bis 34:** Behörde, Sitz, Schriftform, Parteien, Äußerung, Rechtsmittel stimmen. Finanzbehörde ohne § 35a ist richtig; „34 bis 36“ mit § 35a als offene Lesart ist vertretbar. Eine Bedarfsprüfung verlangt § 34 nicht, das Modell hat keine.
3. **§ 35:** „hat“/„kann“ richtig, Gründe alternativ, Fall ohne schuldhafte Person offen; Lücke bei offenem Verschulden (Befund 1).
4. **§ 35a:** in Ordnung. Wer übernimmt: das Land.
5. **§ 36 Abs 2:** Die Gleichsetzung Vorteil = Nettovermögen minus Leistung steht nicht im Wortlaut, ist aber eine vertretbare und offen ausgewiesene Annahme. Grenze nach § 10 Abs 2/3 (Einlagen ohne Kapitalberichtigung plus Gewinnanteil), Verkehrswerte zur Rechtskraft, Basis letzter Abschluss mit beiden Vermerken. Rechenbeispiel: Aktiva (Verkehr) 5 000 000, Passiva 3 200 000, netto 1 800 000; Einlagen 250 000, davon 50 000 aus Kapitalberichtigung, Gewinnanteil 7 000, Grenze 207 000; Mindestleistung 1 593 000. Vorläufig auferlegte 500 000 angerechnet: noch 1 093 000. Das deckt sich mit den Formeln; gerundet wird nicht (ganze Cent). `geldleistungGenuegt36` nimmt ein beliebiges Netto und prüft Rechtskraft nicht selbst (`nettoEndgueltig36` getrennt).
6. **§§ 36a, 36b:** Zweck nicht als Voraussetzung; keine eigene Frist; Verhältnis zu § 35a über `verpflichtet35a` stimmig.
7. **§§ 37, 38:** Der Text nennt 7 260 € direkt (keine Umrechnung nötig). § 38 enthält keine Subsidiaritätsklausel („strengerer Strafe“) und keinen Verfall. Frist im Straferkenntnis und besondere Umstände sind abgebildet.
8. **Häufige Fehler:** fehlendes Tatbestandsmerkmal (Befund 2), `nichtGeregelt` statt offen (Befund 3), veralteter Bestand (Befund 6). Kein Widerspruch zu `AnerkennungAufbau`, `Gewinnverteilung`, `AufloesungAufsichtsrat` gesehen (nur die verwendeten Definitionen gelesen).

## Eigene Mutanten

* M1: `EntziehungAnerkennung.absehenVoraussetzung35`, `betroffen35 v == .nein` → `betroffen35 v != .ja`: **überlebt** (Befund 1).
* M2: `AnerkennungVerfahren.rueckwirkung34`, Zweig `.erstNachAnhoerung => .offen` ergänzt: gebrochen von `rueckwirkung34_faelle` (Befund 3).

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

Gate, Vollbau, `zitate`, Hashes, Negativkontrollen, Seitenbau; Mutanten von Hand aus dem Paketbericht; Rechtsprechung (RS0125908 nicht nachgelesen); § 39 nur gegen die Stellen dieses Pakets; RIS-PDF zur Abweichung in § 39 Abs 10.

## Behebung

1. Zutreffend; `absehenVoraussetzung35` gibt `.offen`, wenn niemand sicher betroffen ist; `abberufung35_grenzen` ergänzt (der Mutant `== .nein` bricht den Satz).
2. Zutreffend; `bezeichnungVerboten37` und `firmaVerboten37` mit Eingabe `istBauvereinigung`; Satz `ohneBauvereinigung37_nie_verboten`.
3. Zutreffend; `rueckwirkung34` bei `.erstNachAnhoerung` `.offen`.
4. Zutreffend (§ 39 Abs 10 nennt Abs 2, § 39 Abs 8 und § 40 Abs 1 Z 2 nennen Abs 3); `ausserKraft40` und `verweisErsetzt40` mit Erwerbstag, Satz `erwerb1979_grenzen`, Wortlautfrage im Modulkopf.
5. Zutreffend; § 39 Abs 6a gerechnet (`endeKraftGesetzes39`, `anerkennungWeggefallen35`), Abs 2 Satz 2, 8 und 10 als Grenzen genannt, Module bei § 39 in `stand/` ergänzt.
6. Zutreffend; Kopf von `AufsichtRegierungskommissaer` und `EntziehungAnerkennung` zur Abgrenzung von `vorgehenNach35` und `folge35` nachgezogen.
7. Zutreffend; Annahme zu § 33 Abs 3 AVG im Kopf.
