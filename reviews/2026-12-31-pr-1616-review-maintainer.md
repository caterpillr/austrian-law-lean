# Review PR #1616 (Auslieferung, EStA-DG, Bgld. RPG, K-BQAG, Oö. BQAG, Wr. LAOG)

Stand 31. 12. 2026. Nur gelesen, nichts gebaut (kein Lean-Lauf, keine Mutation, kein Gate). Inoffiziell, keine Rechtsauskunft.

## Zahl je Klasse

| Klasse | Zahl | Befunde |
|---|---|---|
| K1 falsches Rechtsergebnis | 2 | 1, 2 |
| K2 unehrlicher Typ, Umkehrschluss, Widerspruch | 4 | 3 bis 6 |
| K3 fehlende Prüfung | 6 | 7 bis 12 |
| K4 Text | 4 | 13 bis 16 |

**Vor dem Merge beheben:** 1, 2, 3, 4, 7, 13.

## K1

### 1. ARHG: Island, Norwegen und Vereinigtes Königreich fehlen
`AustrianLawLean/ARHG/Auslieferung.lean`, `zulaessigkeit` und Felder `vorrangVertrag`, `ersuchenEUMitgliedstaat`.

INVÜG § 1: „Dieses Bundesgesetz regelt das Übergabeverfahren mit Island, Norwegen und dem Vereinigten Königreich …“. Das Modul `INVUEG.Uebergabe` auf main wendet das ARHG für diese Staaten nur bei Island und Norwegen für Taten vor dem 7. 8. 2002 an (§ 7 Abs 2). Das neue Modul kennt nur EU-Mitgliedstaat und „zwischenstaatlicher Vertrag“; Kopf und „Nicht modelliert“ nennen die drei Staaten nicht. Das Handelsabkommen mit dem Vereinigten Königreich ist ein Abkommen der Union, das Feld „zwischenstaatlicher Vertrag“ lädt nicht dazu ein, es zu bejahen.

Szenario: Ersuchen aus Norwegen (Tat 2025), Höchstmaß 12 Monate, `vorrangVertrag = false`: Ergebnis `unzulaessig` nach § 11 ARHG, obwohl das ARHG hier nicht anzuwenden ist. Ebenso `keinHindernisHier`/`unzulaessig` bei Abwesenheitsurteilen aus Island nach § 19a ARHG statt § 2 Abs 3 INVÜG (zwei Module, zwei Regeln für dieselbe Frage).

Vorschlag: Eingabe (oder Staat) „Island, Norwegen oder Vereinigtes Königreich“, dann `nichtGeregelt` (Ausnahme § 7 Abs 2 über `INVUEG.Uebergabe.anwendung`); im Kopf nennen.

### 2. EStA-DG § 15 Abs 2: jede Anklage vor einem inländischen Gericht wird „zurückgewiesen“
`AustrianLawLean/EStADG/Durchfuehrung.lean`, `anklageGrund (ruftInlandsgerichtAn : Bool)`.

Text: „Ruft die Anklageschrift **entgegen Art. 36 Abs. 3 EUStA-VO** ein Gericht im Inland an, hat das Oberlandesgericht die Anklageschrift zurückzuweisen.“

Die Eingabe und der Konstruktor („Die Anklage ruft ein Gericht im Inland an: das Oberlandesgericht weist sie zurück“) lassen „entgegen Art. 36 Abs. 3“ weg; nur der Docstring der Funktion nennt es. `true` für eine gewöhnliche, richtige Anklage ergibt `zurueckweisung`. Der Kopf („Der Grund gilt nur, wenn die Anklageschrift ein Gericht im Inland anruft“) ist damit unvollständig. Außerdem gibt die Funktion nur ihre Eingabe zurück (PAKET § 3).

Vorschlag: zwei Eingaben (ruft Inlandsgericht an; widerspricht Art. 36 Abs. 3 als `Wertung`) oder streichen und als nicht modelliert führen.

## K2

### 3. ARHG § 16 Abs 3 Satz 2: Z 1 und Z 2 zugleich ergibt `keinHindernisHier`
`Auslieferung.lean`, `gerichtsbarkeitHindernis`.

Text: „**Im Fall des Abs. 2 Z 2** ist eine Auslieferung überdies dann unzulässig, wenn zu besorgen ist, daß … erheblich schlechter gestellt wäre“. Der Code verlangt zusätzlich `nicht inlaendischStellvertretend`; das steht nicht im Text. Gerichtsbarkeit, Z 1, Z 2 und Schlechterstellung alle `ja` ergibt `keinHindernisHier`. Die Lesart „dann stützt sich die Auslieferung auf Z 1“ ist im Code entschieden (PAKET: offene Lesarten nicht im Code entscheiden).

Vorschlag: in diesem Fall `offen` (oder Wortlaut: unzulässig), mit Beispiel.

### 4. Frage zum Abwesenheitsurteil antwortet „Ja“ ohne Vorbehalt
`Fragen/Rechtshilfe.lean`, `frage_abwesenheit_ja`. Weder Frage noch Antwort sagen, dass kein EU-Staat, nicht Island, Norwegen oder das Vereinigte Königreich und kein vorrangiger Vertrag ersucht. Im Verhältnis zur EU und zu Island/Norwegen gelten andere Bestimmungen. Vorschlag: „ein Staat außerhalb der EU, mit dem kein Vertrag etwas anderes regelt (nicht Island, Norwegen, Vereinigtes Königreich)“.

### 5. Frage zu § 16 EStA-DG: falsche Bezugsgröße
`Fragen/Rechtshilfe.lean`, `frage_kosten_grenze`: „kosten die Ermittlungen … 100.000 Euro“. Text: „die Kosten der Durchführung **einer Ermittlungsmaßnahme**“. Mehrere Maßnahmen mit zusammen mehr als 100.000 Euro sind nicht erfasst. Vorschlag: Frage streichen (Behördenfrage) oder „eine einzelne Ermittlungsmaßnahme“.

### 6. `bedingungenNach6` sagt `ja`, wo § 6 Abs 4 verweigert
`KBQAG/Anerkennung.lean` und `OoeBQAG/Anerkennung.lean`. Die Funktion hat kein Niveau. Für lit a bei verlangtem lit e (Oö.: „ist … zu verweigern“) kann sie `ja` liefern, während `ausgleich` `verweigerung` liefert; in Kärnten (lit a bei lit c) `ja` gegen `offen`. Vorschlag: eine Gesamtfunktion, die beides verbindet, oder Ergebnis `offen`/umbenennen („Nachweis nach Abs 1, 2 erbracht“) mit Satz.

## K3

### 7. Stellen-Tags fehlen
* `ARHG/Auslieferung.lean`, `EStADG/Durchfuehrung.lean`, `WrLAOG/Geschaeftsfuehrung.lean`: **kein einziges** `@key` oder `@nicht-modelliert`. `tools/stellen.py` prüft diese Gesetze daher gar nicht (PAKET § 2: jede Stelle).
* `tools/stellen.py --streng` über die neuen Module: **54 Fehler**, alle in `BgldRPG` (§ 22b: 27, § 22d: 12, § 2a: 7, § 22h: 3, § 22i: 3, § 52: 2). PAKET § 7 verlangt 0 Warnungen. Ohne `--streng` 0 Fehler. Darunter Inhaltliches: § 22h Abs 4 Satz 3 („Bewilligungen … sind nur zulässig, wenn sie der Verordnung nach Abs. 7 nicht widersprechen“), § 22i Abs 4 Satz 3 („Die Bewilligung darf erst konsumiert werden, wenn die Sicherheitsleistung … vorliegt“), § 22b Abs 14 Schlussteil (Verlängerung, Unterbrechung).

### 8. ARHG § 20 Abs 3 ohne Eingabe
Text: „Die Bestimmungen der Abs. 1 und 2 sind auch auf Strafen … die den Erfordernissen des Art. 3 [EMRK] nicht entsprechen, sinngemäß anzuwenden.“ Eine drohende, Art. 3 widersprechende Strafe ergibt `keinHindernisHier`, sofern niemand `vollstreckungArt3` setzt. Der Hinweis „Ein solcher Fall ist nicht zu verwenden“ schützt nicht. Vorschlag: `Wertung art3StrafeDroht`, die höchstens `offen` erzeugt. Sonst wurde kein `keinHindernisHier` gefunden, das nur aus Nichtmodelliertem folgt, außer Befund 1.

### 9. Jährliche Erneuerung der Dienstleistungsanzeige
K-BQAG § 15 Abs 2 und Oö. BQAG § 14 Abs 2: „… ist die Anzeige einmal jährlich zu erneuern.“ `dienstleistungNachAnzeige` gibt für jeden späteren Tag, auch Jahre nach `anzeige`, `ja`. Die Annahme steht nur im Kopf. Kärnten straft das Ausüben entgegen § 15 (§ 20 lit a). Vorschlag: ab einem Jahr nach `anzeige` `offen`.

### 10. Bescheid ohne Zustelltag
Beide `dienstleistungNachAnzeige`: Nur `eignungspruefung` trägt den Tag der Zustellung. `ohneUeberpruefung`, `keineGefahr`, `ohneEignungspruefung` ergeben `ja` auch für Tage vor der Zustellung (§ 17 Abs 1 lit b, c K-BQAG: „nach Zustellung“).

### 11. Verweisfehler ohne Fehlerseite
* **K-BQAG § 20 lit e** nennt die „Informationspflicht gemäß § 13 Abs. 3“; § 13 hat nur Abs 1 und 2 (die Pflicht steht in Abs 2 letzter Satz). Echter Fehler, Fehlerseite anlegen. Die beiden anderen (§ 16 Abs 4 und 5) haben schon eine auf main (Issue #1559).
* **Wr. LAOG § 18 Abs 1** nennt für die Vertreter der Kollektivvertragsparteien und die Fachleute „§§ 12 Abs. 2 und 16 Abs. 4“. Die Kollektivvertragsparteien stehen in **§ 13 Abs 2** („Vertreterinnen oder Vertreter der jeweiligen Kollektivvertragsparteien beizuziehen“), § 12 Abs 2 handelt von der Anwältin/dem Anwalt. Echter Fehler, Fehlerseite.
* K-BQAG § 6 Abs 4 (lit c) gegen § 7 Abs 2 lit d: Prüfen, ob auch das eine Fehlerseite ist (Oö. nennt lit e).

### 12. Übersichtsseiten
Der PR legt keine Zeile an (5 Hinweise der Vorprüfung). Vorschläge:
1. Fristen: Entschädigungsantrag **binnen einem Jahr** nach Kundmachung des Flächenwidmungs- oder Bebauungsplans (§ 53 Abs 1 Bgld. RPG 2019, private Grundeigentümer). Das ist die wichtigste.
2. Meldepflichten: Dienstleistung in Kärnten vor Beginn schriftlich anzeigen, jährlich erneuern (§ 15 Abs 1, 2 K-BQAG; Strafe bis 2.000 Euro).
3. Meldepflichten: dasselbe für Oberösterreich (§ 14 Abs 1, 2 Oö. BQAG).
4. Fristen: Supermarkt-/Einkaufszentrumsbewilligung erlischt ohne Baubeginn in zwei, ohne Fertigstellung in fünf Jahren (§ 22b Abs 14 Bgld. RPG).
5. Die Behördenfrist (ein Monat Schweigen, § 17 Abs 1 lit a K-BQAG) nur, wenn die Seite solche Zeilen führt. Für die Auslieferung ist keine Privatfrist modelliert.

## K4

### 13. Befunde-Beitrag spricht über das Modell
`site/beitraege/befunde/APneu.md`, dritter Punkt: „… das Modell antwortet dort offen“ und „die Ausnahmen stehen im Modell“ (PAKET § 6: nie über das Projekt). Außerdem fünf Sätze statt zwei bis drei; „Schweigt die Behörde in der Frist, darf die Dienstleistung erbracht werden“ ohne Land.

### 14. Fragen
* `frage_staatsbuerger_nein`: Der EU-Vorbehalt steht nur als „Annahme“. Für Laien: „An einen EU-Staat kann eine Übergabe dennoch möglich sein.“
* `frage_krnt_schweigen`: Das Modell-`ja` setzt voraus, dass der Beruf Gesundheit oder Sicherheit berührt; die Frage sagt das nicht (sonst `offen` vor Fristablauf).
* `frage_krnt_beides`: „bei wesentlichen Unterschieden“ ergänzen um „die nicht durch Berufspraxis oder lebenslanges Lernen ausgeglichen sind“.
* Weg damit (nützen im Alltag niemandem): `frage_kosten_grenze`, `frage_zustimmung_ja`, `frage_wrlaog_gleichbehandlung_sechs`, `frage_wrlaog_vorschlag_frist`, `genau_fuenfhundert` (zudem „Supermarkt für überörtlichen Bedarf“ konstruiert). Behalten: Staatsbürger, Abwesenheit, Solar im Garten, Speicher, Bausperre, Kärnten/Oö. Anerkennung.

### 15. Zitat ohne Geschäftszahl
`Auslieferung.lean`, RS0087109: „(OGH 1992)“; richtig 12 Os 36/92 (7. 5. 1992). Inhalt stimmt.

### 16. `bewilligungMoeglich`
`BgldRPG/Bausperre.lean`: liefert nach Ablauf `ja`. Der Docstring sagt „§ 52 steht nicht entgegen“, der Name sagt mehr. Vorschlag: `bausperreStehtNichtEntgegen`. Die Hochwasser-Sperre (§ 33 Abs 6) ist nicht erfasst.

## Verhältnis zu anderem Recht

* **Völkerrecht:** Jeder Vorrang führt zu `nichtGeregelt`; kein `ja` aus Vertragsschweigen (RS0111531 passt). Die Vertragsliste auf main (`Gruppen.Rechtshilfevertraege`) ist nicht angebunden, unschädlich.
* **EABG (ab 1. 1. 2027):** Das Modul auf main regelt das Verfahren; die Widmung bleibt Landesrecht. Kein Widerspruch zu §§ 22d, 22h gefunden. §§ 62, 63 EABG nicht geprüft. Ein Satz im Kopf der Solar- und Speichermodule wäre nützlich.
* **LAG 2021:** Kein Widerspruch im Code erkennbar; das Bundesgesetz wurde nicht Paragraph für Paragraph dagegengehalten.
* **Verordnungen:** Eignungszonen (§§ 22d, 22h) und Einkaufsorte (§ 22b Abs 4) sind als Eingaben geführt und nicht gelesen. Wr. LAOG § 19 Abs 5, 6 Weitergeltung alter Verordnungen: im Kopf genannt.
* **stand/:** Keine `bekannt`-Einträge. Gleiche Gesetzesnummern wie Dateien anderer Länder (20000917: NÖ BuG, Stmk. EinfLG; 20000667: NÖ LVBG) sind RIS-üblich; die Schlüssel der Oö. BQAG nutzen `@LOO…`, außer `p26/abs4`, `p26/abs5` (ergänzen).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `verfolgungFestgestellt`, `vollstreckungFestgestellt`, `tatbestandHindernis` | ARHG § 11 | stimmt (>12, ≥4, Ermessen offen) |
| `zulaessigkeit`, `hindernisse` | §§ 1, 2, 3 Abs 1, 12, 15, 18, 21 | stimmt, außer Befund 1 |
| `gerichtsbarkeitHindernis` | § 16 | **Befund 3** |
| `politischHindernis` | § 14 | stimmt |
| §§ 17, 17a in `hindernisse` | §§ 17, 17a | stimmt |
| § 19 in `hindernisse` | § 19 | stimmt |
| `abwesenheitHindernis` | § 19a | stimmt (Lesart Zusicherung → offen) |
| `todesstrafeHindernis` | § 20 | Abs 1, 2 stimmt; Abs 3 **Befund 8** |
| § 22 in `hindernisse` | § 22 | stimmt |
| `zustimmung`, `aussergewoehnlichKosten`, `fassung11` | EStA-DG §§ 6, 16, 27 | stimmt (>100 000 €, darunter offen) |
| `anklageGrund` | § 15 Abs 2 | **Befund 2** |
| `wirksam`, `spaetestesEnde`, `antragRechtzeitig`, `unbilligeHaerte` | Bgld §§ 52, 53 | stimmt |
| `pruefeArt`, `ortskernlage(Klein)`, `erweiterungMaxDm2`, Abs 7, `hoechstflaecheDm2`, Fristen, `strafe` | §§ 22b, 22c | stimmt (80/500/300 m², 500 m, 1 300/1 100/800 m², 7 300 €) |
| `ohneZone`, `inZone`, `pruefe`, `eigenversorgung` | § 22d, § 56 Abs 12 | stimmt (35/200 m², 10 ha offen, 70 %) |
| `zulaessig`, `speicherEingestellt`, `sicherheitNoetig` | §§ 22h, 22i | stimmt (0,5 %, 25 MWh, >2 Jahre); § 22h Abs 4 Satz 3 fehlt (Befund 7) |
| `ausgleich`, `lehrgangDauerGewahrt`, `bescheinigungAlterGewahrt`, `erfahrungAnerkannt` | K-BQAG §§ 6, 7, 10, 11; Oö. §§ 6 bis 10 | stimmt |
| `bedingungenNach6` | § 6 Abs 1, 2 | Abs 1, 2 stimmt; **Befund 6** |
| `dienstleistungsberechtigt`, `dienstleistungNachAnzeige`, `berufsbezeichnung`, Vorwarnung, Strafe | K-BQAG §§ 14 bis 20; Oö. §§ 13 bis 16 | stimmt, außer 9, 10 |
| Beschlussfähigkeit, Mehrheit, Einberufung, Fristen | Wr. LAOG §§ 3, 4, 7, 9, 11, 16, 19 | stimmt (je 2 von 4; Gleichstand § 4 ohne Stichentscheid, § 16 Vorsitz; >1/2, >1/3; zwei Wochen; zwei Monate) |

Berufsanerkennung gegenüber den Modulen auf main: keine doppelte Rechnung gefunden (Fristen kommen aus den vorhandenen `Fristen`-Modulen, Gemeinsames aus `Berufsanerkennung.Anerkennung`). Tirol und andere Länder nicht verglichen.

## Stichprobe der mitgelieferten Reviews

Im Code vorhanden: offen bei genau 100.000 Euro; Feld `art3Strafe` entfernt; `zurVerfolgung` wählt den Tatbestand; Zustelltag bei der Eignungsprüfung; Eingaben der Vorwarnung; `strafe` mit `einkaufszentrum`; `Sperre.kundgemacht`; Vorsitzstimme in der Gleichstandsfrage. Abweichung: Rechtshilfe Nr. 1 meldet die Annahme „das Urteil wurde nie zugestellt“; die Frage sagt jetzt „weder verzichtet noch eine Frist versäumt“ (inhaltlich ausreichend).

## Werkzeuge

Vorprüfung: 5 Hinweise (Übersichtsseiten). `hinweise.py`: 0/0. `zitate.py --offline`: OK, 17 Dokumente ohne Text im Zwischenspeicher damals nicht geprüft. `kernlogik.py`: keine harten Verstöße. `stellen.py`: 0 Fehler; `--streng` siehe Befund 7. `doppelte-saetze.py`: keine Treffer in den neuen Modulen.

## Rechtsprechung

Geprüft: RS0087109, RS0087092, RS0111531 (Nummer, Geschäftszahlen, Normen; die ersten beiden auch Wortlaut), VfGH G 25/2016 (ECLI, Wortlaut). Stimmt.

## Nicht geprüft

RS0118200, RW0000805; die Angaben „keine Treffer“ in den Modulköpfen; Verordnungen; EUStA-VO und RL 2005/36/EG im Wortlaut; das Übergabeabkommen und das Handelsabkommen selbst; EU-JZG; kundgemachte Fassungen ab 2027 der behandelten Gesetze (nur EABG); Frühjahr 2020 im Einzelnen; Lean-Bau und Mutation.
