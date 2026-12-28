import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Straßengesetz 2005: Gemeingebrauch, Sondernutzung, Wege für Fußgänger (§§ 26, 35 Abs 1 und 2, 37)

Fassung: RIS, Landesrecht Burgenland, Stichtag 27. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000352.
Geltende Dokumente: § 26 `LBG40005863` (seit 1. 10. 2005), § 35 `LBG40007624` (seit 10. 2. 2007), § 37 `LBG40005874` (seit 1. 10. 2005).
Zitate (RIS, Landesrecht Burgenland, Gesetzesnummer 20000352):
* **§ 26 Abs 1:** „Grundeigentümerinnen und Grundeigentümer von öffentlichen Privatstraßen, welche ihrer Art nach nur mit Fahrrädern, zu Fuß oder durch Tiere benützt werden können oder vorwiegend auf diese Weise benützt werden, haben zu dulden, dass Gemeinden oder Organisationen, deren satzungsgemäßer Zweck auch die Förderung des Wanderns oder Fremdenverkehrs ist, diese Wege im bisherigen Umfang erhalten und an solchen Wegen Wegweiser und Markierungszeichen anbringen.“
* **§ 26 Abs 4:** „Von den Bestimmungen der Abs. 1 bis 3 sind Grundstücke, die der forstwirtschaftlichen Nutzung unterliegen, ausgenommen.“
* **§ 35 Abs 2 letzter Satz:** „Die Kosten einer Änderung hat der Anschlussberechtigte zu tragen.“
* **§ 37 Abs 1 Satz 2:** „Jede gröbliche Verunreinigung oder Beschädigung der Straße ist verboten.“
* **§ 37 Abs 2 Satz 1 und 2:** „Jede Benützung der öffentlichen Straße für einen anderen als ihren bestimmungsgemäßen Zweck durch Einrichtungen unter, auf oder über dem Straßengrund (Sondernutzung), bedarf unbeschadet der straßenpolizeilichen und kraftfahrrechtlichen Bestimmungen, der Zustimmung der Straßenverwaltung. Ausgenommen von dieser Regelung sind politische Werbung sowie Dankadressen jeweils im Zeitraum von zehn Wochen vor bis zwei Wochen nach dem Wahltag oder dem Tag der Volksabstimmung.“
* **§ 37 Abs 2 Satz 4 und 5:** „Die Zustimmung ist zu versagen, wenn Schäden an der Straße zu befürchten sind oder künftige Bauvorhaben an der Straße erheblich erschwert würden. Insoweit solche Benützungsrechte an einer Straße vor ihrer Erklärung als öffentliche Straße begründet worden sind, bleiben sie im gleichen Umfang bestehen.“
* **§ 37 Abs 3 Satz 1:** „Die Straßenverwaltung kann - sofern dies nicht den ausdrücklichen Bedingungen der Zustimmung zur Benützung widerspricht - jederzeit, ohne Entschädigung zu leisten, eine entsprechende Abänderung der hergestellten Einrichtungen verlangen, falls dies wegen einer baulichen Umgestaltung der Straße oder aus Verkehrsrücksichten notwendig wird.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§§ 26 und 37 gelten in dieser Fassung seit 1. 10. 2005, § 35 seit 10. 2. 2007. `zustimmungsbedarf` nimmt den Tag der Benützung und sagt
`none` vor dem 1. 10. 2005; `anschlussAenderungKosten` sagt `none` vor dem 10. 2. 2007.

Die Funktionen mit dem Namen `…Am` nehmen den Stichtag; die gleichnamigen ohne `Am` geben nur den Inhalt der
modellierten Fassung wieder und sind nicht für frühere Fälle gedacht.

## Anschlüsse und Zufahrten (§ 35 Abs 1)

* **§ 35 Abs 1 Satz 1 bis 3:** „Anschlüsse von öffentlichen oder nicht öffentlichen Straßen sowie Anschlüsse von Zu- und Abfahrten zu
  einzelnen Grundstücken an Landesstraßen, Gemeindestraßen oder Güterwegen dürfen nur mit Zustimmung der jeweiligen Straßenverwaltung
  angelegt oder abgeändert werden. Die Zustimmung ist zu erteilen, wenn hiedurch für die Leistungsfähigkeit der Straße keine Nachteile zu
  erwarten sind und dies den in den §§ 7 und 8 enthaltenen Grundsätzen nicht widerspricht. Wird die Zustimmung nicht binnen sechs Wochen ab
  Einlangen des Ansuchens erteilt, entscheidet die Behörde auf Antrag über die Ausnahmebewilligung.“ Schweigen ist keine Zustimmung. Das Ende
  der sechs Wochen wird mit der Regel des Aufrufers verschoben; zwischen rechnerischem und verschobenem Ende ist der Stand `offen`.

## Lesarten

* **Wahlfenster (§ 37 Abs 2 Satz 2):** Zehn Wochen sind 70 Tage, zwei Wochen 14 Tage; beide Randtage zählen mit (Lesart: ‚im Zeitraum von …
  vor bis … nach‘ schließt sie ein). Es ist ein bloßer Zeitraum, ohne Verschiebung auf Werktage.
* **Die Ausnahme ist eine von ‚dieser Regelung‘** (der Zustimmungspflicht des Satzes 1). Sie befreit nicht von StVO und KFG: Für Werbung auf
  der Straße verlangt § 82 Abs 1 StVO eine Bewilligung der Behörde, und § 82 Abs 3 nimmt Wahlwerbeständer nicht aus
  (`StVO.Verkehrsfremd`). Suchen nach Rechtssätzen zu Wahlplakaten (LVwG ‚Wahlplakatständer § 82 StVO‘; VwGH ‚StVO 1960 §82‘ mit
  ‚Wahlwerbung‘ und ‚Plakatständer Gehsteig Bewilligung‘, 28. 12. 2026): je 0 Treffer.

## Rechtsprechung

Abfrage vom 27. 12. 2026 (nur Rechtssätze). Norm ‚Bgld StraßenG 2005‘ §§ 7, 10, 18, 26 (VwGH) sowie §§ 12, 14, 19, 35, 37, 41 (VwGH, auch ‚StraßenG Bgld 2005‘ §§ 12, 14, 37): 0 Treffer; Wortsuche ‚Straßengesetz Burgenland Sondernutzung‘ (VwGH, Justiz): 0. Die übrigen Paragraphen dieses Moduls wurden nicht einzeln abgefragt. Das Modell folgt dem Wortlaut.

## Nicht modelliert

* @nicht-modelliert 20000352/p37/abs2/satz3: Entgelt (‚kann‘), ohne Höhe
* @nicht-modelliert 20000352/p37/abs4: Kostenersatz für Haltestellen und Ausweichen (‚kann … abhängig machen‘), ohne Maß
* Ob eine Einrichtung der Straße bestimmungsgemäß ist, die Wegebeschränkungen der §§ 26 Abs 2 und 3 und die Verordnung.
* § 35 Abs 2 Satz 1 (Anpassung oder Entfernung durch die Behörde nach Abwägung) und Abs 3 (Beseitigung).
* @nicht-modelliert 20000352/p26/abs2: vorübergehende Beschränkung bei üblicher landwirtschaftlicher Nutzung
* @nicht-modelliert 20000352/p26/abs3: Beschränkungen durch Verordnung der Behörde (‚kann‘)
* @nicht-modelliert 20000352/p35/abs3: Beseitigung eines ohne Zustimmung herbeigeführten Zustands durch die Behörde
* Die Ausnahmebewilligung der Behörde selbst (Maßstab, Verfahren).
* @nicht-modelliert 20000352/p35/abs2/satz1: Zustimmung bei Änderung eines Anschlusses; gerechnet wird nur die Kostentragung (Satz 2).
* @nicht-modelliert 20000352/p37/abs1/satz1: Gemeingebrauch: Benützung im Rahmen der Widmung, Grundsatz ohne Eingaben.
* @nicht-modelliert 20000352/p37/abs3/satz2: Beseitigungsauftrag der Behörde auf Antrag, Verfahren.
-/

-- Modultabelle: §§ 26, 35 Abs 1 und 2, 37 Bgld. Straßengesetz 2005 (Sondernutzung, Wahlwerbung, Wege für Fußgänger) | `wahlwerbung_frei_gdw`, `sondernutzung_nie_erlaubt_bei_schaden`

namespace AustrianLawLean.BgldStrG.Benuetzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der modellierten Fassung der §§ 26 und 37. -/
def geltung : Datum := ⟨2005, 10, 1⟩

/-! ## § 37 Abs 2: Wahlwerbung -/

/-- **§ 37 Abs 2 Satz 2**: Liegt der Tag `t` im Zeitraum von zehn Wochen vor bis zwei Wochen nach dem Wahltag (oder Abstimmungstag)?
    @key 20000352/p37/abs2/satz2 -/
def imWahlfenster (wahltag t : Datum) : Bool :=
  decide (2000 ≤ wahltag.jahr) && decide (wahltag.toTag ≤ t.toTag + 70) && decide (t.toTag ≤ wahltag.toTag + 14)

/-- Was eine Einrichtung ist. -/
inductive Einrichtung where
  /-- Politische Werbung oder Dankadresse. -/
  | politischeWerbung
  /-- Jede andere Einrichtung unter, auf oder über dem Straßengrund. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ist die Zustimmung zur Sondernutzung nötig? -/
inductive Zustimmungsbedarf where
  /-- Kein Sondernutzungsfall: die Benützung entspricht dem bestimmungsgemäßen Zweck. -/
  | keineSondernutzung
  /-- Sondernutzung, aber ausgenommen (politische Werbung im Wahlfenster). -/
  | ausgenommen
  /-- Die Zustimmung der Straßenverwaltung ist erforderlich. -/
  | erforderlich
  deriving DecidableEq, Repr

/-- **§ 37 Abs 2 Satz 1 und 2**: Braucht die Einrichtung am Tag `t` die Zustimmung? `zweckfremd` sagt, ob die Straße für einen anderen als
    ihren bestimmungsgemäßen Zweck benützt wird; `wahltag` ist der Wahl- oder Abstimmungstag, falls es einen gibt, um den es geht.
    `none` vor dem 1. 10. 2005 und bei einem Wahltag vor 2000 für politische Werbung (die Tageszählung beginnt 2000).
    @key 20000352/p37/abs2/satz1 -/
def zustimmungsbedarf (zweckfremd : Bool) (e : Einrichtung) (wahltag : Option Datum) (t : Datum) : Option Zustimmungsbedarf :=
  if t.lt geltung then none
  else if !zweckfremd then some .keineSondernutzung
  else match e, wahltag with
    | .politischeWerbung, some w =>
      if w.jahr < 2000 then none else some (if imWahlfenster w t then .ausgenommen else .erforderlich)
    | _, _ => some .erforderlich

/-- **Politische Werbung ist genau im Wahlfenster zustimmungsfrei** (ab der modellierten Fassung). -/
theorem wahlwerbung_frei_gdw (w t : Datum) (h : t.lt geltung = false) :
    zustimmungsbedarf true .politischeWerbung (some w) t = some .ausgenommen ↔ imWahlfenster w t = true := by
  by_cases hw : w.jahr < 2000
  · have : ¬ 2000 ≤ w.jahr := by omega
    simp [zustimmungsbedarf, h, hw, imWahlfenster, this]
  · cases hb : imWahlfenster w t <;> simp [zustimmungsbedarf, h, hw, hb]

example : zustimmungsbedarf true .politischeWerbung (some ⟨2026, 6, 14⟩) ⟨2026, 4, 5⟩ = some .ausgenommen
    ∧ zustimmungsbedarf true .politischeWerbung (some ⟨2026, 6, 14⟩) ⟨2026, 4, 4⟩ = some .erforderlich
    ∧ zustimmungsbedarf true .politischeWerbung (some ⟨2026, 6, 14⟩) ⟨2026, 6, 28⟩ = some .ausgenommen
    ∧ zustimmungsbedarf true .politischeWerbung (some ⟨2026, 6, 14⟩) ⟨2026, 6, 29⟩ = some .erforderlich
    ∧ zustimmungsbedarf true .sonstige (some ⟨2026, 6, 14⟩) ⟨2026, 6, 14⟩ = some .erforderlich
    ∧ zustimmungsbedarf true .politischeWerbung none ⟨2026, 6, 14⟩ = some .erforderlich
    ∧ zustimmungsbedarf false .sonstige none ⟨2026, 6, 14⟩ = some .keineSondernutzung
    ∧ zustimmungsbedarf true .sonstige none ⟨2005, 9, 30⟩ = none
    ∧ zustimmungsbedarf true .politischeWerbung (some ⟨1999, 12, 19⟩) ⟨2006, 1, 1⟩ = none
    ∧ zustimmungsbedarf true .politischeWerbung (some ⟨2000, 1, 1⟩) ⟨2006, 1, 1⟩ = some .erforderlich := by decide +kernel
example : zustimmungsbedarf true .politischeWerbung (some ⟨2026, 6, 14⟩) ⟨2026, 6, 14⟩ = some .ausgenommen :=
  (wahlwerbung_frei_gdw _ _ (by decide)).2 (by decide +kernel)

/-! ## § 37 Abs 2 Satz 4 und 5, Abs 3 -/

/-- Ergebnis zur Erteilung der Zustimmung. -/
inductive Zustimmung where
  /-- Die Zustimmung ist zu versagen. -/
  | zuVersagen
  /-- Kein Versagungsgrund des Satzes 4; ob zuzustimmen ist, sagt das Gesetz nicht. -/
  | keinVersagungsgrund
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 37 Abs 2 Satz 4**: Versagung, wenn Schäden an der Straße zu befürchten sind **oder** künftige Bauvorhaben erheblich erschwert würden.
    @key 20000352/p37/abs2/satz4 -/
def sondernutzungZustimmung (schaeden bauvorhabenErschwert : Wertung) : Zustimmung :=
  match Wertung.oder schaeden bauvorhabenErschwert with
  | .ja => .zuVersagen
  | .nein => .keinVersagungsgrund
  | .offen => .offen

/-- **Sind Schäden zu befürchten, gibt es nie einen Fall ohne Versagungsgrund.** -/
theorem sondernutzung_nie_erlaubt_bei_schaden (b : Wertung) : sondernutzungZustimmung ja b = .zuVersagen := by
  cases b <;> rfl

example : sondernutzungZustimmung nein nein = .keinVersagungsgrund ∧ sondernutzungZustimmung nein ja = .zuVersagen
    ∧ sondernutzungZustimmung offen nein = .offen ∧ sondernutzungZustimmung ja offen = .zuVersagen := by decide

/-- **§ 37 Abs 2 Satz 5**: Bleibt ein Benützungsrecht bestehen, das vor der Erklärung zur öffentlichen Straße begründet wurde? Ja, im
    gleichen Umfang; für später begründete Rechte sagt der Satz nichts (`none`).
    @key 20000352/p37/abs2/satz5 -/
def altesRechtBleibt (begruendet erklaert : Datum) : Option Bool :=
  if begruendet.lt erklaert then some true else none

/-- **§ 37 Abs 3 Satz 1**: Darf die Straßenverwaltung ohne Entschädigung eine Änderung verlangen? Nur wenn die Notwendigkeit (bauliche
    Umgestaltung oder Verkehrsrücksichten) besteht und die ausdrücklichen Bedingungen der Zustimmung dem nicht widersprechen.
    @key 20000352/p37/abs3/satz1 -/
def aenderungVerlangbar (umbau verkehrsruecksichten : Wertung) (bedingungWidersprichtDem : Bool) : Wertung :=
  Wertung.und (Wertung.oder umbau verkehrsruecksichten) (Wertung.ofBool (!bedingungWidersprichtDem))

/-- **§ 37 Abs 1 Satz 2**: Gröbliche Verunreinigung oder Beschädigung ist verboten; für bloße Verschmutzung sagt der Satz nichts.
    @key 20000352/p37/abs1/satz2 -/
def verunreinigungVerboten (groeblich : Wertung) : Option Bool :=
  match groeblich with
  | .ja => some true
  | .nein => none
  | .offen => none

example : altesRechtBleibt ⟨1990, 1, 1⟩ ⟨2000, 1, 1⟩ = some true ∧ altesRechtBleibt ⟨2001, 1, 1⟩ ⟨2000, 1, 1⟩ = none
    ∧ aenderungVerlangbar ja nein false = ja ∧ aenderungVerlangbar nein nein false = nein
    ∧ aenderungVerlangbar ja ja true = nein ∧ aenderungVerlangbar offen nein false = offen
    ∧ verunreinigungVerboten ja = some true ∧ verunreinigungVerboten nein = none := by decide

/-! ## § 35 Abs 1 und 2: Kosten von Anschlüssen -/

/-- Wer die Kosten eines Anschlusses trägt. -/
inductive Kostentraeger where
  /-- Der Erhalter der angeschlossenen Straße oder des angeschlossenen Grundstücks. -/
  | erhalterDesAngeschlossenen
  /-- Der Anschlussberechtigte. -/
  | anschlussberechtigter
  deriving DecidableEq, Repr

/-- **§ 35 Abs 1 Satz 4**: Bau und Erhaltung eines Anschlusses und seine Änderungen zahlt der Erhalter der angeschlossenen Straße oder des
    Grundstücks; § 16 Abs 1 (Aufrechterhaltung der Verkehrsbeziehungen beim Straßenbau) bleibt unberührt, dann `none`. `none` auch vor dem
    10. 2. 2007.
    @key 20000352/p35/abs1/satz4 -/
def anschlussBaukosten (t : Datum) (vonStrassenbauUnterbrochen : Bool) : Option Kostentraeger :=
  if t.lt ⟨2007, 2, 10⟩ then none
  else if vonStrassenbauUnterbrochen then none
  else some .erhalterDesAngeschlossenen

/-- **§ 35 Abs 2 letzter Satz**: Wer eine Änderung des Anschlusses zahlt: der Anschlussberechtigte, wenn sie wegen geänderter Art oder
    geändertem Ausmaß der Benützung nötig ist (Abs 2), sonst der Erhalter des Angeschlossenen (Abs 1 Satz 4). `none`, wenn der Straßenbau die
    Zufahrt unterbricht (§ 16 Abs 1 bleibt unberührt).
    @key 20000352/p35/abs2/satz2 -/
def anschlussAenderungKosten (t : Datum) (wegenGeaenderterBenuetzung vonStrassenbauUnterbrochen : Bool) : Option Kostentraeger :=
  if t.lt ⟨2007, 2, 10⟩ then none
  else if vonStrassenbauUnterbrochen then none
  else some (if wegenGeaenderterBenuetzung then .anschlussberechtigter else .erhalterDesAngeschlossenen)

example : anschlussBaukosten ⟨2026, 1, 1⟩ false = some .erhalterDesAngeschlossenen ∧ anschlussBaukosten ⟨2026, 1, 1⟩ true = none
    ∧ anschlussBaukosten ⟨2007, 2, 9⟩ false = none ∧ anschlussAenderungKosten ⟨2007, 2, 10⟩ true false = some .anschlussberechtigter
    ∧ anschlussAenderungKosten ⟨2007, 2, 10⟩ false false = some .erhalterDesAngeschlossenen
    ∧ anschlussAenderungKosten ⟨2007, 2, 10⟩ false true = none ∧ anschlussAenderungKosten ⟨2007, 2, 9⟩ true false = none := by decide

/-! ## § 26: Wege, die nur mit Fahrrad, zu Fuß oder durch Tiere benützt werden -/

/-- **§ 26 Abs 1 und 4**: Muss der Grundeigentümer einer öffentlichen Privatstraße dulden, dass Wegweiser und Markierungen angebracht werden?
    Nur an Wegen, die nur oder vorwiegend mit Fahrrad, zu Fuß oder durch Tiere benützt werden (`radFussTier`), für eine Gemeinde oder eine
    Organisation, deren satzungsgemäßer Zweck auch Wandern oder Fremdenverkehr fördert, und nicht auf forstlich genutzten Grundstücken.
    Beschränkungen der Wegefreiheit durch Verordnung der Behörde (Abs 3) bleiben vorbehalten und sind nicht geprüft.
    @key 20000352/p26/abs1
    @key 20000352/p26/abs4 -/
def markierungZuDulden (oeffentlichePrivatstrasse radFussTier gemeindeOderWanderverein forstlich : Bool) : Bool :=
  oeffentlichePrivatstrasse && radFussTier && gemeindeOderWanderverein && !forstlich

/-- **§ 26 Abs 1 und 4**: Dasselbe für die Erhaltung des Weges; sie ist nur im bisherigen Umfang zu dulden.
    @key 20000352/p26/abs1
    @key 20000352/p26/abs4 -/
def wegeerhaltungZuDulden (oeffentlichePrivatstrasse radFussTier gemeindeOderWanderverein imBisherigenUmfang forstlich : Bool) : Bool :=
  markierungZuDulden oeffentlichePrivatstrasse radFussTier gemeindeOderWanderverein forstlich && imBisherigenUmfang

/-- **Auf forstlich genutzten Grundstücken besteht die Duldungspflicht nie.** -/
theorem forst_nie (a b c d : Bool) : wegeerhaltungZuDulden a b c d true = false ∧ markierungZuDulden a b c true = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> exact ⟨rfl, rfl⟩

example : wegeerhaltungZuDulden true true true true false = true ∧ wegeerhaltungZuDulden true true true true true = false
    ∧ wegeerhaltungZuDulden true false true true false = false ∧ wegeerhaltungZuDulden true true false true false = false
    ∧ wegeerhaltungZuDulden true true true false false = false ∧ wegeerhaltungZuDulden false true true true false = false
    ∧ markierungZuDulden true true true false = true ∧ markierungZuDulden true true false false = false := by decide
example : wegeerhaltungZuDulden true true true true true = false := (forst_nie _ _ _ _).1

/-! ## § 35 Abs 1: Zustimmung zu Anschlüssen -/

/-- **§ 35 Abs 1 Satz 2**: Ist die Zustimmung zu erteilen? Keine Nachteile für die Leistungsfähigkeit der Straße **und** kein Widerspruch zu
    den Grundsätzen der §§ 7 und 8.
    @key 20000352/p35/abs1/satz2 -/
def zustimmungGeboten (keineNachteile grundsaetzeNichtWidersprochen : Wertung) : Wertung :=
  Wertung.und keineNachteile grundsaetzeNichtWidersprochen

/-- Stand eines Ansuchens um Zustimmung zu einem Anschluss. -/
inductive Anschlussstand where
  /-- Die Straßenverwaltung hat zugestimmt: Der Anschluss darf angelegt werden. -/
  | zugestimmt
  /-- Noch keine Zustimmung, die sechs Wochen laufen: nicht anlegen. -/
  | wartenOhneZustimmung
  /-- Sechs Wochen ohne Zustimmung: Antrag an die Behörde auf Ausnahmebewilligung; ohne Zustimmung oder Bewilligung nicht anlegen. -/
  | antragAnBehoerde
  /-- Zwischen rechnerischem und verschobenem Fristende. -/
  | offen
  deriving DecidableEq, Repr

/-- Die sechs Wochen des § 35 Abs 1 in Tagen. -/
def anschlussFristTage : Nat := 42

/-- Ab diesem Tag gilt § 35 in der modellierten Fassung. -/
def geltung35 : Datum := ⟨2007, 2, 10⟩

/-- **§ 35 Abs 1 Satz 1 und 3**: Stand am Tag `stichtag` eines am Tag `einlangen` eingelangten Ansuchens; `zustimmungAm`: Tag der Zustimmung
    der Straßenverwaltung, `none`: keine erteilt (auch bei Ablehnung). `none` für ein Einlangen vor dem 10. 2. 2007 oder einen Stichtag vor dem
    Einlangen.
    @key 20000352/p35/abs1/satz1
    @key 20000352/p35/abs1/satz3 -/
def anschlussStand (r : Grundlagen.Fristende.Regel) (k : Grundlagen.Fristende.Fristkalender) (einlangen stichtag : Datum)
    (zustimmungAm : Option Datum) : Option Anschlussstand :=
  if einlangen.lt geltung35 || stichtag.lt einlangen then none
  else
    let ende := einlangen.toTag + anschlussFristTage
    let spaet := max ende (r.ende k ende).spaet
    some (if zustimmungAm.any (fun z => !Datum.lt stichtag z) then .zugestimmt
      else if stichtag.toTag ≤ ende then .wartenOhneZustimmung
      else if spaet < stichtag.toTag then .antragAnBehoerde
      else .offen)

/-- Befund: Schweigen ist keine Zustimmung: Ohne Zustimmung ist der Stand nie `zugestimmt`, so lange auch gewartet wird. -/
theorem schweigen_ist_keine_zustimmung (r : Grundlagen.Fristende.Regel) (k : Grundlagen.Fristende.Fristkalender) (e s : Datum) :
    anschlussStand r k e s none ≠ some .zugestimmt := by
  unfold anschlussStand
  split
  · simp
  · simp only [Option.any_none, Bool.false_eq_true, ite_false, ne_eq, Option.some.injEq]
    split
    · simp
    · split <;> simp

/-- Beispiele: Einlangen am 2. März 2026, sechs Wochen bis 13. April: am 13. April noch warten, am 14. April Antrag an die Behörde; mit
    Zustimmung am 10. April ab diesem Tag zugestimmt. Fällt das Ende auf den 24. Dezember (Einlangen 12. November 2026), ist der Stand in den
    Tagen danach offen (§ 33 Abs 2 AVG). -/
example :
    anschlussStand Grundlagen.Fristende.Regel.avg33 Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ none = some .wartenOhneZustimmung ∧
    anschlussStand Grundlagen.Fristende.Regel.avg33 Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ none = some .antragAnBehoerde ∧
    anschlussStand Grundlagen.Fristende.Regel.avg33 Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 9⟩ (some ⟨2026, 4, 10⟩) =
      some .wartenOhneZustimmung ∧
    anschlussStand Grundlagen.Fristende.Regel.avg33 Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 10⟩ (some ⟨2026, 4, 10⟩) =
      some .zugestimmt ∧
    anschlussStand Grundlagen.Fristende.Regel.avg33 Grundlagen.Fristende.kalender2026 ⟨2026, 11, 12⟩ ⟨2026, 12, 28⟩ none = some .offen ∧
    anschlussStand Grundlagen.Fristende.Regel.avg33 Grundlagen.Fristende.kalender2026 ⟨2026, 11, 12⟩ ⟨2026, 12, 29⟩ none = some .antragAnBehoerde ∧
    anschlussStand Grundlagen.Fristende.Regel.avg33 Grundlagen.Fristende.kalender2026 ⟨2007, 2, 9⟩ ⟨2007, 3, 9⟩ none = none ∧
    anschlussStand Grundlagen.Fristende.Regel.avg33 Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ none = none ∧
    zustimmungGeboten .ja .ja = .ja ∧ zustimmungGeboten .ja .nein = .nein ∧ zustimmungGeboten .offen .ja = .offen := by
  decide +kernel

/-! ## Mit Stichtag -/

/-- Ab diesem Tag sagen die Funktionen mit Stichtag etwas. -/
def inkraftAb : Datum := ⟨2005, 10, 1⟩

/-- Das Ergebnis der modellierten Fassung am Tag `stichtag`; `none` davor. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α := if stichtag.lt inkraftAb then none else some x

/-- **Vor dem Geltungsbeginn sagt das Modell nichts.** -/
theorem vorher_nichts_bgld_benuetzung {α : Type} (stichtag : Datum) (x : α) (h : stichtag.lt inkraftAb = true) : amStichtag stichtag x = none := by
  simp [amStichtag, h]

/-- **§ 37 Abs 2 Satz 4**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def sondernutzungZustimmungAm (stichtag : Datum) (schaeden bauvorhabenErschwert : Wertung) : Option (Zustimmung) := amStichtag stichtag (sondernutzungZustimmung schaeden bauvorhabenErschwert)

/-- **§ 37 Abs 3**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def aenderungVerlangbarAm (stichtag : Datum) (umbau verkehrsruecksichten : Wertung) (bedingungWidersprichtDem : Bool) : Option (Wertung) := amStichtag stichtag (aenderungVerlangbar umbau verkehrsruecksichten bedingungWidersprichtDem)

/-- **§ 26 Abs 1 und 4**, Markierung. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def markierungZuDuldenAm (stichtag : Datum) (oeffentlichePrivatstrasse radFussTier gemeindeOderWanderverein forstlich : Bool) : Option Bool :=
  amStichtag stichtag (markierungZuDulden oeffentlichePrivatstrasse radFussTier gemeindeOderWanderverein forstlich)

example : markierungZuDuldenAm ⟨2005, 9, 30⟩ true true true false = none ∧ markierungZuDuldenAm ⟨2005, 10, 1⟩ true true true false = some true := by
  decide

/-- **§ 26 Abs 1 und 4**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def wegeerhaltungZuDuldenAm (stichtag : Datum) (oeffentlichePrivatstrasse radFussTier gemeindeOderWanderverein imBisherigenUmfang forstlich : Bool) : Option (Bool) := amStichtag stichtag (wegeerhaltungZuDulden oeffentlichePrivatstrasse radFussTier gemeindeOderWanderverein imBisherigenUmfang forstlich)

example : sondernutzungZustimmungAm ⟨2005, 9, 30⟩ .ja .nein = none ∧ sondernutzungZustimmungAm ⟨2005, 10, 1⟩ .ja .nein = some (Zustimmung.zuVersagen) := by decide
example : aenderungVerlangbarAm ⟨2005, 9, 30⟩ .ja .nein false = none ∧ aenderungVerlangbarAm ⟨2005, 10, 1⟩ .ja .nein false = some (Wertung.ja) := by decide
example : wegeerhaltungZuDuldenAm ⟨2005, 9, 30⟩ true true true true false = none ∧ wegeerhaltungZuDuldenAm ⟨2005, 10, 1⟩ true true true true false = some (true) := by decide

end AustrianLawLean.BgldStrG.Benuetzung
