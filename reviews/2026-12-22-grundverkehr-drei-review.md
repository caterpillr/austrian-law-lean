# Review PR #1258: Grundverkehr Salzburg, Steiermark, Vorarlberg (Stand 14ce98dd)

**Urteil: nicht so mergen.** Zwei Ergebnisse sind falsch, davon steht eines als Vorwurf an den Gesetzgeber auf der Webseite. K1: 2, K2: 3, K3: 3, K4: 5.

Normtexte: RIS, Fassung 22. 12. 2026 (zum Vergleich S.GVG zum 31. 8. 2025 und StGVG zum 26. 7. 2023).

## Befunde

### K1: falsches Rechtsergebnis

**1. StGVG: ‚Die Ausnahme bis 3 000 m² kann bei der Verpachtung nie greifen‘ ist am Wortlaut nicht haltbar.**
`AustrianLawLean/StmkGVG/Genehmigung.lean:48-51, 151-152, 188-190, 284-307`; `site/befunde.md:575`; PR-Text.
§ 5 Abs 2: „Bei der Bestimmung des Ausmaßes des Grundstückes (Abs. 1 Z 4) sind allenfalls mehrere, im räumlichen Zusammenhang stehende Pachtverträge zu berücksichtigen.“
§ 6 Abs 1: „Eine Genehmigung ist nicht erforderlich, wenn das Rechtsgeschäft land- und forstwirtschaftliche Grundstücke betrifft, die … 7. ein Gesamtausmaß von 3.000 m² nicht überschreiten. Bei der Feststellung des Gesamtausmaßes sind unmittelbar an dieses Grundstück angrenzende, in den letzten 7 Jahren von derselben Käuferin/vom selben Käufer erworbene Grundstücke miteinzubeziehen.“
Die Zusammenrechnung des § 5 Abs 2 gilt ausdrücklich nur für Abs 1 Z 4. Z 7 misst die Grundstücke, die ‚das Rechtsgeschäft‘ betrifft, plus angrenzende Käufe. VwGH 26. 2. 2026, Ra 2024/11/0100 (Rechtssatz L02): »Der Beurteilung der Genehmigungspflicht ist nach dem Wortlaut der §§ 5 Abs. 1 und 6 Abs. 1 Stmk GVG "das Rechtsgeschäft" zu Grunde zu legen.«
Gegenbeispiel: ein Pachtvertrag über 2 500 m² für 25 Jahre, der mit anderen Pachtverträgen im räumlichen Zusammenhang auf 2,05 ha kommt. Z 4 mit Abs 2 erfüllt, Z 7 dem Wortlaut nach auch. Das Modell füllt ein einziges Feld `flaecheM2` mit der Summe, verwendet es auch für Z 7 und sagt `some ja`.
Vorschlag: zwei Felder (Fläche dieses Rechtsgeschäfts; Ausmaß samt zusammenhängenden Verträgen), Z 7 nur aus dem ersten. Befund in Modulkopf, `site/befunde.md`, Modultabelle und PR-Text streichen; `verpachtung_pflicht_im_geltungsbereich` anpassen. Ob Z 7 bei Teilverträgen greift, höchstens als offene Frage nennen.

**2. VGVG § 6 Abs 1 lit a: Die ‚offen gelassene‘ Lesart hat der VwGH entschieden.**
`AustrianLawLean/VGVG/Genehmigung.lean:77-78, 268-274, 429-431`.
„… oder, soweit ein solches nicht in Frage kommt, er der Erhaltung und Schaffung eines wirtschaftlich gesunden, mittleren und kleinen landwirtschaftlichen Grundbesitzes nicht widerspricht“.
VwGH 25. 11. 2005, 2005/02/0211 (bekräftigt 31. 3. 2006, 2006/02/0060), zur selben Stelle: »für den Fall, dass - etwa bei Rechtserwerben zu anderen Zwecken als der Landwirtschaft - ein solches allgemeines Interesse nicht in Frage kommt, wird jedoch eine 'Widerspruchslösung' normiert«. ‚Ein solches‘ ist also das allgemeine Interesse; der zweite Teil ersetzt den ganzen ersten. Die Rechtssätze zitieren ‚land- und forstwirtschaftlichen Grundbesitzes‘ (Fassung der Entscheidung), der Satzbau ist gleich. Die Ausschlussgründe des Abs 2 wirken nach derselben Judikatur auch dann.
Das Modell gibt für `beispiel_litA_abhaengig` `offen`, richtig ist `ja`; die erste Lesart (Interesse am Bauernstand bleibt nötig) entfällt.
Vorschlag: nur die zweite Formel rechnen, `beispiel_litA_abhaengig` auf `ja`, Rechtssatz zitieren, `litA_ohne_ausnahme_einig` umbenennen; `kommtNichtInFrage` als ‚ein solches allgemeines Interesse kommt nicht in Frage‘ beschreiben. Der Befund `:59-60` (‚Betrieb mit Wohnsitz in Frage kommt‘) ist mitzuändern.

### K2: unehrlicher Typ, Widerspruch

**3. StGVG Antragsfrist: § 33 AVG ist halb angewendet, halb offen.**
`StmkGVG/Genehmigung.lean:70-72, 266-270`.
§ 7 Abs 1: „hat die Genehmigung binnen einem Monat ab Vertragsabschluss bei der Grundverkehrsbehörde zu beantragen“.
Der Docstring sagt fest, bei Postversand zähle der Aufgabetag (§ 33 Abs 3 AVG), lässt aber offen, ob § 33 Abs 2 AVG verschiebt. Beide Absätze hängen an derselben Vorfrage (gilt § 33 AVG für diese Frist?). Adressat ist eine Behörde, die Handlung ein Antrag.
Vorschlag: entweder beide anwenden (Verschiebung fest, mit Begründung), oder auch den Postlauf als Lesart kennzeichnen und ihn offen rechnen.

**4. VGVG `voraussetzung6` sagt `nein`, wo das Gesetz keine Abwägung zulässt.**
`VGVG/Genehmigung.lean:64-65, 276-288`.
§ 6 Abs 1 lit c zweiter Halbsatz: „erfolgt der Rechtserwerb durch das Land, eine Gemeinde, … im Hinblick auf einen der genannten Zwecke, der innerhalb von sieben Jahren realisiert werden soll, bedarf es keiner Interessensabwägung.“
Gemeinde, Wohnbau binnen sieben Jahren, `bisherigeNutzungUeberwiegt := ja`: Ergebnis `nein`. Dass das im Docstring steht, macht das `nein` nicht richtig.
Vorschlag: Eingabe `bodenpolitikBinnen7Jahren : Wertung := offen`, die die Abwägung abschaltet; dann entfällt der Warnsatz.

**5. VGVG `auslaender8` sagt `some ja`, wo die Genehmigung zu versagen sein kann.**
`VGVG/Genehmigung.lean:97, 290-299`.
§ 8 Abs 1 lit b: „… eine Erklärung gemäß § 15a Abs. 1 beiliegt; der § 15a Abs. 1 und 2, 4 zweiter und dritter Satz, 5 und 6 gilt sinngemäß“. § 15a Abs 4 dritter Satz: „Die Bestätigung ist auch zu versagen, wenn der Rechtserwerber bereits Eigentümer oder sonst Berechtigter … an unbebauten Baugrundstücken … in einem fünf ha übersteigenden Ausmaß ist oder durch den Erwerb wird“ (Ausnahmen in Abs 5).
Ein Ausländer mit 6 ha unbebautem Bauland und beigelegter Erklärung bekommt `some ja`.
Vorschlag: `erklaerungBeigelegt : Bool` durch eine Wertung ersetzen, die Richtigkeit und Fünf-ha-Grenze samt Abs 5 umfasst, oder beides einzeln eingeben.

### K3: fehlende Prüfung

**6. ‚Keine Entscheidung gefunden‘ stimmt nicht.**
Modulköpfe `SbgGVG:22-26`, `StmkGVG:39-44`, `VGVG:49-52`; `stand/judikatur-allgemein.json`; PR-Text.
Die Einträge in `stand/` und die Modulköpfe nennen Bezeichnungen wie ‚Grundverkehrsgesetz (Salzburg)‘ oder ‚Grundverkehr‘, nicht die RIS-Kurztitel. Mit ‚GVG Stmk 1993‘, ‚GVG Vlbg 2004‘, ‚GVG Slbg 2023‘ gibt es Treffer, siehe Antwort 6. Vorschlag: neu abfragen, Ra 2024/11/0100 und 2005/02/0211 einarbeiten, die Einträge in `stand/` berichtigen.

**7. Kein Unionsrechts-Vorbehalt beim land- und forstwirtschaftlichen Verkehr.**
Alle drei Module, am dringlichsten `VGVG/Genehmigung.lean` (`litA`).
EuGH 23. 9. 2003, C-452/01 (Ospelt) betrifft gerade Vorarlberg und die Selbstbewirtschaftung als Voraussetzung (Kapitalverkehr). VwGH und VfGH legen § 6 Abs 1 lit a deshalb so aus, dass die Selbstbewirtschaftung nicht allein entscheidet (2005/02/0211, RS X02 und X03). Im Modul kommt Ospelt nicht vor; die anderen beiden nennen ebenfalls keinen Vorbehalt. Den Volltext des EuGH-Urteils habe ich nicht gelesen.

**8. StGVG § 8a Abs 3 ordnet die Versagung an, das Modell gibt `none`.**
`StmkGVG/Genehmigung.lean:85-86, 256-264`.
„Erfolgt mit der Mitteilung der Nachweis, dass sie/er zum Rechtserwerb in der Lage ist, hat die Grundverkehrsbehörde dem Rechtsgeschäft durch die Nichtlandwirtin/den Nichtlandwirt die Genehmigung zu versagen.“
Ausgewiesen, aber mit einer Eingabe leicht modellierbar (nicht im Fall des § 8 Abs 4, § 8a Abs 1a; nicht im Verfahren nach § 9). `none` heißt sonst ‚nicht geregelt‘.

### K4: Text

**9. StGVG unbefristete Pacht: Die Vorgeschichte fehlt.** `:69, 130-133`. Bis zur Novelle LGBl. Nr. 79/2023 lautete § 5 Abs 1 Z 4: „… und die Pachtdauer mehr als 20 Jahre beträgt oder der Pachtvertrag auf unbestimmte Zeit abgeschlossen wird“. Der zweite Teil wurde gestrichen. `offen` ist vertretbar, die Streichung gehört aber dazu (Materialien nicht gelesen).

**10. Übergangsrecht: Die alten Fassungen weichen stark ab, der Kopf sagt das nicht.** `SbgGVG:74-77`, `StmkGVG:94-96`. S.GVG §§ 7 bis 9 lauteten bis 31. 8. 2025 wesentlich anders (§ 8 ohne lit a/b, § 9 ohne Abs 2 in dieser Form, § 7 Abs 2 mit anderen Ausnahmen); § 73 enthält dafür keine Übergangsregel. Vor der Stmk-Novelle 79/2023 verlangte § 8 Abs 1 keine Landwirteigenschaft, und nach § 58f gilt das alte Recht für anhängige Verfahren weiter. Vorschlag: je ein Satz mit Stichtag im Kopf und in den Fragen.

**11. `frage_stmk_pacht_grenze`: Annahme zu § 5 Abs 2 fehlt.** `Fragen/GrundverkehrDrei.lean:51-55`. Ein ‚Nein‘ bei genau 2 ha gilt nur ohne weitere Pachtverträge im räumlichen Zusammenhang.

**12. Satznamen nicht projektweit eindeutig** (AGENTS.md): `alle_vollstaendig` (auch `Grundlagen/Abgabenarten`), `ausschluss_gdw` (auch `UGB/SchifferKrankenfuersorge`), `fuenf_jahre_grenze` (auch `SHGG/Bezugsberechtigung`), `frage_sbg_flaeche` (auch `Fragen/WohnbaufoerderungVier`).

**13. Doppelter Baustein.** `SbgGVG/Genehmigung.lean:220-243`: `einer` samt `einer_ja_gdw` wiederholt `oderListe` aus `Grundlagen/Pflichtschablone.lean:133` (mit Satz `oderListe_eq`).

## Antworten

**1. Salzburg.** Pflicht: § 7 Abs 1 Z 1, 2, 4 richtig; Z 3, 3a, 5 nicht modelliert und nicht eingebbar. Flächengrenze ‚mehr als 0,5 ha‘ und Gebäude richtig; die Ausnahme für Wege-, Leitungs- und Schiabfahrtsrechte richtig nur bei sonstigen Nutzungsrechten. Von § 7 Abs 2 ist nur Z 1 lit a ein Bool; lit b bis e und Z 2 bis 17 sind eine gemeinsame Wertung (ausgewiesen, ehrlich; praktisch wichtig wäre Z 4, Pacht an Landwirte). Wirkung: Hemmung der vollen Wirksamkeit richtig. § 9 Abs 1: alle zwölf Gründe vorhanden; nicht überwindbar Z 1 lit d, lit e, Z 7, das stimmt mit Abs 2; Überwiegen je Grund stimmt. Z 8: die offene Flächenlesart ist grammatisch vertretbar. Systematisch spricht lit b (‚mit einer Fläche von mehr als 0,1 ha‘ auch bei Forst) eher für den Bezug auf beide Gruppen; `offen` ist trotzdem in Ordnung, eine Entscheidung dazu habe ich nicht gefunden. § 8 Abs 1 als (lit a oder lit b) und kein Versagungsgrund: richtig. Fristen: §§ 7 bis 9 haben keine Antragsfrist. § 10 (15 Jahre Bewirtschaftung) und § 32 (Kundmachung vier Wochen, Angebot nach Abs 3) sind nicht modelliert und ausgewiesen.

**2. Steiermark.** Schwellen: > 20 000 m², > 20 Jahre, ≤ 3 000 m², ≥ 20 000 m² und > 1/3, ≥ 10 Jahre stimmen, mit Beispielen beidseits. Antragsfrist: Befund 3. § 10 geht vor § 8: richtig (‚jedenfalls‘). Befund ‚3 000 m² greift nie‘: nicht haltbar (Befund 1). Befund ‚Nichtlandwirt nur ohne Interessenten oder Pachtfall‘: nach § 8 richtig; § 8a Abs 3 passt dazu; die Einschränkung auf §§ 9 und 11 steht auf der Webseite. § 9 ändert Ergebnisse: Genehmigung ohne § 8 und ohne Interessentenverfahren (Bauland, Gewerbe, Gesamtbetrieb), also auch für Nichtlandwirte trotz Interessenten; das Modell gibt dort `none`, ausgewiesen. § 8a Abs 3: Befund 8. Familienausnahme: ‚übertragen‘ für die Verpachtung zu verneinen, ist als Lesart gekennzeichnet.

**3. Vorarlberg.** § 4, § 7 Abs 1 lit a bis f, § 9 Abs 1 lit a, b, l stimmen; Grenzen 300 m² und fünf Jahre beidseits. § 3 ist eine Wertung (EU, EWR, Kapitalverkehr nur bei Ansässigkeit in EU oder EWR, Staatsverträge einschließlich Schweiz; Drittstaaten sonst nicht gleichgestellt); § 8 Abs 2 richtig als ‚nicht anzuwenden‘. Pfandrecht: offen vertretbar, Rechtsprechung dazu nicht gefunden. lit a: Befund 2. § 5 ändert kein gerechnetes Ergebnis, sperrt aber die Genehmigung vor der Bekanntmachung, und Abs 5 bestimmt, wann der Vorrang nach § 6 Abs 2 lit g entstehen kann. § 6a betrifft Baugrundstücke, ändert bei §§ 4 bis 7 nichts, wirkt über § 8 Abs 1 lit b (Befund 5). § 9 Abs 2: als Annahme ‚unter Lebenden‘ richtig ausgewiesen.

**4. Übergangsrecht und Geltung.** Kein Modul hat einen Stichtag; alle rechnen heutiges Recht und sagen das nur im Kopf.

| Land | Norm | Ereignis | Stichtag | davor / am Stichtag |
|---|---|---|---|---|
| Sbg | §§ 71, 72 Abs 2 Z 1 | öffentlich beurkundetes Rechtsgeschäft | 1. 3. 2023 | 28. 2.: GVG 2001 / 1. 3.: S.GVG 2023 |
| Sbg | § 72 Abs 2 Z 2 bis 4 | Versteigerungsedikt, Erbfall, anhängiges Verfahren | 1. 3. 2023 | alt / neu |
| Sbg | § 73 (LGBl 75/2025) | §§ 7 bis 9 neu gefasst | 1. 9. 2025 | keine Übergangsregel zu §§ 7 bis 9 |
| Stmk | §§ 58 Abs 2, 59 Abs 2 | Vertragsabschluss | 1. 1. 1994 | 31. 12. 1993: alt / neu |
| Stmk | §§ 58a, 58b | Vertragsabschluss, anhängige Verfahren | Inkrafttreten 44/2009, 81/2010 | davor alt |
| Stmk | §§ 58d, 58e | anhängige Verfahren, Edikt, Erbfall | Inkrafttreten 155/2014, 47/2015 | davor alt |
| Stmk | § 58f | anhängige Verfahren | 27. 7. 2023 (§ 60 Abs 14 laut Ra 2024/11/0100) | am 27. 7. anhängig: alt |
| Vbg | § 33 Abs 1 | genehmigungsfreies Rechtsgeschäft | 1. 1. 1994 | davor: VGVG nicht anwendbar |
| Vbg | § 33 Abs 2 | eingeleitetes, in erster Instanz erledigtes Verfahren | 1. 6. 2004 | davor: alt |
| Vbg | § 34 Abs 2 | Erklärungspflicht Bauland | Inkrafttreten 5/2019 | davor keine Neufassung |
| Vbg | § 36 Abs 4 | begonnene Bekanntmachung | 1. 7. 2022 | davor: alt |

Dokumentnummern und Hashes: für die 4, 8 und 9 Normen in `stand/` gegen das RIS geprüft, nichts geändert. Alle drei Gesetze stehen in geltender Fassung im RIS. Die Zitate der Modulköpfe habe ich im Normtext gefunden.

**5. Verhältnis zu den vorhandenen Modulen.** OÖ, Burgenland, NÖ und Kärnten haben je eigene `Art`, `Erwerb`/`Rechtsgeschaeft` und ein `Ergebnis` mit `frei`, `genehmigen`, `versagen`. Die neuen Module rechnen mit `Wertung` bzw. `Option Wertung`; kein gemeinsamer Baustein wird dort übergangen. Doppelt ist nur `einer` (Befund 13). ‚Zustimmung‘ (Salzburg) und ‚Genehmigung‘ folgen den Gesetzen. Ein Tiroler Modul gibt es nicht. Der Eintrag ‚vier Länder‘ und der neue ‚drei Länder‘ in `site/befunde.md` stehen nebeneinander, ohne Widerspruch. Unionsrecht: Befund 7.

**6. Rechtsprechung.**
- VwGH 26. 2. 2026, Ra 2024/11/0100 (StGVG): Pacht gegen Miete nach ABGB (L01); ‚das Rechtsgeschäft‘ als Ganzes bei § 5 und § 6 Abs 1 Z 7 (L02); zu § 9; § 58f. Ändert Befund 1.
- VwGH 2005/02/0211 und 2006/02/0060 (VGVG § 6 Abs 1 lit a): entscheidet die offene Lesart, Befund 2.
- VwGH 2001, 98/02/0379: Fruchtnießung am Anteilsrecht einer Agrargemeinschaft ist genehmigungspflichtig. VwGH 1999, 98/02/0303: verpachtete, nicht betrieblich genutzte Flächen und der Begriff des land- und forstwirtschaftlichen Grundstücks. Beide ändern kein Modellergebnis.
- LVwG Salzburg 2025 (405-1/1338, 405-1/1252): zu § 9 Abs 1 Z 1 lit c und d; im Modell Wertungen. Nur die Trefferliste gesehen.
- LVwG Vorarlberg: Entscheidungen zu § 6 und § 8 Abs 1 lit c. Nur die Trefferliste gesehen.
- OGH: keine Rechtssätze zu den drei Suchbegriffen ‚Grundverkehrsgesetz Salzburg/Steiermark/Vorarlberg‘. VfGH: nur Trefferlisten; nichts, was nach Titel und Normen eine offene Lesart der drei geltenden Gesetze entscheidet.

**7. Neun Fragen.** Verständlich, beginnen mit Ja, Nein oder Offen, Ergebnisse folgen aus den Sätzen. Die ‚Nein‘ nennen Paragraph und Voraussetzungen; Befund 11 ist die einzige gefährliche Verkürzung, die ich sehe. Bei den Salzburger Fragen ist die Staatsangehörigkeit genannt. Den Zweitwohnsitz- und Baugrundvorbehalt tragen nur die Modulköpfe; die Fragen beschränken sich auf Acker oder land- und forstwirtschaftliche Flächen.

**8. Stil und Typen.** `genehmigung = none` ist ehrlich, außer Befund 8. Stille `nein`/`ja`: Befunde 1, 4, 5. `auslaender8` nimmt `landForstlich` und `unbebautesBauland` zugleich an, obwohl § 2 Abs 1 das ausschließt („Keine land- und forstwirtschaftlichen Grundstücke im Sinne dieses Gesetzes sind Baugrundstücke“); abfangen oder als Aufzählung eingeben. Voreinstellungen nur `offen`. Entfaltungen sind ausgewiesen. Namen: Befund 12.

**9. Werkzeuge.** `test_gesetze.py`: 58 Tests OK, dazu drei HINWEISE ‚… hat noch keine Seite; nachholen mit `tools/gesetze_gliederung.py liste-land` und `abholen --fehlende`‘ (S.GVG 2023, GVG Stmk 1993, Vbg GVG); kein Fehler. `test_ris.py` 89 OK. `hash_gate.py` Exit 0. `stellen.py --streng` 0 Fehler, 0 Warnungen. `zitate.py --offline` OK, 21 Dokumente mangels Zwischenspeicher nicht geprüft. `hinweise.py` 0 Fehler. `kernlogik.py` 0 harte Verstöße, die gezeigten Warnungen nicht aus den neuen Modulen. `module_erzeugen.py --pruefen` OK. `THEMA_GESETZ`/`FRAGEN_GRUPPE`: `GrundverkehrDrei` ist in Gruppe 3 eingetragen; `stand/` enthält die drei Gesetze. Keine absoluten lokalen Pfade in den Berichten; `reviews/2026-12-20-…` nennt den Zwischenspeicher-Ordner relativ. `site/befunde.md` ist für Laien lesbar, der Steiermark-Satz muss geändert werden (Befund 1).

## Definitionen, die eine Mutation brauchen (nach den Korrekturen)

- `StmkGVG`: `kleinflaechenausnahme` (welches Flächenfeld, ≤ 3 000), `genehmigungspflichtTatbestand` (> 20 000), `Pachtdauer.mehrAls20Jahre`, `wesentlich`, `genehmigung` (Vorrang § 10), `antragsfrist`.
- `SbgGVG`: `Grund.ueberwindbar`, `schlaegtDurch`, `eintrittFlaeche`, `zustimmungspflichtTatbestand`.
- `VGVG`: `litA`, `grundVoraussetzung`, `auslaenderTatbestand`, `ausnahme9` (≤ 300, nur Eigentum), `auslaender8`.

## Nicht geprüft

- Kein Build, kein Gate, keine Mutation; alle Gegenbeispiele sind aus den Definitionen abgelesen.
- EuGH Ospelt, VfGH G 159/04 und die Gesetzesmaterialien nicht im Volltext.
- LVwG- und VfGH-Treffer überwiegend nur als Liste; OGH nur Rechtssätze mit drei Suchbegriffen.
- Inkrafttretenstage der Stmk-Novellen 44/2009, 81/2010, 155/2014, 47/2015 und der Vorarlberger 5/2019.
- StGVG §§ 12 bis 57 außer den genannten; S.GVG Baugrund- und Ausländerabschnitt nur auszugsweise; VGVG §§ 10 bis 32 außer §§ 15a und 27.
