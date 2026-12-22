import AustrianLawLean.EO.Anfechtungsgruende439
import AustrianLawLean.ABGB.BesitzerRechte

/-!
# Folgen der Anfechtung, Befreiung und Insolvenz (§§ 447, 448, 449, 450, 451, 452 EO)

Das Modul rechnet, was der Anfechtungsgläubiger vom Anfechtungsgegner verlangen kann (§ 447, § 448), woran sich der Gegner wegen
Gegenleistungen halten kann (§ 449), wie er sich befreit (§ 450), dass mehrere Anfechtungen das Maß nicht sprengen (§ 451) und was
bei Eröffnung eines Insolvenzverfahrens geschieht (§ 452 mit § 37 IO). Beträge sind Cent.

**Annahme (Übergangsrecht, § 502 Abs 8 EO, `NOR40237142`):** Die angefochtene Rechtshandlung liegt nach dem 30. Juni 2021; nur dann gelten die
§§ 447 bis 452. Keine Funktion dieses Moduls prüft das (den Tag der Handlung prüft `Anfechtungsgruende439.anfechtbar439`), auch
`alsEntgeltlich447` und `begrenzungAus439` nicht. Für frühere Handlungen gilt weiter die AnfO (nicht modelliert). Nur § 37 IO ist hier auch
für solche Altfälle gerechnet (`Anspruch452.absonderungNachAnfO`).

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 447 (`NOR40233977`), § 448
(`NOR40233978`), § 449 (`NOR40233979`), § 450 (`NOR40233980`), § 451 (`NOR40233981`), § 452 (`NOR40233982`).

Verweisziele, nicht in der Fassungszeile: Insolvenzordnung (IO, RIS `10001736`) § 37 (`NOR40236909`), § 8 (`NOR40236879`);
§ 447 Abs 2 verweist der Sache nach auf § 335 ABGB (Modul `BesitzerRechte`).

Zitate:
* **§ 447 EO:**
  * § 447 Abs 1: „Was durch die anfechtbare Handlung dem Vermögen des Schuldners entgangen oder daraus veräußert oder aufgegeben worden ist, kann der Gläubiger soweit für sich beanspruchen, als es zu seiner Befriedigung erforderlich ist; ist dies nicht tunlich, so ist Ersatz zu leisten.“
  * § 447 Abs 2: „Der zur Leistung Verpflichtete ist als unredlicher Besitzer anzusehen, dessen Erbe jedoch nur dann, wenn ihm die Umstände, die das Anfechtungsrecht gegen den Verstorbenen begründen, bekannt waren oder bekannt sein mussten.“
  * § 447 Abs 3: „Der gutgläubige Empfänger einer unentgeltlichen Leistung hat diese nur so weit zu erstatten, als er durch sie bereichert ist, es sei denn, dass sein Erwerb auch als entgeltlicher anfechtbar wäre.“
* **§ 448 EO:**
  * § 448 Satz 1: „Haben dritte Personen an Sachen, die zurückzustellen sind, unanfechtbare Rechte erworben, so ist derjenige, während dessen Besitz die Belastung stattgefunden hat, zum Ersatz des Schadens an den Gläubiger verpflichtet, wenn sein Erwerb anfechtbar war.“
  * § 448 Satz 2: „§ 447 Abs. 3 ist anzuwenden.“
* **§ 449 EO:**
  * § 449: „Wegen Erstattung einer Gegenleistung oder wegen einer infolge der Anfechtung wieder auflebenden Forderung kann sich der Anfechtungsgegner nur an den Schuldner halten.“
* **§ 450 EO:**
  * § 450: „Der Anfechtungsgegner kann sich von dem Anfechtungsanspruch dadurch befreien, dass er die dem anfechtenden Gläubiger gegen den Schuldner zustehende Forderung befriedigt.“
* **§ 451 EO:**
  * § 451: „Der Umstand, dass dieselbe Rechtshandlung von mehreren Gläubigern angefochten wird, kann in keinem Fall zur Folge haben, dass die den Anfechtungsgegner treffenden Verbindlichkeiten das durch die §§ 447 und 448 bestimmte Maß überschreiten.“
* **§ 452 EO:**
  * § 452 Abs 1: „Inwiefern Anfechtungsansprüche, die von Insolvenzgläubigern erhoben worden sind, nach der Eröffnung eines Insolvenzverfahrens weiter geltend gemacht werden können, bestimmt § 37 IO.“
  * § 452 Abs 2: „Eine Befriedigung oder Sicherstellung, die ein Gläubiger infolge einer Anfechtung vor der Eröffnung eines Insolvenzverfahrens erlangt hat, kann, wenn über das Vermögen des Schuldners ein Insolvenzverfahren eröffnet wird, nach den Bestimmungen der Insolvenzordnung angefochten werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz: ‚EO §447‘ (4 Treffer, alle gelesen: die Rechtssätze zur Klage, unten), ‚EO §448‘ (0), ‚EO §449‘ (0),
‚EO §450‘ (0), ‚EO §451‘ (0), ‚EO §452‘ (0). Zur früheren Anfechtungsordnung: ‚AnfO §13‘ (37 Treffer, die ersten zehn gelesen), ‚AnfO §14‘
(2, alle), ‚AnfO §15‘ (1), ‚AnfO §17‘ (4, alle), ‚AnfO §18‘ (0), ‚AnfO §19‘ (0). VwGH und VfGH: nicht abgefragt. § 447 entspricht dem § 13
AnfO (`NOR12023219`; in Abs 2 stand ‚Erblasser‘ statt ‚Verstorbenen‘), § 448 dem § 14 AnfO (`NOR12023220`), § 449 dem § 15 AnfO
(`NOR12023221`), § 450 dem § 17 AnfO (`NOR12023223`), § 451 dem § 18 AnfO (`NOR12023224`), § 452 dem § 19 AnfO (`NOR40118660`).

* OGH **RS0050372** (`ECLI:AT:OGH0002:1981:RS0050372`, 7Ob795/81; 8Ob593/86; 1Ob590/89; 1Ob684/89 und weitere; 2024-05-07): »Der Anfechtungsanspruch ist ein Forderungsanspruch eigener Natur, sein Ziel ist daher nicht bloß Wiederherstellung des Zustandes der Masse vor der Rechtshandlung, sondern Herstellung des Zustandes in dem sich die Masse befände, wenn die anfechtbare Rechtshandlung nicht vorgenommen worden wäre.« Einordnung: früherer §§ 1 und 13 AnfO; Ziel ist der Zustand ohne die Handlung: der Wert in `leistung447` erfasst auch, was dem Vermögen sonst zugewachsen wäre.
* OGH **RS0050385** (`ECLI:AT:OGH0002:1974:RS0050385`, 3Ob163/74; 4Ob538/77 (4Ob539/77); 3Ob233/15h; 2016-04-27): »Die den Anspruch auf Ersatz auslösende Untunlichkeit der Naturalleistung schließt die Unmöglichkeit in sich. Letztere liegt insbesondere vor, wenn der Gegenstand, auf den Zugriff genommen werden könnte, nicht mehr beim Anfechtungsgegner vorhanden ist.« Einordnung: früherer § 13 AnfO; Unmöglichkeit, wenn der Gegenstand nicht mehr beim Gegner ist, ist Untunlichkeit (`untunlich447`).
* OGH **RS0112971** (`ECLI:AT:OGH0002:2000:RS0112971`, 2Ob198/98a; 3Ob233/15h; 2016-04-27): »Für die Wertberechnung ist auf den Zeitpunkt der erfolgreichen Anfechtung abzustellen.« Einordnung: früherer § 13 AnfO; Wertzeitpunkt für den Ersatz (Annahme zum Wert bei `leistung447`).
* OGH **RS0050305** (`ECLI:AT:OGH0002:1974:RS0050305`, 5Ob121/74; 4Ob538/77 (4Ob539/77); 3Ob216/01p; 3Ob87/09d; 3Ob72/10z; 2010-04-28): »Ist durch die anfechtbare Rechtshandlung eine Sache an den Anfechtungsgegner veräußert worden, so kann der Gläubiger nicht die Übergabe der Sache fordern; die regelmäßige Naturalleistung des Anfechtungsgegners besteht darin, dass er dem Gläubiger zur Hereinbringung seiner Geldforderung die Exekution auf die Sache gestattet, als ob die Sache vom Schuldner nicht veräußert worden wäre.« Einordnung: früherer § 13 AnfO; Naturalleistung ist die Duldung der Exekution, nicht die Übergabe (`Leistung447`).
* OGH **RS0005227** (`ECLI:AT:OGH0002:1980:RS0005227`, 6Ob529/80; 8Ob600/86; 8Ob699/88; 2Ob507/92 und weitere; 2010-04-28): »Wenn durch die anfechtbare Rechtshandlung dem Schuldner ein Geldbetrag entzogen wurde, kann der Anfechtungsgläubiger vom Anfechtunsgegner selbst Geld beanspruchen. Ein solcher Anspruch ist aber nur unter den Voraussetzungen und mit den Mitteln des § 379 EO einer Sicherung zugänglich. Ob ein Anfechtungsanspruch nach §§ 379 ff EO oder nach §§ 381 ff EO sicherbar ist, hängt immer von seinem Inhalt im Einzelfall ab.« Einordnung: früherer § 14 AnfO; Geld entzogen, Geld verlangt (`leistung447`); die Sicherung ist nicht modelliert.
* OGH **RS0050250** (`ECLI:AT:OGH0002:1973:RS0050250`, 6Ob196/72; 3Ob233/15h; 2016-04-27): »Da § 13 Abs 3 AnfO eine Ausnahmebestimmung darstellt, trifft den Empfänger die volle Beweislast für seine Gutgläubigkeit.« Einordnung: früherer § 13 Abs 3 AnfO; der Empfänger trägt die volle Beweislast der Gutgläubigkeit (`begrenzung447`).
* OGH **RS0050388** (`ECLI:AT:OGH0002:1988:RS0050388`, 5Ob629/88; 1988-10-25): »Der Anfechtungsgegner kann sich wegen Erstattung der Gegenleistung nur an den Schuldner halten; er kann auch seine Leistung nicht von der vorherigen oder auch nur gleichzeitigen Erstattung der Gegenleistung durch den Schuldner abhängig machen.« Einordnung: früherer § 15 AnfO; kein Vorbehalt, auch nicht Zug um Zug (`gegenrecht449`).
* OGH **RS0032315** (`ECLI:AT:OGH0002:1989:RS0032315`, 4Ob627/88; 17Ob5/23v; 2023-07-11): »Das Einlösungsrecht des Anfechtungsgegners nach § 17 AnfO sichert das Interesse an der Aufrechterhaltung der angefochtenen Rechtshandlung (insbesondere eines angefochtenen Rechtsgeschäftes) dadurch, dass sich der Anfechtungsgegner von dem Anfechtungsanspruch durch Bezahlung der dem anfechtenden Gläubiger gegen den Schuldner zustehenden Forderung befreien kann.« Einordnung: früherer § 17 AnfO; Befreiung durch Zahlung sichert das Interesse an der Rechtshandlung (`befreit450`).
* OGH **RS0032320** (`ECLI:AT:OGH0002:1989:RS0032320`, 4Ob627/88; 1989-01-10): »§ 17 AnfO gibt dem Anfechtungsgegner ein vom Einverständnis des Schuldners unabhängiges Einlösungsrecht.« Einordnung: früherer § 17 AnfO; Einlösungsrecht ohne Zustimmung des Schuldners (Zustimmung ist deshalb keine Eingabe).
* OGH **RS0011446** (`ECLI:AT:OGH0002:1989:RS0011446`, 4Ob627/88; 1989-01-10): »Sowohl im Fall des § 462 ABGB wie auch in dem des § 17 AnfO anerkennt die Rechtsordnung ein schutzwürdiges Interesse des Drittzahlers die Forderung ohne Einverständnis des Schuldners einzulösen, und geht damit vom Regelfall ab, daß dem Schuldner nicht durch eine Einlösung an anderer als sein ursprünglicher Gläubiger aufgedrängt werden soll.« Einordnung: früherer § 17 AnfO und § 462 ABGB; schützenswertes Interesse des Drittzahlers ohne Zustimmung des Schuldners; keine eigene Regel.
* OGH **RS0032211** (`ECLI:AT:OGH0002:1985:RS0032211`, 6Ob599/85; 1985-08-28): »Im Falle der Einzelanfechtung nach der Anfechtungsordnung findet im Umfang der zur Befriedigung des anfechtenden Gläubigers führenden Leistungen des Anfechtungsgegners die Legalzession nach § 1358 ABGB statt.« Einordnung: früherer § 17 AnfO; Legalzession nach § 1358 ABGB im Umfang der befriedigenden Leistungen (`legalzession450`).
* OGH **RS0050318** (`ECLI:AT:OGH0002:1973:RS0050318`, 1Ob144/73; 3Ob558/76; 3Ob584/84; 8Ob636/85 und weitere; 2026-02-25): »Ein Begehren, zwischen dem Anfechtungsgegner und dem Schuldner gesetzte Rechtshandlungen dem Kläger gegenüber als unwirksam zu erklären, ist verfehlt (JBl 1954,464). § 12 AnfO lässt keinen Raum für eine bloße Feststellungsklage; eine Klage; die nur den Ausspruch der Unwirksamkeit einer Rechtshandlung des Anfechtungsgegners begehrt, ist unzulässig und nicht geeignet, die im Gesetz vorgesehene Anfechtungsfrist zu wahren. Für die Geltendmachung der Anfechtung durch Klage, deren Inhaltserfordernisse § 12 AnfO umschreibt, ist bloß die Leistungsklage zulässig (vgl Bartsch - Pollak II, 569 Anmerkung 3 und 4 sowie 570 Anmerkung 7 zu § 12 AnfO, SZ 3/114, SZ 11/262, SZ 12/69).« Einordnung: früherer §§ 1, 12 und 13 AnfO; Leistungsklage; im Modul `Anfechtungsbefugnis443` verwertet.
* OGH **RS0050367** (`ECLI:AT:OGH0002:1954:RS0050367`, 3Ob824/54; 3Ob219/53; 1Ob98/54; 3Ob725/54 und weitere; 2026-02-25): »Die Unwirksamkeit der anfechtbaren Rechtshandlung gegenüber dem anfechtenden Gläubiger hat nur soweit Bedeutung, als sie die Voraussetzung für eine Leistung an den anfechtenden Gläubiger und damit eine Rückgängigmachung der eingetretenen Befriedigungsverletzung bildet. Sie ist daher immer nur als Voraussetzung oder Vorfrage der Leistungspflicht des Anfechtungsgegners von Bedeutung und gehört als solche nicht in den Urteilsspruch, sondern in die Urteilsgründe.« Einordnung: früherer §§ 1 und 13 AnfO; Unwirksamkeit nur Vorfrage der Leistungspflicht; hier: die Leistung ist der Anspruch.
* OGH **RS0050321** (`ECLI:AT:OGH0002:1978:RS0050321`, 7Ob738/77; 7Ob513/80; 4Ob547/81 (4Ob548/81); 3Ob2178/96g; 17Ob19/25f; 2026-02-25): »Die Verbindung eines Feststellungsbegehren mit einem Leistungsbegehren ist bei der Anfechtungsklage unzulässig.« Einordnung: früherer §§ 12 und 13 AnfO; in `Anfechtungsbefugnis443` verwertet.
* OGH **RS0050316** (`ECLI:AT:OGH0002:1978:RS0050316`, 7Ob738/77; 7Ob602/79; 7Ob628/82 (7Ob629/82); 3Ob584/84 und weitere; 2026-02-25): »Anfechtungsgegner ist nicht der Schuldner, sondern derjenige, zu dessen Gunsten die anfechtbare Rechtshandlung gesetzt wurde und der aus dieser einen Vorteil erlangt hat.« Einordnung: früherer §§ 2 und 13 AnfO; Gegner ist der Begünstigte, nicht der Schuldner (Stelle für `Verpflichteter447`: der Begünstigte oder sein Erbe).
* OGH **RS0035051** (`ECLI:AT:OGH0002:1986:RS0035051`, 1Ob563/86; 1Ob670/90; 17Ob17/24k; 2025-03-03): »Auf ein Anfechtungsrecht kann ein Rechnungslegungsanspruch (Anspruch auf Auskunftserteilung) nur dann gestützt werden, wenn bestimmte Rechtshandlungen bereits erfolgreich angefochten wurden oder der Anfechtungsanspruch dem Grunde nach bejaht wird.« Einordnung: früherer § 13 AnfO; Rechnungslegung nach erfolgreicher Anfechtung; nicht modelliert.
* OGH **RS0050448** (`ECLI:AT:OGH0002:1928:RS0050448`, 3Ob1229/27; 5Ob296/70; 1Ob144/73; 3Ob558/76 und weitere; 2023-07-11): »Die Anfechtungsklage nach § 1 AnfO ist weder eine Feststellungsklage noch eine Gestaltungsklage, sondern eine Leistungsklage.« Einordnung: früherer §§ 1, 12 und 13 AnfO; Leistungsklage; in `Anfechtungsbefugnis443` verwertet.

## Spannungen

### § 447 Abs 1: ‚entgangen‘ gegenüber dem Zustand ohne die Handlung
**Art:** Ergänzung

**Wortlaut:** § 447 Abs 1 „Was durch die anfechtbare Handlung dem Vermögen des Schuldners entgangen oder daraus veräußert oder aufgegeben worden ist“ (`NOR40233977`).

**Rechtsprechung:** OGH RS0050372: nicht bloß Wiederherstellung, sondern Herstellung des Zustandes, in dem sich die Masse befände, wäre die Handlung nicht vorgenommen worden.

**Modell:** Der Wert in `leistung447` ist Eingabe und meint diesen Zustand.

### § 447 Abs 1: ‚für sich beanspruchen‘ ist Duldung der Exekution, nicht Übergabe
**Art:** Einschränkung

**Wortlaut:** § 447 Abs 1 „kann der Gläubiger soweit für sich beanspruchen, als es zu seiner Befriedigung erforderlich ist“ (`NOR40233977`).

**Rechtsprechung:** OGH RS0050305: Der Gläubiger kann nicht die Übergabe der Sache fordern, die Naturalleistung ist die Gestattung der Exekution.

**Modell:** `leistung447` gibt bei einer Sache die Duldung bis zum erforderlichen Betrag (`leistung447_beispiele`).

### § 447 Abs 3: Beweislast der Gutgläubigkeit
**Art:** Ergänzung

**Wortlaut:** § 447 Abs 3 „Der gutgläubige Empfänger einer unentgeltlichen Leistung hat diese nur so weit zu erstatten“ (`NOR40233977`).

**Rechtsprechung:** OGH RS0050250 (zur AnfO): volle Beweislast des Empfängers.

**Modell:** `begrenzung447` nimmt die Beschränkung nur, wenn die Gutgläubigkeit bewiesen ist (`begrenzung447_nur_bewiesen`).

### § 449: Kein Vorbehalt, auch nicht Zug um Zug
**Art:** Ergänzung

**Wortlaut:** § 449 „Wegen Erstattung einer Gegenleistung oder wegen einer infolge der Anfechtung wieder auflebenden Forderung kann sich der Anfechtungsgegner nur an den Schuldner halten.“ (`NOR40233979`)

**Rechtsprechung:** OGH RS0050388: Der Gegner kann seine Leistung auch nicht von der vorherigen oder gleichzeitigen Erstattung der Gegenleistung abhängig machen.

**Modell:** `gegenrecht449` schließt jeden Vorbehalt aus.

### § 450: Übergang der befriedigten Forderung
**Art:** Ergänzung

**Wortlaut:** § 450 „Der Anfechtungsgegner kann sich von dem Anfechtungsanspruch dadurch befreien, dass er die dem anfechtenden Gläubiger gegen den Schuldner zustehende Forderung befriedigt.“ (`NOR40233980`)

**Rechtsprechung:** OGH RS0032211: Legalzession nach § 1358 ABGB; RS0032320: ohne Einverständnis des Schuldners.

**Modell:** `legalzession450` und `befreit450`; die Zustimmung des Schuldners ist keine Eingabe.

### § 37 Abs 5 IO verweist auf die Anfechtungsordnung, die nur noch für Altfälle gilt
**Art:** Novelle

**Wortlaut:** § 37 Abs 5 IO „Die Bestimmungen der Absätze 1 bis 4 gelten nicht für Anfechtungsansprüche, die Absonderungsgläubigern nach der Anfechtungsordnung zur Wahrung ihres Rechtes auf abgesonderte Befriedigung und zur Bestreitung des Anspruches eines anderen Absonderungsgläubigers auf dieselbe Sache zustehen.“ (`NOR40236909`)

**Rechtsprechung:** Keine gefunden (nicht abgefragt: eine Abfrage zu § 37 IO).

**Modell:** Für Rechtshandlungen bis 30. Juni 2021 gibt es weiter Ansprüche ‚nach der Anfechtungsordnung‘ (§ 502 Abs 8 EO); für sie greift die Ausnahme nach jeder Lesart (`altfall_ausgenommen_452`). Fraglich ist nur der Absonderungsanspruch nach den §§ 438 ff EO (`Lesart452`): nach dem Wortlaut ist er nicht ausgenommen, als Verweis auch auf den Nachfolger schon. Das Modell wählt nicht (`lesarten_452_weichen_ab`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 447 Abs 3 und Abs 2:** Abs 2 macht ‚den zur Leistung Verpflichteten‘ zum unredlichen Besitzer, Abs 3 begrenzt den gutgläubigen Empfänger; das Modell lässt Abs 3 vorgehen (Sonderregel ‚nur so weit‘).
* **§ 450, Teilzahlung und Nebengebühren:** Nach dem Wortlaut befreit die Befriedigung ‚der Forderung‘; die Nebengebühren sind Eingabe, eine Teilzahlung befreit nicht (nicht geregelt).
* **§ 451, Verteilung unter mehreren:** Der Text sagt nur das Gesamtmaß; die Reihenfolge ist Eingabe.
* **§ 448, Tag des Besitzwechsels:** Fällt die Belastung auf den Tag des Besitzwechsels, ist offen, während wessen Besitz sie stattfand.

## Befunde

* **Nie über die Forderung (`anfechtungsanspruch447_begrenzt`, `ersatz448_begrenzt`):** Für alle Eingaben.
* **Gutgläubiger nie mehr als der Unredliche (`abs3_nie_ueber_abs2_447`):** Greift Abs 3, ist der Betrag höchstens so hoch wie ohne ihn.
* **Ohne Beweis der Gutgläubigkeit keine Beschränkung (`begrenzung447_nur_bewiesen`):** Für alle übrigen Werte.
* **Mehrere Anfechtungen sprengen das Maß nie (`folge451_nie_ueber_mass`):** Für alle Listen von Forderungen.
* **Zahlung und Restforderung ergänzen sich (`legalzession_rest450`):** Für alle Beträge.

**Annahmen:**

* Die Werte (Wert der Sache zur Zeit der erfolgreichen Anfechtung, Schaden, Bereicherung), ob Untunlichkeit und Gutgläubigkeit vorliegen, sind Eingaben.
* § 447 Abs 1 begrenzt auch die Ansprüche aus Abs 2 und § 448 (‚soweit … erforderlich‘): Folgerung.
* Die Erbschaft steht für den Rechtsnachfolger im Sinn des § 447 Abs 2; die Anfechtbarkeit gegen Rechtsnachfolger (§ 38 IO) rechnet `Rechtshandlung438`.

## Mutationstest

`tools/mutiere.py` (22. Dezember 2026): 110 Mutanten, 91 gültig, 89 getötet, 2 überlebt, 19 ungültig. Beide Überlebenden sind gleichwertig: die umgestellten Argumente kommutativer und assoziativer Verknüpfungen in `begrenzung447` und `ersatz448`.

Von Hand (12 Mutanten, alle getötet): `unredlich447`, `abs2Anspruch447`, `begrenzung447`, `gegenrecht449` und `folge451`; die Werkzeugmutanten von `gegenrecht449` und `folge451` sind alle ungültig. Nach dem Review (22. 12. 2026) neu gerechnet; dazu 3 Handmutanten an den geänderten Stellen (`ausgenommen452`), alle getötet.

## Nicht modelliert

* § 447 Abs 2: die Geschäftsführung, Aufwandersatz und Zurückbehaltung (§§ 331, 336 ABGB).
* § 447 Abs 1: die Sicherung durch einstweilige Verfügung und die Rechnungslegung.
* § 37 IO: die Anfechtung durch den Insolvenzverwalter nach den §§ 27 ff IO; die Frist nach § 8 Abs 2 IO wird nur als Tag eingegeben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 447–452 EO, § 37 IO, OGH RS0050305, RS0050250, RS0050388, RS0032211 | `anfechtungsanspruch447`, `folge451`, `altfall_ausgenommen_452`

namespace AustrianLawLean.EO.Anfechtungsfolgen447

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Anfechtungsfrist444 (Lesart444)
open AustrianLawLean.EO.Rechtshandlung438
open AustrianLawLean.EO.Anfechtungsgruende439
open AustrianLawLean.ABGB.BesitzerRechte (Lesart335 Herausgabe zurueckzustellen335)

/-! ## Die Leistung (§ 447 Abs 1) -/

/-- Was entzogen wurde. -/
inductive Art447 where
  /-- Eine Sache (oder ein Recht), auf die Exekution geführt werden kann. -/
  | sache
  /-- Geld. -/
  | geld
  deriving DecidableEq, Repr

/-- Die Leistung an den anfechtenden Gläubiger. -/
inductive Leistung447 where
  /-- Duldung der Exekution auf die Sache bis zu diesem Betrag (RS0050305). -/
  | duldung (bis : Nat)
  /-- Zahlung des entzogenen Geldes (RS0005227). -/
  | zahlung (cent : Nat)
  /-- Wertersatz. -/
  | ersatz (cent : Nat)
  /-- Die Untunlichkeit ist nicht festgestellt. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Betrag der Leistung, soweit er feststeht. -/
def Leistung447.hoehe : Leistung447 → Option Nat
  | .duldung n => some n
  | .zahlung n => some n
  | .ersatz n => some n
  | .offen => none

/-- **§ 447 Abs 1 zweiter Halbsatz, Untunlichkeit:** Ist der Gegenstand nicht mehr beim Gegner, ist die Naturalleistung unmöglich und damit untunlich (RS0050385); sonst zählt die Wertung.
    * @key p447/abs1 -/
def untunlich447 (nochBeimGegner : Bool) (sonstUntunlich : Wertung) : Wertung :=
  if nochBeimGegner then sonstUntunlich else .ja

/-- **§ 447 Abs 1:** Der Gläubiger beansprucht das Entzogene nur, soweit es zur Befriedigung erforderlich ist (höchstens die Forderung und höchstens das Entzogene); bei einer Sache als Duldung der Exekution, ist diese untunlich, als Ersatz. Geld wird als Geld verlangt. Der Wert meint den Zeitpunkt der erfolgreichen Anfechtung (RS0112971).
    * @key p447/abs1 -/
def leistung447 (art : Art447) (untunlich : Wertung) (forderung wert : Nat) : Leistung447 :=
  match art with
  | .geld => .zahlung (min forderung wert)
  | .sache =>
    match untunlich with
    | .ja => .ersatz (min forderung wert)
    | .nein => .duldung (min forderung wert)
    | .offen => .offen

/-- **§ 447 Abs 1, Grenze:** Was verlangt wird, übersteigt weder die Forderung noch das Entzogene. -/
theorem leistung447_begrenzt (art : Art447) (u : Wertung) (f w n : Nat) (h : (leistung447 art u f w).hoehe = some n) :
    n ≤ f ∧ n ≤ w := by
  have key : n = min f w := by
    cases art <;> cases u <;> simp [leistung447, Leistung447.hoehe] at h <;> exact h.symm
  subst key
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- **Grenzen § 447 Abs 1:** Sache beim Gegner: Duldung; weg: Ersatz; Geld: Zahlung; offene Untunlichkeit: offen; die Forderung begrenzt. -/
theorem leistung447_beispiele :
    leistung447 .sache (untunlich447 true .nein) 500 900 = .duldung 500 ∧
    leistung447 .sache (untunlich447 false .nein) 500 300 = .ersatz 300 ∧
    leistung447 .sache (untunlich447 true .ja) 500 900 = .ersatz 500 ∧
    leistung447 .sache (untunlich447 true .offen) 500 900 = .offen ∧
    leistung447 .geld .offen 500 900 = .zahlung 500 ∧
    (leistung447 .sache .nein 500 900).hoehe = some 500 ∧ (leistung447 .sache .ja 500 300).hoehe = some 300 ∧
    (leistung447 .geld .nein 500 900).hoehe = some 500 ∧ (leistung447 .sache .offen 500 900).hoehe = none := by
  decide

/-! ## Unredlichkeit (§ 447 Abs 2) -/

/-- Wer leisten muss. -/
inductive Verpflichteter447 where
  /-- Der Anfechtungsgegner selbst (der Begünstigte, RS0050316). -/
  | selbst
  /-- Sein Erbe, mit dem Stand zu den Umständen, die das Anfechtungsrecht gegen den Verstorbenen begründen. -/
  | erbe (kenntnis : Kenntnis439)
  deriving DecidableEq, Repr

/-- **§ 447 Abs 2:** Ist der Verpflichtete als unredlicher Besitzer anzusehen? Der Gegner immer, sein Erbe nur, wenn er die Umstände kannte oder kennen musste.
    * @key p447/abs2 -/
def unredlich447 : Verpflichteter447 → Wertung
  | .selbst => .ja
  | .erbe k => k.mussteW

/-- Ein Betrag, oder warum keiner feststeht. -/
inductive Betrag447 where
  /-- Dieser Betrag in Cent. -/
  | betrag (cent : Nat)
  /-- Aus diesen Bestimmungen folgt kein Anspruch. -/
  | nichtGeregelt
  /-- Von offenen Tatsachen abhängig. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 447 Abs 1 und 2:** Der Anspruch ohne die Beschränkung des Abs 3: beim unredlichen Besitzer zum Wert der Sache auch, was § 335 ABGB zurückzustellen verlangt (`zurueckzustellen335`), jeweils höchstens die Forderung. Ist offen, ob der Erbe unredlich ist, steht der Betrag nur fest, wenn es nicht darauf ankommt.
    * @key p447/abs2 -/
def abs2Anspruch447 (l : Lesart335) (v : Verpflichteter447) (forderung sachwert : Nat) (h : Herausgabe) : Betrag447 :=
  let mit := min forderung (sachwert + zurueckzustellen335 l h)
  let ohne := min forderung sachwert
  match unredlich447 v with
  | .ja => .betrag mit
  | .nein => .betrag ohne
  | .offen => if mit = ohne then .betrag mit else .offen

/-! ## Der gutgläubige Empfänger (§ 447 Abs 3) -/

/-- **§ 447 Abs 3:** Greift die Beschränkung auf die Bereicherung? Nur bei unentgeltlicher Leistung, bewiesener Gutgläubigkeit (Beweislast des Empfängers, RS0050250) und wenn der Erwerb nicht auch als entgeltlicher anfechtbar wäre.
    * @key p447/abs3 -/
def begrenzung447 (unentgeltlich : Wertung) (gutglaubeBewiesen : Bool) (alsEntgeltlich : Wertung) : Wertung :=
  Wertung.und unentgeltlich (Wertung.und (Wertung.ofBool gutglaubeBewiesen) (Wertung.nicht alsEntgeltlich))

/-- **§ 447 Abs 3 (‚als entgeltlicher anfechtbar‘):** Greift ein Grund, der auch einen entgeltlichen Erwerb trifft, also § 439 Z 1 bis 3 oder (nicht bei Einzelverkäufen, § 441) Z 4? Die Gründe wegen Unentgeltlichkeit (§ 440) zählen nicht. Setzt eine Handlung nach dem 30. Juni 2021 voraus (§ 502 Abs 8).
    * @key p447/abs3 -/
def alsEntgeltlich447 (l : Lesart444) (g : Geschaeft439) (a : Anfechtung439) : Option Wertung := do
  let abs ← benachteiligungsabsicht439 l g a
  let z4 ← verschleuderung439z4 l g a
  pure (Wertung.oder abs (Wertung.und (Wertung.nicht (einzelverkauf441 g.verkauf g.gewerbemaessig)) z4))

/-- **§ 447 Abs 3 aus den Anfechtungsgründen:** Die Beschränkung mit der Unentgeltlichkeit aus § 440 Z 1 und dem Grund aus §§ 439 und 441. Setzt eine Handlung nach dem 30. Juni 2021 voraus (§ 502 Abs 8).
    * @key p447/abs3 -/
def begrenzungAus439 (l : Lesart444) (g : Geschaeft439) (a : Anfechtung439) (gutglaubeBewiesen : Bool) : Option Wertung := do
  let e ← alsEntgeltlich447 l g a
  pure (begrenzung447 (unentgeltlich440 g.entgelt) gutglaubeBewiesen e)

/-- **§ 447 Abs 1 bis 3:** Der ganze Anspruch. Greift Abs 3, nur die Bereicherung (höchstens der Wert der Leistung), sonst der Anspruch nach Abs 2; steht die Beschränkung nicht fest, nur, wenn beide Wege denselben Betrag geben. Trägt nur § 440 Z 1 die Anfechtung, ist `sachwert` der anfechtbare Teil (`anfechtbarerBetrag440`), nicht der ganze Wert.
    * @key p447/abs3 -/
def anfechtungsanspruch447 (l : Lesart335) (v : Verpflichteter447) (forderung sachwert : Nat) (h : Herausgabe)
    (begrenzt : Wertung) (bereicherung : Nat) : Betrag447 :=
  let klein := Betrag447.betrag (min forderung (min bereicherung sachwert))
  match begrenzt with
  | .ja => klein
  | .nein => abs2Anspruch447 l v forderung sachwert h
  | .offen => if abs2Anspruch447 l v forderung sachwert h = klein then klein else .offen

/-- **Befund (§ 447):** Der Anspruch übersteigt die Forderung nie. -/
theorem anfechtungsanspruch447_begrenzt (l : Lesart335) (v : Verpflichteter447) (f s : Nat) (h : Herausgabe)
    (b : Wertung) (br n : Nat) (e : anfechtungsanspruch447 l v f s h b br = .betrag n) : n ≤ f := by
  have zwei : ∀ m, abs2Anspruch447 l v f s h = .betrag m → m ≤ f := by
    intro m hm
    simp only [abs2Anspruch447] at hm
    split at hm
    · injection hm with hm; omega
    · injection hm with hm; omega
    · split at hm
      · injection hm with hm; omega
      · cases hm
  cases b with
  | ja => simp only [anfechtungsanspruch447] at e; injection e with e; omega
  | nein => exact zwei n e
  | offen =>
    simp only [anfechtungsanspruch447] at e
    split at e
    · injection e with e; omega
    · cases e

/-- **§ 447 Abs 3, Vergleich:** Greift Abs 3, wird nie mehr verlangt als ohne ihn, und nie mehr als die Bereicherung. -/
theorem abs3_nie_ueber_abs2_447 (l : Lesart335) (v : Verpflichteter447) (f s : Nat) (h : Herausgabe) (br m n : Nat)
    (hm : anfechtungsanspruch447 l v f s h .ja br = .betrag m) (hn : anfechtungsanspruch447 l v f s h .nein br = .betrag n) :
    m ≤ n ∧ m ≤ br := by
  simp only [anfechtungsanspruch447] at hm hn
  injection hm with hm
  simp only [abs2Anspruch447] at hn
  split at hn
  · injection hn with hn; omega
  · injection hn with hn; omega
  · split at hn
    · injection hn with hn; omega
    · cases hn

/-- **Befund (RS0050250):** Ohne Beweis der Gutgläubigkeit greift die Beschränkung nie. -/
theorem begrenzung447_nur_bewiesen (u e : Wertung) : begrenzung447 u false e ≠ .ja := by
  cases u <;> cases e <;> decide

/-- **Grenzen § 447 Abs 2 und 3:** Erbe mit und ohne Kenntnis; gutgläubiger Beschenkter; Anfechtbarkeit als entgeltlich hebt die Beschränkung auf. -/
theorem anspruch447_beispiele :
    abs2Anspruch447 .wortlaut .selbst 10000 2000 ⟨100, 200, 300, false, 0, 1000⟩ = .betrag 2600 ∧
    abs2Anspruch447 .wortlaut (.erbe .weder) 10000 2000 ⟨100, 200, 300, false, 0, 1000⟩ = .betrag 2000 ∧
    abs2Anspruch447 .wortlaut (.erbe .mussteBekanntSein) 10000 2000 ⟨100, 200, 300, false, 0, 1000⟩ = .betrag 2600 ∧
    abs2Anspruch447 .wortlaut (.erbe .offen) 10000 2000 ⟨100, 200, 300, false, 0, 1000⟩ = .offen ∧
    abs2Anspruch447 .wortlaut (.erbe .offen) 2000 2000 ⟨100, 200, 300, false, 0, 1000⟩ = .betrag 2000 ∧
    anfechtungsanspruch447 .wortlaut .selbst 10000 2000 ⟨100, 200, 300, false, 0, 1000⟩ (begrenzung447 .ja true .nein) 700 = .betrag 700 ∧
    anfechtungsanspruch447 .wortlaut .selbst 10000 2000 ⟨100, 200, 300, false, 0, 1000⟩ (begrenzung447 .ja true .nein) 5000 = .betrag 2000 ∧
    anfechtungsanspruch447 .wortlaut .selbst 500 2000 ⟨100, 200, 300, false, 0, 1000⟩ (begrenzung447 .ja true .nein) 700 = .betrag 500 ∧
    anfechtungsanspruch447 .wortlaut .selbst 10000 2000 ⟨100, 200, 300, false, 0, 1000⟩ (begrenzung447 .ja true .ja) 700 = .betrag 2600 ∧
    anfechtungsanspruch447 .wortlaut .selbst 10000 2000 ⟨100, 200, 300, false, 0, 1000⟩ (begrenzung447 .offen true .nein) 700 = .offen ∧
    anfechtungsanspruch447 .wortlaut .selbst 700 2000 ⟨0, 0, 0, false, 0, 1000⟩ (begrenzung447 .offen true .nein) 700 = .betrag 700 := by
  decide

/-- **§ 447 Abs 3 aus den Gründen:** Unentgeltlich und gutgläubig: beschränkt; mit bekannter Absicht (als entgeltlich anfechtbar): nicht; ohne Beweis: nicht. Ein Kauf mit erkennbarer Verschleuderung wäre als entgeltlich anfechtbar, außer beim Einzelverkauf (§ 441). -/
theorem begrenzungAus439_beispiele :
    begrenzungAus439 .wortlaut musterSchenkung439 (muster439Lage 2026 6 1) true = some .ja ∧
    begrenzungAus439 .wortlaut { musterSchenkung439 with absicht := .ja, kenntnis := .bekannt } (muster439Lage 2026 6 1) true = some .nein ∧
    begrenzungAus439 .wortlaut musterSchenkung439 (muster439Lage 2026 6 1) false = some .nein ∧
    begrenzungAus439 .wortlaut muster439 (muster439Lage 2026 6 1) true = some .nein ∧
    alsEntgeltlich447 .wortlaut musterSchleuder439 (muster439Lage 2026 6 1) = some .ja ∧
    alsEntgeltlich447 .wortlaut { musterSchleuder439 with verkauf := .einzelverkauf, gewerbemaessig := .ja } (muster439Lage 2026 6 1) = some .nein := by
  decide

/-! ## Rechte Dritter (§ 448) -/

/-- Die Besitzzeit einer Person: ab welchem Tag, bis zu welchem (`none`: noch). -/
structure Besitzzeit448 where
  /-- Erwerbstag. -/
  von : KalenderTag
  /-- Tag der Weitergabe. -/
  bis : Option KalenderTag

/-- **§ 448 Satz 1 (‚während dessen Besitz‘):** Fiel die Belastung in die Besitzzeit? Am Tag eines Besitzwechsels offen.
    * @key p448/t1/satz1 -/
def waehrendBesitz448 (belastung : KalenderTag) (z : Besitzzeit448) : Wertung :=
  if Datum.lt belastung.val z.von.val then .nein
  else if belastung.val = z.von.val then .offen
  else
    match z.bis with
    | none => .ja
    | some t =>
      if Datum.lt belastung.val t.val then .ja
      else if belastung.val = t.val then .offen
      else .nein

/-- **§ 448:** Der Schadenersatz wegen unanfechtbarer Rechte Dritter: wenn der Dritte ein solches Recht erworben hat, die Belastung in die Besitzzeit fiel und der Erwerb des Besitzers anfechtbar war; höchstens die Forderung (Folgerung aus § 447 Abs 1) und, wenn § 447 Abs 3 greift (Satz 2), höchstens die Bereicherung.
    * @key p448/t1/satz1
    * @key p448/t1/satz2 -/
def ersatz448 (unanfechtbar waehrend erwerbAnfechtbar begrenzt : Wertung) (forderung schaden bereicherung : Nat) : Betrag447 :=
  let voll := min forderung schaden
  let klein := min forderung (min bereicherung schaden)
  match Wertung.und unanfechtbar (Wertung.und waehrend erwerbAnfechtbar) with
  | .nein => .nichtGeregelt
  | .offen => .offen
  | .ja =>
    match begrenzt with
    | .ja => .betrag klein
    | .nein => .betrag voll
    | .offen => if klein = voll then .betrag voll else .offen

/-- **§ 448, Grenze:** Nie mehr als Forderung oder Schaden. -/
theorem ersatz448_begrenzt (u w e b : Wertung) (f s br n : Nat) (h : ersatz448 u w e b f s br = .betrag n) :
    n ≤ f ∧ n ≤ s := by
  simp only [ersatz448] at h
  split at h
  · cases h
  · cases h
  · split at h
    · injection h with h; omega
    · injection h with h; omega
    · split at h
      · injection h with h; omega
      · cases h

/-- **Grenzen § 448:** Besitzwechseltage offen; ohne anfechtbaren Erwerb keine Haftung; Abs 3 begrenzt auf die Bereicherung. -/
theorem ersatz448_beispiele :
    waehrendBesitz448 (kt 2026 3 1) ⟨kt 2026 1 1, some (kt 2026 5 1)⟩ = .ja ∧
    waehrendBesitz448 (kt 2025 12 31) ⟨kt 2026 1 1, none⟩ = .nein ∧
    waehrendBesitz448 (kt 2026 1 1) ⟨kt 2026 1 1, none⟩ = .offen ∧
    waehrendBesitz448 (kt 2026 1 2) ⟨kt 2026 1 1, none⟩ = .ja ∧
    waehrendBesitz448 (kt 2026 5 1) ⟨kt 2026 1 1, some (kt 2026 5 1)⟩ = .offen ∧
    waehrendBesitz448 (kt 2026 5 2) ⟨kt 2026 1 1, some (kt 2026 5 1)⟩ = .nein ∧
    ersatz448 .ja .ja .ja .nein 1000 400 100 = .betrag 400 ∧
    ersatz448 .ja .ja .ja .ja 1000 400 100 = .betrag 100 ∧
    ersatz448 .ja .ja .ja .offen 1000 400 100 = .offen ∧
    ersatz448 .ja .ja .ja .offen 100 400 100 = .betrag 100 ∧
    ersatz448 .ja .ja .nein .nein 1000 400 100 = .nichtGeregelt ∧
    ersatz448 .nein .ja .ja .nein 1000 400 100 = .nichtGeregelt ∧
    ersatz448 .ja .nein .ja .nein 1000 400 100 = .nichtGeregelt ∧
    ersatz448 .ja .offen .ja .nein 1000 400 100 = .offen := by
  decide

/-! ## Gegenleistung und wieder auflebende Forderung (§ 449) -/

/-- Wie der Gegner die Erstattung durchsetzen will. -/
inductive Durchsetzung449 where
  /-- Als eigener Anspruch. -/
  | anspruch
  /-- Indem er seine Leistung von der vorherigen Erstattung abhängig macht. -/
  | vorbehaltVorab
  /-- Zug um Zug. -/
  | vorbehaltZugUmZug
  deriving DecidableEq, Repr

/-- Gegen wen. -/
inductive Adressat449 where
  /-- Der Schuldner. -/
  | schuldner
  /-- Der anfechtende Gläubiger. -/
  | glaeubiger
  deriving DecidableEq, Repr

/-- **§ 449:** Darf sich der Gegner wegen Gegenleistung oder wieder auflebender Forderung so verhalten? Als Anspruch nur gegen den Schuldner; kein Vorbehalt (RS0050388). `besteht` heißt: Er kann sich dorthin wenden; ob die Forderung besteht, sagt die Bestimmung nicht.
    * @key p449/t1 -/
def gegenrecht449 (gegen : Adressat449) (d : Durchsetzung449) : Ausgang :=
  match d with
  | .anspruch =>
    match gegen with
    | .schuldner => .besteht
    | .glaeubiger => .ausgeschlossen
  | .vorbehaltVorab => .ausgeschlossen
  | .vorbehaltZugUmZug => .ausgeschlossen

/-- **§ 449:** Nur der Anspruch gegen den Schuldner geht durch. -/
theorem gegenrecht449_gdw (g : Adressat449) (d : Durchsetzung449) :
    gegenrecht449 g d = .besteht ↔ g = .schuldner ∧ d = .anspruch := by
  cases g <;> cases d <;> decide

/-! ## Befreiung (§ 450) -/

/-- **§ 450:** Befreit die Zahlung? Wenn die Forderung samt Nebengebühren befriedigt ist; eine Teilzahlung regelt die Bestimmung nicht. Die Zustimmung des Schuldners braucht es nicht (RS0032320).
    * @key p450/t1 -/
def befreit450 (forderung nebengebuehren gezahlt : Nat) : Ausgang :=
  if forderung + nebengebuehren ≤ gezahlt then .besteht else .nichtGeregelt

/-- **RS0032211:** Im Umfang der befriedigenden Leistungen geht die Forderung auf den Zahlenden über (§ 1358 ABGB).
    * Keine Stelle der EO; Rechtsprechung. -/
def legalzession450 (forderung nebengebuehren gezahlt : Nat) : Nat := min gezahlt (forderung + nebengebuehren)

/-- Was dem Gläubiger noch zusteht.
    * @key p450/t1 -/
def restforderung450 (forderung nebengebuehren gezahlt : Nat) : Nat := forderung + nebengebuehren - gezahlt

/-- **Befund:** Übergegangenes und Rest ergeben die Forderung; befreit ist, wer keinen Rest lässt. -/
theorem legalzession_rest450 (f n g : Nat) :
    legalzession450 f n g + restforderung450 f n g = f + n ∧ (befreit450 f n g = .besteht ↔ restforderung450 f n g = 0) := by
  unfold legalzession450 restforderung450 befreit450
  refine ⟨by omega, ?_⟩
  by_cases h : f + n ≤ g
  · rw [ite_eq_left h]; exact iff_of_true rfl (by omega)
  · rw [ite_eq_right h]; exact iff_of_false (by decide) (by omega)

/-- **Grenzen § 450:** Ein Cent zu wenig befreit nicht; mit Nebengebühren erst die volle Summe. -/
theorem befreit450_beispiele :
    befreit450 100 0 99 = .nichtGeregelt ∧ befreit450 100 0 100 = .besteht ∧ befreit450 100 10 109 = .nichtGeregelt ∧
    befreit450 100 10 110 = .besteht ∧ legalzession450 100 10 200 = 110 ∧ legalzession450 100 10 40 = 40 ∧
    restforderung450 100 10 40 = 70 := by decide

/-! ## Mehrere Anfechtungen (§ 451) -/

/-- **§ 451:** Halten die Leistungen an alle Gläubiger das Maß der §§ 447 und 448 ein? Wie verteilt wird, sagt die Bestimmung nicht.
    * @key p451/t1 -/
def zulaessig451 (mass : Nat) (anteile : List Nat) : Bool := decide (anteile.sum ≤ mass)

/-- **§ 451:** Was ein weiterer Gläubiger höchstens noch verlangen kann: seine Forderung, aber nur den Rest des Maßes.
    * @key p451/t1 -/
def hoechstens451 (mass : Nat) (bereitsGeleistet : List Nat) (forderung : Nat) : Nat :=
  min forderung (mass - bereitsGeleistet.sum)

/-- **§ 451:** Mehrere Gläubiger in der angegebenen Reihenfolge (Eingabe): jeder bekommt höchstens den verbleibenden Rest.
    * @key p451/t1 -/
def folge451 (mass : Nat) (bereits : List Nat) : List Nat → List Nat
  | [] => []
  | f :: rest =>
    let x := hoechstens451 mass bereits f
    x :: folge451 mass (x :: bereits) rest

/-- **§ 451:** Für alle Listen übersteigt die Summe zusammen mit dem schon Geleisteten das Maß nicht. -/
theorem folge451_nie_ueber_mass (mass : Nat) (fs : List Nat) :
    ∀ g : List Nat, g.sum ≤ mass → (folge451 mass g fs).sum + g.sum ≤ mass := by
  induction fs with
  | nil => intro g hg; simpa [folge451] using hg
  | cons f rest ih =>
    intro g hg
    have hx : hoechstens451 mass g f + g.sum ≤ mass := by unfold hoechstens451; omega
    have := ih (hoechstens451 mass g f :: g) (by simp only [List.sum_cons]; omega)
    simp only [folge451, List.sum_cons] at this ⊢
    omega

/-- **Grenzen § 451:** Die Reihenfolge ändert die Anteile, nicht das Maß; ohne Kappung wäre es überschritten. -/
theorem folge451_beispiele :
    folge451 100 [] [60, 80] = [60, 40] ∧ folge451 100 [] [80, 60] = [80, 20] ∧ folge451 100 [] [30, 30] = [30, 30] ∧
    hoechstens451 100 [90] 50 = 10 ∧ zulaessig451 100 [60, 80] = false ∧ zulaessig451 100 [60, 40] = true := by
  decide

/-! ## Insolvenz (§ 452 mit § 37 IO) -/

/-- Lesart des Verweises des § 37 Abs 5 IO auf die Anfechtungsordnung. -/
inductive Lesart452 where
  /-- Wortlaut: nur Ansprüche nach der Anfechtungsordnung; die gibt es noch für Rechtshandlungen bis 30. Juni 2021 (§ 502 Abs 8 EO). -/
  | anfechtungsordnung
  /-- Verweis auch auf die Nachfolgebestimmungen (§§ 438 ff EO). -/
  | nachfolger
  deriving DecidableEq, Repr

/-- Welcher Anspruch. -/
inductive Anspruch452 where
  /-- Die Anfechtung eines Insolvenzgläubigers. -/
  | glaeubigeranfechtung
  /-- Die Anfechtung eines Absonderungsgläubigers nach den §§ 438 ff EO zur Wahrung der abgesonderten Befriedigung (§ 37 Abs 5 IO). -/
  | absonderung
  /-- Dieselbe Anfechtung nach der Anfechtungsordnung, weil die Rechtshandlung nicht nach dem 30. Juni 2021 liegt (§ 502 Abs 8 EO). -/
  | absonderungNachAnfO
  deriving DecidableEq, Repr

/-- Wer den Anspruch verfolgt. -/
inductive Verfolger452 where
  /-- Der Insolvenzverwalter. -/
  | verwalter
  /-- Der Gläubiger selbst. -/
  | glaeubiger
  deriving DecidableEq, Repr

/-- Gilt § 37 Abs 1 bis 4 IO für den Anspruch nicht (Abs 5)? Der Absonderungsanspruch nach der Anfechtungsordnung ist jedenfalls ausgenommen, der nach der EO nur nach der zweiten Lesart. -/
def ausgenommen452 (l : Lesart452) : Anspruch452 → Bool
  | .glaeubigeranfechtung => false
  | .absonderung => decide (l = .nachfolger)
  | .absonderungNachAnfO => true

/-- **§ 452 Abs 1 (§ 37 Abs 1, 2 und 5 IO):** Darf nach Eröffnung eines Insolvenzverfahrens dieser den Anspruch verfolgen? Nur der Verwalter, außer der Anspruch ist ausgenommen. Ohne Eröffnung regelt § 37 IO nichts.
    * @key p452/abs1 -/
def verfolgt452 (l : Lesart452) (eroeffnet : Bool) (a : Anspruch452) (wer : Verfolger452) : Ausgang :=
  if eroeffnet = false ∨ ausgenommen452 l a = true then .nichtGeregelt
  else
    match wer with
    | .verwalter => .besteht
    | .glaeubiger => .ausgeschlossen

/-- **§ 452 Abs 1 (§ 37 Abs 3 und 5 IO):** Wird ein anhängiger Anfechtungsstreit eines Gläubigers durch die Eröffnung unterbrochen?
    * @key p452/abs1 -/
def unterbricht452 (l : Lesart452) (a : Anspruch452) (anhaengig eroeffnet : Bool) : Ausgang :=
  if anhaengig && eroeffnet && !ausgenommen452 l a then .besteht else .nichtGeregelt

/-- Die Erklärung des Verwalters zum unterbrochenen Streit. -/
inductive Erklaerung452 where
  /-- Er tritt ein. -/
  | eintritt
  /-- Er lehnt ab. -/
  | ablehnung
  /-- Keine, mit dem Ende der vom Gericht bestimmten Frist (§ 8 Abs 2 IO). -/
  | keine (fristEnde : Option KalenderTag)

/-- Der Stand des unterbrochenen Streits. -/
inductive Stand452 where
  /-- Unterbrochen. -/
  | unterbrochen
  /-- Der Verwalter ist eingetreten. -/
  | eingetreten
  /-- Der Verwalter hat abgelehnt. -/
  | abgelehnt
  deriving DecidableEq, Repr

/-- **§ 452 Abs 1 (§ 37 Abs 3 und § 8 Abs 2 IO):** Der Stand am Tag `heute`. Lässt der Verwalter die Frist verstreichen, gilt das als Ablehnung; am letzten Tag läuft sie noch.
    * @key p452/abs1 -/
def stand452 (heute : KalenderTag) : Erklaerung452 → Stand452
  | .eintritt => .eingetreten
  | .ablehnung => .abgelehnt
  | .keine none => .unterbrochen
  | .keine (some e) => if Datum.lt e.val heute.val then .abgelehnt else .unterbrochen

/-- Worüber der Streit fortgesetzt werden soll. -/
inductive Gegenstand452 where
  /-- Die Hauptsache. -/
  | hauptsache
  /-- Die Prozesskosten. -/
  | prozesskosten
  deriving DecidableEq, Repr

/-- **§ 452 Abs 1 (§ 37 Abs 4 IO):** Können die Parteien den Streit aufnehmen? Nach Ablehnung nur wegen der Prozesskosten; solange er unterbrochen ist, nicht; nach Eintritt führt ihn der Verwalter (hier nicht geregelt).
    * @key p452/abs1 -/
def fortsetzung452 (s : Stand452) (g : Gegenstand452) : Ausgang :=
  match s, g with
  | .unterbrochen, _ => .ausgeschlossen
  | .eingetreten, _ => .nichtGeregelt
  | .abgelehnt, .prozesskosten => .besteht
  | .abgelehnt, .hauptsache => .ausgeschlossen

/-- **§ 37 Abs 2 Satz 2 IO:** Aus dem Eingang werden dem Gläubiger zuerst die Prozesskosten ersetzt; der Rest fällt in die Masse.
    * @key p452/abs1 -/
def vorweg452 (eingang kosten : Nat) : Nat × Nat := (min kosten eingang, eingang - min kosten eingang)

/-- **§ 37 Abs 2 IO:** Kosten und Masse ergeben den Eingang, und die Kosten werden nie überschritten. -/
theorem vorweg452_teilt (e k : Nat) : (vorweg452 e k).1 + (vorweg452 e k).2 = e ∧ (vorweg452 e k).1 ≤ k := by
  unfold vorweg452; omega

/-- **Befund (§ 37 Abs 5 IO, Altfälle):** Für den Absonderungsanspruch nach der Anfechtungsordnung greift die Ausnahme nach jeder Lesart: Weder der Vorrang des Verwalters noch die Unterbrechung gilt. -/
theorem altfall_ausgenommen_452 (l : Lesart452) (e an : Bool) (w : Verfolger452) :
    verfolgt452 l e .absonderungNachAnfO w = .nichtGeregelt ∧ unterbricht452 l .absonderungNachAnfO an e = .nichtGeregelt := by
  cases l <;> cases e <;> cases an <;> cases w <;> decide

/-- **Befund (Spannung zu § 37 Abs 5 IO):** Die Lesarten gehen genau beim Absonderungsanspruch nach der EO im eröffneten Verfahren auseinander. -/
theorem lesarten_452_weichen_ab (e : Bool) (a : Anspruch452) (w : Verfolger452) :
    verfolgt452 .anfechtungsordnung e a w ≠ verfolgt452 .nachfolger e a w ↔ e = true ∧ a = .absonderung := by
  cases e <;> cases a <;> cases w <;> decide

/-- **Grenzen § 452 Abs 1:** Unterbrechung nur bei Anhängigkeit und Eröffnung; der letzte Fristtag läuft noch; nach Ablehnung nur Kosten. -/
theorem insolvenz452_beispiele :
    unterbricht452 .nachfolger .glaeubigeranfechtung true true = .besteht ∧
    unterbricht452 .nachfolger .glaeubigeranfechtung false true = .nichtGeregelt ∧
    unterbricht452 .nachfolger .glaeubigeranfechtung true false = .nichtGeregelt ∧
    unterbricht452 .nachfolger .absonderung true true = .nichtGeregelt ∧
    unterbricht452 .anfechtungsordnung .absonderung true true = .besteht ∧
    verfolgt452 .nachfolger true .glaeubigeranfechtung .verwalter = .besteht ∧
    verfolgt452 .nachfolger true .glaeubigeranfechtung .glaeubiger = .ausgeschlossen ∧
    stand452 (kt 2026 3 9) (.keine (some (kt 2026 3 10))) = .unterbrochen ∧
    stand452 (kt 2026 3 10) (.keine (some (kt 2026 3 10))) = .unterbrochen ∧
    stand452 (kt 2026 3 11) (.keine (some (kt 2026 3 10))) = .abgelehnt ∧
    stand452 (kt 2026 3 11) (.keine none) = .unterbrochen ∧
    stand452 (kt 2026 3 11) .eintritt = .eingetreten ∧
    stand452 (kt 2026 3 11) .ablehnung = .abgelehnt ∧
    fortsetzung452 .abgelehnt .prozesskosten = .besteht ∧ fortsetzung452 .abgelehnt .hauptsache = .ausgeschlossen ∧
    fortsetzung452 .unterbrochen .prozesskosten = .ausgeschlossen ∧ fortsetzung452 .eingetreten .hauptsache = .nichtGeregelt ∧
    verfolgt452 .nachfolger false .glaeubigeranfechtung .glaeubiger = .nichtGeregelt ∧
    verfolgt452 .nachfolger true .absonderung .glaeubiger = .nichtGeregelt ∧
    vorweg452 1000 300 = (300, 700) ∧ vorweg452 200 300 = (200, 0) := by
  decide

/-- **§ 452 Abs 2:** Kann eine vor der Eröffnung durch Anfechtung erlangte Befriedigung oder Sicherstellung nach der Insolvenzordnung angefochten werden? Die Gründe der IO sind Eingabe; am Tag der Eröffnung ist offen, ob vorher.
    * @key p452/abs2 -/
def anfechtbarNachIO452 (infolgeAnfechtung : Bool) (erlangt : KalenderTag) (eroeffnung : Option KalenderTag)
    (gruendeIO : Wertung) : Ausgang :=
  if infolgeAnfechtung = false then .nichtGeregelt
  else
    match eroeffnung with
    | none => .nichtGeregelt
    | some e =>
      if Datum.lt e.val erlangt.val then .nichtGeregelt
      else
        match gruendeIO with
        | .nein => .nichtGeregelt
        | .offen => .offen
        | .ja => if erlangt.val = e.val then .offen else .besteht

/-- **Grenzen § 452 Abs 2:** Vor, am und nach dem Tag der Eröffnung. -/
theorem anfechtbarNachIO452_beispiele :
    anfechtbarNachIO452 true (kt 2026 3 9) (some (kt 2026 3 10)) .ja = .besteht ∧
    anfechtbarNachIO452 true (kt 2026 3 10) (some (kt 2026 3 10)) .ja = .offen ∧
    anfechtbarNachIO452 true (kt 2026 3 11) (some (kt 2026 3 10)) .ja = .nichtGeregelt ∧
    anfechtbarNachIO452 true (kt 2026 3 9) (some (kt 2026 3 10)) .nein = .nichtGeregelt ∧
    anfechtbarNachIO452 true (kt 2026 3 9) (some (kt 2026 3 10)) .offen = .offen ∧
    anfechtbarNachIO452 true (kt 2026 3 9) none .ja = .nichtGeregelt ∧
    anfechtbarNachIO452 false (kt 2026 3 9) (some (kt 2026 3 10)) .ja = .nichtGeregelt := by
  decide

end AustrianLawLean.EO.Anfechtungsfolgen447
