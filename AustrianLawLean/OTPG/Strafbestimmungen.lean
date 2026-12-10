import AustrianLawLean.OTPG.Grundsaetze
import AustrianLawLean.OTPG.Verstorbene
import AustrianLawLean.OTPG.Lebendspende

/-!
# Verwaltungsstrafen nach dem OTPG (§ 18 OTPG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Organtransplantationsgesetz (OTPG,
Gesetzesnummer 20008119): § 18 (`NOR40277947`, geltend ab 12. Juni 2026).

Zitate:
* **§ 18 Abs 1 OTPG** (Einleitung und Schluss): „Wer 1. entgegen § 11 Abs. 1 vor der Entnahme keine
  Charakterisierung des Organs oder der Spenderin/des Spenders durchführt […] 7. als Entnahmeeinheit
  oder Transplantationszentrum gegen die Berichtspflicht nach § 15 Abs. 1 verstößt, begeht eine
  Verwaltungsübertretung und ist mit Geldstrafe bis zu 7 270 Euro zu bestrafen.“
* **§ 18 Abs 2 OTPG** (Z 1 bis 12): „Wer 1. Spenderinnen/Spendern von Organen oder dritten Personen
  entgegen § 4 Abs. 2 einen finanziellen Gewinn oder vergleichbaren Vorteil zukommen lässt oder
  verspricht, 2. für den Bedarf an Organen oder deren Verfügbarkeit entgegen § 4 Abs. 4 wirbt, einen
  finanziellen Gewinn oder vergleichbaren Vorteil in Aussicht stellt oder erzielt, oder für Organe als
  Gegenstand eines Rechtsgeschäfts, das auf Gewinn gerichtet ist, oder für Dienstleistungen im
  Zusammenhang mit der auf Gewinn gerichteten Vermittlung von Organen wirbt, 3. entgegen § 4 Abs. 5
  Rechtsgeschäfte abschließt, die Organe oder deren Vermittlung zum Gegenstand haben und auf Gewinn
  gerichtet sind, 4. entgegen § 5 Abs. 1 eine Entnahme vornimmt, obwohl eine Erklärung vorliegt, mit
  der die/der Verstorbene/Verstorbene oder, vor deren/dessen Tod, ihr/sein gesetzlicher Vertreter eine
  Organspende ausdrücklich abgelehnt hat, 5. entgegen § 5 Abs. 1 eine die Pietät verletzende
  Verunstaltung einer Leiche herbeiführt, 6. gegen § 5 Abs. 3 verstößt, 7. als Entnahmeeinheit entgegen
  § 7 vor der Entnahme von Organen bei Verstorbenen keine Anfrage bei der Gesundheit Österreich GmbH
  durchführt, 8. entgegen § 8 Abs. 1 eine Entnahme bei einer Person durchführt, die das 18. Lebensjahr
  noch nicht vollendet hat, 9. eine Entnahme ohne Einwilligung der/des Lebendspenderin/Lebendspenders
  oder ohne die in § 8 Abs. 3 vorgesehene ärztliche Aufklärung durchführt, 10. entgegen § 8 Abs. 5 eine
  Entnahme durchführt, obwohl dadurch ein ernstes Risiko für das Leben oder die Gesundheit der/des
  Spenderin/Spenders besteht, 11. gegen § 13 verstößt oder 12. entgegen § 17 Abs. 1 Organe aus
  Drittstaaten zum Zweck der Transplantation einführt, ohne dass das Organ zur/zum Spenderin/Spender
  zurückverfolgt werden kann oder sichergestellt ist, dass Qualitäts- und Sicherheitsstandards
  eingehalten wurden, die jenen dieses Bundesgesetzes zumindest gleichwertig sind, begeht eine
  Verwaltungsübertretung und ist mit Geldstrafe bis zu 36 340 Euro zu bestrafen. Gleiches gilt, wenn
  aus einer Tat gemäß Abs. 1 eine schwerwiegende Gefahr für Leben und Gesundheit entstanden oder
  die/der Täterin/Täter bereits zweimal nach Abs. 1 bestraft worden ist.“
* **§ 18 Abs 3 OTPG:** „In den Fällen des Abs. 2 ist auch der Versuch strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 5. Dezember 2026 mit `ris.py judikatur "Organtransplantationsgesetz"` bei `Justiz`,
`Vwgh` und `Vfgh`: jeweils 0 Treffer. Keine Rechtsprechung im RIS.

## Befunde

* **Zwei Stufen, 7 270 und 36 340 Euro (`hoechststrafe_hochstens`):** Die Pflichten der
  Entnahmeeinheiten bei Charakterisierung, Transport, Meldung und Bericht (Abs 1) sind mit bis zu
  7 270 Euro bedroht; die Kernverbote (Gewinn und Organhandel, Widerspruch, Registerabfrage,
  Minderjährige, Einwilligung und Aufklärung, ernstes Risiko; Abs 2) mit bis zu 36 340 Euro. Mehr als
  36 340 Euro sieht § 18 nicht vor.
* **Hochstufung (`hochstufung_auf_abs2`):** Wer einen Abs-1-Verstoß begeht und dadurch eine
  schwerwiegende Gefahr für Leben und Gesundheit herbeiführt oder schon zweimal nach Abs 1 bestraft
  ist, wird wie nach Abs 2 bestraft. Eine Verstoßart nach Abs 2 steigt nicht weiter.
* **Wer einen Widerspruch missachtet (`widerspruch_missachtet`):** Die unzulässige Entnahme trotz
  wirksamen Widerspruchs ist Abs 2 Z 4 (bis 36 340 Euro); ebenso die Entnahme bei einer
  Minderjährigen (`minderjaehrige_spenderin`, Z 8). Die unterlassene Registerabfrage ist Z 7 und
  damit eigens strafbar, auch wenn gar kein Widerspruch eingetragen war (`abfrage_eigens_strafbar`).
* **Nicht im Katalog (`todesfeststellung_nicht_in_18`, `formfehler_nicht_in_18`):** § 18 nennt die
  Verletzung des § 5 Abs 2 (Todesfeststellung, unbeteiligter Arzt) nicht und bei der Lebendspende nur
  die fehlende Einwilligung und die fehlende Aufklärung (Z 9), nicht die Formmängel nach § 8 Abs 4.
  Das Modell sagt dafür `nichtErfasst` (bei der Lebendspende `none`): nach § 18 nicht ausdrücklich erfasst. Das heißt **nicht** „straflos“;
  andere Gesetze (etwa das Strafgesetzbuch) sind nicht modelliert. Ob ein formmangelhaft erklärtes
  Einverständnis noch eine „Einwilligung“ im Sinn der Z 9 ist, ist eine **Lesart** ohne Rechtsprechung.
* **Versuch (`versuch_nur_abs2`):** Strafbar ist der Versuch nur bei den Fällen des Abs 2. Ob das auch
  für eine nach Abs 2 Satz 2 hochgestufte Tat des Abs 1 gilt, sagt das Gesetz nicht (`none`).

## Nicht modelliert

* Die Täterschaft (wer ist „Wer“: Ärztin, Leiterin der Entnahmeeinheit, Geschäftsführer), Verjährung,
  Strafbemessung im Rahmen, Verwaltungsstrafverfahren (die Behörde nennt § 18 nicht), Konkurrenz mit
  gerichtlicher Strafbarkeit.
* Die Pflichten, auf die Abs 1 und Abs 2 Z 11 und 12 verweisen (§§ 11, 12, 13, 14, 15, 17): Sie
  sind hier nur als Verstoßarten benannt, ohne Tatbestandsprüfung.
* Die Abgrenzung der Werbung (Z 2) im Einzelnen; sie ist in `OTPG/Grundsaetze.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OTPG.Strafbestimmungen

open Grundsaetze Verstorbene Lebendspende

/-- Die Verstoßarten des § 18, nach Absatz und Ziffer. -/
inductive Verstoss where
  /-- Abs 1 Z 1: keine Charakterisierung oder Daten nach Anlage A nicht erhoben (§ 11 Abs 1). -/
  | a1z1
  /-- Abs 1 Z 2: Informationen nicht unverzüglich an das Transplantationszentrum (§ 11 Abs 3). -/
  | a1z2
  /-- Abs 1 Z 3: Verstoß gegen § 11 Abs 4 (Labors). -/
  | a1z3
  /-- Abs 1 Z 4: Anforderungen des § 12 beim Transport nicht eingehalten. -/
  | a1z4
  /-- Abs 1 Z 5: Verschwiegenheitspflicht nach § 12 Abs 4 verletzt. -/
  | a1z5
  /-- Abs 1 Z 6: Meldepflichten nach § 14 Abs 1 und 2 nicht erfüllt. -/
  | a1z6
  /-- Abs 1 Z 7: Berichtspflicht nach § 15 Abs 1 verletzt. -/
  | a1z7
  /-- Abs 2 Z 1: Gewinn oder Vorteil zugewendet oder versprochen (§ 4 Abs 2). -/
  | a2z1
  /-- Abs 2 Z 2: Werbung entgegen § 4 Abs 4. -/
  | a2z2
  /-- Abs 2 Z 3: Gewinngerichtetes Rechtsgeschäft über Organe oder Vermittlung (§ 4 Abs 5). -/
  | a2z3
  /-- Abs 2 Z 4: Entnahme trotz ausdrücklicher Ablehnung (§ 5 Abs 1). -/
  | a2z4
  /-- Abs 2 Z 5: Pietätverletzende Verunstaltung einer Leiche (§ 5 Abs 1). -/
  | a2z5
  /-- Abs 2 Z 6: Verstoß gegen § 5 Abs 3 (ungeeignete Entnahmeeinheit). -/
  | a2z6
  /-- Abs 2 Z 7: Keine Anfrage beim Widerspruchsregister (§ 7). -/
  | a2z7
  /-- Abs 2 Z 8: Entnahme bei einer Person unter 18 (§ 8 Abs 1). -/
  | a2z8
  /-- Abs 2 Z 9: Entnahme ohne Einwilligung oder ohne Aufklärung nach § 8 Abs 3. -/
  | a2z9
  /-- Abs 2 Z 10: Entnahme trotz ernsten Risikos (§ 8 Abs 5). -/
  | a2z10
  /-- Abs 2 Z 11: Verstoß gegen § 13 (Rückverfolgbarkeit). -/
  | a2z11
  /-- Abs 2 Z 12: Einfuhr aus Drittstaaten entgegen § 17 Abs 1. -/
  | a2z12
  deriving DecidableEq, Repr

/-- Der Verstoß steht in Abs 2 (im Gegensatz zu Abs 1). -/
def Verstoss.istAbs2 : Verstoss → Bool
  | .a1z1 | .a1z2 | .a1z3 | .a1z4 | .a1z5 | .a1z6 | .a1z7 => false
  | _ => true

/-- § 18 Abs 1 und 2: Höchste Geldstrafe in Euro. Die Verstöße des Abs 1 werden wie die des Abs 2
    bestraft, wenn eine schwerwiegende Gefahr für Leben und Gesundheit entstanden ist oder die Täterin
    oder der Täter schon zweimal nach Abs 1 bestraft ist (`gefahrOderZweimal`). -/
def Verstoss.hoechststrafe (v : Verstoss) (gefahrOderZweimal : Bool) : Nat :=
  if v.istAbs2 || gefahrOderZweimal then 36340 else 7270

/-- § 18 Abs 3: Der Versuch ist in den Fällen des Abs 2 strafbar (`some true`). Bei Abs 1 sagt das
    Gesetz nichts (`none`); das gilt auch für die nach Abs 2 Satz 2 hochgestufte Tat. -/
def Verstoss.versuchStrafbar (v : Verstoss) : Option Bool :=
  if v.istAbs2 then some true else none

/-- Einordnung eines Ausgangs der Entnahmeprüfung nach § 18: ein Verstoß, kein Verstoß, im Katalog nicht erfasst oder **offen**
    (der Verstoß hängt an einer nicht entschiedenen Wertung; AP 177). -/
inductive Einordnung where
  /-- Der Ausgang ist der Verstoß `v`. -/
  | verstoss (v : Verstoss)
  /-- Die Entnahme ist zulässig; es liegt kein Verstoß vor. -/
  | keinVerstoss
  /-- Der Ausgang ist unzulässig, steht aber nicht im Katalog des § 18 (nicht: straflos). -/
  | nichtErfasst
  /-- Ob ein Verstoß vorliegt, ist nicht entschieden (die Wertung `entnahmeeinheitGeeignet` ist offen). Das ist **nicht**
      „kein Verstoß“: Entschiede die Wertung mit `nein`, läge `a2z6` vor. -/
  | offen
  deriving DecidableEq, Repr

/-- Anwendung auf die Entnahme bei Verstorbenen: Welche Verstoßart ein unzulässiger Ausgang der
    Prüfung nach `Verstorbene` ist. `nichtErfasst`: § 18 nennt den Fall nicht ausdrücklich (nicht:
    straflos); `keinVerstoss`: die Entnahme ist zulässig; `offen`: bei `entnahmeeinheitOffen` ist nicht entschieden, ob
    `a2z6` vorliegt (`ausEntnahme_entnahmeeinheit`). Die Verletzung des § 5 Abs 2 (Todesfeststellung) steht
    nicht im Katalog. -/
def Verstoss.ausEntnahme : Verstorbene.Ergebnis → Einordnung
  | .unzulaessigWiderspruch => .verstoss .a2z4
  | .unzulaessigVerunstaltung => .verstoss .a2z5
  | .unzulaessigEntnahmeeinheit => .verstoss .a2z6
  | .registerNichtAbgefragt => .verstoss .a2z7
  | .zulaessig => .keinVerstoss
  | .unzulaessigTodNichtFestgestellt => .nichtErfasst
  | .unzulaessigFeststellerBeteiligt => .nichtErfasst
  | .unzulaessigKeinZweck => .nichtErfasst
  | .entnahmeeinheitOffen => .offen

/-- Anwendung auf die Lebendspende: Verstoßart des unzulässigen Ausgangs. `none`: nicht ausdrücklich
    erfasst (nicht: straflos) oder kein Verstoß. Z 9 nennt nur die fehlende Einwilligung und die
    fehlende Aufklärung, nicht die Form der Einwilligung (**Lesart**). Die Verstoßarten zu Gewinn
    (`a2z1`, `a2z3`) trifft die Geberin des Vorteils, nicht die Entnahme. -/
def Verstoss.ausLebendspende : Lebendspende.Ergebnis → Option Verstoss
  | .unzulaessigMinderjaehrig => some .a2z8
  | .unzulaessigAufklaerung => some .a2z9
  | .unzulaessigKeineEinwilligung => some .a2z9
  | .unzulaessigErnstesRisiko => some .a2z10
  | .zulaessig => none
  | .unzulaessigNichtFreiwilligOderEntgeltlich => none
  | .unzulaessigNichtEntscheidungsfaehig => none
  | .unzulaessigEinwilligungsform => none
  | .unzulaessigNichtUntersucht => none

/-- Anwendung auf § 4: Wer einen Gewinn oder Vorteil zukommen lässt, begeht Z 1. Bei den übrigen
    Ausgängen sagt das Modell nichts (`none`), weder „erlaubt“ noch „straflos“. -/
def Verstoss.ausLeistung (l : Leistung) : Option Verstoss :=
  match l with
  | .gewinnOderVorteil => some .a2z1
  | _ => none

/-- Befund: Mehr als 36 340 Euro sieht § 18 nie vor. -/
theorem hoechststrafe_hochstens (v : Verstoss) (g : Bool) : v.hoechststrafe g ≤ 36340 := by
  unfold Verstoss.hoechststrafe
  split <;> omega

/-- Befund (Abs 2 Satz 2): Ein Abs-1-Verstoß mit schwerwiegender Gefahr oder zwei früheren Strafen
    wird mit bis zu 36 340 Euro bestraft, sonst mit bis zu 7 270 Euro. -/
theorem hochstufung_auf_abs2 (v : Verstoss) (h : v.istAbs2 = false) :
    v.hoechststrafe true = 36340 ∧ v.hoechststrafe false = 7270 := by
  simp [Verstoss.hoechststrafe, h]

/-- Befund: Die Hochstufung macht die Strafdrohung nie milder. -/
theorem hochstufung_nie_milder (v : Verstoss) :
    v.hoechststrafe false ≤ v.hoechststrafe true := by
  unfold Verstoss.hoechststrafe
  split <;> split <;> simp_all <;> omega

/-- Befund (Abs 3): Der Versuch ist bei jedem Verstoß des Abs 2 strafbar. -/
theorem versuch_nur_abs2 (v : Verstoss) :
    v.versuchStrafbar = some true ↔ v.istAbs2 = true := by
  unfold Verstoss.versuchStrafbar
  split <;> simp_all

/-- Befund: Die Entnahme trotz wirksamen Widerspruchs ist Abs 2 Z 4 (bis 36 340 Euro). -/
theorem widerspruch_missachtet (e : Entnahme) (h : e.widerspruch.wirksam = true) :
    Verstoss.ausEntnahme e.ergebnis = .verstoss .a2z4 ∧
    (Verstoss.a2z4).hoechststrafe false = 36340 := by
  rw [widerspruch_geht_vor e h]
  decide

/-- Befund: Die Entnahme bei einer minderjährigen Person (§ 8 Abs 1) ist Abs 2 Z 8. -/
theorem minderjaehrige_spenderin (s : Spende)
    (h : ABGB.Geschaeftsfaehigkeit.minderjaehrig s.lebensalter = true) :
    Verstoss.ausLebendspende s.ergebnis = some .a2z8 := by
  rw [minderjaehrig_nie s h]
  rfl

/-- Befund: Die fehlende Registerabfrage ist für sich strafbar (Z 7), auch wenn kein Widerspruch
    eingetragen war. -/
theorem abfrage_eigens_strafbar :
    Verstoss.ausEntnahme
        ({ todFestgestellt := true, registerAbgefragt := false } : Entnahme).ergebnis
      = .verstoss .a2z7 := by
  decide

/-- Befund: Die Verletzung des § 5 Abs 2 (Todesfeststellung) steht nicht im Katalog des § 18; das
    Modell sagt `nichtErfasst`, nicht „straflos“. -/
theorem todesfeststellung_nicht_in_18 :
    Verstoss.ausEntnahme
        ({ todFestgestellt := false } : Entnahme).ergebnis = .nichtErfasst := by
  decide

/-- **Befund (AP 177):** Ist die Entnahmeeinheit ungeeignet (`nein`), ist die Entnahme ein Verstoß nach Abs 2 Z 6; ist die Eignung nicht
    entschieden (`offen`) und besteht keine andere Hürde, ist die Einordnung `offen`, nicht „kein Verstoß“; ist sie geeignet (`ja`),
    liegt keiner vor. -/
theorem ausEntnahme_entnahmeeinheit :
    Verstoss.ausEntnahme ({ ohneWiderspruch with entnahmeeinheitGeeignet := .nein } : Entnahme).ergebnis = .verstoss .a2z6 ∧
    Verstoss.ausEntnahme ({ ohneWiderspruch with entnahmeeinheitGeeignet := .offen } : Entnahme).ergebnis = .offen ∧
    Verstoss.ausEntnahme ({ ohneWiderspruch with entnahmeeinheitGeeignet := .ja } : Entnahme).ergebnis = .keinVerstoss := by
  decide

/-- Befund (Lesart): Ein Formmangel der Einwilligung (§ 8 Abs 4) steht nicht in Z 9; das Modell sagt
    `none`, nicht „straflos“. -/
theorem formfehler_nicht_in_18 :
    Verstoss.ausLebendspende
        ({ vollstaendig with einwilligungDatiert := false } : Spende).ergebnis = none := by
  decide

/-- Nicht-Leerheit: Beide Stufen und alle Ausgänge der Zuordnung kommen vor: Abs 1 und Abs 2;
    Hochstufung; Versuch; Zuordnung der Leistung. -/
example :
    Verstoss.a1z1.hoechststrafe false = 7270 ∧ Verstoss.a1z6.hoechststrafe true = 36340 ∧
    Verstoss.a2z1.hoechststrafe false = 36340 ∧
    Verstoss.a2z4.versuchStrafbar = some true ∧ Verstoss.a1z4.versuchStrafbar = none ∧
    Verstoss.ausLeistung .gewinnOderVorteil = some .a2z1 ∧
    Verstoss.ausLeistung (.entschaedigung true) = none ∧
    Verstoss.ausLebendspende vollstaendig.ergebnis = none ∧
    Verstoss.ausLebendspende ({ vollstaendig with lebensalter := 17 } : Spende).ergebnis
      = some .a2z8 := by
  decide

end AustrianLawLean.OTPG.Strafbestimmungen
