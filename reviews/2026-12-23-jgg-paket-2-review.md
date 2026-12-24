# Review JGG 1988, Paket 2 (§§ 40 bis 66 und Artikel), Stand bdf55047e

Urteil: **nach kleinem Fix**. Die Module geben den Wortlaut ganz überwiegend richtig wieder. Vier Ergebnisse sind falsch (Befunde 1 bis 4).

## Befunde

### Klasse 1: falsches Recht

1. **§ 56 Abs 1 Satz 1 und 2** (`p56/abs1`), `JGG/Jugendstrafvollzug.lean:330`, Test `jggAnstalt_grenze`. `anstalt56` setzt `allgemeineMoeglich := 18 ≤ alterBeiStrafantritt`. Für 17-Jährige mit genau sechs Monaten, oder wenn die andere Anstalt die Aufgaben besser wahrnimmt, kommt `⟨nein, false⟩` heraus: weder Pflicht zur Sonderanstalt noch allgemeine Anstalt zulässig. Satz 1 lässt für diese Fälle andere Anstalten zu („in einer anderen Anstalt besser wahrgenommen“), § 55 Abs 1 ebenso. Satz 2 gibt nur ab 18 eine zusätzliche Möglichkeit trotz Pflicht. Richtig: zulässig, wenn keine Pflicht besteht oder beim Antritt 18 vollendet ist.
2. **§ 45 Abs 2**, Frage `frage_verfahrenskosten_sohn`, `Fragen/Jugendstrafrecht.lean:85`. Die Antwort sagt für einen **verurteilten** Sohn, vom Pauschalkostenbeitrag nach § 388 StPO sei abzusehen. § 388 StPO betrifft den Beitrag bei Diversion (vorläufiger Rücktritt, Einstellung). Bei einer Verurteilung ist der Pauschalkostenbeitrag der des § 381 Abs 1 Z 1 StPO; ihn erfasst § 45 Abs 1 (uneinbringlich erklären), nicht Abs 2. Richtig: den Halbsatz streichen oder als eigenen Fall ‚bei Diversion statt Verurteilung‘ sagen; die Theoremzeile `pauschalbeitragAbsehen45` entsprechend.
3. **§ 48 Z 2 iVm § 46a Abs 2**, `JGG/Jugendgerichtshilfe.lean:207`, Test `jggAufgaben48_faelle`. `betrauung48 … .tatausgleichMitwirkung` ist für jedes Alter `ja`, der Test schreibt `30 30 = some .ja` fest. § 46a Abs 2 erstreckt von § 48 nur „Z 1 und 4“. Richtig: unter 18 `ja`, junge Erwachsene und Ältere nicht nach dieser Bestimmung.
4. **Art 4 Abs 1 und 2 (BGBl I 19/2001)**, `JGG/Uebergang.lean:242`. `urteil19_2001` rechnet für alle geänderten Strafbemessungsbestimmungen mit dem 1. Juli 2001. Abs 1 lässt Art II Z 3 (§ 41 Abs 3 StGB, Strafbemessung) und Z 7 bis 12 schon am Tag nach der Kundmachung in Kraft treten; Abs 2 stellt auf „ihrem In-Kraft-Treten“ ab. Für ein Urteil dazwischen ist `nichtAnzuwenden` falsch. Richtig: den Inkrafttretenstag als Parameter (wie `art4_19_urteil` und `inkraft19_2001JGG` es schon vorsehen). Praktisch nur noch historisch.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

5. **§§ 56, 57, 57a**, `JGG/Jugendstrafvollzug.lean:330` bis `398`. `anstalt56`, `allgemeineAnstaltWeiblich56`, `entwoehnungsOrtZulaessig57`, `gesonderterBereichZulaessig57a` und `gemeinsamZulaessig57a` haben keinen Personenkreis. Eine erwachsene Frau erhält `allgemeineAnstaltWeiblich56 … true false = ja`, ein Erwachsener mit zwölf Monaten die Pflicht zur Sonderanstalt. Die Stellen gelten für Jugendliche (§ 56 Abs 3 auch für Unterstellte). Richtig: `Jgg` über `jugendvollzug` wie in § 58.
6. **§ 50 Abs 3 Satz 2 und 3**, `JGG/Jugendgerichtshilfe.lean:268` und `281`. `Empfaenger50` kennt weder Gericht noch Staatsanwaltschaft. Sie fallen unter `sonstige`, also `verschwiegen50 = ja` gegenüber der Stelle, der nach § 47 Abs 2 zu berichten ist. „Im Übrigen“ nimmt diesen Bericht aus. Richtig: eigene Konstruktoren mit Verweis auf § 47 Abs 2.
7. **§ 63 Abs 20 Satz 1**, `JGG/Uebergang.lean:202`. `wirksamAb .s63abs20Satz1 = none` (‚nicht erhoben‘) ist vom `none` des Abs 15 Satz 2 (‚tritt nicht in Kraft‘) nicht zu unterscheiden. Der Tag steht fest: BGBl I 50/2025 wurde am 24. Juli 2025 kundgemacht (RIS BgblAuth), also 25. Juli 2025.

### Klasse 3: schwacher Satz oder Test, Signatur

8. **§ 58 Abs 7 Satz 2**, `naheAnstalt58`: `tageBeimAntritt` und `strafzeit` beschreiben dieselbe Strafzeit und dürfen sich widersprechen (29 Tage bei zwölf Monaten). Ein Parameter genügt.
9. **Art 4 Abs 5 (BGBl 526/1993)**, `JGG/Uebergang.lean:370`: `_haftVerhaengtAm` ist tot; `alterVerlaengerungsbeschlussWirksam` ist nur `tag < 1. 1. 1994`. Mehrere Funktionen geben im Anwendungsbereich nur ihre Eingabe zurück (`abwesenheitAnordenbar41`, `mitteilung41`, `verlesungInAbwesenheit43`, `uneinbringlich45`, `pauschalbeitragAbsehen45`, `paketausschlussMoeglich58`, `gesonderterBereichZulaessig57a`, `duldungspflicht50`). Das ist vertretbar, widerspricht aber der Begründung bei `p43/abs1a/satz2`, gerade deshalb nicht zu modellieren.

### Klasse 4: Prosa, Belege

10. **§ 46a Abs 2**, `JGG/JungeErwachsene.lean:22`: Es fehlt, dass der OGH die Regel alternativ formuliert. 12Os108/22g (7. 12. 2022) zu § 32 Abs 1 iVm § 46a Abs 2: »wenn die Tat vor Vollendung des 21. Lebensjahres begangen wurde oder der Beschuldigte im Zeitpunkt der Verfahrenshandlung das 21. Lebensjahr noch nicht vollendet hat« (mit RS0121343 [T1]). Der Angeklagte war dort 20, es kam darauf also nicht an. Das Projekt führt RS0121343 schon in `StPO/VerfahrenGegenAbwesende`.
11. **§§ 46a, 52: Spannungen**: Alle sieben Module führen ‚## Spannungen‘ als bloße Aufzählung, ohne `###`-Eintrag mit ‚Art‘ und ohne den Einleitungssatz ‚**Wortlautfragen ohne eigenen Rechtssatz**‘ (AGENTS.md, Punkt 8). Das Auseinandergehen der Gerichte zu § 52 und § 46a ist belegt und gehört als `###` mit ‚**Art:** Gerichte‘ hinein, sonst fehlt es auf der Seite Spannungen.
12. **§ 52**, `JGG/Jugendstrafvollzug.lean:96`: Es fehlt OLG Linz 7Bs58/26t (16. 4. 2026): Alter »im Tatzeitpunkt und nicht im Zeitpunkt der Beschlussfassung«. OLG Innsbruck 7Bs218/25d nennt das Alter bei der Tat nicht; dass es dort unter 21 lag, ist nicht belegt. Das gehört dazugesagt.
13. **§ 46**, `JGG/Behandlungskosten.lean:28`: RS0087064 (14Os24/89) sagt nichts über die Nachbildung in § 41 SMG (das steht in 13Os87/05a). Er sagt, dass der BVA-Tarif nur die Höhe begrenzt, nicht den Grund; das ist für § 46 Abs 1 Satz 2 von Bedeutung, also ist ‚keine Aussage zu den heutigen Voraussetzungen‘ zu knapp.
14. **Fehlerseite § 45 Abs 3**: ‚Ob die Materialien etwas dazu sagen, ist nicht geprüft‘ lässt sich erledigen: ErläutRV 625 BlgNR XXVIII. GP wiederholen „§§ 43, 48 Z 2“ und nennen die Jugenderhebungen. Außerdem verlangt AGENTS.md 8a ein Issue; Kopf hat `issue: keines`.
15. **§ 58 Tabelle**, `JGG/Jugendstrafvollzug.lean:112`: Die StVG-Spalte ‚höchstens zwei Wochen‘ gilt erst seit 1. November 2026; davor waren es vier (BGBl I 91/2026, § 114 Abs 1 StVG: „vier“ durch „zwei“ ersetzt).
16. **Fragen**, `Fragen/Jugendstrafrecht.lean:60`: Beim beschädigten Fahrrad fehlt, dass Sachbeschädigung Vorsatz verlangt; bei einem Versehen gibt es kein Strafverfahren, dem man sich anschließen kann. Bei der Frage zur Öffentlichkeit steht ‚RS0087061‘ ohne Gericht und Geschäftszahl (OGH 13Os95/89).
17. **§ 63 Abs 7**, `gericht25`: Der Doc-Text sagt ‚`nichtGeregelt`, wenn erst danach anhängig‘, das Ergebnis ist `none`.

## Zusatzfragen

**1. Übergangsrecht.** Jede Zeile der Berichtstabelle am Text geprüft:

| Regel | Grenztage, Ereignis | Ergebnis |
|---|---|---|
| § 62 Abs 4 | Urteil erster Instanz, 31. 12. 1988 / 1. 1. 1989, drei Gründe | stimmt |
| § 62 Abs 6 | Verfügung vor Inkrafttreten | stimmt |
| § 62 Abs 7 | Rechtskraft vor 1. 1. 1990 | stimmt |
| § 63 Abs 5 Satz 2 | Anklage „nach dem 1. Juni 2009“, also ab 2. 6. | stimmt |
| § 63 Abs 7 | anhängig bis 31. 12. 2010; Aufhebung | stimmt (Befund 17) |
| § 63 Abs 16, 17 | 31. 8. / 1. 9. 2023 | stimmt |
| § 64 | Anklage eingebracht oder nicht, Aufhebung | stimmt |
| Art 3 §§ 2, 4 | 30. 6. / 1. 7. 2003 | stimmt |
| Art 4 (526/1993) | 31. 12. 1993 / 1. 1. 1994 | stimmt (Befund 9) |
| Art 4 (19/2001) Abs 2, 3 | 30. 6. / 1. 7. 2001 | Abs 3 stimmt, Abs 2 Befund 4 |
| Art 6, Art 7 | Urteil erster Instanz, fünf Gründe; Art 7 Tag als Eingabe | stimmt |

`wirksamAb`, Stichproben am Text: § 62 Abs 1, 2, 3; § 63 Abs 1, 2, 3, 7, 9, 11 (beide), 13, 21 (beide): stimmen. 91/2026 wurde am 29. 10. 2026 kundgemacht, also 30. 10. richtig. Bedeutung heute: praktisch nur noch § 63 Abs 19 bis 21 (junge Stichtage). Abs 16 und 17 waren einmalige Vorgänge; die Urteils- und Anhängigkeitsregeln bis 2011 wirken nur noch bei Aufhebung sehr alter Urteile. Knapp ist das Modul nicht (viele Ein-Zeilen-Funktionen), das ist aber kein Fehler.

**2. §§ 40 bis 42.** Bewährungshelfer (nur bereits bestellt; vor 2008 nur Hauptverhandlung, an `NOR12034464` geprüft), Abwesenheit (Anordnung ‚kann‘, Nachholung, Nichtigkeit nur bei Satz 1), Ausschluss (von Amts wegen oder auf Antrag, „auch“ neben § 229 StPO im Doc-Text) und Personenkreis des Abs 2 stimmen. §§ 40 bis 42 haben keine Aufzählung mit Schlussteil. Schlüssel …/s1 und `SchlussteilE0` betreffen dieses Paket nicht; § 55 Abs 3 und § 48 sind als Kopf plus Ziffern zugeordnet (`stellen` ohne Fehler).

**3. §§ 43, 47 bis 50.** Pflicht, Entfall (nur 11. Hauptstück), Anklage ohne Erhebungen, Warten der Hauptverhandlung, Verzichte, Abwesenheit, Zeugenvernehmung, Zwang, Auskunft stimmen. Abweichungen: Befunde 3 und 6.

**4. § 44.** Privatanklage unzulässig, Verfolgung nur mit Ermächtigung und „jedoch nur“ bei einem der beiden Gründe, Abs 2 mit §§ 72, 195, 197c (seit 2025), 282 Abs 2 StPO: stimmt. Die Fassung 2008 bis 2015 sprach von „jugendliche Beschuldigte“; davor antwortet das Modell `none`.

**5. § 45.** Abs 1 und 2 stimmen; Abs 3 rechnet richtig nach dem Wort. Novelle im Original gelesen (BGBl I 91/2026, Art 2 Z 2): dort steht „§§ 43, 48 Z 2“. § 48 führt die Jugenderhebungen in allen Fassungen seit 1989 in Z 1 (`NOR12034472`, `NOR40093040`, `NOR40177412`, `NOR40221702`); Z 2 war nie richtig. Materialien wiederholen den Fehler (Befund 14). Folge heute: keine erkennbare. Die Seite ist kurz und verständlich. Sie ist neu in diesem Zweig; eine Issue-Suche nach ‚JGG 45‘ und ‚Jugendgericht‘ ergab kein passendes Issue.

**6. § 46.** Anlass (Weisung, Wohneinrichtung mit Bundesvertrag, Bereitschaftserklärung), ‚weder er noch ein anderer‘, Höhe (‚grundsätzlich‘: Rest offen, kein Behandlungsbeitrag), Gericht, Entscheidung dem Grunde nach, Stichtag 1. 7. 2012 stimmen. Zum Alter siehe Frage 7. Hinweis: Die genannte Versicherungsanstalt heißt heute anders (BVAEB); der Gesetzestext ist nicht nachgezogen.

**7. § 46a, ‚beziehungsweise‘.** Die Tabelle `Abs46a` stimmt mit den Verweisungen überein (§ 31, § 32 Abs 1 bis 4, § 35 Abs 1 Satz 2 und 1b, § 35a, § 36, § 37 Abs 2 und 3, §§ 40, 42, 43 Abs 1, 45, 46, § 48 Z 1 und 4, §§ 49, 50). Die Funktionen nutzen sie richtig, außer Befund 3.
Gelesen: OLG Wien 21Bs282/26p (27. 8. 2026): keine Alternativtatbestände, je Bestimmung zu prüfen; bei § 46 zählt die Weisung. OLG Wien 21Bs255/26t und 21Bs252/26a behandeln § 45 ohne die Altersfrage. OGH 12Os108/22g formuliert alternativ (Befund 10). OGH 13Os94/12s (18. 10. 2012) stellt für § 42 auf die Hauptverhandlung ab (damals 23: »weder Jugendlicher (§ 1 Z 2 JGG) noch junger Erwachsener (§ 46a JGG)«), ohne das Alter bei den Taten zu erörtern. Die im OLG-Beschluss genannten Gegenstimmen sind Literatur (Jesionek/Edwards/Schmitzberger, Maleczky) und waren nicht zugänglich.
**Empfehlung: `offen` bleibt**, auch für Paket 1. Der Text ist nicht eindeutig, und die Formulierungen der Gerichte gehen auseinander. Allein für § 46 ist ‚Zeitpunkt der Weisung‘ ausdrücklich entschieden (ein OLG, Literatur geteilt), für § 42 spricht 13Os94/12s in dieselbe Richtung. Beides als Spannung eintragen (Befund 11).

**8. § 52.** Unter 21, höchstens drei Jahre, allgemeine Voraussetzungen des § 6 StVG, Förderung des Fortkommens, ‚notwendig‘, Bewährungshilfe: stimmen. Die Lücke vor 2016 ist richtig `none`. Gelesen: OLG Linz 9Bs188/25y, OLG Graz 8Bs64/26m (11. 5. 2026, die jüngste gefundene), OLG Innsbruck 7Bs218/25d, OLG Linz 7Bs58/26t. Eine OGH-Entscheidung zur Altersfrage habe ich in der Volltextsuche nach ‚§ 52 JGG‘ nicht gefunden (zwei OGH-Treffer 15Os21/22k, 12Os25/12m nicht gelesen). Begründet entscheiden drei Beschlüsse für die Tatzeit; Innsbruck stellt in einem Satz auf das heutige Alter ab. `offen` ist vertretbar, ist aber nachzubelegen (Befund 12). Der Anschluss an `StVG/Aufschub` passt; die ErläutRV 625 erklären die Streichung von ‚lit. a‘ in § 52 mit der Änderung des § 6 StVG.

**9. §§ 51, 53 bis 57a.** Grenzen 18, 22, 24, 27 (Geburtstag zählt noch zum Alter davor, mit Tag davor/danach getestet), Trennung, Unterstellung, Zuständigkeiten nach dem Tag stimmen. § 21 ist in § 52 als Jahre gerechnet (20/21 getestet). Abweichungen: Befunde 1 und 5.

**10. §§ 58 bis 60.** Zwei Stunden, drei Kilogramm (Summe im Vierteljahr, 3000 g ja, 3001 g nein), eine Stunde Besuch, vier Wochen (28 Tage nein, 29 ja), sechs Monate, zwei Gespräche, zwei Pausen, Hausarrest (bis 31. 10. 2026 höchstens eine Woche, `NOR40177416`; danach nie): stimmen. § 59, § 60 stimmen. Zum StVG-Text kein Widerspruch außer Befund 15; in den StVG-Modulen habe ich nur nach Jugendregeln gesucht (`Begriffe.anwendung` passt).

**11. Drei Fragen.** Schadenersatz: Anschluss (§ 67 StPO), Ausschluss der drei Rechte, Verfolgung mit Ermächtigung, Zivilweg: richtig; Befund 16. Öffentlichkeit: jeder Satz richtig, praktischer Weg genannt; Befund 16. Kosten: Befund 2, übrige Sätze richtig. Eine Doppelung mit anderen Fragen habe ich nicht gefunden (Stichwortsuche).

**12. Nicht modelliert.** 55 Markierungen; die Begründungen tragen im Wesentlichen. Am schwächsten: `p57a/abs3/satz2` (Facharzt ‚ist beizuziehen‘ ist eine Pflicht, keine Programmaussage).

**13. Ergebnistypen.** Befunde 1, 5, 6, 7. `besuchVerwehrbar58`, `bewaehrungshilfeBeimAufschub52`, `dem46Grunde` antworten außerhalb der Regel richtig `offen`. `bisherigeBestimmungenFuerRechtsmittel62` und `tilgungNeu62` folgern mit `Bool` aus dem Umkehrschluss zum Stichtag; hier unschädlich. Kein Tag vor 2000 liefert eine falsche Zahl.

**14. @key.** Die Zuordnung ist vollständig; an den Schlüsseln wird gerechnet, mit den in Befund 9 genannten Durchreich-Funktionen.

**15. Rechtsprechung.**

| Stelle | Nummer | passt |
|---|---|---|
| § 42 | OGH RS0087061 (13Os95/89) | ja |
| § 42 | OGH RS0087062 (14Os158/94) | ja |
| § 42 | OGH 13Os94/12s | ja |
| § 46 | OLG Wien 21Bs282/26p | ja |
| § 46 | OGH 13Os87/05a | ja |
| § 46 | OGH RS0087064 | nein (Befund 13) |
| § 46 | OGH RS0086995 (11Os84/88), ‚nicht eingeordnet‘ | ja |
| § 45 | OLG Wien 21Bs255/26t, 21Bs252/26a | ja |
| § 45 | OLG Graz 10Bs28/26g, OGH 12Os165/09w | nicht geprüft |
| § 46a | OLG Wien 21Bs282/26p | ja; Gegenstimme des OGH fehlt (Befund 10) |
| § 52 | OLG Linz 9Bs188/25y | ja |
| § 52 | OLG Graz 8Bs64/26m | ja |
| § 52 | OLG Innsbruck 7Bs218/25d | mit Einschränkung (Befund 12) |

Eine spätere Gegenentscheidung zu 21Bs282/26p habe ich in der Suche nach ‚§ 46a JGG‘ nicht gesehen.

**16. Widersprüche und geänderte Ergebnisse.** In `JGG/Geltung` gegen `main` nur Ergänzungen; bestehende Zweige von `nennt46a` unverändert. Zu StPO § 388 siehe Befund 2; zu KJHG nichts gefunden (nicht systematisch gesucht).

## Wortvergleich (eigene Tabelle)

| Funktionen | Stelle | Ergebnis |
|---|---|---|
| `bewaehrungshelferRecht40` | § 40 | stimmt |
| `abwesenheitAnordenbar41`, `vernehmungNachRueckkehr41`, `nichtigkeit41`, `mitteilung41` | § 41 | stimmt |
| `oeffentlichkeitAuszuschliessen42`, `darfBeiwohnen42` | § 42 | stimmt (Alter: Frage 7) |
| `erhebungenBeauftragen43`, `erhebungenUnterbleiben43`, `anklageEinbringbar43`, `hauptverhandlungZulaessig43`, `absehenVonVerlesung43`, `verwertbarOhneVerlesung43`, `verlesungInAbwesenheit43` | § 43 | stimmt |
| `alsZeugeVernehmen47` | § 47 Abs 2 | stimmt |
| `betrauung48` | § 48 | Abweichung bei Z 2 (Befund 3) |
| `jugendgerichtshilfeKraftGesetzes49`, `haeftlingsbetreuung49` | § 49 Abs 1 | stimmt |
| `ladenUndKontakt50`, `duldungspflicht50`, `zwangsmittel50`, `pflicht50` | § 50 Abs 1, 2 | stimmt |
| `uebermittlung50`, `verschwiegen50` | § 50 Abs 3 | Gericht und Staatsanwaltschaft fehlen (Befund 6) |
| `privatanklageUnzulaessig44`, `verfolgungspflicht44`, `rechtAusgeschlossen44` | § 44 | stimmt |
| `uneinbringlich45`, `pauschalbeitragAbsehen45`, `kostenBemessung45` | § 45 | stimmt |
| `bundUebernimmt46`, `hoehe46`, `zustaendig46`, `dem46Grunde` | § 46 | stimmt |
| `jugendgericht46a`, `weitere46a`, `anwendbar46a`, `vertrauenspersonBeiziehen46a`, `informationVersaeumt46a`, `aufschub46a` | § 46a | stimmt |
| `aufschubZurAusbildung52`, `bewaehrungshilfeBeimAufschub52` | § 52 | stimmt |
| `jugendvollzug`, `unterrichtsbefreiung55`, `trennung55`, `besondereAbteilungGeboten55`, `unterstellbar55`, `verbleiben55`, `entscheidetUnterstellung55`, `antragMoeglich55`, `anstaltsleiterHoeren55`, `entscheidetVerbleib55` | § 55 | stimmt |
| `anstalt56` | § 56 Abs 1 | Befunde 1 und 5 |
| `bestimmtAnstalt56`, `entlassungsvollzugImGefangenenhaus56` | § 56 | stimmt |
| `allgemeineAnstaltWeiblich56` | § 56 Abs 2 | Personenkreis fehlt (Befund 5) |
| `entwoehnungsOrtZulaessig57`, `gesonderterBereichZulaessig57a`, `gemeinsamZulaessig57a` | §§ 57, 57a | Inhalt stimmt, Personenkreis fehlt (Befund 5) |
| `bestimmtUnterbringungsanstalt57` | §§ 57, 57a | stimmt |
| `zivilkleidung58`, `begleitungDurchBeamtinnen58`, `aufenthaltImFreien58`, `arbeitZulaessig58`, `pausenGenuegen58`, `unterricht58`, `arbeitszeitMitUnterricht58`, `paketZulaessig58`, `paketausschlussMoeglich58`, `besuchVerwehrbar58`, `gespraecheGenuegen58`, `hausarrestZulaessig58` | § 58 | stimmt |
| `naheAnstalt58` | § 58 Abs 7 Satz 2 | stimmt (Befund 8) |
| `abweichungAnzuordnen59`, `kostenbeitragOhneArbeit60` | §§ 59, 60 | stimmt |
| `wirksamAb` | §§ 62, 63 | stimmt (Befund 7) |
| `urteil62`, `urteil93_2007`, `urteil109_2007`, `bisherigeBestimmungenFuerRechtsmittel62`, `tilgungNeu62`, `neuerParagraph27Z2`, `fallkonferenzBis2023`, `bedingtZuEntlassen63`, `beschlussWirkungslos63`, `gericht64` | §§ 62 bis 64, Art 6, 7 | stimmt |
| `gericht25` | § 63 Abs 7 | stimmt (Befund 17) |
| `urteil19_2001` | Art 4 Abs 2 (2001) | Befund 4 |
| `weiterfuehrend2003`, `auchNachBeendigung2003`, `schriftsatzGiltAlsAngebracht2003`, `vollzugsgericht2003`, `neuDurchfuehren2003`, `paragraph29Neu2003` | Art 3 | stimmt |
| `neueHaftdauer1993`, `alterVerlaengerungsbeschlussWirksam` | Art 4 (1993) | stimmt (Befund 9) |
| `inkraft19_2001JGG`, `bisherigesGericht2001`, `auchNachEnde2001`, `paragraph28Anwendbar2001` | Art 4 (2001) | stimmt |

## Werkzeuge

* `stellen --streng` (sieben Module): 118/118 Absätze, 200/200 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise` (sieben Module, `Geltung`, Fragen): 0 Fehler, 0 Hinweise.
* `zitate_gate`: Exit 1 nur wegen `OeZG/Offenhaltezeiten.lean` (10 Zitate); im Zweig unverändert.
* `kernlogik`: 0 harte Verstöße, 2 Warnungen (nicht aus diesem Paket).
* `doppelte-saetze`, `spannung-namen`: ohne Ausgabe (die zweite prüft nur `###`-Einträge, die es hier nicht gibt).
* Mutation: nicht gelaufen (Auftrag). Die Zahlen im Paketbericht sind ungeprüft.
* Grenztests: ausreichend; zwei schreiben Fehler fest (Befunde 1 und 3).
* Paketbericht: Gesetzeswortlaut steht in „…“, kein »…« gefunden; auch in den Modulen nicht.

## Satz für Satz

§§ 40, 41, 42, 43, 44, 45, 47, 49, 51, 52, 53, 54, 55, 59, 60, 61, 64, 65, 66, Art 3, Art 6, Art 7: in Ordnung (Prosa siehe Befunde). § 46: Befund 13. § 46a: 10, 11. § 48: 3. § 50: 6. § 56: 1, 5. §§ 57, 57a: 5. § 58: 8, 15. § 62: in Ordnung. § 63: 7, 17. Art 4 (1993): 9. Art 4 (2001): 4.

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Nichts gebaut; Ergebnisse der Funktionen aus Code und vorhandenen Sätzen von Hand abgelesen.
* Die Grenze von höchstens 25 zusätzlichen Abrufen habe ich überschritten (rund 35: Entscheidungen, Suchen, frühere Fassungen, BGBl, Parlamentsmaterialien).
* Literatur; OLG Graz 10Bs28/26g; OGH 12Os165/09w; die übrigen Treffer zu ‚§ 46a JGG‘ und ‚§ 52 JGG‘ nur teilweise; VwGH, VfGH, BVwG, LVwG nicht eigens.
* `site/build.py`, Linkprüfung.

## Zahl je Klasse

Klasse 1: 4. Klasse 2: 3. Klasse 3: 2. Klasse 4: 8.

1. Kl. 1: `anstalt56` verneint die allgemeine Anstalt, wo sie zulässig ist.
2. Kl. 1: Kostenfrage nennt den Diversionsbeitrag (§ 388 StPO) bei einer Verurteilung.
3. Kl. 1: § 48 Z 2 wird für jedes Alter bejaht.
4. Kl. 1: Art 4 (2001) Abs 2 ohne die früher in Kraft getretenen Bestimmungen.
5. Kl. 2: §§ 56, 57, 57a ohne Personenkreis.
6. Kl. 2: § 50 Abs 3 Verschwiegenheit auch gegenüber Gericht und Staatsanwaltschaft.
7. Kl. 2: § 63 Abs 20 Satz 1 `none`, obwohl der Tag feststeht.
8. Kl. 3: `naheAnstalt58` doppelter Parameter.
9. Kl. 3: toter Parameter, Durchreich-Funktionen.
10. Kl. 4: OGH 12Os108/22g fehlt bei § 46a.
11. Kl. 4: Spannungen ohne Form und ‚Art‘.
12. Kl. 4: § 52: 7Bs58/26t fehlt, Innsbruck ohne Tatalter.
13. Kl. 4: RS0087064 falsch eingeordnet.
14. Kl. 4: Fehlerseite: Materialien nachtragen, Issue fehlt.
15. Kl. 4: StVG-Hausarrest vor 1. 11. 2026 vier Wochen.
16. Kl. 4: Fragen: Vorsatz; RS ohne Geschäftszahl.
17. Kl. 4: `gericht25` Doc-Text gegen `none`.

**Urteil: nach kleinem Fix.** Keine Rechtsauskunft. Siehe README.

## Erledigung

Alle Befunde am Normtext bzw. an den Entscheidungstexten geprüft; keiner war unbegründet.

1. `anstalt56`: Pflicht und Zulässigkeit getrennt (`allgemeineMoeglich : Wertung`: zulässig ohne Pflicht oder mit 18 beim Antritt); Beispiele 17 mit genau sechs Monaten, mit sechs Monaten und einem Tag, 18 beim Antritt.
2. Kostenfrage: Verurteilung nur nach § 45 Abs 1, Diversion (§ 388 StPO, § 45 Abs 2) als eigener Fall; Doc-Text von `pauschalbeitragAbsehen45` ergänzt.
3. `betrauung48`: Z 2 nur bei einer Tat unter 18 (Jugendstrafsache), auch wenn der Beschuldigte inzwischen älter ist. Alle Funktionen des Pakets gegen die Aufzählung des § 46a Abs 2 geprüft; sonst keine Abweichung (`jugendOderJunge` liest `nennt46a`; § 41, § 43 Abs 1b und 2, § 44, § 52, § 55 nutzen es nicht).
4. `urteil19_2001` rechnet mit dem Inkrafttretenstag der Bestimmung (`inkraft19_2001JGG kundmachung frueh`).
5. Personenkreis: `anstalt56` (Jugendliche beim Antritt, Unterstellte nach § 55 Abs 6, wegen einer Jugendstraftat Verurteilte, weil Satz 2 den 18-Jährigen beim Antritt nennt), `allgemeineAnstaltWeiblich56` (Jugendliche, Unterstellte), §§ 57, 57a nur Jugendliche (§ 55 Abs 2 bis 6 gilt dort nur für die Trennung). § 56 Abs 3 erfasste Unterstellte schon.
6. `Empfaenger50` um `berichtsgericht` und `berichtsstaatsanwaltschaft` (§ 47 Abs 2) erweitert: Übermittlung `ja`, keine Verschwiegenheit.
7. § 63 Abs 20 Satz 1: 25. Juli 2025 (Kundmachung laut RIS 24. Juli 2025). `none` heißt nur noch ‚tritt nicht in Kraft‘.
8. `naheAnstalt58`: ein Parameter für die Dauer (`strafzeit`), dazu `antritt`, um sie in Tage umzurechnen.
9. `neueHaftdauer1993` ohne toten Parameter. Die Durchreich-Funktionen `abwesenheitAnordenbar41`, `mitteilung41`, `verlesungInAbwesenheit43`, `uneinbringlich45`, `pauschalbeitragAbsehen45`, `paketausschlussMoeglich58`, `gesonderterBereichZulaessig57a`, `duldungspflicht50` prüfen je ein Merkmal des Textes und bleiben (ebenso `verwertbarOhneVerlesung43`); keine durch `@nicht-modelliert` ersetzt. Begründung bei `p43/abs1a/satz2` angepasst. `p57a/abs3/satz2` ist jetzt `facharztBeizuziehen57a`.
10. bis 12. OGH 12Os108/22g und OLG Linz 7Bs58/26t nachgetragen; § 46a und § 52 als Spannungen mit ‚Art: Gerichte‘; übrige Aufzählungen aller sieben Module unter dem Einleitungssatz; Innsbruck mit Einschränkung. 15Os21/22k und 12Os25/12m entscheiden die Altersfrage nicht. Das Modell bleibt offen.
13. RS0087064 nach dem Text eingeordnet (begrenzt die Höhe, nicht den Grund).
14. ErläutRV 625 BlgNR XXVIII. GP (‚Zu Z 2‘) wiederholen ‚§§ 43, 48 Z 2‘; in einem Satz auf der Fehlerseite, weiter ohne Issue.
15. StVG-Spalte mit Stichtag: Hausarrest bis 31. Oktober 2026 vier, seit 1. November 2026 zwei Wochen. Im Paket außerdem: § 6 Abs 1 Z 2 StVG bis 31. Oktober 2026 ein, seit 1. November 2026 zwei Jahre (Liste bei § 52). §§ 43, 91, 93, 125 StVG gleich geblieben.
16. Fragen: Vorsatz bei Sachbeschädigung; RS0087061 mit OGH 13Os95/89.
17. Doc-Text `gericht25` nennt `none`.

Nicht erreichte Punkte: OLG Graz 10Bs28/26g und OGH 12Os165/09w gelesen; beide nennen § 45 nur als Hinweis, wie im Modulkopf angegeben.

Keine veröffentlichten Ergebnisse geändert (alle betroffenen Funktionen sind neu in diesem Zweig), daher keine Zeile in CORRECTIONS.md.

**Mutation** (`-j 1`, die geänderten und neuen Definitionen in `Jugendstrafvollzug`, `Jugendgerichtshilfe`, `Uebergang`): 128 Mutanten, 103 gültig, 99 getötet, 4 überlebt, alle gleichwertig: drei verschieben in `betrauung48` die Grenze 14 (unter 21 liefert der andere Zweig ebenfalls `ja`), einer vertauscht die Argumente von `Wertung.und`. `gesonderterBereichZulaessig57a` hat keinen gültigen Mutanten.

**Offen:** § 56 Abs 1 bei deutlich älteren wegen einer Jugendstraftat Verurteilten (das Zusammenspiel mit der Altersgrenze 27 des § 55 Abs 3 ist nicht gerechnet). Kein Gate, kein Vollbau, `site/build.py` nicht ausgeführt.

## Gate

Volles Gate am 24. Dezember 2026 auf `a8b4d051e`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
