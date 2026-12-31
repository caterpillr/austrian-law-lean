# Review: MusThG, Ausbildung, Eintragung, Berufspflichten, Strafen

**K1: 5 · K2: 4 · K3: 5 · K4: 5**

Geprüft gegen den gespeicherten RIS-Text (§§ 9, 10, 15, 17, 20, 22 bis 24, 27 bis 31, 33 bis 37, 39); ältere Fassungen nicht geprüft. Die Ergebnisse zu K1-3, K1-4, K1-5 und K3-4 sind mit `#eval` nachgestellt. Vor dem Merge sollten alle K1 behoben werden. Inoffiziell, keine Rechtsauskunft.

## K1 (falsches Ergebnis)

**K1-1 `Fragen/MusiktherapiePflichten.lean`, `frage_musiktherapie_strafe`: Schaden ist nicht Gefahr.**
Die Frage nennt „noch niemand zu Schaden gekommen“. § 35 Abs 2 Z 1 verlangt keinen Schaden: „aus der Tat gemäß Abs. 1 eine schwerwiegende Gefahr für Leib, Leben oder Gesundheit einer Person entstanden ist“. Ohne Schaden, aber mit solcher Gefahr, sind es bis 25 000 Euro. Der Satz setzt mit `musterUmstaende` still `schwereGefahr = nein` und `gerichtlichStrafbar = nein`; beides steht nicht in der Frage.
Vorschlag: Frage „… wenn daraus keine schwerwiegende Gefahr entstanden ist …“; in der Antwort: „Mit schwerwiegender Gefahr bis 25 000 Euro. Ist die Tat gerichtlich strafbar, ist sie keine Verwaltungsübertretung.“

**K1-2 `Fragen/MusiktherapiePflichten.lean`, `frage_musiktherapie_auskunft_vertretung`: „nur soweit“ übergeht § 30 Abs 2.**
Gefragt ist, ob die gesetzliche Vertreterin „alles erfahren“ darf. § 30 Abs 2: „Der behandelten Person oder erforderlichenfalls ihrem gesetzlichen Vertreter … ist auf Verlangen Einsicht in die Dokumentation zu gewähren“, ohne Vorbehalt des Vertrauensverhältnisses. Das Modell selbst gibt `einsichtW .vertretung true = ja`.
Vorschlag: „Auskünfte bekommt sie nur, soweit … (§ 31 Abs 2). Ist ihre Vertretung für die Einsicht erforderlich, kann sie aber in die Dokumentation einsehen (§ 30 Abs 2); wie sich beides verhält, sagt das Gesetz nicht.“ Den Satz um `einsichtW .vertretung true = ja` ergänzen.

**K1-3 `MusThG/Eintragung.lean`, `erledigungsfristEnde` und `erledigungRechtzeitigW`: `offen`, wo das Ergebnis feststeht.**
Eine Hemmung verlängert die Frist nur. `erledigungRechtzeitigW ⟨2026,3,10⟩ ⟨2026,3,11⟩ (.am ⟨2026,4,1⟩ none)` gibt `offen`, obwohl am Tag nach Einlangen der Unterlagen sicher rechtzeitig erledigt ist. Dasselbe gilt bei spät einlangenden Auskünften und bei einem Ersuchen vor Vollständigkeit. Ein Ersuchen nach Ablauf der vier Monate kann eine abgelaufene Frist nicht mehr hemmen; auch dort kommt `offen` statt der Antwort ohne Ersuchen.
Vorschlag: in `erledigungRechtzeitigW` zuerst die ungehemmte Frist prüfen (`ja` dort bleibt `ja`); Ersuchen nach deren Ende wie `.keines` behandeln (mit Vorsicht beim verschobenen Ende). Beispiele ergänzen.

**K1-4 `MusThG/Eintragung.lean`, `eintragungsausgang`: `eintragen` ohne jede Ausbildung.**
Die Funktion setzt `eingetragen := true`. Damit erfüllt `eingetragenNach36 := true` in `Berechtigung.besondere` die besondere Voraussetzung: `{ musterErfuellt with ausbildungAbgeschlossen := false, eingetragenNach36 := true, eingetragen := false }` ergibt `.eintragen`. § 36 Abs 3 ist eine Folge der Eintragung, kein Grund für eine neue; das Antragsfenster endete 2011.
Vorschlag: `{ p with eingetragen := true, eingetragenNach36 := false }` und ein Beispiel dazu.

**K1-5 `MusThG/Pflichten.lean`, `meldungRechtzeitigW`: Lesart „offen“, Code `nein`.**
Unter „Lesarten“ steht, es sei offen, „ob eine vor dem Ende abgesendete, danach eingelangte Meldung genügt“. Es gibt aber nur ein Datum, und nach dem Fristende kommt immer `nein` (`.name`, 10. 3. 2027, Meldung 13. 4. 2027).
Vorschlag: zweite Eingabe `abgesendet : Datum` (rechtzeitig abgesendet, später eingelangt: `offen`); `meldung` als Tag des Einlangens benennen.

## K2 (überzogene Aussage)

**K2-1 `Fragen`, `frage_musiktherapie_telefon`: „Nein“ auf „Darf …?“.**
Belegt ist nur, dass § 27a die Leistung nicht deckt. Der Modulkopf von `Pflichten` und der Docstring von `onlineVonParagraph27aGedecktW` lassen offen, ob sie sonst zulässig ist.
Vorschlag: Antwort „Die Regel über Online-Musiktherapie deckt das nicht: Sie verlangt Ton und Bild zugleich. Ob etwas anderes es erlaubt oder verbietet, lässt das Modell offen.“

**K2-2 `MusThG/Eintragung.lean`, `eintragungsausgang`, `versagung_nur_mit_vollstaendigen_unterlagen`: eine Lesart des § 23 fest verdrahtet.**
„… mit Bescheid zu versagen, sofern die Antragsunterlagen vollständig eingelangt sind, spätestens binnen vier Monaten nach deren Einlangen.“ Das „sofern“ lässt sich auch nur auf die Frist beziehen. Die gewählte Lesart steht nicht unter „Lesarten“. Außerdem folgt der Satz nur aus dem ersten `if`, ist nicht als „Ausgewiesen“ gekennzeichnet und steht als Schlüsselsatz in Modultabelle und Befunden.
Vorschlag: Lesart mit Gegenlesart nennen; bei unvollständigen Unterlagen und feststehendem Mangel allenfalls `offen`; Satz als ausgewiesen kennzeichnen und aus der Modultabelle nehmen.

**K2-3 `MusThG/Eintragung.lean`, Docstrings von `Ausgang` und `eintragungsausgang`: `versagen` gilt nur für die eigenverantwortliche Berufsausübung.**
Wer nur den Bachelor hat, erhält `versagen`, obwohl die Eintragung mitverantwortlich (§ 22 Abs 3) möglich sein kann.
Vorschlag: im Docstring „Anmeldung zur eigenverantwortlichen Berufsausübung“ sagen (oder die Konstruktoren so benennen).

**K2-4 Befunde weiter als die Sätze.**
`Pflichten`: „Ohne ausreichende Versicherung … kein `ja`“; `versicherung_zu_klein` zeigt nur die zu kleine Summe ab dem 1. 7. 2018. `Strafen`: „Unbefugte Ausübung kostet bis 4 000 Euro …“ ohne die Voraussetzungen des Satzes (nicht gerichtlich strafbar, ab 1. 5. 2024).
Vorschlag: „Unter 400 000 Euro je Versicherungsfall ist § 34 nicht erfüllt“; „Ist die Tat nicht gerichtlich strafbar, …“.

## K3 (fehlende Prüfung)

**K3-1 `Eintragung`, `wiedereintragungW`: Nachweis der Maßnahmen fehlt.**
§ 17 Abs 11 Satz 2 verlangt den Nachweis, „welche Maßnahmen gemäß Abs. 6 sie bzw. er für eine Aufarbeitung des Verhaltens … gesetzt hat“, **und** wodurch die Vertrauenswürdigkeit wiederhergestellt ist. Eingabe ist nur `wiederhergestellt`.
Vorschlag: eigene Wertung `massnahmenNachgewiesen`, mit `und` verknüpft.

**K3-2 `Pflichten`, `fortbildungGenuegtW`: `ja` allein nach der Zahl.**
§ 28 verlangt den „regelmäßigen Besuch“ von Fortbildungsveranstaltungen „sowie“ die Inanspruchnahme von Supervision. 90 Einheiten nur Supervision oder in einem einzigen Block ergeben sicher `ja`.
Vorschlag: Eingaben `regelmaessig : Wertung`, `supervisionUndFortbildung : Bool`; mindestens im Namen und unter „Nicht modelliert“ auf die Zahl beschränken.

**K3-3 Ausgelassene Sätze, nicht ausgewiesen.**
`@key p15/abs2` deckt Z 2 (Qualifikationsnachweis, Staatsangehörigkeit, Haftpflicht, Unbescholtenheit, Deutschkenntnisse), ohne sie abzubilden. `@key p15/abs5` deckt Satz 1 und 2 (Unterrichtung binnen eines Monats), die fehlen. `tools/stellen.py` meldet § 33 Abs 2 Satz 3 und § 37 Abs 5 Satz 2 und 3 ohne Zuordnung. § 37a (anhängige Verfahren führt weiter der Bundesminister) fehlt in `Strafen`, wo `Schritt` nur die Landeshauptfrau nennt.
Vorschlag: Schlüssel enger setzen und die Stellen unter `@nicht-modelliert` führen.

**K3-4 `Eintragung`, `nichtAelterAls` (§ 20 Abs 3 und 4, § 15 Abs 2 Z 1).**
(a) Am Ende hängt eine Handlung (Anmeldung, Vorlage), die Gegenlesart § 33 Abs 2 AVG ist nicht genannt: Zeugnis vom 27. 9. 2026, Anmeldung am Montag, 28. 12. 2026, ergibt sicher `nein`.
(b) Unmögliche Eingaben laufen durch: `bescheinigungAktuell ⟨2027,1,1⟩ ⟨2026,1,1⟩ = true`.
Vorschlag: (a) Gegenlesart im Kopf nennen oder dort `offen`; (b) `ausgestellt ≤ tag` verlangen.

**K3-5 `Pflichten`, `Versicherung`: Gegenstand der Deckung fehlt.**
§ 34 Abs 1 verlangt eine Haftpflichtversicherung „zur Deckung der aus der Berufsausübung entstehenden Schadenersatzansprüche“. Eine Privathaftpflicht mit 400 000 Euro gälte als erfüllt.
Vorschlag: Feld `decktBerufsausuebung : Bool`.

## K4 (Text und Kleinigkeiten)

**K4-1 `Pflichten`, `fortbildung_doppelt_im_ersten_zeitraum`:** Die Hypothese `he : Datum.le e e = true` ist immer wahr; der Satz entfaltet nur die Definition. Hypothese streichen (im Beweis zeigen), als „Ausgewiesen“ kennzeichnen.

**K4-2 `Strafen`, Lesart „Verjährung“:** Der Fall „22. März bis 30. April 2020“ ist unerreichbar, weil `verfolgungRechtzeitigW` vor dem 1. 5. 2024 `offen` gibt. Satz streichen.

**K4-3 `Strafen`, `verfolgungRechtzeitigW`:** § 31 Abs 1 VStG lässt die Frist bei später eingetretenem Erfolg erst mit diesem beginnen. Im Docstring zu `abschluss` nennen (Kenntnis aus dem allgemeinen Recht, hier nicht nachgelesen).

**K4-4 `Eintragung`, `erledigungsfristEnde`:** Die Bedingung `Datum.le ⟨2000, 1, 1⟩` ist neben `inkrafttreten` wirkungslos.

**K4-5 Lesarten ohne Gegenbeispiel oder Gegenlesart:** `nachpruefungEnde` nennt weder die Verschiebung am freien Tag noch das Frühjahr 2020. Die Nichtanwendung des COVID-19-VwBG auf § 24 Abs 1 ist genannt, aber kein Beispiel zeigt den Unterschied.

## Ohne Fund

`Ausbildung`: Zahlen, Wege und Tag des Inkrafttretens stimmen. `genanntInAbs3W`: Die Liste entspricht § 35 Abs 3 Z 1. Strafrahmen, Versicherungssumme, Sprachfälle, Monats- und Jahresenden in den Beispielen: kein Fund.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| K1-1 | Frage nennt die schwerwiegende Gefahr, die Antwort den Vorbehalt der gerichtlichen Strafbarkeit. |
| K1-2 | Antwort jetzt offen: Auskunft (§ 31 Abs 2) und Einsicht (§ 30 Abs 2) getrennt. |
| K1-3 | `erledigungRechtzeitigW` gibt binnen vier Monaten `ja` ohne Rücksicht auf die Hemmung; ein Ersuchen nach Ablauf hemmt nicht. |
| K1-4 | `eintragungsausgang` lässt die Ersetzung durch § 36 nicht gelten; Beispiel ergänzt. |
| K1-5 | `meldungRechtzeitigW` führt den Absendetag; rechtzeitig abgesendet und spät eingelangt ist offen. |
| K2-1 | Antwort jetzt offen, mit dem, was § 27a nicht deckt. |
| K2-2, K2-3 | Lesart im Docstring benannt, Satz als ausgewiesen markiert und aus Befund und Modultabelle genommen; Reichweite von `versagen` beschrieben. |
| K2-4 | Befunde in Pflichten und Strafen eingeschränkt. |
| K3-1 | Eingabe für den Nachweis der Maßnahmen (§ 17 Abs 11 Satz 2). |
| K3-2 | Eingabe für die Art der Fortbildung (§ 28). |
| K3-3 | Auslassungen unter „Nicht modelliert“ benannt, § 37a in `Strafen` erwähnt. |
| K3-4 | Alter der Nachweise als Wertung: an freien Tagen und bei späterer Ausstellung offen. |
| K3-5 | Feld für die Deckung der Berufsausübung. |
| K4-1 | Leere Voraussetzung entfernt, Satz als ausgewiesen markiert. |
| K4-2 | Seit dem Lesen der früheren Fassungen gilt § 35 im Modell ab 1. 7. 2009; die Lesart zum Frühjahr 2020 ist damit erreichbar, bleibt und hat ein Beispiel. |
| K4-3 | Späterer Erfolg im Docstring genannt. |
| K4-4 | Bleibt: die Grenze 2000 schützt die Tageszählung (`Datum.toTag`), auch wenn das Inkrafttreten sie heute mit abdeckt. |
| K4-5 | Rechnerischer Tag bei der Nachprüfung als Lesart genannt; zu § 24 bleibt es bei der Lesart ohne Gegenbeispiel. |

Danach wurden die früheren Fassungen der §§ 15, 17, 20, 30, 34 und 35 gelesen (30. Dezember 2026). Geändert: Nachweise nach § 20 Abs 3
und 4, Versicherung und Strafen rechnen ab 1. 7. 2009, der Sprachnachweis ab 18. 1. 2016; § 14e steht erst seit 27. 2. 2016 in der Liste.
Diese Nachträge hat der Prüfer nicht gesehen.
