# Review: Oö. Landes-Reisegebührenvorschrift (`OoeRGV/Reisegebuehr.lean`, `Fragen/OoeRGV.lean`)

Geprüft gegen den Gesetzestext (Fassung 31. 12. 2026), ohne Lean-Build. Zitate im Modulkopf: Wortlaut stimmt.
Grenzen 180/181, 720/721, 60/61, 120/121, Tag 30/31 und Fristende Jänner 2028 stimmen mit den Lesarten.

## Klasse 1: falsches Ergebnis

1. `naechtigungsgebuehrGebuehrt` (auch `zuteilungsBetragCent`): Unentgeltliche Unterkunft fehlt. § 1 Abs 4 Z 4: „Kein Anspruch
   besteht, soweit … dem Bediensteten die Verpflegung oder die Unterkunft vom Land oder von der einladenden Stelle unentgeltlich
   zur Verfügung gestellt wird.“ Die Funktion gibt trotz freier Unterkunft `true`; „Nicht modelliert“ nennt nur Z 1 bis 3.
   Zugleich klären: Bei freier Verpflegung (Tagesgebühr 0) nimmt die Lesart „nur neben der Tagesgebühr“ über
   `tagesgebuehrGebuehrt = false` auch die Nächtigungsgebühr weg, obwohl die Unterkunft nicht frei ist.

## Klasse 2: falsche Grenze oder Lesart ohne Kennzeichnung

2. `tagesgebuehrNachVerpflegung`, Kopf „§ 1 Abs 4 Z 4“, `tagesgebuehr_verpflegung`: „Bei Teiltagen nicht geregelt“ trifft nicht zu.
   Satz 2 mindert „um je die Hälfte der vollen Tagesgebühr“, ohne Bedingung eines vollen Tages. Offen ist höchstens der Fall, dass
   die Minderung den Teilbetrag übersteigt (Untergrenze 0). Ein Essen bei 10/12 ist bestimmt.
3. Kopf „§ 14 Abs 1 (Kalendertage)“, `zwoelftel`, `frage_26_stunden`: Die Abweichung ist nicht nur „um ein Zwölftel“. Bei
   Abrechnung je Kalendertag („innerhalb eines Kalendertags maximal 12 Zwölftel“) ergeben 26 Stunden ab 10 Uhr 12 + 12 = 24
   Zwölftel, das Modell 12. § 14 Abs 2 (Gesamtdauer) stützt die Lesart des Modells, entscheidet sie aber nicht sichtbar. Lesart mit
   dieser Tragweite ausweisen und in Frage 1 nennen („mindestens eine volle“), oder `none`/offen.
4. `kurzeFahrtStattZuteilung`, `kurzeFahrt_grenze`: Docstrings nennen nur Fahrtauslagen. § 19 Abs 3 gibt auch Z 2 „die
   Tagesgebühr nach Abs. 2“; die Fahrtauslagen sind mit der Nächtigungsgebühr gedeckelt (Z 1). Nur die Nächtigungsgebühr wird ersetzt.
5. `tagesgebuehr`, `naechtigungsgebuehrGebuehrt`, „Nicht modelliert“: §§ 43 und 44 gelten als „keine Rechenregel“, sind aber
   Ausnahmen mit Rechtsfolge. § 43 Abs 2: freie Verpflegung, „so entfällt der Anspruch auf Tagesgebühr für den entsprechenden
   Kalendertag“; Abs 3: Einführungskurse und Dienstausbildungslehrgänge ohne Tagesgebühr. § 44 Abs 5 und 6: Baudienst (auch
   Stufe 1 nach § 3 Abs 2a lit a) „keine Nächtigungsgebühr“ bei Reisen, die vor 2 Uhr beginnen oder nach 2 Uhr enden.
6. `zuteilungsProzent`, `frage_zuteilung_tag_31`: § 20 Abs 3 fehlt am Eingang `tag`: Eine neue Zuteilung binnen 30 Tagen gilt
   „als Fortsetzung der früheren“. Ohne Hinweis zählt man ab 1 und bekommt 100 % statt 50 %. § 22 Abs 2 (50 % ab dem ersten
   Tag bei interner Ausbildung) sollte als Ausnahme genannt sein.
7. `fristergebnis`, Eingabe `letzterTagWerktag`: Ein Samstag ist im gewöhnlichen Sprachgebrauch ein Werktag (vgl. § 11 Abs 1
   „Sonn- und Feiertage … wie für Werktage“) und ergäbe `verspaetet`; Frage 4 sagt dagegen, Samstag sei offen. Eingabe so
   definieren (kein Samstag, Sonntag, Feiertag, Karfreitag, 24. 12.), dass nie `verspaetet` aus einem offenen Fall folgt.
8. `fristergebnis`, § 37 Abs 2: Für Zuteilungs- und Trennungsgebühr heißt `verspaetet` nicht Verlust. Satz 2: Die Gebühr gebührt
   „erst von dem Tag an, der drei Monate vor der Geltendmachung des Anspruchs liegt“ (Abs 1 dagegen „erlischt“). Der Docstring
   muss das sagen. Die Begründung in „Nicht modelliert“ (tages- oder monatsgenau unklar) überzeugt bei diesem Wortlaut nicht.

## Klasse 3: Formulierung oder Beleg

9. `tagesgebuehr_stufe_zwei`: Der Docstring nennt „einen Tag und drei Stunden, vier Stunden“; bewiesen sind nur 1440 und 181 Minuten.
10. `zwoelftel_ein_tag`: „über zwölf Stunden Rest nicht bestimmt“ zeigt erst `zwoelftel_grenze_zwoelf_stunden`.
11. `naechtigungsgebuehrGebuehrt`: § 15 Abs 3 Z 1 umfasst auch Schlafstellen, deren Kosten „im Fahrpreis enthalten sind“; die
    60 Minuten gelten „unter Benützung eines Massenbeförderungsmittels“; Z 2 gibt stattdessen Reisekostenvergütung.
12. `Stufe`, `stufeGehaltsgesetz2001`: „Stufe 1: Arbeiter“ gilt nur für Abs 2a; Stufe 1 umfasst nach § 3 Abs 1 und 2 auch
    Schema II und Lehrer außerhalb der Stammschule.
13. Befund „sie endet nicht“: § 20 Abs 1 lässt die Gebühr für Urlaub, Krankenstand u. a. entfallen; § 19 Abs 1 regelt ihr Ende.
14. Lesart § 19 Abs 2 „Tag 1, der Ankunftstag“: Der Anspruch beginnt nach Abs 1 „mit der Abfahrt im Wohnort“.
15. „Nicht modelliert“ zu § 19: Abs 6 Satz 2 ist modelliert (nicht nur Satz 1), ebenso Abs 3.
16. `frage_frist_reiserechnung`: Die Antwort beginnt nicht mit Ja, Nein oder Offen (Frage „Bis wann“ umformulieren) und nennt
    die Nachsicht (§ 37 Abs 5) nicht.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 Unterkunft frei | behoben: `naechtigungsgebuehrGebuehrt` hat den Parameter `unterkunftFrei` (§ 1 Abs 4 Z 4); Test `naechtigung_nur_neben_tagesgebuehr` mit freier Unterkunft; der Ausschluss bei `zuteilungsBetragCent` ist im Kopf als Aufruferpflicht benannt |
| 2 Teiltage Verpflegung | behoben: Abzug vom Teilbetrag, nicht unter null (Lesart); `tagesgebuehr_verpflegung`: zehn Stunden mit Mittag frei = 640 Cent |
| 3 Kalendertage | Lesart ausgewiesen; Frage 1 nennt die Abweichung (Vormittagsbeginn) als offen; das Modell rechnet weiter nach Stunden seit Beginn |
| 4 § 19 Abs 3 Z 2 | behoben: Docstring nennt Fahrtauslagen (höchstens Nächtigung) und Tagesgebühr; nur die Bedingung ist modelliert |
| 5 §§ 43, 44 | behoben: als Nicht modelliert benannt mit Rechtsfolge (§ 43 Abs 2 und 3, § 44 Abs 5 und 6), Wortlaut am Gesetz geprüft |
| 6 § 20 Abs 3, § 22 Abs 2 | behoben: `tag` zählt die Fortsetzung binnen 30 Tagen (Eingabe); § 22 Abs 2 im Docstring als nicht modelliert |
| 7 Samstag als Werktag | behoben: Werktag = Montag bis Freitag ohne Feiertag (Lesart, Kopf und Docstring); Frage 4 damit konsistent |
| 8 § 37 Abs 2 Satz 2 | behoben: Docstring sagt, dass `verspaetet` bei Abs 2 nur die Rückrechnung betrifft |
| 9 Stufe-2-Beispiel | behoben: Docstring nennt 1 440 und 181 Minuten |
| 10 Docstring zwoelftel_ein_tag | behoben |
| 11 § 15 Z 1 und Z 2 | behoben: Docstring nennt Fahrpreis-Schlafstelle und Massenbeförderungsmittel |
| 12 Stufe 1 | behoben: Docstring nennt Schema II und Lehrer außerhalb der Stammschule |
| 13 Befund Zuteilung | behoben: Entfall nach § 20 als nicht modelliert genannt |
| 14 Lesart Tag 1 | behoben: Anspruch beginnt nach § 19 Abs 1 mit der Abfahrt; Tag 1 ist der erste Tag der Zuteilung |
| 15 § 19 Abs 6 | behoben: Nicht modelliert nennt nur Abs 1, 4 und 7 |
| 16 Frage „Bis wann“ | behoben: Frage als Ja/Nein-Frage umformuliert, Antwort beginnt mit Ja, Nachsicht genannt |
