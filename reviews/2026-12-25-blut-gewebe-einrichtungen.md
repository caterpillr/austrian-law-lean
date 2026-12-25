Methode: Schritt 1 blind, Schritt 2 Vergleich

# Review: Blutspendeeinrichtungen und Gewebebanken (BSG, GSG), 25. 12. 2026

Keine Rechtsauskunft.

Schritt 1: Gesetzestexte (geltende und frühere Fassungen) und die Fragen mit Signaturen, ohne Antworten. Die Signaturliste enthielt bei
`GSG.Einrichtung.wesentlicheEinfuhraenderung` und `ausnahme_grenze` auch den Rumpf bzw. die erwarteten Werte; insoweit war Schritt 1
nicht blind. Nachgeprüft über `ris_gate.py`: GSG §§ 1, 35 bis 37a, § 3 zum 15. 7. 2009, BSG §§ 18, 19, § 11a zum 21./22. 1. 2010, § 10
zum 31. 12. 2004; Rechtsprechung Suchworte ‚Gewebebank‘ und ‚Gewebesicherheitsgesetz‘ (`Vwgh`, Rechtssätze und Texte), Norm ‚GSG § 3‘
(`Vwgh`, keine Treffer). `tools/zitate.py` über die fünf Module: OK. `tools/hinweise.py --nur-fehler`: 0 Fehler. Nichts gebaut.

## Klasse 1: falsches Ergebnis

1. `GSG/Einrichtung.lean` `gewinnungErlaubt`: die Übergangsfrist des § 37 fehlt. § 37 Abs 1: Wer beim Inkrafttreten Zellen oder Gewebe
   gewinnt „und diesen Betrieb weiterführen möchte, hat innerhalb von sechs Monaten nach Inkrafttreten … eine Meldung gemäß § 19 zu
   erstatten“; Abs 4 untersagt erst bei Versäumen der Frist. Das Modell gibt für einen Altbetrieb ohne Meldung am 1. 5. 2008
   `some .nein` (`gewinnungErlaubt ⟨2008,5,1⟩ false false .nein`). Ausdrücklich erlaubt Abs 2 den Weiterbetrieb nur Gewebebanken; für
   Entnahmeeinrichtungen ist „erlaubt“ eine Folgerung. Vorschlag: Eingabe `altbetrieb`; vom 20. 3. 2008 bis zum Ablauf der sechs
   Monate `.offen` (oder `.ja` als benannte Lesart), § 37 in Kopf und Prüfblatt nachziehen. `erfordernis` hat keinen Stichtag; Abs 2
   (Weiterbetrieb bestehender Gewebebanken bis zur Entscheidung) wenigstens unter „Nicht modelliert“ nennen.
2. `BSG/Dokumentation.lean` `verlangt`/`fehlend`: Z 7 (`spenderausschluss`) wird immer verlangt. § 11 Abs 3 Z 7 nennt „die Feststellung
   eines dauernden oder zeitlich begrenzten Spenderausschlusses, … oder das Vorliegen eines freiwilligen Selbstausschlusses“; bei
   einem geeigneten Spender ohne Ausschluss gibt es nichts zu vermerken. `fehlend false false` meldet dann fälschlich einen Mangel.
   Z 8 und Z 10 sind genau deshalb bedingt. Vorschlag: dritte Eingabe `ausschluss`, Satz und Docstring nachziehen.
3. `GSG/Einrichtung.lean` `gewinnungErlaubt`: § 1 Abs 3 Z 1 fehlt. Das GSG gilt nicht für autologe Transplantate „innerhalb ein und
   desselben medizinischen Eingriffs“; für einen geplanten Fall dieser Art gibt die Funktion bei fehlender Meldung `.nein`. Der Befund
   „Eine nicht gemeldete Einrichtung darf nur bei unvorhergesehenem Bedarf zur eigenen späteren Verwendung gewinnen“ und
   `Fragen/BlutEinrichtungen.lean` `frage_knochen_unerwartet` erwähnen die Ausnahme nicht, obwohl `GSG/Spende.lean` `erfasst` sie
   modelliert (dort auch VwGH Ra 2015/11/0113). Vorschlag: `erfasst`/`erfasstZurZeit` einbeziehen (nicht erfasst: kein Verbot aus § 3,
   eigener Ausgang oder `none`), Befund und Antwort um „innerhalb desselben Eingriffs gilt das GSG nicht“ ergänzen.

## Klasse 2: Lesart zu fest

4. `BSG/Einrichtung.lean` `alsLeiterGeeignet`: `leiterQualifiziert2004` gibt `.ja` auch ohne Berufsberechtigung und bei verneinten
   Kenntnissen (`⟨false, .nein, 0, true⟩`). § 28a erlaubt, „diese Funktion weiterhin auszuüben“; dass er eine fehlende oder später
   verlorene Berechtigung zur selbständigen Berufsausübung ersetzt, sagt er nicht. Vorschlag: bei `!selbstaendigBerechtigt` `.offen`
   (oder `.nein`), Satz und Beispiel.

## Klasse 3: überzogen oder nicht mitbewiesen

5. Notwendige Bedingung als „erlaubt“ ausgegeben: `BSG/Einrichtung.lean` `betriebZulaessig` (Arzt anwesend: `some true`) und
   `gewinnungErlaubt` (bewilligt: `.ja`), `GSG/Einrichtung.lean` `gewinnungErlaubt` (gemeldet: `.ja`). Die Texte sagen „nur … in
   Anwesenheit“, „nur in Blutspendeeinrichtungen, die …“, „nur durch …“. `gewinnungDurchPflege` gibt zudem `some true` in einem Fall,
   in dem der Betrieb nach Abs 6 unzulässig ist (`rueckfrage_nur_beim_betrieb`). Vorschlag: Namen oder Docstrings auf die geprüfte
   Voraussetzung einschränken („Arzterfordernis erfüllt“, „am Bewilligungserfordernis scheitert es nicht“).
6. `Fragen/BlutEinrichtungen.lean` `frage_bus_ohne_arzt`: Gefragt ist, ob die Pflegeperson die Spende **abnehmen** darf (§ 7 Abs 7);
   bewiesen ist nur `betriebZulaessig` (Abs 6). Vorschlag: Konjunktion mit `gewinnungDurchPflege … = some true`.
7. `GSG/Einrichtung.lean` `zweiter_standort`: Der Satz entfaltet nur den ersten Zweig von `erfordernis`; die Lesart des VwGH steckt in
   der Bedeutung der Eingabe `standortBewilligt`. Er steht trotzdem als Schlüsselsatz in der Modultabelle und im Befund. Vorschlag: im
   Docstring als ausgewiesen kennzeichnen und in der Modultabelle durch `ausnahme_grenze` ersetzen. Der Inhalt selbst stimmt mit
   Ro 2016/11/0002 J03 (und J02) überein; Reichweite: örtlich abgegrenzter zweiter Betrieb.

## Klasse 4: Prosa

8. `GSG/Dokumentation.lean` Befund zu `bericht_2016`: „zwischen dem 2. Mai 2017 (ausschließlich) und dem 30. Juni 2017 offen“ ist
   falsch. Offen sind auch der 1. und 2. Mai (`rechtzeitig` mit Verschiebung gibt dort `.offen`): offen vom 1. Mai bis 30. Juni 2017.
   Der Docstring „bis zum verschobenen Aprilende rechtzeitig“ passt ebenso nicht (sicher nur bis 30. April).
9. `GSG/Dokumentation.lean` `vereinbarungAufzubewahren`: § 6 Abs 4 trifft nur Vereinbarungen der **Entnahmeeinrichtung**; § 11 Abs 4
   nennt für Gewebebanken keine Frist. Docstring, Zitatzeile und Befund sagen das nicht. Außerdem gibt `ende = none` auch vor dem
   20. 3. 2008 `some true`.
10. `BSG/Einrichtung.lean` `bescheid_samstag`: Der 24. 12. 2026 ist ein Donnerstag; offen wird es, weil § 33 Abs 2 AVG den
    24. Dezember selbst nennt. Name und Docstring anpassen.
11. `BSG/Dokumentation.lean` Befund „von vor 2005“: die Grenze im Modell ist „vor dem 31. Dezember 2004“.
12. `BSG/Einrichtung.lean` Kopf: Das Zitat zu § 7 Abs 7 lässt den zweiten Satz weg, den `gewinnungDurchPflege` umsetzt.

## Prüfblatt und Stichproben

* Selbst nachgelesen: GSG § 37 (im Vorpaket „no effect (sechs Monate)“; für dieses Paket ergebnisrelevant, Fund 1), BSG § 18 und § 19
  (nicht Teil dieses Pakets; § 19 Abs 3 hat neben der Jahresfrist eine Zwei-Wochen-Frist, die das Vorprüfblatt nicht nennt), BSG § 17
  (nicht modelliert, zutreffend), GSG § 23 (Voraussetzungen ohne Zahl, zutreffend als nicht modelliert).
* Wiederholte Abfrage ‚Gewebebank‘ (`Vwgh`): 2 Rechtssätze, Ro 2016/11/0002 J02 und J03, wie angegeben. ‚Gewebesicherheitsgesetz‘
  (`Vwgh`): 0 Rechtssätze, 2 Entscheidungstexte (Ra 2015/11/0113 zu § 1 Abs 3 Z 1, Ro 2016/11/0002); Ra 2015/11/0113 fehlt im Kopf
  von `GSG/Einrichtung.lean`.
* Stichtage geprüft und bestätigt: § 3 Abs 1a ab 16. 7. 2009 (Fassung zum 15. 7. ohne), § 11a ab 22. 1. 2010, § 10 Fassung ab
  31. 12. 2004, § 22 Abs 3 und 4 und § 16 Abs 6 ab 29. 4. 2017 (§ 37a Abs 1).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `GSG/Einrichtung.lean` `meldungGedeckt`: Eingabe `altbetrieb`, bis 20. September 2008 `offen` (§ 37 Abs 1); Grenztage in `ausnahme_grenze`; § 37 Abs 2 als nicht modelliert genannt. |
| 2 | `BSG/Dokumentation.lean` `verlangt`, `fehlend`: Eingabe `ausschluss` für Z 7 (Lesart, im Docstring). |
| 3 | `meldungGedeckt`: Eingabe `verwendung`, im selben Eingriff `none`; Befund und `frage_knochen_unerwartet` ergänzt. |
| 4 | `alsLeiterGeeignet`: Altqualifikation ohne Berufsberechtigung `offen`. |
| 5 | Umbenannt in `anwesenheitGewahrt`, `pflegeGewinnungGedeckt`, `bewilligungGedeckt`, `meldungGedeckt`; Docstrings sagen, was geprüft ist. |
| 6 | `frage_bus_ohne_arzt` belegt auch § 7 Abs 7. |
| 7 | `zweiter_standort` als ausgewiesen gekennzeichnet; Modultabelle nennt `ausnahme_grenze`. |
| 8 | Befund und Docstring zu `bericht_2016` berichtigt, 1. Mai 2017 im Satz. |
| 9 | `vereinbarungAufzubewahren`: nur Entnahmeeinrichtungen, vor dem 20. März 2008 `none`. |
| 10 | Satz heißt `bescheid_feiertag`. |
| 11 | Befund nennt den 31. Dezember 2004. |
| 12 | § 7 Abs 7 Satz 2 im Zitat ergänzt; Ra 2015/11/0113 im Kopf von `GSG/Einrichtung.lean` genannt. |
