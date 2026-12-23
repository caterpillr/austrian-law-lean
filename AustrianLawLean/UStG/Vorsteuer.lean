import AustrianLawLean.UStG.Rechnung
import AustrianLawLean.UStG.Steuersatz

/-!
# Vorsteuerabzug und Reverse Charge (§ 12 und § 19 UStG 1994)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. UStG 1994 § 12 (`NOR40263528`), § 19
(`NOR40273700`), § 11 (`NOR40273699`, siehe `UStG.Rechnung`).

Zitate:
* **§ 12 Abs 1 Z 1 lit a UStG (Sätze 1 und 2):** „Der Unternehmer kann die folgenden Vorsteuerbeträge
  abziehen: 1. a) Die von anderen Unternehmern in einer Rechnung (§ 11) an ihn gesondert ausgewiesene
  Steuer für Lieferungen oder sonstige Leistungen, die im Inland für sein Unternehmen ausgeführt worden
  sind. Findet keine Überrechnung gemäß § 215 Abs. 4 BAO in Höhe der gesamten auf die Lieferung oder
  sonstige Leistung entfallenden Umsatzsteuer auf das Abgabenkonto des Leistungserbringers statt, ist
  bei einem Unternehmer, der seine Umsätze nach vereinnahmten Entgelten (§ 17) besteuert, zusätzliche
  Voraussetzung, dass die Zahlung geleistet worden ist.“ Satz 3 und 4: „Dies gilt nicht bei
  Unternehmen im Sinne des § 17 Abs. 1 zweiter Satz oder wenn die Umsätze des Unternehmers nach § 1
  Abs. 1 Z 1 und 2 im vorangegangenen Veranlagungszeitraum 2 000 000 Euro übersteigen.“
* **§ 12 Abs 1 Z 3 UStG (Satz 1):** „die gemäß § 19 Abs. 1 zweiter Satz, Abs. 1a, Abs. 1b, Abs. 1c, Abs.
  1d und Abs. 1e geschuldeten Beträge für Lieferungen und sonstige Leistungen, die im Inland für sein
  Unternehmen ausgeführt worden sind.“
* **§ 12 Abs 2 Z 1 UStG:** „a) Lieferungen und sonstige Leistungen sowie die Einfuhr von Gegenständen
  gelten als für das Unternehmen ausgeführt, wenn sie für Zwecke des Unternehmens erfolgen und wenn sie
  zu mindestens 10% unternehmerischen Zwecken dienen. b) Der Unternehmer kann Lieferungen oder sonstige
  Leistungen sowie Einfuhren nur insoweit als für das Unternehmen ausgeführt behandeln, als sie
  tatsächlich unternehmerischen Zwecken dienen, sofern sie mindestens 10% unternehmerischen Zwecken
  dienen.“
* **§ 12 Abs 2 Z 2 UStG (Satz 1) und Z 2a:** „Nicht als für das Unternehmen ausgeführt gelten
  Lieferungen, sonstige Leistungen oder Einfuhren, a) deren Entgelte überwiegend keine abzugsfähigen
  Ausgaben (Aufwendungen) im Sinne des § 20 Abs. 1 Z 1 bis 5 des Einkommensteuergesetzes 1988 oder der
  §§ 8 Abs. 2 und 12 Abs. 1 Z 1 bis 5 des Körperschaftsteuergesetzes 1988 sind, b) die im Zusammenhang
  mit der Anschaffung (Herstellung), Miete oder dem Betrieb von Personenkraftwagen,
  Kombinationskraftwagen oder Krafträdern stehen, ausgenommen Fahrschulkraftfahrzeuge,
  Vorführkraftfahrzeuge und Kraftfahrzeuge, die ausschließlich zur gewerblichen Weiterveräußerung
  bestimmt sind, sowie Kraftfahrzeuge, die zu mindestens 80% dem Zweck der gewerblichen
  Personenbeförderung oder der gewerblichen Vermietung dienen.“ „2a. Lieferungen, sonstige Leistungen
  oder Einfuhren, die im Zusammenhang mit der Anschaffung (Herstellung), Miete oder dem Betrieb von
  Personenkraftwagen, Kombinationskraftwagen oder Krafträdern mit einem CO 2 -Emissionswert von 0
  Gramm pro Kilometer stehen und für die nicht nach § 12 Abs. 2 Z 2 lit. b ein Vorsteuerabzug
  vorgenommen werden kann, berechtigen nach den allgemeinen Vorschriften des § 12 zum Vorsteuerabzug.“
* **§ 19 Abs 1 UStG (Auszug):** „Steuerschuldner ist in den Fällen des § 1 Abs. 1 Z 1 und 2 der
  Unternehmer, in den Fällen des § 11 Abs. 14 der Aussteller der Rechnung. Bei sonstigen Leistungen
  (ausgenommen die entgeltliche Duldung der Benützung von Bundesstraßen, die in § 3a Abs. 11a genannten
  Leistungen sowie die Vermietung von Grundstücken) und bei Werklieferungen wird die Steuer vom
  Empfänger der Leistung geschuldet, wenn – der leistende Unternehmer im Inland weder sein Unternehmen
  betreibt noch eine an der Leistungserbringung beteiligte Betriebsstätte hat und – der
  Leistungsempfänger Unternehmer im Sinne des § 3a Abs. 5 Z 1 und 2 ist oder eine juristische Person des
  öffentlichen Rechts ist, die Nichtunternehmer im Sinne des § 3a Abs. 5 Z 3 ist.“
* **§ 19 Abs 1a UStG (Auszug):** „Bei Bauleistungen wird die Steuer vom Empfänger der Leistung
  geschuldet, wenn der Empfänger Unternehmer ist, der seinerseits mit der Erbringung der Bauleistungen
  beauftragt ist.“ „Werden Bauleistungen an einen Unternehmer erbracht, der üblicherweise selbst
  Bauleistungen erbringt, so wird die Steuer für diese Bauleistungen stets vom Leistungsempfänger
  geschuldet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** UStR 2000 Rz 1819, 1828 und 1875 (BMF-Findok, Fassung 23 ab 25. 11. 2026, GZ 2026-0.986.140; Abschnitte 12.1.2.1 und 12.1.4, Kapitelfassung ab 25. 11. 2026; abgerufen am 14. 12. 2026; Register-Ids `bmf-findok/ustr-2000/rz-1819`, `bmf-findok/ustr-2000/rz-1828` und `bmf-findok/ustr-2000/rz-1875`; Quelle: Bundesministerium für Finanzen, Findok):
* **UStR 2000 Rz 1819:** „Für Umsätze an Istbesteuerer gilt als zusätzliche Voraussetzung für den Vorsteuerabzug, dass die Zahlung geleistet worden ist.“ Und: „Wird eine Lieferung oder eine sonstige Leistung von einem der von § 12 Abs. 1 Z 1 lit. a zweiter Satz UStG 1994 erfassten Istbesteuerer in Raten bezahlt, steht der Vorsteuerabzug entsprechend der bereits entrichteten Teilzahlungen zu.“ Verhältnis zum modellierten Gesetz (§ 12 Abs 1 Z 1 lit a UStG 1994): **deckt** das Zahlungserfordernis samt 2-Mio.-Euro- und Überrechnungsausnahme und **ergänzt** es um den anteiligen Vorsteuerabzug bei Ratenzahlungen (siehe `abzugBeiRaten`; die Richtlinie gibt keine Rundung auf ganze Cent vor, sie ist die Eingabe `Rundung`).
* **UStR 2000 Rz 1828:** „Wurde für eine an den Unternehmer bewirkte Lieferung oder sonstige Leistung ein Beleg ausgestellt, der grundsätzlich als Rechnung zu qualifizieren ist, aber Mängel (zB unvollständige Angabe des Abnehmers) aufweist, so berechtigt diese Abrechnung nur nach entsprechender Rechnungsberichtigung durch den Leistenden, oder wenn die Finanzverwaltung aus vom Leistungsempfänger beigebrachten Unterlagen über alle notwendigen Informationen für den Nachweis der materiellen Voraussetzungen verfügt, zum Vorsteuerabzug“. Und: „Der Vorsteuerabzug darf im Fall der Rechnungsberichtigung erst in dem Veranlagungs-(Voranmeldungs-)zeitraum vorgenommen werden, in dem die Berichtigung der mangelhaften Rechnung erfolgt (keine Rückwirkung).“ Verhältnis zum modellierten Gesetz (§ 12 Abs 1 Z 1 lit a iVm § 11 UStG 1994): **weiter** hinsichtlich der Zulassung eines anderweitigen Nachweises der materiellen Voraussetzungen (in Anlehnung an EuGH *Barlis 06* und VwGH Ro 2019/13/0030; im Modell verlangt der Abzug eine formal mangelfreie Rechnung) und **offen** bzw. spannungsreich hinsichtlich des Ausschlusses der Rückwirkung einer Rechnungsberichtigung (gegenüber unionsrechtlicher Judikatur).
* **UStR 2000 Rz 1875:** „Der Leistungsempfänger darf - bei Vorliegen der weiteren Voraussetzungen - zum selben Zeitpunkt (für denselben Voranmeldungszeitraum, in dem die Steuerschuld entsteht) diese Umsatzsteuer als Vorsteuer abziehen, sodass es bei zu vollem Vorsteuerabzug berechtigten Unternehmern zu keiner (auch nicht zu einer vorübergehenden) Umsatzsteuerbelastung kommt.“ Und: „In den Fällen des Übergangs der Steuerschuld steht auch bei Versteuerung nach vereinnahmten Entgelten (§ 17 UStG 1994) der Vorsteuerabzug für denselben Voranmeldungszeitraum zu, in dem die Steuerschuld entsteht, unabhängig vom Zeitpunkt der Bezahlung der Leistung.“ Verhältnis zum modellierten Gesetz (§ 12 Abs 1 Z 3 iVm § 19 UStG 1994): **deckt** die Neutralität des Reverse Charge und **ergänzt** die Klarstellung, dass die Zahlungsvoraussetzung für Istbesteuerer bei § 12 Abs 1 Z 3 nicht gilt.

## Rechtsprechung

Abfrage: `ris.py judikatur "UStG 1994 §12" --gericht Vwgh` (599 Treffer, die ersten zehn gesehen) und
`"UStG 1994 §11"`.
* VwGH 11.6.2026, Ra 2026/13/0071, ECLI:AT:VWGH:2026:RA2026130071.L02 (Normen: § 11, § 12 Abs 1 Z 1): »Der Liefer- oder Leistungszeitraum stellt ein Rechnungsmerkmal dar, dessen Fehlen eine formal
  mangelhafte Rechnung begründet (vgl. EuGH 15.9.2016, C-516/14, Barlis 06, Rn 30 ff).« **Anwendung**
  (nicht im Rechtssatz): Das Modell verlangt für den Abzug nach Abs 1 Z 1 lit a eine Rechnung ohne
  Mangel; fehlt das Leistungsdatum, gibt es im Modell keinen Abzug.
* VwGH 22.4.2026, Ra 2023/15/0099, ECLI:AT:VWGH:2026:RA2023150099.L02: »Eine solche, nur aufgrund der
  Rechnung geschuldete Umsatzsteuer, berechtigt nicht zum Vorsteuerabzug« (zu § 11 Abs 12 und § 12).
  Im Modell: `steuerTatsaechlichGeschuldet = false`.
* VwGH 2. 9. 2026, Ra 2023/15/0056, Rechtssätze L01 bis L05, L07, L09 und L10 (ECLI:AT:VWGH:2026:RA2023150056.L01 usw.; Normen: KStG § 8 Abs 2, § 12 Abs 2 Z 2 lit a), Stammrechtssatz L01: Erreicht die tatsächliche Miete bei der Überlassung von nicht dem Betriebsvermögen zuzuordnenden Wohngebäuden »nicht eine (nahezu) fremdübliche Höhe«, »wird eine mit der Vermietung in Zusammenhang stehende Vorleistung vom Vermieter zur Gänze für verdeckte Ausschüttungen iSd § 8 Abs. 2 KStG 1988 bezogen und tritt damit der Vorsteuerausschluss des § 12 Abs. 2 Z 2 lit. a UStG 1994 ein«; L03: „Kommt es zum Vorsteuerausschluss gemäß § 12 Abs. 2 Z 2 lit. a UStG 1994, unterliegt die Vermietungstätigkeit nicht der Umsatzsteuer“; L02: im Allgemeinen sei „ein Renditesatz in der
  Bandbreite von 3 bis 5 %“ zu erzielen (Renditemiete). **Anwendung** (nicht im Rechtssatz): Das Modell
  übernimmt den Ausschluss der Z 2 lit a als Eingabe (`Bezug.ausgabenNichtAbzugsfaehig`); ob bei der
  Überlassung von Wohnimmobilien an Gesellschafter eine verdeckte Ausschüttung vorliegt (Fremdüblichkeit
  der Miete, Renditemiete, repräsentatives Wohngebäude), ist nicht modelliert. Die Rechtssätze
  bestätigen das Modell nicht und widersprechen ihm nicht.

## Befunde

* **Ohne ordnungsgemäße Rechnung kein Abzug (`abzug_braucht_rechnung`, `kein_abzug_ohne_leistungsdatum`):**
  Fehlt auf der Rechnung das Leistungsdatum, gibt es im Modell keinen Vorsteuerabzug, auch wenn der
  Steuerbetrag ausgewiesen und bezahlt ist. Ob eine nachträgliche Berichtigung den Abzug rettet, ist
  nicht modelliert.
* **Pkw (Fahrzeugart `.pkw`) gibt keinen Vorsteuerabzug (`pkw_kein_abzug`)**, es sei denn, eine Ausnahme der Z 2 lit b
  trifft zu (Fahrschule, Vorführwagen, gewerbliche Weiterveräußerung, Personenbeförderung oder
  Vermietung zu mindestens 80 %) oder das Fahrzeug stößt 0 Gramm CO2 je Kilometer aus (Z 2a, siehe die Beispiele am Ende).
* **Abzug nur im unternehmerischen Ausmaß (`abzug_ist_anteil`, höchstens die ausgewiesene Steuer:
  `abzug_hoechstens_steuer`), und nur ab 10 % (`unter_zehn_prozent`).**
* **Reverse Charge ist bei vollem Abzugsrecht neutral (`reverse_charge_neutral`):** Der Empfänger
  schuldet die Steuer und zieht sie als Vorsteuer wieder ab.
* **Raten nach der Leistung (`ratenAnteil_monoton`, `ratenabzug_voll`):** Mit jeder weiteren Zahlung sinkt der
  kumulierte Abzug nie, und eine Zahlung in voller Höhe führt zum bisherigen Abzug. Das beruht allein auf UStR 2000
  Rz 1819 (Richtlinie, kein Gesetz). Die Wahl der Rundung verschiebt den Abzug höchstens um einen Cent
  (`ratenAnteil_rundung_ein_cent`).

**Annahmen:** Der Betrag der Vorsteuer ist die ausgewiesene (bei Reverse Charge die geschuldete) Steuer
in Cent, abgerundet auf den unternehmerischen Anteil in Prozent. Ob der Unternehmer die Leistung „für
sein Unternehmen“ bezieht, ergibt sich nur aus dem Anteil in Prozent, den der Aufrufer angibt. Bei Zahlung in
Raten (`abzugBeiRaten`) ist die Rundung des anteiligen Abzugs auf ganze Cent eine Eingabe (`Steuersatz.Rundung`,
dieselbe wie in `UStG.Anzahlungsabgleich` und `UStG.Rechnungsbetraege`), weil weder § 12 noch Rz 1819 eine
Methode nennen.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026): 67 Mutanten, 55 gültig, 54 getötet, 1 überlebt, 12 ungültig. Der überlebende Mutant betrifft `steuerschuldner` (vorbestehend, nicht Gegenstand von #1182). Ohne brechenden Mutanten bleiben die Sätze `kein_abzug_ohne_leistungsdatum` und `ratenAnteil_hoechstens`.

## Nicht modelliert

* Einfuhrumsatzsteuer (Abs 1 Z 2), innergemeinschaftlicher Erwerb (Abs 1 Z 3 für den Erwerb), die
  Verordnungen nach Abs 1 Z 3, Abs 2 Z 3 und 4, § 12 Abs 3 (Ausschluss bei steuerfreien Umsätzen) und
  Abs 10 bis 12 (Berichtigung des Vorsteuerabzugs), Anzahlungen (Abs 1 Z 1 lit b; der Beginn des Abzugs steht in `UStG.Anzahlungsabgleich`, nicht hier), der Ausnahme für
  § 17 Abs 1 zweiter Satz, die Zuordnung des Gegenstandes zum Unternehmen (Abs 2 Z 1 lit b Satz 2:
  schriftliche Mitteilung), die Eigenverbrauchsbesteuerung (§ 1 Abs 1 Z 2), der Begriff der
  Bauleistung im Einzelnen und die Haftung des Leistenden (§ 19 Abs 1 und 1b), Abs 1b bis 1e.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 19 UStG 1994, VwGH Ra 2026/13/0071, Ra 2023/15/0099 | `abzug_braucht_rechnung`, `kein_abzug_ohne_leistungsdatum`, `pkw_kein_abzug`, `reverse_charge_neutral`, `ratenAnteil_monoton`, `ratenabzug_voll`

namespace AustrianLawLean.UStG.Vorsteuer

open Rechnung

/-! ## Steuerschuldner -/

/-- Wer die Umsatzsteuer schuldet. -/
inductive Schuldner where
  /-- § 19 Abs 1 Satz 1: der leistende Unternehmer. -/
  | leistender
  /-- § 19 Abs 1 zweiter Satz, Abs 1a: der Leistungsempfänger (Reverse Charge). -/
  | empfaenger
  deriving DecidableEq, Repr

/-- Die Merkmale für § 19 Abs 1 Satz 2 und Abs 1a. -/
structure Leistungsart where
  /-- Sonstige Leistung oder Werklieferung (nicht Vermietung von Grundstücken …). -/
  sonstigeOderWerk : Bool := false
  /-- § 19 Abs 1 Satz 2: Der Leistende betreibt im Inland weder Unternehmen noch Betriebsstätte. -/
  leistenderAusland : Bool := false
  /-- Der Empfänger ist Unternehmer. -/
  empfaengerUnternehmer : Bool := true
  /-- § 19 Abs 1a: Bauleistung (Herstellung, Instandsetzung, Reinigung … von Bauwerken). -/
  bauleistung : Bool := false
  /-- § 19 Abs 1a Satz 1: Der Empfänger ist seinerseits mit der Erbringung der Bauleistungen
      beauftragt. -/
  empfaengerBeauftragt : Bool := false
  /-- § 19 Abs 1a Satz 4: Der Empfänger erbringt üblicherweise selbst Bauleistungen. -/
  empfaengerUeblichBau : Bool := false
  deriving DecidableEq, Repr

/-- § 19 Abs 1 und 1a: Steuerschuldner. -/
def steuerschuldner (a : Leistungsart) : Schuldner :=
  if a.sonstigeOderWerk && a.leistenderAusland && a.empfaengerUnternehmer then .empfaenger
  else if a.bauleistung && a.empfaengerUnternehmer && (a.empfaengerBeauftragt || a.empfaengerUeblichBau)
    then .empfaenger
  else .leistender

/-! ## Vorsteuerabzug -/

/-- Fahrzeug im Zusammenhang mit dem Bezug (§ 12 Abs 2 Z 2 lit b und Z 2a). -/
inductive Fahrzeug where
  /-- Kein Pkw, Kombi oder Kraftrad. -/
  | keines
  /-- Pkw, Kombi oder Kraftrad mit Verbrennungsmotor, ohne Ausnahme. -/
  | pkw
  /-- Pkw mit einer Ausnahme der Z 2 lit b (Fahrschule, Vorführwagen, Weiterveräußerung,
      mindestens 80 % Personenbeförderung oder Vermietung). -/
  | pkwAusnahme
  /-- Pkw, Kombi oder Kraftrad mit 0 Gramm CO2 je Kilometer (Z 2a). -/
  | nullEmission
  deriving DecidableEq, Repr

/-- Ein Bezug von einem anderen Unternehmer, für den Vorsteuer abgezogen werden soll. -/
structure Bezug where
  /-- Die Rechnung und ihre Umstände (§ 11). -/
  rechnung : Rechnung
  umstaende : Umstaende
  /-- Ausgewiesene Umsatzsteuer, bei Reverse Charge die geschuldete, in Cent. -/
  steuer : Nat
  /-- Abs 1 Z 1 lit a: Die Leistung ist im Inland ausgeführt worden. -/
  imInland : Bool := true
  /-- Die Umsatzsteuer wird nach den Vorschriften des UStG tatsächlich geschuldet (nicht nur auf Grund
      der Rechnung, § 11 Abs 12). -/
  steuerTatsaechlichGeschuldet : Bool := true
  /-- Abs 2 Z 1: Anteil der unternehmerischen Zwecke in Prozent (0 bis 100). -/
  unternehmerAnteil : Nat := 100
  /-- Abs 2 Z 2 lit a: Die Entgelte sind überwiegend keine abzugsfähigen Ausgaben. -/
  ausgabenNichtAbzugsfaehig : Bool := false
  /-- Abs 2 Z 2 lit b, Z 2a. -/
  fahrzeug : Fahrzeug := .keines
  /-- Abs 1 Z 1 lit a Satz 2: Der Unternehmer besteuert nach vereinnahmten Entgelten (§ 17). -/
  istbesteuerer : Bool := false
  /-- Die Zahlung ist geleistet worden. -/
  gezahlt : Bool := false
  /-- Abs 1 Z 1 lit a Satz 2: Überrechnung nach § 215 Abs 4 BAO in Höhe der ganzen Steuer. -/
  ueberrechnung : Bool := false
  /-- Abs 1 Z 1 lit a Satz 4: Umsätze des Vorjahres in Cent. -/
  vorjahresumsatz : Nat := 0
  deriving DecidableEq, Repr

/-- Grund, aus dem kein Vorsteuerabzug möglich ist. -/
inductive Grund where
  /-- Nicht im Inland ausgeführt. -/
  | nichtImInland
  /-- Die Steuer wird nur auf Grund der Rechnung geschuldet (VwGH Ra 2023/15/0099). -/
  | nurAufGrundRechnung
  /-- Weniger als 10 % unternehmerisch (Abs 2 Z 1). -/
  | nichtFuerUnternehmen
  /-- Abs 2 Z 2 lit a. -/
  | keineAbzugsfaehigenAusgaben
  /-- Abs 2 Z 2 lit b. -/
  | personenkraftwagen
  /-- Die Rechnung ist mangelhaft (die Mängel stehen in `UStG.Rechnung.mangel`). -/
  | rechnungMangelhaft
  /-- Abs 1 Z 1 lit a Satz 2: Zahlung noch nicht geleistet. -/
  | zahlungFehlt
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Abziehbare Vorsteuer in Cent. -/
  | abziehbar (betrag : Nat)
  | nichtAbziehbar (grund : Grund)
  /-- Rechnung ohne die von § 12 Abs 1 Z 1 lit a verlangte gesondert ausgewiesene Steuer (übriges
      Gemeinschaftsgebiet, innergemeinschaftliche Lieferung, neues Fahrzeug, Dreiecksgeschäft): Ein Abzug nach
      anderen Vorschriften (Erwerbsteuer, Art 25 Anhang) wird hier nicht geprüft. -/
  | nichtModelliert
  /-- Die Angaben zum Umsatz schließen einander aus (`Rechnung.Umstaende.widerspruechlich`). -/
  | eingabeWiderspruechlich
  deriving DecidableEq, Repr

/-- Abs 1 Z 1 lit a Satz 2 bis 4: Die Zahlung ist Voraussetzung, wenn keine Überrechnung stattfindet,
    der Unternehmer nach vereinnahmten Entgelten besteuert und im Vorjahr höchstens 2 000 000 Euro
    umgesetzt hat (200 000 000 Cent). -/
def zahlungNoetig (b : Bezug) : Bool :=
  !b.ueberrechnung && b.istbesteuerer && decide (b.vorjahresumsatz ≤ 200000000)

/-- § 12 Abs 1 Z 1 lit a, Z 3 und Abs 2: der Vorsteuerabzug aus einem Bezug. Reihenfolge der
    Prüfung: Inland, tatsächliche Steuerschuld, Ausmaß (Abs 2 Z 1), Ausschlüsse der Z 2, Rechnung
    und Zahlung. Bei Reverse Charge (Abs 1 Z 3) ist keine Rechnung und keine Zahlung nötig. -/
def abzug (b : Bezug) : Ergebnis :=
  if b.umstaende.widerspruechlich then .eingabeWiderspruechlich
  else if !b.imInland then .nichtAbziehbar .nichtImInland
  else if !b.steuerTatsaechlichGeschuldet then .nichtAbziehbar .nurAufGrundRechnung
  else if b.unternehmerAnteil < 10 then .nichtAbziehbar .nichtFuerUnternehmen
  else if b.ausgabenNichtAbzugsfaehig then .nichtAbziehbar .keineAbzugsfaehigenAusgaben
  else if b.fahrzeug = .pkw then .nichtAbziehbar .personenkraftwagen
  else if Rechnung.schuldetInland b.umstaende then .abziehbar (b.steuer * min b.unternehmerAnteil 100 / 100)
  else if b.umstaende.reverseChargeEu || Rechnung.binnenmarktOhneSteuer b.umstaende then .nichtModelliert
  else if !ordnungsgemaess b.umstaende b.rechnung then .nichtAbziehbar .rechnungMangelhaft
  else if zahlungNoetig b && !b.gezahlt then .nichtAbziehbar .zahlungFehlt
  else .abziehbar (b.steuer * min b.unternehmerAnteil 100 / 100)

/-! ## Sätze -/

/-- Wer abzieht, hat eine ordnungsgemäße Rechnung, oder es ist Reverse Charge. -/
theorem abzug_braucht_rechnung (b : Bezug) (x : Nat) (h : abzug b = .abziehbar x) :
    ordnungsgemaess b.umstaende b.rechnung = true ∨ Rechnung.schuldetInland b.umstaende = true := by
  unfold abzug at h
  repeat' (split at h)
  all_goals simp_all

/-- Steuerschuld des Empfängers und innergemeinschaftliche Lieferung zugleich: kein Ergebnis, auch kein Abzug. -/
theorem widerspruch_ohne_ergebnis :
    abzug { rechnung := { gesamtbetrag := 100000 },
            umstaende := { sonderfall := .innergemeinschaftlicheLieferung, reverseCharge := true },
            steuer := 20000 } = .eingabeWiderspruechlich := by decide

/-- Aus einer Rechnung, auf der nach dem Modell kein Steuerbetrag stehen muss, ergibt sich nie ein Abzug. -/
example :
    let r : Rechnung.Rechnung :=
      { gesamtbetrag := 100000, uidEmpfaenger := true, uidLeistender := true, steuerbetrag := false,
        hinweisSteuerschuldnerschaft := true }
    abzug { rechnung := r, umstaende := { sonderfall := .innergemeinschaftlicheLieferung }, steuer := 20000 } =
      .nichtModelliert ∧
    abzug { rechnung := r, umstaende := { sonderfall := .keiner, reverseChargeEu := true }, steuer := 20000 } = .nichtModelliert := by decide

/-- Der abziehbare Betrag ist nie höher als die ausgewiesene Steuer. -/
theorem abzug_hoechstens_steuer (b : Bezug) (x : Nat) (h : abzug b = .abziehbar x) : x ≤ b.steuer := by
  have key : b.steuer * min b.unternehmerAnteil 100 / 100 ≤ b.steuer := by
    apply Nat.div_le_of_le_mul
    have := Nat.mul_le_mul_left b.steuer (Nat.min_le_right b.unternehmerAnteil 100)
    omega
  unfold abzug at h
  repeat' (split at h)
  all_goals simp_all

/-- Der abziehbare Betrag ist genau der unternehmerische Anteil der Steuer (abgerundet auf Cent):
    30 % unternehmerisch ergibt 30 % der Steuer (Beispiel am Ende). -/
theorem abzug_ist_anteil (b : Bezug) (x : Nat) (h : abzug b = .abziehbar x) :
    x = b.steuer * min b.unternehmerAnteil 100 / 100 := by
  unfold abzug at h
  repeat' (split at h)
  all_goals simp_all
  all_goals omega

/-- Ohne Leistungsdatum gibt es (außer bei Reverse Charge) keinen Vorsteuerabzug, auch nicht bei
    ausgewiesener und bezahlter Steuer. Anwendung des Rechtssatzes VwGH Ra 2026/13/0071 auf § 12 Abs 1
    Z 1 lit a: „formal mangelhafte Rechnung“. -/
theorem kein_abzug_ohne_leistungsdatum (b : Bezug) (hd : b.rechnung.leistungsdatum = false)
    (hr : Rechnung.schuldetInland b.umstaende = false) (x : Nat) : abzug b ≠ .abziehbar x := by
  intro h
  rcases abzug_braucht_rechnung b x h with h1 | h1
  · have := leistungsdatum_pflicht b.umstaende b.rechnung hd
    unfold ordnungsgemaess at h1
    simp [List.isEmpty_iff] at h1
    rw [h1] at this
    simp at this
  · rw [hr] at h1; simp at h1

/-- Pkw: kein Vorsteuerabzug, ohne Ausnahme. -/
theorem pkw_kein_abzug (b : Bezug) (hf : b.fahrzeug = .pkw) (x : Nat) : abzug b ≠ .abziehbar x := by
  unfold abzug
  intro h
  by_cases h0 : b.umstaende.widerspruechlich = true <;> by_cases h1 : b.imInland = true <;> by_cases h2 : b.steuerTatsaechlichGeschuldet = true <;>
    by_cases h3 : b.unternehmerAnteil < 10 <;> by_cases h4 : b.ausgabenNichtAbzugsfaehig = true <;>
    simp_all

/-- Bei weniger als 10 % unternehmerischer Nutzung gibt es nichts. -/
theorem unter_zehn_prozent (b : Bezug) (h : b.unternehmerAnteil < 10) (x : Nat) :
    abzug b ≠ .abziehbar x := by
  unfold abzug
  intro h'
  by_cases h0 : b.umstaende.widerspruechlich = true <;> by_cases h1 : b.imInland = true <;> by_cases h2 : b.steuerTatsaechlichGeschuldet = true <;>
    simp_all

/-- Der Reverse Charge ist neutral: Schuldet der Empfänger die Steuer `s` und ist er voll
    abzugsberechtigt (100 % unternehmerisch, kein Pkw), zieht er `s` als Vorsteuer ab. -/
theorem reverse_charge_neutral (s : Nat) :
    abzug { rechnung := { gesamtbetrag := 0 }, umstaende := { sonderfall := .keiner, reverseCharge := true }, steuer := s } =
      .abziehbar s := by
  simp [abzug, Rechnung.schuldetInland, Rechnung.Umstaende.widerspruechlich]

/-! ## Raten nach ausgeführter Leistung (UStR 2000 Rz 1819)

Das Gesetz (§ 12 Abs 1 Z 1 lit a Satz 2) kennt keine Teilzahlung; der anteilige Abzug beruht allein auf der Richtlinie
UStR 2000 Rz 1819. Die Rundung auf ganze Cent gibt die Richtlinie nicht vor und ist deshalb eine Eingabe. -/

/-- Anteiliger Vorsteuerabzug bei Raten (UStR 2000 Rz 1819, Richtlinie): Der bereits geprüfte Vorsteuerbetrag
    mal entrichteter Betrag durch Bruttobetrag, gerundet nach der Eingabe `Rundung`. Die Eingabegrenzen prüft
    `abzugBeiRaten`. -/
def ratenAnteil (r : Steuersatz.Rundung) (vorsteuer entrichtet brutto : Nat) : Nat :=
  r.quotient (vorsteuer * entrichtet) brutto

/-- Mit der Summe der Zahlungen sinkt der kumulierte Abzug nie. -/
theorem ratenAnteil_monoton (r : Steuersatz.Rundung) (v a b g : Nat) (h : a ≤ b) :
    ratenAnteil r v a g ≤ ratenAnteil r v b g :=
  Steuersatz.rundung_quotient_monoton r g (Nat.mul_le_mul_left v h)

/-- Bei vollständiger Zahlung bleibt bei jeder Rundung kein Rest. -/
theorem ratenAnteil_voll (r : Steuersatz.Rundung) (v g : Nat) (hg : 0 < g) : ratenAnteil r v g g = v :=
  Steuersatz.rundung_quotient_voll r v g hg

/-- Bis zur Vollzahlung ist der kumulierte Anteil bei jeder Rundung durch die volle Vorsteuer begrenzt. -/
theorem ratenAnteil_hoechstens (r : Steuersatz.Rundung) (v a g : Nat) (h : a ≤ g) (hg : 0 < g) :
    ratenAnteil r v a g ≤ v :=
  Nat.le_trans (ratenAnteil_monoton r v a g g h) (Nat.le_of_eq (ratenAnteil_voll r v g hg))

/-- Die Wahl der Rundung verschiebt den Abzug um höchstens einen Cent: Die kaufmännische Rundung liegt nie unter
    der Abrundung und höchstens einen Cent darüber. -/
theorem ratenAnteil_rundung_ein_cent (v a g : Nat) (hg : 0 < g) :
    ratenAnteil .abschneiden v a g ≤ ratenAnteil .kaufmaennisch v a g ∧
    ratenAnteil .kaufmaennisch v a g ≤ ratenAnteil .abschneiden v a g + 1 :=
  Steuersatz.rundung_quotient_ein_cent (v * a) g hg

/-- Die Zahlungsdaten können fehlen oder außerhalb des Modells liegen. -/
inductive Ratenabzug where
  /-- Entschieden: der Abzug nach der bisherigen Prüfung (bei Raten anteilig). -/
  | entschieden (ergebnis : Ergebnis)
  /-- Die Zahlung ist nicht angegeben; der Abzug hängt daran und bleibt offen. -/
  | zahlungOffen
  /-- Unmögliche Eingabe: Rechnungsbetrag null oder mehr bezahlt als der Rechnungsbetrag. -/
  | betragUngueltig
  deriving DecidableEq, Repr

/-- Ein Bezug nach Leistung, keine Anzahlung (§ 12 Abs 1 Z 1 lit a Satz 2 mit UStR 2000 Rz 1819). Die
    kumulierte Zahlung in Cent ersetzt hier die Eingabe `Bezug.gezahlt`. Nur wenn allein die Zahlung fehlt, ist
    die Rate maßgeblich. Alle anderen Entscheidungen (auch Reverse Charge und Überrechnung) übernimmt die
    bisherige Prüfung. Der Rechnungsbetrag ist das Brutto der einen Leistung. Die Rundung des Anteils auf ganze
    Cent ist die Eingabe `Rundung` ohne Voreinstellung. Bei positivem Teilbetrag kann der Abzug noch null Cent
    sein. -/
def abzugBeiRaten (rundung : Steuersatz.Rundung) (b : Bezug) (entrichtet : Option Nat) : Ratenabzug :=
  match abzug { b with gezahlt := false } with
  | .nichtAbziehbar .zahlungFehlt =>
    let g := b.rechnung.gesamtbetrag
    if g = 0 then .betragUngueltig else
    match entrichtet with
    | none => .zahlungOffen
    | some 0 => .entschieden (.nichtAbziehbar .zahlungFehlt)
    | some p =>
      if g < p then .betragUngueltig else
      match abzug { b with gezahlt := true } with
      | .abziehbar v => .entschieden (.abziehbar (ratenAnteil rundung v p g))
      | e => .entschieden e
  | e => .entschieden e

/-- Eine vollständige Zahlung führt beim zahlungspflichtigen Bezug bei jeder Rundung zum bisherigen Abzug. -/
theorem ratenabzug_voll (rundung : Steuersatz.Rundung) (b : Bezug) (hg : 0 < b.rechnung.gesamtbetrag)
    (h : abzug { b with gezahlt := false } = .nichtAbziehbar .zahlungFehlt) :
    abzugBeiRaten rundung b (some b.rechnung.gesamtbetrag) =
      .entschieden (abzug { b with gezahlt := true }) := by
  unfold abzugBeiRaten
  rw [h]
  cases he : b.rechnung.gesamtbetrag with
  | zero => omega
  | succ n =>
    cases abzug { b with gezahlt := true } <;> simp [ratenAnteil_voll]

/-- Bei Zahlung in Raten liegt der Abzug nie über dem Abzug bei voller Zahlung. -/
theorem ratenabzug_hoechstens_voll (rundung : Steuersatz.Rundung) (b : Bezug) (p x : Nat)
    (hg : 0 < b.rechnung.gesamtbetrag)
    (h : abzug { b with gezahlt := false } = .nichtAbziehbar .zahlungFehlt)
    (hr : abzugBeiRaten rundung b (some p) = .entschieden (.abziehbar x)) :
    ∃ v, abzug { b with gezahlt := true } = .abziehbar v ∧ x ≤ v := by
  unfold abzugBeiRaten at hr
  rw [h] at hr
  simp only [Nat.ne_of_gt hg, ite_false] at hr
  cases p with
  | zero => simp at hr
  | succ p' =>
    simp only at hr
    split at hr
    · simp at hr
    · cases hv : abzug { b with gezahlt := true } with
      | abziehbar v =>
        simp only [hv] at hr
        simp at hr
        refine ⟨v, rfl, ?_⟩
        rw [← hr]
        exact ratenAnteil_hoechstens rundung v (p' + 1) _ (by omega) hg
      | nichtAbziehbar g => simp [hv] at hr
      | nichtModelliert => simp [hv] at hr
      | eingabeWiderspruechlich => simp [hv] at hr

/-! ## Beispiele: jeder Ausgang -/

/-- Eine Rechnung über 1 200 Euro an einen Unternehmer mit allen Angaben. -/
def musterRechnung : Rechnung where
  gesamtbetrag := 120000
  uidLeistender := true

def musterUmstaende : Umstaende where
  sonderfall := .keiner
  anUnternehmer := true
  vorsteuerabzugsrecht := true

def muster : Bezug where
  rechnung := musterRechnung
  umstaende := musterUmstaende
  steuer := 20000

example : abzug muster = .abziehbar 20000 := by decide

/-- Bei 1 200 Euro brutto und 200 Euro Steuer ergeben 300 Euro Zahlung 50 Euro Vorsteuer. Bei 1 Cent Zahlung
    zeigen die beiden Rundungen den Unterschied: abgeschnitten 0 Cent, kaufmännisch ebenfalls 0 (Anteil
    20000 · 1 / 120000 liegt unter einem halben Cent); bei 4 Cent Zahlung 0 gegen 1 Cent
    (20000 · 4 / 120000 ist 0,67 Cent). -/
example :
    let b := { muster with istbesteuerer := true, vorjahresumsatz := 200000000 }
    abzugBeiRaten .abschneiden b none = .zahlungOffen ∧
    abzugBeiRaten .abschneiden b (some 0) = .entschieden (.nichtAbziehbar .zahlungFehlt) ∧
    abzugBeiRaten .abschneiden b (some 1) = .entschieden (.abziehbar 0) ∧
    abzugBeiRaten .kaufmaennisch b (some 1) = .entschieden (.abziehbar 0) ∧
    abzugBeiRaten .abschneiden b (some 4) = .entschieden (.abziehbar 0) ∧
    abzugBeiRaten .kaufmaennisch b (some 4) = .entschieden (.abziehbar 1) ∧
    abzugBeiRaten .abschneiden b (some 30000) = .entschieden (.abziehbar 5000) ∧
    abzugBeiRaten .kaufmaennisch b (some 30000) = .entschieden (.abziehbar 5000) ∧
    abzugBeiRaten .abschneiden b (some 120000) = .entschieden (.abziehbar 20000) ∧
    abzugBeiRaten .kaufmaennisch b (some 120000) = .entschieden (.abziehbar 20000) ∧
    abzugBeiRaten .abschneiden b (some 120001) = .betragUngueltig ∧
    abzugBeiRaten .abschneiden { b with rechnung := { musterRechnung with gesamtbetrag := 0 } }
      (some 0) = .betragUngueltig := by decide

/-- Ausnahmen vom Zahlungserfordernis und ein Rechnungsmangel bleiben bestehen. -/
example :
    let b := { muster with istbesteuerer := true }
    abzugBeiRaten .abschneiden { b with vorjahresumsatz := 200000001 } none = .entschieden (.abziehbar 20000) ∧
    abzugBeiRaten .abschneiden { b with ueberrechnung := true } none = .entschieden (.abziehbar 20000) ∧
    abzugBeiRaten .abschneiden { b with umstaende := { musterUmstaende with reverseCharge := true } }
      (some 1) = .entschieden (.abziehbar 20000) ∧
    abzugBeiRaten .abschneiden { b with rechnung := { musterRechnung with leistungsdatum := false } }
      (some 30000) = .entschieden (.nichtAbziehbar .rechnungMangelhaft) := by decide

/-- Ohne Leistungsdatum: nichts. -/
example : abzug { muster with rechnung := { musterRechnung with leistungsdatum := false } } =
    .nichtAbziehbar .rechnungMangelhaft := by decide

/-- Ist-Besteuerer, noch nicht bezahlt: noch nichts; nach Zahlung ja. -/
example : abzug { muster with istbesteuerer := true } = .nichtAbziehbar .zahlungFehlt ∧
    abzug { muster with istbesteuerer := true, gezahlt := true } = .abziehbar 20000 := by decide

/-- Pkw: nichts; Elektroauto: ja; 30 % unternehmerisch: nur 30 %; unter 10 %: nichts. -/
example : abzug { muster with fahrzeug := .pkw } = .nichtAbziehbar .personenkraftwagen ∧
    abzug { muster with fahrzeug := .nullEmission } = .abziehbar 20000 ∧
    abzug { muster with unternehmerAnteil := 30 } = .abziehbar 6000 ∧
    abzug { muster with unternehmerAnteil := 9 } = .nichtAbziehbar .nichtFuerUnternehmen := by decide

example : abzug { muster with imInland := false } = .nichtAbziehbar .nichtImInland ∧
    abzug { muster with steuerTatsaechlichGeschuldet := false } = .nichtAbziehbar .nurAufGrundRechnung ∧
    abzug { muster with ausgabenNichtAbzugsfaehig := true } = .nichtAbziehbar .keineAbzugsfaehigenAusgaben := by
  decide

/-- Steuerschuldner: Bauleistung an einen Bauunternehmer, Dienstleistung aus dem Ausland, sonst der
    Leistende. -/
example : steuerschuldner { bauleistung := true, empfaengerUeblichBau := true } = .empfaenger ∧
    steuerschuldner { bauleistung := true } = .leistender ∧
    steuerschuldner { sonstigeOderWerk := true, leistenderAusland := true } = .empfaenger ∧
    steuerschuldner {} = .leistender := by decide

end AustrianLawLean.UStG.Vorsteuer
