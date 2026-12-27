# Review UrlG und EFZG, Branch `urlg-1` (Commit e32769752, `git diff main...urlg-1`)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Zahl je Klasse: **K1: 5 · K2: 11 · K3: 4 · K4: 5**

## K1: falsches Rechtsergebnis

### K1-1 Berechnungsart durch Kollektivvertrag braucht keinen § 18 Abs 4 ArbVG
`AustrianLawLean/UrlG/Antritt2.lean:237-247`, `AustrianLawLean/EFZG/GeltungWiederholung1.lean:232-235` und `:358-363`

Norm (§ 6 Abs 5 UrlG): Satz 1 „Durch Kollektivvertrag im Sinne des § 18 Abs. 4 Arbeitsverfassungsgesetz, BGBl. Nr. 22/1974, kann geregelt werden, welche Leistungen des Arbeitgebers als Urlaubsentgelt anzusehen sind.“ Satz 2 „Die Berechnungsart für die Regelung der Höhe des Urlaubsentgeltes kann durch Kollektivvertrag abweichend von Abs. 3 und 4 geregelt werden.“ § 3 Abs 5 EFZG ist gleich gebaut.

OGH RS0077541 (4 Ob 66/84, `ECLI:AT:OGH0002:1985:RS0077541`): Den Entgeltbegriff kann nur der Generalkollektivvertrag abweichend regeln, „während den einzelnen Branchenkollektivverträgen nach dem zweiten Satz des § 6 Abs 5 UrlG nur eine abweichende Regelung der Berechnungsart vorbehalten“.

Modell: Für jede Berechnungsart wird `false` geliefert, wenn es kein Kollektivvertrag nach § 18 Abs 4 ist. `EFZG…abweichendeBerechnungWirksam false .kollektivvertrag = false` ist als Satz bewiesen. In `Antritt2.Quelle` gibt es den Branchenkollektivvertrag gar nicht.

Vorschlag: Nach dem Gegenstand trennen (Entgeltbegriff: nur § 18 Abs 4; Berechnungsart: jeder Kollektivvertrag), Rechtssatz zitieren, Satz und Docstrings berichtigen.

### K1-2 § 10a Abs 6 Satz 2 fehlt bei Zeiten bei anderen Arbeitgebern
`AustrianLawLean/UrlG/Nachtschwerarbeit10a.lean:72-77` und `:205`

Norm: „Für die Bemessung des Urlaubsausmaßes werden nur volle Arbeitsjahre berücksichtigt. Nicht volle Arbeitsjahre werden voll berücksichtigt, wenn die Voraussetzungen der Abs. 1 und 5 erfüllt sind.“ Abs 5 regelt gerade die Zeiten bei anderen Arbeitgebern (mindestens sechs Monate, höchstens fünf Jahre).

Modell: Fremde Monate werden addiert und durch 12 abgerundet. Der Satz `elf_fremdmonate_kein_jahr` behauptet, elf Monate seien kein Jahr. Erfüllt diese Zeit Abs 1 (50 Nächte) und Abs 5 (ab sechs Monaten), zählt das nicht volle Arbeitsjahr nach Satz 2 aber voll. An der Grenze (4 eigene Jahre und 11 fremde Monate) ergibt das 2 statt 4 Werktage.

Vorschlag: Angefangene Arbeitsjahre, die Abs 1 und 5 erfüllen, als Eingabe voll zählen (Höchstausmaß fünf Jahre), andernfalls `offen`. Den Satz streichen. Rechtsprechung dazu habe ich nicht gefunden (nur 2 Rechtssätze zu § 10a).

### K1-3 EFZG gilt teilweise doch für Lehrlinge, Hausbesorger und Hausgehilfen
`AustrianLawLean/EFZG/GeltungWiederholung1.lean:54-57`, `:145-167`, `:294-300`

Norm (§ 1 Abs 4 Schlussteil): „unterliegt, sofern die Artikel II, III und IV nicht anderes bestimmen.“

Die Art. II bis IV sind **nicht** „Erstattung“, wie die Annahme behauptet. Laut BGBl. Nr. 399/1974 (PDF, S. 1881 bis 1883) ändern sie das Hausgehilfengesetz, das Hausbesorgergesetz und das BAG und erklären dort Teile des EFZG für anwendbar. Geltendes BAG § 17a Abs 7 (`NOR40221643`): „Die Bestimmungen des Artikels I, Abschnitt 1, § 2 Abs. 7, der §§ 3, 4, 6 und 7 sowie Abschnitt 2 Entgeltfortzahlungsgesetz (EFZG), sind anzuwenden.“

Modell: `gilt … .berufsausbildungsgesetz = false`. Damit sind für Lehrlinge auch §§ 3, 4, 6 und 7 verneint.

Vorschlag: Für Abs 4 nicht `false`, sondern „nur die in Art. II bis IV genannten Bestimmungen“ (je Gesetz eine Liste oder `offen`). Annahme und Satzkommentar berichtigen. Ob die Verweise in Hausbesorger- und Hausgehilfengesetz heute noch gelten, habe ich nicht geprüft.

### K1-4 Frage zum Studium ohne Abschluss: „bleiben es 30 Werktage“ ist falsch
`AustrianLawLean/Fragen/UrlaubImAlltag.lean:16-22`

Norm (§ 3 Abs 2): Neben dem Hochschulstudium (Z 3, nur „mit Erfolg abgeschlossen“) zählen die Schulzeit über die Schulpflicht hinaus (Z 2, bis vier Jahre) und andere Dienstzeiten ab sechs Monaten (Z 1).

Gegenbeispiel: Wer studiert hat, hat meist Matura. 240 Monate im Betrieb, 48 Monate Schule und 12 Monate früherer Job ergeben im eigenen Modell 300 Monate, also **36** Werktage. Der Satz setzt stillschweigend „keine anderen Vorzeiten“ (`{}`). Das ist ein falscher Alarm.

Vorschlag: „Das abgebrochene Studium zählt nicht. Schulzeit und frühere Jobs können aber zählen und zusammen die sechste Woche bringen.“ Ein Beispiel mit Schule und Job ergänzen.

### K1-5 Pflegefreistellung vor dem 1. November 2023 wird nach neuem Recht beantwortet
`AustrianLawLean/UrlG/Pflegeurlaub16.lean:55-56`, `:87-144`

Der Kopf sagt: „Vor dem 1. November 2023 galten andere Fassungen; für diese Zeit antworten die Funktionen mit offen.“ Das stimmt nur für `fristEnde` (dort `none`). Alle anderen Funktionen haben gar kein Datum.

Alte Fassung (`NOR40144616`), Abs 1 Z 1: „wegen der notwendigen Pflege eines im gemeinsamen Haushalt lebenden erkrankten nahen Angehörigen“. `grundPflege .geradeLinie false true true = true` ist für 2020 also falsch. Die Fassung des Abs 5 gilt laut § 19 Abs 14 ebenfalls erst seit 1. 11. 2023; `begruendungVerlangtRechtzeitig` antwortet trotzdem für 2020.

Vorschlag: Stichtag als Parameter (davor `offen`) oder den Satz im Kopf auf das Richtige beschränken und die Geltung ab 1. 11. 2023 in jedem Docstring nennen.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 Frage Teilzeit nach Karenz: Bedingungen fehlen, Unionsrecht nicht genannt
`Fragen/UrlaubImAlltag.lean:44-51`, `UrlG/Antritt2.lean:249-259`

Norm (§ 10 Abs 4): „Endet das Arbeitsverhältnis während einer Teilzeitbeschäftigung gemäß VKG oder MSchG oder Herabsetzung der Normalarbeitszeit nach den §§ 14a und 14b“ …, „ist der Berechnung der Ersatzleistung im Sinne des Abs. 1 jene Arbeitszeit zugrunde zu legen“.

- „Teilzeit nach der Karenz“ kann eine gewöhnliche vereinbarte Teilzeit sein. Dann gilt das „Ja“ nicht (falsche Entwarnung).
- Abs 4 betrifft nur Abs 1 (laufendes Urlaubsjahr). „Den offenen Urlaub“ und „aus einem Jahr“ klingen nach alten Urlaubsjahren.
- „Kündigen Sie selbst, zählt die laufende Arbeitszeit“ steht ohne Vorbehalt da. EuGH C-486/08 (Tirol), Tenor 1: In der Vollzeit erworbener Urlaub, den man nicht nehmen konnte, darf beim Wechsel in Teilzeit nicht gekürzt oder nur mit geringerem Entgelt verbraucht werden. Ob das § 10 UrlG bei Eigenkündigung trifft, habe ich nicht entschieden (OGH-Suche in Rechtssätzen zu § 10: 0 Treffer). Die Spannung fehlt im Modul (falscher Alarm möglich).

Vorschlag: „Elternteilzeit nach Mutterschutz- oder Väter-Karenzgesetz“ und „für das laufende Urlaubsjahr“ nennen, Unionsrecht als offen ausweisen.

### K2-2 Kann-Regeln werden als automatische Rechtsfolge gerechnet
`UrlG/Antritt2.lean:110-130`, `EFZG/GeltungWiederholung1.lean:200-209`

Normen: § 2 Abs 4 UrlG: „Solche Vereinbarungen können abweichend von § 12 vorsehen, daß“ (Z 1 bis 3). § 2 Abs 8 EFZG: „Solche Vereinbarungen können vorsehen, daß“ (lit a bis c).

`neueintrittZwoelftel`, `jahrDesHoeherenAusmasses`, `halbeWochenEinheiten` und `jahrDesHoeherenAnspruchs` geben Kürzung oder Verschiebung aus, ohne zu fragen, ob die Vereinbarung sie vorsieht. Die halbe Dauer nach lit a trifft Arbeitnehmer unmittelbar. `neueintrittZwoelftel` fragt auch nicht, ob der Vertrag im laufenden Urlaubsjahr begründet wurde.

Vorschlag: Eingabe `vereinbarungSiehtVor`, sonst `none`. Die Docstrings ebenso ändern.

### K2-3 § 10a Abs 1b: Null, wo der Text nichts verlangt
`UrlG/Nachtschwerarbeit10a.lean:87-93`

Norm: „Hat ein Arbeitnehmer zusätzlich zu Nachtschwerarbeit, die zu einem Zusatzurlaub nach Abs. 1 oder Abs. 1a geführt hat, mindestens 50mal Nachtschwerarbeit geleistet, gebührt ihm ein zusätzlicher Urlaubstag.“

Der Text sagt nicht, dass der Grundanspruch im selben Urlaubsjahr bestehen muss; das Sammeln über drei Jahre spricht eher dagegen. `hatGrundanspruch = false` ergibt fest 0. Außerdem zählen Nächte aus künftigen Jahren (`weitererTag true 2026 [(2030,50)] = 1`).

Vorschlag: Die Lesart ausweisen (sonst `offen`), `p.1 ≤ urlaubsjahr` verlangen.

### K2-4 Fristen: feste Tage und eigene Vergleiche entgegen der Fristenregel
- `UrlG/Pflegeurlaub16.lean:149-156` (§ 18a, „bis zum Ablauf von zwei Wochen nach Ende der Pflegefreistellung gehemmt“): `ende.plusTage 14` wird als festes Datum geliefert, auch wenn es ein Samstag oder Sonntag ist (Ende 14. 3. 2026 ergibt Samstag, 28. 3. 2026). AGENTS: Verjährungsfristen nicht still unverschoben, sondern `offen` mit beiden Enden.
- `UrlG/Antritt2.lean:192-202` (§ 4 Abs 4, „mindestens drei Monate vorher“): `bekannt.plusMonate 3` klemmt am Monatsende. Antritt 28. 2. 2027, bekanntgegeben 30. 11. 2026, gilt als rechtzeitig. Rückwärts gerechnet wäre der 28. 11. der letzte Tag. Eine Annahme dazu steht nicht im Kopf. Auch die Klagefrist (6 und 8 Wochen) sagt nichts zum Wochenende.

### K2-5 § 6 EFZG: Betriebsvereinbarung „nie“, obwohl § 2 Abs 8 sie erlaubt
`EFZG/GeltungWiederholung1.lean:270-273`, `:358-363`

§ 2 Abs 8 erlaubt durch „Betriebsvereinbarung im Sinne des § 97 Abs. 1 Z. 21“ die Umstellung samt halber Dauer (lit a). `beschraenkungWirksam .betriebsvereinbarung true = false` widerspricht `kalenderjahrWirksam`. Vorschlag: die Ausnahme des § 2 Abs 8 nennen oder `offen`.

### K2-6 Fehlende Voraussetzungen: `ja` aus notwendigen Bedingungen
- `EFZG/GeltungWiederholung1.lean:169-175` (§ 2 Abs 2): Es fehlt „aus Gründen der Erhaltung, Besserung oder Wiederherstellung der Arbeitsfähigkeit“. Auch der Zuschussweg (Abs 7, „hiezu“) braucht eine Bewilligung einer genannten Stelle.
- `:181-186` (§ 2 Abs 5 Satz 4): Es fehlt „gleichzeitig bei mehreren Arbeitgebern beschäftigt“. Mit nur einem Arbeitgeber und einer Berufskrankheit aus früherer Zeit ergibt `ursacheGegenueber true false = .krankheit`.
- `UrlG/Pflegeurlaub16.lean:109-121` (§ 16 Abs 2): Es fehlt die Eingabe „erkrankt“. Das Höchstausmaß der zweiten Woche (Verbrauch) wird nicht gerechnet, obwohl `p16/abs2` abgedeckt ist.

### K2-7 § 4 Abs 4 EFZG: doppelte Tage
`EFZG/GeltungWiederholung1.lean:255-259`. „so verliert er für die Dauer der Säumnis den Anspruch auf Entgelt“; „Das gleiche gilt“ für die versäumte Untersuchung. `verloreneTage` addiert beide. Überschneiden sich die Zeiträume, ist der Verlust zu hoch (auch mehr Tage als der Krankenstand). Vorschlag: Vereinigung der Tage oder Überschneidung als Eingabe.

### K2-8 § 4 Abs 3 EFZG: Vorlage am Antrittstag
`:251-253`. „vor dessen Antritt vorzulegen“. `Datum.lt` verneint die Vorlage am selben Tag, auch wenn sie vor der Abreise erfolgt. Vorschlag: am selben Tag `offen`.

### K2-9 Art. II Abs 2 (BGBl. Nr. 300/1990): 1. Juni 1990
`:188-194`, `:321-326`. „wenn der Übergang … nach dem Inkrafttreten dieses Bundesgesetzes erfolgt“; in Kraft „mit 1. Juni 1990“. Ein Übergang am 1. 6. liegt nach dem Inkrafttreten. `Datum.lt ⟨1990,6,1⟩` und der Satz schließen ihn aus.

### K2-10 Krank im Ausland mit Bestätigung der Krankenkasse
`UrlG/Antritt2.lean:223-229`, Diagramm (`fragAusland`). § 5 Abs 3 Satz 3 lässt „ein ärztliches Zeugnis oder eine Bestätigung des zuständigen Krankenversicherungsträgers“ genügen. Satz 4 verlangt die behördliche Bestätigung nur „dem ärztlichen Zeugnis“. Modell und Baum verlangen sie auch dann, wenn die Kassenbestätigung vorgelegt wurde („Nein“). Vorschlag: getrennte Eingaben, sonst `offen`.

### K2-11 `@key` § 4 Abs 2 auf einer bloßen Verneinung
`UrlG/Anspruch.lean:212-216` (im Diff neu markiert). `zaehltAlsUrlaub = !bekannt`. Für `false` folgt „zählt als Urlaub“, obwohl Abs 2 dazu nichts sagt und §§ 5 und 16 (RS0116927) den Urlaub unterbrechen können. Die Voraussetzungen (Gründe des § 2 EFZG, Pflegefreistellung, sonstige Entgeltfortzahlung) werden nicht geprüft. Vorschlag: `Wertung`, ohne Kenntnis `offen`, die Gründe als Eingabe.

## K3: fehlende Prüfung

- **K3-1 `@key` ohne oder mit halber Rechnung (neu eingetragen).** `Anspruch.lean:198`: `anspruchErstesJahr` rechnet `p2/abs2/satz2` (ab dem zweiten Jahr) nicht. `:166`: `einsFuenfSechs` trägt `p3/abs3/satz1`, ist laut Docstring aber die Summe *vor* der Höchstgrenze. `Antritt2.lean:100-108`: `p2/abs4/satz2` wird nicht gerechnet. `Ersatzleistung.lean:200`: `p10/abs3` steht an der Fassung ohne Hinweispflicht (RS0134421, C-120/21) statt an `vorjahreWerktageUnion`; der Docstring von `vorjahreWerktage` sagt dazu nichts.
- **K3-2 Zeitliche Geltung.** `EFZG/Krankenstand.lean:279-288` (jetzt `p5/t1/satz2`): einvernehmliche Lösung ergibt ohne Datum „bleibt bestehen“, auch vor dem 1. 7. 2018; `einvernehmlicheAufloesungErfasst` ist nicht angeschlossen. Ebenso gibt `volleWochenKrankheit` (`p2/abs1`) für frühere Arbeitsjahre die neue Staffel; `neueDauerGilt` ist nicht angeschlossen.
- **K3-3 § 105 Abs 5 ArbVG** (`Pflegeurlaub16.lean` Kopf, `:127-133`): „Die Anfechtungsklage ist abzuweisen, wenn bei Abwägung aller Umstände eine höhere Wahrscheinlichkeit dafür spricht, dass ein anderes vom Arbeitgeber glaubhaft gemachtes Motiv für die Kündigung ausschlaggebend war.“ Eine Regel mit Folge für Einzelne, mit Eingaben modellierbar. `anfechtbarWegenPflege` gibt nur die Eingabe zurück. Die Gründe zu § 16 Abs 5 Satz 6 und § 4 Abs 1 Satz 2 UrlG tragen dagegen.
- **K3-4 Unmögliche Eingaben werden entschieden.** `antrittOhneEinigung` mit ungültigem Datum; `begruendungVerlangtRechtzeitig` mit Verlangen vor dem Zugang (rechtzeitig); `giltFuerZusatzurlaub 99 1 = true` (auch sonst `true` für alles, wozu Abs 2 schweigt); `anspruchUmstellung` mit mehr als 366 Tagen.

## K4: Text

- **K4-1** `Antritt2.lean:52`: Der EuGH berichtet die OGH-Rechtsprechung in C-437/17 in **Rn. 13 und 21**, nicht in Rn. 16. Sie betrifft nur § 3 Abs 2 **Z 1** (andere Arbeitgeber), nicht Z 6 (Selbständigkeit). Der Tenor ist richtig wiedergegeben (die Begrenzung auf fünf Jahre war zulässig).
- **K4-2** Diagramm und Seite: Der Unfall fehlt (§ 5 Abs 1: „Erkrankt (verunglückt)“); wer sich den Fuß bricht, fühlt sich nicht gemeint.
- **K4-3** `site/krank-im-urlaub-diagramm.md:17`: „Unterbrechung wie bei Krankheit“ klingt nach der Drei-Tage-Schwelle. In 9 ObA 90/02d ließ der OGH **ausdrücklich offen**, ob eine länger als drei Kalendertage dauernde Verhinderung nötig ist (im Fall waren es acht Tage). Das sagen.
- **K4-4** `site/befunde.md:96`: Es fehlen „wenn die Vereinbarung das so regelt“ und vor allem: Der schon verbrauchte Urlaub aus dem Arbeitsjahr wird angerechnet (Z 3 Satz 4). „Rund 45 Werktage“ kann sonst als neuer Rest gelesen werden.
- **K4-5** Doppelte Satznamen in neuen Dateien: `angehoerige`, `gruende_beispiele`, `hemmung_grenztage` (Pflegeurlaub16), `entschaedigung_beispiele`, `stufen` (Nachtschwerarbeit10a), `muendlich_nie` (Antritt2), `kontrolle_beispiele`, `uebergang_beispiele` (GeltungWiederholung1), `verlaengerung_beispiele` (Geltung1). Außerdem verspricht der Parametername `vomArbeitnehmerBeendet` (§ 2 Abs 3a Z 4) zu viel: Ein berechtigter Austritt schadet nicht.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `erholungsurlaubGilt`, `pflegeGilt` | §§ 1, 15 | stimmt (jede Ziffer; Bund nur bei zwingender Regelung) |
| `aufzeichnungenVollstaendig` | § 8 | stimmt |
| `strafeNachUrlGCent`, `strafFassungGilt` | § 13, § 19 Abs 8 | stimmt (218 Euro, strengere Strafe, ab 2002) |
| `urlaubMitAltregel`, `giltAlsAbweichendeRegelung`, `pflegeTage` | §§ 14, 17, 18 | stimmt (`max` als Lesart) |
| `verlaengerungHalbeTage` | Art. 9 | stimmt (Hälfte und höchstens sieben Werktage) |
| `durchZeitOhneEntgeltGekuerzt`, `dienstzeitBeimArbeitgeber`, `umstellungWirksam` | § 2 Abs 2 bis 4 Satz 1 | stimmt (Satz 2 siehe K3-1) |
| `neueintrittZwoelftel`, `jahrDesHoeherenAusmasses` | § 2 Abs 4 Z 1, 2 | Abweichung K2-2 |
| `anspruchUmstellung`, `umstellungsEnde`, `restImUmstellungszeitraum` | Z 3 | stimmt; Beispiel nachgerechnet (30 × 549/365 = 45,1) |
| `moeglicherAbschluss`, `auslandsschuleZaehlt`, `haftMonateAnrechenbar`, `monateOhneDoppelzaehlung` | § 3 | stimmt |
| `zeitpunktBindet` | § 4 Abs 1 | stimmt |
| `antrittOhneEinigung` | § 4 Abs 4 | Voraussetzungen stimmen; Fristen K2-4 |
| `pflichtenErfuellt` | § 5 Abs 3 | Abweichung K2-10 |
| `imVorausGezahlt` | § 6 Abs 6 | stimmt |
| `abweichendeBerechnungWirksam` (beide) | § 6 Abs 5, § 3 Abs 5 | Abweichung K1-1 |
| `arbeitszeitFuerErsatz` | § 10 Abs 4 | stimmt mit dem Wortlaut; K2-1 |
| `stufe`, `anspruchEntsteht`, `zusatzurlaubWerktage` | § 10a Abs 1, 1a | stimmt |
| `jahreMitNachtschwerarbeit` | Abs 3, 5, 6 | Abweichung K1-2 |
| `weitererTag` | Abs 1b, 1c | K2-3 |
| `giltFuerZusatzurlaub` | Abs 2 | Ausschlüsse stimmen; K3-4 |
| `angerechneteNaechte`, `entschaedigungCent`, `abfindung`, `weiterbehalten` | Abs 4, 7 bis 9 | stimmt (25 Mal, drei Beendigungsarten) |
| `nahAngehoerig`, `grundPflege`, `grundBetreuung`, `restErsteWocheStunden` | § 16 Abs 1 | stimmt für die geltende Fassung (K1-5) |
| `zweiteWoche`, `urlaubOhneVereinbarung` | Abs 2 bis 4 | K2-6 |
| `begruendung…` | Abs 5 | stimmt (Zeit: K1-5) |
| `fristEnde` | § 18a | Fristtag K2-4 |
| `eigenesGesetz`, `gilt` | § 1 Abs 2, 4 | Abs 2 stimmt, Abs 4 K1-3 |
| `oeffentlichAusgenommen` | § 1 Abs 3 | stimmt |
| `aufenthalt…`, `ursache…` | § 2 Abs 2, 5 bis 7 | K2-6 |
| `dienstzeitNachUebergang` | § 2 Abs 3a | stimmt bis auf K2-9 |
| `kalenderjahrWirksam`, `anspruchUmstellung` | Abs 8 Satz 1, lit c | stimmt |
| `halbeWochenEinheiten`, `jahrDesHoeherenAnspruchs` | lit a, b | K2-2 |
| `fortzuzahlendesEntgeltCent` | § 3 Abs 1 bis 3 | reicht an das Urlaubsentgelt weiter; nicht vertieft |
| `bestaetigungVollstaendig`, `verstaendigungDurchTraeger` | § 4 Abs 1, 2 | stimmt |
| `bescheinigungRechtzeitig`, `verloreneTage` | § 4 Abs 3, 4 | K2-7, K2-8 |
| `einvernehmlicheAufloesungErfasst`, `neueDauerGilt`, `gesamtDauerNach2000`, `anspruchsDauerWochen` | §§ 7, 20 | stimmt |
| `beschraenkungWirksam` | § 6 | K2-5 |

## Bestätigt

- RIS-Abweichung: BGBl. Nr. 390/1976, S. 1405, § 15 Abs 2 Z 1 druckt „Land-arbeitsgesetz 1948“ (am Zeilenende getrennt); das RIS (`NOR12097985`) sagt „Landesarbeitsgesetz“. Die neue Seite trägt.
- `stand/`: keine Norm und keine Dateizuordnung verloren, jede im Kopf genannte Dokumentnummer ist vorhanden.
- Diagramm: Reihenfolge und Wege passen zu § 5 (bis auf K2-10, K4-2); „länger als drei Kalendertage“, Werktage, Meldung und Zeugnis stimmen.
- „Nichts gefunden“ nachgesucht: §§ 13 und 18 UrlG ohne Rechtssatz, zur Umstellung (§ 2) 0 Treffer. Trefferzahlen zu §§ 10a (2) und 16 (7) stimmen. In den Modulen fehlen RS0077541 (§ 6 Abs 5), RS0077523 (§ 5 analog) und RS0077535 („Ursache“ ist nur Krankheit oder Unfall).
- Werkzeuge: `zitate.py` (mit RIS) für die sechs neuen Module OK; `stellen.py --streng` 0 Fehler; `--bericht` UrlG: alle Stellen genannt; `hinweise.py --nur-fehler` 0; `check_sources.sh --ohne-tests` OK; `zitate_gate.py` meldet einen senkbaren Bestand; `kernlogik.py` 0 harte Verstöße.

## Nicht geprüft

- Kein Build, keine Mutation, kein Gate (Auftrag). Die Gegenbeispiele sind von Hand gerechnet, nicht ausgeführt. Die Mutationszahlen des Autors sind ungeprüft.
- Das Bild in `site/dot` nur über die `.dot`-Quelle, nicht gerendert; `site/build.py` nicht ausgeführt (nur die Zeilen im Diff gelesen).
- Zweite Modelle (AngG, MSchG, VKG, GRC, Landesrecht) nur stichprobenweise per Textsuche.
- Rechtsprechung: rund ein Dutzend Suchen (Rechtssätze) und ein Volltext (9 ObA 90/02d); OLG, VfGH und VwGH nicht durchsucht. Die Zitate »…« der Module nur über `hinweise.py`, nicht jeder Rechtssatz von Hand ganz gelesen.
- Materialien und Richtlinien zu § 18a und § 16 neu; Rundung bei halben Werktagen.

## Erledigung

Alle 25 Befunde am Normtext geprüft; alle tragen und sind umgesetzt.

* **K1-1** `abweichendeRegelungWirksam` trennt Entgeltbegriff (nur Kollektivvertrag nach § 18 Abs 4 ArbVG) und Berechnungsart
  (jeder Kollektivvertrag), in UrlG und EFZG; RS0077541 aufgenommen (`abweichung_nach_gegenstand`).
* **K1-2** `jahreMitNachtschwerarbeit` nimmt je fremder Zeit die Monate und ob das nicht volle Jahr die Voraussetzungen erfüllt;
  hängt die Zahl an einer offenen Voraussetzung, `none`. Beispiel: vier eigene Jahre und elf fremde Monate ergeben Stufe 4 statt 2
  (`nichtvolle_jahre_zaehlen`).
* **K1-3** `gilt` antwortet mit ganz, nicht oder nur einzelnen Bestimmungen; die Liste je Gesetz (§ 11a HGHAG, § 14a HbG, § 17a
  Abs 7 BAG, geltende Fassungen gelesen) liefert `verwiesen` (`verweise_je_gesetz`).
* **K1-4** Antwort und Beispiel berichtigt: Schule und früherer Job ergeben 36 Werktage.
* **K1-5** § 16 Abs 1 Z 1, Abs 5 und § 18a rechnen mit dem Tag; vor dem 1. November 2023 offen oder `none` (§ 19 Abs 14). Abs 2
  bis 4 sagten davor dasselbe.
* **K2-1** Frage nennt Elternteilzeit und das laufende Urlaubsjahr; neue Spannung zum Unionsrecht (EuGH C-486/08, OGH
  9 ObA 20/14b) in `Antritt2`.
* **K2-2** Eingabe `vereinbarungSiehtVor` (bei `neueintrittZwoelftel` auch die Begründung im laufenden Urlaubsjahr), sonst `none`.
* **K2-3** `weitererTag`: Grundanspruch nur in einem früheren Jahr ergibt `none`; Nächte aus künftigen Jahren zählen nicht.
* **K2-4** § 18a und § 9a AngG rechnen mit einem Kern, `Grundlagen.Ablaufhemmung.ende` (freier Tag: beide Enden); die
  Dreimonatsfrist und die Klagefristen des § 4 Abs 4 rechnen rückwärts mit dem Kalender (`klagefrist_sechs_bis_acht_wochen`).
  Geändertes Ergebnis bei § 9a in `CORRECTIONS.md`.
* **K2-5** `beschraenkungWirksam` erlaubt auch die Betriebsvereinbarung, wo das Gesetz die Beschränkung zulässt.
* **K2-6** Zweck und Bewilligung des Aufenthalts, mehrere Arbeitgeber und die Erkrankung des Kindes sind Eingaben; der Rest der
  zweiten Woche wird gerechnet (`restZweiteWocheStunden`).
* **K2-7** `verloreneTage` zieht die Überschneidung ab.
* **K2-8** Vorlage am Antrittstag: offen.
* **K2-9** Der Übergang am 1. Juni 1990 ist erfasst.
* **K2-10** Ärztliches Zeugnis und Kassenbestätigung sind getrennte Eingaben; der Baum fragt getrennt
  (`kassenbestaetigung_genuegt_im_ausland`, `krank_kasse_genuegt`); Bild neu erzeugt.
* **K2-11** `zaehltAlsUrlaub` nimmt den Verhinderungsgrund und antwortet mit `Wertung`; ohne bekannte Verhinderung offen.
  Zeile in `CORRECTIONS.md`.
* **K3-1** `anspruchAbZweitemJahr` neu; `@key` von der Summe vor der Höchstgrenze und von der Fassung ohne Hinweispflicht an die
  rechnenden Funktionen verschoben.
* **K3-2** Neue datierte Funktionen `fortzahlungAm` und `volleWochenKrankheitIm`. Die veröffentlichten Funktionen in
  `EFZG.Krankenstand` bleiben unverändert (undatiert, geltendes Recht), daher dafür keine Korrekturzeile.
* **K3-3** `anfechtungErfolg` rechnet § 105 Abs 5 ArbVG über `ArbVG.Kuendigungsanfechtung.motivErfolgreich`.
* **K3-4** Ungültiges Datum, unmögliche Reihenfolge und mehr als 366 Tage ergeben `none`; `giltFuerZusatzurlaub` sagt nur noch
  bei den Ausschlüssen etwas.
* **K4-1** Randnummern 13 und 21, nur Z 1.
* **K4-2** Unfall in Diagramm und Seite genannt.
* **K4-3** Seite sagt, dass der OGH die Dauer offenließ.
* **K4-4** Befund ergänzt (Vereinbarung, Anrechnung des Verbrauchten).
* **K4-5** Satznamen eindeutig; Parameter heißt `schaedlichBeendet`.

Dazu RS0077523 und RS0077535 aufgenommen.

Offen:

* Ob das Unionsrecht bei Eigenkündigung nach Teilzeit mehr verlangt (Spannung in `Antritt2`).
* Ob ein nur früher erworbener Zusatzurlaub für den weiteren Tag genügt, und wie angefangene Jahre aus mehreren
  Arbeitsverhältnissen ohne erfüllte Voraussetzungen zusammenzurechnen sind (§ 10a).
* Die offenen Punkte des Paketberichts, soweit oben nicht erledigt.
* Die Rückwärtsfristen (`Fristfunktion.rueckwaerts`) behandeln den Karfreitag nicht als freien Tag, anders als die
  Vorwärtsregel, die dort offen lässt. Nicht geändert (gemeinsame Grundlage).

### Mutation

`tools/mutiere.py`, `-j 1`, nur neue und geänderte Funktionen, gültige Mutanten nach den ergänzten Sätzen:

| Modul | gültig | überlebt |
|---|---|---|
| `Grundlagen.Ablaufhemmung` | 12 | 3 |
| `AngG.Pflichten6` | 10 | 0 |
| `UrlG.Anspruch` | 12 | 0 |
| `UrlG.Antritt2` | 115 | 4 |
| `UrlG.Nachtschwerarbeit10a` | 85 | 0 |
| `UrlG.Pflegeurlaub16` | 81 | 1 |
| `UrlG.DiagrammKrankImUrlaub` | 10 | 0 |
| `EFZG.GeltungWiederholung1` | 168 | 0 |

Die Überlebenden: In `Ablaufhemmung` 15 statt 14 Tage in der Bedingung und `≤` statt `<` (am Grenztag derselbe Tag) sowie die
Karfreitags-Wertung (das Ergebnis nimmt ohnehin das späte Ende). In `Antritt2` Monat 0 statt 1 bei der Tageszählung, die
Karfreitags-Wertung der zwei Rückwärtsfristen und 4 statt 3 Monate als Eingabe in `selbstantrittMoeglich` (beides erfüllt die
Schwelle). In `Pflegeurlaub16` die Beschäftigungsmonate, die `motivErfolgreich` nicht liest.

## Gate

Volles Gate am 27. Dezember 2026 auf `95ccd50ef`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
