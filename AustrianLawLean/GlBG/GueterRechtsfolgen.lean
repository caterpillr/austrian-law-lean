import AustrianLawLean.GlBG.Guetter
import AustrianLawLean.GlBG.Rechtsfolgen
import AustrianLawLean.GlBG.Fristen
import AustrianLawLean.GlBG.Stellenausschreibung

/-!
# Gleichbehandlung bei Gütern und Dienstleistungen: Belästigung, Inserieren von Wohnraum, Rechtsfolgen, Beweislast, Klagsverband (§§ 35 bis 38, 61, 62 GlBG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Gleichbehandlungsgesetz (GlBG, Gesetzesnummer 20003395): § 35 (`NOR40126096`, in Kraft seit 1. 3. 2011), § 36 (`NOR40126097`, seit 1. 3. 2011),
§ 37 (`NOR40151396`, seit 1. 1. 2014), § 38 (`NOR40151385`, seit 1. 8. 2013), § 61 (`NOR40052941`, seit 1. 7. 2004), § 62 (`NOR40151389`, seit 1. 8. 2013). Eine künftige Fassung ist nicht kundgemacht
(Abfrage mit `--datum 2027-06-01` ergibt dieselben Dokumentnummern). Der Geltungsbereich, das Gebot und die Ausnahmen (§§ 30 bis 34) stehen in `GlBG.Guetter`; die Rechenbausteine des Arbeitslebens
(Beträge, Beweislast, Fristen, Strafen) sind aus `GlBG.Rechtsfolgen`, `GlBG.Fristen` und `GlBG.Stellenausschreibung` übernommen, nicht gedoppelt.

Zitate:
* **§ 35 GlBG:** „(1) Unerwünschte, unangebrachte oder anstößige Verhaltensweisen, die im Zusammenhang mit einem der Gründe nach § 31 oder der sexuellen Sphäre stehen, und bezwecken oder bewirken, 1. dass die Würde der betroffenen Person verletzt wird und 2. ein einschüchterndes, feindseliges, entwürdigendes, beleidigendes oder demütigendes Umfeld für die betroffene Person geschaffen wird, gelten als Diskriminierung. (2) Eine Diskriminierung liegt auch vor 1. bei Anweisung zur Belästigung oder sexuellen Belästigung oder 2. wenn die Zurückweisung oder Duldung einer Belästigung oder sexuellen Belästigung durch die belästigte Person zur Grundlage einer diese Person berührenden Entscheidung gemacht wird. (3) Eine Diskriminierung liegt auch vor, wenn eine Person auf Grund ihres Naheverhältnisses zu einer Person wegen deren Geschlechts oder wegen deren ethnischer Zugehörigkeit belästigt oder sexuell belästigt wird.“
* **§ 36 GlBG:** „Niemand darf Wohnraum in diskriminierender Weise inserieren oder durch Dritte inserieren lassen. Eine Diskriminierung liegt nicht vor, wenn die Anforderung an das betreffende Merkmal durch ein legitimes Ziel gerechtfertigt ist und die Mittel zur Erreichung dieses Ziels angemessen und erforderlich sind. Eine Diskriminierung liegt insbesondere dann nicht vor, wenn durch die Bereitstellung von Wohnraum ein besonderes Nahe- oder Vertrauensverhältnis der Parteien oder ihrer Angehörigen begründet wird.“
* **§ 37 GlBG:** „(1) Wer Wohnraum entgegen den Bestimmungen des § 36 in diskriminierender Weise inseriert, ist auf Antrag eines/einer Interessenten/Interessentin, des/der Anwalts/Anwältin für die Gleichbehandlung ohne Unterschied des Geschlechts oder der ethnischen Zugehörigkeit in sonstigen Bereichen oder des/der Regionalanwaltes/Regionalanwältin beim ersten Verstoß von der Bezirksverwaltungsbehörde zu ermahnen und bei weiteren Verstößen mit Geldstrafe bis 360 Euro zu bestrafen. (2) In einem auf Antrag des/der Anwalts/Anwältin für die Gleichbehandlung ohne Unterschied des Geschlechts oder der ethnischen Zugehörigkeit in sonstigen Bereichen oder des/der Regionalanwaltes/Regionalanwältin eingeleiteten Verwaltungsstrafverfahren wegen Verletzung des § 36 ist dieser/diese Anwalt/Anwältin oder dieser/diese Regionalanwalt/Regionalanwältin Partei. Diesem/dieser Anwalt/Anwältin oder diesem/dieser Regionalanwalt/Regionalanwältin steht das Recht auf Beschwerde gegen Bescheide und Einspruch gegen Strafverfügungen zu.“
* **§ 38 Abs 1 bis 3 GlBG:** „(1) Bei Verletzung des Gleichbehandlungsgebotes des § 31 hat die betroffene Person Anspruch auf Ersatz des Vermögensschadens und eine Entschädigung für die erlittene persönliche Beeinträchtigung. (2) Bei einer Belästigung oder sexuellen Belästigung nach § 35 hat die betroffene Person gegenüber dem/der Belästiger/in Anspruch auf Ersatz des erlittenen Schadens. Soweit der Nachteil nicht nur in einer Vermögenseinbuße besteht, hat die betroffene Person zum Ausgleich der erlittenen persönlichen Beeinträchtigung Anspruch auf angemessenen, mindestens jedoch auf 1 000 Euro Schadenersatz. (3) Insoweit sich im Streitfall die betroffene Person auf einen Diskriminierungstatbestand im Sinne der §§ 31 oder 35 beruft, hat er/sie diesen glaubhaft zu machen. Dem/der Beklagten obliegt es bei Berufung auf § 31 zu beweisen, dass es bei Abwägung aller Umstände wahrscheinlicher ist, dass ein anderes vom/von der Beklagten glaubhaft gemachtes Motiv für die unterschiedliche Behandlung ausschlaggebend war oder ein Rechtfertigungsgrund im Sinne des § 32 Abs. 2 oder des § 33 vorliegt. Bei Berufung auf § 35 obliegt es dem/der Beklagten zu beweisen, dass es bei Abwägung aller Umstände wahrscheinlicher ist, dass die vom/von der Beklagten glaubhaft gemachten Tatsachen der Wahrheit entsprechen.“
* **§ 38 Abs 4 bis 7 GlBG:** „(4) Die Einbringung eines Antrages auf Prüfung der Verletzung des Gleichbehandlungsgebotes oder ein amtswegiges Tätigwerden der Kommission zur Prüfung der Verletzung des Gleichbehandlungsgebotes bewirken die Hemmung der Fristen zur gerichtlichen Geltendmachung. (5) Wird dem/der von der Diskriminierung Betroffenen nachweislich 1. ein Prüfungsergebnis der Kommission im Einzelfall oder 2. ein Schreiben der Geschäftsführung der Kommission, aus dem hervorgeht, dass die Voraussetzungen für die Prüfung einer Verletzung des Gleichbehandlungsgebotes im Einzelfall nicht bzw. nicht mehr vorliegen, zugestellt, beendet die Zustellung die Hemmung der Fristen zur gerichtlichen Geltendmachung. Nach der Zustellung steht dem/der Betroffenen zur Erhebung der Klage zumindest noch eine Frist von drei Monaten offen. War die ursprüngliche Frist kürzer, so steht dem/der Betroffenen nur diese offen. (6) Ansprüche nach Abs. 1 und 2, die auch auf den Diskriminierungsgrund der Behinderung gestützt werden, können nur nach vorheriger Durchführung eines Schlichtungsverfahrens beim Bundesamt für Soziales und Behindertenwesen gerichtlich geltend gemacht werden. Für die Geltendmachung dieser Ansprüche gelten die §§ 10 und 11 des Bundes-Behindertengleichstellungsgesetzes, BGBl. I Nr. 82/2005. (7) Die Höhe der Entschädigung für die erlittene persönliche Beeinträchtigung ist so zu bemessen, dass dadurch die Beeinträchtigung tatsächlich und wirksam ausgeglichen wird und die Entschädigung der erlittenen Beeinträchtigung angemessen ist sowie Diskriminierungen verhindert.“
* **§ 61 GlBG:** „In einem gerichtlichen Verfahren wegen Verletzung des Gleichbehandlungsgebotes hat sich das Gericht mit einem Gutachten oder einem Prüfungsergebnis der Gleichbehandlungskommission im Einzelfall zu befassen und ein davon abweichendes Urteil zu begründen.“
* **§ 62 GlBG:** „Der Klagsverband zur Durchsetzung der Rechte von Diskriminierungsopfern kann, wenn es ein/e Betroffene/r verlangt, einem Rechtsstreit zur Durchsetzung von Ansprüchen nach diesem Bundesgesetz als Nebenintervenient (§§ 17 bis 19 ZPO) beitreten.“
* **§ 1489 ABGB** (`NOR12019236`; nur für die Lesart der Klagefrist, siehe unten): „Jede Entschädigungsklage ist in drei Jahren von der Zeit an verjährt, zu welcher der Schade und die Person des Beschädigers dem Beschädigten bekannt wurde, der Schade mag durch Übertretung einer Vertragspflicht oder ohne Beziehung auf einen Vertrag verursacht worden sein. […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 11. 12. 2026: `ris.py judikatur "GlBG §n"` für die §§ 35, 36, 37, 38, 61, 62 (Justiz: 1, 0, 0, 1, 1, 0 Treffer; VfGH und VwGH zu §§ 36 und 38: 0 Treffer; Landesverwaltungsgerichte zu § 36: 3 Treffer). Gelesen sind alle Treffer, dazu der Entscheidungstext 36R45/22t des LG für ZRS Wien:

* **OGH RS0124660** (ECLI:AT:OGH0002:2009:RS0124660, 8ObA11/09i; 9ObA87/15g; zu § 12 Abs 1, § 17, § 26 und § 35 laut Normenkette des RIS): „In dem in § 12 Abs 1 Z 2 GlBG vorgesehenen Betrag von 500 EUR kann auch eine gewisse Orientierung für die Bewertung der Rechtsgutbeeinträchtigung in Fällen gesehen werden, in denen es „nur“ um die „persönliche Beeinträchtigung“ geht und diese nur in der Beeinträchtigung des Rechts liegt, sich diskriminierungsfrei zu bewerben.“ Der Rechtssatz betrifft die Bewerbung im Arbeitsleben; die Übertragung auf den III. Teil ist eine **Analogie** (siehe Spannungen).
* **OGH RS0134383** (ECLI:AT:OGH0002:2023:RS0134383, 8ObA32/23y, 24. 5. 2023; zu § 61 GlBG, § 530 Abs 1 Z 7 ZPO und § 20 B-GBG): „Bei einem der Gerichtsentscheidung nachfolgenden, von ihr abweichenden „Gutachten“ der (Bundes-)Gleichbehandlungskommission handelt es sich nicht um ein „Beweismittel“ im Sinne des § 530 Abs 1 Z 7 ZPO.“ Der Wortlaut des § 530 ZPO ist hier nicht gelesen; das Modell verwendet nur den Satz des Rechtssatzes (`nachfolgendesGutachten`).
* **LVwG Vorarlberg LVwG-1-388/R4-2014** und **LVwG Wien VGW-001/010/12949/2015** (Wohnungsinserate „bevorzugt an Inländer“ bzw. „an österreichischen Staatsbürgern“): Ermahnung nach § 37 Abs 1 beim ersten Verstoß; Wortlaut der Entscheidungen im Kopf von `GlBG.Guetter`. Beide Entscheidungen stammen von Instanzgerichten und binden nicht; es sind keine Zahlen über die Ermahnung hinaus entschieden.
* **LG für ZRS Wien als Berufungsgericht, 36R45/22t** (30. 8. 2022; Rechtssatz RWZ0000227 zu § 31 Abs 1 und § 38 Abs 1, der Rechtssatz sagt nur, die Preisgestaltung nach dem Hauptwohnsitz widerspreche dem Gleichbehandlungsgebot): Im Entscheidungstext (nicht im Rechtssatz) hält das Gericht Ansprüche nach § 38 GlBG nicht für höchstpersönlich; sie sind abtretbar („Dies trifft auf die Ansprüche nach § 38 GlBG nicht zu“). Das Gericht bestätigte das Urteil der ersten Instanz, das 1 875 Euro samt dem geltend gemachten immateriellen Schaden zusprach; die Summe entspricht (eigene Rechnung nach den Feststellungen: fünf Kartenkäufe) 75 Euro Preisdifferenz und 300 Euro Entschädigung je Kauf. Die späteren Entscheidungen 36R238/23a (5. 12. 2024) und 34R217/23y (18. 3. 2025) sprachen die 300 Euro je Kauf nicht zu: 34R217/23y verneint eine Verletzung des Gleichbehandlungsgebots wegen der ethnischen Zugehörigkeit und fügt hinzu, ein „ideeller, in Geld nicht messbarer Schaden“ werde „im Allgemeinen nur in den vom Gesetz angeführten Fällen zugesprochen (RS0022544)“; dort hält das Gericht den abgetretenen Anspruch (Kondiktion) zudem für „kein höchstpersönlicher“. Instanzgerichte, nicht bindend, deshalb **kein Praxisfall** (AGENTS.md 4.12); die Entscheidungen widersprechen einander (siehe `GlBG.Guetter`, Spannung zum Hauptwohnsitz).

**Zum Praxisfall:** Für den III. Teil gibt es im RIS keinen Rechtssatz eines Höchstgerichts mit einer Zahl. Der einzige OGH-Rechtssatz mit einer Zahl (RS0124660, 500 Euro) steht zu § 12 Abs 1 Z 2 und ist im Modul `GlBG.Rechtsfolgen` verwendet; RS0134383 (§ 61) nennt keine Zahl; VfGH und VwGH haben zu §§ 31 bis 38 nichts im RIS (0 Treffer). Ein Praxisfall nur aus Landesverwaltungsgerichten oder einem Landesgericht widerspräche der Regel, dass Praxisfälle sich auf bindende Quellen stützen. Deshalb gibt es zu diesem Lauf keinen Praxisfall.

## Spannungen

### § 38 Abs 1 GlBG nennt keinen Betrag für die Entschädigung; der OGH nimmt für die Bewerbung die 500 Euro des Arbeitslebens als Orientierung
**Art:** Analogie

**Wortlaut:** § 38 Abs 1 GlBG: „Bei Verletzung des Gleichbehandlungsgebotes des § 31 hat die betroffene Person Anspruch auf Ersatz des Vermögensschadens und eine Entschädigung für die erlittene persönliche Beeinträchtigung.“ Abs 7: Die Entschädigung ist so zu bemessen, „dass dadurch die Beeinträchtigung tatsächlich und wirksam ausgeglichen wird und die Entschädigung der erlittenen Beeinträchtigung angemessen ist sowie Diskriminierungen verhindert“ (`NOR40151385`). Einen Mindest- oder Höchstbetrag nennt nur Abs 2 (Belästigung, mindestens 1 000 Euro).

**Rechtsprechung:** OGH RS0124660 (8ObA11/09i): „In dem in § 12 Abs 1 Z 2 GlBG vorgesehenen Betrag von 500 EUR kann auch eine gewisse Orientierung für die Bewertung der Rechtsgutbeeinträchtigung in Fällen gesehen werden, in denen es „nur“ um die „persönliche Beeinträchtigung“ geht […]“. Der Rechtssatz spricht von der Bewerbung im Arbeitsleben; das RIS führt in der Normenkette auch § 35 GlBG, der Text nennt ihn nicht. Zum III. Teil gibt es nur Instanzgerichte: Das LG für ZRS Wien sprach 2022 (36R45/22t) 300 Euro je Kartenkauf als Entschädigung zu (nach der Summe der Klage, eigene Rechnung), verneinte den Anspruch 2024 und 2025 (36R238/23a, 34R217/23y), jeweils zur Preisgestaltung nach dem Hauptwohnsitz; nichts davon trägt einen Rahmen.

**Modell:** Der Rahmen des Abs 1 ist `Rahmen.nichtBeziffert` (`abs1_ohne_betrag`): Das Gesetz nennt keinen Betrag, der Modellbetrag ist nicht „null“. Die 500 Euro stehen getrennt als Anhaltspunkt der Rechtsprechung (`anhaltspunktPersoenlicheBeeintraechtigungCent`), nicht als Rahmen; die Übertragung auf den III. Teil ist eine Analogie des Modells.

### Verschiebt sich das Ende einer Klagefrist (Lesart des III. Teils) nach § 903 ABGB (mit Samstag und Karfreitag), nach § 126 ZPO oder gar nicht?
**Art:** Gerichte

**Wortlaut:** § 903 Satz 3 ABGB: „Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“ (`NOR12018627`); § 38 GlBG nennt keine Verschiebung (und keine Frist).

**Rechtsprechung:** OGH RS0017546 („§ 903 Satz 3 ABGB gilt nur für rechtsgeschäftliche Fristen oder Termine, nicht aber für Verjährungsfristen und Klagsausschlußfristen.“) gegen RS0017550 („Die Bestimmung des § 903 letzter Satz ABGB ist ausdehnend auch auf Verjährungsfristen anzuwenden (abweichend von 3 Ob 348/58)“); dazu RS0058980 (das Fristenablauf-Hemmungsgesetz, heute aufgehoben, galt auch für materiellrechtliche Fristen). Ob die Lesart-Frist des III. Teils (drei Jahre) eine Verjährungsfrist ist und welche Linie auf sie passt, hat der OGH nach den gelesenen Rechtssätzen nicht entschieden. Dieselbe Darstellung wie in `GlBG.Fristen`.

**Modell:** Wie dort ein Parameter `Fristen.Verschiebung` (`abgb903` nur nach dem Wortlaut des § 903, `zpo126` nach § 126 Abs 2 ZPO); die dritte Rechnung (Art 5 des Fristenübereinkommens; das Fristenablauf-Hemmungsgesetz ist seit 2012 aufgehoben) ist nicht modelliert. Die Beispiele in diesem Modul liegen an Werktagen, die Frage stellt sich dort nicht.

## Befunde

* **Bei Belästigung mindestens 1 000 Euro, aber nur gegen den Belästiger (`guetter_belaestigung_grenzen`, `abs2_nur_gegen_belaestiger`):** Soweit der Nachteil nicht nur in einer Vermögenseinbuße besteht, gebühren angemessen, mindestens 1 000 Euro; 999,99 Euro sind zu wenig. Anders als im Arbeitsleben (§ 12 Abs 11 GlBG: auch der Arbeitgeber bei unterlassener Abhilfe) nennt § 38 Abs 2 nur den Belästiger als Schuldner; eine Haftung des Anbieters ist im Wortlaut nicht geregelt (`haftung_anbieter_nicht_geregelt`).
* **Bei Verletzung des Gebots (Abs 1) gibt es keinen Betrag (`abs1_ohne_betrag`):** Ersatz des Vermögensschadens und Entschädigung ohne Mindest- und Höchstbetrag; die Entschädigung ist nach Abs 7 wirksam, angemessen und abschreckend zu bemessen. Ein Rahmen ohne Zahl entscheidet nie über einen verlangten Betrag.
* **Der III. Teil nennt keine Klagefrist (`ohne_frist_offen`):** Weder § 38 noch ein anderer Paragraph des Teils nennt eine Frist zur gerichtlichen Geltendmachung, obwohl Abs 4 und 5 von „den Fristen“ und „der ursprünglichen Frist“ sprechen. Das Modell sagt deshalb für den Wortlaut „offen“ (`Klagefrist.imGesetzNichtGenannt`). Die **Lesart** `Klagefrist.allgemeineVerjaehrung` rechnet nach § 1489 ABGB drei Jahre ab Kenntnis von Schaden und Schädiger (`grenzen_lesart_drei_jahre`); eine Entscheidung dazu wurde nicht gefunden (RS0128508 betrifft nur §§ 15 und 29 GlBG: deren Klagefristen verdrängen „die allgemeinen Verjährungsvorschriften des ABGB“; was gilt, wenn ein Teil keine Frist nennt, sagt der Rechtssatz nicht). Hemmung und Mindestfrist rechnen wie im Arbeitsleben (`hemmung_wie_arbeitsleben`); die Hemmung beginnt auch durch ein amtswegiges Tätigwerden der Kommission (§ 38 Abs 4), der Tag steht dann für den Antragstag. Die dreißigjährige Frist des § 1489 Satz 2 ABGB (unbekannter Schaden oder Schädiger, schwere Vorsatztaten) ist nicht modelliert.
* **Die Beweislast ist die des Arbeitslebens, nur ohne „unverzichtbares Geschlecht“ (`guetter_beweislast_ausgaenge`, `unverzichtbares_geschlecht_kein_gegenbeweis`):** Glaubhaft machen genügt; der Beklagte muss ein anderes, wahrscheinlicheres Motiv oder einen Rechtfertigungsgrund (§ 32 Abs 2, § 33) beweisen; bei Belästigung, dass seine glaubhaft gemachten Tatsachen wahrscheinlicher wahr sind. Gelingt keiner der beiden Beweise, ist die Diskriminierung festgestellt (vorausgesetzt, die betroffene Person hat sie glaubhaft gemacht); eine offene Wertung ergibt nie „festgestellt“. Im Gegenbeweis nennt § 38 Abs 3 nur § 32 Abs 2 und § 33; die Ausnahmen der §§ 31 Abs 4 und 34 prüft das Modell im Tatbestand (`Guetter.pruefe`), nicht als Gegenbeweis.
* **Inserieren: beim ersten Verstoß Ermahnung, danach bis 360 Euro, nur auf Antrag (`inserat_ausgaenge`, `geldstrafe_grenzen_inserat`):** Antragsberechtigt sind Interessenten, die Gleichbehandlungsanwaltschaft und die Regionalanwaltschaft; ohne Antrag keine Strafe. Das Inserat ist nur dann ein Verstoß, wenn die Diskriminierung feststeht und weder das legitime Ziel (§ 36 Satz 2) noch ein Nahe- oder Vertrauensverhältnis (Satz 3) greift (`inserat_verstoss_voraussetzungen`).
* **Das Gericht muss sich mit dem Prüfungsergebnis der Kommission befassen (`begruendungspflicht_ausgaenge`):** Liegt ein Gutachten oder Prüfungsergebnis vor, muss das Gericht sich damit befassen; weicht das Urteil ab, muss es das begründen. Ein späteres abweichendes Gutachten ist nach RS0134383 kein Beweismittel für eine Wiederaufnahme nach § 530 Abs 1 Z 7 ZPO (`nachfolgendes_gutachten_kein_beweismittel`).
* **Der Klagsverband kann nur auf Verlangen der betroffenen Person beitreten (`klagsverband_nur_auf_verlangen`).**

**Annahmen:** Alle Wertungen sind Eingaben des Aufrufers (Voreinstellung offen). Die Belästigung nach § 35 Abs 2 Z 2 (Zurückweisung oder Duldung als Entscheidungsgrundlage) setzt nach dem Wortlaut eine „Belästigung oder sexuelle Belästigung“ voraus; das Modell verlangt dafür ein passendes Verhalten und Unerwünschtheit, nicht auch Würdeverletzung und Umfeld (**Lesart**, keine Entscheidung gelesen). Dass die Entschädigung bei Belästigung die Mindestsumme 1 000 Euro übersteigt, wenn der angemessene Betrag höher ist, ist die Rechenregel `Rechtsfolgen.entschaedigungBelaestigung` (das Größere aus angemessenem Betrag und 1 000 Euro).

## Nicht modelliert

* Die Höhe der Entschädigung nach Abs 1 und 7 im Einzelnen (Wertung des Gerichts), das Verfahren vor der Gleichbehandlungskommission und das Schlichtungsverfahren nach den §§ 10 und 11 des Bundes-Behindertengleichstellungsgesetzes (AP 187, nicht gelesen), der Anspruch auf Ersatz des Vermögensschadens im Einzelnen, die Abtretbarkeit der Ansprüche (LG für ZRS Wien, nicht bindend).
* § 39 (Benachteiligungsverbot), § 40 (Förderungsmaßnahmen), die §§ 40a bis 40c (Grundsätze für die Länder), das Verwaltungsstrafverfahren nach § 37 Abs 2 (Parteistellung der Anwaltschaft), die Verjährung der Verwaltungsstrafe (§ 31 VStG) und die Strafbemessung unter der Obergrenze.
* Die Nebenintervention im Einzelnen (§§ 17 bis 19 ZPO, nicht gelesen) und was das Gericht mit einem Gutachten der Kommission sonst tun darf; die Wiederaufnahme nach § 530 ZPO im Übrigen.
* Die Mehrfachdiskriminierung und die Abgrenzung zu den Ansprüchen nach dem Konsumentenschutzrecht und dem Strafrecht (§§ 115, 117 StGB).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GlBG.GueterRechtsfolgen

open Grundlagen.Wertung
open Tatbestaende (erstesProblem erstesProblem_none erstesProblem_some)
open Rechtsfolgen (Rahmen imRahmen)
open Beendigung (Frist)
open AVG.Fristen (Tag Kalender kalender2026 tagNr)

/-! ## Belästigung (§ 35) -/

/-- Wie belästigt wird: Abs 1 (selbst), Abs 2 Z 1 (Anweisung), Abs 2 Z 2 (Zurückweisung oder Duldung wird Grundlage einer Entscheidung), Abs 3 (Naheverhältnis). -/
inductive BelaestigungsForm where
  | selbst
  | anweisung
  | entscheidungsgrundlage
  | naheverhaeltnis
  deriving DecidableEq, Repr

/-- Die Stufen der Prüfung der Belästigung. -/
inductive BelaestigungsStufe where
  | verhalten
  | wuerde
  | unerwuenscht
  | umfeld
  | entscheidung
  deriving DecidableEq, Repr

/-- Warum keine Belästigung vorliegt (das heißt nicht „zulässig“). -/
inductive BelaestigungsKeinFall where
  /-- Das Verhalten steht nicht im Zusammenhang mit einem Grund nach § 31 oder der sexuellen Sphäre. -/
  | keinPassendesVerhalten
  /-- Die Würde wird weder verletzt noch ist das bezweckt. -/
  | keineWuerdeverletzung
  /-- Nicht unerwünscht, unangebracht oder anstößig. -/
  | nichtUnerwuenscht
  /-- Kein einschüchterndes, feindseliges, entwürdigendes, beleidigendes oder demütigendes Umfeld (und nicht bezweckt). -/
  | keinUmfeld
  /-- Zurückweisung oder Duldung ist nicht Grundlage einer Entscheidung. -/
  | keineEntscheidungsgrundlage
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Belästigung: `nichtErfasst` und `offen` heißen nie „zulässig“. -/
inductive BelaestigungsErgebnis where
  | nichtErfasst (grund : BelaestigungsKeinFall)
  | liegtVor (form : BelaestigungsForm)
  | offen (stufe : BelaestigungsStufe)
  deriving DecidableEq, Repr

/-- Ein Sachverhalt der Belästigung nach § 35. Alle Wertungen haben die Voreinstellung `offen`. Bei `BelaestigungsForm.anweisung` beschreiben die Felder das angewiesene Verhalten, bei `naheverhaeltnis`
    ist der Grund der der nahestehenden Person. -/
structure Belaestigungsfall where
  /-- Die Form. -/
  form : BelaestigungsForm
  /-- Verhalten im Zusammenhang mit einem Grund nach § 31 oder der sexuellen Sphäre (Wertung). -/
  verhalten : Wertung := .offen
  /-- Die Würde wird verletzt oder das wird bezweckt (Abs 1 Z 1) (Wertung). -/
  wuerde : Wertung := .offen
  /-- Unerwünscht, unangebracht oder anstößig (jede Variante genügt) (Wertung). -/
  unerwuenscht : Wertung := .offen
  /-- Einschüchterndes, feindseliges, entwürdigendes, beleidigendes oder demütigendes Umfeld wird geschaffen oder bezweckt (Abs 1 Z 2) (Wertung). -/
  umfeld : Wertung := .offen
  /-- Zurückweisung oder Duldung wird zur Grundlage einer die Person berührenden Entscheidung gemacht (Abs 2 Z 2) (Wertung). -/
  entscheidung : Wertung := .offen
  deriving DecidableEq, Repr

/-- Die Stufen: Bei Abs 1, Abs 2 Z 1 und Abs 3 Verhalten, Würde, Unerwünschtheit und Umfeld (beide Ziffern des Abs 1: „und“); bei Abs 2 Z 2 Verhalten, Unerwünschtheit und die Entscheidungsgrundlage (Lesart, siehe Annahmen). -/
def belaestigungsStufen (s : Belaestigungsfall) : List (BelaestigungsStufe × BelaestigungsKeinFall × Wertung) :=
  match s.form with
  | .entscheidungsgrundlage =>
    [(.verhalten, .keinPassendesVerhalten, s.verhalten), (.unerwuenscht, .nichtUnerwuenscht, s.unerwuenscht),
     (.entscheidung, .keineEntscheidungsgrundlage, s.entscheidung)]
  | _ =>
    [(.verhalten, .keinPassendesVerhalten, s.verhalten), (.wuerde, .keineWuerdeverletzung, s.wuerde), (.unerwuenscht, .nichtUnerwuenscht, s.unerwuenscht),
     (.umfeld, .keinUmfeld, s.umfeld)]

/-- Die Prüfung nach § 35. -/
def pruefeBelaestigung (s : Belaestigungsfall) : BelaestigungsErgebnis :=
  match erstesProblem BelaestigungsErgebnis.nichtErfasst BelaestigungsErgebnis.offen (belaestigungsStufen s) with
  | some e => e
  | none => .liegtVor s.form

/-! ## Rechtsfolgen (§ 38 Abs 1, 2, 7) -/

/-- Die Anspruchsgrundlage: Abs 1 (Verletzung des Gebots des § 31) oder Abs 2 (Belästigung nach § 35). -/
inductive Anspruchsgrundlage where
  | verletzungGleichbehandlungsgebot
  | belaestigung
  deriving DecidableEq, Repr

/-- Gegen wen sich der Anspruch richtet, soweit der Wortlaut es sagt: Abs 2 nennt den Belästiger; Abs 1 nennt keinen Schuldner (`nichtBenannt`, das heißt nicht „niemand“). -/
inductive Schuldner where
  | belaestiger
  | nichtBenannt
  deriving DecidableEq, Repr

/-- Der Schuldner nach dem Wortlaut. -/
def Anspruchsgrundlage.schuldner : Anspruchsgrundlage → Schuldner
  | .verletzungGleichbehandlungsgebot => .nichtBenannt
  | .belaestigung => .belaestiger

/-- Der gesetzliche Rahmen der Entschädigung in Cent: Abs 1 nennt keinen Betrag (`nichtBeziffert`); Abs 2 Satz 2: soweit der Nachteil nicht nur in einer Vermögenseinbuße besteht (`nichtNurVermoegen`), mindestens 1 000 Euro
    (`Rechtsfolgen.belaestigung`). -/
def Anspruchsgrundlage.rahmen (a : Anspruchsgrundlage) (nichtNurVermoegen : Wertung) : Rahmen :=
  match a with
  | .verletzungGleichbehandlungsgebot => .nichtBeziffert
  | .belaestigung => Rechtsfolgen.belaestigung nichtNurVermoegen

/-- 500 Euro in Cent: der Anhaltspunkt aus RS0124660 für die Entschädigung der bloßen persönlichen Beeinträchtigung bei der Bewerbung im Arbeitsleben. **Kein Rahmen des III. Teils** (siehe Spannungen); er steht
    hier nur, um ihn von der gesetzlichen Zahl zu trennen. -/
def anhaltspunktPersoenlicheBeeintraechtigungCent : Nat := Rechtsfolgen.hoechstbetragNurBewerbungCent

/-- Wer haftet bei Belästigung für den Schaden nach dem Wortlaut? Abs 2: der Belästiger. Ob daneben der Anbieter (Vermieter, Unternehmer) haftet, sagt § 38 nicht: `nichtGeregelt`, anders als § 12 Abs 11 für den Arbeitgeber. -/
inductive Haftung where
  | belaestigerGenannt
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Haftung des Anbieters bei Belästigung durch andere: im Wortlaut nicht geregelt. -/
def haftungAnbieter : Haftung := .nichtGeregelt

/-! ## Beweislast (§ 38 Abs 3) -/

/-- Welche Gegenbeweise der III. Teil zulässt: bei § 31 ein anderes Motiv oder ein Rechtfertigungsgrund (§ 32 Abs 2 oder § 33), bei § 35 die Wahrheit der glaubhaft gemachten Tatsachen. Das „unverzichtbare
    Geschlecht“ des Arbeitslebens gibt es hier nicht (dafür § 33 als Rechtfertigungsgrund). -/
def gegenbeweisZulaessig (art : Rechtsfolgen.Tatbestandsart) : Rechtsfolgen.Gegenbeweis → Bool
  | .anderesMotiv => art = .unterschiedlicheBehandlung
  | .rechtfertigungsgrund => art = .unterschiedlicheBehandlung
  | .tatsachenWahr => art = .belaestigung
  | .unverzichtbaresGeschlecht => false

/-! ## Klagefrist, Hemmung, Schlichtung (§ 38 Abs 4 bis 6) -/

/-- Welche Klagefrist gilt. Der Wortlaut des III. Teils nennt keine (`imGesetzNichtGenannt`); als **Lesart** nach den allgemeinen Verjährungsregeln gilt § 1489 ABGB (`allgemeineVerjaehrung`: drei Jahre ab Kenntnis von
    Schaden und Schädiger). Welche Lesart gilt, hat keine gelesene Entscheidung entschieden. -/
inductive Klagefrist where
  | imGesetzNichtGenannt
  | allgemeineVerjaehrung
  deriving DecidableEq, Repr

/-- Die Frist, soweit es eine gibt (36 Monate bei der Lesart, `none` im Wortlaut). -/
def Klagefrist.frist : Klagefrist → Option Frist
  | .imGesetzNichtGenannt => none
  | .allgemeineVerjaehrung => some (.monate 36)

/-- Ist die Klage am Tag `klageTag` rechtzeitig? `offen`, wenn es keine Frist gibt (das heißt weder „rechtzeitig“ noch „verspätet“). `kenntnis` ist der Tag, an dem Schaden und Schädiger bekannt wurden
    (Lesart). -/
def rechtzeitig (v : Fristen.Verschiebung) (k : Kalender) (kf : Klagefrist) (kenntnis : Grundlagen.Datum) (klageTag : Tag) : Wertung :=
  match kf.frist with
  | none => .offen
  | some f => Wertung.ofBool (Fristen.rechtzeitig v k f kenntnis klageTag)

/-- Das Ende der Frist bei Hemmung nach Abs 4 und 5 (Antrag an die Kommission am Tag `antragTag`, Zustellung am Tag `zustellTag`): dieselbe Rechnung wie im Arbeitsleben (`Fristen.endeMitHemmung`, Lesart); `none`, wenn es keine
    Frist gibt. -/
def endeMitHemmung (v : Fristen.Verschiebung) (k : Kalender) (kf : Klagefrist) (kenntnis : Grundlagen.Datum) (antragTag zustellTag : Tag) : Option Tag :=
  kf.frist.map fun f => Fristen.endeMitHemmung v k f kenntnis antragTag zustellTag

/-- Die Mindestfrist nach der Zustellung (Abs 5 Satz 2 und 3): drei Monate, bei kürzerer ursprünglicher Frist diese (`Beendigung.mindestRestfrist`); `none`, wenn es keine Frist gibt. -/
def restfristNachZustellung (kf : Klagefrist) : Option Frist := kf.frist.map Beendigung.mindestRestfrist

/-- Abs 6: Ist die Klage zulässig, wenn der Anspruch auch auf Behinderung gestützt wird? Wie im Arbeitsleben (`Fristen.klagbar`): nur nach dem Schlichtungsverfahren; ohne Behinderung frei; unentschieden bleibt offen. -/
def klagbar (auchBehinderung schlichtungDurchgefuehrt : Wertung) : Wertung := Fristen.klagbar auchBehinderung schlichtungDurchgefuehrt

/-! ## Inserieren von Wohnraum (§§ 36, 37) -/

/-- Wer den Antrag stellt (§ 37 Abs 1). -/
inductive Antragsteller where
  | interessent
  | anwaltschaft
  | regionalanwaltschaft
  | andere
  deriving DecidableEq, Repr

/-- Antragsberechtigt sind Interessenten, die Gleichbehandlungsanwaltschaft (Anwältin für die Gleichbehandlung ohne Unterschied des Geschlechts oder der ethnischen Zugehörigkeit in sonstigen Bereichen) und die
    Regionalanwaltschaft. -/
def Antragsteller.berechtigt : Antragsteller → Bool
  | .interessent | .anwaltschaft | .regionalanwaltschaft => true
  | .andere => false

/-- Die Ausnahme des § 36 Satz 2 und 3: Das legitime Ziel mit angemessenen und erforderlichen Mitteln (Satz 2) oder das besondere Nahe- oder Vertrauensverhältnis (Satz 3). Die Wertung ist `ja`, wenn eine der beiden
    Ausnahmen greift. -/
def ausnahme36 (legitimesZiel mittelAngemessenErforderlich naheOderVertrauensverhaeltnis : Wertung) : Wertung :=
  Wertung.oder (Wertung.und legitimesZiel mittelAngemessenErforderlich) naheOderVertrauensverhaeltnis

/-- Liegt ein Verstoß gegen § 36 vor? Die Diskriminierung (Ergebnis von `Guetter.pruefe`) muss feststehen und die Ausnahme des § 36 nicht greifen. -/
def inseratVerstoss (g : Guetter.Ergebnis) (ausnahme : Wertung) : Wertung := Wertung.und g.alsWertung (Wertung.nicht ausnahme)

/-- Die Sanktion nach § 37 Abs 1: ohne Verstoß keine Strafe, ohne Antrag eines Berechtigten keine Strafe, sonst beim ersten Verstoß eine Ermahnung und bei weiteren Verstößen Geldstrafe bis 360 Euro (`frueherer`: liegt ein
    früherer Verstoß vor? Wertung). Der Rückgabetyp ist der der Stellenausschreibung (`Stellenausschreibung.Sanktion`); `.keine .keinVerstoss` heißt „kein Verstoß nach diesem Modell“ (Tatbestand verneint oder nicht erfasst, etwa wegen Landesrecht) und nie „das Inserat ist erlaubt“. -/
def inseratSanktion (g : Guetter.Ergebnis) (ausnahme : Wertung) (antragsteller : Antragsteller) (frueherer : Wertung) : Stellenausschreibung.Sanktion :=
  match inseratVerstoss g ausnahme with
  | .nein => if ausnahme = .ja && g.alsWertung ≠ .nein then .keine .ausnahmeGreift else .keine .keinVerstoss
  | .offen => .offen
  | .ja =>
    if antragsteller.berechtigt = false then .keine .keinAntrag
    else
      match frueherer with
      | .nein => .ermahnung
      | .ja => .geldstrafeBis Stellenausschreibung.hoechststrafeCent
      | .offen => .offen

/-! ## Begründungspflicht (§ 61) und Klagsverband (§ 62) -/

/-- Was § 61 vom Gericht verlangt: Ist ein Gutachten oder Prüfungsergebnis der Gleichbehandlungskommission da, muss es sich damit befassen (`befassen`); weicht das Urteil davon ab, muss es das begründen
    (`abweichungBegruenden`, eine Wertung, weil „abweichend“ erst mit dem Urteil feststeht). -/
structure Begruendungspflicht where
  befassen : Bool
  abweichungBegruenden : Wertung
  deriving DecidableEq, Repr

/-- § 61: Ohne Gutachten oder Prüfungsergebnis gibt es diese Pflicht nicht; mit ihm besteht die Pflicht zur Befassung, die zur Begründung folgt dem Urteil (`urteilWeichtAb`). -/
def begruendungspflicht (gutachtenVorhanden : Bool) (urteilWeichtAb : Wertung) : Begruendungspflicht :=
  if gutachtenVorhanden then { befassen := true, abweichungBegruenden := urteilWeichtAb }
  else { befassen := false, abweichungBegruenden := .nein }

/-- Wann ein Gutachten erging: vor dem Urteil oder danach. -/
inductive Zeitpunkt where
  | vorUrteil
  | nachUrteil
  deriving DecidableEq, Repr

/-- RS0134383: Ein dem Urteil nachfolgendes, **von ihm abweichendes** Gutachten ist kein Beweismittel im Sinn des § 530 Abs 1 Z 7 ZPO (`nein`); für ein früheres sagt der Rechtssatz nichts (`offen`). Dass das Gutachten abweicht, ist hier vorausgesetzt (der Parameter ist nur der Zeitpunkt). -/
def nachfolgendesGutachten : Zeitpunkt → Wertung
  | .nachUrteil => .nein
  | .vorUrteil => .offen

/-- § 62: Der Klagsverband kann beitreten, wenn die betroffene Person es verlangt und es um Ansprüche nach dem GlBG geht (`ja`); ohne Verlangen nicht (`nein`); sonst wie die Wertung der Ansprüche. -/
def klagsverbandKannBeitreten (verlangtBetroffene : Bool) (anspruchNachGlBG : Wertung) : Wertung :=
  if verlangtBetroffene then anspruchNachGlBG else .nein

/-! ## Sätze -/

/-- **Belästigung nur mit allen Stufen:** Ergibt die Prüfung `liegtVor`, sind alle Stufen bejaht, und die Form ist die des Sachverhalts. -/
theorem belaestigung_voraussetzungen (s : Belaestigungsfall) (f : BelaestigungsForm) (h : pruefeBelaestigung s = .liegtVor f) :
    (∀ x ∈ belaestigungsStufen s, x.2.2 = .ja) ∧ f = s.form := by
  unfold pruefeBelaestigung at h
  cases hp : erstesProblem BelaestigungsErgebnis.nichtErfasst BelaestigungsErgebnis.offen (belaestigungsStufen s) with
  | some e =>
    simp only [hp] at h
    rcases erstesProblem_some _ _ _ _ hp with ⟨k, hk⟩ | ⟨st, hs⟩ <;> subst h <;> simp_all
  | none =>
    simp only [hp] at h
    exact ⟨erstesProblem_none _ _ _ hp, (BelaestigungsErgebnis.liegtVor.inj h).symm⟩

/-- **Alle Ausgänge der Belästigung (§ 35):** Abs 1 (Würde und Umfeld, beide nötig), Abs 2 Z 1 (Anweisung), Abs 2 Z 2 (Entscheidungsgrundlage statt Würde und Umfeld), Abs 3 (Naheverhältnis); verneinte Stufen und `offen`. -/
theorem belaestigung_ausgaenge :
    pruefeBelaestigung { form := .selbst, verhalten := .ja, wuerde := .ja, unerwuenscht := .ja, umfeld := .ja } = .liegtVor .selbst ∧
    pruefeBelaestigung { form := .selbst, verhalten := .ja, wuerde := .ja, unerwuenscht := .ja, umfeld := .nein } = .nichtErfasst .keinUmfeld ∧
    pruefeBelaestigung { form := .selbst, verhalten := .ja, wuerde := .nein, unerwuenscht := .ja, umfeld := .ja } = .nichtErfasst .keineWuerdeverletzung ∧
    pruefeBelaestigung { form := .selbst, verhalten := .nein } = .nichtErfasst .keinPassendesVerhalten ∧
    pruefeBelaestigung { form := .selbst, verhalten := .ja, wuerde := .ja, unerwuenscht := .nein, umfeld := .ja } = .nichtErfasst .nichtUnerwuenscht ∧
    pruefeBelaestigung { form := .selbst, verhalten := .ja, wuerde := .ja, unerwuenscht := .ja } = .offen .umfeld ∧
    pruefeBelaestigung { form := .anweisung, verhalten := .ja, wuerde := .ja, unerwuenscht := .ja, umfeld := .ja } = .liegtVor .anweisung ∧
    pruefeBelaestigung { form := .naheverhaeltnis, verhalten := .ja, wuerde := .ja, unerwuenscht := .ja, umfeld := .ja } = .liegtVor .naheverhaeltnis ∧
    pruefeBelaestigung { form := .entscheidungsgrundlage, verhalten := .ja, unerwuenscht := .ja, entscheidung := .ja } = .liegtVor .entscheidungsgrundlage ∧
    pruefeBelaestigung { form := .entscheidungsgrundlage, verhalten := .ja, unerwuenscht := .ja, entscheidung := .nein } = .nichtErfasst .keineEntscheidungsgrundlage ∧
    pruefeBelaestigung { form := .entscheidungsgrundlage, verhalten := .ja, unerwuenscht := .ja } = .offen .entscheidung := by
  decide

/-- **Bei Belästigung mindestens 1 000 Euro, beidseitig:** 1 000 Euro (100 000 Cent) sind im Rahmen, 999,99 Euro nicht; ist der angemessene Betrag niedriger, gilt die Mindestsumme, ist er höher, der höhere Betrag
    (`Rechtsfolgen.entschaedigungBelaestigung`). Besteht der Nachteil nur in einer Vermögenseinbuße, gibt es keinen Mindestbetrag (`nichtBeziffert`, entscheidet nichts). -/
theorem guetter_belaestigung_grenzen :
    Anspruchsgrundlage.belaestigung.rahmen .ja = .mindestens 100000 ∧
    imRahmen (Anspruchsgrundlage.belaestigung.rahmen .ja) 100000 = .ja ∧ imRahmen (Anspruchsgrundlage.belaestigung.rahmen .ja) 99999 = .nein ∧
    Rechtsfolgen.entschaedigungBelaestigung 99999 = 100000 ∧ Rechtsfolgen.entschaedigungBelaestigung 100001 = 100001 ∧
    Anspruchsgrundlage.belaestigung.rahmen .nein = .nichtBeziffert ∧ imRahmen (Anspruchsgrundlage.belaestigung.rahmen .nein) 100000 = .offen ∧
    Anspruchsgrundlage.belaestigung.rahmen .offen = .offen := by
  decide

/-- **Bei Verletzung des Gebots gibt es keinen Betrag:** Der Rahmen des Abs 1 ist unabhängig von der Wertung `nichtBeziffert`, jeder verlangte Betrag bleibt `offen` (weder „im Rahmen“ noch „zu viel“); der Anhaltspunkt der Rechtsprechung
    (500 Euro, Analogie) ist kein Rahmen. -/
theorem abs1_ohne_betrag (w : Wertung) (betrag : Nat) :
    Anspruchsgrundlage.verletzungGleichbehandlungsgebot.rahmen w = .nichtBeziffert ∧
    imRahmen (Anspruchsgrundlage.verletzungGleichbehandlungsgebot.rahmen w) betrag = .offen ∧ anhaltspunktPersoenlicheBeeintraechtigungCent = 50000 := by
  refine ⟨rfl, rfl, rfl⟩

/-- **Bei Belästigung haftet nach dem Wortlaut der Belästiger:** Abs 2 nennt ihn; Abs 1 nennt keinen Schuldner. -/
theorem abs2_nur_gegen_belaestiger :
    Anspruchsgrundlage.belaestigung.schuldner = .belaestiger ∧ Anspruchsgrundlage.verletzungGleichbehandlungsgebot.schuldner = .nichtBenannt := by
  decide

/-- **Die Haftung des Anbieters für Belästigung durch andere ist nicht geregelt:** anders als im Arbeitsleben, wo der Arbeitgeber bei unterlassener Abhilfe haftet (`Rechtsfolgen.anspruchGegenArbeitgeber`). `nichtGeregelt`
    heißt nicht „haftet nicht“. -/
theorem haftung_anbieter_nicht_geregelt :
    haftungAnbieter = .nichtGeregelt ∧ Rechtsfolgen.anspruchGegenArbeitgeber .unterlassenAbhilfe = .ja := by
  decide

/-- **Beweislast:** wie im Arbeitsleben (`Rechtsfolgen.beweislast`): nicht glaubhaft gemacht oder vom Beklagten bewiesen heißt nicht festgestellt, glaubhaft gemacht und nichts bewiesen heißt festgestellt, offene Wertungen
    ergeben offen. -/
theorem guetter_beweislast_ausgaenge :
    Rechtsfolgen.beweislast .ja .nein = .festgestellt ∧ Rechtsfolgen.beweislast .ja .ja = .nichtFestgestellt ∧ Rechtsfolgen.beweislast .nein .nein = .nichtFestgestellt ∧
    Rechtsfolgen.beweislast .ja .offen = .offen ∧ Rechtsfolgen.beweislast .offen .nein = .offen := by
  decide

/-- **Das „unverzichtbare Geschlecht“ ist im III. Teil kein Gegenbeweis; Belästigung hat nur den Gegenbeweis der Wahrheit der Tatsachen:** § 33 steht stattdessen als Rechtfertigungsgrund. -/
theorem unverzichtbares_geschlecht_kein_gegenbeweis :
    gegenbeweisZulaessig .unterschiedlicheBehandlung .unverzichtbaresGeschlecht = false ∧
    gegenbeweisZulaessig .unterschiedlicheBehandlung .rechtfertigungsgrund = true ∧ gegenbeweisZulaessig .unterschiedlicheBehandlung .anderesMotiv = true ∧
    gegenbeweisZulaessig .unterschiedlicheBehandlung .tatsachenWahr = false ∧
    gegenbeweisZulaessig .belaestigung .tatsachenWahr = true ∧ gegenbeweisZulaessig .belaestigung .anderesMotiv = false ∧
    gegenbeweisZulaessig .belaestigung .rechtfertigungsgrund = false := by
  decide

/-- **Ohne Frist im Gesetz ist die Rechtzeitigkeit offen:** Nach dem Wortlaut gibt es keine Klagefrist; `rechtzeitig` ist dann `offen`, nie „rechtzeitig“, auch nicht nach Jahren, und es gibt keine Mindestfrist. -/
theorem ohne_frist_offen (v : Fristen.Verschiebung) (k : Kalender) (e : Grundlagen.Datum) (t : Tag) (a z : Tag) :
    rechtzeitig v k .imGesetzNichtGenannt e t = .offen ∧ endeMitHemmung v k .imGesetzNichtGenannt e a z = none ∧
    restfristNachZustellung .imGesetzNichtGenannt = none := by
  refine ⟨rfl, rfl, rfl⟩

/-- **Lesart drei Jahre, beidseitig:** Wurden Schaden und Schädiger am 10. Dezember 2026 bekannt, ist die Klage am 10. Dezember 2029 noch rechtzeitig, am 11. Dezember 2029 nicht mehr (`Klagefrist.allgemeineVerjaehrung`, § 1489 ABGB als Lesart). Der Beispielkalender kennt nur Feiertage der Jahre 2026 und 2027; der 10. Dezember 2029 ist ein Montag, der 11. ein Dienstag, beide Werktage. -/
theorem grenzen_lesart_drei_jahre :
    rechtzeitig .abgb903 kalender2026 .allgemeineVerjaehrung ⟨2026, 12, 10⟩ (tagNr 2029 12 10) = .ja ∧
    rechtzeitig .abgb903 kalender2026 .allgemeineVerjaehrung ⟨2026, 12, 10⟩ (tagNr 2029 12 11) = .nein := by
  decide

/-- **Hemmung und Mindestfrist rechnen wie im Arbeitsleben:** Die Lesart verwendet `Fristen.endeMitHemmung` und `Beendigung.mindestRestfrist`; nach der Zustellung bleiben bei einer Frist von drei Jahren mindestens drei
    Monate. Ausgewiesen: Das Ende mit Hemmung ist die dortige Rechnung. -/
theorem hemmung_wie_arbeitsleben (v : Fristen.Verschiebung) (k : Kalender) (e : Grundlagen.Datum) (a z : Tag) :
    endeMitHemmung v k .allgemeineVerjaehrung e a z = some (Fristen.endeMitHemmung v k (.monate 36) e a z) ∧
    restfristNachZustellung .allgemeineVerjaehrung = some (.monate 3) := by
  refine ⟨rfl, ?_⟩
  decide

/-- **Die Hemmung verlängert nie (Lesart):** Wird der Antrag vor dem Fristende gestellt und danach zugestellt, endet die Frist nie vor dem Ende ohne Hemmung. -/
theorem guetter_hemmung_verlaengert (v : Fristen.Verschiebung) (k : Kalender) (e : Grundlagen.Datum) (a z : Tag)
    (ha : a ≤ Fristen.ende v k (.monate 36) e) (hz : a ≤ z) :
    ∃ t, endeMitHemmung v k .allgemeineVerjaehrung e a z = some t ∧ Fristen.ende v k (.monate 36) e ≤ t :=
  ⟨_, rfl, Fristen.hemmung_verlaengert v k (.monate 36) e a z ha hz⟩

/-- **Hemmung, Beispiel:** Kenntnis am 10. Dezember 2026 (Ende ohne Hemmung: 10. Dezember 2029), Antrag bei der Kommission am 1. Juli 2029, Zustellung des Ergebnisses am 1. Oktober 2029: Der Rest am Antragstag waren 162 Tage,
    ab der Zustellung wären das der 12. März 2030 (Dienstag); die Mindestfrist (1. Jänner 2030) ist kürzer, es gilt der Rest. (Lesart.) -/
theorem guetter_hemmung_beispiel :
    endeMitHemmung .abgb903 kalender2026 .allgemeineVerjaehrung ⟨2026, 12, 10⟩ (tagNr 2029 7 1) (tagNr 2029 10 1) = some (tagNr 2030 3 12) := by
  decide

/-- **Schlichtung bei Behinderung wie im Arbeitsleben:** Ohne Behinderung frei, mit Behinderung nur nach der Schlichtung, unentschieden bleibt offen. -/
theorem schlichtung_wie_arbeitsleben :
    klagbar .nein .nein = .ja ∧ klagbar .ja .ja = .ja ∧ klagbar .ja .nein = .nein ∧ klagbar .ja .offen = .offen ∧
    ∀ a s, klagbar a s = Fristen.klagbar a s := by
  refine ⟨by decide, by decide, by decide, by decide, fun _ _ => rfl⟩

/-- **Ein Inserat ist nur bei feststehender, nicht gerechtfertigter Diskriminierung ein Verstoß:** Der Verstoß ist `ja` nur, wenn die Prüfung `verboten` ergibt und die Ausnahme des § 36 nicht greift; ist sie offen,
    ist es `offen`. -/
theorem inserat_verstoss_voraussetzungen (g : Guetter.Ergebnis) (a : Wertung) (h : inseratVerstoss g a = .ja) :
    g.alsWertung = .ja ∧ a = .nein := by
  unfold inseratVerstoss at h
  cases hg : g.alsWertung <;> cases a <;> simp [hg, Wertung.und, Wertung.nicht] at h ⊢

/-- **Alle Ausgänge der Sanktion für das Inserat:** kein Verstoß, Ausnahme greift, kein Antrag eines Berechtigten, Ermahnung beim ersten Verstoß, Geldstrafe bis 360 Euro bei weiteren, offen (bei offener Wertung des Verstoßes
    und bei offenem früheren Verstoß). -/
theorem inserat_ausgaenge :
    inseratSanktion (.nichtErfasst .keinMerkmal) .nein .anwaltschaft .nein = .keine .keinVerstoss ∧
    inseratSanktion (.verboten .unmittelbar) .ja .anwaltschaft .nein = .keine .ausnahmeGreift ∧
    inseratSanktion (.verboten .unmittelbar) .nein .andere .nein = .keine .keinAntrag ∧
    inseratSanktion (.verboten .unmittelbar) .nein .interessent .nein = .ermahnung ∧
    inseratSanktion (.verboten .unmittelbar) .nein .anwaltschaft .nein = .ermahnung ∧
    inseratSanktion (.verboten .unmittelbar) .nein .regionalanwaltschaft .ja = .geldstrafeBis 36000 ∧
    inseratSanktion (.verboten .unmittelbar) .nein .anwaltschaft .offen = .offen ∧
    inseratSanktion (.offen .rechtfertigung) .nein .anwaltschaft .nein = .offen ∧
    inseratSanktion (.verboten .unmittelbar) .offen .anwaltschaft .nein = .offen := by
  decide

/-- **Die Strafe darf 360 Euro nicht übersteigen, beidseitig:** 360 Euro sind zulässig, 360,01 Euro nicht (`Stellenausschreibung.strafeZulaessig`). -/
theorem geldstrafe_grenzen_inserat :
    Stellenausschreibung.strafeZulaessig 36000 = true ∧ Stellenausschreibung.strafeZulaessig 36001 = false ∧
    inseratSanktion (.verboten .unmittelbar) .nein .anwaltschaft .ja = .geldstrafeBis Stellenausschreibung.hoechststrafeCent := by
  decide

/-- **Ohne Antrag keine Strafe:** Auch bei sicherem Verstoß bestraft die Behörde ohne Antrag eines Berechtigten nicht (das sagt nichts über die Rechtmäßigkeit des Inserats). -/
theorem inserat_ohne_antrag_nicht_strafbar (f : Wertung) :
    inseratSanktion (.verboten .unmittelbar) .nein .andere f = .keine .keinAntrag := by
  cases f <;> rfl

/-- **Wie bei der Stellenausschreibung:** Steht die Diskriminierung nicht als verneint fest, gibt die Regel des § 37 dasselbe wie die des § 10 Abs 3 und § 24 Abs 3 für den Arbeitgeber
    (`Stellenausschreibung.sanktion`). -/
theorem inserat_wie_ausschreibung (g : Guetter.Ergebnis) (a : Wertung) (t : Antragsteller) (f : Wertung) (h : g.alsWertung ≠ .nein ∨ a ≠ .ja) :
    inseratSanktion g a t f =
      Stellenausschreibung.sanktion .arbeitgeber .diskriminierendeAusschreibung g.alsWertung a t.berechtigt f := by
  unfold inseratSanktion inseratVerstoss Stellenausschreibung.sanktion Stellenausschreibung.verstossWertung
  cases hg : g.alsWertung <;> cases a <;> cases t <;> cases f <;> simp_all [Wertung.und, Wertung.nicht, Antragsteller.berechtigt]

/-- **Befassen und Begründen (§ 61):** ohne Gutachten keine Pflicht; mit Gutachten immer die Befassung, die Begründung folgt dem Urteil (`ja` bei Abweichung, `nein` sonst, `offen`, solange offen ist, ob das Urteil abweicht). -/
theorem begruendungspflicht_ausgaenge :
    begruendungspflicht false .ja = { befassen := false, abweichungBegruenden := .nein } ∧
    begruendungspflicht true .ja = { befassen := true, abweichungBegruenden := .ja } ∧
    begruendungspflicht true .nein = { befassen := true, abweichungBegruenden := .nein } ∧
    begruendungspflicht true .offen = { befassen := true, abweichungBegruenden := .offen } := by
  decide

/-- **Ein nachfolgendes abweichendes Gutachten ist kein Beweismittel (RS0134383):** `nein` für ein Gutachten nach dem Urteil; für eines davor ist die Frage nicht entschieden (`offen`). -/
theorem nachfolgendes_gutachten_kein_beweismittel :
    nachfolgendesGutachten .nachUrteil = .nein ∧ nachfolgendesGutachten .vorUrteil = .offen := by
  decide

/-- **Der Klagsverband tritt nur auf Verlangen bei:** Ohne Verlangen der betroffenen Person ist der Beitritt nach § 62 `nein`, mit Verlangen und Anspruch nach dem GlBG `ja`; ist der Anspruch nach dem GlBG offen, bleibt es offen. -/
theorem klagsverband_nur_auf_verlangen :
    klagsverbandKannBeitreten false .ja = .nein ∧ klagsverbandKannBeitreten true .ja = .ja ∧ klagsverbandKannBeitreten true .nein = .nein ∧
    klagsverbandKannBeitreten true .offen = .offen := by
  decide

end AustrianLawLean.GlBG.GueterRechtsfolgen
