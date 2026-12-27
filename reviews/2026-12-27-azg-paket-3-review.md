# Review AZG Paket 3 (§§ 18 bis 20), `main...azg-3`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer. Nichts gebaut, keine Mutation, kein Gate. Pfade relativ zu `AustrianLawLean/`, wenn nicht anders angegeben.

Zahlen: K1 6, K2 9, K3 6, K4 6.

## K1: falsches Rechtsergebnis

### K1-1 Baum: eigene Frist aus Kollektivvertrag oder Betriebsvereinbarung wird nicht gefragt
`AZG/DiagrammDienstplan.lean:80` (`fragFrist`), Blatt `nichtHinnehmen`.
§ 19c Abs 3 Satz 2 erlaubt abweichende (auch kürzere) Ankündigungsfristen durch Norm der kollektiven Rechtsgestaltung. Der Baum fragt nur nach zwei Wochen oder Notfall. Wer eine eingehaltene kürzere Frist hat, bekommt „Nach Ihren Angaben nein“. `azg_dienstplan_wie_modell` fängt das nicht, weil `nachModell` `eilfall` und `kollektivfrist` nie variiert.
Auch der Notfall ist zu weit beschrieben („niemand sonst einspringen kann“): es fehlen „unvorhersehbar“, „unverhältnismäßiger wirtschaftlicher Nachteil“ und „andere Maßnahmen nicht zumutbar“.
Vorschlag: Frage trennen (Frist / eigene Frist im KV / Notfall mit allen drei Bedingungen) und `nachModell` um beide Eingaben erweitern.

### K1-2 Baum: „Arbeit in der Land- und Forstwirtschaft“ schließt zu viele aus
`AZG/DiagrammDienstplan.lean:75`.
§ 19b Abs 1: „Dieser Abschnitt gilt für Arbeitsverhältnisse aller Art.“ Abs 3 Z 1 nimmt nur „Arbeiterinnen und Arbeiter im Sinne des LAG 2021“ aus. Angestellte in der Land- und Forstwirtschaft werden zu „Diese Regeln gelten für Sie nicht“ geschickt. (§ 1 Abs 2 Z 2 ändert daran wegen § 19b Abs 1 nichts; so rechnet auch `abs3Trifft`.)
Vorschlag: „Arbeiterin oder Arbeiter in der Land- und Forstwirtschaft“. Bei „Hausbesorgung“ sagen: nur nach dem Hausbesorgergesetz.

### K1-3 `ruheLuftverkehr` übergeht § 12 Abs 2
`AZG/OeffentlicherVerkehr18.lean:389`, `@nicht-modelliert` Zeile 135.
§ 18d Satz 2: „§ 12 Abs. 2 bleibt unberührt.“ § 12 Abs 2: „Der Kollektivvertrag kann die ununterbrochene Ruhezeit auf mindestens acht Stunden verkürzen.“ (unter zehn Stunden nur mit weiteren Maßnahmen, Ausgleich in zehn Tagen). Die Funktion gibt bei 540 Minuten, oder bei 600 Minuten ohne Zusatzpause, `unzulaessig`, obwohl ein KV das nach § 12 Abs 2 erlauben kann. Die Begründung der `@nicht-modelliert`-Zeile trägt nicht.
Vorschlag: Eingabe für die KV-Verkürzung nach § 12 Abs 2 (mit weiteren Maßnahmen) oder in diesen Fällen `none`/`offen`; Zeile streichen.

### K1-4 § 18j ist nicht an Fahrzeit und Pause angeschlossen
`AZG/Zugpersonal18f.lean:208` (`pauseGenuegt`), `:222` (`fahrzeitZulaessig`), `kvKannAbweichen`.
§ 18j: „Für Zugpersonal, das nicht grenzüberschreitend eingesetzt wird, kann der Kollektivvertrag Abweichungen von den §§ 18h und 18i Abs. 1 vorsehen.“ Die Funktionen sagen ohne jede Eingabe dazu `false` bzw. `nein`, auch für Inlandspersonal mit abweichendem KV.
Vorschlag: Parameter (grenzüberschreitend, KV weicht ab) und dann `offen`.

### K1-5 `einzelwochenZulaessig` ohne Kollektivvertrag
`AZG/HausbetreuungApotheken19.lean:210`.
§ 19a Abs 2: Der KV „kann ... zulassen“, Z 5 „in einzelnen Wochen ... bis zu 72 Stunden“. Ohne Zulassung, ohne Apothekereigenschaft und ohne Abs-2-Bereich liefert die Funktion `true` für eine 72-Stunden-Woche.
Vorschlag: `Lage` und KV-Zulassung als Eingaben; ohne sie `offen`.

### K1-6 § 19f: Fristende an einem freien Tag nicht verschoben, „ja“ kommt zu früh
`AZG/Zeitguthaben19e.lean:181` (`fristAusgleich`), `:191` (`wahlrechtAbs3`), `:149` (`wahlrechtAbs1`), Kopf Zeile 67.
§ 19f Abs 2 „binnen sechs Monaten“, Abs 1 „binnen vier Wochen festzulegen ... binnen 13 Wochen zu gewähren“: hier muss der Arbeitgeber handeln. AGENTS verlangt dann bei freiem Endtag `offen`.
Beispiel 1: Überstunden April 2027, Ende 31. 10. 2027 (Sonntag; 1. 11. Feiertag), Verschiebung bis 2. 11.; `wahlrechtAbs3` sagt schon am 1. und 2. 11. `ja`.
Beispiel 2: Beginn 4. 1. 2027, 52 Wochen: +28 Tage ist Sonntag, 1. 8. 2027; Festlegung am Montag gilt als verspätet.
Vorschlag: über `Grundlagen/Fristende` rechnen, beide Enden offen lassen; Satz „Der bloße Fristablauf verschiebt sich nicht“ anpassen; Tests mit Wochenende.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 § 19b wird in vielen Funktionen nicht geprüft
`AZG/Teilzeit19d.lean` (`informationVerletzt`, `schadenersatz`, `zuschlagProzent`, `minutenMitKvSatz`, Gleitzeit, `zeitausgleich`, `abgeltungsart`, `bemessungsMinuten`, `verboteneBenachteiligung`, `sozialleistungMindestCent`), `AZG/Zeitguthaben19e.lean` (`abzugeltendeMinuten`, `abgeltungCent`, `zeitpunktWirksam`). `gilt` nur in `ausmassAenderungWirksam`, `lageAenderung`, `mehrarbeitPflicht`, `zuschlagNormal`, `wahlrechtAbs1/3`.
§ 19b Abs 2: nicht anzuwenden bei Gebietskörperschaft oder Gemeindeverband. Ein Gemeindebediensteter bekommt 25 Prozent bzw. 100 Euro.
Vorschlag: `gilt` vorschalten oder die Voraussetzung im Namen und Kommentar jeder Funktion nennen.

### K2-2 `zuschlagProzent` übergeht Abs 3d
`AZG/Teilzeit19d.lean:316`.
Abs 3d: Bei mehreren Zuschlägen „gebührt nur der höchste“. Mit `kvNach3f = some 50` und `andere = [100]` kommt 50. Umgekehrt ergibt `frei = offen` mit `andere = [100]` `none`, obwohl 100 sicher ist.
Vorschlag: `some p => some (andere.foldl max p)`.

### K2-3 `informationVerletzt` antwortet für Zeiten vor der Regel
`AZG/Teilzeit19d.lean:219`.
Nur `!freiWerdend` wird vor dem 1. 1. 2024 `offen`; für frei werdende Stellen rechnet die Funktion auch 1995. Die Fassung von 2003 (NOR40034225) hat keinen Abs 2a. Außerdem ist „bei Ausschreibung“ keine Eingabe.
Vorschlag: Stichtag für den alten Teil (Gegen die alte Fassung prüfen, ab wann die Pflicht bei frei werdenden Stellen gilt), Ausschreibung als Eingabe.

### K2-4 Antwort zur Mehrarbeit ohne Notfall
`Fragen/TeilzeitUndDienstplan.lean:27-30`.
„Sprechen wichtige Gründe auf Ihrer Seite dagegen, müssen Sie nicht.“ Im Notfall (§ 20) fallen die Erfordernisse nach Z 1 und 2 weg (nur Z 3 bleibt). Wer sich auf die Antwort verlässt, verweigert zu Unrecht.
Vorschlag: „In einem Notfall gelten manche dieser Voraussetzungen nicht. Wichtige Gründe auf Ihrer Seite zählen aber auch dann.“

### K2-5 Antwort und Befund zu Plusstunden zu glatt
`Fragen/TeilzeitUndDienstplan.lean:50-54`, `site/befunde.md:108`.
§ 19e Abs 1: Der KV kann die Kündigungsfrist verlängern, abgegolten wird nur, was nicht **verbraucht** wird. In der Antwort fehlt „und Sie die Stunden in dieser Zeit verbrauchen“; Befund ohne KV-Fall, ohne Verfall/Verjährung und ohne Ausnahmen (§ 19b Abs 2 und 4).

### K2-6 Antwort zum Dienstplan nennt nur die Frist
`Fragen/TeilzeitUndDienstplan.lean:39-42`.
Auch mit zwei Wochen Vorlauf braucht es Vorbehalt, sachlichen Grund, keine entgegenstehenden Interessen oder Vereinbarung. Der Satz „Nein, im Normalfall nicht ... Ausnahme“ legt nahe, mit zwei Wochen sei alles erlaubt. „Eigene Frist“ gilt im KV nur für tätigkeitsspezifische Erfordernisse.
Vorschlag: „Und auch mit zwei Wochen Vorlauf nur, wenn ...“ als Satz ergänzen.

### K2-7 Antwort zum Zuschlag ohne die Überstundengrenze
`Fragen/TeilzeitUndDienstplan.lean:15-18`.
„Sie bleiben länger“: Über der täglichen oder wöchentlichen Normalarbeitszeit sind es Überstunden mit 50 Prozent, nicht 25. „Kalendervierteljahr“ verschweigt den „anderen festgelegten Zeitraum“.

### K2-8 `wahlrechtAbs3` und `pausenZahl` sagen mehr als die Norm
`AZG/Zeitguthaben19e.lean:191`: § 19f Abs 2 gilt nur für Überstunden, „für die Zeitausgleich gebührt“. Ohne diese Eingabe `ja`, auch wenn Geld gebührt.
`AZG/HausbetreuungApotheken19.lean:215`: Abs 4 nennt Pausen nur für **verlängerte** Dienste bis 25 bzw. 32 Stunden; die Funktion gibt 2 für jeden kurzen Dienst und 3 bis 34 Stunden.

### K2-9 Kann-Regeln als automatisch
`AZG/HausbetreuungApotheken19.lean:144` (`hoechstDienst`): Z 2 „wobei eine weitere Verlängerung ... bis zu zwei Stunden ... zugelassen werden kann“; mit `kvZ2` und Mittagssperre werden 34 Stunden ohne eigene Zulassung gegeben (nur bis 2019).
`AZG/OeffentlicherVerkehr18.lean:270` (`ruheNach18a`): Die Verkürzung auf 8 und auf 6 Stunden sind zwei Zulassungen; eine einzige Bool-Zulassung öffnet beide.

## K3: fehlende Prüfung

* **K3-1** `AZG/OeffentlicherVerkehr18.lean:203` (`gruppe`): § 18 Abs 1 verlangt „In dem öffentlichen Verkehr dienenden Unternehmen“ als gemeinsame Voraussetzung aller Ziffern; keine Eingabe und kein Hinweis am Typ. Eine private Werksbahn oder ein Werkshafen wird eingeordnet. (Wenn gewollt als Annahme: im Kommentar von `Taetigkeit` sagen.)
* **K3-2** `@nicht-modelliert`, die nicht tragen: `p18a/abs2` (`OeffentlicherVerkehr18.lean:132`, Verweis auf §§ 13c und 14 mit Folge für Obusfahrer; eigene Module rechnen sie, also verknüpfen) und `p19a/abs5/satz2` (`HausbetreuungApotheken19.lean:89`, schließt § 12a Abs 4 bis 6 aus; `Nachtarbeit12a` gäbe sonst Zusatzruhe).
* **K3-3** `HausbetreuungApotheken19`: `weitereUeberstundenHoechstens`, Ruferreichbarkeit, Vertretung und `ruheVerlaengerung` haben die Apothekereigenschaft (§ 19a Abs 1) nicht als Eingabe.
* **K3-4** Übersichtsseiten nicht mitgezogen (AGENTS „Übersichtsseiten mitziehen“; Bericht schweigt). Vorschlag für `site/fristen.md` (Arbeit): „Neuer Dienstplan: mindestens 2 Wochen vor der Woche mitteilen (§ 19c Abs 2 Z 2 AZG)“; „Zeitausgleich für Überstunden: binnen 6 Monaten, sonst wählen Sie (§ 19f Abs 2 und 3)“; „Zeitguthaben bei langer Durchrechnung: 4 Wochen festlegen oder 13 Wochen gewähren (§ 19f Abs 1)“; „Ankündigung des selbst gewählten Ausgleichs: 4 Wochen“. Für `site/betraege.md`: „Stelle mit mehr Stunden nicht mitgeteilt: 100 Euro (§ 19d Abs 2b)“. Dazu je ein Satz im Übersichtsmodul und Test.
* **K3-5** Toter Verweis § 19a Abs 9 Satz 4: bestätigt. NOR40196089 (bis 31. 8. 2018) Abs 8 mit Z 1 und Z 2; NOR40206205 (ab 1. 9. 2018) ohne Ziffern; BGBl. I Nr. 53/2018, Anordnung 14 „§ 19a Abs. 8 lautet:“, Abs 9 blieb; geltende Fassung NOR40243245 verweist weiter. Damit Kandidat für die Fehlerseite: Issue und `site/fehler/*.md` (Regel 8a) fehlen.
* **K3-6** Unmögliche Eingaben und Randtests: `ausgleichImDreimonatszeitraum` sagt `ja`, wenn der Ausgleich vor der Mehrarbeit liegt; `sozialleistungMindestCent` mit `normal = 0` gibt 0; keine Tests an Wochenenden (§ 19f), für KV-Fälle in § 18j/§ 18d und für Eilfall/KV-Frist im Baum.

## K4: Text

* **K4-1** `AZG/HausbetreuungApotheken19.lean:70`: „Zu § 19a sagt der eine Rechtssatz nichts dazu.“ ist verstümmelt. Vorschlag: „Rechtsprechung zu diesem Verweis wurde nicht gefunden.“
* **K4-2** `AZG/HausbetreuungApotheken19.lean:257` (`endeFruehestens`, Folgetag): Lesart nicht als solche benannt.
* **K4-3** `theorem azg_benachteiligung` gibt es zweimal (`Teilzeit19d.lean:441`, `Ueberstunden7.lean:608`; verschiedene Namensräume, kein Fehler beim Bauen, aber `doppelte-saetze` meldet es). Umbenennen.
* **K4-4** `AZG/Teilzeit19d.lean:92`: Bei C-660/20 fehlt, dass die schlechtere Behandlung entgegensteht. Die Zuschlagsantwort erwähnt die Folge aus dem EuGH nicht.
* **K4-5** Baum „hinnehmen“: kein Hinweis auf Nacht-, Sonntags- und Schutzverbote (Schwangere, Jugendliche).
* **K4-6** `minutenMitKvSatz`: dass „die ersten“ Mehrarbeitsstunden den KV-Satz haben, ist eine Lesart und steht nicht als solche da.

## Antworten auf die Fragen

* **0** Alle 21 Dokumentnummern aus `stellen.md` stehen in `stand/AZG-10008238.json`, mit § und Dateien; gegenüber `main` ging nichts verloren, keine fremden Nummern in den Modulen. `@key` ohne oder mit halber Rechnung: siehe K1-3, K1-4, K2-1, K3-2.
* **0a** Vollständig.
* **1** Vier Ziffern, Zwei-Wochen-Rechnung, Abs 3 Satz 1 und 2, §-20-Liste, zehn Tage, Anzeige (vor 1. 8. 2017 `offen`) stimmen. „muss“ zum Vorbehalt ist durch RS0110659 gedeckt. Offen: K2-6, Baum K1-1/K1-2. Am Rand: eine nicht eingehaltene längere KV-Frist bei 14 Tagen Vorlauf ergibt `zulaessig`.
* **2** Abs 1 bis 3, 3c (38,5 Stunden: 90 Minuten), 3e, Abs 4, 6 bis 8 nachvollzogen; 3d K2-2, Stichtage K2-3, Grenze zur Überstunde in der Antwort K2-7. EuGH-Urteile über cellar geprüft (K4-4). Entscheidung des OGH dazu in meiner Suche nicht gefunden.
* **3** KV-Verlängerung mit Verbrauch und 50 Prozent nur für Normalarbeitszeit stimmen; halber Zeitraum richtig gerundet. Fristen K1-6, Eingabe K2-8.
* **4** Alle Zahlen zu § 19a, Auslauf 31. 12. 2019: siehe K1-5, K2-8, K2-9, K3-3; Verweis Abs 9: K3-5 (Urteil: echter toter Verweis).
* **5** Zahlen (21, 7, 14, 10 Tage, 77, 84, 42, 14 Stunden, 900/2000) stimmen. BV nur ohne KV richtig, nicht für 18f ff. verlangt. 22 bis 5 Uhr und Ruhefolge passen (Lesart benannt); § 18j K1-4; `@nicht-modelliert`: K1-3, K3-2; 19a Abs 3 ist reine Ermächtigung.
* **6** Kein Blatt rät ohne Warnung zum Verweigern. Elternteilzeit und Kollektivnorm führen zu „nachfragen“ (richtig). Fehler: K1-1, K1-2; BV nach § 97 ArbVG und Zustimmung durch Schweigen werden nicht gefragt (letzteres nicht geprüft).
* **7** Nur per Suche: in `Pruefungen/Arbeitsvertragscheck` steht ausdrücklich, dass Teilzeit-Mehrarbeit nicht geprüft ist; in `AngG`, `Fragen.lean`, `LAG/Arbeitszeit`, `ArbVG`, `MSchG` kein widersprechender Treffer. Nicht zeilenweise verglichen.
* **8** `stellen.py --bericht` §§ 18 bis 20: 235 Stellen, 0 ohne Nennung. Zu den `@nicht-modelliert`-Zeilen: K1-3, K3-2; die übrigen (18b Abs 2, 18c Abs 2 Satz 1, 18e, 19a Abs 2c Satz 2, Abs 3) tragen.
* **9** Die sechs Fragen und zwei Befunde: Antworten klar zuerst, Alltagssprache; Lücken K2-4 bis K2-7. Fristen/Beträge: K3-4. Die Modultabelle habe ich nicht gesondert abgeglichen.
* **10** Zitate: `tools/zitate.py` online für die sechs neuen Module OK. Gelesene Rechtssätze passen zum Modultext; 9 ObA 57/22f (Schriftform offen gelassen) und OLG Innsbruck 13 Ra 17/25k richtig wiedergegeben.
* **11** Eigene Suche Justiz und VwGH (§§ 19c, 19d, 19f): keine übersehene tragende Entscheidung. VwGH Ra 2020/08/0042 und Ro 2021/03/0010 zu § 19d nicht gelesen.
* **A** Übergangsrecht: K2-3; § 19a Auslauf und § 18f-Beginn (16. 7. 2008) richtig.
* **B** Namensdoppel K4-3, fehlende Randtests K3-6.
* **C** Siehe Frage 10; nur die genannten Entscheidungen im Volltext.
* **D** Keine lokalen Pfade oder privaten Namen gefunden; keine veröffentlichten Ergebnisse geändert, daher zu Recht keine Zeile in `CORRECTIONS.md`. `site/build.py` und `tools/DotExport.lean` je zwei ergänzte Zeilen.
* **E** `stellen.py --streng`: 0 Fehler, 18 Warnungen (keine zum AZG angezeigt). `hinweise.py`: 0 Fehler. `zitate.py --offline`: OK (6 Dokumente ohne Text). `zitate_gate.py`: kein Fehler über dem Bestand. `check_sources.sh --ohne-tests`: OK. `kernlogik.py`: 0 harte Verstöße. `doppelte-saetze`: K4-3.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `abs2Erfasst`, `abs3Trifft`, `abs4Trifft` | § 19b | stimmt |
| `voraussetzungen`, `fristErfuellt` | § 19c Abs 2, 3 | stimmt (Randfall bei Frage 1) |
| `giltTrotz20`, `anzeigeInOrdnung` | § 20 | stimmt |
| `mehrarbeitPflicht` | § 19d Abs 3 | stimmt |
| `zuschlagProzent` | § 19d Abs 3a bis 3f | Abweichung K2-2 |
| `informationVerletzt`, `schadenersatz` | § 19d Abs 2a, 2b | K2-3; Ersatz stimmt |
| `abzugeltendeMinuten`, `zuschlagNormal` | § 19e | stimmt |
| `wahlrechtAbs1`, `wahlrechtAbs3`, `fristAusgleich` | § 19f | Abweichung K1-6, K2-8 |
| `zugelassen` | § 18 Abs 5 | stimmt |
| `gruppe` | § 18 Abs 1 | Abweichung K3-1 |
| `ruheNach18a` | § 18a | K2-9 |
| `ruheLuftverkehr` | § 18d | Abweichung K1-3 |
| `mindestpause`, `fahrzeitZulaessig` | §§ 18h, 18i | Zahlen stimmen, § 18j fehlt (K1-4) |
| `ruhefolgeZulaessig` | § 18g | stimmt (Lesart benannt) |
| `hoechstDienst`, `einzelwochenZulaessig`, `pausenZahl`, `folgendeRuhe` | § 19a | K2-9, K1-5, K2-8; `folgendeRuhe` vertretbar |

## Nicht geprüft

* Bauen, Gate, Mutation (auch die Mutationstabelle des Autors), Seitenbau, gerendertes SVG.
* Mehrere in den Modulen genannte Rechtssätze (u. a. RS0129111, RS0109526, RS0051784, RS0120428, RS0116830, RS0012675, RS0128165, RS0118916, RS0117229, RS0119868) und Gesetzesmaterialien.
* Die oben genannten VwGH-Entscheidungen zu § 19d; VwGH zu §§ 19e, 19f nicht erneut gesucht.
* Frage 7 nur per Textsuche; Modultabelle der Fragen nicht abgeglichen.

## Erledigung

Alle 27 Befunde gegen den Normtext geprüft. Alle trafen zu und sind eingearbeitet; keiner wurde abgelehnt. Funktionen ohne Modulangabe liegen in
`AZG/`. Vor dem 1. September 2018 geben die Funktionen zu §§ 19c bis 19g keine Antwort (Eingangsprüfung § 19b).

| Befund | Lösung | Beispiel |
|---|---|---|
| K1-1 | Baum fragt getrennt nach Frist, eigener Frist aus Kollektivvertrag oder Betriebsvereinbarung und Notfall (drei Bedingungen); `nachModell` variiert beide Eingaben. Bild neu. | Mitteilung eine Woche vorher, eingehaltene eigene Frist: vorher „nein“, jetzt weiter zur Interessenfrage |
| K1-2 | „Arbeiterin oder Arbeiter in der Land- und Forstwirtschaft“, „Hausbesorgung nach dem Hausbesorgergesetz“. | Angestellte in der Landwirtschaft: vorher „gilt nicht für Sie“ |
| K1-3 | `ruheLuftverkehr` hat die Eingaben Kollektivvertrag nach § 12 Abs 2 und weitere Maßnahmen; Zeile `@nicht-modelliert` entfällt. | 9 Stunden mit solchem KV und Maßnahmen: vorher unzulässig, jetzt verkürzt |
| K1-4 | `pauseGenuegt`, `fahrzeitZulaessig` mit Angabe grenzüberschreitend und abweichender KV, dann `offen`. | Inlandspersonal, 10 Stunden Fahrzeit, abweichender KV: vorher `nein`, jetzt `offen` |
| K1-5 | `einzelwochenZulaessig` verlangt `Lage` und KV-Zulassung, sonst `offen`. | 72 Stunden ohne Zulassung: vorher ja, jetzt `offen` |
| K1-6 | §§ 19f: Fristen über `Grundlagen.Fristende` mit Regel als Parameter (§ 903 ABGB, Handlung des Arbeitgebers). | Überstunden April 2027: Ende Sonntag 31. 10., Feiertag 1. 11., also 2. 11.; am 1. und 2. 11. kein Wahlrecht, ab 3. 11. ja. Durchrechnung ab 4. 1. 2027, 52 Wochen: Festlegung am 2. 8. rechtzeitig |
| K2-1 | Eine gemeinsame Eingangsprüfung `Dienstplan19b.gilt` in allen ergebnisfeststellenden Funktionen; reine Rechenfunktionen nennen die Voraussetzung im Kommentar. | Gemeindebedienstete: vorher 100 € Schadenersatz und 25 %, jetzt `offen`/`none` |
| K2-2 | Mehrere Zuschläge: der höchste (Abs 3d); bei offenem Freizeitausgleich gilt ein sicherer höherer Zuschlag. | KV 50 %, anderer 100 %: vorher 50, jetzt 100 |
| K2-3 | Ausschreibung ist Eingabe; neue Stellen vor 2024 `offen`, alles vor 1. September 2018 `offen`. Die Fassungen 2000 bis 2012 haben keinen Abs 2a; er gilt seit 1. Jänner 2016 (§ 34 Abs 30). | Frei werdende Stelle 2015: vorher `ja`, jetzt `offen` |
| K2-4 | Antwort zur Mehrarbeit nennt den Notfall und dass wichtige Gründe auch dann zählen. | Notfall ohne Vertragsgrundlage: Pflicht `ja`; mit entgegenstehendem Grund `nein` |
| K2-5 | Antwort und Befund nennen Kollektivvertrag mit längerer Kündigungsfrist (nur Verbrauchtes entfällt), Ausnahmen, Verfall und Verjährung. | 600 Minuten, verlängerte Frist, 200 verbraucht: 400 abzugelten; Gemeindedienst: keine Aussage |
| K2-6 | Antwort nennt Änderungsrecht, sachlichen Grund, Interessen und Abmachung auch bei eingehaltener Frist. | Zwei Wochen Vorlauf ohne Vorbehalt: unzulässig |
| K2-7 | Antwort nennt Überstunden mit 50 Prozent und den festgelegten Dreimonatszeitraum. | Tag mit 10 bei 8 Stunden Grenze: 120 Überstunden-Minuten |
| K2-8 | `wahlrechtAbs3` fragt, ob Zeitausgleich gebührt; `pausenZahl` nur für verlängerte Dienste, über 32 Stunden keine Zahl. | Geld gebührt: vorher `ja`, jetzt `nein` |
| K2-9 | `hoechstDienst` mit eigener Zulassung der weiteren Verlängerung; `ruheNach18a` mit zwei getrennten Zulassungen. | Nur die Zulassung für 8 Stunden: 6 Stunden bleiben unzulässig |
| K3-1 | `gruppe` fragt, ob das Unternehmen dem öffentlichen Verkehr dient. | private Werksbahn: keine Einordnung |
| K3-2 | `obusPausenOk`, `obusTagHoechst` rechnen § 18a Abs 2 über §§ 13c und 14; § 19a Abs 5 Satz 2 schließt die Zusatzruhe nach § 12a aus. Beide `@nicht-modelliert`-Zeilen entfallen. | |
| K3-3 | Apothekereigenschaft ist Eingabe bei Überstunden, Rufbereitschaft, Vertretung und Ruheverlängerung. | |
| K3-4 | `site/fristen.md` (neuer Dienstplan, Zeitausgleich samt 4 und 13 Wochen), `site/betraege.md` (100 €), je mit Satz im Übersichtsmodul; Tests nachgezogen. | |
| K3-5 | Seite `site/fehler/azg-19a-abs-9-verweis-abs-8.md` (ohne Issue), beide Fassungen und BGBl. I Nr. 53/2018. | |
| K3-6 | Ausgleich vor der Mehrarbeit `offen`; `normal = 0` keine Zahl; Randtests mit Wochenende, KV-Fällen §§ 18d, 18j, Notfall und KV-Frist im Baum. | |
| K4-1, K4-2 | Satz berichtigt; Lesarten zu § 19a als „Wortlautfragen ohne eigenen Rechtssatz“ benannt. | |
| K4-3 | Satz heißt `azg_teilzeit_benachteiligung`. | |
| K4-4 | C-660/20: schlechtere Behandlung steht entgegen; die Zuschlagsantwort nennt, dass die Folge offen ist. | |
| K4-5 | Blatt „ja“ nennt Nacht-, Sonntags- und Schutzverbote. | |
| K4-6 | „die ersten“ Mehrarbeitsstunden als Lesart benannt. | |

Nicht eingearbeitet, weil kein nummerierter Befund: längere eigene Ankündigungsfrist aus Kollektivvertrag, die bei 14 Tagen nicht eingehalten ist
(Frage 1, „am Rand“).

VwGH Ra 2020/08/0042 und Ro 2021/03/0010 zitieren nach ihren Rechtssätzen § 19d nur am Rande.

### Offen

* Nicht erneut geprüft: RS0129111, RS0109526, RS0051784, RS0120428, RS0116830, RS0012675, RS0128165, RS0118916, RS0117229, RS0119868.
* Die Vorgabe von höchstens 15 Entscheidungsabrufen wurde überschritten (etwa 23, ein Suchlauf holte alle Treffer mit Text). Die
  RIS-Abrufe insgesamt: etwa 55 bis 60 von 80.

### Prüfungen

Ohne Gate und ohne Vollbau. Gebaut mit `--wfail`: die geänderten Module und ihre Aufrufer. `check_sources.sh --ohne-tests`, `zitate_gate.py`,
`hinweise.py --nur-fehler`, `stellen.py --streng`, `kernlogik.py`, `hash_gate.py`, `test_ris.py`, `test_gesetze.py`, die Übersichtstests,
`site/build.py --check-only` (ohne Meldung zu AZG) und die Prüfungen auf doppelte Satznamen: grün.

### Mutation (`-j 1`, geänderte und neue Funktionen der Rechtsmodule und des Baums)

398 gültige Mutanten, im ersten Lauf 386 getötet und 12 überlebt (58 ungültig). Drei Sätze ergänzt (Zuschlag 24 Prozent, Fristende am Karfreitag,
einzelne Wochen ab 1. Jänner 2018); sie töten vier. Die übrigen acht ändern das Ergebnis nicht: vertauschte Argumente einer symmetrischen
Funktion (2), ein unerreichbarer Grenztag (1), Startwerte eines Höchstwerts ohne Wirkung (3), `kvKannAbweichen` und `auswaertig` sind
dieselbe Funktion (2). Die Funktionen der Fragen wurden nicht mutiert.

## Gate

Volles Gate am 27. Dezember 2026 auf `4b329b499`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
