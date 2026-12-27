# Review: Abschussplan und Jagdverbote Salzburg, Wien, Kärnten (27. 12. 2026)

## Umfang und Vorgehen

Geprüft: die sechs neuen Module `SbgJagdG/{Abschuss,Verbote}`, `WrJagdG/{Abschuss,Verbote}`, `KtnJG/{Abschuss,Verbote}`, die Fragendatei und das Prüfblatt. Zuerst nur Gesetzestexte und Fragen gelesen, dann der Diff. Grundlage sind die bereitgestellten Texte. `tools/saetze.py` fand für die nachgelesenen Paragraphen keinen Text im Zwischenspeicher; dafür dienten die Gesamtfassungen `S.txt`, `W.txt`, `K.txt` im Arbeitsverzeichnis des Pakets. Kein Netz, kein `lake build`: Die Funde beruhen auf dem Lesen des Codes. Die Rechtsprechung konnte nicht neu abgefragt werden, die Rechtssatz-Zitate sind hier nicht verifiziert (`tools/hinweise.py --nur-fehler` meldet 0 Fehler, nennt aber viele Zitate als nicht prüfbar).

## Eigene Antworten (Schritt 1)

1. Salzburg, Reh, leicht fahrlässig: keine Übertretung nach Z 8 (nur Rotwild, drei Jahre, Region um mehr als 5 %) oder Z 8a (grob oder Vorsatz). Offen wäre nach dem Text allein der Auffangtatbestand Z 8c.
2. Krankes Reh am 1. Mai: kein Verstoß (§ 56 Abs 1); Meldung unverzüglich. Im Maßnahmengebiet (§ 58a) können Abweichungen gelten.
3. Jährling 2026: keine Grünvorlage, ab 1. 1. 2027 ja.
4. Rehbock nachts: verboten; Ausnahmen über § 70 Abs 4 (Jagdschutzorgane) und § 58a.
5. Wien, weniger Rehe mit Begründung: zulässig (§ 75 Abs 4).
6. Wien, vor Genehmigung: untersagt.
7. Wien, Fuchs nachts: vom Nachtverbot ausgenommen.
8. Kärnten, Aufgabe 29. 4.: beantragter Abschuss (Grenze 28. 4.).
9. Hochsitz: Verstoß; § 98 Abs 1 Z 1 erfasst § 68 dem Wortlaut nach, die Rechtsprechung verlangt laut Modul einen Bescheid.
10. Treiber 13 Jahre: verboten.

Grenzwerte: Salzburg 1. 2., 15. 3., 15. 4., 15. 6., eine Woche, fünf Tage, 15. 1., 5 %, 90 %, drei Jahre, 1 Stunde, 200 m, 2 Patronen, 14 Jahre, 24 Stunden, 10 000 / 3 000 Euro. Wien 31. 3., zwei Wochen, 1 Stunde, 5 km/h, 3 000 / 6 000 Euro, drei Jahre. Kärnten 1. 3., 15. 3., 1. 4., 28. 4., 1. 5., eine Woche, 15. 1., 200 / 100 / 300 m, 2 m², 1,60 m, 14 Jahre, vier Wochen, 1. 1. bis 30. 9., 1 450 / 2 180 Euro, fünf Jahre.

Die Antworten der Fragendatei stimmen damit im Ergebnis überein.

## Funde

Schwere: 1 = falsches Rechtsergebnis, 2 = unvollständig oder irreführend, 3 = Formulierung. Zeilen beziehen sich auf `AustrianLawLean/…`.

### Schwere 1

1. **Wien: Fangfallen für Federwild als nicht verboten.** `WrJagdG/Verbote.lean:97` (`falleNichtUnversehrt => !federwild`). § 90 Abs 2 verbietet für Federwild jede Fangfalle: „Federwild darf außerdem weder mit Schlingen, Leimruten, Haken, Netzen noch Fangfallen gefangen oder erlegt werden“. `methodeVerboten d .falleNichtUnversehrt true …` gibt `some false`. Vorschlag: `true` in beiden Fällen, Satz dazu.
2. **Salzburg: Maßnahmengebiete (§ 58a) fehlen als Ausnahme.** Eine Verordnung nach § 58a kann von den §§ 54, 56, 59 bis 62, 64, 70 und 72a (und weiteren) abweichen. Keine Funktion hat dafür eine Eingabe; `nachtjagdVerboten`, `planpflichtig`, `gruenvorlageNoetig` usw. antworten auch dort mit ‚verboten‘ bzw. ‚Pflicht‘. `SbgJagdG/Abschuss.lean:62` nennt § 58a nur als ‚Wildräume und Zonen‘, `Verbote` gar nicht. Vorschlag: Eingabe oder ausdrückliche Annahme ‚kein Maßnahmengebiet mit Abweichung‘ in beiden Köpfen und in der Fragendatei.
3. **Kärnten: per Verordnung aufgehobene Schonzeit ergibt ‚Verstoß‘.** `KtnJG/Abschuss.lean:125-126` rechnet `(g || inSchonzeit) && !ausnahme`; `ausnahme` meint laut Docstring nur §§ 52, 72 und das Alm- und Weideschutzgesetz. § 51 Abs 4, 4a und 5 erlauben Aufheben, Verkürzen oder Außerkraftsetzen auch ganzjähriger Schonung (Wolf: Abs 4a). `schonVerstoss d .wolf false false = some true` kann dann falsch sein. Der Hinweis bei `ganzjaehrigGeschont` erreicht `schonVerstoss` nicht.
4. **Kärnten: Freihaltung (§ 72a) und Abschussauftrag (§ 72) fehlen.** § 72a erlaubt und verlangt den Abschuss in der Freihaltezone auch in der Schonzeit (außer tragende Tiere) und abweichend vom Abschussplan. `erlegungImRahmen` (`KtnJG/Abschuss.lean:169`) gibt dafür `some false`, `schonVerstoss` nennt § 72a nicht als Ausnahme. Das Prüfblatt behauptet, § 72a sei als Eingabe oder im Kopf erfasst; beides trifft nicht zu.
5. **Wien: Kühlanlagen-Ausnahme einen Tag zu weit.** `WrJagdG/Abschuss.lean:95` (`Datum.le e (plusTage schonBeginn 14)`), bewiesen in Zeile 187. Schonzeit ab 1. 3.: Die Schusszeit endet am 28. 2., „innerhalb zwei Wochen nachher“ reicht bis 14. 3. Das Modell nimmt Einlagerung am 15. 3. noch aus. Mindestens müsste der 15. 3. `offen` sein wie bei Abs 1; derzeit steht dort ein sicheres ‚nicht verboten‘.

### Schwere 2

6. **Wien: § 88 fehlt ganz; Prüfblatt falsch.** § 88 ist ein sachliches Jagdverbot und nach § 129 Abs 1 strafbar: „Schalenwild darf nur mit der Kugel erlegt werden.“ Dazu verbietet er Faustfeuer- und Randfeuerwaffen auf Schalenwild, halbautomatische Gewehre mit Magazin für mehr als zwei Patronen, Luftdruckwaffen und anderes. Das Prüfblatt führt ihn als ‚ohne Wirkung‘; weder Modul noch ‚Nicht modelliert‘ erwähnen ihn. Für ein Paket über Jagdverbote gehört er modelliert.
7. **Kärnten: Kopfzitat kehrt den Sinn um.** `KtnJG/Abschuss.lean`, Zitat zu § 57 Abs 7: Der Auszug beginnt nach dem Wort „nicht“ (‚ein Aufgabedatum bis einschließlich 28. April, so gilt … der … beantragte Abschuss‘). Allein gelesen heißt das das Gegenteil. Das Zitat muss „nicht“ enthalten.
8. **Kärnten: unverzügliche Meldung bleibt ewig offen.** `KtnJG/Abschuss.lean:187`: Bei `zusatzErlaubnis` ist jede spätere Meldung `offen`, auch nach Monaten. Unverzüglich ist strenger als eine Woche; nach Ablauf der Wochenfrist steht `nein` fest.
9. **‚Erlaubt‘ aus einer bloß notwendigen Bedingung.**
   * `WrJagdG.Abschuss.abschussErlaubt d true = some true` (Zeile 135), auch in der Schonzeit oder über den Plan hinaus; der Text sagt nur, dass vor der Genehmigung nicht geschossen werden darf.
   * `erlegungImRahmen … true` (Kärnten) ohne § 57a Abs 2 und Schonzeit.
   * `selbstfangErlaubt` ohne Schonzeit und ohne die Methodenverbote des Abs 1.
   * `verkaufVerboten` hat kein Ende der Schonzeit und gibt Monate danach `some ja`; ‚in Schonung befindlich‘ ist stille Annahme.
   * `WrJagdG.Verbote.nachtjagdVerboten` gibt `ja`, obwohl § 89 Abs 1 Ausnahmen durch Verordnung zulässt (nur unter ‚Nicht modelliert‘ genannt, keine Eingabe).
10. **Salzburg: Erwachsene als Treiber `ja`.** `SbgJagdG/Verbote.lean:194`. § 71 Abs 2 regelt nur Minderjährige; `treiberZulaessig` sagt für Erwachsene ‚zulässig‘, auch bei `erkenntGefahren = nein` (Zeile ‚treiber_grenze‘). Richtig wäre `none` oder ein eigener Ausgang ‚nicht geregelt‘.
11. **Salzburg, `mindestStrafbar`.** (a) `drei = none` wird zu `some nein` (`SbgJagdG/Abschuss.lean:347`): ‚nicht angegeben‘ wirkt wie ‚nicht verfehlt‘. (b) Die Regionsschwelle gilt nur für das dritte Jahr (`:343`). Z 8 sagt nicht eindeutig, ob das Jahr oder der Dreijahreszeitraum gemeint ist; die Lesart steht nur am Strukturfeld, ohne Befund und ohne Unterscheidungssatz.
12. **`@key` deckt Berechenbares, das fehlt.**
    * Sbg § 60 Abs 1: getaggt, modelliert nur der 1. 2.; es fehlen ‚längstens drei Jahre‘ und Änderungen bis 15. 3.
    * Sbg § 60 Abs 4: nur das Einvernehmen; 15. 4. und 15. 6. fehlen.
    * Sbg § 158 Abs 2: Ersatzfreiheitsstrafe bis eine Woche fehlt.
    * Sbg § 72a Abs 4: unverzügliche Entnahme bei elektronischem Fangmeldesystem fehlt.
    * Ktn § 68 Abs 1 Z 8: Drohnenverbot mit Ausnahme Kitzrettung fehlt, ebenso Sprengstoffe, Gase, Strom; Z 8a: Leimruten, Haken, Lockvögel, Tonband, Spiegel; Z 12: Abklingeln und Treibjagd bei Mondschein.
    * Wien § 129 Abs 1: welche Pflichten strafbar sind, ist nicht modelliert (Kärnten hat dafür `uebertretung`).
    * Sbg: Strafen für die Verbote (§ 158 Abs 1 Z 17 bis 19) fehlen als `Verstoss`, obwohl `Abschuss` `hoechststrafeEuro` hat.
13. **`anordnungMoeglich` ohne Voraussetzung.** § 60 Abs 5 gilt nur, soweit es für die Erfüllung des Mindestabschusses der Wildregion erforderlich ist. Unter 90 % ist notwendig, nicht hinreichend.
14. **Schweigen als ‚nein‘.** Wien: `.schlingeFalle` bei Haarwild `false`; Boot bei Haarwild `false`; `selbstfangErlaubt … .sonstiges = false` (§ 90 Abs 5 ist eine Befugnis für die genannten Arten). Salzburg: `angerechnet (.gefangen false)` und `(.gerissen false)` `false`, obwohl § 61 Abs 4 nur hinreichende Fälle nennt.
15. **Kärnten § 68.** `giltFuerJedermann 24 = true` (`KtnJG/Verbote.lean:198`), obwohl Abs 1a die Z 24 nur für das Errichten auf jedermann erstreckt, nicht für das Verwenden. `waffeVerboten (.sonstige …)` (`:135`) entscheidet eine Lesart gegen das „und“, aber kein Satz zeigt den Unterschied, und die eine Eingabe kann ihn nicht darstellen.
16. **Prüfblatt, weitere Einstufungen.** Nachgelesen: Salzburg § 58a, Wien §§ 88 und 77. Keine der drei Einstufungen ‚ohne Wirkung‘ hält uneingeschränkt: § 58a siehe Fund 2, § 88 siehe Fund 6, § 77 (Höchstabschuss, Verstoß gegen die Anordnung nach § 129 strafbar) kann `planVerstoss = some false` bei Überschreiten mit Begründung überholen. Wien § 74 (Abschussgrenze für Pächter einer Gemeindejagd in den letzten zwei Jahren) begrenzt ebenfalls die Zahl und steht als ‚ohne Wirkung‘.
17. **Hinweis zum Gesetzestext (nicht geprüft, ob Fehler).** Kärnten § 51 Abs 1 schont „das Steinwild“ ganzjährig, Abs 2 verlangt für „Alpensteinböcke“ jedenfalls eine Schonzeit per Verordnung und führt sie damit unter dem nicht in Abs 1 genannten Wild. Vor einem Befund Fassungsgeschichte lesen.

### Schwere 3

18. `Fragen/JagdAbschussSbgWienKtn.lean:24`: ‚nur beim Rotwild und erst nach drei Jahren etwas strafbar‘ ist zu weit; gemeint ist der verfehlte Mindestabschuss.
19. `KtnJG/Verbote.lean:46`: Der Befund ‚Schwarzwild und Licht‘ verweist auf `lappjagd_und_elterntiere`; der Name sagt nichts über Licht.
20. Kopf `SbgJagdG/Abschuss`: ‚Jede Funktion mit einem Tag antwortet nur ab dem Beginn der gelesenen Fassung‘ stimmt nicht für `mindestPlanZulaessig`, `anordnungMoeglich`, `jagdinhaberMitstrafbar`.
21. `KtnJG/Abschuss.lean:152`: `durchzufuehrend` gibt für 2025 `none`, obwohl der 28. 4. 2025 nach dem Fassungsbeginn liegt (vorsichtig, aber anders als der Docstring erklärt). Ohne Antrag (§ 57 Abs 2: amtswegig) verlangt die Funktion trotzdem eine beantragte Zahl.

## Geprüft und in Ordnung

* Liste der ganzjährig geschonten Arten Kärnten § 51 Abs 1; Planpflicht § 55; Zustellgrenze 28. 4.; Strafrahmen § 98.
* Kärnten § 68: Magazin, Schrot samt Fangschussausnahme, 200 / 100 / 300 m, Brackenjagd, Treiber, Aussetzen, Abzugeisen; die offene Behandlung der Z 24.
* Salzburg: Schonarten § 54 Abs 1 bis 3, Planpflicht § 59 Abs 1, 5 % und 90 % als Zahlengrenzen, Meldepflicht und fünf Tage, Jährlinge ab 2027 (in der Fassung 1. 1. 2027 nachgesehen), Höchststrafen, § 70 Nachtzeit, Waffen, Fütterungsradius, Fanggeräte.
* Wien: Verkaufsverbot nach Abs 1, Plan bis 31. 3. samt Osterbeispiel 2029, § 89 Abs 2 (nur Z 4, 6, 7), Boot über 5 km/h, Jagdgatter, Strafen § 129 Abs 2 und 3.
* Die übrigen Kopfzitate, soweit mit den Texten verglichen, stimmen.

Keine Rechtsauskunft.

## Erledigung (27. 12. 2026)

Jeder Fund wurde gegen den Gesetzestext geprüft. Funktionsnamen oben beziehen sich auf den Stand vor den Änderungen.

| Fund | Erledigt durch |
|---|---|
| 1 | `WrJagdG.Verbote.erfasst`: Fangfallen auch für Federwild verboten (`fangfalle_federwild`). |
| 2 | Neu `SbgJagdG.Abschuss.imMassnahmengebiet` (§ 58a Abs 2); Annahme in beiden Modulköpfen und in der Fragendatei genannt. Die einzelnen Funktionen haben keine eigene Eingabe. |
| 3 | `ausnahme` in `KtnJG.Abschuss.schonVerstoss` umfasst laut Docstring jetzt auch § 72a und Verordnungen nach § 51 Abs 4, 4a, 5. |
| 4 | `erlegungImRahmen` heißt `vomAbschussrechtGedeckt` und hat die Eingabe `auftrag` (§§ 72, 72a); Prüfblatt berichtigt. |
| 5 | `kuehlAusnahme` ist dreiwertig; genau zwei Wochen nach Schonzeitbeginn `offen`. |
| 6 | §§ 87 und 88 Wien modelliert. |
| 7 | Kopfzitat beginnt jetzt mit dem ganzen Satzanfang samt „nicht“. |
| 8 | Meldung nach Ablauf der Wochenfrist ist `nein`. |
| 9 | `vorGenehmigungVerboten` (nur das Verbot), `selbstfangBefugt` (nur die Befugnis), Schonzeitende in `verkaufVerboten`, Verordnungsausnahme als Eingabe in `nachtjagdVerboten`; der Docstring von `vomAbschussrechtGedeckt` sagt, was `true` nicht heißt. |
| 10 | Volljährige Treiber: `none`. |
| 11 | Ohne Dreijahresangabe `offen`; beide Lesarten der Regionsschwelle geführt, bei Widerspruch `offen`. |
| 12 | Ergänzt: Sbg § 60 Abs 1 und 4, § 158 Abs 2 und die Strafrahmen der Verbote, § 72a Abs 4; Ktn § 68 Abs 1 Z 8, 8a, 12. Nicht ergänzt: welche Pflichten nach Wien § 129 Abs 1 strafbar sind (im Kopf genannt). |
| 13 | `anordnungMoeglich` hat die Eingabe `erforderlich`. |
| 14 | Nicht genannte Fälle: `none` bzw. `offen`. |
| 15 | `giltFuerJedermann` unterscheidet bei Z 24 das Errichten; sonstige Waffe mit zwei Eingaben, gemischt `offen`. |
| 16 | Wien §§ 74 und 77 modelliert, Prüfblatt berichtigt. |
| 17 | Nicht geändert: ohne Fassungsgeschichte kein Befund. |
| 18, 19 | Wortlaut der Frage und Satzname berichtigt. |
| 20 | Satz im Kopf auf Funktionen mit Tag eingeschränkt. |
| 21 | `durchzufuehrend` rechnet ab 2025; ein Antrag nach Abs 1 ist als Voraussetzung genannt. |
