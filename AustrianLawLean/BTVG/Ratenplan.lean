import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WEG.BewerberAnsprueche

/-!
# Bauträgervertrag: Geltungsbereich, Ratenplan A und B, Haftrücklass, Rückforderung (§§ 1, 4, 7, 9, 10, 14 BTVG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026 (§ 8 BTVG und § 37 WEG 2002 am 22. Dezember 2026), CC BY 4.0. Bauträgervertragsgesetz (BTVG,
Gesetzesnummer `10003474`): § 1 (`NOR40097176`) ab 1. 7. 2008, § 2 (`NOR12039316`), § 4 (`NOR40097178`) ab 1. 7. 2008, § 7 (`NOR40097184`) ab 1. 7. 2008, § 9 (`NOR40119940`) ab 1. 8. 2010, § 10
(`NOR40097190`) ab 1. 7. 2008, § 14 (`NOR40097196`) ab 1. 7. 2008; dazu § 8 (`NOR40097186`) und § 37 WEG 2002 (`NOR40080396`).

Zeitlicher Geltungsbereich (§ 18 BTVG): Die Fassung der §§ 1, 4 bis 10, 12 bis 14 nach BGBl. I Nr. 56/2008 gilt nach § 18 Abs 6
für Bauträgerverträge, die nach dem 30. Juni 2008 abgeschlossen werden (`BTVG.Uebergang.regime`). Die Fassung des § 9 Abs 4 nach
BGBl. I Nr. 58/2010 (seit 1. 8. 2010, ohne eigene Übergangsregel) unterscheidet sich von der vorigen nur in der Bezeichnung der
Insolvenzverfahren. Dieses Modul rechnet daher für Verträge, die nach dem 30. Juni 2008 geschlossen wurden; für ältere Verträge
gilt ein anderer Ratenplan (`BTVG.Uebergang`). Eine künftige Fassung ist nicht angekündigt (die Gesamte Rechtsvorschrift zum
1. 1. 2028 ist im RIS am 11. 12. 2026 gleichlautend).

Zitate:
* **§ 1 Abs 1 Satz 1 BTVG:** „Dieses Bundesgesetz ist auf Bauträgerverträge anzuwenden, bei denen der Erwerber vor der
  Fertigstellung vereinbarungsgemäß Zahlungen von mehr als 150 Euro pro Quadratmeter Nutzfläche (§ 2 Abs. 7 und § 7 WEG 2002) an
  den Bauträger oder an Dritte entrichten muss.“ **Satz 2:** „Dabei sind auch solche Zahlungen an den Bauträger oder an Dritte
  zu berücksichtigen, die der Erwerber für vom Bauträger angebotene oder vorgegebene Sonder- oder Zusatzleistungen entrichten
  muss.“ **Abs 2:** „Andere Vorschriften, die für den Erwerber günstiger sind, bleiben unberührt. Die Bestimmungen dieses
  Bundesgesetzes können nicht zum Nachteil des Erwerbers abbedungen werden, wenn dieser Verbraucher (§ 1 Abs. 1 Z 2 KSchG) ist.“
* **§ 2 Abs 1 BTVG:** „Ein Bauträgervertrag ist ein Vertrag über den Erwerb des Eigentums, des Wohnungseigentums, des Baurechts,
  des Bestandrechts oder eines sonstigen Nutzungsrechts einschließlich Leasings an zu errichtenden oder durchgreifend zu
  erneuernden Gebäuden, Wohnungen oder Geschäftsräumen.“
* **§ 4 Abs 4 BTVG:** „Bei einem Vertrag über den Erwerb des Eigentums, des Wohnungseigentums oder des Baurechts hat der
  Bauträger dem Erwerber zur Sicherung allfälliger Gewährleistungs- und Schadenersatzansprüche auf Grund mangelhafter Leistung
  für die Dauer von drei Jahren ab der Übergabe des eigentlichen Vertragsgegenstandes einen Haftrücklass im Ausmaß von
  zumindest zwei vom Hundert des Preises einzuräumen oder eine Garantie oder Versicherung eines der in § 8 Abs. 3 genannten
  Rechtsträgers beizubringen.“
* **§ 7 Abs 4 BTVG:** „Ansprüche des Bauträgers und eines Dritten gemäß § 2 Abs. 4 werden erst fällig, wenn und soweit die in
  diesem Bundesgesetz vorgesehenen Sicherungen des Erwerbers vorliegen.“
* **§ 8 Abs 3 BTVG:** „Garanten müssen Kreditinstitute oder Versicherungsunternehmen, die zur Geschäftsausübung im Inland
  berechtigt sind, oder inländische Gebietskörperschaften sein.“
* **§ 37 Abs 1 Satz 1 WEG 2002:** „Vor Eintragung der Anmerkung der Einräumung von Wohnungseigentum (§ 40 Abs. 2) werden die mit dem
  Wohnungseigentumsbewerber vereinbarten Zahlungen nicht fällig; der Wohnungseigentumsorganisator darf sie vor Fälligkeit weder
  fordern noch annehmen.“
* **§ 9 Abs 4 BTVG:** „Die Parteien können im Bauträgervertrag die Zahlung nach Ratenplan A oder nach Ratenplan B (§ 10 Abs. 2
  Z 1 und 2) vereinbaren. Bei Zahlung nach Ratenplan A hat der Bauträger eine zusätzliche Garantie oder Versicherung eines der
  in § 8 Abs. 3 genannten Rechtsträgers beizubringen, sofern der Erwerb der Deckung des dringenden Wohnbedürfnisses des
  Erwerbers oder eines nahen Angehörigen dienen soll. […] Ihre Höhe muss mindestens 10 vom Hundert des vom Erwerber zu
  entrichtenden Preises betragen.“
* **§ 10 Abs 1 BTVG:** „Bei der Zahlung nach Ratenplan ist der vereinbarte Preis in Raten zu entrichten, die jeweils erst nach
  Abschluß der in Abs. 2 festgelegten Bauabschnitte fällig werden.“
* **§ 10 Abs 2 BTVG:** „Zu nachstehenden Terminen sind höchstens folgende Teile des Preises fällig: 1. im Ratenplan A (§ 9
  Abs. 4): a) 15 vom Hundert bei Baubeginn auf Grund einer rechtskräftigen Baubewilligung; b) 35 vom Hundert nach
  Fertigstellung des Rohbaus und des Dachs; c) 20 vom Hundert nach Fertigstellung der Rohinstallationen; d) 12 vom Hundert
  nach Fertigstellung der Fassade und der Fenster einschließlich deren Verglasung; e) 12 vom Hundert nach Bezugsfertigstellung
  oder bei vereinbarter vorzeitiger Übergabe des eigentlichen Vertragsgegenstandes; f) 4 vom Hundert nach Fertigstellung der
  Gesamtanlage (§ 4 Abs. 1 Z 1) und g) der Rest nach Ablauf von drei Jahren ab der Übergabe des eigentlichen
  Vertragsgegenstandes, sofern der Bauträger allfällige Gewährungsleistungs- und Schadenersatzansprüche nicht durch eine
  Garantie oder Versicherung (§ 4 Abs. 4) gesichert hat; 2. im Ratenplan B (§ 9 Abs. 4): a) 10 vom Hundert bei Baubeginn auf
  Grund einer rechtskräftigen Baubewilligung; b) 30 vom Hundert nach Fertigstellung des Rohbaus und des Dachs; c) 20 vom
  Hundert nach Fertigstellung der Rohinstallationen; d) 12 vom Hundert nach Fertigstellung der Fassade und der Fenster
  einschließlich deren Verglasung; e) 17 vom Hundert nach Bezugsfertigstellung oder bei vereinbarter vorzeitiger Übergabe des
  eigentlichen Vertragsgegenstandes; f) 9 vom Hundert nach Fertigstellung der Gesamtanlage (§ 4 Abs. 1 Z 1) und g) der Rest
  nach Ablauf von drei Jahren ab der Übergabe des eigentlichen Vertragsgegenstandes, […]“ (das RIS schreibt in lit g
  „Gewährungsleistungs-“, wiedergegeben wie dort).
* **§ 10 Abs 3 BTVG:** „Eine Vereinbarung der Fälligkeit der ersten Rate vor Baubeginn (Abs. 2 Z 1 lit. a und Z 2 lit. a) ist
  unter der Voraussetzung zulässig, daß auf Grund des hohen Wertes der zu bebauenden Liegenschaft die grundbücherliche
  Sicherstellung des Erwerbers bereits eine ausreichende Sicherheit bietet.“
* **§ 10 Abs 4 und 5 BTVG:** „Die Abs. 1 bis 3 sind auf durchgreifende Erneuerungen von Altbauten sinngemäß anzuwenden.“ „Die
  Abs. 2 bis 4 sind auf die Übernahme von Geldlasten durch den Erwerber sinngemäß anzuwenden.“
* **§ 9 Abs 4 Satz 3 BTVG:** „Diese Zusatzsicherheit muss alle vermögenswerten Nachteile sichern, die dem Erwerber aus der Verzögerung
  oder der Einstellung des Bauvorhabens aufgrund der Eröffnung eines Insolvenzverfahrens über das Vermögen des Bauträgers oder der
  Nichteröffnung eines solchen Verfahrens mangels kostendeckenden Vermögens erwachsen.“
* **§ 14 Abs 1 BTVG:** „Der Erwerber kann alle Leistungen, die er oder der Treuhänder für ihn entgegen den Bestimmungen dieses
  Bundesgesetzes erbracht hat, zurückfordern. Der Bauträger hat für Rückforderungsansprüche Zinsen ab dem Zahlungstag in einer
  den jeweiligen Basiszinssatz um acht Prozentpunkte übersteigenden Höhe zu zahlen.“ **Abs 2 Satz 1:** „Der
  Rückforderungsanspruch verjährt in drei Jahren.“

Einheiten: Geld in Cent, Prozente als ganze Zahlen (Kreuzmultiplikation statt Division), die Nutzfläche in Hundertstel
Quadratmeter (ein Hundertstel Quadratmeter ist ein Quadratdezimeter, so werden Flächen wie 75,32 m² genau erfasst).

## Rechtsprechung

Abgefragt: `ris.py judikatur "BTVG §10"`, `"BTVG §14"`, `"BTVG §1"` (0 Treffer) beim OGH (`Justiz`), 11. 12. 2026; dazu die
Suche der RIS-Webseite (Justiz, Norm `BTVG §10`, `§14`, `§7`, Rechtssätze und Entscheidungstexte) am 11. 12. 2026: 7, 4 und 5
Treffer. Die Entscheidungen hinter den unten verwendeten Rechtssätzen sind im Volltext gelesen. Nicht verwendet, weil sie
nicht Modelliertes betreffen: RS0119705 (sinngemäße Anwendung des § 10 auf Altbausanierungen, § 10 Abs 4), RS0134749 und
RS0134750 (Freistellungsverpflichtung, § 9 Abs 3), RS0132311 (§ 9 Abs 2). RS0119706 (»Gewährleistungsansprüche sind nicht
Gegenstand der Sicherungspflicht.«) stützt die Trennung von Fälligkeit und Mängeln, siehe „Nicht modelliert“.
* **OGH RS0129938** (1 Ob 121/14x, ECLI:AT:OGH0002:2014:RS0129938; zuletzt 4 Ob 128/23m): »Auch bei Vereinbarung der Zahlung
  nach Ratenplan gemäß § 10 BTVG kann jedenfalls ein Verbraucher die Zahlung der letzten, bei Fertigstellung der Gesamtanlage
  fälligen, Kaufpreisrate nach § 1052 ABGB verweigern, wenn der Bauträger die vorhandenen Mängel nicht behebt.« Satz
  `rechtsprechung_faellig_heisst_nicht_zahlen` (`zahlungVerlangbar`). Der Volltext von 1 Ob 121/14x (22. 10. 2014,
  ECLI:AT:OGH0002:2014:0010OB00121.14X.1022.000) ist enger: der Erwerber kann „bei Vorliegen ins Gewicht fallender Mängel unter
  Berufung auf § 1052 ABGB jedenfalls die - abgesehen vom Haftrücklassbetrag - (bei vollständiger Fertigstellung fällige) letzte
  Rate bis zu deren Behebung ‚zurückbehalten‘“; das Recht besteht nicht, „wenn der Übernehmer die vom Übergeber angebotene
  Verbesserung verweigert oder aus unsachlichen Gründen unzumutbar verzögert“. 4 Ob 128/23m (4. 4. 2024,
  ECLI:AT:OGH0002:2024:0040OB00128.23M.0404.000) gibt 1 Ob 121/14x so wieder und nennt den Rechtssatz „insoweit etwas
  verkürzend“ (Rz 9) und begrenzt die
  Zurückbehaltung durch das Schikaneverbot (Rz 17) und durch die nötige Mitwirkung des Erwerbers an der Behebung (Rz 21). Das
  Modell fasst diese Voraussetzungen in eine Wertung (maengelTragenZurueckbehaltung).
* **OGH RS0134756** (4 Ob 128/23m, ECLI:AT:OGH0002:2024:RS0134756): »Das Zurückbehaltungsrecht des Erwerbers nach § 1052 ABGB in
  Hinblick auf einen Ratenplan nach § 10 BTVG kann sich auch auf frühere als die letzte der Raten erstrecken.« Das „kann“
  entscheidet nicht, wann; das Modell lässt frühere Raten bei unbehobenen Mängeln offen (`Verlangbar.offen`). Im Fall selbst
  (4 Ob 128/23m) ging es um einen Teil der Rate nach Bezugsfertigstellung (lit e), die nach der Übergabe noch offen war; der OGH
  bejahte dort „das grundsätzliche Zurückbehaltungsrecht“ (Rz 15). Dabei hält der 4. Senat fest, dass schon 1 Ob 121/14x
  „Zurückbehaltungen von Beträgen sowohl von der letzten als auch von der vorletzten Rate zum Gegenstand hatte“ (Rz 11), und
  gibt das Schrifttum wieder, wonach zum Übergabezeitpunkt noch nicht bezahlte frühere Baufortschrittsraten nach § 1052 ABGB
  zurückbehalten werden können, weil ab der Übergabe die Gewährleistungs- und Zurückbehaltungsregeln des ABGB die Kriterien des
  BTVG „überlagern“ (Rz 13). Der Volltext von 1 Ob 121/14x stützt diesen Hinweis über den Sachverhalt (Entscheidungsgründe): Die
  Beklagten zahlten dort von der vertraglichen Rate nach Bezugsfertigstellung (Punkt III cd, 7 %) nur 5 %, „sodass ein restlicher
  Betrag von 11.900 EUR offen blieb“ (neben 7 % der letzten Rate und 2 % Haftrücklass); der 1. Senat bestätigte die vollständige
  Klagsabweisung, sprach in der rechtlichen Beurteilung aber nur pauschal von der letzten Rate und grenzte die vorletzte Rate
  noch nicht ausdrücklich ab. Die Beklagten wandten ein, sie seien berechtigt, „das restliche Entgelt“ bis zur Behebung der
  Mängel zurückzuhalten; der Sachverhalt sagt nicht gesondert, dass gerade der Restbetrag der Rate nach Bezugsfertigstellung
  deshalb zurückbehalten wurde. Die Lage nach Übergabe ist durch 4 Ob 128/23m also entschieden; das Modell lässt frühere Raten
  weiterhin offen, weil es die Übergabe nicht als eigene Bedingung führt und nicht abbildet, unter welchen Umständen eine frühere
  Rate allgemein erfasst ist.
* **OGH RS0129152** (3 Ob 123/13d, ECLI:AT:OGH0002:2013:RS0129152; zuletzt 7 Ob 177/25t): »Der Erwerber kann zwar das Kapital
  nicht mehr zurückverlangen, wenn die Fälligkeit inzwischen eingetreten ist, dann aber noch immer die bis zum Zeitpunkt der
  Fälligkeit aufgelaufenen Zinsen.« Satz `rechtsprechung_nach_faelligkeit_nur_zinsen` (`rueckforderung`). Der Volltext von
  3 Ob 123/13d (29. 10. 2013, ECLI:AT:OGH0002:2013:0030OB00123.13D.1029.000) stützt das auf den Wortlaut des § 14
  Abs 1, die Materialien (RV 312 BlgNR 20. GP 26), die Lehre und die Generalprävention und rechnet den Zinsenlauf vom Zahlungstag
  bis zum „Tag vor Eintritt der Fälligkeit“. Anwendung: Zählt man beide Endtage mit, sind das so viele Tage, wie `rueckforderung`
  zählt (Fälligkeitstag minus Zahlungstag); die Tabelle der Entscheidung nennt je Teilzahlung nur den Zahlungstag und den „Tag vor
  Fälligkeit“, die Zählung der Tage ist die des Modells. 7 Ob 177/25t (17. 12. 2025,
  ECLI:AT:OGH0002:2025:0070OB00177.25T.1217.000) bestätigt: Der Rückforderungsanspruch ist von einem Rücktritt unabhängig
  (RS0129152 [T1]).
* **OGH RS0132450** (8 Ob 121/18d, ECLI:AT:OGH0002:2018:RS0132450): »Eine gegen das BTVG verstoßende Zahlung iSd § 14 Abs 1
  BTVG liegt insbesondere dann vor, wenn sie ohne ausreichende Sicherheit (§ 7 Abs 4 BTVG) oder verfrüht entgegen dem
  Ratenplan geleistet wurde.« Das Modell fasst beide Fälle in `pruefen` (Sicherung fehlt: Höchstbetrag null; verfrüht: über
  dem Höchstbetrag des erreichten Abschnitts).
* **OGH RS0119704** (8 Ob 113/04g, ECLI:AT:OGH0002:2005:RS0119704): »Für die Fälligkeit im Sinne des § 10 Abs 3 BTVG ist das
  Vorliegen einer Baubewilligung nicht erforderlich.« Das geht über den Wortlaut hinaus (lit a spricht von „Baubeginn auf Grund
  einer rechtskräftigen Baubewilligung“); `hoechstProzentVorBaubeginn` fragt deshalb keine Baubewilligung ab. Die Entscheidung
  (8 Ob 113/04g, 17. 2. 2005) erging zur damals geltenden Fassung (erste Rate 30 % bei Übertragung von Wohnungseigentum); der
  Rechtssatz ist im RIS
  zuletzt mit 25. 10. 2018 verzeichnet.
* **OGH RS0134870** (10 Ob 29/24y, ECLI:AT:OGH0002:2024:RS0134870): »Das Optionsentgelt ist nach § 7 Abs 1 BTVG zu sichern und
  diese Sicherungspflicht endet bis zur Sicherung der Erlangung der vereinbarten Rechtsstellung auch nicht.« Gesichtet; Options-
  und Reservierungsentgelte sind nicht eigens modelliert.
* Als Quellen, die das Modell stützen, ohne über den Wortlaut hinauszugehen: **OGH RS0119703** (8 Ob 113/04g,
  ECLI:AT:OGH0002:2005:RS0119703): »Wesentlich ist nur, ob die Zahlungen inhaltlich den gesetzlichen Vorgaben entsprechen.«
  (`pruefen` sieht nur Beträge und Bauabschnitte, keine Bezeichnung der Zahlung); **OGH RS0134751** (4 Ob 158/23y,
  ECLI:AT:OGH0002:2024:RS0134751): »Der Wortlaut von § 10 Abs 3 BTVG stellt klar, dass die Rate nach dessen Abs 2 Z 1 bzw 3
  lit a zwingend die erste Rate sein muss.« (so im Rechtssatz; § 10 Abs 3 nennt „Abs. 2 Z 1 lit. a und Z 2 lit. a“).

VwGH und VfGH (22. 12. 2026): keine Rechtssätze zum Suchwort ‚BTVG‘ und zur Norm `BTVG §10`; Entscheidungstexte zum Suchwort
‚BTVG‘: VfGH 0, VwGH 9 (eine mit BTVG-Normen, Ra 2018/04/0175 zu § 2; die übrigen nicht gelesen).

## Befunde

* **Ohne Anmerkung der Einräumung von Wohnungseigentum ist nichts fällig** (`ohne_anmerkung_nichts_faellig`): Bei einem
  Wohnungseigentumsobjekt sperrt § 37 Abs 1 WEG 2002 jede Zahlung bis zur Anmerkung nach § 40 Abs 2 WEG 2002, auch wenn die
  Sicherung nach dem BTVG (etwa eine Garantie nach § 8) vorliegt.
* **Beide Ratenpläne lassen genau 2 % für die Zeit nach Ablauf von drei Jahren ab der Übergabe übrig** (ohne Garantie oder
  Versicherung, sonst siehe Lesarten) (`rest_zwei_prozent`): 15 + 35 + 20 + 12 +
  12 + 4 = 98 und 10 + 30 + 20 + 12 + 17 + 9 = 98. Der Rest des § 10 Abs 2 lit g ist damit so hoch wie der Mindest-Haftrücklass
  des § 4 Abs 4 (`rest_gleich_mindesthaftruecklass`); das ist eine Beobachtung an den Zahlen, das Gesetz verknüpft die beiden
  nicht ausdrücklich, außer dass lit g auf § 4 Abs 4 verweist.
* **Ratenplan B verlangt nie mehr als Ratenplan A, und A ist höchstens 10 Prozentpunkte voraus** (`b_nie_mehr_als_a`,
  `vorsprung_a_hoechstens_zehn`): Nach dem Rohbau bis zur Fassade beträgt der Vorsprung genau 10 Punkte
  (`vorsprung_genau_zehn`), nach der Bezugsfertigstellung 5, ab der Gesamtanlage null. Die Zusatzsicherheit, die § 9 Abs 4 bei Plan A und dringendem
  Wohnbedürfnis verlangt, beträgt mindestens 10 % des Preises, also genau den größten Vorsprung
  (`zusatzsicherheit_deckt_vorsprung`). Auch das ist ein Vergleich der Zahlen, keine Aussage des Gesetzes über den Zweck;
  ausgewiesen: Diese Sätze rechnen die Tabelle des § 10 Abs 2 Abschnitt für Abschnitt nach.
* **Wer Plan B einhält, hält Plan A ein** (`konform_b_dann_konform_a`), für jeden Preis, jeden Betrag und jeden Bauabschnitt,
  unter den Annahmen des Satzes: Die Sicherungen liegen vor (bei Plan A samt der Zusatzsicherheit des § 9 Abs 4, wo sie
  erforderlich ist; sie steckt in der Eingabe `sicherungLiegtVor`), keine Garantie nach lit g, Abschnitte der Reihe nach.
* **Fällig heißt nicht: jetzt zu zahlen** (`rechtsprechung_faellig_heisst_nicht_zahlen`): Die bei Fertigstellung der
  Gesamtanlage fällige Rate darf ein Verbraucher nach OGH RS0129938 trotzdem zurückhalten, nach 1 Ob 121/14x (vom Rechtssatz
  verkürzt wiedergegeben) bei ins Gewicht fallenden, unbehobenen Mängeln (Wertung, Voraussetzungen nach 1 Ob 121/14x und
  4 Ob 128/23m siehe Rechtsprechung). Für frühere
  Raten (RS0134756: „kann sich auch […] erstrecken“) und für Erwerber, die keine Verbraucher sind, bleibt es offen; wie viel
  zurückbehalten werden darf, ist nicht modelliert.
* **Geltungsbereich mit Schwelle** (`anwendbar_grenze`): Bei 80 m² Nutzfläche sind 12 000 € Vorauszahlung noch außerhalb des
  BTVG, 12 000,01 € innerhalb; mehr Vorauszahlung macht nie aus einem erfassten Vertrag einen freien (`anwendbar_monoton`).

## Lesarten

* **§ 37 Abs 1 WEG 2002 neben dem BTVG:** § 1 Abs 2 Satz 1 BTVG lässt „Andere Vorschriften, die für den Erwerber günstiger sind“,
  unberührt. Das Modell rechnet die Fälligkeitssperre zusätzlich zum Ratenplan: Ist sie nicht aufgehoben, ist jede Zahlung über
  null `ueberschritten`.
* **Rest bei Garantie (§ 10 Abs 2 lit g):** Hat der Bauträger die Gewährleistung durch Garantie oder Versicherung gesichert,
  bindet lit g den Rest nicht an die drei Jahre; einen anderen Termin nennt § 10 nicht. Vor der Fertigstellung der Gesamtanlage
  hält das Modell an den Höchstsätzen der lit a bis e fest (§ 10 Abs 1: Raten „jeweils erst nach Abschluß der […] Bauabschnitte“).
  Nach der Gesamtanlage und vor Ablauf von drei Jahren ab der Übergabe sagt es nur, was sicher ist: bis 98 % „eingehalten“,
  über 100 % „überschritten“, dazwischen `Ergebnis.offen` (`garantie_rest_offen`). Nach Ablauf der drei Jahre ist der ganze
  Preis auch bei Garantie „eingehalten“: Die Garantie lässt nach dem Wortlaut nur die Bindung an die drei Jahre wegfallen, sie
  schiebt den Rest nicht über sie hinaus (Lesart; `garantie_nach_drei_jahren`).
* **Reihenfolge der Abschnitte:** `erreicht` ist der späteste Abschnitt, bis zu dem alle Abschnitte der lit a bis g abgeschlossen
  sind. Werden Abschnitte außer der Reihe fertig (etwa Fassade vor den Rohinstallationen, vorzeitige Übergabe nach lit e), ist
  die Summe der Raten der tatsächlich abgeschlossenen Abschnitte maßgeblich; das rechnet das Modell nicht, mit dem kürzeren
  geschlossenen Anfang ist es strenger als das Gesetz.
* **Zusatzsicherheit in der Sicherung:** Das Modell zählt die Zusatzsicherheit des § 9 Abs 4 zu den „Sicherungen des Erwerbers“
  im Sinn des § 7 Abs 4; fehlt sie, wo sie erforderlich ist, ist `sicherungLiegtVor` falsch einzugeben.
* **Vor Baubeginn (§ 10 Abs 3):** Ob der hohe Wert der Liegenschaft „eine ausreichende Sicherheit bietet“, ist eine Wertung
  (`hoherWertReicht`), voreingestellt `offen`. Bei `ja` darf höchstens die erste Rate fällig werden. Über der ersten
  Rate ist es bei jeder Antwort `ueberschritten`, auch bei offener Wertung (feststehend schlägt offen,
  `vor_baubeginn_feststehender_mangel`).
* **Bezugspunkt der Prüfung:** `gezahltCent` kann verlangte oder schon gezahlte Beträge enthalten; „verfrüht“ im Sinn des § 14
  Abs 1 (RS0132450) ist nur eine Zahlung, die verlangte, aber nicht gezahlte Summe ist nur „nicht fällig“.
* **Geldlasten (§ 10 Abs 5):** Die Übernahme von Geldlasten zählt wie eine Zahlung auf den Preis (`pruefenMitGeldlasten`).
* **Zinsenlauf (§ 14 Abs 1 mit RS0129152):** Ohne Fälligkeit zählt das Modell die Zinstage vom Zahlungstag bis zum
  Rückzahlungstag; diesen Endpunkt nennt § 14 nicht ausdrücklich.

## Spannungen

### Fälligkeit nach dem Ratenplan schließt das Zurückbehaltungsrecht wegen Mängeln nicht aus
**Art:** Ergänzung

**Wortlaut:** § 10 Abs 1 BTVG: „Bei der Zahlung nach Ratenplan ist der vereinbarte Preis in Raten zu entrichten, die
jeweils erst nach Abschluß der in Abs. 2 festgelegten Bauabschnitte fällig werden.“ (`NOR40097190`). § 10 Abs 2 legt
die Höchstteile des Preises je Bauabschnitt fest (lit f: nach Fertigstellung der Gesamtanlage); zu einem
Zurückbehaltungsrecht wegen Mängeln sagt der Wortlaut des § 10 nichts. Die Rechtsprechung stützt die Ergänzung auf § 1052
ABGB; dessen Satz 2 (im RIS am 13. 12. 2026 gelesen) lautet: „Auch der zur Vorausleistung Verpflichtete kann seine Leistung
bis zur Bewirkung oder Sicherstellung der Gegenleistung verweigern, wenn diese durch schlechte Vermögensverhältnisse des
anderen Teiles gefährdet ist, die ihm zur Zeit des Vertragsabschlusses nicht bekannt sein mußten.“ Mängel nennt der
Wortlaut des Satzes 2 nicht; die Rechtssätze nennen nur „§ 1052 ABGB“.

**Rechtsprechung:** OGH RS0129938 (1 Ob 121/14x, 22. 10. 2014, `ECLI:AT:OGH0002:2014:RS0129938`; zuletzt 4 Ob 128/23m,
4. 4. 2024): „Auch bei Vereinbarung der Zahlung nach Ratenplan gemäß § 10 BTVG kann jedenfalls ein Verbraucher die
Zahlung der letzten, bei Fertigstellung der Gesamtanlage fälligen, Kaufpreisrate nach § 1052 ABGB verweigern, wenn der
Bauträger die vorhandenen Mängel nicht behebt.“ Der Volltext von 1 Ob 121/14x
(`ECLI:AT:OGH0002:2014:0010OB00121.14X.1022.000`) verlangt ins Gewicht fallende Mängel und nimmt Fälle aus, in denen der
Übernehmer die angebotene Verbesserung verweigert oder aus unsachlichen Gründen unzumutbar verzögert; 4 Ob 128/23m
(`ECLI:AT:OGH0002:2024:0040OB00128.23M.0404.000`, Rz 9, 17, 21) nennt den Rechtssatz „insoweit etwas verkürzend“ und
begrenzt die Zurückbehaltung durch das Schikaneverbot und die nötige Mitwirkung des Erwerbers. 1 Ob 121/14x selbst: „Auch
wenn das BTVG selbst dazu keine ausdrückliche Regelung enthält, ergibt sich schon aus dem klaren Regelungszweck der dem
Schutz des Erwerbers dienenden Bestimmungen, dass seine Rechtsposition nicht gegenüber allgemeinen privatrechtlichen
Vorschriften verschlechtert werden soll.“ Die Entscheidung gibt die Materialien (ErläutRV 312 BlgNR 20. GP 23) dahin
wieder, dass „es den allgemeinen Bestimmungen (und der vertraglichen Vereinbarung) überlassen bleibe, inwieweit Mängel die
Erwerber berechtigen, Teile des vereinbarten Entgelts zurückzubehalten“, und nennt „das Leistungsverweigerungsrecht nach
§ 1052 Satz 2 ABGB“ (als in der Literatur „allgemein vertreten“). Die Zurückbehaltung betrifft die letzte Rate „abgesehen vom
Haftrücklassbetrag“.
Für frühere Raten OGH RS0134756 (4 Ob 128/23m, `ECLI:AT:OGH0002:2024:RS0134756`): „Das Zurückbehaltungsrecht des Erwerbers
nach § 1052 ABGB in Hinblick auf einen Ratenplan nach § 10 BTVG kann sich auch auf frühere als die letzte der Raten
erstrecken.“ In 4 Ob 128/23m (Rz 11, 13, 15) ging es um einen nach Übergabe noch offenen Teil der vorletzten Rate (lit e); Rz 11
verweist zutreffend darauf, dass schon 1 Ob 121/14x im Sachverhalt auch einen offenen Restbetrag der Rate nach
Bezugsfertigstellung betraf (in der rechtlichen Beurteilung von 1 Ob 121/14x noch nicht eigens abgegrenzt).

**Modell:** Das Modell trennt Fälligkeit nach dem Ratenplan (`pruefen`) und Zahlbarkeit bei Mängeln (`zahlungVerlangbar`)
und folgt der Rechtsprechung: Bei der letzten, nach lit f fälligen Rate eines Verbrauchers liefert `zahlungVerlangbar`
`Verlangbar.zurueckbehaltung`, wenn die Wertung für tragende Mängel (Voraussetzungen nach 1 Ob 121/14x und 4 Ob 128/23m)
bejaht ist; ist sie bejaht, bleiben frühere Raten und Nicht-Verbraucher `Verlangbar.offen`. Der Haftrücklassbetrag und
die Höhe der zurückbehaltenen Summe sind nicht modelliert. Der Unterschied am Beispiel:
`rechtsprechung_faellig_heisst_nicht_zahlen` (Plan B, 400 000 €, Gesamtanlage fertig, 98 % verlangt: nach § 10
`Ergebnis.eingehalten`, nach `zahlungVerlangbar` bei tragenden Mängeln `Verlangbar.zurueckbehaltung`).

## Mutationstest

`tools/mutiere.py`, `-j 1`, 22. Dezember 2026, nach der Behebung der Review-Befunde nur die dabei geänderten Definitionen: `wegSperrt`, `pruefen`, `gesichert`, `zusatzSicherheitGenuegt`, `haftruecklassPflichtErfuellt`, `haftruecklassZeitraum`, `garantZulaessig`: 53 gültige Mutanten, 52 getötet. Überlebend nur in der Hilfsdefinition `gesichert` die Anmerkung `some true` → `none` (gleichwertig: beide sperren nicht).

## Nicht modelliert

* Der „jeweilige“ Basiszinssatz des § 14 Abs 1 kann sich während des Zinsenlaufs ändern; das Modell nimmt einen Wert.
* Die rechtskräftige Baubewilligung bei lit a: Wer `erreicht := some .baubeginn` eingibt, setzt sie voraus.
* Die Höhe des zurückzufordernden Betrags: verfrüht ist nur der Teil über dem Höchstbetrag (im Musterfall der Unterschied); das
  Modell sagt, ob eine Zahlung verfrüht ist, und rechnet den Teil nicht aus.
* Die schuldrechtliche und die pfandrechtliche Sicherung, die Lastenfreistellung und § 7 Abs 6 (`BTVG.Sicherung`), der Treuhänder
  (`BTVG.Treuhaender`); ob eine Sicherung vorliegt, ist hier Eingabe (`sicherungLiegtVor`). Ein Teilbetrag („wenn und soweit“):
  `BTVG.Sicherung.faelligNachSicherung`.
* Ob ein Bauabschnitt „fertiggestellt“ ist (etwa die Bezugsfertigstellung ohne vollständige Fertigstellungsanzeige nach der NÖ
  Bauordnung, OGH 7 Ob 177/25t; ein Rechtsmangel wie fremdes Vorbehaltseigentum an der Heizungsanlage, OGH RS0135237), ist
  Eingabe: der erreichte Abschnitt. Nach § 13 Abs 1 BTVG ist der Abschluss eines Bauabschnitts nach dem Fertigstellungsgrad der
  Hauptanlage zu beurteilen (bei mehreren selbständigen Bauwerken nach dem Bauwerk, auf das sich der Anspruch bezieht); auch
  das steckt in der Eingabe. Gewöhnliche Mängel hindern den Abschluss eines Abschnitts nicht (3 Ob 123/13d Punkt 10.3 mit
  RS0119706: Gewährleistungsansprüche „also der Annahme der Fertigstellung einzelner Bauabschnitte nicht
  entgegenstehen“); ob gravierende Mängel ihn
  hindern, lassen 3 Ob 123/13d und 7 Ob 177/25t (Rz 19) offen. Das Modell behandelt Mängel nur über die Zurückbehaltung
  (`zahlungVerlangbar`); wer meint, ein gravierender Mangel hindere den Abschnitt, gibt einen früheren Abschnitt ein.
* Der Ratenplan setzt nach § 9 Abs 1 einen Vertrag über den Erwerb des Eigentums, des Wohnungseigentums oder des Baurechts voraus;
  für Bestand- und sonstige Nutzungsrechte (§ 2 Abs 1) ist er so nicht vorgesehen. `pruefen` fragt die Vertragsart nicht ab.
* Welche Zahlungen für die Schwelle des § 1 Abs 1 zählen (Satz 2: auch Sonder- und Zusatzleistungen): Eingabe
  zahlungenCent. Ob der Erwerber Verbraucher ist und § 1 Abs 2 eine abweichende Vereinbarung ausschließt, prüft das Modell
  nicht; es rechnet mit den Regeln des Gesetzes.
* § 7 Abs 1 bis 3 und 5 (`BTVG.Sicherung`), § 4 Abs 1 bis 3 (`BTVG.Vertrag`), §§ 15 bis 17 (`BTVG.Haftung`).
* Die Zuordnung der Bauabschnitte bei der durchgreifenden Erneuerung von Altbauten (§ 10 Abs 4, RS0119705) ist Teil der Eingabe
  `erreicht`.
* Höhe des Basiszinssatzes (Eingabe in Basispunkten, kein Wert aus einer Kundmachung), Zinseszinsen und Tageszählung der
  Zinsen in Geld; Beginn der dreijährigen Verjährung (§ 14 Abs 2 nennt ihn nicht).
* Wann ein Mangel die Zurückbehaltung früherer Raten trägt (RS0134756): `offen`; Unternehmer als Erwerber (RS0129938 spricht
  von „jedenfalls ein Verbraucher“): `offen`.
* Preisgleitung, Form und Rücktritt des Bauträgers (`BTVG.Vertrag`); der Rücktritt des Erwerbers steht in
  `BTVG/Ruecktritt.lean`.
* Ob eine Zusatzsicherheit alle Nachteile des § 9 Abs 4 Satz 3 deckt (Wertung, Eingabe von `zusatzSicherheitGenuegt`).
* Ob das Objekt ein Wohnungseigentumsobjekt ist und ob die Anmerkung eingetragen ist (Tatsachen, Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 4 Abs 4, 7 Abs 4, 9 Abs 4, 10, 14 BTVG, OGH RS0129938, RS0134756, RS0129152, RS0132450 | `rest_zwei_prozent`, `ohne_anmerkung_nichts_faellig`, `b_nie_mehr_als_a`, `zusatzsicherheit_deckt_vorsprung`, `konform_b_dann_konform_a`, `vor_baubeginn_feststehender_mangel`, `rechtsprechung_faellig_heisst_nicht_zahlen`

/-! ## Zulässige Garanten (§ 8 Abs 3; auch für § 4 Abs 4 und § 9 Abs 4) -/

namespace AustrianLawLean.BTVG.Sicherung

/-- § 8 Abs 3: zulässige Garanten. -/
inductive Garant where
  /-- Kreditinstitut, zur Geschäftsausübung im Inland berechtigt. -/
  | kreditinstitutInland
  /-- Versicherungsunternehmen, zur Geschäftsausübung im Inland berechtigt. -/
  | versicherungInland
  /-- Inländische Gebietskörperschaft. -/
  | inlaendischeGebietskoerperschaft
  /-- Jeder andere. -/
  | andere
  deriving DecidableEq, Repr

/-- § 8 Abs 3: Ist der Garant zulässig?
    @key p8/abs3 -/
def garantZulaessig : Garant → Bool
  | .andere => false
  | _ => true

/-- § 8 Abs 3: nur die drei genannten Garanten. -/
theorem garant_ausgaenge :
    garantZulaessig .kreditinstitutInland = true ∧ garantZulaessig .versicherungInland = true ∧
    garantZulaessig .inlaendischeGebietskoerperschaft = true ∧ garantZulaessig .andere = false := by decide

end AustrianLawLean.BTVG.Sicherung

namespace AustrianLawLean.BTVG.Ratenplan

open Grundlagen.Wertung (Wertung)

/-! ## Geltungsbereich (§ 1 Abs 1) -/

/-- § 1 Abs 1 Satz 1: Das BTVG gilt, wenn der Erwerber vor der Fertigstellung vereinbarungsgemäß „mehr als 150 Euro pro
    Quadratmeter Nutzfläche“ zahlen muss. zahlungenCent: alle vor der Fertigstellung vereinbarten Zahlungen, nach Satz 2
    auch die für Sonder- und Zusatzleistungen (Eingabe; was im Einzelnen mitzählt, ist nicht modelliert); nutzflaecheHundertstelM2: Nutzfläche in Hundertstel Quadratmeter. 150 € je m² sind 150 Cent je
    Hundertstel Quadratmeter.
    @key 10003474/p1/abs1/satz1 -/
def anwendbar (zahlungenCent nutzflaecheHundertstelM2 : Nat) : Bool :=
  decide (zahlungenCent > 150 * nutzflaecheHundertstelM2)

/-- § 1 Abs 1: Bei 80 m² (8 000 Hundertstel m²) sind 12 000 € noch nicht „mehr als 150 Euro pro Quadratmeter“, ein Cent mehr
    schon. -/
theorem anwendbar_grenze : anwendbar 1200000 8000 = false ∧ anwendbar 1200001 8000 = true := by decide

/-- § 1 Abs 1: Mehr Vorauszahlung bei gleicher Fläche nimmt einen Vertrag nie aus dem BTVG heraus, für alle Beträge und
    Flächen. -/
theorem anwendbar_monoton (z z' f : Nat) (h : z ≤ z') (ha : anwendbar z f = true) : anwendbar z' f = true := by
  simp only [anwendbar, decide_eq_true_eq] at *
  omega

/-- Beispiel zu `anwendbar_monoton`: 80 m², aus 12 000,01 € werden 20 000 € Vorauszahlung; das BTVG gilt weiter. -/
example : anwendbar 2000000 8000 = true := anwendbar_monoton 1200001 2000000 8000 (by decide) (by decide)

/-! ## Die Ratenpläne (§ 10 Abs 2) -/

/-- § 9 Abs 4 Satz 1 mit § 10 Abs 2 Z 1 und 2: die beiden Ratenpläne.
    @key 10003474/p9/abs4/satz1
    @key 10003474/p10/abs2 -/
inductive Plan where
  /-- § 10 Abs 2 Z 1: Ratenplan A. -/
  | a
  /-- § 10 Abs 2 Z 2: Ratenplan B. -/
  | b
  deriving DecidableEq, Repr

/-- § 10 Abs 2 lit a bis g: die Termine (Bauabschnitte), in ihrer Reihenfolge. -/
inductive Abschnitt where
  /-- lit a: „bei Baubeginn auf Grund einer rechtskräftigen Baubewilligung“. -/
  | baubeginn
  /-- lit b: „nach Fertigstellung des Rohbaus und des Dachs“. -/
  | rohbauDach
  /-- lit c: „nach Fertigstellung der Rohinstallationen“. -/
  | rohinstallationen
  /-- lit d: „nach Fertigstellung der Fassade und der Fenster einschließlich deren Verglasung“. -/
  | fassadeFenster
  /-- lit e: „nach Bezugsfertigstellung oder bei vereinbarter vorzeitiger Übergabe“. -/
  | bezugsfertig
  /-- lit f: „nach Fertigstellung der Gesamtanlage“. -/
  | gesamtanlage
  /-- lit g: „nach Ablauf von drei Jahren ab der Übergabe des eigentlichen Vertragsgegenstandes“. -/
  | dreiJahreNachUebergabe
  deriving DecidableEq, Repr

/-- Rang eines Abschnitts in der Reihenfolge des § 10 Abs 2 (lit a = 0 bis lit g = 6). Ausgewiesen: Hilfsfunktion. -/
def Abschnitt.rang : Abschnitt → Nat
  | .baubeginn => 0
  | .rohbauDach => 1
  | .rohinstallationen => 2
  | .fassadeFenster => 3
  | .bezugsfertig => 4
  | .gesamtanlage => 5
  | .dreiJahreNachUebergabe => 6

/-- § 10 Abs 2 Z 1 und 2, lit a bis f: der Prozentsatz der Rate je Abschnitt; für lit g null, der Rest steht in `rest`. -/
def rate : Plan → Abschnitt → Nat
  | .a, .baubeginn => 15
  | .a, .rohbauDach => 35
  | .a, .rohinstallationen => 20
  | .a, .fassadeFenster => 12
  | .a, .bezugsfertig => 12
  | .a, .gesamtanlage => 4
  | .b, .baubeginn => 10
  | .b, .rohbauDach => 30
  | .b, .rohinstallationen => 20
  | .b, .fassadeFenster => 12
  | .b, .bezugsfertig => 17
  | .b, .gesamtanlage => 9
  | _, .dreiJahreNachUebergabe => 0

/-- Alle Abschnitte in der Reihenfolge des § 10 Abs 2. Ausgewiesen: Hilfsliste. -/
def alleAbschnitte : List Abschnitt :=
  [.baubeginn, .rohbauDach, .rohinstallationen, .fassadeFenster, .bezugsfertig, .gesamtanlage, .dreiJahreNachUebergabe]

/-- Summe der lit a bis f eines Plans (in Prozent). -/
def summeAbisF (p : Plan) : Nat := (alleAbschnitte.map (rate p)).foldl (· + ·) 0

/-- § 10 Abs 2 lit g: „der Rest“, also 100 minus die Summe der lit a bis f. -/
def rest (p : Plan) : Nat := 100 - summeAbisF p

/-- § 10 Abs 2: der Teil des Preises (in Prozent), der nach Erreichen des Abschnitts `k` höchstens insgesamt fällig ist (die
    Raten aller Abschnitte bis `k`); nach lit g zusätzlich der Rest. -/
def kumuliert (p : Plan) (k : Abschnitt) : Nat :=
  (alleAbschnitte.filter (fun j => j.rang ≤ k.rang)).foldl (fun s j => s + rate p j) 0
    + (if k = .dreiJahreNachUebergabe then rest p else 0)

/-- § 10 Abs 2: Die Raten a bis f ergeben in beiden Plänen 98 %, der Rest nach lit g ist also in beiden Plänen 2 %, und nach
    lit g ist der ganze Preis erreicht. -/
theorem rest_zwei_prozent :
    summeAbisF .a = 98 ∧ summeAbisF .b = 98 ∧ rest .a = 2 ∧ rest .b = 2 ∧
    kumuliert .a .dreiJahreNachUebergabe = 100 ∧ kumuliert .b .dreiJahreNachUebergabe = 100 := by decide

/-- Die Tabelle der kumulierten Höchstsätze beider Pläne, Abschnitt für Abschnitt (ausgewiesen: ausgerechnet). -/
theorem kumuliert_tabelle :
    (alleAbschnitte.map (kumuliert .a)) = [15, 50, 70, 82, 94, 98, 100] ∧
    (alleAbschnitte.map (kumuliert .b)) = [10, 40, 60, 72, 89, 98, 100] := by decide

/-- Jeder Abschnitt steht in `alleAbschnitte` (ausgewiesen: Hilfssatz für die Sätze über alle Abschnitte). -/
theorem mem_alleAbschnitte (k : Abschnitt) : k ∈ alleAbschnitte := by cases k <;> decide

/-- § 10 Abs 2: Der fällige Höchstteil wächst mit dem Baufortschritt, in beiden Plänen und für alle Paare von Abschnitten. -/
theorem kumuliert_monoton (p : Plan) (k k' : Abschnitt) (h : k.rang ≤ k'.rang) : kumuliert p k ≤ kumuliert p k' := by
  cases p <;> cases k <;> cases k' <;> simp [Abschnitt.rang] at h <;> decide

/-- Beispiel zu `kumuliert_monoton`: Plan A, nach Rohbau und Dach (50 %) höchstens so viel wie nach der Fassade (82 %). -/
example : kumuliert .a .rohbauDach ≤ kumuliert .a .fassadeFenster := kumuliert_monoton .a .rohbauDach .fassadeFenster (by decide)

/-- **Befund:** Ratenplan B verlangt in keinem Abschnitt mehr als Ratenplan A. -/
theorem b_nie_mehr_als_a (k : Abschnitt) : kumuliert .b k ≤ kumuliert .a k := by
  cases k <;> decide

/-- Beispiel zu `b_nie_mehr_als_a`: nach Bezugsfertigstellung 89 % in Plan B, 94 % in Plan A. -/
example : kumuliert .b .bezugsfertig ≤ kumuliert .a .bezugsfertig := b_nie_mehr_als_a .bezugsfertig

/-- **Befund:** Ratenplan A ist Ratenplan B in keinem Abschnitt mehr als 10 Prozentpunkte voraus. -/
theorem vorsprung_a_hoechstens_zehn (k : Abschnitt) : kumuliert .a k ≤ kumuliert .b k + 10 := by
  cases k <;> decide

/-- Beispiel zu `vorsprung_a_hoechstens_zehn`: nach den Rohinstallationen 70 % in Plan A, 60 % + 10 in Plan B. -/
example : kumuliert .a .rohinstallationen ≤ kumuliert .b .rohinstallationen + 10 :=
  vorsprung_a_hoechstens_zehn .rohinstallationen

/-- Der Vorsprung von 10 Punkten wird erreicht (nach Rohbau, Rohinstallationen und Fassade) und verschwindet ab der
    Gesamtanlage; nach Baubeginn und nach der Bezugsfertigstellung sind es 5 Punkte. -/
theorem vorsprung_genau_zehn :
    kumuliert .a .rohbauDach = kumuliert .b .rohbauDach + 10 ∧
    kumuliert .a .rohinstallationen = kumuliert .b .rohinstallationen + 10 ∧
    kumuliert .a .fassadeFenster = kumuliert .b .fassadeFenster + 10 ∧
    kumuliert .a .baubeginn = kumuliert .b .baubeginn + 5 ∧
    kumuliert .a .bezugsfertig = kumuliert .b .bezugsfertig + 5 ∧
    kumuliert .a .gesamtanlage = kumuliert .b .gesamtanlage := by decide

/-! ## Haftrücklass (§ 4 Abs 4) und Zusatzsicherheit (§ 9 Abs 4) -/

/-- § 4 Abs 4: Haftrücklass „im Ausmaß von zumindest zwei vom Hundert des Preises“.
    @key 10003474/p4/abs4 -/
def mindestHaftruecklassProzent : Nat := 2

/-- § 4 Abs 4: Reicht ein Haftrücklass von ruecklassCent bei einem Preis von `preisCent`? -/
def haftruecklassReicht (preisCent ruecklassCent : Nat) : Bool :=
  decide (100 * ruecklassCent ≥ mindestHaftruecklassProzent * preisCent)

/-- § 4 Abs 4: Bei 300 000 € Preis reichen 6 000 €, 5 999,99 € nicht. -/
theorem haftruecklass_grenze :
    haftruecklassReicht 30000000 600000 = true ∧ haftruecklassReicht 30000000 599999 = false := by decide

/-- **Befund (Beobachtung an den Zahlen):** Der Rest nach § 10 Abs 2 lit g ist in beiden Plänen genau der Mindest-Haftrücklass
    des § 4 Abs 4. -/
theorem rest_gleich_mindesthaftruecklass : rest .a = mindestHaftruecklassProzent ∧ rest .b = mindestHaftruecklassProzent := by
  decide

/-- § 9 Abs 4 Satz 4: Die Zusatzsicherheit muss „mindestens 10 vom Hundert des vom Erwerber zu entrichtenden Preises
    betragen“.
    @key 10003474/p9/abs4/satz4 -/
def zusatzMindestProzent : Nat := 10

/-- Ergebnis der Frage, ob § 9 Abs 4 Satz 2 eine Zusatzsicherheit verlangt. -/
inductive Zusatz where
  /-- Zusatzsicherheit erforderlich (Plan A, dringendes Wohnbedürfnis). -/
  | erforderlich
  /-- Nach § 9 Abs 4 nicht erforderlich (Plan B oder kein dringendes Wohnbedürfnis). -/
  | nichtErforderlich
  /-- Plan A, aber ob der Erwerb dem dringenden Wohnbedürfnis dienen soll, ist nicht gewertet. -/
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 4 Satz 2: Zusatzsicherheit „[b]ei Zahlung nach Ratenplan A […], sofern der Erwerb der Deckung des dringenden
    Wohnbedürfnisses des Erwerbers oder eines nahen Angehörigen dienen soll“. Das dringende Wohnbedürfnis ist eine Wertung.
    @key 10003474/p9/abs4/satz2 -/
def zusatzsicherheit (p : Plan) (dringendesWohnbeduerfnis : Wertung) : Zusatz :=
  match p, dringendesWohnbeduerfnis with
  | .b, _ => .nichtErforderlich
  | .a, .ja => .erforderlich
  | .a, .nein => .nichtErforderlich
  | .a, .offen => .offen

/-- § 9 Abs 4: alle drei Ausgänge werden erreicht. -/
theorem zusatzsicherheit_ausgaenge :
    zusatzsicherheit .a .ja = .erforderlich ∧ zusatzsicherheit .a .nein = .nichtErforderlich ∧
    zusatzsicherheit .a .offen = .offen ∧ zusatzsicherheit .b .ja = .nichtErforderlich := by decide

/-- **Befund (Vergleich der Zahlen, ausgewiesen):** Die Mindesthöhe der Zusatzsicherheit (10 %) ist in jedem Abschnitt
    mindestens so groß wie der Vorsprung, den Plan A gegenüber Plan B an fälligen Zahlungen hat. Der Satz ist
    `vorsprung_a_hoechstens_zehn` mit der Zahl `zusatzMindestProzent`; über die Wirkung der Sicherheit sagt er nichts. -/
theorem zusatzsicherheit_deckt_vorsprung (k : Abschnitt) :
    kumuliert .a k ≤ kumuliert .b k + zusatzMindestProzent := vorsprung_a_hoechstens_zehn k

/-- Beispiel zu `zusatzsicherheit_deckt_vorsprung`: nach Rohbau und Dach 50 % in Plan A, 40 % in Plan B plus 10 % Zusatzsicherheit. -/
example : kumuliert .a .rohbauDach ≤ kumuliert .b .rohbauDach + zusatzMindestProzent :=
  zusatzsicherheit_deckt_vorsprung .rohbauDach

/-! ## Prüfung eines Zahlungsstands (§ 7 Abs 4, § 10 Abs 1 bis 3) -/

/-- Ergebnis der Prüfung, ob die bisher verlangten oder geleisteten Zahlungen den Ratenplan einhalten. -/
inductive Ergebnis where
  /-- Innerhalb des Höchstbetrags. -/
  | eingehalten
  /-- Über dem Höchstbetrag: nicht fällig; schon gezahlt, ist es verfrüht im Sinn von § 14 Abs 1 (OGH RS0132450). -/
  | ueberschritten
  /-- Das Modell entscheidet nicht (Wertung offen oder Termin des Rests bei Garantie nicht geregelt). -/
  | offen
  deriving DecidableEq, Repr

/-- Ein Zahlungsstand nach Ratenplan. -/
structure Stand where
  /-- § 9 Abs 4: vereinbarter Ratenplan. -/
  plan : Plan
  /-- Preis in Cent. -/
  preisCent : Nat
  /-- Insgesamt bisher verlangt oder gezahlt, in Cent. -/
  gezahltCent : Nat
  /-- Spätester Bauabschnitt, bis zu dem alle Abschnitte der Reihe nach abgeschlossen sind; `none`: vor Baubeginn. -/
  erreicht : Option Abschnitt
  /-- § 7 Abs 4: Liegen die Sicherungen des Erwerbers vor (bei Plan A samt der Zusatzsicherheit des § 9 Abs 4, wo sie
      erforderlich ist)? Tatsache, ohne Voreinstellung. -/
  sicherungLiegtVor : Bool
  /-- § 37 Abs 1 WEG 2002: `none`: kein Wohnungseigentumsobjekt; `some e`: Wohnungseigentumsobjekt, `e` = die Anmerkung nach
      § 40 Abs 2 WEG 2002 ist eingetragen. Tatsache, ohne Voreinstellung. -/
  wohnungseigentumAnmerkung : Option Bool
  /-- § 10 Abs 2 lit g: Gewährleistung durch Garantie oder Versicherung gesichert? Tatsache, ohne Voreinstellung. -/
  garantie : Bool
  /-- § 10 Abs 3: Bietet die grundbücherliche Sicherstellung wegen des hohen Werts der Liegenschaft ausreichende Sicherheit?
      Wertung. Vorausgesetzt ist, dass die Fälligkeit der ersten Rate vor Baubeginn vereinbart ist; sonst ‚nein‘ eingeben. -/
  hoherWertReicht : Wertung := .offen

/-- `gezahlt` liegt höchstens beim Anteil `prozent` von `preis` (Kreuzmultiplikation, keine Rundung). -/
def innerhalb (preisCent gezahltCent prozent : Nat) : Bool := decide (100 * gezahltCent ≤ prozent * preisCent)

/-- § 10 Abs 3: vor Baubeginn darf höchstens die erste Rate (lit a) fällig sein, und nur, wenn der hohe Wert der Liegenschaft
    ausreichende Sicherheit bietet; sonst nichts (§ 10 Abs 1: Raten erst „nach Abschluß der […] Bauabschnitte“). -/
def hoechstProzentVorBaubeginn (p : Plan) : Wertung → Option Nat
  | .ja => some (rate p .baubeginn)
  | .nein => some 0
  | .offen => none

/-- § 37 Abs 1 Satz 1 WEG 2002 (`WEG.BewerberAnsprueche.faellig37`): Sperrt die fehlende Anmerkung die Fälligkeit? -/
def wegSperrt : Option Bool → Bool
  | none => false
  | some e => decide (WEG.BewerberAnsprueche.faellig37 e .ja = .nein)

/-- § 7 Abs 4, § 10 Abs 1 bis 3: Prüfung eines Zahlungsstands. Ohne Sicherung ist nichts fällig (§ 7 Abs 4), ebenso bei einem
    Wohnungseigentumsobjekt ohne Anmerkung (§ 37 Abs 1 WEG 2002). Nach dem
    erreichten Abschnitt gilt der kumulierte Höchstsatz; bei Garantie (Lesart, siehe Kopf) ist der Rest zeitlich nicht
    gebunden, das Modell entscheidet nach der Gesamtanlage nur außerhalb des Spielraums von `rest`.
    @key 10003474/p7/abs4
    @key 10003474/p10/abs1
    @key 10003474/p10/abs3 -/
def pruefen (s : Stand) : Ergebnis :=
  if !s.sicherungLiegtVor || wegSperrt s.wohnungseigentumAnmerkung then
    (if s.gezahltCent = 0 then .eingehalten else .ueberschritten)
  else
    match s.erreicht with
    | none =>
      if s.gezahltCent = 0 then .eingehalten
      else match hoechstProzentVorBaubeginn s.plan s.hoherWertReicht with
        | some q => if innerhalb s.preisCent s.gezahltCent q then .eingehalten else .ueberschritten
        | none =>
          if innerhalb s.preisCent s.gezahltCent (rate s.plan .baubeginn) then .offen else .ueberschritten
    | some k =>
      let q := kumuliert s.plan k
      if innerhalb s.preisCent s.gezahltCent q then .eingehalten
      else if s.garantie && k = .gesamtanlage then
        (if innerhalb s.preisCent s.gezahltCent (q + rest s.plan) then .offen else .ueberschritten)
      else .ueberschritten

/-- Zahlungsstand mit Sicherung und ohne Garantie, nach Abschnitt `k`, Wohnungseigentumsobjekt mit eingetragener Anmerkung
    (Hilfsdefinition, ausgewiesen). -/
def gesichert (p : Plan) (preisCent gezahltCent : Nat) (k : Abschnitt) : Stand :=
  { plan := p, preisCent := preisCent, gezahltCent := gezahltCent, erreicht := some k, sicherungLiegtVor := true,
    wohnungseigentumAnmerkung := some true, garantie := false }

/-- Musterfall: Preis 400 000 €, Sicherung liegt vor, Wohnungseigentumsobjekt mit Anmerkung, keine Garantie, Rohbau und Dach fertig. -/
def muster (p : Plan) (gezahltCent : Nat) : Stand :=
  { plan := p, preisCent := 40000000, gezahltCent, erreicht := some .rohbauDach, sicherungLiegtVor := true,
    wohnungseigentumAnmerkung := some true, garantie := false }

/-- § 10 Abs 2 Z 2 lit a und b: Nach Rohbau und Dach sind in Plan B 40 % fällig, bei 400 000 € also 160 000 €; ein Cent mehr ist
    verfrüht. In Plan A ist die Grenze 50 %, 200 000 €. -/
theorem ratenplan_grenze :
    pruefen (muster .b 16000000) = .eingehalten ∧ pruefen (muster .b 16000001) = .ueberschritten ∧
    pruefen (muster .a 20000000) = .eingehalten ∧ pruefen (muster .a 20000001) = .ueberschritten := by decide

/-- § 7 Abs 4: Ohne Sicherung ist schon ein Cent zu viel; nichts zu zahlen ist eingehalten. -/
theorem ohne_sicherung_nichts_faellig :
    pruefen { muster .b 1 with sicherungLiegtVor := false } = .ueberschritten ∧
    pruefen { muster .b 0 with sicherungLiegtVor := false } = .eingehalten := by decide

/-- § 37 Abs 1 WEG 2002: Ohne Anmerkung ist bei einem Wohnungseigentumsobjekt jeder Betrag über null nicht fällig, für jeden
    Stand, auch bei vorliegender Sicherung. -/
theorem ohne_anmerkung_nichts_faellig (s : Stand) (h : s.wohnungseigentumAnmerkung = some false) (hz : 0 < s.gezahltCent) :
    pruefen s = .ueberschritten := by
  have : s.gezahltCent ≠ 0 := by omega
  simp [pruefen, wegSperrt, WEG.BewerberAnsprueche.faellig37, h, this]

/-- Beispiel zu `ohne_anmerkung_nichts_faellig`: ein Cent nach Rohbau und Dach ohne Anmerkung; nichts zu zahlen ist eingehalten,
    ein Nicht-Wohnungseigentumsobjekt braucht die Anmerkung nicht. -/
theorem anmerkung_grenzfaelle :
    pruefen { muster .b 1 with wohnungseigentumAnmerkung := some false } = .ueberschritten ∧
    pruefen { muster .b 0 with wohnungseigentumAnmerkung := some false } = .eingehalten ∧
    pruefen { muster .b 16000000 with wohnungseigentumAnmerkung := none } = .eingehalten ∧
    pruefen { muster .b 16000000 with wohnungseigentumAnmerkung := some true } = .eingehalten := by decide

/-- § 10 Abs 3: Vor Baubeginn ist ohne Wertung nichts entschieden, mit `ja` sind in Plan A 15 % zulässig, mit ‚nein‘ nichts. -/
theorem vor_baubeginn :
    pruefen { muster .a 6000000 with erreicht := none } = .offen ∧
    pruefen { muster .a 6000000 with erreicht := none, hoherWertReicht := .ja } = .eingehalten ∧
    pruefen { muster .a 6000001 with erreicht := none, hoherWertReicht := .ja } = .ueberschritten ∧
    pruefen { muster .a 1 with erreicht := none, hoherWertReicht := .nein } = .ueberschritten := by decide

/-- **Feststehend schlägt offen (§ 10 Abs 3, Issue #777):** Vor Baubeginn und mit offener Wertung (`hoherWertReicht`) ist
    jeder Betrag über der ersten Rate (Plan A: 15 %, Plan B: 10 % des Preises, bei 400 000 € also 60 000 € und 40 000 €)
    `ueberschritten`, nicht `offen`: Mehr als die erste Rate ist vor Baubeginn nach beiden Antworten auf die Wertung nicht
    fällig. Genau die erste Rate ist offen (je nach Wertung eingehalten oder überschritten), ein Cent mehr nicht mehr;
    nichts zu zahlen ist eingehalten. -/
theorem vor_baubeginn_feststehender_mangel :
    pruefen { muster .a 6000001 with erreicht := none } = .ueberschritten ∧
    pruefen { muster .a 6000000 with erreicht := none } = .offen ∧
    pruefen { muster .b 4000001 with erreicht := none } = .ueberschritten ∧
    pruefen { muster .b 4000000 with erreicht := none } = .offen ∧
    pruefen { muster .b 1 with erreicht := none } = .offen ∧
    pruefen { muster .b 0 with erreicht := none } = .eingehalten := by decide

/-- Lesart zu § 10 Abs 2 lit g bei Garantie: zwischen 98 % und 100 % nach der Gesamtanlage entscheidet das Modell nicht (beide
    Kanten); vor der Gesamtanlage gilt auch mit Garantie der Höchstsatz (nach Bezugsfertigstellung in Plan B 89 %). -/
theorem garantie_rest_offen :
    pruefen { muster .b 39200000 with erreicht := some .gesamtanlage, garantie := true } = .eingehalten ∧
    pruefen { muster .b 39200001 with erreicht := some .gesamtanlage, garantie := true } = .offen ∧
    pruefen { muster .b 39200001 with erreicht := some .gesamtanlage, garantie := false } = .ueberschritten ∧
    pruefen { muster .b 40000000 with erreicht := some .gesamtanlage, garantie := true } = .offen ∧
    pruefen { muster .b 40000001 with erreicht := some .gesamtanlage, garantie := true } = .ueberschritten ∧
    pruefen { muster .b 35600001 with erreicht := some .bezugsfertig, garantie := true } = .ueberschritten := by decide

/-- Lesart zu § 10 Abs 2 lit g bei Garantie: Nach Ablauf von drei Jahren ab der Übergabe ist der ganze Preis auch mit Garantie
    eingehalten, ein Cent darüber nicht. -/
theorem garantie_nach_drei_jahren :
    pruefen { muster .b 40000000 with erreicht := some .dreiJahreNachUebergabe, garantie := true } = .eingehalten ∧
    pruefen { muster .b 40000001 with erreicht := some .dreiJahreNachUebergabe, garantie := true } = .ueberschritten := by
  decide

/-- **Befund:** Wer Ratenplan B einhält, hält auch Ratenplan A ein, für jeden Preis, jeden Betrag und jeden Abschnitt (bei
    Sicherung, ohne Garantie). -/
theorem konform_b_dann_konform_a (preis gezahlt : Nat) (k : Abschnitt)
    (h : pruefen (gesichert .b preis gezahlt k) = .eingehalten) :
    pruefen (gesichert .a preis gezahlt k) = .eingehalten := by
  have hk := b_nie_mehr_als_a k
  simp only [gesichert, pruefen, wegSperrt, WEG.BewerberAnsprueche.faellig37, innerhalb, ↓reduceIte, reduceCtorEq,
    decide_false, Bool.not_true, Bool.or_false, Bool.false_eq_true, Bool.false_and] at h ⊢
  split at h
  · rename_i hb
    have hb' := of_decide_eq_true hb
    have : 100 * gezahlt ≤ kumuliert .a k * preis :=
      Nat.le_trans hb' (Nat.mul_le_mul_right preis hk)
    simp [this]
  · exact absurd h (by decide)

/-- Beispiel zu `konform_b_dann_konform_a`: Preis 300 000 €, 120 000 € nach Rohbau und Dach halten Plan B ein, also auch Plan A. -/
example : pruefen (gesichert .a 30000000 12000000 .rohbauDach) = .eingehalten :=
  konform_b_dann_konform_a 30000000 12000000 .rohbauDach (by decide)

/-- § 9 Abs 4 Satz 4: Reicht die Zusatzsicherheit von `summeCent` beim Preis `preisCent`? -/
def zusatzHoeheReicht (preisCent summeCent : Nat) : Bool := decide (zusatzMindestProzent * preisCent ≤ 100 * summeCent)

/-- § 9 Abs 4 Satz 4: Bei 300 000 € Preis reichen 30 000 €, ein Cent weniger nicht. -/
theorem zusatzhoehe_grenze :
    zusatzHoeheReicht 30000000 3000000 = true ∧ zusatzHoeheReicht 30000000 2999999 = false := by decide

/-- § 9 Abs 4 Satz 2 bis 4: Genügt die Zusatzsicherheit? Der Garant muss einer der in § 8 Abs 3 genannten Rechtsträger sein, die
    Höhe mindestens 10 % des Preises, und sie muss „alle vermögenswerten Nachteile sichern“, die aus Verzögerung oder Einstellung
    wegen Insolvenz erwachsen (`alleNachteileGedeckt`, Wertung).
    @key 10003474/p9/abs4/satz3 -/
def zusatzSicherheitGenuegt (preisCent summeCent : Nat) (garant : BTVG.Sicherung.Garant) (alleNachteileGedeckt : Wertung) : Wertung :=
  if BTVG.Sicherung.garantZulaessig garant && zusatzHoeheReicht preisCent summeCent then alleNachteileGedeckt else .nein

/-- § 9 Abs 4: Deckt die Sicherheit nur die Rückzahlung (`nein`), genügt sie trotz ausreichender Höhe nicht; zu niedrig oder von einem
    anderen Garanten nie, auch bei offener Deckung. -/
theorem zusatzsicherheit_umfang :
    zusatzSicherheitGenuegt 30000000 3000000 .kreditinstitutInland .ja = .ja ∧
    zusatzSicherheitGenuegt 30000000 3000000 .kreditinstitutInland .nein = .nein ∧
    zusatzSicherheitGenuegt 30000000 3000000 .versicherungInland .offen = .offen ∧
    zusatzSicherheitGenuegt 30000000 2999999 .kreditinstitutInland .ja = .nein ∧
    zusatzSicherheitGenuegt 30000000 3000000 .andere .offen = .nein := by decide

/-- § 4 Abs 4: Bei einem Vertrag über Eigentum, Wohnungseigentum oder Baurecht (dinglich) genügt ein Haftrücklass von zumindest 2 %
    oder eine Garantie oder Versicherung eines der in § 8 Abs 3 genannten Rechtsträger; für andere Verträge sagt der Absatz nichts
    (`none`). `garant`: Aussteller der Garantie oder Versicherung, `none`: keine. -/
def haftruecklassPflichtErfuellt (dinglich : Bool) (preisCent ruecklassCent : Nat) (garant : Option BTVG.Sicherung.Garant) :
    Option Bool :=
  if dinglich then some (garant.any BTVG.Sicherung.garantZulaessig || haftruecklassReicht preisCent ruecklassCent) else none

/-- § 4 Abs 4: Die Garantie eines zulässigen Rechtsträgers ersetzt den Rücklass, die eines anderen nicht; bei Miete ist nichts
    geregelt. -/
theorem haftruecklass_oder_garantie :
    haftruecklassPflichtErfuellt true 30000000 0 (some .kreditinstitutInland) = some true ∧
    haftruecklassPflichtErfuellt true 30000000 0 (some .andere) = some false ∧
    haftruecklassPflichtErfuellt true 30000000 599999 none = some false ∧
    haftruecklassPflichtErfuellt false 30000000 0 none = none := by decide

/-- § 4 Abs 4: Ein Rücklass von 2 % des Preises genügt ohne Garantie. -/
theorem haftruecklass_zwei_prozent_genuegt : haftruecklassPflichtErfuellt true 30000000 600000 none = some true := by decide

/-- § 4 Abs 4: Der Haftrücklass ist „für die Dauer von drei Jahren ab der Übergabe“ einzuräumen; vom Tag der Übergabe rechnerisch bis
    einschließlich des Jahrestags (§ 902 Abs 2 ABGB). -/
def haftruecklassZeitraum (uebergabe tag : AustrianLawLean.Grundlagen.Datum) : Bool :=
  AustrianLawLean.Grundlagen.Datum.le uebergabe tag && AustrianLawLean.Grundlagen.Datum.le tag (AustrianLawLean.Grundlagen.Datum.plusJahre uebergabe 3)

/-- § 4 Abs 4: ab dem Tag der Übergabe (nicht davor), am dritten Jahrestag noch, am Tag danach nicht mehr. -/
theorem haftruecklass_drei_jahre :
    haftruecklassZeitraum ⟨2027, 5, 10⟩ ⟨2027, 5, 9⟩ = false ∧ haftruecklassZeitraum ⟨2027, 5, 10⟩ ⟨2027, 5, 10⟩ = true ∧
    haftruecklassZeitraum ⟨2027, 5, 10⟩ ⟨2030, 5, 10⟩ = true ∧ haftruecklassZeitraum ⟨2027, 5, 10⟩ ⟨2030, 5, 11⟩ = false := by
  decide

/-! ## Geldlasten (§ 10 Abs 5) -/

/-- § 10 Abs 5: Die übernommenen Geldlasten zählen wie eine Zahlung (Lesart, siehe Kopf).
    @key 10003474/p10/abs5
    @nicht-modelliert 10003474/p10/abs4: Sinngemäße Anwendung auf durchgreifende Erneuerungen; die Zuordnung der Bauabschnitte ist
    Teil der Eingabe `erreicht`. -/
def pruefenMitGeldlasten (s : Stand) (geldlastenCent : Nat) : Ergebnis :=
  pruefen { s with gezahltCent := s.gezahltCent + geldlastenCent }

/-- § 10 Abs 5: Zahlungen innerhalb des Plans werden durch eine übernommene Geldlast darüber verfrüht. -/
theorem geldlast_zaehlt :
    pruefen (muster .b 16000000) = .eingehalten ∧ pruefenMitGeldlasten (muster .b 15000000) 1000000 = .eingehalten ∧
    pruefenMitGeldlasten (muster .b 15000000) 1000001 = .ueberschritten := by decide

/-! ## Zurückbehaltung trotz Fälligkeit (OGH RS0129938, RS0134756) -/

/-- Kann der Bauträger die Zahlung einer nach dem Ratenplan fälligen Rate jetzt verlangen? -/
inductive Verlangbar where
  /-- Ja: Rate innerhalb des Ratenplans, und die Mängel tragen keine Zurückbehaltung (Wertung ‚nein‘). -/
  | ja
  /-- Nein: Rate nicht fällig (über dem Ratenplan). -/
  | nichtFaellig
  /-- Fällig, aber der Erwerber darf sie nach § 1052 ABGB zurückhalten (RS0129938 mit 1 Ob 121/14x: die bei Fertigstellung der
      Gesamtanlage fällige Rate nach lit f, Verbraucher, die Mängel tragen nach der Wertung die Zurückbehaltung). -/
  | zurueckbehaltung
  /-- Das Modell entscheidet nicht: schon die Fälligkeit ist offen (`Ergebnis.offen`), die Wertung ist offen, oder die Mängel
      tragen die Zurückbehaltung, aber es geht um eine frühere Rate (RS0134756) oder der Erwerber ist kein Verbraucher. -/
  | offen
  deriving DecidableEq, Repr

/-- OGH RS0129938 und RS0134756 zu § 10 BTVG mit § 1052 ABGB. letzteRate: die bei Fertigstellung der Gesamtanlage fällige
    Rate (lit f), nur für diese Rate ‚true‘ einzugeben; verbraucher: Erwerber ist Verbraucher (Tatsache).
    maengelTragenZurueckbehaltung ist eine Wertung nach dem Volltext von 1 Ob 121/14x und 4 Ob 128/23m: `ja`, wenn „ins Gewicht
    fallende“ Mängel vorliegen, die der Bauträger nicht behebt, der Erwerber eine angebotene Verbesserung nicht verweigert oder
    vereitelt und die Zurückbehaltung nicht zur Schikane ausartet; ‚nein‘, wenn feststeht, dass es nicht so ist (etwa keine Mängel);
    sonst `offen`. Wie viel zurückbehalten werden darf, ist nicht modelliert. -/
def zahlungVerlangbar (faellig : Ergebnis) (letzteRate : Bool) (maengelTragenZurueckbehaltung : Wertung)
    (verbraucher : Bool) : Verlangbar :=
  match faellig with
  | .ueberschritten => .nichtFaellig
  | .offen => .offen
  | .eingehalten =>
    match maengelTragenZurueckbehaltung with
    | .nein => .ja
    | .offen => .offen
    | .ja => if letzteRate && verbraucher then .zurueckbehaltung else .offen

/-- **Rechtsprechungssatz (OGH RS0129938, ECLI:AT:OGH0002:2014:RS0129938):** Eine Rate kann den Ratenplan einhalten und
    trotzdem nicht zu zahlen sein. Musterfall: Plan B, 400 000 €, Gesamtanlage fertig, 98 % verlangt, Verbraucher; angenommen
    ist die Wertung `ja` (ins Gewicht fallende Mängel, nicht behoben, keine Schikane). Ausgewiesen: Der zweite Teil entfaltet
    `zahlungVerlangbar`, das den Rechtssatz umsetzt. -/
theorem rechtsprechung_faellig_heisst_nicht_zahlen :
    let s := { muster .b 39200000 with erreicht := some .gesamtanlage }
    pruefen s = .eingehalten ∧ zahlungVerlangbar (pruefen s) true .ja true = .zurueckbehaltung := by decide

/-- Die übrigen Ausgänge von `zahlungVerlangbar`: ohne tragende Mängel zu zahlen, über dem Ratenplan nicht fällig, offen bei
    einer früheren Rate, bei einem Erwerber, der kein Verbraucher ist, bei offener Wertung und bei offener Fälligkeit. -/
theorem verlangbar_ausgaenge :
    zahlungVerlangbar .eingehalten true .nein true = .ja ∧
    zahlungVerlangbar .ueberschritten false .nein true = .nichtFaellig ∧
    zahlungVerlangbar .eingehalten false .ja true = .offen ∧
    zahlungVerlangbar .eingehalten true .ja false = .offen ∧
    zahlungVerlangbar .eingehalten true .offen true = .offen ∧
    zahlungVerlangbar .offen true .nein true = .offen := by decide

/-! ## Rückforderung und Zinsen (§ 14 mit OGH RS0129152) -/

/-- § 14 Abs 1 Satz 2: Zinssatz der Rückforderung, Basiszinssatz plus acht Prozentpunkte, in Basispunkten. Der Basiszinssatz ist
    Eingabe.
    @key 10003474/p14/abs1/satz2 -/
def zinssatzBasispunkte (basiszinssatzBp : Int) : Int := basiszinssatzBp + 800

/-- § 14 Abs 1: Bei einem Basiszinssatz von 2 % (200 Basispunkten) sind es 10 %. -/
theorem zinssatz_beispiel : zinssatzBasispunkte 200 = 1000 := by decide

/-- Was der Erwerber nach § 14 Abs 1 mit RS0129152 zurückfordern kann. -/
structure Rueckforderung where
  /-- Das Kapital selbst. -/
  kapital : Bool
  /-- Zahl der Tage, für die Zinsen laufen. -/
  zinsTage : Nat
  deriving DecidableEq, Repr

/-- § 14 Abs 1 mit OGH RS0129152: Eine verfrühte Zahlung am Tag zahlungTag. Ist die Fälligkeit inzwischen eingetreten (am
    Tag faelligAb), gibt es kein Kapital mehr zurück, aber Zinsen bis zur Fälligkeit; sonst Kapital und Zinsen bis zum Tag
    `heute` (Lesart zum Endpunkt). Tage als fortlaufende Nummern.
    @key 10003474/p14/abs1/satz1 -/
def rueckforderung (zahlungTag heute : Nat) (faelligAb : Option Nat) : Rueckforderung :=
  match faelligAb with
  | some f => if f ≤ heute then { kapital := false, zinsTage := f - zahlungTag }
              else { kapital := true, zinsTage := heute - zahlungTag }
  | none => { kapital := true, zinsTage := heute - zahlungTag }

/-- **Rechtsprechungssatz (OGH RS0129152, ECLI:AT:OGH0002:2013:RS0129152):** Nach Eintritt der Fälligkeit bleibt kein
    Kapitalanspruch, aber die Zinsen bis zur Fälligkeit, für alle Tage. Ausgewiesen: Der Satz entfaltet die Definition von
    `rueckforderung`, die den Rechtssatz umsetzt. -/
theorem rechtsprechung_nach_faelligkeit_nur_zinsen (zahlungTag heute f : Nat) (hf : f ≤ heute) :
    rueckforderung zahlungTag heute (some f) = { kapital := false, zinsTage := f - zahlungTag } := by
  simp [rueckforderung, hf]

/-- Ohne Fälligkeit bleiben Kapital und Zinsen für alle Tage seit der Zahlung. -/
theorem ohne_faelligkeit_kapital_und_zinsen : rueckforderung 10 300 none = { kapital := true, zinsTage := 290 } := by decide

/-- Beispiel zu `rechtsprechung_nach_faelligkeit_nur_zinsen`: Zahlung an Tag 10, fällig an Tag 70, gefordert an Tag 300. -/
example : rueckforderung 10 300 (some 70) = { kapital := false, zinsTage := 60 } :=
  rechtsprechung_nach_faelligkeit_nur_zinsen 10 300 70 (by decide)

/-- Beispiel: am Tag 0 verfrüht gezahlt, am Tag 60 fällig geworden, am Tag 200 gefordert: nur 60 Zinstage; vor Fälligkeit
    (Tag 59 gefordert) Kapital und 59 Zinstage; am Tag der Fälligkeit selbst (Tag 60) kein Kapital mehr. -/
theorem rueckforderung_beispiel :
    rueckforderung 0 200 (some 60) = { kapital := false, zinsTage := 60 } ∧
    rueckforderung 0 59 (some 60) = { kapital := true, zinsTage := 59 } ∧
    rueckforderung 0 59 none = { kapital := true, zinsTage := 59 } ∧
    rueckforderung 0 60 (some 60) = { kapital := false, zinsTage := 60 } := by decide

/-- § 14 mit RS0129152: Die Zinstage enden spätestens mit der Fälligkeit; das Warten nach der Fälligkeit bringt keine Zinsen
    mehr (für alle Tage). -/
theorem zinsen_enden_mit_faelligkeit (zahlungTag heute f : Nat) :
    (rueckforderung zahlungTag heute (some f)).zinsTage ≤ f - zahlungTag := by
  unfold rueckforderung
  by_cases hf : f ≤ heute
  · simp [hf]
  · simp [hf]; omega

/-- Beispiel zu `zinsen_enden_mit_faelligkeit`: Zahlung an Tag 0, fällig an Tag 50; ob an Tag 30 oder an Tag 400 gefordert,
    höchstens 50 Zinstage. -/
example : (rueckforderung 0 30 (some 50)).zinsTage ≤ 50 ∧ (rueckforderung 0 400 (some 50)).zinsTage ≤ 50 :=
  ⟨zinsen_enden_mit_faelligkeit 0 30 50, zinsen_enden_mit_faelligkeit 0 400 50⟩

end AustrianLawLean.BTVG.Ratenplan
