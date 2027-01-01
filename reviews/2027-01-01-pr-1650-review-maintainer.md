# Review PR 1650 (Stand: 1. Jänner 2027)

Nur gelesen, nichts gebaut, kein Gate. Inoffiziell, keine Rechtsauskunft.

**Funde:** K1: 1 · K2: 4 · K3: 3 · K4: 5
**Vor dem Merge beheben:** 1 (K1), dazu empfohlen 2, 6 und 7.

## K1: falsches Rechtsergebnis

### 1. NÖ Gemeinde-Bezügegesetz: Verjährung fehlt
`AustrianLawLean/Fragen/NOeGBezG.lean:28` (Pension) und `:50-58` (Abfindung); Module `NOeGBezG/Pension`, `Option`, `Amtsbezug`.

§ 16 Abs 1: „Auf die Bezüge im Sinne des § 2 Abs. 1 finden, soweit nicht anderes bestimmt ist, die §§ 36 und 87 GBDO, LGBl. 2400, und die §§ 10 und 11 GBGO, LGBl. 2440, sinngemäß Anwendung.“
§ 11 Abs 1 NÖ Gemeindebeamtengehaltsordnung 1976: „Der Anspruch auf Leistungen verjährt, wenn er nicht innerhalb von drei Jahren geltend gemacht wird, nachdem die anspruchsbegründende Leistung erbracht worden oder der anspruchsbegründete Aufwand entstanden ist.“

Die Abfindungsfrage betrifft ein Ausscheiden vor dem 1. Juli 1998 und fragt heute „Steht Ihnen eine Abfindung zu?“. Die Antwort nennt das Vierfache. Nach mehr als 28 Jahren ist das ohne Hinweis auf die Verjährung irreführend. Auch Pensionsrückstände älter als drei Jahre sind betroffen. § 16 Abs 1 steht nur ohne Grund unter „Nicht modelliert“.

Vorschlag: § 11 GBGO (samt Abs 4, Hemmung und Unterbrechung) modellieren oder wenigstens in beiden Antworten nennen. Die Abfindungsfrage besser streichen.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### 2. Burgenland: Drohnenklasse fehlt
`BgldWeinbauSchutzG/Weinbaukulturen.lean:118, 193, 209`. § 3 Abs 1 Z 1 erlaubt „Kleinflugzeugen und unbemannten Luftfahrzeugen der Klasse 1 gemäß § 24f Luftfahrtgesetz“. Die Klasse ist weder Eingabe noch genannt, `.luftfahrzeug` liefert also auch für jede andere Drohne `ja`.
Vorschlag: Eingabe „Kleinflugzeug oder unbemanntes Luftfahrzeug der Klasse 1“ ergänzen.

### 3. Hinterbliebenenpension: `ja` aus notwendigen Bedingungen
`NOeGBezG/Option.lean:246-252`. `hinterbliebeneNachTod` gibt `.ja` allein aus Daten, Stellung und Amtszeit. Ob jemand hinterbliebene Person ist (§ 14 mit den Verweisen auf die GBDO) und ob § 14 Abs 4 greift, wird nicht geprüft.
Vorschlag: Eingaben ergänzen oder `.offen` statt `.ja`, und die Antwort als „dem Grunde nach möglich“ fassen.

### 4. Stimmenthaltung Vorarlberg als Gesetzesinhalt behauptet
`site/beitraege/befunde/APneu.md:132`: „In Tirol zählt eine Stimmenthaltung als Nein, in Vorarlberg nicht“. § 10 Abs 7 VlbgKulturFG sagt nur „einfache Mehrheit der Stimmen“. Die Nichtzählung ist eine Lesart, die Geschäftsordnung kann Näheres regeln. Anders als in Tirol hat `VlbgKulturFG.beschluss` keine Eingabe für eine abweichende Geschäftsordnung.
Vorschlag: „in Vorarlberg sagt das Gesetz dazu nichts“.

### 5. Tirol, Dauer der Immunitätszusage: `ja` aus der Obergrenze
`Fragen/KulturFoerderung.lean:26-30`: „Ja, bis zum 29. Februar 2028 darf sie gelten.“ § 14b Abs 4 begrenzt auch auf die im Zusammenhang mit der Ausstellung erforderliche Zeit, längstens ein Jahr.
Vorschlag: „Höchstens bis …, und nur so lange, wie es für die Ausstellung erforderlich ist.“

## K3: fehlende Prüfung

### 6. 13 Module ohne jedes `@key` oder `@nicht-modelliert`
`NOeGBezG/{Amtsbezug,Option,Pension}`, `VlbgPV/Gemeinsam`, `VlbgLPVG/Wahl`, `VlbgGPVG/Wahl`, `GeoDIG/Gemeinsam`, `OoeGeoDIG/{Entgelt,Zugang}`, `TirGeoDIG/{Entgelt,Zugang}`, `VlbgGeoDIG/{Entgelt,Zugang}`.
`stellen.py --streng` meldet das nicht, weil die Fassungszeilen LNO, LVB usw. nennen und die Erkennung nur NOR-Nummern trifft. Die Abdeckung dieser Gesetze ist damit ungeprüft. Vorschlag: Tags nachtragen, die Werkzeuglücke gesondert beheben.

### 7. Vorarlberg, Wahlvorschlag: Frist fehlt
`Fragen/PersonalvertretungVorarlberg.lean:32-36`. § 28 Abs 1: der Wahlvorschlag ist „spätestens vier Wochen vor dem Wahltag“ schriftlich einzubringen, Abs 3 regelt die Behebung von Mängeln bis drei Wochen davor. Die Antwort nennt nur die Zahl der Unterschriften. Vorschlag: Frist und nächsten Schritt ergänzen, auch dass nur Wahlberechtigte des Wahlkörpers unterstützen.

### 8. Sätze ohne Tag
NÖ WeinbauG § 9 Abs 1 Satz 2 und 3, § 10 Abs 3 Satz 2 und 3 (dort geht es um die nötige Genehmigung); Sbg PSG-Überprüfung § 13 Abs 3 Satz 4.
Nebenbei: beim K-WG ist die Höchststrafe (§ 14, `KrntKWG2020/Weinbau.lean:162`) mit „Zahl, nicht gerechnet“ ausgenommen. Das ist ein schwacher Grund.

## K4: Text

9. `Fragen/NOeGBezG.lean:21`, Festsetzung: mischt die heutige Festsetzung durch den Gemeinderat mit den Altfällen und ist schwer verständlich. Streichen.
10. `Fragen/GeodatenLaender.lean:52`: „Wann diese Erlassung war, ist in diesem Modell nicht angegeben“ ist ein Satz über das Modell. Stattdessen die Frage mit den nötigen Angaben stellen.
11. `site/beitraege/fristen/SbgPSGPruefV.md:2`: „beruflich verwendet“ fehlt (Ausnahme für hand- und rückentragbare Geräte, § 3 Abs 2), ebenso die längere Frist für neue Geräte mit Kaufnachweis (§ 2 Abs 2 Z 3).
12. K-WG § 14 Abs 4 Z 1 (doppelte Verneinung „nicht binnen vier Monaten … nicht vollständig umsetzt“) und Bgld „Deutschkreuz“ statt „Deutschkreutz“ (nur im Moduldoc) stehen nicht auf `site/fehler` oder `site/ris-abweichungen`. Vorher am PDF prüfen.
13. NÖ-Fragen: nicht erwähnt, dass die Statutarstädte nicht erfasst sind (§ 1).

## Wortvergleich (eigener)

| Funktion / Bereich | Stelle | Ergebnis |
|---|---|---|
| Amtsbezug, Spanne, Sonderzahlung | NÖ GBezG § 4 | stimmt |
| Option, Stellung, Beitragssatz | §§ 22-25 | stimmt (Rundung als Lesart) |
| Abfindung | §§ 10 Abs 2, 11 Abs 1 | stimmt (Sonderzahlungsanteil offen) |
| Alter, Rundung, Tabelle | §§ 12 Abs 1, 27 | stimmt |
| Höhe, Fristen, Beitrag | §§ 13 Abs 3, 14c, 16 Abs 2, 17, 19, 20 Abs 5 | stimmt; 9.3.1991 offen |
| Verjährung | § 16 Abs 1 | **fehlt** (Fund 1) |
| Höchstzahlen, Los, Stufen | Vlbg LPVG §§ 17, 22, 28, 33, 37; GPVG | stimmt |
| Auspflanzen, Rodung, Meldung, Strafen | NÖ WeinbauG §§ 2, 3, 4, 7, 9-12, 14, 17 | stimmt (Rahmenjahr Rodung als Lesart dokumentiert) |
| Kärntner Weinbau | §§ 2, 3, 7, 11, 14, 16 | stimmt |
| Bgld Vertreibung, Netze, Abschuss | §§ 3, 4, 8, 10, 11, 13, 15, 16 | Gemeindelisten stimmen; Klasse 1 fehlt (Fund 2) |
| Sbg Geräteprüfung | §§ 2, 4, 6, 13 | stimmt |
| Kulturförderung | Tir §§ 6, 12, 14a, 14b; Vlbg §§ 8, 10, 12, 13; OÖ §§ 4a, 5, 9 | stimmt bis auf Funde 4 und 5 |
| Geodaten | OÖ §§ 5, 8-10; Tir §§ 5, 8-10; Vlbg §§ 9-11, 18 | stimmt |
| `unionsrechtOhneSanktion` | Art 62 Abs 3 VO (EU) 1308/2013 idF VO (EU) 2026/471 | stimmt; Fall der höheren Gewalt als nicht modelliert genannt |

## Weitere Prüfungen

- **Stichprobe, sechs behobene Punkte:** alle im Code vorhanden (NÖ § 19 bei Hinterbliebenen; Kultur: Zeitpunkt der Zusage, OÖ Perioden; Pflanzenschutz: Vorstufen-/Basisanlage, Übergang; Personalvertretung: Docstring zu Abs 2).
- **stand/:** 13 neue Dateien, keine fremde geändert. Alle Dokumentnummern stehen in der Fassung 1. 1. 2027. Gesetzesnummern sind über Länder hinweg mehrfach vergeben, ein Bruch in bestehenden Modulen ergibt sich daraus nicht. **Werkzeuglücke:** ohne LSB-Dokument im Zwischenspeicher liest `saetze.py` für 20001054 das gleich nummerierte Bundesgesetz; die Suche beachtet das Land nicht.
- **Satznamen:** keine doppelten; viele ohne Präfix, aber im Namensraum.
- **structure-Voreinstellungen:** `kernlogik.py` ohne harte Verstöße, keine in neuen Dateien gefunden.
- **Zitate:** VwGH 2010/12/0176 (X01, X02), 94/12/0077 und Ra 2019/12/0053 existieren; die gelesenen Rechtssätze tragen die zitierte Richtung. LVwG-AV-928/001-2021 existiert (Inhalt nicht gelesen).

## Übersichtsseite „Fristen“, höchstens drei Zeilen

1. Neuauspflanzung Wein, Antrag 15. Jänner bis 15. Februar: NÖ § 7 Abs 1, Kärnten § 3 Abs 2. Beginnt in zwei Wochen.
2. Burgenland: Netze bis 1. August anzeigen für den ermäßigten Beitrag (§ 8 Abs 2).
3. NÖ Weinbau: Auspflanzung, Rodung, Wechsel der Bewirtschaftung spätestens mit dem nächsten Mehrfachantrag melden (§ 12 Abs 3, Strafbarkeit bei Verspätung § 14 Abs 2).

## Fragen

Für den Alltag nützlich: Prüfplakette, Antragsfrist, Kleinfläche, Netze, Unterstützungsunterschriften, Kunst am Bau. Verzichtbar: NÖ Festsetzung, Hinterbliebene 1990 und Abfindung (oder mit Verjährung). Geodaten sind überwiegend an Behörden gerichtet, die zwei Emissionsfragen sehr ähnlich; drei reichen.

## Andere Vorschriften

Fehlt: GBGO §§ 10, 11 (Fund 1). Nicht geprüft: Ruhensregeln über NÖ LGBezG 1997 und GBDO § 85a; Verordnung nach Bgld § 13 Abs 3; Strafen im Salzburger Pflanzenschutzmittelrecht; Geschäftsordnungen Vlbg und Tirol; Entgeltverordnungen zu Geodaten.

## Nicht geprüft

- `stellen.py` mit vollem Dokumentenspeicher: „0 Fehler“ ist nicht bestätigt. Der Lauf meldete Fehler wegen fehlender Texte und die oben beschriebene Verwechslung; eine eigene Nachprüfung von sieben Gesetzen gegen die Landesfassungen ergab keine ungültigen Schlüssel.
- Hashes in `stand/`.
- Bau, Gate, Mutation.
