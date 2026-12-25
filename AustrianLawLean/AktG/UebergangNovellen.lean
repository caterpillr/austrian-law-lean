import AustrianLawLean.AktG.AufsichtsratAufgaben
import AustrianLawLean.AktG.EigeneAktien65a
import AustrianLawLean.GmbHG.Uebergang1982
import AustrianLawLean.GmbHG.Uebergang1990
import AustrianLawLean.GmbHG.Uebergang1991
import AustrianLawLean.GmbHG.Uebergang1994
import AustrianLawLean.GmbHG.Uebergang1997
import AustrianLawLean.GmbHG.Uebergang2001
import AustrianLawLean.UGB.KonzernabschlussPflicht

/-!
# Übergangsbestimmungen der Novellen zum Aktiengesetz (BGBl. Nr. 371/1982 bis BGBl. I Nr. 105/2017)

Zwölf Novellen haben in Art. 10 bis 96 AktG eigene Übergangsregeln. Das Modul rechnet, ab wann die neuen Vorschriften gelten, welche Frist läuft und wann altes Recht noch gewählt werden durfte: Art. 5 (1982, Betragsgrenzen der Aufsichtsratszustimmung), Art. 8 (1994), Art. 10 und 11 (1990, Rechnungslegung), Art. 12 (1997), Art. 17 (1996, EU-GesRÄG), Art. 23 (1991, Firmenbuch auf EDV), Art. 31 (2003), Art. 96 (2001), Art. 5 (1998 und 1999) und Art. 6 (2017, Mitarbeiterbeteiligung). Wo dieselbe Novelle die Regel auch im GmbHG oder UGB hat, sind die dort gerechneten Funktionen benützt (bei Art. 23 mit den eigenen Teilen des AktG-Wortlauts, `anwendung23_91AktG`) (`GmbHG.Uebergang1982`, `GmbHG.Uebergang1990`, `GmbHG.Uebergang1991`, `GmbHG.Uebergang1994`, `GmbHG.Uebergang1997`, `GmbHG.Uebergang2001`). Jeder Block sagt, ab wann er gilt. Reine Hinweise auf Unionsrecht: `AktG/Umsetzungshinweise`; Euro-Umstellung: `AktG/EuroUmstellung`.

Heute wirkt noch: Art. 6/2017. Ob Art. 5 Abs 3 (1982) für den heutigen § 95 Abs 5 noch wirkt, ist offen. Die Fristen der übrigen Übergangsregeln sind abgelaufen.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): Art. 5 (`NOR12160207`), Art. 5 (`NOR12160368`), Art. 5 (`NOR12160374`), Art. 6 (`NOR40195367`), Art. 8 (`NOR12160298`), Art. 10 (`NOR12160206`), Art. 11 (`NOR12160208`), Art. 12 (`NOR12160335`), Art. 17 (`NOR12160319`), Art. 23 (`NOR12160209`), Art. 31 (`NOR40047053`), Art. 96 (`NOR40021383`).

Vorfassung (RIS, in Kraft vom 1. Juli 1996 bis 31. Dezember 1998): § 65a (`NOR12038690`).

Zitate:
* **Art. 5 AktG (BGBl. Nr. 371/1982):**
  * Art 5 Abs 1: „Dieses Bundesgesetz tritt mit dem 1. Jänner 1983 in Kraft.“
  * Art 5 Abs 2: „Diesen Vorschriften widersprechende Bestimmungen der Satzung einer Aktiengesellschaft oder des Gesellschaftsvertrages einer Gesellschaft mit beschränkter Haftung treten gleichzeitig außer Kraft.“
  * Art 5 Abs 3: „Sind bis 31. Dezember 1983 in den Fällen des § 95 Abs. 5 Z 1, 2 und 4 bis 6 des Aktiengesetzes 1965 und § 30 j Abs. 5 Z 1, 2 und 4 bis 6 des Gesetzes über Gesellschaften mit beschränkter Haftung keine Betragsgrenzen festgestellt worden, so sind ab diesem Zeitpunkt alle in den vorerwähnten Bestimmungen genannten Geschäfte der Zustimmung des Aufsichtsrats zu unterwerfen.“
* **Art. 5 AktG (BGBl. I Nr. 11/1998):**
  * Art 5 Z 2: „§ 225g Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 11/1998 tritt am Tage nach der Auflösung der Wiener Börsekammer in Kraft.“
* **Art. 5 AktG (BGBl. I Nr. 187/1999):**
  * Art 5 Abs 1: „Die Gesellschaft darf eigene Aktien auch auf Grund eines Hauptversammlungsbeschlusses im Sinne des § 65 Abs. 1 Z 9 AktG erwerben, der vor Inkrafttreten dieses Bundesgesetzes gefaßt wurde, sofern der Beschluß veröffentlicht worden ist.“
* **Art. 6 AktG (BGBl. I Nr. 105/2017):** „Die verbindliche Vorgabe der planmäßigen Abgabe von Aktien einer Arbeitgebergesellschaft im Sinne des § 4d Abs. 5 Z 1 EStG 1988 an die Begünstigten einer Mitarbeiterbeteiligungsstiftung im Sinne des § 4d Abs. 4 EStG durch die Arbeitgebergesellschaften (Mitarbeiterbeteiligungsprogramm) begründet keinen beherrschenden Einfluss auf die Mitarbeiterbeteiligungsstiftung im Sinne des § 244 Abs. 2 Z 3 UGB.“
* **Art. 8 AktG (BGBl. Nr. 153/1994):**
  * Art 8 Abs 1: „Art. I Z 1, 2, 3 lit. a, Z 4 und 5, Art. II sowie Art. IV bis VII dieses Bundesgesetzes treten mit 1. März 1994 in Kraft.“
  * Art 8 Abs 2: „Art. I Z 3 lit. b und Z 6 dieses Bundesgesetzes treten mit 1. Jänner 1995 in Kraft.“
  * Art 8 Abs 3 Satz 1: „Art. I Z 1, 2, 3 lit. a, Z 4 und 5 und Art. II sind auf Verfahren anzuwenden, die nach dem 28. Februar 1994 eingeleitet werden.“
  * Art 8 Abs 3 Satz 2: „Wird der Konkurs wieder aufgenommen (§ 158 Abs. 2 KO), so ist der Tag des Wiederaufnahmebeschlusses maßgebend.“
  * Art 8 Abs 4: „Stellt der Gemeinschuldner in einem am 1. März 1994 anhängigen Konkursverfahren den Antrag auf Abschluß eines Zwangsausgleichs, so ist § 147 KO in der Fassung des Art. I Z 4 anzuwenden.“
  * Art 8 Abs 5: „§ 277 HGB in der Fassung des Art. IV Z 2 dieses Bundesgesetzes, §§ 104, 125, 126, 127, 188, 195, 211 und 258 AktG in der Fassung des Art. V dieses Bundesgesetzes sowie die §§ 22 und 35 GmbHG in der Fassung des Art. VI Z 3 und 4 dieses Bundesgesetzes sind erstmals auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 1993 beginnen.“
  * Art 8 Abs 6: „§ 31a GGG (einschließlich der in dieser Gesetzesstelle genannten Ausgangsgrundlage für die Neufestsetzung fester Gebühren) ist auch für die in Art. VII zahlenmäßig angeführten Beträge anzuwenden.“
  * Art 8 Abs 7: „Art. VII ist auf Verfahren anzuwenden, die nach dem 28. Februar 1994 eingeleitet werden.“
* **Art. 10 und 11 AktG (BGBl. Nr. 475/1990):**
  * Art 10 Abs 11: „Die neuen Vorschriften können auch schon auf ein früheres Geschäftsjahr angewendet werden, jedoch nur insgesamt.“
  * Art 11 Abs 1: „Die Vorschriften dieses Bundesgesetzes sind erstmals auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 1991 beginnen.“
* **Art. 12 AktG (BGBl. I Nr. 114/1997):**
  * Art 12 Abs 3: „Art. VI Z 2 und 3 (§§ 82 und 86 AktG) und Art. VII Z 4 und 7 (§§ 22 und 30a GmbHG) treten mit 1. Juli 1998 in Kraft.“
  * Art 12 Abs 11: „Art. VI Z 1, 4 bis 7 und 9 (§§ 81, 92, 93, 94, 95 und 125 AktG) sowie Art. VII Z 6 und 10 bis 13 (§§ 28a, 30g, 30h, 30i und 30j GmbHG) sind erstmalig auf nach dem 30. September 1997 beginnende Geschäftsjahre anzuwenden.“
* **Art. 17 AktG (BGBl. Nr. 304/1996):**
  * Art 17 Abs 7 Satz 1: „Die Anpassung der Satzung an § 17 AktG in der Fassung dieses Bundesgesetzes und die Aufnahme der Bezeichnung „Aktiengesellschaft“ in die Firma sind bis zum 31. Dezember 1997 zur Eintragung in das Firmenbuch anzumelden.“
  * Art 17 Abs 7 Satz 2: „Die erforderlichen Anpassungen der Satzung gelten als Änderungen, die nur ihre Fassung betreffen (§ 145 Abs. 1 zweiter Satz AktG).“
  * Art 17 Abs 8 Satz 1: „Auf Gründungen und Kapitalerhöhungen mit Sacheinlagen oder Sachübernahmen, die vor dem 1. Oktober 1996 zur Eintragung in das Firmenbuch angemeldet werden, können die vor Inkrafttreten des Art. II dieses Bundesgesetzes geltenden Vorschriften, aber nur insgesamt, angewendet werden.“
  * Art 17 Abs 8 Satz 2: „Dies ist in den Anmeldungen zum Firmenbuch zu erklären.“
  * Art 17 Abs 9 Satz 1: „Die Frist des § 65a Abs. 2 AktG in der Fassung dieses Bundesgesetzes beginnt für vor Inkrafttreten dieses Bundesgesetzes erworbene eigene Aktien mit dessen Inkrafttreten.“
  * Art 17 Abs 11 Satz 1: „Auf Verschmelzungen, Spaltungen und Umwandlungen, die vor dem 1. Oktober 1996 zur Eintragung in das Firmenbuch angemeldet werden, können die vor Inkrafttreten der Art. II, III, VIII, XI, XII, XIII, XIV dieses Bundesgesetzes geltenden Vorschriften, aber nur insgesamt, angewendet werden.“
  * Art 17 Abs 11 Satz 2: „Dies ist in den Anmeldungen zum Firmenbuch zu erklären.“
  * Art 17 Abs 12 Satz 1: „Die gesetzlichen Vertreter bereits bestehender inländischer Zweigniederlassungen ausländischer Rechtsträger haben die in § 13 HGB, § 254 AktG und § 107 GmbHG in der Fassung dieses Bundesgesetzes geforderten Angaben mit der nächsten Anmeldung bei Gericht nachzuholen; die Anmeldung dieser Angaben zur Eintragung in das Firmenbuch hat jedoch längstens drei Jahre nach dem Inkrafttreten dieses Bundesgesetzes zu erfolgen.“
  * Art 17 Abs 14 Satz 1: „Die Bestellung der Mitglieder des Gremiums zur Überprüfung des Umtauschverhältnisses gemäß § 225m AktG sowie organisatorische und personelle Maßnahmen im Zusammenhang mit der Einrichtung dieses Gremiums können bereits von dem der Kundmachung dieses Bundesgesetzes folgenden Tag an getroffen werden.“
  * Art 17 Abs 14 Satz 2: „Die erste einheitliche Funktionsperiode endet am 31. Dezember 2001.“
* **§ 65a AktG, Fassung vom 1. Juli 1996 (`NOR12038690`):** „Übersteigt der Gesamtnennbetrag der zulässigerweise erworbenen Aktien zehn von Hundert des Grundkapitals, so ist der übersteigende Anteil innerhalb von drei Jahren nach dem Erwerb zu veräußern.“
* **Art. 23 AktG (BGBl. Nr. 10/1991):**
  * Art 23 Abs 5 Satz 1: „Sind die aufrechten Eintragungen eines Rechtsträgers nach § 2 FBG zur Gänze in die Datenbank des Firmenbuchs übertragen, so sind die Blätter im noch nicht auf ADV umgestellten Firmenbuch bzw. in den bisher bei den Gerichten geführten Handels- und Genossenschaftsregistern durch einen entsprechenden Vermerk abzuschließen.“
  * Art 23 Abs 5 Satz 2: „Die Einsicht in diese Register ist weiterhin jedermann gestattet.“
  * Art 23 Abs 11: „Die §§ 3 bis 11, 13 Abs. 2 und 29 bis 37 FBG, die §§ 9, 13, 13a des HGB in der Fassung des Art. II dieses Bundesgesetzes, die §§ 29 Abs. 2 Z 3, 33 Abs. 1 Z 3, 91, 233 Abs. 7, 240 Abs. 1 zweiter Satz, 249 des AktG in der Fassung des Art. III dieses Bundesgesetzes, die §§ 9 Abs. 2 Z 2, 3 und 4, 12 und 30f GmbHG in der Fassung des Art. IV dieses Bundesgesetzes, die §§ 5b, 6, 24b des Gesetzes über Erwerbs- und Wirtschaftsgenossenschaften in der Fassung des Art. V dieses Bundesgesetzes, Art. 6 Nr. 7 Abs. 2 der Vierten Verordnung zur Einführung handelsrechtlicher Vorschriften im Lande Österreich in der Fassung des Art. VII dieses Bundesgesetzes, § 38 des VAG in der Fassung des Art. X dieses Bundesgesetzes, § 120 Abs. 2 und 3 der Jurisdiktionsnorm in der Fassung des Art. XII dieses Bundesgesetzes, § 55 des Gerichtsorganisationsgesetzes in der Fassung des Art. XIII dieses Bundesgesetzes sowie Art. XXII Abs. 3 dritter Satz sind auf einen Rechtsträger ab dem Zeitpunkt seiner vollständigen Übertragung (Abs. 5) anzuwenden.“
* **Art. 31 AktG (BGBl. I Nr. 112/2003):**
  * Art 31 Satz 1: „Mit Rücksicht auf dieses Bundesgesetz dürfen bereits von dem seiner Kundmachung folgenden Tag an Verordnungen erlassen sowie sonstige organisatorische und personelle Maßnahmen getroffen werden.“
  * Art 31 Satz 2: „Die Verordnungen dürfen frühestens mit dem 1. Jänner 2005 in Wirksamkeit gesetzt werden.“
* **Art. 96 AktG (BGBl. I Nr. 98/2001):**
  * Art 96 Z 1: „Die Bestimmungen dieses Abschnitts treten - soweit im Folgenden nichts anderes bestimmt ist - mit 1. Jänner 2002 in Kraft.“
  * Art 96 Z 4: „Die Art. 36 Z 2 (§ 258 Abs. 1 AktG), 39 (Ausbeutungsverordnung), 47 (Eisenbahnbuchanlegungsgesetz), 50 (Firmenbuchgesetz), 51 (Fortpflanzungsmedizingesetz), 55 (GmbH-Gesetz), 58 (HGB), 61 Z 4 und 5 (§§ 137 Abs. 1, 142 Kartellgesetz), 69 Z 7 (§ 186 Notariatsordnung), 74 Z 3 und 4 (§§ 20, 21 Produktsicherheitsgesetz 1994), 75 Z 9 (§ 57 Rechtsanwaltsordnung), 80 Z 2 (§ 41 Rohrleitungsgesetz), 81 (Scheckgesetz), 83 Z 2 (§ 11 Abs. 2 Tiroler Grundbuchsanlegungsreichsgesetz), 83 Z 2 (§ 11 Abs. 2 Vorarlberger Grundbuchsanlegungsreichsgesetz) sowie 94 Z 4 bis 6 und 10 (§§ 199 Abs. 1, 200 Abs. 1, 220 Abs. 1, 448a Abs. 1 ZPO) sind auf Handlungen anzuwenden, die nach dem 31. Dezember 2001 gesetzt worden sind.“

Die Sätze, die nur aus Anmerkungen der RIS-Redaktion bestehen, sind kein Gesetzestext und werden nicht zitiert.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. Dezember 2026, Justiz (Rechtssätze und Entscheidungstexte), VwGH und VfGH (Rechtssätze und Entscheidungstexte), je mit den Suchworten ‚1. Euro-JuBeG‘, ‚EU-GesRÄG Übergangsbestimmung‘, ‚Zustimmung Aufsichtsrat Betragsgrenzen § 95 Abs 5‘, ‚Art V GesRÄG Betragsgrenzen‘, ‚§ 65a eigene Aktien EU-GesRÄG‘ und ‚beherrschender Einfluss Mitarbeiterbeteiligungsstiftung‘; dazu Norm ‚EU-GesRÄG ArtXVII‘ (2 Rechtssätze, gelesen) und ‚AktG §95‘ (11 Rechtssätze, nur die Liste gesehen). Ohne Treffer blieben ‚§ 65a … EU-GesRÄG‘ bei den Rechtssätzen und ‚Mitarbeiterbeteiligungsstiftung‘. Die Entscheidung 8Ob595/90 ist im Volltext durchsucht, 6Ob35/02v im Volltext gelesen.

* Art. 5 Abs 3, OGH **RS0059893** (`ECLI:AT:OGH0002:1991:RS0059893`, 8Ob595/90 (8Ob596/90); 1991-12-19): »ab 31.12.1983 alle in den vorerwähnten Bestimmungen genannten Geschäfte der Zustimmung des Aufsichtsrates zu unterwerfen sind, soweit in der Satzung keine Betragsgrenzen festgesetzt wurden« Einordnung: Entscheidung zur GmbH und zu einer früheren Fassung des § 30j GmbHG; sie legt Art V Abs 3 GesRÄG auch für nach 1983 gefasste Verträge zugrunde. Auf § 95 Abs 5 AktG in heutiger Fassung ist sie nicht übertragen (Analogie nicht geprüft); gerechnet in `GmbHG.Uebergang1982`.
* Art. 17 Abs 11, OGH **RS0116189** (`ECLI:AT:OGH0002:2002:RS0116189`, 6Ob35/02v; 2002-03-14): »Bei vor dem 1.7.1996 gefassten Beschlüssen auf Umwandlung durch Übertragung des Unternehmens auf den Hauptgesellschafter (§2 UmwG) findet auf das gesamte Verfahren zur Eintragung der Umwandlung im Firmenbuch und über die Barabfindung des ausscheidenden Minderheitsgesellschafters noch das Umwandlungsrecht nach dem UmwG 1954 in der bis einschließlich 30.6. 1996 gültigen Fassung Anwendung.« Einordnung: zur Umwandlung nach § 2 UmwG, unabhängig von der Erklärung nach Abs 11; gerechnet in `altesRechtUmwandlung17_1996`.

## Spannungen

### Altes Umwandlungsrecht ohne Erklärung
**Art:** Ergänzung

**Wortlaut:** Art 17 Abs 11 Satz 1 AktG: „Auf Verschmelzungen, Spaltungen und Umwandlungen, die vor dem 1. Oktober 1996 zur Eintragung in das Firmenbuch angemeldet werden, können die vor Inkrafttreten der Art. II, III, VIII, XI, XII, XIII, XIV dieses Bundesgesetzes geltenden Vorschriften, aber nur insgesamt, angewendet werden.“ (`NOR12160319`)

**Rechtsprechung:** OGH RS0116189, 6Ob35/02v vom 14. 3. 2002: »Bei vor dem 1.7.1996 gefassten Beschlüssen auf Umwandlung durch Übertragung des Unternehmens auf den Hauptgesellschafter (§2 UmwG) findet«

**Modell:** Nach dem Wortlaut richtet sich die Wahl des alten Rechts allein nach dem Tag der Anmeldung und muss erklärt werden. Nach RS0116189 gilt für solche Beschlüsse aus der Zeit vor dem 1. Juli 1996 das alte Umwandlungsrecht auch ohne Erklärung (aus dem Rückwirkungsverbot des § 5 ABGB); `altesRecht17_1996` rechnet den Wortlaut, `altesRechtUmwandlung17_1996` die Rechtsprechung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Art 5 Abs 3 und § 95 Abs 5 heute:** Ob die Regel von 1982 noch auf den heute geltenden § 95 Abs 5 wirkt, sagt weder das Gesetz noch eine gelesene Entscheidung zur AG. `AktG.AufsichtsratAufgaben.zustimmungspflichtig95` gibt für Investitionen ohne Grenze `offen`, `GmbHG.Uebergang1982.zustimmungA5` für die Zeit nach 1983 `besteht`: `offen` widerspricht dem nicht, lässt aber die Frage offen (`betragsgrenzen_fehlen_a5_1982`).
* **‚festgestellt‘ oder ‚festgesetzt‘:** Art 5 Abs 3 AktG schreibt „festgestellt worden“, der wortgleiche Art 5 Abs 3 GmbHG „festgesetzt worden“; die Modelle behandeln beides gleich (Annahme).
* **Art 5 Z 2 (1998), ‚am Tage nach der Auflösung‘:** Den Tag der Auflösung nennt das Gesetz nicht. Eine RIS-Anmerkung nennt den 3. April 1998 als Tag des Inkrafttretens; er ist kein Gesetzestext und nur Beispiel.
* **Art 6 (2017):** Nur der beherrschende Einfluss aus der Vorgabe des Programms ist ausgenommen; andere Gründe der §§ 244 ff UGB bleiben.
* **Art 17 Abs 12, ‚längstens drei Jahre‘:** Das Modell nimmt den 1. Juli 1999 (Donnerstag) als letzten Tag (Annahme: Fristende am Tag mit derselben Zahl wie das Inkrafttreten).
* **Art 17 Abs 7:** Folgen der versäumten Anmeldung nennt der Text nicht.
* **Art 11 (1990):** Eine RIS-Anmerkung sagt, die Regel beziehe sich nur auf die Rechnungslegung; der Gesetzestext sagt ‚die Vorschriften dieses Bundesgesetzes‘.

## Befunde

* **Fehlten Ende 1983 Betragsgrenzen, waren ab 1. Jänner 1984 bestimmte Geschäfte zustimmungspflichtig:** Beteiligungen und Unternehmen, Liegenschaften, Investitionen, Anleihen und Kredite sowie die Gewährung von Krediten (`betragsgrenzen_fehlen_a5_1982`). Ob das für den heutigen § 95 Abs 5 noch wirkt, ist offen.
* **Eigene Aktien von früher:** Der Teil über zehn Prozent war bis 1. Juli 1999 zu veräußern (`eigene_aktien_frist_a17_1996`).
* **Altes Recht wählen:** Für Sacheinlagen, Verschmelzungen, Spaltungen und Umwandlungen durfte das alte Recht nur insgesamt und nur bei einer Anmeldung vom 1. Juli bis 30. September 1996 gewählt werden. Eine Umwandlung nach § 2 UmwG, die vor dem 1. Juli 1996 beschlossen wurde, folgt nach der Rechtsprechung ohnehin dem alten Recht (`altes_recht_a17_1996`).
* **Firmenbuch auf EDV:** Art. 23 nennt für das AktG auch die Zuständigkeitsregeln des § 120 Abs 2 und 3 der Jurisdiktionsnorm; sie gelten für eine Gesellschaft erst sicher ab dem Tag, an dem ihre Eintragungen ganz in die Datenbank übertragen sind (`firmenbuch_a23_1991`).
* **Mitarbeiterbeteiligung:** Die bloße verbindliche Vorgabe, Aktien planmäßig an Begünstigte abzugeben, macht die Arbeitgeberin seit 27. Juli 2017 nicht zum beherrschenden Unternehmen der Stiftung (`mitarbeiterprogramm_a6_2017`).

**Annahmen:**

* Kodierung: ‚darf‘ und ‚ist anzuwenden‘ = `besteht`; fehlende Voraussetzung eines Wahlrechts = `ausgeschlossen`; Schweigen = ‚nicht geregelt‘.
* Zeiten vor 2000: nur Datumsvergleiche; die festen Fristen (31. Dezember 1997, 1. Juli 1999) fallen auf Werktage (Mittwoch und Donnerstag).
* Art 17 Abs 9 und 12: Die Dreijahresfrist ab dem 1. Juli 1996 endet mit dem 1. Juli 1999 (Tag mit derselben Zahl wie das Inkrafttreten, § 902 Abs 2 ABGB).
* Art 17 Abs 8 und 11: Für Anmeldungen vor dem Inkrafttreten am 1. Juli 1996 sagt das Modell nichts (‚nicht geregelt‘): Damals galt das alte Recht ohne Wahl und ohne Erklärung.
* Kundmachung von BGBl. Nr. 304/1996 am 28. Juni 1996, von BGBl. I Nr. 112/2003 am 12. Dezember 2003 (RIS, Bundesgesetzblatt).

## Nicht modelliert

* @nicht-modelliert art5@NOR12160368/t1/satz1: Nur die Anmerkung der RIS-Redaktion, kein Normtext.
* @nicht-modelliert art5@NOR12160374/abs2: Vollziehungsklausel ohne Voraussetzung oder Rechtsfolge für Private.
* @nicht-modelliert art10@NOR12160206/t1/satz1: Anmerkung der RIS-Redaktion (Abs 1 bis 10 stehen im Rechnungslegungsgesetz).
* @nicht-modelliert art10@NOR12160206/abs11/satz2: Anmerkung der RIS-Redaktion.
* @nicht-modelliert art11/abs1/satz2: Anmerkung der RIS-Redaktion (Abs 2 bis 4).
* @nicht-modelliert art12/t1/satz1: Anmerkung der RIS-Redaktion (Abs 1 und 2).
* @nicht-modelliert art12/abs3/satz2: Anmerkung der RIS-Redaktion (Abs 4 bis 10).
* @nicht-modelliert art12/abs11/satz2: Anmerkung der RIS-Redaktion (Abs 12 und 13).
* @nicht-modelliert art17/t1/satz1: Anmerkung der RIS-Redaktion (Abs 1 bis 6).
* @nicht-modelliert art17/abs9/satz2: Anmerkung der RIS-Redaktion (Abs 10).
* @nicht-modelliert art17/abs12/satz2: Anmerkung der RIS-Redaktion (Abs 13).
* @nicht-modelliert art23/t1/satz1: Anmerkung der RIS-Redaktion (Abs 1 bis 4).
* @nicht-modelliert art23/abs5/satz3: Anmerkung der RIS-Redaktion (Abs 6 bis 10).
* @nicht-modelliert art23/abs11/satz2: Anmerkung der RIS-Redaktion (Abs 12 bis 16).
* @nicht-modelliert art96/z1/satz2: Anmerkung der RIS-Redaktion (Z 2 und 3).
* @nicht-modelliert art96/z4/satz2: Anmerkung der RIS-Redaktion (Z 5 bis 30).

Den Inhalt der geänderten Bestimmungen (KO, HGB, GmbHG, § 225g AktG, § 65 Abs 1 Z 9), § 31a GGG und das Verfahren der Aufsichtsratszustimmung selbst rechnet das Modul nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 5, 8, 10, 11, 12, 17, 23, 31, 96 und 6 AktG (Übergangsbestimmungen 1982 bis 2017), OGH RS0059893, RS0116189 | `betragsgrenzen_fehlen_a5_1982`, `altes_recht_a17_1996`, `eigene_aktien_frist_a17_1996`, `mitarbeiterprogramm_a6_2017`, `anzuwenden_a12_1997`

namespace AustrianLawLean.AktG.UebergangNovellen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.GmbHG.Aufsichtsrat30h (Ziffer30j Grenzen30j)

/-! ## Art 5 (1998): § 225g Abs 3 -/

/-- **Art 5 Z 2 (BGBl. I Nr. 11/1998), ab dem Tag nach der Auflösung der Wiener Börsekammer:** Ist § 225g Abs 3 in der Fassung 1998 am Tag `tag` in Kraft? `aufloesung`: Tag der Auflösung (`none`: nicht aufgelöst).
    * @key art5@NOR12160368/z2 -/
def inKraft225gAbs3_1998 (aufloesung : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  match aufloesung with
  | some a => if Datum.lt a.val tag.val then .besteht else .ausgeschlossen
  | none => .ausgeschlossen

/-! ## Art 5 (1999): Erwerb eigener Aktien auf alten Beschluss -/

/-- Inkrafttreten von BGBl. I Nr. 187/1999 nach dem RIS: 20. August 1999. -/
def inKraft5_1999 : Datum := ⟨1999, 8, 20⟩

/-- **Art 5 Abs 1 (BGBl. I Nr. 187/1999), ab 20. August 1999:** Darf die Gesellschaft am Tag `erwerb` eigene Aktien auf Grund eines Beschlusses nach § 65 Abs 1 Z 9 erwerben, der am Tag `beschluss` gefasst und am Tag `veroeffentlicht` (`none`: nicht) veröffentlicht wurde? Für Beschlüsse vor dem Inkrafttreten: `besteht`, wenn bis zum Erwerb veröffentlicht, sonst `ausgeschlossen` (‚sofern‘). Für spätere Beschlüsse und Erwerbe vor dem Inkrafttreten sagt Abs 1 nichts. Unmöglich (Erwerb oder Veröffentlichung vor dem Beschluss): `none`.
    * @key art5@NOR12160374/abs1 -/
def erwerbAltbeschluss5_1999 (beschluss : KalenderTag) (veroeffentlicht : Option KalenderTag) (erwerb : KalenderTag) : Option Ausgang :=
  if Datum.lt erwerb.val beschluss.val || veroeffentlicht.any (fun v => Datum.lt v.val beschluss.val) then none
  else if Datum.lt beschluss.val inKraft5_1999 && !Datum.lt erwerb.val inKraft5_1999 then
    some (if veroeffentlicht.any (fun v => !Datum.lt erwerb.val v.val) then .besteht else .ausgeschlossen)
  else some .nichtGeregelt

/-! ## Art 6 (2017): Mitarbeiterbeteiligung ist kein beherrschender Einfluss -/

/-- **Art 6 (BGBl. I Nr. 105/2017), ab 27. Juli 2017:** Beherrschung nach § 244 Abs 2 UGB (`UGB.KonzernabschlussPflicht.beherrschung`), wobei die verbindliche Vorgabe der planmäßigen Abgabe von Aktien durch die Arbeitgebergesellschaften (`verbindlicheVorgabe`) keinen beherrschenden Einfluss nach Z 3 begründet. `sonst`: Einfluss aus anderen Gründen nach Z 3; `verbindlicheVorgabe`: ob eine solche Vorgabe besteht; `ausVorgabe`: ob die Vorgabe ohne Art 6 Einfluss begründen würde (nur gelesen, wenn es eine Vorgabe gibt). Vor dem 27. Juli 2017 gilt Art 6 nicht, der Einfluss aus der Vorgabe zählt dann wie jeder andere.
    * @key art6/t1 -/
def beherrschung6_2017 (tag : KalenderTag) (stimmrechte : UGB.KonzernabschlussPflicht.Stimmrechte) (z2 sonst ausVorgabe z4 : Wertung)
    (verbindlicheVorgabe : Bool) : Wertung :=
  UGB.KonzernabschlussPflicht.beherrschung stimmrechte z2
    (if verbindlicheVorgabe && Datum.lt tag.val ⟨2017, 7, 27⟩ then Wertung.oder sonst ausVorgabe else sonst) z4

/-! ## Art 12 (1997): Inkrafttreten und erstes Geschäftsjahr der AktG-Paragraphen -/

/-- Ein Paragraph des AktG, den Art 12 Abs 3 oder 11 in Klammern nennt. -/
inductive ParagraphAktG12 where
  | p81 | p82 | p86 | p92 | p93 | p94 | p95 | p125
  deriving DecidableEq, Repr

/-- **Art 12 Abs 3 und 11 (Klammern):** Die Ziffer des Art. VI zum Paragraphen, in der Reihenfolge der Aufzählung.
    * @key art12/abs3
    * @key art12/abs11 -/
def ziffer12AktG : ParagraphAktG12 → GmbHG.Uebergang1997.Ziffer12
  | .p82 => ⟨.vi, 2⟩
  | .p86 => ⟨.vi, 3⟩
  | .p81 => ⟨.vi, 1⟩
  | .p92 => ⟨.vi, 4⟩
  | .p93 => ⟨.vi, 5⟩
  | .p94 => ⟨.vi, 6⟩
  | .p95 => ⟨.vi, 7⟩
  | .p125 => ⟨.vi, 9⟩

/-- **Art 12 Abs 3 und 11:** Ist der Paragraph in der Fassung BGBl. I Nr. 114/1997 anzuwenden, am Tag `tag` und für das Geschäftsjahr mit Beginn `beginn`? §§ 82 und 86 ab dem 1. Juli 1998 (Abs 3), §§ 81, 92 bis 95 und 125 erstmals für Geschäftsjahre, die nach dem 30. September 1997 beginnen (Abs 11).
    * @key art12/abs3
    * @key art12/abs11 -/
def anzuwenden12AktG (p : ParagraphAktG12) (beginn tag : KalenderTag) : Ausgang :=
  if GmbHG.Uebergang1997.abs3_12 (ziffer12AktG p) then GmbHG.Uebergang1997.inKraft12 (ziffer12AktG p) tag
  else GmbHG.Uebergang1997.geschaeftsjahr12 (ziffer12AktG p) beginn

/-! ## Art 17 (1996): EU-Gesellschaftsrechtsänderungsgesetz -/

/-- Inkrafttreten des EU-GesRÄG, 1. Juli 1996. -/
def inKraft17_1996 : Datum := ⟨1996, 7, 1⟩

/-- Stand einer Pflicht mit Frist. -/
inductive Stand17 where
  /-- Die Pflicht erfasst den Fall nicht. -/
  | nichtErfasst
  /-- Rechtzeitig erfüllt. -/
  | erfuellt
  /-- Die Frist läuft noch. -/
  | laeuft
  /-- Nicht rechtzeitig erfüllt. -/
  | versaeumt
  deriving DecidableEq, Repr

/-- **Art 17 Abs 7 Satz 1:** Anpassung an § 17 AktG und Aufnahme der Bezeichnung ‚Aktiengesellschaft‘ in die Firma bis 31. Dezember 1997 anzumelden. `angemeldet`: Tag, an dem beides angemeldet war (`none`: noch nicht).
    * @key art17/abs7/satz1 -/
def anmeldung17_1996 (angemeldet : Option KalenderTag) (tag : KalenderTag) : Stand17 :=
  match angemeldet.filter (fun a => !Datum.lt tag.val a.val) with
  | some a => if Datum.lt ⟨1997, 12, 31⟩ a.val then .versaeumt else .erfuellt
  | none => if Datum.lt ⟨1997, 12, 31⟩ tag.val then .versaeumt else .laeuft

/-- Welche Änderung der Satzung. -/
inductive Anpassung17 where
  | paragraf17
  | bezeichnungFirma
  | andere
  deriving DecidableEq, Repr

/-- **Art 17 Abs 7 Satz 2:** Gilt die Änderung als eine, die nur die Fassung betrifft (§ 145 Abs 1 Satz 2, also an den Aufsichtsrat übertragbar)? Für die erforderliche Anpassung an § 17 AktG und die Firma ja; für andere Änderungen sagt Abs 7 nichts.
    * @key art17/abs7/satz2 -/
def alsFassung17_1996 (a : Anpassung17) (erforderlich : Wertung) : Ausgang :=
  match a with
  | .andere => .nichtGeregelt
  | _ => folgeWenn erforderlich

/-- Ein Vorgang der Abs 8 und 11. -/
inductive Vorgang17 where
  | gruendungSacheinlage
  | kapitalerhoehungSacheinlage
  | verschmelzung
  | spaltung
  | umwandlung
  /-- Etwa eine Bargründung. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- **Art 17 Abs 8 Satz 1 und Abs 11 Satz 1:** Darf das alte Recht angewendet werden? Für die genannten Vorgänge, angemeldet vom Inkrafttreten am 1. Juli 1996 bis zum 30. September 1996: `besteht`, wenn es insgesamt angewendet wird, sonst `ausgeschlossen` (‚aber nur insgesamt‘). Für sonstige Vorgänge, frühere Anmeldungen (damals galt das alte Recht ohne Wahl) und spätere sagen die Absätze nichts.
    * @key art17/abs8/satz1
    * @key art17/abs11/satz1 -/
def altesRecht17_1996 (v : Vorgang17) (anmeldung : KalenderTag) (insgesamt : Wertung) : Ausgang :=
  if v = .sonstiges then .nichtGeregelt
  else if Datum.lt anmeldung.val inKraft17_1996 then .nichtGeregelt
  else if Datum.lt anmeldung.val ⟨1996, 10, 1⟩ then
    (match insgesamt with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)
  else .nichtGeregelt

/-- **Art 17 Abs 8 Satz 2 und Abs 11 Satz 2:** Ist die Wahl des alten Rechts in der Anmeldung zu erklären? `besteht`, wenn es für einen erfassten Vorgang gewählt wird, der vom 1. Juli bis 30. September 1996 angemeldet wird.
    * @key art17/abs8/satz2
    * @key art17/abs11/satz2 -/
def erklaerung17_1996 (v : Vorgang17) (anmeldung : KalenderTag) (gewaehlt : Bool) : Ausgang :=
  if v ≠ .sonstiges ∧ gewaehlt = true ∧ Datum.lt anmeldung.val inKraft17_1996 = false ∧ Datum.lt anmeldung.val ⟨1996, 10, 1⟩ = true then .besteht else .nichtGeregelt

/-- **OGH RS0116189 (Umwandlung nach § 2 UmwG):** Beschluss vor dem 1. Juli 1996: altes Umwandlungsrecht, ohne Erklärung; sonst wie `altesRecht17_1996`.
    * @key art17/abs11/satz1 -/
def altesRechtUmwandlung17_1996 (beschluss anmeldung : KalenderTag) (insgesamt : Wertung) : Ausgang :=
  if Datum.lt beschluss.val inKraft17_1996 then .besteht else altesRecht17_1996 .umwandlung anmeldung insgesamt

/-- Die Frist des § 65a Abs 2 für vor dem 1. Juli 1996 erworbene eigene Aktien. -/
inductive Frist65a_1996 where
  /-- Erwerb ab dem 1. Juli 1996: Abs 9 erfasst ihn nicht. -/
  | nichtErfasst
  /-- Nicht mehr als zehn Prozent: nichts zu veräußern. -/
  | nichtsZuVeraeussern
  /-- Dieser Betrag (Nennbetrag in der Einheit der Eingabe; 1996: Groschen) ist bis zu diesem Tag zu veräußern. -/
  | bis (betrag : Nat) (ende : Datum)
  deriving DecidableEq, Repr

/-- **Art 17 Abs 9 Satz 1 mit § 65a Abs 2 (Fassung 1996):** Für vor dem 1. Juli 1996 erworbene eigene Aktien beginnt die Frist von drei Jahren mit dem 1. Juli 1996; letzter Tag 1. Juli 1999. Zu veräußern ist, was zehn Prozent des Grundkapitals übersteigt (`EigeneAktien65a.ueberschuss65a`).
    * @key art17/abs9/satz1 -/
def frist65a17_1996 (erwerb : KalenderTag) (grundkapital anteilZulaessig : Nat) : Frist65a_1996 :=
  if !Datum.lt erwerb.val inKraft17_1996 then .nichtErfasst
  else if EigeneAktien65a.ueberschuss65a grundkapital anteilZulaessig = 0 then .nichtsZuVeraeussern
  else .bis (EigeneAktien65a.ueberschuss65a grundkapital anteilZulaessig) ⟨1999, 7, 1⟩

/-- **Art 17 Abs 12 Satz 1:** Stand der Angaben einer bereits bestehenden inländischen Zweigniederlassung eines ausländischen Rechtsträgers. `errichtet`: Tag der Errichtung (bestehend: vor dem 1. Juli 1996); `naechsteAnmeldung`: erste Anmeldung bei Gericht ab dem 1. Juli 1996; fällig ist der frühere Tag aus ihr und dem 1. Juli 1999.
    * @key art17/abs12/satz1 -/
def angaben17_1996 (errichtet : KalenderTag) (naechsteAnmeldung nachgeholt : Option KalenderTag) (tag : KalenderTag) : Stand17 :=
  if !Datum.lt errichtet.val inKraft17_1996 then .nichtErfasst
  else
    let faellig : Datum := match naechsteAnmeldung with
      | some n => if Datum.lt n.val ⟨1999, 7, 1⟩ then n.val else ⟨1999, 7, 1⟩
      | none => ⟨1999, 7, 1⟩
    match nachgeholt.filter (fun g => !Datum.lt tag.val g.val) with
    | some g => if Datum.lt faellig g.val then .versaeumt else .erfuellt
    | none => if Datum.lt faellig tag.val then .versaeumt else .laeuft

/-- **Art 17 Abs 14 Satz 1:** Dürfen Mitglieder des Gremiums nach § 225m bestellt und Maßnahmen zu seiner Einrichtung getroffen werden? Ab dem Tag nach der Kundmachung (28. Juni 1996) `besteht`; davor sagt Satz 1 nichts.
    * @key art17/abs14/satz1 -/
def bestellung17_1996 (tag : Datum) : Ausgang :=
  if Datum.lt ⟨1996, 6, 28⟩ tag then .besteht else .nichtGeregelt

/-- **Art 17 Abs 14 Satz 2:** Ist die erste einheitliche Funktionsperiode (bis 31. Dezember 2001) am Tag `tag` beendet?
    * @key art17/abs14/satz2 -/
def periodeBeendet17_1996 (tag : Datum) : Bool := Datum.lt ⟨2001, 12, 31⟩ tag

/-! ## Art 23 (1991): Firmenbuch auf EDV, die Teile nur im AktG -/

/-- Eine Bestimmung des Art 23 Abs 11 AktG. Der AktG-Wortlaut nennt gegenüber dem GmbHG-Text im RIS zusätzlich § 120 Abs 2 und 3 der Jurisdiktionsnorm und schränkt Art. 6 Nr. 7 der Vierten Einführungsverordnung auf Abs 2 ein. -/
inductive Vorschrift23_91AktG where
  /-- Eine Bestimmung, die der GmbHG-Text ebenso nennt (`GmbHG.Uebergang1991.abs11_23_91`); Art. 6 Nr. 7 hier über `art6Nr7`. -/
  | wieGmbHG (v : GmbHG.Uebergang1991.Vorschrift23_91)
  /-- Art. 6 Nr. 7 der Vierten Einführungsverordnung, Absatz `absatz`. -/
  | art6Nr7 (absatz : Nat)
  /-- § 120 der Jurisdiktionsnorm, Absatz `absatz`. -/
  | jn120 (absatz : Nat)
  deriving DecidableEq, Repr

/-- **Art 23 Abs 11 AktG (BGBl. Nr. 10/1991):** Ist die Bestimmung am Tag `tag` auf einen Rechtsträger anzuwenden, dessen Eintragungen am Tag `uebertragung` vollständig übertragen wurden? Wie `GmbHG.Uebergang1991.anwendung23_91`; dazu § 120 Abs 2 und 3 JN. Andere Absätze des § 120 JN und des Art. 6 Nr. 7 regelt Abs 11 nicht.
    * @key art23/abs11/satz1 -/
def anwendung23_91AktG (l : GmbHG.Uebergang1991.Lesart23_91) (v : Vorschrift23_91AktG) (uebertragung : Option KalenderTag)
    (tag : KalenderTag) : Ausgang :=
  GmbHG.Uebergang1991.anwendung23_91 l
    (match v with
     | .wieGmbHG w => w
     | .art6Nr7 a => if a = 2 then .sonstigeGenannte else .andere
     | .jn120 a => if a = 2 ∨ a = 3 then .sonstigeGenannte else .andere)
    uebertragung tag

/-! ## Art 31 (2003): Verordnungen und Maßnahmen vorab -/

/-- **Art 31 Satz 1 (BGBl. I Nr. 112/2003):** Ab dem Tag nach der Kundmachung (12. Dezember 2003) dürfen Verordnungen erlassen und Maßnahmen getroffen werden; davor sagt der Satz nichts.
    * @key art31/t1/satz1 -/
def vorbereitung31_2003 (tag : Datum) : Ausgang :=
  if Datum.lt ⟨2003, 12, 12⟩ tag then .besteht else .nichtGeregelt

/-- **Art 31 Satz 2:** Darf eine Verordnung mit dem Tag `wirksamAb` in Wirksamkeit gesetzt werden? Vor dem 1. Jänner 2005 `ausgeschlossen` (‚frühestens‘), sonst sagt der Satz nichts.
    * @key art31/t1/satz2 -/
def verordnungWirksam31_2003 (wirksamAb : Datum) : Ausgang :=
  if Datum.lt wirksamAb ⟨2005, 1, 1⟩ then .ausgeschlossen else .nichtGeregelt

/-! ## Sätze: eigene Regeln -/

/-- **Art 5 (1998):** Am Tag der Auflösung noch nicht, am Tag danach in Kraft; mit dem in der RIS-Anmerkung genannten Tag (Auflösung 2. April 1998, in Kraft 3. April 1998); ohne Auflösung nicht in Kraft. -/
theorem in_kraft_a5_1998 :
    inKraft225gAbs3_1998 (some (kt 1998 4 2)) (kt 1998 4 2) = .ausgeschlossen ∧
    inKraft225gAbs3_1998 (some (kt 1998 4 2)) (kt 1998 4 3) = .besteht ∧
    inKraft225gAbs3_1998 none (kt 2026 12 25) = .ausgeschlossen := by
  decide

/-- **Art 5 (1999):** Beschluss vom 19. August 1999, veröffentlicht: Erwerb ab dem 20. August zulässig; unveröffentlicht oder erst später veröffentlicht: nicht; Beschluss ab dem 20. August oder Erwerb davor: nicht geregelt; Veröffentlichung oder Erwerb vor dem Beschluss: unmöglich. -/
theorem altbeschluss_a5_1999 :
    erwerbAltbeschluss5_1999 (kt 1999 8 19) (some (kt 1999 8 19)) (kt 1999 8 20) = some .besteht ∧
    erwerbAltbeschluss5_1999 (kt 1999 8 19) none (kt 1999 8 20) = some .ausgeschlossen ∧
    erwerbAltbeschluss5_1999 (kt 1999 8 1) (some (kt 1999 9 2)) (kt 1999 9 1) = some .ausgeschlossen ∧
    erwerbAltbeschluss5_1999 (kt 1999 8 1) (some (kt 1999 9 1)) (kt 1999 9 1) = some .besteht ∧
    erwerbAltbeschluss5_1999 (kt 1999 8 20) (some (kt 1999 8 20)) (kt 1999 9 1) = some .nichtGeregelt ∧
    erwerbAltbeschluss5_1999 (kt 1999 8 1) (some (kt 1999 8 1)) (kt 1999 8 19) = some .nichtGeregelt ∧
    erwerbAltbeschluss5_1999 (kt 1999 9 1) none (kt 1999 9 1) = some .nichtGeregelt ∧
    erwerbAltbeschluss5_1999 (kt 1999 8 1) (some (kt 1999 7 1)) (kt 1999 9 1) = none ∧
    erwerbAltbeschluss5_1999 (kt 1999 8 1) none (kt 1999 7 1) = none := by
  decide

/-- **Art 6 (2017):** Ohne Stimmrechtsmehrheit und ohne andere Gründe macht die Vorgabe seit 27. Juli 2017 nicht zum Mutterunternehmen (vorher zählt sie); ohne Vorgabe wird `ausVorgabe` nicht gelesen; andere Gründe bleiben; die Mehrheit der Stimmrechte genügt immer. -/
theorem mitarbeiterprogramm_a6_2017 :
    beherrschung6_2017 (kt 2017 7 27) ⟨0, 0, 0, 0, 100, 0⟩ .nein .nein .ja .nein true = .nein ∧
    beherrschung6_2017 (kt 2017 7 26) ⟨0, 0, 0, 0, 100, 0⟩ .nein .nein .ja .nein true = .ja ∧
    beherrschung6_2017 (kt 2026 12 25) ⟨0, 0, 0, 0, 100, 0⟩ .nein .nein .ja .nein false = .nein ∧
    beherrschung6_2017 (kt 2017 7 26) ⟨0, 0, 0, 0, 100, 0⟩ .nein .nein .ja .nein false = .nein ∧
    beherrschung6_2017 (kt 2017 7 26) ⟨0, 0, 0, 0, 100, 0⟩ .nein .ja .nein .nein true = .ja ∧
    beherrschung6_2017 (kt 2017 7 26) ⟨0, 0, 0, 0, 100, 0⟩ .nein .nein .offen .nein true = .offen ∧
    beherrschung6_2017 (kt 2026 12 25) ⟨0, 0, 0, 0, 100, 0⟩ .nein .ja .ja .nein true = .ja ∧
    beherrschung6_2017 (kt 2026 12 25) ⟨60, 0, 0, 0, 100, 0⟩ .nein .nein .nein .nein true = .ja ∧
    beherrschung6_2017 (kt 2026 12 25) ⟨0, 0, 0, 0, 100, 0⟩ .ja .nein .nein .nein true = .ja ∧
    beherrschung6_2017 (kt 2026 12 25) ⟨0, 0, 0, 0, 100, 0⟩ .nein .nein .nein .offen true = .offen := by
  decide

/-- **Art 12:** §§ 82 und 86 ab dem 1. Juli 1998 (Geschäftsjahr unerheblich), die übrigen sechs für Geschäftsjahre ab dem 1. Oktober 1997 (Tag der Betrachtung unerheblich). -/
theorem anzuwenden_a12_1997 :
    anzuwenden12AktG .p82 (kt 1990 1 1) (kt 1998 6 30) = .ausgeschlossen ∧
    anzuwenden12AktG .p86 (kt 1990 1 1) (kt 1998 7 1) = .besteht ∧
    anzuwenden12AktG .p81 (kt 1997 9 30) (kt 1998 7 1) = .ausgeschlossen ∧
    anzuwenden12AktG .p81 (kt 1997 10 1) (kt 1997 10 1) = .besteht ∧
    anzuwenden12AktG .p92 (kt 1997 10 1) (kt 1997 1 1) = .besteht ∧
    anzuwenden12AktG .p93 (kt 1997 10 1) (kt 1997 1 1) = .besteht ∧
    anzuwenden12AktG .p94 (kt 1997 10 1) (kt 1997 1 1) = .besteht ∧
    anzuwenden12AktG .p95 (kt 1997 9 30) (kt 2026 1 1) = .ausgeschlossen ∧
    anzuwenden12AktG .p125 (kt 1997 10 1) (kt 1997 1 1) = .besteht := by
  decide

/-- **Art 12 Abs 3 und 11:** Die Ziffern des Art. VI zu den acht Paragraphen, wie in den Klammern aufgezählt; jeder Paragraph steht in genau einem der beiden Absätze, nur §§ 82 und 86 in Abs 3. -/
theorem ziffern_a12_1997 :
    [ParagraphAktG12.p81, .p82, .p86, .p92, .p93, .p94, .p95, .p125].map ziffer12AktG =
      [⟨.vi, 1⟩, ⟨.vi, 2⟩, ⟨.vi, 3⟩, ⟨.vi, 4⟩, ⟨.vi, 5⟩, ⟨.vi, 6⟩, ⟨.vi, 7⟩, ⟨.vi, 9⟩] ∧
    (∀ p : ParagraphAktG12, (GmbHG.Uebergang1997.abs3_12 (ziffer12AktG p) = true ↔ p = .p82 ∨ p = .p86) ∧
      GmbHG.Uebergang1997.abs11_12 (ziffer12AktG p) = !GmbHG.Uebergang1997.abs3_12 (ziffer12AktG p)) :=
  ⟨by decide, fun p => by cases p <;> decide⟩

/-- **Art 17 Abs 7:** Anmeldung am 31. Dezember 1997 rechtzeitig, am 1. Jänner 1998 versäumt; ohne Anmeldung läuft die Frist am 31. Dezember noch. Die erforderliche Anpassung gilt als Fassungsänderung. -/
theorem anmeldung_a17_1996 :
    anmeldung17_1996 (some (kt 1997 12 31)) (kt 2026 1 1) = .erfuellt ∧
    anmeldung17_1996 (some (kt 1998 1 1)) (kt 2026 1 1) = .versaeumt ∧
    anmeldung17_1996 none (kt 1997 12 31) = .laeuft ∧ anmeldung17_1996 none (kt 1998 1 1) = .versaeumt ∧
    anmeldung17_1996 (some (kt 1997 6 1)) (kt 1997 5 31) = .laeuft ∧
    anmeldung17_1996 (some (kt 1997 6 1)) (kt 1997 6 1) = .erfuellt ∧
    alsFassung17_1996 .paragraf17 .ja = .besteht ∧ alsFassung17_1996 .bezeichnungFirma .ja = .besteht ∧
    alsFassung17_1996 .paragraf17 .offen = .offen ∧ alsFassung17_1996 .andere .ja = .nichtGeregelt ∧
    alsFassung17_1996 .paragraf17 .nein = .nichtGeregelt := by
  decide

/-- **Art 17 Abs 8 und 11 mit RS0116189:** Am 30. September 1996 angemeldet: insgesamt erlaubt, teilweise ausgeschlossen; am 1. Oktober nicht geregelt; am 30. Juni 1996 angemeldet nicht geregelt und ohne Erklärung, am 1. Juli erfasst; erklärungspflichtig nur bei Wahl. Ein Umwandlungsbeschluss vom 30. Juni 1996 folgt nach der Rechtsprechung altem Recht, auch wenn erst später angemeldet. -/
theorem altes_recht_a17_1996 :
    altesRecht17_1996 .verschmelzung (kt 1996 9 30) .ja = .besteht ∧
    altesRecht17_1996 .spaltung (kt 1996 9 30) .nein = .ausgeschlossen ∧
    altesRecht17_1996 .gruendungSacheinlage (kt 1996 9 30) .offen = .offen ∧
    altesRecht17_1996 .kapitalerhoehungSacheinlage (kt 1996 10 1) .ja = .nichtGeregelt ∧
    altesRecht17_1996 .sonstiges (kt 1996 9 1) .ja = .nichtGeregelt ∧
    altesRecht17_1996 .verschmelzung (kt 1996 6 30) .nein = .nichtGeregelt ∧
    altesRecht17_1996 .verschmelzung (kt 1996 6 30) .ja = .nichtGeregelt ∧
    altesRecht17_1996 .verschmelzung (kt 1996 7 1) .nein = .ausgeschlossen ∧
    erklaerung17_1996 .umwandlung (kt 1996 6 30) true = .nichtGeregelt ∧
    erklaerung17_1996 .umwandlung (kt 1996 7 1) true = .besteht ∧
    erklaerung17_1996 .umwandlung (kt 1996 9 30) true = .besteht ∧
    erklaerung17_1996 .umwandlung (kt 1996 9 30) false = .nichtGeregelt ∧
    erklaerung17_1996 .umwandlung (kt 1996 10 1) true = .nichtGeregelt ∧
    erklaerung17_1996 .sonstiges (kt 1996 9 30) true = .nichtGeregelt ∧
    altesRechtUmwandlung17_1996 (kt 1996 6 30) (kt 1996 12 1) .nein = .besteht ∧
    altesRechtUmwandlung17_1996 (kt 1996 7 1) (kt 1996 12 1) .ja = .nichtGeregelt ∧
    altesRechtUmwandlung17_1996 (kt 1996 7 1) (kt 1996 9 30) .ja = .besteht := by
  decide

/-- **Art 17 Abs 9:** 25 Prozent am 30. Juni 1996 erworben: 15 Prozentpunkte bis 1. Juli 1999; genau 10 Prozent: nichts; Erwerb am 1. Juli 1996: nicht von Abs 9 erfasst. -/
theorem eigene_aktien_frist_a17_1996 :
    frist65a17_1996 (kt 1996 6 30) 1000 250 = .bis 150 ⟨1999, 7, 1⟩ ∧
    frist65a17_1996 (kt 1996 6 30) 1000 100 = .nichtsZuVeraeussern ∧
    frist65a17_1996 (kt 1996 7 1) 1000 250 = .nichtErfasst := by
  decide

/-- **Art 17 Abs 12:** Zweigniederlassung von 1990: Anmeldung am 1. März 1998 ist der Fälligkeitstag (an ihm noch rechtzeitig, am 2. März versäumt); ohne Anmeldung ist der 1. Juli 1999 der letzte Tag; eine Errichtung am 1. Juli 1996 erfasst Abs 12 nicht. -/
theorem angaben_a17_1996 :
    angaben17_1996 (kt 1990 1 1) (some (kt 1998 3 1)) (some (kt 1998 3 1)) (kt 2000 1 1) = .erfuellt ∧
    angaben17_1996 (kt 1990 1 1) (some (kt 1998 3 1)) (some (kt 1998 3 2)) (kt 2000 1 1) = .versaeumt ∧
    angaben17_1996 (kt 1990 1 1) (some (kt 1998 3 1)) none (kt 1998 3 1) = .laeuft ∧
    angaben17_1996 (kt 1990 1 1) (some (kt 1998 3 1)) none (kt 1998 3 2) = .versaeumt ∧
    angaben17_1996 (kt 1990 1 1) (some (kt 2000 3 1)) none (kt 1999 7 1) = .laeuft ∧
    angaben17_1996 (kt 1990 1 1) none none (kt 1999 7 1) = .laeuft ∧
    angaben17_1996 (kt 1990 1 1) none none (kt 1999 7 2) = .versaeumt ∧
    angaben17_1996 (kt 1990 1 1) none (some (kt 1999 7 1)) (kt 2000 1 1) = .erfuellt ∧
    angaben17_1996 (kt 1990 1 1) none (some (kt 1999 7 2)) (kt 2000 1 1) = .versaeumt ∧
    angaben17_1996 (kt 1990 1 1) none (some (kt 1999 7 2)) (kt 1999 7 1) = .laeuft ∧
    angaben17_1996 (kt 1990 1 1) (some (kt 1998 3 1)) (some (kt 1998 3 1)) (kt 1998 3 1) = .erfuellt ∧
    angaben17_1996 (kt 1990 1 1) (some (kt 1999 3 1)) none (kt 1999 3 2) = .versaeumt ∧
    angaben17_1996 (kt 1990 1 1) (some (kt 1999 6 30)) none (kt 1999 7 1) = .versaeumt ∧
    angaben17_1996 (kt 1990 1 1) (some (kt 2000 3 1)) none (kt 1999 7 2) = .versaeumt ∧
    angaben17_1996 (kt 1996 7 1) none none (kt 2000 1 1) = .nichtErfasst := by
  decide

/-- **Art 17 Abs 14:** Bestellung ab dem 29. Juni 1996; Ende der ersten Funktionsperiode mit 31. Dezember 2001. -/
theorem gremium_a17_1996 :
    bestellung17_1996 ⟨1996, 6, 28⟩ = .nichtGeregelt ∧ bestellung17_1996 ⟨1996, 6, 29⟩ = .besteht ∧
    periodeBeendet17_1996 ⟨2001, 12, 31⟩ = false ∧ periodeBeendet17_1996 ⟨2002, 1, 1⟩ = true := by
  decide

/-- **Art 31:** Maßnahmen ab dem 13. Dezember 2003; Wirksamkeit einer Verordnung vor 2005 ausgeschlossen. -/
theorem vorab_a31_2003 :
    vorbereitung31_2003 ⟨2003, 12, 12⟩ = .nichtGeregelt ∧ vorbereitung31_2003 ⟨2003, 12, 13⟩ = .besteht ∧
    verordnungWirksam31_2003 ⟨2004, 12, 31⟩ = .ausgeschlossen ∧ verordnungWirksam31_2003 ⟨2005, 1, 1⟩ = .nichtGeregelt := by
  decide

/-! ## Sätze: mit den Modulen zu GmbHG, UGB und AktG -/

/-- **Art 5 Abs 1 bis 3 (1982):** In Kraft ab 1. Jänner 1983; widersprechende Satzungsklauseln fallen weg; ohne Betragsgrenzen sind die Geschäfte der Z 1, 2 und 4 bis 6 ab 1984 zustimmungspflichtig (Z 3 nicht). Für Investitionen ohne Grenze gibt `AktG.AufsichtsratAufgaben.zustimmungspflichtig95` `offen`, die Übergangsregel `besteht`; für die Gewährung von Krediten außerhalb des gewöhnlichen Geschäfts (Z 6) ohne Grenze sind beide `besteht`.
    * @key art5@NOR12160207/abs1
    * @key art5@NOR12160207/abs2
    * @key art5@NOR12160207/abs3 -/
theorem betragsgrenzen_fehlen_a5_1982 :
    GmbHG.Uebergang1982.inKraftA5 (kt 1982 12 31) = .ausgeschlossen ∧
    GmbHG.Uebergang1982.inKraftA5 (kt 1983 1 1) = .besteht ∧
    GmbHG.Uebergang1982.vertragsbestimmungA5 .ja (kt 1983 1 1) = .ausgeschlossen ∧
    GmbHG.Uebergang1982.zustimmungA5 .z1 none (kt 1984 1 1) = .besteht ∧
    GmbHG.Uebergang1982.zustimmungA5 .z2 none (kt 1984 1 1) = .besteht ∧
    GmbHG.Uebergang1982.zustimmungA5 .z4 none (kt 1984 1 1) = .besteht ∧
    GmbHG.Uebergang1982.zustimmungA5 .z5 none (kt 1984 1 1) = .besteht ∧
    GmbHG.Uebergang1982.zustimmungA5 .z6 none (kt 2026 12 25) = .besteht ∧
    GmbHG.Uebergang1982.zustimmungA5 .z3 none (kt 2026 12 25) = .nichtGeregelt ∧
    AufsichtsratAufgaben.zustimmungspflichtig95 ⟨2026, 12, 25⟩ ⟨none, none, none, none, none, none, none⟩
      (.wieGmbH (.investition 1 1)) = some .offen ∧
    AufsichtsratAufgaben.zustimmungspflichtig95 ⟨2026, 12, 25⟩ ⟨none, none, none, none, none, none, none⟩
      (.wieGmbH (.kreditgewaehrung .nein 1)) = some .besteht := by
  decide +kernel

/-- **Art 8 (1994):** Die Rechenregeln stehen in `GmbHG.Uebergang1994` (gleicher Wortlaut): Inkrafttreten 1. März 1994 und 1. Jänner 1995, Verfahren nach dem 28. Februar 1994 mit Tag des Wiederaufnahmebeschlusses, Zwangsausgleich im anhängigen Konkurs, §§ 104 bis 258 AktG ab Geschäftsjahren, die 1994 beginnen, § 31a GGG, Art. VII.
    * @key art8@NOR12160298/abs1
    * @key art8@NOR12160298/abs2
    * @key art8@NOR12160298/abs3/satz1
    * @key art8@NOR12160298/abs3/satz2
    * @key art8@NOR12160298/abs4
    * @key art8@NOR12160298/abs5
    * @key art8@NOR12160298/abs6
    * @key art8@NOR12160298/abs7 -/
theorem rechtsaenderung_a8_1994 :
    GmbHG.Uebergang1994.inKraft8_94 .art5 (kt 1994 2 28) = .ausgeschlossen ∧
    GmbHG.Uebergang1994.inKraft8_94 .art5 (kt 1994 3 1) = .besteht ∧
    GmbHG.Uebergang1994.inKraft8_94 .art1Z6 (kt 1994 12 31) = .ausgeschlossen ∧
    GmbHG.Uebergang1994.verfahren8_94 .wortlaut .art2 (kt 1994 2 1) (some (kt 1994 4 1)) = some .besteht ∧
    GmbHG.Uebergang1994.zwangsausgleich8_94 (kt 1994 2 1) none (kt 1994 5 1) = some .besteht ∧
    GmbHG.Uebergang1994.geschaeftsjahr8_94 (.aktg 188) (kt 1994 1 1) = .besteht ∧
    GmbHG.Uebergang1994.geschaeftsjahr8_94 (.aktg 188) (kt 1993 12 31) = .ausgeschlossen ∧
    GmbHG.Uebergang1994.geschaeftsjahr8_94 (.aktg 208) (kt 1994 1 1) = .nichtGeregelt ∧
    GmbHG.Uebergang1994.ggg31a8_94 true = .besteht ∧
    GmbHG.Uebergang1994.verfahrenArt7_8_94 .wortlaut (kt 1994 3 1) = .besteht := by
  decide

/-- **Art 10 Abs 11 und Art 11 Abs 1 (1990):** Die neuen Vorschriften gelten für Geschäftsjahre, die nach dem 31. Dezember 1991 beginnen; für frühere dürfen sie nur insgesamt angewendet werden (`GmbHG.Uebergang1990`, gleicher Wortlaut).
    * @key art10@NOR12160206/abs11/satz1
    * @key art11/abs1/satz1 -/
theorem geschaeftsjahre_a10_1990 :
    GmbHG.Uebergang1990.geschaeftsjahr11_90 (kt 1992 1 1) = .besteht ∧
    GmbHG.Uebergang1990.geschaeftsjahr11_90 (kt 1991 12 31) = .nichtGeregelt ∧
    GmbHG.Uebergang1990.frueher11_10_90 (kt 1991 1 1) .ja = .besteht ∧
    GmbHG.Uebergang1990.frueher11_10_90 (kt 1991 1 1) .nein = .ausgeschlossen := by
  decide

/-- **Art 23 Abs 5 und 11 (1991):** Abschluss der alten Blätter nach vollständiger Übertragung, Einsicht weiterhin (Abs 5 wie `GmbHG.Uebergang1991`); die Bestimmungen des Abs 11 ab der Übertragung des Rechtsträgers, auch § 120 Abs 2 und 3 JN und Art. 6 Nr. 7 Abs 2, die nur der AktG-Text so nennt.
    * @key art23/abs5/satz1
    * @key art23/abs5/satz2
    * @key art23/abs11/satz1 -/
theorem firmenbuch_a23_1991 :
    GmbHG.Uebergang1991.abschlussvermerk23_91 true = .besteht ∧
    GmbHG.Uebergang1991.abschlussvermerk23_91 false = .nichtGeregelt ∧
    GmbHG.Uebergang1991.einsicht23_91 .handelsregister = .besteht ∧
    GmbHG.Uebergang1991.anwendung23_91 .wortlaut .aktgGenannt (some (kt 1993 1 1)) (kt 1993 1 1) = .besteht ∧
    GmbHG.Uebergang1991.anwendung23_91 .wortlaut .aktgGenannt (some (kt 1993 1 1)) (kt 1992 12 31) = .nichtGeregelt ∧
    anwendung23_91AktG .wortlaut (.wieGmbHG .aktgGenannt) (some (kt 1993 1 1)) (kt 1993 1 1) = .besteht ∧
    anwendung23_91AktG .wortlaut (.jn120 1) (some (kt 1993 1 1)) (kt 1993 1 1) = .nichtGeregelt ∧
    anwendung23_91AktG .wortlaut (.jn120 2) (some (kt 1993 1 1)) (kt 1993 1 1) = .besteht ∧
    anwendung23_91AktG .wortlaut (.jn120 3) (some (kt 1993 1 1)) (kt 1993 1 1) = .besteht ∧
    anwendung23_91AktG .wortlaut (.jn120 4) (some (kt 1993 1 1)) (kt 1993 1 1) = .nichtGeregelt ∧
    anwendung23_91AktG .wortlaut (.jn120 2) (some (kt 1993 1 1)) (kt 1992 12 31) = .nichtGeregelt ∧
    anwendung23_91AktG .erstAbUebertragung (.jn120 2) (some (kt 1993 1 1)) (kt 1992 12 31) = .ausgeschlossen ∧
    anwendung23_91AktG .wortlaut (.art6Nr7 2) (some (kt 1993 1 1)) (kt 1993 1 1) = .besteht ∧
    anwendung23_91AktG .wortlaut (.art6Nr7 1) (some (kt 1993 1 1)) (kt 1993 1 1) = .nichtGeregelt := by
  decide

/-- **Art 96 Z 1 und 4 (2001):** In Kraft ab 1. Jänner 2002; § 258 Abs 1 AktG (Art 36 Z 2) auf Handlungen nach dem 31. Dezember 2001 (`GmbHG.Uebergang2001`, gleicher Wortlaut).
    * @key art96/z1/satz1
    * @key art96/z4/satz1 -/
theorem handlungen_a96_2001 :
    GmbHG.Uebergang2001.inKraftA96 (kt 2001 12 31) = .ausgeschlossen ∧
    GmbHG.Uebergang2001.inKraftA96 (kt 2002 1 1) = .besteht ∧
    GmbHG.Uebergang2001.anzuwendenA96 ⟨36, some 2⟩ (kt 2002 1 1) = .besteht ∧
    GmbHG.Uebergang2001.anzuwendenA96 ⟨36, some 2⟩ (kt 2001 12 31) = .offen ∧
    GmbHG.Uebergang2001.anzuwendenA96 ⟨36, some 3⟩ (kt 2002 1 1) = .nichtGeregelt := by
  decide

end AustrianLawLean.AktG.UebergangNovellen
