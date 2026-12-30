import AustrianLawLean.EStG.Absetzbetraege

/-!
# Werbungskosten, Pauschbetrag und Pendlerpauschale (§ 16 Abs 1 Z 6, Z 7a und Abs 3 EStG 1988)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026. EStG 1988 § 16 (`NOR40282686`; ab 1. Jänner 2027
`NOR40282687`, BGBl. I Nr. 62/2026, siehe unten), § 33 (`NOR40282717`). Der Pendlereuro selbst steht in `Absetzbetraege.pendlereuroCent` (§ 33 Abs 5 Z 4,
dort modelliert, hier nicht doppelt); hier kommt nur die Anwendung der Fahrtage und des Dienstwagens
auf ihn dazu.
Zitate ohne Änderungsvermerk wurden am 15. Dezember 2026 gelesen, damals: § 16 `NOR40274823`, § 16 (ab 2027) `NOR40279888`, § 33 `NOR40279893`.

Zitate:
* **§ 16 Abs 1 Satz 1 EStG:** „Werbungskosten sind die Aufwendungen oder Ausgaben zur Erwerbung,
  Sicherung oder Erhaltung der Einnahmen.“
* **§ 16 Abs 1 Z 6 lit a EStG:** „Diese Ausgaben sind durch den Verkehrsabsetzbetrag (§ 33 Abs. 5
  Z 1) abgegolten. Nach Maßgabe der lit. b bis j steht zusätzlich ein Pendlerpauschale sowie nach
  Maßgabe des § 33 Abs. 5 Z 4 ein Pendlereuro zu.“
* **lit b:** „Wird dem Arbeitnehmer ein arbeitgebereigenes Kraftfahrzeug für Fahrten zwischen
  Wohnung und Arbeitsstätte zur Verfügung gestellt, steht kein Pendlerpauschale zu; dies gilt nicht
  wenn ein arbeitgebereigenes Fahrrad oder Elektrofahrrad zur Verfügung gestellt wird.“
* **lit c:** „Beträgt die Entfernung zwischen Wohnung und Arbeitsstätte mindestens 20 km und ist die
  Benützung eines Massenbeförderungsmittels zumutbar, beträgt das Pendlerpauschale: Bei mindestens
  20 km bis 40 km 696 Euro jährlich, bei mehr als 40 km bis 60 km 1 356 Euro jährlich, bei mehr als
  60 km 2 016 Euro jährlich.“
* **lit d:** „Ist dem Arbeitnehmer die Benützung eines Massenbeförderungsmittels zwischen Wohnung und
  Arbeitsstätte zumindest hinsichtlich der halben Entfernung nicht zumutbar, beträgt das
  Pendlerpauschale abweichend von lit. c: Bei mindestens 2 km bis 20 km 372 Euro jährlich, bei mehr
  als 20 km bis 40 km 1 476 Euro jährlich, bei mehr als 40 km bis 60 km 2 568 Euro jährlich, bei mehr
  als 60 km 3 672 Euro jährlich.“
* **lit e:** „Voraussetzung für die Berücksichtigung eines Pendlerpauschales gemäß lit. c oder d ist,
  dass der Arbeitnehmer an mindestens elf Tagen im Kalendermonat von der Wohnung zur Arbeitsstätte
  fährt. Ist dies nicht der Fall gilt Folgendes: – Fährt der Arbeitnehmer an mindestens acht Tagen,
  aber an nicht mehr als zehn Tagen im Kalendermonat von der Wohnung zur Arbeitsstätte, steht das
  jeweilige Pendlerpauschale zu zwei Drittel zu. […] – Fährt der Arbeitnehmer an mindestens vier
  Tagen, aber an nicht mehr als sieben Tagen im Kalendermonat von der Wohnung zur Arbeitsstätte,
  steht das jeweilige Pendlerpauschale zu einem Drittel zu.“
* **lit i sublit bb:** „Bei Zuwendungen gemäß § 26 Z 5 lit. b vermindert sich das Pendlerpauschale
  gemäß lit. c, d oder e um die vom Arbeitgeber getragenen Kosten.“
* **§ 33 Abs 5 Z 4 EStG:** „Ein Pendlereuro in Höhe von jährlich sechs Euro pro Kilometer der
  einfachen Fahrtstrecke zwischen Wohnung und Arbeitsstätte, wenn der Arbeitnehmer Anspruch auf ein
  Pendlerpauschale gemäß § 16 Abs. 1 Z 6 hat. Für die Berücksichtigung des Pendlereuros gelten die
  Bestimmungen des § 16 Abs. 1 Z 6 lit. b und lit. e bis j entsprechend.“
* **§ 16 Abs 1 Z 7a lit a EStG:** „Ausgaben für ergonomisch geeignetes Mobiliar (insbesondere
  Schreibtisch, Drehstuhl, Beleuchtung) für einen vom Arbeitnehmer in der Wohnung eingerichteten
  Arbeitsplatz bis zu insgesamt 300 Euro (Höchstbetrag pro Kalenderjahr), wenn der Arbeitnehmer
  zumindest 26 Telearbeitstage gemäß § 26 Z 9 lit. a im Kalenderjahr geleistet hat.“ (Fassung bis
  31. Dezember 2026, `NOR40274823`)
* **§ 16 Abs 1 Z 7a EStG, Fassung ab 1. Jänner 2027 (`NOR40282687`):** „7a. Ausgaben und Beträge eines
  Arbeitnehmers, bei dem keine Ausgaben für ein Arbeitszimmer gemäß § 20 Abs. 1 Z 2 lit. d berücksichtigt
  werden, für ergonomisch geeignetes Mobiliar (insbesondere Schreibtisch, Drehstuhl, Beleuchtung) für einen
  vom Arbeitnehmer in der Wohnung eingerichteten Arbeitsplatz bis zu insgesamt 300 Euro (Höchstbetrag pro
  Kalenderjahr), wenn der Arbeitnehmer auf Grund einer mit dem Arbeitgeber getroffenen Vereinbarung seine
  berufliche Tätigkeit (auch) in der Wohnung ausgeübt hat.“ Inkrafttreten: § 124b Z 497 (`NOR40280839`): „§ 16
  Abs. 1 Z 7 und 7a, § 26 Z 9, § 33 Abs. 3a und § 41 Abs. 1 Z 12 in der Fassung des Budgetbegleitgesetzes
  2027-2028, BGBl. I Nr. 62/2026, treten mit 1. Jänner 2027 in Kraft und sind erstmalig anzuwenden, […] wenn die
  Einkommensteuer veranlagt wird, bei der Veranlagung für das Kalenderjahr 2027, […]“ Die Zeile „b) Soweit das
  Telearbeitspauschale […]“ (Z 7a lit b) und die Kürzung digitaler Arbeitsmittel in Z 7 entfallen ebenfalls.
* **§ 16 Abs 3 EStG:** „Für Werbungskosten, die bei nichtselbständigen Einkünften erwachsen, ist
  ohne besonderen Nachweis ein Pauschbetrag von 132 Euro jährlich abzusetzen. Dies gilt nicht, wenn
  diese Einkünfte den Anspruch auf den Pensionistenabsetzbetrag (§ 33 Abs. 6 und § 57 Abs. 4)
  begründen. Der Abzug des Pauschbetrages darf nicht zu einem Verlust aus nichtselbständiger Arbeit
  führen. Ohne Anrechnung auf den Pauschbetrag sind abzusetzen: – Werbungskosten im Sinne des Abs. 1
  Z 3 mit Ausnahme der Betriebsratsumlagen – Werbungskosten im Sinne des Abs. 1 Z 4, 5 und 7a – der
  Pauschbetrag gemäß Abs. 1 Z 6 – dem Arbeitnehmer für den Werkverkehr erwachsende Kosten (Abs. 1
  Z 6 lit. i letzter Satz) und – Werbungskosten im Sinne des Abs. 2.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** LStR 2002 Rz 250 und 320 (BMF-Findok, Fassung 26 ab 18. 12. 2025, GZ 2025-0.951.634; Abschnitte 5.4.1.1, Kapitelfassung ab 18. 12. 2025, und 5.8, Kapitelfassung ab 11. 12. 2015; abgerufen am 14. 12. 2026; Register-Ids `bmf-findok/lstr-2002/rz-250` und `bmf-findok/lstr-2002/rz-320`; Quelle: Bundesministerium für Finanzen, Findok):
* **LStR 2002 Rz 250:** „Das Pendlerpauschale ist auch für Feiertage, für Krankenstandstage und für Urlaubstage zu berücksichtigen.“ Und: „Hat im Vormonat ein Anspruch auf Pendlerpauschale bestanden, ergibt sich der Anspruch auf das Pendlerpauschale im laufenden Kalendermonat indem die Summe der Tage, an denen Fahrten von der Wohnung zur Arbeitsstätte tatsächlich erfolgen und die Anzahl der Urlaubs- bzw. Krankenstandstage sowie Feiertage - insofern diese grundsätzlich Arbeitstage gewesen wären und der Arbeitnehmer auch von seinem Wohnort zur Arbeitsstätte gefahren wäre - ermittelt wird.“ Verhältnis zum modellierten Gesetz (§ 16 Abs 1 Z 6 lit e EStG 1988): **deckt** die Drittelstufen (4–7, 8–10, ab 11 Tage) und **ergänzt** bzw. **weiter** gegenüber dem bloßen Wortlaut („fährt“), indem Feiertage, Krankenstands- und Urlaubstage bei bestehendem Vormonatsanspruch mitgezählt werden (im Modell nicht gesondert unterschieden; die Fahrtage sind Eingabe).
* **LStR 2002 Rz 320:** „Der allgemeine Werbungskostenpauschbetrag steht aktiven Arbeitnehmern im vollen Umfang von 132 Euro jährlich zu, auch wenn eine nichtselbständige Tätigkeit nicht ganzjährig ausgeübt wird oder die unbeschränkte Steuerpflicht nicht ganzjährig besteht oder neben Pensionseinkünften auch (geringfügige) Einkünfte als aktiver Arbeitnehmer oder nachträgliche Einkünfte aus aktiver nichtselbständiger Tätigkeit bezogen werden.“ Verhältnis zum modellierten Gesetz (§ 16 Abs 3 EStG 1988): **ergänzt** den Gesetzeswortlaut um den Ausschluss einer unterjährigen Aliquotierung und den vollen Anspruch bei Zusammentreffen von Pensionsbezügen mit aktiver nichtselbständiger Tätigkeit.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EStG 1988 §16 Abs3" --gericht Vwgh` (8 Treffer).
* VwGH 22.1.2025, Ro 2023/13/0009, ECLI:AT:VWGH:2025:RO2023130009.J06 (Stammrechtssatz, GRS wie 2006/15/0117; er betrifft das Pauschale nach § 17 Abs 6 mit der Verordnung BGBl. II 2001/382, das »an die Stelle des Werbungskostenpauschbetrages gemäß § 16 Abs. 3 EStG 1988« tritt): »Sind die
  tatsächlichen Werbungskosten höher als das Pauschale, dann sind die gesamten Werbungskosten
  nachzuweisen. Das Pauschale ist dann grundsätzlich nicht mehr zu berücksichtigen. Lediglich die in
  § 16 Abs. 3 letzter Satz aufgezählten Aufwendungen sind ohne Anrechnung auf das
  Werbungskostenpauschale abzusetzen«. Die Übertragung auf den Pauschbetrag von 132 Euro ist eine
  **Analogie** (derselbe Satz nennt § 16 Abs 3 als das, was das Pauschale ersetzt); das Modell macht sie
  in `werbungskostenAbzugCent`.

## Befunde

* **Großes Pendlerpauschale nie kleiner, bis auf genau 20 km (`gross_nie_weniger_als_klein`,
  `bei_genau_20km_klein_groesser`):** Bei Unzumutbarkeit des Massenverkehrsmittels ist das Pauschale
  für jede Entfernung außer genau 20 km mindestens so hoch wie das kleine. Bei genau 20 km gibt der
  Wortlaut dem kleinen Pauschale 696 Euro (lit c „mindestens 20 km“), dem großen aber nur 372 Euro
  (lit d „2 km bis 20 km“). Das ist ein Rand der Stufen im Wortlaut; ob die Praxis (Pendlerrechner,
  ganze Kilometer) das so anwendet, ist nicht modelliert.
* **Mehr Kilometer, nie weniger Pauschale (`pauschale_monoton_klein`, `pauschale_monoton_gross`).**
* **Das kleine Pauschale beginnt erst bei 20 km (`klein_unter_20km_nichts`):** Wer 19,9 km fährt und
  ein Massenverkehrsmittel benutzen kann, bekommt kein Pendlerpauschale (nur Verkehrsabsetzbetrag, wegen
  des Pendlereuros siehe `Absetzbetraege`); das große beginnt bei 2 km.
* **Dienstwagen schließt aus (`dienstwagen_kein_pauschale`).**
* **Weniger als vier Fahrtage im Monat, nichts (`fahrtage_stufen`):** Stufen: 11 Tage voll, 8 bis 10
  zwei Drittel, 4 bis 7 ein Drittel.
* **Pauschbetrag erzeugt nie einen Verlust (`pauschbetrag_kein_verlust`)** und wer mehr als 132 Euro
  nachweist, bekommt nur den Nachweis, nicht beides (`nachweis_ersetzt_pauschbetrag`, Analogie zu den
  Rechtssätzen).
* **Mobiliar für den Arbeitsplatz in der Wohnung ab 2027 (`mobiliar2027_nur_vereinbarung`,
  `mobiliar2027_hoechstens_300`):** Bis 2026 verlangt Z 7a mindestens 26 Telearbeitstage (`mobiliarCent`), ab 2027
  eine Vereinbarung mit dem Arbeitgeber über die Tätigkeit (auch) in der Wohnung (`mobiliarCent2027`); der
  Höchstbetrag von 300 Euro bleibt. Wer 2027 an 30 Tagen zu Hause arbeitet, aber nichts vereinbart hat, verliert den
  Abzug; wer vereinbart hat und weniger als 26 Tage arbeitet, bekommt ihn (Änderungstest in `Aenderungen.lean`).

**Annahmen:** Entfernungen in Metern (so sind „mindestens“ und „mehr als“ genau abbildbar); das
Monatspauschale ist ein Zwölftel des Jahresbetrags in ganzen Cent (abgerundet); die Zumutbarkeit des
Massenverkehrsmittels ist ein Parameter (die Pendlerverordnung ist nicht modelliert).

## Nicht modelliert

* Die Kriterien für Entfernung und Zumutbarkeit (Verordnung nach lit j, Pendlerrechner), mehrere
  Wohnsitze (lit f), Erklärung an den Arbeitgeber (lit g), Fortzahlung bei Krankenstand (lit h),
  Werkverkehr und Zuwendungen beim Pendlereuro (lit i), der Höchstanspruch eines vollen Pauschales je Monat (lit e letzter
  Satz) und Familienheimfahrten.
* Alle übrigen Werbungskosten (Z 1 bis 5, 7 bis 10 und Abs 2) als Rechenwerte: Sie sind Parameter
  (`Eingabe.ohneAnrechnungCent`, `Eingabe.nachgewiesenCent`). Nicht modelliert sind das
  Telearbeitspauschale (§ 26 Z 9, ab 2027 ebenfalls geändert, siehe § 124b Z 497) und die Abschreibung (Z 8) sowie
  die Durchschnittssätze (§ 17); die Kürzung digitaler Arbeitsmittel um das Telearbeitspauschale (Z 7 bis 2026) und
  Z 7a lit b (Differenz auf drei Euro je Telearbeitstag, bis 2026).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 Abs 1 Z 6, Z 7a, Abs 3, § 33 Abs 5 Z 4 EStG, VwGH Ro 2023/13/0009 | `gross_nie_weniger_als_klein`, `bei_genau_20km_klein_groesser`, `pauschale_monoton_klein`, `pauschbetrag_kein_verlust`, `nachweis_ersetzt_pauschbetrag`

namespace AustrianLawLean.EStG.Werbungskosten

/-! ## Pendlerpauschale (§ 16 Abs 1 Z 6) -/

/-- Art des Pendlerpauschales: klein (lit c, Massenverkehrsmittel zumutbar) oder groß (lit d, nicht
    zumutbar hinsichtlich der halben Entfernung). -/
inductive Pendlerart where
  | klein
  | gross
  deriving DecidableEq, Repr

/-- § 16 Abs 1 Z 6 lit c und d: Das Pendlerpauschale in ganzen Euro pro Jahr für eine Entfernung
    von `meter` Metern (einfache Strecke Wohnung zu Arbeitsstätte). -/
def jahrespauschaleEuro (art : Pendlerart) (meter : Nat) : Nat :=
  match art with
  | .klein =>
    if meter < 20000 then 0 else if meter ≤ 40000 then 696 else if meter ≤ 60000 then 1356 else 2016
  | .gross =>
    if meter < 2000 then 0 else if meter ≤ 20000 then 372 else if meter ≤ 40000 then 1476
    else if meter ≤ 60000 then 2568 else 3672

/-- Mehr Entfernung gibt nie weniger kleines Pendlerpauschale. -/
theorem pauschale_monoton_klein {a b : Nat} (h : a ≤ b) :
    jahrespauschaleEuro .klein a ≤ jahrespauschaleEuro .klein b := by
  unfold jahrespauschaleEuro
  (repeat' split) <;> omega

/-- Mehr Entfernung gibt nie weniger großes Pendlerpauschale. -/
theorem pauschale_monoton_gross {a b : Nat} (h : a ≤ b) :
    jahrespauschaleEuro .gross a ≤ jahrespauschaleEuro .gross b := by
  unfold jahrespauschaleEuro
  (repeat' split) <;> omega

/-- Das große Pendlerpauschale ist für jede Entfernung außer genau 20 km mindestens so hoch wie das
    kleine. -/
theorem gross_nie_weniger_als_klein {meter : Nat} (h : meter ≠ 20000) :
    jahrespauschaleEuro .klein meter ≤ jahrespauschaleEuro .gross meter := by
  simp only [jahrespauschaleEuro]
  (repeat' split) <;> first | decide | omega

/-- Genau bei 20 km (20 000 Metern) ist das kleine Pauschale höher als das große: „mindestens 20 km
    bis 40 km“ gibt 696 Euro (lit c), aber „mindestens 2 km bis 20 km“ nur 372 Euro (lit d). Schon
    ein Meter mehr gibt dem großen Pauschale 1 476 Euro. Wortlaut-Randfall der Stufen. -/
theorem bei_genau_20km_klein_groesser :
    jahrespauschaleEuro .klein 20000 = 696 ∧ jahrespauschaleEuro .gross 20000 = 372 ∧
    jahrespauschaleEuro .gross 20001 = 1476 := by
  decide

/-- Unter 20 km gibt es kein kleines Pendlerpauschale. -/
theorem klein_unter_20km_nichts {meter : Nat} (h : meter < 20000) :
    jahrespauschaleEuro .klein meter = 0 := by
  unfold jahrespauschaleEuro
  simp [h]

/-- § 16 Abs 1 Z 6 lit e: Anteil des Pauschales nach den Fahrtagen im Kalendermonat als
    (Zähler, Nenner): ab 11 Tagen voll, 8 bis 10 zwei Drittel, 4 bis 7 ein Drittel, sonst nichts. -/
def fahrtageAnteil (tage : Nat) : Nat × Nat :=
  if 11 ≤ tage then (1, 1) else if 8 ≤ tage then (2, 3) else if 4 ≤ tage then (1, 3) else (0, 1)

/-- Die Stufen der Fahrtage an Beispielen. -/
theorem fahrtage_stufen :
    fahrtageAnteil 11 = (1, 1) ∧ fahrtageAnteil 10 = (2, 3) ∧ fahrtageAnteil 8 = (2, 3) ∧
    fahrtageAnteil 7 = (1, 3) ∧ fahrtageAnteil 4 = (1, 3) ∧ fahrtageAnteil 3 = (0, 1) := by
  decide

/-- Der Anteil des Pauschales ist nie größer als das volle Pauschale. -/
theorem fahrtage_anteil_hoechstens_eins (tage : Nat) :
    (fahrtageAnteil tage).1 ≤ (fahrtageAnteil tage).2 := by
  unfold fahrtageAnteil
  (repeat' split) <;> decide

/-- § 16 Abs 1 Z 6 lit b bis e: Das Pendlerpauschale für einen Kalendermonat in Cent: kein Anspruch
    mit arbeitgebereigenem Kraftfahrzeug (`dienstwagen`), sonst ein Zwölftel des Jahresbetrags mal dem
    Anteil nach den Fahrtagen. -/
def monatspauschaleCent (dienstwagen : Bool) (art : Pendlerart) (meter tage : Nat) : Nat :=
  if dienstwagen then 0
  else
    let a := fahrtageAnteil tage
    (100 * jahrespauschaleEuro art meter / 12) * a.1 / a.2

/-- § 16 Abs 1 Z 6 lit i sublit bb: Das Pendlerpauschale für das Jahr in Cent, aus den Fahrtagen der
    zwölf Kalendermonate, vermindert um die vom Arbeitgeber getragenen Kosten einer Wochen-, Monats-
    oder Jahreskarte (`arbeitgeberKartenCent`). -/
def jahrespauschaleCent (dienstwagen : Bool) (art : Pendlerart) (meter : Nat)
    (tageProMonat : List Nat) (arbeitgeberKartenCent : Nat) : Nat :=
  (tageProMonat.foldl (fun acc t => acc + monatspauschaleCent dienstwagen art meter t) 0)
    - arbeitgeberKartenCent

/-- Zwölf Monate mit je 20 Fahrtagen (ein typischer Vollzeitjob). -/
def zwoelfMalVoll : List Nat := List.replicate 12 20

/-- § 33 Abs 5 Z 4 mit § 16 Abs 1 Z 6 lit b und e: Der Pendlereuro für einen Kalendermonat in Cent:
    sechs Euro je ganzem Kilometer (abgerundet) der einfachen Strecke im Jahr, ein Zwölftel, nach den
    Fahrtagen wie das Pendlerpauschale; kein Pendlereuro ohne Anspruch auf ein Pendlerpauschale oder mit
    arbeitgebereigenem Kraftfahrzeug. -/
def pendlereuroMonatCent (dienstwagen : Bool) (art : Pendlerart) (meter tage : Nat) : Nat :=
  if dienstwagen || jahrespauschaleEuro art meter = 0 then 0
  else
    let a := fahrtageAnteil tage
    (Absetzbetraege.pendlereuroCent true true (meter / 1000) / 12) * a.1 / a.2

/-- Der Pendlereuro für das Jahr in Cent aus den Fahrtagen der zwölf Kalendermonate. -/
def pendlereuroJahrCent (dienstwagen : Bool) (art : Pendlerart) (meter : Nat) (tageProMonat : List Nat) :
    Nat :=
  tageProMonat.foldl (fun acc t => acc + pendlereuroMonatCent dienstwagen art meter t) 0

/-- Beispiele: 35 km, zwölf Monate mit 20 Fahrtagen: 210 Euro; 19,9 km mit zumutbarem
    Massenverkehrsmittel (kein Pendlerpauschale): nichts; Dienstwagen: nichts. -/
theorem beispiele_pendlereuro :
    pendlereuroJahrCent false .gross 35000 zwoelfMalVoll = 21000 ∧
    pendlereuroJahrCent false .klein 19900 zwoelfMalVoll = 0 ∧
    pendlereuroJahrCent true .gross 35000 zwoelfMalVoll = 0 := by
  decide

/-- Ein arbeitgebereigenes Kraftfahrzeug schließt das Pendlerpauschale aus. -/
theorem dienstwagen_kein_pauschale (art : Pendlerart) (meter tage : Nat) :
    monatspauschaleCent true art meter tage = 0 := by
  simp [monatspauschaleCent]

/-- Dem Verkehrsabsetzbetrag-Modell der Absetzbeträge gibt das Pendlerpauschale den Schalter: Es
    „liegt vor“, wenn der Jahresbetrag über null ist. -/
def hatPendlerpauschale (dienstwagen : Bool) (art : Pendlerart) (meter : Nat) (tageProMonat : List Nat)
    (arbeitgeberKartenCent : Nat) : Bool :=
  0 < jahrespauschaleCent dienstwagen art meter tageProMonat arbeitgeberKartenCent

/-- Beispiele für die Ausgänge: 35 km ohne Massenverkehrsmittel: 1 476 Euro (großes), mit
    zumutbarem Massenverkehrsmittel: 696 Euro (kleines); 19,9 km mit Massenverkehrsmittel: nichts;
    Dienstwagen: nichts; Arbeitgeber zahlt die Jahreskarte 696 Euro: nichts übrig. -/
theorem beispiele_pendlerpauschale :
    jahrespauschaleCent false .gross 35000 zwoelfMalVoll 0 = 147600 ∧
    jahrespauschaleCent false .klein 35000 zwoelfMalVoll 0 = 69600 ∧
    jahrespauschaleCent false .klein 19900 zwoelfMalVoll 0 = 0 ∧
    jahrespauschaleCent true .gross 35000 zwoelfMalVoll 0 = 0 ∧
    jahrespauschaleCent false .klein 35000 zwoelfMalVoll 69600 = 0 ∧
    hatPendlerpauschale false .gross 35000 zwoelfMalVoll 0 = true ∧
    hatPendlerpauschale true .gross 35000 zwoelfMalVoll 0 = false := by
  decide

/-- Wer nur an 9 Tagen im Monat fährt, bekommt zwei Drittel: 1 476 Euro mal zwei Drittel,
    Zwölftel 123 Euro, zwei Drittel 82 Euro im Monat, 984 Euro im Jahr. -/
theorem beispiel_neun_tage :
    jahrespauschaleCent false .gross 35000 (List.replicate 12 9) 0 = 98400 := by
  decide

/-! ## Ergonomisches Mobiliar (§ 16 Abs 1 Z 7a lit a) -/

/-- § 16 Abs 1 Z 7a lit a in der Fassung bis 31. Dezember 2026 (`NOR40274823`): Mobiliar für den
    Telearbeitsplatz bis 300 Euro je Kalenderjahr, wenn mindestens 26 Telearbeitstage geleistet wurden
    (Cent). Was darüber hinausgeht, kann ab dem Folgejahr geltend gemacht werden (nicht modelliert). Für
    die Veranlagung bis 2026 und Lohnzahlungszeiträume bis 31. Dezember 2026 (§ 124b Z 497); ab 2027 gilt
    `mobiliarCent2027`. -/
def mobiliarCent (telearbeitstage ausgabenCent : Nat) : Nat :=
  if 26 ≤ telearbeitstage then min ausgabenCent 30000 else 0

/-- Der Abzug übersteigt nie 300 Euro. -/
theorem mobiliar_hoechstens_300 (t a : Nat) : mobiliarCent t a ≤ 30000 := by
  unfold mobiliarCent
  split <;> omega

/-- § 16 Abs 1 Z 7a in der Fassung ab 1. Jänner 2027 (`NOR40282687`, BGBl. I Nr. 62/2026; erstmals bei der
    Veranlagung für 2027, § 124b Z 497): Mobiliar für den Arbeitsplatz in der Wohnung bis 300 Euro je
    Kalenderjahr, wenn der Arbeitnehmer „auf Grund einer mit dem Arbeitgeber getroffenen Vereinbarung seine
    berufliche Tätigkeit (auch) in der Wohnung ausgeübt hat“ (Cent). Die Zahl der Telearbeitstage spielt keine
    Rolle mehr. Das Modell kennt die Vereinbarung nur als Eingabe (`vereinbarung`). Nicht modelliert: der Vortrag
    des Überschreitungsbetrags ab dem Folgejahr und die Voraussetzung, dass keine Ausgaben für ein Arbeitszimmer
    (§ 20 Abs 1 Z 2 lit d) berücksichtigt werden. -/
def mobiliarCent2027 (vereinbarung : Bool) (ausgabenCent : Nat) : Nat :=
  if vereinbarung then min ausgabenCent 30000 else 0

/-- Der Abzug ab 2027 übersteigt nie 300 Euro. -/
theorem mobiliar2027_hoechstens_300 (v : Bool) (a : Nat) : mobiliarCent2027 v a ≤ 30000 := by
  unfold mobiliarCent2027
  split <;> omega

/-- Ab 2027 hängt der Abzug nur an der Vereinbarung mit dem Arbeitgeber, nicht an der Zahl der
    Telearbeitstage: Ohne Vereinbarung gibt es nichts, mit Vereinbarung die Ausgaben bis 300 Euro. -/
theorem mobiliar2027_nur_vereinbarung (a : Nat) :
    mobiliarCent2027 false a = 0 ∧ mobiliarCent2027 true a = min a 30000 := by
  simp [mobiliarCent2027]

/-! ## Pauschbetrag (Abs 3) -/

/-- § 16 Abs 3: Der Pauschbetrag von 132 Euro in Cent. -/
def pauschbetragCent : Nat := 13200

/-- Eingaben für die Ermittlung der Einkünfte aus nichtselbständiger Arbeit. -/
structure Eingabe where
  /-- Bezüge (laufend und tariflich besteuerte sonstige), nach § 15 EStG, in Cent. -/
  bezuegeCent : Nat
  /-- Werbungskosten, die ohne Anrechnung auf den Pauschbetrag abzusetzen sind (Abs 3 letzter Satz:
      Gewerkschaftsbeiträge, SV-Beiträge, Wohnbauförderungsbeitrag, Mobiliar, Pendlerpauschale,
      Werkverkehr, Abs 2), in Cent. -/
  ohneAnrechnungCent : Nat
  /-- Nachgewiesene übrige Werbungskosten (etwa Arbeitsmittel, Fortbildung), in Cent. -/
  nachgewiesenCent : Nat
  /-- Der Pensionistenabsetzbetrag steht zu: dann gibt es keinen Pauschbetrag (Abs 3 Satz 2). -/
  pensionist : Bool := false

/-- § 16 Abs 3 Satz 3: Der Pauschbetrag, der tatsächlich abgesetzt wird (Cent). Er ist höchstens
    132 Euro und höchstens die Einkünfte vor dem Pauschbetrag („nicht zu einem Verlust aus nichtselbständiger Arbeit führen“);
    für Pensionisten null. -/
def pauschbetragAbzugCent (pensionist : Bool) (einkuenfteVorPauschbetrag : Int) : Nat :=
  if pensionist then 0 else min pauschbetragCent einkuenfteVorPauschbetrag.toNat

/-- Einkünfte vor Pauschbetrag und übrigen Werbungskosten. -/
def einkuenfteVorCent (e : Eingabe) : Int := (e.bezuegeCent : Int) - e.ohneAnrechnungCent

/-- § 16 Abs 3: Der Abzug für die übrigen Werbungskosten: der Pauschbetrag oder, wenn höher, die
    nachgewiesenen Werbungskosten (Analogie zu VwGH Ro 2023/13/0009: Nachweis statt Pauschale). -/
def werbungskostenAbzugCent (e : Eingabe) : Nat :=
  max e.nachgewiesenCent (pauschbetragAbzugCent e.pensionist (einkuenfteVorCent e))

/-- Die Einkünfte aus nichtselbständiger Arbeit in Cent (Bezüge minus alle Werbungskosten). Ein
    Verlust ist möglich, wenn die nachgewiesenen Werbungskosten die Einkünfte übersteigen. -/
def einkuenfteCent (e : Eingabe) : Int :=
  einkuenfteVorCent e - werbungskostenAbzugCent e

/-- Der Pauschbetrag führt nie zu einem Verlust: Ohne nachgewiesene Werbungskosten sind die
    Einkünfte nicht negativ, wenn die Bezüge die Werbungskosten ohne Anrechnung decken. -/
theorem pauschbetrag_kein_verlust (e : Eingabe) (h : e.ohneAnrechnungCent ≤ e.bezuegeCent)
    (h0 : e.nachgewiesenCent = 0) : 0 ≤ einkuenfteCent e := by
  unfold einkuenfteCent werbungskostenAbzugCent pauschbetragAbzugCent einkuenfteVorCent
  rw [h0]
  split <;> simp [pauschbetragCent] <;> omega

/-- Wer mehr als den Pauschbetrag nachweist, bekommt genau den Nachweis (nicht Nachweis plus
    Pauschbetrag). -/
theorem nachweis_ersetzt_pauschbetrag (e : Eingabe) (h : pauschbetragCent < e.nachgewiesenCent) :
    werbungskostenAbzugCent e = e.nachgewiesenCent := by
  unfold werbungskostenAbzugCent pauschbetragAbzugCent
  split
  · omega
  · have : min pauschbetragCent (einkuenfteVorCent e).toNat ≤ pauschbetragCent := Nat.min_le_left _ _
    omega

/-- Pensionisten haben ohne Nachweis keinen Pauschbetrag. -/
theorem pensionist_kein_pauschbetrag (e : Eingabe) (h : e.pensionist = true)
    (h0 : e.nachgewiesenCent = 0) : werbungskostenAbzugCent e = 0 := by
  unfold werbungskostenAbzugCent pauschbetragAbzugCent
  rw [h, h0]
  simp

/-- Beispiele für alle Ausgänge: 30 000 Euro Bezüge, 1 500 Euro ohne Anrechnung, nichts nachgewiesen:
    132 Euro Pauschbetrag; 500 Euro nachgewiesen: 500 statt 132; Pensionist: nichts; Bezüge 100 Euro
    (kleiner als der Pauschbetrag): nur 100 Euro Pauschbetrag, kein Verlust. -/
theorem beispiele_pauschbetrag :
    werbungskostenAbzugCent { bezuegeCent := 3000000, ohneAnrechnungCent := 150000, nachgewiesenCent := 0 }
      = 13200 ∧
    werbungskostenAbzugCent { bezuegeCent := 3000000, ohneAnrechnungCent := 150000, nachgewiesenCent := 50000 }
      = 50000 ∧
    werbungskostenAbzugCent { bezuegeCent := 3000000, ohneAnrechnungCent := 150000, nachgewiesenCent := 0,
                              pensionist := true } = 0 ∧
    einkuenfteCent { bezuegeCent := 10000, ohneAnrechnungCent := 0, nachgewiesenCent := 0 } = 0 := by
  decide

end AustrianLawLean.EStG.Werbungskosten
