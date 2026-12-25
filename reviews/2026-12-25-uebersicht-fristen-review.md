# Review: Übersichtsseite „Fristen im Alltag“ (`ab568bca5..28877e291`)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Geprüft am 25. 12. 2026: Seite, Module, Fragen, Test; Gesetzestexte aus dem RIS (geltende Fassung). Nichts gebaut, nichts im Zweig geändert.

## Befunde

### K1

**1. `site/fristen.md`, Beispiel „Familie und Erbe“; `beispiel_familie`.** ‚enden am 10. März 2030‘: Das ist ein Sonntag. Das Ende rückt auf Montag, 11. März 2030 (§ 903 ABGB, Art 5 EuFrÜb; OGH RS0017550). Die Seite sagt in derselben Zeile ‚nächster Werktag‘. Der Satz rechnet mit `VerjaehrungKurzeFristen.ende`, das laut eigenem Modulkopf nicht verschiebt. Der Fehler geht in die vorsichtige Richtung.
Vorschlag: ‚enden rechnerisch am Sonntag, 10. März 2030, also am Montag, 11. März 2030‘, mit dem Fristende-Baustein rechnen; oder anderes Todesdatum.

### K2

**2. Zeile „Irrtum“.** ‚Gesetz nennt keinen Beginn‘ lässt Laien ab der Entdeckung des Irrtums rechnen. Nach OGH RS0034350 beginnt die Frist des § 1487 mit dem Vertragsabschluss (zuletzt 6Ob172/25z).
Vorschlag: ‚Vertragsabschluss (Rechtsprechung)‘; im Hinweis: bei Furcht anderer Beginn gesondert prüfen oder weglassen. Modul, Test und `Beginn.nichtGenannt` anpassen.

**3. Berufung und Rekurs, „ruht im Sommer und über Weihnachten“.** Für viele Leser falsch: In Arbeits- und Sozialrechtssachen gilt § 222 ZPO nicht (§ 39 Abs 4 ASGG, `NOR40124905`). Ebenso nicht bei Berufung gegen Versäumungs- und Anerkenntnisurteile, bei Unterhalt, Besitzstörung, einstweiliger Verfügung, Wiedereinsetzung u. a. (§ 222 Abs 2), und im Außerstreitverfahren (§ 23 Abs 1 AußStrG, `NOR40124990`). ‚davon gibt es Ausnahmen‘ reicht nicht.
Vorschlag: In die Zelle ‚ruht nur in manchen Verfahren, siehe unten‘; darunter die Ausnahmen beim Namen nennen, Arbeits-, Sozial- und Außerstreitsachen zuerst. `ZPO.Fristberechnung125` kennt § 39 Abs 4 ASGG nicht (Bestandslücke, eigenes Issue).

**4. Zeile „Sonstige Forderungen: 30 Jahre“ (und „Arbeit“).** Legt eine viel zu lange Frist nahe: Lohn, Miete, Honorare verjähren in 3 Jahren (§ 1486, Z 4 bis 6), Arbeitsansprüche verfallen nach Kollektiv- oder Arbeitsvertrag oft nach Monaten (OGH RS0034533 zu den Grenzen solcher Klauseln), Kündigungsentschädigung nach 6 Monaten (§ 1162d ABGB, § 34 AngG). Die Zeile darüber spricht nur von ‚Betrieb‘.
Vorschlag: Zeile ‚Wenn das Gesetz oder ein Vertrag nichts Kürzeres bestimmt‘; bei „Arbeit“ eine deutliche Warnung vor Verfallsfristen.

**5. Urlaubsbeispiel und `frage_urlaub_2024`.** ‚am 31. Dezember 2026 noch nicht, am 4. Jänner 2027 schon‘ liest sich so, als ginge es noch bis 3. Jänner. Der 31. 12. 2026 ist ein Donnerstag, die Verschiebung greift nicht: ab 1. Jänner 2027 ist der Urlaub verjährt.
Vorschlag: ‚am 1. Jänner 2027 ist er verjährt‘; im Satz `⟨2027, 1, 1⟩` prüfen.

**6. „Freie Tage und Post“, Zeilen Anonymverfügung und Organmandat.**
a) Genannt ist nur, dass bei Behörden das Aufgeben bei der Post genügt und Erklärungen an Vertragspartner ankommen müssen. Klagen innerhalb materieller Fristen (etwa Verjährung, Scheidung, Mietzins) fehlen: Der Postlauf zählt mit, die Klage muss bei Gericht sein (OGH RS0038465, RS0020832).
b) Bei Anonymverfügung und Organmandat muss das Geld innerhalb der Frist auf dem Konto gutgeschrieben sein (§ 49a Abs 6, § 50 Abs 6 VStG). Die Überweisung am letzten Tag kann zu spät sein.
c) ‚Aushändigung‘: Die Frist läuft auch, wenn die Zahlungsaufforderung am Tatort (Auto) hinterlassen wird.
Vorschlag: je ein Satz; ‚Ab wann‘: ‚Übergabe oder Hinterlassen am Tatort‘.

**7. Scheidung.** ‚Die sechs Monate laufen nicht, solange die häusliche Gemeinschaft aufgehoben ist‘ lässt den nächsten Satz des § 57 Abs 1 EheG weg: Fordert der schuldige Teil zur Herstellung der Gemeinschaft oder zur Klage auf, läuft die Frist ab Empfang der Aufforderung.
Vorschlag: diesen Satz ergänzen.

**8. Gewährleistung.** Bei gebrauchten Waren kann auf ein Jahr verkürzt werden, wenn das im Einzelnen ausgehandelt wird (§ 10 Abs 4 VGG; bei Kfz erst ab einem Jahr nach Erstzulassung). Unter Privaten können die Fristen des § 933 ABGB verkürzt werden (§ 933 Abs 4). Die Seite nennt ‚2 Jahre‘ bzw. ‚3 Jahre‘ ohne Vorbehalt. Außerdem fehlen Handwerkerarbeiten und bewegliche Sachen außerhalb des VGG (Privatkauf: 2 Jahre + 3 Monate, § 933). Die Verlängerung um ein Jahr nach einer Verbesserung (§ 10 Abs 2a) und die digitalen Elemente (§ 10 Abs 2) verlängern nur; ihr Fehlen ist nicht gefährlich.
Vorschlag: zwei Hinweise, eine Zeile ‚sonstige bewegliche Sachen und Werkleistungen‘.

**9. Rücktritt FAGG.** ‚Erhalt der Ware‘: Bei Strom, Gas, Wasser, Fernwärme und nicht auf Datenträger gelieferten digitalen Inhalten beginnt die Frist mit dem Vertragsabschluss (§ 11 Abs 2 Z 3), bei regelmäßigen Lieferungen mit der ersten Ware (lit d). Genannt sind nur Dienstleistungen. Die Ausnahmen (§ 18: Maßanfertigung, Termine für Freizeit und Beherbergung u. a.; § 1 Abs 2) fehlen ganz.
Vorschlag: Beginn-Hinweis ergänzen; ein Satz ‚Viele Verträge sind ausgenommen (§ 18)‘.

**10. Verbraucherkredit.** Für Wohn- und Immobilienkredite gilt nicht die 14-Tage-Frist, sondern ein Rücktritt binnen zwei Werktagen, und nur in bestimmten Fällen (§ 13 HIKrG, `NOR40176283`).
Vorschlag: Zeile ‚Verbraucherkredit (nicht Wohnbaukredit)‘ plus Hinweis.

**11. Schadenersatz ‚höchstens 30 Jahre‘.** Amtshaftung: längstens 10 Jahre (§ 6 Abs 1 AHG); Produkthaftung: Erlöschen 10 Jahre nach Inverkehrbringen (§ 13 PHG). Der Kopfsatz ‚Sondergesetz‘ steht weit oben.
Vorschlag: ein Hinweis unter der Tabelle. ‚Kenntnis‘ zu ‚Kenntnis von Schaden und Schädiger‘; beim Pflichtteil ‚der maßgebenden Tatsachen‘.

**12. Bescheidbeschwerde ‚Zustellung‘.** Wurde der Bescheid nur mündlich verkündet, läuft die Frist ab der Verkündung (§ 7 Abs 4 Z 1 VwGVG).
Vorschlag: ‚Zustellung oder mündliche Verkündung‘.

### K3

**13. Seitentest.** Er bindet nur Dauer, ‚Ab wann‘, ‚Freie Tage‘, die Paragraphenbeschriftung, die Existenz eines Modellpfads, die Beispieldaten und die Fragen-Links. An einer Kopie erprobt, alle unbemerkt (Test meldet OK): ‚Versäumt?‘ auf ‚Nichts passiert‘; RIS-Link auf eine fremde NOR; Modell-Link auf ein fremdes Modul; Sommerruhe ‚1. Juli bis 31. August‘; ‚höchstens vierzehn Monate‘; Wiedereinsetzung ‚zwei Monate‘; Anlass ‚Straferkenntnis‘ statt ‚Strafverfügung‘.
Vorschlag: NOR und Modulpfad je Zeile und die Zahlen der Hinweise mitprüfen.

**14. `Uebersicht.lean`, `frei_passt_privatrecht`.** Für Pflichtteil, Schadenersatz, Rechnungen, allgemeine Verjährung, Irrtum (teils) steht nur `(frei .x).nachHeiligabend = some …`: Das rechnet die Tabelle gegen sich selbst. Beim Pflichtteil verschiebt das verlinkte Modul gar nicht (siehe 1); die Zelle ist damit nicht getragen. Auch Kredit und die Verjährungsjahre sind nur Konstantenvergleiche; die Wirkungssätze für Verwaltung, Gericht, Gewährleistung und FAGG rufen die Fachfunktionen auf.
Vorschlag: je Zeile einen Aufruf der Fachfunktion (`inKlagefrist`, `klageRechtzeitig`), beim Pflichtteil eine Funktion mit Kalender.

**15. `FAGG/Ruecktrittsfrist.lean`.** a) Kein `## Rechtsprechung` (vorhanden wären etwa RS0133171, RS0134625, RS0135514). b) Kein Stichtag: rechnet auch für Verträge vor Inkrafttreten (13. 6. 2014), anders als `KSchG.RuecktrittFristende`. c) Nachholung: Endet der Zeitraum von zwölf Monaten an einem freien Tag, hält das KSchG-Modul die Nachholung am Folgetag für offen, dieses Modul zählt sie nicht und liefert ein bestimmtes Ende; die Module behandeln denselben Wortlaut verschieden. d) `@nicht-modelliert` zu Z 3 trägt nicht: Die Regel ist dieselbe wie bei Dienstleistungen (Vertragsabschluss) und leicht modellierbar. e) `FAGG.Verbraucherkauf.ruecktrittsfristTage` (379 Tage) rechnet die Verlängerung anders (Bestand); Verweis oder Umstellung.
Wortvergleich §§ 11 bis 13 im Übrigen: 14 Tage, Beginn Z 1 und lit a, zwölf Monate, Nachholung 14 Tage ab Erhalt, Absenden genügt: richtig. § 13a ist zu Recht ausgelagert. Keine Bool-Wertung.

### K4

**16.** ‚mit Erlagschein‘ (Seite und Frage) ist überholt: § 50 VStG in der Fassung seit 17. 10. 2026 spricht von Überweisung (IBAN, QR-Code).
**17.** ‚möglicher Rechnungslegung‘ ist kein verständlicher Eintrag: ‚ab dem Tag, an dem eine Rechnung möglich war‘.
**18.** ‚nicht erfasst‘ (Freie Tage) versteht man nicht: ‚hier nicht geprüft, früher absenden‘.
**19.** ‚anderes Haustür- oder Werbefahrtgeschäft‘ ist für Laien nicht von der FAGG-Zeile zu unterscheiden; Ausschlüsse (§ 3 Abs 3, etwa selbst angebahnt) fehlen.
**20.** Die Links zu § 245 BAO (`NOR40145084`) und § 41 EStG (`NOR40274881`) treten am 31. 12. 2026 außer Kraft; ab 1. 1. 2027 `NOR40274688` und `NOR40280878` (Fristen gleich).
**21.** Kündigung anfechten: § 107 ArbVG (Betriebsrat müsste bestehen, besteht nicht: ebenfalls zwei Wochen) fehlt; bei Widerspruch ‚sofort den Betriebsrat auffordern‘ sagen.
**22.** Berufung: ein Satz zu Anwalt und Kosten wäre nützlich (nicht am RIS geprüft). Mietkündigung: ‚wenn nichts anderes vereinbart ist‘ in die Zeile; § 33 Abs 1 MRG mitverlinken.
**23.** `beispiel_kauf` beweist nur den 30. März, nicht den 26.; `beispiel_familie` ist ein Theoremname, den es auch in `ORFBeitrG` gibt. Die Legende zu ‚Freie Tage‘ nennt den Karfreitag nicht.

## Frage 1: die 30 Zeilen

| Zeile | Ergebnis |
|---|---|
| Bescheidbeschwerde | Dauer, § 7, freie Tage stimmen; Beginn unvollständig (12) |
| Einspruch Strafverfügung | stimmt |
| Anonymverfügung | stimmt (‚nach Ausfertigung‘); Gutschrift fehlt (6b) |
| Organstrafverfügung | Dauer stimmt; Gutschrift, Tatort, Erlagschein (6, 16) |
| Vorstellung | stimmt |
| Vorlageantrag VwGVG | stimmt |
| Finanzamt Beschwerde | stimmt; Linkfassung endet 31. 12. (20) |
| Vorlageantrag BFG | stimmt |
| Arbeitnehmerveranlagung | stimmt (auch Fassung 2027); ‚nicht erfasst‘ (18, 20) |
| Zahlungsbefehl | stimmt |
| Klagebeantwortung | stimmt |
| Berufung | Dauer, Beginn, Beispiel (7. 1. 2027) stimmen; Ruhen zu allgemein (3) |
| Rekurs | 14 Tage und vier Wochen stimmen; Ruhen (3) |
| Wiedereinsetzung | stimmt |
| Online-Kauf FAGG | Dauer stimmt; Beginn und Ausnahmen (9) |
| KSchG § 3 | stimmt; Verständlichkeit (19) |
| VKrG § 25 | stimmt für die seit 20. 11. 2026 geltende Fassung; Wohnkredit (10) |
| Gewährleistung Ware | Regelfall stimmt; gebraucht (8) |
| Gewährleistung Haus | Regelfall stimmt; Vereinbarung (8) |
| Mietkündigung | stimmt, auch ‚rückt nicht‘ (§ 560 Z 2) und schriftliche Kündigung nach § 33 MRG (22) |
| Einwendungen | stimmt |
| Mietzins | stimmt; Postlauf (6a) |
| Kündigungsanfechtung | stimmt; § 169 ArbVG verweist auf §§ 32, 33 AVG, ‚auch nach dem 24.12.‘ richtig (21) |
| Urlaub | Dauer stimmt; Beispiel (5) |
| Pflichtteil | Dauer und Beginn frühestens ein Jahr nach dem Tod stimmen (OGH RS0133859); Beispiel (1) |
| Scheidung | Dauer stimmt, Klagefrist materiell, Verschiebung vertretbar; Aufforderung (7) |
| Irrtum | Dauer stimmt; Beginn (2) |
| Schadenersatz | stimmt; Sonderfristen, Kenntnis (11) |
| Rechnungen | stimmt; Wortlaut der Zelle (17) |
| Sonstige Forderungen | Wortlaut § 1478 stimmt; irreführend (4) |

Hinweise unter den Tabellen im Übrigen (Wiedereinsetzung, § 461, § 397a, § 12 FAGG, § 9a KSchG, § 5c VersVG, § 29 MRG, § 19 AngG, § 157 AußStrG, § 17 ZustG) stimmen und sind nötig.

## Frage 3: fehlende Zeilen (nach Nutzen)

1. Besitzstörungsklage 30 Tage ab Kenntnis (§ 454 ZPO, modelliert).
2. Strafurteil: Rechtsmittel binnen 3 Tagen anmelden (§§ 284, 466 StPO, modelliert).
3. Rücktritt von der Wohnungszusage nach Besichtigung am selben Tag, 1 Woche (§ 30a KSchG, modelliert).
4. Kündigungsentschädigung 6 Monate (§ 1162d ABGB, modelliert).
5. Rekurs im Außerstreitverfahren 14 Tage, ohne Ruhen (§§ 23, 46 AußStrG, modelliert).
6. Rücktritt nach § 3a KSchG, 1 Woche (modelliert).
7. Gewährleistung sonstige Sachen und Werkleistungen (§ 933 ABGB, modelliert).

Nicht im Modell, aber wichtig als Hinweis: Klage gegen Bescheide der Sozialversicherung (§ 67 ASGG), Revision und VfGH-Beschwerde. Unwichtig ist keine Zeile; die KSchG-Zeile nützt wenig.

## Fragen 4, 7, 8

Sprache: Sie-Form, kurze Sätze, keine Werkzeugsprache, bis auf 17 bis 19. Sechs Spalten laufen am Handy im vorhandenen Rahmen `table-wrap` seitlich; lesbar, aber mühsam (nicht im Browser angesehen).
Fragen: Organmandat und Aufkündigung richtig und gedeckt (‚eingelangt‘ und Schriftform stehen nicht im Satz); Urlaub siehe 5. Höchstens fünf Sätze, `FRAGEN_GRUPPE` vorhanden, keine inhaltliche Doppelung gesehen.
Navigation: Eintrag in `UEBERSICHT_SEITEN`, `uebersichten.md` mit Platzhalter, alle Fragen-Links haben eine Datei mit passendem Titel.

## Werkzeuge und Grenzen

`stellen.py --streng` (6/6 Absätze, 16/16 Sätze, 0 Fehler), `hinweise.py --nur-fehler` (0), `kernlogik.py` (Bestand unverändert), Seitentest (OK), `doppelte-saetze.py` (nur `beispiel_familie` betrifft dieses Paket). Seite nicht gebaut, Lean nicht gebaut.
Rechtsprechung: OGH-Rechtssätze zu § 11 FAGG, keiner zu freien Tagen oder zur Zählfolge der zwölf Monate. EuGH nur kurz: C-565/22 (Abonnement), nur Schlagworte und Ausgangstext angesehen, nicht ausgewertet. Zum Fristende am freien Tag beim FAGG keine Entscheidung gefunden.

## Ergebnis

K1: 1 · K2: 11 · K3: 3 · K4: 8

1 K1 Pflichtteil-Beispiel endet am Sonntag
2 K2 Irrtum: Beginn ist der Vertragsabschluss
3 K2 Ruhen gilt in Arbeits-, Sozial-, Außerstreit- und weiteren Sachen nicht
4 K2 ‚30 Jahre‘ und fehlende Verfallsfristen
5 K2 Urlaub ab 1. Jänner verjährt
6 K2 Postlauf bei Klagen, Gutschrift und Tatort bei Strafzetteln
7 K2 Scheidung: Aufforderung setzt Frist in Gang
8 K2 Gewährleistung: Verkürzung und fehlende Fälle
9 K2 FAGG: Beginn und Ausnahmen
10 K2 Wohnkredit
11 K2 kürzere Schadenersatzfristen
12 K2 mündlich verkündeter Bescheid
13 K3 Seitentest bindet wenig
14 K3 Sätze zu freien Tagen teils Selbstvergleich
15 K3 FAGG-Modul: Rechtsprechung, Stichtag, Nachholung, Z 3
16 K4 Erlagschein
17 K4 ‚möglicher Rechnungslegung‘
18 K4 ‚nicht erfasst‘
19 K4 KSchG-Zeile unverständlich
20 K4 auslaufende RIS-Links
21 K4 § 107 ArbVG
22 K4 Anwalt, Mietkündigung
23 K4 Beispielsätze, Legende

**Urteil: nicht reif.** Die Zahlen der Tabellen stimmen weitgehend; mehrere Stellen legen aber längere oder falsch beginnende Fristen nahe (2 bis 7, 10, 11).

## Erledigung

Alle 23 Befunde am Normtext geprüft (RIS, 25. Dezember 2026); alle tragen. Geändert:

1. Beispiel mit Todestag 12. März 2026 (Ende Dienstag, 12. März 2030); der Satz `beispiel_familieErbe` rechnet mit Kalender und zeigt auch
   den Sonntagsfall (10. März 2030 → 11. März).
2. ‚Vertragsabschluss‘ (RS0034350, im Modulkopf); Drohung als nicht geprüft genannt.
3. Zelle ‚Pause im Sommer und zu Weihnachten nur in manchen Verfahren‘, Ausnahmen darunter; `ZPO.Fristberechnung125` nennt § 39 Abs 4 ASGG
   unter „Nicht modelliert“.
4. Zeile ‚wenn Gesetz oder Vertrag nichts Kürzeres bestimmt‘, Hinweis auf drei Jahre nach § 1486, Warnung vor Verfallsfristen vor der
   Tabelle „Arbeit“.
5. 1. Jänner 2027 im Beispiel, in der Frage und im Satz.
6. Hinweise zu Postlauf bei Klagen und zur Gutschrift am Konto; Beginn ‚Übergabe oder Hinterlassen am Tatort‘.
7. Satz zur Aufforderung nach § 57 Abs 1 EheG.
8. Hinweise zu gebrauchten Waren und Verkäufen unter Privaten; neue Zeile für Handwerkerarbeiten und Privatkauf.
9. Hinweise zum Beginn und zu den Ausnahmen (§ 18, § 1 FAGG).
10. Zeile ‚nicht Wohnkredit‘ und Hinweis zu § 13 HIKrG.
11. Hinweis zu Amtshaftung und Produkthaftung; ‚Kenntnis‘ je Zeile genauer.
12. ‚Zustellung oder mündliche Verkündung‘.
13. Seitentest hält Anlass, Folge, Paragraph, Dokumentnummern und Modulpfade je Zeile sowie Zahlen und Belege der Hinweise fest.
14. Selbstvergleiche durch Aufrufe der Fachfunktionen ersetzt (`frei_passt_privatrecht`, `grenze_neue_zeilen`, `grenze_privatrecht`).
    Die Zellen ‚hier nicht geprüft‘ sind nur gelesen (Modulkopf).
15. a) Rechtsprechung (RS0133171, RS0134625, RS0135514, EuGH C-565/22); b) vor dem 13. Juni 2014 `none`; c) Nachholung am freien Ende
    der zwölf Monate `offen`; d) § 11 Abs 2 Z 3 modelliert; e) `ruecktrittsfristTage` rechnet nach dem Kalender (CORRECTIONS.md).
16. ‚Erlagschein‘ entfernt.
17. ‚Tag, an dem eine Rechnung möglich war‘.
18. ‚hier nicht geprüft, früher handeln‘ (statt ‚absenden‘, weil auch Klagen darunter fallen).
19. KSchG-§-3-Zeile zu einem Hinweis gekürzt.
20. Nicht geändert: Die ab 1. Jänner 2027 geltenden Fassungen werden nicht vorgezogen (siehe Paketbericht).
21. § 107 ArbVG und Vorgehen bei Widerspruch ergänzt.
22. Anwaltspflicht (§ 27 ZPO) genannt; Mietkündigung mit Vorbehalt in der Zeile, § 33 Abs 1 MRG verlinkt.
23. `beispiel_kauf` prüft beide Tage; Satzname `beispiel_familieErbe`; Legende nennt den Karfreitag.

Fehlende Zeilen: 1 bis 7 aus Frage 3 aufgenommen (Besitzstörung, Strafurteil, Wohnungszusage, Kündigungsentschädigung, Rekurs in
Außerstreitsachen, § 3a KSchG, sonstige Gewährleistung); Klagen gegen Bescheide der Sozialversicherung als Hinweis.

Negativprobe: Die sieben Änderungen aus Befund 13 (Versäumt, fremde Dokumentnummer, fremdes Modul, Sommerruhe, ‚vierzehn Monate‘,
Wiedereinsetzung ‚zwei Monate‘, ‚Straferkenntnis‘) machen den Seitentest jetzt rot; danach zurückgenommen.

Mutation (`-j 1`):

* `FAGG/Ruecktrittsfrist.lean`: 56 von 60 gültigen getötet; die vier Überlebenden in `endeAb` waren gleichwertig. Zwei davon entfielen
  durch Vereinfachung; `endeAb` danach 8 von 10, die zwei Überlebenden (untere Grenze der Nachholung) ändern kein Ergebnis.
* `FAGG.Verbraucherkauf.ruecktrittsfristTage`: nach einem zusätzlichen Satz 10 von 10.
* `Alltagsfristen/Uebersicht.lean`: 147 von 181 gültigen; `dauer` nach `dauer_passt_neue` 108 von 108 (samt Zahlen). Überlebende: 27 in
  der Spalte „Ab wann“ und zwei in „Freie Tage“ (Beschriftungen, die der Seitentest hält), einer im Hilfswert für den 24. Dezember (Monat 0
  ergibt denselben Tag).

Offen: Seite nicht gebaut und nicht im Browser angesehen; kein Vollbau, kein Gate; Links zu § 245 BAO und § 41 EStG nach dem 1. Jänner 2027
nachziehen.
