import AustrianLawLean.OeZG.Offenhaltezeiten
import AustrianLawLean.Grundlagen.Wertung

/-!
# Samstag im Geschäft, Aushang, Aufzeichnungen, Schiffe, Behörden (§§ 22f, 24 bis 26 ARG)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, Arbeitsruhegesetz (ARG, Gesetzesnummer `10008541`): § 22f (`NOR40081029`),
§ 24 (`NOR40193303`), § 25 (`NOR40196097`), § 25a (`NOR40051229`), § 26 (`NOR40243261`).

Zitate:
* **§ 22f ARG:**
  * § 22f Abs 1 Satz 1: „Arbeitnehmer in Verkaufsstellen gemäß § 1 des Öffnungszeitengesetzes 2003 dürfen an Samstagen nach 13 Uhr beschäftigt werden, soweit die jeweils geltenden Öffnungszeitenvorschriften das Offenhalten dieser Verkaufsstellen zulassen.“
  * § 22f Abs 1 Satz 2: „Mit Arbeiten gemäß § 3 Abs. 2 dürfen Arbeitnehmer höchstens eine weitere Stunde beschäftigt werden.“
  * § 22f Abs 2: „Arbeitnehmer in Betriebseinrichtungen von Dienstleistungsbetrieben, die mit Betriebseinrichtungen gemäß § 1 Öffnungszeitengesetz 2003 vergleichbar sind, dürfen an Samstagen bis 18 Uhr, mit Arbeiten gemäß § 3 Abs. 2 bis 19 Uhr beschäftigt werden, soweit nicht durch Verordnung nach §§ 12 oder 13 oder Kollektivvertrag nach § 12a weiter gehende Ausnahmen zugelassen sind.“
  * § 22f Abs 3: „Der Kollektivvertrag kann Sonderbestimmungen für die Beschäftigung von Arbeitnehmern nach Abs. 1 und 2 festsetzen.“
  * § 22f Abs 4: „Abs. 1 und 3 gelten auch für Tätigkeiten gemäß § 9 des Öffnungszeitengesetzes 2003.“
* **§ 24 ARG:**
  * § 24: „Der Arbeitgeber hat an einer für die Arbeitnehmer des Betriebes leicht zugänglichen Stelle einen Aushang über den Beginn und das Ende der wöchentlichen Ruhezeit gut sichtbar anzubringen oder den Arbeitnehmern mittels eines sonstigen Datenträgers samt Ablesevorrichtung, durch geeignete elektronische Datenverarbeitung oder durch geeignete Telekommunikationsmittel zugänglich zu machen.“
* **§ 25 ARG:**
  * § 25 Abs 1 Satz 1: „Der Arbeitgeber hat zur Überwachung der Einhaltung der Ruhezeiten Aufzeichnungen über Ort, Dauer und Art der Beschäftigung aller während der Wochenend-, Wochen-, Ersatz- oder Feiertagsruhe beschäftigten Arbeitnehmer sowie über die gemäß § 6 gewährte Ersatzruhe zu führen.“
  * § 25 Abs 1 Satz 2: „Bei schriftlich festgehaltener fixer Arbeitszeiteinteilung ist § 26 Abs. 5a des Arbeitszeitgesetzes anzuwenden.“
  * § 25 Abs 2: „Der Arbeitgeber hat der Arbeitsinspektion und ihren Organen die erforderlichen Auskünfte zu erteilen und auf Verlangen die gemäß Abs. 1 zu führenden Aufzeichnungen zur Einsicht vorzulegen.“
* **§ 25a ARG:**
  * § 25a Abs 1 Satz 1: „Dienstpläne und Arbeitszeitaufzeichnungen im Sinne der §§ 24 und 25 sind für die an Bord beschäftigten Arbeitnehmer an Bord der Schiffe im Sinne des Schifffahrtsgesetzes und des Seeschifffahrtsgesetzes anzubringen bzw. zu führen.“
  * § 25a Abs 1 Satz 2: „Dies gilt jedoch nicht für Fahrzeuge, die nur dem Remork im Sinne des § 2 Z 30 Schifffahrtsgesetz in Häfen dienen.“
  * § 25a Abs 2 Satz 1: „An Bord von Schiffen, die unter das Seeschifffahrtsgesetz fallen, sind die Unterlagen gemäß Abs. 1 überdies in den Arbeitssprachen und in Englisch anzubringen bzw. zu führen und haben den Standardmustern der Anhänge I und II der Richtlinie 1999/95/EG zu entsprechen.“
  * § 25a Abs 2 Satz 2: „Eine schriftlich vom Arbeitgeber und vom Arbeitnehmer bestätigte Kopie der Arbeitszeitaufzeichnung ist dem Arbeitnehmer auszuhändigen.“
* **§ 26 ARG:**
  * § 26 Abs 1: „Die nach diesem Bundesgesetz den Arbeitsinspektoraten zustehenden Aufgaben und Befugnisse sind in den vom Wirkungsbereich der Arbeitsinspektion ausgenommenen Betrieben von den zur Wahrung des Arbeitnehmerschutzes sonst berufenen Behörden wahrzunehmen.“
  * § 26 Abs 2: „Die den Arbeitsinspektoraten nach diesem Bundesgesetz zustehenden Aufgaben und Befugnisse, die sich über den Wirkungsbereich eines Arbeitsinspektorates hinaus erstrecken, sind von der Bundesministerin bzw. vom Bundesminister für Arbeit wahrzunehmen.“
  * § 26 Abs 3: „Anzeigen gemäß § 11 Abs. 2 und 4 sind von Stempel- und Rechtsgebühren des Bundes befreit.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 3 Abs 2 ARG (unbedingt notwendige Abschluss-, Reinigungs-,
Instandhaltungs- oder Instandsetzungsarbeiten) steht in `ARG.Wochenruhe`, die Öffnungszeiten in `OeZG.Offenhaltezeiten`. Nach § 1 Abs 2 Z 6
lit c gilt das ARG nicht für Arbeitnehmer, für die das Kinder- und Jugendlichen-Beschäftigungsgesetz 1987 gilt.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. Justiz, Norm ‚ARG §22f‘, ‚§24‘, ‚§25‘, ‚§25a‘, ‚§26‘: je 0 Treffer; Volltext ‚§ 22f Arbeitsruhegesetz‘
(Justiz, Entscheidungstexte): 1 Treffer, 9 ObA 25/14p (ausgewertet, siehe unten). VwGH, Norm ‚ARG §22f‘: 0 Treffer; ‚ARG §22‘:
7 Treffer, davon die vier folgenden zum Samstag; ‚§24‘: 2, ‚§25‘: 1. VwGH zu §§ 25a und 26 und VfGH nicht abgefragt.

* OGH 29. April 2014, 9 ObA 25/14p, `ECLI:AT:OGH0002:2014:009OBA00025.14P.0429.000`: Nach dem damals anzuwendenden Kollektivvertrag für
  Handelsangestellte hatte für Verkaufsstellen mit mehr als einem offenen Samstagnachmittag im Monat (mit Ausnahmen) nach Arbeit am Samstag
  nach 13 Uhr der folgende Samstag arbeitsfrei zu bleiben. Wird trotzdem gearbeitet, gebührt daraus keine ‚Ruhetagsentschädigung‘; die Arbeit
  selbst war bezahlt. Über Zuschläge wurde nicht entschieden. Die frühere gesetzliche Freistellung ist durch BGBl I 2003/48 entfallen (nicht
  wörtlich zitiert).

* VwGH 13. Dezember 2018, Ro 2016/11/0013, `ECLI:AT:VWGH:2018:RO2016110013.J01`: »Von einer Festlegung von Verwaltungsstrafbestimmungen durch die Kollektivvertragsparteien kann daher keine Rede sein.«
* VwGH 13. Dezember 2018, Ro 2016/11/0013, `ECLI:AT:VWGH:2018:RO2016110013.J03`: »Daraus folgt, dass ein Arbeitgeber nur dann der Auffassung sein kann, er halte § 22f ARG 1984 ein, wenn er sowohl das in den Abs. 1 und 2 umschriebene "Samstagregime" als auch die kollektivvertraglich vereinbarten Sonderbestimmungen hiezu einhält.«
  Kollektivverträge können nach diesem Rechtssatz nur einschränken.
* VwGH 13. Dezember 2018, Ro 2016/11/0013, `ECLI:AT:VWGH:2018:RO2016110013.J04`: »Angesichts dieser Rechtssetzungstechnik kann es keinem Zweifel unterliegen, dass jegliche Nichteinhaltung von Pflichten des Arbeitgebers, die in § 22f ARG 1984 ihre Grundlage hat, erfasst ist.«
* VwGH 13. Dezember 2018, Ro 2016/11/0013, `ECLI:AT:VWGH:2018:RO2016110013.J05`: Strafbar ist auch, wer eine kollektivvertragliche Sonderbestimmung zum Samstag nicht einhält (nicht wörtlich
  zitiert).
* VwGH 16. Mai 1997, 97/11/0028, `ECLI:AT:VWGH:1997:1997110028.X01` (zum Aushang im Arbeitnehmerschutz): Ein Aushang an leicht zugänglicher Stelle wird auch von
  Arbeitnehmern wahrgenommen, die nicht danach suchen; bei Mappen muss das nicht so sein.
* VwGH 16. Mai 1997, 97/11/0028, `ECLI:AT:VWGH:1997:1997110028.X02` (zu § 25 AZG): »Ist eine Publikation durch Aushang (hier: gem § 25 AZG) vorgeschrieben, so können fehlende Aushänge nicht durch aufgelegte Mappen ersetzt werden«.
* VwGH 19. März 1997, 93/11/0107, `ECLI:AT:VWGH:1997:1993110107.X02` (zu § 26 Abs 1 AZG): Aufzeichnungen ohne tatsächliche Arbeitszeit und Pausen eignen sich nicht zur
  Überwachung (nicht wörtlich zitiert).

## Befunde

* **Samstagnachmittag im Geschäft (`arg_samstag_handel`):** Für Erwachsene so lange, wie das Öffnungszeitenrecht das Offenhalten erlaubt,
  für unbedingt notwendige Abschluss-, Reinigungs-, Instandhaltungs- oder Instandsetzungsarbeiten höchstens eine Stunde länger. Für
  Jugendliche unter dem Kinder- und Jugendlichen-Beschäftigungsgesetz sagt das Gesetz nichts. Ohne Verordnung endet der Samstag im Handel um 18 Uhr, die Beschäftigung damit spätestens um 19 Uhr
  (`arg_samstag_bis_19`).
* **Kollektivvertrag nur enger (`arg_samstag_kv_nur_enger`):** Er macht aus einem gesetzlichen Nein kein Ja.
* **Freier Samstag:** Nach dem Kollektivvertrag für den Handel kann nach einem Samstagnachmittag der nächste Samstag frei sein, je nach
  Kollektivvertrag (9 ObA 25/14p).
* **Dienstleistungsbetriebe (`arg_samstag_dienstleistung`):** Bis 18 Uhr, mit unbedingt notwendigen Abschluss- und Reinigungsarbeiten bis
  19 Uhr; nur, wenn der Betrieb mit einer
  Verkaufsstelle vergleichbar ist.

**Annahmen:** Zeiten in Minuten ab 0 Uhr. ‚Vergleichbar‘ ist eine Wertung. Kunden, die bei Ladenschluss im Geschäft sind (§ 10 ÖZG), sind
nicht berücksichtigt. Funktionen ohne Datum rechnen die gelesene Fassung.

## Nicht modelliert

* @nicht-modelliert p25/abs1/satz2: Verweis auf § 26 Abs 5a AZG, dort nicht modelliert.
* @nicht-modelliert p25/abs2: Auskunfts- und Vorlagepflicht gegenüber der Arbeitsinspektion, ohne Voraussetzung außer dem Verlangen.
* @nicht-modelliert p26/abs3: Gebührenbefreiung ohne weitere Voraussetzung.
* § 26 Abs 5a des Arbeitszeitgesetzes (fixe Arbeitszeiteinteilung: Bestätigung statt laufender Aufzeichnung).
* Die Öffnungszeiten der Länder und die Verordnungen nach §§ 12, 13 und Kollektivverträge nach § 12a ARG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22f, 24, 25, 25a, 26 ARG, VwGH Ro 2016/11/0013, 97/11/0028, 93/11/0107 | `arg_samstag_handel`, `arg_samstag_bis_19`, `arg_samstag_kv_nur_enger`, `arg_samstag_dienstleistung`, `arg_aufzeichnung_ruhearbeit`

set_option autoImplicit false

namespace AustrianLawLean.ARG.SamstagUndAufzeichnungen22f

open Grundlagen.Wertung (Wertung)

/-! ## § 22f: Der Samstag -/

/-- Art des Betriebs. `strassenhandel`: Tätigkeiten nach § 9 ÖZG (Verkauf im Umherziehen und auf der Straße). -/
inductive Betrieb where
  | verkaufsstelle
  | strassenhandel
  | dienstleistung
  deriving DecidableEq, Repr

/-- § 22f Abs 1 und 4: Für welche Betriebe gilt die Regel an das Offenhalten gebunden?
    @key p22f/abs4 -/
def abs1GiltFuer : Betrieb → Bool
  | .verkaufsstelle => true
  | .strassenhandel => true
  | .dienstleistung => false

/-- § 22f Abs 1: letzte Minute der Beschäftigung in Verkaufsstellen: Ende der erlaubten Öffnung (`offenBis`), für unbedingt notwendige
    Abschluss-, Reinigungs-, Instandhaltungs- oder Instandsetzungsarbeiten nach § 3 Abs 2 (`unbedingtNotwendigeArbeit`) eine Stunde mehr.
    @key p22f/abs1/satz2 -/
def handelBis (offenBis : Nat) (unbedingtNotwendigeArbeit : Bool) : Nat := offenBis + if unbedingtNotwendigeArbeit then 60 else 0

/-- § 22f Abs 1 und 4: Ist die Beschäftigung am Samstag nach 13 Uhr bis `bis` durch diese Ausnahme gedeckt? Nur, soweit das Offenhalten
    nach 13 Uhr erlaubt ist. `none`: Person unter dem Kinder- und Jugendlichen-Beschäftigungsgesetz (`kjbgGilt`, § 1 Abs 2 Z 6 lit c),
    Betrieb ohne diese Regel oder Arbeitsende bis 13 Uhr (dazu sagt § 22f nichts).
    @key p22f/abs1/satz1 -/
def samstagNachmittagGedeckt (betrieb : Betrieb) (kjbgGilt : Bool) (bis offenBis : Nat) (unbedingtNotwendigeArbeit : Bool) : Option Bool :=
  if kjbgGilt || !abs1GiltFuer betrieb || decide (bis ≤ 13 * 60) then none
  else some (decide (13 * 60 < offenBis) && decide (bis ≤ handelBis offenBis unbedingtNotwendigeArbeit))

/-- § 22f Abs 2: Dienstleistungsbetriebe, die mit Verkaufsstellen vergleichbar sind (`vergleichbar`): bis 18 Uhr, mit unbedingt notwendigen
    Arbeiten nach § 3 Abs 2 bis 19 Uhr. Gibt es weiter gehende Ausnahmen (Verordnung nach §§ 12, 13 oder Kollektivvertrag nach § 12a,
    `weitergehend`), ist mehr offen. `none`: Person unter dem Kinder- und Jugendlichen-Beschäftigungsgesetz (`kjbgGilt`).
    @key p22f/abs2 -/
def dienstleistungGedeckt (kjbgGilt : Bool) (bis : Nat) (unbedingtNotwendigeArbeit : Bool) (vergleichbar weitergehend : Wertung) :
    Option Wertung :=
  if kjbgGilt then none
  else some (if decide (bis ≤ 18 * 60 + if unbedingtNotwendigeArbeit then 60 else 0) then (match vergleichbar with | .ja => .ja | _ => .offen)
    else (match vergleichbar, weitergehend with | .ja, .nein => .nein | _, _ => .offen))

/-- § 22f Abs 3: Sonderbestimmungen des Kollektivvertrags gelten dazu; er kann nur einschränken (VwGH Ro 2016/11/0013).
    @key p22f/abs3 -/
def mitKollektivvertrag (gesetzlich : Bool) (kvEingehalten : Wertung) : Wertung := .und (.ofBool gesetzlich) kvEingehalten

/-! ## §§ 24, 25, 25a -/

/-- § 24: Aushang über Beginn und Ende der Wochenruhe gut sichtbar an leicht zugänglicher Stelle, oder Zugang über Datenträger mit
    Ablesevorrichtung, elektronische Datenverarbeitung oder Telekommunikation.
    @key p24/t1 -/
def aushangOk (aushangSichtbar aushangZugaenglich datentraeger datenverarbeitung telekommunikation : Bool) : Bool :=
  (aushangSichtbar && aushangZugaenglich) || datentraeger || datenverarbeitung || telekommunikation

/-- § 25 Abs 1 Satz 1: Sind Aufzeichnungen über Ort, Dauer und Art der Beschäftigung zu führen? Ja, für während der Wochenend-, Wochen-,
    Ersatz- oder Feiertagsruhe Beschäftigte, und über gewährte Ersatzruhe. Sonst sagt der Satz nichts (`none`).
    @key p25/abs1/satz1 -/
def aufzeichnungPflicht (inRuheBeschaeftigt ersatzruheGewaehrt : Bool) : Option Bool :=
  if inRuheBeschaeftigt || ersatzruheGewaehrt then some true else none

/-- § 25 Abs 1 Satz 1: Enthalten die Aufzeichnungen Ort, Dauer und Art? -/
def aufzeichnungVollstaendig (ort dauer art : Bool) : Bool := ort && dauer && art

/-- Unterlagen an Bord nach § 25a. `remorkHafen`: Fahrzeug, das nur dem Schleppen in Häfen dient. -/
inductive Schiff where
  | binnenschiff
  | seeschiff
  | remorkHafen
  deriving DecidableEq, Repr

/-- § 25a Abs 1: Dienstpläne und Arbeitszeitaufzeichnungen sind an Bord zu führen (`some true`); für Fahrzeuge, die nur im Hafen schleppen,
    gilt das nicht (`some false`).
    @key p25a/abs1/satz1
    @key p25a/abs1/satz2 -/
def anBordPflicht : Schiff → Bool
  | .remorkHafen => false
  | _ => true

/-- § 25a Abs 2: Seeschiffe: in den Arbeitssprachen und in Englisch, nach den Standardmustern der Anhänge I und II der Richtlinie 1999/95/EG,
    und eine von Arbeitgeber und Arbeitnehmer bestätigte Kopie ist auszuhändigen. Für andere Schiffe `none`.
    @key p25a/abs2/satz1
    @key p25a/abs2/satz2 -/
def seeschiffZusatzOk (s : Schiff) (arbeitssprachen englisch standardmuster kopieBestaetigtAusgehaendigt : Bool) : Option Bool :=
  if s = .seeschiff then some (arbeitssprachen && englisch && standardmuster && kopieBestaetigtAusgehaendigt) else none

/-! ## § 26: Wer ist zuständig? -/

/-- Wer die Aufgaben der Arbeitsinspektion wahrnimmt. -/
inductive Stelle where
  | sonstigeArbeitnehmerschutzBehoerde
  | arbeitsministerium
  deriving DecidableEq, Repr

/-- § 26 Abs 1 und 2: in Betrieben außerhalb der Arbeitsinspektion die sonst berufenen Behörden; Aufgaben über den Bereich eines
    Arbeitsinspektorats hinaus die Ministerin oder der Minister für Arbeit. Trifft beides zu oder keines, sagt § 26 nichts (`none`).
    @key p26/abs1
    @key p26/abs2 -/
def zustaendigeStelle (ausserhalbArbeitsinspektion mehrereInspektorate : Bool) : Option Stelle :=
  match ausserhalbArbeitsinspektion, mehrereInspektorate with
  | true, false => some .sonstigeArbeitnehmerschutzBehoerde
  | false, true => some .arbeitsministerium
  | _, _ => none

/-! ## Sätze -/

/-- Verkaufsstelle: Die Beschäftigung richtet sich nach dem Offenhalten; eine Stunde für unbedingt notwendige Arbeiten, nicht mehr. Für
    Jugendliche keine Antwort. -/
theorem arg_samstag_handel :
    samstagNachmittagGedeckt .verkaufsstelle false (18 * 60) (18 * 60) false = some true ∧
    samstagNachmittagGedeckt .verkaufsstelle false (18 * 60 + 1) (18 * 60) false = some false ∧
    samstagNachmittagGedeckt .verkaufsstelle false (19 * 60) (18 * 60) true = some true ∧
    samstagNachmittagGedeckt .verkaufsstelle false (19 * 60 + 1) (18 * 60) true = some false ∧
    samstagNachmittagGedeckt .strassenhandel false (18 * 60) (18 * 60) false = some true ∧
    samstagNachmittagGedeckt .verkaufsstelle false (14 * 60) (13 * 60) true = some false ∧
    samstagNachmittagGedeckt .verkaufsstelle false (13 * 60) (18 * 60) false = none ∧
    samstagNachmittagGedeckt .dienstleistung false (15 * 60) (18 * 60) false = none ∧
    samstagNachmittagGedeckt .verkaufsstelle true (19 * 60) (18 * 60) true = none := by
  decide

/-- Gewöhnliches Geschäft ohne Verordnung: Offenhalten am Samstag bis 18 Uhr (ÖZG), Beschäftigung bis 19 Uhr. -/
theorem arg_samstag_bis_19 :
    OeZG.Offenhaltezeiten.endeSamstag OeZG.Offenhaltezeiten.keine OeZG.Offenhaltezeiten.mode = 18 * 60 ∧
    handelBis (OeZG.Offenhaltezeiten.endeSamstag OeZG.Offenhaltezeiten.keine OeZG.Offenhaltezeiten.mode) true = 19 * 60 := by
  decide

/-- Der Kollektivvertrag macht aus einem Nein kein Ja. -/
theorem arg_samstag_kv_nur_enger (k : Wertung) : mitKollektivvertrag false k = .nein ∧ mitKollektivvertrag true k = k := by
  cases k <;> decide

/-- Friseur und Putzerei: 18 Uhr, mit unbedingt notwendigen Arbeiten 19 Uhr, sofern vergleichbar. Für Jugendliche keine Antwort. -/
theorem arg_samstag_dienstleistung :
    dienstleistungGedeckt false (18 * 60) false .ja .nein = some .ja ∧
    dienstleistungGedeckt false (18 * 60 + 1) false .ja .nein = some .nein ∧
    dienstleistungGedeckt false (19 * 60) true .ja .nein = some .ja ∧
    dienstleistungGedeckt false (19 * 60 + 1) true .ja .nein = some .nein ∧
    dienstleistungGedeckt false (19 * 60) false .ja .nein = some .nein ∧
    dienstleistungGedeckt false (20 * 60) false .ja .ja = some .offen ∧
    dienstleistungGedeckt false (20 * 60) false .ja .offen = some .offen ∧
    dienstleistungGedeckt false (18 * 60) false .nein .nein = some .offen ∧
    dienstleistungGedeckt false (20 * 60) false .offen .nein = some .offen ∧
    dienstleistungGedeckt true (18 * 60) false .ja .nein = none := by
  decide

/-- Aushang: sichtbar und zugänglich, oder elektronisch. -/
theorem arg_aushang :
    aushangOk true true false false false = true ∧ aushangOk true false false false false = false ∧
    aushangOk false true false false false = false ∧ aushangOk false false true false false = true ∧
    aushangOk false false false true false = true ∧ aushangOk false false false false true = true := by
  decide

/-- Wer in der Ruhe arbeitet oder Ersatzruhe bekommt, ist aufzuzeichnen, mit Ort, Dauer und Art. -/
theorem arg_aufzeichnung_ruhearbeit :
    aufzeichnungPflicht true false = some true ∧ aufzeichnungPflicht false true = some true ∧
    aufzeichnungPflicht false false = none ∧ aufzeichnungVollstaendig true true true = true ∧
    aufzeichnungVollstaendig false true true = false ∧ aufzeichnungVollstaendig true false true = false ∧
    aufzeichnungVollstaendig true true false = false := by
  decide

/-- Schiffe: an Bord, außer beim Schleppen im Hafen; Seeschiffe zusätzlich. -/
theorem arg_schiff_unterlagen :
    anBordPflicht .binnenschiff = true ∧ anBordPflicht .seeschiff = true ∧ anBordPflicht .remorkHafen = false ∧
    seeschiffZusatzOk .seeschiff true true true true = some true ∧ seeschiffZusatzOk .seeschiff false true true true = some false ∧
    seeschiffZusatzOk .seeschiff true false true true = some false ∧ seeschiffZusatzOk .seeschiff true true false true = some false ∧
    seeschiffZusatzOk .seeschiff true true true false = some false ∧ seeschiffZusatzOk .binnenschiff true true true true = none := by
  decide

/-- Zuständigkeit nach § 26. -/
theorem arg_zustaendig :
    zustaendigeStelle true false = some .sonstigeArbeitnehmerschutzBehoerde ∧ zustaendigeStelle false true = some .arbeitsministerium ∧
    zustaendigeStelle true true = none ∧ zustaendigeStelle false false = none := by
  decide

/-- Eine Minute nach 13 Uhr. -/
theorem arg_samstag_ab_13_uhr :
    samstagNachmittagGedeckt .verkaufsstelle false (13 * 60 + 1) (18 * 60) false = some true ∧
    samstagNachmittagGedeckt .verkaufsstelle false (13 * 60 + 1) (13 * 60 + 1) false = some true := by
  decide

end AustrianLawLean.ARG.SamstagUndAufzeichnungen22f
