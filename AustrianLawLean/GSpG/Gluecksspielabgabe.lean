import AustrianLawLean.GSpG.Begriffe

/-!
# Glücksspielabgabe: Sätze, Bemessung und Befreiungen (§§ 57 und 58 GSpG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. GSpG § 57 (`NOR40282765`, idF BGBl. I Nr. 128/2026, seit 29. Dezember 2026; `NOR40269942` vom 1. Jänner bis 28. Dezember 2026; `NOR40269944` vom 1. Juli bis
31. Dezember 2025; `NOR40217920` bis 30. Juni 2025), § 57a (`NOR40282783`, ab 1. Jänner 2027, § 60 Abs 55), § 58 (`NOR40217921`, unverändert), § 60 (`NOR40282768`), UStG 1994 § 6
(`NOR40273856`), BAO § 204 (`NOR40246305`). Die Novelle hat die Sätze nicht geändert.

Zitate:
* **§ 57 Abs 1 GSpG:** „Ausspielungen, an denen die Teilnahme vom Inland aus erfolgt, unterliegen – vorbehaltlich der folgenden Absätze – einer
  Glücksspielabgabe von 17,5 vH vom Einsatz. Bei turnierförmiger Ausspielung treten außerhalb des Anwendungsbereiches von § 17 Abs. 2 an Stelle der Einsätze die
  in Aussicht gestellten vermögenswerten Leistungen (Gewinne in Geld, Waren oder geldwerten Leistungen) des Turniers.“
* **§ 57 Abs 2 GSpG:** „Für Ausspielungen gemäß § 13 (Online-Glücksspiel) und Ausspielungen nach §§ 6 bis 12a, wenn die Spielteilnahme unmittelbar durch den Spieler über elektronische
  Medien erfolgt und die Entscheidung über das Spielergebnis zentralseitig herbeigeführt sowie über elektronische Medien zur Verfügung gestellt wird, beträgt die Glücksspielabgabe
  45 vH der Jahresbruttospieleinnahmen. Besteht für diese Ausspielungen eine Abgabenpflicht nach § 17 Abs. 3, sind sie von der Glücksspielabgabe nach diesem Absatz befreit.“
  (bis 28. Dezember 2026: elektronische Lotterien nach § 12a; diese Regeln bleiben nach § 60 Abs 57 bis 30. September 2027 anzuwenden, der Satz ist derselbe)
* **§ 57 Abs 3 GSpG:** „Für Ausspielungen mit Glücksspielautomaten beträgt die Glücksspielabgabe – vorbehaltlich Abs. 4 – 30 vH der um die gesetzliche Umsatzsteuer verminderten
  Jahresbruttospieleinnahmen.“ (bis 28. Dezember 2026 auch für elektronische Lotterien über Video-Lotterie-Terminals; unter alter Konzession gelten die VLT-Regeln bis 31. Dezember 2028, § 60 Abs 57)
* **§ 57 Abs 4 GSpG:** „Für Ausspielungen mit Glücksspielautomaten auf Basis einer landesrechtlichen Bewilligung nach § 5 GSpG beträgt die Glücksspielabgabe 11 vH der um die
  gesetzliche Umsatzsteuer verminderten Jahresbruttospieleinnahmen. Die Regelung von Zuschlägen der Länder (Gemeinden) zur Bundesautomaten-Abgabe bleibt den jeweiligen
  Finanzausgleichsgesetzen vorbehalten.“
* **§ 57a Abs 2 GSpG** (ab 1. Jänner 2027): „Für die Zwecke der §§ 17, 57 und 58 gelten Boni als vermögenswerte Leistungen im Sinne von § 2 Abs. 1 Z 2 (Einsätze). Bei Gratis- und
  Freispielen ohne Nominalwert ist ein Einsatz in Höhe des jeweiligen Mindesteinsatzes des Spiels anzusetzen. Vermögenswerte Gewinne aus Spielen, bei denen Boni eingesetzt wurden,
  gelten nur dann als ausgezahlte Gewinne im Sinne des § 57 Abs. 5 bzw. § 17 Abs. 2 Z 2, wenn sie das Ergebnis einer Zufallsentscheidung sind und dieser erzielte Gewinn ausgezahlt
  wird. Die nachträgliche teilweise oder vollständige Erstattung von geleisteten Einsätzen oder nachträglich gewährte Gutschriften jeglicher Art, einschließlich der Rückerstattung
  von Einsätzen infolge zivilrechtlicher Unwirksamkeit des Glücksvertrages, mindern nicht die Bemessungsgrundlage.“
* **§ 57a Abs 3 GSpG** (ab 1. Jänner 2027): Konzessionäre und Bewilligungsinhaber nach §§ 5 und 14 dürfen „tatsächlich gewährte Boni“ abziehen: Z 1 (Automaten mit Bewilligung nach
  § 5) „bis zu einem Freibetrag von bis zu 5%“ der um die Umsatzsteuer verminderten Jahresbruttospieleinnahmen; Z 2 (Konzessionäre nach § 14 nach § 17 Abs 3 Z 1 bis 6 und § 57
  Abs 1 und 7) „bis zu einem Freibetrag von 0,3% von den Einsätzen“ und „von 0,3% von den Verwaltungskostenbeiträgen“; Z 3 (nach § 17 Abs 3 Z 7) „bis zu einem Freibetrag von bis
  zu 5% von den Jahresbruttospieleinnahmen“.
* **§ 57 Abs 5 GSpG:** „Jahresbruttospieleinnahmen sind die Einsätze abzüglich der ausgezahlten Gewinne eines Kalenderjahres.“
* **§ 57 Abs 6 GSpG:** „Von der Glücksspielabgabe befreit sind 1. Ausspielungen in nach diesem Bundesgesetz konzessionierten Spielbanken im Sinne des § 21,
  2. Ausspielungen mit Glücksspielautomaten auf Basis einer landesrechtlichen Bewilligung unter Einhaltung der Vorgabe des § 4 Abs. 2 in der Fassung vor dem
  Bundesgesetz BGBl. I Nr. 73/2010, 3. die Ausnahmen aus dem Glücksspielmonopol des § 4 Abs. 3 bis 6.“
* **§ 57 Abs 7 GSpG:** „Der Verwaltungskostenbeitrag gemäß § 16 Abs. 2 bis 8 unterliegt einer Glücksspielabgabe von 7,5 vH.“
* **§ 58 Abs 1 GSpG:** „Verlosungen von Vermögensgegenständen gegen Entgelt, die keine Ausspielungen sind und sich an die Öffentlichkeit wenden, und Lotterien
  ohne Erwerbszweck nach §§ 32 bis 35 unterliegen einer Glücksspielabgabe von 12 vH aller erzielbaren Einsätze.“
* **§ 58 Abs 2 GSpG:** „Die Glücksspielabgabe nach Abs. 1 ermäßigt sich für Lotterien ohne Erwerbszweck nach §§ 32 bis 35 auf 5 vH, wenn das gesamte Reinerträgnis
  der Veranstaltung ausschließlich für gemeinnützige, mildtätige oder kirchliche Zwecke verwendet wird.“
* **§ 58 Abs 3 GSpG:** „Glücksspiele im Rahmen von Gewinnspielen (Preisausschreiben) ohne vermögenswerte Leistung gemäß § 2 Abs. 1 Z 2 (Einsatz) unterliegen einer
  Glücksspielabgabe von 5 vH der in Aussicht gestellten vermögenswerten Leistungen (Gewinn), wenn sich das Gewinnspiel (auch) an die inländische Öffentlichkeit
  richtet. Die Steuerpflicht entfällt, wenn die Steuer den Betrag von 500 Euro im Kalenderjahr nicht überschreitet.“
* **§ 60 Abs 47 GSpG:** „§ 17 Abs. 3 Z 7 sowie § 57 Abs. 1, 2 und 7 in der Fassung des Budgetbegleitgesetzes 2025, BGBl. I Nr. 25/2025, treten mit 1. Juli 2025
  in Kraft und sind auf Sachverhalte anzuwenden, bei denen die Abgabenschuld nach dem 30. Juni 2025 entsteht. § 57 Abs. 4 in der Fassung des genannten
  Bundesgesetzes tritt mit 1. Jänner 2026 in Kraft und ist auf Sachverhalte anzuwenden, bei denen die Abgabenschuld nach dem 31. Dezember 2025 entsteht.“
* **Fassung bis 30. Juni 2025** (`NOR40217920`): Abs 1 „einer Glücksspielabgabe von 16 vH vom Einsatz“, Abs 2 „beträgt die Glücksspielabgabe 40 vH der
  Jahresbruttospieleinnahmen“, Abs 4 „beträgt die Glücksspielabgabe 10 vH der um die gesetzliche Umsatzsteuer verminderten Jahresbruttospieleinnahmen
  (Bundesautomaten- und VLT-Abgabe)“, Abs 7 „aufgehoben durch BGBl. I Nr. 118/2016“.
* **§ 6 Abs 1 Z 9 lit d sublit aa UStG 1994:** „d) aa) die mit Wetten gemäß § 33 TP 17 Abs. 1 Z 1 GebG 1957 und mit Ausspielungen gemäß § 2 Abs. 1 GSpG,
  ausgenommen Ausspielungen mit Glücksspielautomaten (§ 2 Abs. 3 GSpG) und mit Video Lotterie Terminals, unmittelbar verbundenen Umsätze“ (Steuerbefreiung).
* **§ 204 Abs 1 und 2 BAO:** „Der festgesetzte Abgabenbetrag oder die Summe der in einem Bescheid festgesetzten Abgabenbeträge ist auf volle Cent abzurunden oder
  aufzurunden. Hiebei sind Beträge unter 0,5 Cent abzurunden, Beträge ab 0,5 Cent aufzurunden. (2) Für die Selbstberechnung von Abgaben (§ 201) gilt Abs. 1
  sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GSpG §57" --gericht Vwgh --text` (41 Treffer, die ersten zehn gelesen), `"GSpG §58"` (21 Treffer, zehn gelesen), `"GSpG §59"`,
`"GSpG §28"`, 7. Dezember 2026. Die Zahlen im Modell stammen aus dem Gesetzestext, nicht aus der Rechtsprechung; die Entscheidungen legen aus:
* **VwGH Ro 2023/16/0004 (1. 2. 2024), `ECLI:AT:VWGH:2024:RO2023160004.J01`:** »Die Besteuerung gemäß § 57 Abs. 1 GSpG 1989 erfasst sowohl verbotene als auch erlaubte Ausspielungen«. Dazu `verbotene_wie_erlaubte`. Nach `.J02` bemisst sich § 57 Abs 1 „nach dem geleisteten Einsatz“ und erfasst nur den Einsatz, dessen Teilnahme vom Inland aus erfolgt; nach `.J04` ist die Bemessungsgrundlage einer Lotterie ohne Erwerbszweck nach § 58 Abs 1 (`ECLI:AT:VWGH:2024:RO2023160004.J00`) »nicht - wie nach § 57 Abs. 1 GSpG - der gezahlte Einsatz, sondern alle erzielbaren Einsätze« (Feld `erzielbareEinsaetzeCent`).
* **VwGH Ra 2022/16/0076 (14. 5. 2024), `ECLI:AT:VWGH:2024:RA2022160076.L01`:** Boni: »Keinesfalls ist es zulässig, gegebene Boni als Gewinne von der Bemessungsgrundlage abzuziehen. Im Zeitpunkt ihrer Einlösung erhöhen Boni hingegen als Einsätze die Bemessungsgrundlage, sofern sie einen unabhängigen Vermögenswert darstellen« (in Geld oder Waren ablösbar oder an andere Spieler übertragbar). »Andernfalls ist der um den geltend gemachten Rabatt – aufgrund der
  Einlösung der Boni – verminderte Einsatz in Ansatz zu bringen. Im Falle eines Freispiels ist von einem Einsatz von Null auszugehen«. Dazu `einsatzCent`,
  `freispiel_einsatz_null`, `boni_nie_gewinn` (Anwendung der Regel auf Abs 1). Für Abgabenschulden ab 1. Jänner 2027 ersetzt § 57a diese Regel (`einsatzCentNach`, `boni_ab_2027`).
* **VwGH Ro 2018/17/0003 (24. 6. 2020), `ECLI:AT:VWGH:2020:RO2018170003.J04`** (zu elektronischen Lotterien): Bei der Bruttospieleinnahme handelt es sich „um eine Rechengröße“, nämlich eine, »die sich aus dem Ertragsrest der Spiele eines bestimmten Zeitraumes ergibt. Daraus folgt weiters, dass die Saldierung nicht für jede einzelne Ausspielung vorzunehmen ist. Vielmehr sind die ausbezahlten Gewinne eines bestimmten Zeitraums von der Summe der Einsätze desselben Zeitraums in Abzug zu bringen«. Dazu `saldo_gesamt_hoechstens_einzeln`. Das Modell überträgt es auf § 57 Abs 3 und 4 (Anwendung; das Erkenntnis betrifft Abs 2). Zum Zeitraum nach `.J05` (derselbe Rechtssatz-Block): Die Abgaben nach § 57 sind (`ECLI:AT:VWGH:2020:RO2018170003.J05`) »jeweils für einen Kalendermonat selbst zu berechnen«; „trotz der Bezeichnung "Jahresbruttospieleinnahmen"“ ist (`ECLI:AT:VWGH:2020:RO2018170003.J05`) »das Kalenderjahr nicht als Saldierungszeitraum
  heranzuziehen«, die Saldierung erfolgt monatlich. Dazu Annahme 2.
* **VwGH Ra 2021/17/0138 (14. 2. 2024), `ECLI:AT:VWGH:2024:RA2021170138.L02`** (gleich VwGH Ro 2019/17/0005, `ECLI:AT:VWGH:2023:RO2019170005.J02`; zuletzt
  VwGH Ra 2024/16/0038, `ECLI:AT:VWGH:2025:RA2024160038.L09`): § 58 Abs 3 (`ECLI:AT:VWGH:2024:RA2021170138.L02`) »sieht eine verhältnismäßige Bemessung der Glücksspielabgabe bei grenzüberschreitenden Glücksspielen unter Zugrundelegung der auf das Inland entfallenden Teilnahmen oder Gewinne nicht vor. Bemessungsgrundlage […] bildet die Gesamtheit aller in Aussicht gestellten Gewinne.« Bei grenzüberschreitenden Preisausschreiben (`ECLI:AT:VWGH:2024:RA2021170138.L02`) »ist nur jener Teil der Gewinne als Bemessungsgrundlage für die inländische
  Glücksspielabgabe nach § 58 Abs. 3 GSpG 1989 heranzuziehen, der der inländischen Öffentlichkeit in Aussicht gestellt wurde«. Dazu `gewinnspielBasis` und
  Spannung 1.
* **Unionsrecht (nicht modelliert):** VwGH Ra 2022/16/0085 (20. 6. 2024, `ECLI:AT:VWGH:2024:RA2022160085.L01`) hat die Bestimmungen des GSpG als
  unionsrechtskonform erachtet, auch für die Besteuerung von Glücksspielen; das Modell rechnet nur das innerstaatliche Recht.

## Spannungen

### Keine verhältnismäßige Bemessung bei grenzüberschreitenden Preisausschreiben, außer wenn der Veranstalter das Inland erkennbar beschränkt
**Art:** Einschränkung

**Wortlaut:** § 58 Abs 3 „Glücksspiele im Rahmen von Gewinnspielen (Preisausschreiben) ohne vermögenswerte Leistung gemäß § 2 Abs. 1 Z 2 (Einsatz) unterliegen
einer Glücksspielabgabe von 5 vH der in Aussicht gestellten vermögenswerten Leistungen (Gewinn), wenn sich das Gewinnspiel (auch) an die inländische Öffentlichkeit
richtet.“ (`NOR40217921`)

**Rechtsprechung:** VwGH Ra 2021/17/0138 (14. 2. 2024), `ECLI:AT:VWGH:2024:RA2021170138.L02`: keine verhältnismäßige Bemessung nach den auf das Inland entfallenden
Teilnahmen oder Gewinnen, Bemessungsgrundlage ist die Gesamtheit aller in Aussicht gestellten Gewinne; bei grenzüberschreitenden Preisausschreiben nur jener Teil, der
der inländischen Öffentlichkeit in Aussicht gestellt wurde (nach den Teilnahmebedingungen). Der Wortlaut sagt nichts über Teile eines Preispools.

**Modell:** folgt der Rechtsprechung (`gewinnspielBasis`): ohne erkennbare Beschränkung auf das Inland die ganze Summe, mit ihr nur der Inlandsanteil
(`gewinnspiel_basis_beispiel`).

### Die Bemessung nach dem Einsatz folgt nicht dem Zufluss beim Veranstalter
**Art:** Höchstgericht

**Wortlaut:** § 57 Abs 1 „einer Glücksspielabgabe von 17,5 vH vom Einsatz“ (`NOR40269942`)

**Rechtsprechung:** VwGH Ro 2023/16/0004 (1. 2. 2024), `ECLI:AT:VWGH:2024:RO2023160004.J02`: § 57 Abs 1 „zielt seinem Wortlaut nach nicht auf einen Erhalt der
Spieleinsätze durch den Veranstalter ab […], sondern bemisst sich nach dem geleisteten Einsatz“.

**Modell:** Der Einsatz ist, was der Spieler leistet (`einsatzCent`), nicht, was beim Veranstalter ankommt; die Spielerin kann einen Bonus als Einsatz einsetzen
(`einsatz_unabhaengiger_bonus`).

## Befunde

* **Wer ohne Bewilligung einen Automaten aufstellt, zahlt mehr als der Bewilligte (`abs3_hoeher_als_abs4`):** In jeder Fassung ist der Satz des Abs 4 (10 beziehungsweise
  11 vH) niedriger als der des Abs 3 (30 vH). Auf die um die Umsatzsteuer verminderten Jahresbruttospieleinnahmen von 12 000 Euro (Umsatzsteuer 20 vH) gerechnet:
  1 100 Euro mit Bewilligung und 3 000 Euro ohne Bewilligung (`automat_beispiel`). Dazu kommen beim Bewilligten die Landeszuschläge (`GSpG.Landesabgaben`).
* **Die Sätze steigen mit dem Budgetbegleitgesetz 2025 (`satz_nie_gesenkt`):** 16 auf 17,5 vH (Abs 1), 40 auf 45 vH (Abs 2) und 10 auf 11 vH (Abs 4), keiner sinkt.
  Maßgeblich ist der Zeitpunkt der Entstehung der Abgabenschuld (§ 60 Abs 47): Für 100 000 Euro Einsatz sind es im Juni 2025 16 000 Euro, im Juli 2025 17 500 Euro
  (`fassung_juli_2025`). Den Satz des Abs 4 hebt erst die Fassung ab 1. Jänner 2026, eine Abgabenschuld im zweiten Halbjahr 2025 hat noch 10 vH.
* **Verbotenes Glücksspiel wird nicht entlastet (`verbotene_wie_erlaubte`):** Eine verbotene Ausspielung ohne Konzession ist ebenso abgabepflichtig wie eine erlaubte
  (VwGH Ro 2023/16/0004); ein Wirtshausautomat ohne Bewilligung (`Begriffe.automatImWirtshaus`) ist eine verbotene Ausspielung und unterliegt der Glücksspielabgabe, und zwar als Automat
  nach Abs 3 (30 vH der um die Umsatzsteuer verminderten Jahresbruttospieleinnahmen), nicht nach Abs 1. Welcher Absatz gilt, ist die Eingabe `Spielart`; `gegenstand` sagt nur, dass die Ausspielung der Abgabe unterliegt.
* **Die Befreiung des Abs 6 Z 3 trifft nur Warenausspielung, Tombola und Kartenturnier (`z3_nur_abs3_bis_6`, Befund; die Zuordnung steht in `gegenstand`, `GSpG.Begriffe`):** Die Landesausspielung nach § 4 Abs 2 gehört nicht dazu, sie bleibt
  abgabepflichtig (Abs 3 oder 4); die Ausnahmen des § 4 Abs 1 betreffen Glücksspiele, die keine Ausspielungen sind, und ohne Ausspielung gibt es keine Abgabe nach § 57 (`ohne_ausspielung_keine_abgabe`). Das Gasthausturnier (`Begriffe.kartenturnier`) ist befreit
  (`kartenturnier_befreit`).
* **Eine elektronische Lotterie zahlt höchstens einmal (`GSpG.Konzessionsabgabe.elektronische_lotterie_gleiche_last`):** Mit Konzession gilt die Konzessionsabgabe von
  45 vH (Abs 2 Satz 2), ohne Konzession die Glücksspielabgabe von 45 vH, nie beide.
* **Boni und Freispiele (`freispiel_einsatz_null`, `einsatz_unabhaengiger_bonus`, `boni_nie_gewinn`):** Ein Freispiel bringt Einsatz null; ein Bonus, den die Spielerin in Geld ablösen
  oder weitergeben kann, zählt als Einsatz; ein bloßer Rabatt mindert den Einsatz; gegebene Boni sind nie Gewinne. Das gilt bis 31. Dezember 2026.
* **Ab 2027 zählen alle Boni als Einsatz (`boni_ab_2027`):** Auch der Rabatt und das Freispiel (ohne Nominalwert mit dem Mindesteinsatz). Nur Konzessionäre und Bewilligungsinhaber dürfen
  gewährte Boni bis zu einem Freibetrag abziehen (`freibetrag_beispiele`).
* **Die Bagatelle des § 58 Abs 3 ist eine Freigrenze (`bagatelle_freigrenze`):** Bis 500 Euro Steuer im Kalenderjahr entfällt die Pflicht ganz; ab 500,01 Euro ist die gesamte Steuer zu
  zahlen. Die Grenze liegt bei 10 000 Euro in Aussicht gestellten Gewinnen; maßgeblich ist nach der Lesart des Modells die nach § 204 BAO gerundete Steuer (`bagatelle_lesart_unterschied`).

**Annahmen:** (1) Die Spielart (Abs 1, Abs 2, Abs 3 oder 4, Abs 6, Abs 7, § 58) ist Eingabe (`Spielart`), weil sie von Wertungen und Berechtigungen abhängt (Konzession, Bewilligung,
Automat oder nicht), die das Modell nicht prüft; nur der Anschluss an `GSpG.Begriffe` (`gegenstand`) übersetzt die Einordnung der §§ 1 bis 4. (2) Die Jahresbruttospieleinnahmen (Abs 5 „eines
Kalenderjahres“) rechnet das Modell für den Abrechnungszeitraum, den der Aufrufer wählt; § 59 Abs 3 verlangt die Selbstberechnung je Kalendermonat, und nach VwGH Ro 2018/17/0003 (`.J05`, zu Abs 2) ist
der Kalendermonat der Saldierungszeitraum, nicht das Kalenderjahr; für Abs 3 und 4 ist das Anwendung, keine eigene Entscheidung (Issue-Kandidat: Ob Abs 3 und 4 ebenso monatlich saldieren). (3) Ein negativer Saldo (mehr Gewinne als Einsätze) ergibt Abgabe null (Nat-Subtraktion); das Gesetz regelt die negative Bemessungsgrundlage
nicht. (4) Rundung: Die selbstberechnete Abgabe wird nach § 204 Abs 2 BAO sinngemäß auf volle Cent kaufmännisch gerundet (Lesart: das Gesetz nennt die Glücksspielabgabe in § 204 nicht; sie ist selbstberechnet,
§ 59 Abs 3). Die Abgabe wird aus der Summe der Bemessungsgrundlage gerechnet, nie als Summe gerundeter Teile. (5) Die Umsatzsteuer, die in den Jahresbruttospieleinnahmen von
Automaten steckt, ist Parameter `ustProzent` (Normalsatz 20); der Betrag wird nicht abgeleitet. (6) Bei turnierförmiger Ausspielung (`Spielart.turnier`) ist vorausgesetzt, dass § 17 Abs 2
nicht anwendbar ist (sonst bleibt der Einsatz Bemessungsgrundlage). (7) Die Bagatelle des § 58 Abs 3 misst die gerundete Steuer an 500 Euro; die Gegenlesart (genaue Steuer) ist
`bagatelleExakt`. (9) Den Freibetrag des § 57a Abs 3 rechnet das Modell nach unten auf volle Cent ab. (10) Der Aufrufer gibt die Gewinne ab 2027 nach § 57a Abs 2 Satz 3 an (nur ausgezahlte Zufallsgewinne) und mindert Einsätze nicht um Erstattungen (Satz 4). (8) Inlandsbezug: § 57 Abs 1 erfasst nach `.J02` nur den Einsatz, dessen Teilnahme vom Inland aus erfolgt; das Modell rechnet mit dem Einsatz, den der Aufrufer als inländisch eingibt, und prüft den Inlandsbezug nicht.

## Nicht modelliert

* § 1 Abs 4 GSpG (Finanzierungsbeitrag) tritt mit 1. Jänner 2028 in Kraft (§ 60 Abs 55) und ist nicht modelliert.
* Entstehung der Abgabenschuld, Schuldner, Haftung, Fälligkeit und Abrechnung (§ 59, Modul `GSpG.Abgabenschuld`), die Bewertung von Waren und geldwerten Leistungen (§ 59 Abs 6, Bewertungsgesetz).
* Ob eine Ausspielung ein Automat, eine Lotterie nach § 12a oder eine Landesausspielung ist (Spielart ist Eingabe); die Konzession (§ 14), die Bewilligung nach § 5 und die Vorgabe des § 4 Abs 2 in der Fassung vor
  BGBl. I Nr. 73/2010 (Abs 6 Z 2) als Tatbestand; der Anwendungsbereich des § 17 Abs 2 beim Turnier (Abs 1 Satz 2).
* Die Höhe des Verwaltungskostenbeitrags nach § 16 Abs 2 bis 8 (Eingabe `verwaltungskostenCent`); Spielbanken (Abgabe nach § 28, Modul `GSpG.Spielbankabgabe`) und Konzessionsabgabe (§ 17, Modul `GSpG.Konzessionsabgabe`).
* Zuschläge der Länder (Modul `GSpG.Landesabgaben`), Unionsrecht, die Umsatzsteuer selbst (nur die Befreiung des § 6 Abs 1 Z 9 lit d sublit aa als `ustBefreitLitD`).
* Wetten (Wettgebühr nach dem GebG, Modul `GebG.Wettgebuehr`).
* § 4 Abs 4 (Lebensversicherungsverträge mit vorzeitiger Zahlung für den Fall der Auslosung, nicht dem Monopol unterliegend): kein Einordnungszweig; ob solche Verträge als Ausspielung der Abgabe unterliegen, ist offen und nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 57, 58, 60 Abs 47 GSpG (Glücksspielabgabe in drei Fassungen, Befreiungen, Bagatelle, Gewinnspiele), VwGH Ro 2023/16/0004, Ra 2022/16/0076, Ro 2018/17/0003, Ra 2021/17/0138 | `fassung_juli_2025`, `satz_nie_gesenkt`, `abs3_hoeher_als_abs4`, `verbotene_wie_erlaubte`, `z3_nur_abs3_bis_6`, `freispiel_einsatz_null`, `saldo_gesamt_hoechstens_einzeln`, `bagatelle_freigrenze`, `bagatelle_lesart_unterschied`, `gewinnspiel_basis_beispiel`, `boni_ab_2027`, `freibetrag_beispiele`

namespace AustrianLawLean.GSpG.Gluecksspielabgabe

open AustrianLawLean.GSpG.Begriffe

/-! ## Zeit, Fassungen und Rundung -/

/-- Ein Kalendermonat als Zahl `jahr * 100 + monat` (etwa 202607 für Juli 2026). Die Abgabenschuld entsteht mit dem Tag der Handlung (§ 59 Abs 1); das Modell kennt nur
    den Monat, weil alle Stichtage des § 60 Abs 47 Monatsgrenzen sind. -/
abbrev Monat := Nat

/-- Der Monat zu Jahr und Monat (1 bis 12). -/
def monat (jahr mon : Nat) : Monat := jahr * 100 + mon

/-- Die drei Fassungen des § 57 nach dem Zeitpunkt der Entstehung der Abgabenschuld (§ 60 Abs 47): bis 30. Juni 2025 (16, 40 und 10 vH), vom 1. Juli bis 31. Dezember 2025 (17,5, 45 und
    noch 10 vH, dazu der Verwaltungskostenbeitrag nach Abs 7) und ab 1. Jänner 2026 (Abs 4 mit 11 vH). -/
inductive Fassung where
  /-- Abgabenschuld bis 30. Juni 2025. -/
  | bisJuni2025
  /-- Abgabenschuld vom 1. Juli bis 31. Dezember 2025. -/
  | juliBisDezember2025
  /-- Abgabenschuld ab 1. Jänner 2026. -/
  | ab2026
  deriving DecidableEq, Repr

/-- § 60 Abs 47: Die Fassung nach dem Monat, in dem die Abgabenschuld entsteht. -/
def fassung (m : Monat) : Fassung :=
  if m < 202507 then .bisJuni2025 else if m < 202601 then .juliBisDezember2025 else .ab2026

/-- § 204 Abs 1 BAO: Der Bruch `z / n` auf volle Cent gerundet, Beträge unter 0,5 Cent ab, ab 0,5 Cent auf (`n` positiv). -/
def rundeKaufm (z n : Nat) : Nat := (2 * z + n) / (2 * n)

/-! ## Spielart, Satz und Bemessung -/

/-- Die Spielarten, für die § 57 und § 58 verschiedene Sätze und Bemessungsgrundlagen vorsehen. -/
inductive Spielart where
  /-- § 57 Abs 1 Satz 1: Ausspielung, Bemessung nach dem Einsatz. -/
  | ausspielung
  /-- § 57 Abs 1 Satz 2: turnierförmige Ausspielung, Bemessung nach den in Aussicht gestellten Gewinnen des Turniers. -/
  | turnier
  /-- § 57 Abs 2: Online-Glücksspiel (§ 13) und über elektronische Medien zentralseitig entschiedene Lotterien (bis 30. September 2027 auch die alte elektronische Lotterie nach § 12a), Bemessung nach den Jahresbruttospieleinnahmen. -/
  | elektronischeLotterie
  /-- § 57 Abs 3: Glücksspielautomat oder Video-Lotterie-Terminal ohne Bewilligung nach § 5 und ohne Konzession nach § 14. -/
  | automatOderVltOhneBerechtigung
  /-- § 57 Abs 4: Bundesautomaten- und VLT-Abgabe (Glücksspielautomat mit landesrechtlicher Bewilligung nach § 5 oder Video-Lotterie-Terminal mit Konzession nach § 14). -/
  | bundesautomatenVlt
  /-- § 57 Abs 6 Z 1: Ausspielung in einer konzessionierten Spielbank (befreit). -/
  | spielbank
  /-- § 57 Abs 6 Z 2: Glücksspielautomat mit landesrechtlicher Bewilligung nach altem § 4 Abs 2 (befreit). -/
  | automatAltbewilligung
  /-- § 57 Abs 6 Z 3: Ausnahme aus dem Monopol nach § 4 Abs 3 bis 6 (befreit). -/
  | monopolausnahme
  /-- § 57 Abs 7: Verwaltungskostenbeitrag nach § 16 Abs 2 bis 8. -/
  | verwaltungskostenbeitrag
  /-- § 58 Abs 1: Verlosung von Vermögensgegenständen gegen Entgelt, die keine Ausspielung ist. -/
  | verlosung
  /-- § 58 Abs 1 und 2: Lotterie ohne Erwerbszweck nach §§ 32 bis 35. -/
  | lotterieOhneErwerbszweck
  /-- § 58 Abs 3: Gewinnspiel (Preisausschreiben) ohne Einsatz, das sich auch an die inländische Öffentlichkeit richtet. -/
  | gewinnspiel
  deriving DecidableEq, Repr

/-- Satz des § 57 Abs 1 in Promille (160 und 175 für 16 und 17,5 vH). -/
def satzAbs1 : Fassung → Nat
  | .bisJuni2025 => 160
  | _ => 175

/-- Satz des § 57 Abs 2 in Promille (400 und 450 für 40 und 45 vH). -/
def satzAbs2 : Fassung → Nat
  | .bisJuni2025 => 400
  | _ => 450

/-- Satz des § 57 Abs 3 in Promille (30 vH, in allen Fassungen). -/
def satzAbs3 : Nat := 300

/-- Satz des § 57 Abs 4 in Promille (100 bis Ende 2025 für 10 vH, ab 1. Jänner 2026 110 für 11 vH, § 60 Abs 47 Satz 2). -/
def satzAbs4 : Fassung → Nat
  | .ab2026 => 110
  | _ => 100

/-- Satz des § 57 Abs 7 in Promille (75 für 7,5 vH); vor dem 1. Juli 2025 gibt es keinen Abs 7 (`none`). -/
def satzAbs7 : Fassung → Option Nat
  | .bisJuni2025 => none
  | _ => some 75

/-- Der Satz in Promille, den § 57 oder § 58 für die Spielart vorsieht; `none` heißt: kein Satz (befreit oder, beim Verwaltungskostenbeitrag vor Juli 2025, kein Tatbestand).
    Bei `lotterieOhneErwerbszweck` ist der Satz ohne die Ermäßigung des § 58 Abs 2 genannt (12 vH). -/
def satzPromille (f : Fassung) : Spielart → Option Nat
  | .ausspielung => some (satzAbs1 f)
  | .turnier => some (satzAbs1 f)
  | .elektronischeLotterie => some (satzAbs2 f)
  | .automatOderVltOhneBerechtigung => some satzAbs3
  | .bundesautomatenVlt => some (satzAbs4 f)
  | .verwaltungskostenbeitrag => satzAbs7 f
  | .verlosung => some 120
  | .lotterieOhneErwerbszweck => some 120
  | .gewinnspiel => some 50
  | .spielbank => none
  | .automatAltbewilligung => none
  | .monopolausnahme => none

/-- Die Grundlage, nach der sich die Abgabe bemisst. -/
inductive Basis where
  /-- Summe der Einsätze (Abs 1 Satz 1). -/
  | einsatz
  /-- Die in Aussicht gestellten Gewinne des Turniers (Abs 1 Satz 2) beziehungsweise der Gewinne des Gewinnspiels (§ 58 Abs 3). -/
  | inAussichtGestellt
  /-- Jahresbruttospieleinnahmen (Abs 2). -/
  | jbse
  /-- Um die gesetzliche Umsatzsteuer verminderte Jahresbruttospieleinnahmen (Abs 3 und 4). -/
  | jbseOhneUst
  /-- Der Verwaltungskostenbeitrag (Abs 7). -/
  | verwaltungskosten
  /-- Alle erzielbaren Einsätze (§ 58 Abs 1). -/
  | erzielbareEinsaetze
  deriving DecidableEq, Repr

/-- Die Bemessungsgrundlage der Spielart; `none` bei den befreiten. -/
def Spielart.basis : Spielart → Option Basis
  | .ausspielung => some .einsatz
  | .turnier => some .inAussichtGestellt
  | .elektronischeLotterie => some .jbse
  | .automatOderVltOhneBerechtigung => some .jbseOhneUst
  | .bundesautomatenVlt => some .jbseOhneUst
  | .verwaltungskostenbeitrag => some .verwaltungskosten
  | .verlosung => some .erzielbareEinsaetze
  | .lotterieOhneErwerbszweck => some .erzielbareEinsaetze
  | .gewinnspiel => some .inAussichtGestellt
  | .spielbank => none
  | .automatAltbewilligung => none
  | .monopolausnahme => none

/-- § 6 Abs 1 Z 9 lit d sublit aa UStG 1994: Die mit Ausspielungen nach § 2 Abs 1 GSpG unmittelbar verbundenen Umsätze sind von der Umsatzsteuer befreit, ausgenommen Ausspielungen mit
    Glücksspielautomaten und Video-Lotterie-Terminals. Für die Spielarten der Glücksspielabgabe: befreit sind alle, außer Automaten und Video-Lotterie-Terminals.
    (Die Befreiung nennt ausdrücklich Ausspielungen nach § 2 Abs 1 GSpG; Verlosung, Gewinnspiel und Verwaltungskostenbeitrag sind keine Ausspielungen oder keine Umsätze dieser Art,
    der Wert `false` bedeutet hier nur: nicht unter dieser Befreiung geprüft.) -/
def ustBefreitLitD : Spielart → Bool
  | .ausspielung => true
  | .turnier => true
  | .elektronischeLotterie => true
  | .spielbank => true
  | .automatOderVltOhneBerechtigung => false
  | .bundesautomatenVlt => false
  | .automatAltbewilligung => false
  | .monopolausnahme => false
  | .verwaltungskostenbeitrag => false
  | .verlosung => false
  | .lotterieOhneErwerbszweck => false
  | .gewinnspiel => false

/-! ## Einsatz, Boni und Jahresbruttospieleinnahmen -/

/-- Der Spielbetrag einer Spielteilnahme mit Bonus. -/
structure Spielbetrag where
  /-- Der gesamte eingesetzte Betrag (aus Geld und Bonus) in Cent. -/
  spielbetragCent : Nat
  /-- Der Teil davon, den ein Bonus (Gutschein, Freispiel) deckt, in Cent. -/
  bonusCent : Nat
  /-- Der Bonus ist ein unabhängiger Vermögenswert (in Geld oder Waren ablösbar oder an andere Spieler übertragbar). -/
  bonusUnabhaengig : Bool
  deriving DecidableEq, Repr

/-- Der Einsatz nach VwGH Ra 2022/16/0076: Ein Bonus, der ein unabhängiger Vermögenswert ist, zählt bei Einlösung als Einsatz (der ganze Spielbetrag); sonst ist der um den Rabatt
    (den vom Bonus gedeckten Teil) verminderte Einsatz anzusetzen (Anwendung der Regel auf § 57 Abs 1; `Nat`-Subtraktion klemmt bei null). -/
def einsatzCent (b : Spielbetrag) : Nat :=
  if b.bonusUnabhaengig then b.spielbetragCent else b.spielbetragCent - b.bonusCent

/-- § 57a Abs 2 (Abgabenschuld ab 1. Jänner 2027): Alle Boni zählen als Einsatz, der ganze Spielbetrag; ein Gratis- oder Freispiel ohne Nominalwert zählt mit dem Mindesteinsatz des Spiels.
    Davor die Regel der Rechtsprechung (`einsatzCent`). `m` ist der Monat der Entstehung der Abgabenschuld. -/
def einsatzCentNach (m : Monat) (b : Spielbetrag) (freispielOhneNominalwert : Bool) (mindesteinsatzCent : Nat) : Nat :=
  if m < 202701 then einsatzCent b
  else if freispielOhneNominalwert then mindesteinsatzCent else b.spielbetragCent

/-- Wer nach § 57a Abs 3 gewährte Boni abziehen darf, und von welcher Größe der Freibetrag gerechnet wird. -/
inductive BoniAbzug where
  /-- Z 1: Bewilligungsinhaber nach § 5 (Basis: Jahresbruttospieleinnahmen ohne Umsatzsteuer). -/
  | bewilligungAutomat
  /-- Z 2: Konzessionär nach § 14, § 17 Abs 3 Z 1 bis 6 und § 57 Abs 1 (Basis: Einsätze). -/
  | konzessionEinsaetze
  /-- Z 2: derselbe, § 57 Abs 7 (Basis: Verwaltungskostenbeiträge). -/
  | konzessionVerwaltungskosten
  /-- Z 3: Konzessionär nach § 14, § 17 Abs 3 Z 7 (Basis: Jahresbruttospieleinnahmen). -/
  | konzessionJbse
  deriving DecidableEq, Repr

/-- Der Höchstsatz des Freibetrags in Promille (§ 57a Abs 3). -/
def BoniAbzug.promille : BoniAbzug → Nat
  | .bewilligungAutomat | .konzessionJbse => 50
  | .konzessionEinsaetze | .konzessionVerwaltungskosten => 3

/-- § 57a Abs 3: abziehbarer Teil der tatsächlich gewährten Boni, höchstens der Freibetrag; vor 2027 gibt es keinen Abzug nach § 57a. Wer weder Konzession nach § 14 noch Bewilligung nach § 5 hat,
    hat keine `BoniAbzug`-Art und zieht nichts ab. -/
def boniAbzugCent (m : Monat) (art : BoniAbzug) (gewaehrteBoniCent basisCent : Nat) : Nat :=
  if m < 202701 then 0 else min gewaehrteBoniCent (basisCent * art.promille / 1000)

/-- Befund: Ein Rabatt von 4 Euro bei 10 Euro Spielbetrag mindert bis 2026 den Einsatz auf 6 Euro, ab 2027 zählen 10 Euro; ein Freispiel ohne Nominalwert bringt ab 2027 den Mindesteinsatz. -/
theorem boni_ab_2027 :
    einsatzCentNach 202612 ⟨1000, 400, false⟩ false 0 = 600 ∧
    einsatzCentNach 202701 ⟨1000, 400, false⟩ false 0 = 1000 ∧
    einsatzCentNach 202612 ⟨100, 100, false⟩ false 0 = 0 ∧
    einsatzCentNach 202701 ⟨0, 0, false⟩ true 50 = 50 := by
  decide

theorem freibetrag_beispiele :
    boniAbzugCent 202701 .bewilligungAutomat 100000 1000000 = 50000 ∧
    boniAbzugCent 202701 .bewilligungAutomat 20000 1000000 = 20000 ∧
    boniAbzugCent 202701 .konzessionEinsaetze 100000 1000000 = 3000 ∧
    boniAbzugCent 202612 .konzessionJbse 100000 1000000 = 0 := by
  decide

/-- Die Jahresbruttospieleinnahmen (§ 57 Abs 5): Einsätze abzüglich ausgezahlter Gewinne des Abrechnungszeitraums. Gegebene Boni sind keine Gewinne und werden nicht abgezogen
    (VwGH Ra 2022/16/0076); ein negativer Saldo ergibt null (Annahme 3). Die Funktion hat deshalb keinen Parameter für gegebene Boni. -/
def jbse (einsaetzeCent gewinneCent : Nat) : Nat := einsaetzeCent - gewinneCent

/-- Der Sachverhalt eines Abrechnungszeitraums (in Cent). -/
structure Sachverhalt where
  /-- Die Spielart. -/
  art : Spielart
  /-- Summe der Einsätze (Abs 1, auch Basis der Jahresbruttospieleinnahmen). -/
  einsaetzeCent : Nat := 0
  /-- Summe der ausgezahlten Gewinne (für die Jahresbruttospieleinnahmen). -/
  gewinneCent : Nat := 0
  /-- Die in Aussicht gestellten Gewinne des Turniers (Abs 1 Satz 2) oder des Gewinnspiels (§ 58 Abs 3), Bemessungsgrundlage nach der Rechtsprechung (`gewinnspielBasis`). -/
  inAussichtGestelltCent : Nat := 0
  /-- Alle erzielbaren Einsätze einer Verlosung oder Lotterie ohne Erwerbszweck (§ 58 Abs 1). -/
  erzielbareEinsaetzeCent : Nat := 0
  /-- Der Verwaltungskostenbeitrag nach § 16 Abs 2 bis 8 (Abs 7). -/
  verwaltungskostenCent : Nat := 0
  /-- § 58 Abs 2: Das gesamte Reinerträgnis wird ausschließlich für gemeinnützige, mildtätige oder kirchliche Zwecke verwendet. -/
  gemeinnuetzig : Bool := false
  /-- § 57 Abs 2 Satz 2: Es besteht eine Abgabenpflicht nach § 17 Abs 3 (Konzessionsabgabe). -/
  konzessionsabgabepflichtig : Bool := false
  deriving DecidableEq, Repr

/-- Der Grund, aus dem eine Ausspielung von der Glücksspielabgabe befreit ist. -/
inductive Befreiung where
  /-- § 57 Abs 6 Z 1: konzessionierte Spielbank. -/
  | spielbank
  /-- § 57 Abs 6 Z 2: Glücksspielautomat mit landesrechtlicher Bewilligung nach altem § 4 Abs 2. -/
  | automatAltbewilligung
  /-- § 57 Abs 6 Z 3: Ausnahme aus dem Monopol nach § 4 Abs 3 bis 6. -/
  | monopolausnahme
  /-- § 57 Abs 2 Satz 2: Abgabenpflicht nach § 17 Abs 3 besteht. -/
  | konzessionsabgabepflichtig
  deriving DecidableEq, Repr

/-- Das Ergebnis der Rechnung: befreit, kein Tatbestand, Bagatelle oder Abgabe in Cent. Befreit, kein Tatbestand und Abgabe null sind verschiedene Dinge. -/
inductive Ergebnis where
  /-- Von der Glücksspielabgabe befreit (§ 57 Abs 2 Satz 2, Abs 6). -/
  | befreit (grund : Befreiung)
  /-- Kein Abgabentatbestand: der Verwaltungskostenbeitrag vor dem 1. Juli 2025 (Abs 7 war aufgehoben). -/
  | keinTatbestand
  /-- § 58 Abs 3 Satz 2: Die Steuerpflicht entfällt (die Steuer überschreitet 500 Euro im Kalenderjahr nicht). -/
  | bagatelle
  /-- Die Glücksspielabgabe in Cent, nach § 204 BAO gerundet. -/
  | abgabe (cent : Nat)
  deriving DecidableEq, Repr

/-- § 58 Abs 3 Satz 2 nach der Lesart des Modells: Die Steuer (auf volle Cent gerundet, § 204 BAO) überschreitet 500 Euro nicht. -/
def bagatelle (gewinneCent : Nat) : Bool := decide (rundeKaufm (gewinneCent * 50) 1000 ≤ 50000)

/-- Die Gegenlesart zu `bagatelle`: Die genaue (ungerundete) Steuer überschreitet 500 Euro nicht (5 vH der Gewinne höchstens 50 000 Cent). -/
def bagatelleExakt (gewinneCent : Nat) : Bool := decide (gewinneCent * 50 ≤ 50000 * 1000)

/-- Die Glücksspielabgabe nach §§ 57 und 58 für den Abrechnungszeitraum der Fassung `f` (gerundet auf volle Cent, § 204 Abs 2 BAO sinngemäß). `ustProzent` ist der Umsatzsteuersatz
    für die Jahresbruttospieleinnahmen der Automaten (Abs 3 und 4, Normalsatz 20). -/
def ergebnis (f : Fassung) (s : Sachverhalt) (ustProzent : Nat) : Ergebnis :=
  match s.art with
  | .spielbank => .befreit .spielbank
  | .automatAltbewilligung => .befreit .automatAltbewilligung
  | .monopolausnahme => .befreit .monopolausnahme
  | .ausspielung => .abgabe (rundeKaufm (s.einsaetzeCent * satzAbs1 f) 1000)
  | .turnier => .abgabe (rundeKaufm (s.inAussichtGestelltCent * satzAbs1 f) 1000)
  | .elektronischeLotterie =>
      if s.konzessionsabgabepflichtig then .befreit .konzessionsabgabepflichtig
      else .abgabe (rundeKaufm (jbse s.einsaetzeCent s.gewinneCent * satzAbs2 f) 1000)
  | .automatOderVltOhneBerechtigung =>
      .abgabe (rundeKaufm (jbse s.einsaetzeCent s.gewinneCent * 100 * satzAbs3) (1000 * (100 + ustProzent)))
  | .bundesautomatenVlt =>
      .abgabe (rundeKaufm (jbse s.einsaetzeCent s.gewinneCent * 100 * satzAbs4 f) (1000 * (100 + ustProzent)))
  | .verwaltungskostenbeitrag =>
      match satzAbs7 f with
      | none => .keinTatbestand
      | some p => .abgabe (rundeKaufm (s.verwaltungskostenCent * p) 1000)
  | .verlosung => .abgabe (rundeKaufm (s.erzielbareEinsaetzeCent * 120) 1000)
  | .lotterieOhneErwerbszweck =>
      .abgabe (rundeKaufm (s.erzielbareEinsaetzeCent * (if s.gemeinnuetzig then 50 else 120)) 1000)
  | .gewinnspiel =>
      if bagatelle s.inAussichtGestelltCent then .bagatelle
      else .abgabe (rundeKaufm (s.inAussichtGestelltCent * 50) 1000)

/-- § 58 Abs 3 nach VwGH Ra 2021/17/0138: Bemessungsgrundlage ist die Gesamtheit der in Aussicht gestellten Gewinne; nur wenn der Veranstalter die Beschränkung des Preispools
    auf das Inland gegenüber der inländischen Öffentlichkeit zum Ausdruck gebracht hat (Teilnahmebedingungen), zählt allein der der inländischen Öffentlichkeit in Aussicht gestellte
    Teil. -/
def gewinnspielBasis (gesamtCent inlandCent : Nat) (beschraenkungKommuniziert : Bool) : Nat :=
  if beschraenkungKommuniziert then inlandCent else gesamtCent

/-! ## Anschluss an `GSpG.Begriffe` -/

/-- Wie eine Einordnung nach §§ 1 bis 4 auf die Glücksspielabgabe wirkt. -/
inductive Gegenstand where
  /-- Eine Ausspielung (erlaubt oder verboten), die der Glücksspielabgabe nach § 57 unterliegt: nach Abs 1, bei Ausspielungen mit Glücksspielautomaten und Video-Lotterie-Terminals nach Abs 3 oder 4 (Abs 1 gilt „vorbehaltlich der folgenden Absätze“). -/
  | ausspielung
  /-- Eine Ausnahme aus dem Monopol nach § 4 Abs 3 bis 6: befreit nach § 57 Abs 6 Z 3. -/
  | befreitAbs6Z3
  /-- Eine Landesausspielung (§ 4 Abs 2): fällt nicht unter Abs 6 Z 3; die Abgabe richtet sich nach Abs 3 oder 4 (Automaten). -/
  | landesausspielungAbs3Oder4
  /-- Keine Ausspielung (kein Glücksspiel, Monopol ohne Ausspielung, § 4 Abs 1): Abs 1 setzt eine Ausspielung voraus, das Gesetz sieht keine Glücksspielabgabe vor. -/
  | keineAusspielung
  deriving DecidableEq, Repr

/-- § 57 Abs 6 Z 3: Die Ausnahmen aus dem Glücksspielmonopol des § 4 Abs 3 bis 6 sind Warenausspielung (Abs 3), Tombola (Abs 5) und Kartenturnier (Abs 6). -/
def befreitNachAbs6Z3 : Ausnahme → Bool
  | .warenausspielung => true
  | .tombola => true
  | .kartenturnier => true
  | .landesausspielung => false
  | .zeitvertreibGeringeBetraege => false
  | .einmaligVeraeusserung => false

/-- Die Einordnung nach §§ 1 bis 4 und die Glücksspielabgabe. -/
def gegenstand : Einordnung → Gegenstand
  | .verboteneAusspielung => .ausspielung
  | .erlaubteAusspielung => .ausspielung
  | .vomMonopolAusgenommen g =>
      if befreitNachAbs6Z3 g then .befreitAbs6Z3
      else match g with
        | .landesausspielung => .landesausspielungAbs3Oder4
        | _ => .keineAusspielung
  | .keinGluecksspiel => .keineAusspielung
  | .monopolOhneAusspielung => .keineAusspielung

/-! ## Sätze -/

/-- Die Fassung hängt am Monat der Entstehung der Abgabenschuld: Mai und Juni 2025 haben die alte, Juli bis Dezember 2025 die mittlere, ab Jänner 2026 die neue Fassung.
    (Definitionssatz, ausgewiesen: wertet die Definition `fassung` aus.) -/
theorem fassung_juli_2025 :
    fassung (monat 2025 6) = .bisJuni2025 ∧ fassung (monat 2025 7) = .juliBisDezember2025 ∧
    fassung (monat 2025 12) = .juliBisDezember2025 ∧ fassung (monat 2026 1) = .ab2026 ∧
    ergebnis (fassung (monat 2025 6)) { art := .ausspielung, einsaetzeCent := 10000000 } 20 = .abgabe 1600000 ∧
    ergebnis (fassung (monat 2025 7)) { art := .ausspielung, einsaetzeCent := 10000000 } 20 = .abgabe 1750000 := by
  decide

/-- Befund: Die Sätze für Ausspielungen (Abs 1), elektronische Lotterien (Abs 2) und die Bundesautomaten- und VLT-Abgabe (Abs 4) werden mit der Fassung nie niedriger
    (Budgetbegleitgesetz 2025: 16 auf 17,5, 40 auf 45, 10 auf 11 vH). -/
theorem satz_nie_gesenkt (a : Spielart) (x y : Nat)
    (hx : satzPromille .bisJuni2025 a = some x) (hy : satzPromille .ab2026 a = some y) : x ≤ y := by
  cases a <;> simp_all [satzPromille, satzAbs1, satzAbs2, satzAbs3, satzAbs4, satzAbs7] <;> omega

/-- Befund: Wer ohne Bewilligung einen Automaten aufstellt (Abs 3, 30 vH), zahlt in jeder Fassung mehr als der Bewilligte (Abs 4, 10 oder 11 vH). -/
theorem abs3_hoeher_als_abs4 (f : Fassung) : satzAbs4 f < satzAbs3 := by
  cases f <;> decide

/-- Beispiel (Nicht-Leerheit von `abs3_hoeher_als_abs4`): Jahresbruttospieleinnahmen von 12 000 Euro einschließlich 20 vH Umsatzsteuer, also 10 000 Euro netto: mit Bewilligung
    ab 2026 1 100 Euro, ohne Bewilligung 3 000 Euro (Abs 4 gegen Abs 3), in der Fassung 2025 mit Bewilligung 1 000 Euro. -/
theorem automat_beispiel :
    ergebnis .ab2026 { art := .bundesautomatenVlt, einsaetzeCent := 5000000, gewinneCent := 3800000 } 20 = .abgabe 110000 ∧
    ergebnis .ab2026 { art := .automatOderVltOhneBerechtigung, einsaetzeCent := 5000000, gewinneCent := 3800000 } 20 = .abgabe 300000 ∧
    ergebnis .juliBisDezember2025 { art := .bundesautomatenVlt, einsaetzeCent := 5000000, gewinneCent := 3800000 } 20 = .abgabe 100000 := by
  decide

/-- Befund: Die Befreiungen des Abs 6 zahlen nie, gleich welche Zahlen vorliegen (befreit, nicht „Abgabe null“). -/
theorem befreite_zahlen_nie (f : Fassung) (s : Sachverhalt) (u : Nat)
    (h : s.art = .spielbank ∨ s.art = .automatAltbewilligung ∨ s.art = .monopolausnahme) :
    ∃ g, ergebnis f s u = .befreit g := by
  rcases h with h | h | h <;> simp [ergebnis, h]

/-- Der Zusammenhang zwischen Satz, Basis und Ergebnis: Bei jeder Spielart ohne Satz (`satzPromille = none`) gibt es entweder eine Befreiung oder keinen Tatbestand, nie eine Abgabe. -/
theorem ohne_satz_keine_abgabe (f : Fassung) (s : Sachverhalt) (u : Nat) (h : satzPromille f s.art = none) :
    ∀ c, ergebnis f s u ≠ .abgabe c := by
  intro c
  cases hs : s.art <;> simp_all [satzPromille, ergebnis, satzAbs7]

/-- Befund: Der Verwaltungskostenbeitrag unterliegt erst ab dem 1. Juli 2025 der Glücksspielabgabe (7,5 vH); davor gibt es keinen Abs 7 (`keinTatbestand`, nicht „null“). -/
theorem verwaltungskostenbeitrag_ab_juli_2025 :
    ergebnis (fassung (monat 2025 6)) { art := .verwaltungskostenbeitrag, verwaltungskostenCent := 100000 } 20 = .keinTatbestand ∧
    ergebnis (fassung (monat 2025 7)) { art := .verwaltungskostenbeitrag, verwaltungskostenCent := 100000 } 20 = .abgabe 7500 := by
  decide

/-- Eine elektronische Lotterie ohne Konzessionsabgabe unterliegt der Glücksspielabgabe von 45 vH der Jahresbruttospieleinnahmen (ab 1. Juli 2025; davor 40 vH); mit Konzessionsabgabe
    ist sie befreit (Abs 2 Satz 2). -/
theorem elektronische_lotterie_abs2 :
    ergebnis .ab2026 { art := .elektronischeLotterie, einsaetzeCent := 10000000, gewinneCent := 8000000 } 20 = .abgabe 900000 ∧
    ergebnis .bisJuni2025 { art := .elektronischeLotterie, einsaetzeCent := 10000000, gewinneCent := 8000000 } 20 = .abgabe 800000 ∧
    ergebnis .ab2026 { art := .elektronischeLotterie, einsaetzeCent := 10000000, gewinneCent := 8000000, konzessionsabgabepflichtig := true } 20
      = .befreit .konzessionsabgabepflichtig := by
  decide

/-- Befund (Anschluss an die Umsatzsteuer): Die Bemessung nach den um die Umsatzsteuer verminderten Jahresbruttospieleinnahmen (Abs 3 und 4) betrifft nur Spielarten, deren Umsätze
    nicht nach § 6 Abs 1 Z 9 lit d sublit aa UStG befreit sind (nicht umgekehrt: nicht jede nicht befreite Spielart wird netto bemessen). (Folge aus dem Wortlaut der Befreiung, die Automaten und Video-Lotterie-Terminals ausnimmt.) -/
theorem netto_nur_wo_ust (a : Spielart) (h : a.basis = some .jbseOhneUst) : ustBefreitLitD a = false := by
  cases a <;> simp_all [Spielart.basis, ustBefreitLitD]

/-! ## Gegenstand und Einordnung -/

/-- Befund (VwGH Ro 2023/16/0004): Verbotene und erlaubte Ausspielungen sind gleichermaßen Gegenstand der Glücksspielabgabe nach § 57. -/
theorem verbotene_wie_erlaubte :
    gegenstand .verboteneAusspielung = .ausspielung ∧ gegenstand .erlaubteAusspielung = .ausspielung ∧
    automatImWirtshaus.einordnung = .verboteneAusspielung ∧
    gegenstand automatImWirtshaus.einordnung = .ausspielung := by
  decide

/-- Befund: Die Befreiung des Abs 6 Z 3 trifft nur Warenausspielung, Tombola und Kartenturnier; die Landesausspielung bleibt abgabepflichtig (Abs 3 oder 4); die Ausnahmen des § 4 Abs 1
    betreffen Glücksspiele, die keine Ausspielungen sind. -/
theorem z3_nur_abs3_bis_6 :
    gegenstand (.vomMonopolAusgenommen .warenausspielung) = .befreitAbs6Z3 ∧
    gegenstand (.vomMonopolAusgenommen .tombola) = .befreitAbs6Z3 ∧
    gegenstand (.vomMonopolAusgenommen .kartenturnier) = .befreitAbs6Z3 ∧
    gegenstand (.vomMonopolAusgenommen .landesausspielung) = .landesausspielungAbs3Oder4 ∧
    gegenstand (.vomMonopolAusgenommen .zeitvertreibGeringeBetraege) = .keineAusspielung ∧
    gegenstand (.vomMonopolAusgenommen .einmaligVeraeusserung) = .keineAusspielung := by
  decide

/-- Befund: Ohne Ausspielung (Geschicklichkeitsspiel, Pokerrunde unter Freunden) gibt es keine Glücksspielabgabe nach § 57. -/
theorem ohne_ausspielung_keine_abgabe :
    gegenstand geschicklichkeit.einordnung = .keineAusspielung ∧ gegenstand pokerrunde.einordnung = .keineAusspielung ∧
    gegenstand spielOhneEinsatz.einordnung = .keineAusspielung := by
  decide

/-- Das Gasthausturnier (`Begriffe.kartenturnier`) ist als Ausnahme aus dem Monopol nach Abs 6 Z 3 von der Glücksspielabgabe befreit; mit 11 Euro Einsatz fiele es aus der Ausnahme und
    wäre abgabepflichtig. -/
theorem kartenturnier_befreit :
    gegenstand kartenturnier.einordnung = .befreitAbs6Z3 ∧
    gegenstand (turnierMit 1100 40 40000).einordnung = .ausspielung := by
  decide

/-! ## Boni, Saldo und Bagatelle -/

/-- Befund (VwGH Ra 2022/16/0076): Im Falle eines Freispiels (der Bonus deckt den ganzen Spielbetrag, ohne unabhängiger Vermögenswert zu sein) ist der Einsatz null; dann ist auch die Abgabe null. -/
theorem freispiel_einsatz_null (n : Nat) :
    einsatzCent { spielbetragCent := n, bonusCent := n, bonusUnabhaengig := false } = 0 := by
  simp [einsatzCent]

/-- Befund: Ein Bonus, den die Spielerin in Geld oder Waren ablösen oder weitergeben kann, zählt als Einsatz (der ganze Spielbetrag); ein bloßer Rabattbonus mindert den Einsatz. Der unabhängige Bonus
    führt nie zu weniger Einsatz als der Rabattbonus. -/
theorem einsatz_unabhaengiger_bonus (n b : Nat) :
    einsatzCent { spielbetragCent := n, bonusCent := b, bonusUnabhaengig := true } = n ∧
    einsatzCent { spielbetragCent := n, bonusCent := b, bonusUnabhaengig := false } = n - b ∧
    einsatzCent { spielbetragCent := n, bonusCent := b, bonusUnabhaengig := false } ≤
      einsatzCent { spielbetragCent := n, bonusCent := b, bonusUnabhaengig := true } := by
  simp [einsatzCent]

/-- Beispiel (Nicht-Leerheit): Ein Spielbetrag von 10 Euro, davon 4 Euro Bonus: als Rabatt 6 Euro Einsatz, als unabhängiger Vermögenswert 10 Euro; ein Freispiel (Bonus 10 Euro, nicht ablösbar) 0. -/
theorem boni_beispiel :
    einsatzCent { spielbetragCent := 1000, bonusCent := 400, bonusUnabhaengig := false } = 600 ∧
    einsatzCent { spielbetragCent := 1000, bonusCent := 400, bonusUnabhaengig := true } = 1000 ∧
    einsatzCent { spielbetragCent := 1000, bonusCent := 1000, bonusUnabhaengig := false } = 0 := by
  decide

/-- Befund (VwGH Ra 2022/16/0076, Anwendung auf die Rechnung): Gegebene Boni mindern die Jahresbruttospieleinnahmen nie; sie sind keine Gewinne. Die Funktion `jbse` hat keinen Parameter
    für Boni: Wer Boni als Gewinne abzöge, rechnete `einsaetze - (gewinne + boni)` und käme auf weniger. (Definitionssatz, ausgewiesen: `jbse` kennt keine Boni; das Beispiel zeigt
    den Unterschied zur verbotenen Rechnung.) -/
theorem boni_nie_gewinn :
    jbse 100000 60000 = 40000 ∧ jbse 100000 (60000 + 15000) = 25000 ∧ jbse 100000 60000 > jbse 100000 (60000 + 15000) := by
  decide

/-- Befund (VwGH Ro 2018/17/0003): Die Saldierung erfolgt über den Zeitraum, nicht je Ausspielung. Zwei Ausspielungen mit Einsätzen `e1`, `e2` und Gewinnen `g1`, `g2`: Der Gesamtsaldo
    ist höchstens so hoch wie die Summe der nicht negativen Einzelsalden (Verluste einer Ausspielung dürfen Überschüsse der anderen mindern). -/
theorem saldo_gesamt_hoechstens_einzeln (e1 g1 e2 g2 : Int) :
    (e1 + e2) - (g1 + g2) ≤ max 0 (e1 - g1) + max 0 (e2 - g2) := by
  omega

/-- Beispiel (Nicht-Leerheit, und der Unterschied ist echt): Eine Ausspielung mit 100 Euro Überschuss, eine mit 60 Euro Verlust: Gesamtsaldo 40 Euro, Summe der nicht negativen Einzelsalden 100 Euro. -/
theorem saldo_beispiel :
    ((10000 + 4000 : Int) - (0 + 10000)) = 4000 ∧ max 0 ((10000 : Int) - 0) + max 0 ((4000 : Int) - 10000) = 10000 ∧
    (4000 : Int) < 10000 := by
  decide

/-- Befund: Die Abgabe bei turnierförmiger Ausspielung bemisst sich nach den Gewinnen, bei sonstigen nach dem Einsatz: Ein Turnier mit 100 Euro Einsatz je Teilnehmer, 40 Teilnehmern und Gewinnen
    von 3 000 Euro (Fassung ab Juli 2025): als Turnier 525 Euro (17,5 vH von 3 000 Euro), nach dem Einsatz wären es 700 Euro. -/
theorem turnier_beispiel :
    ergebnis .ab2026 { art := .turnier, einsaetzeCent := 400000, inAussichtGestelltCent := 300000 } 20 = .abgabe 52500 ∧
    ergebnis .ab2026 { art := .ausspielung, einsaetzeCent := 400000, inAussichtGestelltCent := 300000 } 20 = .abgabe 70000 := by
  decide

/-- Befund (§ 58): Verlosung 12 vH aller erzielbaren Einsätze, Lotterie ohne Erwerbszweck 12 vH, bei gemeinnütziger Verwendung des Reinerträgnisses 5 vH. -/
theorem paragraph58_beispiel :
    ergebnis .ab2026 { art := .verlosung, erzielbareEinsaetzeCent := 500000 } 20 = .abgabe 60000 ∧
    ergebnis .ab2026 { art := .lotterieOhneErwerbszweck, erzielbareEinsaetzeCent := 500000 } 20 = .abgabe 60000 ∧
    ergebnis .ab2026 { art := .lotterieOhneErwerbszweck, erzielbareEinsaetzeCent := 500000, gemeinnuetzig := true } 20 = .abgabe 25000 := by
  decide

/-- Befund: Die Ermäßigung für gemeinnützige Verwendung wirkt nie zu Lasten (der Satz sinkt von 12 auf 5 vH, die Abgabe wird nie höher). -/
theorem gemeinnuetzig_nie_teurer (f : Fassung) (e : Nat) (u : Nat) :
    ∃ a b, ergebnis f { art := .lotterieOhneErwerbszweck, erzielbareEinsaetzeCent := e, gemeinnuetzig := true } u = .abgabe a ∧
      ergebnis f { art := .lotterieOhneErwerbszweck, erzielbareEinsaetzeCent := e } u = .abgabe b ∧ a ≤ b := by
  refine ⟨rundeKaufm (e * 50) 1000, rundeKaufm (e * 120) 1000, by simp [ergebnis], by simp [ergebnis], ?_⟩
  unfold rundeKaufm
  exact Nat.div_le_div_right (by omega)

/-- Befund (§ 58 Abs 3 Satz 2, Freigrenze): Bis zu 10 000 Euro in Aussicht gestellter Gewinne (Steuer genau 500 Euro) entfällt die Steuerpflicht; schon 1 Cent mehr Gewinn (genaue Steuer
    500,0005 Euro, gerundet 500,00 Euro) bringt, wegen der Rundung, noch keine Pflicht, erst 10 000,10 Euro (Steuer 500,005 Euro, gerundet 500,01 Euro) zahlt die ganze Steuer von 500,01 Euro:
    keine Pflicht bis zur Freigrenze, darüber die ganze Steuer, nicht nur der Überschuss. -/
theorem bagatelle_freigrenze :
    ergebnis .ab2026 { art := .gewinnspiel, inAussichtGestelltCent := 1000000 } 20 = .bagatelle ∧
    ergebnis .ab2026 { art := .gewinnspiel, inAussichtGestelltCent := 1000001 } 20 = .bagatelle ∧
    ergebnis .ab2026 { art := .gewinnspiel, inAussichtGestelltCent := 1000010 } 20 = .abgabe 50001 ∧
    ergebnis .ab2026 { art := .gewinnspiel, inAussichtGestelltCent := 1100000 } 20 = .abgabe 55000 := by
  decide

/-- Befund (Lesart): Die Lesart mit der gerundeten Steuer und die Gegenlesart mit der genauen Steuer unterscheiden sich bei 10 000,05 Euro in Aussicht gestellten Gewinnen (genaue Steuer 500,0025 Euro,
    gerundet 500,00 Euro): nach der Hauptlesart entfällt die Pflicht, nach der Gegenlesart nicht. Sie fallen bei 10 000 Euro und bei 10 000,10 Euro zusammen. -/
theorem bagatelle_lesart_unterschied :
    bagatelle 1000005 = true ∧ bagatelleExakt 1000005 = false ∧
    bagatelle 1000000 = true ∧ bagatelleExakt 1000000 = true ∧
    bagatelle 1000010 = false ∧ bagatelleExakt 1000010 = false := by
  decide

/-- Befund: Die Hauptlesart der Bagatelle ist nie strenger als die Gegenlesart (was nach der genauen Steuer als Bagatelle gilt, gilt auch nach der gerundeten). -/
theorem bagatelle_exakt_impliziert (g : Nat) (h : bagatelleExakt g = true) : bagatelle g = true := by
  have h1 : g * 50 ≤ 50000 * 1000 := of_decide_eq_true h
  unfold bagatelle rundeKaufm
  apply decide_eq_true
  omega

/-- Befund (VwGH Ra 2021/17/0138): Ohne erkennbare Beschränkung des Preispools auf das Inland zählt die ganze Summe der in Aussicht gestellten Gewinne; mit ihr nur der Inlandsanteil, der nie größer als die
    Gesamtsumme ist. -/
theorem gewinnspiel_basis_beispiel :
    gewinnspielBasis 2000000 500000 false = 2000000 ∧ gewinnspielBasis 2000000 500000 true = 500000 ∧
    (∀ g i : Nat, i ≤ g → gewinnspielBasis g i true ≤ gewinnspielBasis g i false) := by
  refine ⟨by decide, by decide, ?_⟩
  intro g i h
  simpa [gewinnspielBasis] using h

/-- Eine negative Bemessungsgrundlage (mehr Gewinne als Einsätze) bringt keine Abgabe (Annahme 3; das Gesetz regelt es nicht). -/
theorem negative_jbse_keine_abgabe :
    ergebnis .ab2026 { art := .bundesautomatenVlt, einsaetzeCent := 100000, gewinneCent := 150000 } 20 = .abgabe 0 := by
  decide

/-- Die Abgabe nach Abs 1 wächst mit dem Einsatz (Monotonie). -/
theorem abgabe_monoton_einsatz (f : Fassung) (e e' : Nat) (h : e ≤ e') :
    rundeKaufm (e * satzAbs1 f) 1000 ≤ rundeKaufm (e' * satzAbs1 f) 1000 := by
  unfold rundeKaufm
  exact Nat.div_le_div_right (by have := Nat.mul_le_mul_right (satzAbs1 f) h; omega)

/-- Befund: Die kaufmännische Rundung weicht von der genauen Abgabe um höchstens einen halben Cent ab: `2 * n * r ≤ 2 * z + n` und `2 * z + n < 2 * n * r + 2 * n`; die Rundung hat nie mehr Spielraum. -/
theorem runde_zwischen (z n : Nat) (h : 0 < n) :
    rundeKaufm z n * (2 * n) ≤ 2 * z + n ∧ 2 * z + n < rundeKaufm z n * (2 * n) + 2 * n := by
  unfold rundeKaufm
  exact ⟨Nat.div_mul_le_self _ _, Nat.lt_div_mul_add (by omega)⟩

end AustrianLawLean.GSpG.Gluecksspielabgabe
