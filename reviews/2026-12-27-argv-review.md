# Review ARG-Verordnung (`main...argv`)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer (zweiter Leser). Nichts gebaut; Aussagen über Funktionswerte folgen aus dem Code.

**Ergebnis: so nicht mergen.** K1: 7, K2: 3, K3: 3, K4: 4. Die Werkzeuge sind grün, sie prüfen aber nicht, ob die Zeilen zum Text passen.
Pfade relativ zu `AustrianLawLean/ARGV/`.

## K1: falsches Rechtsergebnis

### K1.1 Bei Ziffern mit mehreren Buchstaben ist nur ein Teil gerechnet; der Rest ergibt „nein“
`Ausnahmekatalog.lean:348–490`, `allgemeinerPosten` (:530).
Sobald eine Ziffer irgendeine Zeile hat, gibt `allgemeinerPosten` `none` („dann ist die gerechnete Zeile zu nehmen“). Die gerechnete Zeile deckt aber oft nur eine Ausnahme innerhalb der Ziffer.

| Stelle | gerechnet | fehlt (Wortlaut) | Folge |
|---|---|---|---|
| II Z 10 | nur Unterzünden, Sa bis 18 Uhr (`ziegelofenAnzuenden`) | lit a Formung, lit b „Beaufsichtigung und Regelung des Trocknungsprozesses“, lit c „der Brennprozeß … Beschicken der Öfen, Ziehen und Fortschaffen“ | Sonntag: nein |
| III Z 1 | lit d Putzen ab 18 Uhr, lit i über 24 h | lit a Kokereien, b Hochofen, c Stahlwerke, der Rest von d, e, f Walzwerke, g (Schwelle „mehr als 24 Stunden“), h | Kokerei am Sonntag: nein |
| III Z 4 | nur Anwärmen der Formen, So/Feiertag ab 18 Uhr | lit a, b „Schmelzen … Beaufsichtigen und Warmhalten der Öfen“ mit den Schwellen 8 Stunden und 5½ Tage, lit c Aluminiumschrott | Ofenwache am Sonntagvormittag: nein |
| III Z 10 | lit c ab 20 MVA | lit a Trocken- und Tränkprozess, lit b Trocknung und Ölfüllung | nein |
| VI Z 1 | lit a, bis 12 Uhr | lit b Wet-White, aa bis cc, ohne Uhrzeit | ab 12 Uhr: nein |
| VIII Z 10 | lit b Satz 2 (Vorabend), „an zwölf Wochenenden“ | lit a „Sammlung, Übernahme …“ der Rohmilch; lit b Satz 1; lit c, d, e Grundtätigkeiten (Käsekessel, Trocknung) | Milchsammlung am Sonntag: nein |
| VIII Z 18 | lit b Sudhaus, lit c Zulieferung | lit a „Führung der Haupt- und Nachgärung;“ | Gärführung: nein |
| VIII Z 22 | lit a bb | lit a aa (Kampagne), lit b mit „durch einen Zeitraum von 10 Monaten im Jahr“ | nein; Höchstzahl ungerechnet |
| VIII Z 23 | lit b, c | lit a Übernahme während der Kampagne | nein |
| IX Z 22 | lit b Kohlensäure 15. 5. bis 15. 8. | lit a Sauerstoff, Stickstoff, Edelgase, c Wasserstoff, d, e Azetylen | Sauerstoffanlage am Sonntag: nein |

Vorschlag: je Buchstabe eine Zeile (auch ohne Zeitfenster), oder diese Ziffern ohne Zeile lassen und `offen` geben; ein Satz, der je Buchstabe eine Zeile verlangt.

### K1.2 Bedingungen gehen verloren, das Ergebnis ist „ja“
`Ausnahmekatalog.lean:387, :530`; `VerkehrUndDienste.lean:154, :204`.
`allgemeinerPosten` gibt für diese Ziffern eine Zeile ohne jede Bedingung:
* VIII Z 2 lit a Kartoffelstärke: „während der Zeit der Industriekartoffelkampagne“; VIII Z 6: „Während der Zeit der Industriekartoffelkampagne …“. Beide `@key` stehen an `kampagne`, die aber den Code 90 (Zucker) trägt. Die Kampagnenbedingung wirkt nur bei Z 9.
* XIII Z 10 Spielbanken, Buchmacher und Z 11 Ausspielungen: „unbedingt erforderlich“ (`@key` an `veranstaltungUndSpiel`, Code 90).
* XV Z 8 Abdecker: „Unaufschiebbare Arbeiten“ (`@key` an `bestatterAbdecker`, Code 60).
Außerdem VIII Z 9 lit b: „soweit aus Witterungsgründen ein Transport … notwendig ist“ wird nicht gefragt.
Vorschlag: eine Zeile je Ziffer mit richtigem Code; `merkmal witterung` bei Z 9 lit b.

### K1.3 Ziviltechniker: Voraussetzung der lit a wird auch für lit b verlangt
`VerkehrUndDienste.lean:255`.
lit a: „im Auftrag einer Gebietskörperschaft oder im öffentlichen Interesse zufolge gesetzlicher Anordnung …“; lit b: „Messungs- bzw. Vermessungsarbeiten, die nicht im Zusammenhang mit der Bauwirtschaft stehen und bei denen nur während des Wochenendes meßtechnisch einwandfreie Ergebnisse erzielt werden können.“
Eine private Messung nach lit b ergibt `nein`. Die Voraussetzung „nicht Bauwirtschaft“ fehlt dafür ganz.
Vorschlag: zwei Zeilen.

### K1.4 Polycarbonat: Höchstgrenze als Voraussetzung
`Ausnahmekatalog.lean:494`, IX Z 41.
„… an bis zu zwei aufeinanderfolgenden Wochenenden, höchstens jedoch an 14 Wochenenden bzw. Feiertagen pro Kalenderjahr.“
Die Zeile verlangt `zweiAufeinanderfolgend`. Ein einzelnes Wochenende ist aber erlaubt (verneint der Aufrufer das Merkmal: `nein`), und das dritte in Folge ist verboten (bejaht er es: `ja`).
Vorschlag: Zahl der Wochenenden in Folge, höchstens 2.

### K1.5 Expressgut ohne die Ortsbedingung
`VerkehrUndDienste.lean:87`, XI Z 4 lit d.
„…, soweit es sich um die Zu- und Abfuhr zu und von den Abgabestellen der öffentlichen Verkehrsmittel handelt und sofern …“
`gueterVerderblich` fragt nur `mussInRuhe`; jede Expressbeförderung ergibt `ja`.
Vorschlag: eigene Zeile für lit d.

### K1.6 Antworten und Befunde übergehen Jugendliche, Schwangere und Stillende
`Fragen/SonntagsarbeitBranchen.lean:17–63`, `site/befunde.md` (Christbaum, Friseur).
§ 1 Abs 2 Z 6 lit c ARG nimmt Jugendliche aus; § 7 Abs 1 MSchG: „Werdende und stillende Mütter dürfen - abgesehen von den durch die Abs. 2 und 3 zugelassenen Ausnahmen - an Sonn- und gesetzlichen Feiertagen nicht beschäftigt werden.“
„Ja“ zum Muttertag und zum 6. Jänner liest auch ein Lehrling oder eine Schwangere. Derselbe Fehler stand im Review zu ARG Paket 1 (K1.1).
Vorschlag: in jede Frage „Sie sind volljährig, weder schwanger noch stillend“; in den Befunden „Für Jugendliche, Schwangere und Stillende gelten eigene Regeln.“

### K1.7 Strafrahmen unter 24 Stunden Ruhe nicht möglich
`Grundregel.lean:135`.
§ 27 Abs 2b ARG: im Wiederholungsfall „218 Euro bis 3 600 Euro …, wenn die wöchentliche Ruhezeit weniger als 24 Stunden betragen hat“.
`strafrahmenNachVO` übergibt fest `none` als Ruhe und liefert dann immer 145 bis 2 180 Euro. Der Parameter `feiertag` ändert nie etwas.
Vorschlag: Ruhe als Eingabe durchreichen wie in `strafrahmen27`; Feiertagsfall getrennt prüfen oder den Parameter streichen.

## K2: Umkehrschluss, unehrlicher Typ, Widerspruch

### K2.1 Christbaum: der Samstag 24. Dezember ergibt „nein“
`Zeitfenster.lean:167`, `HandelUndErzeugung.lean:199`.
„An Sonntagen in der Zeit vom 12. bis 24. Dezember … und den vorhergehenden Samstagen bis 20 Uhr.“
Die Spannung nennt nur die Seite 11. Dezember (Modell `ja`). Nach der dort genannten Gegenlesart (Samstage in der Zeit) ist auch ein Samstag, 24. 12. (2022, 2033), erfasst; das Modell sagt `nein`. Das Öffnungszeitengesetz lässt Christbäume am 24. bis 20 Uhr verkaufen.
Vorschlag: beide Randtage `offen`.

### K2.2 § 1 Abs 4 ohne ausgewiesene Lesart, anders als im ARG-Modul
`Grundregel.lean:108–127`. „Die Zahl der beschäftigten Arbeitnehmer ist auf das unbedingt notwendige Ausmaß zu beschränken.“
Das Modul erklärt, die Zahl berühre die Zulässigkeit nicht (`beschaeftigungNachVO` übergibt 0, 0), `ARG.beschaeftigungInRuhe` sagt bei überschrittener Zahl `nein`. Ob der überzählige Arbeitnehmer beschäftigt werden darf, ist eine Frage der Auslegung; „Spannungen: Keine“.
Vorschlag: als Wortlautfrage führen und dort `offen`, oder die Zahl wie im ARG-Modul behandeln.

### K2.3 Laientexte schließen mehr aus, als die Verordnung sagt
* „Nein: Am Sonntag erlaubt die Verordnung keine Inventur.“ (`befunde.md`, Frage Inventur): XVII Z 1a regelt nur Samstage. Andere Zeilen und § 1 Abs 2 können Inventurarbeiten erfassen (etwa XIII Z 1 „Alle Tätigkeiten, die zur Aufrechterhaltung des Betriebes … erforderlich sind“).
* „Christbäume darf man am Sonntag nur vom 12. bis 24. Dezember verkaufen lassen.“: andere Erlaubnisse (Kollektivvertrag, Landeshauptmann, Märkte) bleiben.
* „Ein Friseur darf am Sonntag nicht überall arbeiten lassen.“ nennt, anders als die Inventurzeile, keine anderen Gründe.
Vorschlag, Inventur: „Die Ausnahme für Inventuren im Handel gilt nur an Samstagen bis 20 Uhr. Ob am Sonntag ein anderer Grund gilt, hängt vom Betrieb ab.“

## K3: fehlende Prüfung

### K3.1 Einschlägige Rechtssätze übersehen; „0 Treffer“ führt in die Irre
`Grundregel.lean:26–31`. Das RIS führt die Norm als „ARG VO“ (mit Leerzeichen): 9 Rechtssätze bei der Justiz. Gesucht wurde „ARG-VO“, „ARG-V“, „ARGV“. Nicht ausgewertet, alle gelesen:
* **RS0051744** (4 Ob 37/91): Die Blumen-Ausnahme bei Krankenanstalten ist zweckorientiert auszulegen; das Argument der einschränkenden Auslegung greift dort nicht. Schränkt die Darstellung nach RS0051695 ein.
* **RS0051761** (4 Ob 37/91): „Besuchszeiten“ sind alle Zeiten einer generellen Regelung.
* **RS0051699** (4 Ob 393/87 u. a.): Zweck der sublit aa; dass auch ein Geschäft auf dem Weg von der Haltestelle „bei“ dem Friedhof liegt, ist nur als „allenfalls vertretbar“ gesagt.
* **RS0051696** (3 Ob 206/93): „Friedhof“ ist ein Rechtsbegriff.
* **RS0051819** (4 Ob 80/91): Verkauf im Theater nur von Waren mit engem Sachbezug, auch mehr als Speisen und Getränke (XVII Z 2 lit a; `sonntagsverkauf` fragt das nicht).
Außerdem VwGH 25. 8. 2015, Ra 2015/11/0056 (Andenkenladen, XVII Z 2 lit k).
Die übrigen Vermerke stimmen, soweit nachgesucht: VwGH „ARGV 1984“ 19, VfGH „ArbeitsruheG-V“ 1, VfGH-Volltext 2, Justiz-Volltext 15.
Vorschlag: aufnehmen, bei `blumenFriedhofKrankenhaus` und `sonntagsverkauf` darauf verweisen, Vermerk berichtigen.

### K3.2 Abdeckung zeigt mehr an, als gerechnet ist
`stellen.py` meldet 542/542 Stellen der Anlage „genannt“; die Schlüssel wiederholen sich je Abschnitt, und `katalog` trägt `@key` ohne Rechnung. `zeitzeilen_gerechnet` prüft nur je Ziffer eine Zeile, die Zeilentabellen nur die Kodierung. Der Paketbericht nennt die schwache Zuordnung, nicht aber, dass Regeln fehlen (K1.1, K1.2). „Gerechnet: Jahreszeiten, Höchstzahlen, Schwellen“ trifft nicht zu für III Z 1 lit g, III Z 4, VIII Z 22 lit b und XIII Z 5 lit c „Langegg (1. Mai bis 30. September)“.

### K3.3 Sätze decken die Antworten nicht
* `frage_friseur_hotel`: Die erste Zeile setzt `faellt = .nein` und erhält `nein`; das gilt für jede Zeile. Zu Hotels und XVI Z 26 wird nichts bewiesen.
* `frage_callcenter_feiertag`, dritte Zeile: ebenso.
* `zahl_eigene_pflicht`: Der Docstring sagt, die Zulässigkeit rechne ohne die Zahl; der Satz prüft nur `zahlPflicht`.

## K4: Text

1. „Nicht unbedingt: Christbäume darf man … nur …“ und „Nicht unbedingt: Ein Friseur darf … nicht überall …“ verbinden zwei Einschränkungen; besser „Nicht immer.“ vor einem bejahenden Satz. Die Friseurfrage „Erlaubt das die Verordnung?“ verdient „Nein, nicht als Friseurarbeit.“ (Ein Hallenbad im Hotel ist ein Grenzfall.) „Zeile“ in den Antworten ist für Laien unklar.
2. Satzname `ohne_grund_offen` gibt es schon (`WrWettG/Bewilligung`), gemeldet von `doppelte-saetze.py`.
3. Ro 2025/13/0005 ist eine Entscheidung zur Gästetaxe (Vorarlberger Tourismusgesetz), RS0052485 eine zum Betriebszeitengesetz. Beides im Kopf sagen.
4. Übersichtsseiten: nichts für `fristen.md` (keine Fristen). `sonntagsarbeit-diagramm.md`, ein Punkt: „**Welche Branchen sonntags arbeiten dürfen**, regelt die Arbeitsruhegesetz-Verordnung; [Beispiele](fragen.md).“ Feiertage-Seite, nach Behebung von K1.6: „Ob am Feiertag gearbeitet werden darf, hängt von der Branche ab (Arbeitsruhegesetz-Verordnung).“

## Anlage gegen Kodierung (Ziffern mit Zeit, Zahl, Schwelle oder Bedingung)

| Abschnitt/Ziffer | stimmt | Bemerkung |
|---|---|---|
| I Z 1 a–c | ja | |
| I Z 2 a, b, c aa, c bb | ja | „bis 17 Uhr“ für Sonntage `offen`, ausgewiesen |
| I Z 3 (1. 10.–30. 4.), Z 4 (1. 8.–30. 11.), Z 5 (Sa bis 18), Z 6, 7, 8 | ja | |
| II Z 2 (über 144 h) | ja | |
| II Z 10 | nein | K1.1 |
| III Z 1, 4, 10 | nein | K1.1 |
| III Z 13 (1. 6.–31. 10., zwei Samstage im November), Z 23 (ab 50 km) | ja | |
| V Z 1–4 (mehr als 152 h) | ja | |
| VI Z 1 | nein | K1.1 |
| VI Z 6 a, b (Di–Do; 12 Wochenenden) | ja | |
| VII Z 3 (15 Sonntage) | ja | |
| VIII Z 2 a, Z 6 (Kampagne) | nein | K1.2 |
| VIII Z 7, 8 | ja | |
| VIII Z 9 | a, c–e ja; b nein | K1.2 |
| VIII Z 10 | nein | K1.1 |
| VIII Z 13 a–g, Z 14, Z 16 | ja | |
| VIII Z 15 (1. 6.–15. 12.) | ja | Lesart ausgewiesen |
| VIII Z 18, 22, 23 | nein | K1.1 |
| VIII Z 19, 20, 21, 26, 27 | ja | „Nachmittag“ ab 12 Uhr ist eine nicht genannte Annahme |
| IX Z 22 | nein | K1.1 |
| IX Z 27, 40, 42, 46, 58 | ja | |
| IX Z 41 | nein | K1.4 |
| X Z 1, 3, 4 | ja | |
| XI Z 1–3, Z 4 a–c, e–g, Z 5, 6 (Sa bis 16), 7, 9 a–c | ja | |
| XI Z 4 d | nein | K1.5 |
| XII Z 1–6 | ja | |
| XIII Z 1–9, 12 | ja | Z 5 c: Saison Langegg nicht gerechnet |
| XIII Z 10, 11 | nein | K1.2 |
| XIV Z 1 (Theaterkarten Sa bis 19, So 10–19), 2, 3, 4 (Sa bis 18; 8–16, 2 und 6 Sonntage) | ja | |
| XV Z 1–7, 9 (Sa 15 Uhr), 10, 10a, 11; Z 5 Feiertage | ja | |
| XV Z 8 | nein | K1.2 |
| XVI Z 1–8, 10–30 | ja | Friseur 20 Uhr und 8–13; Makler 19 Uhr, 15 Tage; Nationalbank 12 und 8; Börse |
| XVI Z 9 | a ja; b nein | K1.3 |
| XVII Z 1a, 2, 3, 5–9 | ja | Z 2 lit a: Sachbezug, K3.1 |
| XVII Z 4 | zum Teil | K2.1 |

## Wortvergleich der Funktionen

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `zulaessig`, `antwortArgv` | § 1 Abs 1 | stimmt (je Zeile; „nein“ gilt nur für die Zeile) |
| `beschaeftigungNachVO` | § 1 Abs 1 | K2.2 |
| `nebenarbeit` | § 1 Abs 2 | stimmt; „soweit“ für beide Fälle als Annahme ausgewiesen, passt zu Ra 2019/11/0164 |
| `versuchFortfuehren` | § 1 Abs 3 | stimmt |
| `zahlPflicht` | § 1 Abs 4 | Vergleich stimmt, Folge K2.2 |
| `strafrahmenNachVO` | § 2 | K1.7 |
| `verordnungInKraft` | § 3 | stimmt; von keiner Antwort verwendet |
| `blockseminar` | XIV Z 4 | stimmt |
| `allgemeinerPosten` | Anlage | K1.1, K1.2 |

## Antworten auf die übrigen Fragen

* `stand/`: neue Datei, nichts verloren; alle fünf im Kopf zitierten Dokumentnummern und die Vorfassung stehen darin. `option_alle`: die vier Felder (Jahreszeit, Höchstzahl, zwei Schwellen) sind mit „keine Grenze“ berechtigt.
* `@key`: an einer Funktion ohne Rechnung dieser Regel stehen die Schlüssel in `katalog` und die in K1.2 genannten.
* Gruppen: Bäckerei, Landarbeit und öffentlicher Dienst laufen in `antwortArgv` über die Ausnahmen des ARG; Schwangere und Stillende fehlen (K1.6). `zulaessig` und die Fragen verwenden `argGilt` nicht.
* Verkauf: kein Widerspruch zu einem zweiten Modell gefunden außer dem Randfall K2.1; Bahnhof und Flughafen laufen über ARG, nicht über die Verordnung. Offenhalten ist im Kopf getrennt.
* Daten: Christbaum 2026 So 13., 20. 12., Sa 12., 19. 12.; 2027 So 12., 19. 12., Sa 11., 18. 12. Blumen-Samstage 2027 stimmen mit dem Satz; 2026: 7. 2., 4. 4., 9. 5., 23. 5., 24. und 31. 10., 28. 11., 5., 12., 19. und 26. 12. (Feiertag).
* Gleichwertige Mutanten (Stichprobe): „Samstage vor Weihnachten“ und vor Neujahr trägt, der zweite Samstag davor ist immer schon ein Adventsamstag; die Nachbartage der Stichtage sind keine Ruhetage. `strafrahmenNachVO` („§ 3 und § 7 führen zum selben Rahmen“) zeigt den wirkungslosen Parameter (K1.7).
* `@nicht-modelliert`: die drei Gründe tragen.
* Zitate: mit Netz für die drei Module mit Entscheidungen OK; die zehn zitierten Rechtssätze gelesen, Wortlaut und Geschäftszahl stimmen (Einordnung siehe K4.3).
* `site/build.py`: nur Zusätze. Keine Dublette zu den ARG-Fragen gesehen.

## Werkzeuge

`stellen.py --streng` (0 Fehler), `hinweise.py` (0 Fehler), `zitate.py`, `zitate_gate.py`, `check_sources.sh --ohne-tests`, `kernlogik.py`: ohne neue Fehler. 11 RIS-Rechtsprechungsabrufe.

## Nicht geprüft

* Kein Bau, keine Mutation, kein Gate; Webseite nicht angesehen.
* Künftige Fassung im RIS nicht abgefragt; Hashes nicht nachgerechnet. Vorfassung `NOR40213905` nicht selbst verglichen.
* Überschriften und Art der Zeitangabe in `katalog` nur überflogen.
* Die Justiz-Volltexte (außer über die Rechtssätze) und die VwGH-Entscheidungen außer den genannten Rechtssätzen nicht gelesen.
* KJBG § 18 nicht gelesen.

## Erledigung

Alle 17 Befunde am Normtext nachgeprüft; keiner war zu verwerfen.

* **K1.1** Je Buchstabe eine Zeile (neues Modul `ARGV.Industrie`, dazu Buchstaben in den übrigen); Deckungssatz
  `jeder_buchstabe_hat_zeile`, Vergleich mit dem Text in `verify/test_argv_anlage.py`. 265 Buchstabenstellen. VIII Z 14 lit b
  ist im RIS-Text falsch ausgezeichnet und im Vergleich von Hand berichtigt.
* **K1.2** Eigene Zeilen mit Bedingungen für die Kampagne (VIII Z 2, 6, 9), XIII Z 10 und 11, XV Z 8, VIII Z 9 lit b.
* **K1.3** Zwei Zeilen für Ziviltechniker (`ziviltechniker_und_expressgut`).
* **K1.4** Höchstens zwei Wochenenden in Folge als Maß, höchstens 14 im Jahr als Zahl (`polycarbonat_grenzen`).
* **K1.5** Eigene Zeile für Expressgut mit der Ortsbedingung; Tabelle der Bedingungswörter im Paketbericht.
* **K1.6** `antwortArgv` verlangt die Personengruppe: Jugendliche offen, werdende und stillende Mütter nach § 7 MSchG an
  Sonn- und Feiertagen (`argv_personengruppen`); Hinweis in den Fragen und Befunden.
* **K1.7** `strafrahmenNachVO` reicht die Ruhe durch; die Feiertagsruhe bleibt, sie ändert bei Abs 2b das Ergebnis
  (`strafe_nach_arg`).
* **K2.1** Liegt nur der Samstag oder nur der folgende Sonntag zwischen 12. und 24. Dezember, ist die Antwort offen.
* **K2.2** `beschaeftigungNachVO` reicht die Zahlen durch wie das ARG-Modul; die Wortlautfrage steht unter Spannungen.
* **K2.3, K4.1** Fragen und Befunde neu gefasst: klare Antwort zuerst, andere Gründe genannt.
* **K3.1** Fünf Rechtssätze und VwGH Ra 2015/11/0056 aufgenommen, Suchvermerk mit ‚ARG VO‘ berichtigt; Sachbezug als
  Bedingung beim Theaterverkauf.
* **K3.2** Kein `@key` mehr an der Liste `katalog`; was ohne Rechnung bleibt, ist `@nicht-modelliert` mit Grund.
* **K3.3** Die Sätze zu Hotel und Call Center zeigen die Antworten mit und ohne Bedingung.
* **K4.2** Umbenannt in `argv_ohne_grund_offen`.
* **K4.3** Gästetaxe und Betriebszeitengesetz im Kopf genannt.
* **K4.4** Verweise auf `sonntagsarbeit-diagramm.md` und `feiertage.md`.
* **Nicht geprüft, nachgeholt:** § 18 KJBG gelesen; künftige Fassung im RIS (Abfrage zum 1. Juli 2027: keine);
  Vorfassung `NOR40213905` verglichen (Unterschiede wie angegeben); alle 239 Überschriften in `katalog` maschinell gegen
  den Text geprüft, nur die drei von Hand geschriebenen weichen ab.

Mutation und Prüfungen: siehe Paketbericht. Offen: § 18 KJBG ist nicht gerechnet; Webseite nicht gebaut oder angesehen;
kein Gate und kein Vollbau.
