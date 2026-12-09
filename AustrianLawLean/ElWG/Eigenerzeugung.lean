import AustrianLawLean.Grundlagen.Bauen

/-!
# Eigenerzeugung, Energiegemeinschaften und PV-Anlagen (§§ 65, 66, 68, 70, 76, 77 ElWG, § 79 EAG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Elektrizitätswirtschaftsgesetz
(ElWG, BGBl. I Nr. 91/2025): § 6 (`NOR40273921`), § 65 (`NOR40274122`), § 66 (`NOR40273981`),
§ 68 (`NOR40273983`), § 70 (`NOR40273985`), § 76 (`NOR40273992`), § 77 (`NOR40273993`).
Erneuerbaren-Ausbau-Gesetz (EAG, BGBl. I Nr. 150/2021): § 79 (`NOR40242346`). §§ 65 bis 72 ElWG
gelten seit 1. Oktober 2026, § 76 seit 24. Dezember 2025 (die Pflicht zur Steuerbarkeit ab
1. Juni 2026). Für diese Bestimmungen ist im RIS keine künftige Fassung kundgemacht.

Zitate:
* **§ 6 Abs 1 Z 78 ElWG:** „„Kleinsterzeugungsanlagen“ eine oder mehrere Stromerzeugungseinheiten,
  deren Maximalkapazität in Summe höchstens 0,8 kW pro Anlage an der Übergabestelle eines
  Netzbenutzers beträgt;“
* **§ 65 Abs 4 ElWG:** „Für Strommengen, die in der Anlage des aktiven Kunden direkt hinter dem
  Abrechnungspunkt verbraucht oder gespeichert werden, sind jedenfalls keine Systemnutzungsentgelte
  zu entrichten.“
* **§ 66 Abs 1 ElWG:** „Für Erneuerbare-Energie-Gemeinschaften gelten die Bestimmungen des § 79
  Abs. 1, 2 und 4 EAG. Die Stromerzeugungs- und Verbrauchsanlagen der Mitglieder oder Gesellschafter
  der Erneuerbare-Energie-Gemeinschaft müssen sich im Nahebereich gemäß § 70 Abs. 6 Z 3 oder 4
  befinden.“
* **§ 79 Abs 2 EAG:** „Mitglieder oder Gesellschafter einer Erneuerbare-Energie-Gemeinschaft dürfen
  natürliche Personen, Gemeinden, Rechtsträger von Behörden in Bezug auf lokale Dienststellen und
  sonstige juristische Personen des öffentlichen Rechts oder kleine und mittlere Unternehmen sein.
  Eine Erneuerbare-Energie-Gemeinschaft hat aus zwei oder mehreren Mitgliedern oder Gesellschaftern zu
  bestehen und ist als Verein, Genossenschaft, Personen- oder Kapitalgesellschaft oder ähnliche
  Vereinigung mit Rechtspersönlichkeit zu organisieren. Ihr Hauptzweck darf nicht im finanziellen
  Gewinn liegen; dies ist, soweit es sich nicht schon aus der Gesellschaftsform ergibt, in der Satzung
  festzuhalten.“ Weiter: „Die Teilnahme an einer Erneuerbare-Energie-Gemeinschaft ist freiwillig und
  offen, im Fall von Privatunternehmen darf die Teilnahme nicht deren gewerbliche oder berufliche
  Haupttätigkeit sein.“
* **§ 68 Abs 1 ElWG:** „Jeder aktive Kunde ist berechtigt, zusätzlich zu seinem bestehenden
  Liefervertrag, an der gemeinsamen Energienutzung teilzunehmen. Die gemeinsame Energienutzung kann
  zwischen teilnehmenden Netzbenutzern, die Mitglieder oder Gesellschafter derselben juristischen
  Person sind, oder zwischen Vertragspartnern (Peer-to-Peer-Verträge) stattfinden.“
* **§ 68 Abs 4 ElWG:** „Aktive Kunden, die große Unternehmen sind, dürfen mit einer Leistung von bis zu
  6 MW an der gemeinsamen Energienutzung teilnehmen und müssen in der Gebotszone angesiedelt sein.“
* **§ 70 Abs 6 Satz 1 ElWG:** „Gemeinsame Energienutzung im Nahebereich liegt vor, wenn die
  Verbrauchsanlagen der teilnehmenden Netzbenutzer mit den Stromerzeugungsanlagen ausschließlich 1.
  über gemeinschaftliche Leitungsanlagen (Hauptleitungen, Gemeinschaftliche Erzeugungsanlagen), 2.
  über gemeinschaftliche Leitungsanlagen (Hauptleitungen) mit Ausnahme der Durchleitung durch die
  Sammelschienen (Standortbereich), 3. über ein Niederspannungs-Verteilernetz und den
  Niederspannungsteil der Transformatorstation (Lokalbereich), oder 4. über das Mittelspannungsnetz
  und alle ohne Umspannung miteinander verschaltbaren Mittelspannungs-Sammelschienen im Umspannwerk
  (Regionalbereich) verbunden sind.“
* **§ 76 Abs 1 Satz 1 ElWG:** „Betreiber von neuen und wesentlich geänderten Stromerzeugungsanlagen
  mit einer netzwirksamen Leistung ab 3,68 kW sind ab dem 1. Juni 2026 verpflichtet, ihre Anlagen mit
  einer technischen Einrichtung zur Steuerbarkeit auszustatten.“
* **§ 76 Abs 2 Satz 1 ElWG:** „Der Netzbetreiber hat die operative Ansteuerbarkeit der Anlagen gemäß
  Abs. 1 spätestens bis zum 1. 1. Juni 2028 für Stromerzeugungsanlagen mit einer netzwirksamen Leistung
  von mehr als 25 kW, 2. 1. Juni 2029 für Stromerzeugungsanlagen mit einer netzwirksamen Leistung von
  mehr als 3,68 kW bis einschließlich 25 kW sowie 3. 1. Jänner 2030 für Stromerzeugungsanlagen mit
  einer netzwirksamen Leistung von mehr als 0,8 kW bis einschließlich 3,68 kW auf Verlangen des
  Anlagenbetreibers, sofern diese mit einer technischen Einrichtung zur Steuerbarkeit im Sinne dieser
  Bestimmung ausgestattet sind, herzustellen.“ (So steht es im RIS: „1. 1. Juni 2028“ ist die Ziffer 1
  mit dem Datum 1. Juni 2028.)
* **§ 76 Abs 2 Satz 4 ElWG:** „Hat der Netzbetreiber eine Fristverzögerung zu vertreten, hat er für
  jedes angefangene Jahr des Verzugs ein Pönale in Höhe von 100 Euro zu entrichten, das bei der
  Berechnung der Kostenbasis gemäß § 134 kostenmindernd anzusetzen ist.“
* **§ 77 Abs 1 und 3 ElWG:** „Netzbetreiber dürfen Kleinsterzeugungsanlagen keinen eigenen Zählpunkt
  zuordnen.“ Weiter: „Abweichend von Abs. 1 ist Netzbenutzern, die in ihrer Anlage eine
  Kleinsterzeugungsanlage betreiben, auf Antrag ein eigener Zählpunkt zuzuordnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ElWG §34"` und `"ElWG §21"` (Justiz): keine Treffer; Rechtsprechung zu
den §§ 65 bis 77 ElWG gibt es nicht (das Gesetz gilt erst seit 24. Dezember 2025, die §§ 65 bis 72
seit 1. Oktober 2026). Die Aussagen dieses Moduls folgen dem Wortlaut.

## Befunde

* **Großunternehmen nie in der Energiegemeinschaft, aber im Teilen (`eeg_ohne_grossunternehmen`):**
  Eine Erneuerbare-Energie-Gemeinschaft kann kein Großunternehmen als Mitglied haben (§ 79 Abs 2
  EAG); an der gemeinsamen Energienutzung nach § 68 darf ein großes Unternehmen aber bis 6 MW
  teilnehmen, wenn es in der Gebotszone angesiedelt ist (§ 68 Abs 4).
* **Nahebereich der Energiegemeinschaft (`eeg_anlage_im_nahebereich`):** Für Erneuerbare-Energie-
  Gemeinschaften zählen nur Lokal- und Regionalbereich (§ 66 Abs 1 Satz 2); wer über Standort- oder
  Gemeinschaftsleitungen verbunden ist, ist zwar im Nahebereich des § 70 Abs 6, aber nicht für eine
  Erneuerbare-Energie-Gemeinschaft.
* **Steuerbarkeit ab 3,68 kW (`pflicht_genau_3680`):** Eine Anlage mit genau 3,68 kW muss mit der
  technischen Einrichtung ausgestattet sein (§ 76 Abs 1: „ab 3,68 kW“); der Netzbetreiber muss sie
  aber erst bis 1. Jänner 2030 ansteuerbar machen, weil die Fristen in Abs 2 bei „mehr als 3,68 kW“
  beginnen und die Gruppe „bis einschließlich 3,68 kW“ später dran ist
  (`ansteuerbarkeit_spaeter_fuer_kleine`: je kleiner die Anlage, desto später die Frist).
* **Balkonkraftwerke (`kleinsterzeugung_keine_pflicht`):** Eine Kleinsterzeugungsanlage (höchstens
  0,8 kW) fällt nie unter die Pflicht zur Steuerbarkeit; Abs 2 sieht für Anlagen bis einschließlich
  0,8 kW keine Frist vor.
* **Eigenverbrauch (`eigenverbrauch_nie_mehr_entgelt`):** Je mehr Strom direkt hinter dem
  Abrechnungspunkt verbraucht wird, desto weniger entgeltpflichtiger Netzbezug bleibt, unter der
  Annahme, dass der übrige Verbrauch aus dem Netz kommt.

**Annahmen:** (1) Zeitpunkte sind ganze Kalendermonate (`monat`), „ab dem 1. Juni 2026“ heißt im
Modell Monat Juni 2026 oder später; maßgeblich ist der Zeitpunkt, den der Aufrufer angibt (Parameter
`zeitpunkt`). Der Gesetzestext sagt nicht, ob Errichtung, Netzanschluss oder Inbetriebnahme gemeint ist.
Die ErläutRV 312 BlgNR XXVIII. GP (S 28 f, „Zu § 76“) knüpfen an den Netzzugang an: „Von dieser Regelung sind
sowohl neue als auch wesentlich geänderte Netzzugänge iSd technischen und organisatorischen Regeln für
Betreiber und Benutzer von Netzen umfasst […]. Im Fall von wesentlichen Änderungen erstreckt sich die
Anwendbarkeit der Bestimmung jeweils auf die gesamte Leistung und nicht nur eine allfällige Erweiterung.“
und: „Während die technische Steuereinrichtung kosteneffizient unmittelbar bei Herstellung des
Netzanschlusses installiert werden soll […]“. Deshalb ist der Zeitpunkt am besten als die Herstellung des
Netzanschlusses bzw. der wesentlich geänderten Netzzugänge zu lesen (Auslegung nach den Materialien, keine
Entscheidung; eine im Mai 2026 errichtete, im Juli 2026 angeschlossene Anlage wäre danach betroffen). Was
„wesentlich geändert“ heißt, sagen die Materialien nicht; sie verweisen auf die TOR. Gelesen: TOR
Stromerzeugungsanlagen Typ A, Version 1.4 (E-Control, gültig ab 1. 6. 2026,
https://www.e-control.at/marktteilnehmer/strom/marktregeln/tor; technische Regel der Regulierungsbehörde, kein
Gesetz und keine Entscheidung eines Gerichts; ob und wie weit sie den Gesetzesbegriff auslegt, ist nicht geprüft),
Kapitel 2.2, das für Anlagen unter 250 kW gilt (die Definition gilt ausdrücklich „im Sinne dieses Teils der TOR“;
ob § 76 ElWG den Begriff ebenso versteht, sagt weder das Gesetz noch die TOR): „Eine Änderung einer
Stromerzeugungsanlage ist im Sinne dieses Teils der TOR dann wesentlich, wenn durch die Änderung die
elektrischen Eigenschaften der Stromerzeugungsanlage bzw. des Anschlusses der Anlage an das Netz vom im
Netzanschlussvertrag vereinbarten Stand abweichen und diese Änderung den Netzbetrieb maßgeblich beeinflussen
kann.“ Als Beispiele („Wesentliche Änderungen können z.B. sein“) nennt das Kapitel die „Erhöhung der
Maximalkapazität Pmax einer Stromerzeugungseinheit um mehr als 15 %“ (mit dem Zusatz „wobei der Netzbenutzer
einen abweichenden Wert akzeptiert, sofern der relevante Netzbetreiber dies nachvollziehbar und schlüssig
begründet“) und den „Zubau einer neuen Stromerzeugungseinheit in einer
bestehenden Stromerzeugungsanlage“. Das Kapitel 5.4.1.2 der TOR beginnt: „Für die Ansteuerbarkeit von
Stromerzeugungsanlagen gemäß § 76 Abs. 1 ElWG muss die Stromerzeugungsanlage bzw. die Gesamteinrichtung zur
Stromerzeugung über eine standardisierte, digitale Schnittstelle verfügen.“ Im Modell bleibt `neuOderGeaendert`
ein Parameter; zum Zeitpunkt (Netzanschluss) sagen die TOR nichts. Dass § 76 Abs 2 Satz 3 für Anlagen
über 3,68 kW die Ansteuerbarkeit (die der Netzbetreiber nach Abs 2 herzustellen hat) „nach Herstellung des
Netzanschlusses“ verlangt, stützt die Lesart nach den
Materialien, entscheidet sie nicht. Zu
§ 101 (Spitzenkappung, gleiche Formel „neue als auch wesentlich geänderte Netzzugänge“) steht dort: „Nicht
umfasst sind rein administrative Änderungen ohne Auswirkung auf den Umfang oder die technischen Parameter
des Netzzugangs.“ (S 33; für § 76 nicht ausdrücklich gesagt).
Issue #60, teilweise (Stand 9. 12. 2026): Übergangsbestimmungen des ElWG im RIS gelesen. § 188 Abs 6: „Die übrigen
Bestimmungen unmittelbar anwendbaren Bundesrechts dieses Bundesgesetzes treten mit dem der Kundmachung folgenden
Tag in Kraft.“ (NOR40281513; § 76 steht nicht in § 188 Abs 2 bis 5, gilt also ab 24. Dezember 2025; die Pflicht
selbst beginnt nach § 76 Abs 1 erst „ab dem 1. Juni 2026“). § 189 (NOR40274105) hat keine Übergangsbestimmung zu
§ 76; § 189 Abs 17 betrifft nur die §§ 65 bis 72: „Die aufgrund des ElWOG 2010 vor Inkrafttreten der §§ 65 bis 72
errichteten gemeinschaftlichen Erzeugungsanlagen und Energiegemeinschaften sind ohne Zutun der teilnehmenden
Netzbenutzer in die Regelungen der oben genannten Bestimmungen überzuführen.“ Wo der Gesetzgeber Altanlagen
ausnehmen wollte, hat er einen Anknüpfungspunkt genannt (§ 188 Abs 1 letzter Satz: „sofern die Inbetriebnahme oder
der der Baubehörde angezeigte Baubeginn […] vor der Kundmachung dieses Bundesgesetzes erfolgt ist“); in § 76 Abs 1
fehlt er (Umkehrschluss, Lehrmeinung, keine Entscheidung). Die Frage, ob Errichtung, Anschluss oder Inbetriebnahme
den Zeitpunkt bestimmt, entscheidet das Gesetz damit nicht. Nach dem Wortlaut („Betreiber von neuen und
wesentlich geänderten Stromerzeugungsanlagen“) ist eine vor dem 1. Juni 2026 bestehende Anlage nicht „neu“, kann
aber durch eine wesentliche Änderung erfasst werden; das Modell zeigt das an `bestandsanlage_erweiterung`. Abgefragt: `ris.py judikatur "ElWG §76"` (Vwgh, Justiz), OGD-Volltextsuche
Vwgh und Bvwg („Steuerbarkeit“, „Stromerzeugungsanlage Netzanschluss“): keine Treffer; ElWOG 2010 § 111
(Fassung 1. 12. 2025) enthält keine Vorgängerregel zur Steuerbarkeit. (2) Die netzwirksame Leistung wird
mit der Leistung der Anlage gleichgesetzt (`Photovoltaik.leistung` in Watt). (3) „Große Unternehmen“
und „kleine und mittlere Unternehmen“ sind Parameter (`Mitglied`).

## Nicht modelliert

* Die Befreiung auch für Strommengen, die hinter dem Abrechnungspunkt „gespeichert“ werden (§ 65 Abs 4),
  und ob der Betreffende „aktiver Kunde“ ist (`entgeltpflichtigerBezug` rechnet nur mit dem Verbrauch).
* Alle Pflichten und Rechte des § 65 Abs 1 bis 3, der Bürgerenergiegemeinschaft (§ 67), der
  Lieferantenverpflichtungen (§ 69), Meldung der gemeinsamen Energienutzung (§ 70 Abs 2), Messung und
  Verrechnung (§ 71) und des Diskriminierungsverbots (§ 72), ebenso Tarife und Netzentgelte der
  gemeinsamen Energienutzung (Sonderregeln für Systemnutzungsentgelte im ElWG und in den
  Verordnungen), Förderung nach dem EAG.
* Der Versorgungsinfrastrukturbeitrag für Einspeiser (§ 75a) und Bagatellgrenzen dazu; Netzanschluss
  und Netzzugang (§§ 84 ff), Einspeisung und Netzentgelt, Einspeisetarife.
* Bauliche Genehmigung der PV-Anlage: siehe `Grundlagen/Bauen.lean` und Fall 3.4 (Gartenhaus).
* Was „wesentlich geändert“ heißt (die ErläutRV verweisen auf die Technischen und Organisatorischen
  Regeln, TOR); Verbindlichkeit der TOR für die Schnittstelle.
* Die Größe der Erneuerbare-Energie-Gemeinschaft im Einzelnen (Anlagen bis 6 MW u. ä.) und das
  Verbot, dass Mitglieder aus einem Nachbarnetz kommen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ElWG.Eigenerzeugung

open AustrianLawLean.Grundlagen.Bauen

/-! ## Mitglieder einer Erneuerbare-Energie-Gemeinschaft (§ 79 Abs 2 EAG) -/

/-- Wer an einer Energiegemeinschaft teilnehmen will. -/
inductive Mitglied where
  /-- Natürliche Person. -/
  | natuerlichePerson
  /-- Gemeinde. -/
  | gemeinde
  /-- Rechtsträger von Behörden (lokale Dienststellen) oder sonstige juristische Person des
      öffentlichen Rechts. -/
  | oeffentlicherRechtstraeger
  /-- Kleines oder mittleres Unternehmen; der Parameter sagt, ob die Teilnahme seine gewerbliche
      oder berufliche Haupttätigkeit wäre. -/
  | kmu (teilnahmeIstHaupttaetigkeit : Bool)
  /-- Ein großes Unternehmen (weder klein noch mittel). -/
  | grossunternehmen
  deriving DecidableEq, Repr

/-- § 79 Abs 2 Satz 1 und 5 EAG: Wer darf Mitglied oder Gesellschafter sein? Große Unternehmen nie;
    kleine und mittlere nur, wenn die Teilnahme nicht ihre Haupttätigkeit ist. -/
def zulaessigAlsMitglied : Mitglied → Bool
  | .natuerlichePerson => true
  | .gemeinde => true
  | .oeffentlicherRechtstraeger => true
  | .kmu haupt => !haupt
  | .grossunternehmen => false

/-- Eine Gemeinschaft nach § 79 Abs 2 EAG (soweit modelliert): zwei oder mehr Mitglieder, alle
    zulässig, Rechtspersönlichkeit, Hauptzweck nicht finanzieller Gewinn. -/
def istEEG (mitglieder : List Mitglied) (rechtspersoenlichkeit gewinnHauptzweck : Bool) : Bool :=
  decide (2 ≤ mitglieder.length) && mitglieder.all zulaessigAlsMitglied &&
    rechtspersoenlichkeit && !gewinnHauptzweck

/-- § 79 Abs 2 EAG: Eine Erneuerbare-Energie-Gemeinschaft hat nie ein Großunternehmen als Mitglied. -/
theorem eeg_ohne_grossunternehmen (ms : List Mitglied) (r g : Bool)
    (h : istEEG ms r g = true) : Mitglied.grossunternehmen ∉ ms := by
  intro hm
  simp only [istEEG, Bool.and_eq_true, decide_eq_true_eq] at h
  have := List.all_eq_true.mp h.1.1.2 _ hm
  simp [zulaessigAlsMitglied] at this

/-! ## Nahebereich und gemeinsame Energienutzung (§§ 66, 68, 70) -/

/-- Wie die Verbrauchsanlagen mit den Stromerzeugungsanlagen verbunden sind (§ 70 Abs 6). -/
inductive Anschluss where
  /-- Ziffer 1: über gemeinschaftliche Leitungsanlagen (Hauptleitungen, gemeinschaftliche
      Erzeugungsanlagen), etwa in einem Mehrparteienhaus. -/
  | gemeinschaftlicheLeitung
  /-- Ziffer 2: Standortbereich. -/
  | standort
  /-- Ziffer 3: Lokalbereich (Niederspannungs-Verteilernetz und Niederspannungsteil der
      Transformatorstation). -/
  | lokal
  /-- Ziffer 4: Regionalbereich (Mittelspannungsnetz). -/
  | regional
  /-- Keine der vier Verbindungen (etwa über höhere Netzebenen). -/
  | sonst
  deriving DecidableEq, Repr

/-- § 70 Abs 6 Z 1 bis 4: Nahebereich der gemeinsamen Energienutzung. -/
def nahebereich : Anschluss → Bool
  | .gemeinschaftlicheLeitung | .standort | .lokal | .regional => true
  | .sonst => false

/-- § 66 Abs 1 Satz 2 ElWG: Die Anlagen einer Erneuerbare-Energie-Gemeinschaft müssen im Nahebereich
    nach § 70 Abs 6 Z 3 oder 4 (Lokal- oder Regionalbereich) liegen. -/
def eegAnlagenOk : Anschluss → Bool
  | .lokal | .regional => true
  | _ => false

/-- Für Erneuerbare-Energie-Gemeinschaften zählt nur ein Teil des Nahebereichs. -/
theorem eeg_anlage_im_nahebereich (a : Anschluss) (h : eegAnlagenOk a = true) :
    nahebereich a = true := by
  cases a <;> simp_all [eegAnlagenOk, nahebereich]

/-- § 68 Abs 4 ElWG: Ein großes Unternehmen darf mit höchstens 6 MW (6000 kW) an der gemeinsamen
    Energienutzung teilnehmen und muss in der Gebotszone angesiedelt sein; für andere gilt diese
    Grenze nicht. -/
def gemeinsameNutzungOk (grossunternehmen : Bool) (leistungKW : Nat) (inGebotszone : Bool) : Bool :=
  !grossunternehmen || (decide (leistungKW ≤ 6000) && inGebotszone)

/-! ## Eigenverbrauch (§ 65 Abs 4) -/

/-- Entgeltpflichtiger Netzbezug in kWh, wenn der übrige Verbrauch aus dem Netz kommt: Gesamtverbrauch
    minus der direkt hinter dem Abrechnungspunkt verbrauchten Strommenge (§ 65 Abs 4: dafür fallen
    keine Systemnutzungsentgelte an). -/
def entgeltpflichtigerBezug (gesamtverbrauch direktVerbraucht : Nat) : Nat :=
  gesamtverbrauch - direktVerbraucht

/-- Mehr Eigenverbrauch hinter dem Abrechnungspunkt macht den entgeltpflichtigen Bezug nie größer. -/
theorem eigenverbrauch_nie_mehr_entgelt (g d e : Nat) (h : d ≤ e) :
    entgeltpflichtigerBezug g e ≤ entgeltpflichtigerBezug g d := by
  unfold entgeltpflichtigerBezug
  omega

/-! ## Steuerbarkeit und Ansteuerbarkeit (§ 76) und Kleinsterzeugung (§ 77) -/

/-- Zeitpunkt als Kalendermonat: Jahr und Monat (1 bis 12). -/
def monat (jahr m : Nat) : Nat := 12 * jahr + m

/-- § 76 Abs 1 Satz 1: Neue oder wesentlich geänderte Stromerzeugungsanlagen mit einer netzwirksamen
    Leistung ab 3,68 kW (3680 W) müssen ab dem 1. Juni 2026 mit einer technischen Einrichtung zur
    Steuerbarkeit ausgestattet werden. `zeitpunkt`: nach den ErläutRV die Herstellung des Netzanschlusses bzw. die wesentliche Änderung des Netzzugangs (siehe Dateikopf). -/
def steuerbarkeitPflicht (leistungW : Nat) (neuOderGeaendert : Bool) (zeitpunkt : Nat) : Bool :=
  neuOderGeaendert && decide (3680 ≤ leistungW) && decide (monat 2026 6 ≤ zeitpunkt)

/-- § 76 Abs 2: Der Netzbetreiber hat die Ansteuerbarkeit auf Verlangen des Anlagenbetreibers bis zu
    diesem Monat herzustellen (`none`: keine Frist, Anlage bis einschließlich 0,8 kW). Über 25 kW:
    Juni 2028; über 3,68 bis 25 kW: Juni 2029; über 0,8 bis einschließlich 3,68 kW: Jänner 2030. -/
def ansteuerbarkeitBis (leistungW : Nat) : Option Nat :=
  if 25000 < leistungW then some (monat 2028 6)
  else if 3680 < leistungW then some (monat 2029 6)
  else if 800 < leistungW then some (monat 2030 1)
  else none

/-- Je kleiner die Anlage, desto später die Frist des Netzbetreibers (§ 76 Abs 2). -/
theorem ansteuerbarkeit_spaeter_fuer_kleine (a b x y : Nat) (hab : a ≤ b)
    (ha : ansteuerbarkeitBis a = some x) (hb : ansteuerbarkeitBis b = some y) : y ≤ x := by
  unfold ansteuerbarkeitBis monat at ha hb
  repeat' (first | split at ha | split at hb)
  all_goals first
    | (simp only [Option.some.injEq] at ha hb; omega)
    | (simp at ha hb)

/-- § 76 Abs 2 Satz 4: Pönale des Netzbetreibers bei Verzug: 100 Euro (10 000 Cent) je angefangenes
    Jahr; `verzugMonate`: volle Monate Verzug (jeder angefangene Zeitraum von zwölf Monaten zählt
    als Jahr; jeder Verzug von mindestens einem Monat zählt als angefangenes Jahr). -/
def poenaleCent (verzugMonate : Nat) : Nat := 10000 * ((verzugMonate + 11) / 12)

/-- § 6 Abs 1 Z 78 ElWG: Kleinsterzeugungsanlage: höchstens 0,8 kW (800 W). -/
def istKleinsterzeugung (leistungW : Nat) : Bool := decide (leistungW ≤ 800)

/-- § 77 Abs 1 und 3: Eine Kleinsterzeugungsanlage bekommt keinen eigenen Zählpunkt, außer auf
    Antrag (`some false` bzw. `some true`). Für größere Anlagen sagt § 77 nichts (`none`): ob sie einen
    eigenen Zählpunkt haben, regeln andere Bestimmungen (nicht modelliert). -/
def eigenerZaehlpunkt (leistungW : Nat) (antrag : Bool) : Option Bool :=
  if istKleinsterzeugung leistungW then some antrag else none

/-- Eine Kleinsterzeugungsanlage fällt nie unter die Pflicht zur Steuerbarkeit und hat keine Frist
    der Ansteuerbarkeit. -/
theorem kleinsterzeugung_keine_pflicht (l : Nat) (n : Bool) (z : Nat)
    (h : istKleinsterzeugung l = true) :
    steuerbarkeitPflicht l n z = false ∧ ansteuerbarkeitBis l = none := by
  simp only [istKleinsterzeugung, decide_eq_true_eq] at h
  constructor
  · unfold steuerbarkeitPflicht
    have h1 : decide (3680 ≤ l) = false := by simp; omega
    simp [h1]
  · unfold ansteuerbarkeitBis
    repeat' split
    all_goals first | rfl | omega

/-- Eine Anlage mit genau 3,68 kW ist ausstattungspflichtig; die Frist des Netzbetreibers ist erst
    Jänner 2030. -/
theorem pflicht_genau_3680 :
    steuerbarkeitPflicht 3680 true (monat 2026 12) = true ∧
    ansteuerbarkeitBis 3680 = some (monat 2030 1) := by
  decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Erneuerbare-Energie-Gemeinschaft: Familie, Gemeinde und Bäckerei (KMU, Teilnahme nicht
    Haupttätigkeit) ja; mit Großunternehmen nein; Bäckerei mit Teilnahme als Haupttätigkeit nein;
    nur ein Mitglied nein; ohne Rechtspersönlichkeit nein; mit Gewinnzweck nein. -/
example : istEEG [.natuerlichePerson, .gemeinde, .kmu false] true false = true ∧
    istEEG [.natuerlichePerson, .grossunternehmen] true false = false ∧
    istEEG [.natuerlichePerson, .kmu true] true false = false ∧
    istEEG [.natuerlichePerson] true false = false ∧
    istEEG [.natuerlichePerson, .gemeinde] false false = false ∧
    istEEG [.natuerlichePerson, .gemeinde] true true = false := by decide

/-- Ein Beispiel, das die Annahmen von `eeg_ohne_grossunternehmen` erfüllt. -/
example : istEEG [.natuerlichePerson, .gemeinde] true false = true := by decide

/-- Nahebereich: Gemeinschaftsleitung, Standort, Lokal- und Regionalbereich gehören dazu, sonst
    nicht; für die Energiegemeinschaft nur Lokal und Regional. -/
example : nahebereich .standort = true ∧ nahebereich .sonst = false ∧
    eegAnlagenOk .standort = false ∧ eegAnlagenOk .lokal = true ∧ eegAnlagenOk .regional = true ∧
    eegAnlagenOk .gemeinschaftlicheLeitung = false := by decide

/-- Gemeinsame Energienutzung: Großunternehmen mit 6 MW in der Gebotszone ja, mit 6001 kW nein,
    außerhalb der Gebotszone nein; Kleine ohne Grenze. -/
example : gemeinsameNutzungOk true 6000 true = true ∧ gemeinsameNutzungOk true 6001 true = false ∧
    gemeinsameNutzungOk true 100 false = false ∧ gemeinsameNutzungOk false 50000 false = true := by
  decide

/-- Großunternehmen: nicht Mitglied der Gemeinschaft, aber bis 6 MW beim Teilen dabei. -/
example : zulaessigAlsMitglied .grossunternehmen = false ∧
    gemeinsameNutzungOk true 6000 true = true := by decide

/-- Eigenverbrauch: 4000 kWh Verbrauch, 1500 kWh direkt vom Dach: 2500 kWh entgeltpflichtig. -/
example : entgeltpflichtigerBezug 4000 1500 = 2500 := by decide

/-- Pflicht zur Steuerbarkeit: 5 kW im Juli 2026 ja; im Mai 2026 nein; 3,67 kW nein; bestehende Anlage
    nein. -/
example : steuerbarkeitPflicht 5000 true (monat 2026 7) = true ∧
    steuerbarkeitPflicht 5000 true (monat 2026 5) = false ∧
    steuerbarkeitPflicht 3679 true (monat 2026 7) = false ∧
    steuerbarkeitPflicht 5000 false (monat 2026 7) = false := by decide

/-- Issue #60: Bestandsanlage mit 2,5 kW, angeschlossen vor dem 1. Juni 2026, wird im Juli 2026 auf 5 kW
    erweitert (im Modell als wesentliche Änderung mit der gesamten Leistung nach der Änderung gerechnet;
    ob nur die Erweiterung zählt, ist nicht entschieden). Je nach `zeitpunkt` sagt das Modell: Erweiterung im Juli 2026 (Anschluss der Änderung): Pflicht;
    Zeitpunkt der ursprünglichen Errichtung (etwa 2020): keine Pflicht; bleibt die Anlage unverändert: keine Pflicht;
    eine Erweiterung bloß auf 3,5 kW bleibt unter der Grenze. -/
theorem bestandsanlage_erweiterung :
    steuerbarkeitPflicht 5000 true (monat 2026 7) = true ∧
    steuerbarkeitPflicht 5000 true (monat 2020 3) = false ∧
    steuerbarkeitPflicht 5000 false (monat 2026 7) = false ∧
    steuerbarkeitPflicht 3500 true (monat 2026 7) = false := by decide

/-- Fristen der Ansteuerbarkeit: 30 kW Juni 2028, 12 kW Juni 2029, 3 kW Jänner 2030, 800 W keine. -/
example : ansteuerbarkeitBis 30000 = some (monat 2028 6) ∧
    ansteuerbarkeitBis 12000 = some (monat 2029 6) ∧
    ansteuerbarkeitBis 3000 = some (monat 2030 1) ∧ ansteuerbarkeitBis 800 = none := by decide

/-- Pönale: kein Verzug nichts, ein Monat 100 Euro, zwölf Monate 100 Euro, 13 Monate 200 Euro. -/
example : poenaleCent 0 = 0 ∧ poenaleCent 1 = 10000 ∧ poenaleCent 12 = 10000 ∧
    poenaleCent 13 = 20000 := by decide

/-- Kleinsterzeugung: 800 W ja, 801 W nein; eigener Zählpunkt nur auf Antrag; bei 5 kW regelt § 77
    nichts. -/
example : istKleinsterzeugung 800 = true ∧ istKleinsterzeugung 801 = false ∧
    eigenerZaehlpunkt 600 false = some false ∧ eigenerZaehlpunkt 600 true = some true ∧
    eigenerZaehlpunkt 5000 false = none := by decide

/-- Die 12-kW-Photovoltaikanlage aus Fall 3.4 (Gartenhaus): Frist des Netzbetreibers Juni 2029. -/
example : ansteuerbarkeitBis (Photovoltaik.leistung ⟨kilowatt 12, true, 100, true⟩) =
    some (monat 2029 6) := by decide

end AustrianLawLean.ElWG.Eigenerzeugung
