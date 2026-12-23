# Review: Wiener Hundeführschein (§ 5a WrTHG, Verordnung LGBl. Nr. 33/2010, Hundeführscheinverordnung)

Stand 22. 12. 2026. Geprüft: `WrTHG/Pflichthunde.lean`, `WrTHG/HundefuehrscheinFristen.lean`, `WrTHG/Pruefung.lean`, die Änderungen in
`Hundehaltung.lean`, `Fragen/Hunde.lean`, `Faelle/RottweilerImOrtsbereich.lean` und `WrTHG/Hundefuehrschein.lean` gegen die Normtexte,
die Gesamtfassungen, die Novellen LGBl. Nr. 18/2018, 70/2018, 12/2019, 40/2022, 6/2024 und die Entscheidungen im RIS.

Keine verdrehte Ungleichung und keine falsche Rundung gefunden. Die Zitate aus VGW-001/042/9497/2025, VGW-001/004/4420/2018,
VGW-001/042/1418/2021 und VGW-001/016/11933/2021 stimmen in den geprüften Stellen mit dem Text überein; eine Entscheidung gegen die
Lesart zum Fristbeginn beim Welpen wurde nicht gefunden (VGW-001/042/14617/2022 betrifft einen als Welpe aufgenommenen Rottweiler,
erörtert den Fristbeginn aber nicht).

## Klasse 2: Widerspruch zu Quellen

### 2.1 Es gibt eine Entscheidung des VfGH zu § 5a Abs 1 und 2 und zur Verordnung

`Pflichthunde.lean`, `## Rechtsprechung`: „Eine Entscheidung eines Höchstgerichts zu § 5a Abs 2 oder 10 und zur Verordnung ist nicht
gefunden“, VfGH 0 Treffer. Die Abfrage durchsuchte nur Rechtssätze. Mit `--entscheidungstexte` findet sich **VfGH 9. 3. 2011,
G60/10; V80/10** (`ECLI:AT:VFGH:2011:G60.2010`): Die Anträge gegen § 5a Abs 1 und 2 (idF LGBl. Nr. 29/2010) und gegen das Wort
„American Staffordshire Terrier“ in § 1 der Verordnung wurden abgewiesen, im Übrigen zurückgewiesen. Der VfGH hält die
Verordnungsermächtigung für hinreichend bestimmt (Punkt 2.1.3 bis 2.1.5: Rassen, bei denen wegen Größe, Beißkraft oder erwiesener
Gefährlichkeit das Alltagswissen nicht genügt) und die Abstufung nach Gefährdungspotenzial für sachlich (2.2).

**Behebung:** Entscheidung in `## Rechtsprechung` aufnehmen (Volltext selbst lesen), den Satz „nicht gefunden“ und die Trefferzahl
berichtigen; ebenso die VfGH- und VwGH-Angaben in `HundefuehrscheinFristen` mit „nur Rechtssätze durchsucht“ kennzeichnen oder neu abfragen.

### 2.2 § 15 Abs 8 beantwortet die offene Frage zum Verordnungsgeber

`Pflichthunde.lean`, Befund „Verordnungsgeber“ („Ob eine Neuerlassung durch den Magistrat nötig wäre, untersucht das Modell nicht“),
und `Hundehaltung.lean`, Kopf („stammt von der Landesregierung“): § 15 Abs 8 WrTHG (angefügt durch LGBl. Nr. 40/2022) ordnet an, dass
die Verordnungen LGBl. Nr. 33/2010 und LGBl. Nr. 59/2005 (idF LGBl. Nr. 32/2010) „jeweils als Verordnungen des Magistrates in
Geltung“ bleiben. Außerdem nennt Abs 2 den Magistrat seit LGBl. Nr. 70/2018, nicht erst „spätestens“ seit 1. März 2019.

**Behebung:** § 15 Abs 8 zitieren und den Befund ersetzen; in `Hundehaltung.lean` ergänzen „gilt nach § 15 Abs 8 als Verordnung des
Magistrats“; im Kopf von `Pruefung.lean` denselben Hinweis.

## Klasse 3: Überzogene Ergebnisse

### 3.1 Fristende am Sonn- oder Feiertag wird mit „nein“ entschieden

`HundefuehrscheinFristen.rechtzeitig`, `erforderlichAm`, `maulkorbFolgeAm` (ebenso `imFenster`, `wiederholungBis`). Annahme 1 überträgt
§§ 902, 903 ABGB, lässt aber die Verschiebung des § 903 weg und nennt sie nur unter „Nicht modelliert“. Am Ende hängt eine Handlung;
nach den Kernlogik-Regeln in `AGENTS.md` sind dann beide Enden zu rechnen und dazwischen `offen` zu geben.
Gegenbeispiele: erster Verstoß 14. 3. 2026, Nachweisfrist bis Sonntag, 14. 6. 2026, Nachweis am Montag, 15. 6.:
`maulkorbFolgeAm` liefert `.fuehrscheinWiederholen`. Im Fall Rottweiler endet die Frist am 15. 11. 2026, einem Sonntag; eine Prüfung am
16. 11. ist im Modell verspätet.

**Behebung:** Die Fristen über `Grundlagen/Fristende.lean` (`Regel.ende`, `Ende.rechtzeitig`) rechnen und `offen` zulassen, samt Beispiel
mit Ende am Sonntag; `erforderlich_erst_nach_ablauf` anpassen. „Binnen 2 Jahren“ (Zeitraum eines Verstoßes) kann bleiben, wenn als
Lesart genannt.

### 3.2 Modul III: „weitere Situation“ und Wiederholung

`Pruefung.anzahlAbs4`, `modul3Zulaessig`, `modul3_beispiele`, `wiederholung_zaehlt_nicht`. § 5 Abs 4 zählt mit „insbesondere“ auf;
auch eine nicht genannte Situation kann eine Aufgabe „gemäß Abs. 4“ sein (Gegenlesart: die „zusätzlichen Situationen“ des Abs 3 Satz 2).
Das Modell antwortet für [andere Hunde, Jogger, Kinderwagen, `sonstige`] fest mit `nein`.

**Behebung:** `offen`, wenn die vier nur mit `sonstige` erreicht werden. Beim Befund „dieselbe Situation viermal genügt nie“ das Wort
„Lesart“ dazuschreiben oder auch dort `offen` geben.

### 3.3 Abs 10 ohne Anhaltspunkte

`Pflichthunde.einstufung`, `ohne_anhaltspunkte_abstammung`: Bei verneinten Anhaltspunkten aus dem Erscheinungsbild gibt die Abstammung
fest `ja`. Abs 10 Satz 1 verlangt die Beurteilung „nach dem äußeren Erscheinungsbild“; die Gegenlesart führt zum anderen Ergebnis und
ist von keiner gefundenen Entscheidung ausgeschlossen. Die Lesart ist als Annahme 4 genannt.

**Behebung:** entweder `offen` für (Abstammung `ja`, Anhaltspunkte `nein`) oder im Doc-Kommentar die Gegenlesart nennen und einen Satz
mit dem Unterschied an diesem Beispiel führen.

## Klasse 4: Kleinere Unschärfen

1. **Zeitlicher Geltungsbereich** (`HundefuehrscheinFristen`): Die Wiederholung nach Abs 8 gilt seit LGBl. Nr. 70/2018, Abs 4 in der
   heutigen Form seit LGBl. Nr. 18/2018, Abs 8a seit LGBl. Nr. 12/2019, jeweils ohne eigene Übergangsbestimmung; das Modell rechnet
   Fenster für jede erste Prüfung ab 2000. Bestandshunde hatten nach dem (entfallenen) § 15 Abs 3 ein Jahr ab Einführung der Pflicht,
   also bis 30. 6. 2011 (VfGH G60/10); eine Ausnahme für sie gibt es nicht. Beides unter „Nicht modelliert“ nennen.
2. **Frühere Fassung von Abs 4** („frühestens jedoch ab dem sechsten Lebensmonat“, Fassung 2015, ebenso VfGH G60/10) gehört zur
   Spannung beim Welpen: Sie stützt die Lesart, ist aber nicht mehr geltender Text.
3. **Miniature Bullterrier:** VGW-001/048/3695/2016 (15. 11. 2016), auf das sich VGW-001/042/1418/2021 beruft, fehlt; dort mit
   gerichtlich bestellter Sachverständiger.
4. `Pruefung.praxisZulaessig` ist die Identität; `praxis_nur_nach_theorie` beweist § 1 Abs 2, nicht die Zulassung nach Abs 1 Satz 3.
   Entweder die Zulassung streichen oder als ausgewiesen kennzeichnen.
5. `Pruefung.theorieBestanden` verlangt die 30 Fragen nicht (`theorieBestanden 5 4 = true`); im Docstring sagen, dass
   `fragenzahlZulaessig` gesondert zu prüfen ist.
6. `gutachten_entscheidet` (`rfl`), `anhaltspunkte_ohne_gutachten` und `erscheinungsbild_vor_abstammung` entfalten nur `einstufung`;
   als ausgewiesen kennzeichnen und nicht als Schlüsselsatz in der Modultabelle führen.

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 1 | Behoben: VfGH G60/10, V80/10 im Abschnitt „Rechtsprechung“ von `Pflichthunde`, Suchen berichtigt. |
| 2 | Behoben: § 15 Abs 8 zitiert, Befund ersetzt, Hinweis in `Hundehaltung`. |
| 3 | Behoben durch `rechtzeitigW` und `maulkorbFolgeW` (beide Enden) mit `halterfrist_sonntag`; die rechnerischen Funktionen bleiben und sind als solche genannt. |
| 4 | Behoben: mit `sonstige` erreichte Vierzahl ist `offen`; die Zählung verschiedener Situationen ist als Lesart genannt. |
| 5 | Gegenlesart `einstufungGegenlesart` und Satz `einstufung_lesarten` ergänzt. |
| 6 | Geltungsbereich unter „Nicht modelliert“. |
| 7 | Satz zur früheren Fassung in der Spannung ergänzt. |
| 8 | Nicht übernommen: Die Entscheidung wurde nicht gelesen. |
| 9, 10, 11 | Doc-Kommentare berichtigt, ausgewiesene Sätze gekennzeichnet. |
