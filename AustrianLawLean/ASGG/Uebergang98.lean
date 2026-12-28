import AustrianLawLean.ASGG.Berufungsurteil91
import AustrianLawLean.ASGG.Gerichtsstand5
import AustrianLawLean.ASGG.Klagewirkung71
import AustrianLawLean.ASGG.KostenVerfahren58
import AustrianLawLean.ASGG.Lohnzinsen49a
import AustrianLawLean.ASGG.Senat10
import AustrianLawLean.ASGG.Sozialkosten77
import AustrianLawLean.ASGG.Sozialurteil89
import AustrianLawLean.ASGG.Sozialverfahren75
import AustrianLawLean.ASGG.Urteilswirkung61
import AustrianLawLean.ASGG.Vereinbarungen9
import AustrianLawLean.ASGG.Wohnsitzausland7
import AustrianLawLean.ASGG.Zustaendigkeitsmangel37
import AustrianLawLean.DHG.Arbeitsgericht

/-!
# Gilt die neue Fassung? Übergangsrecht des ASGG (§§ 98 bis 104, Übergangsartikel, Anlage 1)

Das ASGG wurde oft geändert. Ob für Ihren Fall die neue oder die alte Fassung gilt, hängt vom Tag eines Ereignisses ab: meist vom Tag,
an dem die Klage eingebracht wurde, manchmal vom Tag einer Entscheidung, eines Vertrags oder einer Geburt.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 94 (`NOR12011360`), § 95 (`NOR12011361`),
§ 96 (`NOR12011362`), § 97 (`NOR12011766`), § 98 (`NOR40279873`), § 99 (`NOR12011354`), § 100 (`NOR12011355`), § 101 (`NOR12014416`),
§ 102 (`NOR12014417`), § 103 (`NOR12011358`), § 104 (`NOR12011359`), Anl. 1 (`NOR40105088`), Art. 3 § 2 (`NOR12160081`), Art. 7
(`NOR40073573`), Art. 10 § 2 (`NOR12160088`), Art. 11 (`NOR40030110`), Art. 32 (`NOR12160098`), Art. 41 (`NOR12160050`), Art. 96 (`NOR40021329`).

Zitate:
* **§ 98 Abs 25 ASGG** (`NOR40279873`): „§ 38 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, ist auf Verfahren anzuwenden, in denen die Klage nach dem 30. Juni 2011 angebracht wird.“
* **§ 98 Abs 31 ASGG** (`NOR40279873`): „§ 89 Abs. 4 und 5 sind auf Verfahren anzuwenden, in denen die Klage nach dem 30. April 2022 eingebracht wird.“
* **§ 98 Abs 32 ASGG** (`NOR40279873`): „ist auf Verfahren anzuwenden, in denen die Klage nach dem 31. Juli 2023 eingebracht wird.“
* **§ 100 ASGG** (`NOR12011355`): „erhalten die Verweisungen ihren Inhalt aus den entsprechenden Bestimmungen dieses Bundesgesetzes.“
* **Anl. 1 ASGG** (`NOR40105088`): „Bedienstete des Bundes, der Länder, der Gemeinden und der Gemeindeverbände, soweit sie nicht einer Kammer für Arbeiter und Angestellte zugehören.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (`ris.py judikatur`, „ASGG §98“ Justiz; „ASGG §94“, „§95“, „§97“, „§99“, „§102“, „§103“, „§104“ je 0 Treffer
in `tools/rechtsprechung.py`); VwGH und VfGH nicht abgefragt.

* **RS0134885** (`ECLI:AT:OGH0002:2024:RS0134885`, 10ObS82/23s): »Die Sozialgerichte haben § 89 Abs 4 ASGG idF der ZVN 2022 auch in Verfahren, in denen die Klage vor dem 1. Mai 2022 eingebracht wurde und das Urteil nach diesem Zeitpunkt liegt, anzuwenden.« Die Tabelle gibt den Wortlaut des § 98 Abs 31 wieder (Klage); das Höchstgericht weicht davon ab, siehe die Spannung in `ASGG.Sozialurteil89` und `asgg_rueckersatz_uebergang_widerspruch`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 98 Abs 11 stellt das Inkrafttreten der Z 6 und 7 des § 50 Abs 1 mit 1. Jänner 2003 unter den Vorbehalt einer Verordnung nach § 46 Abs 1 letzter Satz BMVG. Nach diesem Satz (Fassung 2002 wie heute, `NOR40094128`) kann eine Verordnung die Einbeziehung nur vorverlegen; ab 2003 gilt die neue Fassung also jedenfalls. Ob eine Verordnung ergangen ist, wurde nicht festgestellt (Titelsuche im RIS ohne Treffer), für frühere Tage ist die Antwort daher `offen`.
* § 98 Abs 33 stellt auf den Tag nach der Kundmachung ab; der Tag 23. Dezember 2023 ist aus `ASGG.Sozialklage67` übernommen.

## Befunde

* **Befund:** Meist zählt die Klage, nicht das Urteil (`asgg_uebergang_klage`).
* **Befund:** Die verglichenen Stichtage anderer Module (§§ 4, 5e, 7, 9, 11a, 38, 49a, 50, 59, 61, 72, 75, 76, 77, 83, 90, 91 und die Euro-Beträge) sind die der Tabelle (`asgg_stichtage_stimmen`); beim Rückersatz folgt das Modell des § 89 Abs 4 dem Höchstgericht statt dem Wortlaut (`asgg_rueckersatz_uebergang_widerspruch`).
* **Alte Verweisungen auf die Arbeitsgerichte gelten weiter (`asgg_verweisungen100`).** So nennt § 4 Abs 4 UrlG das Arbeitsgericht; heute ist es das Arbeits- und Sozialgericht.

## Annahmen

* Ob die neue Fassung gilt, heißt: das Ereignis, an das die Übergangsregel anknüpft, ist am oder nach dem Stichtag. ‚Nach dem 30. Juni‘ ist gleich ‚ab 1. Juli‘.
* Die Tabelle nennt nur Bestimmungen des ASGG; die Übergangsartikel der Sammelgesetze regeln daneben viele andere Gesetze.
* Welches Ereignis in Ihrem Fall gilt, sagt die Spalte ‚Anknüpfung‘; das Datum dazu gibt der Aufrufer.

## Nicht modelliert

* @nicht-modelliert 10000813/p94/t1: Änderung anderer Gesetze; verbraucht.
* @nicht-modelliert 10000813/p95/t1: Änderung anderer Gesetze; verbraucht.
* @nicht-modelliert 10000813/p96/t1: Änderung anderer Gesetze; verbraucht.
* @nicht-modelliert 10000813/p97/t1: Änderung anderer Gesetze; verbraucht.
* @nicht-modelliert 10000813/p98/abs4/satz2: Überleitung anhängiger Verfahren zum 1. Jänner 1995: verbraucht.
* @nicht-modelliert 10000813/p98/abs2/satz2: Bis zum Inkrafttreten von § 5 Z 2 lit b Bundessozialämtergesetz nehmen die regionalen Geschäftsstellen des AMS die Aufgaben der Bundesämter für Soziales wahr: Zuständigkeit für die Zeit davor.
* @nicht-modelliert 10000813/p98/abs26/satz4: Zahlungen des Jahres 2012 nach der früheren Fassung: verbraucht.
* @nicht-modelliert 10000813/p98/abs27/satz1: Einleitung und Außerkrafttreten von Teilen des IV. Abschnitts mit 30. September 2012: verbraucht.
* @nicht-modelliert 10000813/p98/abs27/s1/satz1: Einleitung und Außerkrafttreten von Teilen des IV. Abschnitts mit 30. September 2012: verbraucht.
* @nicht-modelliert 10000813/p98/abs27/s1/satz2: Einleitung und Außerkrafttreten von Teilen des IV. Abschnitts mit 30. September 2012: verbraucht.
* @nicht-modelliert 10000813/p98/abs27/s1/satz3: Einleitung und Außerkrafttreten von Teilen des IV. Abschnitts mit 30. September 2012: verbraucht.
* @nicht-modelliert 10000813/p98/abs28/satz1: Einleitung und Verweis auf das Zahlungsverzugsgesetz; der Stichtag steht in der Tabelle.
* @nicht-modelliert 10000813/p98/abs28/satz3: Einleitung und Verweis auf das Zahlungsverzugsgesetz; der Stichtag steht in der Tabelle.
* @nicht-modelliert 10000813/p98/abs31/satz3: Außerkrafttreten des § 13 Abs 3 mit 30. April 2022: verbraucht.
* @nicht-modelliert 10000813/p99/t1/satz1: Aufhebung älterer Vorschriften: verbraucht.
* @nicht-modelliert 10000813/p99/z1: Aufhebung älterer Vorschriften: verbraucht.
* @nicht-modelliert 10000813/p99/z2/satz1: Aufhebung älterer Vorschriften: verbraucht.
* @nicht-modelliert 10000813/p99/z2/lita: Aufhebung älterer Vorschriften: verbraucht.
* @nicht-modelliert 10000813/p99/z2/litb: Aufhebung älterer Vorschriften: verbraucht.
* @nicht-modelliert 10000813/p99/z2/litc: Aufhebung älterer Vorschriften: verbraucht.
* @nicht-modelliert 10000813/p99/z2/litd: Aufhebung älterer Vorschriften: verbraucht.
* @nicht-modelliert 10000813/p99/z2/lite: Aufhebung älterer Vorschriften: verbraucht.
* @nicht-modelliert 10000813/p99/z2/litf: Aufhebung älterer Vorschriften: verbraucht.
* @nicht-modelliert 10000813/p99/z2/litg: Aufhebung älterer Vorschriften: verbraucht.
* @nicht-modelliert 10000813/p99/z3: Aufhebung älterer Vorschriften: verbraucht.
* @nicht-modelliert 10000813/p99/z4: Aufhebung älterer Vorschriften: verbraucht.
* @nicht-modelliert 10000813/p99/z5: Aufhebung älterer Vorschriften: verbraucht.
* @nicht-modelliert 10000813/p99/z6: Aufhebung älterer Vorschriften: verbraucht.
* @nicht-modelliert 10000813/p101/abs1/satz1: Übergang der 1987 anhängigen Sachen: verbraucht.
* @nicht-modelliert 10000813/p101/abs1/z1: Übergang der 1987 anhängigen Sachen: verbraucht.
* @nicht-modelliert 10000813/p101/abs1/z2: Übergang der 1987 anhängigen Sachen: verbraucht.
* @nicht-modelliert 10000813/p101/abs1/z3: Übergang der 1987 anhängigen Sachen: verbraucht.
* @nicht-modelliert 10000813/p101/abs1/z4: Übergang der 1987 anhängigen Sachen: verbraucht.
* @nicht-modelliert 10000813/p101/abs2: Übergang der 1987 anhängigen Sachen: verbraucht.
* @nicht-modelliert 10000813/p101/abs3: Übergang der 1987 anhängigen Sachen: verbraucht.
* @nicht-modelliert 10000813/p101/abs4: Übergang der 1987 anhängigen Sachen: verbraucht.
* @nicht-modelliert 10000813/p102/abs1/satz1: Beisitzer bis zur ersten Wahl 1987: verbraucht.
* @nicht-modelliert 10000813/p102/abs1/z1: Beisitzer bis zur ersten Wahl 1987: verbraucht.
* @nicht-modelliert 10000813/p102/abs1/z2: Beisitzer bis zur ersten Wahl 1987: verbraucht.
* @nicht-modelliert 10000813/p102/abs2: Beisitzer bis zur ersten Wahl 1987: verbraucht.
* @nicht-modelliert 10000813/p102/abs3: Beisitzer bis zur ersten Wahl 1987: verbraucht.
* @nicht-modelliert 10000813/p102/abs4: Beisitzer bis zur ersten Wahl 1987: verbraucht.
* @nicht-modelliert 10000813/p103/t1/satz1: Vorbereitende Maßnahmen: verbraucht.
* @nicht-modelliert 10000813/p103/t1/satz2: Vorbereitende Maßnahmen: verbraucht.
* @nicht-modelliert 10000813/p104/t1/satz1: Vollziehungsklausel.
* @nicht-modelliert 10000813/p104/z1: Vollziehungsklausel.
* @nicht-modelliert 10000813/p104/z2: Vollziehungsklausel.
* @nicht-modelliert 10000813/p104/z3: Vollziehungsklausel.
* @nicht-modelliert 10000813/p104/z4: Vollziehungsklausel.
* @nicht-modelliert 10000813/p104/z5: Vollziehungsklausel.
* @nicht-modelliert 10000813/p104/z6: Vollziehungsklausel.
* @nicht-modelliert 10000813/p104/z7: Vollziehungsklausel.
* @nicht-modelliert 10000813/p104/z8: Vollziehungsklausel.
* @nicht-modelliert 10000813/p104/z9: Vollziehungsklausel.
* @nicht-modelliert 10000813/art8/t1: Umsetzungshinweis auf Unionsrecht.
* @nicht-modelliert 10000813/art9/t1: Umsetzungshinweis auf Unionsrecht.
* @nicht-modelliert 10000813/art10/t1/satz1: Organisationsbestimmung eines Sammelgesetzes.
* @nicht-modelliert 10000813/art10/t1/satz2: Organisationsbestimmung eines Sammelgesetzes.
* @nicht-modelliert 10000813/art10p4/t1: Regelt die Zahlungen 1994 nach § 93 Abs 2 ASGG: verbraucht.
* @nicht-modelliert 10000813/art40/t1/satz1: Organisationsbestimmung eines Sammelgesetzes.
* @nicht-modelliert 10000813/art40/t1/satz2: Organisationsbestimmung eines Sammelgesetzes.
* @nicht-modelliert 10000813/art7/abs4: Vollziehungsklausel.
* @nicht-modelliert 10000813/art11/abs2/satz2: Anmerkung des RIS.
* @nicht-modelliert 10000813/art11/abs8/satz2: Anmerkung des RIS.
* @nicht-modelliert 10000813/art32/t1/satz1: Anmerkung des RIS.
* @nicht-modelliert 10000813/art32/z4/satz2: Anmerkung des RIS.
* @nicht-modelliert 10000813/art32/z8/satz2: Anmerkung des RIS.
* @nicht-modelliert 10000813/art32/z13/satz2: Zweiter Satzteil der Z 13: der Stichtag steht in der Tabelle.
* @nicht-modelliert 10000813/art32/z15/satz2: Anmerkung des RIS.
* @nicht-modelliert 10000813/art96/z1/satz2: Anmerkung des RIS.
* @nicht-modelliert 10000813/art96/z7/satz2: Anmerkung des RIS.
* @nicht-modelliert 10000813/art10p2/t1/satz1: Einleitungssatz.
* @nicht-modelliert 10000813/art10p2/z17: Übergangsregel zu anderen Gesetzen.
* @nicht-modelliert 10000813/art10p2/z18: Übergangsregel zu anderen Gesetzen.
* @nicht-modelliert 10000813/art10p2/z19: Übergangsregel zu anderen Gesetzen.
* @nicht-modelliert 10000813/art10p2/z20: Übergangsregel zu anderen Gesetzen.
* @nicht-modelliert 10000813/art10p2/z21: Übergangsregel zu anderen Gesetzen.
* @nicht-modelliert 10000813/art41/z2: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z3: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z4/satz1: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z4/satz2: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z6: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z7/satz1: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z7/lita: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z7/litb: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z7/litc: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z7/litd: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z7/lite: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z8: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z9: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z10: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z11: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z12: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z13: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z14: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z15/satz1: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z15/lita: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z15/litb: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z15/litc: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z17: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.
* @nicht-modelliert 10000813/art41/z19: Übergangsregel des Sammelgesetzes 1989 zu anderen Gesetzen oder historischen Zahlungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 98, 100 ASGG, Übergangsartikel (Art 3, 7, 10, 11, 32, 41, 96), Anl. 1 | `asgg_uebergang_klage`, `asgg_tabelle`, `asgg_stichtage_stimmen`, `asgg_stichtage_verfahren_stimmen`, `asgg_rueckersatz_uebergang_widerspruch`, `asgg_verweisungen100`, `asgg_anlage1_gruppen`

namespace AustrianLawLean.ASGG.Uebergang98

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Woran die Übergangsregel anknüpft. -/
inductive Anknuepfung where
  /-- Die Bestimmung tritt an diesem Tag in Kraft; eine eigene Anknüpfung nennt der Text nicht. -/
  | inkrafttreten
  | klageEingebracht | entscheidungErsterInstanz | entscheidungZweiterInstanz | entscheidungOgh
  /-- Das Urteil des Rechtsmittelgerichts (auch des OGH). -/
  | urteilRechtsmittelgericht
  | entscheidungVerkuendet | tagsatzungOderNichtoeffentlicheSitzung
  | forderungEntstanden | vereinbarungGeschlossen | schiedsverfahrenEingeleitet | sachverhalt | geburt
  /-- Der Bescheid oder die Säumnisklage (§ 67 Abs 1 Z 2). -/
  | bescheidOderSaeumnisklage
  | tagsatzung | beratung | verhandlungsschluss | klageZuruecknahme | ladung | beitritt | gerichtsentscheidung
  | verjaehrungBegonnen | vertretungshandlung | taetigkeitBeendet | abrechnung
  /-- Gilt auch für ältere Fälle. -/
  | auchAltfaelle
  deriving DecidableEq, Repr

/-- Die Übergangsregeln, je Zeile eine Regel. Die Namen nennen die Stelle. -/
inductive Regel where
  | abs1 | abs2 | abs3 | abs4 | abs5 | abs6 | abs7 | abs8 | abs9 | abs10 | abs11 | abs12 | abs13 | abs14 | abs15 | abs16 | abs17 | abs18
  | abs19 | abs20 | abs21 | abs22 | abs23 | abs24 | abs25s1 | abs25s2 | abs25p38 | abs25p90 | abs26 | abs27 | abs27z65 | abs28 | abs29
  | abs30 | abs31 | abs31p89 | abs32 | abs33 | abs34
  | art3 | art7Schiedsverfahren | art7Vereinbarung
  | art10z1 | art10z2 | art10z3 | art10z4 | art10z5 | art10z6 | art10z7 | art10z8 | art10z9 | art10z10 | art10z11 | art10z12 | art10z13
  | art10z14 | art10z15 | art10z16
  | art11abs1 | art11abs2 | art11abs6 | art11abs7 | art11abs8
  | art32z4 | art32z8 | art32z12 | art32z13 | art32z14 | art32z15
  | art41z1 | art41z5 | art41z16 | art41z18
  | art96z1 | art96z5 | art96z6 | art96z7
  deriving DecidableEq, Repr

/-- Die betroffenen Bestimmungen, der Stichtag und die Anknüpfung je Regel.
    * @key 10000813/p98/abs1
    * @key 10000813/p98/abs2/satz1
    * @key 10000813/p98/abs3
    * @key 10000813/p98/abs4/satz1
    * @key 10000813/p98/abs5
    * @key 10000813/p98/abs6
    * @key 10000813/p98/abs7
    * @key 10000813/p98/abs8
    * @key 10000813/p98/abs9
    * @key 10000813/p98/abs10/satz1
    * @key 10000813/p98/abs10/satz2
    * @key 10000813/p98/abs11
    * @key 10000813/p98/abs12
    * @key 10000813/p98/abs13
    * @key 10000813/p98/abs14
    * @key 10000813/p98/abs15
    * @key 10000813/p98/abs16
    * @key 10000813/p98/abs17
    * @key 10000813/p98/abs18
    * @key 10000813/p98/abs19
    * @key 10000813/p98/abs20
    * @key 10000813/p98/abs21
    * @key 10000813/p98/abs22
    * @key 10000813/p98/abs23
    * @key 10000813/p98/abs24
    * @key 10000813/p98/abs25/satz1
    * @key 10000813/p98/abs25/satz2
    * @key 10000813/p98/abs25/satz3
    * @key 10000813/p98/abs25/satz4
    * @key 10000813/p98/abs26/satz1
    * @key 10000813/p98/abs26/satz2
    * @key 10000813/p98/abs26/satz3
    * @key 10000813/p98/abs27/z1
    * @key 10000813/p98/abs27/z2
    * @key 10000813/p98/abs28/satz2
    * @key 10000813/p98/abs29
    * @key 10000813/p98/abs30
    * @key 10000813/p98/abs31/satz1
    * @key 10000813/p98/abs31/satz2
    * @key 10000813/p98/abs32
    * @key 10000813/p98/abs33/satz1
    * @key 10000813/p98/abs33/satz2
    * @key 10000813/p98/abs34
    * @key 10000813/art3p2/t1
    * @key 10000813/art7/abs1
    * @key 10000813/art7/abs2
    * @key 10000813/art7/abs3
    * @key 10000813/art10p2/z1
    * @key 10000813/art10p2/z2
    * @key 10000813/art10p2/z3
    * @key 10000813/art10p2/z4
    * @key 10000813/art10p2/z5
    * @key 10000813/art10p2/z6
    * @key 10000813/art10p2/z7
    * @key 10000813/art10p2/z8
    * @key 10000813/art10p2/z9
    * @key 10000813/art10p2/z10
    * @key 10000813/art10p2/z11
    * @key 10000813/art10p2/z12
    * @key 10000813/art10p2/z13
    * @key 10000813/art10p2/z14
    * @key 10000813/art10p2/z15
    * @key 10000813/art10p2/z16
    * @key 10000813/art11/abs1
    * @key 10000813/art11/abs2/satz1
    * @key 10000813/art11/abs6
    * @key 10000813/art11/abs7
    * @key 10000813/art11/abs8/satz1
    * @key 10000813/art32/z4/satz1
    * @key 10000813/art32/z8/satz1
    * @key 10000813/art32/z12
    * @key 10000813/art32/z13/satz1
    * @key 10000813/art32/z14
    * @key 10000813/art32/z15/satz1
    * @key 10000813/art41/z1
    * @key 10000813/art41/z5
    * @key 10000813/art41/z16
    * @key 10000813/art41/z18
    * @key 10000813/art96/z1/satz1
    * @key 10000813/art96/z5
    * @key 10000813/art96/z6
    * @key 10000813/art96/z7/satz1 -/
def eintrag : Regel → String × Datum × Anknuepfung
  | .abs1 => ("ASGG", ⟨1987, 1, 1⟩, .inkrafttreten)
  | .abs2 => ("§ 40 Abs 1 Z 4, § 66", ⟨1994, 7, 1⟩, .inkrafttreten)
  | .abs3 => ("§ 4 Abs 1 Z 3, § 50 Abs 1 Z 5a", ⟨1996, 5, 1⟩, .inkrafttreten)
  | .abs4 => ("§ 7 Abs 4", ⟨1995, 1, 1⟩, .inkrafttreten)
  | .abs5 => ("§ 93 Abs 2", ⟨1999, 1, 1⟩, .inkrafttreten)
  | .abs6 => ("§ 5b, § 50 Abs 2", ⟨1996, 9, 22⟩, .inkrafttreten)
  | .abs7 => ("§ 65 Abs 1 Z 8", ⟨1997, 7, 1⟩, .inkrafttreten)
  | .abs8 => ("§ 4 Abs 1 Z 1 lit e, § 65 Abs 1 Z 8", ⟨2000, 1, 1⟩, .sachverhalt)
  | .abs9 => ("§ 40 Abs 1 Z 4, § 66 Abs 1", ⟨2001, 8, 1⟩, .inkrafttreten)
  | .abs10 => ("§ 65 Abs 1 Z 8", ⟨2002, 1, 1⟩, .geburt)
  | .abs11 => ("§ 50 Abs 1 Z 6 und 7", ⟨2003, 1, 1⟩, .inkrafttreten)
  | .abs12 => ("§ 49a", ⟨2002, 8, 1⟩, .inkrafttreten)
  | .abs13 => ("§ 93 Abs 2", ⟨2003, 1, 1⟩, .inkrafttreten)
  | .abs14 => ("§ 5c, § 50 Abs 2", ⟨2004, 10, 8⟩, .inkrafttreten)
  | .abs15 => ("§ 4 Abs 1, § 50 Abs 1", ⟨2006, 1, 1⟩, .inkrafttreten)
  | .abs16 => ("§ 5d, § 50 Abs 2", ⟨2006, 8, 18⟩, .inkrafttreten)
  | .abs17 => ("§ 93 Abs 2", ⟨2006, 7, 1⟩, .inkrafttreten)
  | .abs18 => ("§ 5d Abs 2 Z 2, § 5e, § 50 Abs 2", ⟨2007, 12, 15⟩, .inkrafttreten)
  | .abs19 => ("§ 4 Abs 1 Z 3", ⟨2008, 1, 1⟩, .inkrafttreten)
  | .abs20 => ("§ 40 Abs 1 Z 4, § 65 Abs 1 Z 7, § 66", ⟨2008, 7, 1⟩, .inkrafttreten)
  | .abs21 => ("§ 20, § 81, Anl 1", ⟨2009, 4, 1⟩, .inkrafttreten)
  | .abs22 => ("§ 81", ⟨2009, 8, 1⟩, .inkrafttreten)
  | .abs23 => ("§ 72 Z 3", ⟨2010, 1, 1⟩, .inkrafttreten)
  | .abs24 => ("§ 7 Abs 4", ⟨2010, 8, 1⟩, .inkrafttreten)
  | .abs25s1 => ("§§ 12, 75", ⟨2011, 7, 1⟩, .inkrafttreten)
  | .abs25s2 => ("§ 39", ⟨2011, 5, 1⟩, .inkrafttreten)
  | .abs25p38 => ("§ 38", ⟨2011, 7, 1⟩, .klageEingebracht)
  | .abs25p90 => ("§ 90", ⟨2011, 7, 1⟩, .entscheidungErsterInstanz)
  | .abs26 => ("§ 93 Abs 2", ⟨2012, 1, 1⟩, .abrechnung)
  | .abs27 => ("§§ 19 Abs 1 und 5, 21 Abs 4, 59 Abs 2", ⟨2012, 10, 1⟩, .inkrafttreten)
  | .abs27z65 => ("§ 65 Abs 1 Z 4", ⟨2014, 1, 1⟩, .inkrafttreten)
  | .abs28 => ("§ 49a", ⟨2013, 3, 16⟩, .forderungEntstanden)
  | .abs29 => ("§ 67 Abs 1", ⟨2014, 1, 1⟩, .inkrafttreten)
  | .abs30 => ("§ 50 Abs 1 Z 9", ⟨2017, 1, 1⟩, .inkrafttreten)
  | .abs31 => ("§§ 65 Abs 1 Z 8, 83", ⟨2022, 5, 1⟩, .inkrafttreten)
  | .abs31p89 => ("§ 89 Abs 4 und 5", ⟨2022, 5, 1⟩, .klageEingebracht)
  | .abs32 => ("§ 5e", ⟨2023, 8, 1⟩, .klageEingebracht)
  | .abs33 => ("§ 65 Abs 1 Z 1 und 2, § 76 Abs 4", ⟨2023, 12, 23⟩, .bescheidOderSaeumnisklage)
  | .abs34 => ("§ 7 Abs 2 Z 4", ⟨2027, 1, 1⟩, .inkrafttreten)
  | .art3 => ("BGBl Nr 28/1993", ⟨1993, 1, 1⟩, .klageEingebracht)
  | .art7Schiedsverfahren => ("BGBl I Nr 7/2006, Schiedsverfahren", ⟨2006, 7, 1⟩, .schiedsverfahrenEingeleitet)
  | .art7Vereinbarung => ("BGBl I Nr 7/2006, Schiedsvereinbarungen", ⟨2006, 7, 1⟩, .vereinbarungGeschlossen)
  | .art10z1 => ("§§ 5a, 7, 39 Abs 5, 40 Abs 2, 44 Abs 2, 72, 75 Abs 1", ⟨1995, 1, 1⟩, .klageEingebracht)
  | .art10z2 => ("§ 11 Abs 4", ⟨1995, 1, 1⟩, .gerichtsentscheidung)
  | .art10z3 => ("§§ 11a, 35", ⟨1995, 1, 1⟩, .entscheidungErsterInstanz)
  | .art10z4 => ("§§ 11b, 37 Abs 1", ⟨1995, 1, 1⟩, .tagsatzung)
  | .art10z5 => ("§ 13", ⟨1995, 1, 1⟩, .beratung)
  | .art10z6 => ("§ 32", ⟨1995, 1, 1⟩, .tagsatzungOderNichtoeffentlicheSitzung)
  | .art10z7 => ("§§ 44 Abs 1, 45 bis 47", ⟨1995, 1, 1⟩, .entscheidungZweiterInstanz)
  | .art10z8 => ("§ 49a", ⟨1995, 1, 1⟩, .forderungEntstanden)
  | .art10z9 => ("§§ 54, 61", ⟨1995, 1, 1⟩, .verhandlungsschluss)
  | .art10z10 => ("§ 62", ⟨1995, 1, 1⟩, .beitritt)
  | .art10z11 => ("§ 71", ⟨1995, 1, 1⟩, .gerichtsentscheidung)
  | .art10z12 => ("§ 72", ⟨1995, 1, 1⟩, .klageZuruecknahme)
  | .art10z13 => ("§ 79", ⟨1995, 1, 1⟩, .ladung)
  | .art10z14 => ("§ 89", ⟨1995, 1, 1⟩, .auchAltfaelle)
  | .art10z15 => ("§ 90", ⟨1995, 1, 1⟩, .urteilRechtsmittelgericht)
  | .art10z16 => ("§ 91 Abs 4", ⟨1995, 1, 1⟩, .verjaehrungBegonnen)
  | .art11abs1 => ("BGBl I Nr 76/2002", ⟨2003, 1, 1⟩, .inkrafttreten)
  | .art11abs2 => ("§§ 11a, 59, 62, 85", ⟨2003, 1, 1⟩, .klageEingebracht)
  | .art11abs6 => ("§§ 44 Abs 1, 45 bis 47", ⟨2003, 1, 1⟩, .entscheidungZweiterInstanz)
  | .art11abs7 => ("§ 9 Abs 2", ⟨2003, 1, 1⟩, .vereinbarungGeschlossen)
  | .art11abs8 => ("§ 75 Abs 1", ⟨2003, 1, 1⟩, .entscheidungErsterInstanz)
  | .art32z4 => ("§ 49a", ⟨1998, 1, 1⟩, .forderungEntstanden)
  | .art32z8 => ("§§ 9, 38, 44 (§ 44 Abs 1 nur, soweit er nicht § 508 ZPO betrifft)", ⟨1998, 1, 1⟩, .klageEingebracht)
  | .art32z12 => ("§ 75", ⟨1998, 1, 1⟩, .entscheidungVerkuendet)
  | .art32z13 => ("§ 11a", ⟨1998, 1, 1⟩, .entscheidungErsterInstanz)
  | .art32z14 => ("§§ 44 Abs 1 (soweit er § 508 ZPO betrifft), 45 bis 47", ⟨1998, 1, 1⟩, .entscheidungZweiterInstanz)
  | .art32z15 => ("§ 48", ⟨1998, 1, 1⟩, .entscheidungOgh)
  | .art41z1 => ("BGBl Nr 343/1989", ⟨1989, 8, 1⟩, .inkrafttreten)
  | .art41z5 => ("§§ 45 bis 47", ⟨1990, 1, 1⟩, .entscheidungZweiterInstanz)
  | .art41z16 => ("§§ 32, 42", ⟨1989, 8, 1⟩, .taetigkeitBeendet)
  | .art41z18 => ("§ 77", ⟨1989, 8, 1⟩, .vertretungshandlung)
  | .art96z1 => ("BGBl I Nr 98/2001", ⟨2002, 1, 1⟩, .inkrafttreten)
  | .art96z5 => ("§§ 42 Abs 1 Z 1, 44 Abs 2", ⟨2002, 1, 1⟩, .entscheidungErsterInstanz)
  | .art96z6 => ("§ 46 Abs 3 Z 1", ⟨2002, 1, 1⟩, .entscheidungZweiterInstanz)
  | .art96z7 => ("§ 77 Abs 2", ⟨2002, 1, 1⟩, .vertretungshandlung)

/-- Gilt für ein Ereignis am Tag `ereignis` die neue Fassung dieser Regel? Das Ereignis ist das der Anknüpfung (`eintrag r`);
    bei ‚auch Altfälle‘ immer. Bei § 98 Abs 11 (Z 6 und 7 des § 50) könnte eine Verordnung nach dem BMVG den Tag vorverlegt haben:
    davor `offen`. -/
def giltNeueFassung (r : Regel) (ereignis : Datum) : Wertung :=
  let e := eintrag r
  if r = .abs11 && Datum.lt ereignis e.2.1 then .offen
  else Wertung.ofBool (e.2.2 = .auchAltfaelle || !Datum.lt ereignis e.2.1)

/-! ## § 100: Verweisungen -/

/-- Wohin eine andere Vorschrift verweist. -/
inductive Verweisung where
  | arbeitsgerichte
  | schiedsgerichteDerSozialversicherung
  | arbeitsgerichtsgesetz
  | leistungsstreitverfahrenSozialversicherungsgesetze
  /-- Etwa die Gewerbegerichte (§ 41 AngG); § 100 nennt sie nicht. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 100: Erhält die Verweisung ihren Inhalt aus den entsprechenden Bestimmungen des ASGG? Ja für die vier genannten.
    * @key 10000813/p100/t1 -/
def verweisungAusAsgg : Verweisung → Ausgang
  | .sonstige => .nichtGeregelt
  | _ => .besteht

/-! ## Anlage 1: Berufsgruppen der fachkundigen Laienrichter in Sozialrechtssachen -/

/-- Die zehn Zeilen der Anlage 1 (Hauptgruppen 1 bis 9, Gruppe 8 mit zwei Untergruppen). -/
inductive Berufsgruppe where
  | unternehmer1 | freiberuflich2 | landForstwirtschaft3 | gebietskoerperschaft4
  | arbeiter5 | angestellte6 | verkehr7 | gutsangestellte8a | landarbeiter8b | oeffentlich9
  deriving DecidableEq, Repr

/-- Ist die Gruppe eine Arbeitgebergruppe (1 bis 4)?
    * @key 10000813/anl1/t1/satz1
    * @key 10000813/anl1/t1/satz5 -/
def Berufsgruppe.arbeitgeberKreis : Berufsgruppe → Bool
  | .unternehmer1 | .freiberuflich2 | .landForstwirtschaft3 | .gebietskoerperschaft4 => true
  | _ => false

/-- Was über eine Person für die Anlage 1 wissen ist. -/
structure Person where
  kammerDerGewerblichenWirtschaft : Bool
  freiberuflicheKammer : Bool
  inhaberLandForstbetrieb : Bool
  gebietskoerperschaft : Bool
  kammerFuerArbeiterUndAngestellte : Bool
  arbeiter : Bool
  angestellt : Bool
  verkehrsbedienstet : Bool
  arbeitgeberZurGruppe3 : Bool
  gutsangestellt : Bool
  oeffentlichBedienstet : Bool

/-- Anlage 1: Welche Gruppen treffen zu? Gruppen 5 und 6 nur, soweit nicht Gruppe 7; Gruppe 9 nur, soweit keine Arbeiterkammer.
    Treffen mehrere zu, ordnet das Gesetz nichts an.
    * @key 10000813/anl1/t1/satz1
    * @key 10000813/anl1/t1/satz2
    * @key 10000813/anl1/t1/satz3
    * @key 10000813/anl1/t1/satz4
    * @key 10000813/anl1/t1/satz6
    * @key 10000813/anl1/t1/satz7
    * @key 10000813/anl1/t1/satz8
    * @key 10000813/anl1/t1/satz9
    * @key 10000813/anl1/t1/satz10 -/
def gruppen (p : Person) : List Berufsgruppe :=
  let verkehr := p.kammerFuerArbeiterUndAngestellte && p.verkehrsbedienstet
  [(p.kammerDerGewerblichenWirtschaft, Berufsgruppe.unternehmer1), (p.freiberuflicheKammer, .freiberuflich2),
   (p.inhaberLandForstbetrieb, .landForstwirtschaft3), (p.gebietskoerperschaft, .gebietskoerperschaft4),
   (p.kammerFuerArbeiterUndAngestellte && p.arbeiter && !verkehr, .arbeiter5),
   (p.kammerFuerArbeiterUndAngestellte && p.angestellt && !verkehr, .angestellte6), (verkehr, .verkehr7),
   (p.arbeitgeberZurGruppe3 && p.gutsangestellt, .gutsangestellte8a),
   (p.arbeitgeberZurGruppe3 && !p.gutsangestellt, .landarbeiter8b),
   (p.oeffentlichBedienstet && !p.kammerFuerArbeiterUndAngestellte, .oeffentlich9)].filterMap
    fun (b, g) => if b then some g else none

/-! ## Sätze und Beispiele -/

/-- Eine Person ohne jede Eigenschaft. -/
def niemand : Person := ⟨false, false, false, false, false, false, false, false, false, false, false⟩

/-- **Befund (`asgg_uebergang_klage`):** Beim § 38, beim Rückersatz und beim § 5e zählt der Tag der Klage, nicht des Urteils. -/
theorem asgg_uebergang_klage :
    giltNeueFassung .abs25p38 ⟨2011, 7, 1⟩ = .ja ∧ giltNeueFassung .abs25p38 ⟨2011, 6, 30⟩ = .nein ∧
    giltNeueFassung .abs31p89 ⟨2022, 5, 1⟩ = .ja ∧ giltNeueFassung .abs31p89 ⟨2022, 4, 30⟩ = .nein ∧
    giltNeueFassung .abs32 ⟨2023, 8, 1⟩ = .ja ∧ giltNeueFassung .abs32 ⟨2023, 7, 31⟩ = .nein ∧
    (eintrag .abs32).2.2 = .klageEingebracht := by decide

/-- **Satz (andere Anknüpfungen):** Geburt, Vertrag, Altfälle; beim § 90 das Urteil des Rechtsmittelgerichts (auch des OGH), nicht nur
    der zweiten Instanz; vor 2003 ist bei den Z 6 und 7 offen. -/
theorem asgg_uebergang_weitere :
    giltNeueFassung .abs10 ⟨2001, 12, 31⟩ = .nein ∧ giltNeueFassung .abs10 ⟨2002, 1, 1⟩ = .ja ∧
    giltNeueFassung .art7Vereinbarung ⟨2006, 6, 30⟩ = .nein ∧ giltNeueFassung .art7Vereinbarung ⟨2006, 7, 1⟩ = .ja ∧
    giltNeueFassung .art10z14 ⟨1990, 1, 1⟩ = .ja ∧ giltNeueFassung .art10z15 ⟨1994, 12, 31⟩ = .nein ∧
    giltNeueFassung .art10z15 ⟨1995, 3, 1⟩ = .ja ∧ (eintrag .art10z15).2.2 ≠ .entscheidungZweiterInstanz ∧
    giltNeueFassung .art41z5 ⟨1989, 12, 31⟩ = .nein ∧ giltNeueFassung .art41z5 ⟨1990, 1, 1⟩ = .ja ∧
    giltNeueFassung .abs11 ⟨2002, 12, 31⟩ = .offen ∧ giltNeueFassung .abs11 ⟨2003, 1, 1⟩ = .ja := by decide

/-- **Satz (Stichtage):** Die Tage, mit denen die anderen Module rechnen, sind die der Tabelle. -/
theorem asgg_stichtage_stimmen :
    Gerichtsstand5.klageAb5e = (eintrag .abs32).2.1 ∧ Zustaendigkeitsmangel37.fassung38Ab = (eintrag .abs25p38).2.1 ∧
    Wohnsitzausland7.stichtagKlagenfurt = (eintrag .abs34).2.1 ∧ Senat10.klageAb11a = (eintrag .art11abs2).2.1 ∧
    Vereinbarungen9.abs1aAb = (eintrag .art32z8).2.1 ∧ Vereinbarungen9.ausnahmeAb = (eintrag .art11abs7).2.1 ∧
    Berufungsurteil91.verjaehrungAb = (eintrag .art10z16).2.1 ∧
    DHG.Arbeitsgericht.stichtag50 .z5a = some (eintrag .abs3).2.1 ∧ DHG.Arbeitsgericht.stichtag50 .z6 = some (eintrag .abs11).2.1 ∧
    DHG.Arbeitsgericht.stichtag50 .z7 = some (eintrag .abs11).2.1 ∧ DHG.Arbeitsgericht.stichtag50 .z8 = some (eintrag .abs15).2.1 ∧
    DHG.Arbeitsgericht.stichtag50 .z9 = some (eintrag .abs30).2.1 ∧ DHG.Arbeitsgericht.litEAb = (eintrag .abs8).2.1 ∧
    KostenVerfahren58.euroAb = (eintrag .art96z5).2.1 ∧ KostenVerfahren58.fassung59Ab = (eintrag .abs27).2.1 ∧
    Lohnzinsen49a.zuschlagBp (eintrag .abs28).2.1 = some 920 ∧ Lohnzinsen49a.zuschlagBp ⟨2013, 3, 15⟩ = some 800 ∧
    Lohnzinsen49a.zuschlagBp (eintrag .abs12).2.1 = some 800 ∧ Lohnzinsen49a.zuschlagBp ⟨2002, 7, 31⟩ = none ∧
    Sozialurteil89.revisionHemmtVollstreckbarkeit (eintrag .abs25p90).2.1 .leistungsanspruch = .ausgeschlossen ∧
    Sozialurteil89.revisionHemmtVollstreckbarkeit ⟨2011, 6, 30⟩ .leistungsanspruch = .nichtGeregelt := by decide

/-- **Satz (Stichtage des Verfahrens):** Auch bei §§ 61, 72, 75, 76, 77 und 83 ändert sich die Antwort genau am Tag der Tabelle. -/
theorem asgg_stichtage_verfahren_stimmen :
    Urteilswirkung61.wirktTrotzBerufung ⟨1994, 12, 31⟩ .anderer false true true = none ∧
    Urteilswirkung61.wirktTrotzBerufung (eintrag .art10z9).2.1 .anderer false true true = some .nichtGeregelt ∧
    Klagewirkung71.zuruecknahmeAusgeschlossen ⟨2009, 12, 31⟩ .leistungsanspruch false = .offen ∧
    Klagewirkung71.zuruecknahmeAusgeschlossen (eintrag .abs23).2.1 .leistungsanspruch false = .nein ∧
    Sozialverfahren75.versaeumungsfolgenAnwendbar ⟨2011, 6, 30⟩ .leistungsanspruch = none ∧
    Sozialverfahren75.versaeumungsfolgenAnwendbar (eintrag .abs25s1).2.1 .leistungsanspruch = some false ∧
    Sozialverfahren75.massgabeBPGG ⟨2023, 12, 22⟩ true true = .offen ∧
    Sozialverfahren75.massgabeBPGG (eintrag .abs33).2.1 true true = .nein ∧
    Sozialkosten77.bemessungsgrundlage ⟨2001, 12, 31⟩ true = none ∧
    Sozialkosten77.bemessungsgrundlage (eintrag .art96z7).2.1 true = some (some 3600) ∧
    Sozialverfahren75.bescheidAnzuschliessen ⟨2022, 4, 30⟩ .leistungsanspruch = .offen ∧
    Sozialverfahren75.bescheidAnzuschliessen (eintrag .abs31).2.1 .leistungsanspruch = .ja := by decide

/-- **Satz (Widerspruch Rückersatz):** Klage vor dem 1. Mai 2022, Urteil danach: nach dem Wortlaut gilt die alte Fassung, das Modell
    des § 89 Abs 4 folgt dem Höchstgericht (RS0134885). -/
theorem asgg_rueckersatz_uebergang_widerspruch :
    giltNeueFassung .abs31p89 ⟨2022, 4, 1⟩ = .nein ∧ Sozialurteil89.nachsichtMoeglich ⟨2022, 6, 1⟩ false true .ja = .ja := by decide

/-- **Satz (Tabelle):** Stichtag und Anknüpfung jeder Zeile, wie sie in den Übergangsbestimmungen stehen. -/
theorem asgg_tabelle :
    [.abs1,
      .abs2,
      .abs3,
      .abs4,
      .abs5,
      .abs6,
      .abs7,
      .abs8,
      .abs9,
      .abs10,
      .abs11,
      .abs12,
      .abs13,
      .abs14,
      .abs15,
      .abs16,
      .abs17,
      .abs18,
      .abs19,
      .abs20,
      .abs21,
      .abs22,
      .abs23,
      .abs24,
      .abs25s1,
      .abs25s2,
      .abs25p38,
      .abs25p90,
      .abs26,
      .abs27,
      .abs27z65,
      .abs28,
      .abs29,
      .abs30,
      .abs31,
      .abs31p89,
      .abs32,
      .abs33,
      .abs34,
      .art3,
      .art7Schiedsverfahren,
      .art7Vereinbarung,
      .art10z1,
      .art10z2,
      .art10z3,
      .art10z4,
      .art10z5,
      .art10z6,
      .art10z7,
      .art10z8,
      .art10z9,
      .art10z10,
      .art10z11,
      .art10z12,
      .art10z13,
      .art10z14,
      .art10z15,
      .art10z16,
      .art11abs1,
      .art11abs2,
      .art11abs6,
      .art11abs7,
      .art11abs8,
      .art32z4,
      .art32z8,
      .art32z12,
      .art32z13,
      .art32z14,
      .art32z15,
      .art41z1,
      .art41z5,
      .art41z16,
      .art41z18,
      .art96z1,
      .art96z5,
      .art96z6,
      .art96z7].map (fun r : Regel => (eintrag r).2) =
    [(⟨1987, 1, 1⟩, .inkrafttreten),
      (⟨1994, 7, 1⟩, .inkrafttreten),
      (⟨1996, 5, 1⟩, .inkrafttreten),
      (⟨1995, 1, 1⟩, .inkrafttreten),
      (⟨1999, 1, 1⟩, .inkrafttreten),
      (⟨1996, 9, 22⟩, .inkrafttreten),
      (⟨1997, 7, 1⟩, .inkrafttreten),
      (⟨2000, 1, 1⟩, .sachverhalt),
      (⟨2001, 8, 1⟩, .inkrafttreten),
      (⟨2002, 1, 1⟩, .geburt),
      (⟨2003, 1, 1⟩, .inkrafttreten),
      (⟨2002, 8, 1⟩, .inkrafttreten),
      (⟨2003, 1, 1⟩, .inkrafttreten),
      (⟨2004, 10, 8⟩, .inkrafttreten),
      (⟨2006, 1, 1⟩, .inkrafttreten),
      (⟨2006, 8, 18⟩, .inkrafttreten),
      (⟨2006, 7, 1⟩, .inkrafttreten),
      (⟨2007, 12, 15⟩, .inkrafttreten),
      (⟨2008, 1, 1⟩, .inkrafttreten),
      (⟨2008, 7, 1⟩, .inkrafttreten),
      (⟨2009, 4, 1⟩, .inkrafttreten),
      (⟨2009, 8, 1⟩, .inkrafttreten),
      (⟨2010, 1, 1⟩, .inkrafttreten),
      (⟨2010, 8, 1⟩, .inkrafttreten),
      (⟨2011, 7, 1⟩, .inkrafttreten),
      (⟨2011, 5, 1⟩, .inkrafttreten),
      (⟨2011, 7, 1⟩, .klageEingebracht),
      (⟨2011, 7, 1⟩, .entscheidungErsterInstanz),
      (⟨2012, 1, 1⟩, .abrechnung),
      (⟨2012, 10, 1⟩, .inkrafttreten),
      (⟨2014, 1, 1⟩, .inkrafttreten),
      (⟨2013, 3, 16⟩, .forderungEntstanden),
      (⟨2014, 1, 1⟩, .inkrafttreten),
      (⟨2017, 1, 1⟩, .inkrafttreten),
      (⟨2022, 5, 1⟩, .inkrafttreten),
      (⟨2022, 5, 1⟩, .klageEingebracht),
      (⟨2023, 8, 1⟩, .klageEingebracht),
      (⟨2023, 12, 23⟩, .bescheidOderSaeumnisklage),
      (⟨2027, 1, 1⟩, .inkrafttreten),
      (⟨1993, 1, 1⟩, .klageEingebracht),
      (⟨2006, 7, 1⟩, .schiedsverfahrenEingeleitet),
      (⟨2006, 7, 1⟩, .vereinbarungGeschlossen),
      (⟨1995, 1, 1⟩, .klageEingebracht),
      (⟨1995, 1, 1⟩, .gerichtsentscheidung),
      (⟨1995, 1, 1⟩, .entscheidungErsterInstanz),
      (⟨1995, 1, 1⟩, .tagsatzung),
      (⟨1995, 1, 1⟩, .beratung),
      (⟨1995, 1, 1⟩, .tagsatzungOderNichtoeffentlicheSitzung),
      (⟨1995, 1, 1⟩, .entscheidungZweiterInstanz),
      (⟨1995, 1, 1⟩, .forderungEntstanden),
      (⟨1995, 1, 1⟩, .verhandlungsschluss),
      (⟨1995, 1, 1⟩, .beitritt),
      (⟨1995, 1, 1⟩, .gerichtsentscheidung),
      (⟨1995, 1, 1⟩, .klageZuruecknahme),
      (⟨1995, 1, 1⟩, .ladung),
      (⟨1995, 1, 1⟩, .auchAltfaelle),
      (⟨1995, 1, 1⟩, .urteilRechtsmittelgericht),
      (⟨1995, 1, 1⟩, .verjaehrungBegonnen),
      (⟨2003, 1, 1⟩, .inkrafttreten),
      (⟨2003, 1, 1⟩, .klageEingebracht),
      (⟨2003, 1, 1⟩, .entscheidungZweiterInstanz),
      (⟨2003, 1, 1⟩, .vereinbarungGeschlossen),
      (⟨2003, 1, 1⟩, .entscheidungErsterInstanz),
      (⟨1998, 1, 1⟩, .forderungEntstanden),
      (⟨1998, 1, 1⟩, .klageEingebracht),
      (⟨1998, 1, 1⟩, .entscheidungVerkuendet),
      (⟨1998, 1, 1⟩, .entscheidungErsterInstanz),
      (⟨1998, 1, 1⟩, .entscheidungZweiterInstanz),
      (⟨1998, 1, 1⟩, .entscheidungOgh),
      (⟨1989, 8, 1⟩, .inkrafttreten),
      (⟨1990, 1, 1⟩, .entscheidungZweiterInstanz),
      (⟨1989, 8, 1⟩, .taetigkeitBeendet),
      (⟨1989, 8, 1⟩, .vertretungshandlung),
      (⟨2002, 1, 1⟩, .inkrafttreten),
      (⟨2002, 1, 1⟩, .entscheidungErsterInstanz),
      (⟨2002, 1, 1⟩, .entscheidungZweiterInstanz),
      (⟨2002, 1, 1⟩, .vertretungshandlung)] := by decide +kernel

/-- **Satz (Verweisungen):** Vier alte Verweisungen erhalten ihren Inhalt aus dem ASGG. -/
theorem asgg_verweisungen100 :
    [Verweisung.arbeitsgerichte, .schiedsgerichteDerSozialversicherung, .arbeitsgerichtsgesetz,
      .leistungsstreitverfahrenSozialversicherungsgesetze, .sonstige].map verweisungAusAsgg =
      [.besteht, .besteht, .besteht, .besteht, .nichtGeregelt] := by decide

/-- **Satz (Anlage 1):** Arbeitgeber und Arbeitnehmer, mit den Vorbehalten der Gruppen 5, 6 und 9. -/
theorem asgg_anlage1_gruppen :
    gruppen { niemand with kammerDerGewerblichenWirtschaft := true } = [.unternehmer1] ∧
    gruppen { niemand with freiberuflicheKammer := true } = [.freiberuflich2] ∧
    gruppen { niemand with inhaberLandForstbetrieb := true } = [.landForstwirtschaft3] ∧
    gruppen { niemand with gebietskoerperschaft := true } = [.gebietskoerperschaft4] ∧
    gruppen { niemand with kammerFuerArbeiterUndAngestellte := true, arbeiter := true } = [.arbeiter5] ∧
    gruppen { niemand with kammerFuerArbeiterUndAngestellte := true, angestellt := true } = [.angestellte6] ∧
    gruppen { niemand with kammerFuerArbeiterUndAngestellte := true, angestellt := true, verkehrsbedienstet := true } = [.verkehr7] ∧
    gruppen { niemand with verkehrsbedienstet := true } = [] ∧
    gruppen { niemand with arbeitgeberZurGruppe3 := true, gutsangestellt := true } = [.gutsangestellte8a] ∧
    gruppen { niemand with arbeitgeberZurGruppe3 := true } = [.landarbeiter8b] ∧
    gruppen { niemand with oeffentlichBedienstet := true } = [.oeffentlich9] ∧
    gruppen { niemand with oeffentlichBedienstet := true, kammerFuerArbeiterUndAngestellte := true } = [] ∧
    Berufsgruppe.arbeitgeberKreis .gebietskoerperschaft4 = true ∧ Berufsgruppe.arbeitgeberKreis .arbeiter5 = false := by decide

end AustrianLawLean.ASGG.Uebergang98
