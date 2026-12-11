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
  Das Modell sagt dafür `nichtErfasst`: nach § 18 nicht ausdrücklich erfasst. Das heißt **nicht** „straflos“;
  andere Gesetze (etwa das Strafgesetzbuch) sind nicht modelliert. Ob ein formmangelhaft erklärtes
  Einverständnis noch eine „Einwilligung“ im Sinn der Z 9 ist, ist eine **Lesart** ohne Rechtsprechung.
  Bei Verstorbenen meldet `Verstoss.ausEntnahme` bei `entnahmeeinheitOffen` `offen`, nie `keinVerstoss`
  (`ausEntnahme_entnahmeeinheit`). Bei der Lebendspende ordnet `Verstoss.ausLebendspende` nur den
  erstgenannten Grund von `Spende.ergebnis` zu (bei `wertungOffen` ergibt das `offen`,
  `ausLebendspende_wertung_offen`, ist aber bei offenen Wertungen neben einer nachrangigen Hürde nicht
  monoton, weil der erstgenannte Grund bei Verfeinerung wechseln kann). `Verstoss.ausSpende` prüft deshalb
  alle höchstens acht entschiedenen Verfeinerungen der drei Wertungen und meldet genau dann eine feste
  Einordnung, wenn alle übereinstimmen, sonst `offen` (`ausSpende_entschieden`,
  `ausSpende_bestimmt_bleibt`, `ausSpende_minderjaehrige_spenderin`, `ausSpende_verdeckte_verstoesse_offen`).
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

/-- Einordnung eines Ausgangs der Entnahme- oder Lebendspendeprüfung nach § 18: ein Verstoß, kein
    Verstoß, im Katalog nicht erfasst oder **offen** (der Verstoß hängt an einer nicht entschiedenen
    Wertung; AP 177). -/
inductive Einordnung where
  /-- Der Ausgang ist der Verstoß `v`. -/
  | verstoss (v : Verstoss)
  /-- Die Entnahme ist zulässig; es liegt kein Verstoß vor. -/
  | keinVerstoss
  /-- Der Ausgang ist unzulässig, steht aber nicht im Katalog des § 18 (nicht: straflos). -/
  | nichtErfasst
  /-- Die Einordnung nach § 18 ist wegen mindestens einer offenen Wertung nicht entschieden (entweder
      ist schon unklar, ob überhaupt ein Verstoß vorliegt, oder es hängt von der offenen Wertung ab,
      welcher Verstoß bzw. ob `nichtErfasst` greift, vgl. `Verstoss.ausSpende`). Das ist **nicht**
      „kein Verstoß“: Bei Entscheidung der offenen Wertung könnte ein Verstoß (etwa `a2z6`, `a2z9` oder
      `a2z10`) vorliegen. -/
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

/-- Anwendung auf ein einzelnes `Lebendspende.Ergebnis`: ordnet ausschließlich den erstgenannten Grund
    von `Spende.ergebnis` nach § 18 ein (`Einordnung`, wie `ausEntnahme`). `nichtErfasst`: nicht
    ausdrücklich im Katalog des § 18 (nicht: straflos); `keinVerstoss`: die Lebendspende ist zulässig;
    `offen`: bei `wertungOffen` (`ausLebendspende_wertung_offen`). **Hinweis zur Monotonie:** Weil
    `Spende.ergebnis` nur den erstgenannten Unzulässigkeitsgrund zurückgibt, ist `ausLebendspende` bei
    offenen Wertungen neben einer nachrangigen Hürde **nicht** monoton (eine Verfeinerung kann den
    erstgenannten Grund und damit die Einordnung wechseln lassen); Aufrufer mit einer `Spende` verwenden
    deshalb `Verstoss.ausSpende`. Z 9 nennt nur die fehlende Einwilligung und die fehlende Aufklärung,
    nicht die Form der Einwilligung (**Lesart**). Die Verstoßarten zu Gewinn (`a2z1`, `a2z3`) knüpfen
    nicht an die Entnahme an: Z 1 trifft, wer den Vorteil zukommen lässt oder verspricht, Z 3, wer das auf
    Gewinn gerichtete Rechtsgeschäft über Organe oder deren Vermittlung abschließt. -/
def Verstoss.ausLebendspende : Lebendspende.Ergebnis → Einordnung
  | .unzulaessigMinderjaehrig => .verstoss .a2z8
  | .unzulaessigAufklaerung => .verstoss .a2z9
  | .unzulaessigKeineEinwilligung => .verstoss .a2z9
  | .unzulaessigErnstesRisiko => .verstoss .a2z10
  | .zulaessig => .keinVerstoss
  | .unzulaessigNichtFreiwilligOderEntgeltlich => .nichtErfasst
  | .unzulaessigNichtEntscheidungsfaehig => .nichtErfasst
  | .unzulaessigEinwilligungsform => .nichtErfasst
  | .unzulaessigNichtUntersucht => .nichtErfasst
  | .wertungOffen => .offen

/-- Entschiedene Verfeinerungen einer einzelnen Wertung (`≤ 2` Einträge). -/
private def wertungEntschieden : Grundlagen.Wertung.Wertung → List Grundlagen.Wertung.Wertung
  | .ja => [.ja]
  | .nein => [.nein]
  | .offen => [.ja, .nein]

/-- Die höchstens acht entschiedenen Verfeinerungen der drei Wertungsfelder (`freiwillig`,
    `aufklaerungUmfassend`, `ernstesRisiko`) einer `Spende`. -/
private def spendeVerfeinerungen (s : Spende) : List Spende :=
  (wertungEntschieden s.freiwillig).flatMap fun f =>
    (wertungEntschieden s.aufklaerungUmfassend).flatMap fun a =>
      (wertungEntschieden s.ernstesRisiko).map fun r =>
        { s with freiwillig := f, aufklaerungUmfassend := a, ernstesRisiko := r }

/-- Anwendung auf die Lebendspende mit offenen Wertungen (`Spende → Einordnung`, AP 177): Prüft alle
    höchstens acht entschiedenen Verfeinerungen von `freiwillig`, `aufklaerungUmfassend` und
    `ernstesRisiko` über `Verstoss.ausLebendspende`; stimmen alle überein, liefert `ausSpende` diese
    Einordnung, sonst `offen`. Dadurch ist `ausSpende` per Konstruktion monoton und exakt
    (`ausSpende_entschieden`, `ausSpende_bestimmt_bleibt`). Alle übrigen Felder von `s` (insbesondere
    die Voreinstellung `entscheidungsfaehig := true` nach der Zweifelsvermutung bei Volljährigen gemäß
    § 24 Abs 2 Satz 2 ABGB) bleiben unverändert. -/
def Verstoss.ausSpende (s : Lebendspende.Spende) : Einordnung :=
  match (spendeVerfeinerungen s).map (fun s' => Verstoss.ausLebendspende s'.ergebnis) with
  | [] => .offen
  | e :: es => if es.all (· == e) then e else .offen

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
    Verstoss.ausLebendspende s.ergebnis = .verstoss .a2z8 := by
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
    `nichtErfasst`, nicht „straflos“. -/
theorem formfehler_nicht_in_18 :
    Verstoss.ausLebendspende
        ({ vollstaendig with einwilligungDatiert := false } : Spende).ergebnis = .nichtErfasst := by
  decide

/-- **Befund (AP 177):** Besteht ein ernstes Risiko (`ja`), ist die Entnahme ein Verstoß nach Abs 2
    Z 10; ist das Risiko oder die umfassende Aufklärung nicht entschieden (`offen`) und besteht keine
    andere Hürde, melden sowohl `ausLebendspende` als auch `ausSpende` `offen`, nicht `keinVerstoss`;
    bei `vollstaendig` (einschließlich der Annahme `entscheidungsfaehig := true` nach der
    Zweifelsvermutung bei Volljährigen gemäß § 24 Abs 2 Satz 2 ABGB sowie der entschiedenen Wertungen)
    liegt kein Verstoß vor. -/
theorem ausLebendspende_wertung_offen :
    Verstoss.ausLebendspende ({ vollstaendig with ernstesRisiko := .ja } : Spende).ergebnis = .verstoss .a2z10 ∧
    Verstoss.ausLebendspende ({ vollstaendig with ernstesRisiko := .offen } : Spende).ergebnis = .offen ∧
    Verstoss.ausLebendspende ({ vollstaendig with aufklaerungUmfassend := .offen } : Spende).ergebnis = .offen ∧
    Verstoss.ausLebendspende vollstaendig.ergebnis = .keinVerstoss ∧
    Verstoss.ausSpende { vollstaendig with ernstesRisiko := .ja } = .verstoss .a2z10 ∧
    Verstoss.ausSpende { vollstaendig with ernstesRisiko := .offen } = .offen ∧
    Verstoss.ausSpende { vollstaendig with aufklaerungUmfassend := .offen } = .offen ∧
    Verstoss.ausSpende vollstaendig = .keinVerstoss := by
  decide

private theorem wertungEntschieden_subset {w w' : Grundlagen.Wertung.Wertung}
    (h : Grundlagen.Wertung.Wertung.Verfeinert w w') :
    ∀ x ∈ wertungEntschieden w', x ∈ wertungEntschieden w := by
  cases w <;> cases w' <;> simp_all [Grundlagen.Wertung.Wertung.Verfeinert, wertungEntschieden]

private theorem spendeVerfeinerungen_ne_nil (s : Spende) : spendeVerfeinerungen s ≠ [] := by
  unfold spendeVerfeinerungen
  cases s.freiwillig <;> cases s.aufklaerungUmfassend <;> cases s.ernstesRisiko <;>
    simp [wertungEntschieden]

private theorem spende_with_eq_of_verfeinert {s s' : Spende} (h : s.Verfeinert s')
    (f a r : Grundlagen.Wertung.Wertung) :
    { s' with freiwillig := f, aufklaerungUmfassend := a, ernstesRisiko := r } =
      { s with freiwillig := f, aufklaerungUmfassend := a, ernstesRisiko := r } := by
  cases s; cases s'
  rcases h with ⟨h1, _, h3, h4, h5, _, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, _⟩
  simp_all

private theorem spendeVerfeinerungen_subset {s s' : Spende} (h : s.Verfeinert s') :
    ∀ t ∈ spendeVerfeinerungen s', t ∈ spendeVerfeinerungen s := by
  intro t ht
  simp only [spendeVerfeinerungen, List.mem_flatMap, List.mem_map] at ht ⊢
  rcases ht with ⟨f, hf, a, ha, r, hr, rfl⟩
  refine ⟨f, wertungEntschieden_subset h.2.1 f hf, a,
          wertungEntschieden_subset h.2.2.2.2.2.1 a ha, r,
          wertungEntschieden_subset h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2 r hr, ?_⟩
  exact (spende_with_eq_of_verfeinert h f a r).symm

private theorem ausSpende_eq_of_forall (s : Spende) (e : Einordnung)
    (h : ∀ t ∈ spendeVerfeinerungen s, Verstoss.ausLebendspende t.ergebnis = e) :
    Verstoss.ausSpende s = e := by
  unfold Verstoss.ausSpende
  have hne := spendeVerfeinerungen_ne_nil s
  cases hl : spendeVerfeinerungen s with
  | nil => exact absurd hl hne
  | cons t ts =>
    have ht : Verstoss.ausLebendspende t.ergebnis = e := h t (by simp [hl])
    have hts : ∀ t' ∈ ts, Verstoss.ausLebendspende t'.ergebnis = e :=
      fun t' ht' => h t' (by simp [hl, ht'])
    simp only [List.map_cons, ht]
    have hall : (ts.map (fun s' => Verstoss.ausLebendspende s'.ergebnis)).all (· == e) = true := by
      rw [List.all_eq_true]
      intro x hx
      simp only [List.mem_map] at hx
      rcases hx with ⟨t', ht', rfl⟩
      simp [hts t' ht']
    simp [hall]

private theorem forall_of_ausSpende_ne_offen (s : Spende) (hb : Verstoss.ausSpende s ≠ .offen) :
    ∀ t ∈ spendeVerfeinerungen s, Verstoss.ausLebendspende t.ergebnis = Verstoss.ausSpende s := by
  unfold Verstoss.ausSpende at hb ⊢
  cases hl : spendeVerfeinerungen s with
  | nil =>
    intro t ht
    simp at ht
  | cons t0 ts =>
    simp only [hl, List.map_cons] at hb ⊢
    split at hb
    · rename_i hall
      simp only [hall, ↓reduceIte]
      rw [List.all_eq_true] at hall
      intro t ht
      simp only [List.mem_cons] at ht
      rcases ht with rfl | ht'
      · rfl
      · have hmem : Verstoss.ausLebendspende t.ergebnis ∈
            ts.map (fun s' => Verstoss.ausLebendspende s'.ergebnis) := List.mem_map_of_mem ht'
        simpa using hall _ hmem
    · exact absurd rfl hb

/-- **Satz (Parität bei entschiedenen Wertungen, `Verstoss.ausSpende`, AP 177):** Sind alle drei
    Wertungen der Spende entschieden, stimmt `Verstoss.ausSpende` exakt mit `Verstoss.ausLebendspende`
    überein. -/
theorem ausSpende_entschieden (s : Spende)
    (hf : s.freiwillig ≠ .offen) (ha : s.aufklaerungUmfassend ≠ .offen)
    (hr : s.ernstesRisiko ≠ .offen) :
    Verstoss.ausSpende s = Verstoss.ausLebendspende s.ergebnis := by
  apply ausSpende_eq_of_forall
  intro t ht
  simp only [spendeVerfeinerungen, List.mem_flatMap, List.mem_map] at ht
  rcases ht with ⟨f, hfm, a, ham, r, hrm, rfl⟩
  have h1 : f = s.freiwillig := by cases hs : s.freiwillig <;> simp_all [wertungEntschieden]
  have h2 : a = s.aufklaerungUmfassend := by cases hs : s.aufklaerungUmfassend <;> simp_all [wertungEntschieden]
  have h3 : r = s.ernstesRisiko := by cases hs : s.ernstesRisiko <;> simp_all [wertungEntschieden]
  rw [h1, h2, h3]

/-- **Satz (bestimmt bleibt bestimmt, `Verstoss.ausSpende`, AP 177):** Steht die § 18-Einordnung einer
    Spende fest (nicht `offen`), bleibt sie bei jeder Verfeinerung der drei Wertungsfelder exakt gleich. -/
theorem ausSpende_bestimmt_bleibt {s s' : Spende} (h : s.Verfeinert s')
    (hb : Verstoss.ausSpende s ≠ .offen) :
    Verstoss.ausSpende s' = Verstoss.ausSpende s :=
  ausSpende_eq_of_forall s' (Verstoss.ausSpende s) fun t ht =>
    forall_of_ausSpende_ne_offen s hb t (spendeVerfeinerungen_subset h t ht)

/-- **Satz (`Verstoss.ausSpende`, § 8 Abs 1 / § 18 Abs 2 Z 8, AP 177):** Bei einer minderjährigen
    Spenderin steht der Verstoß Abs 2 Z 8 auch bei offenen Wertungen fest. -/
theorem ausSpende_minderjaehrige_spenderin (s : Spende)
    (h : ABGB.Geschaeftsfaehigkeit.minderjaehrig s.lebensalter = true) :
    Verstoss.ausSpende s = .verstoss .a2z8 := by
  apply ausSpende_eq_of_forall
  intro t ht
  simp only [spendeVerfeinerungen, List.mem_flatMap, List.mem_map] at ht
  rcases ht with ⟨f, _, a, _, r, _, rfl⟩
  exact minderjaehrige_spenderin _ h

/-- **Befund (verdeckte Verstöße bleiben `offen`, AP 177):** Wenn neben einer nachrangigen Hürde eine
    vorgelagerte Wertung offen ist, kann eine Verfeinerung die § 18-Einordnung ändern (etwa `nichtErfasst`
    gegen `a2z9`, `a2z9` gegen `nichtErfasst` oder `a2z10` gegen `a2z9`). `Verstoss.ausSpende` meldet in
    allen drei Fällen `offen` (Basis `vollstaendig` mit `entscheidungsfaehig := true` nach der
    Zweifelsvermutung des § 24 Abs 2 Satz 2 ABGB). -/
theorem ausSpende_verdeckte_verstoesse_offen :
    Verstoss.ausSpende { vollstaendig with aufklaerungUmfassend := .offen, einwilligungDatiert := false }
      = .offen ∧
    Verstoss.ausSpende { vollstaendig with freiwillig := .offen, eingewilligt := false }
      = .offen ∧
    Verstoss.ausSpende { vollstaendig with aufklaerungUmfassend := .offen, ernstesRisiko := .ja }
      = .offen := by
  decide

/-- Nicht-Leerheit: Beide Stufen und alle Ausgänge der Zuordnung kommen vor: Abs 1 und Abs 2;
    Hochstufung; Versuch; Zuordnung der Leistung. -/
example :
    Verstoss.a1z1.hoechststrafe false = 7270 ∧ Verstoss.a1z6.hoechststrafe true = 36340 ∧
    Verstoss.a2z1.hoechststrafe false = 36340 ∧
    Verstoss.a2z4.versuchStrafbar = some true ∧ Verstoss.a1z4.versuchStrafbar = none ∧
    Verstoss.ausLeistung .gewinnOderVorteil = some .a2z1 ∧
    Verstoss.ausLeistung (.entschaedigung true) = none ∧
    Verstoss.ausLebendspende vollstaendig.ergebnis = .keinVerstoss ∧
    Verstoss.ausLebendspende ({ vollstaendig with lebensalter := 17 } : Spende).ergebnis
      = .verstoss .a2z8 ∧
    Verstoss.ausSpende vollstaendig = .keinVerstoss ∧
    Verstoss.ausSpende ({ lebensalter := 17 } : Spende) = .verstoss .a2z8 := by
  decide

/-- Nicht-Leerheit von `ausSpende_bestimmt_bleibt`, `ausSpende_entschieden` und
    `ausSpende_minderjaehrige_spenderin`. -/
example :
    let s : Spende := { vollstaendig with aufklaerungSchriftlich := false, aufklaerungUmfassend := .offen }
    let s' : Spende := { s with aufklaerungUmfassend := .ja }
    Verstoss.ausSpende s' = Verstoss.ausSpende s ∧
    Verstoss.ausSpende vollstaendig = Verstoss.ausLebendspende vollstaendig.ergebnis ∧
    Verstoss.ausSpende ({ lebensalter := 17 } : Spende) = .verstoss .a2z8 :=
  ⟨ausSpende_bestimmt_bleibt
     ⟨rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl, rfl,
      Grundlagen.Wertung.Wertung.offen_verfeinert _, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
      rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide),
   ausSpende_entschieden vollstaendig (by decide) (by decide) (by decide),
   ausSpende_minderjaehrige_spenderin ({ lebensalter := 17 } : Spende) (by decide)⟩

end AustrianLawLean.OTPG.Strafbestimmungen
