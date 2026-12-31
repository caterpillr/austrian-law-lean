# Review vor dem PR: Salzburger Landtagswahlordnung 1998, Wahlverfahren (10001107)

Geprüft: `AustrianLawLean/SbgLTWO/Waehlerverzeichnis.lean`, `Wahlkarte.lean`, `Wahlvorschlag.lean`, `Stimmzettel.lean`, `AustrianLawLean/Fragen/LandtagswahlSalzburg.lean` und das Prüfblatt. Quellen: Gesetzestext LTWO 1998 (Gesetzesnummer 10001107, geltende Fassung) und LGBl. Nr. 142/2026 (in Kraft 1. Jänner 2027). Unabhängige Gegenlesung nach `semantische-pruefung`: zuerst eigene Antworten und Grenztage, dann Vergleich mit dem Modell. Die Ergebnisse sind aus dem Code gelesen, nicht mit `lake` nachgerechnet. Die Rechtsprechungsabfrage wurde nicht wiederholt (`ris_gate.py` lehnt tagsüber ab; nicht ausgeführt); die Aussagen zur Judikatur sind damit ungeprüft. Keine Rechtsauskunft.

## Schritt 1: eigene Antworten und Grenztage (vor dem Lesen der Modelle)

Antworten zu den Fragen: Antrag zum Wählerverzeichnis am 7. April 2027 (Stichtag 1. März): grundsätzlich nein, außer nach § 22a Abs 6 oder § 30 Abs 4. Wegzug am 1. März 2017, Antrag am 2. März 2027: nein (1. März 2027 noch ja). Wahlkarte telefonisch: nein. Verlorene Wahlkarte: kein Duplikat. Loser Stimmzettel in der Wahlkarte 2027: nicht schon deshalb nichtig. Keine eidesstattliche Erklärung: nichtig. 100 Unterstützer in Lungau/Pongau 2027: nein (120 oder drei Abgeordnete). Ohne 100-Euro-Beitrag: nicht eingebracht. Stimmzettel mit zwei Parteien: ungültig. Nur Bewerber bezeichnet: zählt für dessen Partei (bei zwei Bewerbern derselben Liste offen). Vorzugsstimme für fremde Partei: nein. Beschriftetes Kuvert 2027: zählt nicht. Einspruch am 20. April nach Entscheidung am 12. April: zu spät (19. April). Drei Monate abwesend: Mandat erst mit Erkenntnis des VfGH verloren.

Grenztage (Stichtag 1. März 2027, Wahltag 11. April 2027): Stichtag + 29 = 30. März, + 32 = 2. April, + 36 = 6. April, + 37 = 7. April, + 42 = 12. April. Wahltag − 3 = 8. April, − 44 = 26. Februar, − 48 = 22. Februar, − 53 = 17. Februar. Verlautbarung 12. April, eine Woche: 19. April. 14 Jahre vor dem 1. Jänner 2027: geboren 31. Dezember 2012 ja, 1. Jänner 2013 je nach Lesart, 2. Jänner 2013 nein. Vor dem 1. Dezember 2022 keine Antwort.

## Funde

### Klasse 1

**1. Beschriftetes Kuvert bei Briefwahl vor 2027.** `Stimmzettel.kuvert`, `beschriftet_ab_2027`, Befund im Kopf, `frage_sbg_kuvert_beschriftet`.
§ 54a Abs 4 Z 5 in der Fassung bis 2026: „Die Stimmabgabe im Weg der Briefwahl ist nichtig, wenn … das Wahlkuvert beschriftet ist“. Das Modell sagt für 2026 `.nachStimmzetteln`, die Antwort sagt „nur das leere Kuvert ungültig“. Das ist für die Briefwahl falsch und widerspricht `nichtigAlt … kuvertBeschriftet` im selben Paket.
Vorschlag: Parameter `briefwahl` in `kuvert`; vor 2027 bei Briefwahl ungültig (nichtig), bei Urnenwahl nach dem Wortlaut `offen` bzw. nach Stimmzetteln. Befund, Satz und Frage anpassen.

**2. Wahlkartenantrag vor der Wahlausschreibung.** `Wahlkarte.antragZulaessig`, `Kartenantrag`.
§ 35 Abs 1: „ab dem Tag der Wahlausschreibung“. Die Voraussetzung fehlt; ein beliebig früher Antrag ergibt `.ja`.
Vorschlag: Tag der Ausschreibung als Eingabe, davor `.nein`.

**3. Kostenbeitrag erlegt, aber nicht nachgewiesen.** `Wahlvorschlag.maengel`, Feld `beitragNachgewiesen`.
§ 38 Abs 7: Der Nachweis ist gleichzeitig zu führen; nicht eingebracht ist der Vorschlag nur, wenn „der Kostenbeitrag nicht erlegt“ wird. Das Modell macht aus dem fehlenden Nachweis `.ohneBeitrag`.
Vorschlag: Pflichtfeld `beitragErlegt` für die Rechtsfolge; den Nachweis getrennt führen.

**4. Zurückziehen ohne eine einzige Unterschrift.** `Wahlvorschlag.zurueckziehen`.
§ 45 Abs 1: „von den drei Mitgliedern des Landtages oder von mindestens der Hälfte der Wahlberechtigten gefertigt“. Bei einem nur von Abgeordneten unterschriebenen Vorschlag gilt `unterschrieben = 0`, und `gefertigt = 0` erfüllt `0 ≤ 0`: `some true`, obwohl niemand gefertigt hat.
Vorschlag: im zweiten Zweig `0 < unterschrieben` verlangen; Gegenbeispiel ergänzen.

**5. Eigener und fremder Bewerber bezeichnet.** `Stimmzettel.vorzug`.
§ 72 Abs 5: nicht beigesetzt, „wenn mehrere Bewerber einer Landes- oder Bezirksparteiliste bezeichnet wurden oder wenn der bezeichnete Bewerber der Parteiliste einer anderen als der vom Wähler gewählten Partei angehört“. `vorzug 2 [⟨8,3⟩, ⟨7,2⟩]` ergibt `none`. Nach dem Wortlaut entfällt nur die fremde Bezeichnung; es sind nicht mehrere Bewerber einer Liste bezeichnet.
Vorschlag: fremde Bezeichnungen vorab ausfiltern, oder das Ergebnis als offene Lesart führen.

**6. „Jahr der Eintragung“ durch das Jahr des Antrags ersetzt.** `Waehlerverzeichnis.einzutragen`.
§ 22a Abs 3 Z 3: „vor dem 1. Jänner des Jahres der Eintragung das 14. Lebensjahr vollendet haben“. Geboren im Juni 2012, Antrag im Dezember 2026, Eintragung 2027: Das Modell sagt `some false`, der Text erlaubt die Eintragung. Die Lesart steht nur am Feld `antrag`.
Vorschlag: eigenes Feld für den Tag der Eintragung.

### Klasse 2

**7. Unbeschränktes Verbot nach der Einsicht.** `antragsfolge`, `antrag_nach_einsicht_unzulaessig` („jeder Antrag“), `frage_sbg_verzeichnis_nach_einsicht`.
§ 22a Abs 6 gibt Auslandswahlberechtigten zwei Wochen ab der Verständigung für einen Antrag, der „als Berichtigungsantrag … im Sinn des § 28“ gilt. Ob diese Frist die Einsichtsfrist überdauert, ist nicht berücksichtigt. Dazu § 30 Abs 4 (modelliert in `auslandNachtrag`, in der Antwort nicht erwähnt).
Vorschlag: § 22a Abs 6 als eigenen Weg (oder `offen`) führen oder Satz, Docstring und Antwort auf den Antrag nach § 28 Abs 1 einschränken.

**8. `frist_vor_ende` sagt mehr als bewiesen.** `Wahlvorschlag.frist_vor_ende`.
Docstring: „und an jedem späteren Tag ist es zu spät“. Die Hypothese verlangt `13*60 < minute` auch für spätere Tage.
Vorschlag: zwei Hypothesen (späterer Tag ohne Bedingung an die Minute; letzter Tag nach 13 Uhr).

**9. `antrag_zu_spaet_nie` verschweigt die Ausnahme.** `Wahlkarte.antrag_zu_spaet_nie`.
Docstring: „kein Antrag mehr zulässig, gleich in welcher Form“. Der Satz setzt voraus, dass keine Überschreitung nach § 11 Abs 6 zugelassen ist.
Vorschlag: im Docstring nennen.

**10. `.ja` ohne alle Voraussetzungen.** `antragZulaessig`.
§ 35 Abs 1 verlangt auch die Angabe des Grundes, die zuständige Gemeinde und den Identitätsnachweis. Nichts davon ist Eingabe oder genannte Annahme.
Vorschlag: Eingaben ergänzen oder die Annahmen im Docstring nennen.

**11. Zu weite Aussage zum Geltungsbeginn.** Kopf `Wahlkarte.lean`.
Der Kopf sagt, die Entscheidungen lieferten für frühere Tage keine Antwort. `ausserhalbGemeinde`, `besuchUnmoeglich` und die konstanten Definitionen antworten ohne Schranke.
Vorschlag: Satz einschränken oder die Schranke ergänzen.

**12. `brauchtHilfe`: „weder … noch“.** Feld `Wahlkarte.Lage.brauchtHilfe`.
§ 34 Abs 3: „nicht in der Lage sind, ohne fremde Hilfe einen Stimmzettel auszufüllen, auf der Wahlkarte zu unterschreiben oder den Stimmzettel in das Wahlkuvert zu legen“. Der Docstring („weder Ausfüllen, Unterschreiben noch Einlegen möglich“) verlangt alle drei Unfähigkeiten. Ob eine genügt, lässt der Satzbau zumindest offen; wer das Feld nach dem Docstring füllt, verneint den Anspruch bei einer einzelnen Unfähigkeit.
Vorschlag: den Wortlaut mit „oder“ in den Docstring übernehmen und die Lesart nennen.

**13. `landesvorschlag` ohne Inhaltsprüfung.** `Wahlvorschlag.landesvorschlag`.
§ 45a Abs 3: Vorschläge, die „den Vorschriften der Abs 1 und 2“ nicht entsprechen, gelten als nicht eingebracht. Abs 2 (Bezeichnung, Parteibezeichnung, Angaben je Bewerber, Vertreter) wird nicht geprüft, das Ergebnis ist trotzdem `some true`.
Vorschlag: Eingabe für Abs 2 oder die Annahme im Docstring nennen.

**14. Kopf und Code zu § 73 Abs 3.** `Stimmzettel.lean`, Annahme (3).
Beschrieben wird eine Lesart zu § 73 Abs 3, die kein Code umsetzt.
Vorschlag: nach „Nicht modelliert“ verschieben oder umsetzen.

### Klasse 3

**15. Rückporto ab 2027.** Kopf und Befund `Wahlkarte.lean`.
LGBl. Nr. 142/2026 streicht den letzten Satz des § 54a Abs 2 („Die Kosten für eine Übersendung der Wahlkarte an die Gemeindewahlbehörde im Postweg hat das Land zu tragen“). Das fehlt neben dem Portokostenersatz des § 35 Abs 9 und ist für Wähler wichtig.
Vorschlag: als Befund und gegebenenfalls als Definition (alt: Land, neu: nicht mehr angeordnet).

**16. Verweis ins Leere ab 2027 (mutmaßlicher Gesetzesfehler).** § 98 Abs 2.
§ 98 Abs 2 verweist für die Reihenfolge der Ersatzgewählten auf „§ 88 Abs. 5“. Ab 2027 hat § 88 keine Absätze mehr; die Reihung steht in § 91b Abs 4. LGBl. Nr. 142/2026 ändert in § 98 Abs 2 nur Bezeichnungen, eine Übergangsregel dazu nennt § 113 Abs 7 nicht. Nicht im Paket vermerkt.
Vorschlag: nach AGENTS.md 8a Issue und `site/fehler/<name>.md`.

**17. Nicht modelliert und nicht genannt.**
§ 36 Abs 4 und 5 (ab 2027), § 55 Abs 1 (keine Entsendung eines Wahlzeugen in mehrere Wahllokale), § 64 Abs 3; außerdem das Erfordernis des schriftlichen Antrags nach § 22a Abs 3, das keine Eingabe ist. `Bewerberzeichen` kann mehrere bezeichnete Bewerber ohne Parteizeichen nicht ausdrücken (§ 72 Abs 5).
Vorschlag: unter „Nicht modelliert“ nennen oder ergänzen.

**18. Fristumstellung im Fenster um den Jahreswechsel.** `Waehlerverzeichnis.abschriftenBis`.
Die Wahl zwischen alt und neu hängt an Stichtag + 29. Für Stichtage vom 30. November bis 2. Dezember 2026 liegt dieser Tag 2026, die alte Frist (Stichtag + 32) aber 2027. Das passt nicht zur erklärten Lesart „Fassung am Tag der Handlung“.
Vorschlag: für dieses Fenster `offen` oder die Lesart im Docstring nennen.

**19. `auslandNachtrag` mit `.nein`.** `Waehlerverzeichnis.auslandNachtrag`.
§ 30 Abs 4 nennt einen hinreichenden Grund; aus seinem Fehlen folgt nicht, dass die Person nicht aufzunehmen ist.
Vorschlag: `.offen` oder ein Ausgang „von § 30 Abs 4 nicht erfasst“.

### Klasse 4

**20.** Der Kopf von `Wahlkarte.lean` zitiert § 54a Abs 4 Z 6 alt unter „Zitate (wörtlich)“ ohne den Zusatz „Fassung bis 2026“.

**21.** `rechtsmittelGegenVerweigerung` und die Zahl der Wahlzeugen je Partei und Lokal sind Konstanten ohne Eingabe; das ist kein Modell (AGENTS.md 3.2).

**22.** `Wahlvorschlag.lean`: Unter „Nicht modelliert“ steht das Zurückziehen einzelner Unterstützungserklärungen, `unterstuetzungZurueck` modelliert es. Die Modultabelle nennt § 44 nicht. Der Befund „bleibt eingebracht“ (§ 44 Abs 1) ist durch keinen Satz belegt.

## Prüfblatt

Drei als ohne Wirkung geführte Abschnitte nachgelesen: §§ 1 bis 3 (samt den Änderungen 2027), §§ 46 bis 53 (Wahlort, Sprengel, Lokale, Wahlzelle, Verbotszonen; organisatorisch, § 50 ist mit `stimmeImLokal` vereinbar) und aus 75 bis 86 die §§ 77, 78 und 82a (§ 82a Abs 1 und 2 alt und § 77 Abs 6 neu knüpfen an die Gründe des § 54a Abs 4 an, passend zur Modellierung). Die Einstufung trägt im Wesentlichen. Die Angaben zu § 11 Abs 6 (erfasste Paragraphen) und zu § 27 (bis 30. November 2023 nur Abs 3 geändert, § 113 Abs 6) treffen zu. Die Rechtsprechung stützt sich laut Prüfblatt nur auf eine Titelsuche; Abfragen je Bestimmung fehlen.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | `kuvert` hat die Eingabe `briefwahl`; bei Briefwahl ist das beschriftete Kuvert in beiden Fassungen `briefwahlNichtig`. Befund, Sätze und Frage sind auf Wahllokal und Briefwahl getrennt. |
| 2 | `Kartenantrag.ausschreibung` ergänzt; ein früherer Antrag ergibt `.nein`, mit Grenzbeispiel. |
| 3 | Feld `beitragErlegt` statt `beitragNachgewiesen`; der fehlende Nachweis hat im Modell keine eigene Folge. |
| 4 | `zurueckziehen` verlangt ohne die drei Mitglieder mindestens eine Unterschrift; Gegenbeispiel ergänzt. |
| 5 | `vorzug` lässt fremde Bezeichnungen vorab weg; Beispiel mit eigener und fremder Person. |
| 6 | `Auslandsantrag.eintragungsjahr` ergänzt (Alter nach diesem Jahr; ein Jahr vor dem Antrag ergibt `none`), Beispiel Jahreswechsel. |
| 7 | Docstring und Frage auf den Berichtigungsantrag nach § 28 eingeschränkt, §§ 22a Abs 6 und 30 Abs 4 genannt; offen unter „Nicht modelliert“, ob die Frist des § 22a Abs 6 die Einsicht überdauert. |
| 8 | `frist_vor_ende` gilt jetzt für jeden späteren Tag zu jeder Uhrzeit. |
| 9 | Ausnahme nach § 11 Abs 6 im Docstring genannt. |
| 10 | Grund, zuständige Gemeinde und Identität als Annahmen im Docstring von `antragZulaessig`. |
| 11 | Satz zum Geltungsbeginn auf die Definitionen mit Datumsschranke eingeschränkt. |
| 12 | Docstring von `brauchtHilfe` mit „oder“ und als Lesart gekennzeichnet. |
| 13 | `landesvorschlag` hat die Eingabe `angabenVollstaendig` (§ 45a Abs 2). |
| 14 | § 73 Abs 3 ist mit `vorzug` über die Eintragungen aller Zettel abgebildet; Docstring und Beispiel. |
| 15 | `rueckportoLand` (bis 2026 ja, ab 2027 nicht geregelt), Zitat und Befund. |
| 16 | Gegen die Kundmachung bestätigt; im Kopf von `Stimmzettel.lean` vermerkt. Issue und Seite unter `site/fehler/` sind nicht angelegt (in diesem Beitrag nicht möglich), der Hinweis steht im Begleittext. |
| 17 | Unter „Nicht modelliert“ genannt. |
| 18 | `abschriftenBis` gibt für die Stichtage um den Jahreswechsel `none`. |
| 19 | `auslandNachtrag` gibt `.offen` statt `.nein`. |
| 20 | Zusatz „Fassung bis 2026“ beim Zitat. |
| 21 | Beide Konstanten entfernt. |
| 22 | „Nicht modelliert“ und Befund berichtigt, § 44 in der Modultabelle. |
