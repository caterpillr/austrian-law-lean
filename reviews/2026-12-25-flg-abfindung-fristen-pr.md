# Review: Flurverfassung (Burgenland, Kärnten, Oberösterreich), Abfindung und Fristen, Stand zur Einreichung

Gegenstand: `AustrianLawLean/{BgldFLG,KtnFLG,OoeFLG}/Abfindung.lean`, `AustrianLawLean/Flurverfassung/{Abfindung,Fristen}.lean`,
`AustrianLawLean/Fragen/FlurverfassungAbfindung.lean`, die Änderungen an den drei `Verfahren`-Modulen und der Eintrag in
`site/befunde.md`. Stand 25. 12. 2026. Quellen: die Gesamtfassungen der drei Gesetze (abgerufen am 24. 12. 2026). Zuerst
wurden die Fragen und Grenztage ohne Modell beantwortet, dann verglichen, danach das frühere Review gelesen. Die Werte in den
Gegenbeispielen sind aus den Definitionen abgeleitet, nicht ausgeführt. Keine Rechtsauskunft.

Die neun Fragen stimmen im Ergebnis mit der unabhängigen Beantwortung überein (zu einer siehe Fund 2). Grenztage
nachgerechnet: fünf Prozent und ein Fünftel einschließlich; Rechtskraft 1. 6. 2026, Ende 29. 6.; Übernahme 5. 7. 2026, Ende
7. 9.; Pacht und Miete ab 2. 3. 2026 bis 2. 6. und 2. 4.; zehnter Jahrestag und drei Jahre beim Wertausgleich.

**Nachträgliche Änderung (keine Fristrechnung vor dem Jahr 2000):** geprüft. Die Ländermodule antworten für solche Tage mit
`none` oder `offen`; die Tore davor liefern kein festes Ja oder Nein aus der Tageszählung. Offen geblieben sind die Funde 4
und 8.

Klasse 1 (verdrehte Ungleichung oder Rundung): kein Fund.

Klasse 2 (Widerspruch zum Text): kein Fund.

## Klasse 3: zu weit gehende Aussagen, fehlende Voraussetzungen

### 1. Fünf Prozent ohne den Vorbehalt der Geldabfindung (Oberösterreich, Kärnten)
`OoeFLG.Abfindung.unterschiedOk`, `KtnFLG.Abfindung.unterschiedOk`. § 19 Abs 9 Oö. FLG: „Der Unterschied ... darf -
unbeschadet der Bestimmung des Abs. 2 - nicht mehr als fünf vom Hundert ... betragen“. § 25 Abs 8 K-FLG misst am „nach Abs. 7
errechneten Abfindungsanspruch“. Die Docstrings sagen nicht, welcher Anspruch einzugeben ist. Gegenbeispiel: Anspruch
10 000 Euro, davon 3 000 Euro in Geld abgefunden, Grund 7 000 Euro: `unterschiedOk ⟨2026,12,25⟩ 1000000 700000 = .nein`, obwohl
die Abfindung zulässig sein kann. Nur das Burgenland nennt „`anspruch` nach Abs 1“.
Vorschlag: in beiden Docstrings „Anspruch nach Abzug der Geldabfindung und der Grundaufbringung“ (Kärnten: „nach Abs 7,
siehe `bemessungsAnspruch`“; Oberösterreich: § 19 Abs 1 und 9).

### 2. Geld statt Grund: die Zustimmung zur Höhe fehlt in der Antwort
`Fragen.FlurverfassungAbfindung.frage_ooe_geld_pflicht`. Frage: „wollen Sie statt eines Grundstücks Geld ... Kann die Behörde
das ablehnen?“, Antwort „Nein“. § 19 Abs 4: „Die Zustimmungserklärungen nach Abs. 2 und 3 müssen sich auch auf die Höhe der
Geldabfindungen und Geldleistungen beziehen“. Wer Geld will, aber der Höhe nicht zustimmt, hat nicht zugestimmt. Die Annahme
steht nur im Docstring von `geldabfindungOoe`.
Vorschlag: in die Frage aufnehmen: „Sie und alle Berechtigten stimmen auch der Höhe schriftlich zu.“

### 3. Befund zur Aufteilung ohne die zweite Voraussetzung
`site/befunde.md`, „Flurverfassung: Geld statt Grund“: „teilt Oberösterreich nur auf Antrag aller auf, die beiden anderen
Länder schon auf Antrag eines Einzigen“. Alle drei Gesetze verlangen daneben, dass die Aufteilung dem Zweck bzw. den Zielen
dient (Bgld § 20 Abs 5, Ktn § 25 Abs 6, Oö § 19 Abs 5).
Vorschlag: „... wenn die Aufteilung dem Zweck des Verfahrens dient“ ergänzen.

### 4. „für jedes Datum“ gilt nur ab dem Jahr 2000
`Flurverfassung.Fristen.ende_mit_laufendem_jahr`, `ende_vereinbart`. Die Docstrings sagen „für jedes Datum“. Beide Sätze tragen
seit der Änderung die Hypothesen `zaehlbar … = true`; vor 2000 ist `vertragsEnde` gleich `none`.
Vorschlag: „für jedes Datum ab dem Jahr 2000“.

### 5. Rechtsprechungssatz ist die Verneinung der Eingabe
`OoeFLG.Abfindung.bewirtschaftbarBeiZufahrt`, `unguenstige_zufahrt_hindert_nicht`. Die Definition ist `dadurchUnmoeglich.nicht`;
eine ungünstige Zufahrt kommt nicht vor, und die zweite Hälfte („macht sie sie unmöglich, ist sie nicht zulässig“) ist § 22
Abs 1 Z 3 selbst. Ein Satz, der nicht über den Gesetzestext hinausgeht, ist nach den Projektregeln kein
Rechtsprechungssatz. Der zitierte Rechtssatz ist zudem vor der Fassung ab 2014 ergangen; das steht nirgends.
Vorschlag: Eingaben `zufahrtUnguenstig` und `bewirtschaftungUnmoeglich` führen und beweisen, dass `zufahrtUnguenstig` das
Ergebnis nicht ändert; die zweite Hälfte als Wortlaut ausweisen.

## Klasse 4: kleinere Unschärfen

6. **Aussetzung 2020 bei Kündigungen:** `kuendigungsfrist` (drei Länder) prüft `aussetzung2020` gegen das rechnerische Ende,
   die Anträge gegen das verschobene. Rechtskraft 21. 12. 2019: Das Ende, Samstag 21. 3. 2020, rückt auf den 23. 3., also in die
   Aussetzung; die Funktion rechnet trotzdem (`kuendigungsfrist false ⟨2019,12,21⟩ ⟨2020,3,24⟩ = some .nein`), gegen die
   Lesart im Kopf. Vorschlag: gegen das verschobene Ende prüfen.
7. **Ungeprüfte Voraussetzungen der Übernahme:** `planErlassen` und `vorRechtskraftDesPlanes` wurden nach dem früheren Review
   ergänzt, aber kein Satz und kein Beispiel setzt eines davon auf `false` (drei Länder). Eine Verfälschung dieses Gliedes
   bliebe unbemerkt. Vorschlag: je Land zwei Beispiele mit Ergebnis `.nein`.
8. **`vertragsEnde` bei abgelaufenem Jahr:** Liegt `laufendEnde` mehr als ein Jahr vor dem frühesten möglichen Ende, ist der Bereich
   umgekehrt (`vertragsEnde 3 ⟨2026,10,1⟩ ⟨2025,6,30⟩ none` ergibt „offen“ von 1. 1. 2027 bis 30. 6. 2026). Vorschlag: für
   `laufendEnde` vor `kuendigung` `none`.
9. **`BgldFLG.Abfindung.uebernahme_ohne_rechtskraft`:** „auch wenn alle zustimmen und die Wertungen offen sind“. Die Beispiele
   haben drei Schweigende, im ersten ist nur eine Wertung offen, im zweiten keine. Vorschlag: den Docstring auf die zwei
   Beispielfälle beschränken.
10. **Bergbauberechtigte ohne Zustimmung der Eigentümer:** `nichtLandwirtschaftlichZulaessig` (Bgld, Oö) verlangt ihre
    Zustimmung auch auf dem Weg ohne Zustimmung der Eigentümer (Grenzänderungen, gemeinsame Anlagen). Der Wortlaut hebt dort
    nur die Zustimmung der Eigentümer ausdrücklich auf; das ist eine vertretbare, aber nicht genannte Lesart. Vorschlag: unter
    „Lesarten“ führen.
11. **Vergleiche im Befund der Module:** `geldabfindung_oe_pflicht` und `aufteilung_braucht_alle_ooe` beweisen nur
    Oberösterreich; die daneben behauptete Lage in Burgenland und Kärnten steht in anderen Modulen. Vorschlag: dort die
    Fundstellen (`aufteilung_ein_antrag_bgld`) mitnennen.
12. **`Flurverfassung.Fristen`, Befund „Verschobenes Ende“:** „ist der Montag noch rechtzeitig“ ist an einem Datum gezeigt und
    gilt nicht, wenn der Montag ein Feiertag ist. Vorschlag: „zum Beispiel“ und „der nächste Werktag“.
13. **Burgenland, Geltungsbeginn:** § 109 Abs 1 nennt neben § 26 Abs 1 und § 27b Abs 1 auch § 20 Abs 5; der Kopf von
    `BgldFLG/Abfindung.lean` lässt das weg.
14. **`OoeFLG.Abfindung.ersatzBetrag`** hat keinen Stichtag, obwohl § 20a erst ab 1. 1. 2014 modelliert ist. Vorschlag: im
    Docstring nennen, dass die Funktion nur rechnet und `schadenersatz` das Datum prüft.

## Prüfblatt

Drei als wirkungslos geführte Stellen nachgelesen:

* Bgld § 15 Abs 1 (Neubewertung von Amts wegen): ändert keine Rechnung des Pakets. Bestätigt.
* Bgld § 26 Abs 2 bis 4 (Eigentumsübergang unter auflösender Bedingung, vorläufige Geldabfindungen, Übergangsbestimmungen):
  Rechtsfolge und Befugnis. Bestätigt.
* Bgld § 20, „Rest ohne Rechenregel“: nicht ganz. Abs 3 Satz 2 („Eine Grundzuteilung gegen Geldleistung ist nur zulässig,
  wenn dadurch eine Verbesserung der Agrarstruktur eintritt und die Partei zustimmt.“) entscheidet über eine Zulässigkeit,
  ebenso Ktn § 25 Abs 4 und Oö § 19 Abs 3 lit a. Die Köpfe führen „Verwendung des Grundes“ unter „Nicht modelliert“ (Oö,
  Bgld, Kärnten), es ist also ausgewiesen; die Einordnung im Prüfblatt ist zu berichtigen.


## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | Docstrings von `unterschiedOk` (Oberösterreich, Kärnten) sagen, welcher Anspruch einzugeben ist. |
| 2 | Frage nennt die schriftliche Zustimmung auch zur Höhe. |
| 3 | Befund nennt die Voraussetzung des Zwecks. |
| 4 | Docstrings auf Daten ab 2000 eingeschränkt. |
| 5 | Nicht mehr als Rechtsprechungssatz geführt, sondern als ausgewiesen; ältere Fassung des Rechtssatzes genannt. |
| 6 | Die Aussetzung 2020 wird gegen das verschobene Ende geprüft (drei Länder), mit Beispiel. |
| 7 | Je Land Beispiele mit `planErlassen` und `vorRechtskraftDesPlanes` auf `false`. |
| 8 | `vertragsEnde` gibt `none`, wenn auch das folgende Jahr vor dem frühesten Tag endet. |
| 9, 12, 13, 14 | Docstrings, Befund und Kopf angepasst. |
| 10 | Als Lesart genannt (Burgenland, Oberösterreich). |
| 11 | Unverändert: die Sätze je Land stehen in den Modulen der Länder. |
