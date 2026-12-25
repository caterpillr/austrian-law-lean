# Review: Übersichtsseite Jugendschutz (Commit d478b1e45)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Geprüft am 25. Dezember 2026 an den Geltenden Fassungen im RIS (alle verlinkten Paragraphen und die neun Gesetze als Ganzes). Nichts gebaut, keine Mutation, kein Gate, keine Sichtprüfung. **Urteil: ‚nicht reif‘.** Zwei Zellen oder Sätze erlauben mehr, als das Gesetz erlaubt, und beide Fehler stecken auch im Modell.

## K1: falsche Aussage

**K1-1 Vorarlberg, öffentliche Veranstaltung: ‚keine Uhrzeit im Gesetz‘.**
§ 12 Abs 1 Vbg. KJG: „Kinder und Jugendliche dürfen sich zu folgenden Zeiten nicht an allgemein zugänglichen Orten aufhalten“. Ein öffentliches Zeltfest ist ein allgemein zugänglicher Ort. § 15 (Ausschluss durch den Veranstalter) kommt hinzu und ersetzt § 12 nicht. Auch oesterreich.gv.at nennt für Vorarlberg nur die allgemeinen Zeiten, ohne Ausnahme für Veranstaltungen. Der Fehler kommt aus dem Modell: `Ort.veranstaltung` setzt `allgemeinZugaenglich := false`, obwohl sich die Merkmale laut `Grundlagen.Ort` nicht ausschließen. Deshalb gibt `VbgKJG.aufenthaltErlaubt` immer `true`, und `veranstaltung_vorarlberg` beweist das Artefakt. Nach der Seite dürfte ein 13-Jähriger allein um 3 Uhr auf dem Fest sein.
*Vorschlag:* Zelle ‚zu denselben Zeiten wie draußen; der Veranstalter kann zusätzlich ausschließen‘. In `VbgKJG.aufenthaltErlaubt` öffentliche Veranstaltungen mitprüfen, den Satz umkehren, CORRECTIONS ergänzen.

**K1-2 Tirol, Übernachten: ‚Unter 16 … Ohne sie geht es bei Schule, Beruf, Ferialpraxis oder Reisen‘.**
Die Ausnahme in § 16 Abs 6 TJG gilt nur für „Jugendliche bis zum vollendeten 16. Lebensjahr“. Jugendliche sind erst ab 14 (§ 11 Abs 2). Kinder unter 14 dürfen nach Abs 5 nur mit Aufsichtsperson nächtigen. `TJG.naechtigungVerboten 12 false true true` ergibt `false`, also falsch.
*Vorschlag:* im Modell `alter < 14` ohne Ausnahme, mit Sätzen für 13 und 14. Seite: ‚Unter 14 nur mit Aufsichtsperson. 14- und 15-Jährige dürfen ohne sie bei …‘.

**K1-3 Niederösterreich: ‚aus rechtfertigendem Grund, zum Beispiel Heimweg‘.**
§ 15 Abs 2 NÖ JG sagt nur „oder wenn ein rechtfertigender Grund vorliegt“. Der Heimweg steht dort nicht, auch sonst nirgends im Gesetz. Dieselbe falsche Behauptung steht schon in `site/befunde.md` (Zeile 535) und in `Fragen/JugendschutzLaender` (‚nennt das Gesetz ausdrücklich nur in … Niederösterreich‘).
*Vorschlag:* in der Zelle ‚zum Beispiel Heimweg‘ streichen, die beiden anderen Stellen berichtigen.

## K2: irreführend oder wesentliche Einschränkung fehlt

**K2-1 Kärnten, ‚ausnahmsweise auch Jüngere‘.** § 4 Abs 2 K-JSG gilt nur für die Aufsicht über Kinder (unter 14). Er gilt nur vorübergehend und in begründeten Ausnahmefällen, und die Aufsichtsperson muss mindestens zwei Jahre älter sein. So liest eine 15-Jährige, ein Freund könne sie begleiten. *Vorschlag:* ‚für Kinder unter 14 ausnahmsweise auch eine mindestens zwei Jahre ältere Person‘. `ausnahmeAufsichtFuerKind` verlinken.

**K2-2 Kärnten, Gasthaus.** § 8 Abs 1 nennt Gastgewerbebetriebe neben den allgemein zugänglichen Orten. Der triftige Grund in Abs 2 nennt nur die allgemein zugänglichen Orte. Die Seite sagt das bei Veranstaltungen, beim Gasthaus aber nicht. `Uebersicht.gasthaus` rechnet für Kärnten mit `Ort.strasse` und lässt den Grund gelten. *Vorschlag:* ‚zu denselben Zeiten; der triftige Grund steht nur für allgemein zugängliche Orte‘ (Lesart kennzeichnen), Modell angleichen.

**K2-3 Salzburg, Kino und Theater.** ‚Mit den Eltern gilt keine dieser Uhrzeiten … Bei Veranstaltungen in Tirol …‘ ist unvollständig. Nach § 28 Abs 1 S.JG verlängern sich die Zeiten in Begleitung nur um eine Stunde. Ein 11-Jähriger darf also auch mit Eltern keine Vorstellung besuchen, die nach 22 Uhr endet. Außerdem müssen Kinder bis sechs Jahre dort immer begleitet sein. Die Ausnahme für Kinderveranstaltungen bis 20 Uhr (§ 33 Abs 2) gilt für Filme nicht. Die Korrektur 2 und der Docstring zu `eltern_begleitung_ausgehzeit_erlaubt` nennen nur Tirol. *Vorschlag:* Satz ergänzen: ‚in Salzburg für Kino und Theater auch mit Eltern (eine Stunde länger)‘.

**K2-4 Nikotinbeutel ‚offen‘.** ‚Offen‘ ist vertretbar. Die Erklärung ‚nennt Nikotinbeutel nicht ausdrücklich‘ plus nur ein Verkaufsverbot lässt aber an erlaubten Besitz denken. Burgenland § 11 Abs 2, Kärnten § 12 Abs 4 und Niederösterreich § 18 Abs 4 verbieten Stoffe, die „Süchtigkeit“ hervorrufen können. Vorarlberg § 16 Abs 3 lit b nennt „Abhängigkeit“, lit a „verwandte Erzeugnisse“. § 2b TNRSG (Fassung 20. 8. 2026, verwandte Erzeugnisse samt tabakfreien Nikotinerzeugnissen) verbietet nur den Verkauf, nicht das Schenken. *Vorschlag:* ‚Offen heißt nicht erlaubt: Die allgemeinen Verbote für süchtig machende Stoffe können Beutel erfassen.‘

**K2-5 Spalte ‚Schnaps‘.** Mischgetränke und Alkopops mit gebranntem Alkohol fehlen. Sie sind ebenfalls erst ab 18 erlaubt (z. B. § 18 Abs 2 NÖ JG, § 8 Abs 1 Oö. JSchG). *Vorschlag:* Spaltenkopf ‚Schnaps, auch gemischt (Alkopops)‘.

**K2-6 Eltern dürfen strenger sein.** Die Seite sagt das nur für die Steiermark. Die Pflicht, nötige Einschränkungen aufzuerlegen, steht auch anderswo (z. B. § 5 Abs 1 Bgld JSchG, § 18 Abs 1 S.JG). *Vorschlag:* ein Satz über der ersten Tabelle: ‚Das sind Höchstzeiten. Eltern dürfen weniger erlauben.‘

**K2-7 ‚Alle Zeiten beginnen wieder um 5 Uhr früh‘.** § 14 TJG (Veranstaltungen) und § 16 Abs 2 TJG (Gasthaus) nennen keinen Beginn. Das ist Auslegung. Der Paketbericht nennt nur § 14, die Seite keinen von beiden. *Vorschlag:* ‚Die Sperrzeiten enden um 5 Uhr; bei Tirols Gasthaus- und Veranstaltungsregeln nehmen wir das an.‘

**K2-8 Ausweis.** ‚sollte es belegen können‘ schwächt eine Pflicht ab: „nachzuweisen“ (z. B. § 4 Bgld JSchG, § 4 WrJSchG, § 3 Abs 2 K-JSG). In Kärnten gilt ohne Nachweis die Vermutung, dass das Alter fehlt. *Vorschlag:* ‚Im Zweifel müssen Sie Ihr Alter nachweisen.‘

**K2-9 Andere Seiten widersprechen der Korrektur 3.** `site/altersgrenzen.md` (Zeile 155) sagt weiterhin, in allen neun Ländern sei unter 18 ‚kein Tabak oder Nikotin (weder kaufen noch besitzen noch konsumieren)‘. `TNRSG/Jugendliche` (‚Abgabe von Nikotinprodukten‘ in jedem Land verboten) und `site/befunde.md` (‚Nikotin genau ab 18‘) sagen dasselbe. *Vorschlag:* dort ‚Tabak und E-Zigaretten; Nikotinbeutel in vier Ländern nicht eigens genannt‘.

## K3: Modell, Test, Beleg

**K3-1 Test nur teilweise an das Modul gebunden.** Gebunden sind die Uhrzeiten, die Jugendorganisation und die Alkoholtabelle. Nicht gebunden sind die ganze Tabelle Gasthaus/Veranstaltungen, die Spalte ‚Allein länger draußen‘ und der Fließtext. Dafür gibt es nur Prüfsummen. Drei Änderungen, die nach Erneuern der Summen mit `--summen` nicht auffielen: (a) Salzburg ‚der Heimweg zählt hier‘; (b) Tirol Übernachten ‚Unter 12‘; (c) bei Burgenland oder Wien ‚Leitung einer Jugendorganisation ab 30‘ (Alter 0 wird übersprungen). Ohne neue Summen fällt jede Textänderung auf, abgesehen von Zeilenenden.

**K3-2 Vorarlberg, Jugendleitung.** § 8 Abs 1 lit c verlangt ‚im Rahmen von Veranstaltungen‘ der Organisation und eine Ausbildung. `VbgKJG.istAufsichtsperson` prüft beides nicht und nennt es nicht als Annahme.

**K3-3 `VbgKJG.uebertretung16`.** Die Testkauf-Ausnahme (§ 21 Abs 2 zweiter Halbsatz) fehlt und steht nicht unter ‚Nicht modelliert‘. `medizinisch` ist fest `false`; die ärztliche Verschreibung lässt sich nicht eingeben.

**K3-4 Stille Eingaben.** `SJG.aufenthaltErlaubtW` und `TJG.aufenthaltErlaubtW` übergehen `behoerdlichBeschraenkt`: Ein Bescheid ändert nichts. § 25 Abs 2 S.JG (Nachtlokale) fehlt unter ‚Nicht modelliert‘.

**K3-5 Aussagen ohne Modell**, die gebunden werden sollten, in dieser Reihenfolge: § 28 S.JG (K2-3); schriftliche Zustimmung § 5 Abs 1a Oö. JSchG; die Ausnahmen in § 15 StJG; die Kärntner Promillegrenze (gibt es schon: `bierWeinKonsumMitPromilleErlaubt`, nur verlinken); Sonderregeln für Verheiratete und Dienstleistende.

## K4: Form

- **K4-1** `JugendschutzUebersicht` fehlt in `FRAGEN_GRUPPE` (`site/build.py`).
- **K4-2** Docstring `gasthaus_begleitet` ist unverständlich (‚außer in Salzburg und Tirol bereits als Ausgehzeit‘); zwei Teile gelten nur für Tirol.
- **K4-3** ‚Ab 16 gibt es noch Grenzen‘: besser ‚Mit 16 und 17‘.
- **K4-4** Salzburg ‚manche Jugendveranstaltungen‘: auch Tanzveranstaltungen für Kunst oder Brauchtum ab 14.
- **K4-5** Tirol, Veranstaltung: 14- und 15-Jährige mit Aufsichtsperson haben keine Uhrzeit; das steht nicht in der Zelle.
- **K4-6** Salzburg, Begleitung: Wer am Verstoß verdient, zählt nicht (§ 22 Abs 1 Z 3).

## 1. Die 36 Zeilen

| Tabelle | Land | Ergebnis |
|---|---|---|
| Ausgehzeit | Burgenland | stimmt |
| | Kärnten | stimmt |
| | Niederösterreich | stimmt |
| | Oberösterreich | stimmt |
| | Salzburg | stimmt |
| | Steiermark | stimmt |
| | Tirol | stimmt |
| | Vorarlberg | stimmt |
| | Wien | stimmt |
| Begleitung | Burgenland | stimmt |
| | Kärnten | **Abweichung** K2-1 |
| | Niederösterreich | **Abweichung** K1-3 |
| | Oberösterreich | stimmt (auch Kinder- und Jugendhilfe überträgt; Ausnahme von der Zustimmung für Jugendorganisationen) |
| | Salzburg | stimmt, K4-6 |
| | Steiermark | stimmt |
| | Tirol | stimmt |
| | Vorarlberg | Seite stimmt, Modell K3-2 |
| | Wien | stimmt |
| Gasthaus/Veranstaltung | Burgenland | stimmt |
| | Kärnten | **Abweichung** K2-2 |
| | Niederösterreich | stimmt |
| | Oberösterreich | stimmt |
| | Salzburg | stimmt (Heimweg beim Gasthaus ist Lesart), K4-4 |
| | Steiermark | stimmt |
| | Tirol | stimmt, K4-5, K2-7 |
| | Vorarlberg | **falsch** K1-1 |
| | Wien | stimmt |
| Alkohol/Tabak | Burgenland | Alter stimmt; K2-4, K2-5 |
| | Kärnten | Alter stimmt; K2-4, K2-5 |
| | Niederösterreich | Alter stimmt; K2-4, K2-5 |
| | Oberösterreich | stimmt (Berufsausnahme nicht genannt); K2-5 |
| | Salzburg | stimmt; K2-5 |
| | Steiermark | stimmt; K2-5 |
| | Tirol | stimmt; K2-5 |
| | Vorarlberg | Alter stimmt; K2-4, K2-5 |
| | Wien | stimmt; K2-5 |

Die RIS-Links führen auf die geltenden Fassungen. Die Modell-Links tragen die Zeilen, außer bei den genannten Abweichungen.

- **a) Nächte, ‚bis‘ und ‚ab‘, 5 Uhr:** Keines der neun Gesetze unterscheidet Nächte vor Sonn- oder Feiertagen oder Ferien. Ein Satz dazu wäre nützlich. ‚bis‘ und ‚ab‘ sind richtig. Zu 5 Uhr siehe K2-7.
- **b) Begleitung:** K2-1, K3-2, K4-6; sonst richtig.
- **c) Alkohol, Tabak, Beutel:** K2-4, K2-5. Wasserpfeifen und E-Zigaretten sind überall erfasst.
- **d) Ausnahmen:** Die fünf genannten Länder haben Sonderregeln; Salzburg und Vorarlberg nennen Verheiratete nicht. Oberösterreich, Steiermark, Tirol und Wien haben keine gefunden. Eine Ausnahme für Jugendliche mit eigenen Kindern habe ich in keinem Gesetz gefunden.

## 2. Korrekturen

Korrektur 1 (Veranstaltungen Tirol und Salzburg) stimmt, lässt aber denselben Fehler für Vorarlberg stehen (K1-1). Korrektur 2 (Tirol bis 24 Uhr) stimmt, übersieht Salzburg Kino (K2-3). Korrektur 3 (Beutel) stimmt, ist aber nicht überall nachgezogen (K2-9).

## 3. Gefährliche Aussagen und Rat für Auswärtige

K1-1, K1-2, K1-3, K2-1 bis K2-6. Der Rat, sich nach dem Aufenthaltsland zu richten, ist sicher und als Rat formuliert. § 27 VStG ist richtig wiedergegeben. Er regelt die Zuständigkeit, nicht, welches Gesetz gilt. Die Seite behauptet das auch nicht.

## 4. Aussagen nur mit RIS-Link

Am Text richtig: Bestimmungsrecht und Ausnahmen in der Steiermark, schriftliche Zustimmung in Oberösterreich (‚meist‘), Lokalverbote, Kino und Theater, Trinkgrenzen ab 16, Strafen, Sonderregeln, § 27 VStG. Schwach: Ausweis (K2-8). Was in Lean gehört: K3-5.

## 5. Fehlendes, nach Nutzen

1. Höchstzeiten, Eltern dürfen strenger sein (K2-6).
2. Alkopops und Mischgetränke (K2-5).
3. Ältere Freunde und Erwachsene dürfen Verbotenes nicht weitergeben.
4. Rausch erzeugende Stoffe außerhalb des Suchtmittelgesetzes sind verboten.
5. Glücksspiel, Wetten und Spielautomaten.
6. Kein Unterschied am Wochenende oder in den Ferien.

Eher entbehrlich: die neun Ausweis-Links und der Verweis auf § 27 VStG.

## 6. Verständlichkeit

Sätze kurz, Sie-Form wo angesprochen wird, keine Werkzeugsprache außer ‚Modell‘. ‚Betraute‘ ist Amtsdeutsch; besser ‚Erwachsene, denen die Eltern Sie anvertrauen‘. Die Zellen für Salzburg und Tirol in der dritten Tabelle sind am Handy lang. Tabellen bekommen beim Bau automatisch den scrollbaren Rahmen; am Handy nicht angesehen.

## 7. Module

Die Sätze in `Jugendschutz/Uebersicht` rufen die Fachfunktionen auf. `gasthaus` ist allerdings eine eigene Zusammensetzung (K2-2), und `veranstaltung_vorarlberg` beweist ein Artefakt (K1-1). Wortvergleich: `TJG.veranstaltungErlaubt`, `TJG.gasthausErlaubt`, `SJG.gasthausErlaubt`, `SJG.naechtigungVerboten`, `SJG.veranstaltungErlaubt` und `SJG.straffrei36` passen zum Text. Abweichungen: K1-1, K1-2, K3-2 bis K3-4. Die neun `nikotinbeutelVerboten` passen. Berufs- und Arzt-Ausnahmen sind dort in Oberösterreich und Salzburg genannt. Keine Funktion hat einen Stichtag; die Dateiköpfe nennen die Fassung.

## 8. Rechtsprechung

Acht Suchen und zwei Volltexte. Beim VwGH in den Rechtssätzen kein Treffer. LVwG Burgenland E 064/07/2021.001/004 (27. 9. 2022) betrifft die Elternhaftung beim Rauchen eines über 16-Jährigen, LVwG Tirol LVwG-2014/42/3334-1 (29. 1. 2015) die Aufsichtspflicht zu § 13. Zu Veranstaltungen in Vorarlberg oder zu Nikotinbeuteln habe ich nichts gefunden.

## 9. Fragen

Alle vier sind im Kern richtig, haben höchstens fünf kurze Sätze und doppeln nichts Vorhandenes. Bei den Beuteln ist das Datum 20. August 2026 nicht vom Satz gedeckt, und K2-4 gilt auch hier. `FRAGEN_GRUPPE` fehlt (K4-1).

## 10. Navigation und Werkzeuge

Der Eintrag in `UEBERSICHT_SEITEN` ist da, die verlinkten Module gibt es. `stellen --streng`: 0 Fehler. `hinweise --nur-fehler`: 0 Fehler. `kernlogik`: 0 harte Verstöße, 7 Warnungen. `zitate_gate`: ohne Abbruch, 1495 Fehlzitate bei Bestand 1581. Seitentest: OK, 36 Zeilen. `doppelte-saetze.py`: keine Ausgabe, Ende mit 0.

## RIS-Schreibfehler

§ 8 Abs 1 Oö. JSchG: „ist der der Erwerb“.

## Zahl je Klasse

K1: 3. K2: 9. K3: 5. K4: 6.

- K1-1 Vorarlberg: Zeiten gelten auch bei Veranstaltungen.
- K1-2 Tirol: keine Übernachtungsausnahme unter 14.
- K1-3 Niederösterreich nennt den Heimweg nicht.
- K2-1 Kärnten: minderjährige Aufsicht nur für Kinder, zwei Jahre älter.
- K2-2 Kärnten: Grund beim Gasthaus.
- K2-3 Salzburg: Kino und Theater auch mit Eltern begrenzt.
- K2-4 Beutel: allgemeine Suchtklauseln nennen.
- K2-5 Alkopops fehlen.
- K2-6 Eltern dürfen strenger sein.
- K2-7 5-Uhr-Ende in Tirol ist Auslegung.
- K2-8 Ausweis ist Pflicht.
- K2-9 Altersgrenzen, TNRSG-Befunde und befunde.html widersprechen.
- K3-1 Test nur teilweise gebunden.
- K3-2 Vorarlberg Jugendleitung unvollständig modelliert.
- K3-3 `uebertretung16`: Testkauf und Arzt fehlen.
- K3-4 Bescheid wird still übergangen.
- K3-5 Wichtige Aussagen ohne Modell.
- K4-1 `FRAGEN_GRUPPE` fehlt.
- K4-2 Docstring `gasthaus_begleitet`.
- K4-3 ‚Mit 16 und 17‘.
- K4-4 Salzburg Tanzveranstaltungen.
- K4-5 Tirol 14/15 begleitet.
- K4-6 Salzburg: wer verdient, zählt nicht.

**Urteil: ‚nicht reif‘.** Nach Behebung von K1-1 bis K1-3 und K2-1 bis K2-7 wäre die Seite reif; der Aufwand ist überschaubar.

## Erledigung

Jeder Befund wurde am Normtext nachgelesen (RIS, 25. Dezember 2026); alle 23 tragen, Abweichungen vom Vorschlag stehen dabei.

| Befund | Erledigung |
|---|---|
| K1-1 | `VbgKJG.aufenthaltErlaubt` erfasst öffentliche Veranstaltungen (§ 12 gilt für allgemein zugängliche Orte, §§ 2 bis 4 und 15 nennen nichts anderes); Satz `veranstaltung_vorarlberg` umgekehrt, `vbg_veranstaltung_ausgehzeit` neu, Zelle und CORRECTIONS. |
| K1-2 | `TJG.naechtigungVerboten`: unter 14 ohne Ausnahme; Sätze für 13, 14, 15, 16; Seite. Keine CORRECTIONS-Zeile: Die falsche Fassung war nie veröffentlicht. |
| K1-3 | Zelle, Befunde-Seite, `Fragen.JugendschutzLaender` und ein Docstring in `Jugendschutz.Allaussagen` (dort als Zitat) berichtigt; CORRECTIONS. |
| K2-1 | Zelle: für Kinder unter 14 ausnahmsweise und vorübergehend, mindestens zwei Jahre älter; `ausnahmeAufsichtFuerKind` genannt. |
| K2-2 | Lesart gekennzeichnet; `Uebersicht.gasthaus` gibt in Kärnten bei triftigem Grund `none` (`gasthaus_kaernten_grund`). Bei Veranstaltungen bleibt die bisherige Lesart des Moduls (kein Grund). |
| K2-3 | `SJG.filmErlaubt` (§ 28) mit Sätzen, Satz in der Einleitung und unter der Tabelle, Docstring und CORRECTIONS-Zeile zu den Eltern ergänzt. |
| K2-4 | Satz: Offen heißt nicht erlaubt. |
| K2-5 | Spaltenkopf mit Mischgetränken und Alkopops. |
| K2-6 | Satz vor der ersten Tabelle, dazu: an Wochenenden und in den Ferien keine anderen Zeiten (in den neun Gesamtfassungen kein Treffer zu Sonntag, Feiertag, Ferien, Samstag bei den Ausgehzeiten). |
| K2-7 | Einleitung sagt, wo 5 Uhr eine Annahme ist (Tirol Gasthaus und Veranstaltung, Salzburg Kino und Theater). |
| K2-8 | „Im Zweifel müssen Sie Ihr Alter nachweisen“, Vermutung in Kärnten. |
| K2-9 | Altersgrenzen-Seite (nur diese Stelle, Test), Docstrings in `Altersgrenzen.Uebersicht.rauchen_ab` und `TNRSG.Jugendliche`, Befunde-Seite; CORRECTIONS. |
| K3-1 | Test bindet die Spalten Begleitung, „Allein länger draußen“, Gasthaus und Veranstaltungen an Listen und jeden Satz mit Zahl; keine weitere Ziffer außerhalb. |
| K3-2 | `VbgKJG.jugendleitungZaehlt` mit Veranstaltung und Ausbildung (`none`: unbekannt); `istAufsichtsperson` nennt die Annahme. |
| K3-3 | `VbgKJG.uebertretung16` mit ärztlicher Verschreibung und Testkauf. |
| K3-4 | `SJG.aufenthaltErlaubtW` und `TJG.aufenthaltErlaubtW` werten `behoerdlichBeschraenkt` für unter 18-Jährige wie Wien; § 25 Abs 2 S.JG unter „Nicht modelliert“. |
| K3-5 | `SJG.filmErlaubt`, `OoeJSchG.begleitungMitErklaerung`, `StJG.aufenthaltErlaubtMitAusnahmen`; Promillegrenze verlinkt. |
| K4-1 bis K4-6 | `FRAGEN_GRUPPE`, Docstring, „Mit 16 und 17“, Tanzveranstaltungen, Tirol begleitet ohne Uhrzeit, Salzburg „nicht daran verdienen“, „Betraute“ in Alltagssprache. |
| Fehlendes 3 | Satz zur Weitergabe durch Ältere. |
| Fehlendes 4 | Ein Satz mit Link; im Tiroler Gesetz keine solche Regel gefunden. |
| Fehlendes 5 | Glücksspiel weggelassen, kein Modul. |

**Dasselbe Muster wie K1-1 in den anderen Ländern** (liefert eine Veranstaltung oder ein Gasthaus nur deshalb „erlaubt“, weil `allgemeinZugaenglich` falsch ist?):
Burgenland, Kärnten, Niederösterreich, Oberösterreich, Steiermark, Wien: nein, die Module prüfen Veranstaltungen mit. Salzburg: nein, § 33 S.JG greift
(außerhalb der Zeiten allein `none`). Tirol: nein, § 14 TJG greift. Vorarlberg: ja, behoben. Gasthäuser sind in allen Ländern `Ort.strasse` (allgemein
zugänglich) oder eigene Funktionen.

**Offen:** Burgenland, Kärnten, Niederösterreich, Steiermark und Vorarlberg werten `behoerdlichBeschraenkt` weiterhin nicht (nicht Teil der Befunde);
Ausschlüsse nach § 15 Vbg. KJG sind nicht modelliert. `SJG.istAufsichtsperson` prüft das wirtschaftliche Eigeninteresse nicht (nur auf der Seite
genannt). Keine Entscheidungen abgerufen.

**Mutation der geänderten und neuen Definitionen** (`-j 1`, gültig/getötet): `VbgKJG.Querschnitt` 21/21, `VbgKJG.Uebertretung` 8/8, `TJG.Aufenthalt`
23/23, `SJG.Aufenthalt` alle getötet (nach neuen Sätzen zu Altersstufen, Uhrzeitbeginn und Alleinsein), `StJG.Querschnitt` 13/13,
`Jugendschutz.Uebersicht` 23/19, `OoeJSchG.Querschnitt` 14/10. Überlebende: in `Uebersicht.gasthaus` nur Felder der gedachten Begleitperson
„Elternteil, 40“, die am Ergebnis nichts ändern; in `OoeJSchG.aufenthaltErlaubt` (unverändert, nur mitgelaufen) Ort, Bescheid und
fehlende Begleitung, weil dessen Sätze teils in `QuerschnittAllaussagen` liegen.
