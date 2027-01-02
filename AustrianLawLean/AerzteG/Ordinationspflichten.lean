import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Werbung, Zuweisung, Zeugnisse, Ordinationsstätte, Notfallarzneimittel (§§ 53, 55 bis 58, § 54)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 53 (`NOR40022870`), § 54 (`NOR40217871`), § 55 (`NOR12142693`), § 56 (`NOR40049279`), § 57 (`NOR12142695`), § 58 (`NOR40114442`). Die Gründe für eine Offenbarung und die Anzeigepflicht (§ 54 Abs 1 bis 6) stehen in
`AerzteG.Verschwiegenheit`.

Zitate:
* **§ 53 Abs 2 ÄrzteG:** „Der Arzt darf keine Vergütungen für die Zuweisung von Kranken an ihn oder durch ihn sich oder
  einem anderen versprechen, geben, nehmen oder zusichern lassen. Rechtsgeschäfte, die gegen dieses Verbot verstoßen,
  sind nichtig. Leistungen aus solchen Rechtsgeschäften können zurückgefordert werden.“
* **§ 55 ÄrzteG:** „Ein Arzt darf ärztliche Zeugnisse nur nach gewissenhafter ärztlicher Untersuchung und nach genauer
  Erhebung der im Zeugnis zu bestätigenden Tatsachen nach seinem besten Wissen und Gewissen ausstellen.“
* **§ 56 Abs 3 ÄrzteG:** „Kommt bei der Überprüfung zutage, daß Mißstände vorliegen, die für das Leben und die Gesundheit
  von Patienten eine Gefahr mit sich bringen können, ist die Sperre der Ordinationsstätte bis zur Behebung dieser Mißstände
  von der Bezirksverwaltungsbehörde zu verfügen.“

## Rechtsprechung

* **OGH RS0108834** (4Ob319/97h und andere): »§ 25 ÄrzteG enthält, anders als § 25 ÄrzteG alte Fassung, kein absolutes
  Werbeverbot. Nur unsachliche, unwahre und das Standesansehen beeinträchtigende Informationen werden untersagt.« (Die
  alte Zählung § 25 ist heute § 53.)
* **OGH RS0089509** (4Ob73/95 und andere): marktschreierische Reklame ist Ärzten schon deshalb untersagt, weil diese Art
  der Werbung mit dem Standesansehen unvereinbar ist.
* **OGH RS0130682** (4Ob254/15d und andere): »Eine Verletzung standesrechtlicher Werberegeln ist nur dann unlauter, wenn
  sie auf einer unvertretbaren Rechtsansicht beruht.«
* **OGH RS0124011** (4Ob139/08g, zu § 57): »Dass es dem Arzt, dem eine Hausapotheke nicht bewilligt wurde, verboten
  wäre, Arzneimittel vorrätig zu halten, die er zur Erfüllung eines Behandlungsvertrags benötigt und in einer Apotheke
  erworben hat, ist §57 ÄrzteG nicht zu entnehmen.« Passt zu `notfallvorratPflicht`: die Pflicht nennt nur den
  Erste-Hilfe-Vorrat.
* **VwGH Ra 2023/09/0140** (2024-09-03): »Ein für eine bestimmte Person ausgestelltes ärztliches Gutachten, mit dem das
  Risiko einer konkreten Impfung für eine individuelle Patientin beurteilt werden soll, ist von § 55 ÄrzteG 1998
  umfasst«.

## Annahmen

* „Unsachlich“, „unwahr“, „das Standesansehen beeinträchtigend“, „angemessene Frist“, „Gefahr“ und „gewissenhaft“ sind
  Wertungen.

## Nicht modelliert

Die Verordnungen der Ärztekammer (Werbung, Bezeichnung der Ordination) und die Verordnung über die Arzneimittelvorräte.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p53/abs4: Verordnungsermächtigung der Ärztekammer`
* `@nicht-modelliert 10011138/p56/abs4/satz2: Verordnungsermächtigung der Ärztekammer`
* `@nicht-modelliert 10011138/p56/abs2/satz2: Beiziehung eines Kammervertreters`
* `@nicht-modelliert 10011138/p57/abs2: Verordnungsermächtigung`
* `@nicht-modelliert 10011138/p57/abs3: Anwendung von § 31 Abs 3 Apothekengesetz`
* `@nicht-modelliert 10011138/p58/t1: Gutachten der nach dem Berufssitz zuständigen Ärztekammer über die Angemessenheit der Vergütung`
-/

-- Modultabelle: §§ 53 bis 58 ÄrzteG (Werbung, Zuweisungsverbot, Zeugnisse, Ordination, Notfallvorrat) | `aerzteg_werbung_verboten_wenn_unsachlich_oder_unwahr`, `aerzteg_zuweisungsprovision_nichtig`, `aerzteg_sperre_bei_gefahr`

namespace AustrianLawLean.AerzteG.Ordinationspflichten

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Werbung und Zuweisung (§ 53) -/

/-- @key 10011138/p53/abs1
    § 53 Abs 1: Ist die Information verboten? Ja, wenn sie unsachlich, unwahr oder dem Standesansehen abträglich ist. Ist
    keines davon der Fall, sagt diese Bestimmung nichts (die Werberichtlinie kann enger sein): offen. -/
def informationVerboten (unsachlich unwahr standesansehenBeeintraechtigend : Wertung) : Wertung :=
  if unsachlich == .ja || unwahr == .ja || standesansehenBeeintraechtigend == .ja then .ja else .offen

/-- @key 10011138/p53/abs2/satz1, 10011138/p53/abs3
    § 53 Abs 2 und 3: Vergütung für die Zuweisung von Kranken ist verboten, auch Gruppenpraxen und jeder anderen Person. -/
def zuweisungsverguetungVerboten (verguetungFuerZuweisung : Bool) : Wertung :=
  if verguetungFuerZuweisung then .ja else .offen

/-- @key 10011138/p53/abs2/satz2, 10011138/p53/abs2/satz3
    § 53 Abs 2: Ein solches Rechtsgeschäft ist nichtig, und geleistete Vergütungen können zurückgefordert werden. -/
def zurueckforderbar (geschaeftGegenVerbot geleistet : Bool) : Wertung :=
  if geschaeftGegenVerbot && geleistet then .ja else .offen

/-! ## Verschwiegenheit, ergänzend (§ 54 Abs 3 Satz 2 und 3, Abs 6 Satz 2) -/

/-- @key 10011138/p54/abs3/satz2
    § 54 Abs 3: Auftragsverarbeiter dürfen die Abrechnungsdaten nur so speichern, dass Betroffene weder bestimmt noch
    mit hoher Wahrscheinlichkeit bestimmbar sind. -/
def speicherungZulaessig (bestimmbar : Bool) : Wertung := if bestimmbar then .nein else .offen

/-- @key 10011138/p54/abs3/satz3
    § 54 Abs 3: An die Ärztekammer nur mit Zustimmung des Verantwortlichen und auf ihr Verlangen. -/
def weitergabeAnKammer (zustimmungVerantwortlicher verlangenDerKammer : Bool) : Bool :=
  zustimmungVerantwortlicher && verlangenDerKammer

/-- @key 10011138/p54/abs6/satz2
    § 54 Abs 6: Bei vorsätzlich begangener schwerer Körperverletzung ist auf Opferschutzeinrichtungen hinzuweisen. -/
def opferschutzHinweisNoetig (vorsaetzlicheSchwereKoerperverletzung : Bool) : Wertung :=
  if vorsaetzlicheSchwereKoerperverletzung then .ja else .offen

/-! ## Zeugnisse (§ 55) -/

/-- @key 10011138/p55/t1
    § 55: Ein Zeugnis nur nach gewissenhafter Untersuchung und genauer Erhebung der Tatsachen, nach bestem Wissen und
    Gewissen. Fehlt eines davon: nein; liegen beide vor, bleibt die Wahrheit nach bestem Wissen offen. -/
def zeugnisZulaessig (gewissenhaftUntersucht tatsachenGenauErhoben : Bool) : Wertung :=
  if gewissenhaftUntersucht && tatsachenGenauErhoben then .offen else .nein

/-! ## Ordinationsstätte (§ 56) -/

/-- @key 10011138/p56/abs1/satz1, 10011138/p56/abs1/z1-3, 10011138/p56/abs4/satz1
    § 56 Abs 1 und 4: Hygienisch, nach den Qualitätsstandards betrieben, außen bezeichnet, ohne die Interessen des
    Berufsstands zu beeinträchtigen. -/
def ordinationOrdnungsgemaess (hygienisch qualitaetsstandards bezeichnet bezeichnungBeeintraechtigtStand : Bool) : Bool :=
  hygienisch && qualitaetsstandards && bezeichnet && !bezeichnungBeeintraechtigtStand

/-- @key 10011138/p56/abs2/satz1
    § 56 Abs 2: Der Amtsarzt muss überprüfen, wenn Umstände die Annahme rechtfertigen, dass die Hygiene fehlt. -/
def amtsarztUeberpruefungGeboten (umstaendeSprechenFuerHygienemangel : Bool) : Wertung :=
  if umstaendeSprechenFuerHygienemangel then .ja else .offen

/-- @key 10011138/p56/abs2/satz3
    § 56 Abs 2: Bei Hygienemangel ist die Behebung binnen angemessener Frist aufzutragen. -/
def behebungAufzutragen (entsprichtNichtHygiene : Bool) : Wertung := if entsprichtNichtHygiene then .ja else .offen

/-- @key 10011138/p56/abs3
    § 56 Abs 3: Bringen Mißstände eine Gefahr für Leben und Gesundheit (Wertung), verfügt die
    Bezirksverwaltungsbehörde die Sperre bis zur Behebung; ist behoben, verlangt die Stelle keine Sperre mehr. -/
def sperreGeboten (missstaendeMitGefahr : Wertung) (behoben : Bool) : Wertung :=
  if behoben then .nein else missstaendeMitGefahr

/-! ## Notfallarzneimittel (§ 57) -/

/-- @key 10011138/p57/abs1
    § 57 Abs 1: Auch ohne Hausapothekenbewilligung sind die für die Erste Hilfe nach Art der Praxis und örtlichen
    Verhältnissen nötigen Arzneimittel vorrätig zu halten. Für jemanden ohne Praxis sagt die Stelle nichts. -/
def notfallvorratPflicht (hatPraxis : Bool) : Wertung := if hatPraxis then .ja else .offen

/-! ## Befunde -/

/-- Unsachliche oder unwahre Werbung ist verboten; sonst sagt § 53 nichts. -/
theorem aerzteg_werbung_verboten_wenn_unsachlich_oder_unwahr :
    informationVerboten .ja .nein .nein = .ja ∧ informationVerboten .nein .ja .nein = .ja ∧
    informationVerboten .nein .nein .ja = .ja ∧ informationVerboten .nein .nein .nein = .offen ∧
    informationVerboten .offen .nein .nein = .offen := by
  decide

/-- Zuweisungsprovisionen sind verboten, nichtig und rückforderbar. -/
theorem aerzteg_zuweisungsprovision_nichtig :
    zuweisungsverguetungVerboten true = .ja ∧ zurueckforderbar true true = .ja ∧ zurueckforderbar true false = .offen ∧
    zurueckforderbar false true = .offen := by
  decide

/-- Bei Gefahr für Leben oder Gesundheit ist die Ordination zu sperren. -/
theorem aerzteg_sperre_bei_gefahr :
    sperreGeboten .ja false = .ja ∧ sperreGeboten .nein false = .nein ∧ sperreGeboten .offen false = .offen ∧
    sperreGeboten .ja true = .nein := by
  decide

example :
    zuweisungsverguetungVerboten false = .offen ∧ speicherungZulaessig true = .nein ∧
    speicherungZulaessig false = .offen ∧ weitergabeAnKammer true true = true ∧ weitergabeAnKammer true false = false ∧
    weitergabeAnKammer false true = false ∧ opferschutzHinweisNoetig true = .ja ∧
    opferschutzHinweisNoetig false = .offen ∧ zeugnisZulaessig true true = .offen ∧ zeugnisZulaessig true false = .nein ∧
    zeugnisZulaessig false true = .nein ∧ ordinationOrdnungsgemaess true true true false = true ∧
    ordinationOrdnungsgemaess false true true false = false ∧ ordinationOrdnungsgemaess true false true false = false ∧
    ordinationOrdnungsgemaess true true false false = false ∧ ordinationOrdnungsgemaess true true true true = false ∧
    amtsarztUeberpruefungGeboten true = .ja ∧ amtsarztUeberpruefungGeboten false = .offen ∧
    behebungAufzutragen true = .ja ∧ behebungAufzutragen false = .offen ∧ notfallvorratPflicht true = .ja ∧
    notfallvorratPflicht false = .offen := by
  decide

end AustrianLawLean.AerzteG.Ordinationspflichten
