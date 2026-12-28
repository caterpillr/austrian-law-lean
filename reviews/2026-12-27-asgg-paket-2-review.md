# Review ASGG Paket 2 (ed9d86c16: §§ 25 bis 34, 36 bis 38, 41 bis 44, 49, 49a, 51 bis 59)

Zweiter Leser, nur gelesen. Inoffiziell, keine Rechtsauskunft. `A/` = `AustrianLawLean/ASGG/`. Zeilenbezüge nennen die Definition.

## Falsche Ergebnisse (K1)

**K1-1 § 54 Abs 5: Nicht jeder Anspruch ist gehemmt.** `A/Feststellung54.lean` (`Fristlage`, `gehemmtBis`, `fristende`), `Fragen/ArbeitsprozessGeld.lean` (`frage_betriebsrat_klagt_verfall`), `site/fristen.md`, `site/befunde.md`.
Alle sagen: „alle Fristen“ sind gehemmt. OGH 8ObA1/05p, die vom Modul zitierte Entscheidung, sagt im selben Abschnitt: Erforderlich ist, dass der der Feststellungsklage zugrundeliegende anspruchsbegründende Sachverhalt auf die vom klagenden Organ vertretenen Arbeitnehmer zutrifft. »Weicht ihr Individualanspruch davon ab, so ist er von der Hemmungswirkung nicht erfasst«.
Das fehlt im Modell (keine Eingabe) und in allen Texten. Wer einen etwas anders gelagerten Anspruch hat, liest „Nein, kann nicht verfallen“.
Vorschlag: Eingabe `gleicherSachverhalt : Wertung` und `vertreten`; in Frage, Befund und Fristen-Seite: „nur für Ansprüche, die auf demselben Sachverhalt beruhen wie die Klage“.

**K1-2 Ablauf- oder Fortlaufshemmung ist offen, das Modell wählt Fortlauf.** `gehemmtBis`: `weiter := ablauf + Verfahrenstage`; Modulbefund „läuft die alte Frist weiter“; `site/befunde.md` „läuft die Verfallsfrist nicht weiter“.
OGH 8ObA1/05p: Ob Ablaufshemmung (Eypeltauer) oder Fortlaufshemmung (Kuderna, Gamerith), »kann hier dahingestellt bleiben«.
Gegenbeispiel: Ablauf 1. März 2028, Verfahren 1. März bis 31. Mai 2027. Modell: 1. Juni 2028. Bei Ablaufshemmung: 1. März 2028. Drei Monate falsche Entwarnung.
Vorschlag: beide Enden rechnen, dazwischen `offen`; die Entscheidung in Kopf und Spannungen nennen; Texte nur mit dem sicheren Teil (mindestens drei Monate nach Ende bzw. die kürzere Frist).

**K1-3 Unzulässiges Verfahren: RS0085749 übersehen.** `fristende`: `.nein => normal l.ablauf`; Annahme „Die Hemmung setzt nach dem Modell ein Verfahren voraus, das Abs 1 oder 2 entspricht“; Kopf: dazu sei kein Rechtssatz gefunden worden.
OGH RS0085749 (9ObA505/89, bestätigt bis 8ObA40/18t): »Der durch Fristenhemmung gewährte Schutz der individuellen Leistungsansprüche der einzelnen Berechtigten besteht - jedenfalls im Wirkungsbereich der Parteien (§ 54 Abs 2 ASGG) - unabhängig davon, ob das Verfahren durch eine Sachentscheidung oder Formalentscheidung beendet wird.«
Gegenbeispiel: Antrag nach Abs 2 wird zurückgewiesen. Modell: Frist nie gehemmt. Rechtssatz: Schutz besteht. Der Rechtssatz steht unter `ASGG §54` (106 Treffer, der Autor las zehn).
Vorschlag: beim Antrag (Abs 2) im Wirkungsbereich hemmen, gleich wie er endet; für die Klage nach Abs 1 `offen` (dort trägt der Klammerzusatz nicht unmittelbar); Rechtssatz zitieren; die Vermerke „nicht gefunden“ und „Voraussetzung ist, dass die Klage zulässig … ist“ anpassen. RS0085750 (dieselbe Entscheidung) auch lesen: laut Parteivorbringen in 9ObA99/15x geht es um eine zweite Klage.

**K1-4 Kürzere Frist in ganzen Monaten.** `Fristlage.monate : Nat`, `min l.monate 3`.
§ 54 Abs 5: „war die ursprüngliche Frist kürzer, so steht dem Berechtigten nur diese offen.“ Verfallsfristen lauten oft auf Tage oder Wochen.
Gegenbeispiel: Frist sechs Wochen, Ablauf 12. März 2027, Verfahren 1. März bis 31. Mai. Mit `monate = 1`: 30. Juni; die ursprüngliche Frist ab Ende reicht bis 12. Juli. Mit `monate = 2`: 31. Juli, zu spät. Bei 14 Tagen (`monate = 0`) gibt es gar keine Mindestfrist.
Vorschlag: Dauer als Tage, Wochen oder Monate.

**K1-5 Frist endet am Wochenende, Klage am Montag.** `fristende`: `if Datum.lt l.ablauf l.beginn then normal l.ablauf` vergleicht mit dem unverschobenen Ablauf.
Ablauf Samstag, 27. Februar 2027, Klage Montag, 1. März: Die nach § 903 ABGB verschobene Frist läuft noch, das Modell hemmt nichts und gibt kein Ende ab Ende August.
Vorschlag: gegen das verschobene Ende vergleichen (Testfall dazu). Ebenso nicht erfasst: Verfahren beginnt vor dem Fristbeginn (dann rechnet `weiter` zu viele Tage an; `Fristlage` hat keinen Fristbeginn).

## Unehrlicher Typ, Umkehrschluss, Widerspruch (K2)

**K2-1 `@key` ohne oder mit halber Rechnung.**
* `A/LaienrichterAmt25.lean` `mindestEntschaedigungCent`: `@key p32/z1` (Reise- und Aufenthaltskosten, Entschädigung wie Zeugen); gerechnet ist nur Z 2, der Kopf sagt selbst „Gerechnet ist nur Z 2“.
* `ladungFremdZugeordnet`: `@key p26/abs4`, Zuordnung durch Beschluss des Personalsenats fehlt.
* `entscheidet`: `@key p30/abs3`, „außer der Enthebung keine Strafe“ fehlt.
* `A/Feststellung54.lean` `entscheidungZuzustellen`: `@key p54/abs4/satz1` (einfacher Senat, angegebener Sachverhalt) nicht gerechnet. `stellungnahmeEnde`: `@key p54/abs3/satz2` (andere Körperschaften dürfen Stellung nehmen) nur als Datum.
* `A/KostenVerfahren58.lean`: `@key p58a/abs1/satz2` (Parteistellung, Bindung, Zustellung) steht an `aufwandersatzGeltendmachbar (imHauptverfahren)`, das nichts davon rechnet. `anzuwendendeZpo`: `@key p59/abs1/z1` und `z5`, aber „ihn hat der Vorsitzende durchzuführen“ und die Maßgabe (auch andere qualifizierte Person in zweiter Instanz) fehlen.
* `asgg_mahnverfahren`: `@key p56/t1/satz1` prüft nur die Wertgrenze. Das „bezirksgerichtliche Mahnverfahren“ hat in § 448 ZPO eigene Besonderheiten (Z 1: Einspruch ohne Rechtsanwalt; Z 2: mündlich beim Bezirksgericht des Aufenthalts), die für Betroffene das Wichtigste sind.
Vorschlag: rechnen oder Satzschlüssel mit Grund als `@nicht-modelliert`.

**K2-2 „Mindest“-Entschädigung steht nicht im Gesetz.** § 32 Z 2: „die Hälfte des im § 18 Abs. 1 Z 1 GebAG 1975 jeweils genannten Betrags als Entschädigung für Zeitversäumnis unabhängig vom Vorliegen eines Vermögensnachteils.“ Kein „mindestens“. Funktionsname und die Wortabgleich-Tabelle im Bericht des Autors („mindestens … die Hälfte“) führen ein Wort ein, das es nicht gibt. Vorschlag: `entschaedigungZ2Cent`; Tabelle berichtigen.

**K2-3 § 54 Abs 1: erste Voraussetzung fehlt.** „In Arbeitsrechtssachen nach § 50 Abs. 1 können …“. `Klagelage` hat dafür weder Feld noch Annahme; `klagezulaessig` sagt `ja` auch für jede andere Sache. Vorschlag: Eingabe ergänzen.

**K2-4 `keine` bei der Sachverständigengebühr.** `zustimmende` gibt bei Verfahrenshilfe oder über 2 500 Euro `.keine`. § 42 Abs 1 sagt „auch dann“ und regelt nur einen zusätzlichen Weg; § 37 Abs 2 GebAG lässt in zivilgerichtlichen Verfahren weiterhin eine höhere Gebühr zu (bei Verzicht auf Amtsgelder und Zustimmung). Umkehrschluss. Vorschlag: `nichtGeregeltDurchParagraf42`.

**K2-5 Die Texte zu § 54 versprechen zu viel.** `site/fristen.md`: „Betriebsrat klagt auf Feststellung: Solange dieses Verfahren läuft, sind alle Fristen … gehemmt“, ohne jede Bedingung (mindestens drei Betroffene, derselbe Sachverhalt, Klage vor Fristablauf). `Fragen/ArbeitsprozessGeld.lean`: „ob Ihnen eine Zulage zusteht“ klingt nach Einzelanspruch; für nur eine betroffene Person gibt es diese Klage nicht. Vorschlag: Bedingungen an allen drei Stellen.

## Fehlende Prüfung (K3)

**K3-1 Antworten für alte Fälle.** Der Kopf von `A/Zustaendigkeitsmangel37.lean` sagt, § 38 gelte in dieser Fassung für Klagen nach dem 30. Juni 2011. Nur `vonAmtsWegen` und `ueberweisung` haben den Stichtag; `geheilt`, `geltendmachung38`, `umzugUeberweisung`, `bindungNachUeberweisung`, `vorrangGericht` antworten immer. `ladungZumVergleichsversuch` (§ 59 Abs 2) ebenso, obwohl § 98 Abs 27 das Inkrafttreten mit 1. Oktober 2012 nennt. (Gleiche Fehlerart wie K3-3 in Paket 1.)

**K3-2 Satzname doppelt.** `asgg_ablehnung` in `A/LaienrichterAmt25.lean` und `A/Senat10.lean` (`doppelte-saetze.py`). Vorschlag: `asgg_ablehnung_laienrichter34`.

**K3-3 Verweise nicht gerechnet, Konstanten als Modell.** § 58a Abs 4 („sinngemäß anzuwenden“: §§ 40 bis 55 ZPO) als `@nicht-modelliert` mit bloßem „Verweisung“; `ZPO.Kostenersatz41` liegt vor. § 58a Abs 2 und 3 sind Befugnisse („können“, „kann“) und damit modellierbar. § 37 Abs 3 Satz 2 trägt `@key`, die Verweisung auf § 261 Abs 3 ZPO (gilt noch) ist nicht gerechnet. § 44 Abs 1 und § 59 Abs 1 sind Zeichenketten-Listen; `frage_berufung_bei_500_euro` beweist damit nur, dass „501“ in einer Liste steht. Vorschlag: eine Funktion mit Paragraph und Ergebnis bzw. Anschluss an `berufungsgrundNach501`.
§ 49 als `@nicht-modelliert` ist in Ordnung.

## Text (K4)

* `Fragen/ArbeitsprozessGeld.lean`, freie Dienstnehmer: beginnt mit „Nicht unbedingt“ statt Ja, Nein oder Offen. Es fehlt, dass ein nur so genannter freier Dienstvertrag in Wahrheit ein Arbeitsverhältnis sein kann (§ 51 Abs 1). Weil die Nachbarfrage 9,2 Prozentpunkte nennt, braucht es den Satz „Die höheren Zinsen des § 49a gelten für Arbeitnehmerähnliche nicht“ (RS0125763).
* Dieselbe Datei, Berufungsfrage: nennt Österreich nicht.
* `site/fehler/asgg-37-verweise-zpo.md`: nennt nicht, seit wann der Verweis ins Leere geht. Die heutigen §§ 260 und 261 ZPO gelten seit 4. August 2015 (BGBl. I Nr. 94/2015). „Der OGH führt die Heilung weiter als § 260 Abs 4“ stützt sich auf einen Rechtssatztext von 1992; schwächer formulieren. Eine Verweisungsregel, die das auffängt, steht in §§ 97 bis 101 ASGG nicht (§ 100 betrifft Verweise anderer Vorschriften). Ton sachlich.
* `A/Zustaendigkeitsmangel37.lean`, RS0042176: Der Klammersatz „der Verstoß gegen § 12 Abs 3 zweiter Halbsatz steht in Abs 1“ steht nicht im Rechtssatz; als eigene Erklärung kennzeichnen.
* `stand/ZPO-10001699.json`, § 261 (`NOR40172760`): `dateien` nennt `Zustaendigkeitsmangel37` nicht, obwohl der Kopf die Nummer zitiert.

## Fragen aus dem Auftrag, kurz

* `@key` an rechnender Funktion: nein, siehe K2-1.
* `stand/`: nichts verloren (ASGG 31 neue Nummern, ZPO 1), Hash-Prüfung 65 Normen, 0 geändert; die ZPO-Nummern des Modulkopfs stehen im ZPO-Stand.
* § 49a: 9,2 bzw. 8 Prozentpunkte, § 98 Abs 12 und 28 am Text geprüft, Stichtage stimmen; Satz 2 auch in `NOR40034188`. Vier vom Hundert ist als Lesart ausgewiesen. Gilt nach Wortlaut auch gegen Arbeitnehmer (RS0010229 T1 wendet § 49a auf eine bereicherungsrechtliche Rückabwicklung an). Brutto/netto (RS0108916) und Rundung sind ausgewiesen.
* § 58 Abs 1: richtig auf § 50 Abs 2 und § 54 Abs 2 beschränkt, nicht mit § 50 Abs 1 vermischt. §§ 44 (2 000 Euro genau) und 42 (2 500 Euro genau) richtig.
* § 51/52/53/55: Wortlaut stimmt.
* §§ 25 bis 34: Wortlaut stimmt bis auf K2-1/K2-2; § 25 Abs 2 schließt § 24 Z 3 richtig aus. Freistellung und Entgelt stehen nicht in §§ 25 bis 34. § 31 trifft nur Laienrichter; die Meldepflichten-Seite ist nach Lebensereignissen aufgebaut, ich sehe dort keinen Platz als zwingend.
* CORRECTIONS.md: kein veröffentlichtes Ergebnis geändert. Keine Doppelung der Fragen mit `Gerichte`/`Arbeitsgericht` gesehen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `hatZuEntsenden`, `entsendbar` | § 25 | stimmt |
| `mindestzahlJeVorsitzendem`, `gesondertWaehlbar` | § 26 Abs 1, 2 | stimmt |
| `ladungFremdZugeordnet` | § 26 Abs 4 | halb (K2-1) |
| `mitteilungVollstaendig`, `unvereinbar` | §§ 27, 28 | stimmt |
| `amtAusuebbar`, `abnahmeDurchVorsitzenden`, `urkundeEntspricht` | § 29 | stimmt |
| `grundGegeben`, `enthebung` | § 30 Abs 1, 2 | stimmt („ohne genügende Entschuldigung“ und „wiederholt“ in einer Wertung) |
| `entscheidet` | § 30 Abs 3, 4 | halb (K2-1) |
| `meldepflicht` | § 31 | stimmt |
| `mindestEntschaedigungCent` | § 32 | K2-1, K2-2 |
| `inEinsichtsliste`, `einsicht`, `ablehnungsgrundNach34` | §§ 33, 34 | stimmt |
| `zusatz` | § 36 | stimmt |
| `geltendmachbar`, `mangelNach37Beruecksichtigbar`, `besetzungsbeschluss`, `sogleich…`, `neueVerhandlung…` | § 37 | stimmt (heutiger § 260 Abs 2 ZPO als ausgewiesene Lesart) |
| `vonAmtsWegen` bis `vorrangGericht` | § 38 | Wortlaut stimmt; K3-1 |
| `erstreckungNach41` | § 41 | stimmt |
| `zustimmende` | § 42 Abs 1 | K2-4 |
| `revisorZustellungEntfaellt`, `zuUebermitteln`, `einsichtZuGewaehren`, `ermittlungVonAmtsWegen` | §§ 42 Abs 2, 43 | stimmt |
| `verhandlungNurBeiBedarf` | § 44 Abs 2 | stimmt |
| `erlassender`, `andieGeldsummeGebunden` | §§ 56 Satz 2, 57 | stimmt |
| `kostenersatz`, `laienrichterKostenZuErsetzen` | § 58 | stimmt |
| `aufwandersatzGeltendmachbar`, `vertretungTraegtGegnerkosten` | § 58a Abs 1 | K2-1 |
| `ladungZumVergleichsversuch` | § 59 Abs 2 | stimmt; K3-1 |
| `satzBp`, `zuschlagBp`, `zinsenCent` | § 49a | stimmt |
| `nachAbs1`, `dienstgeberGleich`, `arbeitnehmerGleich`, `paragraf50Gilt`, `parteifaehig`, `beklagteKoerperschaft`, `regelnAbs1Anwendbar` | §§ 51 bis 53, 55 | stimmt |
| `klagezulaessig` | § 54 Abs 1 | K2-3 |
| `antragzulaessig`, `stellungnahmeEnde`, `feststellungTrotzLeistungsklage` | § 54 Abs 2, 3, 5 Satz 1 | stimmt |
| `gehemmtBis`, `fristende` | § 54 Abs 5 Satz 2 bis 4 | K1-1 bis K1-5 |

## Geprüft ohne Befund

`stellen.py --streng` 0 Fehler (19 Warnungen, keine zu ASGG); `hinweise.py` 0 Fehler, keine Hinweise zu den neuen Dateien; `zitate.py` mit Netz OK für alle sechs Module, offline OK für Fragen und Fristen-Übersicht; `zitate_gate.py`, `kernlogik.py`, `check_sources.sh --ohne-tests`, `test_uebersicht_fristen.py` grün. Die zitierten Rechtssätze am Text gelesen (RS0108916 nur über den Zitatvergleich): Die Einordnungen tragen bis auf den Punkt zu RS0042176. 8ObA1/05p: das Zitat ist wörtlich und tragend (siehe aber K1-1, K1-2). Stellungnahmefrist (30. März und 30. November 2026) nachgerechnet. Grenzbeispiele 2 000 Euro, 2 500 Euro, drei Arbeitnehmer, 1. 1. 2002, 1. 8. 2002, 16. 3. 2013, 1. 7. 2011 jeweils beidseitig vorhanden.

## Nicht geprüft

* Kein Bau, keine Mutation, kein Gate; Beweise und Mutationszahlen nicht nachgerechnet. `site/build.py` nicht ausgeführt (am Diff nur eine Zeile dazu).
* Eigene Judikatursuche: Kontingent von 12 Abrufen verbraucht, fast ganz für §§ 49a und 54. Zu §§ 37, 51, 58 nicht selbst gesucht und keine Entscheidung im Volltext gelesen. OLG, VfGH, VwGH, LVwG nicht abgefragt. RS0085750 nicht geöffnet. Von 9ObA99/15x nur Auszüge.
* Ob der Basiszinssatz für die ganze Verzugsdauer fest bleibt: nach Wortlaut so, Rechtsprechung dazu nicht gesucht.
* Frühere Fassungen der §§ 25 bis 34, 54, 58 und Materialien.

## Erledigung

Alle 18 Befunde am Normtext geprüft; alle tragen. Keiner wurde abgelehnt.

* **K1-1** Neue Eingaben `derselbeSachverhalt` und `imWirkungsbereich` (`ASGG.Feststellung54.gehemmt`), 8ObA1/05p zitiert. `.nein`: keine Hemmung. Beispiel: `asgg_hemmung_voraussetzungen` (1. 6. 2027 statt Ende August). Fristen-Seite, Frage und Befund nennen die Bedingungen.
* **K1-2** Beide Lesarten gerechnet (`endeAblaufshemmung`, `endeFortlaufshemmung`), dazwischen `offen`; Spannung ‚Ablaufhemmung oder Fortlaufhemmung‘. Beispiel: `asgg_hemmung_ablauf_oder_fortlauf` (1. 3. bis 1. 6. 2028).
* **K1-3** RS0085749 und RS0085750 gelesen. Antrag nach Abs 2 mit Formalentscheidung hemmt, bei der Klage nach Abs 1 `offen`, ebenso ein Ende ohne Entscheidung (Rücknahme, Vergleich). Beispiel: `asgg_hemmung_formalentscheidung`.
* **K1-4** Dauer als Tage, Wochen oder Monate (`Dauer`); die kürzere ursprüngliche Frist zählt ab Verfahrensende. Beispiel: `asgg_hemmung_kurze_frist` (sechs Wochen: 12. 7. 2027; vierzehn Tage: 14. 6. 2027).
* **K1-5** Verglichen wird mit dem nach § 903 ABGB verschobenen Ende; ein Ablauf am Samstag, 27. 2. 2027, wird durch ein Verfahren ab Montag gehemmt. Es zählen nur Verfahrenstage ab dem ersten Fristtag.
* **K2-1** § 26 Abs 4 mit Zuordnung (`ladungZulaessig`), § 30 Abs 3 Halbsatz (`strafeNebenEnthebung`), § 54 Abs 3 Satz 2 (`andereDuerfenStellungNehmen`), § 58a Abs 1 Satz 2 (drei Funktionen), § 59 Abs 1 Z 1 und 5, § 448 Z 1 und 2 ZPO (`einspruchOhneAnwalt448`; kein vorhandenes Modul rechnete ihn). § 32 Z 1 und § 54 Abs 4 Satz 1 als `@nicht-modelliert` mit Grund. Die Einspruchsfrist steht schon auf der Fristen-Seite (§ 248 ZPO).
* **K2-2** `entschaedigungZ2Cent`; Worttabelle im Paketbericht berichtigt.
* **K2-3** Eingabe `arbeitsrechtssacheNach50Abs1`; Beispiel in `asgg_drei_arbeitnehmer`.
* **K2-4** `nichtGeregeltDurchParagraf42`; § 37 Abs 2 GebAG gelesen, der Weg über den Verzicht auf Amtsgelder bleibt offen.
* **K2-5** Fristen-Seite, Frage und Befund mit den drei Bedingungen.
* **K3-1** § 38 Abs 1 Satz 2, Abs 3 bis 5 und § 59 Abs 2 (ab 1. 10. 2012, § 98 Abs 27) mit Stichtag, davor `none`.
* **K3-2** `asgg_ablehnung_laienrichter34`.
* **K3-3** `ZPO.Kostenersatz41` (§ 58a Abs 4, nur § 41), § 58a Abs 2 und 3, § 37 Abs 3 Satz 2 mit § 261 Abs 3 ZPO (`rechtsmittelwegBesetzungsbeschluss`; nach RS0134144 und RS0046274 gilt die Unanfechtbarkeit analog § 45 JN hier nicht), `zpoAusgeschlossen44` und `berufungsgrundMitParagraf44` (§ 501 ZPO), `zpoAnzuwenden59`.
* **K4** Fragen ohne Paragrafen mit klarer Antwort zuerst (freie Dienstnehmer: möglicher Arbeitsvertrag, keine höheren Zinsen), Berufungsfrage nennt Österreich, Fehlerseite (§§ 260, 261 ZPO seit 4. 8. 2015, am RIS geprüft; RS0085489 schwächer), Klammersatz zu RS0042176 als eigene Erklärung, `stand/` für § 261 und § 448 ZPO.

Dazu: die überholten Sätze in `Senat10`, `Vereinbarungen9` und `Wohnsitzausland7` berichtigt; `LaienrichterAmt25.entsendbar` an Paket 1 angepasst; `Grundlagen.Ablaufhemmung.spaetestes` herausgezogen (Verhalten von `ende` unverändert). Kein veröffentlichtes Ergebnis geändert, keine Zeile in `CORRECTIONS.md`.

**Nachgeholte Rechtssatzsuche** (Justiz, ohne Textsuche): `ASGG §37` 34 Treffer, `§51` 26, `§58` 11, alle aufgelistet; einzeln gelesen RS0040259, RS0112481, RS0085567, RS0046274, RS0085574, RS0043996, RS0085549 (§ 37), RS0107145 (§ 51), RS0109658, RS0109949, RS0113226 (§ 58). Die übrigen Treffer sind nicht im Wortlaut gelesen. VwGH und VfGH nicht abgefragt.

**Mutation** (`tools/mutiere.py -j 1`):

| Modul | Mutanten | gültig | getötet | überlebt |
|---|---|---|---|---|
| `Feststellung54` | 86 | 80 | 69 | 11 |
| `Zustaendigkeitsmangel37` | 100 | 80 | 80 | 0 |
| `KostenVerfahren58` | 95 | 79 | 79 | 0 |
| `LaienrichterAmt25` | 77 | 68 | 65 | 3 |
| `Ablaufhemmung` | 13 | 11 | 9 | 2 |

Gleichwertig sind die vertauschten Argumente von `Wertung.und`/`oder`, `stellungnahmeEnde` mit anderer Karfreitagsangabe, `le` statt `lt` in `mindestEnde` und `spaetestes` und `endeAblaufshemmung` statt `mindestEnde` in `endeFortlaufshemmung`. Die übrigen (Karfreitag in `verschoben` und `Ablaufhemmung.ende`, Grenztage in `gehemmt` und `fristende`) haben danach neue Prüffälle bekommen (`asgg_hemmung_grenztage`); der Mutationslauf wurde danach nicht wiederholt. Für Definitionen ohne gültigen Mutanten vier Mutanten von Hand (`ladungZulaessig`, `strafeNebenEnthebung`, `aufwandersatzNachZpo`, `ablaufTag`), alle getötet.

**Offen:** Die Unterbrechung 2020 (COVID-19) ist bei § 54 Abs 5 nicht gerechnet und im Kopf genannt. Für die Fortlaufshemmung zählen alle Verfahrenstage ab dem ersten Fristtag (auch nach dem ursprünglichen Ablauf, weil die Frist ruht). Gate, Vollbau, Axiom-Prüfung, Linkcheck und Webseitenbau sind nicht gelaufen.
