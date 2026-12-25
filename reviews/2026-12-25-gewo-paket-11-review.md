# Review GewO 1994, Paket 11 (§§ 373i3 bis 382, Anlagen, Übergangsartikel)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand des Zweigs: `c082bb07b`. Geprüft gegen die RIS-Fassung (§§ 376, 382, Anlagen 3 und 5), BGBl. I Nr. 150/2024, die Richtlinie 2012/18/EU (Anhang I) und VwGH-Rechtssätze. Nichts gebaut, keine Mutation, kein Gate, nichts geändert.

## Befunde

### Klasse 1: falsches Recht

1. **Anl 3 Z 1** (`AustrianLawLean/GewO/IndustrieanlagenAnlage3.lean:581-646`): Die Ausnahme für Anlagen nur zu Forschung, Entwicklung oder Erprobung haben nur `ippcAnlage` und `chemieErfasst`; `schmiedenErfasst`, `nichteisenSchmelzeErfasst`, `zementklinkerErfasst`, `keramikErfasst`, `deponieErfasst`, `zwischenlagerErfasst`, `loesungsmittelOberflaecheErfasst`, `holzschutzErfasst`, `pflanzlicheAnlageErfasst` und `mischAnlageErfasst` erklären auch eine Versuchsanlage zur IPPC-Anlage. Richtig: derselbe Parameter in allen.
2. **§ 376 Z 34c Abs 6** (`Altberufe376.schuldnerAnsprache:564`): „nachweislich bekannt“ regiert beide Alternativen; der Code erlaubt den Besuch bei mehr als drei Gläubigern auch ohne Kenntnis. Richtig: Kenntnis auch für die zweite Alternative verlangen.
3. **§ 376 Z 28 Abs 3 Satz 1** (`Altberufe376.eintrittInAltgesellschaft:447`): Verboten ist nur der Neueintritt als persönlich haftender Gesellschafter; der Code verletzt auch beim Kommanditisten. Richtig: Parameter für die persönliche Haftung.
4. **§ 376 Z 3 Abs 5, Z 28 Abs 2, Z 3 Abs 9** (`Altberufe376.altstoffVeraeussern:246`, `kehrgebietHoechststrafe:437`, `wanderHoechststrafe:279`): Die Regeln gelten nur für die jeweiligen Altberechtigten; `altstoffVeraeussern` meldet für jede Person, die ins Ausland verkauft, `.verletzt` (auch im Satz `wandergewerbe_strafe` so bewiesen). Richtig: Eingabe zur Berechtigung.
5. **§ 376 Z 18 Abs 13** (`Vermittler376.formenNachErklaerung:276`): Ohne Eingabe zur Ausgangslage wird jede Person ohne Erklärung Versicherungsagent mit ruhenden übrigen Berechtigungen, auch ein Makler mit nur einer Form. Richtig: Lage nach Abs 12 als Eingabe.
6. **§ 376 Z 18 Abs 8 Satz 2** (`Vermittler376.tippgeberDarf:213`): Die Aufzählung ist mit „insbesondere“ offen; `.anderes` darf nicht „steht nicht entgegen“ ergeben. Richtig: eigene Eingabe, ob die Handlung eine vorbehaltene Tätigkeit ist, sonst `.offen`.
7. **§ 376 Z 47 Abs 2 und 3** (`Altberufe376.alteArbeitsvorschriftStrafe:619`): „Bis zur Neuregelung“ fehlt; auch nach einer Neuregelung gilt die Strafe von 2 180 €. Richtig: Parameter wie bei `alteParagraphenAufrecht`.
8. **§ 375 Abs 1 Satz 1 mit Schlussteil** (`Weitergeltung375.altschaedlingsvorschrift:125`): Der Vorbehalt „soweit nicht durch dieses Bundesgesetz eine diesbezügliche Regelung getroffen wird“ fehlt; `altvorschrift` und `gewerbepolizeiVerordnung` haben ihn. Richtig: zweite Wertung.
9. **§ 376 Z 72 (Legitimationen)** (`Neuregelungen376.alteLegitimationGilt:190`): `vorBgbl171_2022Ausgestellt = false` ergibt `.ungueltig`; die Stelle sagt nur, dass früher ausgestellte weiter gelten (Umkehrschluss ohne „nur“). Richtig: „aus dieser Stelle nicht“.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

10. **§ 376 Z 28 Abs 3 Satz 3 und Abs 4 Satz 2** (`Altberufe376.lean:62-66, 174`): Das Erlöschen der Rauchfangkehrerberechtigungen rechnet keine Funktion; nur Abs 4 ist als nicht modelliert ausgewiesen, und `organmitgliedEntziehung` rät zur Entziehung einer Berechtigung, die längst erloschen ist. Richtig: Erlöschen rechnen und vor die Entziehung setzen.
11. **§ 376 Z 28 Abs 8 Satz 2** (`Altberufe376.gesellschaftsGeschaeftsfuehrer:477`): Schlüssel vergeben, die Regel zu Geschäftsführer oder Pächter nach Abs 7 wird nicht gerechnet. Richtig: rechnen oder ausweisen.
12. **§ 376 Z 23 Abs 1** (`Altberufe376.maurermeisterBefaehigung:370`): Die Weiteranwendung des § 3 des Gesetzes RGBl. Nr. 193/1893 ist verschlüsselt, gerechnet wird nur Abs 2. Richtig: rechnen oder ausweisen.
13. **§ 376 Z 34c Abs 2** (`Altberufe376.buchAblieferungBeiEndigung:545`): Die Buchführungspflicht trägt den Schlüssel, wird aber nicht gerechnet. Richtig: eigene Funktion.
14. **§ 376 Z 6** (`Altberechtigungen376.paragraph18Abs1Z7:204`): `.verletzt` heißt hier nur „§ 18 Abs 1 Z 7 ist nicht ausgeschlossen“. Richtig: eigener Ergebnistyp (anwendbar / nicht anwendbar).
15. **§ 376 Z 63 bis 66, Z 47 Abs 1, Z 2 Nebengewerbe und alter Wortlaut** (`Neuregelungen376.altverordnungGilt:156`, `Altberufe376.alteParagraphenAufrecht:608`, `Vermittler376.alterFreierWortlaut:199`, `vermittlungsregelnFuerNebengewerbe:234`): „offen“ und teils „ja, neu geregelt“ werden zu `.nichtGeregelt`. Bei `altverordnungGilt` heißt `.ja`, dass die Altverordnung nicht mehr gilt, und `.offen` ist offen. Richtig: die drei Fälle getrennt ausgeben.
16. **§ 382 Abs 100** (`AnhaengigeVerfahren379.lean`, NM `10007517/p382`): Aufrechte Eintragungen im Reiseveranstalterverzeichnis gelten als Reiseleistungsausübungsberechtigung weiter. Das wirkt heute, ist weder hier noch in den Reisebüro-Modulen gerechnet. Richtig: eigene Funktion.
17. **§ 382 Abs 8, 10, 80, 81** (ebenda): Eigene Regeln (offene Betriebsanlagenverfahren 2000, alte Verordnungen gelten als neue) fehlen; die Begründung „modelliert sind nur die eigenen Regeln für offene Verfahren und Verträge“ trifft auf Abs 8 nicht zu. Richtig: rechnen oder einzeln ausweisen.
18. **Anl 5 Anmerkung 6 Satz 2** (`GefaehrlicheStoffeAnlage5.schwellen:169`): Für die Additionsregel gilt die niedrigste Schwelle je Gruppe (lit a, b, c); `schwellen` gibt die niedrigste über alle Kategorien, und Satz 2 ist weder gerechnet noch ausgewiesen. Richtig: Schwellen je Gruppe liefern.
19. **Anl 3 Z 2 und 5.6** (`IndustrieanlagenAnlage3.keineZusammenrechnung:566`): 5.6 stellt auf die „Gesamtkapazität“ ab; der Code nimmt das Maximum der Einzelwerte, zwei Lager zu je 30 t ergeben „nicht erfasst“. Richtig: summieren oder offen.

### Klasse 3: schwacher Satz oder Test

20. `AnhaengigeVerfahren379.altesRechtInAnhaengigemVerfahren:135` und `IndustrieanlagenAnlage3.chemieErfasst:604`: toter Parameter `_art`.
21. Mehrere Funktionen geben nur eine Eingabe zurück oder sagen für jede Eingabe dasselbe (u. a. `wappenVor1973`, `alteHandelsberechtigung`, `wechselstubeAlsBewilligung`, `befristungWeg`, `sprengmittelAnlageGenehmigt`, `alteAuflagenAufrecht`, `medizinproduktehandelBisherig`, `bereichEinschraenken`, `entschaedigungWeiterZahlen`); ihre Sätze haben keinen rechtlichen Gehalt. Richtig: die Voraussetzung der Stelle (Altberechtigung, Stichtag) als Eingabe.
22. `Fragen/Gewerbe` (`frage_fluessiggas_schwelle`, `frage_alte_werkstatt_genehmigung`): Die Sätze beweisen nicht alles, was die Antwort sagt (Zusammenrechnung; Auflagen und spätere Änderung). Richtig: je eine Konjunktion dazu.

### Klasse 4: Prosa

23. `frage_neuer_paechter`: Laien verwechseln das mit dem Verpachten von Räumen oder Betrieb. Die Antwort sollte sagen: gemeint ist der gewerberechtliche Pächter nach dem früheren § 40; Räume oder Betrieb dürfen Sie verpachten, die pachtende Person braucht dann eine eigene Gewerbeberechtigung. (Der zweite Halbsatz folgt nicht aus § 376; dafür eine Stelle nennen.)
24. `frage_alte_werkstatt_genehmigung`: Die Frage nennt die Voraussetzungen (stand am 1. August 1974, damals genehmigungsfrei) nicht. Richtig: in die Frage aufnehmen.
25. `frage_meistertitel_alte_pruefung`: „vor 2020“ ist enger als „vor dem BGBl. I Nr. 65/2020“; Prüfungen aus 2020 vor dem Inkrafttreten erfasst die Frage nicht. Nach § 21 Abs 5 haben ohnehin alle mit Meisterprüfung das Recht; das gehört in die Antwort.
26. `Altberufe376.hilfstaetigkeitWeiter:418`, Doc: Die Begutachtung steht nicht allein Baumeistern zu (auch Baugewerbetreibenden, eingeschränkt auf Erdbau). Richtig: beide nennen.

## Werkzeuge

* `stellen.py --streng` (10 Module): 289/289 Absätze, 635/635 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py --nur-fehler`: 0 Fehler, 0 Hinweise; 3 Zitate nicht prüfbar.
* `zitate_gate.py`: 1501 Fehlzitate gesamt (Bestand 1581), keines in den Paketdateien.
* `kernlogik.py`: 1421 Bool-Vorgaben (Bestand 1421), 0 harte Verstöße, 7 Warnungen, die genannten Beispiele außerhalb des Pakets.
* `doppelte-saetze.py`, `spannung-namen.py`: keine Ausgabe.
* Mutation nicht gelaufen; Zahlen des Paketberichts (1163 gültig, 1141 getötet, 22 überlebt, 101 ungültig) ungeprüft.

## Satz für Satz

### § 376, alle Ziffern (geltende Fassung)

| Z | Stand im Modell |
|---|---|
| 1 | ausgewiesen (Frist) |
| 2 | Abs 1 ausgewiesen; Abs 2 Satz 1 `paragraph93Abs5ErsterSatzAusgenommen`, Satz 2 ausgewiesen |
| 3 | Abs 1 `wandergewerbeWeiter`, 2 `befristungWeg`, 3 `urkundeMitfuehren`, 4 `hilfsmittelBewilligung`/`lichtbildAufUrkunde`, 5 `altstoffVeraeussern`, 6–7 `sinngemaesseBestimmung`, 8 `wanderbehoerde`, 9 `wanderHoechststrafe` |
| 4 | Abs 1 `einstufung`, 2 `umfang`, 3 `befaehigungNeuesGewerbe`, 4 `alteHandelsberechtigung` |
| 4a, 5, 5a | `wechselstubeAlsBewilligung`, `paragraph9Abs3Ausgesetzt`, `alteParagraphen10und85Anwenden` |
| 6 | `paragraph18Abs1Z7` (Befund 14) |
| 7, 8, 9 | `befaehigungFuerHandwerk`, `verbundeneLeistungen`, `befaehigungOhneRegel` |
| 9a | `bestehendePacht`, `neuerPaechter`; Satz 4 ausgewiesen |
| 9b | ausgewiesen |
| 10 | `wappenVor1973` |
| 11 | Abs 1 `altGenehmigteAnlage`, Abs 2 `altErrichteteAnlage`; Abfallwirtschaftskonzept ausgewiesen |
| 12, 13, 14, 14a | `handwerkAusAltberechtigung`, `baumeisterversicherungNachtrag`, `fahrradmechanikerDarf`, `beraterArbeitsvermittlung` |
| 14b | `alteKonzessionAlsGenehmigung`, `rechte111Abs4Z4` |
| 14c | ausgewiesen |
| 14d | Satz 1 ausgewiesen, Satz 2 `medizinproduktehandelBisherig` |
| 15, 15a | `antiquitaetenBefaehigung`, `pressefotografie` (Abs 1–2 entfallen), `textilreinigerArbeiten` |
| 16 | `viehschneider…`, `viehschnittHygiene` |
| 16a | `versicherungsFolge` |
| 17 | ausgewiesen („Entfall 1997 eingetreten“) |
| 17a | `kreditvermittlerForm`, `umbenennung`, `alterNachweisGilt`, `haftpflichtUndRegister`, `sonstigesRechtFortsetzung`; Abs 6 Satz 2, 7, 9, 10 bei den Ziffern 17a/18 ausgewiesen |
| 18 | Abs 1 Satz 2 ausgewiesen (Frist 15. Jänner 2005); Abs 2–4 `alterNachweisGilt`; `haftpflichtUndRegister`, `tippgeberDarf`, `nebengewerbe…`, `wahlPflicht`, `erklaerungEinheitlich`, `formenNachErklaerung`, `nachweisNachAbs14`; Abs 9, 10 ausgewiesen |
| 19, 19a, 20, 20a | `paragraph183Abs2Anwendbar`, `altvorschriftAufAndereFeuerwaffen`, `alteWaffenbuecher`, `altwaffeInVerkehr` |
| 22 | `altplaner1957`, `befreiungVonErlernung`, `baumeisterZusatzarbeit`, `altplanerStrafeSchilling` |
| 23 | Abs 2 `maurermeisterBefaehigung`; Abs 1 FEHLT (Befund 12) |
| 24, 25, 26 | `altesZimmermeisterGesetz`, `zimmermeisterUnterLeitung`, `alteMaurerAusmauerung` |
| 27 | `hilfstaetigkeitWeiter`, `bestaetigungenBereithaltenBis` |
| 28 | `alteKehrkonzession` bis `gesellschaftsGeschaeftsfuehrer`; FEHLT: Abs 3 Satz 3, Abs 8 Satz 2 (Befunde 10, 11); Abs 4 Satz 2 ausgewiesen |
| 30, 31, 32a | `reisebueroTeilberechtigung`, `eingeschraenkteAnmeldung`/`zusatzrechtReisekonzession`, `elektroUnterstufe` |
| 34 | `raumdurchgasung` |
| 34c | `ausgleichsvermittler…`, `buecherAufbewahrenBis`, `schuldnerAnsprache`, `parteienvertretung`, `vertreterHinweis`; Abs 2 FEHLT (Befund 13) |
| 39 | `auffangStrafe` |
| 41 | `aufMaerktenFeilhalten`, `marktverbotHoechststrafe` |
| 42 | ausgewiesen |
| 44 | `alteZusatzbefugnis` |
| 47 | `alteParagraphenAufrecht`, `alteArbeitsvorschriftStrafe`, `paragraph372Abs1Anwendbar` |
| 48 | `sprengmittelAnlageGenehmigt` bis `grundbuchVeranlassen` |
| 49, 50, 51 | `pyrotechnikAlt`, `gastgartenGenehmigungsumfangGewahrt`, `alteGastgartenVerordnung` |
| 52, 53 | `integrierterBetriebWeiter` (Satz 3 ausgewiesen), `nachsichtAlsFeststellung` |
| 54–58 | `altverfahren2013`, `anpassungAnBvt`, `ausgangszustandsBericht`, `bvtJahresfristEnde`, `altePruefbescheinigung`, `altverfahren356b` |
| 59 | `personenbetreuungsOrganisation`, `eintragungUndVerstaendigung` |
| 60, 61 | `alsParagraph359bVerordnung` |
| 62 | `qualifikationAusBeleg` |
| 63–66 | `altverordnungGilt` (Befund 15) |
| 67, 68, 69 | ausgewiesen |
| 70, 71 | `pruefFristBeginn`, `meisterRechte` |
| 72 (zweimal) | `alteLegitimationGilt` (Befund 9); `neueAnmeldungsregeln` |
| 73 | ausgewiesen; steht im Modul zu § 74 |

Z 21, 27a, 28a, 29, 32, 33, 33a, 34a, 34b, 35–38, 40, 43, 45 entfallen; Z 46 vom VfGH aufgehoben.

### Weitere Paragraphen

* **§ 375 Abs 1:** Satz 1 `altvorschrift`; Z 1–2, 7–9, 11–12, 25, 27, 34, 37, 39, 40–44, 54, 59, 62, 70–73 als Katalog ausgewiesen; Z 69 `gewerbepolizeiVerordnung`, Z 74 `befaehigungsVerordnung`, Schlussteil `altschaedlingsvorschrift`; übrige Ziffern entfallen. Die Ausnahmen innerhalb von Z 1, 25, 34, 62 sind nicht gerechnet (Katalog). Abs 2 ausgewiesen, Abs 3 `strafbestimmungenAnwendbar`, Abs 4 `alteGewoWeiter`.
* **§ 377:** Abs 8 `alte377Ausuebung`, Abs 10 `alte377Hoechststrafe`; Abs 1–7, 9 ausgewiesen.
* **§ 378:** `fortbetriebVerlag`.
* **§ 379:** Abs 1–4, 6, 7 `altesRechtInAnhaengigemVerfahren`; 5 `neueP356Und359bAnzuwenden`; 8, 9 `teilgewerbeUeberleitung`; 10–12 `bezeichnungOhnePlanung`, `richtigstellungImGisa`.
* **§ 380:** `alterVerweis`, `gewoAufAlteAngelegenheit`.
* **§ 381:** ausgewiesen; als Vollzugsklausel genügt das.
* **§ 382:** gerechnet Abs 13, 25, 26, 46, 73, 94, 113; offen: Abs 8, 10, 80, 81, 100 (Befunde 16, 17); der Rest Inkrafttreten.
* **Übergangsartikel:** Art 3 Abs 2–4 und Art 79 Abs 2 gerechnet; Art 3 Abs 1, 5, 6 und Art 79 Abs 1 ausgewiesen; Art 1, 5, 25 Umsetzungshinweise.

### Wortvergleich

| Funktion / Gruppe | Stelle | Ergebnis |
|---|---|---|
| `anrufung` bis `drittlandMeldung` | § 373i3 | stimmt |
| `vorwarnpflicht` bis `nachUeberpruefung` | § 373j | stimmt |
| `zustaendigEingang`, `zustaendigAusgang`, `zustellwirkung`, `unterstuetzung` | §§ 373k, 373l | stimmt |
| `Weitergeltung375` ohne `altschaedlingsvorschrift` | §§ 375, 380 | stimmt |
| `altschaedlingsvorschrift` | § 375 Abs 1 | Abweichung (8) |
| `Altberechtigungen376` ohne `paragraph18Abs1Z7` | §§ 376–379 | stimmt |
| `paragraph18Abs1Z7` | § 376 Z 6 | Ergebnistyp (14) |
| `Vermittler376` ohne die folgenden | § 376 Z 2, 17a, 18 | stimmt |
| `tippgeberDarf`, `formenNachErklaerung` | Z 18 Abs 8, 13 | Abweichung (5, 6) |
| `Altanlagen376` | Z 11, 14b, 48–58, 60, 61, 70 | stimmt |
| `Altberufe376` ohne die folgenden | § 376 | stimmt |
| `altstoffVeraeussern`, `kehrgebietHoechststrafe`, `wanderHoechststrafe`, `eintrittInAltgesellschaft`, `schuldnerAnsprache`, `alteArbeitsvorschriftStrafe` | § 376 | Abweichung (2–4, 7) |
| `Neuregelungen376` ohne die folgenden | § 376 | stimmt |
| `alteLegitimationGilt`, `altverordnungGilt` | Z 72, 63–66 | Abweichung (9, 15) |
| `AnhaengigeVerfahren379` | § 379, § 382, Art 3, 79 | gerechnete Regeln stimmen |
| `schwelle` und Sonderfunktionen | Anl 3 | Werte stimmen; Abweichungen (1, 19) |
| `teil1`, `teil2`, `zaehltMit`, `additionErreicht` | Anl 5 | stimmt; Anmerkung 6 Satz 2 (18) |

### Rechenprobe (von Hand)

| Modul | Beispiel | Ergebnis |
|---|---|---|
| Vorwarnung373j | Entscheidung Mo 15. 6. 2026, Information am 18. 6. / 19. 6. | rechtzeitig / nicht |
| Weitergeltung375 | Schädlingsbekämpfung, kein Arbeitnehmerschutz, nicht neu geregelt | gilt (ohne Vorbehalt, Befund 8) |
| Altberechtigungen376 | neue Pacht 31. 7. / 1. 8. 2002 | zulässig / nicht |
| Vermittler376 | Nebengewerbe, Anteil genau 20 % / darüber | zulässig / nicht |
| Altanlagen376 | BVT-Frist ab 12. 7. 2013 | 12. 7. 2014 |
| Altberufe376 | letzte Eintragung 2019 | aufbewahren bis 31. 12. 2026 |
| Neuregelungen376 | Legitimation für Handlungsreisende bis 31. 12. 2024, gefragt 1. 1. 2025 | ungültig |
| AnhaengigeVerfahren379 | Verhalten abgeschlossen, Verfolgungshandlung gesetzt | § 371c nicht anzuwenden |
| Anlage 3 | 5 % tierisch: Schwelle 187,5 t/d; 187 501 kg | erfasst |
| Anlage 5 | 3 t H1 (0,6), 4 t P2 (0,4), 50 t E1 (0,5) | keine Klasse, da je Gruppe unter 1 |

### Zusatzfragen

1. Listen siehe oben.
2. Die Begründungen „Frist abgelaufen“ (Z 1, 2 Abs 1, 9b, 14c, 14d Satz 1, 42, 67; Z 18 Abs 1 Satz 2, Abs 9) sind vertretbar; die Stellen ordnen für heute keine Folge an. Anders beim Erlöschen in Z 28 (Befund 10). § 381 genügt als Rahmen. Anlage 7 und 8 werden in §§ 365r, 365s zitiert und sind als Faktorenlisten dort richtig als Katalog geführt; Anlage 4 ist über § 77a verwiesen, Anlage 6 und 9 sind Kriterien bzw. Lehrstoff. Vorschlag: Rahmen genügt, keine Einzelfunktionen.
3. Die Aussage zu neuen Pächtern seit 1. August 2002 stimmt; zur Verwechslung Befund 23.
4. Stichtag und Folge entsprechen Z 11 Abs 2 und VwGH 97/04/0136, 94/04/0189 (ebenso 97/04/0050): maßgeblich ist der 1. August 1974, nicht die Errichtung; schon nach der GewO 1859 genehmigungspflichtige, nie genehmigte Anlagen sind nicht erfasst; §§ 79 und 81 gelten sinngemäß. Keine erfundene Beweislast. Kein Widerspruch zum Modul zu § 74 (dort nur Z 73).
5. `meisterRechte` deckt „vor BGBl. I Nr. 65/2020“ und den Verlust der Handwerkseigenschaft ab; `Meisterpruefung20.meisterBezeichnung` gibt dasselbe Recht allen mit Meisterprüfung. Kein Widerspruch. Frage: Befund 25.
6. Keine doppelte Modellierung in den Modulen zu §§ 136, 136e, 137b gefunden (dort kein § 376). Mängel: Befunde 5, 6.
7. Die Fehlerseite stimmt Zeile für Zeile: BGBl. I Nr. 150/2024 Z 10 ordnet die Neubezeichnung an (bisherige 38–92 als 43–97, 93–96 als 99–102, 98–110 als 104–116), Verweise passt die Novelle dort nicht an. Die gemeinten Absätze 77, 84, 85, 90, 96, 103, 104 nennen die jeweiligen Bestimmungen bzw. deren frühere Nummer (Abs 96 nennt Z 68). Keine Überschneidung mit der Seite zu Z 73. Fassungsanfänge nur in Stichproben (Reisebüro 1. Oktober 2018 zu Abs 100; §§ 373j–l 18. Jänner 2016 zu Abs 84): kein Fehler.
8. Anlage 3: Schwellen samt „mindestens“/„mehr als“ und „und/oder“ stimmen; von Hand unter anderem 1.1, 2.2, 2.6, 3.5, 5.1, 5.2, 5.4, 6.4b3, 6.6, 6.9. „Tagesmittel“ ist Eingabe. Die Spannung zu 3.5 führt eine gültige Art. Anlage 5: Teil 1 und alle 48 Einträge des Teils 2 stimmen mit dem RIS; Teil 1 und 2 decken sich mit Anhang I der Richtlinie 2012/18/EU (beim Durchlesen keine Abweichung der Schwellen). 2-Prozent-Regel stimmt. Mängel: Befunde 1, 18, 19.
9. § 373j: drei Tage mit `.offen` bei Wochenendverschiebung ist ehrlich (§ 33 AVG oder VO 1182/71 bleibt offen). Zuständigkeit und Zustellwirkung stimmen. Fragen: kurz, „Sie“, klare Antwort zuerst; Mängel 22–25. Die eigenen Ergebnistypen reichen dort, wo sie verwendet werden; `nichtGeregelt` mischt offen und nein (Befund 15). Rechtsprechung zu §§ 373i3–373l, 374, 375, 378, 380 (VwGH, Rechtssätze): je 0 Treffer. Module der Pakete 1–9 zu denselben Fragen: außer § 21 Abs 5 keine gefunden (Stichprobe). Paket 10 nicht gelesen. Die 15 Funktionen ohne gültige Mutanten wurden nicht einzeln nachgetestet.
10. Siehe Rechenprobe.
11. Siehe 2 und Befunde 10–13, 16–18.
12. Befunde 9, 14, 15, 20, 21.
13. Schlüssel ohne Rechnung: Befunde 11–13 (Z 28 Abs 8, Z 23 Abs 1, Z 34c Abs 2).
14. Rechtssätze zu § 376 (12 Treffer) und § 379 (2) gelesen: kein Treffer ändert ein Ergebnis über die Befunde hinaus. Die Einordnungen in den Modulen passen zum Text: VwGH 97/04/0136, 94/04/0189, 95/04/0164, Ra 2026/04/0008 (Nebenbemerkung zu Z 14b Abs 1), Ra 2016/11/0063, 97/04/0010, 99/13/0229, 2005/03/0211, Ra 2023/04/0018 (Zitat wörtlich), 95/04/0217 („Kein RS“). Ra 2014/04/0014: der zitierte Halbsatz steht sinngemäß im Entscheidungstext unter II.1.
15. Vor den Fassungsanfängen antworten die Funktionen nicht; Übergangsrecht ändert dort kein Ergebnis, soweit geprüft.
16. Werkzeuge siehe oben. Grenzfälle fehlen zu Befunden 1–3 und 19. Jeder Modulkopf hat verständliche Befunde.

## Eigene Mutanten

Keine (laut Auftrag nicht erlaubt).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Kein Bau, keine Mutation, kein Gate.
* Wortvergleich der unauffälligen Funktionen ist oben nur je Gruppe festgehalten, nicht je Funktion.
* Anlagen 1, 4, 6, 7, 8, 9 nicht im Volltext.
* Entscheidungstexte außer Ra 2014/04/0014 nicht gelesen; § 382-Rechtssätze nicht erneut abgefragt.
* Richtlinie 2012/18/EU: nur Anhang I Teil 1 und 2 durchgelesen, die Anmerkungen nur auszugsweise.

## Ergebnis

Klasse 1: 9 · Klasse 2: 10 · Klasse 3: 3 · Klasse 4: 4. Urteil: **nicht reif**. Die einzelnen Korrekturen sind klein, aber neun davon ändern Rechtsergebnisse.

## Erledigung

Alle 26 Befunde am Normtext geprüft; alle tragen. Zu jedem:

1. `seitAnlage3` hält die Ausnahme für Forschung, Entwicklung und Erprobung an einer Stelle; alle Sonderfunktionen nehmen die Eingabe (Satz `versuchsanlage_nie_erfasst`).
2. `schuldnerAnsprache`: ‚nachweislich bekannt‘ gilt für Antrag und Gläubigerzahl.
3. `eintrittInAltgesellschaft` verlangt die persönliche Haftung; Ergebnis `Rauchfangfolge`.
4. `altstoffVeraeussern`, `kehrgebietHoechststrafe`, `wanderHoechststrafe` nehmen die Altberechtigung; ohne sie ‚nicht geregelt‘.
5. `formenNachErklaerung` nimmt die Ausgangslage; bei nur einer bestimmten Form ‚nicht geregelt‘.
6. `tippgeberDarf` nimmt als Wertung, ob die Handlung dem Vermittler vorbehalten ist.
7. `alteArbeitsvorschriftStrafe` nimmt die Neuregelung als Wertung (`Strafstand`).
8. `altschaedlingsvorschrift` wendet den Vorbehalt an; ebenso `gewerbepolizeiVerordnung`.
9. `alteLegitimationGilt`, `paragraph183Abs2Anwendbar`, `auflassungsRecht`, `altvertragsRecht` sagen für den Rest ‚aus dieser Stelle nicht‘ bzw. ‚nicht geregelt‘.
10. Erlöschen wird gerechnet (`altgesellschaftErloschen`, `juristischePersonBerechtigung`) und geht der Entziehung vor; `organmitgliedEntziehung` ist gestrichen, Abs 4 Satz 1 ausgewiesen.
11. `ausuebung104` rechnet Abs 8 Satz 2.
12. `altesMeistergesetz1893` rechnet die Weiteranwendung der §§ 3 und 4; der Inhalt steht nicht im RIS und ist ausgewiesen. `altesZimmermeisterGesetz` ist darin aufgegangen.
13. `buchfuehrung` mit den Angaben des Abs 2.
14. `paragraph18Abs1Z7` ergibt ‚anwendbar‘ oder ‚nicht anwendbar‘.
15. Eigene Ergebnistypen für `altverordnungGilt`, `alterFreierWortlaut` und `vermittlungsregelnFuerNebengewerbe`; `alteParagraphenAufrecht` mit ‚offen‘.
16. `reiseleistungMitAlteintrag` und `alteintragInGisaUebernehmen` mit `Reisebuero126.beginnReiseleistung`.
17. `altverfahren2000` (Abs 8) und `alteVerordnungGiltAls` (Abs 10, 80, 81).
18. `schwellenDerGruppe` und `postenDesStoffs` liefern die niedrigste Schwelle je Gruppe.
19. Die Gesamtkapazität der Z 5.6 wird summiert.
20. Die toten Parameter `_art` sind weg, samt `Verfahrensart` und `Chemie`.
21. Die Funktionen nehmen die Voraussetzung der Stelle als Eingabe. Unverändert bleiben `viehschneiderNeueBerechtigung` und `ausgleichsvermittlerNeu`: ‚Neue Berechtigungen dürfen nicht mehr begründet werden‘ hat keine Voraussetzung.
22. bis 25. Die vier Fragen sind neu gefasst; die Sätze beweisen Zusammenrechnung, Auflagen, Änderung, die eigene Anmeldung und das Recht zur Bezeichnung.
26. Der Kommentar zu `hilfstaetigkeitWeiter` nennt Baumeister und Baugewerbetreibende.

Mutation der geänderten und neuen Definitionen: 279 gültig, 273 getötet, 6 überlebt (nur vertauschte Argumente), siehe Paketbericht.

Offen: Kein Gate, kein Vollbau. Der Inhalt der §§ 3 und 4 RGBl. Nr. 193/1893 ist nicht gelesen. Ob eine alte Personengesellschaft nach fünf Jahren nur natürliche Komplementäre hatte, ist Eingabe.
