# Review PR #1329: FinStrG Paket 13 (§§ 254, 256, 265, 265a), 24. 12. 2026, Commit 80936bbad

Unabhängiger zweiter Leser. Nur gelesen, nichts geändert. Kein Mensch hat die rechtliche Richtigkeit geprüft.

**Ergebnis: K1: 2, K2: 2, K3: 1, K4: 6.**

## Befunde

### K1-1: `finanzsenatEntscheidet` übersieht die mündliche Verkündung
`AustrianLawLean/FinStrG/Uebergang.lean:191-200`, Kopf Zeile 24.

§ 265 Abs 1b: die Fassung BGBl. I Nr. 97/2002 ist „auf alle an diesem Tag unerledigten Rechtsmittel anzuwenden“. Die Funktion kennt nur `zugestellt`. Eine 2002 nach mündlicher Verhandlung **verkündete** und erst 2003 zugestellte Entscheidung war schon erledigt (§ 97 Abs 1 lit b BAO als Parallele: „bei mündlichen Erledigungen durch deren Verkündung“; § 134 FinStrG: „das Erkenntnis öffentlich zu verkünden“, § 157 sinngemäß im Rechtsmittelverfahren). Das Modell antwortet `true` (Finanzsenat). VwGH 2003/15/0033 betrifft einen schriftlichen Bescheid; der Rechtssatz sagt selbst: „Die Bekanntgabe erfolgt bei schriftlichen Erledigungen durch Zustellung.“ Der Satz im Kopf „Eine Berufung ist bis zur Zustellung der Entscheidung »unerledigt«“ verallgemeinert das.

Vorschlag: Parameter `verkuendet : Option Datum` wie bei `zugerechnet` (maßgebend `verkuendet.getD zugestellt`), Kopfsatz auf schriftliche Erledigungen beschränken, Grenztest „verkündet Dezember 2002, zugestellt 2003“. Vorher die 2002 geltende Fassung der §§ 134 und 157 lesen (nicht geschehen).

### K1-2: Vor dem 26. März 2009 zwölf Monate auch für § 15 Abs 2 und 3 KommStG
`AustrianLawLean/FinStrG/Landesabgaben.lean:145-147` (und `Tatart.kommunalsteuer`, Zeile 69-70).

§ 31 Abs 2 VStG (`NOR12066838`) gab ein Jahr nur „bei den Verwaltungsübertretungen der Gefährdung, Verkürzung oder Hinterziehung von Landes- und Gemeindeabgaben“, sonst sechs Monate. Der alte § 254 Abs 1 (`NOR12043287`) änderte daran nur: „gilt jedoch nur insoweit, als durch Landesgesetz nicht anderes bestimmt ist“. Die Nichtentrichtung (§ 15 Abs 2) und die Ordnungswidrigkeit (§ 15 Abs 3 KommStG) sind keine Verkürzung oder Hinterziehung; das Modell gibt für sie trotzdem `some 12`. Erst die Z 1 ab 26. März 2009 stellt auf alle Fälle des Abs 1 ab. Außerdem nimmt die Funktion für die Kommunalsteuer (Bundesgesetz) ein abweichendes `landesgesetz` an.

Vorschlag: die Kommunalsteuer in Verkürzung und übrige Übertretungen teilen (oder `KommunalsteuerTat` mitgeben) und für die übrigen vor dem 26. März 2009 sechs Monate oder `none`; `landesgesetz` bei der Kommunalsteuer nicht berücksichtigen; Grenztest.

### K2-1: Einspruch beim Jugendstrafrecht 1989 als entschiedenes Ergebnis
`AustrianLawLean/FinStrG/Uebergang.lean:139-147`, Befund Zeile 32.

Art IX Abs 1 nennt „Nichtigkeitsbeschwerde, Berufung oder Wiederaufnahme des Strafverfahrens“ und setzt „das Urteil oder Erkenntnis in erster Instanz“ voraus. Einen Einspruch gibt es gegen die Strafverfügung, nicht gegen Urteil oder Erkenntnis. Der Befund und der Testfall `j (some (.aufgehoben .einspruch)) = some .nichtAnzuwenden` stellen eine nicht mögliche Eingabe als Unterschied zwischen den Novellen dar. Zugleich liefert `rechtNachNovelle` bei einem nicht genannten Grund zwei Lesarten (`none`, Zeile 111), `jugendstrafrecht1989` entscheidet ohne Lesart 2.

Vorschlag: Befund und Einspruch-Testfall streichen; die nicht genannten Gründe (etwa Aufhebung durch den Verwaltungsgerichtshof) wie in der Auslegung zu den Novellen 1975/1985 als zwei Lesarten führen.

### K2-2: Materialien sagen mehr, als dort steht
`AustrianLawLean/FinStrG/Landesabgaben.lean:24`: „ErläutRV 2009 BlgNR XXIV. GP zu Art 11: Die Maßgaben entfallen, weil § 31 VStG neu gefasst ist.“

Dort steht (Zu Z 1 (§ 254 Abs. 1)): „Die Z 1 und 4 des § 254 Abs. 1 können im Hinblick auf die in Art. 7 Z 14 vorgeschlagene Neufassung des § 31 VStG entfallen.“ Die Z 2 entfällt aus anderen Gründen.

Vorschlag: „Die Z 1 und 4 entfallen …“ oder das Zitat wörtlich.

### K3-1: Die Antwort zur Selbstanzeige nennt Sperrgründe und Verjährung nicht
`AustrianLawLean/Fragen/FinanzstrafrechtUebergang.lean:17-19`.

Die Antwort beginnt mit „Ja“ und nennt als Sperre nur Verfolgung und Entdeckung. § 29 Abs 3 schließt die Straffreiheit auch aus, „wenn bei einem vorsätzlich begangenen Finanzvergehen die Selbstanzeige anläßlich einer finanzbehördlichen Nachschau, Beschau, Abfertigung oder Prüfung von Büchern oder Aufzeichnungen nicht schon bei Beginn der Amtshandlung erstattet wird“ (lit c) und wenn „bereits einmal hinsichtlich desselben Abgabenanspruches, ausgenommen Vorauszahlungen, eine Selbstanzeige erstattet worden ist“ (lit d), jeweils über § 254 „sinngemäß“. „Sonst droht … hier 6000 Euro“ über „drei Jahre lang“ übergeht außerdem die Verjährung, die dasselbe Modul modelliert (ältere Teilbeträge können verjährt sein). § 29 Abs 6 (Abgabenerhöhung) bleibt laut Modul offen; das sollte die Antwort sagen.

Vorschlag: zwei Sätze: nicht erst während einer Prüfung und nur einmal je Abgabe; für die ältesten Jahre kann die Verfolgung verjährt sein, die 6000 Euro sind die Obergrenze für den ganzen Betrag, wenn alles noch verfolgt werden kann.

### K4-1: Senat des Bundesfinanzgerichts hat vier Mitglieder
`AustrianLawLean/FinStrG/CovidFristen.lean:154`: „`alleStimmenZu`: Beide anderen Mitglieder haben dem Entwurf zugestimmt“. § 71a Abs 2: „Die Senate für Finanzstrafrecht beim Bundesfinanzgericht bestehen aus vier Mitgliedern.“ Neben dem Vorsitzenden sind es dort drei. Vorschlag: „Alle anderen Mitglieder“; „Eines“ entsprechend.

### K4-2: VfGH G 94/2017 hob nur einen Satz auf
`AustrianLawLean/FinStrG/Uebergang.lean:25`: „hob die Übergangsregel in § 265 Abs 1p auf“. Spruch: „§265 Abs1p vorletzter Satz“ wurde aufgehoben; der Rest von Abs 1p gilt. Vorschlag: „den vorletzten Satz des § 265 Abs 1p“.

### K4-3: „Nicht modelliert“ zu § 265 unvollständig
`AustrianLawLean/FinStrG/Uebergang.lean:45-51`. Nicht erwähnt sind viele Absätze (etwa 1, 1a, 1d bis 1g, 1i bis 1o, 1q, 1r, 1t, 1u, 1x bis 1z, 2a, 2b, 3 bis 5, 6a bis 11; überwiegend Inkrafttreten, siehe `Geltung`) und Abs 2 lit i mit eigenem Inhalt (Bedeutung der neuen Behördennamen bis 31. Dezember 2020). Zu § 266 trägt „Vollziehung“ nur für Abs 3; Abs 1 regelt, ab wann Verordnungen erlassen werden dürfen. Vorschlag: ein Satz „die übrigen Absätze regeln das Inkrafttreten (`Geltung`)“ und Abs 2 lit i nennen.

### K4-4: § 256 nicht genau
`Uebergang.lean:18`: „Verweise auf andere Gesetze“. § 256: „Bestimmungen anderer Bundesgesetze“. Vorschlag: „Bundesgesetze“.

### K4-5: Frage zur Anmeldung ohne Weg
`Fragen/FinanzstrafrechtUebergang.lean:52`: „Wurde die Beschwerde als verspätet zurückgewiesen, berufen Sie sich auf die erste Lesart.“ Weder Rechtsbehelf noch Stelle noch Frist. Ergänzen oder streichen (die Fälle sind von 2020; ein noch offener Rechtsweg ist selten). Stützen für Lesart 1 wäre: OGH 10 ObS 141/20p und 1 Ob 188/22m nennen die Einfügung im Schwestergesetz eine „Klarstellung“.

### K4-6: `gemeindeGesperrt` ohne untere Grenze und ohne Tatart
`Landesabgaben.lean:183-184`. Gibt für jeden Tag vor 2014 `true`, auch für Tage vor Geltung der Fassungen, und unabhängig davon, ob eine Abgabensache vorliegt. Der Doc-Text schränkt auf Abgabenstrafsachen ein; eine untere Grenze wie bei `verfolgungsfristMonate` (`none` vor 1999) fehlt. Die Kopfzeile 13 nennt die Beschränkung erst ab 2009, sie stand aber schon im alten Text („Organen der Gemeinden ohne eigenes Statut nicht anzuwenden“).

## Wortvergleich (eigene Tabelle)

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `imBereich`, `verfahrensrecht` | § 254 Abs 1, 2; § 15 Abs 4 KommStG | stimmt |
| `selbstanzeigeNach29` | § 254 Abs 1 | stimmt |
| `sinngemaess`, `stelleRichtig` | § 254 (alle sieben Fassungen), § 29 Abs 1 | stimmt („sinngemäß“ genau 15.12.2012 bis 31.12.2013 und ab 1.3.2014) |
| `verfolgungsfristMonate` | § 31 VStG (vier Fassungen), § 254 Z 1 | Abweichung: K1-2 |
| `zuSpaetFuerErkenntnis` | § 31 Abs 2 VStG, § 254 Z 1 | stimmt, 2. Halbjahr 2013 `offen` vertretbar |
| `gemeindeGesperrt` | § 254 Z 2 | Wortlaut stimmt; K4-6 |
| `hoechststrafeCent` | § 15 Abs 1 bis 3 KommStG | stimmt |
| `rechtNachNovelle` | 335/1975, 571/1985 je § 2 | stimmt (nimmt auch eine Entscheidung vor der Tat an, unmögliche Eingabe) |
| `vollzugEntfaellt1986` | 571/1985 § 2 Abs 3 | stimmt |
| `jugendstrafrecht1989` | 599/1988 Art IX Abs 1 | Wortlaut stimmt; K2-1 |
| `folgeFuerLaufende` | 335/1975 § 3 Abs 2 bis 4, 571/1985 § 3 Abs 2 | stimmt |
| `spruchsenatNach2c` | § 265 Abs 2c | stimmt |
| `finanzsenatEntscheidet` | § 265 Abs 1b | Abweichung: K1-1 |
| `zugerechnet` | § 265 Abs 1s lit a, 2 lit b | stimmt |
| `alteAnschriftWirksam` | § 265 Abs 2g | stimmt |
| `einigungsfristBeginn` | § 265 Abs 1v | stimmt |
| `Frist.dauer` | §§ 56b Abs 3, 145, 150, 165, 167 | stimmt |
| `unterbrochen`, `neuesEnde`, `neuesEndeStreng`, `rechtzeitig` | § 265a Abs 1, 2; § 108 BAO | stimmt |
| `pandemieregelFuerVideo` | § 265a Abs 4 | stimmt (Daten und Lücken) |
| `umlaufInPandemie` | § 265a Abs 3a | Rechnung stimmt; Doc-Text K4-1 |

## Fragen

1. **§ 254:** Das `nein` für das Finanzamt trägt. Wortlaut „sinngemäß“ und ErläutRV 24 BlgNR XXV. GP Zu Z 15 („bei den sachlich zuständigen Landesabgabenbehörden einzubringen sind“) stützen es; Findok nicht abgefragt, im Modul genannt. Ohne „sinngemäß“ ist `offen` richtig; ErläutRV 38 BlgNR XXIV. GP (§ 29 solle „sinngemäß anwendbar“ erklärt werden) spricht für Lesart 1. `none` vor dem 26. März 2009 in Ordnung.
2. **Verjährung:** ab 26. März 2009 richtig; davor K1-2. 2. Halbjahr 2013: beide Lesarten am Text vertretbar. § 15 KommStG: Strafdrohungen richtig, Verweis auf das VStG (Abs 4) richtig.
3. **§ 256 und Z 2:** K4-4 und K4-6.
4. **§ 265:** Abs 1b K1-1; 1s, 1v, 2, 2c, 2g stimmen mit Stichtag, Anknüpfung und Folge. „anhängig“ in 2g meint laufende Verfahren, so modelliert. Lit g und h des Abs 2 sind aufgehoben und betreffen Abs 2g nicht. Nicht modellierte Absätze: K4-3. Stichproben gegen `Geltung` (1h, 1j, 1m, 1o, 1p, 1s, 1x, 1y, 1z, 3, 4, 10, 11 und weitere): kein Widerspruch.
5. **§ 265a:** Unterbrechung, Ausnahmen, Fristende an freien Tagen und Rückwirkung stimmen. Zählung ab 1. Mai zu Recht offen (OGH zum 1. COVID-19-JuBG beruht auf dem ausdrücklich eingefügten Satz). Abs 3a in allen Fassungen „30. September 2020“; Abs 4 Enddaten 31.12.2020, 31.3.2021, 30.6.2021, 30.6.2022; Kundmachungen BGBl. I Nr. 16, 23, 96/2020, 3, 52, 227/2021 gelesen, kein rückwirkendes Inkrafttreten, die beiden Lücken bestehen.
6. **Novellen:** Günstigkeit, Gesamtauswirkung, Jugendliche, Vollzug und Gleichstand gegen § 4 Abs 2 stimmen; `none` bei nicht genanntem Grund richtig, siehe aber K2-1.
7. **Schreibfehler:** „diese Bundesgesetzes“ (§ 266 Abs 1) und „Bundesfinanzgerichtshofes“ (§ 265 Abs 1s lit b) stehen so im Text, reine Schreibfehler. Die §§ 251 und 252 sind nach § 265 Abs 9 außer Kraft. Eine vollständige Verweisprüfung der §§ 253 bis 266 über das hinaus ist nicht geschehen.
8. **Fragen für Laien:** K3-1 und K4-5. Parkgebühr, alte Anschrift, Beschwerde 2020 und zwei Finanzämter (gegen `dieselbeBehoerde`) widerspruchsfrei.
9. **Vollständigkeit:** Außer § 0 hat jede Bestimmung des FinStrG in `stand/` eine Datei. Das ist eine Zuordnung auf Modulebene; bei §§ 256, 257, 262 bis 264, 266 gibt es keine eigene Funktion (Begründungen: K4-3).
10. **Umkehrschlüsse:** Geprüft je Funktion. Ein unbegründetes „nein“ fand sich nur in der Richtung von K1-1 (Zuständigkeit allein nach Zustellung) und K2-1. `pandemieregelFuerVideo = some false` ist im Doc-Text richtig eingeschränkt.

**A (Zeitlicher Bereich):** je Modul benannt; Lücken: K1-2, K4-6.
**C (Entscheidungen):** VwGH 97/13/0179, 2011/05/0145, Ra 2021/15/0095, 2002/17/0062, 2003/15/0033, VfGH B 552/94 und G 94/2017, OGH 10 ObS 141/20p und 1 Ob 188/22m: Zitate und Gericht stimmen; Einschränkungen K1-1 (Reichweite von 2003/15/0033) und K4-2.
**D:** Keine lokalen Pfade, keine Namen von Privatpersonen. Geändert sind in bestehenden Modulen nur Kopfsätze; kein veröffentlichtes Ergebnis ändert sich, also kein Eintrag in CORRECTIONS.md nötig.
**E:** `stellen.py --streng` 0 Fehler, 0 Warnungen; `hinweise.py` 0 Fehler, keine Hinweise zu den neuen Dateien; `zitate.py --offline` OK (13 Dokumente ohne Text im Zwischenspeicher, diese Dateien nicht geprüft); `check_sources.sh --ohne-tests` OK; `kernlogik.py` 0 harte Verstöße; doppelte Sätze: keine Meldung. `zitate_gate.py` meldet Bestandszahlen (1528 Fehlzitate bei Bestand 1581), keine Erhöhung ausgewiesen.

## Nicht geprüft

* Build, Mutation und Gate (Auftrag); die Angaben im Bericht des Autors dazu sind nicht bestätigt.
* Entscheidungen des Bundesfinanzgerichts (Findok).
* Die 2002 geltenden Fassungen der §§ 134 und 157 FinStrG (zu K1-1).
* Die Trefferzahlen der Rechtsprechungsabfragen in den Modulköpfen.
* Rechtsprechung nur über die Rechtssätze, außer bei den unter C genannten Fundstellen; die „nichts gefunden“-Vermerke nur stichprobenweise.
* Fassungen von § 15 KommStG vor dem 26. März 2009.

## Erledigung

Alle Befunde sind am Normtext im RIS nachgeprüft. Zehn sind wie vorgeschlagen oder sinngemäß eingearbeitet, bei K1-2 weicht die Lösung in zwei Punkten ab.

| Befund | Erledigung |
|---|---|
| K1-1 | Trägt. Die 2002 geltenden Fassungen sind gelesen: § 157 (`NOR12043187`) erklärt unter anderem § 134 (`NOR12043164`, Verkündung des Erkenntnisses) im Rechtsmittelverfahren für sinngemäß anwendbar. Nach VwGH 2002/16/0149 ist der Berufungsbescheid »bereits mit seiner mündlichen Verkündung rechtlich existent geworden«, ebenso VwGH 97/14/0150; beide betreffen die Verjährung. `finanzsenatEntscheidet` hat daher `verkuendet` als Eingabe und gibt bei „2002 verkündet, 2003 zugestellt“ `false`. Eine Entscheidung zu § 265 Abs 1b in diesem Fall ist nicht gefunden; die Übertragung steht als solche unter „Auslegung“. |
| K1-2 | Trägt darin, dass zwölf Monate nicht feststehen. `Tatart` trennt Verkürzung (§ 15 Abs 1) und übrige Taten; `KommunalsteuerTat` bleibt für die Strafhöhe. **Abweichung 1:** Für die übrigen Taten vor dem 26. März 2009 steht `sechsOderZwoelf` statt sechs, weil § 31 Abs 2 VStG das Jahr auch bei „Gefährdung“ gab und keine Entscheidung klärt, ob die verspätete Entrichtung oder Erklärung darunter fällt. Beide Lesarten stehen im Modul. **Abweichung 2:** `landesgesetz` bleibt auch bei der Kommunalsteuer eine Eingabe. Der Vorbehalt galt für den ganzen „Bereich des landesgesetzlichen Abgabenstrafrechtes“, und VwGH 97/13/0179 zählt § 15 KommStG dazu. Die Gegenlesart ist genannt. |
| K2-1 | Trägt. Befund und Einspruch sind gestrichen. `Grund1989` kennt „anderer Grund“, dafür gibt `jugendstrafrecht1989` jetzt `none`. |
| K2-2 | Trägt. Der Satz aus den Materialien steht jetzt wörtlich da. |
| K3-1 | Trägt. Die Antwort nennt die Prüfung, die Sperre für eine zweite Selbstanzeige, die Verjährung älterer Zeiträume und den ungeklärten Zuschlag. |
| K4-1 bis K4-4 | Wie vorgeschlagen geändert. |
| K4-5 | Der Satz ist gestrichen. |
| K4-6 | `gemeindeGesperrt` hat die Tatart als Eingabe und gibt vor 1999 `none`. Der Kopf nennt den gleichen Text der Fassung vor 2009. |

Dazugekommen sind VwGH 2001/13/0064 und 99/13/0035: Die Verkürzung der Kommunalsteuer tritt mit dem Ablauf des Fälligkeitstages ein, und ab da läuft die Verfolgungsfrist. Die Fassungen des § 15 KommStG vor dem 26. März 2009 (`NOR12052711`, `NOR40025066`) sind jetzt gelesen, aber nur für die Frist verwendet; `hoechststrafeCent` gilt weiter für die Fassung seit damals.

**Prüfungen nach dem Einarbeiten:** Die vier geänderten Module bauen mit `--wfail` ohne Fehler und Warnung. Mutation der geänderten Funktionen: Landesabgaben 76 von 76 getötet, Uebergang 17 von 19; die zwei Überlebenden vertauschen in `jugendstrafrecht1989` genannte Aufhebungsgründe mit derselben Folge und sind gleichwertig. `check_sources.sh --ohne-tests` und `zitate.py` ohne Fehler; `stellen.py --streng` und `hinweise.py` melden nur Dateien, die der Zweig nicht ändert, `zitate_gate.py` keine Erhöhung in den geänderten Dateien. Nicht gelaufen: Gate, voller Build und Linkprüfung.

## Gate

Volles Gate am 24. Dezember 2026 auf `7b306fc6f` (#1328 und #1329 zusammen): alle Spalten 0, auch die Negativkontrollen.
