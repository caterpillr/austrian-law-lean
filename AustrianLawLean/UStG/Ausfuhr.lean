import AustrianLawLean.Grundlagen.Datum

/-!
# Ausfuhrlieferung, Lohnveredlung und Umsätze für Seeschiffahrt und Luftfahrt (§§ 7, 8, 9 UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, UStG 1994 (Gesetzesnummer `10004873`): § 7 (`NOR40189963`), § 8 (`NOR12055674`), § 9 (`NOR12053208`).

Künftige Fassung (ab 1. Jänner 2027): § 7 `NOR40282577`.

Zitate:
* **§ 7 UStG 1994:**
  * § 7 Abs 1 Satz 1: „Eine Ausfuhrlieferung (§ 6 Abs. 1 Z 1) liegt vor, wenn“
  * § 7 Abs 1 Z 1: „der Unternehmer den Gegenstand der Lieferung in das Drittlandsgebiet befördert oder versendet (§ 3 Abs. 8) hat oder“
  * § 7 Abs 1 Z 2: „der Unternehmer das Umsatzgeschäft, das seiner Lieferung zugrunde liegt, mit einem ausländischen Abnehmer abgeschlossen hat, und der Abnehmer den Gegenstand der Lieferung in das Drittland befördert oder versendet hat, ausgenommen die unter Z 3 genannten Fälle.“
  * § 7 Abs 1 Z 3 Satz 1: „Wird in den Fällen der Z 2 der Gegenstand der Lieferung nicht für unternehmerische Zwecke erworben und durch den Abnehmer im persönlichen Reisegepäck ausgeführt, liegt eine Ausfuhrlieferung nur vor, wenn“
  * § 7 Abs 1 Z 3 lit a: „der Abnehmer keinen Wohnsitz (Sitz) oder gewöhnlichen Aufenthalt im Gemeinschaftsgebiet hat,“
  * § 7 Abs 1 Z 3 lit b: „der Gegenstand der Lieferung vor Ablauf des dritten Kalendermonates, der auf den Monat der Lieferung folgt, ausgeführt wird und“
  * § 7 Abs 1 Z 3 lit c: „der Gesamtbetrag der Rechnung für die von einem Unternehmer an den Abnehmer gelieferten Gegenstände 75 Euro übersteigt.“
  * § 7 Abs 1 Z 3 lit c idF BGBl. I Nr. 129/2026, für Umsätze nach dem 31. Dezember 2026 (§ 28 Abs 72 Z 1): „der Gesamtbetrag der Rechnung für die von einem Unternehmer an den Abnehmer gelieferten Gegenstände 100 Euro übersteigt.“
  * § 7 Abs 1 Schlussteil Satz 1: „Als Wohnsitz oder gewöhnlicher Aufenthalt gilt der Ort, der im Reisepaß oder sonstigen Grenzübertrittsdokument eingetragen ist.“
  * § 7 Abs 1 Schlussteil Satz 2: „Der Gegenstand der Lieferung kann durch Beauftragte vor der Ausfuhr bearbeitet oder verarbeitet worden sein.“
  * § 7 Abs 1 Schlussteil Satz 3: „Die vorstehenden Voraussetzungen müssen buchmäßig nachgewiesen sein.“
  * § 7 Abs 2 Satz 1: „Ausländischer Abnehmer ist“
  * § 7 Abs 2 lit a: „ein Abnehmer, der keinen Wohnsitz (Sitz) im Inland hat,“
  * § 7 Abs 2 lit b Satz 1: „eine Zweigniederlassung eines im Inland ansässigen Unternehmers, die ihren Sitz nicht im Inland hat, wenn sie das Umsatzgeschäft im eigenen Namen abgeschlossen hat.“
  * § 7 Abs 2 lit b Satz 2: „Eine im Inland befindliche Zweigniederlassung eines Unternehmers ist nicht ausländischer Abnehmer.“
  * § 7 Abs 3 Satz 1: „Ist in den Fällen des Abs. 1 Z 2 und 3 der Gegenstand der Lieferung zur Ausrüstung oder Versorgung eines Beförderungsmittels bestimmt, so liegt eine Ausfuhrlieferung nur im Fall des Abs. 1 Z 2 vor, wenn“
  * § 7 Abs 3 Z 1: „der Abnehmer ein ausländischer Unternehmer ist und“
  * § 7 Abs 3 Z 2: „das Beförderungsmittel den Zwecken des Unternehmens des Abnehmers dient.“
  * § 7 Abs 3 Schlussteil: „Im Falle des Abs. 1 Z 3 ist eine Ausfuhrlieferung ausgeschlossen.“
  * § 7 Abs 4 Satz 1: „Über die erfolgte Ausfuhr muß ein Ausfuhrnachweis erbracht werden.“
  * § 7 Abs 4 Satz 2: „Der Unternehmer ist berechtigt, die Steuerfreiheit schon vor Erbringung des Ausfuhrnachweises in Anspruch zu nehmen, wenn der Ausfuhrnachweis innerhalb von sechs Monaten nach Bewirkung der Lieferung erbracht wird.“
  * § 7 Abs 4 Satz 3: „Macht der Unternehmer in den Fällen des Abs. 1 Z 3 von dieser Berechtigung keinen Gebrauch und nimmt er die Steuerfreiheit stets erst nach Vorliegen des Ausfuhrnachweises in Anspruch, so kann die zunächst vorgenommene Versteuerung des Ausfuhrumsatzes in der Voranmeldung für jenen Voranmeldungszeitraum rückgängig gemacht werden, in welchem der Ausfuhrnachweis beim Unternehmer einlangt, vorausgesetzt, daß diese Vorgangsweise in allen Fällen des Abs. 1 Z 3 eingehalten wird.“
  * § 7 Abs 4 Satz 4: „Dies gilt auch dann, wenn der Ausfuhrnachweis erst nach Ablauf jenes Veranlagungszeitraumes einlangt, in dem die Lieferung an den ausländischen Abnehmer ausgeführt worden ist.“
  * § 7 Abs 4 Satz 5: „Der Unternehmer hat die Höhe der Ausfuhrumsätze, für welche die Versteuerung nach Maßgabe des Zeitpunktes des Einlangens des Ausfuhrnachweises rückgängig gemacht wird, nachzuweisen.“
  * § 7 Abs 5 Satz 1: „Die Versendung des Gegenstandes in das Drittlandsgebiet ist durch Versendungsbelege, wie Frachtbriefe, Postaufgabebescheinigungen, Konnossemente und dergleichen, oder deren Doppelstücke nachzuweisen.“
  * § 7 Abs 5 Satz 2: „Anstelle dieser Versendungsbelege darf der Unternehmer den Ausfuhrnachweis auch in folgender Weise führen:“
  * § 7 Abs 5 Z 1: „Durch eine von einem im Gemeinschaftsgebiet ansässigen Spediteur auszustellende Ausfuhrbescheinigung oder“
  * § 7 Abs 5 Z 2: „durch eine Bescheinigung des Ausgangs der Waren im Sinne des Artikel 334 Durchführungsverordnung (EU) Nr. 2015/2447 der Kommission vom 24. November 2015 mit Einzelheiten zur Umsetzung von Bestimmungen der Verordnung (EU) Nr. 952/2013 des Europäischen Parlaments und des Rates zur Festlegung des Zollkodex der Union oder durch die mit der zollamtlichen Ausgangsbestätigung versehene schriftliche Anmeldung in der Ausfuhr.“
  * § 7 Abs 6 Satz 1: „In den nachstehend angeführten Fällen hat der Unternehmer den Ausfuhrnachweis in folgender Weise zu führen:“
  * § 7 Abs 6 Z 1: „Im Falle des Abholens durch eine vom liefernden Unternehmer ausgestellte und mit der zollamtlichen Ausgangsbestätigung versehene Ausfuhrbescheinigung, wenn der Gegenstand der Lieferung nicht für unternehmerische Zwecke erworben und im persönlichen Reisegepäck ausgeführt wird.“
  * § 7 Abs 6 Z 2 Satz 1: „im Falle der Beförderung des Gegenstandes in das Drittland durch“
  * § 7 Abs 6 Z 2 lit a: „eine Bescheinigung des Ausgangs der Waren im Sinne des Artikel 334 Durchführungsverordnung (EU) Nr. 2015/2447 der Kommission vom 24. November 2015 mit Einzelheiten zur Umsetzung von Bestimmungen der Verordnung (EU) Nr. 952/2013 des Europäischen Parlaments und des Rates zur Festlegung des Zollkodex der Union oder die mit der zollamtlichen Ausgangsbestätigung versehene schriftliche Anmeldung in der Ausfuhr,“
  * § 7 Abs 6 Z 2 lit b: „eine vom liefernden Unternehmer ausgestellte und mit der zollamtlichen Ausgangsbestätigung versehene Ausfuhrbescheinigung, wenn eine schriftliche oder elektronische Anmeldung nach den zollrechtlichen Vorschriften nicht erforderlich ist.“
  * § 7 Abs 7 Satz 1: „Die in den Abs. 5 Z 1 und 2 und Abs. 6 angeführten Belege für den Ausfuhrnachweis sind nach einem vom Bundesminister für Finanzen durch Verordnung zu bestimmenden Muster auszustellen und haben alle für die Beurteilung der Ausfuhrlieferung erforderlichen Angaben, insbesondere auch Angaben zur Person des ausländischen Abnehmers und desjenigen, der den Gegenstand in das Drittland verbringt, zu enthalten.“
  * § 7 Abs 7 Satz 2: „Der Unternehmer hat die Ausfuhrbelege sieben Jahre aufzubewahren.“
* **§ 8 UStG 1994:**
  * § 8 Abs 1 Satz 1: „Eine Lohnveredlung (§ 6 Abs. 1 Z 1) liegt vor, wenn der Unternehmer einen Gegenstand, den der Auftraggeber zu diesem Zweck in das Gemeinschaftsgebiet eingeführt oder zu diesem Zweck im Gemeinschaftsgebiet erworben hat, bearbeitet oder verarbeitet (§ 3 Abs. 6) oder eine sonstige Leistung im Sinne des § 3a Abs. 3 bewirkt und“
  * § 8 Abs 1 Z 1: „der Unternehmer den bearbeiteten oder verarbeiteten Gegenstand vom Inland in das Drittlandsgebiet befördert oder versendet (§ 3 Abs. 8) hat oder“
  * § 8 Abs 1 Z 2: „der Unternehmer das Umsatzgeschäft, das seiner Lohnveredlung zugrunde liegt, mit einem ausländischen Auftraggeber abgeschlossen hat, und der Auftraggeber den bearbeiteten oder verarbeiteten Gegenstand vom Inland in das Drittlandsgebiet befördert oder versendet hat.“
  * § 8 Abs 1 Schlussteil Satz 1: „Der bearbeitete oder verarbeitete Gegenstand kann durch weitere Beauftragte vor der Ausfuhr bearbeitet oder verarbeitet worden sein.“
  * § 8 Abs 1 Schlussteil Satz 2: „Die vorstehenden Voraussetzungen müssen buchmäßig nachgewiesen sein.“
  * § 8 Abs 2: „Ein ausländischer Auftraggeber ist ein solcher, der die für den ausländischen Abnehmer geforderten Voraussetzungen (§ 7 Abs. 2) erfüllt.“
  * § 8 Abs 3: „Die Bestimmungen des § 7 Abs. 4 bis 7 gelten sinngemäß.“
* **§ 9 UStG 1994:**
  * § 9 Abs 1 Satz 1: „Umsätze für die Seeschiffahrt (§ 6 Abs. 1 Z 2) sind:“
  * § 9 Abs 1 Z 1: „die Lieferungen, Umbauten, Instandsetzungen, Wartungen, Vercharterungen und Vermietungen von Wasserfahrzeugen für die Seeschiffahrt, die dem Erwerb durch die Seeschiffahrt oder der Rettung Schiffbrüchiger zu dienen bestimmt sind;“
  * § 9 Abs 1 Z 2: „die Lieferungen, Instandsetzungen, Wartungen und Vermietungen von Gegenständen, die zur Ausrüstung der in Z 1 bezeichneten Wasserfahrzeuge bestimmt sind;“
  * § 9 Abs 1 Z 3 Satz 1: „die Lieferungen von Gegenständen, die zur Versorgung der in Z 1 bezeichneten Wasserfahrzeuge bestimmt sind.“
  * § 9 Abs 1 Z 3 Satz 2: „Nicht befreit sind die Lieferungen von Bordproviant zur Versorgung von Wasserfahrzeugen der Küstenfischerei;“
  * § 9 Abs 1 Z 4: „andere als die in den Z 1 und 2 bezeichneten sonstigen Leistungen, die für den unmittelbaren Bedarf der in Z 1 bezeichneten Wasserfahrzeuge, einschließlich ihrer Ausrüstungsgegenstände und ihrer Ladungen, bestimmt sind.“
  * § 9 Abs 2 Satz 1: „Umsätze für die Luftfahrt (§ 6 Abs. 1 Z 2) sind:“
  * § 9 Abs 2 Z 1: „die Lieferungen, Umbauten, Instandsetzungen, Wartungen, Vercharterungen und Vermietungen von Luftfahrzeugen, die zur Verwendung durch Unternehmer bestimmt sind, die im entgeltlichen Luftverkehr überwiegend grenzüberschreitende Beförderungen oder Beförderungen auf ausschließlich im Ausland gelegenen Strecken durchführen;“
  * § 9 Abs 2 Z 2: „die Lieferungen, Instandsetzungen, Wartungen und Vermietungen von Gegenständen, die zur Ausrüstung der in Z 1 bezeichneten Luftfahrzeuge bestimmt sind;“
  * § 9 Abs 2 Z 3: „die Lieferungen von Gegenständen, die zur Versorgung der in Z 1 bezeichneten Luftfahrzeuge bestimmt sind;“
  * § 9 Abs 2 Z 4: „andere als die in den Z 1 und 2 bezeichneten sonstigen Leistungen, die für den unmittelbaren Bedarf der in Z 1 bezeichneten Luftfahrzeuge, einschließlich ihrer Ausrüstungsgegenstände und ihrer Ladungen, bestimmt sind.“
  * § 9 Abs 3: „Die in den Absätzen 1 und 2 bezeichneten Voraussetzungen müssen vom Unternehmer buchmäßig nachgewiesen sein“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 über den Zwischenspeicher: OGH/Justiz „UStG 1994 §7“, „§8“ und „§9“, jeweils 0 Treffer. Das heißt nur, dass unter
diesen Normen im RIS (Justiz) nichts verzeichnet ist; ob Rechtsprechung die Bestimmungen anders zitiert, ist nicht geprüft. VwGH und VfGH
nicht abgefragt.

## Spannungen

Keine belegte Spannung. Offene Wortlautfragen:

**Wortlautfragen:**
* § 7 Abs 7 Satz 2 sagt, der Unternehmer habe die Ausfuhrbelege „sieben Jahre aufzubewahren“, nennt aber den Beginn der Frist nicht. Das Modell nimmt den Beginn als Eingabe (`aufbewahrungBis`); eine Annahme über den Fristbeginn trifft es nicht.
* § 7 Abs 6 Z 2 lit b (Ausfuhrbescheinigung, wenn eine Anmeldung nach den zollrechtlichen Vorschriften nicht erforderlich ist) nennt für den Fall mit Anmeldung nur lit a; das Modell lässt in diesem Fall nur lit a zu (`genuegtNachweis`), weil Abs 6 den Nachweis „in folgender Weise zu führen“ verlangt.

## Befunde

* **Gepäckausfuhr: Rechnungsbetrag über 75 Euro (Lieferung ab 2027: über 100 Euro) und Ausfuhr bis zum Ablauf des dritten Folgemonats (`reisegepaeck_grenzen`):** 75,00 Euro genügen nicht, 75,01 Euro schon (Lieferung ab 2027: 100,00 Euro genügen nicht, 100,01 Euro schon); die Ausfuhr am letzten Tag des dritten Kalendermonats nach der Lieferung ist noch rechtzeitig, am Tag danach nicht.
* **Ein Wohnsitz im Gemeinschaftsgebiet schließt die Gepäckausfuhr aus (`gemeinschaftswohnsitz_keine_ausfuhr`),** gleich wie hoch der Rechnungsbetrag ist.
* **Ohne buchmäßigen Nachweis keine Ausfuhrlieferung (`ohne_buchnachweis_keine_ausfuhr`),** auch wenn die Ware das Land verlassen hat; die Bearbeitung durch Beauftragte vor der Ausfuhr ist unerheblich (`bearbeitung_unerheblich`).
* **Ausrüstung und Versorgung von Beförderungsmitteln:** Im Reisegepäck nie Ausfuhrlieferung; bei Beförderung durch den Abnehmer nur an einen ausländischen Unternehmer für ein Beförderungsmittel seines Unternehmens (`ausruestung_nur_fuer_auslaendischen_unternehmer`).
* **Ausfuhrnachweis: sechs Monate (`nachweisfrist_grenzen`),** einschließlich des Tages, der durch Hinzuzählen von sechs Monaten entsteht (Klemmregel bei kurzen Monaten, `nachweisfrist_klemmregel`).
* **Seeschiffahrt und Luftfahrt:** Bordproviant für Küstenfischerei ist ausdrücklich nicht befreit (`bordproviant_kuestenfischerei_ausnahme`); Lieferungen von Ladung nennt der Text nicht (`ladung_lieferung_nicht_geregelt`).

**Annahmen:** Alle Tatsachen sind Pflichtfelder (Beförderer, Wohnsitz laut Reisepass, Rechnungsbetrag in Cent, Daten). Die Fristen rechnen mit den Bausteinen aus `Grundlagen.Datum` (Klemmregel); eine Verschiebung wegen Samstag, Sonntag oder Feiertag steht in § 7 nicht. Die UID- und Zoll-Nachweise im Einzelnen (Art. 334 DVO) sind nicht modelliert.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 73 Mutanten, 69 gültig, 69 getötet, 0 überlebt, 4 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: `bearbeitung_unerheblich`, `weitere_bearbeitung_unerheblich` (Unerheblichkeitssätze, `rfl`).

`tools/mutiere.py` (30. Dezember 2026, nur `gepaeckGrenzeCent`, `gepaeckVoraussetzungen`): 22 Mutanten, 22 gültig, 22 getötet.

## Nicht modelliert

* @nicht-modelliert p7/abs4/satz3-5: Nachträgliche Rückgängigmachung der Versteuerung in der Voranmeldung des Zeitraums, in dem der Ausfuhrnachweis einlangt (Verfahrensregel der Voranmeldung, abhängig vom Voranmeldungszeitraum nach § 21).
* @nicht-modelliert p7/abs5/z2: Inhalt der Ausgangsbescheinigung nach Art. 334 der Durchführungsverordnung (EU) 2015/2447 und der zollamtlichen Ausgangsbestätigung: Zollrecht der Union; das Modell kennt nur die Art des Nachweises (`Nachweis.ausgangsbescheinigung`).
* @nicht-modelliert p7/abs7/satz1: Muster der Nachweisbelege und Angaben zur Person des Abnehmers: Formvorschrift mit Verordnungsermächtigung (Inhalt nicht im Gesetz).
* @nicht-modelliert p7/abs1/s1/satz1: Wohnsitz oder gewöhnlicher Aufenthalt laut Reisepass oder Grenzübertrittsdokument: Beweisregel für die Eingabe `wohnsitzInGemeinschaft`, kein Rechenschritt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 9 UStG 1994 | `inlaendische_zweigniederlassung_nie_auslaendisch`, `ohne_buchnachweis_keine_ausfuhr`, `bearbeitung_unerheblich`, `gepaeck_ausruestung_nie`, `ausruestung_nur_fuer_auslaendischen_unternehmer`

namespace AustrianLawLean.UStG.Ausfuhr

open AustrianLawLean.Grundlagen

/-! ## Ausländischer Abnehmer (§ 7 Abs 2) -/

/-- Eine Zweigniederlassung eines im Inland ansässigen Unternehmers (§ 7 Abs 2 lit b). -/
structure Zweigniederlassung where
  /-- Die Zweigniederlassung hat ihren Sitz im Inland. -/
  sitzImInland : Bool
  /-- Die Zweigniederlassung hat das Umsatzgeschäft im eigenen Namen abgeschlossen. -/
  imEigenenNamen : Bool
  deriving DecidableEq, Repr

/-- Der Abnehmer einer Lieferung. -/
structure Abnehmer where
  /-- lit a: Der Abnehmer hat keinen Wohnsitz (Sitz) im Inland. -/
  ohneWohnsitzSitzImInland : Bool
  /-- lit b: Der Abnehmer ist eine Zweigniederlassung eines im Inland ansässigen Unternehmers (`none`: er ist es nicht). -/
  zweigniederlassung : Option Zweigniederlassung := none
  deriving DecidableEq, Repr

/-- § 7 Abs 2: Ausländischer Abnehmer ist ein Abnehmer ohne Wohnsitz (Sitz) im Inland (lit a) oder eine Zweigniederlassung mit Sitz
    außerhalb des Inlands, wenn sie das Geschäft im eigenen Namen abgeschlossen hat (lit b Satz 1); eine im Inland befindliche
    Zweigniederlassung ist nie ausländischer Abnehmer (Satz 2).
    @key p7/abs2 -/
def auslaendisch (a : Abnehmer) : Bool :=
  match a.zweigniederlassung with
  | none => a.ohneWohnsitzSitzImInland
  | some z => if z.sitzImInland then false else (a.ohneWohnsitzSitzImInland || z.imEigenenNamen)

/-- **Satz (lit b Satz 2):** Eine Zweigniederlassung im Inland ist nie ausländischer Abnehmer, auch nicht bei Abschluss im eigenen Namen. -/
theorem inlaendische_zweigniederlassung_nie_auslaendisch (o : Bool) (n : Bool) :
    auslaendisch ⟨o, some ⟨true, n⟩⟩ = false := by simp [auslaendisch]

/-- Nicht-Leerheit: Abnehmer ohne Inlandssitz, mit Inlandssitz, ausländische Zweigniederlassung mit und ohne eigenen Namen. -/
theorem abnehmer_beispiele :
    auslaendisch ⟨true, none⟩ = true ∧ auslaendisch ⟨false, none⟩ = false ∧
    auslaendisch ⟨true, some ⟨false, true⟩⟩ = true ∧ auslaendisch ⟨false, some ⟨false, false⟩⟩ = false ∧
    auslaendisch ⟨false, some ⟨true, true⟩⟩ = false ∧
    auslaendisch ⟨true, some ⟨false, false⟩⟩ = true ∧ auslaendisch ⟨true, some ⟨true, false⟩⟩ = false := by decide

/-! ## Ausfuhrlieferung (§ 7 Abs 1 und 3) -/

/-- Grenzbetrag des Rechnungsbetrages bei Ausfuhr im Reisegepäck in Cent, nach dem Tag der Lieferung: bis Ende 2026 75 Euro, ab 2027
    100 Euro (§ 28 Abs 72 Z 1). -/
def gepaeckGrenzeCent (lieferung : Datum) : Nat := if Datum.le ⟨2027, 1, 1⟩ lieferung then 10000 else 7500

/-- Fortlaufende Monatszahl eines Datums (für den Vergleich von Kalendermonaten). -/
def monatszahl (d : Datum) : Nat := d.jahr * 12 + d.monat

/-- Der Fall der Ausfuhr im persönlichen Reisegepäck eines Abnehmers, der den Gegenstand nicht für unternehmerische Zwecke erworben hat
    (Abs 1 Z 3). -/
structure Reisegepaeck where
  /-- Tag der Lieferung -/
  lieferung : Datum
  /-- Tag der Ausfuhr -/
  ausfuhr : Datum
  /-- lit a: Der Abnehmer hat Wohnsitz (Sitz) oder gewöhnlichen Aufenthalt im Gemeinschaftsgebiet. -/
  wohnsitzInGemeinschaft : Bool
  /-- lit c: Gesamtbetrag der Rechnung für die von einem Unternehmer an den Abnehmer gelieferten Gegenstände, in Cent. -/
  rechnungsbetragCent : Nat
  deriving DecidableEq, Repr

/-- Abs 1 Z 3 lit a bis c: Bei Ausfuhr im persönlichen Reisegepäck liegt eine Ausfuhrlieferung nur vor, wenn der Abnehmer keinen Wohnsitz im
    Gemeinschaftsgebiet hat, der Gegenstand vor Ablauf des dritten Kalendermonates, der auf den Monat der Lieferung folgt, ausgeführt wird und der
    Rechnungsbetrag 75 Euro (Lieferung ab 2027: 100 Euro) übersteigt.
    @key p7/abs1/z3 -/
def gepaeckVoraussetzungen (r : Reisegepaeck) : Bool :=
  !r.wohnsitzInGemeinschaft && decide (monatszahl r.ausfuhr ≤ monatszahl r.lieferung + 3) && decide (gepaeckGrenzeCent r.lieferung < r.rechnungsbetragCent)

/-- Eine Lieferung mit den Merkmalen des § 7 Abs 1 und 3. -/
structure Lieferung where
  /-- Z 1: Der Unternehmer hat den Gegenstand in das Drittlandsgebiet befördert oder versendet. -/
  befoerdertDurchUnternehmer : Bool
  /-- Z 2: Der Abnehmer hat den Gegenstand in das Drittland befördert oder versendet. -/
  befoerdertDurchAbnehmer : Bool
  /-- Z 2: Der Abnehmer. -/
  abnehmer : Abnehmer
  /-- Z 3: Der Fall des persönlichen Reisegepäcks (`none`: nicht im Reisegepäck ausgeführt). -/
  reisegepaeck : Option Reisegepaeck := none
  /-- Abs 3: Der Gegenstand ist zur Ausrüstung oder Versorgung eines Beförderungsmittels bestimmt. -/
  fuerBefoerderungsmittel : Bool
  /-- Abs 3 Z 1: Der Abnehmer ist ein ausländischer Unternehmer. -/
  abnehmerAuslaendischerUnternehmer : Bool
  /-- Abs 3 Z 2: Das Beförderungsmittel dient den Zwecken des Unternehmens des Abnehmers. -/
  beforderungsmittelDientAbnehmerunternehmen : Bool
  /-- Abs 1 Satz 2 (Schlussteil): Der Gegenstand wurde durch Beauftragte vor der Ausfuhr bearbeitet oder verarbeitet. -/
  vorAusfuhrBearbeitet : Bool
  /-- Abs 1 Schlussteil Satz 3: Die Voraussetzungen sind buchmäßig nachgewiesen. -/
  buchmaessigNachgewiesen : Bool

/-- Abs 1 Z 2 mit Z 3 und Abs 3: Beförderung durch den Abnehmer, der ausländischer Abnehmer ist; im Reisegepäck nur bei Erfüllung der
    Z 3; für die Ausrüstung oder Versorgung eines Beförderungsmittels nur ohne Reisegepäck und nur an einen ausländischen Unternehmer für
    sein Unternehmen.
    @key p7/abs1/z2, p7/abs3 -/
def abnehmerAusfuhr (l : Lieferung) : Bool :=
  l.befoerdertDurchAbnehmer && auslaendisch l.abnehmer &&
    (match l.reisegepaeck with
     | none => true
     | some r => gepaeckVoraussetzungen r) &&
    (!l.fuerBefoerderungsmittel ||
      (l.reisegepaeck.isNone && l.abnehmerAuslaendischerUnternehmer && l.beforderungsmittelDientAbnehmerunternehmen))

/-- Abs 1 Z 1 oder Z 2, jeweils buchmäßig nachgewiesen: Die Voraussetzungen einer Ausfuhrlieferung nach § 7 Abs 1 (`false` heißt nur,
    dass sie nicht erfüllt sind).
    @key p7/abs1/satz1, p7/abs1/z1, p7/abs1/s1/satz2, p7/abs1/s1/satz3 -/
def ausfuhrlieferung (l : Lieferung) : Bool :=
  l.buchmaessigNachgewiesen && (l.befoerdertDurchUnternehmer || abnehmerAusfuhr l)

/-- **Satz:** Ohne buchmäßigen Nachweis liegt keine Ausfuhrlieferung vor. -/
theorem ohne_buchnachweis_keine_ausfuhr (l : Lieferung) (h : l.buchmaessigNachgewiesen = false) : ausfuhrlieferung l = false := by
  simp [ausfuhrlieferung, h]

/-- **Satz (Abs 1 Satz 2):** Die Bearbeitung durch Beauftragte vor der Ausfuhr ändert das Ergebnis nicht. -/
theorem bearbeitung_unerheblich (l : Lieferung) :
    ausfuhrlieferung { l with vorAusfuhrBearbeitet := true } = ausfuhrlieferung { l with vorAusfuhrBearbeitet := false } := rfl

/-- **Satz:** Im Reisegepäck ist eine Ausrüstung oder Versorgung eines Beförderungsmittels nie eine Ausfuhrlieferung durch Beförderung
    des Abnehmers (Abs 3 letzter Satz). -/
theorem gepaeck_ausruestung_nie (l : Lieferung) (r : Reisegepaeck) (h1 : l.reisegepaeck = some r) (h2 : l.fuerBefoerderungsmittel = true) :
    abnehmerAusfuhr l = false := by
  simp [abnehmerAusfuhr, h1, h2]

/-- **Satz:** Die Ausrüstung eines Beförderungsmittels durch Beförderung des Abnehmers erfordert einen ausländischen Unternehmer und ein
    Beförderungsmittel seines Unternehmens. -/
theorem ausruestung_nur_fuer_auslaendischen_unternehmer (l : Lieferung) (h : l.fuerBefoerderungsmittel = true)
    (h2 : abnehmerAusfuhr l = true) : l.abnehmerAuslaendischerUnternehmer = true ∧ l.beforderungsmittelDientAbnehmerunternehmen = true := by
  simp [abnehmerAusfuhr, h] at h2
  exact ⟨h2.2.1.2, h2.2.2⟩

/-- Beispiel: Beförderung durch den ausländischen Abnehmer in einem Sammelauftrag. -/
def beispielAbnehmer : Lieferung where
  befoerdertDurchUnternehmer := false
  befoerdertDurchAbnehmer := true
  abnehmer := ⟨true, none⟩
  fuerBefoerderungsmittel := false
  abnehmerAuslaendischerUnternehmer := false
  beforderungsmittelDientAbnehmerunternehmen := false
  vorAusfuhrBearbeitet := false
  buchmaessigNachgewiesen := true

/-- Beispiel: Reisegepäck eines Abnehmers aus dem Drittland. -/
def beispielGepaeck : Reisegepaeck := ⟨⟨2026, 1, 15⟩, ⟨2026, 4, 30⟩, false, 7501⟩

/-- **Satz (Grenzen der Gepäckausfuhr):** 75,00 Euro genügen nicht, 75,01 Euro schon; der letzte Tag des dritten Folgemonats ist noch
    rechtzeitig, der Tag danach nicht. -/
theorem reisegepaeck_grenzen :
    gepaeckVoraussetzungen beispielGepaeck = true ∧ gepaeckVoraussetzungen { beispielGepaeck with rechnungsbetragCent := 7500 } = false ∧
    gepaeckVoraussetzungen { beispielGepaeck with ausfuhr := ⟨2026, 5, 1⟩ } = false ∧
    gepaeckVoraussetzungen { beispielGepaeck with ausfuhr := ⟨2026, 4, 1⟩ } = true := by decide

/-- **Satz (Grenze ab 2027):** Für eine Lieferung am 31. Dezember 2026 genügen 75,01 Euro, für eine am 1. Jänner 2027 erst 100,01 Euro. -/
theorem reisegepaeck_grenze_2027 :
    gepaeckVoraussetzungen ⟨⟨2026, 12, 31⟩, ⟨2027, 1, 15⟩, false, 7501⟩ = true ∧
    gepaeckVoraussetzungen ⟨⟨2027, 1, 1⟩, ⟨2027, 1, 15⟩, false, 7501⟩ = false ∧
    gepaeckVoraussetzungen ⟨⟨2027, 1, 1⟩, ⟨2027, 1, 15⟩, false, 10000⟩ = false ∧
    gepaeckVoraussetzungen ⟨⟨2027, 1, 1⟩, ⟨2027, 1, 15⟩, false, 10001⟩ = true := by decide

/-- **Satz:** Mit Wohnsitz im Gemeinschaftsgebiet liegt bei Gepäckausfuhr keine Ausfuhrlieferung vor, gleich wie hoch der Betrag ist. -/
theorem gemeinschaftswohnsitz_keine_ausfuhr (r : Reisegepaeck) (h : r.wohnsitzInGemeinschaft = true) :
    gepaeckVoraussetzungen r = false := by simp [gepaeckVoraussetzungen, h]

/-- Nicht-Leerheit: Beförderung durch den Unternehmer, durch den ausländischen Abnehmer, mit inländischem Abnehmer (keine Ausfuhr), im
    Reisegepäck (mit und ohne Voraussetzungen), mit Ausrüstung eines Beförderungsmittels (mit und ohne ausländischen Unternehmer). -/
theorem ausfuhr_beispiele :
    ausfuhrlieferung { beispielAbnehmer with befoerdertDurchAbnehmer := false, befoerdertDurchUnternehmer := true } = true ∧
    ausfuhrlieferung beispielAbnehmer = true ∧
    ausfuhrlieferung { beispielAbnehmer with abnehmer := ⟨false, none⟩ } = false ∧
    ausfuhrlieferung { beispielAbnehmer with reisegepaeck := some beispielGepaeck } = true ∧
    ausfuhrlieferung { beispielAbnehmer with reisegepaeck := some { beispielGepaeck with rechnungsbetragCent := 7500 } } = false ∧
    ausfuhrlieferung { beispielAbnehmer with fuerBefoerderungsmittel := true } = false ∧
    ausfuhrlieferung { beispielAbnehmer with fuerBefoerderungsmittel := true, abnehmerAuslaendischerUnternehmer := true, beforderungsmittelDientAbnehmerunternehmen := true } = true ∧
    ausfuhrlieferung { beispielAbnehmer with buchmaessigNachgewiesen := false } = false := by decide

/-! ## Ausfuhrnachweis (§ 7 Abs 4 bis 7) -/

/-- § 7 Abs 4 Satz 2: Der Unternehmer darf die Steuerfreiheit vor dem Ausfuhrnachweis in Anspruch nehmen, wenn der Nachweis innerhalb von
    sechs Monaten nach Bewirkung der Lieferung erbracht wird.
    @key p7/abs4/satz1, p7/abs4/satz2 -/
def nachweisFristEingehalten (lieferung nachweis : Datum) : Bool := Datum.le nachweis (lieferung.plusMonate 6)

/-- **Satz (Grenzen):** Der Nachweis am Tag sechs Monate nach der Lieferung ist rechtzeitig, am Tag danach nicht. -/
theorem nachweisfrist_grenzen :
    nachweisFristEingehalten ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ = true ∧ nachweisFristEingehalten ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ = false ∧
    nachweisFristEingehalten ⟨2026, 3, 10⟩ ⟨2026, 9, 9⟩ = true := by decide

/-- **Satz (Klemmregel):** Bei Lieferung am 31. August endet die Frist am 28. Februar (kein 31. im Zielmonat). -/
theorem nachweisfrist_klemmregel :
    nachweisFristEingehalten ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ = true ∧ nachweisFristEingehalten ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩ = false := by decide

/-- Die Nachweisarten der Abs 5 und 6. -/
inductive Nachweis where
  /-- Abs 5 Satz 1: Versendungsbelege (Frachtbriefe, Postaufgabebescheinigungen, Konnossemente) oder Doppelstücke -/
  | versendungsbeleg
  /-- Abs 5 Satz 2 Z 1: Ausfuhrbescheinigung eines im Gemeinschaftsgebiet ansässigen Spediteurs -/
  | spediteurBescheinigung
  /-- Abs 5 Satz 2 Z 2 und Abs 6 Z 2 lit a: Bescheinigung des Ausgangs der Waren nach Art. 334 DVO (EU) 2015/2447 oder Anmeldung mit
      zollamtlicher Ausgangsbestätigung -/
  | ausgangsbescheinigung
  /-- Abs 6 Z 1 und Z 2 lit b: vom liefernden Unternehmer ausgestellte Ausfuhrbescheinigung mit zollamtlicher Ausgangsbestätigung -/
  | lieferantenBescheinigung
  deriving DecidableEq, Repr

/-- Der Fall, für den der Nachweis geführt wird. -/
inductive Nachweisfall where
  /-- Versendung des Gegenstandes in das Drittlandsgebiet (Abs 5) -/
  | versendung
  /-- Abs 6 Z 1: Abholung, Gegenstand nicht für unternehmerische Zwecke erworben und im persönlichen Reisegepäck ausgeführt -/
  | abholungReisegepaeck
  /-- Abs 6 Z 2: Beförderung in das Drittland mit erforderlicher Anmeldung nach den zollrechtlichen Vorschriften -/
  | befoerderungMitAnmeldung
  /-- Abs 6 Z 2 lit b: Beförderung in das Drittland, wenn eine Anmeldung nicht erforderlich ist -/
  | befoerderungOhneAnmeldung
  deriving DecidableEq, Repr

/-- § 7 Abs 5 und 6: Welche Nachweisart genügt in welchem Fall (Abs 6: „in folgender Weise zu führen“). `false` heißt: nicht in den
    genannten Weisen geführt.
    @key p7/abs5/satz1, p7/abs5/satz2, p7/abs5/z1, p7/abs6/satz1, p7/abs6/z1, p7/abs6/z2/satz1, p7/abs6/z2/lita, p7/abs6/z2/litb -/
def genuegtNachweis : Nachweisfall → Nachweis → Bool
  | .versendung, .versendungsbeleg => true
  | .versendung, .spediteurBescheinigung => true
  | .versendung, .ausgangsbescheinigung => true
  | .abholungReisegepaeck, .lieferantenBescheinigung => true
  | .befoerderungMitAnmeldung, .ausgangsbescheinigung => true
  | .befoerderungOhneAnmeldung, .lieferantenBescheinigung => true
  | _, _ => false

/-- Nicht-Leerheit: erlaubte und unerlaubte Paarungen. -/
theorem nachweis_beispiele :
    genuegtNachweis .versendung .versendungsbeleg = true ∧ genuegtNachweis .versendung .spediteurBescheinigung = true ∧
    genuegtNachweis .versendung .ausgangsbescheinigung = true ∧ genuegtNachweis .versendung .lieferantenBescheinigung = false ∧
    genuegtNachweis .abholungReisegepaeck .lieferantenBescheinigung = true ∧ genuegtNachweis .abholungReisegepaeck .versendungsbeleg = false ∧
    genuegtNachweis .befoerderungMitAnmeldung .ausgangsbescheinigung = true ∧
    genuegtNachweis .befoerderungMitAnmeldung .lieferantenBescheinigung = false ∧
    genuegtNachweis .befoerderungOhneAnmeldung .lieferantenBescheinigung = true ∧
    genuegtNachweis .befoerderungOhneAnmeldung .ausgangsbescheinigung = false := by decide

/-- Dauer der Aufbewahrung der Ausfuhrbelege in Jahren (Abs 7 Satz 2: „sieben Jahre“). -/
def aufbewahrungsjahre : Nat := 7

/-- § 7 Abs 7 Satz 2: Die Ausfuhrbelege sind sieben Jahre aufzubewahren; den Beginn der Frist nennt der Text nicht, er ist Eingabe. Bis zu
    welchem Tag (einschließlich) aufzubewahren ist.
    @key p7/abs7/satz2 -/
def aufbewahrungBis (beginn : Datum) : Datum := beginn.plusJahre aufbewahrungsjahre

/-- Nicht-Leerheit: Beginn 31. Dezember 2026, aufzubewahren bis 31. Dezember 2033. -/
theorem aufbewahrung_beispiel : aufbewahrungBis ⟨2026, 12, 31⟩ = ⟨2033, 12, 31⟩ := by decide

/-! ## Lohnveredlung (§ 8) -/

/-- Eine Lohnveredlung mit den Merkmalen des § 8 Abs 1. -/
structure Lohnveredlung where
  /-- Der Auftraggeber hat den Gegenstand zu diesem Zweck in das Gemeinschaftsgebiet eingeführt oder dort erworben. -/
  zuDiesemZweckBeschafft : Bool
  /-- Der Unternehmer bearbeitet oder verarbeitet den Gegenstand (§ 3 Abs 6) oder bewirkt eine sonstige Leistung im Sinne des § 3a Abs 3. -/
  bearbeitetOderWerkleistung : Bool
  /-- Z 1: Der Unternehmer hat den bearbeiteten Gegenstand vom Inland in das Drittlandsgebiet befördert oder versendet. -/
  befoerdertDurchUnternehmer : Bool
  /-- Z 2: Der Auftraggeber hat den bearbeiteten Gegenstand vom Inland in das Drittlandsgebiet befördert oder versendet. -/
  befoerdertDurchAuftraggeber : Bool
  /-- Der Auftraggeber (Abs 2: ausländisch, wenn er die Voraussetzungen des § 7 Abs 2 erfüllt). -/
  auftraggeber : Abnehmer
  /-- Satz 1 des Schlussteils: Der Gegenstand wurde durch weitere Beauftragte vor der Ausfuhr bearbeitet oder verarbeitet. -/
  weiterBearbeitet : Bool
  /-- Satz 2 des Schlussteils: Die Voraussetzungen sind buchmäßig nachgewiesen. -/
  buchmaessigNachgewiesen : Bool

/-- § 8 Abs 1 und 2: Eine Lohnveredlung liegt vor, wenn der Auftraggeber den Gegenstand zu diesem Zweck beschafft hat, der Unternehmer
    ihn bearbeitet und entweder selbst in das Drittland befördert oder ein ausländischer Auftraggeber ihn dorthin befördert hat,
    buchmäßig nachgewiesen. Die weitere Bearbeitung durch Beauftragte ist unerheblich.
    @key p8/abs1, p8/abs2 -/
def lohnveredlung (l : Lohnveredlung) : Bool :=
  l.buchmaessigNachgewiesen && l.zuDiesemZweckBeschafft && l.bearbeitetOderWerkleistung &&
    (l.befoerdertDurchUnternehmer || (l.befoerdertDurchAuftraggeber && auslaendisch l.auftraggeber))

/-- **Satz (Satz 1 des Schlussteils):** Weitere Bearbeitung durch Beauftragte vor der Ausfuhr ist unerheblich. -/
theorem weitere_bearbeitung_unerheblich (l : Lohnveredlung) :
    lohnveredlung { l with weiterBearbeitet := true } = lohnveredlung { l with weiterBearbeitet := false } := rfl

/-- § 8 Abs 3: Die Bestimmungen des § 7 Abs 4 bis 7 gelten sinngemäß: für die Frist des Ausfuhrnachweises dieselbe Regel.
    @key p8/abs3 -/
def lohnveredlungNachweisFrist (leistung nachweis : Datum) : Bool := nachweisFristEingehalten leistung nachweis

/-- **Satz:** Die sinngemäße Anwendung bedeutet für die Frist dieselbe Rechnung. -/
theorem lohnveredlung_nachweisfrist_wie_ausfuhr (a b : Datum) :
    lohnveredlungNachweisFrist a b = nachweisFristEingehalten a b := rfl

/-- Beispiel: Lohnveredlung mit Beförderung durch den Unternehmer. -/
def beispielLohnveredlung : Lohnveredlung where
  zuDiesemZweckBeschafft := true
  bearbeitetOderWerkleistung := true
  befoerdertDurchUnternehmer := true
  befoerdertDurchAuftraggeber := false
  auftraggeber := ⟨false, none⟩
  weiterBearbeitet := false
  buchmaessigNachgewiesen := true

/-- Nicht-Leerheit: beide Beförderungsfälle, ein inländischer Auftraggeber, fehlende Beschaffung oder Nachweise. -/
theorem lohnveredlung_beispiele :
    lohnveredlung beispielLohnveredlung = true ∧
    lohnveredlung { beispielLohnveredlung with befoerdertDurchUnternehmer := false } = false ∧
    lohnveredlung { beispielLohnveredlung with befoerdertDurchUnternehmer := false, befoerdertDurchAuftraggeber := true, auftraggeber := ⟨true, none⟩ } = true ∧
    lohnveredlung { beispielLohnveredlung with zuDiesemZweckBeschafft := false } = false ∧
    lohnveredlung { beispielLohnveredlung with bearbeitetOderWerkleistung := false } = false ∧
    lohnveredlung { beispielLohnveredlung with buchmaessigNachgewiesen := false } = false ∧
    lohnveredlung { beispielLohnveredlung with befoerdertDurchUnternehmer := false, befoerdertDurchAuftraggeber := false, auftraggeber := ⟨true, none⟩ } = false := by decide

/-- **Satz:** Der Monatszähler setzt über den Jahreswechsel hinweg fort (Dezember 2026 und Jänner 2027 liegen einen Monat auseinander). -/
theorem monatszahl_jahreswechsel :
    monatszahl ⟨2027, 1, 1⟩ = monatszahl ⟨2026, 12, 1⟩ + 1 ∧ monatszahl ⟨2027, 1, 1⟩ = monatszahl ⟨2026, 1, 1⟩ + 12 := by decide

/-! ## Seeschiffahrt und Luftfahrt (§ 9) -/

/-- Verkehrsart nach § 9 Abs 1 (Seeschiffahrt) und Abs 2 (Luftfahrt). -/
inductive Verkehr where
  /-- Abs 1: Seeschiffahrt, Wasserfahrzeuge -/
  | see
  /-- Abs 2: Luftfahrt, Luftfahrzeuge -/
  | luft
  deriving DecidableEq, Repr

/-- Gegenstand des Umsatzes. -/
inductive Gegenstand where
  /-- das Fahrzeug selbst (Z 1) -/
  | fahrzeug
  /-- Ausrüstungsgegenstände des Fahrzeugs (Z 2) -/
  | ausruestung
  /-- Versorgungsgegenstände (Z 3) -/
  | versorgung
  /-- Ladung des Fahrzeugs (Z 4) -/
  | ladung
  deriving DecidableEq, Repr

/-- Art der Leistung. -/
inductive Handlung where
  /-- Lieferung -/
  | lieferung
  /-- Umbau -/
  | umbau
  /-- Instandsetzung -/
  | instandsetzung
  /-- Wartung -/
  | wartung
  /-- Vercharterung -/
  | vercharterung
  /-- Vermietung -/
  | vermietung
  /-- jede andere sonstige Leistung für den unmittelbaren Bedarf -/
  | andereSonstigeLeistung
  deriving DecidableEq, Repr

/-- Abs 1 und 2 Z 1 bis 4: Ob der Umsatz zu den Umsätzen für Seeschiffahrt oder Luftfahrt gehört. `some false`: ausdrücklich nicht (Bordproviant
    für Wasserfahrzeuge der Küstenfischerei, Abs 1 Z 3 Satz 2); `none`: Der Text führt den Fall nicht auf (Lieferung von Ladung; Versorgung
    durch sonstige Leistungen).
    @key p9/abs1/z1, p9/abs1/z2, p9/abs1/z3, p9/abs1/z4, p9/abs2/z1, p9/abs2/z2, p9/abs2/z3, p9/abs2/z4 -/
def erfasst (v : Verkehr) (g : Gegenstand) (h : Handlung) (bordproviantKuestenfischerei : Bool) : Option Bool :=
  match g, h with
  | .fahrzeug, _ => some true
  | .ausruestung, _ => some true
  | .versorgung, .lieferung => if v == .see then some (!bordproviantKuestenfischerei) else some true
  | .versorgung, _ => none
  | .ladung, .lieferung => none
  | .ladung, _ => some true

/-- Satz 1 der Absätze 1 und 2 sowie Abs 3: Der Umsatz ist ein Umsatz für Seeschiffahrt oder Luftfahrt, wenn er unter die Aufzählung fällt, das
    Fahrzeug der Seeschiffahrt (Erwerb oder Rettung Schiffbrüchiger) bzw. den Luftverkehrsunternehmern (überwiegend grenzüberschreitend)
    zu dienen bestimmt ist und die Voraussetzungen buchmäßig nachgewiesen sind.
    @key p9/abs1/satz1, p9/abs2/satz1, p9/abs3 -/
def seeLuftUmsatz (v : Verkehr) (g : Gegenstand) (h : Handlung) (bordproviantKuestenfischerei fahrzeugBestimmt buchmaessig : Bool) :
    Option Bool :=
  (erfasst v g h bordproviantKuestenfischerei).map (fun b => b && fahrzeugBestimmt && buchmaessig)

/-- **Satz (Abs 1 Z 3 Satz 2):** Bordproviant für Wasserfahrzeuge der Küstenfischerei ist nicht befreit. -/
theorem bordproviant_kuestenfischerei_ausnahme :
    seeLuftUmsatz .see .versorgung .lieferung true true true = some false ∧
    seeLuftUmsatz .see .versorgung .lieferung false true true = some true ∧
    seeLuftUmsatz .luft .versorgung .lieferung true true true = some true := by decide

/-- **Satz:** Die Lieferung von Ladung ist in der Aufzählung nicht genannt. -/
theorem ladung_lieferung_nicht_geregelt (v : Verkehr) (b f n : Bool) : seeLuftUmsatz v .ladung .lieferung b f n = none := rfl

/-- Nicht-Leerheit: Fahrzeuge, Ausrüstung, andere Leistungen für die Ladung; fehlende Bestimmung oder fehlender Nachweis. -/
theorem seeluft_beispiele :
    seeLuftUmsatz .see .fahrzeug .vercharterung false true true = some true ∧
    seeLuftUmsatz .luft .fahrzeug .umbau false true true = some true ∧
    seeLuftUmsatz .see .ausruestung .wartung false true true = some true ∧
    seeLuftUmsatz .see .ladung .andereSonstigeLeistung false true true = some true ∧
    seeLuftUmsatz .see .versorgung .wartung false true true = none ∧
    seeLuftUmsatz .see .fahrzeug .lieferung false false true = some false ∧
    seeLuftUmsatz .luft .fahrzeug .lieferung false true false = some false := by decide

end AustrianLawLean.UStG.Ausfuhr
