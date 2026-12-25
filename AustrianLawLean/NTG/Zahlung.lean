import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NTG.Tarif

/-!
# Notariatstarifgesetz (NTG): Ersatz, Zahlungspflicht, Schreib- und Wegkosten (§§ 10, 12, 13, 14, 29 bis 34)

Fassung: RIS, Gesamte Rechtsvorschrift für Notariatstarifgesetz (Gesetzesnummer 10002267), Fassung vom
25. Dezember 2026, CC BY 4.0. Dokumentnummern: § 10 `NOR12029176`; § 12 `NOR12029178`; § 13 `NOR12029179`; § 14
`NOR12029180`; § 29 `NOR40022039`; § 30 `NOR12029196`; § 31 `NOR12029197`; § 32 `NOR40022040`; § 33 `NOR12029199`;
§ 34 `NOR12029200`.

Zitate:
* **§ 10 NTG:** „Die Gerichtsgebühren, die Stempel- und Rechtsgebühren, die Postgebühren, die angemessenen Kosten
  notwendiger Ermittlungen, die auf Ersuchen des Notars vorgenommen werden, die Entfernungsgebühren und sonstige
  Barauslagen sowie die Umsatzsteuer sind gesondert zu ersetzen.“
* **§ 12 NTG:** „Mehrere Zahlungspflichtige haften zur ungeteilten Hand.“
* **§ 13 Abs 1 NTG:** „Der Notar kann die Zahlung der Gebühr unmittelbar nach beendeter Tätigkeit verlangen.“
* **§ 14 Abs 2 NTG:** „Ist der Substitut für einen suspendierten Notar bestellt, so darf dieser an den vom Substituten
  nach Abs. 1 erster Satz eingehobenen Gebühren keinen Anteil nehmen. Eine hierüber getroffene Vereinbarung ist
  rechtsunwirksam.“
* **§ 29 NTG:** „Für die Bestätigung der Übereinstimmung von Abschriften oder Ablichtungen beträgt die Gebühr für
  jede Seite der Abschrift oder Ablichtung 1,50 Euro“ (seit 1. Mai 2023 2,40 Euro) „bei Ziffernausweisen und
  fremdsprachigen Texten das Doppelte. Eine angefangene Seite wird für voll gerechnet.“
* **§ 31 Abs 1 Z 1 NTG:** „für den Hin- und Rückweg je das Doppelte des jeweiligen Straßenbahntarifs“
* **§ 33 Abs 1 NTG:** „Für Protesturschriften und für Empfangsbestätigungen ist eine Schreibgebühr nicht zu
  entrichten.“

## Geltungsbeginn

Die Beträge der §§ 29, 30 Abs 2 Z 3 und 32 gelten für Tätigkeiten ab dem 1. Mai 2023 (BGBl. II Nr. 132/2023 § 2);
davor `none`. Die §§ 10, 12 bis 14, 30, 31, 33 und 34 stehen seit 1. Jänner 1974 unverändert (§ 36 NTG).

## Lesarten

* **§ 11 und § 16 Abs 1:** Der Ersatzanspruch nach § 10 wird als Ganzes auf volle 10 Cent aufgerundet, die
  Fahrtkosten und die Entfernungsgebühr je für sich.
* **Seiten:** Eingabe als angefangene Seiten; die Frage, was eine Seite ist, beantwortet der Aufrufer.
* **§ 30 Abs 3:** „mindestens drei Stunden“: 180 Minuten zählen. Die Höhe der Verpflegungs- und
  Übernachtungskosten ist „ortsüblich“, also Eingabe.
* **§ 30 Abs 2 Z 2:** Der Kraftwagen gebührt, wenn kein Massenbeförderungsmittel „überhaupt oder ohne bedeutenden
  Zeitverlust“ benützt werden kann; „bedeutend“ ist eine Wertung.
* **§ 31:** „für den Hin- und Rückweg je“: je Weg das Zweifache (Vierfache, Achtfache), zusammen das Doppelte davon.
* **§ 33 Abs 2:** „auch in den Fällen des Abs. 1“: auf Verlangen der Partei hergestellte Abschriften kosten immer.

## Rechtsprechung

Abfrage: Oberster Gerichtshof, Rechtssätze mit der Norm „NTG“ (27 Treffer, alle gelesen, 25. Dezember 2026).

* **RS0111364** (2 Ob 166/97v, 6 Ob 88/23v, ECLI:AT:OGH0002:1998:RS0111364): »Unter dem Begriff "Teilnehmer" im Sinn des § 12 NTG werden alle jene Personen verstanden, die dem Notar ausdrücklich einen Auftrag erteilt haben«, darüber hinaus jene, aus deren
  Verhalten nach § 863 ABGB ein eigener Auftrag abzuleiten ist.
* **RS0038203** (7 Ob 679/76 u. a., ECLI:AT:OGH0002:1976:RS0038203): »§ 12 NTG fingiert die Erteilung eines Auftrages auf die Teilnehmer des mit ihrem Einverständnis notariell errichteten, beurkundeten oder beglaubigten Geschäftes.«
* **RS0071102** (4 Ob 599/74 u. a., ECLI:AT:OGH0002:1974:RS0071102): Es kommt nicht darauf an, dass ein Geschäft zustande
  kommt. Zur ungeteilten Hand haften die am Geschäft beteiligten Personen:
  RS0071102: »das sind alle an der vom Notar verrichteten Tätigkeit teilnehmenden und daran interessierten Personen«.
  RS0071102: »Diese Haftung tritt nur dann nicht ein, wenn mit dem Notar eine von der Regelung des § 175 NO abweichende Vereinbarung ("besondere Verabredung") getroffen wird.«
* **OGH 28. 6. 2023, 6 Ob 88/23v** (Volltext gelesen, ECLI:AT:OGH0002:2023:0060OB00088.23V.0628.000): Gesellschafter, die
  an der Generalversammlung teilgenommen, für die Kapitalerhöhungen gestimmt und unterschrieben, den Notar aber nicht
  unabhängig vom Auftrag der GmbH selbst beauftragt hatten, sind keine Teilnehmer und haften nicht (Rn 19, tragend).
  Anders nur für die eigene Übernahmserklärung: Insoweit durfte der Notar einen eigenen Auftrag annehmen (Rn 20).
* **RS0070813** (3 Ob 530/81, ECLI:AT:OGH0002:1981:RS0070813): »§ 12 NTG berührt das Recht der Zahlungspflichtigen, im Verhältnis zueinander eine Vereinbarung über die Entrichtung der Gebühren zu treffen, nicht.«
* **RS0070820** (6 Ob 636/88, ECLI:AT:OGH0002:1988:RS0070820): Der Notar darf eine Urkunde zurückbehalten, wenn die für ihre
  Verfassung oder Erwirkung aufgelaufenen Gebühren nicht bezahlt sind, nicht aber wegen Gebühren anderer Tätigkeiten.
* **RS0070764** (2 Ob 504/76, ECLI:AT:OGH0002:1976:RS0070764): Für die Verfassung des detaillierten Kostenverzeichnisses gebührt kein
  Honorar.

## Spannungen

### Haftet ein Teilnehmer, der nur einverstanden war?
**Art:** Einschränkung

**Wortlaut:** § 12 Satz 1 NTG nennt neben den Auftraggebern die „Teilnehmer des mit ihrem Einverständnis notariell
errichteten, beurkundeten oder beglaubigten Geschäftes“ (`NOR12029178`).

**Rechtsprechung:** OGH RS0111364 (2 Ob 166/97v, 6 Ob 88/23v): »Unter dem Begriff "Teilnehmer" im Sinn des § 12 NTG werden alle jene Personen verstanden, die dem Notar ausdrücklich einen Auftrag erteilt haben«, dazu schlüssige Auftraggeber.
Zuletzt 6 Ob 88/23v vom 28. 6. 2023 (Rn 19): Gesellschafter ohne eigenen Auftrag sind keine Teilnehmer und haften nicht.
RS0038203 (7 Ob 679/76 u. a.) spricht dagegen von einem fingierten Auftrag der Teilnehmer, und RS0071102 (4 Ob 599/74 u. a.)
lässt alle teilnehmenden und interessierten Personen haften.

**Modell:** *Lesart nach der jüngsten Entscheidung:* Ohne eigenen Auftrag (ausdrücklich oder schlüssig) haftet ein
einverstandener Teilnehmer nicht (`teilnehmer_ohne_auftrag_nein`); der Wortlaut allein ergäbe das Gegenteil
(`zahlungspflichtigNachWortlaut`).

## Nicht modelliert

* § 15 (Verzeichnis), § 16 Abs 2 (Vorschuss) und § 17 (gütliche Vermittlung): Ordnungs- und Verfahrensvorschriften
  ohne eigene Rechnung. § 16 Abs 1 („Die §§ 8, 9, 11 bis 15 und 17 gelten sinngemäß für den Ersatzanspruch nach § 10“,
  `NOR12029182`) ist nur mit der Aufrundung nach § 11 umgesetzt.
* § 14 Abs 1 Satz 2 (Empfang noch offener Gebühren für den substituierten Notar) und Abs 3 (sinngemäße Geltung nach dem
  Ende der Substitution): Befugnisse ohne eigene Rechnung.
* §§ 35 bis 37 (Verordnungsermächtigung, Übergang, Vollziehung); § 35 zweiter Satz (Aufrundung) steckt in
  `Sondertarife.zuschlag_2023_stimmt`.
* § 31 außerhalb Wiens (es gilt § 30).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 12, 13, 14, 29 bis 34 NTG (Barauslagen, Zahlungspflicht, Zurückbehaltung, Schreib- und Abschriftengebühr, Fahrtkosten, Entfernungsgebühr Wien) | `teilnehmer_ohne_auftrag_nein`, `zurueckbehaltung_nur_eigene`, `entfernung_wien_nichtangrenzend`

namespace AustrianLawLean.NTG.Zahlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.NTG.Tarif

/-! ## § 10: gesondert zu ersetzen -/

/-- § 10: die Posten, die neben der Gebühr zu ersetzen sind (in Cent). -/
structure Auslagen where
  gerichtsgebuehren : Nat
  stempelUndRechtsgebuehren : Nat
  postgebuehren : Nat
  ermittlungskosten : Nat
  entfernungsgebuehren : Nat
  sonstigeBarauslagen : Nat
  umsatzsteuer : Nat

/-- § 10 und die Gebühr: der Gesamtbetrag der Rechnung. -/
def gesamtbetrag (gebuehr : Nat) (a : Auslagen) : Nat :=
  gebuehr + aufrunden10 (a.gerichtsgebuehren + a.stempelUndRechtsgebuehren + a.postgebuehren + a.ermittlungskosten +
    a.entfernungsgebuehren + a.sonstigeBarauslagen + a.umsatzsteuer)

/-! ## § 12: Zahlungspflicht -/

/-- Eine Person im Verhältnis zur Tätigkeit des Notars. -/
structure Person where
  /-- Hat dem Notar die Tätigkeit ausdrücklich aufgetragen. -/
  ausdruecklichBeauftragt : Bool
  /-- Aus dem Verhalten folgt nach § 863 ABGB ein eigener Auftrag (RS0111364). Frage des Einzelfalls mit strengem
  Maßstab; bei der eigenen Übernahmserklärung eines Gesellschafters nach 6 Ob 88/23v Rn 20 `ja`. -/
  schluessigBeauftragt : Wertung
  /-- Teilnehmer des notariell errichteten, beurkundeten oder beglaubigten Geschäfts. -/
  teilnehmer : Bool
  /-- Das Geschäft wurde mit ihrem Einverständnis errichtet. -/
  einverstaendnis : Bool
  /-- Eine „besondere Verabredung“ mit dem Notar nimmt diese Person von der Haftung aus (RS0071102, *Lesart*). -/
  besondereVerabredungBefreit : Bool

/-- § 12 Satz 1 nach dem Wortlaut allein: Auftraggeber (auch schlüssig) oder einverstandener Teilnehmer. -/
def zahlungspflichtigNachWortlaut (p : Person) : Wertung :=
  Wertung.oder (Wertung.ofBool (p.ausdruecklichBeauftragt || (p.teilnehmer && p.einverstaendnis))) p.schluessigBeauftragt

/-- § 12 Satz 1 nach der jüngsten Entscheidung, 6 Ob 88/23v (*Lesart*; dazu RS0111364, für die Verabredung RS0071102): Pflichtig ist, wer
ausdrücklich oder durch sein Verhalten selbst beauftragt hat; die bloße Teilnahme mit Einverständnis genügt nicht. Eine
befreiende „besondere Verabredung“ mit dem Notar schließt die Haftung aus. -/
def zahlungspflichtig (p : Person) : Wertung :=
  if p.besondereVerabredungBefreit then .nein
  else Wertung.oder (Wertung.ofBool p.ausdruecklichBeauftragt) p.schluessigBeauftragt

/-- § 12 Satz 2: Mehrere Zahlungspflichtige haften zur ungeteilten Hand: Der Notar kann von jedem Pflichtigen die
ganze Gebühr verlangen; ist die Pflicht offen, ist der Betrag offen (`none`). -/
def vonPersonVerlangbar (gebuehr : Nat) (p : Person) : Option Nat :=
  match zahlungspflichtig p with
  | .ja => some gebuehr
  | .nein => some 0
  | .offen => none

/-! ## § 13: Fälligkeit und Zurückbehaltung -/

/-- § 13 Abs 1: Nach beendeter Tätigkeit kann der Notar die Zahlung verlangen; über die Zeit davor sagt der Satz
nichts (`offen`; ein Vorschuss ist § 16). -/
def faellig (taetigkeitBeendet : Bool) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if taetigkeitBeendet then .ja else .offen

/-- § 13 Abs 2 mit RS0070820: Die Urkunde darf zurückbehalten werden, wenn die für diese Urkunde aufgelaufenen
Gebühren offen sind; andere offene Gebühren zählen nicht. -/
def darfZurueckbehalten (offenFuerDieseUrkunde _offenSonst : Nat) : Bool :=
  decide (0 < offenFuerDieseUrkunde)

/-! ## § 14: Substitution -/

/-- § 14 Abs 1: Der Substitut kann die Gebühren für die eigene Tätigkeit (und die Ausfertigungen aus den Akten)
einheben. Abs 2: Ein suspendierter Notar hat daran keinen Anteil, auch nicht durch Vereinbarung. -/
def anteilDesSuspendierten (vereinbarterAnteil : Nat) (suspendiert : Bool) : Nat :=
  if suspendiert then 0 else vereinbarterAnteil

/-! ## §§ 29, 32 bis 34: Abschriften- und Schreibgebühren -/

/-- Seitengebühr 2,40 Euro (1,50 Euro, seit 1. Mai 2023); bei Ziffernausweisen und fremdsprachigen Texten doppelt. -/
def seitenbetrag (seiten : Nat) (doppelt : Bool) : Nat := seiten * (if doppelt then 480 else 240)

/-- § 29 und § 32 am Tag der Tätigkeit; `none` vor dem 1. Mai 2023. -/
def seitengebuehr (stichtag : Datum) (seiten : Nat) (doppelt : Bool) : Option Nat :=
  if geltend stichtag then some (seitenbetrag seiten doppelt) else none

/-- Die Arten von Schriftstücken des § 33. -/
inductive Schriftstueck where
  | protesturschrift
  | empfangsbestaetigung
  | sonstiges
  deriving DecidableEq, Repr

/-- § 32 und § 33: Schreibgebühr. Keine für Protesturschriften und Empfangsbestätigungen, außer es sind auf Verlangen
der Partei hergestellte Abschriften. -/
def schreibgebuehr (stichtag : Datum) (s : Schriftstueck) (abschriftAufVerlangen doppelt : Bool) (seiten : Nat) :
    Option Nat :=
  if !abschriftAufVerlangen && s != .sonstiges then (seitengebuehr stichtag 0 false)
  else seitengebuehr stichtag seiten doppelt

/-- § 34: Für Ausfertigungen und für die Parteien erteilte Beurkundungen nach den §§ 83, 87 und 88 Notariatsordnung
ist neben der Schreibgebühr die Gebühr nach § 29 zu entrichten. -/
def ausfertigungGebuehr (stichtag : Datum) (seiten : Nat) (doppelt : Bool) : Option Nat :=
  if geltend stichtag then some (seitenbetrag seiten doppelt + seitenbetrag seiten doppelt) else none

/-! ## §§ 30, 31: Entfernungsgebühren -/

/-- § 30 Abs 2 und 3: Entfernung außerhalb Wiens. -/
structure Weg where
  /-- Gibt es ein Massenbeförderungsmittel, und geht seine Benützung ohne bedeutenden Zeitverlust? -/
  massenmittelTauglich : Wertung
  /-- Besteht irgendeine Fahrtmöglichkeit? -/
  fahrtmoeglich : Bool
  /-- Fahrpreis des Massenbeförderungsmittels in der zustehenden Klasse (Cent). -/
  fahrpreis : Nat
  /-- Vergütung für einen Kraftwagen (Cent). -/
  kraftwagen : Nat
  /-- Zeit auf dem Fußweg (Minuten). -/
  fussminuten : Nat

/-- § 30 Abs 2 Z 1 bis 3: Fahrtkosten; ist die Tauglichkeit des Massenmittels offen, bleibt das Ergebnis offen
(`none`). Ohne Fahrtmöglichkeit die eineinhalbfache Zeitgebühr. -/
def fahrtkosten (stichtag : Datum) (w : Weg) : Option Nat :=
  if !geltend stichtag then none
  else if !w.fahrtmoeglich then some (aufrunden10 ((zeitgebuehrBetrag w.fussminuten * 3 + 1) / 2))
  else match w.massenmittelTauglich with
    | .ja => some (aufrunden10 w.fahrpreis)
    | .nein => some (aufrunden10 w.kraftwagen)
    | .offen => none

/-- § 30 Abs 3: Verpflegskosten je Tag nur bei mindestens drei Stunden Abwesenheit (in Minuten). -/
def verpflegung (abwesenheitMinuten kosten : Nat) : Nat := if 180 ≤ abwesenheitMinuten then kosten else 0

/-- § 30 Abs 4: Übernachtungskosten nur, wenn eine auswärtige Nächtigung notwendig ist. -/
def naechtigung (notwendig : Bool) (naechte kostenJeNacht : Nat) : Nat := if notwendig then naechte * kostenJeNacht else 0

/-- § 31 Abs 1: Lage des Tätigkeitsorts zum Bezirk der Kanzlei in Wien. -/
inductive WienerLage where
  | gleicherBezirk
  | angrenzenderBezirk
  | entfernterBezirk
  deriving DecidableEq, Repr

def WienerLage.faktor : WienerLage → Nat
  | .gleicherBezirk => 2
  | .angrenzenderBezirk => 4
  | .entfernterBezirk => 8

/-- § 31 Abs 1: Entfernungsgebühr in Wien für Hin- und Rückweg, je Weg das Zwei-, Vier- oder Achtfache des
Straßenbahntarifs; Abs 2: ist wegen Dringlichkeit ein Kraftwagen geboten, zählt dessen Aufwand. -/
def entfernungWien (l : WienerLage) (tarif : Nat) (kraftwagenGeboten : Bool) (aufwand : Nat) : Nat :=
  aufrunden10 (if kraftwagenGeboten then aufwand else 2 * (l.faktor * tarif))

/-! ## Beispiele -/

/-- § 10: Summe. -/
example : gesamtbetrag 17430 ⟨100, 200, 30, 0, 40, 0, 3486⟩ = 21290 := by decide

/-- § 12: ausdrücklicher und schlüssiger Auftrag, offene Schlüssigkeit, bloße Teilnahme, besondere Verabredung. -/
example : zahlungspflichtig ⟨true, .nein, false, false, false⟩ = .ja ∧ zahlungspflichtig ⟨false, .ja, false, false, false⟩ = .ja ∧
    zahlungspflichtig ⟨false, .offen, true, true, false⟩ = .offen ∧ zahlungspflichtig ⟨false, .nein, true, true, false⟩ = .nein ∧
    zahlungspflichtig ⟨true, .ja, true, true, true⟩ = .nein ∧
    zahlungspflichtigNachWortlaut ⟨false, .nein, true, false, false⟩ = .nein ∧
    vonPersonVerlangbar 5000 ⟨true, .nein, false, false, false⟩ = some 5000 ∧
    vonPersonVerlangbar 5000 ⟨false, .nein, false, false, false⟩ = some 0 ∧
    vonPersonVerlangbar 5000 ⟨false, .offen, false, false, false⟩ = none := by decide

/-- § 13 und § 14. -/
example : faellig true = .ja ∧ faellig false = .offen ∧ anteilDesSuspendierten 3000 true = 0 ∧
    anteilDesSuspendierten 3000 false = 3000 := by decide

/-- § 33: Empfangsbestätigung frei, Abschrift auf Verlangen nicht. -/
example : schreibgebuehr ⟨2024, 1, 1⟩ .empfangsbestaetigung false false 3 = some 0 ∧
    schreibgebuehr ⟨2024, 1, 1⟩ .empfangsbestaetigung true false 3 = some 720 ∧
    schreibgebuehr ⟨2024, 1, 1⟩ .protesturschrift false true 1 = some 0 ∧
    schreibgebuehr ⟨2024, 1, 1⟩ .sonstiges false true 2 = some 960 ∧
    ausfertigungGebuehr ⟨2024, 1, 1⟩ 2 false = some 960 ∧ seitengebuehr ⟨2023, 4, 30⟩ 1 false = none := by decide

/-- § 30: Massenmittel, Kraftwagen, offen, Fußweg 31 Minuten (zwei halbe Stunden, mal 1,5); Verpflegung ab 180
Minuten. -/
example : fahrtkosten ⟨2024, 1, 1⟩ ⟨.ja, true, 500, 900, 0⟩ = some 500 ∧
    fahrtkosten ⟨2024, 1, 1⟩ ⟨.nein, true, 500, 900, 0⟩ = some 900 ∧
    fahrtkosten ⟨2024, 1, 1⟩ ⟨.offen, true, 500, 900, 0⟩ = none ∧
    fahrtkosten ⟨2024, 1, 1⟩ ⟨.ja, false, 500, 900, 31⟩ = some 3870 ∧
    fahrtkosten ⟨2024, 1, 1⟩ ⟨.ja, false, 500, 900, 10⟩ = some 1940 ∧
    verpflegung 180 1500 = 1500 ∧ verpflegung 179 1500 = 0 ∧ naechtigung true 2 8000 = 16000 ∧
    naechtigung false 2 8000 = 0 := by decide

/-! ## Sätze -/

/-- § 12 Satz 2: Wer den Auftrag ausdrücklich erteilt hat und keine befreiende Verabredung hat, schuldet die ganze
Gebühr, auch wenn andere mithaften. -/
theorem auftraggeber_haftet_ganz (g : Nat) (p : Person) (h : p.ausdruecklichBeauftragt = true)
    (hv : p.besondereVerabredungBefreit = false) : vonPersonVerlangbar g p = some g := by
  have : zahlungspflichtig p = .ja := by
    simp only [zahlungspflichtig, h, hv]
    cases p.schluessigBeauftragt <;> rfl
  simp [vonPersonVerlangbar, this]

example : vonPersonVerlangbar 17430 ⟨true, .nein, true, true, false⟩ = some 17430 := by decide

/-- Der einverstandene Teilnehmer ohne eigenen Auftrag: nach der Rechtsprechung (Lesart) haftet er nicht, nach dem
Wortlaut allein schon. -/
theorem teilnehmer_ohne_auftrag_nein (g : Nat) :
    vonPersonVerlangbar g ⟨false, .nein, true, true, false⟩ = some 0 ∧
    zahlungspflichtigNachWortlaut ⟨false, .nein, true, true, false⟩ = .ja := ⟨rfl, rfl⟩

/-- RS0070820: Offene Gebühren für andere Tätigkeiten ändern nichts am Zurückbehaltungsrecht an dieser Urkunde. -/
theorem zurueckbehaltung_nur_eigene (d a b : Nat) : darfZurueckbehalten d a = darfZurueckbehalten d b := rfl

example : darfZurueckbehalten 0 100000 = false ∧ darfZurueckbehalten 100 0 = true := by decide

/-- § 31 Abs 1 Z 3: Bei einem Tarif in vollen 10 Cent kostet der Weg in den nicht angrenzenden Bezirk hin und zurück
das Vierfache dessen im eigenen Bezirk (sonst kann § 11 um einige Cent abweichen). -/
theorem entfernung_wien_nichtangrenzend (k a : Nat) :
    entfernungWien .entfernterBezirk (10 * k) false a = 4 * entfernungWien .gleicherBezirk (10 * k) false a := by
  simp only [entfernungWien, WienerLage.faktor, aufrunden10, Bool.false_eq_true, ite_false]
  omega

example : entfernungWien .gleicherBezirk 240 false 0 = 960 ∧ entfernungWien .angrenzenderBezirk 240 false 0 = 1920 ∧
    entfernungWien .entfernterBezirk 240 false 0 = 3840 ∧ entfernungWien .entfernterBezirk 240 true 1500 = 1500 := by
  decide

end AustrianLawLean.NTG.Zahlung
