# Review nur der Lean-Aussagen: Musikschulen, Landes-Öffnungszeiten, Oö. SDLG (23. 12. 2026)

Geprüft: Definitionen, Sätze, Docstrings, Kopf-Befunde, Fragen und die drei neuen Zeilen in `site/befunde.md`; einzelne Stellen gegen die
gespeicherten RIS-Texte (Sbg §§ 2 bis 9 und 14, Stmk §§ 1, 2, 5 bis 7). Kein Lake-Lauf, keine RIS-Abfrage.
Klassen: 1 falsches Ergebnis, 2 fehlende Prüfung oder Voraussetzung, 3 Überdehnung oder Name, 4 Text.

## Klasse 1

1. `StmkOeffnV/Offenhaltezeiten.lean`, `kerzenTag`, `offenhalten`, Beispiel `.kerzen` am 30. 10. § 1 Abs 4 zählt „am Muttertag, am 30. Oktober,
   23. und 24. Dezember, sofern diese Tage auf einen Sonntag fallen, und am 1. November“ auf. Das Modell gibt am Freitag, 30. 10. 2026, 17.59 Uhr
   `ja`. Nach dem Satzbau gehört der 30. Oktober zur Sonntags-Bedingung; mindestens ist es eine offene Lesart, die nicht fest verdrahtet werden
   darf (AGENTS 3.2). Vorschlag: `ja` am 30. 10. nur am Sonntag, werktags `offen`; Beispiele, Docstring „Auch an einem Werktag“, den Satz an
   `offenhalten` („auch an Werktagen“) und den Kopf anpassen.
2. `NOeMSchG/Schulgeld.lean`, `ermaessigungZulaessig`. Mit `sozial = .nein`, `foerderungswuerdig = .nein` ist ein Abzug von 500 bei 1 000 Cent
   `nein`, der volle Erlass (1 000) aber `offen`. Feststehend schlägt offen: Ohne jeden Grund deckt Abs 4 auch den Erlass nicht. Vorschlag: beim
   vollen Erlass `.nein`, wenn `Wertung.oder sozial foerderungswuerdig = .nein`, sonst `.offen`; Beispiel ergänzen.

## Klasse 2

3. `StmkOeffnV`, `.campingBadeplatz`, `.kirchenfest`, `.eisenerz`, `.baernbach`, `.riegersburg`, `.spielfeld`, `.veranstaltung`;
   `frage_stmk_camping_samstag`. §§ 2 und 5 bis 7 erlauben nur den Verkauf bestimmter Waren. Weder Eingabe noch Kopf nennt das (das Zitat zu § 2
   kürzt die Warenliste mit „[…]“ weg). „Mein Campingshop … Darf er?“ wird mit einem unbedingten Ja beantwortet. Vorschlag: Eingabe
   `warenImKatalog` oder ausgewiesene Annahme im Kopf, in den Docstrings von `Ort` und in der Frage.
4. `VbgOeffnV`, `moFr` und `samstag`, `.campingBadeplatz`. § 4 Abs 2 gilt nach dem Kopf nur auf den „in Betrieb befindlichen“ Camping- und
   Badeplätzen und für bestimmte Waren; beides ist keine Eingabe. Vorschlag: Feld `inBetrieb`, Waren als Annahme.
5. `VbgOeffnV`, `samstag`, `letzteVierSamstageVor24Dez`. Die Tatsache ist aus dem Stichtag berechenbar; mit `true` gibt auch der 20. 6. 2026
   `ja` bis 18.00 Uhr. Vorschlag: aus dem Datum rechnen.
6. `SbgOeffnV`, `Lage.gebietsListe`. Ein Feld für zwei verschiedene Listen (§ 7 Abs 3 Winter, § 8 Abs 3 Sommer; z. B. steht Rußbach nur in der
   Winterliste, Golling nur in der Sommerliste). Wer das Feld nach der falschen Liste setzt, bekommt `ja`. Vorschlag: `winterListe` und
   `sommerListe`.
7. `TirMSchG`, `anteilCent`. `leistung > gesamt` ist unmöglich und liefert trotzdem einen Anteil über der Einnahme. Vorschlag: `none`, dann gilt
   `anteil_le_einnahme` ohne die Hypothese `l ≤ g`.
8. `KtnMSchG`, `rueckerstattungPflicht`. Bei Teilzahlung `nein`, obwohl der Text dazu schweigt (auch die Lesart „das bereits Geleistete“ ist
   möglich). Die Lesart ist genannt, ein Satz oder Beispiel mit dem Unterschied der beiden Lesarten fehlt. Vorschlag: `.offen` bei Teilzahlung.
9. `KtnMSchG.ermaessigungZumStichtag`, `OoeMSchG.ermaessigungNachStammfassung`, `TirMSchG.anteilZumStichtag`. Der Stichtag ist ein vom Aufrufer
   gesetzter `Bool`; der Geltungsbeginn wird nicht geprüft. Vorschlag: `Datum` und `Datum.le` wie in den Öffnungszeiten.
10. Fehlende Beispiele für Ausgänge und Grenzen. `NOeOeffnV`: `campingplatz`, `wallfahrtsort`, `prater`, `festRahmen`,
    `naturblumenKrankenhaus`, `naturblumen` (12.00/12.01), 30. 4./1. 10. bei Gebratenem. `StmkOeffnV`: `eisenerz`, `baernbach`,
    `riegersburg`, `spielfeld`, `piber`, `kirchenfest`, `veranstaltung`, Sportorte (480/481 Minuten, 29. 11. 2017), `wallfahrtsort`,
    `naturblumenKrankenhaus`, Muttertag. `SbgOeffnV`: § 2 Abs 3, § 3, Messen, 31. 12., Christbaum, 15./16. 9. `OoeProstG`:
    `mindestalterVerbotAb = some false` (18. Geburtstag).

## Klasse 3

11. `site/befunde.md` (Landesverordnungen), Köpfe von NÖ, Stmk, Sbg. „Nie nein“ ist nur für Vorarlberg bewiesen (`VbgOeffnV.nie_nein`).
    Vorschlag: `nie_nein` je Modul; in der Zeile „bei den Öffnungszeiten“ ergänzen (`NOeOeffnV.flaeche` gibt `nein`).
12. `site/befunde.md` (Schulgeld), `Fragen.noeUeberHaelfteFrage`. „Höchstens die Hälfte“ bzw. „mehr als die Hälfte: Nein“, das Modell lässt den
    vollen Erlass aber `offen`. Vorschlag: „ein voller Erlass ist offen“ ergänzen. In derselben Zeile ist „nur auf Antrag oder nach Anhörung“
    unklar: Oö. verlangt den Antrag, Kärnten die Anhörung.
13. `OoeProstG`, Docstring `oo_abgrenzung_hebt_schutz` und `site/befunde.md` (Abstand). „Bahntrasse oder Mauer“ genügt scheinbar; der Text
    verlangt, dass weder Verbindungswege noch Sichtverbindung bestehen. Vorschlag: Bedingung mitnennen.
14. `OoeProstG`, Befund „Mindestalter ist ein Verbot, kein Bewilligungsgrund“. „Kein Bewilligungsgrund“ belegt nichts im Modul. Vorschlag:
    Halbsatz streichen.
15. Sätze, die nur eine Definition auswerten, stehen als Schlüsselsatz in Modultabelle oder Befunden (AGENTS 3.2): `ohne_anhoerung_nein`,
    `rueckerstattung_ja_nur_bei_voller_zahlung`, `ohne_antrag_nein`, `ja_nur_mit_antrag`, `ermaessigung_nicht_geregelt` (Konstante),
    `vor2015_nicht_geregelt`, `oo_wiederholung_verdoppelt`, `oo_abstand_150_grenze`. Die `OoeProstG`-Sätze sind zudem nicht „ausgewiesen“.
16. `TirMSchG`, Befund „rundet nach unten (`anteil_le_einnahme`)“: Der Satz beweist nur „höchstens die Einnahme“, und nur für `l ≤ g`.
17. `NOeMSchG.minderjaehrig_im_gebiet_nicht_erfasst`: Die Eingabe ist „nicht volljährig oder nicht entscheidungsfähig“; der Name sagt nur
    minderjährig. `KtnMSchG.vor_inkraft_nicht_geregelt`, `OoeMSchG.vor_stammfassung_nicht_geregelt`: gemeint ist „nicht geprüft“.
18. `Fragen.frage_vbg_woche_frei_2015`, `frage_noe_8_dezember`: Der zweite Teil (verbrauchte Woche: offen) bzw. der Zeitraum 8 bis 20 Uhr ist im
    Satz nicht bewiesen (nur 20.15 bzw. 19.00 Uhr).

## Klasse 4

19. `VbgOeffnV`, Kopf „Nicht modelliert: Ostern“: „27. Dezember bis … nicht modelliert“, der Code rechnet 27. 12. bis 27. 3.
20. `StmkOeffnV`, Docstring `sonnFeiertagErlaubt`: „endet am Ostermontag“, der Text sagt „ersten Sonntag nach Ostern“. Im Kopf widersprechen sich
    die zwei Punkte zu „begrenzt mit acht Stunden“; die Stifte, Ausflugsziele und Kirchenfeste lesen `gebietsListe` nicht, anders als der
    Feld-Docstring sagt.
21. `NOeOeffnV`, Kopf: „Ein `nein` gibt die Verordnung nicht aus“ (außer `flaeche`); Befund „die Gemeindeliste der Anlage 1 entscheidet über das
    ganze Land“ ist unverständlich.
22. `SbgOeffnV`, Kopf „Geltungsbeginn“ nennt § 9 nicht, den der Code ab 22. 2. 2014 rechnet (§ 14 Abs 6); § 4 Abs 1 (Fassung ab 1. 6. 2012,
    § 14 Abs 5) fehlt. Beispiel-Docstring „vor dem Stichtag 2008 nichts“ ohne Beispiel; Befund „ein zweites Zeitfenster“ unverständlich.
23. `VbgOeffnV`, Docstring `werktag_1930` ist verdreht („ist die Verordnung bis 19.30 Uhr erlaubt“); Beispiel-Docstrings sagen „nicht erlaubt“,
    wo das Ergebnis `offen` ist.
24. `OoeProstG`: § 5 Abs 2 ist modelliert, aber im Kopf nicht zitiert und fehlt in der Zeile `-- Modultabelle:`.

## Ohne Fund

Keine Wertung `offen` wird still zu `Bool`; keine ungelesenen Parameter gefunden; keine Sätze mit unerfüllbaren Hypothesen.
`abstandOoe` je Schutzobjekt, die Geldstrafen und die Lesart an der 150-m-Grenze passen. Sbg § 9 benutzt zu Recht die Schutzzonen des § 6.

## Erledigung

Alle Funde geprüft:

| Fund | Erledigung |
| --- | --- |
| 1 | behoben: 30. Oktober nur am Sonntag |
| 2 | behoben: ohne jeden Grund ist auch der volle Erlass `nein` |
| 3 | behoben: Eingabe `warenImKatalog` für §§ 2 bis 7, Frage nennt die Annahme |
| 4 | behoben: Feld `inBetrieb`; die Waren gehören zur Definition der Art |
| 5 | behoben: die letzten vier Samstage werden aus dem Datum gerechnet |
| 6 | behoben: `winterListe` und `sommerListe` |
| 7 | behoben: `none` |
| 8 | behoben: Teilzahlung `offen` |
| 9 | behoben: Stichtag als `Datum` in Kärnten, Oberösterreich und Tirol, Beispiele beiderseits |
| 10 | Beispiele für die Ausgänge und Grenzen in NÖ, Stmk, Sbg und Oö. ergänzt |
| 11 | behoben: `nie_nein` in allen vier Modulen (beim Offenhalten) |
| 12 bis 14 | Befundzeile, Docstrings und Befund berichtigt |
| 15 | Sätze als ausgewiesen gekennzeichnet bzw. aus der Modultabelle genommen |
| 16 | Befund berichtigt: die Abrundung zeigen die Beispiele |
| 17 | Sätze umbenannt |
| 18 | beide Teile der Fragen bewiesen |
| 19 bis 24 | Texte berichtigt |
