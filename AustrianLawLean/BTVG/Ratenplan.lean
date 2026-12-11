import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Bauträgervertrag: Geltungsbereich, Ratenplan A und B, Haftrücklass, Rückforderung (§§ 1, 4, 7, 9, 10, 14 BTVG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Bauträgervertragsgesetz (BTVG,
Gesetzesnummer 10003474): § 1 (`NOR40097176`, ab 1. 7. 2008), § 2 (`NOR12039316`), § 4 (`NOR40097178`,
ab 1. 7. 2008), § 7 (`NOR40097184`, ab 1. 7. 2008), § 9 (`NOR40119940`, ab 1. 8. 2010), § 10
(`NOR40097190`, ab 1. 7. 2008), § 14 (`NOR40097196`, ab 1. 7. 2008).

Zeitlicher Geltungsbereich (§ 18 BTVG, in der Gesamten Rechtsvorschrift im RIS am 11. 12. 2026 gelesen, nicht zitiert): Die
Fassung der §§ 1, 4 bis 10, 12 bis 14 nach BGBl. I Nr. 56/2008 gilt nach § 18 Abs 6 für Bauträgerverträge, die nach dem
30. Juni 2008 abgeschlossen werden; § 9 Abs 4 tritt in der Fassung BGBl. I Nr. 58/2010 mit 1. August 2010 in Kraft (§ 18 Abs 7,
ohne eigene Übergangsregel). Das Modell setzt einen Vertrag voraus, der nach dem 31. Juli 2010 geschlossen wurde, damit diese
Fassung sicher gilt (Annahme). Eine künftige Fassung ist nicht angekündigt (die
Gesamte Rechtsvorschrift zum 1. 1. 2028 ist im RIS am 11. 12. 2026 gleichlautend).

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
RS0134750 (Freistellungsverpflichtung, § 9 Abs 3), RS0132311 (§ 9 Abs 2). RS0119706 („Gewährleistungsansprüche sind nicht
Gegenstand der Sicherungspflicht.“) stützt die Trennung von Fälligkeit und Mängeln, siehe „Nicht modelliert“.
* **OGH RS0129938** (1 Ob 121/14x, ECLI:AT:OGH0002:2014:RS0129938; zuletzt 4 Ob 128/23m): „Auch bei Vereinbarung der Zahlung
  nach Ratenplan gemäß § 10 BTVG kann jedenfalls ein Verbraucher die Zahlung der letzten, bei Fertigstellung der Gesamtanlage
  fälligen, Kaufpreisrate nach § 1052 ABGB verweigern, wenn der Bauträger die vorhandenen Mängel nicht behebt.“ Satz
  `rechtsprechung_faellig_heisst_nicht_zahlen` (`zahlungVerlangbar`). Der Volltext von 1 Ob 121/14x (22. 10. 2014,
  ECLI:AT:OGH0002:2014:0010OB00121.14X.1022.000) ist enger: der Erwerber kann „bei Vorliegen ins Gewicht fallender Mängel unter
  Berufung auf § 1052 ABGB jedenfalls die - abgesehen vom Haftrücklassbetrag - (bei vollständiger Fertigstellung fällige) letzte
  Rate bis zu deren Behebung ‚zurückbehalten‘“; das Recht besteht nicht, „wenn der Übernehmer die vom Übergeber angebotene
  Verbesserung verweigert oder aus unsachlichen Gründen unzumutbar verzögert“. 4 Ob 128/23m (4. 4. 2024,
  ECLI:AT:OGH0002:2024:0040OB00128.23M.0404.000) gibt 1 Ob 121/14x so wieder und nennt den Rechtssatz „insoweit etwas
  verkürzend“ (Rz 9) und begrenzt die
  Zurückbehaltung durch das Schikaneverbot (Rz 17) und durch die nötige Mitwirkung des Erwerbers an der Behebung (Rz 21). Das
  Modell fasst diese Voraussetzungen in eine Wertung (`maengelTragenZurueckbehaltung`).
* **OGH RS0134756** (4 Ob 128/23m, ECLI:AT:OGH0002:2024:RS0134756): „Das Zurückbehaltungsrecht des Erwerbers nach § 1052 ABGB in
  Hinblick auf einen Ratenplan nach § 10 BTVG kann sich auch auf frühere als die letzte der Raten erstrecken.“ Das „kann“
  entscheidet nicht, wann; das Modell lässt frühere Raten bei unbehobenen Mängeln offen (`Verlangbar.offen`). Im Fall selbst
  (4 Ob 128/23m) ging es um einen Teil der Rate nach Bezugsfertigstellung (lit e), die nach der Übergabe noch offen war; der OGH
  bejahte dort „das grundsätzliche Zurückbehaltungsrecht“ (Rz 15). Diese Lage ist also entschieden; das Modell lässt sie nur
  offen, weil es nicht sagen kann, unter welchen Umständen eine frühere Rate allgemein erfasst ist.
* **OGH RS0129152** (3 Ob 123/13d, ECLI:AT:OGH0002:2013:RS0129152; zuletzt 7 Ob 177/25t): „Der Erwerber kann zwar das Kapital
  nicht mehr zurückverlangen, wenn die Fälligkeit inzwischen eingetreten ist, dann aber noch immer die bis zum Zeitpunkt der
  Fälligkeit aufgelaufenen Zinsen.“ Satz `rechtsprechung_nach_faelligkeit_nur_zinsen` (`rueckforderung`). Der Volltext von
  3 Ob 123/13d (29. 10. 2013, ECLI:AT:OGH0002:2013:0030OB00123.13D.1029.000) stützt das auf den Wortlaut des § 14
  Abs 1, die Materialien (RV 312 BlgNR 20. GP 26), die Lehre und die Generalprävention und rechnet den Zinsenlauf vom Zahlungstag
  bis zum „Tag vor Eintritt der Fälligkeit“. Anwendung: Zählt man beide Endtage mit, sind das so viele Tage, wie `rueckforderung`
  zählt (Fälligkeitstag minus Zahlungstag); die Tabelle der Entscheidung nennt je Teilzahlung nur den Zahlungstag und den „Tag vor
  Fälligkeit“, die Zählung der Tage ist die des Modells. 7 Ob 177/25t (17. 12. 2025,
  ECLI:AT:OGH0002:2025:0070OB00177.25T.1217.000) bestätigt: Der Rückforderungsanspruch ist von einem Rücktritt unabhängig
  (RS0129152 [T1]).
* **OGH RS0132450** (8 Ob 121/18d, ECLI:AT:OGH0002:2018:RS0132450): „Eine gegen das BTVG verstoßende Zahlung iSd § 14 Abs 1
  BTVG liegt insbesondere dann vor, wenn sie ohne ausreichende Sicherheit (§ 7 Abs 4 BTVG) oder verfrüht entgegen dem
  Ratenplan geleistet wurde.“ Das Modell fasst beide Fälle in `pruefen` (Sicherung fehlt: Höchstbetrag null; verfrüht: über
  dem Höchstbetrag des erreichten Abschnitts).
* **OGH RS0119704** (8 Ob 113/04g, ECLI:AT:OGH0002:2005:RS0119704): „Für die Fälligkeit im Sinne des § 10 Abs 3 BTVG ist das
  Vorliegen einer Baubewilligung nicht erforderlich.“ Das geht über den Wortlaut hinaus (lit a spricht von „Baubeginn auf Grund
  einer rechtskräftigen Baubewilligung“); `hoechstProzentVorBaubeginn` fragt deshalb keine Baubewilligung ab. Die Entscheidung
  (8 Ob 113/04g, 17. 2. 2005) erging zur damals geltenden Fassung (erste Rate 30 % bei Übertragung von Wohnungseigentum); der
  Rechtssatz ist im RIS
  zuletzt mit 25. 10. 2018 verzeichnet.
* **OGH RS0134870** (10 Ob 29/24y, ECLI:AT:OGH0002:2024:RS0134870): „Das Optionsentgelt ist nach § 7 Abs 1 BTVG zu sichern und
  diese Sicherungspflicht endet bis zur Sicherung der Erlangung der vereinbarten Rechtsstellung auch nicht.“ Gesichtet; Options-
  und Reservierungsentgelte sind nicht eigens modelliert.
* Als Quellen, die das Modell stützen, ohne über den Wortlaut hinauszugehen: **OGH RS0119703** (8 Ob 113/04g,
  ECLI:AT:OGH0002:2005:RS0119703): „Wesentlich ist nur, ob die Zahlungen inhaltlich den gesetzlichen Vorgaben entsprechen.“
  (`pruefen` sieht nur Beträge und Bauabschnitte, keine Bezeichnung der Zahlung); **OGH RS0134751** (4 Ob 158/23y,
  ECLI:AT:OGH0002:2024:RS0134751): „Der Wortlaut von § 10 Abs 3 BTVG stellt klar, dass die Rate nach dessen Abs 2 Z 1 bzw 3
  lit a zwingend die erste Rate sein muss.“ (so im Rechtssatz; § 10 Abs 3 nennt „Abs. 2 Z 1 lit. a und Z 2 lit. a“).

## Befunde

* **Beide Ratenpläne lassen genau 2 % für die Zeit nach Ablauf von drei Jahren ab der Übergabe übrig** (ohne Garantie oder
  Versicherung, sonst siehe Lesarten) (`rest_zwei_prozent`): 15 + 35 + 20 + 12 +
  12 + 4 = 98 und 10 + 30 + 20 + 12 + 17 + 9 = 98. Der Rest des § 10 Abs 2 lit g ist damit so hoch wie der Mindest-Haftrücklass
  des § 4 Abs 4 (`rest_gleich_mindesthaftruecklass`); das ist eine Beobachtung an den Zahlen, das Gesetz verknüpft die beiden
  nicht ausdrücklich, außer dass lit g auf § 4 Abs 4 verweist.
* **Ratenplan B verlangt nie mehr als Ratenplan A, und A ist höchstens 10 Prozentpunkte voraus** (`b_nie_mehr_als_a`,
  `vorsprung_a_hoechstens_zehn`): Nach dem Rohbau bis zur Fassade beträgt der Vorsprung genau 10 Punkte
  (`vorsprung_genau_zehn`), nach der Bezugsfertigstellung 5, ab der Gesamtanlage null. Die Zusatzsicherheit, die § 9 Abs 4 bei Plan A und dringendem
  Wohnbedürfnis verlangt, beträgt mindestens 10 % des Preises, also genau den größten Vorsprung
  (`zusatzsicherheit_mindestens_vorsprung`). Auch das ist ein Vergleich der Zahlen, keine Aussage des Gesetzes über den Zweck;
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
* **Vor Baubeginn entscheidet die Wertung nur bis zur ersten Rate** (`vor_baubeginn_ueber_erster_rate`, Issue #777): Ist noch
  kein Bauabschnitt erreicht, ist bei vorliegender Sicherung jeder Betrag über der ersten Rate (Plan A 15 %, Plan B 10 %)
  überschritten, gleich, wie die Wertung des § 10 Abs 3 ausgeht; nur ein Betrag über null bis zur ersten Rate bleibt bei offener
  Wertung offen (ohne Sicherung ist jeder Cent überschritten, null ist eingehalten; `vor_baubeginn_offen_dann`). Dort ist das Offen exakt: mit `ja`
  eingehalten, mit `nein` überschritten (`pruefen_exakt_vor_baubeginn`); entscheidet man die Wertung, ändert sich kein
  entschiedenes Ergebnis (`pruefen_monoton`). Bei Garantie zwischen 98 % und 100 % nach der Gesamtanlage kommt das Offen
  dagegen aus der offenen Lesart zu lit g, keine Wertung entscheidet es (`garantie_rest_nicht_exakt`).
* **Geltungsbereich mit Schwelle** (`anwendbar_grenze`): Bei 80 m² Nutzfläche sind 12 000 € Vorauszahlung noch außerhalb des
  BTVG, 12 000,01 € innerhalb; mehr Vorauszahlung macht nie aus einem erfassten Vertrag einen freien (`anwendbar_monoton`).

## Lesarten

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
  (`hoherWertReicht`), voreingestellt `offen`. Bei `ja` darf höchstens die erste Rate fällig werden.
* **Bezugspunkt der Prüfung:** `gezahltCent` kann verlangte oder schon gezahlte Beträge enthalten; „verfrüht“ im Sinn des § 14
  Abs 1 (RS0132450) ist nur eine Zahlung, die verlangte, aber nicht gezahlte Summe ist nur „nicht fällig“.
* **Zinsenlauf (§ 14 Abs 1 mit RS0129152):** Ohne Fälligkeit zählt das Modell die Zinstage vom Zahlungstag bis zum
  Rückzahlungstag; diesen Endpunkt nennt § 14 nicht ausdrücklich.

## Nicht modelliert

* § 7 Abs 4 „wenn und soweit“: eine teilweise Sicherung (das Modell kennt nur ganz oder gar nicht).
* Der „jeweilige“ Basiszinssatz des § 14 Abs 1 kann sich während des Zinsenlaufs ändern; das Modell nimmt einen Wert.
* Die rechtskräftige Baubewilligung bei lit a: Wer `erreicht := some .baubeginn` eingibt, setzt sie voraus.
* Die Höhe des zurückzufordernden Betrags: verfrüht ist nur der Teil über dem Höchstbetrag (im Musterfall der Unterschied); das
  Modell sagt, ob eine Zahlung verfrüht ist, und rechnet den Teil nicht aus.
* Die schuldrechtliche und die pfandrechtliche Sicherung (§§ 8, 11), der Treuhänder (§§ 12, 13), die Lastenfreistellung
  (§ 9 Abs 3) und die Sonderfälle des § 7 Abs 6; ob eine Sicherung vorliegt, ist Eingabe (`sicherungLiegtVor`).
* Ob ein Bauabschnitt „fertiggestellt“ ist (etwa ein Rechtsmangel wie fremdes Vorbehaltseigentum an der Heizungsanlage, OGH
  RS0135237; die Bezugsfertigstellung ohne vollständige Fertigstellungsanzeige nach der NÖ Bauordnung, OGH 7 Ob 177/25t), ist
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
  `zahlungenCent`. Ob der Erwerber Verbraucher ist und § 1 Abs 2 eine abweichende Vereinbarung ausschließt, prüft das Modell
  nicht; es rechnet mit den Regeln des Gesetzes.
* § 7 Abs 1 bis 3 und 5 (Umfang, Arten und Ende der Sicherungspflicht), § 4 Abs 1 (Vertragsinhalt) und Abs 2 (Verzögerung
  wegen fehlender Baubewilligung), §§ 15 bis 17
  (Haftung bei Zahlungen an Dritte, Abtretung von Gewährleistungsansprüchen, Verwaltungsstrafen bis 14 000 bzw. 28 000 Euro).
* Durchgreifende Erneuerung von Altbauten (§ 10 Abs 4) und Geldlasten (§ 10 Abs 5): sinngemäß, nicht eigens modelliert.
* Höhe des Basiszinssatzes (Eingabe in Basispunkten, kein Wert aus einer Kundmachung), Zinseszinsen und Tageszählung der
  Zinsen in Geld; Beginn der dreijährigen Verjährung (§ 14 Abs 2 nennt ihn nicht).
* Wann ein Mangel die Zurückbehaltung früherer Raten trägt (RS0134756): `offen`; Unternehmer als Erwerber (RS0129938 spricht
  von „jedenfalls ein Verbraucher“): `offen`.
* Preisgleitung (§ 4 Abs 3), Form (§ 3), Rücktritt des Bauträgers (§ 6); der Rücktritt des Erwerbers steht in
  `BTVG/Ruecktritt.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BTVG.Ratenplan

open Grundlagen.Wertung (Wertung)

/-! ## Geltungsbereich (§ 1 Abs 1) -/

/-- § 1 Abs 1 Satz 1: Das BTVG gilt, wenn der Erwerber vor der Fertigstellung vereinbarungsgemäß „mehr als 150 Euro pro
    Quadratmeter Nutzfläche“ zahlen muss. `zahlungenCent`: alle vor der Fertigstellung vereinbarten Zahlungen, nach Satz 2
    auch die für Sonder- und Zusatzleistungen (Eingabe; was im Einzelnen mitzählt, ist nicht modelliert); `nutzflaecheHundertstelM2`: Nutzfläche in Hundertstel Quadratmeter. 150 € je m² sind 150 Cent je
    Hundertstel Quadratmeter. -/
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

/-- § 9 Abs 4 Satz 1 mit § 10 Abs 2 Z 1 und 2: die beiden Ratenpläne. -/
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

/-- § 4 Abs 4: Haftrücklass „im Ausmaß von zumindest zwei vom Hundert des Preises“. -/
def mindestHaftruecklassProzent : Nat := 2

/-- § 4 Abs 4: Reicht ein Haftrücklass von `ruecklassCent` bei einem Preis von `preisCent`? -/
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
    betragen“. -/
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
    Wohnbedürfnisses des Erwerbers oder eines nahen Angehörigen dienen soll“. Das dringende Wohnbedürfnis ist eine Wertung. -/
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
theorem zusatzsicherheit_mindestens_vorsprung (k : Abschnitt) :
    kumuliert .a k ≤ kumuliert .b k + zusatzMindestProzent := vorsprung_a_hoechstens_zehn k

/-- Beispiel zu `zusatzsicherheit_mindestens_vorsprung`: nach Rohbau und Dach 50 % in Plan A, 40 % in Plan B plus 10 % Zusatzsicherheit. -/
example : kumuliert .a .rohbauDach ≤ kumuliert .b .rohbauDach + zusatzMindestProzent :=
  zusatzsicherheit_mindestens_vorsprung .rohbauDach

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
  /-- § 10 Abs 2 lit g: Gewährleistung durch Garantie oder Versicherung gesichert? Tatsache, ohne Voreinstellung. -/
  garantie : Bool
  /-- § 10 Abs 3: Bietet die grundbücherliche Sicherstellung wegen des hohen Werts der Liegenschaft ausreichende Sicherheit?
      Wertung. Vorausgesetzt ist, dass die Fälligkeit der ersten Rate vor Baubeginn vereinbart ist; sonst `nein` eingeben. -/
  hoherWertReicht : Wertung := .offen

/-- `gezahlt` liegt höchstens beim Anteil `prozent` von `preis` (Kreuzmultiplikation, keine Rundung). -/
def innerhalb (preisCent gezahltCent prozent : Nat) : Bool := decide (100 * gezahltCent ≤ prozent * preisCent)

/-- § 10 Abs 3: vor Baubeginn darf höchstens die erste Rate (lit a) fällig sein, und nur, wenn der hohe Wert der Liegenschaft
    ausreichende Sicherheit bietet; sonst nichts (§ 10 Abs 1: Raten erst „nach Abschluß der […] Bauabschnitte“). -/
def hoechstProzentVorBaubeginn (p : Plan) : Wertung → Option Nat
  | .ja => some (rate p .baubeginn)
  | .nein => some 0
  | .offen => none

/-- § 7 Abs 4, § 10 Abs 1 bis 3: Prüfung eines Zahlungsstands. Ohne Sicherung ist nichts fällig (§ 7 Abs 4). Nach dem
    erreichten Abschnitt gilt der kumulierte Höchstsatz; bei Garantie (Lesart, siehe Kopf) ist der Rest zeitlich nicht
    gebunden, das Modell entscheidet nach der Gesamtanlage nur außerhalb des Spielraums von `rest`. -/
def pruefen (s : Stand) : Ergebnis :=
  if !s.sicherungLiegtVor then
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

/-- Zahlungsstand mit Sicherung und ohne Garantie, nach Abschnitt `k` (Hilfsdefinition, ausgewiesen). -/
def gesichert (p : Plan) (preisCent gezahltCent : Nat) (k : Abschnitt) : Stand :=
  { plan := p, preisCent := preisCent, gezahltCent := gezahltCent, erreicht := some k, sicherungLiegtVor := true,
    garantie := false }

/-- Musterfall: Preis 400 000 €, Sicherung liegt vor, keine Garantie, Rohbau und Dach fertig. -/
def muster (p : Plan) (gezahltCent : Nat) : Stand :=
  { plan := p, preisCent := 40000000, gezahltCent, erreicht := some .rohbauDach, sicherungLiegtVor := true,
    garantie := false }

/-- § 10 Abs 2 Z 2 lit a und b: Nach Rohbau und Dach sind in Plan B 40 % fällig, bei 400 000 € also 160 000 €; ein Cent mehr ist
    verfrüht. In Plan A ist die Grenze 50 %, 200 000 €. -/
theorem ratenplan_grenze :
    pruefen (muster .b 16000000) = .eingehalten ∧ pruefen (muster .b 16000001) = .ueberschritten ∧
    pruefen (muster .a 20000000) = .eingehalten ∧ pruefen (muster .a 20000001) = .ueberschritten := by decide

/-- § 7 Abs 4: Ohne Sicherung ist schon ein Cent zu viel; nichts zu zahlen ist eingehalten. -/
theorem ohne_sicherung_nichts_faellig :
    pruefen { muster .b 1 with sicherungLiegtVor := false } = .ueberschritten ∧
    pruefen { muster .b 0 with sicherungLiegtVor := false } = .eingehalten := by decide

/-- § 10 Abs 3: Vor Baubeginn ist ohne Wertung nichts entschieden, mit `ja` sind in Plan A 15 % zulässig, mit `nein` nichts. -/
theorem vor_baubeginn :
    pruefen { muster .a 6000000 with erreicht := none } = .offen ∧
    pruefen { muster .a 6000000 with erreicht := none, hoherWertReicht := .ja } = .eingehalten ∧
    pruefen { muster .a 6000001 with erreicht := none, hoherWertReicht := .ja } = .ueberschritten ∧
    pruefen { muster .a 1 with erreicht := none, hoherWertReicht := .nein } = .ueberschritten := by decide

/-! ### Vor Baubeginn: Feststehendes geht der offenen Wertung vor (Issue #777) -/

/-- **Satz (vor Baubeginn über der ersten Rate, Issue #777):** Liegt die Sicherung vor und ist noch kein Bauabschnitt erreicht,
    ist jeder Betrag über der ersten Rate des vereinbarten Plans (§ 10 Abs 2 Z 1 lit a: 15 %, Z 2 lit a: 10 %)
    `ueberschritten`, für jeden Plan, jeden Preis und jeden Betrag und gleich, wie die Wertung des § 10 Abs 3 ausgeht: Auch wenn
    der hohe Wert der Liegenschaft ausreichende Sicherheit bietet, darf vor Baubeginn höchstens die erste Rate fällig sein
    (§ 10 Abs 3: „Fälligkeit der ersten Rate vor Baubeginn“). Eine offene Wertung lässt dieses Ergebnis nicht offen. -/
theorem vor_baubeginn_ueber_erster_rate (s : Stand) (hs : s.sicherungLiegtVor = true) (he : s.erreicht = none)
    (hq : innerhalb s.preisCent s.gezahltCent (rate s.plan .baubeginn) = false) : pruefen s = .ueberschritten := by
  have h0 : s.gezahltCent ≠ 0 := by
    intro h0
    simp [innerhalb, h0] at hq
  have hq' : ¬ (100 * s.gezahltCent ≤ rate s.plan .baubeginn * s.preisCent) := by simpa [innerhalb] using hq
  unfold pruefen
  cases hw : s.hoherWertReicht <;> simp [hs, he, h0, hoechstProzentVorBaubeginn, innerhalb] <;> omega

/-- Beispiel zu `vor_baubeginn_ueber_erster_rate` (der Satz, den das Review zu PR #762 vermisst hat): Plan A, 400 000 €, vor
    Baubeginn, Wertung des § 10 Abs 3 offen: 60 000,01 € (ein Cent über 15 %) sind `ueberschritten`, 60 000 € bleiben offen. -/
example : pruefen { muster .a 6000001 with erreicht := none } = .ueberschritten ∧
    pruefen { muster .a 6000000 with erreicht := none } = .offen :=
  ⟨vor_baubeginn_ueber_erster_rate _ rfl rfl (by decide), by decide⟩

/-- Beispiel zu `vor_baubeginn_ueber_erster_rate` in Plan B: 300 000 €, vor Baubeginn, 30 000,01 € (ein Cent über 10 %) sind
    `ueberschritten`, auch wenn der hohe Wert der Liegenschaft reicht (`ja`). -/
example : pruefen { muster .b 3000001 with preisCent := 30000000, erreicht := none, hoherWertReicht := .ja } = .ueberschritten :=
  vor_baubeginn_ueber_erster_rate _ rfl rfl (by decide)

open Grundlagen.WertungSchnittstelle (Verfeinerbar) in
/-- Das Ergebnis als flacher Ergebnistyp mit dem Offen-Ausgang `Ergebnis.offen` (Schnittstelle aus
    `Grundlagen.WertungSchnittstelle`). -/
instance : Verfeinerbar Ergebnis := Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ergebnis.offen

/-- Hilfssatz (ausgewiesen): Ist ein Zahlungsstand vor Baubeginn `offen`, dann liegt die Sicherung vor, ist etwas gezahlt, ist
    die Wertung des § 10 Abs 3 offen und liegt der Betrag innerhalb der ersten Rate. -/
theorem vor_baubeginn_offen_dann (s : Stand) (he : s.erreicht = none) (h : pruefen s = .offen) :
    s.sicherungLiegtVor = true ∧ s.gezahltCent ≠ 0 ∧ s.hoherWertReicht = .offen ∧
      innerhalb s.preisCent s.gezahltCent (rate s.plan .baubeginn) = true := by
  unfold pruefen at h
  rw [he] at h
  cases hs : s.sicherungLiegtVor
  · simp only [hs, Bool.not_false, ↓reduceIte] at h
    split at h <;> cases h
  · simp only [hs, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at h
    split at h
    · cases h
    · rename_i h0
      cases hw : s.hoherWertReicht <;> simp only [hw, hoechstProzentVorBaubeginn] at h
      · split at h <;> cases h
      · split at h <;> cases h
      · split at h
        · rename_i hq
          exact ⟨rfl, h0, rfl, hq⟩
        · cases h

/-- Hilfssatz (ausgewiesen): Liegt die Sicherung vor, ist vor Baubeginn etwas gezahlt und liegt der Betrag innerhalb der ersten
    Rate, so ist der Stand mit `ja` `eingehalten` und mit `nein` `ueberschritten`. -/
theorem vor_baubeginn_ja_nein (s : Stand) (hs : s.sicherungLiegtVor = true) (he : s.erreicht = none)
    (h0 : s.gezahltCent ≠ 0) :
    pruefen { s with hoherWertReicht := .nein } = .ueberschritten ∧
      (innerhalb s.preisCent s.gezahltCent (rate s.plan .baubeginn) = true →
        pruefen { s with hoherWertReicht := .ja } = .eingehalten) := by
  have hn : innerhalb s.preisCent s.gezahltCent 0 = false := by simp [innerhalb]; omega
  refine ⟨?_, fun hq => ?_⟩
  · simp [pruefen, hs, he, h0, hoechstProzentVorBaubeginn, hn]
  · simp [pruefen, hs, he, h0, hoechstProzentVorBaubeginn, hq]

open Grundlagen.WertungSchnittstelle (Monoton) in
/-- **Satz (Monotonie in der Wertung des § 10 Abs 3):** Für jeden Zahlungsstand gilt: Entscheidet man die Wertung
    `hoherWertReicht`, bleibt ein schon entschiedenes Ergebnis, wie es ist; nur `offen` kann sich ändern. -/
theorem pruefen_monoton (s : Stand) : Monoton (fun w : Wertung => pruefen { s with hoherWertReicht := w }) := by
  intro w w' h
  rcases h with h | h
  · subst h
    show pruefen { s with hoherWertReicht := .offen } = .offen ∨
      pruefen { s with hoherWertReicht := .offen } = pruefen { s with hoherWertReicht := w' }
    by_cases ho : pruefen { s with hoherWertReicht := .offen } = .offen
    · exact Or.inl ho
    · refine Or.inr ?_
      cases he : s.erreicht with
      | some k => simp [pruefen]
      | none =>
        cases hs : s.sicherungLiegtVor with
        | false => simp [pruefen]
        | true =>
          by_cases h0 : s.gezahltCent = 0
          · simp [pruefen, h0]
          · cases hq : innerhalb s.preisCent s.gezahltCent (rate s.plan .baubeginn) with
            | true => exact absurd (by simp [pruefen, hs, he, h0, hoechstProzentVorBaubeginn, hq]) ho
            | false =>
              exact (vor_baubeginn_ueber_erster_rate
                  { s with erreicht := none, sicherungLiegtVor := true, hoherWertReicht := .offen } rfl rfl hq).trans
                (vor_baubeginn_ueber_erster_rate
                  { s with erreicht := none, sicherungLiegtVor := true, hoherWertReicht := w' } rfl rfl hq).symm
  · subst h
    exact Or.inr rfl

open Grundlagen.WertungSchnittstelle (Exakt) in
/-- **Satz (Exaktheit vor Baubeginn):** Ist noch kein Bauabschnitt erreicht und das Ergebnis `offen`, dann hängt es wirklich an
    der Wertung des § 10 Abs 3: mit `ja` ist der Stand `eingehalten`, mit `nein` `ueberschritten`. Für jeden Zahlungsstand vor
    Baubeginn. -/
theorem pruefen_exakt_vor_baubeginn (s : Stand) (he : s.erreicht = none) :
    Exakt (fun w : Wertung => pruefen { s with hoherWertReicht := w }) := by
  intro w ho
  have ho' : pruefen { s with hoherWertReicht := w } = .offen := Decidable.of_not_not ho
  obtain ⟨hs, h0, hw, hq⟩ := vor_baubeginn_offen_dann { s with hoherWertReicht := w } he ho'
  obtain ⟨hn, hj⟩ := vor_baubeginn_ja_nein s hs he h0
  have hw' : w = .offen := hw
  subst hw'
  refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, ?_, ?_, ?_⟩
  · show pruefen { s with hoherWertReicht := .ja } ≠ .offen
    rw [hj hq]; decide
  · show pruefen { s with hoherWertReicht := .nein } ≠ .offen
    rw [hn]; decide
  · show ¬ (pruefen { s with hoherWertReicht := .ja } = .offen ∨
      pruefen { s with hoherWertReicht := .ja } = pruefen { s with hoherWertReicht := .nein })
    rw [hj hq, hn]; decide

/-- Beispiel zu `pruefen_exakt_vor_baubeginn`: Plan A, 400 000 €, vor Baubeginn, 60 000 €: offen; mit `ja` eingehalten, mit
    `nein` überschritten. -/
example : pruefen { muster .a 6000000 with erreicht := none } = .offen ∧
    pruefen { muster .a 6000000 with erreicht := none, hoherWertReicht := .ja } = .eingehalten ∧
    pruefen { muster .a 6000000 with erreicht := none, hoherWertReicht := .nein } = .ueberschritten := by decide

open Grundlagen.WertungSchnittstelle (Exakt) in
/-- **Grenze des Modells (Gegenbeispiel):** Der Offen-Ausgang bei Garantie zwischen 98 % und 100 % nach der Gesamtanlage
    (`garantie_rest_offen`) kommt aus der offenen Lesart zu § 10 Abs 2 lit g, nicht aus einer Wertung. Dort ist `pruefen` in
    der Wertung des § 10 Abs 3 nicht exakt, und keine Entscheidung der Wertung macht das Ergebnis bestimmt: Für `ja`, `nein`
    und `offen` ist es `offen`. -/
theorem garantie_rest_nicht_exakt :
    (∀ w : Wertung,
      pruefen { muster .b 39200001 with erreicht := some .gesamtanlage, garantie := true, hoherWertReicht := w } = .offen) ∧
    ¬ Exakt (fun w : Wertung =>
      pruefen { muster .b 39200001 with erreicht := some .gesamtanlage, garantie := true, hoherWertReicht := w }) := by
  refine ⟨fun w => by cases w <;> decide, ?_⟩
  intro h
  have ho : pruefen { muster .b 39200001 with erreicht := some .gesamtanlage, garantie := true } = .offen := by decide
  obtain ⟨a1, _, _, _, e1, _, _⟩ := h .offen (fun hn => hn ho)
  exact e1 (by cases a1 <;> decide)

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
  simp only [gesichert, pruefen, innerhalb, Bool.not_true, Bool.false_eq_true, ↓reduceIte, Bool.false_and] at h ⊢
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

/-! ## Zurückbehaltung trotz Fälligkeit (OGH RS0129938, RS0134756) -/

/-- Kann der Bauträger die Zahlung einer nach dem Ratenplan fälligen Rate jetzt verlangen? -/
inductive Verlangbar where
  /-- Ja: Rate innerhalb des Ratenplans, und die Mängel tragen keine Zurückbehaltung (Wertung `nein`). -/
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

/-- OGH RS0129938 und RS0134756 zu § 10 BTVG mit § 1052 ABGB. `letzteRate`: die bei Fertigstellung der Gesamtanlage fällige
    Rate (lit f), nur für diese Rate `true` einzugeben; `verbraucher`: Erwerber ist Verbraucher (Tatsache).
    `maengelTragenZurueckbehaltung` ist eine Wertung nach dem Volltext von 1 Ob 121/14x und 4 Ob 128/23m: `ja`, wenn „ins Gewicht
    fallende“ Mängel vorliegen, die der Bauträger nicht behebt, der Erwerber eine angebotene Verbesserung nicht verweigert oder
    vereitelt und die Zurückbehaltung nicht zur Schikane ausartet; `nein`, wenn feststeht, dass es nicht so ist (etwa keine Mängel);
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
    Eingabe. -/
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

/-- § 14 Abs 1 mit OGH RS0129152: Eine verfrühte Zahlung am Tag `zahlungTag`. Ist die Fälligkeit inzwischen eingetreten (am
    Tag `faelligAb`), gibt es kein Kapital mehr zurück, aber Zinsen bis zur Fälligkeit; sonst Kapital und Zinsen bis zum Tag
    `heute` (Lesart zum Endpunkt). Tage als fortlaufende Nummern. -/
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
