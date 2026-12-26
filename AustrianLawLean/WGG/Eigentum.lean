import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MRG.Verfahren

/-!
# Nachträgliche Übertragung ins Wohnungseigentum (§§ 15b bis 15f, 14d Abs 5 WGG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. WGG (Gesetzesnummer `10011509`): § 15b
(`NOR40216877`), § 15c (`NOR40216878`), § 15d (`NOR40026145`), § 15e (`NOR40216879`), § 14d
(`NOR40268885`). Künftige Fassungen sind im RIS nicht verzeichnet.

Zitate:
* **§ 15b Abs 1 WGG:** „Eine Bauvereinigung kann ihre Baulichkeiten, Wohnungen und Geschäftsräume
  nachträglich in das Eigentum (Miteigentum, Wohnungseigentum) übertragen, wenn a) die erste Überlassung
  in Miete oder sonstiger Nutzung erfolgt ist, b) die Baulichkeit vor mehr als fünf Jahren erstmals
  bezogen worden ist, c) die Bauvereinigung nicht bloß Bauberechtigte ist, d) der Erwerber alle
  Verpflichtungen der Bauvereinigung, wie insbesondere von zur Finanzierung der Herstellung der
  Baulichkeit oder deren Erhaltung und Verbesserung gewährten Darlehen (anteilig) übernimmt, e) der Preis
  nach den Grundsätzen des § 23 angemessen ist.“
* **§ 15b Abs 2 und 3 WGG:** „(2) Im Falle der Übertragung an eine gemeinnützige Bauvereinigung sind Abs.
  1 lit. b und c nicht anzuwenden. (3) Im Falle des § 15c lit. b ist Abs. 1 lit. c nicht anzuwenden.“
* **§ 15c WGG (Auszug):** „Der Mieter oder sonstige Nutzungsberechtigte hat bei Vorliegen der
  Voraussetzungen des § 15b einen Anspruch auf Übertragung der Wohnung (des Geschäftsraumes) in das
  Wohnungseigentum: a) längstens bis zum Ablauf des 30. Jahres nach Erstbezug der Baulichkeit, bei unter
  Zuhilfenahme öffentlicher Mittel errichteten Wohnungen mit einer Nutzfläche von mehr als 40 m² und
  Geschäftsräumen, wenn die Förderung im Zeitpunkt des Abschlusses des Miet- oder sonstigen
  Nutzungsvertrages aufrecht war und neben dem Entgelt nach dem 30. Juni 2000 ein Einmalbetrag im
  Ausmaß von mehr als 50 € pro Quadratmeter Nutzfläche eingehoben worden ist: 1. aus Anlass der
  erstmaligen Überlassung zur Finanzierung von Grund- und/oder Baukosten, sofern die Zusicherung der
  öffentlichen Förderungsmittel nach dem 30. Juni 2000 erfolgt ist, 2. aus Anlass einer späteren
  Überlassung zur Finanzierung von Grundkosten, b) auf Grund eines verbindlichen Angebotes der
  Bauvereinigung, das neben den im Zusammenhang mit der Übertragung ins Wohnungseigentum stehenden
  Vertragsbedingungen nur mehr Bedingungen betreffend 1. eine Mindestzahl von Erklärungen gemäß § 15e Abs.
  3, 2. die Finanzierung des Kaufpreises, 3. die Übernahme der Kosten gemäß § 23 Abs. 4c lit. d enthalten
  darf. Der Satz in der Höhe von 50 € gemäß lit. a vermindert oder erhöht sich jeweils zum 1. April
  entsprechend den durchschnittlichen Änderungen des von der Statistik Österreich für das vorangegangene
  Jahr verlautbarten Verbraucherpreisindex 1996 oder eines an seine Stelle getretenen Index.“
* **§ 15d Abs 1 und 2 WGG:** „(1) Für die nachträgliche Übertragung von Wohnungen oder Geschäftsräumen in
  das Wohnungseigentum kann unter Bedachtnahme auf die Grundsätze des § 23, insbesondere dessen Abs. 4c,
  ein Fixpreis vereinbart werden. (2) Werden gegen die Höhe des angebotenen (vereinbarten) Fixpreises
  binnen sechs Monaten nach schriftlichem Angebot einer Fixpreisvereinbarung (durch die Bauvereinigung)
  Einwendungen im Sinne des § 18 Abs. 3a erhoben und in einem Verfahren gemäß § 22 Abs. 1 Z 6a die
  offenkundige Unangemessenheit festgestellt, hat das Gericht den Preis unter Bedachtnahme auf die
  Grundsätze des § 23 auf der Grundlage des Verkehrswertes unter Berücksichtigung aller wertbildenden
  Umstände im Zeitpunkt des Antrages (§ 15e) festzusetzen.“
* **§ 15e Abs 1 WGG:** „Stellt ein Mieter oder sonstiger Nutzungsberechtigter gemäß § 15c lit. a nach
  fünf-, höchstens aber zwanzigjähriger Dauer seines Miet- oder sonstigen Nutzungsvertrags einen Antrag
  auf Übertragung in das Eigentum (Miteigentum, Wohnungseigentum), hat die Bauvereinigung binnen drei
  Monaten eine Fixpreisvereinbarung gemäß § 15d schriftlich anzubieten. Die Vereinbarung einer längeren
  Frist ist zulässig, sofern deren Dauer sechs Monate nicht übersteigt. Der Mieter oder sonstige
  Nutzungsberechtigte kann je einen Antrag vom sechsten bis zum Ablauf des zehnten, vom elften bis zum
  Ablauf des fünfzehnten und vom sechzehnten bis zum Ablauf des zwanzigsten Jahres stellen.“
* **§ 15e Abs 3 WGG (Eingang):** „Erklärt der Mieter oder sonstige Nutzungsberechtigte binnen sechs
  Monaten schriftlich entweder a) das Angebot der Bauvereinigung anzunehmen oder b) den Miet- oder
  sonstigen Nutzungsgegenstand zu dem vom Gericht festgesetzten Preis erwerben zu wollen, sowie alle
  Verpflichtungen (einschließlich aller Finanzierungsübernahmen) gemäß § 15b Abs. 1 lit. d zu
  übernehmen, wird er mit Erfüllung seiner Zahlungsverpflichtungen gegenüber der Bauvereinigung
  Wohnungseigentumsbewerber gemäß § 2 Abs. 6 Wohnungseigentumsgesetz 2002, […]“
* **§ 14d Abs 5 Satz 2 WGG:** „Bei nachträglichem Wohnungseigentumserwerb sind 60 vH der auf den
  jeweiligen Miet- oder sonstigen Nutzungsgegenstand entfallenden, zum Zeitpunkt der Abrechnung nach §
  19c nicht verbrauchten Erhaltungs- und Verbesserungsbeiträge zahlungsmindernd zu berücksichtigen.“

## Übergangsrecht (BGBl. I Nr. 85/2019, in Kraft seit 1. August 2019)

Das Inkrafttretensdatum steht in den Metadaten der RIS-Dokumente (§§ 15c, 15e, 15f: ab 1. August 2019). **§ 39 Abs 37 WGG** (`NOR40268886`):
* § 39 Abs 37 Satz 1: „§ 15e Abs. 1, idF BGBl. I Nr. 85/2019, ist ab seinem Inkrafttreten auf alle danach abgeschlossenen Miet- oder sonstigen Nutzungsverhältnisse mit einem Anspruch auf nachträgliche Übertragung in das Wohnungseigentum gemäß § 15c lit. a anzuwenden; auf alle zum Zeitpunkt seines Inkrafttretens aufrechten Miet- oder sonstigen Nutzungsverhältnisse für die ein Anspruch auf nachträgliche Übertragung in das Wohnungseigentum gemäß § 15c lit. a besteht oder bestanden hat jedoch nur insoweit anzuwenden, als der Mieter oder sonstige Nutzungsberechtigte auch nach Ablauf des fünfzehnten bis zum Ablauf des zwanzigsten Jahres seines Miet- oder sonstigen Nutzungsverhältnisses einen Antrag an die Bauvereinigung auf nachträgliche Übertragung der Wohnung (des Geschäftsraumes) stellen kann, wenn die Förderung aufrecht ist.“
* § 39 Abs 37 Satz 2: „§ 15f, idF BGBl. I Nr. 85/2019, ist ab seinem Inkrafttreten auf alle danach abgeschlossenen Miet- oder sonstigen Nutzungsverhältnisse anzuwenden.“
* § 39 Abs 37 Satz 3: „Der Einleitungssatz des § 15c lit. a, idF BGBl. I Nr. 85/2019, ist ab seinem Inkrafttreten auf alle danach abgeschlossenen Miet- oder sonstigen Nutzungsverhältnisse anzuwenden.“

**§ 15f WGG** (`NOR40216880`, geltende Fassung):
* § 15f Abs 1 Satz 1: „Ein Anspruch gemäß § 15c lit. a besteht nur für Personen gemäß § 8 Abs. 4 und ihnen gemäß § 8 Abs. 5 gleichgestellte Personen.“

* § 39 Abs 34: „§ 14d Abs. 5 und § 15g in der Fassung BGBl. I Nr. 157/2015 sind anzuwenden, wenn nach dem 31. Dezember 2015 ein Antrag auf nachträgliche Übertragung in das Wohnungseigentum gemäß § 15e gestellt oder ein Anbot der Bauvereinigung gemäß § 15c lit. b gelegt worden ist.“
* § 39 Abs 36 Satz 3: „§ 14 Abs. 2 und § 14d Abs. 5, jeweils idF BGBl. I Nr. 85/2019, sind auf alle ab deren Inkrafttreten bereits anhängig gemachten Verfahren anzuwenden.“

Die Anrechnung von 60 vH steht in der Vorfassung vor 2016 (`NOR40105113`) nicht in Abs 5; dort ordnet Abs 8a eine Übertragung in die Rücklage an (nicht modelliert). Die Fassung BGBl. I Nr. 157/2015 (`NOR40177656`) enthält sie.

**Vorfassungen** (gelesen mit Stichtag 30. und 31. Juli 2019), für vor dem 1. August 2019 abgeschlossene Verträge:
* **§ 15c** (`NOR40026144`, ab 1. Jänner 2002): „bei unter Zuhilfenahme öffentlicher Mittel errichteten Wohnungen (Geschäftsräumen), wenn die Förderung aufrecht ist und neben dem Entgelt nach dem 30. Juni 2000 ein Einmalbetrag im Ausmaß von mehr als 50 € pro Quadratmeter Nutzfläche eingehoben worden ist“. Keine Grenze von 30 Jahren, keine von 40 m².
* **§ 15e Abs 1** (`NOR40080557`, ab 1. Oktober 2006): „in den Fällen a) des § 15c lit. a Z 1 nach Ablauf von zehn, höchstens aber fünfzehn Jahren nach erstmaligem Bezug der Baulichkeit (eines nachträglich errichteten weiteren Miet- oder Nutzungsgegenstandes), b) des § 15c lit. a Z 2 nach zehn-, höchstens aber fünfzehnjähriger Dauer seines Miet- oder sonstigen Nutzungsvertrages“. Keine Zahl der Anträge genannt.
* **§ 15f** (`NOR40080558`, ab 1. Oktober 2006) hatte einen anderen Inhalt: „Erfolgt keine fristgerechte Erklärung gemäß § 15e Abs. 3, tritt anstelle eines Anspruchs gemäß § 15c ein Vorkaufsrecht für weitere fünf Jahre nach Ablauf der Frist“. Eine Beschränkung auf einen Personenkreis gab es darin nicht.

**§ 39 Abs 21a WGG** (`NOR40268886`):
* § 39 Abs 21a Satz 1: „Der Mieter oder sonstige Nutzungsberechtigte einer nach dem 31. Dezember 1993 aus öffentlichen Mitteln geförderten Wohnung (Geschäftsraum) erwirbt einen Anspruch auf nachträgliche Übertragung in das Wohnungseigentum gemäß § 15c lit. a Z 1, wenn die Bauvereinigung die auf seine Wohnung (Geschäftsraum) im Zeitpunkt des Bezugs der Baulichkeit entfallenden Grundkosten zum überwiegenden Teil innerhalb der ersten drei Jahre ab erstmaligen Bezug neben dem Entgelt eingehoben hat.“
* § 39 Abs 21a Satz 2: „Bei einer nach dem 31. August 1999 bis zum 30. Juni 2000 aus öffentlichen Mitteln geförderten Wohnung beträgt diese Frist fünf statt drei Jahre; überdies darf die Bauvereinigung für einen Übertragungsanspruch verhindernde Stundungen bei sonstiger Rückzahlungspflicht während der ersten fünf Jahre dem Mieter oder sonstigen Nutzungsberechtigten keine Zinsen verrechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WGG §15c"` (Justiz). Nur was im Wortlaut steht:
* **OGH RS0114513** (`ECLI:AT:OGH0002:2000:RS0114513`): »Bei dem in §§ 15b, 15c WGG normierten Anspruch des
  Mieters oder sonstigen Nutzungsberechtigten auf Übertragung des Mietobjektes ins Wohnungseigentum
  handelt es sich um einen besonderen gesetzlichen Anspruch, der die auf einer anderen Rechtsgrundlage
  beruhenden Ansprüche auf Erwerb von Wohnungseigentum unberührt lässt.«
* **OGH RS0134530** (`ECLI:AT:OGH0002:2023:RS0134530`): »Für eine analoge Anwendung des § 15c WGG auf
  nicht mit der Wohnung oder einem Geschäftsraum mitvermietete Ein- und Abstellplätze verbleibt kein
  Raum.« (Das Modell kennt nur Wohnungen und Geschäftsräume.)
* **OGH RS0131096** (`ECLI:AT:OGH0002:2016:RS0131096`): »Ein Nachmieter kann einen Antrag auf Übertragung
  in das Wohnungseigentum nur nach § 15c lit a Z 2 iVm § 15e Abs 1 lit b WGG stellen, das heißt, wenn er
  auf eine zumindest eigene 10‑jährige Nutzungsdauer verweisen kann.« (Zur älteren Fassung des § 15e
  Abs 1 mit lit b; der geltende Wortlaut kennt drei Fenster. Das Modell zählt die Dauer des
  Nutzungsvertrags des Antragstellers; Nachmieter und frühere Fassung sind nicht modelliert.)
* **OGH RS0113518** (`ECLI:AT:OGH0002:2000:RS0113518`): Im außerstreitigen Verfahren nach § 22 WGG sind
  nur Ansprüche zu prüfen, die sich auf das Gesetz stützen; vertragliche Ansprüche gehören in den
  streitigen Rechtsweg (Verfahren nicht modelliert).

## Befunde

* **Der Vertragszeitpunkt entscheidet (`altvertrag_grenztage`):** Verträge ab dem 1. August 2019 laufen nach der heutigen Fassung,
  ältere im Wesentlichen nach der Vorfassung, mit dem zusätzlichen Antrag im 16. bis 20. Jahr bei aufrechter Förderung.
* **Es gibt keinen Anspruch „nach zehn Jahren“ für neue Verträge (`kein_antrag_vor_jahr_6`, `fenster_genau_6_bis_20`):**
  Der Antrag nach § 15e Abs 1 (mit Pflicht zum Fixpreisangebot) ist je Fenster einmal möglich, im 6. bis 10., 11. bis 15. und 16. bis
  20. Vertragsjahr; davor und danach nicht. Der Anspruch nach § 15c lit a selbst besteht nur bis zum Ablauf des 30. Jahres nach
  Erstbezug (`litA_nach_30_jahren_nie`), danach noch auf ein verbindliches Angebot der Bauvereinigung nach lit b, wenn sie ein solches
  gelegt hat. Wie der Anspruch zwischen dem Ende des 20. Vertragsjahres und dem 30. Jahr nach Erstbezug durchzusetzen ist, regelt
  § 15e nicht und ist nicht modelliert.
* **Ältere Verträge (`altes_fenster_grenzen`):** Antrag nach dem 10. bis 15. Jahr (Z 1 ab Erstbezug, Z 2 nach der Vertragsdauer)
  und, wenn die Förderung aufrecht ist, im 16. bis 20. Vertragsjahr; vor 2006 ist nur die Verlängerung bestimmt, sonst offen.
* **Drei Voraussetzungen bei neuen Verträgen, die alle erfüllt sein müssen (`litA_verlangt_alles`):** geförderte Wohnung mit mehr als
  40 m² (Geschäftsräume ohne diese Grenze), aufrechte Förderung beim Vertragsabschluss und ein Einmalbetrag über 50 Euro je
  Quadratmeter nach dem 30. Juni 2000 aus einem der beiden Anlässe; dazu der Personenkreis (`ausser_kreis_kein_litA`) und die
  Grenze von 30 Jahren.
* **Die Grundkosten neben dem Entgelt tragen den Anspruch auch ohne die Schwelle (`abs21a_anspruch`):** Nach § 39 Abs 21a genügt bei
  Förderung nach dem 31. Dezember 1993, dass die Grundkosten zum überwiegenden Teil in der Frist eingehoben sind. Ohne diese Angabe
  ist das Ergebnis offen, wo sie etwas ändern könnte.
* **Lit b ersetzt Voraussetzung c (`bauberechtigte_litB`):** Wer nur Bauberechtigte ist, kann nach § 15b Abs 1 lit c nicht
  übertragen, außer im Fall des § 15c lit b (Abs 3). Die Erleichterung gilt nur für den Anspruch aus dem Angebot, nicht für den aus
  lit a (`bauberechtigte_nur_litB`).
* **Fünf, zehn, fünfzehn und dreißig Jahre ab Erstbezug zählen auf den Tag (`altes_fenster_grenzen`, `litA_nach_30_jahren_nie`):** Wer am zehnten Jahrestag beantragt, ist einen Tag zu früh.
* **60 vH der nicht verbrauchten Beiträge (`evb_anrechnung_le`):** Beim nachträglichen Erwerb wird der Kaufpreis um 60 vH der nicht
  verbrauchten Erhaltungs- und Verbesserungsbeiträge gemindert, also nie um mehr als sie selbst.

**Annahmen:** (1) „Vertragsjahr“ n bedeutet das n-te Jahr der Dauer des Nutzungsvertrags (n = 1 im ersten Jahr). (2) Zeiten seit
Erstbezug werden aus Daten gerechnet (§ 902 Abs 2 ABGB, Jahrestag nach Benennung): „vor mehr als fünf Jahren“ heißt, der fünfte
Jahrestag ist vorbei; „längstens bis zum Ablauf des 30. Jahres“ heißt bis einschließlich des dreißigsten Jahrestags; „nach Ablauf
von zehn, höchstens aber fünfzehn Jahren“ heißt nach dem zehnten und bis einschließlich des fünfzehnten Jahrestags. Das sind
Zeiträume ohne Handlungsfrist; ein freier Tag verschiebt nichts. (3) Der Betrag von 50 Euro ist
Parameter (`schwelleEinmalbetragCent`, Vorgabe 50 Euro nach dem Gesetzestext **ohne** die jährliche Valorisierung nach dem VPI 1996,
die das Gesetz anordnet). Für 1. April 2026 bis 31. März 2027 nennt der Revisionsverband in seiner Veröffentlichung nach § 19a ERVO
95,17 Euro je m² (`schwelleEinmalbetragCent2026`, Quelle und Einschränkung siehe `WGG.Entgelt`); die Beispiele verwenden 200 Euro je
m², das liegt über beiden Werten. (4) Die Förderungsvoraussetzungen der lit a gelten nach dem Wortlaut („wenn …“) für Wohnungen und
Geschäftsräume; die Grenze von 40 m² nur für Wohnungen. Das ist eine Lesart; eine Entscheidung dazu wurde nicht gefunden.
(5) Ein am 1. August 2019 geschlossener Vertrag gilt als „danach“ abgeschlossen (die Novelle gilt ab Tagesbeginn). Ein älterer Vertrag
wird als am 1. August 2019 noch aufrecht behandelt. (6) Für ältere Verträge gelten Z 1 und Z 2 des § 15c lit a in heutiger Fassung
(§ 39 Abs 37 Satz 3 nennt nur den Einleitungssatz). (7) Die Antragsfenster der Vorfassung verlangen die aufrechte Förderung, weil sie
die Fälle des § 15c lit a meinen. (8) Die Einwendungs- und die Erklärungsfrist (§ 15d Abs 2, § 15e Abs 3) rechnen in
Kalendertagen (`fixpreis_fristen`); COVID-Sonderrecht (22. März bis 30. April 2020) ist nicht gerechnet.

**Spannung zu § 39 Abs 21a:** Der Absatz nennt den Anspruch ‚gemäß § 15c lit. a Z 1‘, aber nicht, ob die übrigen Voraussetzungen des
lit a (40 m², Förderung, 30 Jahre) auch für ihn gelten; Abs 21 verweist auf die §§ 15b bis f. Fehlt eine davon, ist das Ergebnis
offen; § 15b und der Personenkreis (§ 15f) gelten. Keine Entscheidung dazu gelesen.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 182 Mutanten, 175 gültig, 175 getötet, 0 überlebt, 7 ungültig.

Nach der Behebung der Review-Befunde (22. Dezember 2026, `tools/mutiere.py -j 1`, nur die geänderten Definitionen): 105 gültig, 104 getötet, 1 überlebt (gleichwertig: vertauschte Argumente von `Wertung.oder`).

## Nicht modelliert

* Der Preis (Fixpreis nach § 15d Abs 1, Angemessenheit nach § 23, gerichtliche Festsetzung nach § 15d
  Abs 2 und 3, § 15e Abs 2), das Verfahren nach § 22, die Fristverlängerung bei Einwendungen (§ 15e Abs
  3a), die Rechtsfolgen der Annahme (Wohnungseigentumsbewerber nach § 2 Abs 6 WEG 2002), die
  Veräußerungsverbote, Übertragung von Ein- und Abstellplätzen (RS0134530), Nachmieter. Vorkaufsrecht und Differenzbetrag (§§ 15g,
  15i) rechnet `WGG.VorkaufsrechtDifferenzbetrag`, den Mietzins nach der Übertragung (§ 15h) `WGG.MietzinsNachEigentumsuebertragung`.
* Verträge vor dem 1. Jänner 2002 (§ 15c) und vor dem 1. Oktober 2006 (§ 15e): ältere Fassungen nicht gelesen, die Ergebnisse sind
  offen. Die Folge eines Angebots an eine Person außerhalb des Kreises (§ 15f Abs 2) ist offen.
* Die Abrechnung nach § 19c und die Höhe der nicht verbrauchten Beiträge (Parameter), die Übertragung
  in die Rücklage bei erstmaliger Wohnungseigentumsbegründung (§ 14d Abs 5 Satz 1).

* @nicht-modelliert p15c/litb/z1: Zulässige Bedingung des Angebots (Mindestzahl von Erklärungen); das verbindliche Angebot ist Eingabe.
* @nicht-modelliert p15c/litb/z2: Zulässige Bedingung des Angebots (Finanzierung des Kaufpreises); das Angebot ist Eingabe.
* @nicht-modelliert p15c/litb/z3: Zulässige Bedingung des Angebots (Kosten nach § 23 Abs 4c lit d); das Angebot ist Eingabe.
* @nicht-modelliert p15c/litb/s1: Schlussworte der lit b, ohne eigene Rechtsregel.
* @nicht-modelliert p15c/s1: Jährliche Valorisierung des Satzes von 50 € nach dem Verbraucherpreisindex; die Werte sind Konstanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15b bis 15f, 14d Abs 5 WGG, OGH RS0114513, RS0134530, RS0131096 | `altvertrag_grenztage`, `fenster_genau_6_bis_20`, `litA_verlangt_alles`, `bauberechtigte_litB`

namespace AustrianLawLean.WGG.Eigentum

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.MRG.Verfahren (endeZpoOderZivil)

/-! ## Vertragszeitpunkt und Personenkreis -/

/-- § 39 Abs 37: Das Verhältnis wurde nach dem Inkrafttreten der Novelle BGBl. I Nr. 85/2019 (1. August 2019) abgeschlossen. -/
def nachInkrafttreten2019 (vertragsabschluss : Datum) : Bool := Datum.le ⟨2019, 8, 1⟩ vertragsabschluss

/-- § 8 Abs 5: die Gleichgestellten. -/
inductive Gleichstellung where
  /-- Z 1 (Rückkehrer mit Niederlassungsabsicht). -/
  | rueckkehrer
  /-- Z 2 (Staatsverträge). -/
  | staatsvertrag
  /-- Z 3 (EWR-Abkommen). -/
  | ewr
  deriving DecidableEq, Repr

/-- § 8 Abs 4 und 6: Merkmale der Person. -/
structure Person where
  oesterreichischeStaatsbuergerschaft : Bool
  gleichgestellt : Option Gleichstellung
  /-- Beginn des ununterbrochenen und legalen Aufenthalts (`none`: keiner). -/
  aufenthaltSeit : Option Datum
  pruefungszeugnis : Bool
  /-- § 8 Abs 6: vom Zeugnis befreit (Gesundheit mit amtsärztlichem Gutachten oder erster Hauptwohnsitz nach dem 60. Lebensjahr). -/
  zeugnisbefreit : Bool

/-- § 8 Abs 4 (`NOR40216869`): Gehört die Person zum Kreis des § 8 Abs 4 und 5 („seit mehr als fünf Jahren“)? Verweisnorm für § 15f.

    @key p8/abs4 -/
def imPersonenkreis (p : Person) (stichtag : Datum) : Bool :=
  p.oesterreichischeStaatsbuergerschaft || p.gleichgestellt.isSome ||
    (p.aufenthaltSeit.any (fun s => Datum.lt (Datum.plusJahre s 5) stichtag) && (p.pruefungszeugnis || p.zeugnisbefreit))

/-- § 15c lit a Z 1 und 2: Anlass des Einmalbetrags. -/
inductive Anlass where
  /-- Z 1: erstmalige Überlassung, zur Finanzierung von Grund- und/oder Baukosten; die Zusicherung der
      öffentlichen Förderungsmittel erfolgte nach dem 30. Juni 2000. -/
  | erstueberlassungZusicherungNach2000
  /-- Z 2: spätere Überlassung, zur Finanzierung von Grundkosten. -/
  | spaetereUeberlassungGrundkosten
  /-- Ein anderer Anlass (oder Z 1 mit Zusicherung bis 30. Juni 2000): keine Z 1 oder Z 2. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Der Miet- oder Nutzungsgegenstand mit den Merkmalen des § 15c lit a. -/
structure Objekt where
  /-- Geschäftsraum (sonst Wohnung): die Grenze von 40 m² gilt nur für Wohnungen. -/
  geschaeftsraum : Bool := false
  /-- Nutzfläche in ganzen Quadratmetern. -/
  nutzflaecheM2 : Nat
  /-- Unter Zuhilfenahme öffentlicher Mittel errichtet. -/
  oeffentlichGefoerdert : Bool
  /-- Die Förderung war im Zeitpunkt des Abschlusses des Vertrags aufrecht (heutiger § 15c lit a). -/
  foerderungBeiAbschluss : Bool
  /-- Die Förderung ist heute (beim Antrag) aufrecht (Vorfassung des § 15c lit a, § 39 Abs 37 Satz 1, § 15f Abs 2). -/
  foerderungAufrechtHeute : Bool
  /-- Einmalbetrag neben dem Entgelt, nach dem 30. Juni 2000 eingehoben, in Cent je m². -/
  einmalbetragCentJeM2 : Nat
  /-- Anlass des Einmalbetrags. -/
  anlass : Anlass
  deriving DecidableEq, Repr

/-- § 15c lit a Satz 3: Schwelle des Einmalbetrags in Cent je Quadratmeter. Vorgabewert 50 Euro (ohne
    Valorisierung). -/
def schwelleEinmalbetragCent : Nat := 5000

/-- § 15c lit a Satz 3: die Schwelle ab 1. April 2026 (bis 31. März 2027): 95,17 Euro je Quadratmeter
    („Finanzierungsbeitrag § 15c WGG“ in der Veröffentlichung des Revisionsverbands nach § 19a ERVO, siehe
    `WGG.Entgelt`; keine Rechtsnorm). -/
def schwelleEinmalbetragCent2026 : Nat := 9517

/-- Tag des ersten Beziehens in den Beispielen. -/
def beispielErstbezug : Datum := ⟨2000, 1, 15⟩

/-- Der Tag `m` Monate nach `beispielErstbezug` (für Beispiele). -/
def nachErstbezug (m : Nat) : Datum := beispielErstbezug.plusMonate m

/-- § 15b Abs 1: die Voraussetzungen der Übertragung. -/
structure Uebertragung where
  /-- lit a: erste Überlassung in Miete oder sonstiger Nutzung. -/
  erstUeberlassungMiete : Bool
  /-- lit b: Tag des ersten Beziehens der Baulichkeit. -/
  erstbezug : Datum
  /-- Tag, zu dem geprüft wird (Übertragung, Antrag). -/
  stichtag : Datum
  /-- lit c: Die Bauvereinigung ist bloß Bauberechtigte. -/
  nurBauberechtigt : Bool := false
  /-- lit d: Der Erwerber übernimmt alle Verpflichtungen der Bauvereinigung (anteilig). -/
  erwerberUebernimmt : Bool
  /-- lit e: Der Preis ist nach den Grundsätzen des § 23 angemessen. -/
  preisAngemessen : Bool
  deriving DecidableEq, Repr

/-- § 15b Abs 1 mit Abs 2 und 3: Voraussetzungen der nachträglichen Übertragung. `anGemeinnuetzige`:
    Übertragung an eine gemeinnützige Bauvereinigung (Abs 2: lit b und c entfallen);
    `fall15cLitB`: Übertragung auf Grund eines verbindlichen Angebots nach § 15c lit b (Abs 3: lit c
    entfällt).

    @key p15b/abs1/satz1 p15b/abs1/lita p15b/abs1/litb p15b/abs1/litc p15b/abs1/litd p15b/abs1/lite p15b/abs2 p15b/abs3 -/
def voraussetzungen15b (u : Uebertragung) (anGemeinnuetzige fall15cLitB : Bool) : Bool :=
  u.erstUeberlassungMiete
    && (anGemeinnuetzige || Datum.lt (u.erstbezug.plusJahre 5) u.stichtag)
    && (anGemeinnuetzige || fall15cLitB || !u.nurBauberechtigt)
    && u.erwerberUebernimmt && u.preisAngemessen

/-- § 15c lit a in heutiger Fassung (Verträge ab 1. August 2019): Anspruch aus Förderung und Einmalbetrag, längstens bis zum Ablauf
    des 30. Jahres nach Erstbezug (bis einschließlich des 30. Jahrestags); ohne Personenkreis (`anspruch`).

    @key p15c/t1/satz1 p15c/lita/satz1 p15c/lita/z1 p15c/lita/z2 -/
def litA (schwelleCent : Nat) (o : Objekt) (erstbezug stichtag : Datum) : Bool :=
  Datum.le stichtag (erstbezug.plusJahre 30)
    && o.oeffentlichGefoerdert && (o.geschaeftsraum || 40 < o.nutzflaecheM2)
    && o.foerderungBeiAbschluss && schwelleCent < o.einmalbetragCentJeM2
    && o.anlass != .sonstiger

/-- § 15c lit a in der Vorfassung (Verträge vor dem 1. August 2019, § 39 Abs 37 Satz 3): Förderung heute aufrecht, keine Grenze von
    40 m² und keine von 30 Jahren. -/
def litAVorfassung (schwelleCent : Nat) (o : Objekt) : Bool :=
  o.oeffentlichGefoerdert && o.foerderungAufrechtHeute && schwelleCent < o.einmalbetragCentJeM2 && o.anlass != .sonstiger

/-! ## § 39 Abs 21a: Grundkosten neben dem Entgelt -/

/-- § 39 Abs 21a: Zahl der Jahre ab erstmaligem Bezug, in denen die Grundkosten überwiegend eingehoben sein müssen: drei, bei
    Förderung nach dem 31. August 1999 bis 30. Juni 2000 fünf; bei Förderung bis 31. Dezember 1993 ist der Absatz nicht
    anwendbar (`none`).

    @key p39/abs21a/satz1 p39/abs21a/satz2 -/
def frist21aJahre (gefoerdertAm : Datum) : Option Nat :=
  if Datum.le gefoerdertAm ⟨1993, 12, 31⟩ then none
  else if Datum.lt ⟨1999, 8, 31⟩ gefoerdertAm && Datum.le gefoerdertAm ⟨2000, 6, 30⟩ then some 5
  else some 3

/-- § 39 Abs 21a Satz 1: Erwirbt der Mieter den Anspruch nach § 15c lit a Z 1? Ja, wenn die Bauvereinigung mehr als die Hälfte der auf die
    Wohnung entfallenden Grundkosten innerhalb der Frist neben dem Entgelt eingehoben hat. Sonst sagt der Absatz nichts (offen).

    @key p39/abs21a/satz1 -/
def anspruch21a (gefoerdertAm : Datum) (grundkostenCent inFristEingehobenCent : Nat) : Wertung :=
  if (frist21aJahre gefoerdertAm).isSome && decide (grundkostenCent < 2 * inFristEingehobenCent) then .ja else .offen

/-- § 39 Abs 21a Satz 2 zweiter Halbsatz: Darf für die verhindernde Stundung innerhalb der ersten fünf Jahre Zins verrechnet werden?
    Bei Förderung in der Zeit des Satz 2 nein; sonst sagt der Halbsatz nichts.

    @key p39/abs21a/satz2 -/
def stundungsZinsen21a (gefoerdertAm : Datum) : Wertung :=
  if frist21aJahre gefoerdertAm = some 5 then .nein else .offen

/-- Trägt § 39 Abs 21a den Anspruch? `ja`: die Grundkosten sind überwiegend eingehoben; `nein`: der Absatz gibt nichts (nicht gefördert,
    Förderung bis 31. Dezember 1993 oder nicht überwiegend eingehoben); `offen`: die Förderung oder die Beträge sind nicht angegeben.
    `grundkosten`: (auf die Wohnung entfallende Grundkosten, davon innerhalb der Frist neben dem Entgelt eingehoben), in Cent. -/
def stand21a (o : Objekt) (gefoerdertAm : Option Datum) (grundkosten : Option (Nat × Nat)) : Wertung :=
  if !o.oeffentlichGefoerdert then .nein
  else match gefoerdertAm with
    | none => .offen
    | some d =>
      if (frist21aJahre d).isNone then .nein
      else match grundkosten with
        | none => .offen
        | some (g, e) => if anspruch21a d g e = .ja then .ja else .nein

/-- § 15c lit a nach dem Vertragszeitpunkt, mit § 15f Abs 1 für neue Verträge. Vor dem 1. Jänner 2002 (Beginn der gelesenen
    Vorfassung) ist offen. -/
def litAStand15c (vertragsabschluss : Datum) (schwelleCent : Nat) (o : Objekt) (erstbezug stichtag : Datum) (imKreis : Wertung) : Wertung :=
  if nachInkrafttreten2019 vertragsabschluss then
    if litA schwelleCent o erstbezug stichtag then imKreis else .nein
  else if Datum.lt vertragsabschluss ⟨2002, 1, 1⟩ then .offen
  else Wertung.ofBool (litAVorfassung schwelleCent o)

/-- Was lit a ergibt, wenn § 39 Abs 21a greift: Einmalbetrag und Anlass des § 15c lit a sind dann nicht zu prüfen. Fehlt eine andere
    Voraussetzung des lit a (Förderung, 40 m², 30 Jahre; bei der Vorfassung aufrechte Förderung), sagt kein Text, ob sie auch hier gilt
    (offen); der Personenkreis des § 15f gilt für jeden Anspruch nach lit a. -/
def litAMit21a (vertragsabschluss : Datum) (o : Objekt) (erstbezug stichtag : Datum) (imKreis : Wertung) : Wertung :=
  if nachInkrafttreten2019 vertragsabschluss then
    if Datum.le stichtag (erstbezug.plusJahre 30) && o.oeffentlichGefoerdert && (o.geschaeftsraum || decide (40 < o.nutzflaecheM2)) &&
        o.foerderungBeiAbschluss then imKreis
    else if imKreis = .nein then .nein else .offen
  else if Datum.lt vertragsabschluss ⟨2002, 1, 1⟩ then .offen
  else if o.oeffentlichGefoerdert && o.foerderungAufrechtHeute then .ja else .offen

/-- § 15c lit a mit § 39 Abs 21a: Trägt Abs 21a, genügt eines der beiden Ergebnisse; ist offen, ob er trägt, bleibt es nur dort beim
    Ergebnis des § 15c, wo Abs 21a daran nichts ändern kann (Lesart: Abs 21a gibt einen Anspruch und nimmt keinen).

    @key p39/abs37/satz3 -/
def litAStand (vertragsabschluss : Datum) (schwelleCent : Nat) (o : Objekt) (erstbezug stichtag : Datum) (imKreis : Wertung)
    (gefoerdertAm : Option Datum) (grundkosten : Option (Nat × Nat)) : Wertung :=
  let r := litAStand15c vertragsabschluss schwelleCent o erstbezug stichtag imKreis
  let r21 := Wertung.oder r (litAMit21a vertragsabschluss o erstbezug stichtag imKreis)
  match stand21a o gefoerdertAm grundkosten with
  | .nein => r
  | .ja => r21
  | .offen => if r21 = r then r else .offen

/-- § 15c: die Ansprüche getrennt nach lit a und lit b. `nein` heißt nicht, dass die Übertragung verboten ist; die Bauvereinigung kann
    nach § 15b freiwillig übertragen. -/
structure Anspruch where
  litA : Wertung
  litB : Wertung
  deriving DecidableEq, Repr

/-- § 15c: Anspruch auf Übertragung ins Wohnungseigentum. `angebot` = verbindliches Angebot der Bauvereinigung mit den zulässigen
    Bedingungen (lit b). Die Voraussetzungen des § 15b müssen für jeden Anspruch vorliegen; die Erleichterung des Abs 3 (lit c entfällt)
    gilt nur für den Anspruch nach lit b. `imKreis` (§ 8 Abs 4 und 5) zählt nur bei Verträgen ab dem 1. August 2019: für lit a
    (§ 15f Abs 1) und, bei aufrechter Förderung einer geförderten Wohnung, für das Angebot (Abs 2; was ein dennoch gelegtes bewirkt, ist
    offen).

    @key p15c/litb/satz1 -/
def anspruch (vertragsabschluss : Datum) (u : Uebertragung) (o : Objekt) (angebot : Bool) (imKreis : Wertung)
    (gefoerdertAm : Option Datum) (grundkosten : Option (Nat × Nat)) : Anspruch :=
  { litA := if voraussetzungen15b u false false
            then litAStand vertragsabschluss schwelleEinmalbetragCent o u.erstbezug u.stichtag imKreis gefoerdertAm grundkosten else .nein
    litB := if angebot && voraussetzungen15b u false true then
              if nachInkrafttreten2019 vertragsabschluss && o.oeffentlichGefoerdert && o.foerderungAufrechtHeute && imKreis != .ja
              then .offen else .ja
            else .nein }

/-! ## § 15e Abs 1: Antragsfenster -/

/-- In welchem Fenster ein Antrag liegt. -/
inductive Fenster where
  /-- Heutiger § 15e Abs 1 Satz 3: erstes (6. bis 10. Jahr), zweites oder drittes Fenster. -/
  | nummer (n : Nat)
  /-- Vorfassung: nach dem 10. bis 15. Jahr (Z 1 ab Erstbezug, Z 2 ab Vertragsbeginn). -/
  | vorfassung
  /-- § 39 Abs 37 Satz 1: 16. bis 20. Jahr bei älteren Verträgen und aufrechter Förderung. -/
  | uebergang
  | keines
  | offen
  deriving DecidableEq, Repr

/-- § 15e Abs 1 idF vor 2019 (`NOR40080557`): Z 1 nach Ablauf von zehn, höchstens aber fünfzehn Jahren nach Erstbezug (nach dem 10.
    bis einschließlich des 15. Jahrestags), Z 2 im 11. bis 15. Vertragsjahr. -/
def imAltenFenster (anlass : Anlass) (vertragsjahr : Nat) (erstbezug stichtag : Datum) : Bool :=
  match anlass with
  | .erstueberlassungZusicherungNach2000 => Datum.lt (erstbezug.plusJahre 10) stichtag && Datum.le stichtag (erstbezug.plusJahre 15)
  | .spaetereUeberlassungGrundkosten => 11 ≤ vertragsjahr && vertragsjahr ≤ 15
  | .sonstiger => false

/-- Das Fenster nach Vertragszeitpunkt: neue Verträge nach dem heutigen § 15e Abs 1 Satz 3 (6. bis 20. Vertragsjahr); ältere nach der
    Vorfassung und, bei aufrechter Förderung, zusätzlich im 16. bis 20. Jahr (§ 39 Abs 37 Satz 1). Vor dem 1. Oktober 2006 ist nur
    die Verlängerung bestimmt. `vertragsjahr`: 1 = erstes Jahr.

    @key p39/abs37/satz1 -/
def fenster (vertragsabschluss : Datum) (anlass : Anlass) (foerderungAufrecht : Bool) (vertragsjahr : Nat)
    (erstbezug stichtag : Datum) :
    Fenster :=
  if nachInkrafttreten2019 vertragsabschluss then
    if 6 ≤ vertragsjahr && vertragsjahr ≤ 20 then .nummer ((vertragsjahr - 1) / 5) else .keines
  else if anlass == .sonstiger then .keines
  else if 16 ≤ vertragsjahr && vertragsjahr ≤ 20 && foerderungAufrecht then .uebergang
  else if Datum.lt vertragsabschluss ⟨2006, 10, 1⟩ then .offen
  else if imAltenFenster anlass vertragsjahr erstbezug stichtag && foerderungAufrecht then .vorfassung
  else .keines

/-- § 15e Abs 1: Ist ein Antrag (mit der Pflicht der Bauvereinigung, einen Fixpreis anzubieten) zulässig? Heute je Fenster einer
    (`antraegeImFenster`: schon gestellte). Bei der Vorfassung sagt der Text nicht, ob ein zweiter geht (offen). Der Anspruch nach
    § 15c lit a selbst wird nicht geprüft (`anspruch`). Was nach dem 20. Vertragsjahr und vor dem Ablauf des 30. Jahres nach
    Erstbezug gilt, sagt § 15e nicht.

    @key p15e/abs1/satz3 -/
def antragZulaessig (vertragsabschluss : Datum) (anlass : Anlass) (foerderungAufrecht : Bool)
    (vertragsjahr : Nat) (erstbezug stichtag : Datum) (antraegeImFenster : Nat) : Wertung :=
  match fenster vertragsabschluss anlass foerderungAufrecht vertragsjahr erstbezug stichtag with
  | .nummer _ | .uebergang => Wertung.ofBool (antraegeImFenster == 0)
  | .vorfassung => if antraegeImFenster == 0 then .ja else .offen
  | .keines => .nein
  | .offen => .offen

/-- § 15e Abs 1 Satz 1 und 2: Frist für das schriftliche Angebot der Bauvereinigung in Monaten: drei,
    oder eine vereinbarte längere Frist bis höchstens sechs Monate; eine längere Vereinbarung ist
    unzulässig (`none`).

    @key p15e/abs1/satz1 p15e/abs1/satz2 -/
def angebotsfristMonate (vereinbart : Option Nat) : Option Nat :=
  match vereinbart with
  | none => some 3
  | some m => if m ≤ 6 then some (max 3 m) else none

/-- § 15d Abs 2 mit § 18 Abs 3a Z 2: Sind die Einwendungen gegen den Fixpreis rechtzeitig gerichtlich geltend gemacht? Binnen
    „sechs Monaten nach schriftlichem Angebot“. Die Einwendung ist eine Klagehandlung, ein Ende an einem freien Tag rückt; ob nach
    § 126 Abs 2 ZPO oder § 903 ABGB, bleibt offen (`endeZpoOderZivil`, verschieden nur am Karfreitag). Ein Ereignis vor dem Angebot
    wird nicht gesondert ausgeschlossen. -/
def einwendungRechtzeitig (angebot gerichtlich : Datum) : Wertung :=
  (endeZpoOderZivil (argKalender .offen) (Datum.plusMonate angebot 6)).rechtzeitig gerichtlich.toTag

/-- § 15e Abs 3: Ist die schriftliche Erklärung binnen sechs Monaten abgegeben? Eine materiellrechtliche Erklärungsfrist
    (`Regel.zivilrecht`, ein freier letzter Tag rückt). Den Fristbeginn sagt die Bestimmung nicht; er ist ein Parameter. -/
def erklaerungRechtzeitig (fristBeginn erklaertAm : Datum) : Wertung :=
  (Regel.zivilrecht.ende (argKalender .offen) (Datum.plusMonate fristBeginn 6).toTag).rechtzeitig erklaertAm.toTag

/-- § 14d Abs 5 Satz 2 mit § 39 Abs 34 und Abs 36 Satz 3: Zahlungsminderung beim nachträglichen Wohnungseigentumserwerb: 60 vH der nicht
    verbrauchten Erhaltungs- und Verbesserungsbeiträge (Cent, abgerundet), bei Antrag nach § 15e oder Angebot nach § 15c lit b ab
    1. Jänner 2016; für frühere gibt die Funktion nichts an (none).

    @key p39/abs34 -/
def evbAnrechnung (antragOderAngebot : Datum) (nichtVerbrauchtCent : Nat) : Option Nat :=
  if Datum.le ⟨2016, 1, 1⟩ antragOderAngebot then some (nichtVerbrauchtCent * 60 / 100) else none

theorem evb_anrechnung_le (d : Datum) (n a : Nat) (h : evbAnrechnung d n = some a) : a ≤ n := by
  unfold evbAnrechnung at h
  split at h
  · simp only [Option.some.injEq] at h; omega
  · exact absurd h (by simp)

/-- Grenztage des § 39 Abs 34: Antrag oder Angebot ab 1. Jänner 2016 mit 60 vH, am 31. Dezember 2015 nicht. -/
theorem evb_anrechnung_grenzen :
    evbAnrechnung ⟨2016, 1, 1⟩ 10000 = some 6000 ∧ evbAnrechnung ⟨2015, 12, 31⟩ 10000 = none ∧
    evbAnrechnung ⟨2026, 1, 1⟩ 101 = some 60 := by decide

/-- Bei neuen Verträgen kein Antrag vor dem sechsten Vertragsjahr. -/
theorem kein_antrag_vor_jahr_6 (d : Datum) (hd : nachInkrafttreten2019 d = true) (x : Anlass) (f : Bool) (n : Nat) (e t : Datum) (a : Nat) (h : n ≤ 5) :
    antragZulaessig d x f n e t a = .nein := by
  unfold antragZulaessig fenster
  rw [ite_eq_left hd, ite_eq_right (by simp; omega)]

/-- Bei neuen Verträgen kein Antrag nach dem zwanzigsten Vertragsjahr. -/
theorem kein_antrag_nach_jahr_20 (d : Datum) (hd : nachInkrafttreten2019 d = true) (x : Anlass) (f : Bool) (n : Nat) (e t : Datum) (a : Nat)
    (h : 20 < n) : antragZulaessig d x f n e t a = .nein := by
  unfold antragZulaessig fenster
  rw [ite_eq_left hd, ite_eq_right (by simp; omega)]

/-- Bei neuen Verträgen ist im 6. bis 20. Vertragsjahr genau dann ein Antrag zulässig, wenn im Fenster noch keiner gestellt wurde. -/
theorem fenster_genau_6_bis_20 (d : Datum) (hd : nachInkrafttreten2019 d = true) (x : Anlass) (f : Bool) (n : Nat) (e t : Datum) (a : Nat)
    (h6 : 6 ≤ n) (h20 : n ≤ 20) : antragZulaessig d x f n e t a = .ja ↔ a = 0 := by
  have hn : (decide (6 ≤ n) && decide (n ≤ 20)) = true := by simp [h6, h20]
  unfold antragZulaessig fenster
  rw [ite_eq_left hd, ite_eq_left hn]
  cases a <;> simp [Wertung.ofBool]

/-- Jedes der drei heutigen Fenster umfasst fünf Vertragsjahre: 6 bis 10, 11 bis 15, 16 bis 20. -/
theorem fenster_grenzen :
    let f := fun n => fenster ⟨2019, 8, 1⟩ .sonstiger false n beispielErstbezug beispielErstbezug
    f 5 = .keines ∧ f 6 = .nummer 1 ∧ f 10 = .nummer 1 ∧ f 11 = .nummer 2 ∧ f 15 = .nummer 2 ∧ f 16 = .nummer 3 ∧
    f 20 = .nummer 3 ∧ f 21 = .keines := by decide +kernel

/-- Grenztage: ein Vertrag vom 31. Juli 2019 läuft noch nach der Vorfassung, vom 1. August 2019 nach der neuen; vor 2006 ist im
    11. Jahr offen, die Verlängerung im 16. Jahr gilt trotzdem. -/
theorem altvertrag_grenztage :
    fenster ⟨2019, 7, 31⟩ .spaetereUeberlassungGrundkosten true 8 beispielErstbezug (nachErstbezug 90) = .keines ∧
    fenster ⟨2019, 8, 1⟩ .spaetereUeberlassungGrundkosten true 8 beispielErstbezug (nachErstbezug 90) = .nummer 1 ∧
    fenster ⟨2006, 9, 30⟩ .spaetereUeberlassungGrundkosten true 11 beispielErstbezug (nachErstbezug 150) = .offen ∧
    fenster ⟨2006, 10, 1⟩ .spaetereUeberlassungGrundkosten true 11 beispielErstbezug (nachErstbezug 150) = .vorfassung ∧
    fenster ⟨2006, 9, 30⟩ .spaetereUeberlassungGrundkosten true 16 beispielErstbezug (nachErstbezug 200) = .uebergang ∧
    fenster ⟨2006, 9, 30⟩ .spaetereUeberlassungGrundkosten false 16 beispielErstbezug (nachErstbezug 200) = .offen ∧
    fenster ⟨2006, 9, 30⟩ .sonstiger true 16 beispielErstbezug (nachErstbezug 200) = .keines ∧
    antragZulaessig ⟨2006, 10, 1⟩ .erstueberlassungZusicherungNach2000 true 11 beispielErstbezug (nachErstbezug 150) 0 = .ja := by decide +kernel

/-- Die Fenster der Vorfassung und die Verlängerung, beidseitig. -/
theorem altes_fenster_grenzen :
    let z1 := fun n t => fenster ⟨2010, 1, 1⟩ .erstueberlassungZusicherungNach2000 true n beispielErstbezug t
    let z2 := fun n => fenster ⟨2010, 1, 1⟩ .spaetereUeberlassungGrundkosten true n beispielErstbezug beispielErstbezug
    z1 10 ⟨2010, 1, 15⟩ = .keines ∧ z1 10 ⟨2010, 1, 16⟩ = .vorfassung ∧ z1 14 ⟨2015, 1, 15⟩ = .vorfassung ∧ z1 14 ⟨2015, 1, 16⟩ = .keines ∧
    z2 10 = .keines ∧ z2 11 = .vorfassung ∧ z2 15 = .vorfassung ∧ z2 16 = .uebergang ∧ z2 20 = .uebergang ∧ z2 21 = .keines ∧
    fenster ⟨2010, 1, 1⟩ .spaetereUeberlassungGrundkosten false 11 beispielErstbezug beispielErstbezug = .keines ∧
    fenster ⟨2010, 1, 1⟩ .spaetereUeberlassungGrundkosten false 16 beispielErstbezug beispielErstbezug = .keines := by decide +kernel

/-- Nach Ablauf des 30. Jahres (nach dem 30. Jahrestag des Erstbezugs) gibt es keinen Anspruch nach lit a. -/
theorem litA_nach_30_jahren_nie (s : Nat) (o : Objekt) (e t : Datum) (h : Datum.lt (e.plusJahre 30) t = true) :
    litA s o e t = false := by
  simp [litA, Datum.le_eq_false_of_lt _ _ h]

/-- Lit a (heutige Fassung) verlangt alles zugleich: Fehlt eine Voraussetzung, gibt es keinen Anspruch nach lit a. -/
theorem litA_verlangt_alles (s : Nat) (o : Objekt) (e t : Datum) (h : litA s o e t = true) :
    o.oeffentlichGefoerdert = true ∧ o.foerderungBeiAbschluss = true ∧ s < o.einmalbetragCentJeM2 ∧
    (o.geschaeftsraum = true ∨ 40 < o.nutzflaecheM2) ∧ o.anlass ≠ .sonstiger ∧ Datum.le t (e.plusJahre 30) = true := by
  simp [litA] at h
  grind

/-- Nach Abs 3 ist lit c im Fall des § 15c lit b nicht anzuwenden: Wer nur Bauberechtigte ist, kann bei
    verbindlichem Angebot übertragen, sonst nicht. -/
theorem bauberechtigte_litB (u : Uebertragung) (h : u.nurBauberechtigt = true) :
    voraussetzungen15b u false false = false ∧
    (voraussetzungen15b u false true = true ↔ voraussetzungen15b { u with nurBauberechtigt := false } false false = true) := by
  constructor
  · simp [voraussetzungen15b, h]
  · simp [voraussetzungen15b]

/-- Die Erleichterung des Abs 3 hilft nur dem Anspruch aus dem Angebot: Ist die Bauvereinigung bloß Bauberechtigte, gibt es nie einen
    Anspruch nach lit a, auch nicht mit Angebot. -/
theorem bauberechtigte_nur_litB (d : Datum) (u : Uebertragung) (o : Objekt) (a : Bool) (w : Wertung) (g : Option Datum)
    (k : Option (Nat × Nat)) (h : u.nurBauberechtigt = true) : (anspruch d u o a w g k).litA = .nein := by
  simp [anspruch, voraussetzungen15b, h]

/-- Außerhalb des Kreises gibt es bei neuen Verträgen nie einen Anspruch nach lit a. -/
theorem ausser_kreis_kein_litA (d : Datum) (hd : nachInkrafttreten2019 d = true) (u : Uebertragung) (o : Objekt) (a : Bool)
    (g : Option Datum) (k : Option (Nat × Nat)) : (anspruch d u o a .nein g k).litA = .nein := by
  have h15 : litAStand15c d schwelleEinmalbetragCent o u.erstbezug u.stichtag .nein = .nein := by
    simp only [litAStand15c, ite_eq_left hd]; split <;> rfl
  have h21 : litAMit21a d o u.erstbezug u.stichtag .nein = .nein := by
    simp only [litAMit21a, ite_eq_left hd]; split <;> simp
  simp only [anspruch]
  split
  · simp only [litAStand, h15, h21]
    cases stand21a o g k <;> simp [Wertung.oder]
  · rfl

/-- Bei älteren Verträgen spielt der Personenkreis keine Rolle (§ 39 Abs 37 Satz 2). -/
theorem altvertrag_ohne_personenkreis (d : Datum) (hd : nachInkrafttreten2019 d = false) (u : Uebertragung) (o : Objekt) (a : Bool)
    (w w' : Wertung) (g : Option Datum) (k : Option (Nat × Nat)) : anspruch d u o a w g k = anspruch d u o a w' g k := by
  simp [anspruch, litAStand, litAStand15c, litAMit21a, hd]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Eine geförderte Wohnung mit 70 m², aufrechter Förderung und 200 Euro je m² Einmalbetrag bei
    Erstüberlassung (Zusicherung nach dem 30. Juni 2000); der Betrag liegt auch weit über der heutigen
    valorisierten Schwelle. -/
def beispielObjekt : Objekt where
  nutzflaecheM2 := 70
  oeffentlichGefoerdert := true
  foerderungBeiAbschluss := true
  foerderungAufrechtHeute := true
  einmalbetragCentJeM2 := 20000
  anlass := .erstueberlassungZusicherungNach2000

/-- Voraussetzungen des § 15b: seit 17 Jahren (204 Monate) in Miete, Übernahme und Preis in Ordnung. -/
def beispielUebertragung : Uebertragung where
  erstUeberlassungMiete := true
  erstbezug := beispielErstbezug
  stichtag := nachErstbezug 204
  erwerberUebernimmt := true
  preisAngemessen := true

/-- Neue Verträge: nach 17 Jahren lit a; nach 35 Jahren ohne Angebot nichts, mit Angebot lit b; beides, wenn das Angebot früh kommt;
    ohne Voraussetzung nach § 15b nichts; außerhalb des Kreises kein lit a, das Angebot bei aufrechter Förderung offen. -/
theorem anspruch_beispiele :
    let d : Datum := ⟨2019, 8, 1⟩
    anspruch d beispielUebertragung beispielObjekt false .ja (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.ja, .nein⟩ ∧
    anspruch d beispielUebertragung beispielObjekt true .ja (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.ja, .ja⟩ ∧
    anspruch d { beispielUebertragung with stichtag := nachErstbezug 420 } beispielObjekt false .ja (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.nein, .nein⟩ ∧
    anspruch d { beispielUebertragung with stichtag := nachErstbezug 420 } beispielObjekt true .ja (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.nein, .ja⟩ ∧
    anspruch d { beispielUebertragung with preisAngemessen := false } beispielObjekt true .ja (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.nein, .nein⟩ ∧
    anspruch d beispielUebertragung beispielObjekt true .nein (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.nein, .offen⟩ ∧
    anspruch d beispielUebertragung beispielObjekt true .offen (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.offen, .offen⟩ ∧
    anspruch d beispielUebertragung { beispielObjekt with foerderungAufrechtHeute := false } true .nein (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.nein, .ja⟩ ∧
    anspruch d beispielUebertragung { beispielObjekt with oeffentlichGefoerdert := false } true .nein (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.nein, .ja⟩ := by
  decide +kernel

/-- Ältere Verträge: keine Grenze von 30 Jahren und keine von 40 m², aber Förderung heute aufrecht; Grenztage 2002 und 2019. -/
theorem anspruch_altvertrag_beispiele :
    let spaet := { beispielUebertragung with stichtag := nachErstbezug 420 }
    let klein := { beispielObjekt with nutzflaecheM2 := 38 }
    anspruch ⟨2019, 7, 31⟩ spaet klein false .nein (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.ja, .nein⟩ ∧
    anspruch ⟨2019, 8, 1⟩ spaet klein false .ja (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.nein, .nein⟩ ∧
    anspruch ⟨2010, 1, 1⟩ spaet { beispielObjekt with foerderungAufrechtHeute := false } false .ja (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.nein, .nein⟩ ∧
    anspruch ⟨2010, 1, 1⟩ spaet { beispielObjekt with foerderungBeiAbschluss := false } false .ja (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.ja, .nein⟩ ∧
    anspruch ⟨2002, 1, 1⟩ spaet beispielObjekt false .ja (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.ja, .nein⟩ ∧
    anspruch ⟨2001, 12, 31⟩ spaet beispielObjekt false .ja (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.offen, .nein⟩ ∧
    anspruch ⟨2010, 1, 1⟩ spaet beispielObjekt true .nein (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.ja, .ja⟩ := by decide +kernel

/-- § 39 Abs 21a: Ein Einmalbetrag unter der Schwelle schadet nicht, wenn die Grundkosten überwiegend eingehoben sind; ohne die
    Angaben ist es offen, nur bei Förderung bis 31. Dezember 1993 nein. Fehlt eine andere Voraussetzung des lit a, ist offen, ob sie
    auch hier gilt; der Personenkreis gilt. Die Fristen und die Hälfte als Grenze. -/
theorem abs21a_anspruch :
    let d : Datum := ⟨2019, 8, 1⟩
    let o := { beispielObjekt with einmalbetragCentJeM2 := 100 }
    let u := beispielUebertragung
    let lit := fun o k f g => (anspruch d u o false k f g).litA
    lit o .ja (some ⟨1995, 1, 1⟩) (some (1000, 501)) = .ja ∧ lit o .ja (some ⟨1995, 1, 1⟩) (some (1000, 500)) = .nein ∧
    lit o .ja (some ⟨1993, 12, 31⟩) (some (1000, 1000)) = .nein ∧ lit o .ja (some ⟨1993, 12, 31⟩) none = .nein ∧
    lit o .ja (some ⟨1995, 1, 1⟩) none = .offen ∧ lit o .ja none none = .offen ∧
    lit o .nein (some ⟨1995, 1, 1⟩) (some (1000, 501)) = .nein ∧ lit o .offen (some ⟨1995, 1, 1⟩) (some (1000, 501)) = .offen ∧
    lit { o with nutzflaecheM2 := 38 } .ja (some ⟨1995, 1, 1⟩) (some (1000, 501)) = .offen ∧
    lit { o with oeffentlichGefoerdert := false } .ja (some ⟨1995, 1, 1⟩) (some (1000, 501)) = .nein ∧
    lit beispielObjekt .ja none none = .ja ∧
    (anspruch ⟨2010, 1, 1⟩ u o false .ja (some ⟨1995, 1, 1⟩) (some (1000, 501))).litA = .ja ∧
    (anspruch ⟨2010, 1, 1⟩ u { o with foerderungAufrechtHeute := false } false .ja (some ⟨1995, 1, 1⟩) (some (1000, 501))).litA = .offen ∧
    (anspruch ⟨2001, 1, 1⟩ u o false .ja (some ⟨1995, 1, 1⟩) (some (1000, 501))).litA = .offen ∧
    frist21aJahre ⟨1993, 12, 31⟩ = none ∧ frist21aJahre ⟨1994, 1, 1⟩ = some 3 ∧ frist21aJahre ⟨1999, 8, 31⟩ = some 3 ∧
    frist21aJahre ⟨1999, 9, 1⟩ = some 5 ∧ frist21aJahre ⟨2000, 6, 30⟩ = some 5 ∧ frist21aJahre ⟨2000, 7, 1⟩ = some 3 ∧
    anspruch21a ⟨1995, 1, 1⟩ 1000 501 = .ja ∧ anspruch21a ⟨1995, 1, 1⟩ 1000 500 = .offen ∧
    anspruch21a ⟨1993, 1, 1⟩ 1000 1000 = .offen ∧ stundungsZinsen21a ⟨1999, 9, 1⟩ = .nein ∧
    stundungsZinsen21a ⟨1995, 1, 1⟩ = .offen := by decide +kernel

/-- § 39 Abs 21a mit den Grenzen des lit a: bis zum 360. Monat (danach offen); vor dem 1. Jänner 2002 offen. -/
theorem abs21a_grenzen :
    let o := { beispielObjekt with einmalbetragCentJeM2 := 100 }
    let lit := fun v m => (anspruch v { beispielUebertragung with stichtag := nachErstbezug m } o false .ja (some ⟨1995, 1, 1⟩)
      (some (1000, 501))).litA
    lit ⟨2019, 8, 1⟩ 360 = .ja ∧ lit ⟨2019, 8, 1⟩ 361 = .offen ∧ lit ⟨2002, 1, 1⟩ 204 = .ja ∧
    lit ⟨2001, 12, 31⟩ 204 = .offen ∧
    (let flaeche := fun n => (anspruch ⟨2019, 8, 1⟩ beispielUebertragung { o with nutzflaecheM2 := n } false .ja
        (some ⟨1995, 1, 1⟩) (some (1000, 501))).litA
     flaeche 40 = .offen ∧ flaeche 41 = .ja) := by decide +kernel

/-- Grenzen: 41 m² genügen, ein Cent über 50 Euro genügt (in der Vorfassung nicht genau 50 Euro); `anspruch` rechnet mit der
    Nominalschwelle; das Angebot braucht die Voraussetzungen des § 15b; die Fenster der Vorfassung für sich. -/
theorem grenzen_beispiele :
    litA schwelleEinmalbetragCent { beispielObjekt with nutzflaecheM2 := 41 } beispielErstbezug (nachErstbezug 204) = true ∧
    litA schwelleEinmalbetragCent { beispielObjekt with einmalbetragCentJeM2 := 5001 } beispielErstbezug (nachErstbezug 204) = true ∧
    litAVorfassung schwelleEinmalbetragCent { beispielObjekt with einmalbetragCentJeM2 := 5000 } = false ∧
    litAVorfassung schwelleEinmalbetragCent { beispielObjekt with einmalbetragCentJeM2 := 5001 } = true ∧
    (anspruch ⟨2019, 8, 1⟩ beispielUebertragung { beispielObjekt with einmalbetragCentJeM2 := 6000 } false .ja (some ⟨2008, 1, 1⟩) (some (1000, 0))).litA = .ja ∧
    (anspruch ⟨2019, 8, 1⟩ { beispielUebertragung with stichtag := nachErstbezug 60 } beispielObjekt true .ja (some ⟨2008, 1, 1⟩) (some (1000, 0))).litB = .nein ∧
    imAltenFenster .spaetereUeberlassungGrundkosten 15 beispielErstbezug beispielErstbezug = true ∧ imAltenFenster .spaetereUeberlassungGrundkosten 16 beispielErstbezug beispielErstbezug = false ∧
    imAltenFenster .sonstiger 12 beispielErstbezug (nachErstbezug 150) = false ∧
    antragZulaessig ⟨2006, 9, 30⟩ .spaetereUeberlassungGrundkosten true 11 beispielErstbezug (nachErstbezug 150) 0 = .offen := by decide +kernel

/-- Beispielperson mit Aufenthalt und Zeugnis. -/
def beispielPerson : Person := ⟨false, none, some ⟨2020, 5, 1⟩, true, false⟩

/-- § 8 Abs 4: „mehr als fünf Jahre“ (der Jahrestag genügt nicht); Zeugnis oder Befreiung; Staatsbürgerschaft und Gleichstellung genügen. -/
theorem personenkreis15f_beispiele :
    imPersonenkreis beispielPerson ⟨2025, 5, 2⟩ = true ∧ imPersonenkreis beispielPerson ⟨2025, 5, 1⟩ = false ∧
    imPersonenkreis { beispielPerson with pruefungszeugnis := false } ⟨2026, 1, 1⟩ = false ∧
    imPersonenkreis { beispielPerson with pruefungszeugnis := false, zeugnisbefreit := true } ⟨2026, 1, 1⟩ = true ∧
    imPersonenkreis { beispielPerson with aufenthaltSeit := none } ⟨2026, 1, 1⟩ = false ∧
    imPersonenkreis { beispielPerson with aufenthaltSeit := none, oesterreichischeStaatsbuergerschaft := true } ⟨2026, 1, 1⟩ = true ∧
    imPersonenkreis { beispielPerson with aufenthaltSeit := none, gleichgestellt := some .ewr } ⟨2026, 1, 1⟩ = true := by decide +kernel

/-- Bloß Bauberechtigte mit Angebot: nur lit b, obwohl die Voraussetzungen der lit a sonst erfüllt wären. -/
example : anspruch ⟨2019, 8, 1⟩ { beispielUebertragung with nurBauberechtigt := true } beispielObjekt true .ja (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.nein, .ja⟩ ∧
    anspruch ⟨2019, 8, 1⟩ { beispielUebertragung with nurBauberechtigt := true } beispielObjekt false .ja (some ⟨2008, 1, 1⟩) (some (1000, 0)) = ⟨.nein, .nein⟩ := by
  decide +kernel

/-- Fehlende Voraussetzungen der lit a: 40 m² (nicht mehr als 40), Einmalbetrag genau 50 Euro (nicht
    mehr als 50), nicht gefördert; als Geschäftsraum entfällt die Flächengrenze. -/
example : litA schwelleEinmalbetragCent { beispielObjekt with nutzflaecheM2 := 40 } beispielErstbezug (nachErstbezug 204) = false ∧
    litA schwelleEinmalbetragCent { beispielObjekt with geschaeftsraum := true, nutzflaecheM2 := 30 } beispielErstbezug (nachErstbezug 204) = true ∧
    litA schwelleEinmalbetragCent { beispielObjekt with einmalbetragCentJeM2 := 5000 } beispielErstbezug (nachErstbezug 204) = false ∧
    litA schwelleEinmalbetragCent { beispielObjekt with oeffentlichGefoerdert := false } beispielErstbezug (nachErstbezug 204) = false ∧
    litA schwelleEinmalbetragCent { beispielObjekt with anlass := .sonstiger } beispielErstbezug (nachErstbezug 204) = false ∧
    litA schwelleEinmalbetragCent { beispielObjekt with anlass := .spaetereUeberlassungGrundkosten } beispielErstbezug (nachErstbezug 204) = true ∧
    litA schwelleEinmalbetragCent beispielObjekt beispielErstbezug (nachErstbezug 360) = true ∧ litA schwelleEinmalbetragCent beispielObjekt beispielErstbezug (nachErstbezug 361) = false := by
  decide

/-- Mit der Schwelle ab 1. April 2026 (95,17 Euro): 95,17 Euro genau reichen nicht (nicht mehr als), 95,18 Euro
    schon; 60 Euro, die über der alten Nominalschwelle von 50 Euro liegen, reichen nicht mehr. -/
example : litA schwelleEinmalbetragCent2026 { beispielObjekt with einmalbetragCentJeM2 := 9517 } beispielErstbezug (nachErstbezug 204) = false ∧
    litA schwelleEinmalbetragCent2026 { beispielObjekt with einmalbetragCentJeM2 := 9518 } beispielErstbezug (nachErstbezug 204) = true ∧
    litA schwelleEinmalbetragCent2026 { beispielObjekt with einmalbetragCentJeM2 := 6000 } beispielErstbezug (nachErstbezug 204) = false ∧
    litA schwelleEinmalbetragCent { beispielObjekt with einmalbetragCentJeM2 := 6000 } beispielErstbezug (nachErstbezug 204) = true := by decide

/-- Abs 2 und 3: Übertragung innerhalb von fünf Jahren geht nur an eine gemeinnützige Bauvereinigung;
    bloß Bauberechtigte nur bei lit b oder an eine Bauvereinigung. -/
example :
    voraussetzungen15b { beispielUebertragung with stichtag := nachErstbezug 60 } false false = false ∧
    voraussetzungen15b { beispielUebertragung with stichtag := nachErstbezug 60 } true false = true ∧
    voraussetzungen15b { beispielUebertragung with stichtag := nachErstbezug 61 } false false = true ∧
    voraussetzungen15b { beispielUebertragung with stichtag := ⟨2005, 1, 15⟩ } false false = false ∧
    voraussetzungen15b { beispielUebertragung with stichtag := ⟨2005, 1, 16⟩ } false false = true ∧
    voraussetzungen15b { beispielUebertragung with nurBauberechtigt := true } false false = false ∧
    voraussetzungen15b { beispielUebertragung with nurBauberechtigt := true } false true = true ∧
    voraussetzungen15b { beispielUebertragung with nurBauberechtigt := true } true false = true := by decide

/-- Antragsfenster bei neuen Verträgen: im 8. Vertragsjahr zulässig, ein zweiter Antrag im selben Fenster nicht; im 5. und 21. Jahr gar
    nicht; bei der Vorfassung ist ein zweiter offen. -/
example :
    let n := fun j a => antragZulaessig ⟨2019, 9, 1⟩ .sonstiger false j beispielErstbezug (nachErstbezug 90) a
    let alt := fun j a => antragZulaessig ⟨2010, 1, 1⟩ .spaetereUeberlassungGrundkosten true j beispielErstbezug (nachErstbezug 90) a
    n 8 0 = .ja ∧ n 9 1 = .nein ∧ n 5 0 = .nein ∧ n 21 0 = .nein ∧ n 11 0 = .ja ∧
    alt 11 0 = .ja ∧ alt 11 1 = .offen ∧ alt 16 0 = .ja ∧ alt 16 1 = .nein ∧ alt 8 0 = .nein := by decide +kernel

/-- Angebotsfrist: drei Monate; vereinbart bis sechs zulässig, sieben unzulässig. -/
example : angebotsfristMonate none = some 3 ∧ angebotsfristMonate (some 6) = some 6 ∧
    angebotsfristMonate (some 2) = some 3 ∧ angebotsfristMonate (some 7) = none := by decide

/-- § 15d Abs 2: Angebot am 10. 3. 2027, der 10. 9. 2027 (Freitag) ist der letzte Tag; Angebot am 11. 3. 2027, der 11. 9. ist ein
    Samstag, das Ende rückt auf Montag, 13. 9. Beide Grenztage, für die Erklärung nach § 15e Abs 3 ebenso. -/
theorem fixpreis_fristen :
    einwendungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 9, 10⟩ = .ja ∧ einwendungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 9, 11⟩ = .nein ∧
    einwendungRechtzeitig ⟨2027, 3, 11⟩ ⟨2027, 9, 13⟩ = .ja ∧ einwendungRechtzeitig ⟨2027, 3, 11⟩ ⟨2027, 9, 14⟩ = .nein ∧
    erklaerungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 9, 10⟩ = .ja ∧ erklaerungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 9, 11⟩ = .nein ∧
    erklaerungRechtzeitig ⟨2027, 3, 11⟩ ⟨2027, 9, 13⟩ = .ja ∧ erklaerungRechtzeitig ⟨2027, 3, 11⟩ ⟨2027, 9, 14⟩ = .nein := by
  decide +kernel

/-- Endet eine der beiden Sechsmonatsfristen am Karfreitag (26. März 2027), ist der folgende Ostermontag offen. -/
theorem fixpreis_fristen_karfreitag :
    einwendungRechtzeitig ⟨2026, 9, 26⟩ ⟨2027, 3, 29⟩ = .offen ∧ erklaerungRechtzeitig ⟨2026, 9, 26⟩ ⟨2027, 3, 29⟩ = .offen := by
  decide +kernel

/-- 60 vH von 1000 Euro nicht verbrauchter Beiträge sind 600 Euro. -/
example : evbAnrechnung ⟨2026, 1, 1⟩ 100000 = some 60000 := by decide

end AustrianLawLean.WGG.Eigentum
