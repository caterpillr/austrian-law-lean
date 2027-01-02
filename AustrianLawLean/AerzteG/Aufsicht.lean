import AustrianLawLean.AerzteG.Bundeskammer
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Aufsicht (§§ 195 bis 195h)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 195 (`NOR40190757`), § 195a (`NOR40114472`), § 195b (`NOR40114473`), § 195c (`NOR40190758`), § 195d (`NOR40114475`),
§ 195e (`NOR40258983`), § 195f (`NOR40235497`), § 195g (`NOR40114478`), § 195h (`NOR40114479`).

Die Kette: Der Wirkungsbereich (`Bundeskammer.wirkungsbereich`) entscheidet, ob Weisungen binden (§ 195f), welcher
Verordnungsweg gilt (§ 195d eigener, § 195g übertragener Bereich) und wann Organe ihres Amtes enthoben werden (§ 195h).

Zitate:
* **§ 195a Abs 9** (Auszug): „Die Aufhebung der Verordnung bewirkt ein Außerkrafttreten der Verordnung zum Zeitpunkt ihrer
  Aufhebung.“
* **§ 195h Abs 1** (Auszug): „… und die Österreichische Ärztekammer im Rahmen der gesetzlichen Möglichkeiten nicht selbst die
  gebotenen Maßnahmen ergreift, hat der Bundesminister für Gesundheit diese Organe ihres Amtes zu entheben, sofern ihnen
  Vorsatz oder grobe Fahrlässigkeit zur Last fällt und kein anderes vom Bundesminister für Gesundheit ergreifbares Mittel zur
  Herstellung des gebotenen Zustands ausreicht.“
* **Art 120b Abs 1 Satz 1 B-VG** (sinngemäß; Wortlaut in `BVG/Gemeindeaufsicht`): Selbstverwaltungskörper besorgen ihre Aufgaben
  eigenverantwortlich und weisungsfrei und erlassen im Rahmen der Gesetze Satzungen.

## Rechtsprechung

RIS am 2. Jänner 2027 (Rechtssätze), Justiz: kein Treffer zu §§ 195 bis 195h. Nur Rechtssätze bzw Leitsätze gelesen:
* **VwGH Ro 2016/11/0010** (2016-09-08, `ECLI:AT:VWGH:2016:RO2016110010.J08` und `.J09`): Auch das Veto des Präsidenten einer
  Landesärztekammer (§ 83 Abs 3) ist ein Beschluss, den die Aufsichtsbehörde bei Rechtswidrigkeit nach § 195 Abs 4 aufheben
  kann. (`beschlussAufzuheben`)
* **VfGH E3591/2025** (2026-09-29, `ECLI:AT:VFGH:2026:E3591.2025`), Ablehnung: Zum Einwand, eine Satzung des Wohlfahrtsfonds
  sei nicht genehmigt und gesetzwidrig kundgemacht, verweist der VfGH auf § 195a Abs 2 und 6 bis 9 (Kundmachung im Internet,
  Vorlage und Aufhebung statt Genehmigung).
* **VfGH G237/2022 ua** (2023-03-06): Disziplinarrecht im eigenen Wirkungsbereich, siehe `Bundeskammer`.
* **VfGH G187/06** (2007-10-10): Die damalige Genehmigungsfiktion des § 195 ist ein Aufsichtsmittel; ältere Fassung.
* **VfGH B560/99** (1999-10-13) und **V84/99** (2000-03-04): Inkrafttreten und Kundmachung der Satzung des
  Wohlfahrtsfonds; ältere Fassung (Genehmigung statt Freigabe).
* **VwGH 2002/11/0250** und **2002/11/0173** (2003): Rückwirkung von Satzung und Beitragsordnung, Bezugszeitpunkt ist der
  Beschluss der Vollversammlung (ältere Fassung).
* **VfGH G177/2017** (2018-06-27) und **G242/2018** (2019-03-13): Aufgaben des Präsidenten im übertragenen Wirkungsbereich
  und Weisungen (§ 195f, ältere Fassung).

## Spannungen

### Beschlussunfähigkeit ohne Verschulden

**Art:** Wortlaut. **Wortlaut:** §§ 195b und 195h verlangen für jede Amtsenthebung, auch bei Beschlussunfähigkeit, Vorsatz oder
grobe Fahrlässigkeit; ohne Verschulden gibt es weder Enthebung noch Regierungskommissär.
**Modell:** `amtsenthebung` verlangt das Verschulden auch hier.

### Verweis in § 195g Abs 4 auf Abs 1

**Art:** Wortlaut. **Wortlaut:** § 195g Abs 4 erlaubt eine Frist „für die Erlassung einer Verordnung gemäß Abs. 1“; Abs 1 regelt
nur Rechtssprache und Gestaltung, nicht welche Verordnungen zu erlassen sind.
**Modell:** `ministerZustaendig` nimmt jede Verordnung des übertragenen Wirkungsbereichs.

## Annahmen

* Die drei Kalenderjahre des § 195a Abs 5 werden vom Jahr der Erlassung zurückgerechnet (Lesart).
* „Mit Ablauf des Tages der Freigabe“ ist der Beginn des Folgetags.
* Die Aufhebung wirkt ab dem Tag der Aufhebung selbst („zum Zeitpunkt ihrer Aufhebung“); für den Tag davor gilt die
  Verordnung noch.
* Bei Weisungen im eigenen Wirkungsbereich rechnet das Modell Art 120b Abs 1 B-VG ein.

## Nicht modelliert

* `@nicht-modelliert 10011138/p195/abs2: Auskunftspflicht`
* `@nicht-modelliert 10011138/p195/abs3/satz1: Übermittlung der Sitzungstermine und Tagesordnungen`
* `@nicht-modelliert 10011138/p195/abs3/satz2: Anforderung von Beschlüssen (kann)`
* `@nicht-modelliert 10011138/p195/abs3/satz3: Vorlagepflicht`
* `@nicht-modelliert 10011138/p195/abs5: Verlautbarung der Aufhebung`
* `@nicht-modelliert 10011138/p195a/abs1: Grundsätze der Rechtstechnik`
* `@nicht-modelliert 10011138/p195a/abs2: Verlautbarung im Internet`
* `@nicht-modelliert 10011138/p195a/abs6: Vorlagepflicht`
* `@nicht-modelliert 10011138/p195a/abs10: Verlautbarung der Aufhebung`
* `@nicht-modelliert 10011138/p195b/abs2/satz2: Bestellung aus den Landesbediensteten`
* `@nicht-modelliert 10011138/p195b/abs2/satz3: Beirat`
* `@nicht-modelliert 10011138/p195c/abs2: Auskunftspflicht`
* `@nicht-modelliert 10011138/p195c/abs3/satz1: Teilnahmerecht an der Vollversammlung`
* `@nicht-modelliert 10011138/p195c/abs3/satz2: Übermittlung der Sitzungstermine`
* `@nicht-modelliert 10011138/p195c/abs3/satz3: Anforderung von Beschlüssen (kann)`
* `@nicht-modelliert 10011138/p195c/abs3/satz4: Vorlagepflicht`
* `@nicht-modelliert 10011138/p195d/abs1: Grundsätze der Rechtssetzungstechnik`
* `@nicht-modelliert 10011138/p195d/abs2: Verlautbarung im Internet`
* `@nicht-modelliert 10011138/p195d/abs5: Vorlagepflicht`
* `@nicht-modelliert 10011138/p195d/abs9: Verlautbarung der Aufhebung`
* `@nicht-modelliert 10011138/p195e/abs1/satz2: Unterrichtungsrecht und Verlangen der Beseitigung`
* `@nicht-modelliert 10011138/p195e/abs3/s1/satz2: Neubestellung nach Auflösung oder Abberufung`
* `@nicht-modelliert 10011138/p195e/abs4/satz1: Jahresbericht`
* `@nicht-modelliert 10011138/p195e/abs4/z1-3: Inhalt des Jahresberichts`
* `@nicht-modelliert 10011138/p195e/abs4/s1/satz2: Gestaltungskriterien`
* `@nicht-modelliert 10011138/p195e/abs4/s1/satz1: Vorlage des Jahresberichts`
* `@nicht-modelliert 10011138/p195e/abs4/s1/satz3: erstmals für 2017`
* `@nicht-modelliert 10011138/p195g/abs1: Grundsätze der Rechtssetzungstechnik`
* `@nicht-modelliert 10011138/p195g/abs2/satz1: Begutachtungsverfahren und Vorlage an den Bundesminister`
* `@nicht-modelliert 10011138/p195g/abs2/z1-3: Inhalt des Begutachtungsverfahrens`
* `@nicht-modelliert 10011138/p195g/abs3: Verlautbarung`
* `@nicht-modelliert 10011138/p195h/abs2/satz2: Bestellung aus den Ministeriumsbediensteten`
* `@nicht-modelliert 10011138/p195h/abs2/satz3: Beirat`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 195 bis 195h ÄrzteG (Aufsicht, Weisungen, Verordnungen, Amtsenthebung), VwGH Ro 2016/11/0010 | `aerzteg_weisungen_nur_im_uebertragenen_bereich`, `aerzteg_amtsenthebung_braucht_verschulden`, `aerzteg_oeaek_keine_rueckwirkung_ueber_den_jaenner`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Aufsicht

open AustrianLawLean.AerzteG.Bundeskammer (Bereich Aufgabe wirkungsbereich)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine Kammer. -/
inductive Kammer where
  /-- Ärztekammer in einem Bundesland. -/
  | land
  /-- Österreichische Ärztekammer. -/
  | bund
  deriving DecidableEq, Repr

/-- Die Aufsichtsbehörde. -/
inductive Behoerde where
  /-- Die örtlich zuständige Landesregierung. -/
  | landesregierung
  /-- Der Bundesminister für Gesundheit. -/
  | bundesminister
  deriving DecidableEq, Repr

/-- @key 10011138/p195/abs1, 10011138/p195c/abs1
    § 195 Abs 1 und § 195c Abs 1: Landeskammern unterstehen der Landesregierung, die Österreichische Ärztekammer im eigenen
    Wirkungsbereich dem Bundesminister (`none`: im übertragenen Wirkungsbereich gilt § 195f, nicht § 195c). -/
def aufsichtsbehoerde (k : Kammer) (b : Bereich) : Option Behoerde :=
  match k, b with
  | .land, _ => some .landesregierung
  | .bund, .eigen => some .bundesminister
  | .bund, .uebertragen => none

/-- @key 10011138/p195/abs4/satz1, 10011138/p195c/abs4/satz1
    § 195 Abs 4 und § 195c Abs 4: Ein vorgelegter Beschluss, der gegen bestehende Vorschriften verstößt, ist aufzuheben. -/
def beschlussAufzuheben (vorgelegt : Bool) (verstoesst : Wertung) : Wertung := if vorgelegt then verstoesst else .offen

/-- @key 10011138/p195/abs4/satz2, 10011138/p195c/abs4/satz2
    § 195 Abs 4 und § 195c Abs 4: Für Beschlüsse über Verordnungen gilt das Verordnungsrecht (§§ 195a, 195d). -/
def verordnungsRecht (beschlussUeberVerordnung : Bool) : Wertung := if beschlussUeberVerordnung then .ja else .offen

/-! ## Weisungen (§ 195f) -/

/-- Wer weisungsbefugt ist. -/
inductive Weisungsgeber where
  /-- Landeshauptmann und Bundesminister (Vollziehung, mittelbare Bundesverwaltung). -/
  | landeshauptmannUndBundesminister
  /-- Nur der Bundesminister (Verordnungen). -/
  | bundesminister
  deriving DecidableEq, Repr

/-- @key 10011138/p195f/abs1, 10011138/p195f/abs2
    § 195f: An Weisungen gebunden ist die Österreichische Ärztekammer (samt beigezogenen Dritten) im übertragenen
    Wirkungsbereich; bei der Vollziehung (§ 117c Abs 1) an Landeshauptmann und Bundesminister, bei Verordnungen (§ 117c Abs 2)
    an den Bundesminister. Im eigenen Wirkungsbereich gibt es keine (Art 120b Abs 1 B-VG). -/
def weisungsgeber : Aufgabe → Option Weisungsgeber
  | .aerzteliste | .notarztDiplom => some .landeshauptmannUndBundesminister
  | .gebuehrenUebertragen | .berufspflichtenVerordnung | .sprachpruefungsVerordnung | .spezialisierungsVerordnung =>
    some .bundesminister
  | .vertraegeSozialversicherung | .kollektivvertrag | .solidarfonds | .begutachtung | .disziplinar | .satzung
  | .solidarfondsVerordnung | .fortbildungsVerordnung | .werbeVerordnung | .gebuehrenEigen => none

/-! ## Verordnungen (§§ 195a, 195d, 195g) -/

/-- @key 10011138/p195a/abs3, 10011138/p195d/abs3
    § 195a Abs 3 und § 195d Abs 3: Ohne andere Bestimmung tritt die Verordnung mit Ablauf des Tages der Freigabe zur Abfrage
    in Kraft. Ein eigener Tag, der nicht nach der Freigabe liegt, wirkt zurück; das erlauben nur § 195a Abs 4 und 5 und § 195d
    Abs 4 (`umlagenRueckwirkungErlaubt`, `fondsRueckwirkungErlaubt`). Ohne diese Erlaubnis kein Ergebnis (`none`). Für
    Verordnungen des übertragenen Wirkungsbereichs fehlt in § 195g eine solche Regel. -/
def inkrafttreten (eigenerTag : Option Datum) (freigabe : Datum) (rueckwirkungErlaubt : Bool) : Option Datum :=
  match eigenerTag with
  | some t => if Datum.lt freigabe t || rueckwirkungErlaubt then some t else none
  | none => some freigabe.folgetag

/-- @key 10011138/p195a/abs4
    § 195a Abs 4: Die Umlagenordnung darf mit 1. Jänner des Jahres, für das sie erlassen ist, in Kraft gesetzt werden; früher
    erlaubt der Absatz nicht. -/
def umlagenRueckwirkungErlaubt (jahrDerOrdnung : Nat) (inkraft : Datum) : Bool := Datum.le ⟨jahrDerOrdnung, 1, 1⟩ inkraft

/-- @key 10011138/p195a/abs5
    § 195a Abs 5: Beitragsordnung und Satzung des Wohlfahrtsfonds dürfen rückwirken, aber nicht vor den 1. Jänner des
    drittvorangegangenen Kalenderjahres. -/
def fondsRueckwirkungErlaubt (jahrDerErlassung : Nat) (inkraft : Datum) : Bool :=
  Datum.le ⟨jahrDerErlassung - 3, 1, 1⟩ inkraft

/-- @key 10011138/p195d/abs4
    § 195d Abs 4: Umlagen- und Beitragsordnung der Österreichischen Ärztekammer: höchstens ab 1. Jänner des Jahres, für das sie
    erlassen ist (anders als die Fondsordnungen der Landeskammern, § 195a Abs 5). -/
def bundUmlagenRueckwirkungErlaubt (jahrDerOrdnung : Nat) (inkraft : Datum) : Bool :=
  umlagenRueckwirkungErlaubt jahrDerOrdnung inkraft

/-- @key 10011138/p195a/abs7, 10011138/p195d/abs6
    § 195a Abs 7 und § 195d Abs 6: Gesetzwidrige Verordnungen hat die Aufsichtsbehörde aufzuheben. Für Verordnungen des
    übertragenen Wirkungsbereichs (§ 195g) sieht das Gesetz keine Aufhebung vor. -/
def verordnungAufzuheben (k : Kammer) (b : Bereich) (verstoesstGegenGesetz : Wertung) : Wertung :=
  if k = .bund && b = .uebertragen then .offen else verstoesstGegenGesetz

/-- @key 10011138/p195a/abs8, 10011138/p195d/abs7
    § 195a Abs 8 und § 195d Abs 7: Sind nur einzelne Bestimmungen gesetzwidrig und bleibt die Verordnung vollziehbar, kann
    die Behörde statt der Aufhebung nur diese aufheben. -/
def teilaufhebungMoeglich (nurEinzelneBestimmungen vollziehbarOhneSie : Wertung) : Wertung :=
  nurEinzelneBestimmungen.und vollziehbarOhneSie

/-- @key 10011138/p195a/abs9/satz1, 10011138/p195a/abs9/satz2, 10011138/p195d/abs8/satz1, 10011138/p195d/abs8/satz2
    § 195a Abs 9 und § 195d Abs 8: Die Aufhebung wirkt ab ihrem Zeitpunkt, nicht zurück. Gilt die Verordnung am Tag `tag`? -/
def giltNochTrotzAufhebung (aufhebung tag : Datum) : Bool := Datum.lt tag aufhebung

/-- @key 10011138/p195g/abs4/satz1, 10011138/p195g/abs4/satz2, 10011138/p195g/abs4/satz3
    § 195g Abs 4: Hält die Kammer die gesetzte Frist nicht ein, ist der Bundesminister zur Erlassung zuständig; erlässt die
    Kammer sie dann, tritt seine Verordnung außer Kraft. Ist der Minister (noch) zuständig? -/
def ministerZustaendig (fristGesetzt : Bool) (fristende heute : Datum) (kammerHatErlassen : Option Datum) : Wertung :=
  if !fristGesetzt then .nein
  else if Datum.le heute fristende then .nein
  else match kammerHatErlassen with
    | some e => .ofBool (Datum.lt heute e && Datum.lt fristende e)
    | none => .ja

/-! ## Amtsenthebung (§§ 195b, 195h) -/

/-- Warum ein Organ enthoben werden kann. -/
inductive Anlass where
  /-- Befugnisse überschritten (auch beharrliche Nichtbefolgung von Weisungen). -/
  | befugnisUeberschreitung
  /-- Aufgaben vernachlässigt. -/
  | vernachlaessigung
  /-- Beschlussunfähig geworden. -/
  | beschlussunfaehig
  deriving DecidableEq, Repr

/-- Die Umstände einer Amtsenthebung. -/
structure Lage where
  /-- Der Anlass. -/
  anlass : Anlass
  /-- Die Kammer ergreift selbst die gebotenen Maßnahmen. -/
  kammerHandeltSelbst : Bool
  /-- Vorsatz oder grobe Fahrlässigkeit der Organe. -/
  vorsatzOderGrob : Wertung
  /-- Ein anderes Mittel der Behörde würde reichen. -/
  milderesMittelReicht : Wertung
  deriving DecidableEq, Repr

/-- @key 10011138/p195b/abs1/satz1, 10011138/p195b/abs1/z1, 10011138/p195b/abs1/z2, 10011138/p195b/abs1/z3,
    @key 10011138/p195b/abs1/s1, 10011138/p195h/abs1/satz1, 10011138/p195h/abs1/z1, 10011138/p195h/abs1/z2,
    @key 10011138/p195h/abs1/z3, 10011138/p195h/abs1/s1
    §§ 195b und 195h Abs 1: Die Behörde muss die Organe entheben, wenn die Kammer nicht selbst handelt, Vorsatz oder grobe
    Fahrlässigkeit vorliegt und kein milderes Mittel reicht. -/
def amtsenthebung (l : Lage) : Wertung :=
  if l.kammerHandeltSelbst then .nein else l.vorsatzOderGrob.und l.milderesMittelReicht.nicht

/-- @key 10011138/p195b/abs2/satz1, 10011138/p195b/abs2/satz4, 10011138/p195h/abs2/satz1, 10011138/p195h/abs2/satz4
    §§ 195b und 195h Abs 2: Nur bei Enthebung wegen Beschlussunfähigkeit ist ein Regierungskommissär zu ernennen, der die
    Geschäfte führt und Neuwahlen anordnet; die Kosten trägt die Kammer. -/
def regierungskommissaer (l : Lage) : Wertung :=
  if l.anlass = .beschlussunfaehig then amtsenthebung l else .nein

/-! ## Disziplinarrechtliche Aufsicht (§ 195e) -/

/-- @key 10011138/p195e/abs2/satz1, 10011138/p195e/abs2/z1, 10011138/p195e/abs2/z2, 10011138/p195e/abs2/s1
    § 195e Abs 2: Vorsitz und ärztliche Mitglieder der Disziplinarkommission samt Stellvertretern und der Disziplinaranwalt
    brauchen die Genehmigung des Ministers; sie ist zu erteilen, wenn die Bestellung dem Gesetz nicht widerspricht. -/
def genehmigungZuErteilen (widersprichtDemGesetz : Wertung) : Wertung := widersprichtDemGesetz.nicht

/-- @key 10011138/p195e/abs1/satz1, 10011138/p195e/abs3/satz1, 10011138/p195e/abs3/z1, 10011138/p195e/abs3/z2,
    @key 10011138/p195e/abs3/s1/satz1
    § 195e Abs 3: Auflösung oder Abberufung nur, wenn Rechtswidrigkeiten nicht in angemessener Zeit beseitigt sind und es
    anders nicht geht. -/
def aufloesungZulaessig (nichtBeseitigtInAngemessenerZeit andersNichtGewaehrleistet : Wertung) : Wertung :=
  nichtBeseitigtInAngemessenerZeit.und andersNichtGewaehrleistet

/-! ## Sätze und Beispiele -/

/-- Weisungen binden die Österreichische Ärztekammer nur im übertragenen Bereich. -/
theorem aerzteg_weisungen_nur_im_uebertragenen_bereich :
    weisungsgeber .aerzteliste = some .landeshauptmannUndBundesminister ∧
    weisungsgeber .berufspflichtenVerordnung = some .bundesminister ∧
    ∀ a : Aufgabe, (weisungsgeber a).isSome = true ↔ wirkungsbereich a = .uebertragen := by
  refine ⟨rfl, rfl, fun a => ?_⟩
  cases a <;> decide

/-- Ohne Vorsatz oder grobe Fahrlässigkeit gibt es keine Amtsenthebung, auch bei Beschlussunfähigkeit. -/
theorem aerzteg_amtsenthebung_braucht_verschulden :
    amtsenthebung ⟨.beschlussunfaehig, false, .nein, .nein⟩ = .nein ∧
    amtsenthebung ⟨.beschlussunfaehig, false, .ja, .nein⟩ = .ja ∧
    regierungskommissaer ⟨.beschlussunfaehig, false, .nein, .nein⟩ = .nein := by decide

/-- Rückwirkung der Umlagenordnung höchstens bis 1. Jänner, der Fondsordnung drei Jahre zurück. -/
theorem aerzteg_oeaek_keine_rueckwirkung_ueber_den_jaenner :
    bundUmlagenRueckwirkungErlaubt 2027 ⟨2027, 1, 1⟩ = true ∧ bundUmlagenRueckwirkungErlaubt 2027 ⟨2026, 12, 31⟩ = false ∧
    fondsRueckwirkungErlaubt 2027 ⟨2024, 1, 1⟩ = true ∧ fondsRueckwirkungErlaubt 2027 ⟨2023, 12, 31⟩ = false := by decide

example : aufsichtsbehoerde .land .eigen = some .landesregierung ∧ aufsichtsbehoerde .land .uebertragen = some .landesregierung ∧
    aufsichtsbehoerde .bund .eigen = some .bundesminister ∧ aufsichtsbehoerde .bund .uebertragen = none := by decide
example : beschlussAufzuheben true .ja = .ja ∧ beschlussAufzuheben true .nein = .nein ∧ beschlussAufzuheben false .ja = .offen ∧
    verordnungsRecht true = .ja ∧ verordnungsRecht false = .offen := by decide
example : weisungsgeber .notarztDiplom = some .landeshauptmannUndBundesminister ∧
    weisungsgeber .gebuehrenUebertragen = some .bundesminister ∧ weisungsgeber .sprachpruefungsVerordnung = some .bundesminister ∧
    weisungsgeber .spezialisierungsVerordnung = some .bundesminister := by decide
example : inkrafttreten none ⟨2027, 12, 31⟩ false = some ⟨2028, 1, 1⟩ ∧
    inkrafttreten (some ⟨2027, 5, 1⟩) ⟨2027, 4, 1⟩ false = some ⟨2027, 5, 1⟩ ∧
    inkrafttreten (some ⟨2027, 1, 1⟩) ⟨2027, 4, 1⟩ false = none ∧ inkrafttreten (some ⟨2027, 4, 1⟩) ⟨2027, 4, 1⟩ false = none ∧
    inkrafttreten (some ⟨2027, 1, 1⟩) ⟨2027, 4, 1⟩ true = some ⟨2027, 1, 1⟩ := by decide +kernel
example : umlagenRueckwirkungErlaubt 2027 ⟨2027, 1, 1⟩ = true ∧ umlagenRueckwirkungErlaubt 2027 ⟨2026, 12, 31⟩ = false := by
  decide
example : verordnungAufzuheben .land .eigen .ja = .ja ∧ verordnungAufzuheben .bund .eigen .ja = .ja ∧
    verordnungAufzuheben .bund .uebertragen .ja = .offen ∧ verordnungAufzuheben .land .uebertragen .ja = .ja ∧
    verordnungAufzuheben .bund .eigen .nein = .nein ∧ teilaufhebungMoeglich .ja .ja = .ja ∧
    teilaufhebungMoeglich .ja .nein = .nein ∧ teilaufhebungMoeglich .offen .ja = .offen := by decide
example : giltNochTrotzAufhebung ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = true ∧ giltNochTrotzAufhebung ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = false := by
  decide
example : ministerZustaendig false ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ none = .nein ∧ ministerZustaendig true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ none = .nein ∧
    ministerZustaendig true ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ none = .ja ∧
    ministerZustaendig true ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ (some ⟨2027, 3, 10⟩) = .ja ∧
    ministerZustaendig true ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ (some ⟨2027, 3, 10⟩) = .nein ∧
    ministerZustaendig true ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ (some ⟨2027, 3, 1⟩) = .nein := by decide
example : amtsenthebung ⟨.vernachlaessigung, true, .ja, .nein⟩ = .nein ∧ amtsenthebung ⟨.vernachlaessigung, false, .ja, .ja⟩ = .nein ∧
    amtsenthebung ⟨.befugnisUeberschreitung, false, .offen, .nein⟩ = .offen ∧
    regierungskommissaer ⟨.vernachlaessigung, false, .ja, .nein⟩ = .nein ∧
    regierungskommissaer ⟨.beschlussunfaehig, false, .ja, .nein⟩ = .ja := by decide
example : genehmigungZuErteilen .nein = .ja ∧ genehmigungZuErteilen .ja = .nein ∧ genehmigungZuErteilen .offen = .offen ∧
    aufloesungZulaessig .ja .ja = .ja ∧ aufloesungZulaessig .ja .nein = .nein ∧ aufloesungZulaessig .nein .ja = .nein := by decide

end AustrianLawLean.AerzteG.Aufsicht
