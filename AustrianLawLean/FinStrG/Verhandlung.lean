import AustrianLawLean.FinStrG.Untersuchungsverfahren
import AustrianLawLean.FinStrG.Zeugen
import AustrianLawLean.FinStrG.Zustaendigkeit

/-!
# Die mündliche Verhandlung (§§ 125 bis 128, 130, 135 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 125 `NOR40246345`, § 126 `NOR40246346`, § 127 `NOR40271141`, § 128 `NOR12043158`, § 130 `NOR40144917`, § 135 `NOR40205291`. Wer im Senat wie abstimmt, steht in `Abstimmung`.

* **§ 125 Abs 1:** Der Vorsitzende prüft die Akten: Er „kann“ Ergänzungen anordnen; fehlen „die Voraussetzungen für das Tätigwerden des Spruchsenates“, spricht er das „mit Bescheid“ aus. Sonst beraumt er die Verhandlung so an, dass „in der Regel zwischen der Zustellung der Vorladungen und dem Tag der mündlichen Verhandlung ein Zeitraum von wenigstens zwei Wochen liegt“.
* **§ 125 Abs 2:** Ohne Spruchsenat verhandelt die Finanzstrafbehörde. Hat der Senat seine Unzuständigkeit festgestellt, darf der Bestrafung bei Vergehen nach § 53 Abs 2 „kein 10 000 Euro“, sonst „kein 33 000 Euro übersteigender“ Wertbetrag zugrunde gelegt werden.
* **§ 125 Abs 3:** Die Verhandlung unterbleibt, wenn Beschuldigter, zugezogene Nebenbeteiligte „sowie der Amtsbeauftragte“ verzichtet haben. Sie „kann“ unterbleiben, „wenn das Verfahren einzustellen ist“.
* **§ 126:** Wer der Vorladung „nicht nach“kommt, „ohne durch Krankheit, Behinderung oder ein sonstiges begründetes Hindernis abgehalten zu sein“, hindert Verhandlung und Erkenntnis nicht. „Darüber ist der Beschuldigte oder der Nebenbeteiligte in der Vorladung zu informieren.“
* **§ 127 Abs 1 bis 4:** Dolmetscher; „Die mündliche Verhandlung vor dem Spruchsenat ist öffentlich“, mit Ausschluss nach lit a und b; vor dem Einzelbeamten „ist sie nicht öffentlich“. Ohne Öffentlichkeit darf man „zwei an der Sache nicht beteiligte Personen ihres Vertrauens“ beiziehen, keine Zeugen oder Sachverständigen.
* **§ 127 Abs 6 bis 9:** Entfernung aus dem Saal, „Ordnungsstrafe bis zu 700 Euro“, keine Fernseh-, Hörfunk-, Film- und Fotoaufnahmen.
* **§ 128:** „Fragerecht“ (Abs 2). „Auf Antrag des Beschuldigten“ sind Beweise, „bei deren Aufnahme er nicht zugegen war“, zu wiederholen (Abs 3). Der Einzelbeamte bricht ab, wenn der Spruchsenat zuständig ist (Abs 4).
* **§ 130:** Der Amtsbeauftragte stellt Anträge zur Schuld, aber keinen „über Art und Höhe der Strafe“. Dem Beschuldigten „gebührt“ „jedenfalls das Schlußwort“.
* **§ 135:** Inhalt der Niederschrift; „auf Verlangen“ bekommt der Beschuldigte eine Ausfertigung.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm (VwGH/Justiz/VfGH): § 125 (22/0/2), § 126 (15/0/0), § 127 (8/0/2), § 128 (2/0/0), § 130 (2/0/0), § 135 (6/0/0). Die Zahlen zählen Rechtssätze und Entscheidungstexte zusammen. Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH 89/16/0039** (ECLI:AT:VWGH:1989:1989160039.X01): »Die mündliche Verhandlung ist das Kernstück des Finanzstrafverfahrens.« Steht schon bei der Ausschreibung fest, dass der Beschuldigte durch ein begründetes Hindernis nicht kommen kann, darf er in Abwesenheit nicht verurteilt werden.
* **VwGH 2012/16/0123** (X01): Eine Verhandlung ohne wirksam zugestellte Ladung ist »dem rechtswidrigen Unterbleiben einer mündlichen Verhandlung« gleichzuhalten.
* **VwGH 2002/16/0054** (X01 und X02): Über das Hindernis kann nur entschieden werden, wenn »über eine bloße Behauptung hinaus auch eine Bescheinigung gegeben ist«. Eine Entschuldigung, die erst nach der Beschlussfassung einlangt, ändert nichts.
* **VwGH 91/16/0093** (X09): Ist der voll vertretungsbefugte Verteidiger »ausdrücklich mit der Durchführung der mündlichen Verhandlung in Abwesenheit des Beschuldigten einverstanden«, darf auch ohne den kranken Beschuldigten verhandelt werden. Entschieden für die Berufungsbehörde, mit einem Größenschluss aus § 125 Abs 3 (Verzicht auf die ganze Verhandlung); das Modell wendet das auch auf die erste Instanz an.
* **VwGH 89/16/0126** (X01 und X02): Der Verzicht auf die Verhandlung »braucht nicht ausdrücklich erklärt zu werden«, muss aber eindeutig sein; er »ist unwiderruflich«.
* **VwGH 88/14/0207** (X03): Wer nach der Vorladung unverzüglich einen Verteidiger beantragt, dem muss die Vorbereitungsfrist in der Regel im vollen Mindestmaß mit dem bestellten Verteidiger bleiben (`Verteidigung.fristEndeMitAntrag`).
* **VwGH 92/14/0164** (X01): § 125 Abs 1 »findet auf die Unzuständigkeit infolge Gerichtszuständigkeit keine Anwendung«.
* **VwGH 84/16/0234** (X03): Es stellt »einen Verfahrensmangel« dar, einen beantragten Zeugen »nicht in der mündlichen Verhandlung, sondern außerhalb derselben« zu vernehmen.
* **VwGH 90/13/0211** (X03): Wer eine Vertagungsbitte vertretbar ablehnt, ist deshalb nicht befangen.
* **VwGH 94/14/0062** (X01): Die ordnungsgemäße Niederschrift ist »eine öffentliche Urkunde«; der Beweis der Unrichtigkeit ist zulässig.

**Materialien** (Auslegungshilfe): ErläutRV 1534 BlgNR XXVII. GP, Zu Z 12 und 13: Die Information über die Folgen des Ausbleibens war ‚mittels standardisiertem Formular bereits geübte Praxis‘. Jugendlich muss der Beschuldigte ‚zum Zeitpunkt der mündlichen Verhandlung‘ sein. ErläutRV 129 BlgNR XXVIII. GP, Zu Z 7 bis 11: Der Ausschluss der Öffentlichkeit auf bloßes Verlangen war ‚eine sachlich nicht rechtfertigbare Privilegierung des Finanzstraftäters gegenüber dem sonstigen Straftäter‘.

## Befunde

* **Seit 1. September 2025 kann der Beschuldigte die Zuschauer nicht mehr durch bloßes Verlangen ausschließen** (`verlangen_genuegt_nicht_mehr`).
* **Vom 23. Juli 2019 bis 6. August 2020 passten zwei Grenzen nicht zusammen** (`deckel_luecke_2019`): Bei Schmuggel und ähnlichen Vergehen begann die Zuständigkeit des Spruchsenates schon über 10 000 Euro (§ 58 Abs 2 lit a), nach seiner Unzuständigkeit durfte der Einzelbeamte aber bis 15 000 Euro zugrunde legen. Seit 7. August 2020 sind beide Grenzen gleich (`deckel_wie_senatsgrenze`).
* **§ 125 Abs 2 spricht noch vom „Spruchsenat“, der seine Unzuständigkeit „festgestellt hat“;** seit 1. Jänner 2011 stellt sie nach Abs 1 der Vorsitzende fest. Gemeint ist derselbe Bescheid.
* **Ein Attest muss vor der Beschlussfassung da sein** (`finstrg_abwesenheit_beispiele`): Ohne Bescheinigung darf verhandelt werden, auch wenn die Krankheit echt ist. Wer die Verhandlung wegen eines unvorhergesehenen oder unabwendbaren Ereignisses versäumt, kann aber binnen eines Monats nach dessen Ende die Wiedereinsetzung beantragen (§ 167, `NOR40144943`).

## Auslegung

* **Genau 14 Tage zwischen Zustellung und Verhandlung:** Lesart 1: Zwei Wochen sind erreicht, wenn die Verhandlung am gleichen Wochentag zwei Wochen später stattfindet. Lesart 2: Der Zeitraum muss „zwischen“ den beiden Tagen liegen, also volle 14 Tage dazwischen. `vorbereitungszeit` ist dann `offen`.
* **Die zwei Wochen enden an einem Wochenende oder Feiertag:** Lesart 1: Es ist eine Mindestdauer, auf den Wochentag kommt es nicht an. Lesart 2: Sie ist eine Frist (VwGH 88/14/0207), für die über § 56 Abs 2 auch § 108 Abs 3 BAO (`NOR12043881`) gilt; sie endet dann erst am nächsten Werktag. Bis dahin ist `vorbereitungszeit` `offen`.
* **Einzelbeamter nach dem Unzuständigkeitsbescheid, es stellt sich doch ein höherer Betrag heraus:** Lesart 1: Er entscheidet, aber höchstens mit dem Wertbetrag des § 125 Abs 2. Lesart 2: Er muss auch dann nach § 128 Abs 4 abbrechen. `offen`.
* **Fehlt die Information über die Folgen des Ausbleibens:** Das Gesetz nennt keine Folge. Lesart 1: Ordnungsvorschrift. Lesart 2: Ohne sie darf nicht in Abwesenheit verhandelt werden. `offen`.
* **Vertrauenspersonen bei mehreren Berechtigten:** „der Beschuldigte und die Nebenbeteiligten“ dürfen „zwei“ beiziehen. Lesart 1: zusammen zwei. Lesart 2: jeder zwei. Dazwischen `offen`.
* **Hochgradig Sprachbehinderte vor 2025, gehörlose und hörbehinderte Menschen vor 18. August 1999:** im Gesetz nicht genannt, aber ohne Dolmetscher kaum gehört. `offen`.

## Zeitlicher Bereich

* Die Funktionen gelten für Tage ab 1. Jänner 1986, wenn sie nicht `none` liefern. `deckelCent` und `ordnungsstrafe` beginnen 2002 (davor Schilling), `aufnahme` am 26. Juni 2002 (`NOR40032077`).
* Bis 2010 prüfte der Spruchsenat selbst die Zuständigkeit (`NOR40018924`). Der Verzicht des Amtsbeauftragten zählt seit 23. Oktober 2019 (`NOR40218694`); die Grenze von 10 000 Euro gilt seit 7. August 2020 (`NOR40224329`).
* § 126 nannte bis 17. August 1999 „Gebrechlichkeit“ statt „Behinderung“ (`NOR12043156`). Die Ordnungsstrafe betrug bis 28. Dezember 2007 höchstens 145 Euro (`NOR40024968`), seither 700 Euro (`NOR40093328`).
* Die Ausfertigung der Niederschrift gab es bis 2010 nur auf ein „spätestens unmittelbar nach Beginn der mündlichen Verhandlung gestelltes“ Verlangen (`NOR12043165`).

## Nicht modelliert

* Welche Fragen „unangemessen erscheinen“ (§ 128 Abs 2), Vertagung, Beiziehung von Sachverständigen vor dem Gutachten (§ 127 Abs 5): Das entscheidet der Verhandlungsleiter ohne weitere Voraussetzung.
* Die Aufbewahrung der Tonaufnahme bis zur Rechtskraft, die Beschreibung der Personalien in der Niederschrift, die Verhandlung vor dem Bundesfinanzgericht.
* Ob ein Umstand unter § 48a BAO fällt: Eingabe.
* Aus § 130: der Vortrag durch den Behördenbeisitzer, das Beweisantrags- und Fragerecht des Amtsbeauftragten und dass er keinen Strafantrag stellt (Abs 1 und 2). Das sind Ablaufregeln ohne eigene Rechtsfolge; die Redefolge mit dem Schlusswort ist modelliert (`redefolge`).
* Aus § 127 Abs 7: der Ausschluss des Rechtsmittels, wenn der Vorsitzende die Ordnungsstrafe verhängt, die Fortsetzung ohne den entfernten Beschuldigten und die „angemessene Frist“ für einen neuen Verteidiger, wenn der bisherige entfernt wurde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 125 bis 128, 130, 135 FinStrG (Vorladung, Verzicht, Abwesenheit, Öffentlichkeit, Ordnungsstrafe, Niederschrift), VwGH 2012/16/0123, 2002/16/0054, 91/16/0093, 89/16/0126, 92/14/0164 | `verlangen_genuegt_nicht_mehr`, `deckel_luecke_2019`, `finstrg_abwesenheit_beispiele`, `finstrg_vorbereitungszeit_beispiele`, `amtsbeauftragter_nie_zuletzt`

namespace AustrianLawLean.FinStrG.Verhandlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)
open Zustaendigkeit (Art Organ)

/-! ## Vor der Verhandlung (§ 125) -/

/-- Was nach der Vorlage der Akten an den Spruchsenat geschieht. -/
inductive Schritt where
  /-- Der Vorsitzende kann Ergänzungen des Untersuchungsverfahrens anordnen. -/
  | darfErgaenzen
  | verhandlungAnberaumen
  /-- Bescheid, dass die Voraussetzungen für den Spruchsenat fehlen; dagegen Beschwerde. -/
  | unzustaendigkeitsbescheid
  /-- Das Gericht ist zuständig; dafür gilt § 125 Abs 1 nicht (VwGH 92/14/0164), sondern § 54. -/
  | gerichtszustaendigkeit
  | offen
  deriving DecidableEq, Repr

/-- § 125 Abs 1 Satz 1 bis 3. `o`: das nach den Akten zuständige Organ; `ergaenzung`: Ergänzungen sind erforderlich. -/
def schrittNachAktenvorlage (o : Organ) (ergaenzung : Wertung) : Schritt :=
  match ergaenzung with
  | .ja => .darfErgaenzen
  | .offen => .offen
  | .nein =>
    match o with
    | .spruchsenatWertbetrag | .spruchsenatAufAntrag => .verhandlungAnberaumen
    | .finanzstrafbehoerde => .unzustaendigkeitsbescheid
    | .gericht => .gerichtszustaendigkeit

/-- Beispiele zu jedem Ausgang. -/
theorem finstrg_aktenvorlage_beispiele :
    schrittNachAktenvorlage .spruchsenatWertbetrag .nein = .verhandlungAnberaumen ∧ schrittNachAktenvorlage .spruchsenatAufAntrag .nein = .verhandlungAnberaumen ∧ schrittNachAktenvorlage .finanzstrafbehoerde .nein = .unzustaendigkeitsbescheid ∧
    schrittNachAktenvorlage .gericht .nein = .gerichtszustaendigkeit ∧ schrittNachAktenvorlage .finanzstrafbehoerde .ja = .darfErgaenzen ∧ schrittNachAktenvorlage .spruchsenatWertbetrag .offen = .offen := by
  decide

/-- § 125 Abs 1 Satz 3: Liegen zwischen der (letzten) Zustellung der Vorladungen und der Verhandlung wenigstens zwei Wochen, oder rechtfertigt der Fall eine Ausnahme von der Regel? Am 14. Tag nach der Zustellung `offen`, und wenn dieser ein freier Tag ist, bis zum nächsten Werktag (siehe Auslegung). -/
def vorbereitungszeit (k : AVG.Fristen.Kalender) (zustellung verhandlung : Datum) (ausnahme : Wertung) : Wertung :=
  let zeit : Wertung := if BAO.Fristen.fristEnde k (.wochen 2) zustellung < verhandlung.toTag then .ja else if zustellung.toTag + 14 ≤ verhandlung.toTag then .offen else .nein
  Wertung.oder zeit ausnahme

/-- Beispiele: Zustellung am 7. Jänner 2027, und am 23. Dezember 2026: Dann ist der 14. Tag der 6. Jänner, ein Feiertag, und erst eine Verhandlung ab 8. Jänner ist sicher spät genug. -/
theorem finstrg_vorbereitungszeit_beispiele :
    let z : Datum := ⟨2027, 1, 7⟩
    let v := vorbereitungszeit AVG.Fristen.kalender2026
    v z ⟨2027, 1, 20⟩ .nein = .nein ∧ v z ⟨2027, 1, 21⟩ .nein = .offen ∧ v z ⟨2027, 1, 22⟩ .nein = .ja ∧ v z ⟨2027, 1, 18⟩ .ja = .ja ∧ v z ⟨2027, 1, 18⟩ .offen = .offen ∧
    v ⟨2026, 12, 23⟩ ⟨2027, 1, 5⟩ .nein = .nein ∧ v ⟨2026, 12, 23⟩ ⟨2027, 1, 6⟩ .nein = .offen ∧ v ⟨2026, 12, 23⟩ ⟨2027, 1, 7⟩ .nein = .offen ∧ v ⟨2026, 12, 23⟩ ⟨2027, 1, 8⟩ .nein = .ja := by
  decide +kernel

/-- § 125 Abs 2 Satz 2: Wertbetrag in Cent, den die Finanzstrafbehörde der Strafe höchstens zugrunde legen darf, nachdem der Spruchsenat für unzuständig erklärt wurde. `none` vor 2002 (Schilling). -/
def deckelCent (tag : Datum) (a : Art) : Option Nat :=
  if !seit .euro2002 tag then none
  else some <| match a with
    | .sonstige => if seit .novelle2011 tag then 3300000 else 2200000
    | .eingangsAusgangsabgaben => if seit .senatsgrenze2020 tag then 1000000 else if seit .novelle2011 tag then 1500000 else 1100000

/-- Grenztage 1. Jänner 2002, 1. Jänner 2011 und 7. August 2020. -/
theorem finstrg_deckel_grenztage :
    deckelCent ⟨2001, 12, 31⟩ .sonstige = none ∧ deckelCent ⟨2002, 1, 1⟩ .sonstige = some 2200000 ∧ deckelCent ⟨2002, 1, 1⟩ .eingangsAusgangsabgaben = some 1100000 ∧ deckelCent ⟨2010, 12, 31⟩ .sonstige = some 2200000 ∧ deckelCent ⟨2010, 12, 31⟩ .eingangsAusgangsabgaben = some 1100000 ∧
    deckelCent ⟨2011, 1, 1⟩ .sonstige = some 3300000 ∧ deckelCent ⟨2011, 1, 1⟩ .eingangsAusgangsabgaben = some 1500000 ∧ deckelCent ⟨2020, 8, 6⟩ .eingangsAusgangsabgaben = some 1500000 ∧ deckelCent ⟨2020, 8, 7⟩ .eingangsAusgangsabgaben = some 1000000 := by
  decide +kernel

/-- **Satz:** Seit 7. August 2020 ist die Obergrenze für jede Abgabenart die Grenze, über der der Spruchsenat zuständig ist (§ 58 Abs 2 lit a). -/
theorem deckel_wie_senatsgrenze (tag : Datum) (h : seit .senatsgrenze2020 tag = true) (g : Zustaendigkeit.Grenzen) (hg : Zustaendigkeit.grenzenAm tag = some g) (a : Art) : deckelCent tag a = some (Zustaendigkeit.spruchsenatGrenzeCent g a) := by
  have hle : Datum.le (Geltung.Novelle.inkraft .senatsgrenze2020) tag = true := by
    have h' := h
    simp only [seit, Datum.lt, Datum.le] at h' ⊢
    simp at h' ⊢
    omega
  have h1 := Zustaendigkeit.seit_bleibt .euro2002 _ tag hle (by decide +kernel)
  have h2 := Zustaendigkeit.seit_bleibt .novelle2011 _ tag hle (by decide +kernel)
  have h3 := Zustaendigkeit.seit_bleibt .umsatzsteuerbetrug2019 _ tag hle (by decide +kernel)
  simp only [Zustaendigkeit.grenzenAm, h1, h2, h3, Bool.not_true, Bool.false_eq_true, ite_false] at hg
  split at hg <;> cases hg <;> cases a <;> simp [deckelCent, h, h1, h2, Zustaendigkeit.spruchsenatGrenzeCent, Zustaendigkeit.grenzenHeute]

/-- **Befund:** Vom 23. Juli 2019 bis 6. August 2020 lag die Obergrenze bei Eingangsabgaben über der Senatsgrenze; am Tag davor und am Tag danach stimmen beide überein. -/
theorem deckel_luecke_2019 :
    let senat (t : Datum) := (Zustaendigkeit.grenzenAm t).map (Zustaendigkeit.spruchsenatGrenzeCent · .eingangsAusgangsabgaben)
    let deckel (t : Datum) := deckelCent t .eingangsAusgangsabgaben
    deckel ⟨2019, 7, 22⟩ = senat ⟨2019, 7, 22⟩ ∧ senat ⟨2019, 7, 23⟩ = some 1000000 ∧ deckel ⟨2019, 7, 23⟩ = some 1500000 ∧ senat ⟨2020, 8, 6⟩ = some 1000000 ∧ deckel ⟨2020, 8, 6⟩ = some 1500000 ∧ deckel ⟨2020, 8, 7⟩ = senat ⟨2020, 8, 7⟩ := by
  decide +kernel

/-- Was der Einzelbeamte in seiner Verhandlung tut. -/
inductive Einzelbeamter where
  | entscheidet
  /-- Er bricht ab; der Fall geht an den Spruchsenat (§ 128 Abs 4). -/
  | bricht_ab
  | offen
  deriving DecidableEq, Repr

/-- § 128 Abs 4, § 125 Abs 2. `senatZustaendig`: Es stellt sich heraus, dass der Spruchsenat entscheiden müsste; `nachBescheid`: Der Spruchsenat wurde schon mit Bescheid für unzuständig erklärt. -/
def einzelbeamter (senatZustaendig nachBescheid : Bool) : Einzelbeamter := if !senatZustaendig then .entscheidet else if nachBescheid then .offen else .bricht_ab

/-- Ausgewiesen (alle Fälle). -/
theorem finstrg_einzelbeamter_faelle : einzelbeamter false false = .entscheidet ∧ einzelbeamter false true = .entscheidet ∧ einzelbeamter true false = .bricht_ab ∧ einzelbeamter true true = .offen := by
  decide

/-- Wer auf die mündliche Verhandlung verzichtet hat. -/
structure Verzichte where
  beschuldigter : Bool
  /-- Alle zugezogenen Nebenbeteiligten; `true` auch, wenn es keine gibt. -/
  nebenbeteiligte : Bool
  /-- `true` auch, wenn es keinen Amtsbeauftragten gibt (Verfahren vor dem Einzelbeamten). -/
  amtsbeauftragter : Bool
  deriving DecidableEq, Repr

/-- Findet eine mündliche Verhandlung statt? -/
inductive Durchfuehrung where
  | noetig
  | unterbleibt
  /-- Die Behörde kann davon absehen. -/
  | kannUnterbleiben
  deriving DecidableEq, Repr

/-- § 125 Abs 3. `einzustellen`: Das Verfahren ist einzustellen (`Untersuchungsverfahren.einstellen`). -/
def durchfuehrung (tag : Datum) (v : Verzichte) (einzustellen : Bool) : Durchfuehrung :=
  if v.beschuldigter && v.nebenbeteiligte && (v.amtsbeauftragter || !seit .datenschutzbeschwerde2019 tag) then .unterbleibt
  else if einzustellen then .kannUnterbleiben else .noetig

/-- Beispiele zu jedem Verzicht und Grenztag 23. Oktober 2019 für den Amtsbeauftragten. -/
theorem finstrg_verhandlungsverzicht_beispiele :
    let d := durchfuehrung ⟨2026, 12, 23⟩
    d ⟨true, true, true⟩ false = .unterbleibt ∧ d ⟨false, true, true⟩ false = .noetig ∧ d ⟨true, false, true⟩ false = .noetig ∧ d ⟨true, true, false⟩ false = .noetig ∧ d ⟨false, true, true⟩ true = .kannUnterbleiben ∧
    durchfuehrung ⟨2019, 10, 22⟩ ⟨true, true, false⟩ false = .unterbleibt ∧ durchfuehrung ⟨2019, 10, 23⟩ ⟨true, true, false⟩ false = .noetig := by
  decide +kernel

/-! ## Ohne den Beschuldigten (§ 126) -/

/-- Der Beschuldigte oder ein Nebenbeteiligter ist nicht gekommen. -/
structure Ausbleiben where
  /-- Die Vorladung wurde wirksam zugestellt. -/
  ladungWirksam : Bool
  /-- Krankheit, Behinderung oder ein anderes begründetes Hindernis hielt ihn ab. -/
  hindernis : Wertung
  /-- Das Hindernis war vor der Beschlussfassung bescheinigt oder der Behörde schon bekannt. -/
  bescheinigt : Bool
  /-- Die Vorladung nannte die Folgen des Ausbleibens. -/
  informiert : Bool
  /-- Sein voll vertretungsbefugter Verteidiger ist ausdrücklich einverstanden, ohne ihn zu verhandeln. -/
  verteidigerEinverstanden : Bool
  deriving DecidableEq, Repr

/-- § 126 mit VwGH 2012/16/0123, 2002/16/0054 und 91/16/0093: Darf ohne ihn verhandelt und entschieden werden? Die Pflicht zur Information gilt seit 20. Juli 2022. -/
def abwesenheitsverfahren (tag : Datum) (a : Ausbleiben) : Wertung :=
  if !a.ladungWirksam then .nein
  else if a.verteidigerEinverstanden then .ja
  else Wertung.und (Wertung.nicht (Wertung.und a.hindernis (Wertung.ofBool a.bescheinigt))) (if a.informiert || !seit .aufnahme2022 tag then .ja else .offen)

/-- Musterfall: ordentlich geladen, informiert, ohne Grund ausgeblieben. -/
def musterAusbleiben : Ausbleiben := ⟨true, .nein, false, true, false⟩

/-- Beispiele zu jeder Voraussetzung und Grenztag 20. Juli 2022. -/
theorem finstrg_abwesenheit_beispiele :
    let a := musterAusbleiben
    let v := abwesenheitsverfahren ⟨2026, 12, 23⟩
    v a = .ja ∧ v { a with ladungWirksam := false } = .nein ∧ v { a with hindernis := .ja, bescheinigt := true } = .nein ∧ v { a with hindernis := .ja } = .ja ∧ v { a with hindernis := .offen, bescheinigt := true } = .offen ∧
    v { a with hindernis := .ja, bescheinigt := true, verteidigerEinverstanden := true } = .ja ∧ v { a with ladungWirksam := false, verteidigerEinverstanden := true } = .nein ∧
    v { a with informiert := false } = .offen ∧ abwesenheitsverfahren ⟨2022, 7, 19⟩ { a with informiert := false } = .ja ∧ abwesenheitsverfahren ⟨2022, 7, 20⟩ { a with informiert := false } = .offen := by
  decide +kernel

/-! ## Dolmetscher, Öffentlichkeit, Vertrauenspersonen (§ 127 Abs 1 bis 4) -/

/-- Warum der Beschuldigte oder ein Nebenbeteiligter einen Dolmetscher braucht. -/
inductive Sprachbedarf where
  /-- Er kann die Verhandlungssprache nicht hinreichend. -/
  | sprache
  | gehoerlos
  | hochgradigHoerbehindert
  | stumm
  /-- Hochgradig sprachbehindert, aber nicht stumm. -/
  | hochgradigSprachbehindert
  deriving DecidableEq, Repr

/-- § 127 Abs 1 Satz 2: Ist ein Dolmetscher beizuziehen? Vor der ausdrücklichen Nennung `offen`. -/
def dolmetscherNoetig (tag : Datum) : Sprachbedarf → Wertung
  | .sprache => .ja
  | .gehoerlos | .hochgradigHoerbehindert => if seit .gehoerlos1999 tag then .ja else .offen
  | .stumm => if seit .uebersetzung2013 tag then .ja else .offen
  | .hochgradigSprachbehindert => if seit .sprachbehindert2025 tag then .ja else .offen

/-- Heute jeder Fall und die Grenztage 18. August 1999, 1. August 2013 und 1. Jänner 2025. -/
theorem finstrg_verhandlung_dolmetscher_beispiele :
    [Sprachbedarf.sprache, .gehoerlos, .hochgradigHoerbehindert, .stumm, .hochgradigSprachbehindert].map (dolmetscherNoetig ⟨2026, 12, 23⟩) = [.ja, .ja, .ja, .ja, .ja] ∧ dolmetscherNoetig ⟨1999, 8, 17⟩ .sprache = .ja ∧
    dolmetscherNoetig ⟨1999, 8, 17⟩ .gehoerlos = .offen ∧ dolmetscherNoetig ⟨1999, 8, 18⟩ .gehoerlos = .ja ∧ dolmetscherNoetig ⟨1999, 8, 18⟩ .hochgradigHoerbehindert = .ja ∧ dolmetscherNoetig ⟨2013, 7, 31⟩ .stumm = .offen ∧ dolmetscherNoetig ⟨2013, 8, 1⟩ .stumm = .ja ∧
    dolmetscherNoetig ⟨2024, 12, 31⟩ .hochgradigSprachbehindert = .offen ∧ dolmetscherNoetig ⟨2025, 1, 1⟩ .hochgradigSprachbehindert = .ja := by
  decide +kernel

/-- Gründe, die Öffentlichkeit der Verhandlung vor dem Spruchsenat auszuschließen. -/
structure Ausschlusslage where
  /-- Der Beschuldigte und alle zugezogenen Nebenbeteiligten verlangen es übereinstimmend. -/
  verlangen : Bool
  /-- Gerade jetzt müssen zur Aufklärung Umstände erörtert werden, die unter § 48a BAO fallen. -/
  geheimnis : Wertung
  /-- Der Beschuldigte ist bei der Verhandlung jugendlich (§ 1 Abs 1 Z 2 JGG). -/
  jugendlich : Bool
  /-- Der Ausschluss ist im Interesse des Jugendlichen geboten. -/
  jugendinteresse : Wertung
  deriving DecidableEq, Repr

/-- § 127 Abs 2 und 3: Ist die Verhandlung ohne Öffentlichkeit zu führen? `senat`: Es verhandelt ein Spruchsenat, sonst ein Einzelbeamter. -/
def nichtOeffentlich (tag : Datum) (senat : Bool) (l : Ausschlusslage) : Wertung :=
  if !senat then .ja
  else Wertung.oder (Wertung.ofBool (l.verlangen && !seit .geheimhaltung2025 tag)) <|
    Wertung.oder l.geheimnis (Wertung.und (Wertung.ofBool (l.jugendlich && seit .aufnahme2022 tag)) l.jugendinteresse)

/-- Kein Grund liegt vor. -/
def musterOeffentlich : Ausschlusslage := ⟨false, .nein, false, .nein⟩

/-- Beispiele zu jedem Grund und Grenztag 20. Juli 2022 für Jugendliche. -/
theorem finstrg_oeffentlichkeit_beispiele :
    let m := musterOeffentlich
    let n := nichtOeffentlich ⟨2026, 12, 23⟩ true
    n m = .nein ∧ nichtOeffentlich ⟨2026, 12, 23⟩ false m = .ja ∧ n { m with geheimnis := .ja } = .ja ∧ n { m with geheimnis := .offen } = .offen ∧ n { m with jugendlich := true, jugendinteresse := .ja } = .ja ∧ n { m with jugendlich := true } = .nein ∧ n { m with jugendinteresse := .ja } = .nein ∧
    nichtOeffentlich ⟨2022, 7, 19⟩ true { m with jugendlich := true, jugendinteresse := .ja } = .nein ∧ nichtOeffentlich ⟨2022, 7, 20⟩ true { m with jugendlich := true, jugendinteresse := .ja } = .ja := by
  decide +kernel

/-- **Befund:** Bis 31. August 2025 genügte das übereinstimmende Verlangen, seit 1. September 2025 nicht mehr. -/
theorem verlangen_genuegt_nicht_mehr :
    let v := { musterOeffentlich with verlangen := true }
    nichtOeffentlich ⟨2025, 8, 31⟩ true v = .ja ∧ nichtOeffentlich ⟨2025, 9, 1⟩ true v = .nein := by
  decide +kernel

/-- § 127 Abs 4: Dürfen zu einer nicht öffentlichen Verhandlung insgesamt `zahl` Vertrauenspersonen mitkommen? `berechtigte`: Zahl der Beschuldigten und Nebenbeteiligten; `geeignet`: Alle sind an der Sache unbeteiligt und kommen nicht als Zeugen oder Sachverständige in Betracht. -/
def vertrauenspersonen (berechtigte zahl : Nat) (geeignet : Bool) : Wertung :=
  if !geeignet then .nein else if zahl ≤ 2 then .ja else if zahl ≤ 2 * berechtigte then .offen else .nein

/-- Beispiele: allein und mit einem Mitbeschuldigten. -/
theorem finstrg_vertrauenspersonen_beispiele :
    vertrauenspersonen 1 2 true = .ja ∧ vertrauenspersonen 1 3 true = .nein ∧ vertrauenspersonen 1 1 false = .nein ∧ vertrauenspersonen 2 2 true = .ja ∧ vertrauenspersonen 2 3 true = .offen ∧ vertrauenspersonen 2 4 true = .offen ∧ vertrauenspersonen 2 5 true = .nein := by
  decide

/-! ## Ordnung im Saal (§ 127 Abs 6 bis 9) -/

/-- § 127 Abs 6 Satz 3 und Abs 7: Darf der Verhandlungsleiter den Beschuldigten aus dem Saal entfernen? Nach Abs 6 ausnahmsweise, während ein Mitbeschuldigter oder Zeuge vernommen wird (`vernehmung`; `ausnahmsfall`: Der Fall rechtfertigt die Ausnahme), nach Abs 7 wegen einer Störung nach erfolgloser Ermahnung und Androhung. `stoerung`: `none`, wenn er nicht stört.
    Dass er später zu informieren ist, ist eine eigene Pflicht (`mitteilungspflicht`) und keine Voraussetzung. -/
def entfernungErlaubt (vernehmung : Bool) (ausnahmsfall : Wertung) (stoerung : Option Zeugen.Stoerung) : Wertung :=
  Wertung.oder (Wertung.und (Wertung.ofBool vernehmung) ausnahmsfall) (Wertung.ofBool (stoerung.any fun s => s.ermahnt && s.angedroht))

/-- Beispiele zu jeder Voraussetzung beider Absätze. -/
theorem finstrg_entfernung_beispiele :
    entfernungErlaubt true .ja none = .ja ∧ entfernungErlaubt false .ja none = .nein ∧ entfernungErlaubt true .nein none = .nein ∧ entfernungErlaubt true .offen none = .offen ∧
    entfernungErlaubt false .nein (some ⟨true, true, false⟩) = .ja ∧ entfernungErlaubt false .nein (some ⟨true, false, false⟩) = .nein ∧ entfernungErlaubt false .nein (some ⟨false, true, false⟩) = .nein := by
  decide

/-- Weshalb der Beschuldigte aus dem Saal entfernt war. -/
inductive Entfernungsgrund where
  /-- Während der Vernehmung eines anderen (§ 127 Abs 6). -/
  | vernehmung
  /-- Wegen einer Störung (§ 127 Abs 7). -/
  | stoerung
  deriving DecidableEq, Repr

/-- § 127 Abs 6 Satz 4: Muss ihm der Verhandlungsleiter jetzt mitteilen, was in seiner Abwesenheit vorgebracht wurde? Ja, „sobald“ er wieder zugelassen und über das inzwischen Verhandelte vernommen ist (`wiederVernommen`). Der Satz gehört zu Abs 6; nach einer Störung sagt das Gesetz dazu nichts: `offen`. -/
def mitteilungspflicht (g : Entfernungsgrund) (wiederVernommen : Bool) : Wertung :=
  match g with
  | .vernehmung => Wertung.ofBool wiederVernommen
  | .stoerung => .offen

/-- Ausgewiesen (alle Fälle): Solange er draußen ist, ist die Pflicht noch nicht fällig, die Entfernung aber erlaubt. -/
theorem finstrg_mitteilung_faelle :
    mitteilungspflicht .vernehmung true = .ja ∧ mitteilungspflicht .vernehmung false = .nein ∧ (∀ w, mitteilungspflicht .stoerung w = .offen) ∧ entfernungErlaubt true .ja none = .ja := by
  decide

/-- § 127 Abs 7 und 8: Was darf der Verhandlungsleiter bei einer Störung als Nächstes? Gleiche Stufen wie nach § 112 BAO (`Zeugen.ordnungsstrafe`), mit eigenem Höchstbetrag: 145 Euro von 2002 bis 28. Dezember 2007, seither 700 Euro. `none` vor 2002. Wort entziehen und aus dem Saal weisen darf er nach der Androhung auch, und das auch bei Parteienvertretern. -/
def ordnungsstrafe (tag : Datum) (s : Zeugen.Stoerung) : Option Zeugen.Ordnungsfolge :=
  if !seit .euro2002 tag then none
  else match Zeugen.ordnungsstrafe s with
    | .strafeBis _ => some (.strafeBis (if seit .mindestgeldstrafe2007 tag then 700 else 145))
    | f => some f

/-- Beispiele zu jeder Stufe und Grenztage 1. Jänner 2002 und 29. Dezember 2007. -/
theorem finstrg_verhandlung_ordnungsstrafe_beispiele :
    let o := ordnungsstrafe ⟨2026, 12, 23⟩
    o ⟨false, false, false⟩ = some .ermahnen ∧ o ⟨true, false, false⟩ = some .androhen ∧ o ⟨true, true, false⟩ = some (.strafeBis 700) ∧ o ⟨true, true, true⟩ = some .anzeige ∧
    ordnungsstrafe ⟨2001, 12, 31⟩ ⟨true, true, false⟩ = none ∧ ordnungsstrafe ⟨2002, 1, 1⟩ ⟨true, true, false⟩ = some (.strafeBis 145) ∧ ordnungsstrafe ⟨2007, 12, 28⟩ ⟨true, true, false⟩ = some (.strafeBis 145) ∧ ordnungsstrafe ⟨2007, 12, 29⟩ ⟨true, true, false⟩ = some (.strafeBis 700) := by
  decide +kernel

/-- Aufnahmen in der Verhandlung. -/
inductive Aufnahme where
  /-- Fernsehen, Hörfunk, Film, Foto, auch Übertragungen. -/
  | fernsehenFilmFoto
  /-- Tonaufnahme; `angeordnet`: vom Verhandlungsleiter; `niederschrift`: um die Niederschrift abzufassen. -/
  | ton (angeordnet niederschrift : Bool)
  /-- Vernehmung eines Zeugen über Video (§ 56b); `angeordnet`: vom Verhandlungsleiter. -/
  | videovernehmung (angeordnet : Bool)
  deriving DecidableEq, Repr

/-- § 127 Abs 9: Ist die Aufnahme zulässig? `none`, solange das Gesetz sie nicht regelte (Aufnahmen vor 26. Juni 2002, Videovernehmung vor 15. August 2018). -/
def aufnahme (tag : Datum) : Aufnahme → Option Bool
  | .fernsehenFilmFoto => if seit .unter18 tag then some false else none
  | .ton a n => if seit .unter18 tag then some (a && n) else none
  | .videovernehmung a => if seit .milderung2018 tag then some a else none

/-- Beispiele und Grenztage. -/
theorem finstrg_verhandlung_aufnahme_beispiele :
    let a := aufnahme ⟨2026, 12, 23⟩
    a .fernsehenFilmFoto = some false ∧ a (.ton true true) = some true ∧ a (.ton false true) = some false ∧ a (.ton true false) = some false ∧ a (.videovernehmung true) = some true ∧ a (.videovernehmung false) = some false ∧
    aufnahme ⟨2002, 6, 25⟩ .fernsehenFilmFoto = none ∧ aufnahme ⟨2002, 6, 26⟩ .fernsehenFilmFoto = some false ∧ aufnahme ⟨2002, 6, 25⟩ (.ton true true) = none ∧ aufnahme ⟨2002, 6, 26⟩ (.ton true true) = some true ∧
    aufnahme ⟨2018, 8, 14⟩ (.videovernehmung true) = none ∧ aufnahme ⟨2018, 8, 15⟩ (.videovernehmung true) = some true := by
  decide +kernel

/-! ## Schlussvorträge (§ 130 Abs 2 und 3) -/

/-- Wer nach den Beweisaufnahmen vor dem Spruchsenat das Wort hat. -/
inductive Redner where
  | amtsbeauftragter
  /-- Der Beschuldigte und die Nebenbeteiligten; sie dürfen antworten, müssen aber nicht. -/
  | beschuldigterUndNebenbeteiligte
  /-- Der Beschuldigte allein, mit dem Schlusswort. -/
  | beschuldigter
  deriving DecidableEq, Repr

/-- § 130 Abs 2 und 3: Wer spricht nacheinander? `erwidert`: Der Amtsbeauftragte erwidert auf die Antwort. -/
def redefolge (erwidert : Bool) : List Redner := [.amtsbeauftragter, .beschuldigterUndNebenbeteiligte] ++ if erwidert then [.amtsbeauftragter, .beschuldigter] else []

/-- **Satz:** Der Amtsbeauftragte hat nie das letzte Wort. -/
theorem amtsbeauftragter_nie_zuletzt : redefolge true = [.amtsbeauftragter, .beschuldigterUndNebenbeteiligte, .amtsbeauftragter, .beschuldigter] ∧ redefolge false = [.amtsbeauftragter, .beschuldigterUndNebenbeteiligte] ∧ ∀ e, (redefolge e).getLast? ≠ some .amtsbeauftragter := by
  decide

/-! ## Beweise und Niederschrift (§ 128 Abs 3, § 135) -/

/-- § 128 Abs 3: Muss ein Beweis aus dem Untersuchungsverfahren in der Verhandlung wiederholt werden? Nur auf Antrag des Beschuldigten und nur, wenn er bei der Aufnahme nicht dabei war. -/
def beweisWiederholen (beantragt warDabei : Bool) : Bool := beantragt && !warDabei

/-- Ausgewiesen (alle Fälle). -/
theorem finstrg_beweiswiederholung : beweisWiederholen true false = true ∧ beweisWiederholen true true = false ∧ beweisWiederholen false false = false ∧ beweisWiederholen false true = false := by
  decide

/-- Teile der Niederschrift (§ 135 Abs 1 lit a bis g, Abs 2 letzter Satz). -/
inductive Niederschriftteil where
  | behoerdeUndLeitung
  | personalien
  | vertreter
  | tat
  | rechtfertigung
  | aussagenUndBeweise
  /-- Inhalt und wesentliche Gründe des verkündeten Erkenntnisses, sonst der Vorbehalt der schriftlichen Ausfertigung. -/
  | erkenntnis
  /-- Hinweis, dass nach § 56b über Video vernommen wurde. -/
  | videohinweis
  deriving DecidableEq, Repr

/-- § 135 Abs 1 und 2: Muss der Teil in der Niederschrift stehen? `verkuerzt`: Die Voraussetzungen der vereinfachten Ausfertigung nach § 141 Abs 3 liegen vor (seit 2011); `video`: Es wurde nach § 56b vernommen. Was schon im Akt steht, darf durch einen Hinweis ersetzt werden. -/
def niederschriftBraucht (tag : Datum) (verkuerzt video : Bool) : Niederschriftteil → Bool
  | .behoerdeUndLeitung | .personalien | .vertreter | .tat | .erkenntnis => true
  | .rechtfertigung | .aussagenUndBeweise => !(verkuerzt && seit .novelle2011 tag)
  | .videohinweis => video && seit .milderung2018 tag

/-- Volle und verkürzte Niederschrift, Grenztage 1. Jänner 2011 und 15. August 2018. -/
theorem finstrg_niederschrift_beispiele :
    let alle : List Niederschriftteil := [.behoerdeUndLeitung, .personalien, .vertreter, .tat, .rechtfertigung, .aussagenUndBeweise, .erkenntnis, .videohinweis]
    alle.map (niederschriftBraucht ⟨2026, 12, 23⟩ false false) = [true, true, true, true, true, true, true, false] ∧ alle.map (niederschriftBraucht ⟨2026, 12, 23⟩ true true) = [true, true, true, true, false, false, true, true] ∧
    niederschriftBraucht ⟨2010, 12, 31⟩ true false .rechtfertigung = true ∧ niederschriftBraucht ⟨2011, 1, 1⟩ true false .rechtfertigung = false ∧ niederschriftBraucht ⟨2018, 8, 14⟩ false true .videohinweis = false ∧ niederschriftBraucht ⟨2018, 8, 15⟩ false true .videohinweis = true := by
  decide +kernel

/-- § 135 Abs 3: Bekommt der Beschuldigte oder Nebenbeteiligte eine Ausfertigung der Niederschrift? Bis 2010 musste er sie spätestens unmittelbar nach Beginn der Verhandlung verlangen (`zuBeginn`). -/
def niederschriftBekommen (tag : Datum) (verlangt zuBeginn : Bool) : Bool := verlangt && (zuBeginn || seit .novelle2011 tag)

/-- Beispiele und Grenztag 1. Jänner 2011. -/
theorem finstrg_niederschrift_ausfertigung :
    niederschriftBekommen ⟨2026, 12, 23⟩ true false = true ∧ niederschriftBekommen ⟨2026, 12, 23⟩ false false = false ∧ niederschriftBekommen ⟨2010, 12, 31⟩ true false = false ∧ niederschriftBekommen ⟨2010, 12, 31⟩ true true = true ∧ niederschriftBekommen ⟨2011, 1, 1⟩ true false = true := by
  decide +kernel

end AustrianLawLean.FinStrG.Verhandlung
