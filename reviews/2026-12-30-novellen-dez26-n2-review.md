# Review Paket N2 (Novellen BGBl. I Nr. 126/2026 und 127/2026), Commit 88fef52bb

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut. Verglichen mit BGBl. I Nr. 126/2026 und 127/2026 und mit den RIS-Fassungen vom 30. 12. 2026 und 2. 1. 2027.

| Klasse | Zahl |
|---|---|
| K1 falsches Rechtsergebnis | 4 |
| K2 unehrlicher Typ, Umkehrschluss | 3 |
| K3 fehlende Prüfung | 2 |
| K4 Text | 7 |

**Vor dem Merge:** alle K1 und K2.

Ohne Befund: § 61 Abs 38 WG (Stichtag ist die erste Tauglichkeit), § 23 Abs 1 bis 3 WG (Zeitsoldat ist Pflicht; 1 oder 3 Monate nach Eignung, nicht Wahl), ZDG § 7 Abs 2 (6 und 4 Monate, als Lesart ausgewiesen), Schwelle 13 875 und Jahr, §§ 58, 60, 61 ZDG (die alten §§ 62, 63 sind im Wesentlichen in §§ 61 und 60 aufgegangen; der erfolglose Täuschungsversuch steht in keinem der neuen Tatbestände, das Modell gibt `.keiner`), 20 Jahre Waffenverbot, Beträge §§ 25a, 28 ZDG, §§ 21 und 27a FreiwG, Art 49 Abs 1 B-VG (Kundmachung 28. 12., also seit 29. 12.).

## K1

### K1-1 Erstattung im Ausbildungsdienst ab 2027 falsch (vom Diff nicht angefasst)
`AustrianLawLean/Fragen/Heeresgebuehren.lean:63-68` (`frage_wehrdienst_erstattung`), `HGG/Besoldung.lean` (`faktor`, `erstattung`), `site/befunde.md:1007`.

§ 6 Abs 4 HGG ab 1. 1. 2027 (`NOR40282415`): „Bei einer Beendigung vor Ablauf des neunten Monates … hat der Wehrpflichtige dem Bund einen Betrag zu erstatten in der Höhe der Differenz zwischen der Grundvergütung nach § 5 Abs. 1 Z 1 und der Monatsprämie nach § 6 Abs. 1 Z 1 für jede vollständig angefallene Monatsprämie“; danach mal 0,75 / 0,50 / 0,25. § 61 Abs 21: die alte Fassung gilt nur für vor 2027 erstmals „Tauglich“ Befundene.

Die Frage (Beginn 1. 3. 2027, Ende 15. 11. 2027) antwortet ohne diese Unterscheidung „Ja, 3.442,88 Euro … 57 Prozent von sechs Monatsprämien“. Nach neuem Recht ist es Z 1 (vor Ablauf des 9. Monats): Differenz 32,99 vH − 19,94 vH für 8 volle und eine halbe Prämie, beim Ansatz 2026 rund 3 900 Euro. Die Staffel 86/71/57/… gibt es für neu Taugliche nicht. Der Bericht führt §§ 6 u. a. nur als „Zeitsoldaten-Regeln“; § 6 Abs 4 betrifft den Ausbildungsdienst.

Vorschlag: Eingabe „erstmals tauglich“ wie bei `monatsbezugNach`, neue Staffel modellieren (mindestens `none` für das neue Recht), Frage und Befund nach Kohorte trennen.

### K1-2 Zeitsoldaten ab 2027: Monatsprämie und Einsatzmonatsgeld, die es nicht mehr gibt
`HGG/Besoldung.lean:147` (`einsatzmonatsgeld`), `:183` (`praemienSatz`, `monatspraemie`).

Ab 1. 1. 2027 lautet § 6 Abs 1 Z 1 ohne die Wörter „und Zeitsoldaten“; § 3 Abs 2 gibt Einsatzmonatsgeld nur noch denen, „die nicht den Grundwehrdienst oder den Wehrdienst als Zeitsoldat leisten“. Beide Stellen stehen nicht in § 61 Abs 21. `monatspraemie ⟨2027,…⟩ .zeitsoldat` liefert weiter 32,99 vH, `einsatzmonatsgeld` mit `grundwehrdiener = false` für Zeitsoldaten einen Betrag. Gerade jetzt wird jeder neu Taugliche Zeitsoldat.

Dazu: Nach neuem § 5 (nur Abs 1 und 2) gibt es für neu Taugliche weder Freiwilligen- noch Kaderausbildungsprämie, `freiwilligenpraemie`, `kaderausbildungspraemie` und `monatsbezug` in `HGG/Bezuege.lean` kennen weder Tag noch Kohorte.

Vorschlag: Stichtag bzw. Kohorte als Eingabe, sonst `none`/`.fruehereFassung` ab 2027.

### K1-3 `milizuebungInZweiJahren`: „nein“ ohne Grundlage (neu)
`WG/Grundwehrdienst.lean:108`.

§ 21 Abs 1: „Zu Milizübungen dürfen unselbständig Erwerbstätige **ohne Zustimmung ihres Arbeitgebers**, selbständig Erwerbstätige nach Maßgabe ihrer wirtschaftlichen Interessen, jeweils nur für insgesamt höchstens 30 Tage innerhalb von zwei Kalenderjahren herangezogen werden …“

`milizuebungInZweiJahren 31 .nein = .nein` gilt im Modell für alle: auch mit Zustimmung des Arbeitgebers und für Studierende oder Arbeitslose, für die der Satz keine Grenze nennt. Außerdem ohne Tag, obwohl Selbständige erst ab 2027 genannt sind.

Vorschlag: Eingaben Erwerbsstatus, Zustimmung, Tag; außerhalb des Satzes „keine Grenze aus diesem Satz“.

### K1-4 Milizausbildungsvergütung (§ 9b HGG) nach 2027
`HGG/Besoldung.lean:402` (`anspruch`), `structure Uebung` (:345).

Ab 2027 gebührt sie nur für Milizübungen „auf Grund freiwilliger Meldung nach § 21 Abs. 2 WG 2001“; § 61 Abs 22: „Für nicht auf Grund freiwilliger Meldung … geleistete Milizübungen endet der Anspruch … mit 31. Dezember 2030.“ `Uebung` hat nur Beginn und Tage; verpflichtete Übungen (auch die neuen 60 Pflichttage) ergeben weiter `.ja`, auch nach 2030.

Vorschlag: Feld „freiwillig“, Stichtag 2027 und Ende 2030; oder bis dahin `.offen`/`none` für Zeiten ab 2027 mit Vermerk.

## K2

### K2-1 „liegt vor, wenn“ als „nur, wenn“
`ZDG/Einrichtung.lean:196, 203`.
§ 4 Abs 3: „Eine … entsprechende Leitung … liegt vor, wenn …“. Das ist eine hinreichende Bedingung. `leitungWesensgemaess … false true = some false` und `beschaeftigungWesensgemaess … false 2 = some false` sind Umkehrschlüsse; die Lesart „abschließend“ steht nur im Kopf, ohne Satz, der den Unterschied zeigt. Vorschlag: `Wertung`, fehlendes Merkmal `.offen`.

### K2-2 Vorbehalt „militärische Rücksichten“ fehlt
`WG/Grundwehrdienst.lean:95, 104`.
§ 23 Abs 4: „**Sofern militärische Rücksichten nicht entgegenstehen**, sind Wehrpflichtige … zu informieren und … frühestens zwölf Monate … einzuberufen.“ `ersteMilizuebungZulaessig` und `benachrichtigungRechtzeitig` (für Abs 4 Z 1) sagen hart `false`. Abs 2 letzter Satz (Benachrichtigung über die Dauer) hat den Vorbehalt nicht. Vorschlag: Wertung wie bei `dienstfreistellungTage`.

### K2-3 `freiwilligeVerlaengerungMoeglich`: `true` aus notwendigen Bedingungen
`ZDG/Verlaengerung.lean:103`.
§ 7b Abs 1 verlangt Antrag drei Monate vor Dienstende und Zustimmung des Rechtsträgers, Abs 3 einen Bescheid. § 1 Abs 5a knüpft an Abs 5 **Z 1**: Antritt vor 2006 (Z 2) und Verfügung durch die Kommission (Z 3) werden nicht ausgeschlossen. Ein längst beendeter Dienst ergibt ebenfalls `true`. Vorschlag: `ausgeschlossen`/`offen` statt Bool, Z 2 und Z 3 als Eingaben.

## K3

### K3-1 Neue Module ohne Stellen-Schlüssel, „Nicht modelliert“ leer
`ZDG/Verlaengerung.lean` und `WG/Grundwehrdienst.lean` haben weder `@key` noch `@nicht-modelliert` (PAKET.md § 2); `WG/Grundwehrdienst.lean:63` „## Nicht modelliert“ ist leer. Es fehlen dort u. a. § 23 Abs 5 (60 Tage zählen auf die Gesamtdauer nach § 21), § 38b Abs 3 bis 4b (Anrechnung des Ausbildungsdienstes, Einberufung nach Austritt), § 24 Abs 1 (vier Wochen vor neuerlicher Einberufung). `stellen.py --streng` meldet das für schlüssellose Module nicht.

### K3-2 Für Laien fehlt, was die meisten fragen (ZDG)
In `Fragen/` gibt es keine Frage zu: Verlängerung auf elf Monate (noch nicht in Kraft; frühestens für Zuweisungen ab 2028, falls 2026 unter 13 875 bleibt), freiwillige Verlängerung mit Frist, mindestens sechs Monate nach Präsenzdienst, Waffenverbot 20 Jahre. Vorschlag: zwei bis drei Fragen mit Tag und nächstem Schritt.

## K4

1. **Lesart „seit 29. 12.“ auf öffentlichen Seiten als Tatsache** (`site/fristen.md` Waffenverbot, `site/befunde.md:685`, Fragen). Im BGBl. steht „XX. XXXX. 202X“; ein Halbsatz dazu gehört auf die Seite (eine Fehlerseite fehlt laut Bericht noch).
2. `Fragen/Freiwilligenorganisation.lean:46`: „Ab 2027 sind es 3,45 Millionen“ – nur 2027 und 2028, ab 2029 3,9 Millionen.
3. `site/befunde.md:685`: „zwölf Monate und 2 000 Stunden“ lässt „das branchenübliche Vollzeitäquivalent **oder**“ weg.
4. `site/fristen.md:113` (Zertifikat, „keine eigene Folge“): Ohne Nachweis bis zum 30. Geburtstag gibt es nach § 12c Abs 2 keine Anrechnung. Das gehört in die Folgespalte.
5. `stand/ZDG-10005603.json:22, 126`: Notizen veraltet („künftige Fassung unverändert“, „Abs 1 Z 1 … modelliert“). `ZDG/Strafen.lean:197` (`einordnen`, altes Recht) trägt weiter `@key 10005603/p58/abs1`, die Nummer meint jetzt den neuen Text.
6. Neue Fragen in `Fragen/Wehrpflicht.lean` nennen Österreich nicht; `frage_zehn_tage` sagt Laien „die Funktion zählt halbe Tage“.
7. Bericht: Es fehlt, dass der neue § 23 den **freiwilligen** Wehrdienst als Zeitsoldat (bisher bis sechs bzw. zehn Monate) ersetzt; für vor 2027 Taugliche gilt er weiter.

## Übersichtsseiten (höchstens fünf Vorschläge)

- Beträge: Grundwehrdienst ab 2027 für neu Taugliche 28,4 vH des Bezugsansatzes (§§ 3, 5, 61 Abs 21 HGG).
- Fristen: § 7a FreiwG (ab 2027), Vereinbarung bis zum Beginn des 6. Monats, Nachweis binnen fünf Jahren.
- Fristen: § 12c Abs 4 ZDG (ab Verlängerung), 400-Stunden-Vereinbarung bis Beginn des 6. Monats.
- Fristen: § 12c Abs 2 ZDG, Zertifikat bis zum 30. Geburtstag (falls noch nicht geführt).
- Altersgrenzen: § 10 Abs 1 WG ab 2027, Aufschub des Wehrpflichtendes bis 65 mit Zustimmung.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `altesRecht`, `zeitsoldatMonate`, `pflichtdienstMonate` | WG §§ 23, 61 Abs 38 | stimmt |
| `zeitsoldatRest` | § 23 Abs 6 | stimmt |
| `milizPflichtTage` | § 23 Abs 3 | stimmt |
| `benachrichtigungRechtzeitig`, `ersteMilizuebungZulaessig` | § 23 Abs 2, 4 | K2-2 |
| `milizuebungInZweiJahren` | § 21 Abs 1 | K1-3 |
| `anteilZulaessig`, `auswahlBis` | § 21 Abs 3 | stimmt für neues Recht (alt: andere Bezugsgröße) |
| `dienstfreistellungTage` | § 45 Abs 1a | stimmt |
| `chargenAufschubMoeglich`, `andereDiensteAnteilZulaessig` | §§ 10, 20 Abs 4 | stimmt |
| `monatsbezugNach`, `kaderfunktionspraemie` | HGG § 5 | stimmt |
| `mindestdauer`, `zuschlagNachGwd`, `dauerMonate…` | ZDG §§ 1, 7 | stimmt (Lesart Antrittstag) |
| `verlaengert`, `abAusZaehljahr`, `antragZulaessig`, `teilung`, `nachzuholendeMonate` | §§ 1, 7b, 12c | stimmt (Lesarten) |
| `freiwilligeVerlaengerungMoeglich` | § 1 Abs 5a | K2-3 |
| `einordnen2026`, `untauglichkeit2026` | §§ 58, 60, 61 | stimmt (Lesarten) |
| `waffenverbot` | § 5 Abs 5 | stimmt |
| `zivildienstgeld`, `anteilGrundAm` | §§ 25a, 28 | stimmt |
| `dauerGenuegt`, `nachweisRechtzeitig` | §§ 12c, 22 Abs 6 | stimmt |
| `leitung…`, `beschaeftigungWesensgemaess` | § 4 Abs 3 | K2-1 |
| `ausserordentlichNachDienstende` | § 21a Abs 1 | stimmt |
| `wochenzeitZulaessig`, `varianteEhrenamt…`, `zuwendungCent` | FreiwG §§ 7, 7a, 21, 27a | stimmt |

## Werkzeuge

`vorpruefung.py`: 20 Hinweise. `stellen.py --streng` (geänderte Module): 0 Fehler. `stellen.py` gesamt: 7 Fehler, gesehene in StGB und GrEStG, außerhalb des Pakets. `hinweise.py`: 0. `zitate.py --offline`: keine neuen Gesetzeszitate bemängelt (Treffer nur in Rechtsprechungszitaten). `kernlogik.py`: 0 harte Verstöße.

## Nicht geprüft

Ob nach dem 30. 12. 2026 eine Verordnung nach § 1 Abs 5 Z 1 ZDG kundgemacht ist; Art 4 und 5 WDRG; HDG-Module zu §§ 46, 51, 54, 83; die Hashes in `stand/` (nur Verluste und Dokumentnummern stichprobenartig); Webseite; Lean-Bau und Mutation. Rechtsprechung: der Diff zitiert keine neue Entscheidung. Mitgelieferte Review-Funde gab es keine.
