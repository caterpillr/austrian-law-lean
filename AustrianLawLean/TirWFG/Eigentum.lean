import AustrianLawLean.TirWFG.Kuendigung
import AustrianLawLean.Grundlagen.DatumOrdnung

/-!
# Tiroler Wohnbauförderungsgesetz 1991: Kreditbedingungen, Veräußerungsverbot, Endabrechnung, vorzeitige Rückzahlung (§§ 9, 25, 26, 33, 45 TWFG 1991)

Fassung: RIS, Landesrecht Tirol, Wohnbauförderungsgesetz 1991 (Gesetzesnummer 20000205), Fassung vom 24. Dezember 2026:
§ 9 (`LTI40040203`), § 25 (`LTI40045116`, seit 1. Jänner 2021), § 26 (`LTI40049848`, seit 1. Jänner 2024), § 33 (`LTI40033778`, seit
1. Juli 2012), § 45 (`LTI40040209`). Frühere Fassungen: § 25 (`LTI40033772`), § 26 (`LTI40006199`). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 9 Abs 4 (Auszug):** „wobei die Laufzeit mindestens 20 Jahre zu betragen hat. Die Verzinsung darf einen jährlichen Zinssatz von 6 v. H. nicht übersteigen.“
  Eine Aussetzung der Tilgung oder der Tilgung und Verzinsung ist nur „auf die Dauer von höchstens fünfzehn Jahren ab der Zuzählung“ möglich.
* **§ 25 Abs 2:** „Ist das Veräußerungsverbot einverleibt, so kann das Eigentum an der Liegenschaft oder das Baurecht durch Rechtsgeschäft unter
  Lebenden nur mit schriftlicher Zustimmung des Landes Tirol übertragen werden. Die Zustimmung ist zu erteilen, wenn der Erwerber eine
  begünstigte Person und österreichischer Staatsbürger oder nach § 17a österreichischen Staatsbürgern gleichgestellt ist und wenn vom Erwerber
  nach seinen Einkommens- und Vermögensverhältnissen oder seinem bisherigen Verhalten erwartet werden kann, daß er den aushaftenden
  Förderkredit tilgungsplanmäßig zurückzahlen wird.“
* **§ 25 Abs 5:** „Das Land Tirol hat nach dem Ablauf von acht Jahren nach der Einverleibung des Veräußerungsverbotes die Einwilligung zu
  dessen Löschung zu erteilen, wenn der Förderungskredit zurückgezahlt wurde und keine Zuschüsse mehr geleistet werden. Bei Eigenheimen in
  nicht verdichteter Bauweise sowie bei Wohnungen im Eigentum oder Wohnungseigentum, für die ein Förderungskredit höchstens in der Höhe eines
  Eigenheimes in nicht verdichteten Bauweise gewährt wurde, hat das Land Tirol die Einwilligung zur Löschung des Veräußerungsverbotes bereits
  dann zu erteilen, wenn der Förderungskredit zurückgezahlt wurde.“
* **§ 26 Abs 1:** „Der Förderungswerber hat nach der Vollendung des geförderten Vorhabens unverzüglich, längstens jedoch innerhalb von 18
  Monaten die Endabrechnung zur Prüfung zu übermitteln.“
* **§ 33 Abs 1 (Auszug):** „Die Höhe des Nachlasses darf bei einer im Zeitpunkt der Einbringung des Ansuchens mindestens zehn Jahre
  zurückliegenden Förderungszusicherung höchstens 35 v. H. des im Zeitpunkt der Einbringung des Ansuchens aushaftenden, noch nicht fälligen
  Teiles des Förderungskredits betragen.“ Und: „Der Nachlass vermindert sich um die Summe der Beihilfe, die der Kreditschuldner in den letzten
  fünf Jahren vor der Rückzahlung des Förderungskredits erhalten hat.“
* **§ 33 Abs 2 Satz 2:** „Die Einwilligung zur Löschung des Veräußerungsverbotes darf erst nach fünf Jahren nach der begünstigten Rückzahlung
  erteilt werden.“
* **§ 45 Abs 10 (Auszug):** ein Nachlass „ist bei der Gewährung einer Förderung nach diesem Gesetz zu berücksichtigen, wenn die Gewährung des
  Nachlasses im Zeitpunkt der Einbringung des Ansuchens um die Gewährung eines Förderungskredits nach diesem Gesetz nicht länger als zehn
  Jahre zurückliegt; dies gilt nicht für Gemeinden.“

## Geltungsbeginn

Die Löschung nach § 25 Abs 5 und die Zustimmung nach § 25 Abs 2 und 3 antworten erst für Tage ab dem 1. Jänner 2021 (`Kuendigung.fassung23`,
dasselbe Datum wie die Fassung des § 25). Vor 2021 nannte Abs 5 für die frühere Löschung „Eigenheime“ (auch in verdichteter Bauweise) und
Wohnungen mit einem Kredit „in gleicher Höhe wie für ein Eigenheim“. § 45 Abs 9 wendet § 25 Abs 2 bis 4 auch auf frühere Förderungen an, nicht
Abs 5. Die Frist der Endabrechnung gilt seit 1. Jänner 2024 mit „übermitteln“ statt „vorlegen“, sonst unverändert. Die Fassung des § 33 gilt seit
1. Juli 2012. `kreditbedingungenZulaessig`, `unterlage`, `endabrechnungsEnde` und `nachlassZuBeruecksichtigen` nehmen keinen Stichtag und geben
nur die geltende Fassung wieder. `kreditbedingungenZulaessig`, `unterlage` und `endabrechnungsEnde` betreffen nur Förderungen nach dem
TWFG 1991 (§ 45 Abs 9 nennt weder § 9 noch § 26).

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `ris.py judikatur` ‚Veräußerungsverbot Wohnbauförderung Tirol Zustimmung‘ (Justiz, Rechtssätze: kein Treffer).
Keine Entscheidung zu §§ 9, 25, 26 oder 33 gefunden.

## Lesarten

* **„nach dem Ablauf von acht Jahren“** (§ 25 Abs 5) und **„nach fünf Jahren“** (§ 33 Abs 2): erst nach dem Jahrestag (§ 902 Abs 2 ABGB analog); am
  Jahrestag selbst noch nicht. Es ist ein bloßer Zeitablauf, ein Ende am Wochenende wird nicht verschoben.
* **„mindestens zehn Jahre zurückliegend“** (§ 33 Abs 1): am zehnten Jahrestag der Zusicherung bereits erfüllt (Gegenlesart: erst danach).
* **§ 25 Abs 2 nennt die Zustimmungspflicht nur, wenn die Voraussetzungen erfüllt sind.** Fehlt eine, sagt der Text nicht, dass sie zu verweigern
  ist; das Modell antwortet `Zustimmung.nichtGeregelt`.
* **§ 25 Abs 5 Satz 2** nennt die Zuschüsse nicht. Laufen noch Zuschüsse, ist offen, ob auch die frühere Löschung sie voraussetzt.
* **§ 25 Abs 3 lit a** nennt zwei Fälle: den Anteil am Mindestanteil an Ehegatten oder Partner „oder sonst insgesamt nicht mehr als die Hälfte der
  jeweiligen Einheit“; „insgesamt“ rechnet frühere Übertragungen mit. Das Modell verlangt für beide den österreichischen oder gleichgestellten Partner.
* **§ 26 Abs 2 „Bei sonstigen Vorhaben“** kann alle anderen Vorhaben oder die des 3. Abschnitts (§ 15, ‚Förderung sonstiger Vorhaben‘) meinen; für
  Wohnhäuser und Wohnheime (Errichtung wie Erwerb und Vergrößerung, die Abs 2 beide nicht nennt) gibt das Modell daher `none`.
* **Juristische Personen bei Eigenheim und Wohnung:** Der Bezugsnachweis tritt nach Abs 2 Satz 1 bei natürlichen Personen an die Stelle der
  Endabrechnung; bei juristischen Personen nimmt das Modell die Endabrechnung nach Abs 1 an.

## Befunde

* **Beim Eigenheim in nicht verdichteter Bauweise und bei Wohnungen mit einem Kredit höchstens in dessen Höhe fällt das Veräußerungsverbot ohne
  Wartezeit** (`loeschung_ohne_wartezeit`), sonst erst nach acht Jahren.
* **Die vorzeitige begünstigte Rückzahlung sperrt die Löschung fünf Jahre lang**, auch beim Eigenheim, das sonst nach Rückzahlung sofort frei wäre
  (`beguenstigt_sperrt_fuenf_jahre`); § 25 Abs 5 Satz 2 und § 33 Abs 2 Satz 2 stehen nebeneinander, das Modell lässt die Sperre vorgehen
  (Lesart: „darf erst“ ist die engere Regel).
* **Der Nachlass ist eine Obergrenze, kein Anspruch**, und er kann durch erhaltene Beihilfen auf null sinken (`nachlass_null`).

## Nicht modelliert

* § 25 Abs 1 (wann ein Verbot einzuverleiben ist), Abs 4 (Bedingungen der Zustimmung: Rückzahlung, neuer Tilgungsplan, Eigenmittel bei Begründung
  von Wohnungseigentum) und Abs 6 (Belastungsverbot bei Bauvereinigungen und juristischen Personen).
* § 33 Abs 1: Staffelung je nach Alter der Zusicherung, gleichzeitige Rückzahlung aller Kredite, befristete Aktionen; die Höhe unter zehn Jahren.
* § 9 Abs 1 bis 3 (Berechnung des Kredits).
* § 26: Die Sanierung hat keinen eigenen Fall.
* @nicht-modelliert 20000205/p9/abs1: Art der Berechnung des Kreditbetrags (Richtlinien).
* @nicht-modelliert 20000205/p9/abs2: Kredite nach Errichtungsstufen; Berechnung der Höhe.
* @nicht-modelliert 20000205/p9/abs3: Unterschiedliches Ausmaß des Kredits (Richtlinien).
* @nicht-modelliert 20000205/p9/abs5: Auszahlung in Teilbeträgen nach Baufortschritt; Vollzug ohne Schwelle oder Frist.
* @nicht-modelliert 20000205/p25/abs1: Einverleibung des Verbots durch das Land samt Ausnahmen nach Festlegung; das Modell nimmt die Einverleibung als Tatsache.
* @nicht-modelliert 20000205/p25/abs4: Ermessen und Bedingungen der Zustimmung (Rückzahlung, Tilgungsplan, Eigenmittel nach § 7).
* @nicht-modelliert 20000205/p25/abs6: Belastungsverbot bei Bauvereinigungen und juristischen Personen.
* @nicht-modelliert 20000205/p26/abs3: Inhalt der Endabrechnung.
* @nicht-modelliert 20000205/p45/abs9/satz1: modelliert ist nur, dass § 25 Abs 2 und 3 auch für frühere Förderungen gelten (`zustimmung`)
  und dass § 23 Abs 4 bis 6 im Kündigungsmodul angewendet werden (`Kuendigung`); die übrigen Verweise nicht.
* @nicht-modelliert 20000205/p45/abs9/satz2: Fortgeltung weiterer Bestimmungen für Förderungen früheren Rechts und nach dem Wohnhaussanierungsgesetz.
* @nicht-modelliert 20000205/p33/abs2/satz1: Löschung des Pfandrechts nach der begünstigten Rückzahlung; ein Vollzugsschritt ohne Frist oder Betrag.
* @nicht-modelliert 20000205/p45/abs1: Fortgeltung der früheren Gesetze; in den Funktionen nur als `Recht.frueher` berücksichtigt.
* @nicht-modelliert 20000205/p45/abs2: Endabrechnung und Eigenmittelersatzdarlehen früherer Förderungen.
* @nicht-modelliert 20000205/p45/abs3: Zugesagte Förderungen beim Inkrafttreten; Übergang der Gewährung.
* @nicht-modelliert 20000205/p45/abs4: Fortgeltung von Bestimmungen des Gesetzes 1954.
* @nicht-modelliert 20000205/p45/abs5: Beihilfen für bundesgeförderte Wohnungen; in `Beihilfe.Antrag.gefoerdert` nur als Teil der Eingabe.
* @nicht-modelliert 20000205/p45/abs6: Organe.
* @nicht-modelliert 20000205/p45/abs7: Auflösung eines Fonds.
* @nicht-modelliert 20000205/p45/abs8: Recht des Tiroler Landeswohnbaufonds samt Verwaltungskostenbeitrag; nicht Gegenstand dieses Pakets.
* @nicht-modelliert 20000205/p45/abs11: Verweisungen in anderen Gesetzen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 Abs 4, 25, 26, 33, 45 Abs 9 und 10 TWFG 1991 | `loeschungsAnspruch`, `nachlassHoechstens`, `beguenstigt_sperrt_fuenf_jahre`

namespace AustrianLawLean.TirWFG.Eigentum

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026)
open AustrianLawLean.TirWFG.Kuendigung (Recht fassung23)

/-- § 9 Abs 4: Halten Laufzeit (Monate), Zinssatz (Zehntelprozent, 60 = 6 v. H.) und Aussetzung (Monate ab Zuzählung) die Grenzen ein?
    @key 20000205/p9/abs4 -/
def kreditbedingungenZulaessig (laufzeitMonate zinsZehntelProzent aussetzungMonate : Nat) : Bool :=
  decide (240 ≤ laufzeitMonate) && decide (zinsZehntelProzent ≤ 60) && decide (aussetzungMonate ≤ 180)

/-- Die Übertragung einer Liegenschaft oder eines Baurechts durch den Eigentümer. -/
structure Uebertragung where
  /-- Veräußerungsverbot einverleibt (Abs 2). -/
  verbotEinverleibt : Bool
  /-- Rechtsgeschäft unter Lebenden (nicht Erbfall). -/
  unterLebenden : Bool
  /-- Abs 3 lit a: an den Ehegatten oder eingetragenen Partner, der österreichischer oder gleichgestellter Staatsbürger ist. -/
  anGleichgestelltenPartner : Bool
  /-- Abs 3 lit a: nur der Anteil am Mindestanteil. -/
  anteilAmMindestanteil : Bool
  /-- Abs 3 lit a: insgesamt an den Partner übertragener Teil der Einheit, als Bruch `zaehler / nenner`. -/
  insgesamtZaehler : Nat
  insgesamtNenner : Nat
  /-- Abs 3 lit b: Aufteilung bei Scheidung, Aufhebung oder Nichtigerklärung an den früheren Ehegatten oder Partner. -/
  aufteilungNachTrennung : Bool
  /-- Abs 3 lit b erfasst nur „eine Eigentumswohnung oder ein Eigenheim“. -/
  eigentumswohnungOderEigenheim : Bool
  /-- Abs 2: Erwerber ist begünstigte Person (§ 18). -/
  erwerberBeguenstigt : Wertung
  /-- Abs 2: Erwerber ist österreichischer Staatsbürger oder gleichgestellt (§ 17a). -/
  erwerberStaatsbuerger : Wertung
  /-- Abs 2: planmäßige Tilgung ist zu erwarten. -/
  tilgungErwartet : Wertung

/-- Ergebnis zur Zustimmung. -/
inductive Zustimmung where
  /-- Die Übertragung braucht keine Zustimmung nach § 25. Die Zuschüsse sind nach § 24 Abs 1 lit c trotzdem einzustellen und zurückzufordern, wenn
      ohne Zustimmung des Landes durch Rechtsgeschäft unter Lebenden übertragen wird (`Kuendigung.zuschussEinzustellen`), auch ohne Verbot. -/
  | nichtNoetig
  /-- Die Zustimmung ist zu erteilen. -/
  | zuErteilen
  /-- Zustimmung nötig, die Voraussetzungen sind nicht alle erfüllt: Der Text sagt nicht, ob sie zu verweigern ist. -/
  | nichtGeregelt
  /-- Offen: eine Wertung ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 25 Abs 3: Ausnahmen von der Zustimmung.
    @key 20000205/p25/abs3 -/
def ausgenommen (u : Uebertragung) : Bool :=
  (u.anGleichgestelltenPartner && (u.anteilAmMindestanteil || decide (2 * u.insgesamtZaehler ≤ u.insgesamtNenner))) ||
    (u.aufteilungNachTrennung && u.eigentumswohnungOderEigenheim)

/-- Ist der übertragene Teil der Einheit ein möglicher Bruch (Nenner über null, höchstens das Ganze)? -/
def anteilMoeglich (u : Uebertragung) : Bool :=
  decide (0 < u.insgesamtNenner) && decide (u.insgesamtZaehler ≤ u.insgesamtNenner)

/-- § 25 Abs 2 und 3: Zustimmung zur Übertragung. Die Regeln gelten nach § 45 Abs 9 auch für frühere Förderungen. `none` für Tage vor dem
    1. Jänner 2021 und für einen unmöglichen Anteil. `nichtNoetig` betrifft nur § 25; für die Zuschüsse gilt § 24 Abs 1 lit c (siehe dort).
    @key 20000205/p25/abs2 -/
def zustimmung (heute : Datum) (u : Uebertragung) : Option Zustimmung :=
  if Datum.lt heute fassung23 || !anteilMoeglich u then none
  else some <|
    if !(u.verbotEinverleibt && u.unterLebenden) || ausgenommen u then .nichtNoetig
    else
      match Wertung.und u.erwerberBeguenstigt (Wertung.und u.erwerberStaatsbuerger u.tilgungErwartet) with
      | .ja => .zuErteilen
      | .nein => .nichtGeregelt
      | .offen => .offen

/-- Die Lage für die Löschung des Veräußerungsverbotes. -/
structure Loeschung where
  /-- Tag der Einverleibung des Verbots. -/
  einverleibtAm : Datum
  /-- Förderungskredit zurückgezahlt. -/
  zurueckgezahlt : Bool
  /-- Es werden noch Zuschüsse geleistet. -/
  zuschuesseLaufen : Bool
  /-- Abs 5 Satz 2: Eigenheim in nicht verdichteter Bauweise, oder Wohnung mit Kredit höchstens in dessen Höhe. -/
  wieEigenheim : Bool
  /-- Tag der begünstigten Rückzahlung nach § 33, falls sie begünstigt war. -/
  beguenstigtZurueckgezahltAm : Option Datum

/-- § 33 Abs 2 Satz 2: Ist die Sperre nach begünstigter Rückzahlung abgelaufen?
    @key 20000205/p33/abs2/satz2 -/
def sperreAbgelaufen (heute : Datum) (l : Loeschung) : Bool :=
  match l.beguenstigtZurueckgezahltAm with
  | none => true
  | some r => Datum.lt (Datum.plusJahre r 5) heute

/-- § 25 Abs 5 ohne die Sperre des § 33 Abs 2: Muss das Land einwilligen? -/
def abs5 (heute : Datum) (l : Loeschung) : Wertung :=
  if !l.zurueckgezahlt then .nein
  else if Datum.lt (Datum.plusJahre l.einverleibtAm 8) heute && !l.zuschuesseLaufen then .ja
  else if l.wieEigenheim then (if l.zuschuesseLaufen then .offen else .ja)
  else .nein

/-- § 25 Abs 5 mit § 33 Abs 2: Hat der Eigentümer zum Tag `heute` Anspruch auf die Einwilligung zur Löschung? Bei früherer Förderung gilt Abs 5 nicht
    (§ 45 Abs 9), die Sperre des § 33 Abs 2 aber schon (§ 33 Abs 1 nennt die früheren Kredite): dann steht nur das `nein` fest, sonst `none`. Für
    Förderungen nach dem TWFG 1991 `none` vor dem 1. Jänner 2021.
    @key 20000205/p25/abs5 -/
def loeschungsAnspruch (recht : Recht) (heute : Datum) (l : Loeschung) : Option Wertung :=
  if recht = .frueher then
    if !Datum.lt heute Kuendigung.fassung24 && !sperreAbgelaufen heute l then some .nein else none
  else if Datum.lt heute fassung23 then none
  else some (if sperreAbgelaufen heute l then abs5 heute l else .nein)

/-- Was der Förderungswerber nach der Vollendung zu übermitteln hat. -/
inductive Unterlage where
  /-- Endabrechnung (Abs 1). -/
  | endabrechnung
  /-- Nachweis über den ordnungsgemäßen Bezug (Abs 2 Satz 1). -/
  | bezugsnachweis
  /-- Abschlussbericht (Abs 2 Satz 2). -/
  | abschlussbericht
  deriving DecidableEq, Repr

/-- Die Art des Vorhabens für § 26. -/
inductive Vorhaben where
  /-- Errichtung, Erwerb oder Vergrößerung von Eigenheimen und Wohnungen. -/
  | eigenheimOderWohnung
  /-- Errichtung, Erwerb oder Vergrößerung von Wohnhäusern und Wohnheimen. -/
  | wohnhaus
  /-- Vorhaben ohne Bau und ohne Erwerb (etwa Forschung). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 26 Abs 1 und 2: die Unterlage; `none`, wo offen ist, was „sonstige Vorhaben“ sind. Bei natürlichen Personen tritt bei Eigenheim und Wohnung
    der Bezugsnachweis an die Stelle der Endabrechnung. Lesart: Juristische Personen liefern auch dafür die Endabrechnung.
    @key 20000205/p26/abs2 -/
def unterlage (natuerlichePerson : Bool) : Vorhaben → Option Unterlage
  | .eigenheimOderWohnung => some (if natuerlichePerson then .bezugsnachweis else .endabrechnung)
  | .wohnhaus => none
  | .sonstiges => some .abschlussbericht

/-- § 26 Abs 1: Ende der Höchstfrist von 18 Monaten ab der Vollendung. Ob sich ein Ende am Wochenende verschiebt, ist offen. `none` bei Vollendung vor 2000.
    @key 20000205/p26/abs1 -/
def endabrechnungsEnde (k : Fristkalender) (vollendetAm : Datum) : Option Ende :=
  if Datum.lt vollendetAm ⟨2000, 1, 1⟩ then none
  else
    let tag := Datum.toTag (Datum.plusMonate vollendetAm 18)
    some (Ende.aus tag (Regel.zivilrecht.ende k tag).spaet)

/-- § 33 Abs 1: Obergrenze des Nachlasses in Cent. `none` unter zehn Jahren (dort nennt der Text keinen Höchstsatz) und vor dem 1. Juli 2012.
    @key 20000205/p33/abs1 -/
def nachlassHoechstens (zugesichertAm ansuchenAm : Datum) (aushaftendNichtFaelligCent beihilfeFuenfJahreCent : Nat) : Option Nat :=
  if Datum.lt ansuchenAm Kuendigung.fassung24 then none
  else if Datum.lt ansuchenAm (Datum.plusJahre zugesichertAm 10) then none
  else some (aushaftendNichtFaelligCent * 35 / 100 - beihilfeFuenfJahreCent)

/-- § 45 Abs 10: Ist ein früherer Nachlass bei der neuen Förderung zu berücksichtigen? Lesart: „nicht länger als zehn Jahre“ schließt den zehnten
    Jahrestag ein.
    @key 20000205/p45/abs10 -/
def nachlassZuBeruecksichtigen (nachlassGewaehrtAm ansuchenAm : Datum) (gemeinde : Bool) : Bool :=
  !gemeinde && Datum.le ansuchenAm (Datum.plusJahre nachlassGewaehrtAm 10)

/-! ## Beispiele und Sätze -/

theorem kredit_grenzen :
    kreditbedingungenZulaessig 240 60 180 = true ∧ kreditbedingungenZulaessig 239 60 0 = false ∧ kreditbedingungenZulaessig 240 61 0 = false ∧
    kreditbedingungenZulaessig 240 60 181 = false := by decide

/-- Muster: Verkauf an fremde Person, begünstigt, Staatsbürger, Tilgung erwartet. -/
def musterVerkauf : Uebertragung :=
  { verbotEinverleibt := true, unterLebenden := true, anGleichgestelltenPartner := false, anteilAmMindestanteil := false, insgesamtZaehler := 1, insgesamtNenner := 1,
    aufteilungNachTrennung := false, eigentumswohnungOderEigenheim := true,
    erwerberBeguenstigt := .ja, erwerberStaatsbuerger := .ja, tilgungErwartet := .ja }

def heute2026 : Datum := ⟨2026, 11, 2⟩

theorem tir_zustimmung_beispiele :
    zustimmung heute2026 musterVerkauf = some .zuErteilen ∧
    zustimmung heute2026 { musterVerkauf with tilgungErwartet := .nein } = some .nichtGeregelt ∧
    zustimmung heute2026 { musterVerkauf with erwerberBeguenstigt := .offen } = some .offen ∧
    zustimmung heute2026 { musterVerkauf with unterLebenden := false } = some .nichtNoetig ∧
    zustimmung heute2026 { musterVerkauf with verbotEinverleibt := false } = some .nichtNoetig ∧
    zustimmung heute2026 { musterVerkauf with aufteilungNachTrennung := true } = some .nichtNoetig ∧
    zustimmung ⟨2020, 12, 31⟩ musterVerkauf = none ∧
    zustimmung heute2026 { musterVerkauf with insgesamtZaehler := 0, insgesamtNenner := 0 } = none ∧
    zustimmung heute2026 { musterVerkauf with insgesamtZaehler := 3, insgesamtNenner := 2 } = none := by decide

/-- An den gleichgestellten Partner: insgesamt bis zur Hälfte oder der Anteil am Mindestanteil ohne Zustimmung, darüber nicht. -/
theorem partner_haelfte :
    zustimmung heute2026 { musterVerkauf with anGleichgestelltenPartner := true, insgesamtNenner := 2 } = some .nichtNoetig ∧
    zustimmung heute2026 { musterVerkauf with anGleichgestelltenPartner := true, insgesamtZaehler := 504, insgesamtNenner := 1000 } =
      some .zuErteilen ∧
    zustimmung heute2026 { musterVerkauf with anGleichgestelltenPartner := true, anteilAmMindestanteil := true } = some .nichtNoetig ∧
    zustimmung heute2026 { musterVerkauf with aufteilungNachTrennung := true, eigentumswohnungOderEigenheim := false } = some .zuErteilen := by decide

/-- Ausgenommene Übertragungen brauchen für jede Wertung keine Zustimmung. -/
theorem ausgenommen_braucht_keine (u : Uebertragung) (heute : Datum) (h : Datum.lt heute fassung23 = false) (hm : anteilMoeglich u = true)
    (ha : ausgenommen u = true) : zustimmung heute u = some .nichtNoetig := by
  simp [zustimmung, h, hm, ha]

example : zustimmung heute2026 { musterVerkauf with aufteilungNachTrennung := true, erwerberBeguenstigt := .nein } = some .nichtNoetig :=
  ausgenommen_braucht_keine _ _ (by decide) (by decide) (by decide)

/-- Muster: Verbot am 2. März 2018 einverleibt, zurückgezahlt, keine Zuschüsse, kein Eigenheim-Fall. -/
def musterLoeschung : Loeschung :=
  { einverleibtAm := ⟨2018, 3, 2⟩, zurueckgezahlt := true, zuschuesseLaufen := false, wieEigenheim := false, beguenstigtZurueckgezahltAm := none }

theorem tir_acht_jahre :
    loeschungsAnspruch .twfg1991 ⟨2026, 3, 2⟩ musterLoeschung = some .nein ∧
    loeschungsAnspruch .twfg1991 ⟨2026, 3, 3⟩ musterLoeschung = some .ja ∧
    loeschungsAnspruch .frueher heute2026 musterLoeschung = none ∧
    loeschungsAnspruch .frueher heute2026 { musterLoeschung with beguenstigtZurueckgezahltAm := some ⟨2025, 1, 1⟩ } = some .nein ∧
    loeschungsAnspruch .twfg1991 heute2026 { musterLoeschung with zurueckgezahlt := false } = some .nein ∧
    loeschungsAnspruch .twfg1991 heute2026 { musterLoeschung with zuschuesseLaufen := true } = some .nein := by decide

theorem loeschung_ohne_wartezeit :
    loeschungsAnspruch .twfg1991 ⟨2021, 3, 1⟩ { musterLoeschung with einverleibtAm := ⟨2021, 2, 1⟩, wieEigenheim := true } = some .ja ∧
    loeschungsAnspruch .twfg1991 ⟨2021, 3, 1⟩ { musterLoeschung with einverleibtAm := ⟨2021, 2, 1⟩ } = some .nein ∧
    loeschungsAnspruch .twfg1991 ⟨2021, 3, 1⟩
      { musterLoeschung with einverleibtAm := ⟨2021, 2, 1⟩, wieEigenheim := true, zuschuesseLaufen := true } = some .offen := by decide

/-- Nach begünstigter Rückzahlung am 2. November 2021 ist vor dem 3. November 2026 kein Anspruch, auch beim Eigenheim. -/
theorem beguenstigt_sperrt_fuenf_jahre :
    loeschungsAnspruch .twfg1991 heute2026
      { musterLoeschung with wieEigenheim := true, beguenstigtZurueckgezahltAm := some ⟨2021, 11, 2⟩ } = some .nein ∧
    loeschungsAnspruch .twfg1991 ⟨2026, 11, 3⟩
      { musterLoeschung with wieEigenheim := true, beguenstigtZurueckgezahltAm := some ⟨2021, 11, 2⟩ } = some .ja := by decide

/-- Ausgewiesen: Ist die Sperre nicht abgelaufen, gibt es für jede Lage keinen Anspruch. -/
theorem sperre_geht_vor (heute : Datum) (l : Loeschung) (h : Datum.lt heute fassung23 = false) (hs : sperreAbgelaufen heute l = false) :
    loeschungsAnspruch .twfg1991 heute l = some .nein := by
  simp [loeschungsAnspruch, h, hs]

example : loeschungsAnspruch .twfg1991 heute2026 { musterLoeschung with beguenstigtZurueckgezahltAm := some ⟨2025, 1, 1⟩ } = some .nein :=
  sperre_geht_vor _ _ (by decide) (by decide)

theorem unterlagen :
    unterlage true .eigenheimOderWohnung = some .bezugsnachweis ∧ unterlage false .eigenheimOderWohnung = some .endabrechnung ∧
    unterlage true .wohnhaus = none ∧ unterlage false .wohnhaus = none ∧
    unterlage true .sonstiges = some .abschlussbericht := by decide

/-- Vollendung am 15. Jänner 2025: 18 Monate enden am 15. Juli 2026; am 15. Juli noch rechtzeitig, am 16. nicht. -/
theorem endabrechnung_18_monate :
    (endabrechnungsEnde kalender2026 ⟨2025, 1, 15⟩).map (fun e => (e.rechtzeitig (Datum.toTag ⟨2026, 7, 15⟩),
      e.rechtzeitig (Datum.toTag ⟨2026, 7, 16⟩))) = some (.ja, .nein) ∧ endabrechnungsEnde kalender2026 ⟨1999, 12, 31⟩ = none := by decide

theorem tir_nachlass_beispiele :
    nachlassHoechstens ⟨2016, 5, 2⟩ ⟨2026, 5, 2⟩ 10000000 0 = some 3500000 ∧
    nachlassHoechstens ⟨2016, 5, 2⟩ ⟨2026, 5, 1⟩ 10000000 0 = none ∧
    nachlassHoechstens ⟨2016, 5, 2⟩ ⟨2026, 5, 2⟩ 10000000 500000 = some 3000000 := by decide

theorem nachlass_null :
    nachlassHoechstens ⟨2010, 1, 4⟩ heute2026 100000 40000 = some 0 := by decide

/-- Für alle Beträge: Der Nachlass übersteigt 35 v. H. des nicht fälligen Restes nie. -/
theorem nachlass_hoechstens_35 (z a : Datum) (r b n : Nat) (h : nachlassHoechstens z a r b = some n) : n ≤ r * 35 / 100 := by
  unfold nachlassHoechstens at h
  split at h
  · cases h
  · split at h
    · cases h
    · simp only [Option.some.injEq] at h
      omega

example : (3000000 : Nat) ≤ 10000000 * 35 / 100 :=
  nachlass_hoechstens_35 ⟨2016, 5, 2⟩ ⟨2026, 5, 2⟩ 10000000 500000 3000000 (by decide)

theorem frueherer_nachlass :
    nachlassZuBeruecksichtigen ⟨2016, 11, 2⟩ heute2026 false = true ∧
    nachlassZuBeruecksichtigen ⟨2016, 11, 1⟩ heute2026 false = false ∧
    nachlassZuBeruecksichtigen ⟨2020, 1, 1⟩ heute2026 true = false := by decide

end AustrianLawLean.TirWFG.Eigentum
