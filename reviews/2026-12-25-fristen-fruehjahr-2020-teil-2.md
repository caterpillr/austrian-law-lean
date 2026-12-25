# Frühjahr 2020, zweiter Teil: Klage- und Antragsfristen und Insolvenzfristen

Bericht vom 25. Dezember 2026. Folge zu `reviews/2026-12-25-fristen-fruehjahr-2020.md` (§ 1 1. COVID-19-JuBG). Keine Rechtsauskunft.

## Rechtslage

§ 2 1. COVID-19-JuBG (`NOR40221458`): „Die Zeit vom Inkrafttreten dieses Bundesgesetzes bis zum Ablauf des 30. April 2020 wird in die Zeit, in der bei einem Gericht eine Klage oder ein Antrag zu erheben oder eine Erklärung abzugeben ist, nicht eingerechnet.“ Inkrafttreten 22. März 2020 (§ 12, `NOR40221468`). Verlängerung um höchstens 40 Tage.

§ 7 Abs 1 2. COVID-19-JuBG (Gesetzesnummer `20011115`, `NOR40222511`, BGBl. I Nr. 24/2020, in Kraft 5. April 2020): „In Insolvenzverfahren ist § 1 1. COVID-19-JuBG, BGBl. I Nr. 16/2020 nicht anzuwenden. Durch diese Bestimmung bereits unterbrochene Fristen beginnen neu zu laufen“. Abs 4: „Die Frist des § 170 Abs. 1 Z 3 IO beträgt 120 Tage.“ § 7 trat mit 30. Juni 2021 außer Kraft (§ 17, `NOR40235191`), nicht schon mit Ende 2020.

§ 12 2. COVID-19-JuBG (`NOR40222516`): §§ 2 und 8 1. COVID-19-JuBG „gelten auch für die Frist für ein Gesuch um Eintragung eines Rechtes oder einer Löschung, für die eine Rangordnung angemerkt worden ist“.

§ 7 1. COVID-19-JuBG betrifft Unterhaltsvorschüsse, nicht die Insolvenz (der Auftrag nannte ihn). § 5 1. COVID-19-JuBG (Mahnung und Verzug nach § 156a Abs 1 IO) ist keine Frist und nicht umgesetzt.

## Umsetzung

* `Grundlagen/HemmungFruehjahr2020`: `tageMit`, `ende` (Tage, Wochen), `endeMonate` (Monate, Jahre), mit Sätzen (höchstens 40 Tage; nach dem 30. April keine; nie kürzer). `AHG.Haftung.covidTage`, `covidVon`, `covidBis` und `ABGB.VerjaehrungKlage.endeMitCovid` laufen über diesen Baustein.
* `IO/FristenFruehjahr2020`: `tagesfristEnde` mit dem Neubeginn am 4. April 2020.

Lesarten, die im Ergebnis sichtbar sind:

* Beginnt eine Monats- oder Jahresfrist im Zeitraum, sind zwei Rechnungen möglich (Tage zum Ende dazu, oder ganze Frist ab 30. April); dazwischen `offen`.
* Ein rechnerisches Ende am 21. März, das erst verschoben in den Zeitraum fällt: beide Lesarten, dazwischen `offen`.
* Wo auch § 1 (Neubeginn) in Betracht kommt (Einspruch nach dem LiegTeilG, Erbantritt nach § 158 AußStrG, Rekursfrist im Grundbuch mit Anmerkung und Klage), gilt bis zum Ende nach § 2 `rechtzeitig`, nach dem Ende nach § 1 `verspätet`, dazwischen `offen`.
* § 12 2. JuBG für eine am 5. April schon abgelaufene Rangordnungsfrist: `offen`.
* § 7 Abs 4: auch für am 5. April laufende Fristen (Annahme); reicht die längere Frist über den 30. Juni 2021 hinaus, `offen`.

## Stellen

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `HemmungFruehjahr2020.tageMit`, `ende`, `endeMonate` | § 2 1. JuBG | „nicht eingerechnet“ |
| `IO.FristenFruehjahr2020.tagesfristEnde` | § 7 Abs 1 2. JuBG | „Durch diese Bestimmung bereits unterbrochene Fristen beginnen neu zu laufen“ |
| `IO.Eigenverwaltung.annahmefrist170` | § 7 Abs 4 2. JuBG | „beträgt 120 Tage“ |
| `GBG.RangordnungWirkung.gesuchInFrist55` | § 12 2. JuBG | „gelten auch für die Frist für ein Gesuch um Eintragung“ |

## Fristen und Betroffenheit

| Modul | Funktion | Frist | § | betroffen | geändert |
|---|---|---|---|---|---|
| ZPO/Besitzstoerung454 | `besitzstoerungsklageFristEnde` | Klage, 30 Tage | 2 | ja | ja |
| ZPO/Bestandverfahren568 | `erneuerungsfristEndeNach569` | Klage | 2 | ja | ja |
| ZPO/Wiederaufnahmsklage532 | `klagefristEnde534`, neu `klagefristEnde534Eng`, `zehnJahresEnde534` | Klage, 4 Wochen und 10 Jahre | 2 | ja | ja |
| GmbHG/Beschlussanfechtung41 | `fristendeNach41` | Klage, 1 Monat | 2 | ja | ja |
| GmbHG/Minderheitsrechte45 | `fristendeNach48` | Klage, 1 Jahr | 2 | ja | ja |
| GmbHG/Haftung25, Anmeldung9 | `fuenfJahreAbNach25`, `fuenfJahreAbEintragungNach10` | Verjährung 5 Jahre | 2 | ja | ja |
| AktG/Nichtigkeit216, VerschmelzungEintragung223, Ueberpruefung225c | `klagefristEnde216`, `klagemonatEnde225`, `rechtzeitig225e` | Klage bzw. Antrag | 2 (225c Verfahrensfrist: § 126 ZPO) | ja | ja |
| AktG/Gruendungshaftung39, Kapitalbindung52 | `klageRechtzeitig44`, `klageRechtzeitig56` | Verjährung | 2 | ja | ja |
| AktG/Satzungsaenderung145 | `festsetzungAenderbar145` | wartet auf die Verjährungsfrist des § 44 („erst nach Ablauf der Verjährungsfrist“) | 2 (mittelbar) | ja | ja |
| VerG/Mitgliedschaft | `anfechtungsfristEnde` | Klage, 1 Jahr | 2 | ja | ja |
| WEG/Minderheit | `antragsfristEnde` | Antrag bei Gericht | 2 | ja | ja |
| EheG/Aufteilung | `inJahresfrist95` (auch EPG, Kredithaftung, § 382j EO) | Antrag, 1 Jahr | 2 | ja | ja |
| EheG/Aufhebung | `klageRechtzeitig`, `klageNachVersaeumnis` | Klage | 2 | ja | ja |
| GBG/Rekursverfahren | `klagerecht63MitZustellung`, neu `mitHemmung2020`, `klagerecht63Ab` | Anmerkung und Klage | 1 und 2 | ja | ja |
| GBG/Loeschungsklage | neu `klagerecht63MitFristen` | Fristenden als Eingaben | – | – | herausgelöst |
| GBG/RangordnungWirkung, RangordnungGesuch | `gesuchInFrist55`, `antrag57a` | Gesuch | 2 (§ 12 2. JuBG für §§ 55, 56) | ja | ja |
| LiegTeilG/Aufforderung | `einspruchRechtzeitig` | Einspruch | 1 oder 2 | ja | ja |
| AussStrG/Erbantrittsverfahren | `fristEnde158`, neu `fristEnde158Gehemmt`, `fristAbgelaufen158` | Anmeldung, 6 Monate | 1 oder 2 | ja | ja |
| IO/InsolvenzRekurs, Bekanntmachung, Entlohnungsverfahren, KostenvorschussOrgane, Pfandverwertung, SanierungsplanTagsatzung, SanierungsplanVermoegen, SanierungsplanUeberwachung, Verteilung | Parteienfristen nach Tagen | Verfahrensfrist | § 7 Abs 1 2. JuBG | ja | ja |
| IO/Eigenverwaltung | `annahmefrist170` (vorher `neunzigTage`) | Annahme des Sanierungsplans | § 7 Abs 4 2. JuBG | ja | ja |
| NO § 166 | `einspruchRechtzeitig166` | Einspruch an die Notariatskammer, nicht an ein Gericht | – | nein | nein |
| IO/SanierungsplanTagsatzung | `weitereRechnung` | Frist des Gerichts | – | nein | nein |
| IO/Schuldenregulierung, AusschussBeschluesse | Zahlungsfrist, Frist des Gerichts | | – | nein | nein |
| IO/Abschoepfung, AbschoepfungObliegenheiten | Fristen aus dem Recht seit 2021 | | – | nein | nein |
| IO/ZahlungsplanAenderung | `Ratenmahnung.hindertNicht` | Mahnfrist, § 198 IO | 1, 2 oder § 5: unklar | unklar | nein, offen |
| IO/Entlohnung | `fortfuehrung` | Monat bis zur Vorlage | § 7 Abs 1 | unklar | nein, offen |
| IO, Anfechtungsklage (§ 43 Abs 2) und Klage nach der Sanierungsplannichtigkeit | | Klagefristen | 2 | nicht geprüft | nein |
| ArbVG (Anfechtung) | | Modul beschreibt die Fassung seit 1. Juli 2022 | – | nein | nein |
| EPG (Verschuldensklage), JN `klagefrist87a`, EO `klagefristEnde44`, ZPO §§ 610, 611 (Dreimonatsfrist), LandesVergabe, GSpG | weitere Klage- und Antragsfristen | 2 | möglich | **nein, offen** |
| KlGG | | behandelt COVID bereits mit `offen` | 2 | ja | nein |

## Geänderte veröffentlichte Ergebnisse

| Modul / Norm | Vorher | Nachher | Bestimmung |
|---|---|---|---|
| Wiederaufnahmsklage532 und SchiedsspruchsG § 611 Z 6, Rechtskraft 1. 3. 2016, Zehnjahresgrenze | 3. 3. 2026 ausgeschlossen | Ende 10. 4. 2026 | § 2 |
| Aufsichtsrat30k, Verjährung ab 6. 4. 2018 | Ende 6. 4. 2023 | 16. 5. 2023 | § 2 |
| Satzungsaenderung145, Eintragung 15. 3. 2019 | Änderung ab 18. 3. 2024 | ab 25. 4. 2024 | § 2 |
| Kredithaftung, Rechtskraft 2. 3. 2020 | 3. 3. 2021 verspätet | Ende 12. 4. 2021 | § 2 |
| GBG `klagerecht63MitZustellung`, Zustellung 2. 3. 2020 (Anmerkung 2. 6., Klage 2. 6.) | erloschen | offen | §§ 1, 2 |
| Fristen mit Beginn oder Ende im Frühjahr 2020 in allen oben geänderten Modulen | ohne nicht eingerechnete Tage | bis zu 40 Tage später oder `offen` | § 2 |
| IO-Parteienfristen, die am 22. März 2020 noch liefen (Beispiel: 14 Tage ab 7. März) | Ende 23. März | Ende 20. April | § 7 Abs 1 2. JuBG |
| Eigenverwaltung, Bekanntmachung 1. 2. 2020 | zu spät ab Anfang Mai | zu spät ab 3. Juni | § 7 Abs 4 2. JuBG |

Signaturen: `EheG.Aufteilung.aufteilung_nach_einem_jahr_erloschen` und die gleichnamigen Sätze in EPG und `nach_einem_jahr_erloschen` setzen jetzt eine Rechtskraft ab 30. April 2020 voraus (`hc`); `GBG.Rekursverfahren.klagerecht63MitZustellung_ende` setzt voraus, dass die Hemmung nichts ändert.

## Rechtsprechung

Abgefragt am 25. Dezember 2026, Justiz, Volltexte: »2. COVID-19-JuBG Insolvenzverfahren Fristen« 4 Treffer, »COVID-19-JuBG Hemmung Klage Frist eingerechnet« 3, »§ 2 1. COVID-19-JuBG Fortlaufhemmung« 3, »COVID-19-JuBG« 97, »COVID Hemmung Klagefrist« 1, »COVID Insolvenzverfahren Rekursfrist unterbrochen« 0, »COVID Verjährung 40 Tage« 17. Zehn Volltexte gelesen.

* 4 Ob 210/23w, Rz 15: »jener Fristteil, der bei Beginn der Hemmung offen war, nach Wegfall der Hemmung noch ablaufen; Fristen, die während des Hemmungszeitraums ausgelöst werden, beginnen erst nach Wegfall der Hemmung in voller Länge zu laufen«; die Entscheidung zählt Verjährungsfristen dazu (auch 6 Ob 81/24s).
* 10 ObS 141/20p: die Klagefrist nach § 67 Abs 2 ASGG ist nur nach § 2 gehemmt, nicht nach § 1 unterbrochen.
* 4 Ob 199/22a: § 2 gilt wegen der Richtlinie nicht für die absolute Frist des § 13 PHG. Für die übrigen absoluten Fristen (etwa § 534 Abs 3 ZPO) ist das Modell beim Wortlaut geblieben.

## Mutation

`tools/mutiere.py -j 1` auf die geänderten Definitionen, letzter Lauf je Modul: 291 gültige Mutanten, 257 getötet, 34 überlebt. Die Überlebenden des ersten Laufs wurden mit Grenztagbeispielen gebunden, soweit ein Unterschied erreichbar ist.

| Modul | gültig | getötet | überlebt: Grund |
|---|---|---|---|
| HemmungFruehjahr2020 | 28 | 27 | Beginn am 30. April: beide Rechnungen fallen zusammen (gleichwertig) |
| IO/FristenFruehjahr2020 | 5 | 3 | 22. März ist ein Sonntag und nie ein verschobenes Ende; vertauschte Summanden |
| IO/Eigenverwaltung | 30 | 26 | Schwellentage am Wochenende und die Karfreitagsannahme (gleichwertig oder ohne Wirkung im Zeitraum) |
| AussStrG/Erbantrittsverfahren | 23 | 20 | 1. Mai statt 30. April und Vergleich am 22. März (Sonntag): gleichwertig |
| GBG/Rekursverfahren | 23 | 15 | Tausch oder Gleichsetzen der engen und weiten Zählung und Karfreitagsannahme: meist ohne Wirkung auf das Endergebnis, **nicht einzeln gebunden** |
| GBG/Loeschungsklage | 18 | 17 | vertauschte Argumente von `Wertung.und` (gleichwertig) |
| GBG/RangordnungWirkung, RangordnungGesuch | 39 | 30 | Karfreitagsannahme; Zweige, in denen beide Zählungen gleich sind |
| ZPO/Wiederaufnahmsklage532 | 31 | 26 | Karfreitagsannahme und Tage, die das Ende nicht ändern |
| AktG/Ueberpruefung225c | 11 | 10 | Zweig mit zwei verschiedenen Enden nicht gebunden |
| übrige 15 Module (Fristfunktionen in LiegTeilG, EheG, ZPO, GmbHG, AktG, VerG) | 83 | 83 | – |

`WEG/Minderheit.antragsfristEnde` hat keinen gültigen Werkzeugmutanten. Nicht mutiert: die Weiterleitungen in `AHG/Haftung` und `ABGB/VerjaehrungKlage`.

## Nicht geprüft

* Kein Gate, kein Vollbau. Gebaut wurden die geänderten Module und ihre direkten Aufrufer mit `--wfail`; mittelbare Aufrufer nicht.
* Module der Zeile „nein, offen“ in der Tabelle: ihre Fristen aus dem Frühjahr 2020 sind weiterhin ohne Hemmung gerechnet.
* Die Verordnungsermächtigung des § 8 1. JuBG (keine verlängernde Verordnung gefunden, aus dem ersten Bericht übernommen).
* Sondervorschriften für das Disziplinarverfahren der NO.
