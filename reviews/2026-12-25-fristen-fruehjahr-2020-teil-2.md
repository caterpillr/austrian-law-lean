# Frühjahr 2020, zweiter Teil: Klage- und Antragsfristen und Insolvenzfristen

Bericht vom 25. Dezember 2026. Folge zu `reviews/2026-12-25-fristen-fruehjahr-2020.md` (§ 1 1. COVID-19-JuBG). Keine Rechtsauskunft.

## Rechtslage

§ 2 1. COVID-19-JuBG (`NOR40221458`): „Die Zeit vom Inkrafttreten dieses Bundesgesetzes bis zum Ablauf des 30. April 2020 wird in die Zeit, in der bei einem Gericht eine Klage oder ein Antrag zu erheben oder eine Erklärung abzugeben ist, nicht eingerechnet.“ Inkrafttreten 22. März 2020 (§ 12, `NOR40221468`). Verlängerung um höchstens 40 Tage.

§ 7 Abs 1 2. COVID-19-JuBG (Gesetzesnummer `20011115`, `NOR40222511`, BGBl. I Nr. 24/2020, in Kraft 5. April 2020): „In Insolvenzverfahren ist § 1 1. COVID-19-JuBG, BGBl. I Nr. 16/2020 nicht anzuwenden. Durch diese Bestimmung bereits unterbrochene Fristen beginnen neu zu laufen“. Abs 4: „Die Frist des § 170 Abs. 1 Z 3 IO beträgt 120 Tage.“ § 7 trat mit 30. Juni 2021 außer Kraft (§ 17, `NOR40235191`), nicht schon mit Ende 2020.

§ 12 2. COVID-19-JuBG (`NOR40222516`): §§ 2 und 8 1. COVID-19-JuBG „gelten auch für die Frist für ein Gesuch um Eintragung eines Rechtes oder einer Löschung, für die eine Rangordnung angemerkt worden ist“.

§ 7 1. COVID-19-JuBG betrifft Unterhaltsvorschüsse, nicht die Insolvenz. § 5 1. COVID-19-JuBG (Mahnung und Verzug nach § 156a Abs 1 IO) ist keine Frist und nicht umgesetzt.

## Umsetzung

* `Grundlagen/HemmungFruehjahr2020`: `tageMit`, `ende` (Tage, Wochen), `endeMonate` (Monate, Jahre), mit Sätzen (höchstens 40 Tage; nach dem 30. April keine; nie kürzer). `AHG.Haftung.covidTage`, `covidVon`, `covidBis` und `ABGB.VerjaehrungKlage.endeMitCovid` laufen über diesen Baustein.
* `IO/FristenFruehjahr2020`: `tagesfristEnde` mit dem Neubeginn am 4. April 2020.

Lesarten, die im Ergebnis sichtbar sind:

* Beginnt eine Monats- oder Jahresfrist im Zeitraum, sind zwei Rechnungen möglich (Tage zum Ende dazu, oder ganze Frist ab 30. April); dazwischen `offen`.
* Ein rechnerisches Ende am 21. März, das erst verschoben in den Zeitraum fällt: beide Lesarten, dazwischen `offen`.
* Wo auch § 1 (Neubeginn) in Betracht kommt (Einspruch nach dem LiegTeilG, Erbantritt nach § 158 AußStrG, Rekursfrist im Grundbuch mit Anmerkung und Klage), gilt bis zum Ende nach § 2 `rechtzeitig`, nach dem Ende nach § 1 `verspätet`, dazwischen `offen`.
* § 12 2. JuBG für eine am 5. April schon abgelaufene Rangordnungsfrist: `offen`.
* § 7 Abs 4: auch für am 5. April laufende Fristen (Annahme); reicht die längere Frist über den 29. Juni 2021 hinaus, `offen`.
* Ob § 2 eine Zehnjahresfrist hemmt (§ 534 Abs 3 ZPO, § 57 Abs 2 EheG), ließ OGH 4 Ob 199/22a Rz 22 offen: ohne und mit den 40 Tagen, dazwischen `offen`.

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
| GBG/Loeschungsklage | `fristen63`, `klagerecht63` | Anmerkung und Klage | 1 und 2 | ja | ja (beide Zählweisen, sonst `offen`) |
| GBG/Streitanmerkung | `klage67InFrist` | Klage, 60 Tage | 2 | ja | ja |
| WEG/Vorzugspfandrecht | `fristEnde27` | Klage, 6 Monate | 2 | ja | ja |
| AktG/Ersatzansprueche134 | `geltendmachungRechtzeitig135` | Klage, 6 Monate | 2 | ja | ja |
| AktG/SchaedlicherEinfluss | `verjaehrungRechtzeitig101` | Verjährung 5 Jahre | 2 | ja | ja |
| GmbHG/Pflichten21 (auch § 79 AktG) | `erloeschensfristNach24` | Verjährung bzw. Erlöschen | 2 | ja | ja |
| UGB/PruefungsberichtBestaetigungsvermerkHaftung (auch § 132 AktG) | `verjaehrt` | Verjährung 5 Jahre | 2 | ja | ja |
| AktG/VerschmelzungGmbH234a | `verjaehrungEnde234b` | Verjährung 3 Jahre | 2 | ja | ja |
| EO/Aufschiebung42 | `klagefristEnde44` | Klage, 14 Tage | 2 | ja | ja |
| JN/Wahlgerichtsstand | `klagefrist87a` | Klage, 2 Jahre | 2 | ja | ja |
| EheG/Scheidung, EPG/Aufloesung | `verschuldensklageZulaessig` | Klage, 6 Monate und 10 Jahre | 2 | ja | ja |
| ZPO/RechtsbehelfGegenSchiedsspruch611 | `aufhebungsklageFristEnde611` | Klage, 3 Monate | 2 | ja | ja |
| AktG/Glaeubiger226 | `rechtzeitig227` | Verjährung 5 Jahre | 2 | ja | ja |
| IO/Anfechtungsanspruch | `jahresfristEnde` | Klage, 1 Jahr (§ 43 Abs 2 IO) | 2 | ja (17 Ob 5/23v) | ja |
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
| IO, Klage nach der Sanierungsplannichtigkeit | | Klagefrist | 2 | nicht geprüft | nein |
| ArbVG (Anfechtung) | | Modul beschreibt die Fassung seit 1. Juli 2022 | – | nein | nein |
| LandesVergabe, `GSpG/Spielbank`, IO-Antragsfristen (AbschoepfungObliegenheiten, AbschoepfungGlaeubiger), allgemeine Verjährungsfristen über `Grundlagen.MaterielleFrist` | Klage-, Antrags- und Verjährungsfristen | | 2 | möglich | nein, offen (Vorbehalt im Kopf, `GSpG/Spielbank` ohne) |
| KlGG | | behandelt COVID bereits mit `offen` | 2 | ja | nein |

Die Liste ist nicht vollständig: Sie stammt aus Signaturen und Namenssuche.

## Geänderte veröffentlichte Ergebnisse

| Modul / Norm | Vorher | Nachher | Bestimmung |
|---|---|---|---|
| Wiederaufnahmsklage532 und ZPO § 611 Z 6, Rechtskraft 1. 3. 2016, Zehnjahresgrenze | 3. 3. 2026 ausgeschlossen | 2. 3. bis 10. 4. 2026 `offen` (4 Ob 199/22a) | § 2 |
| GmbHG §§ 30f, 33, 52, 64, 83 (`Aufsichtsrat30a`, `Aufsichtsrat30k`, `Kapitalerhoehung52`, `Stammeinlagen61`, `Kapitalerhaltung82`), AktG § 197 (`Anfechtung195.klageRechtzeitig197`), Beschluss 2. 3. 2020 | ohne nicht eingerechnete Tage (§ 197: bis Anfang April) | bis zu 40 Tage später (§ 197: 12. 5. 2020) | § 2 |
| AktG § 227, bekannt gemacht 10. 3. 2020 | zu spät ab 11. 3. 2025 | rechtzeitig bis 22. 4. 2025 | § 2 |
| GBG `klagerecht63`, `klage67InFrist`; § 27 WEG, § 135 AktG, EO § 44, JN § 87a, ZPO § 611 (drei Monate), § 43 Abs 2 IO, §§ 101, 79, 132, 234b AktG, § 24 GmbHG, § 275 UGB, § 57 EheG, § 16 EPG | ohne nicht eingerechnete Tage | bis zu 40 Tage später oder `offen` | § 2 |
| § 57 Abs 2 EheG, § 16 EPG (zehn Jahre über das Frühjahr 2020, z. B. Eintritt 5. 5. 2017, Klage 7. 5. 2027) | `nein` | `offen` (bis 14. 6. 2027) | § 2, 4 Ob 199/22a |
| Aufsichtsrat30k, Verjährung ab 6. 4. 2018 | Ende 6. 4. 2023 | 16. 5. 2023 | § 2 |
| Satzungsaenderung145, Eintragung 15. 3. 2019 | Änderung ab 18. 3. 2024 | ab 25. 4. 2024 | § 2 |
| Kredithaftung, Rechtskraft 2. 3. 2020 | 3. 3. 2021 verspätet | Ende 12. 4. 2021 | § 2 |
| GBG `klagerecht63MitZustellung`, Zustellung 2. 3. 2020 (Anmerkung 2. 6., Klage 2. 6.) | erloschen | offen | §§ 1, 2 |
| Fristen mit Beginn oder Ende im Frühjahr 2020 in allen oben geänderten Modulen | ohne nicht eingerechnete Tage | bis zu 40 Tage später oder `offen` | § 2 |
| IO-Parteienfristen, die am 22. März 2020 noch liefen (Beispiel: 14 Tage ab 7. März) | Ende 23. März | Ende 20. April | § 7 Abs 1 2. JuBG |
| Eigenverwaltung, Bekanntmachung 1. 3. 2021, Annahme am 15. 6. | rechtzeitig (120 Tage) | `offen` (§ 7 außer Kraft „mit 30. Juni 2021“) | § 7 Abs 4 2. JuBG |
| Eigenverwaltung, Bekanntmachung 1. 2. 2020 | zu spät ab Anfang Mai | zu spät ab 3. Juni | § 7 Abs 4 2. JuBG |

Signaturen: `EheG.Aufteilung.aufteilung_nach_einem_jahr_erloschen` und die gleichnamigen Sätze in EPG und `nach_einem_jahr_erloschen` setzen jetzt eine Rechtskraft ab 30. April 2020 oder ein Jahresende vor dem 22. März 2020 voraus (`hc`); `GBG.Rekursverfahren.klagerecht63MitZustellung_ende` hat nur noch die Voraussetzungen `hr` und `hg`; `EheG.Scheidung.verschuldensklage_nach_zehn_jahren_nie` und `EPG.Aufloesung.verschuldensklage_nach_zehn_jahren_nie` setzen voraus, dass die zehn Jahre nicht in das Frühjahr 2020 reichen (`hc`).

## Rechtsprechung

Abgefragt am 25. Dezember 2026, Justiz, Volltexte: »2. COVID-19-JuBG Insolvenzverfahren Fristen« 4 Treffer, »COVID-19-JuBG Hemmung Klage Frist eingerechnet« 3, »§ 2 1. COVID-19-JuBG Fortlaufhemmung« 3, »COVID-19-JuBG« 97, »COVID Hemmung Klagefrist« 1, »COVID Insolvenzverfahren Rekursfrist unterbrochen« 0, »COVID Verjährung 40 Tage« 17. Zehn Volltexte gelesen.

* 4 Ob 210/23w, Rz 15: »jener Fristteil, der bei Beginn der Hemmung offen war, nach Wegfall der Hemmung noch ablaufen; Fristen, die während des Hemmungszeitraums ausgelöst werden, beginnen erst nach Wegfall der Hemmung in voller Länge zu laufen«; die Entscheidung zählt Verjährungsfristen dazu (auch 6 Ob 81/24s).
* 10 ObS 141/20p: die Klagefrist nach § 67 Abs 2 ASGG ist nur nach § 2 gehemmt, nicht nach § 1 unterbrochen.
* 4 Ob 199/22a: § 2 gilt wegen der Richtlinie nicht für die absolute Frist des § 13 PHG. Ob § 2 sonst eine Zehnjahresfrist hemmt, ließ die Entscheidung Rz 22 offen (»Diese Frage braucht hier jedoch nicht abschließend geklärt werden«): § 534 Abs 3 ZPO und § 57 Abs 2 EheG rechnen darum `offen`. Die zehnjährige Frist des § 6 AHG und die 30 Jahre nach ABGB bleiben wie auf main.
* 17 Ob 5/23v, Rz 50: rechnet bei der Frist des § 43 Abs 2 IO die Hemmung nach §§ 1 f COVID-19-JuBG mit.
* 8 Ob 99/25d: die 40 Tage bei der Verjährung nach § 44 AktG (im Volltext vom Review gelesen).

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

### Nach dem Review

`tools/mutiere.py -j 1` auf die bei der Erledigung geänderten und neuen Definitionen: 243 gültige Mutanten, 198 getötet, 45 überlebt. Diese Läufe ersetzen für die betroffenen Definitionen die Zahlen oben; die Aufstellung steht in der Erledigung des Reviews.

## Nicht geprüft

* Kein Gate, kein Vollbau. Gebaut wurden die geänderten Module und ihre direkten Aufrufer mit `--wfail`; mittelbare Aufrufer nicht.
* Die Klage nach der Sanierungsplannichtigkeit.
* Module mit „nein, offen“ in der Tabelle: ihre Fristen aus dem Frühjahr 2020 sind weiterhin ohne Hemmung gerechnet.
* Die Verordnungsermächtigung des § 8 1. JuBG (keine verlängernde Verordnung gefunden, aus dem ersten Bericht übernommen).
* Sondervorschriften für das Disziplinarverfahren der NO.

## Gate

Volles Gate am 25. Dezember 2026 auf `b92d8fc64`: alle Spalten 0, Negativkontrollen nicht gelaufen (kein Prüfcode geändert).
