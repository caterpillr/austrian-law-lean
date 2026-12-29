# Review: Landesabgaben-Strafen (OÖ, Tirol) und Triestingtal-Wasserverband (29. 12. 2026)

Unabhängige Gegenprüfung nur gegen die RIS-Texte OÖ-20000583, Tir-20000424 und NÖ-20000669; Daten gegen die Tabellen in `INDEX.md`. Kein Lean-Lauf, keine .lean-Datei geändert. Geordnet nach Schwere (Klasse 1 bis 4).

## Klasse 1: falsches Ergebnis

1. `OoeAbgG/Strafen.lean` `sonstigeAbgabe`, `Fragen` `frage_ooe_zahlungstermin`, Befund: **Der Vorsatz fehlt.** § 12 Abs 1: „… des § 10 oder des § 11 zu verwirklichen, vorsätzlich eine Abgabe, die selbst zu berechnen ist, …“. Fahrlässiges oder schuldloses Zuspätzahlen ergibt `.ja`, die Frage antwortet „Ja“ (strafbar), das Kopfzitat kürzt „vorsätzlich“ mit „…“ weg. Ändern: Vorsatz als `Wertung`-Eingabe, Frage, Befund und `UEBERSICHT` nachziehen (Tirol § 9 Abs 1 nennt keinen Vorsatz, dort richtig).
2. `OoeAbgG` `sonstigeAbgabe`: Die Subsidiarität hat keine Eingabe. Kopf: „die Eingabe muss sie tragen“; es gibt keine. Wer § 10 oder § 11 verwirklicht, bekommt auch bei § 12 Abs 1 `.ja` („ohne hiedurch den Tatbestand des § 10 oder des § 11 zu verwirklichen“). Ändern: Eingabe wie in Tirol.
3. `Rahmen.zahlungsverzug`: Ist der fünfte Tag kein Werktag, ergibt **jeder** spätere Tag `offen`, auch Tag 30 oder 300. Keine Verschiebung reicht so weit; offen sein kann nur die Zeit bis zum nächsten Werktag. Ändern: nächsten Werktag als Eingabe (oder Kalender aus `Grundlagen/Fristende`), danach `.ja`.
4. `NOeWVTriesting/Strafen.anzeigeRechtzeitig` / `veraenderungsVerstoss`: Ab Tag 15 immer `offen`, auch nach einem Jahr; lit c kann nie `.ja` werden, auch „nicht erstattet“ nicht. § 29 Abs 1: „spätestens zwei Wochen nach ihrem Eintritt“; § 33 lit c: „nicht oder nicht rechtzeitig“. Ändern: offen nur im Verschiebungsfenster; bewilligte Verlängerung (§ 29 Abs 3 „auf Antrag“) als Eingabe.
5. `TirAbgG.verkuerzungBewirkt` lit b: „den Abgabenvorschriften zuwider“ fehlt (§ 7 Abs 2 lit b). Eine erlaubterweise (Stundung, Raten) noch nicht entrichtete Abgabe gilt als verkürzt. Ändern: Eingabe ergänzen.
6. `Fragen` `frage_tirol_nachsicht`: „Ohne Verzicht und mit vollständiger Zahlung ist es keine Verkürzung“ ist falsch für bescheidpflichtige Abgaben (lit a „nicht oder verkürzt festgesetzt“; das Modell selbst: `verkuerzungBewirkt true false true false = true`). Ändern: auf selbst zu entrichtende Abgaben einschränken.
7. `TirAbgG.ordnungVerstoss`: Die Tätereigenschaft fehlt. § 9 Abs 2: „Wer als Abgabepflichtiger oder bei der Wahrnehmung von Angelegenheiten Abgabepflichtiger“. Ein Dritter ergibt `true`.
8. `Fragen` `frage_triesting_bereitstellung`: „Ja“ (zulässig) prüft nur den Mindestbetrag. § 24 Abs 2 verlangt auch, dass der Jahresertrag „25 % des Jahresaufwandes des Verbandes nicht übersteigt“. Ändern: „Das ist offen“ oder die Frage auf den Mindestbetrag beschränken.
9. `Gebuehren`: § 35 Abs 1 fehlt. § 24 Abs 2 und 3 gelten ab 1. 1. 2016, aber „Bis zum Inkrafttreten der angepassten Wassergebührenordnung ist die bisherige Rechtslage … weiter anzuwenden“ (längstens ein Jahr Frist). Für 2016 liefert das Modell ohne Vorbehalt die neue Tabelle. Ändern: Übergang nennen oder offen lassen.
10. `gratisMenge`, `grossAnschluss`, `wohnhausanlage`: `none` bei nicht glatter Teilung, obwohl das Gesetz bestimmt ist (§ 27: 5 % von 1 m³ sind 50 Liter). `grossAnschluss` teilt vor dem Vervielfachen (`tarif % 41 = 0`) und fällt bei fast jedem echten Tarif aus; `wohnhausanlage 100 1` ist `none`, obwohl eine Wohnung nur die Tarifpost zahlt. Ändern: exakt rechnen (Bruch bzw. kleinere Einheit) oder als Grenze ausweisen.

## Klasse 2: falsche Aussage in Kopf oder Docstring

11. `Gebuehren`, Kopf „Geltungsbeginn“: Wrapper für §§ 5, 24, 25 („Vor diesen Tagen liefern die Wrapper `none`“) gibt es nicht; nur `anschlussgebuehrFuer`. `Rahmen`: „alle Ergebnisse für Sachverhalte vor dem Beginn sind `none`“ stimmt auch für OÖ und Tirol nicht (nur `hoechstbetragFuer`). `TirAbgG`: `fassungBeginn` kennt § 13 nicht.
12. `Gebuehren`, Lesarten: „‚soweit … nichts anderes bestimmt ist‘ (Eingabe) bleibt offen“; `absoluteMehrheit` hat keine solche Eingabe.
13. `OoeAbgG`, Kopf: Verwaltungsabgaben „geht als Eingabe ein“; es gibt keine (`Abgabe` kennt nur Landes- und Gemeindeabgabe). Zitiert wird „§ 1 Abs 1“, § 1 hat keine Absätze. Der Vorbehalt „insoweit, als in den Abgabenvorschriften nicht anderes bestimmt ist“ fehlt ganz.
14. `Rahmen`, Kopf: Am Wochenende „ist die Frist nach der Verfahrensvorschrift zu verschieben“ behauptet mehr, als der Text sagt, und widerspricht „offene Lesart“.
15. `Gebuehren`, Befund: `wasserbezugsgebuehr` ist bei gefallenem Zählerstand keine „Verringerung der Grundlage“. Zu § 22 ist „Verringerung nicht geregelt“ eine Lesart („Ändert sich die Grundlage“ erfasst auch Verringerungen) und so zu kennzeichnen.
16. `TirAbgG`, Befunde: `verkuerzung_bewirkt` ist als Satz nicht vorhanden; dass lit c „unabhängig davon, ob ein Bescheid nötig war“ gilt, zeigen nur Beispiele ohne Bescheidpflicht. Docstring `fahrlaessig` („ohne den Vorrang des § 7 Abs 1 (eine Eingabe)“) ist unverständlich, eine solche Eingabe gibt es nicht.
17. `TirAbgG`, Rechtsprechung: `INDEX.md` nennt zu „AbgG Tir“ einen Treffer beim LVwG (Volltext in `Tir-20000424-cases.txt`). Der Kopf erwähnt ihn nicht; lesen oder nennen (hier nicht gelesen).

## Klasse 3: fehlende Kennzeichnung

18. § 21: Abs 2 verlangt „bei Anschlüssen ab 80 mm Durchmesser“ die Bemessung nach Stundenbedarf, Abs 3 gibt für 80 mm den Faktor 43,1, Abs 4 spricht von „größeren“. `tarifpost … 80` entscheidet das still. Als Lesart bzw. Spannung im Wortlaut nennen.
19. `grossabnehmerZulaessig`: Die Voraussetzung „Unternehmungen und Betriebe mit größerem Wasserverbrauch“ (§ 25 Abs 5) ist keine Eingabe.
20. `NOeWVTriesting/Strafen`, Lesart BAO: § 32 Abs 1 verweist nur für „Verfahren zur Bemessung, Vorschreibung und Einhebung der Gebühren“ auf die BAO; die Einschränkung nennen.
21. `TirAbgG.selbstberechnet`: `.ja` ohne Prüfung eines Verschuldens; als Grenze nennen (der Text nennt keine Schuldform, das Schweigen ist nicht „verschuldensunabhängig“).
22. „Nicht modelliert“ ist lückenhaft: Tir § 13 Abs 1 und 3; § 5 Abs 4 bis 6 (Umlaufbeschluss: „einfache Mehrheit“); § 25 Abs 3 und 6; § 27 Satz 2; § 23 Abs 2. Tir §§ 11 und 12 (Nachzahlung, Pfandrecht) sind Rechtsfolgen, nicht „Organisation“.

## Klasse 4: Prosa

23. `grossAnschluss`-Beispiel: 300 Euro ist die Gebühr, nicht „je Einheit“. „rundet die Tarifposten nicht vor“: gemeint ist „schreibt keine Rundung vor“. `frage_ooe_zahlungstermin`: „müssen … zahlen erst am sechsten Tag“ ist kein Satz. `frage_triesting_wohnhausanlage`: „Ja“ auf eine Wie-hoch-Frage.

Ohne Befund: Strafhöhen, Kappen und Ersatzfreiheitsstrafen (§§ 10 bis 12 OÖ, 7 bis 9 Tir, § 33 NÖ), Stimmen und Beschlussfähigkeit, Klassengrenzen des § 24 Abs 3, Faktortabelle, Schwellen § 13 Abs 2 / § 33a Abs 2; die „…“-Zitate stimmen mit dem Text überein (Auslassungen siehe Punkt 1).

## Nicht geprüft

Rechtsprechung (auch `*-cases.txt` und `RIS-WANT.md`), frühere Fassungen, BAO, VStG, NÖ Wasserleitungsanschlussgesetz, Anlage 1, Wassergebührenordnung. Die Geltungsdaten stehen nicht in den Gesetzestexten (außer § 35); die genannten stimmen mit `INDEX.md` überein. Build, Gate, `Verstoss`-Nutzung außerhalb der sechs Dateien und die Aussagen zur COVID-Fristenhemmung nicht geprüft.
