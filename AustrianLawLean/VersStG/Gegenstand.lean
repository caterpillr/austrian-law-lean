import AustrianLawLean.VersStG.Motorbezogen

/-!
# Versicherungssteuer: Steuergegenstand, Versicherungsentgelt und Ausnahmen (§§ 1, 3, 4 VersStG 1953)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. VersStG 1953 § 1 (`NOR40105889`), § 3 (`NOR40124256`), § 4 (`NOR40268815`, bis 31. Dezember 2027; ab 1. Jänner 2028 `NOR40280862`). Gesetzesnummer 10003834.
Geld in Cent (ganze Cent).

Zitate:
* **§ 1 Abs 1 VersStG:** „Der Steuer unterliegt die Zahlung des Versicherungsentgeltes auf Grund eines durch Vertrag oder auf sonstige Weise entstandenen Versicherungsverhältnisses.“
* **§ 1 Abs 2 VersStG:** „Die Zahlung des Versicherungsentgeltes unterliegt der Steuer nur 1. bei der Versicherung von Risken betreffend unbewegliche Sachen, insbesondere Bauwerke und Anlagen, und den darin befindlichen Sachen mit Ausnahme von gewerblichem Durchfuhrgut, wenn sich diese Gegenstände im Inland befinden, 2. bei der Versicherung von Risken betreffend Fahrzeuge aller Art, wenn das Fahrzeug im Inland einem Zulassungsverfahren zuzuführen oder in ein behördliches Register einzutragen ist, 3. bei der Versicherung von Reise- oder Ferienrisken auf Grund eines Versicherungsverhältnisses mit einer Laufzeit von nicht mehr als vier Monaten, wenn der Versicherungsvertrag im Inland zustande gekommen ist, 4. bei der Versicherung von anderen als den in Z 1 bis 3 genannten Risken, wenn der Versicherungsnehmer a) eine natürliche Person ist, sofern diese bei der jeweiligen Zahlung des Versicherungsentgeltes ihren Wohnsitz oder gewöhnlichen Aufenthalt im Inland hat, oder b) keine natürliche Person ist, jedoch das Unternehmen, die Betriebsstätte oder die entsprechende Einrichtung, auf die sich das Versicherungsverhältnis bezieht, bei der jeweiligen Zahlung des Versicherungsentgeltes im Inland gelegen ist.“
* **§ 3 Abs 1 VersStG:** „Versicherungsentgelt im Sinne dieses Gesetzes ist jede Leistung, die für die Begründung und zur Durchführung des Versicherungsverhältnisses an den Versicherer zu bewirken ist (Beispiele: Prämien, Beiträge, Vorbeiträge, Vorschüsse, Nachschüsse, Umlagen, außerdem Eintrittsgelder, Kosten für die Ausfertigung des Versicherungsscheines und sonstige Nebenkosten).“ Und: „Zum Versicherungsentgelt gehört nicht die Feuerschutzsteuer, die der Versicherer dem Versicherungsnehmer gesondert in Rechnung stellt, ferner nicht dasjenige, was zur Abgeltung einer Sonderleistung des Versicherers oder aus einem sonstigen in der Person des einzelnen Versicherungsnehmers liegenden Grund gezahlt wird (Beispiele: Kosten für die Ausstellung einer Ersatzurkunde, Mahnkosten).“
* **§ 3 Abs 2 VersStG:** „Wird auf die Prämie ein Gewinnanteil verrechnet und nur der Unterschied zwischen Prämie und Gewinnanteil an den Versicherer gezahlt, so ist dieser Unterschiedsbetrag Versicherungsentgelt. Als Gewinnanteil gilt auch die Rückvergütung eines Teiles der Prämie für schadenfreien Verlauf (Bonus).“
* **§ 4 Abs 1 VersStG** (Auszug): „Von der Besteuerung ausgenommen ist die Zahlung des Versicherungsentgeltes […] 4. für eine Versicherung von Vieh aus kleinen Viehhaltungen, wenn die Versicherungssumme 3 650 Euro nicht übersteigt; […] 7. für eine Rückversicherung;“
* **§ 4 Abs 2 VersStG** (diplomatische Vertretungen): „Von der Besteuerung ausgenommen ist ferner die Zahlung des Versicherungsentgeltes unmittelbar an einen ausländischen Versicherer durch eine in Österreich beglaubigte diplomatische oder konsularische Vertretung oder durch die Mitglieder oder das sonstige Personal dieser Vertretung, sofern diese Personen Angehörige des Entsendestaates sind und entweder der inländischen Gerichtsbarkeit nicht unterliegen oder als Berufsbeamte außerhalb ihres Amtes in Österreich keine Erwerbstätigkeit ausüben. Die Steuer wird jedoch erhoben, wenn das Versicherungsentgelt an einen inländischen Bevollmächtigten des ausländischen Versicherers gezahlt wird.“
* **§ 4 Abs 3 VersStG** (Kraftfahrzeuge, Auszug): „Von der Steuer gemäß § 6 sind ausgenommen: […] 6. Elektrisch angetriebene Kraftfahrzeuge der Klassen L1e, L2e, L3e, L4e und L5e (Krafträder), deren Leistung des Elektromotors in Kilowatt 4 Kilowatt nicht übersteigt; 7. Kraftfahrzeuge der Klassen L1e, L2e, L3e, L4e und L5e (Krafträder), deren Hubraum 100 Kubikzentimeter nicht übersteigt; 8. Kraftfahrzeuge, für die die Zulassungsbescheinigung und die Kennzeichentafeln bei der zuständigen Behörde für einen Zeitraum von mindestens 45 Tagen hinterlegt werden; der Tag, an dem die Hinterlegung erfolgt, und der Tag der Wiederausfolgung werden nicht in die Frist einbezogen;“
* **§ 4 Abs 3 Z 9 VersStG** (Menschen mit Behinderungen), Auszug: „Kraftfahrzeuge, die von Menschen mit Behinderungen zur persönlichen Fortbewegung verwendet werden müssen, ab Stellung eines Befreiungsansuchens gemäß lit. f in einer für die Zulassung des Kraftfahrzeuges örtlich zuständigen Zulassungsstelle.“ und „e) Die Steuerbefreiung steht nur für ein Kraftfahrzeug zu. Unter einem Wechselkennzeichen zum Verkehr zugelassene Kraftfahrzeuge werden von der Steuerbefreiung miterfasst. Ist ein Kraftfahrzeug auch auf Grund einer anderen Ziffer dieses Absatzes befreit, geht die Befreiung gemäß Z 9 vor.“
* **§ 4 Abs 4 VersStG:** „Bei Wegfall der Voraussetzungen für die Ausnahme von der Besteuerung gemäß Abs. 3 tritt Steuerpflicht ein; hievon hat der Versicherungsnehmer den Versicherer unverzüglich in Kenntnis zu setzen.“
* **§ 4 Abs 1 Z 12 VersStG, Fassung ab 1. Jänner 2028** (`NOR40280862`): „12. in der Form eines Einmalerlages in eine Lebensversicherung gemäß § 17 Abs. 1 Z 4 lit. a BMSVG oder gleichartigen österreichischen Rechtsvorschriften.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "VersStG 1953 §1"` (8 Treffer), `§3` (7), `§4` (7), jeweils Vwgh.
* **VwGH Ra 2017/16/0123, 12. 9. 2017 (RS 1 bis 3 zu § 1 Abs 1, `ECLI:AT:VWGH:2017:RA2017160123.L01` bis `.L03`):** Ein Versicherungsverhältnis verlangt das vom Versicherer übernommene Wagnis, eine Ungewissheit im Verhältnis zwischen bezahlten Entgelten und der Leistung im Versicherungsfall. Das Modell nimmt diese Eigenschaft als erfüllt an (Eingabe `Sachverhalt.versicherungsverhaeltnis`); wer sie bestreitet, prüft nicht mehr, ob die Zahlung steuerbar ist.
* **VwGH 97/17/0311, 25. 1. 1999 (RS 1, `ECLI:AT:VWGH:1999:1997170311.X01`) zu § 1 Abs 1, § 3, § 9 Abs 1:** Die Steuerschuld entsteht mit der Zahlung des Versicherungsentgelts; spätere Änderungen der Bemessungsgrundlage (ein Revisionsnachlass) berühren sie nicht dem Grunde und der Höhe nach; nur ein im Zeitpunkt der Entstehung feststehender und eingelöster Rabatt mindert die Bemessungsgrundlage. Das Modell bildet das als `Zahlung.entgeltCent` zum Zahlungszeitpunkt ab; die spätere Erstattung regelt `VersStG.Steuerschuld` (§ 9).
* **VwGH 2012/17/0449, 15. 11. 2012 (RS 1, `ECLI:AT:VWGH:2012:2012170449.X01`) zu § 4 Abs 3 Z 9:** Die Voraussetzung der Antragstellung ist (zur Vorfassung mit Abgabenerklärung) eine materiellrechtliche Anspruchsvoraussetzung; fehlt sie, besteht kein Anspruch auf die Ausnahme. Das Modell: `Behinderung.ansuchenGestellt` ist Bedingung.
* **VwGH 2005/17/0267, 22. 2. 2006 (RS 1) zu § 4 Abs 3 Z 8:** Die eingeschränkte Nutzungsmöglichkeit nach § 34 KFG ist mit einer nur während eines Teils des Jahres gegebenen Anmeldung nicht vergleichbar; nicht abgebildet.
* **VwGH 2003/11/0078, 20. 4. 2004 (RS 2) zu § 4 Abs 3 Z 9 lit b und KfzStG § 2 Abs 1 Z 12 lit b:** Für die Zusatzeintragung in den Behindertenpass gibt es keinen Katalog bestimmter Leiden. Nicht abgebildet; im Modell ist die Eintragung die Eingabe `eintragungBehindertenpass`.

## Befunde

* **Eine Versicherungszahlung ist nur steuerbar, wenn eine der vier Anknüpfungen des § 1 Abs 2 zutrifft (`steuerbar_nur_mit_inlandsbezug`):** unbewegliche Sache im Inland, Fahrzeug mit inländischer Zulassung oder Registrierung, Reiserisiko mit Vertrag im Inland und höchstens vier Monaten, oder sonstiges Risiko mit Versicherungsnehmer im Inland. Das Fahrzeug mit ausländischer Zulassung unterliegt nicht (`ausland_fahrzeug_nicht_steuerbar`).
* **Die Feuerschutzsteuer, die gesondert in Rechnung gestellt wird, gehört nicht zur Bemessungsgrundlage (`feuerschutz_nicht_im_entgelt`),** wohl aber dieselbe Summe, wenn sie nicht gesondert in Rechnung gestellt, sondern in der Prämie enthalten ist. Auch Mahnkosten und Kosten einer Ersatzurkunde zählen nicht.
* **Bonus und Gewinnanteil mindern das Entgelt (`gewinnanteil_mindert`),** soweit sie verrechnet werden: Es ist der Unterschied zwischen Prämie und Gewinnanteil.
* **Der Kraftfahrzeug-Haftpflichtversicherung stehen Ausnahmen offen, die nicht dieselben sind wie bei der Kraftfahrzeugsteuer (`VersStG.Gegenstand.hinterlegung_nur_45`):** Hinterlegung der Kennzeichen befreit nur ab 45 Tagen, nie nach der Zehn-Tage-Regel für schwere Fahrzeuge; ein Elektroantrieb befreit den Pkw nicht (nur Elektro-Krafträder bis 4 Kilowatt, `elektro_antrieb_befreit_pkw_nicht`); eine andere Ausnahme, etwa für ein Taxi, bleibt möglich.
* **Die Ausnahme für Menschen mit Behinderungen verlangt alles (`behinderung_nur_mit_allen`),** gilt ab dem Ansuchen, nur für ein Fahrzeug, und geht jeder anderen Ausnahme vor. Anders als bei der Kraftfahrzeugsteuer (§ 2 Abs 1 Z 12 lit b KfzStG) genügt der Ausweis nach § 29b StVO nach der geltenden lit b nicht; nur für einen am 1. Jänner 2019 schon befreiten Bestand (Ausweis aus den Jahren 2001 bis 2013) bleibt er nach lit c bis zu einem durch Verordnung festgelegten Zeitpunkt möglich (nicht abgebildet).
* **Ab 2028 ist der Einmalerlag in eine Lebensversicherung (Abfertigung nach BMSVG) ausgenommen (`einmalerlag_ab_2028`),** davor nicht.

**Annahmen und Lesarten:** (1) § 1 Abs 2 Z 1: „mit Ausnahme von gewerblichem Durchfuhrgut“ bezieht das Modell auf die Sachen; das Durchfuhrgut im Inland ist nicht steuerbar (Eingabe `gewerblichesDurchfuhrgut`). (2) Für § 4 Abs 3 Z 9 lit a: der erweiterte Personenkreis nach Verordnung ist nicht abgebildet (Eingabe `ausschliesslichZugelassen`). (3) Gewinnanteil über der Prämie: Das Modell rechnet mit abgeschnittener Differenz (null), der Fall ist im Gesetz nicht geregelt. (4) Die Kriterien der Versicherungseigenschaft (VwGH Ra 2017/16/0123) und die Abgrenzung zur Bürgschaft (§ 2 Abs 2) sind Eingabe.

**Definitionssätze (ausgewiesen):** `steuerbar_nur_mit_inlandsbezug`, `ausland_fahrzeug_nicht_steuerbar`, `feuerschutz_nicht_im_entgelt`, `feuerschutz_ungesondert_im_entgelt`, `behinderung_nur_mit_allen`, `hinterlegung_nur_45`, `einmalerlag_ab_2028` und `elektro_antrieb_befreit_pkw_nicht` entfalten die Definitionen und prüfen den Wortlaut an Zahlen; die Aussage steckt im Wortlaut des Gesetzes, nicht im Beweis. Die übrigen Sätze (Obergrenzen, Monotonie, Summen, Unterschiede der Fassungen) sind eigene Aussagen über die Rechenregeln.

## Nicht modelliert

* § 4 Abs 1 Z 2, 3, 5, 6, 8, 9, 10 und 11 (Sozialversicherung, Versorgungseinrichtungen, Viehversicherungsvereine, Kammern, Exportrisiko, Transportgüter, Vorsorgeeinrichtungen): nur als Eingabe `sonstigeAusnahme`; Abs 3 Z 1 bis 5, 10 sind in `VersStG.Motorbezogen` (Ausnahmen) abgebildet.
* Die Verordnungen zu § 4 Abs 3 Z 9 (lit a, c, h), die Datenübermittlung (lit b, g), die Übergangsregel des lit c (Ausweis nach § 29b StVO für den Bestand), die Nachweisfrist von zwei Jahren in lit b (Nachweisdokument beantragt, noch nicht zur Verfügung gestellt), die Fassung des § 4 Abs 1 Z 11 und 12 ab 2028 (BMSVG, nur Z 12 als `einmalerlagAusgenommen`).
* Die Umsatzsteuer: Die Umsätze aus Versicherungsverhältnissen, für die ein Versicherungsentgelt im Sinn des § 3 VersStG gezahlt wird, sind nach § 6 Abs 1 Z 9 lit c UStG 1994 steuerfrei; neben der Versicherungssteuer fällt auf die Prämie keine Umsatzsteuer an (nicht modelliert, kein Import von `UStG`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VersStG.Gegenstand

/-! ## Steuergegenstand (§ 1) -/

/-- Die Anknüpfungen des § 1 Abs 2 samt den Tatsachen, die jeweils entscheiden. Keine Vorgaben. -/
inductive Risiko where
  /-- Z 1: unbewegliche Sachen und darin befindliche Sachen. -/
  | unbeweglich (imInland : Bool) (gewerblichesDurchfuhrgut : Bool)
  /-- Z 2: Fahrzeug, das im Inland einem Zulassungsverfahren zuzuführen oder in ein behördliches Register einzutragen ist. -/
  | fahrzeug (imInlandZuzulassenOderEinzutragen : Bool)
  /-- Z 3: Reise- oder Ferienrisiko; Laufzeit in Monaten, Vertrag im Inland zustande gekommen. -/
  | reise (laufzeitMonate : Nat) (vertragImInland : Bool)
  /-- Z 4a: anderes Risiko, Versicherungsnehmer natürliche Person mit Wohnsitz oder gewöhnlichem Aufenthalt im Inland bei der Zahlung. -/
  | sonstigNatuerlich (wohnsitzOderAufenthaltImInland : Bool)
  /-- Z 4b: anderes Risiko, Versicherungsnehmer keine natürliche Person; Unternehmen, Betriebsstätte oder Einrichtung im Inland bei der Zahlung. -/
  | sonstigJuristisch (einrichtungImInland : Bool)
  deriving DecidableEq, Repr

/-- § 1 Abs 2: Die Zahlung ist steuerbar, wenn die Anknüpfung zutrifft. -/
def Risiko.steuerbar : Risiko → Bool
  | .unbeweglich imInland durchfuhr => imInland && !durchfuhr
  | .fahrzeug inl => inl
  | .reise monate vertragInl => decide (monate ≤ 4) && vertragInl
  | .sonstigNatuerlich inl => inl
  | .sonstigJuristisch inl => inl

/-- Befund: Ohne Inlandsbezug (Sache, Zulassung, Vertragsschluss, Wohnsitz, Einrichtung) ist keine Zahlung steuerbar. -/
theorem steuerbar_nur_mit_inlandsbezug :
    (Risiko.unbeweglich false false).steuerbar = false ∧ (Risiko.fahrzeug false).steuerbar = false ∧
    (Risiko.reise 3 false).steuerbar = false ∧ (Risiko.sonstigNatuerlich false).steuerbar = false ∧
    (Risiko.sonstigJuristisch false).steuerbar = false := by
  decide

/-- Befund: Ein Fahrzeug, das im Inland nicht zuzulassen oder einzutragen ist, ist nicht steuerbar (ausländische Zulassung); für ein inländisch zuzulassendes ist es steuerbar. -/
theorem ausland_fahrzeug_nicht_steuerbar :
    (Risiko.fahrzeug false).steuerbar = false ∧ (Risiko.fahrzeug true).steuerbar = true := by
  decide

/-- Beispiele: Reiseversicherung mit vier Monaten und Vertragsschluss im Inland steuerbar, mit fünf nicht; Durchfuhrgut im Inland nicht; Gebäude im Inland ja. -/
example :
    (Risiko.reise 4 true).steuerbar = true ∧ (Risiko.reise 5 true).steuerbar = false ∧
    (Risiko.unbeweglich true true).steuerbar = false ∧ (Risiko.unbeweglich true false).steuerbar = true ∧
    (Risiko.sonstigNatuerlich true).steuerbar = true ∧ (Risiko.sonstigJuristisch true).steuerbar = true := by
  decide

/-! ## Versicherungsentgelt (§ 3) -/

/-- Die Zahlung an den Versicherer, aufgeteilt nach den Bestandteilen des § 3 (in Cent). Keine Vorgaben. -/
structure Zahlung where
  /-- Prämie, Beiträge, Umlagen und dergleichen. -/
  praemie : Nat
  /-- Eintrittsgelder, Kosten für den Versicherungsschein, sonstige Nebenkosten. -/
  nebenkosten : Nat
  /-- Feuerschutzsteuer, soweit sie im Betrag enthalten ist. -/
  feuerschutzsteuer : Nat
  /-- Wird die Feuerschutzsteuer dem Versicherungsnehmer gesondert in Rechnung gestellt? -/
  feuerschutzGesondert : Bool
  /-- Entgelt für eine Sonderleistung oder aus einem in der Person liegenden Grund (zum Beispiel Mahnkosten). -/
  sonderleistung : Nat
  /-- Verrechneter Gewinnanteil oder Bonus (§ 3 Abs 2); null, wenn keiner. -/
  gewinnanteil : Nat
  deriving DecidableEq, Repr

/-- § 3: Das Versicherungsentgelt: Prämie vermindert um den Gewinnanteil (§ 3 Abs 2, Lesart 3) zuzüglich Nebenkosten; die gesondert in Rechnung gestellte Feuerschutzsteuer und die Sonderleistung zählen nicht; eine nicht gesondert in Rechnung gestellte Feuerschutzsteuer zählt. -/
def Zahlung.entgeltCent (z : Zahlung) : Nat :=
  (z.praemie - z.gewinnanteil) + z.nebenkosten + (if z.feuerschutzGesondert then 0 else z.feuerschutzsteuer)

/-- Befund: Die gesondert in Rechnung gestellte Feuerschutzsteuer und die Sonderleistung ändern das Entgelt nicht. -/
theorem feuerschutz_nicht_im_entgelt (z : Zahlung) (h : z.feuerschutzGesondert = true) (f s : Nat) :
    ({ z with feuerschutzsteuer := f, sonderleistung := s } : Zahlung).entgeltCent = z.entgeltCent := by
  simp [Zahlung.entgeltCent, h]

/-- Befund: Nicht gesondert ausgewiesen, zählt die Feuerschutzsteuer zum Entgelt. -/
theorem feuerschutz_ungesondert_im_entgelt (z : Zahlung) (h : z.feuerschutzGesondert = false) :
    z.entgeltCent = (z.praemie - z.gewinnanteil) + z.nebenkosten + z.feuerschutzsteuer := by
  simp [Zahlung.entgeltCent, h]

/-- Befund: Ein verrechneter Gewinnanteil oder Bonus `g` mindert das Entgelt um genau `g`, solange er die Prämie nicht übersteigt (Lesart 3: darüber wäre die Differenz null). -/
theorem gewinnanteil_mindert (z : Zahlung) (g : Nat) (hg : g ≤ z.praemie) :
    ({ z with gewinnanteil := g } : Zahlung).entgeltCent + g = ({ z with gewinnanteil := 0 } : Zahlung).entgeltCent := by
  unfold Zahlung.entgeltCent
  simp only []
  split <;> omega

/-- Befund: Das Entgelt übersteigt nie die Summe aus Prämie, Nebenkosten und Feuerschutzsteuer (obere Schranke; Gewinnanteil und Sonderleistung kommen nicht hinzu). -/
theorem entgelt_hoechstens_summe (z : Zahlung) : z.entgeltCent ≤ z.praemie + z.nebenkosten + z.feuerschutzsteuer := by
  unfold Zahlung.entgeltCent
  split <;> omega

/-- Beispiel: Prämie 1 000 Euro, Bonus 100 Euro, Nebenkosten 5 Euro, Feuerschutzsteuer 8 Euro gesondert, Mahnkosten 3 Euro: Entgelt 905 Euro. -/
example :
    ({ praemie := 100000, nebenkosten := 500, feuerschutzsteuer := 800, feuerschutzGesondert := true,
       sonderleistung := 300, gewinnanteil := 10000 } : Zahlung).entgeltCent = 90500 := by
  decide

/-! ## Ausnahmen (§ 4) -/

/-- § 4 Abs 1 Z 4: Viehversicherung kleiner Viehhaltung, Versicherungssumme höchstens 3 650 Euro (in Cent). -/
def kleineViehhaltung (summeCent : Nat) : Bool := decide (summeCent ≤ 365000)

/-- § 4 Abs 2: Diplomatische oder konsularische Vertretung zahlt unmittelbar an ausländischen Versicherer; Steuer wird doch erhoben, wenn an einen inländischen Bevollmächtigten gezahlt wird. -/
def diplomatAusgenommen (unmittelbarAnAuslaendischenVersicherer angehoerigerEntsendestaat gerichtsbarkeitOderKeinErwerb inlaendischerBevollmaechtigter : Bool) : Bool :=
  unmittelbarAnAuslaendischenVersicherer && angehoerigerEntsendestaat && gerichtsbarkeitOderKeinErwerb && !inlaendischerBevollmaechtigter

/-- Die zwei Fassungen von § 4 Abs 1 Z 12 (Einmalerlag). -/
inductive Fassung where
  | bis2027
  | ab2028
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Z 12 ab 2028: der Einmalerlag in eine Lebensversicherung nach § 17 Abs 1 Z 4 lit a BMSVG ist ausgenommen; vorher nicht. -/
def einmalerlagAusgenommen (f : Fassung) (einmalerlagBMSVG : Bool) : Bool :=
  match f with
  | .bis2027 => false
  | .ab2028 => einmalerlagBMSVG

/-- Befund: Der Einmalerlag ist erst ab 2028 ausgenommen. -/
theorem einmalerlag_ab_2028 :
    einmalerlagAusgenommen .bis2027 true = false ∧ einmalerlagAusgenommen .ab2028 true = true ∧
    einmalerlagAusgenommen .ab2028 false = false := by
  decide

/-- Beispiele: Vieh 3 650 Euro ausgenommen, 3 650,01 Euro nicht; Diplomat unmittelbar ausgenommen, über inländischen Bevollmächtigten nicht. -/
example :
    kleineViehhaltung 365000 = true ∧ kleineViehhaltung 365001 = false ∧
    diplomatAusgenommen true true true false = true ∧ diplomatAusgenommen true true true true = false := by
  decide

/-- Die Voraussetzungen der Ausnahme für Menschen mit Behinderungen (§ 4 Abs 3 Z 9): alle zusammen. -/
structure Behinderung where
  /-- lit a: ausschließlich auf den Menschen mit Behinderung zugelassen. -/
  ausschliesslichZugelassen : Bool
  /-- lit b: Eintragung der Unzumutbarkeit der Benützung öffentlicher Verkehrsmittel oder der Blindheit im Behindertenpass. -/
  eintragungBehindertenpass : Bool
  /-- lit d: vorwiegende Verwendung zur persönlichen Fortbewegung und Haushaltsführung. -/
  vorwiegendPersoenlich : Bool
  /-- lit e: nur ein Kraftfahrzeug befreit. -/
  nurEinFahrzeug : Bool
  /-- lit f: Befreiungsansuchen bei der Zulassungsstelle gestellt (materiellrechtliche Voraussetzung, VwGH 2012/17/0449). -/
  ansuchenGestellt : Bool
  deriving DecidableEq, Repr

/-- Ausgenommen nur, wenn alle Voraussetzungen vorliegen. -/
def Behinderung.ausgenommen (b : Behinderung) : Bool :=
  b.ausschliesslichZugelassen && b.eintragungBehindertenpass && b.vorwiegendPersoenlich && b.nurEinFahrzeug && b.ansuchenGestellt

/-- Befund: Jede Voraussetzung ist nötig. -/
theorem behinderung_nur_mit_allen (b : Behinderung) (h : b.ausgenommen = true) :
    b.ausschliesslichZugelassen = true ∧ b.eintragungBehindertenpass = true ∧ b.vorwiegendPersoenlich = true ∧
    b.nurEinFahrzeug = true ∧ b.ansuchenGestellt = true := by
  simp [Behinderung.ausgenommen] at h
  exact ⟨h.1.1.1.1, h.1.1.1.2, h.1.1.2, h.1.2, h.2⟩

/-- Beispiel: ohne Ansuchen keine Ausnahme, mit allem schon. -/
example :
    ({ ausschliesslichZugelassen := true, eintragungBehindertenpass := true, vorwiegendPersoenlich := true,
       nurEinFahrzeug := true, ansuchenGestellt := false } : Behinderung).ausgenommen = false ∧
    ({ ausschliesslichZugelassen := true, eintragungBehindertenpass := true, vorwiegendPersoenlich := true,
       nurEinFahrzeug := true, ansuchenGestellt := true } : Behinderung).ausgenommen = true := by
  decide

/-- § 4 Abs 3 Z 8: Hinterlegung befreit erst ab 45 Tagen (bei jedem Gewicht; eine kürzere Frist für schwere Fahrzeuge kennt nur das KfzStG). Tage ohne Hinterlegungs- und Rückgabetag. -/
def hinterlegungAusgenommen (tage : Nat) : Bool := decide (45 ≤ tage)

/-- Befund: 44 Tage reichen nicht, 45 schon; zehn Tage nie. -/
theorem hinterlegung_nur_45 :
    hinterlegungAusgenommen 44 = false ∧ hinterlegungAusgenommen 45 = true ∧ hinterlegungAusgenommen 10 = false := by
  decide

/-- Befund: Der Elektroantrieb allein nimmt einen Pkw nicht von der Steuer aus: Nur elektrische Krafträder bis 4 Kilowatt (Z 6) und Krafträder bis 100 Kubikzentimeter (Z 7) sind nach ihrem Antrieb oder Hubraum ausgenommen;
    ein elektrischer Pkw zahlt (mindestens 5,50 Euro im Monat, `Motorbezogen.elektro_pkw_zahlt_immer`), solange keine andere Ausnahme zutrifft (Taxi, Menschen mit Behinderungen, Hinterlegung der Kennzeichen und so weiter). -/
theorem elektro_antrieb_befreit_pkw_nicht (kw kg : Nat) :
    Motorbezogen.elektroPkw kw kg ≥ 5500 ∧ Motorbezogen.kraftradAusgenommen true 5 0 = false := by
  exact ⟨Motorbezogen.elektro_pkw_zahlt_immer kw kg, by decide⟩

end AustrianLawLean.VersStG.Gegenstand
