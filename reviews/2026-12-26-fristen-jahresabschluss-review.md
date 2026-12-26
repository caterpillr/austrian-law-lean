# Review: Fristen für den Jahresabschluss (Commit 1bc739db0 gegen c2458a0f0)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand 26. Dezember 2026. Nichts gebaut, im Worktree nichts geändert.

**Urteil: nach kleinem Fix.** Die Fristen in `UGB.JahresabschlussPandemie` stimmen mit dem Wortlaut überein. Zu beheben sind ein falscher Satz auf der Fehlerseite und zwei Lücken im Abschnitt.

## Befunde

### K1
**K1.1 Fehlerseite, Kopfzeile `kurz`** (`site/fehler/covid-gesg-bilanzstichtage.md`).
Dort steht, die Verlängerung ‚sollte für Bilanzstichtage vor dem 1. Jänner 2023 ganz gelten‘. Das Gegenteil ist belegt: AB 1466 BlgNR XXVII. GP, S. 2 (ebenso IA 2501/A), ‚Zu Z 4 und 5 (§ 4 Abs. 3)‘, sagt, für den Stichtag 31. Dezember 2021 gälten die neun und zwölf Monate ‚letztmalig‘. Danach solle eine Einschleifregelung folgen (31. Jänner 2022 elf Monate; Aufstellung letztmalig für den 29. April 2022).
Vorschlag: ‚Nach den Materialien sollten die vollen neun und zwölf Monate letztmalig für den Bilanzstichtag 31. Dezember 2021 gelten. Im Bundesgesetzblatt steht aber „1. Jänner 2023“. Dem Wortlaut nach galten die vollen Fristen deshalb auch für Stichtage vom 30. April bis 31. Dezember 2022.‘

### K2
**K2.1 Zeile ‚Jahresversammlung‘, Spalte ‚Versäumt?‘** (`site/fristen.md`, Test-SOLL).
Die Zelle nennt nur die GmbH. Bei der AG erzwingt § 258 Abs 1 AktG die Befolgung von § 104 Abs 1 und 2 durch Zwangsstrafen (im Repo: `AktG/Zwangsstrafen258.lean`). Der Vorstand einer AG liest hier keine Folge.
Vorschlag: ‚AG: Zwangsstrafen gegen den Vorstand (§ 258 AktG). GmbH: Spätere Beschlüsse gelten trotzdem; die Geschäftsführung kann haften.‘

**K2.2 Punkt ‚Privatstiftung‘.**
Er sagt nur, dass der Abschluss nicht im Firmenbuch steht. § 18 PSG wendet auch § 222 sinngemäß an, also fünf Monate zum Aufstellen. Wer nur diesen Punkt liest, meint, es gebe keine Frist.
Vorschlag: ‚Auch sie hat fünf Monate für den Abschluss. Ins Firmenbuch kommt er nicht.‘

### K3
**K3.1 Materialien nicht gelesen** (Fehlerseite ‚Aussage der Materialien‘, Paketbericht ‚Offen‘, Modul ‚Spannungen‘). Sie entscheiden die Frage, siehe K1.1. Den Abschnitt mit AB 1466 füllen; ‚mutmaßlich‘ kann durch den Verweis ersetzt werden.

**K3.2 `@nicht-modelliert 20011088/p2/abs2`**: Als Grund steht ‚die Genossenschaften rechnet `GenG.Rechnungswesen`‘. Dieses Modul rechnet keine Generalversammlung. Grund ändern, zum Beispiel ‚Generalversammlung der Genossenschaft nicht gerechnet‘.

**K3.3 Unmögliche Eingaben**: `aufstellungRechtzeitig`, `offenlegungRechtzeitig` und `versammlungRechtzeitig` sagen `ja`, wenn der Tag vor dem Bilanzstichtag liegt. `Generalversammlung34.fristgerechtZ1_35` gibt dafür `none`. Bei der Versammlung genauso behandeln; bei den beiden anderen mindestens als Annahme nennen.

**K3.4 Bestehende Funktionen ohne Pandemie** (nicht im Diff): `GmbHG.Generalversammlung34.fristgerechtZ1_35` sagt für Beschlüsse im neunten bis zwölften Monat der Pandemie-Stichtage `nein`, obwohl § 2 Abs 3 zwölf Monate gab. `UGB.JahresabschlussGliederung.aufstellungRechtzeitig` sagt ohne § 3a ebenfalls `nein`. `GmbHG.Gesellschafter.jahresabschlussFristOk` kennt kein Datum. Ein Satz im Doc-Text mit Verweis auf das neue Modul genügt.

**K3.5 GmbH & Co KG**: § 3a nennt ‚Kapitalgesellschaft‘. Die Seite wendet die COVID-Tabelle über den Einleitungssatz auch auf die GmbH & Co KG an (über § 221 Abs 5 UGB vertretbar). Als Annahme im Modul nennen.

**K3.6 Seitentest**: Drei Änderungen fielen in einer Kopie nicht auf.
1. Fehlerseite: ‚30. April 2022‘ zu ‚30. Juni 2022‘ (die Seite wird nicht geprüft).
2. `Fragen/Alltagsfristen.lean`, Antworttext: ‚30. Dezember 2022‘ zu ‚30. Juni 2023‘ (Antworttexte werden nicht geprüft).
3. COVID-Tabelle ‚12 Monate‘ zu ‚10 Monate‘ in Seite und `SOLL_COVID`, Prüfsummen nachgezogen. Die Dauern sind an keinen Satz gebunden, geprüft werden nur die Daten.

Vorschlag zu 3: die COVID-Zeilen im Test aus benannten Werten bauen, die auch in einem Satz stehen.

### K4
1. ‚dem Aufsichtsrat vorlegen‘: ‚(falls es einen gibt)‘ ergänzen. Die meisten kleinen GmbH haben keinen.
2. ‚ein Urteil des Oberlandesgerichts Wien nennt den 30. Dezember 2022‘: Es ist ein Beschluss (6R266/25v). Der Halbsatz streichen, auf der Seite und in der Frage (Gründe bei 1e).
3. Punkt ‚Oktober 2022‘: betrifft nur Stichtage vom 1. bis 30. Oktober. Wer den 31. Oktober hat, bezieht ihn auf sich. Streichen oder ‚1. bis 30. Oktober 2022‘ schreiben.
4. ‚hier nicht geprüft, früher handeln‘ bei der Versammlung: Es wurde geprüft, die Frage ist offen. Besser ‚nicht sicher, früher handeln‘.
5. Verein: Auch beim großen Verein die fünf Monate nennen. Genossenschaft: Generalversammlung nach § 27a GenG ergänzen oder weglassen lassen, wie sie ist (hier nicht nachgelesen).
6. `CORRECTIONS.md`: ‚Juli bis Oktober 2022‘ zu ‚1. Juli bis 30. Oktober 2022‘.
7. Frage zum 31. Dezember 2021: ‚Sicher rechtzeitig‘ hat keine Entsprechung im Modell (beide Tage `ja`).
8. Lean-Link der Zeile ‚aufstellen‘: § 222 Abs 1 heute trägt eher `UGB/JahresabschlussGliederung.lean`. Die Zwangsstrafen nach § 284 stehen in keinem der beiden verlinkten Fristmodule als gerechnete Aussage. Dort sagt außerdem der Doc-Text ‚dazwischen `offen` (zwei Lesarten)‘, gerechnet wird mit `rechtzeitigBis` (Altbestand).
9. Einleitung der Seite spricht bei Karfreitag von ‚Behörden und Gerichten‘; die Firmenbuch-Einreichung ist im Modell am Karfreitag `offen`, nicht sicher verschoben. Selten (etwa Stichtag 30. Juni 2028).
10. Modulkopf ‚ebenso 6Ob259/20m‘ zum 9. August 2020: derselbe Kopf nennt für 6Ob259/20m den Stichtag 30. September 2018. Nicht nachgeprüft.

## Antworten auf die Fragen

### 1. COVID-Fristen
Gelesen: § 3a (`NOR40222715`), § 4 in `NOR40223000`, `NOR40229619`, `NOR40240425`, `NOR40244256`, `NOR40249085`, § 2 (`NOR40249084`). Grenzen und Endtage im Modul stimmen.

Von Hand, Monatsletzte (endgültige Rechtslage). Verglichen mit dem Code und den Sätzen des Moduls; ohne Bau.

| Stichtage | aufstellen | einreichen | Modul |
|---|---|---|---|
| 30. 6. bis 30. 9. 2019 | 5 Monate | 9 Monate + 40 Tage (30. 9.: 9. 8. 2020, Sonntag) | gleich |
| 31. 10. 2019 bis 30. 6. 2022 | 5 Monate, bis 9 bei Unmöglichkeit | 12 Monate | gleich |
| 31. 7., 31. 8., 30. 9. 2022 | bis 31. 3. 2023 | 30. 6. 2023 | gleich |
| 31. 10. bis 31. 12. 2022 | 5 Monate | 9 Monate | gleich |

**a)** Der 14. Oktober 2019 ist richtig: Fünf Monate enden am Samstag, 14. März 2020, also am Montag, 16. März, und sind an diesem Tag noch nicht abgelaufen. Ohne Verschiebung am Wochenende wäre es der 16. Oktober; für Monatsletzte egal. Die Hemmung beginnt erst am 22. März und ändert daran nichts. § 3a Abs 2 hat keine Bedingung der Unmöglichkeit; er gilt für denselben Kreis von Stichtagen.

**b)** Ja, zwischenzeitlich galten kürzere Endtage:
* 246/2021 (31. 12. 2021 bis 10. 6. 2022): Stichtage 31. 10. bis 31. 12. 2021 mit 30. 6. und 30. 9. 2022; der 31. 1. 2022 fiel gar nicht unter § 3a.
* 72/2022: hob das auf, bevor der 30. 6. 2022 erreicht war, und deckelte 31. 1. bis 31. 3. 2022 mit 30. 9. und 31. 12. 2022.
* 224/2022 (30. 12. 2022): hob auch diesen Deckel auf. Der Aufstellungstag 30. 9. 2022 war da schon vorbei, der Einreichtag noch nicht.

‚12 Monate‘ trägt für alle Stichtage vom 14. 10. 2019 bis 30. 6. 2022. Rückwirkend verlängert wurde auch nach Fristablauf (246/2021 für Stichtage Anfang 2021).

**c)** Die Lesart ‚offen‘ ist richtig. Der Text sagt, die Offenlegungsfrist ‚endet‘ spätestens am 30. 6. 2023; § 3a Abs 2 tritt an die Stelle von § 277 Abs 1 (‚Abweichend von‘). Wörtlich kürzt er also. Die Gegenlesart (Verlängerungsregel verkürzt nicht) ist teleologisch. Rechtsprechung dazu nicht gefunden. Die Materialien zu 224/2022 sind nicht gelesen (Abruflimit). ‚Nicht sicher‘ ist nicht auflösbar, aber für fast niemanden erheblich (K4.3).

**d)** § 2 1. COVID-19-JuBG (`NOR40221458`) ist die richtige Bestimmung: nicht eingerechnet, also 40 Tage, kein Neubeginn. 6Ob30/21m nennt den 9. 8. 2020, allerdings in einem Zurückweisungsbeschluss und als nicht strittig. 6Ob101/21b gibt beim 31. 12. 2019 nur die zwölf Monate. Bereich 22. 6. bis 13. 10. 2019 nachgerechnet: richtig (22. 6.: 1. 5. 2020; 13. 10.: 22. 8. 2020).

**e)** Nach Wortlaut und § 902 ABGB ist es der 31. 12. 2022, ein Samstag, also der 2. 1. 2023. OLG Wien 6R266/25v sagt in Punkt II 1.1 ohne Begründung, die Frist habe ‚mit 30.12.2022‘ geendet. Es kam nicht darauf an (im Juni 2025 war noch nichts eingereicht), und derselbe Beschluss gibt die Zwangsstrafverfügung mit ‚bis zum 31.12.2022‘ wieder. Für die Webseite taugt das nicht.

### 2. Heutige Fristen
§§ 222, 277, 278, 279, 283, 284 UGB, § 35 GmbHG, § 104 AktG, § 22 GenG, §§ 21, 22 VerG, § 18 PSG am RIS gelesen. Dauern, Paragraphen und Dokumentnummern der drei Zeilen stimmen. ‚Zwangsstrafen gegen Geschäftsführung und Gesellschaft‘ trägt (§ 283 Abs 1 und 7, § 284 Abs 1 Z 1), ‚immer wieder‘ auch (§ 283 Abs 4). ‚Spätere Beschlüsse gelten trotzdem‘ trägt RS0129021 (im Modul zitiert, nicht gerechnet). Freie Tage: Für die Einreichung ist ‚nächster Werktag, 24.12. zählt‘ die vorsichtige Auskunft; für das Aufstellen ist die Verschiebung eine Annahme des Moduls. Acht Monate Versammlung: nicht auflösbar (K4.4). Feststellung bei der AG: richtig nur der GmbH zugeschrieben (§ 104 Abs 3 AktG macht die Feststellung durch die Hauptversammlung zur Ausnahme).

### 3. Gefährliche Aussagen
K2.1 und K2.2. Sonst keine Stelle gefunden, an der jemand nach dem Abschnitt eine heutige Frist versäumt.

### 4. Versammlung in der Pandemie
Stichtage und zwölf Monate stimmen. Das Außerkrafttreten wurde jedes Mal vor Ablauf verlängert (31. 12. 2021, 30. 6. 2022, 31. 12. 2022, 30. 6. 2023). Für Stichtage vom 1. 7. bis 31. 10. 2022 ist ‚nicht sicher‘ nötig.

### 5. Sprache
Die Reihenfolge (heute zuerst) ist richtig. Entbehrlich: der Punkt ‚Oktober 2022‘, der OLG-Halbsatz, die Steuererklärung kann bleiben. Statt des Fließtexts ‚Stichtag 31. Dezember‘:

| Geschäftsjahr bis 31. Dezember | aufstellen bis | wegen der Pandemie spätestens | einreichen bis |
|---|---|---|---|
| 2019 | 2. Juni 2020 | 30. September 2020 | 31. Dezember 2020 |
| 2020 | 31. Mai 2021 | 30. September 2021 | 31. Dezember 2021 |
| 2021 | 31. Mai 2022 | 30. September 2022 | 2. Jänner 2023 |
| 2022 | 31. Mai 2023 | keine Verlängerung | 2. Oktober 2023 |

Die neue Tabelle braucht wieder Bindung im Test. Titel kann bleiben; in der Einleitung ‚oder der Jahresabschluss der eigenen GmbH‘ ergänzen.

### 6. Module
Wortvergleich: `regel`, `offenlegungEnden`, `aufstellungRechtzeitig` (‚höchstens vier Monate‘), `versammlungRechtzeitig` entsprechen dem Text; die Unmöglichkeit ist eine `Wertung`, kein `Bool`. Lücken: K3.2 bis K3.5.
Aufrufer: `UeberwachungUebermittlungspflicht.fristAbgelaufen` und `GenG.Rechnungswesen.offenlegungRechtzeitig` (erst ab Stichtag 31. 10. 2022) sind in Ordnung; weitere Stellen mit neun Monaten für die Offenlegung nicht gefunden (die übrigen Treffer sind § 193 UGB, Schlussbilanzen, Zivildienst und Ähnliches). `GenG.Rechnungswesen.abschlussRechtzeitig` widerspricht nicht. Kein Widerspruch zu `Grundlagen.HemmungFruehjahr2020`.

### 7. Fehlerseite
Der Fehler steht im Bundesgesetzblatt (BGBl. I Nr. 72/2022 nachgelesen: ‚1. Jänner 2023‘; so schon im Initiativantrag). Die Materialien bestätigen das Versehen. Die Seite behalten, `issue: keines` passt; K1.1 und K3.1 beheben.

### 8. CORRECTIONS, Fragen, Test
CORRECTIONS richtig (K4.6). Drei Fragen: höchstens fünf kurze Sätze, gedeckt bis auf K4.7; die zweite Frage selbst hat keine Anrede. Test: K3.6.

### 9. Rechtsprechung
Gelesen: OGH 6Ob30/21m, 6Ob101/21b; OLG Wien 6R266/25v; dazu in Stellen OLG Wien 6R244/23f (§ 3a Abs 2 allgemein) und OLG Innsbruck 3R56/24w (31. 12. 2022: 30. 9. 2023). Nichts zu Stichtagen im Oktober 2022 gefunden (Abfragen ‚'§ 4 Abs 3 COVID-19-GesG'‘, 3 Treffer, und ‚COVID-19-GesG Offenlegungsfrist‘, beide in den Entscheidungstexten). Abruflimit überschritten: 2 Abfragen, 5 leere Abrufe über eine falsche Adresse, 5 Dokumente, dazu 1 Normabfrage zu § 35 GmbHG.

### 10. Werkzeuge
Alle mit Rückgabewert 0: `stellen.py --streng` (0 Fehler), `hinweise.py --nur-fehler` (0), `kernlogik.py` (0 harte Verstöße), `zitate_gate.py`, `check_sources.sh --ohne-tests`, Seitentest (39 Zeilen, 8 Beispiele), Doppelsatz-Prüfung ohne Treffer zu diesem Paket.

## Zusammenfassung

K1: 1 · K2: 2 · K3: 6 · K4: 10

* K1.1 Fehlerseite `kurz` behauptet das Gegenteil der Absicht.
* K2.1 Zwangsstrafen der AG bei versäumter Hauptversammlung fehlen.
* K2.2 Fünf Monate der Privatstiftung fehlen.
* K3.1 Materialien nicht eingearbeitet.
* K3.2 Falscher Grund bei `@nicht-modelliert` § 2 Abs 2.
* K3.3 Tag vor dem Stichtag ergibt `ja`.
* K3.4 Alte Funktionen ohne Pandemie.
* K3.5 Annahme zur GmbH & Co KG fehlt.
* K3.6 Test bindet Dauern, Fehlerseite und Antworttexte nicht.
* K4.1 Aufsichtsrat ‚falls vorhanden‘.
* K4.2 OLG-Halbsatz streichen.
* K4.3 Oktober-Punkt eingrenzen.
* K4.4 ‚nicht sicher‘ statt ‚nicht geprüft‘.
* K4.5 Verein und Genossenschaft ergänzen.
* K4.6 CORRECTIONS Datumsbereich.
* K4.7 ‚Sicher rechtzeitig‘ in der Frage.
* K4.8 Lean-Link ‚aufstellen‘.
* K4.9 Karfreitag beim Firmenbuch.
* K4.10 6Ob259/20m im Modulkopf prüfen.

**Urteil: nach kleinem Fix.**

## Erledigung

26. Dezember 2026. Alle 19 Befunde trugen. Nachgelesen: §§ 104, 258 AktG, § 18 PSG, § 22 VerG, § 27a GenG, §§ 283, 284 UGB (RIS), AB 1466 BlgNR XXVII. GP (parlament.gv.at, drei Abrufe, davon einer ins Leere), 6Ob259/20m, OLG Wien 6R266/25v.

| Befund | Erledigung |
|---|---|
| K1.1 | Kopfzeile der Fehlerseite nach AB 1466 neu; `art` geändert. |
| K2.1 | AG: Zwangsstrafen gegen den Vorstand (§ 258 AktG), samt Link. |
| K2.2 | Privatstiftung: fünf Monate, nicht ins Firmenbuch. |
| K3.1 | AB 1466 zitiert (Fehlerseite, Modul als Spannung). Materialien zu 224/2022 (IA 2982/A, AB 1850) nicht gelesen: Die Nummern stehen im Bundesgesetzblatt, der Text war nicht mit einem Abruf erreichbar. |
| K3.2 | Grund geändert: Generalversammlung der Genossenschaft nicht gerechnet. |
| K3.3 | Am oder vor dem Bilanzstichtag: Versammlung `none`, Aufstellung und Einreichung `offen`; `fristAbgelaufen` bleibt dort `nein`. Sätze `pandemie_vor_stichtag`, Zeile in `CORRECTIONS.md`. |
| K3.4 | Doc-Text mit Verweis bei `fristgerechtZ1_35`, `jahresabschlussFristOk`, `JahresabschlussGliederung.aufstellungRechtzeitig`. |
| K3.5 | Annahme zur GmbH & Co KG im Modul. |
| K3.6 | Dauern der COVID-Tabelle als benannte Werte (`jahresabschluss_covid_dauer`); die Tabelle zum 31. Dezember entsteht im Test aus `jahresabschluss_covid_zeilen`; Antworttexte der drei Fragen werden auf ihre Daten geprüft; Fehlerseite mit Prüfsumme. |
| K4.1 | ‚(falls es einen gibt)‘. |
| K4.2 | OLG-Halbsatz von der Seite und aus der Frage; im Modul als Spannung. |
| K4.3 | ‚1. bis 30. Oktober 2022‘, am Ende der Liste. |
| K4.4 | ‚nicht sicher, früher handeln‘ (neuer Wert `Frei.offen`, Samstagsbeispiel in `frei_passt_firma`). |
| K4.5 | Verein: fünf Monate auch bei großen Vereinen; Genossenschaft: Generalversammlung nach § 27a GenG. |
| K4.6 | ‚1. Juli bis 30. Oktober 2022‘. |
| K4.7 | Antwort nennt Montag, 2. Jänner 2023. |
| K4.8 | Link ‚aufstellen‘ auf `UGB/JahresabschlussGliederung.lean`; dessen Doc-Text zu `offen` berichtigt. § 284 bleibt als Paragraph verlinkt, gerechnet wird die Zwangsstrafe hier nicht. |
| K4.9 | Satz zum Karfreitag unter der Tabelle. |
| K4.10 | 6Ob259/20m betrifft den Stichtag 30. September 2018. Die Klammer ‚ebenso …‘ beim 30. September 2019 ist gestrichen (6Ob261/20f und 6Ob7/21d nicht nachgelesen). |

Dazu die Tabelle aus Frage 5 statt der Liste zum 31. Dezember.

Geänderte Signaturen: `JahresabschlussPandemie.versammlungRechtzeitig` gibt `Option Wertung`; `pandemie_vorbei` und `Alltagsfristen.Uebersicht.wirkt_firma` verlangen zusätzlich einen Tag nach dem Bilanzstichtag.

Mutation (`tools/mutiere.py -j 1`): `aufstellungRechtzeitig`, `offenlegungRechtzeitig`, `versammlungRechtzeitig`: 46 Mutanten, 42 gültig, 42 getötet. `fristAbgelaufen`: 4 gültig; im ersten Lauf überlebten 2, nach zwei weiteren Beispielen in `rahmen_beispiele` 4 getötet.

Prüfungen: geänderte Module samt direkten Aufrufern mit `--wfail`; Quellen, Zitate, Hinweise, Stellen, Kernlogik, Hashes, Tests zu RIS, Gesetzen und Seite ohne Fehler. Kein Gate, kein Vollbau.

Offen: Materialien zu 224/2022; Steuererklärungsfristen; der Vorschlag zur Einleitung der Seite (Frage 5) ist nicht umgesetzt.
