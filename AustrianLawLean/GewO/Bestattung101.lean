import AustrianLawLean.GewO.Handwerk100
import AustrianLawLean.GewO.Bestellungen54

/-!
# Bestattung und Fremdenführer (§§ 101, 108 GewO 1994)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 101 (`NOR40058391`), § 108 (`NOR40247750`).

Zitate:
* **§ 101 GewO 1994:**
  * § 101 Abs 1: „Einer Gewerbeberechtigung für das Bestattungsgewerbe (§ 94 Z 6) bedarf es für die Durchführung von Totenaufbahrungen, -feierlichkeiten und -überführungen sowie von Bestattungen und Exhumierungen.“
  * § 101 Abs 2 Satz 1: „Zu den in Abs. 1 genannten Tätigkeiten gehören insbesondere das Waschen, Ankleiden und Einsargen des Toten sowie die Thanatopraxie.“
  * § 101 Abs 2 Satz 2: „Die Thanatopraxie darf nur von Personen ausgeführt werden, die zur Ausführung dieser Arbeiten fachlich befähigt sind.“
  * § 101 Abs 2 Satz 3: „Durch Verordnung des Bundesministers für Wirtschaft und Arbeit ist festzulegen, wie diese fachliche Befähigung nachzuweisen ist.“
  * § 101 Abs 2 Satz 4: „Hiebei ist auf den Schutz von Leben und Gesundheit von Menschen sowie auf eine fachgemäße Ausführung der Arbeiten Bedacht zu nehmen.“
  * § 101 Abs 3: „Die Rechte der Kirchen und Religionsgemeinschaften auf Abhaltung der gottesdienstlichen Feierlichkeiten aus Anlass von Bestattungen und auf die Besorgung des kirchlichen Glockengeläutes und der Kirchenmusik werden durch die vorangegangenen Bestimmungen nicht berührt.“
  * § 101 Abs 4 Satz 1: „Besteht Grund zu der Annahme, dass Bestatter eine Preispolitik zum Nachteil der Kunden verfolgen oder versuchen durch ihre Preispolitik bzw. durch unlauteren Wettbewerb Mitbewerber auszuschalten, so hat der Landeshauptmann die erforderlichen Höchsttarife festzulegen.“
  * § 101 Abs 4 Satz 2: „Hiebei ist auf die Leistungsfähigkeit und auf nach Art und Umfang verschiedene Leistungen der Betriebe sowie die Interessen der Kunden Bedacht zu nehmen.“
  * § 101 Abs 5 Satz 1: „Das Aufsuchen von Privatpersonen zum Zwecke des Sammelns von Bestellungen auf Leistungen des Bestattergewerbes ist nur auf ausdrückliche, an den zur Ausübung des Bestattergewerbes berechtigten Gewerbetreibenden gerichtete Aufforderung gestattet.“
  * § 101 Abs 5 Satz 2: „Die Entgegennahme von Bestellungen auf solche Leistungen ist nur in den Betriebsstätten des Gewerbetreibenden oder anläßlich des gemäß dem vorherigen Satz zulässigen Aufsuchens gestattet.“
* **§ 108 GewO 1994:**
  * § 108 Abs 1 Satz 1: „Einer Gewerbeberechtigung für die Ausübung des Fremdenführergewerbes (§ 94 Z 21) bedarf es für die Führung von Personen, um ihnen“
  * § 108 Abs 1 Z 1: „die historischen Reichtümer und das künstlerische und kulturelle Erbe Österreichs (öffentliche Plätze und Gebäude, Sammlungen, Ausstellungen, Museen, Denkmäler und Erinnerungsstätten, Kirchen, Klöster, Theater und Vergnügungsstätten, Industrie- und Wirtschaftsanlagen, Brauchtumsveranstaltungen sowie Besonderheiten von Landschaft, Flora und Fauna),“
  * § 108 Abs 1 Z 2: „die gesellschaftliche, soziale und politische Situation im nationalen und internationalen Zusammenhalt,“
  * § 108 Abs 1 Z 3: „sportliche und gesellschaftliche Veranstaltungen“
  * § 108 Abs 1 Schlussteil: „zu zeigen und zu erklären.“
  * § 108 Abs 3 Satz 1: „Kein reglementiertes Gewerbe gemäß § 94 Z 21 sind unbeschadet der Rechte der Fremdenführer“
  * § 108 Abs 3 Z 1: „die nur in den Fahrzeugen des Ausflugswagen-Gewerbes, Mietwagen-Gewerbes, Taxi-Gewerbes und Fiaker-Gewerbes gegebenen Erläuterungen,“
  * § 108 Abs 3 Z 2: „Führungen, die in Gebäuden oder im Gelände von den dort Verfügungsberechtigten oder deren nachweislich Beauftragten durchgeführt werden,“
  * § 108 Abs 3 Z 3: „die vom Reisebetreuer (§ 126 Abs. 4) bei der Betreuung von Reisenden gegebenen Hinweise; in diesem Sinne darf der Reisebetreuer in Ausübung seiner Tätigkeit die Gäste auf Sehenswürdigkeiten aufmerksam machen.“
  * § 108 Abs 4: „Die Behörde hat dem Gewerbeberechtigten auf Antrag eine Gewerbelegitimation (§ 62) auszustellen.“
  * § 108 Abs 5: „Gewerbetreibende, die zur Ausübung des Fremdenführergewerbes berechtigt sind, dürfen eine international gebräuchliche Berufsbezeichnung führen.“
  * § 108 Abs 6 Satz 1: „Gewerbetreibende, die zur Ausübung des Fremdenführergewerbes berechtigt sind, haben bei der Ausübung der im Abs. 1 genannten Tätigkeiten eine Gewerbelegitimation im Sinne des § 62 mitzuführen und diese auf Verlangen der behördlichen Organe vorzuweisen.“
  * § 108 Abs 6 Satz 2: „Diese Verpflichtung gilt nicht bei der Ausübung des Fremdenführergewerbes als vorübergehende grenzüberschreitende Dienstleistung im Sinne des § 373a Abs. 1.“
  * § 108 Abs 7 Satz 1: „Gewerbetreibende, die zur Ausübung des Fremdenführergewerbes berechtigt sind, dürfen bei der Ausübung der im Abs. 1 genannten Tätigkeiten nur solche Personen verwenden, die die zu dieser Verwendung erforderliche fachliche Eignung besitzen; sie müssen, wenn sie nicht bloß aushilfsweise verwendet werden, eigenberechtigt sein.“
  * § 108 Abs 7 Satz 2: „Ein Arbeitnehmer hat bei der Ausübung der im Abs. 1 genannten Tätigkeiten eine Gewerbelegitimation im Sinne des § 62 mitzuführen und auf Verlangen der behördlichen Organe vorzuweisen.“
  * § 108 Abs 7 Satz 3: „Diese Verpflichtung gilt nicht bei der Ausübung des Fremdenführergewerbes als vorübergehende grenzüberschreitende Dienstleistung im Sinne des § 373a Abs. 1.“
  * § 108 Abs 8: „Abweichend von § 62 Abs. 4 zweiter Satz ist die Ausstellung der Gewerbelegitimation zu versagen, wenn gegen den Arbeitnehmer eine dem § 13 Abs. 1 entsprechende strafgerichtliche Verurteilung vorliegt und nach der Eigenart der strafbaren Handlung und der Persönlichkeit des Verurteilten die Begehung der gleichen oder einer ähnlichen Straftat bei der Ausübung der im § 108 Abs. 1 genannten Tätigkeiten zu befürchten ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (Rechtssätze): VwGH ‚GewO 1994 § 101‘ 3 Treffer. § 108 wurde nicht abgefragt.

* **VwGH Ra 2018/04/0146** (Rechtssatz, 7. Mai 2020, Nebentätigkeit nach § 32 Abs 1a):
  Das Aufbewahren von Leichen in Kühlräumen kann ein Bestatter als Nebentätigkeit anbieten: ECLI:AT:VWGH:2020:RA2018040146.L07.

## Befunde

* **Bestatter dürfen Privatpersonen nur auf ausdrückliche Aufforderung aufsuchen (`bestatter_nur_auf_aufforderung`).** Bestellungen nehmen sie nur in ihrer Betriebsstätte oder bei einem solchen Besuch entgegen.
* **Höchsttarife für Bestattungen kommen schon bei einem der beiden Gründe (`hoechsttarife_bei_einem_grund`):** Preise zum Nachteil der Kunden oder zum Verdrängen der Mitbewerber.
* **Wer im Taxi oder in eigenen Räumen erklärt, braucht kein Fremdenführergewerbe (`fremdenfuehrung_ausnahmen`).**
* **Fremdenführer brauchen geeignetes und, außer bei Aushilfe, eigenberechtigtes Personal (`fremdenfuehrer_personal`).**

## Annahmen

* ‚Grund zu der Annahme‘ (§ 101 Abs 4) und ‚fachlich befähigt‘ (Abs 2) sind Wertungen.
* Die Rechte der Kirchen und Religionsgemeinschaften (§ 101 Abs 3) sind ein eigener Fall (`rechteUnberuehrt`): Sie brauchen dafür nach der Stelle das Gewerbe nicht.
* § 108 Abs 8 verlangt eine Verurteilung, die § 13 Abs 1 entspricht; ob sie vorliegt, ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10007517/p101/abs2/satz3: Verordnungsermächtigung zum Nachweis der fachlichen Befähigung.
* @nicht-modelliert 10007517/p101/abs2/satz4: Verordnungsermächtigung zum Nachweis der fachlichen Befähigung.
* @nicht-modelliert 10007517/p101/abs4/satz2: Vorgabe, was der Landeshauptmann beim Festlegen der Tarife zu bedenken hat.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 101, 108 GewO | `bestatter_nur_auf_aufforderung`, `hoechsttarife_bei_einem_grund`, `fremdenfuehrung_ausnahmen`, `fremdenfuehrer_personal`

namespace AustrianLawLean.GewO.Bestattung101

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Handwerk100 (Berechtigung)
open AustrianLawLean.GewO.Bestellungen54 (Anspruch62 anspruchAufLegitimation)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

def fassung101 : Datum := ⟨2004, 11, 30⟩
def fassung108 : Datum := ⟨2025, 1, 1⟩

/-! ## § 101: Bestattung -/

inductive Bestattungstaetigkeit where
  /-- Totenaufbahrungen, -feierlichkeiten, -überführungen, Bestattungen und Exhumierungen samt Waschen, Ankleiden, Einsargen. -/
  | bestattungsleistung
  /-- Thanatopraxie. -/
  | thanatopraxie (fachlichBefaehigt : Wertung)
  /-- Gottesdienstliche Feierlichkeiten, kirchliches Glockengeläute und Kirchenmusik der Kirchen und Religionsgemeinschaften. -/
  | religioeseFeier
  deriving Repr

/-- **§ 101 Abs 1 bis 3:** Braucht es das Bestattungsgewerbe? Die Rechte der Kirchen und Religionsgemeinschaften bleiben unberührt. Thanatopraxie dürfen
    nur fachlich befähigte Personen ausführen, sonst ist sie verboten (wie die Befähigung nachzuweisen ist, legt eine Verordnung fest). Für die Kirchen
    heißt Abs 3: Sie brauchen für die gottesdienstlichen Feiern das Gewerbe nicht, ihre Rechte bleiben unberührt.

    @key 10007517/p101/abs1
    @key 10007517/p101/abs2/satz1
    @key 10007517/p101/abs2/satz2
    @key 10007517/p101/abs3 -/
def bestattungsgewerbe (tag : Datum) (t : Bestattungstaetigkeit) : Option Berechtigung :=
  seit fassung101 tag (match t with
    | .bestattungsleistung => .brauchtGewerbe
    | .thanatopraxie w => .aus w .brauchtGewerbe .verboten
    | .religioeseFeier => .rechteUnberuehrt)

/-- **§ 101 Abs 4 Satz 1:** Muss der Landeshauptmann Höchsttarife festlegen? Grund zur Annahme einer Preispolitik zum Nachteil der Kunden oder des
    Versuchs, Mitbewerber auszuschalten.

    @key 10007517/p101/abs4/satz1 -/
def hoechsttarifeFestzulegen (tag : Datum) (annahmeNachteilKunden annahmeMitbewerberAusschalten : Wertung) : Option Wertung :=
  seit fassung101 tag (Wertung.oder annahmeNachteilKunden annahmeMitbewerberAusschalten)

/-- **§ 101 Abs 5 Satz 1:** Darf der Bestatter eine Privatperson aufsuchen, um Bestellungen zu sammeln? Nur auf ausdrückliche, an den berechtigten
    Gewerbetreibenden gerichtete Aufforderung.

    @key 10007517/p101/abs5/satz1 -/
def bestatterDarfAufsuchen (tag : Datum) (ausdruecklicheAufforderung anBerechtigtenGerichtet : Bool) : Option Bool :=
  seit fassung101 tag (ausdruecklicheAufforderung && anBerechtigtenGerichtet)

/-- Wo die Bestellung entgegengenommen wird. -/
inductive Bestellort where
  | betriebsstaette
  /-- Beim Aufsuchen; `aufforderung`: ausdrücklich und an den Berechtigten gerichtet. -/
  | beimAufsuchen (ausdruecklicheAufforderung anBerechtigtenGerichtet : Bool)
  | anderswo
  deriving DecidableEq, Repr

/-- **§ 101 Abs 5 Satz 2:** Darf der Bestatter die Bestellung entgegennehmen? In den Betriebsstätten oder beim zulässigen Aufsuchen.

    @key 10007517/p101/abs5/satz2 -/
def bestellungEntgegennehmen (tag : Datum) (o : Bestellort) : Option Bool :=
  seit fassung101 tag (match o with
    | .betriebsstaette => true
    | .beimAufsuchen a b => a && b
    | .anderswo => false)

/-! ## § 108: Fremdenführer -/

/-- Was beim Führen von Personen gezeigt und erklärt wird (§ 108 Abs 1). -/
inductive Fuehrungsgegenstand where
  | kulturerbeOesterreich
  | gesellschaftPolitik
  | sportGesellschaftsveranstaltung
  | anderes
  deriving DecidableEq, Repr

/-- Wer führt und wo (§ 108 Abs 3). -/
inductive Fuehrer where
  /-- Erläuterungen nur im Fahrzeug eines Ausflugswagen-, Mietwagen-, Taxi- oder Fiaker-Gewerbes. -/
  | imFahrzeug (nurImFahrzeug : Bool)
  /-- Führung in Gebäuden oder im Gelände durch die Verfügungsberechtigten oder deren nachweislich Beauftragte. -/
  | verfuegungsberechtigter (inEigenemGebaeudeOderGelaende : Bool)
  /-- Hinweise des Reisebetreuers (§ 126 Abs 4) bei der Betreuung von Reisenden. -/
  | reisebetreuerHinweis
  | anderer
  deriving DecidableEq, Repr

/-- **§ 108 Abs 1 und 3:** Braucht die Führung das Fremdenführergewerbe? Die drei Ausnahmen des Abs 3 gehen vor. Führungen ohne einen der drei
    Zwecke des Abs 1 erfasst die Stelle nicht.

    @key 10007517/p108/abs1/satz1
    @key 10007517/p108/abs1/z1
    @key 10007517/p108/abs1/z2
    @key 10007517/p108/abs1/z3
    @key 10007517/p108/abs1/s1
    @key 10007517/p108/abs3/satz1
    @key 10007517/p108/abs3/z1
    @key 10007517/p108/abs3/z2
    @key 10007517/p108/abs3/z3 -/
def fremdenfuehrung (tag : Datum) (f : Fuehrer) (g : Fuehrungsgegenstand) : Option Berechtigung :=
  seit fassung108 tag (match f with
    | .imFahrzeug true => .keinReglementiertesGewerbe
    | .verfuegungsberechtigter true => .keinReglementiertesGewerbe
    | .reisebetreuerHinweis => .keinReglementiertesGewerbe
    | _ => if g = .anderes then .ausDieserStelleNicht else .brauchtGewerbe)

/-- **§ 108 Abs 4:** Hat der Berechtigte Anspruch auf eine Gewerbelegitimation (§ 62)? Ohne Gewerbeberechtigung nicht; sonst entscheidet § 62 Abs 1
    (Antrag, Identitätsnachweis, Daten; `Bestellungen54.anspruchAufLegitimation`).

    @key 10007517/p108/abs4 -/
def fremdenfuehrerLegitimation (tag : Datum) (berechtigt antrag identitaetNachgewiesen datenEnthalten : Bool) : Option Anspruch62 :=
  (seit fassung108 tag ()).bind fun _ =>
    if berechtigt then anspruchAufLegitimation tag .gewerbetreibender true antrag identitaetNachgewiesen datenEnthalten else some .keinAnspruch

/-- **§ 108 Abs 5:** Eine international gebräuchliche Berufsbezeichnung dürfen die Berechtigten führen.

    @key 10007517/p108/abs5 -/
def internationaleBezeichnung (tag : Datum) (berechtigt : Bool) : Option Berechtigung :=
  seit fassung108 tag (if berechtigt then .nebenrecht else .ausDieserStelleNicht)

/-- **§ 108 Abs 6 und 7 Satz 2 und 3:** Muss die Legitimation bei der Führung mitgeführt und auf Verlangen vorgewiesen werden? Gilt für Gewerbetreibende
    und Arbeitnehmer bei der Ausübung der Tätigkeiten des Abs 1; nicht bei vorübergehender grenzüberschreitender Dienstleistung (§ 373a Abs 1).

    @key 10007517/p108/abs6/satz1
    @key 10007517/p108/abs6/satz2
    @key 10007517/p108/abs7/satz2
    @key 10007517/p108/abs7/satz3 -/
def legitimationMitzufuehren (tag : Datum) (beiTaetigkeitNachAbs1 grenzueberschreitendVoruebergehend : Bool) : Option Bool :=
  seit fassung108 tag (beiTaetigkeitNachAbs1 && !grenzueberschreitendVoruebergehend)

/-- **§ 108 Abs 7 Satz 1:** Darf der Fremdenführer die Person verwenden? Fachlich geeignet und, wenn nicht bloß aushilfsweise, eigenberechtigt.

    @key 10007517/p108/abs7/satz1 -/
def fuehrungspersonZulaessig (tag : Datum) (fachlichGeeignet : Wertung) (aushilfsweise eigenberechtigt : Bool) : Option Wertung :=
  seit fassung108 tag (Wertung.und fachlichGeeignet (Wertung.ofBool (aushilfsweise || eigenberechtigt)))

/-- **§ 108 Abs 8:** Die Ausstellung der Legitimation an den Arbeitnehmer ist zu versagen, wenn eine dem § 13 Abs 1 entsprechende Verurteilung vorliegt
    und die gleiche oder eine ähnliche Straftat bei Führungen zu befürchten ist. Weicht von § 62 Abs 4 Satz 2 ab, der eine Schwelle der Strafe nennt.

    @key 10007517/p108/abs8 -/
def legitimationArbeitnehmerZuVersagen (tag : Datum) (verurteilungWieP13Abs1 wiederholungZuBefuerchten : Wertung) : Option Wertung :=
  seit fassung108 tag (Wertung.und verurteilungWieP13Abs1 wiederholungZuBefuerchten)

/-! ## Sätze -/

theorem bestattung_braucht_gewerbe :
    bestattungsgewerbe ⟨2026, 12, 25⟩ .bestattungsleistung = some .brauchtGewerbe ∧
    bestattungsgewerbe ⟨2026, 12, 25⟩ (.thanatopraxie .ja) = some .brauchtGewerbe ∧
    bestattungsgewerbe ⟨2026, 12, 25⟩ (.thanatopraxie .nein) = some .verboten ∧
    bestattungsgewerbe ⟨2026, 12, 25⟩ (.thanatopraxie .offen) = some .offen ∧
    bestattungsgewerbe ⟨2026, 12, 25⟩ .religioeseFeier = some .rechteUnberuehrt := by decide

theorem hoechsttarife_bei_einem_grund :
    hoechsttarifeFestzulegen ⟨2026, 12, 25⟩ .ja .nein = some .ja ∧ hoechsttarifeFestzulegen ⟨2026, 12, 25⟩ .nein .ja = some .ja ∧
    hoechsttarifeFestzulegen ⟨2026, 12, 25⟩ .nein .nein = some .nein := by decide

/-- Aufsuchen nur auf ausdrückliche Aufforderung; Bestellungen nur im Betrieb oder dabei. -/
theorem bestatter_nur_auf_aufforderung :
    bestatterDarfAufsuchen ⟨2026, 12, 25⟩ true true = some true ∧ bestatterDarfAufsuchen ⟨2026, 12, 25⟩ false true = some false ∧
    bestatterDarfAufsuchen ⟨2026, 12, 25⟩ true false = some false ∧
    bestellungEntgegennehmen ⟨2026, 12, 25⟩ .betriebsstaette = some true ∧
    bestellungEntgegennehmen ⟨2026, 12, 25⟩ (.beimAufsuchen true true) = some true ∧
    bestellungEntgegennehmen ⟨2026, 12, 25⟩ (.beimAufsuchen false true) = some false ∧
    bestellungEntgegennehmen ⟨2026, 12, 25⟩ .anderswo = some false := by decide

theorem fremdenfuehrung_ausnahmen :
    fremdenfuehrung ⟨2026, 12, 25⟩ .anderer .kulturerbeOesterreich = some .brauchtGewerbe ∧
    fremdenfuehrung ⟨2026, 12, 25⟩ .anderer .anderes = some .ausDieserStelleNicht ∧
    fremdenfuehrung ⟨2026, 12, 25⟩ (.imFahrzeug true) .kulturerbeOesterreich = some .keinReglementiertesGewerbe ∧
    fremdenfuehrung ⟨2026, 12, 25⟩ (.imFahrzeug false) .kulturerbeOesterreich = some .brauchtGewerbe ∧
    fremdenfuehrung ⟨2026, 12, 25⟩ (.verfuegungsberechtigter true) .gesellschaftPolitik = some .keinReglementiertesGewerbe ∧
    fremdenfuehrung ⟨2026, 12, 25⟩ (.verfuegungsberechtigter false) .sportGesellschaftsveranstaltung = some .brauchtGewerbe ∧
    fremdenfuehrung ⟨2026, 12, 25⟩ .reisebetreuerHinweis .kulturerbeOesterreich = some .keinReglementiertesGewerbe := by decide

theorem fremdenfuehrer_ausweis :
    fremdenfuehrerLegitimation ⟨2026, 12, 25⟩ true true true true = some .besteht ∧
    fremdenfuehrerLegitimation ⟨2026, 12, 25⟩ true false true true = some .keinAnspruch ∧
    fremdenfuehrerLegitimation ⟨2026, 12, 25⟩ false true true true = some .keinAnspruch ∧
    fremdenfuehrerLegitimation ⟨2026, 12, 25⟩ true true false true = some .antragUnvollstaendig ∧
    fremdenfuehrerLegitimation ⟨2026, 12, 25⟩ true true true false = some .antragUnvollstaendig ∧
    internationaleBezeichnung ⟨2026, 12, 25⟩ true = some .nebenrecht ∧ internationaleBezeichnung ⟨2026, 12, 25⟩ false = some .ausDieserStelleNicht ∧
    legitimationMitzufuehren ⟨2026, 12, 25⟩ true false = some true ∧ legitimationMitzufuehren ⟨2026, 12, 25⟩ true true = some false ∧
    legitimationMitzufuehren ⟨2026, 12, 25⟩ false false = some false := by decide

theorem fremdenfuehrer_personal :
    fuehrungspersonZulaessig ⟨2026, 12, 25⟩ .ja true false = some .ja ∧ fuehrungspersonZulaessig ⟨2026, 12, 25⟩ .ja false false = some .nein ∧
    fuehrungspersonZulaessig ⟨2026, 12, 25⟩ .ja false true = some .ja ∧ fuehrungspersonZulaessig ⟨2026, 12, 25⟩ .nein false true = some .nein ∧
    legitimationArbeitnehmerZuVersagen ⟨2026, 12, 25⟩ .ja .ja = some .ja ∧
    legitimationArbeitnehmerZuVersagen ⟨2026, 12, 25⟩ .ja .nein = some .nein := by decide

/-- Am Tag vor dem Beginn der gelesenen Fassung gibt es keine Antwort, ab dem Beginn eine. -/
theorem bestattung_fassungsgrenzen_gewo5 :
    (bestattungsgewerbe ⟨2004, 11, 29⟩ .bestattungsleistung).isSome = false ∧ (bestattungsgewerbe ⟨2004, 11, 30⟩ .bestattungsleistung).isSome = true ∧
    (hoechsttarifeFestzulegen ⟨2004, 11, 29⟩ .ja .nein).isSome = false ∧ (hoechsttarifeFestzulegen ⟨2004, 11, 30⟩ .ja .nein).isSome = true ∧
    (bestatterDarfAufsuchen ⟨2004, 11, 29⟩ true true).isSome = false ∧ (bestatterDarfAufsuchen ⟨2004, 11, 30⟩ true true).isSome = true ∧
    (bestellungEntgegennehmen ⟨2004, 11, 29⟩ .betriebsstaette).isSome = false ∧ (bestellungEntgegennehmen ⟨2004, 11, 30⟩ .betriebsstaette).isSome = true ∧
    (fremdenfuehrung ⟨2024, 12, 31⟩ .anderer .kulturerbeOesterreich).isSome = false ∧ (fremdenfuehrung ⟨2025, 1, 1⟩ .anderer .kulturerbeOesterreich).isSome = true ∧
    (fremdenfuehrerLegitimation ⟨2024, 12, 31⟩ false true true true).isSome = false ∧ (fremdenfuehrerLegitimation ⟨2024, 12, 31⟩ true true true true).isSome = false ∧ (fremdenfuehrerLegitimation ⟨2025, 1, 1⟩ true true true true).isSome = true ∧
    (internationaleBezeichnung ⟨2024, 12, 31⟩ true).isSome = false ∧ (internationaleBezeichnung ⟨2025, 1, 1⟩ true).isSome = true ∧
    (legitimationMitzufuehren ⟨2024, 12, 31⟩ true false).isSome = false ∧ (legitimationMitzufuehren ⟨2025, 1, 1⟩ true false).isSome = true ∧
    (fuehrungspersonZulaessig ⟨2024, 12, 31⟩ .ja true false).isSome = false ∧ (fuehrungspersonZulaessig ⟨2025, 1, 1⟩ .ja true false).isSome = true ∧
    (legitimationArbeitnehmerZuVersagen ⟨2024, 12, 31⟩ .ja .ja).isSome = false ∧ (legitimationArbeitnehmerZuVersagen ⟨2025, 1, 1⟩ .ja .ja).isSome = true := by decide +kernel

end AustrianLawLean.GewO.Bestattung101
