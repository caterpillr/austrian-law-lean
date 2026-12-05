import AustrianLawLean.WGG.Entgelt
import AustrianLawLean.WGG.Finanzierungsbeitrag
import AustrianLawLean.WGG.Eigentum
import AustrianLawLean.WGG.Mietrecht

/-!
# Fall 3.8: Die Genossenschaftswohnung, Auszug oder Kauf?

## Sachverhalt

Familie Berger wohnt seit Jänner 2010 in einer geförderten Genossenschaftswohnung in Wiener Neustadt
(70 m², unbefristeter Nutzungsvertrag). Das Haus wurde im Jänner 2009 bezogen, die Benützungsbewilligung
stammt aus demselben Monat; die Zusicherung der Wohnbauförderung war 2008. Die Wohnung war bis zum Einzug
der Bergers unvermietet. Beim Einzug zahlten die
Bergers neben dem Entgelt einen Finanzierungsbeitrag von 14 000 Euro (200 Euro je m²). Die Förderung war
beim Vertragsabschluss aufrecht. Es ist der 5. Dezember 2026.

Die Bergers überlegen zwei Wege. Entweder sie ziehen aus: Wie viel bekommen sie vom Finanzierungsbeitrag
zurück, und wann? Oder sie kaufen die Wohnung: Haben sie darauf einen Anspruch, in welchem Zeitfenster
können sie den Antrag stellen, und was passiert mit den nicht verbrauchten Erhaltungs- und
Verbesserungsbeiträgen (3000 Euro)? Außerdem wundern sie sich über die Vorschreibung: 90 Euro im Monat
Erhaltungs- und Verbesserungsbeitrag, und die Summe aus Absetzung für Abnützung, Fremd- und
Eigenmittelzinsen beträgt 150 Euro im Monat, obwohl das Darlehen laut Genossenschaft getilgt ist. Eine
Nachbarin, Frau Gruber, hat eine 38-m²-Wohnung im selben Haus, ebenfalls mit Einmalbetrag; ihr Vertrag ist
auf zwei Jahre befristet, ohne dass einer der besonderen Gründe vorliegt.

## Was der Fall zeigt

Ein Alltagsfall berührt vier Module des WGG und das MRG:

* **Auszug:** Der Finanzierungsbeitrag wird mit 1 vH pro Jahr ab Benützungsbewilligung abgeschrieben, nach
  17 vollendeten Jahren bleiben 11 620 Euro, auszuzahlen binnen acht Wochen nach der Räumung (§ 17 Abs 1,
  3 und 4 WGG; `berger_auszug`). Das Modell zählt nur vollendete Jahre; im Dezember 2026 sind seit Jänner
  2009 erst 17 Jahre und 11 Monate vergangen, bei anteiliger Abschreibung von Teiljahren (Lesart) wäre
  die Rückzahlung etwas niedriger. Die Genossenschaft kann dem Nachmieter höchstens diesen Betrag
  abverlangen.
* **Kauf:** Mit geförderter Wohnung über 40 m², aufrechter Förderung und einem Einmalbetrag von
  200 Euro je m² (über 50 Euro, ab 1. April 2026 über 95,17 Euro; keine Rechtsnorm, siehe `WGG.Entgelt`) nach 2000 besteht ein Anspruch nach § 15c lit a WGG (Erstbezug vor
  höchstens 30 Jahren). Der erste Antrag fällt in das Fenster vom 16. bis 20. Vertragsjahr; einen zweiten
  im selben Fenster gibt es nicht, der letzte Antrag ist bis zum Ablauf des 20. Vertragsjahres möglich
  (`berger_kauf`). Wer die 30 Jahre seit Erstbezug versäumt, hat den Anspruch nach lit a verloren; es
  bleibt nur ein Anspruch auf Grund eines verbindlichen Angebots der Genossenschaft (lit b). 60 vH der nicht verbrauchten Erhaltungs- und Verbesserungsbeiträge, hier 1800 Euro,
  mindern den Preis (§ 14d Abs 5 WGG). Nach dem Kauf gilt für eine Vermietung das MRG nach dessen § 1 und
  nicht mehr der Entgeltrahmen des WGG (`berger_nach_kauf`).
* **Vorschreibung:** Das Haus wurde im Jänner 2009 bezogen, im Dezember 2026 stehen die Bergers im
  18. Jahr nach Erstbezug (17 vollendete Jahre; § 14d Abs 2 WGG, ErläutRV 895 BlgNR XXV. GP). Mit den
  Beträgen, die der Revisionsverband für 1. April 2026 bis 31. März 2027 veröffentlicht hat (Ausgangsbetrag
  0,61 Euro, im 18. Jahr 1,55 Euro, Höchstbetrag 2,41 Euro; keine Rechtsnorm, siehe `WGG.Entgelt`), darf der
  Erhaltungs- und Verbesserungsbeitrag höchstens 108,50 Euro betragen: Die 90 Euro der Bergers sind
  zulässig. Mit den Nominalbeträgen des Gesetzestextes (0,50 und 2 Euro) wären es 1,28 Euro je m², 89,60
  Euro, und 90 Euro darüber; das gilt aber seit der Wertsicherung nicht mehr. Nach vollständiger Tilgung darf
  die Summe der Z 1 bis 3 höchstens 2,12 Euro je m² und Monat betragen (Veröffentlichung für 2026), hier
  148,40 Euro; die 150 Euro der Bergers sind damit darüber, 140 Euro wären zulässig
  (`berger_vorschreibung`).
* **Befristung:** Eine Befristung auf zwei Jahre ist ohne die Ausnahmen der lit c nicht zulässig; zur
  Mindestdauer fällt der Wortlaut des WGG (drei Jahre) und des MRG für Unternehmer (fünf Jahre)
  auseinander, für drei bis unter fünf Jahre ist das Ergebnis im Modell offen (`gruber_befristung`). Frau Grubers Wohnung (38 m², nicht über 40 m²) gibt ihr keinen Anspruch
  nach § 15c lit a (`gruber_kein_anspruch`).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
WGG (Gesetzesnummer 10011509) § 13 (`NOR40268883`), § 14 (`NOR40268884`), § 14d (`NOR40268885`), § 15b
(`NOR40216877`), § 15c (`NOR40216878`), § 15d (`NOR40026145`), § 15e (`NOR40216879`), § 17
(`NOR40177541`), § 17a (`NOR40216882`), § 20 (`NOR40244831`); MRG § 29 über `MRG.Mietvertrag`.

## Nicht modelliert

* Der Kaufpreis (Fixpreis, § 23 WGG, gerichtliche Festsetzung), die Verrechnung der Rückzahlung mit
  Forderungen der Genossenschaft, die Berechnung der Valorisierung selbst (nur die veröffentlichten Beträge
  für 2026 gehen ein) und das gerichtliche Verfahren nach § 22 WGG.
* Die Beurteilung, ob das Darlehen tatsächlich vollständig getilgt ist (Annahme des Falls), und der Einfluss
  einer Wohnbauförderung der Länder (Landesrecht).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Genossenschaftswohnung

open WGG

/-- Das Objekt der Bergers: 70 m², gefördert, aufrechte Förderung, 200 Euro je m² Einmalbetrag aus Anlass
    der Erstüberlassung (Zusicherung 2008). -/
def objekt : Eigentum.Objekt where
  nutzflaecheM2 := 70
  oeffentlichGefoerdert := true
  foerderungAufrecht := true
  einmalbetragCentJeM2 := 20000
  anlass := .erstueberlassungZusicherungNach2000

/-- Die Voraussetzungen des § 15b: Erstbezug Jänner 2009, also 215 Monate bis Dezember 2026. -/
def uebertragung : Eigentum.Uebertragung where
  erstUeberlassungMiete := true
  monateSeitErstbezug := 215
  erwerberUebernimmt := true
  preisAngemessen := true

/-- Teil 1 (Auszug): 17 vollendete Jahre seit der Benützungsbewilligung 2009: 17 vH von 14 000 Euro
    (2380 Euro) werden abgeschrieben, 11 620 Euro sind zurückzuzahlen; fällig acht Wochen nach der
    Räumung (Tag 100 gleich Tag 156). Der Nachmieter darf höchstens 11 620 Euro zahlen müssen. -/
theorem berger_auszug :
    Finanzierungsbeitrag.anspruch 2009 1400000 17 = .betrag 1162000 ∧
    Finanzierungsbeitrag.abschreibung 1400000 17 = 238000 ∧
    Finanzierungsbeitrag.faelligBis 100 = 156 ∧
    Finanzierungsbeitrag.nachfolgerForderungOk 1162000 1400000 17 = true ∧
    Finanzierungsbeitrag.nachfolgerForderungOk 1162001 1400000 17 = false := by
  decide

/-- Teil 2 (Kauf): Anspruch nach § 15c lit a ohne Angebot; Antrag im 17. Vertragsjahr (Fenster 16 bis 20)
    zulässig, ein zweiter im selben Fenster nicht. Von 3000 Euro nicht verbrauchten Beiträgen mindern 60
    vH, also 1800 Euro, den Preis. Wer die Frist von 30 Jahren (360 Monate) versäumt, hat ohne Angebot
    keinen Anspruch mehr. -/
theorem berger_kauf :
    Eigentum.anspruch uebertragung objekt false = .litA ∧
    Eigentum.fenster 17 = some 3 ∧
    Eigentum.antragZulaessig 17 0 = true ∧ Eigentum.antragZulaessig 18 1 = false ∧
    Eigentum.evbAnrechnung 300000 = 180000 ∧
    Eigentum.anspruch { uebertragung with monateSeitErstbezug := 361 } objekt false
      = .keinAnspruchNach15c ∧
    Eigentum.anspruch { uebertragung with monateSeitErstbezug := 361 } objekt true = .litB := by
  decide

/-- Nach dem Kauf (Z 2a) gelten die Entgeltregeln des WGG bei einer Vermietung durch die Bergers nicht;
    vor dem Kauf (Z 1) gilt kein Richtwertmietzins. -/
theorem berger_nach_kauf :
    Mietrecht.entgeltregelnGelten .eigentumZugunstenMieter = false ∧
    Mietrecht.entgeltregelnGelten .eigentumBauvereinigung = true ∧
    Mietrecht.richtwertMietzinsAnwendbar .eigentumBauvereinigung = some false := by
  decide

/-- Teil 3 (Vorschreibung), 17 vollendete Jahre (18. Jahr) mit den Beträgen ab 1. April 2026 (Veröffentlichung
    des Revisionsverbands, keine Rechtsnorm): Höchstsatz 155 Cent je m², bei 70 m² 108,50 Euro; 90 Euro sind
    zulässig. Mit den Nominalbeträgen des Gesetzestextes wären es 128 Cent (89,60 Euro), 90 Euro zu viel.
    Nach vollständiger Tilgung gilt der Deckel von 2,12 Euro (148,40 Euro bei 70 m²): Die Summe von 150 Euro
    ist darüber, 140 Euro nicht. -/
theorem berger_vorschreibung :
    Entgelt.evbSatzVerband2026 17 = 155 ∧ Entgelt.evbSatzVerband2026 17 * 70 = 10850 ∧
    decide (9000 ≤ Entgelt.evbSatzVerband2026 17 * 70) = true ∧
    Entgelt.evbSatz {} 17 = 128 ∧ Entgelt.evbZulaessig {} 17 70 9000 = false ∧
    Entgelt.auslaufDeckelEingehalten Entgelt.deckelAuslaufCent2026 true 70
      { abnuetzung := 9000, fremdzins := 3500, eigenzins := 2500 } = some false ∧
    Entgelt.auslaufDeckelEingehalten Entgelt.deckelAuslaufCent2026 true 70
      { abnuetzung := 8000, fremdzins := 3500, eigenzins := 2500 } = some true := by
  decide

/-- Teil 4 (Nachbarin): Zwei Jahre Befristung ohne Ausnahme sind unzulässig; für drei Jahre ist die
    Rechtslage offen, weil das MRG für Unternehmer als Vermieter mehr verlangt als der Wortlaut des WGG
    (fünf Jahre sind jedenfalls zulässig). Frau Grubers 38 m² geben keinen Anspruch nach § 15c lit a,
    auch nicht, wenn sie sonst alles erfüllt. -/
theorem gruber_befristung :
    Mietrecht.befristungZulaessig 24 none = some false ∧ Mietrecht.befristungZulaessig 36 none = none ∧
    Mietrecht.befristungZulaessig 60 none = some true ∧
    Mietrecht.mindestbefristungMonate < MRG.Mietvertrag.mindestbefristungMonate true := by
  decide

theorem gruber_kein_anspruch :
    Eigentum.anspruch uebertragung { objekt with nutzflaecheM2 := 38 } false = .keinAnspruchNach15c := by
  decide

end AustrianLawLean.Faelle.Genossenschaftswohnung
