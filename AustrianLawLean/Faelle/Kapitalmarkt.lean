import AustrianLawLean.KMG.Prospektpflicht
import AustrianLawLean.KMG.Prospektverfahren
import AustrianLawLean.WAG.Kundeneinstufung
import AustrianLawLean.WAG.Beratung
import AustrianLawLean.WAG.Kosten
import AustrianLawLean.WAG.Aufzeichnung
import AustrianLawLean.BoerseG.Beteiligungen
import AustrianLawLean.BoerseG.Strafen
import AustrianLawLean.VAG.Grossrisiken
import AustrianLawLean.VAG.Mindestkapital

/-!
# Fall: Der Windpark, die Holz GmbH und die Fünf-Prozent-Schwelle

Der Fall ist frei erfunden (fiktiv); Personen, Unternehmen, Orte und Zahlen sind angenommen.

## Sachverhalt

Die Waldviertler Windkraft GmbH & Co KG will Anlegern eine Beteiligung (eine Veranlagung) im Gesamtwert von 1,5 Millionen Euro öffentlich anbieten. In den letzten sieben Jahren hat sie schon Veranlagungen
nach der kleinen Ausnahme für weniger als zwei Millionen Euro ausgegeben, von denen noch 3,6 Millionen Euro aushaften. Den Prospekt legt sie der FMA im Jänner 2027 vor, am Montag, dem 4. Jänner 2027 (der 6. Jänner ist ein Feiertag); die FMA billigt ihn am spätestmöglichen Tag; das Angebot soll am Montag, dem 8. Februar 2027, beginnen.
Die Anlegerin Eva, Verbraucherin, erwirbt Anteile für 10 000 Euro und trägt 150 Euro Spesen und 320 Euro Zinsen; sie erleidet einen Schaden von 11 000 Euro. Der Prospekt wird erst am 1. März 2027 veröffentlicht.

Die Mühlviertler Holz GmbH hat 25 Millionen Euro Bilanzsumme, 38 Millionen Euro Nettoumsatz, 2,5 Millionen Euro Eigenmittel und 180 Arbeitnehmer; sie ist Kundin einer Bank und lässt sich bei einem Feuerrisiko (Zweig Z 8 der Anlage A) versichern.
Johanna, eine Privatanlegerin, hat ein Wertpapierportfolio samt Bankguthaben von 600 000 Euro und tätigt im Schnitt zwölf Geschäfte je Quartal; sie beantragt die Behandlung als professionelle Kundin und erfüllt die Formalien.
Für Johannas Beratung berechnet die Bank 120 Euro Wertpapierdienstleistung, 35 Euro Nebendienstleistung, 250 Euro Beratung und 400 Euro Produktkosten; Dritte zahlen der Bank 90 Euro. Die letzte Kosteninformation hat sie am 9. Dezember 2026 erhalten.
Die Bank zeichnet Telefongespräche auf; die erste Aufzeichnung ist vom 9. Dezember 2026. Von 100 Millionen Euro Kundengeldern hat sie 25 Millionen Euro bei einem Kreditinstitut derselben Unternehmensgruppe.

Karl hält 9 990 von 100 000 Stimmrechten (9,99 vH) einer börsennotierten AG mit Sitz in Österreich und hat vor einiger Zeit zuletzt 5 000 gemeldet (5 vH). Er erwirbt zehn Aktien und hält 10 000 Stimmrechte (10 vH).
Er meldet das nicht und hat aus dem Verstoß einen Nutzen von 1,5 Millionen Euro gezogen.

Ein Nicht-Lebensversicherer, der auch Risiken des Zweigs Z 13 der Anlage A deckt, hat eine errechnete Mindestkapitalanforderung von 3 Millionen Euro und anrechenbare Basiseigenmittel von 3,9 Millionen Euro.

Braucht die Windkraft GmbH & Co KG einen Prospekt? Bis wann muss die FMA entscheiden, bis wann der Prospekt veröffentlicht sein, und bis wann gilt er? Wie viel kann Eva ersetzt verlangen, und kann sie vom Erwerb zurücktreten?
Wie wird die Holz GmbH eingestuft, und ist ihr Risiko ein Großrisiko? Ist Johanna professionelle Kundin? Was kostet die Beratung insgesamt, wann ist die nächste Kosteninformation fällig, bis wann sind die Aufzeichnungen aufzubewahren und ist die Konzerngrenze eingehalten?
Muss Karl melden, welche Stimmrechte ruhen und was ist die Strafobergrenze? Ist der Versicherer bedeckt?

## Was der Fall zeigt

* **Prospektpflicht (`windpark_prospektpflicht`):** Die Ausnahme des § 3 Abs 1 Z 3 KMG 2019 trifft nur zu, wenn zusätzlich die fünf Millionen Euro über sieben Jahre nicht überschritten werden (§ 3 Abs 3): 3,6 Millionen Euro aushaftend plus 1,5 Millionen Euro sind 5,1 Millionen Euro; die Ausnahme greift nicht.
  Weil weniger als zwölf Millionen Euro binnen zwölf Monaten angeboten werden, genügt ein Prospekt nach Anlage D (vereinfacht) statt der Anlage A (§ 5 Abs 3). Mit aushaftenden 3 Millionen Euro (4,5 Millionen Euro mit dem neuen Angebot) wäre das Angebot befreit. Richtet es sich nur an qualifizierte Anleger, ist es unabhängig vom Betrag befreit (Z 4, hier mit drei Millionen Euro).
* **Verfahren und Haftung ab 2027 (`windpark_verfahren_2027`):** Hier gilt die Fassung ab 1. Jänner 2027 (BGBl. I Nr. 27/2026). Die FMA entscheidet binnen zehn Arbeitstagen, also bis Dienstag, 19. Jänner 2027 (Feiertag am 6. Jänner; Lesart:
  Arbeitstage Montag bis Freitag ohne Feiertage; bei einem Emittenten, der noch keine Veranlagungen angeboten hat, wären es 20); der Prospekt muss am letzten Arbeitstag vor Angebotsbeginn, Freitag, 5. Februar 2027, veröffentlicht sein; die Billigung gilt zwölf Monate, bis 19. Jänner 2028.
  Evas Ersatz ohne Vorsatz ist durch Erwerbspreis plus Spesen plus Zinsen begrenzt: 10 470 Euro statt 11 000 Euro Schaden (§ 22 Abs 6); bei Vorsatz gilt die Grenze nicht. Wird der Prospekt erst nach dem Angebot veröffentlicht, kann Eva als Verbraucherin binnen einer Woche nach der Veröffentlichung zurücktreten (bis 8. März 2027; der 9. März ist zu spät, § 21).
  Die Haftung des Prospektkontrollors nach § 22 Abs 1 Z 3 entfällt ab 2027.
* **Einstufung (`kundeneinstufung`):** Die Holz GmbH erfüllt zwei von drei Eigenschaften (Bilanzsumme ab 20 Millionen Euro, Eigenmittel ab 2 Millionen Euro), nicht den Nettoumsatz (40 Millionen Euro); sie ist professionelle Kundin kraft Gesetzes (§ 66 Abs 2 Z 2 WAG 2018) und,
  wenn sie das höhere Schutzniveau nach Abs 4 vereinbart, nicht. Johanna erfüllt auf Antrag zwei der Kriterien (zwölf Geschäfte je Quartal, über 500 000 Euro Portfolio) und wird professionelle Kundin (§ 67 Abs 2); bei einem Portfolio von genau 500 000 Euro wäre es nur ein Kriterium. Als professionelle Kundin ist sie qualifizierte Anlegerin im Sinn des KMG (§ 1 Abs 1 Z 6).
* **Beratung, Kosten, Aufzeichnung (`beratung_kosten_aufzeichnung`):** Die Gesamtkosten von Johannas Beratung sind 805 Euro ohne die 90 Euro Zahlungen Dritter und 895 Euro mit ihnen (der Wortlaut des § 48 Abs 1 Z 3 entscheidet das nicht ausdrücklich, das Modell rechnet beide); die nächste Kosteninformation ist spätestens am 9. Dezember 2027 fällig (§ 48 Abs 1 Z 3). Die Erklärung zur Geeignetheit gilt bei Anlageberatung von Privatkunden (§ 60 Abs 2), bei der Holz GmbH als professioneller Kundin entfällt die Analyse einer Umschichtung (§ 56 Abs 4),
  außer sie erklärt, die Ausnahme nicht zu wollen. Die Aufzeichnung vom 9. Dezember 2026 ist bis 9. Dezember 2031 aufzubewahren (§ 33 Abs 9, Lesart zum Fristbeginn); 25 vH der Kundengelder im Konzern überschreiten die Grenze von 20 vH (§ 40 Abs 8), 20 vH wären erlaubt.
* **Beteiligungspublizität und Strafen (`karl_beteiligung`):** Das Erreichen von 10 vH ist eine Meldeschwelle (§ 130 Abs 1 BörseG 2018). Unterlassen: Es ruhen 5 000 Stimmrechte (Differenz zum letzten gemeldeten Anteil, § 137 Abs 1), auch bei Nachholen in zwei Handelstagen, weil die nicht gemeldeten Stimmrechte 3 vH erreichen (Abs 2; Lesart, siehe `BoerseG.Beteiligungen`).
  Die Strafobergrenze für Karl nach § 141 ist die höhere von zwei Millionen Euro und dem Zweifachen des Nutzens: 3 Millionen Euro (§ 141: „höher“ ausdrücklich).
* **Versicherungsaufsicht (`versicherung_grossrisiko_mindestkapital`):** Die Holz GmbH überschreitet bei einem Risiko des Zweigs Z 8 die Obergrenzen für Bilanzsumme (6,6 Millionen Euro) und Nettoumsatz (13,6 Millionen Euro): Großrisiko (§ 5 Z 34 lit c VAG 2016).
  Der Versicherer mit Risiken der Zweige 10 bis 15 hat eine absolute Untergrenze von 4 Millionen Euro (§ 193 Abs 2 Z 1): 3 Millionen Euro errechnet gelten nicht, 3,9 Millionen Euro Eigenmittel decken die 4 Millionen Euro nicht.

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: Kapitalmarktgesetz 2019 § 1 (`NOR40216513`, ab 1. 1. 2027 `NOR40276837`), § 3 (`NOR40276839`), § 5 (`NOR40276840`), § 6, § 7, § 8, § 21 (`NOR40216533`), § 22 (siehe `KMG.Prospektverfahren`);
Wertpapieraufsichtsgesetz 2018 § 33 (`NOR40203229`), § 40 (`NOR40195436`), § 48 (`NOR40244331`), § 56 (`NOR40244333`), § 57 (`NOR40195453`), § 58 (`NOR40195454`), § 60 (`NOR40244334`), § 66 (`NOR40279200`), § 67 (`NOR40195463`);
Börsegesetz 2018 § 130 (`NOR40195652`), § 131 (`NOR40195653`), § 132 (`NOR40195654`), § 135 (`NOR40195657`), § 137 (`NOR40195659`), § 141 (`NOR40195663`);
Versicherungsaufsichtsgesetz 2016 § 5 (`NOR40275927`), § 193 (`NOR40244523`).

## Nicht modelliert

* Ob die Beteiligung eine Veranlagung im Sinn des § 1 Abs 1 Z 3 KMG 2019 ist, ob das Angebot öffentlich ist, und der Inhalt von Prospekt und Prüfung; ob die Voraussetzungen der Einstufung inhaltlich vorliegen (Z 4 des § 67 Abs 2), ob die Beratung geeignet ist, und der Prospekt-Nachtrag.
* Die Verjährung der Strafbarkeit von Karl, die Strafbemessung im Rahmen (§ 144 BörseG), die Zurechnung der Stimmrechte (§ 133), die Ausnahmen der Beteiligungsmeldung und der Handelskalender der Börse.
* Die Berechnung der Mindestkapitalanforderung nach der Durchführungsverordnung (EU) und die Anrechenbarkeit der Eigenmittel.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Kapitalmarkt

open AustrianLawLean.Grundlagen

set_option maxRecDepth 8192 in
/-- Teil 1 (Prospektpflicht): Das Angebot von 1,5 Millionen Euro bei 3,6 Millionen Euro aushaftenden Veranlagungen ist nicht nach Z 3 befreit (5,1 Millionen Euro über sieben Jahre), es genügt ein Prospekt nach Anlage D oder A;
    mit 3 Millionen Euro aushaftend wäre es befreit; nur an qualifizierte Anleger (drei Millionen Euro) ist es nach Z 4 befreit. -/
theorem windpark_prospektpflicht :
    AustrianLawLean.KMG.Prospektpflicht.prospektpflicht ⟨.veranlagung, 150000000, 0, 360000000, 150000000, false, 0, 0, false, 400⟩ = .prospektAnlageAOderD ∧
    AustrianLawLean.KMG.Prospektpflicht.prospektpflicht ⟨.veranlagung, 150000000, 0, 300000000, 150000000, false, 0, 0, false, 400⟩ = .befreit .unterZweiMillionen ∧
    AustrianLawLean.KMG.Prospektpflicht.prospektpflicht ⟨.veranlagung, 300000000, 0, 360000000, 300000000, false, 0, 0, true, 0⟩ = .befreit .nurQualifizierteAnleger := by
  decide

set_option maxRecDepth 8192 in
/-- Teil 2 (Verfahren und Haftung, Fassung ab 2027): Die FMA entscheidet bis 19. Jänner 2027; der Prospekt ist spätestens am 5. Februar 2027 zu veröffentlichen; die Billigung vom 19. Jänner 2027 gilt bis 19. Jänner 2028.
    Evas Ersatz ist ohne Vorsatz auf 10 470 Euro (1 047 000 Cent) begrenzt, mit Vorsatz gilt die Grenze nicht; sie kann bis 8. März 2027 zurücktreten, am 9. März nicht mehr; ein Prospektkontrollor haftet ab 2027 nicht. -/
theorem windpark_verfahren_2027 :
    AustrianLawLean.KMG.Prospektverfahren.prospektEntscheidungSpaetestens [⟨2027, 1, 6⟩] .ab2027 false ⟨2027, 1, 4⟩ = some ⟨2027, 1, 19⟩ ∧
    AustrianLawLean.KMG.Prospektverfahren.veroeffentlichungSpaetestens [] ⟨2027, 2, 8⟩ = ⟨2027, 2, 5⟩ ∧
    AustrianLawLean.KMG.Prospektverfahren.gueltigBis .ab2027 ⟨2027, 1, 19⟩ = some ⟨2028, 1, 19⟩ ∧
    AustrianLawLean.KMG.Prospektverfahren.haftungsobergrenze false 1000000 15000 32000 = .hoechstens 1047000 ∧
    AustrianLawLean.KMG.Prospektverfahren.ersatzbetrag 1100000 (AustrianLawLean.KMG.Prospektverfahren.haftungsobergrenze false 1000000 15000 32000) = 1047000 ∧
    AustrianLawLean.KMG.Prospektverfahren.ersatzbetrag 1100000 (AustrianLawLean.KMG.Prospektverfahren.haftungsobergrenze true 1000000 15000 32000) = 1100000 ∧
    AustrianLawLean.KMG.Prospektverfahren.ruecktritt true true (some ⟨2027, 3, 1⟩) = .bis ⟨2027, 3, 8⟩ ∧
    AustrianLawLean.KMG.Prospektverfahren.ruecktrittRechtzeitig (.bis ⟨2027, 3, 8⟩) ⟨2027, 3, 8⟩ = true ∧
    AustrianLawLean.KMG.Prospektverfahren.ruecktrittRechtzeitig (.bis ⟨2027, 3, 8⟩) ⟨2027, 3, 9⟩ = false ∧
    AustrianLawLean.KMG.Prospektverfahren.kontrollorHaftet .ab2027 true = false := by
  decide

open AustrianLawLean.WAG.Kundeneinstufung in
/-- Die Mühlviertler Holz GmbH (25 Millionen Euro Bilanzsumme, 38 Millionen Euro Umsatz, 2,5 Millionen Euro Eigenmittel) ist professionelle Kundin kraft Gesetzes, mit vereinbartem höherem Schutzniveau nicht. Johanna wird
    auf Antrag professionelle Kundin und ist damit qualifizierte Anlegerin; bei genau 500 000 Euro Portfolio wäre sie es nicht. -/
theorem kundeneinstufung :
    einstufung { finanzakteur := false, staatOderZentralbank := false, institutionell := false, unternehmen := some ⟨2500000000, 3800000000, 250000000⟩, hoehererSchutzVereinbart := false, antrag := none } = .professionellKraftGesetz ∧
    einstufung { finanzakteur := false, staatOderZentralbank := false, institutionell := false, unternehmen := some ⟨2500000000, 3800000000, 250000000⟩, hoehererSchutzVereinbart := true, antrag := none } = .hoeheresSchutzniveau ∧
    einstufung { finanzakteur := false, staatOderZentralbank := false, institutionell := false, unternehmen := none, hoehererSchutzVereinbart := false, antrag := some ⟨true, true, true, true, 12, 60000000, false⟩ } = .professionellAufAntrag ∧
    einstufung { finanzakteur := false, staatOderZentralbank := false, institutionell := false, unternehmen := none, hoehererSchutzVereinbart := false, antrag := some ⟨true, true, true, true, 12, 50000000, false⟩ } = .keinProfessioneller ∧
    qualifizierterAnleger .professionellAufAntrag false false = true := by
  decide

/-- Teil 4 (Beratung, Kosten, Aufzeichnung): Gesamtkosten 80 500 Cent (805 Euro), mit Zahlungen Dritter 89 500 Cent (895 Euro); die nächste Kosteninformation ist spätestens am 9. Dezember 2027 fällig; die Geeignetheitserklärung ist bei Anlageberatung gegenüber Privatkunden abzugeben; die Analyse der Umschichtung entfällt
    bei der professionellen Holz GmbH ohne Erklärung, mit Erklärung nicht; die Aufzeichnung ist bis 9. Dezember 2031 aufzubewahren; 25 Millionen Euro von 100 Millionen Euro im Konzern überschreiten 20 vH, 20 Millionen Euro nicht. -/
theorem beratung_kosten_aufzeichnung :
    AustrianLawLean.WAG.Kosten.gesamtkosten ⟨12000, 3500, 25000, 40000, 9000⟩ = 80500 ∧
    AustrianLawLean.WAG.Kosten.gesamtkostenMitDritten ⟨12000, 3500, 25000, 40000, 9000⟩ = 89500 ∧
    AustrianLawLean.WAG.Kosten.spaetestensNaechsteKosteninfo ⟨2026, 12, 9⟩ = ⟨2027, 12, 9⟩ ∧
    AustrianLawLean.WAG.Kosten.erklaerungPflicht .anlageberatung true = true ∧
    AustrianLawLean.WAG.Beratung.umschichtungAnalysePflicht true .professionellKraftGesetz false = false ∧
    AustrianLawLean.WAG.Beratung.umschichtungAnalysePflicht true .professionellKraftGesetz true = true ∧
    AustrianLawLean.WAG.Aufzeichnung.aufbewahrung none = .jahre 5 ∧
    AustrianLawLean.WAG.Aufzeichnung.aufbewahrenBis ⟨2026, 12, 9⟩ 5 = ⟨2031, 12, 9⟩ ∧
    AustrianLawLean.WAG.Aufzeichnung.konzernGrenze 2500000000 10000000000 = .ueberschrittenNachweisNoetig ∧
    AustrianLawLean.WAG.Aufzeichnung.konzernGrenze 2000000000 10000000000 = .eingehalten := by
  decide

set_option maxRecDepth 8192 in
/-- Teil 5 (Karl): Das Erreichen von 10 vH (9 990 → 10 000 von 100 000 Stimmrechten) berührt genau die Schwelle 10; unterlassen, ruhen 5 000 Stimmrechte, auch bei Nachholen binnen zwei Handelstagen (3 vH der nicht gemeldeten Stimmrechte erreicht).
    Die Obergrenze der Geldstrafe für Karl nach § 141 BörseG ist bei 1,5 Millionen Euro Nutzen das Zweifache, drei Millionen Euro (3 000 000 Euro gleich 300 000 000 Cent), und zwar in beiden Lesarten. -/
theorem karl_beteiligung :
    AustrianLawLean.BoerseG.Beteiligungen.schwellenAktien false 9990 10000 100000 = [10] ∧
    AustrianLawLean.BoerseG.Beteiligungen.ruhen 10000 5000 100000 false = .ruhen 5000 ∧
    AustrianLawLean.BoerseG.Beteiligungen.ruhen 10000 5000 100000 true = .ruhen 5000 ∧
    AustrianLawLean.BoerseG.Strafen.hoechstbetrag .beteiligungspublizitaet .natuerlich .hoeherer (some 150000000) none = some 300000000 ∧
    AustrianLawLean.BoerseG.Strafen.hoechstbetrag .beteiligungspublizitaet .natuerlich .niedrigerer (some 150000000) none = some 300000000 := by
  decide

/-- Teil 6 (Versicherungsaufsicht): Die Holz GmbH überschreitet bei Z 8 Bilanzsumme und Nettoumsatz: Großrisiko. Der Versicherer mit Risiken der Zweige 10 bis 15 hat die Untergrenze von 4 Millionen Euro; seine errechneten 3 Millionen Euro gelten nicht,
    3,9 Millionen Euro Eigenmittel decken nicht, 4 Millionen Euro decken. -/
theorem versicherung_grossrisiko_mindestkapital :
    AustrianLawLean.VAG.Grossrisiken.einstufung 8 false ⟨2500000000, 3800000000, 180⟩ none = .ueberSchwellen ∧
    AustrianLawLean.VAG.Mindestkapital.mindestkapital (.nichtLeben true) 300000000 = 400000000 ∧
    AustrianLawLean.VAG.Mindestkapital.bedeckung (.nichtLeben true) 300000000 390000000 = .gesamtNichtBedeckt ∧
    AustrianLawLean.VAG.Mindestkapital.bedeckung (.nichtLeben true) 300000000 400000000 = .ausreichend := by
  decide

end AustrianLawLean.Faelle.Kapitalmarkt
