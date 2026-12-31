# Review ASVG Paket 26 und 27 (Anlagen 13, 14; Übergangsartikel Art. 2 bis 79)

Branch `asvg-26`, Stand 30. Dezember 2026. Nur gelesen, nichts gebaut oder geändert. Inoffiziell, keine Rechtsauskunft.

| Klasse | Zahl |
| --- | --- |
| K1 falsches Rechtsergebnis | 0 |
| K2 unehrlicher Typ, Umkehrschluss, Widerspruch | 1 |
| K3 fehlende Prüfung oder Grund nicht tragfähig | 5 |
| K4 Text | 3 |

Die gerechneten Stichtage, Antragsfristen, Verspätungsfolgen, Personenkreise und § 502-Regeln stimmen mit dem Wortlaut überein.
Die Lücken liegen in den nicht modellierten Absätzen und in der Schlussbilanz.

## K2

### K2-1 `zurueckerworben` sagt `nein`, wo das Modul selbst „ungeregelt“ sagt
`AustrianLawLean/ASVG/RueckerwerbErstattung17.lean:153` (Annahme 1, Zeile 70).
Norm (Art. II Abs 15 BGBl. Nr. 17/1969): „durch Rückzahlung des aufgewerteten Ausstattungsbeitrages (Erstattungsbetrages) die seinerzeit erworbenen Versicherungszeiten zurückerwerben“; „hat der Versicherungsträger Teilzahlungen … zu bewilligen“.
`zurueckgezahlt := false` deckt auch den Fall laufender, bewilligter Raten und ergibt `nein`. Annahme (1) sagt: „was bei nur teilweiser Ratenzahlung geschieht, sagt der Absatz nicht“.
Vorschlag: Eingabe dreiwertig (nichts gezahlt, teilweise, vollständig); teilweise ergibt `offen`.

## K3

### K3-1 40. Novelle: zwei unbefristete Antragsrechte mit unpassendem Grund verworfen
`RueckerwerbErstattung17.lean:111` (`art4@NOR12161083`, BGBl. Nr. 484/1984).
Abs 5: „Personen, die erst aufgrund der Bestimmungen der §§ 235 und 236 … Anspruch auf eine Leistung aus der Pensionsversicherung … erhalten, gebührt diese Leistung ab 1. Jänner 1985, wenn der Versicherungsfall und die besonderen Anspruchsvoraussetzungen vor dem 1. Jänner 1985 eingetreten sind und der Antrag bis 31. Dezember 1985 gestellt wird, sonst ab dem auf die Antragstellung folgenden Monatsersten.“
Abs 14: § 181 Abs 2 auf Antrag auch auf am 1. Jänner 1985 bestehende Ansprüche, „sonst ab dem der Antragstellung folgenden Monatsersten“.
Der Grund nennt Einbehalt, Stichtagsregeln, Ruhen, Staffeln und „die Bemessung ist abgeschlossen“. Abs 5 betrifft Personen, denen gerade noch nichts bemessen wurde, etwa Hinterbliebene nach einem Tod vor 1985 (wer 1984 mit 30 verwitwet ist, ist heute 72). Abs 5 kommt weder im Grund noch in der Tabelle „Heute noch wirksam“ vor.
Vorschlag: Abs 5 wie `beginn502` rechnen und in die Tabelle aufnehmen; Abs 14 eigens begründen oder rechnen.

### K3-2 BGBl. Nr. 294/1990 Art. VI Abs 9 und 10: offene Antragsmöglichkeit nicht gerechnet
`NachtraegeNovellen.lean:139`.
Abs 9: „… ist auf Antrag des Versicherten jene Beitragsgrundlage heranzuziehen, die sich aus der Anwendung des § 25a Abs. 3 und 4 … ergeben hätte.“ Abs 10: auch auf am 30. Juni 1990 bestehende Ansprüche; „Eine sich daraus ergebende Erhöhung des Leistungsanspruches gebührt ab 1. Juli 1990.“
Keine Frist und keine Regel für späte Anträge. Der Grund räumt die Möglichkeit selbst ein („eine heute noch denkbare Antragsmöglichkeit“); dass das Dokument die Höhe nicht rechnet, trägt nicht: Antragsrecht und Zeitpunkt lassen sich rechnen, die Höhe kann Eingabe sein.

### K3-3 Weitere Gründe, die Alter oder „abgewickelt“ statt der Folge nennen
Alle ohne Endfrist („sonst ab …“ bzw. „in allen anderen Fällen“):

| Stelle | Inhalt | Genannter Grund | Einwand |
| --- | --- | --- | --- |
| 684/1978 Art. VI Abs 7 (`:96`) | § 252 Abs 1 (Kindeseigenschaft) auf Antrag auf ältere Fälle | „die Kinder von damals sind über 45“ | Die Kindeseigenschaft kann bei Erwerbsunfähigkeit ohne Altersgrenze fortbestehen (§ 252 Abs 2 heute); das Alter erledigt die Folge nicht. Welche Kinder die damalige Änderung erfasst, ist zu prüfen. |
| 684/1978 Art. VI Abs 9 (`:98`) | § 264 Abs 1 lit a auf zuerkannte Hinterbliebenenpensionen mit Stichtag 1978 | „die damaligen Fälle sind abgewickelt“ | Nachträglicher Antrag bleibt möglich; laufende Witwen- und Witwerpensionen aus 1978 sind denkbar. |
| 609/1987 Art. VI Abs 10 (`:124`) | § 229 Abs 1 Z 2 lit b auf bestehende Ansprüche | „Jahrgänge längst in Pension“ (Sammelgrund abs7-13) | Abs 10 richtet sich gerade an Pensionsbezieher. |
| 642/1989 Art. VI Abs 7 und 11 (`:131`, `:133`) | § 294 Abs 3 Satz 2 und § 251 Abs 4 auf bestehende Ansprüche | Ausgleichszulage „heute gilt § 292“ bzw. „abgewickelt“ | Abs 7 betrifft § 294, nicht § 292; unbefristet. |
| 184/1963 Art. II Abs 2 bis 4 (`:56`) | frühere Versicherungsfälle | „über 80 oder längst anders versorgt“ | Alter allein ist kein „ohne Folge“; tragfähig ist nur der zweite Teil (Ziffern im Dokument nicht bestimmt). |

Gleich gelagert, aber nur alte Jahrgänge: 320/1963 Art. III Abs 3, 67/1967 Art. II Abs 3 bis 5, 17/1969 Art. II Abs 9, 684/1978 Art. XXI Abs 8.
Vorschlag: je Grund sagen, was inhaltlich heute gilt, oder ein gemeinsamer Beginn-Baustein („ab Inkrafttreten bei Antrag bis X, sonst ab Folgemonat“). Zusammen mit K3-1 sollte der Modulkopf „Anträge ohne Endfrist …“ nicht als vollständig erscheinen.

### K3-4 Schlussbilanz falsch: „Ohne jedes Modul (151 Paragrafen)“
`reviews/2026-12-30-asvg-paket-26.md:80`.
149 der 151 Paragrafen tragen in Modulen `@key` oder `@nicht-modelliert` (ohne Schlüssel nur § 9 und § 63). Stichprobe von zehn: §§ 512a, 522f, 529, 531, 538a, 609, 616, 634, 786, 816 stehen alle in Modulen, z. B. `10008147/p616` und `p618` in `ASVG/Fortwirkend617.lean`, `p512a`, `p529`, `p538a` in `ASVG/Uebergang507.lean`.
Ursache: `stellen.py --bericht` sucht die Dateien über `stand/`; Paragrafen ohne Eintrag dort gelten als „kein Modul“. `--bericht --paragraphen ASVG 616-618` meldet „§ 616 (kein Modul): 19 Stellen, 0 genannt“ trotz vorhandenem Tag. Damit sind auch „8799 Stellen, 7650 genannt, 1149 ohne Nennung“ unbrauchbar.
Vorschlag: Bilanz über die Tags aller Module neu zählen (oder `bericht` ergänzen); sonst würde ein Restpaket Erledigtes wiederholen.

Kandidaten für ein Restpaket mit Bedeutung für heutige Versicherte (nach Inhalt ausgewählt; viele sind derzeit nur begründet nicht modelliert, die „teilweise“-Zeilen aus dem Bericht sind nicht einzeln geprüft): § 9 (Einbeziehung in die Krankenversicherung durch Verordnung), § 175, § 176 (Arbeitsunfall), § 181, § 181b (Bemessungsgrundlage Unfallversicherung), § 182, § 205a, § 259, § 333 (Haftung des Dienstgebers), § 607 (Pensionsübergangsrecht), § 653 Abs 3 (Bemessung für vor 1955 Geborene bei erstmaligem Antrag), § 644 Abs 4 (Nachentrichtung für NS-Verfolgte, mit § 502 Abs 4).

### K3-5 Die 10 überlebenden Mutanten sind nicht genannt
`reviews/2026-12-30-asvg-paket-26.md:62`: nur zwei Sammelgründe, keine Liste. Gleichwertigkeit ist damit nicht nachprüfbar; „Kalendertage, die kein Antrag erreicht“ kann gleichwertig sein (31. → 32. Dezember), aber nicht jeder Datumsmutant ist es. Vorschlag: die zehn mit Datei:Zeile und Grund aufzählen.

## K4

### K4-1 Rückkauf: Vorbehalt „laufende Pension“ fehlt in Frage und Befund
`site/beitraege/befunde/ASVG-26.md:3`, `Fragen/AsvgNachtraege.lean:24`. Annahme (3): „Ob und ab wann sich der Rückkauf auf eine schon laufende Pension auswirkt, ist offen.“ Wer bei der Heirat abgefertigt wurde, ist heute fast immer schon in Pension (vgl. auch § 230 Abs 1 ASVG zu Beiträgen nach dem Stichtag; ob er auf die Rückzahlung passt, ist nicht geklärt). Ohne den Satz weckt „können zurückkaufen“ eine nicht gedeckte Hoffnung.
Vorschlag: „Ob das eine schon laufende Pension erhöht, ist offen; fragen Sie vor der Zahlung beim Versicherungsträger, der erstattet hat.“ (Nennt zugleich den nächsten Schritt.)

### K4-2 Frage Integritätsabgeltung: tragende Voraussetzungen fehlen
`Fragen/AsvgNachtraege.lean:31`. „alle Voraussetzungen des § 213a“ sagt Laien nichts. Zu ergänzen: erhebliche und dauernde Beeinträchtigung und Anspruch auf Versehrtenrente; Antrag beim Unfallversicherungsträger. Die Lesart zur Besserung ist am Wortlaut und an beiden OGH-Entscheidungen bestätigt (nur beiläufig ausgesprochen, beide Klagen scheiterten aus anderen Gründen, wie im Modul ausgewiesen).

### K4-3 Befund Berufskrankheit
`site/beitraege/befunde/ASVG-26.md:2`. „Eine lange bekannte Berufskrankheit kann … gemeldet werden“: gemeint ist eine vor Jahrzehnten anerkannte, und es geht um einen Antrag. Es fehlen „nach 1955 aufgetreten“ (steht in der Frage) und die Hinterbliebenen; auch ein nächster Schritt fehlt.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `beginn`, `regelt` | 13/1962 Abs 27; 17/1969 Abs 16; 31/1973 Abs 43, 44; 704/1976 Abs 11, 12, 25 bis 27; 684/1978 Abs 4, 5, 10, 11; 530/1979 Abs 4, 5; 585/1980 Abs 12, 13; 588/1981 Abs 10, 11; 111/1986 Abs 8, 9; 609/1987 Abs 4, 5, 17, 18; 642/1989 Abs 3; 294/1990 Abs 7, 8 | stimmt (Versicherte/Hinterbliebene, 1955 bzw. 1976) |
| `inkraft`, `fristEnde`, `fristOffenBis` | dieselben | stimmt; 1977, 1988, 1991 Wochenende offen |
| `abAntragstag` | 588/1981, 111/1986, 609/1987, 294/1990: „ab dem Tag der Antragstellung“; Arbeitsunfälle und ältere: Folgemonat | stimmt |
| `beginn502`, `offenBis502` | 13/1962 Abs 25; 67/1967 Abs 10, 11; 704/1976 Abs 23, 24; 111/1986 Abs 14, 15; 609/1987 Abs 15, 16; 642/1989 Abs 12, 13 | stimmt (neu: folgender Tag, 1990 Monatserster; Erhöhung: Monatserster) |
| `pruefzeitpunktAlt` | jeweils Satz 2 | stimmt |
| `integritaetAltfall` | 642/1989 Abs 10; 10ObS97/92, 10ObS2343/96y | stimmt |
| `rueckerwerbMoeglich` | 17/1969 Abs 15 Satz 1 | stimmt; keine Frist im Absatz, „Ausstattungsbeitrag“ in keinem anderen zwischengespeicherten Dokument |
| `zurueckerworben` | Satz 1 | siehe K2-1 |
| `rueckzahlung`, `zahlung` | Sätze 3 bis 5 | stimmt |
| `fortbestand` | 704/1976 Abs 3 Satz 1, Abs 4 | stimmt; Verdrängung im Modul sichtbar offen |
| `ausscheiden` | Abs 3 Satz 2, Abs 4 | stimmt (30. Juni, Folgemonat) |

Zu den Schwerpunkten ohne Befund:
- Ein Ausschluss bei früher abgelehntem oder anerkanntem Fall steht in den gelesenen Übergangsabsätzen der Anerkennungsregeln nicht. „Heute noch beantragbar“ ist vom Wortlaut getragen; § 86 Abs 4 ASVG verschiebt nur den Beginn und steht hinter der besonderen Regel.
- Art. VI Abs 4 (704/1976): weder Frage noch Befund, also keine Zusage. Eine aufhebende Bestimmung wurde im Zwischenspeicher nicht gefunden (keine vollständige Suche).
- `stand/`: 116 neue Einträge, keiner entfernt oder geändert; Artikelnummern passen zu den Dokumenten, jede Datei nennt ihre Dokumentnummer. Der zweite § 828 fehlt wie im Bericht genannt.
- `stellen.py --streng`: 809/809 Absätze, 1434/1434 Sätze, 0 Fehler; `hinweise.py` 0; `zitate.py --offline` OK (2 Dokumente ohne Text im Zwischenspeicher); `kernlogik` 0 harte Verstöße.

## Nicht geprüft
- Bau, Mutation, Gate; Anlagen 13 und 14 am Text.
- VwGH/BVwG zu Art. VI Abs 4; Rechtsprechung zu den Anerkennungsregeln und zu § 502.
- Verhältnis des Rückkaufs zu § 100 Abs 2, § 101 und § 308.
- Ein Teil der Dokumente aus 1956 bis 1974 und der reinen Finanzartikel nur nach dem Grundtext, nicht am Normtext.
