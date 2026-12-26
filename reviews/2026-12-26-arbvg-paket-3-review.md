# Review ArbVG Paket 3 (§§ 83 bis 131), Branch `arbvg-3`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Zweiter Leser, 26. Dezember 2026. Nur gelesen; nichts gebaut, kein Gate, keine Mutation. Zeilennummern beziehen sich auf den Branchstand.

## Frage 0

- `stand/`: nichts verloren (die einzige entfernte Zeile bekam nur ein Komma). Alle in den acht Modulköpfen und in der Fragen-Datei genannten NOR-Nummern stehen in der stand-Datei.
- `@key` an einer Funktion, die genau diese Regel rechnet: **nein**, siehe K3-2 und K3-3.

## K1: falsches Rechtsergebnis

**K1-1 `ArbVG/Organzustaendigkeit113.lean:176` `konzernZustaendig .aufsichtsrat110`**
Sobald eine Konzernvertretung besteht, ist jede Mitwirkung im Aufsichtsrat ihre Sache. § 113 Abs 5 Z 1: „Entsendung von Arbeitnehmervertretern in den Aufsichtsrat gemäß § 110 Abs. 6b“, also nur in den Aufsichtsrat des herrschenden Unternehmens. Gegenbeispiel: Tochter mit eigenem Aufsichtsrat und Zentralbetriebsrat; nach Abs 4 Z 1 entsendet der Zentralbetriebsrat, das Modell sagt Konzernvertretung.
Vorschlag: Eingabe ‚Aufsichtsrat des herrschenden Unternehmens in einem Konzern nach § 110 Abs 6, 6a‘, sonst Abs 4 bzw. 2.

**K1-2 `Organzustaendigkeit113.lean:176`, `:206` geplante Betriebsstätte**
§ 113 Abs 5 Z 4: „…eines Unternehmens im Konzern, für das noch kein anderes Organ der Arbeitnehmerschaft zuständig ist“. § 113 Abs 4 Z 3: „für die noch kein Betriebsrat zuständig ist“. Beide Voraussetzungen fehlen. Mit Konzernvertretung und Zentralbetriebsrat sagt das Modell Konzernvertretung, richtig wäre der Zentralbetriebsrat.
Vorschlag: je eine Eingabe.

**K1-3 `Organzustaendigkeit113.lean:326` `erweiterteFreistellung`**
§ 119 Abs 1 Satz 2: „§§ 117 Abs. 2 und 4 sowie 118 Abs. 3 und 4 sind sinngemäß anzuwenden.“ § 117 Abs 2: Bei getrennten Betriebsräten gelten die Zahlen „für die betreffenden Arbeitnehmergruppen“. Gegenbeispiel: 150 Arbeiter und 100 Angestellte mit getrennten Betriebsräten, Eingabe 250 ergibt `true`; keine Gruppe hat mehr als 200. Die Begründung „Verweis“ bei `p119/abs1/satz2` trägt nicht.

**K1-4 `Aufsichtsratsentsendung110.lean:257` `konzernTeilnahme` (Feld `beherrschtErfasst`)**
§ 110 Abs 6 nennt als beherrschte Gesellschaften Z 1 bis 6, auch „5. Europäische Gesellschaften, 6. Europäische Genossenschaften“. „(Z 1 bis 4)“ begrenzt nur, wessen Betriebsräte teilnehmen. Das Feld ist als ‚Art der Z 1 bis 4‘ beschrieben, also ergibt eine Mutter, die nur eine SE beherrscht, `nein`. Die Vermerke zu `p110/abs6/z5` und `z6` verweisen selbst auf dieses Feld.
Vorschlag: Feld auf Z 1 bis 6; die Belegschaft der Töchter davon trennen.

**K1-5 `Aufsichtsratsentsendung110.lean:201` `quoteMindest`, frühere Daten**
§ 272 Abs 32: §§ 110 Abs 1, 2a bis 2d … „gelten für die Entsendungen von Arbeitnehmervertretern durch Organe der Arbeitnehmerschaft, deren Wahl nach dem 31. Dezember 2017 erfolgt.“ Das Modell gibt 30 Prozent für jedes Datum: `quoteMindest ⟨2015,1,1⟩ ⟨true,500,30⟩ 5 = 2`, richtig 0.
Vorschlag: Wahltag des entsendenden Organs als Eingabe, davor 0.

**K1-6 `Jugendvertretung124.lean:200` `wahlvorstandZulaessig`**
§ 126 Abs 3 Satz 2: ohne Betriebsrat „drei wahlberechtigten oder wählbaren Arbeitnehmern; in diesem Falle können auch Vorstandsmitglieder oder Angestellte einer zuständigen freiwilligen Berufsvereinigung … in den Wahlvorstand berufen werden“; Satz 3: mindestens zwei Arbeitnehmer des Betriebes. Zwei Arbeitnehmer und ein Gewerkschaftsangestellter sind zulässig, das Modell verlangt `berechtigte == 3`. `arbvg_jvr_einzeln` hält `wahlvorstandZulaessig true 2 0 2 = false` fest.
Vorschlag: dritte Person als Eingabe.

**K1-7 `Jugendvertretung124.lean:212` `waehlbarJvr`**
§ 126 Abs 7 Satz 1 erklärt „§§ 51, 53 Abs. 2, 3, 5 und 6“ für sinngemäß anwendbar. § 53 Abs 5: In neuerrichteten Betrieben und Saisonbetrieben sind auch Arbeitnehmer wählbar, die noch nicht sechs Monate beschäftigt sind. § 53 Abs 3: Angehörige des Betriebsinhabers und Heimarbeiter sind nicht wählbar. Beides fehlt: neuer Betrieb, 20 Jahre, drei Monate beschäftigt ergibt `false` (richtig: wählbar); Sohn des Inhabers ergibt `true`.
Vorschlag: beide Eingaben; `p126/abs7/satz1` nicht als bloßen Verweis führen.

**K1-8 `SozialeMitwirkung94.lean:213` `auflosungUnwirksam`**
Ohne gerichtliche Geltendmachung ist das Ergebnis immer `nein` („die Vereinbarung ist wirksam“), auch wenn die drei Monate noch laufen. § 104a Abs 2: „Eine gerichtliche Geltendmachung hat innerhalb von drei Monaten nach Ablauf der Frist gemäß Abs. 1 zu erfolgen.“ Wer in der ersten Woche schriftlich widerspricht und noch nicht geklagt hat, bekommt heute ‚wirksam‘. Ebenso `nein`, wenn nur eine Klage innerhalb der Woche vorliegt (schriftliche Geltendmachung `none`); ob die zugestellte Klage genügt, sagt der Text nicht.
Vorschlag: Stichtag als Eingabe, bei offener Frist `offen`; Klage binnen einer Woche `offen`.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

**K2-1 `SozialeMitwirkung94.lean:164` `disziplinar`**: § 102 Satz 2 „nur zulässig, wenn“ nennt notwendige Bedingungen; das Modell gibt `some ja`. Vorschlag: `offen`, solange die sonstige Rechtmäßigkeit nicht Eingabe ist (vgl. RS0029832, gerichtliche Nachprüfung).

**K2-2 `Organzustaendigkeit113.lean:276` `konzernDarfAusueben`**: § 114 Abs 3 „nur ausüben, wenn“; zwei Organe ergeben `true`, ohne dass die Übertragungen wirksam sein müssen (Abs 4, Verständigung).

**K2-3 `Konzernvertretung88a.lean:165` `kvTeilnehmer`**: § 88a Abs 10 sagt nur, dass „aus den Teilkonzernen die in diesen errichteten Konzernvertretungen“ teilnehmen. Für einen Teilkonzern ohne Konzernvertretung schweigt der Satz; `false` ist ein Umkehrschluss. Vorschlag: `offen`.

**K2-4 `site/befunde.md:75` und `Aufsichtsratsentsendung110.lean:49` ‚Zwei Geschlechterquoten‘**: Das authentische BGBl I 25/2026, Art 3 Z 3, ordnet an: „Im nunmehrigen § 110 Abs. 2b wird die Wortfolge ‚In börsennotierten Unternnehmen sowie in Unternehmen‘ durch die Wortfolge ‚In nicht börsennotierten Unternehmen‘ ersetzt.“ Die Absicht ist eindeutig: 30 Prozent nach Abs 2b nur für nicht börsennotierte. Die Anordnung scheitert laut RIS wohl daran, dass der alte Text ‚börsenotierten Unternehmen‘ lautet (Folgerung). Befund und ‚Widerspruch zwischen Absätzen‘ verschweigen das und klingen, als wolle das Gesetz beides. Die Zahlen ändern sich im Ergebnis nicht (die 40-Prozent-Zahl liegt ab drei Sitzen nie unter der 30-Prozent-Zahl; bis 40 Sitze nachgerechnet).
Vorschlag: Befund neu fassen (Redaktionsfehler, BGBl zitieren) oder streichen.

## K3: fehlende Prüfung

**K3-1 Voraussetzungen fehlen**
- § 110 Abs 1 Satz 1 „aus dem Kreise der Betriebsratsmitglieder, denen das aktive Wahlrecht zum Betriebsrat zusteht“: nirgends gerechnet.
- § 110 Abs 6/6a (`:257`, `:266`): Rechtsform des herrschenden Unternehmens nicht geprüft; herrschendes Unternehmen ohne Betriebsrat mit bloßer Anteilsverwaltung ergibt `ja` (6a nicht gerechnet).
- `aufschiebendeWirkung` (`Wirtschaftseinspruch111.lean:116`): weder Einspruchsrecht (mehr als 200) noch Rechtzeitigkeit; im Betrieb mit 100 Leuten `true`.
- `sperreNachP104a` (`:191`): kein Betriebsrat als Voraussetzung (§ 104a Abs 1 „mit dem Betriebsrat“); Tage vor dem Verlangen gelten als gesperrt.
- § 89 Z 3 Satz 4: behördliche Verfahren nur, wenn Interessen der Arbeitnehmerschaft berührt werden; `pflichtenBei` zieht immer bei.

**K3-2 `@key` ohne Rechnung**
`p92a/abs1/satz1`, `z1`, `z3` (an `arbeitsschutzUnverzueglich`, rechnet nur Abs 2 Z 5); `p89/z2/satz2` (Auflegen, Aushang); `p110/abs1/satz1` (Kreis der Wählbaren); `p110/abs6a/satz1`; `p95/abs1/satz1` (Teilnahmerecht an `schlichtungBeiUneinigkeit`); `p104/abs1/satz1` (Mitteilung und Beratung an `befoerderung`); `p130/abs2/satz2` (Dauer der Hemmung); `p124/abs2/z3` (Verweis § 124 Abs 7 auf § 49 Abs 2 Satz 1: Anwesenheit der Hälfte, nicht gerechnet).

**K3-3 Nur Eingabe oder Konstante, trotzdem `@key`**
`freizeit`, `werkwohnungBeratung`, `ausbildungsMitwirkungRecht`, `besichtigungZulaessig`, `arbeitsschutzUnverzueglich`, `versammlungKannEntheben`, `jvrMandatErlischtDurchBr`, `einwilligungNoetig`, `zbrSachaufwandTraeger`, `jvrDauerJahre`, `teilnahmeAnBrSitzung`. Als Wiedergabe ausweisen.
Umgekehrt als ‚nicht modelliert‘ geführt, aber gerechnet: `p110/abs5/z1, z2, z3, z5`, `p113/abs2/z2`.

**K3-4 Unmögliche Eingaben**: `kvVorsitzGewaehlt 10 20 30 5 = true`; `kapitalMehrheit` mit mehr Ja als Mitgliedern; `zbrPrueferGewaehlt` mit mehr Stimmen als abgegeben; `nachrueckerAnspruch` mit offener länger als gesamter Dauer.

**K3-5 Fristen nicht gerechnet oder stiller Endtag**: § 112 Abs 1 (zwei Wochen, dann eine Woche) fehlt ganz; `ankuendigungSpaetestens` (`:307`) liefert einen bestimmten Tag, obwohl der Kopf die Verschiebung ‚offen‘ nennt; Frühjahr 2020 (§ 170 Abs 1: Tätigkeitsdauer; COVID-Fristenregeln bei § 104a und § 88b) kommt nicht vor, Paket 2 behandelt das.

## K4: Text

1. `SozialeMitwirkung94.lean:48`: 9ObA56/23k betraf eine **Entlassung**, nicht eine Kündigung. Offen blieb, ob § 104a nach ausgesprochener Entlassung greift (Rn 3.2, 11). Der OGH sagt auch: Selbst bei Unwirksamkeit fiele die Rücknahme der Entlassung mit weg.
2. `Jugendvertretung124.lean:301`: ‚halb so viel wie Betriebsräte vor der Erhöhung‘ ist falsch (zwei Wochen gegen drei).
3. `Aufsichtsratsentsendung110.lean:77`: `quoteAlt` gibt es nicht (`gerundet30`).
4. Frage Jugendvertrauensrat (`Fragen/…:82`): zwei Fragen, ein ‚Ja‘. Auf ‚brauchen Minderjährige die Erlaubnis?‘ muss die Antwort ‚Nein‘ lauten. Vorschlag: teilen. Nach K1-7 auch die Ausschlüsse nennen.
5. Frage Stilllegung (`:65`): Die Frist von drei Tagen ab Kenntnis fehlt (falsche Entwarnung). Vorschlag: „Er muss den Einspruch binnen drei Tagen ab Kenntnis erheben.“
6. Frage Sitze (`:57`): ‚Ja‘ gilt nur, wenn es einen Betriebsrat gibt; entsandt werden nur Betriebsratsmitglieder mit aktivem Wahlrecht. Beides fehlt.
7. Frage Bildungsfreistellung (`:74`): ‚bis zu‘ drei Wochen und drei Arbeitstage, nur für anerkannte Schulungen (§ 118 Abs 3).
8. Frage Disziplin (`:48`): Ergänzen, dass eine bloße Verwarnung ohne Nachteil keine Disziplinarmaßnahme sein muss (RS0129120: Einzelfall).
9. `site/befunde.md`, ‚Einvernehmliche Auflösung‘: ‚binnen einer Woche‘ und ‚binnen drei Monaten‘ brauchen ‚nach Ablauf der zwei Arbeitstage‘; ‚das muss er … geltend machen‘ ist unklar.
10. `AllgemeineBefugnisse89.lean` § 93: RS0114761 betrifft die Zurechnung zum Betriebsratsfonds (Sterbekasse). Dass § 93 Einrichtungen auch für Ehemalige erlaubt, ist eine Folgerung und sollte so heißen.
11. Kopf und Bericht ‚VwGH und VfGH nicht abgefragt‘: Es gibt Treffer, u. a. VwGH 86/01/0170 (§ 118 Abs 1 und 3), 82/01/0014 (§ 118 Abs 2), 1844/77 (§ 89 Z 4, § 115 Abs 4), VfGH G215/01 (§§ 110, 113 Abs 4 Z 1). OGH zu § 102 außerdem RS0101813, RS0129120.

## Wortvergleich

| Funktion | Stelle | Urteil |
|---|---|---|
| `zbrVerweisGilt`, `zbrAusschussZulaessig` | § 83 | stimmt |
| `zbrBarauslagenTraeger`, `zbrMittelZulaessig` | §§ 84 Abs 2, 85 Abs 1, 86 | stimmt |
| `zbrUmlageZulaessig`, `zbrHoechstsatzProzent`, `zbrAbfuehrung` | §§ 85, 134a Abs 3 | stimmt |
| `zbrFondsAufzuloesen`, `zbrAnteil`, `zbrFondsVerweisGilt` | § 87 | stimmt |
| `zbrPrueferWaehlbar`, `…Gewaehlt`, `…DauerJahre` | § 88 | stimmt (K3-4) |
| `kvVoraussetzungen`, `kvZustimmungReicht` | § 88a Abs 1 | stimmt: beide Schwellen kumulativ |
| `kvErrichtet` | § 88a Abs 2 | stimmt (Feststellung als Voraussetzung ist Lesart) |
| `kvDelegierte`, `kvEntsendung`, `kvNachAenderung` | § 88a Abs 6, 7 | stimmt |
| `kvTeilnehmer` | § 88a Abs 10 | Abweichung K2-3 |
| `kvVorsitzGewaehlt`, `kvEinberufenPflicht`, `kvZweiDrittel`, `kvBeendet`, `kvKlageEnde`, `kvMitgliedschaftErloschen`, `kvVorbereitungSpaetestens`, `kvDauerJahre` | § 88b | stimmt (K3-4, K3-5) |
| `einsichtRecht`, `ueberwachungsGegenstand` | § 89 | stimmt |
| `pflichtenBei` | § 89 Z 3 | Abweichung K3-1 |
| `anhoerungPflicht`, `bestellungUnwirksam`, `delegierungWirksam`, `frauenfoerderungBeratungspflicht` | §§ 90, 92a, 92b | stimmt |
| `schlichtungBeiUneinigkeit`, `anfechtungSchulung`, `anfechtungWohlfahrt` | §§ 94, 95 | stimmt (Vierwochenfrist nur Eingabe) |
| `leistungsentgeltZustimmungNoetig`, `befoerderung` | §§ 100, 104 | stimmt |
| `disziplinar` | § 102 | Abweichung K2-1 |
| `sperreNachP104a` | § 104a Abs 1 | Abweichung K3-1 |
| `schriftlichBis`, `gerichtlichBis` | § 104a Abs 2 | stimmt |
| `auflosungUnwirksam` | § 104a | Abweichung K1-8 |
| `anzahlVertreter`, `entsendendesOrgan`, `kapitalMehrheit`, `beschlussWirksam`, `mandatEndet`, `ausschussVertreter`, `rechtsformErfasst` | § 110 Abs 1, 3 bis 5 | stimmt (GmbH nur mit Aufsichtsrat, K4-6) |
| `nominierungsRecht`, `vertreterHerrschend` | § 110 Abs 2, 6 | stimmt als ausgewiesene Lesart (d’Hondt) |
| `gerundet30`, `quote30Anwendbar`, `anzahl40`, `neueFassung`, `sitzBleibtFrei` | § 110 Abs 2a bis 2d, § 272 Abs 42 | stimmt |
| `quoteMindest` | § 110, § 272 Abs 32 | Abweichung K1-5 |
| `konzernTeilnahme` | § 110 Abs 6 | Abweichung K1-4, K3-1 |
| `einspruchGroesse`, `massnahmeFaehig`, `einspruchBis`, `einigungBis`, `antragBis`, `schiedsspruchZulaessig`, `giltAlsBetriebsvereinbarung` | § 111 | stimmt |
| `aufschiebendeWirkung` | § 111 Abs 2 | Abweichung K3-1 (28 Tage: Lesart) |
| `wirtschaftskommissionRecht`, `gutachtenZuErstatten` | § 112 | stimmt, Fristen fehlen |
| `baZustaendig`, `zbrZustaendig` (ohne Betriebsstätten) | § 113 Abs 2 bis 4 | stimmt |
| `konzernZustaendig` | § 113 Abs 5 | Abweichung K1-1, K1-2 |
| `uebertragungWirksam`, `uebertragungAnKonzern`, `widerrufZulaessig` | § 114 | stimmt |
| `konzernDarfAusueben` | § 114 Abs 3 | Abweichung K2-2 |
| `hoechstArbeitstage`, `…Ausnahme`, `freistellungBezahlt`, `anspruchTrotzErweiterter`, `nachrueckerAnspruch`, `urlaubsentgeltAnteil`, `dienstzeit` | §§ 118, 119 | stimmt |
| `erweiterteFreistellung` | § 119 Abs 1 | Abweichung K1-3 |
| `istJugendlich`, `gehoertZurJugendversammlung`, `stimmberechtigt`, `einberufungsBerechtigt`, `jvrZahl`, `getrennteWahl` | §§ 123 bis 125 | stimmt (5/11/31/51, je 100, ab 1 000 je 500 angefangene als Lesart) |
| `wahlberechtigt`, `mandatAbzuerkennen`, `geschaeftsfuehrungNachBr`, `brauchtEinvernehmen`, `antragAdressat` | §§ 126 bis 129 | stimmt |
| `wahlvorstandZulaessig`, `waehlbarJvr` | § 126 | Abweichung K1-6, K1-7 |
| `zusatzEntlassungsgruende`, `bagFristGehemmt`, `jvrBildungsfreistellungTage`, `anfechtungsGrundJvr` | § 130 | stimmt (Dauer der Hemmung fehlt) |

## Antworten zu den Einzelfragen

- **§ 110 sonst:** Drittelparität samt ungerader Zahl, Ausschüsse, Rechtsformen, ‚höchstens halb so viele‘, 49-Prozent-Deckel, Rundung und Stichtag 31. 12. 2026 stimmen. Verhältnis h zu c ist als Lesart ausgewiesen. Gegen `GmbHG/Aufsichtsrat29` (Gesamt- oder Trennerfüllung) habe ich keinen Widerspruch gesehen.
- **§§ 111, 112 und §§ 132, 133:** Kein falscher Satz; der Kopf nennt die Ausnahmen als nicht gerechnet.
- **Doppelungen:** `istJugendlich` ist an `ArbVG.Betriebsrat` gebunden; sonst keine widersprechende Doppelung gefunden (nur per Suche).

## Fristen

| Frist | Art | im Modell |
|---|---|---|
| § 88b Abs 5 Z 5, ein Monat | Handlung (Klage) | gerechnet, §§ 32, 33 AVG |
| § 88b Abs 7, drei Monate vor Ablauf | rückwärts | gerechnet ohne Verschiebung, ausgewiesen |
| § 104a Abs 1, zwei Arbeitstage | Zeitablauf | Eingabe |
| § 104a Abs 2, eine Woche und drei Monate | Handlung | gerechnet (K1-8) |
| § 111 Abs 1, 3 | Handlung | gerechnet |
| § 111 Abs 2, vier Wochen | Zeitablauf | 28 Tage, Lesart |
| § 112 Abs 1 | Handlung | fehlt |
| §§ 94 Abs 8, 95 Abs 3, vier Wochen | Handlung | Eingabe, Beginn im Text nicht genannt |
| § 110 Abs 2 Satz 6, drei Monate | Zeitablauf | Eingabe |
| § 118 Abs 4, vier Wochen vorher | rückwärts | 28 Tage (K3-5) |

Paket 2 rechnet ebenso nach § 169 mit §§ 32, 33 AVG; der Unterschied liegt nur beim Frühjahr 2020.

## Fragen und Befunde (Laien)

| Text | Urteil |
|---|---|
| Personalakt, Gehaltslisten | stimmt |
| Auflösung mit Betriebsrat | stimmt |
| Disziplin | richtig, Ergänzung K4-8 |
| Sitze im Aufsichtsrat | K4-6 |
| Stilllegung | K4-5 |
| Bildungsfreistellung | K4-7 |
| Jugendvertrauensrat | K4-4 |
| Befund Personalakt | stimmt |
| Befund Geschlechterquoten | K2-4 |
| Befund Auflösung | K4-9 |

## Zitate und Rechtsprechung

- `tools/zitate.py` ohne `--offline` für alle acht Module: OK.
- Wortlaut am RIS gelesen: RS0121278, RS0102111, RS0035156, RS0114761, RS0121160, RS0051198, RS0127819, 9ObA56/23k, 9ObA137/14h. 9ObA137/14h trägt die Einordnung.
- Die Einordnungen der übrigen Rechtssätze habe ich nur teilweise am RIS nachgelesen (RS0129697, RS0132546, RS0117802, RS0051109, RS0113032, RS0051344, RS0051311: passen).
- ‚Nichts gefunden‘ bestätigt: OGH keine Rechtssätze zu §§ 104, 104a, 111, 119.

## Werkzeuge

`stellen.py --streng` (ArbVG): 146/146 Absätze, 393/393 Sätze, 0 Fehler. `hinweise.py`: 0 Fehler. `zitate.py --offline`: OK (2 Dokumente ohne Text). `zitate_gate.py`: nur Bestand. `check_sources.sh --ohne-tests`: OK. `kernlogik.py`: 0 harte Verstöße. `doppelte-saetze.py`: ohne Ausgabe. `site/build.py`: Diff fügt nur einen Eintrag hinzu.

## Nicht geprüft

- Kein Build, keine Mutation; Mutationszahlen und `lake build` des Autors nicht nachvollzogen. `site/build.py` nicht ausgeführt.
- Die zuvor offenen neun Rechtssätze (RS0051078, RS0051077, RS0051098, RS0051087, RS0029832, RS0051117, RS0018047, RS0051165, RS0053043) sind gegen den Datensatz gelesen: Geschäftszahl, Datum und ECLI stimmen mit den Modulköpfen, soweit dort angegeben; kein neuer Befund.
- §§ 88a ff: keine eigene Judikatursuche. Vorfassungen (§§ 88, 88b, 118, 126) nicht im Wortlaut gelesen; AktG § 86 Abs 9 nicht gelesen.
- OLG-Rechtsprechung zu § 104a nur angerissen (9Ra36/25t).
- Judikatur: rund 43 Suchabfragen, mit den Volltextabrufen deutlich mehr als die vorgesehenen 30.
