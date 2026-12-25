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
beim Vertragsabschluss aufrecht und läuft noch. Die Genossenschaft hat die Grundkosten der Wohnungen nicht zum überwiegenden Teil in
den ersten drei Jahren neben dem Entgelt eingehoben. Es ist der 5. Dezember 2026.

Die Bergers überlegen zwei Wege. Entweder sie ziehen aus: Wie viel bekommen sie vom Finanzierungsbeitrag
zurück, und wann? Oder sie kaufen die Wohnung: Haben sie darauf einen Anspruch, in welchem Zeitfenster
können sie den Antrag stellen, und was passiert mit den nicht verbrauchten Erhaltungs- und
Verbesserungsbeiträgen (3000 Euro)? Außerdem wundern sie sich über die Vorschreibung: 90 Euro im Monat
Erhaltungs- und Verbesserungsbeitrag, und die Summe aus Absetzung für Abnützung, Fremd- und
Eigenmittelzinsen beträgt 150 Euro im Monat, obwohl das Darlehen laut Genossenschaft getilgt ist. Eine
Nachbarin, Frau Gruber, hat eine 38-m²-Wohnung im selben Haus, ebenfalls mit Einmalbetrag; ihr Vertrag ist
auf zwei Jahre befristet, ohne dass einer der besonderen Gründe vorliegt; er wurde 2025 geschlossen.

## Was der Fall zeigt

Ein Alltagsfall berührt vier Module des WGG und das MRG:

* **Auszug:** Der Finanzierungsbeitrag wird mit 1 vH pro Jahr ab Benützungsbewilligung abgeschrieben, nach
  17 vollendeten Jahren bleiben 11 620 Euro, auszuzahlen binnen acht Wochen nach der Räumung (§ 17 Abs 1,
  3 und 4 WGG; `berger_auszug`). Das Modell zählt nur vollendete Jahre; im Dezember 2026 sind seit Jänner
  2009 erst 17 Jahre und 11 Monate vergangen, bei anteiliger Abschreibung von Teiljahren (Lesart) wäre
  die Rückzahlung etwas niedriger. Die Genossenschaft kann dem Nachmieter höchstens diesen Betrag
  abverlangen.
* **Kauf:** Der Vertrag stammt aus dem Jahr 2010, also vor dem 1. August 2019. Für ihn gilt beim Anspruch nach § 15c lit a die
  Vorfassung (§ 39 Abs 37 WGG): geförderte Wohnung, Förderung heute aufrecht, Einmalbetrag über 50 Euro je m² nach 2000 (ab 1. April
  2026 über 95,17 Euro; keine Rechtsnorm, siehe `WGG.Entgelt`), ohne Grenze von 30 Jahren und von 40 m². Das Antragsfenster der
  Vorfassung (nach dem 10. bis 15. Jahr seit Erstbezug) ist vorbei; nach § 39 Abs 37 Satz 1 geht aber noch ein Antrag im 16. bis 20.
  Vertragsjahr, weil die Förderung läuft, und nur einer (`berger_kauf`). 60 vH der nicht verbrauchten Erhaltungs- und
  Verbesserungsbeiträge, hier 1800 Euro, mindern den Preis (§ 14d Abs 5 WGG). Nach dem Kauf gilt für eine Vermietung das MRG nach
  dessen § 1 und nicht mehr der Entgeltrahmen des WGG (`berger_nach_kauf`).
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
  auseinander, für drei bis unter fünf Jahre ist das Ergebnis im Modell offen (`gruber_befristung`). Frau Grubers Vertrag stammt aus
  2025: Ihre Wohnung (38 m², nicht über 40 m²) gibt ihr keinen Anspruch nach § 15c lit a (`gruber_kein_anspruch`); bei einem Vertrag
  vor dem 1. August 2019 gäbe es diese Flächengrenze nicht.

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
WGG (Gesetzesnummer 10011509) § 13 (`NOR40268883`), § 14 (`NOR40268884`), § 14d (`NOR40268885`), § 15b
(`NOR40216877`), § 15c (`NOR40216878`; Vorfassung `NOR40026144`), § 15d (`NOR40026145`), § 15e (`NOR40216879`; Vorfassung
`NOR40080557`), § 39 (`NOR40268886`), § 17
(`NOR40177541`), § 17a (`NOR40216882`), § 20 (`NOR40244831`); MRG § 29 über `MRG.Mietvertrag`.

## Nicht modelliert

* Der Kaufpreis (Fixpreis, § 23 WGG, gerichtliche Festsetzung), die Verrechnung der Rückzahlung mit
  Forderungen der Genossenschaft, die Berechnung der Valorisierung selbst (nur die veröffentlichten Beträge
  für 2026 gehen ein) und das gerichtliche Verfahren nach § 22 WGG.
* Die Beurteilung, ob das Darlehen tatsächlich vollständig getilgt ist (Annahme des Falls), und der Einfluss
  einer Wohnbauförderung der Länder (Landesrecht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 3.8: Auszug oder Kauf der Genossenschaftswohnung | `berger_auszug`, `berger_kauf`, `berger_vorschreibung`, `gruber_befristung`

namespace AustrianLawLean.Faelle.Genossenschaftswohnung

open WGG

/-- Das Objekt der Bergers: 70 m², gefördert, aufrechte Förderung, 200 Euro je m² Einmalbetrag aus Anlass
    der Erstüberlassung (Zusicherung 2008). -/
def objekt : Eigentum.Objekt where
  nutzflaecheM2 := 70
  oeffentlichGefoerdert := true
  foerderungBeiAbschluss := true
  foerderungAufrechtHeute := true
  einmalbetragCentJeM2 := 20000
  anlass := .erstueberlassungZusicherungNach2000

/-- Erstbezug des Hauses: Jänner 2009. -/
def bezogen : Option Grundlagen.Datum := some ⟨2009, 1, 1⟩

/-- Zusicherung der Förderung: Jänner 2008. -/
def foerderungZugesagt : Option Grundlagen.Datum := some ⟨2008, 1, 1⟩

/-- Grundkosten der Wohnung und davon in den ersten drei Jahren neben dem Entgelt eingehoben (§ 39 Abs 21a WGG), in Cent: erfunden, nicht
    mehr als die Hälfte. -/
def grundkosten : Option (Nat × Nat) := some (2000000, 1000000)

/-- Der Nutzungsvertrag der Bergers: Jänner 2010. -/
def vertragsabschluss : Grundlagen.Datum := ⟨2010, 1, 1⟩

/-- Die Voraussetzungen des § 15b: Erstbezug Jänner 2009, geprüft am 5. Dezember 2026. -/
def uebertragung : Eigentum.Uebertragung where
  erstUeberlassungMiete := true
  erstbezug := ⟨2009, 1, 1⟩
  stichtag := ⟨2026, 12, 5⟩
  erwerberUebernimmt := true
  preisAngemessen := true

/-- Teil 1 (Auszug): 17 vollendete Jahre seit der Benützungsbewilligung 2009: 17 vH von 14 000 Euro
    (2380 Euro) werden abgeschrieben, 11 620 Euro sind zurückzuzahlen; fällig acht Wochen nach der
    Räumung (Tag 100 gleich Tag 156). Der Nachmieter darf höchstens 11 620 Euro zahlen müssen. -/
theorem berger_auszug :
    Finanzierungsbeitrag.anspruch 2009 bezogen 1400000 17 = .betrag 1162000 ∧
    Finanzierungsbeitrag.abschreibung 1400000 17 = 238000 ∧
    Finanzierungsbeitrag.faelligBis 100 = 156 ∧
    Finanzierungsbeitrag.nachfolgerForderungOk 2009 bezogen 1162000 1400000 17 = .ja ∧
    Finanzierungsbeitrag.nachfolgerForderungOk 2009 bezogen 1162001 1400000 17 = .nein := by
  decide

/-- Teil 2 (Kauf): Vertrag von 2010, also Vorfassung: Anspruch nach § 15c lit a ohne Angebot, auch noch nach 30 Jahren seit Erstbezug
    (geprüft im Februar 2039). Antrag im 17. Vertragsjahr nach § 39 Abs 37 Satz 1 zulässig, ein zweiter nicht; im 14. Jahr wäre keiner möglich
    gewesen (Fenster der Vorfassung ab Erstbezug vorbei). Ohne aufrechte Förderung gäbe es weder Anspruch noch Antrag. Von 3000 Euro
    nicht verbrauchten Beiträgen mindern 60 vH, also 1800 Euro, den Preis (Antrag 2026, § 39 Abs 34). -/
theorem berger_kauf :
    Eigentum.anspruch vertragsabschluss uebertragung objekt false .offen foerderungZugesagt grundkosten = ⟨.ja, .nein⟩ ∧
    Eigentum.anspruch vertragsabschluss { uebertragung with stichtag := ⟨2039, 2, 1⟩ } objekt false .offen foerderungZugesagt grundkosten = ⟨.ja, .nein⟩ ∧
    Eigentum.anspruch vertragsabschluss uebertragung { objekt with foerderungAufrechtHeute := false } false .offen foerderungZugesagt grundkosten = ⟨.nein, .nein⟩ ∧
    Eigentum.fenster vertragsabschluss objekt.anlass true 17 ⟨2009, 1, 1⟩ ⟨2026, 12, 5⟩ = .uebergang ∧
    Eigentum.antragZulaessig vertragsabschluss objekt.anlass true 17 ⟨2009, 1, 1⟩ ⟨2026, 12, 5⟩ 0 = .ja ∧
    Eigentum.antragZulaessig vertragsabschluss objekt.anlass true 18 ⟨2009, 1, 1⟩ ⟨2027, 12, 5⟩ 1 = .nein ∧
    Eigentum.antragZulaessig vertragsabschluss objekt.anlass false 17 ⟨2009, 1, 1⟩ ⟨2026, 12, 5⟩ 0 = .nein ∧
    Eigentum.fenster vertragsabschluss objekt.anlass true 14 ⟨2009, 1, 1⟩ ⟨2024, 2, 1⟩ = .keines ∧
    Eigentum.evbAnrechnung ⟨2026, 9, 1⟩ 300000 = some 180000 := by
  decide +kernel

/-- Nach dem Kauf (Z 2a) gelten die Entgeltregeln des WGG bei einer Vermietung durch die Bergers nicht;
    vor dem Kauf (Z 1) gilt kein Richtwertmietzins. Annahme (Übergangsrecht): Z 2a idF BGBl. I Nr. 88/2022, also eine Entscheidung
    nach deren Kundmachung (Art 4 Abs 1v); hier 2026. -/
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
    (Eigentum.anspruch ⟨2025, 1, 1⟩ uebertragung { objekt with nutzflaecheM2 := 38 } false .ja foerderungZugesagt grundkosten).litA = .nein ∧
    (Eigentum.anspruch ⟨2018, 1, 1⟩ uebertragung { objekt with nutzflaecheM2 := 38 } false .ja foerderungZugesagt grundkosten).litA = .ja := by
  decide +kernel

end AustrianLawLean.Faelle.Genossenschaftswohnung
