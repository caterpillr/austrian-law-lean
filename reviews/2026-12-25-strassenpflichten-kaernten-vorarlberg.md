# Review: Straßengesetze Kärnten und Vorarlberg, Benützung, Anrainerpflichten, Wegefreiheit, Beiträge (25. 12. 2026)

Gegenstand: `KtnStrG/Benuetzung`, `KtnStrG/Pflichten`, `VbgStrG/Benuetzung`, `VbgStrG/Pflichten`, `VbgStrG/Wegefreiheit`,
`Fragen/StrassenKtnVbg` und die Textänderungen in `KtnStrG/Anrainer`, `KtnStrG/Bauabstand` und `VbgStrG/Bauabstand`. Geprüft gegen den
RIS-Text (Fassung vom 25. 12. 2026). Die Fragen wurden zuerst ohne die Modelle beantwortet. Inoffiziell, keine Rechtsauskunft.

Nachgerechnet und bestätigt: die Antworten der Fragen bis auf die unten genannten Einschränkungen; die Schwellen 30 Jahre, 4 m, 1 m, 2 m,
10 m, 300 m, 40 % und 30 %; die wörtlichen Zitate der neuen Dateien. Zwei VwGH-Rechtssatzabfragen (§ 36 Vorarlberger Straßengesetz, § 51
K-StrG 2017) ergaben wie angegeben keinen Treffer.

## Klasse 1

Keine verdrehte Ungleichung oder Rundungsrichtung.

## Klasse 2: sachlicher Widerspruch

1. `KtnStrG/Pflichten.lean`, `heckeZulaessig`, `entschaedigungRueckschnitt`, `waldAuslichtenVerlangbar` (§ 51 Abs 4): Abs 1 bis 3 gelten nicht
   für überregionale Radverkehrswege. Nur `pflanzung` hat diese Eingabe. An einem Radweg liefert das Modell für eine 101 cm überragende Hecke
   `false` und für Wald im 4-m-Streifen `ja` (Auslichten verlangbar). `ueberhang_ohne_entschaedigung` sagt „nie“, obwohl dort nach § 51 gar
   nichts verlangt werden kann. Behebung: Eingabe `ueberregionalerRadweg` in allen drei Funktionen, dann `none` bzw. „nicht erfasst“.
2. `VbgStrG/Wegefreiheit.lean`, `wanderwegBeschraenkbar` (§ 33 Abs 2 mit § 4 Abs 2): `.strassenerhalter`, `nutzung = .nein`, `gefahr = .ja`
   ergibt `nein`, ebenso jede nicht vorübergehende Beschränkung. Der Straßenerhalter darf aber bei Schäden oder Gefahren und im öffentlichen
   Interesse nach § 4 Abs 2 beschränken, und § 33 Abs 2 Satz 2 sagt „überdies auch von der Gemeinde oder Organisation“. Der Doc-Kommentar
   nennt das, die Antwort bleibt trotzdem `nein`. Behebung: in diesen Fällen `offen` oder „nicht nach diesem Absatz“, oder § 4 Abs 2 einbeziehen.
3. `KtnStrG/Benuetzung.lean`, `abzweigungZustimmungNoetig` (§ 55 Abs 4 Satz 2): Für eine bauliche Änderung ohne geänderte Benützungsart
   (`false false`) lautet die Antwort „keine Zustimmung nötig“. Abs 4 erstreckt die Regel für Landesstraßen B außerorts ausdrücklich auf
   „allfällige bauliche Abänderungen“; der Satz fehlt im Modell und im Zitat. Behebung: Eingabe für die bauliche Änderung und den Ort.
4. `VbgStrG/Benuetzung.lean`, `zufahrt`, Zweig `.geaenderteBenuetzung false`: Ohne jede Zustimmung (`false false`) lautet das Ergebnis
   `keineZustimmungNoetig` („Keine Zustimmung des Straßenerhalters nötig“). Abs 2 verlangt nur keine neuerliche Zustimmung; eine nie
   bewilligte Zufahrt bleibt nach Abs 1 und 3 ohne Zustimmung. Behebung: `zustimmungFehlt` oder ein eigener Ausgang „keine neuerliche“.
5. `VbgStrG/Pflichten.lean`, `schneeschadenErsatzEntfaellt` (§ 44 Abs 3 Satz 3): Der Doc-Kommentar fragt, ob Schadenersatz gebührt, und sagt
   „`false`: wenn sie trotz (berechtigten) Verlangens stehen blieb“. Die Funktion liefert dafür `some true` (Ersatz entfällt). Behebung: den
   Doc-Kommentar an den Namen anpassen.

## Klasse 3: überzogen oder nicht mitbewiesen

1. `VbgStrG/Pflichten.lean`, `muessenDulden`, `.material` (§ 46 Abs 1 lit a): „vorübergehend gelagert“ fehlt. Eine dauerhafte Lagerung auf
   200 cm ergibt `true`. Behebung: Eingabe `voruebergehend`.
2. `KtnStrG/Pflichten.lean`, `fahrzeugBeistellen`, `baustoffeBeistellen` (§ 45 Abs 1 und 2): Die Voraussetzungen des Abs 1 Satz 1
   (Beschädigung oder Unbenützbarkeit durch Elementarereignisse; sofortige Maßnahmen, die die Straßenverwaltung mit gewöhnlichen Hilfsmitteln
   nicht ausführen kann) sind weder Eingabe noch ausgewiesene Annahme. Jede unaufschiebbare Arbeit auf Aufforderung ergibt `ja`.
3. `VbgStrG/Wegefreiheit.lean`, `bodenseeufer` und `bodensee_ohne_gemeindebeschraenkung` (§ 36 Abs 2): Ausnahmen kann die Behörde „von den
   Vorschriften des Abs. 1“ bewilligen, nicht nur für Einfriedungen. Eine andere bewilligte Ausnahme (etwa aus Naturschutzgründen) hat keine
   Eingabe, das Ergebnis bleibt `gedeckt`. Behebung: Eingabe `ausnahmeBewilligt` oder die Annahme im Doc-Kommentar.
4. `KtnStrG/Benuetzung.lean`, `ersitzbar`, Befund und `frage_ktn_ersitzung` (§ 2 Abs 4): „gleich wie lange“ und „Nein“ nach 40 Jahren übergehen
   den Fall, dass die Ersitzungszeit schon vor der Widmung abgelaufen war. § 2 Abs 4 schließt den Erwerb an Straßengrund öffentlicher Straßen
   aus, sagt aber nichts über früher erworbenes Eigentum. Behebung: „während der Grund gewidmete Straße ist“ in Frage, Befund und Kommentar.
5. `VbgStrG/Benuetzung.lean`, `sondergebrauch`, `alte_zustimmung_genuegt`, `frage_vbg_alte_zustimmung`, „Geltungsbeginn“: Widerruf und
   Befristung (§ 5 Abs 2 Sätze 3 und 4) können eine alte Zustimmung beenden; § 63 Abs 6 lässt Rechte aus der Zeit vor 1969 nur gelten, „als
   sie nach diesem Gesetz neu begründet werden hätten können“. Beides fehlt bei `altZustimmung`. Behebung: „eine noch aufrechte Zustimmung“.
6. `frage_vbg_schneewiese`: „Dürfen Sie …? Nein“ sagt mehr als `nichtGedeckt`, das laut eigenem Doc-Kommentar nicht „verboten“ heißt.
   Behebung: die Frage auf die Wegefreiheit richten („Gibt Ihnen die Wegefreiheit das Recht …?“).
7. `KtnStrG/Pflichten.lean`, Titel und Modultabelle nennen § 46; keine Funktion bildet ihn ab. Behebung: § 46 streichen.

## Klasse 4: kleinere Unschärfen

1. `KtnStrG/Pflichten.lean`, `wasserDuldung` (§ 42): Die Lesart zu den Gräben ist fest verdrahtet, ohne Satz, der die Gegenlesart an einem
   Beispiel zeigt. `wasser_und_schnee_ohne_entschaedigung` sagt „stets“, obwohl § 42 Abs 3 für Eisenbahn- und Luftfahrtgrundstücke auf deren
   Vorschriften verweist. Der Eintrag unter „Spannungen“ zu § 42 ist schwer verständlich.
2. `KtnStrG/Benuetzung.lean`, `Gruppe`: § 3 Abs 1 kennt auch Eisenbahnzufahrtsstraßen und überregionale Radverkehrswege; beide fehlen ohne
   Hinweis. § 35 Abs 1 nennt für sie kein Organ.
3. `VbgStrG/Wegefreiheit.lean`, `landwirtschaftlich`: Der Doc-Kommentar nennt `verordnetBeschraenkt`, der Parameter heißt `beschraenkt`.
4. `VbgStrG/Wegefreiheit.lean`, `duldungErhaltung`: `imBisherigenUmfang` begrenzt nach dem Text die Erhaltung; der Doc-Kommentar verspricht
   auch die Markierung, die das Ergebnis `false` mit verneint.
5. `VbgStrG/Pflichten.lean`, „Nicht modelliert“: Der Entschädigungsanspruch des § 44 Abs 1 und der Kostenersatz des § 44 Abs 3 Satz 2 fehlen
   (genannt ist nur die Höhe).
6. `KtnStrG/Benuetzung.lean`, „Nicht modelliert“: §§ 43 und 44 (Benützung angrenzender Grundstreifen, 1 m nach § 43; Grünverbauung und
   Alleebäume), also Duldungspflichten der Anrainer, sind in keiner der beiden Kärntner Dateien genannt.
7. `frage_vbg_wasser` nennt das Gesetz nicht („§ 46 Abs 1 lit b“), `frage_vbg_fussweg` hat keine Fundstelle mit Gesetzesname.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| K2.1 § 51 Abs 4 | `ueberregionalerRadweg` auch in `heckeZulaessig`, `entschaedigungRueckschnitt` und `waldAuslichtenVerlangbar`, mit Beispielen |
| K2.2 `wanderwegBeschraenkbar` | für den Straßenerhalter außerhalb des Nutzungsfalls `offen` statt `nein` (§ 4 Abs 2) |
| K2.3 § 55 Abs 4 Satz 2 | bauliche Abänderung als dritte Eingabe von `abzweigungZustimmungNoetig` |
| K2.4 `zufahrt` | eigener Ausgang `keineNeueZustimmung` |
| K2.5 `schneeschadenErsatzEntfaellt` | Docstring an den Code angeglichen |
| K3.1 „vorübergehend“ | Eingabe am Konstruktor `material`, mit Beispiel |
| K3.2 Elementarereignis | Eingabe in `elementarNotfall` umbenannt, Voraussetzungen im Docstring |
| K3.3 `bodenseeufer` | Eingabe `bewilligteAusnahme` statt nur Einfriedung |
| K3.4 Ersitzung | Aussage auf die Zeit der Widmung beschränkt (Modul und Frage) |
| K3.5 alte Zustimmung | Widerruf, Befristung und § 63 Abs 6 im Docstring und in der Frage |
| K3.6 `frage_vbg_schneewiese` | Frage auf die Wegefreiheit bezogen |
| K3.7 § 46 in Kärnten | aus Titel, Fassung und Modultabelle gestrichen |
| K4 `wasserDuldung` | ohne Einbuße `entschaedigungOffen`; Lesarten unter Spannungen neu gefasst; § 42 Abs 3 genannt |
| K4 übrige | Gruppe Eisenbahnzufahrtsstraße ergänzt, Docstrings berichtigt, „Nicht modelliert“ ergänzt (Ktn §§ 43, 44; Vbg § 44), Gesetzesnamen in den Fragen, Prüfblatt berichtigt |
