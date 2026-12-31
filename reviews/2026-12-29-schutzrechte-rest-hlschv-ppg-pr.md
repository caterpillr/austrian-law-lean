# Semantische Prüfung: Halbleiterschutz-Verordnung und Produktpirateriegesetz 2020 (zweite Durchsicht)

Gelesen: die Gesamttexte beider Vorschriften, §§ 3, 9, 10, 18 HlSchG, danach `HalblSchV/Anmeldung.lean`, `ProdPiratG2020/Kosten.lean`,
`Fragen/SchutzrechteRest.lean`. Ohne RIS-Abfragen und ohne Build.

## Klasse 1: falsches Ergebnis

1. **`ohneWeitePruefung` sagt „ja“ ohne alle Erfordernisse des § 9 HlSchG.** § 10 Abs 1 verlangt „§ 9 und der darauf gestützten Verordnung“.
   § 9 Abs 2 Z 4 fordert bei jeder Anmeldung auch „Angaben über die Berechtigung zur Geltendmachung des Anspruches (§ 5)“, § 9 Abs 1 die
   Schriftform. Beides ist weder Eingabe noch ausgewiesene Annahme: `musterEinreichung.ohneWeitePruefung true = ja`.
2. **Vertreter fehlt** (`Antrag.anmelderAngaben`). § 2 Abs 1 Z 1 ist eine Muss-Vorschrift: Ist ein Vertreter bestellt, müssen sein Name und
   seine Anschrift enthalten sein. Ein solcher Antrag ohne Anschrift des Vertreters ergibt „ja“. Der Grund im `@nicht-modelliert` trägt nicht
   (bedingte Angaben sind Eingaben, wie bei `herleitung`); „Nicht modelliert“ nennt es zu Unrecht „Kann-Regel bzw. kein Anspruch“.
3. **`frage_vernichtung_einverstanden` antwortet „Ja“ ohne Fristablauf.** Wer gestern verständigt wurde und noch nicht geantwortet hat, kann
   noch widersprechen. „Weder … noch fristgerecht“ steht erst mit Ablauf der Frist fest (Art 23 bzw. 26 der Verordnung). `vernichtungFiktion`
   hat dafür keine Eingabe: `widerspruchFristgerecht = false` bei laufender Frist ergibt `.einverstanden`. Vorschlag: Eingabe `fristAbgelaufen`.
4. **`frage_2019_nicht_in_kraft` und „Geltungsbeginn“ lesen § 8 Abs 1 als Übergangsregel.** „Dieses Gesetz gilt dafür nicht, denn es gilt erst
   für Vorgänge ab dem 1. Juli 2020“: Der Text sagt nur, wann das Gesetz in Kraft tritt; eine Übergangsbestimmung hat es nicht. Ob § 5 für
   Kosten gilt, die nach dem 1. Juli 2020 aus einer Zurückhaltung von 2019 entstehen, ist offen. Der Satz `inKraft ⟨2019,6,1⟩ = false`
   beantwortet die Frage nicht. Auch der Kopf widerspricht sich („Davor gilt das PPG 2004“ und „nicht welches Recht vorher galt“).

## Klasse 2: irreführende Aussage

5. **Befund „Vor dem Stichtag … nie `nein` oder `ja`“** stimmt nur für `anforderungenZum`. `(mitTag ⟨1995,6,1⟩).ohneWeitePruefung false = nein`,
   obwohl die damalige Fassung von § 10 HlSchG nicht gelesen ist.
6. **§ 2 Abs 4, Docstring von `herkunftAngegeben`:** „Staatsangehörigkeit, Aufenthalt oder Niederlassung“. Der Text verlangt Staatsangehörigkeit
   **und** gewöhnlichen Aufenthalt **oder** den Ort der Niederlassung. Wer nur die Staatsangehörigkeit angibt, setzt danach `true` und erhält „ja“.
7. **Titel widersprüchlich.** `titelWert` prüft den Titel als Pflicht (`@key p2/abs2`), „Nicht modelliert“ sagt dagegen „Titel der Topographie …
   Kann-Regel“. Die Pflicht folgt aus § 9 Abs 2 Z 1 HlSchG; Kann ist nur die Form nach § 2 Abs 2.
8. **Lesart „Verwertung vor der Anmeldung“** nennt „`offen` als Voreinstellung“; die Struktur `Antrag` hat keine Voreinstellung.

## Klasse 3: kleiner

9. Vor dem 1. Juli 2005 bleibt auch ein feststehender Mangel nach §§ 1, 3, 4 (seit 1988 unveränderte Fassungen) `offen`, etwa gar keine
   Unterlagen. Ob § 9 HlSchG alt daran etwas ändert, ist nicht gelesen; die Lesart sollte das nennen.
10. § 5 Abs 2 und 3 HlSchV (kein Kopierrecht; Auszüge ohne Unterlagen) stehen als „Verfahren“ ohne Wirkung. Beides sind entscheidbare
    Rechtsfolgen und wären modellierbar. § 7 Abs 1 und § 2 PPG 2020 sowie § 3 Abs 2 HlSchV sind zu Recht ohne Regel.
11. Befund „Die Einziehung … braucht die festgestellte Verletzung“: Laut Lesart sagt der Text nicht, dass sie sonst ausgeschlossen ist;
    besser „Im Modell gibt es `.einziehung` nur mit Feststellung“.
12. Der Docstring über `Sicherheit` beschreibt die Rechtsarten statt der Eingaben zu § 4.
13. „Die frühere Fassung ist nicht gelesen“ (`frage_1995_offen`, Kopf von `Anmeldung.lean`): Der Wortlaut von § 2 HlSchV 1988 bis 1996
    (`NOR12034577`) wurde abgerufen. Entweder „nicht modelliert“ schreiben oder ihn auswerten.

Ohne Befund: Grenzen 20./21. August 1996, 30. Juni/1. Juli 2005 und 2020; § 3 Abs 1 „oder“; der Vorbehalt zu Art 18 Abs 1 in `kostenersatz`;
§ 5 Abs 3 als Ermessen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 § 9 HlSchG fehlt bei der Eintragung | behoben: Eingaben `schriftlich` und `berechtigungAngegeben`; gesonderte Anmeldung je Topographie als vorausgesetzt genannt |
| 2 Vertreter | behoben: Eingaben `vertreterBestellt`, `vertreterAngegeben` |
| 3 Fiktion vor Fristablauf | behoben: Eingabe `fristAbgelaufen`, neuer Ausgang `fristLaeuft` |
| 4 Zurückhaltung vor dem 1. 7. 2020 | behoben: `kostenersatz` gibt `offen`; Kopf und Frage berichtigt |
| 5, 9 Befund zum Stichtag | Wortlaut auf die Anforderungsprüfung eingeschränkt, `offen` auch bei Mängeln genannt |
| 6, 7, 8, 12 Docstrings und Listen | berichtigt |
| 10 § 5 Abs 2 und 3 HlSchV | Begründung berichtigt: Regeln zum Register, keine Anforderung der Anmeldung |
| 11 Befund zur Einziehung | auf die eigene Lesart zurückgenommen |
| 13 frühere Fassung | „nicht mit dem Modell abgeglichen“ |
| Aussagenprüfung: Zweitexemplar (§ 4 Abs 1 Satz 2) | behoben: ohne Trennung, mit Zweitexemplar `offen`; Lesart im Kopf |
| Aussagenprüfung: Fragen zu Verwertungsdatum, Vernichtung, 2019 | umformuliert; Antworten beginnen mit Ja, Nein oder „Das ist offen“ |
