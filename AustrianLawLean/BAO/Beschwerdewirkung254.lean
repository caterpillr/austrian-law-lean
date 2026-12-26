import AustrianLawLean.BAO.Beschwerde
import AustrianLawLean.FinStrG.CovidFristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bescheidbeschwerde: Wirkung, Verzicht, Zurücknahme, Beitritt, Zurückweisung (§§ 254 bis 261 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Bundesabgabenordnung (Gesetzesnummer `10003940`): § 254 (`NOR40145091`), § 255
(`NOR40145092`), § 256 (`NOR40145093`), § 257 (`NOR40145094`), § 258 (`NOR40145095`), § 259 (`NOR40145096`),
§ 260 (`NOR40145097`), § 261 (`NOR40161288`). §§ 254 bis 260 gelten in dieser Fassung seit 1. Jänner 2014,
§ 261 seit 1. März 2014; für frühere Tage wird nichts gesagt.

Zitate:
* **§ 254 BAO:** „Durch Einbringung einer Bescheidbeschwerde wird die Wirksamkeit des angefochtenen
  Bescheides nicht gehemmt, insbesondere die Einhebung und zwangsweise Einbringung einer Abgabe nicht
  aufgehalten.“
* **§ 255 Abs 2 Satz 1 BAO:** „Vor Erlassung eines Bescheides kann ein Verzicht rechtswirksam nur abgegeben
  werden, wenn aus der Verzichtserklärung (Niederschrift) hervorgeht, dass dem Verzichtenden im Zeitpunkt
  ihrer Abgabe der Inhalt des zu erwartenden Bescheides, bei Abgabenbescheiden die Grundlagen der
  Abgabenfestsetzung, die Höhe der Abgabe und die Abweichungen von den bisherigen Festsetzungen, bekannt
  waren.“
* **§ 255 Abs 3 BAO:** „Eine trotz Verzicht eingebrachte Bescheidbeschwerde ist unzulässig (§ 260). Die
  Möglichkeit, den Bescheid hinsichtlich der Fälligkeit einer festgesetzten Abgabe anzufechten, bleibt
  unberührt.“
* **§ 256 Abs 1 bis 3 BAO:** „Beschwerden können bis zur Bekanntgabe (§ 97) der Entscheidung über die
  Beschwerde zurückgenommen werden.“ „Wurden Beitrittserklärungen abgegeben, so ist die Zurücknahme der
  Bescheidbeschwerde nur wirksam, wenn ihr alle zustimmen, die der Beschwerde beigetreten sind.“
* **§ 257 Abs 1 BAO:** „Einer Bescheidbeschwerde, über die noch nicht rechtskräftig entschieden wurde, kann
  beitreten, wer nach Abgabenvorschriften für die den Gegenstand des angefochtenen Bescheides bildende Abgabe
  als Gesamtschuldner oder als Haftungspflichtiger in Betracht kommt.“
* **§ 259 Abs 3 BAO:** „Das Beschwerdeverfahren ist ohne Teilnahme der Beitrittsberechtigten fortzusetzen,
  wenn deren Beitrittserklärung nicht innerhalb eines Monates nach Zustellung der Mitteilung (Abs. 2)
  abgegeben wird.“
* **§ 260 BAO:** „Die Bescheidbeschwerde ist mit Beschwerdevorentscheidung (§ 262) oder mit Beschluss (§ 278)
  zurückzuweisen, wenn sie“ a) „nicht zulässig ist oder“ b) „nicht fristgerecht eingebracht wurde.“ Abs 2:
  „Eine Bescheidbeschwerde darf nicht deshalb als unzulässig zurückgewiesen werden, weil sie vor Beginn der
  Beschwerdefrist eingebracht wurde.“
* **§ 261 Abs 1 BAO:** „Die Bescheidbeschwerde ist mit Beschwerdevorentscheidung (§ 262) oder mit Beschluss
  (§ 278) als gegenstandslos zu erklären, wenn dem Beschwerdebegehren Rechnung getragen wird“ „in einem an die
  Stelle des angefochtenen Bescheides tretenden Bescheid oder“ „in einem den angefochtenen Bescheid
  abändernden oder aufhebenden Bescheid.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**§ 323c Abs 1 BAO (`NOR40254854`; Frühjahr 2020, nicht Teil dieses Pakets, am 26. Dezember 2026 gelesen):** „In anhängigen
behördlichen Verfahren der Abgabenbehörden werden alle im ordentlichen Rechtsmittelverfahren (7. Abschnitt
Unterabschnitt A) vorgesehenen Fristen, deren fristauslösendes Ereignis in die Zeit nach dem 16. März 2020
fällt, sowie Fristen, die bis zum 16. März noch nicht abgelaufen sind, bis zum Ablauf des 30. April 2020
unterbrochen. Sie beginnen mit 1. Mai 2020 neu zu laufen.“ `unterbrochen323c` und `letzterTag323c` rechnen das
für anhängige Verfahren vor der Abgabenbehörde. Eine Frist, deren letzter Tag der 16. März 2020 ist, bleibt
`offen`, ebenso ein neues Ende, das davon abhängt, ob der Neubeginn am 30. April oder am 1. Mai gerechnet wird.
Als Kalender dient `FinStrG.CovidFristen.kalender2020`. Die Fassung vom Frühjahr 2020 erlaubte der Behörde,
statt der Unterbrechung eine neue Frist zu setzen (Abs 2, seit 2020 aufgehoben); das ist nicht modelliert.

## Rechtsprechung

Abfrage am 26. Dezember 2026 beim VwGH, Rechtssätze, Norm ohne Absatzangabe: §254 48 Treffer, §255 47,
§256 38, §257 71, §258 36, §259 2, §260 133, §261 18. Nicht alle Treffer sind gelesen; angeführt sind die
folgenden.
* **VwGH 2013/13/0020** (ECLI:AT:VWGH:2013:2013130020.X01, zur Berufung, alte Rechtslage): »Für die Annahme der Zurückziehung einer Berufung, die einen nachträglichen Verzicht auf das Berufungsrecht bedeutet, müssen die gleichen strengen Maßstäbe gelten wie für den Verzicht auf die Einbringung einer Berufung gemäß § 255 Abs. 1 BAO« und verlangt eine »"zweifelsfreie" Erklärung der Zurücknahme der Berufung« (`Zuruecknahme.zweifelsfrei`, Voreinstellung `offen`; Übertragung auf die Beschwerde ist eine Annahme).
* **VwGH Ra 2021/15/0104** (ECLI:AT:VWGH:2022:RA2021150104.L01): »Wird eine Beschwerde von einem hierzu nicht Legitimierten eingebracht, so ist sie gemäß § 260 Abs. 1 lit. a BAO zurückzuweisen« (`zulaessig`).
* **VwGH Ra 2024/13/0010** (ECLI:AT:VWGH:2024:RA2024130010.L03): »Wären die Erledigungen des Finanzamts nicht wirksam zugestellt worden, wären die dagegen erhobenen Berufungen (nunmehr Beschwerden) als unzulässig zurückzuweisen gewesen« (`zulaessig`).
* **VwGH Ra 2022/13/0085** (ECLI:AT:VWGH:2023:RA2022130085.L01): »Wird dem Beschwerdebegehren mit dem an die Stelle des angefochtenen Bescheides getretenen Bescheid Rechnung getragen, so ist die Bescheidbeschwerde nach § 261 Abs. 1 BAO als gegenstandslos zu erklären.« Sonst bleibt der spätere Bescheid Gegenstand des Verfahrens (`gegenstandslos261`).
* **VwGH Ra 2020/16/0158** (ECLI:AT:VWGH:2021:RA2020160158.L03, 12. November 2021): »Die mit dem Antrag auf
  Aussetzung verbundene Wirkung der Hemmung der Einbringung nach § 230 Abs. 6 BAO besteht ab dem Zeitpunkt der
  Antragstellung« (`einbringungsmassnahmenGesperrt`).

## Spannungen

Keine belegte Spannung. **Wortlautfragen (nicht entschieden):**
* § 256 Abs 1 nennt die Zurücknahme ‚bis zur Bekanntgabe‘; am Tag der Bekanntgabe selbst ist die Reihenfolge
  nicht bestimmt (`Zurueck.offenGleicherTag`).

## Befunde

* **Die Beschwerde allein verschiebt keine Zahlung (`bao254_beschwerde_allein_haelt_nicht_auf`).**
  Schutz vor Eintreibung geben ein offener oder bewilligter Aussetzungsantrag und manche Zahlungserleichterung.
* **Verzicht vor dem Bescheid braucht Kenntnis (`bao254_verzicht_ohne_kenntnis_unwirksam`).**
* **Wer Beitretende hat, kann nicht allein zurücknehmen (`bao254_ein_nein_hindert_zuruecknahme`).**
* **Eine verfrühte Beschwerde wird nicht deshalb zurückgewiesen (`bao254_verfrueht_nicht_zurueckgewiesen`).**

**Annahmen:** Tage sind ganze Tage; der Monat des § 259 Abs 3 wird nach § 108 BAO gerechnet
(`BAO.Fristen.fristEnde`, mit Verschiebung an freien Tagen). Ob eine Person als Gesamtschuldner oder
Haftungspflichtiger in Betracht kommt, ob der Bescheid dem Begehren Rechnung trägt und ob die Beschwerde
zulässig ist, sind Eingaben.

## Nicht modelliert

* Voraussetzungen der Aussetzung der Einhebung (§ 212a) und der Zahlungserleichterungen (§§ 212, 230 Abs 3 bis
  5); hier Eingaben.
* Inhalt und Mängelbehebung der Beschwerde (§§ 250, 85), Einbringungsstellen (§ 249).
* Ob ein Beitritt oder eine Zurücknahme auch ohne die Schriftform oder mündliche Form wirksam ist.

@nicht-modelliert 10003940/p255/abs2/satz2: Pflicht zur Ausfolgung einer Abschrift, ohne eigene Rechtsfolge.
@nicht-modelliert 10003940/p257/abs2: Zuweisung der Parteirechte, keine prüfbare Voraussetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 254 bis 261 BAO, VwGH Ra 2021/15/0104, Ra 2022/13/0085 | `bao254_beschwerde_allein_haelt_nicht_auf`, `bao254_verzicht_ohne_kenntnis_unwirksam`, `bao254_ein_nein_hindert_zuruecknahme`, `bao254_verfrueht_nicht_zurueckgewiesen`, `bao254_gerichtsfrist323c_beispiele`

namespace AustrianLawLean.BAO.Beschwerdewirkung254

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Frühjahr 2020 (§ 323c Abs 1 BAO) -/

/-- War die Frist unterbrochen? -/
inductive Unterbrechung where
  | ja
  | nein
  /-- Der letzte Tag der Frist ist der 16. März 2020. -/
  | offen
  deriving DecidableEq, Repr

/-- § 323c Abs 1 Satz 1 BAO: `anhaengig`: das Verfahren der Abgabenbehörde war anhängig; `ereignis` ist der
    Tag des fristauslösenden Ereignisses, `ende` der letzte Tag ohne Unterbrechung. Fristen im ordentlichen
    Rechtsmittelverfahren sind unterbrochen, wenn das Ereignis nach dem 16. März 2020 (und spätestens am
    30. April) lag oder die Frist am 16. März noch nicht abgelaufen war. -/
def unterbrochen323c (anhaengig : Bool) (ereignis ende : Tag) : Unterbrechung :=
  if !anhaengig then .nein
  else if tagNr 2020 4 30 < ereignis then .nein
  else if tagNr 2020 3 16 < ereignis then .ja
  else if tagNr 2020 3 16 < ende then .ja
  else if ende = tagNr 2020 3 16 then .offen
  else .nein

/-- § 323c Abs 1 Satz 2 BAO: Der letzte Tag der Frist: `rechne` rechnet ihn aus dem Auslösetag; war die Frist
    unterbrochen, läuft sie neu. `none`, wenn offen ist, ob sie unterbrochen war, oder das neue Ende davon
    abhängt, ob sie am 30. April oder am 1. Mai 2020 gerechnet wird. -/
def letzterTag323c (anhaengig : Bool) (rechne : Tag → Tag) (ereignis : Tag) : Option Tag :=
  match unterbrochen323c anhaengig ereignis (rechne ereignis) with
  | .ja => if rechne (tagNr 2020 5 1) = rechne (tagNr 2020 4 30) then some (rechne (tagNr 2020 5 1)) else none
  | .nein => some (rechne ereignis)
  | .offen => none

/-- Monatsfrist vor der Abgabenbehörde (Beschwerde § 245, Vorlageantrag § 264) mit Unterbrechung: rechnet
    das Ende nach `Beschwerde.monatsfristEnde`. -/
def monatsfrist323c (anhaengig : Bool) (bekanntgabe : Tag) : Option Tag :=
  letzterTag323c anhaengig
    (fun t => Beschwerde.monatsfristEnde FinStrG.CovidFristen.kalender2020 t) bekanntgabe

/-- Beispiele an den Grenzen: Bekanntgabe 14. Februar 2020: die Monatsfrist endet am Montag, 16. März:
    offen. Bekanntgabe 13. Februar: 13. März, abgelaufen. Bekanntgabe 17. Februar: 17. März, unterbrochen,
    neu ab 1. Mai, ein Monat ist der 1. Juni (Pfingstmontag), also Dienstag, 2. Juni 2020. Bekanntgabe 4. Mai:
    nicht unterbrochen, 4. Juni 2020. Ohne anhängiges Verfahren läuft die Frist normal. -/
theorem bao254_gerichtsfrist323c_beispiele :
    monatsfrist323c true (tagNr 2020 2 14) = none ∧
    monatsfrist323c true (tagNr 2020 2 13) = some (tagNr 2020 3 13) ∧
    monatsfrist323c true (tagNr 2020 2 17) = some (tagNr 2020 6 2) ∧
    monatsfrist323c true (tagNr 2020 4 30) = some (tagNr 2020 6 2) ∧
    monatsfrist323c true (tagNr 2020 5 4) = some (tagNr 2020 6 4) ∧
    monatsfrist323c false (tagNr 2020 2 17) = some (tagNr 2020 3 17) := by
  decide +kernel

/-- § 323c Abs 1: die Grenztage 16. März und 30. April 2020, das fehlende Verfahren und das Ende, das vom
    Neubeginn abhängt. -/
theorem bao254_unterbrechung323c_grenzen :
    unterbrochen323c true (tagNr 2020 4 30) (tagNr 2020 5 30) = .ja ∧
    unterbrochen323c true (tagNr 2020 5 1) (tagNr 2020 6 1) = .nein ∧
    unterbrochen323c true (tagNr 2020 3 17) 0 = .ja ∧
    unterbrochen323c false (tagNr 2020 3 17) (tagNr 2020 4 17) = .nein ∧
    unterbrochen323c true (tagNr 2020 3 16) (tagNr 2020 3 16) = .offen ∧
    unterbrochen323c true (tagNr 2020 1 1) (tagNr 2020 3 15) = .nein ∧
    letzterTag323c true (fun t => t + 10) (tagNr 2020 3 10) = none ∧
    letzterTag323c true (fun t => if t < tagNr 2020 4 30 then 0 else max t (tagNr 2020 5 1)) (tagNr 2020 3 20)
      = some (tagNr 2020 5 1) := by
  decide +kernel

/-- Die freien Tage des Jahres 2020 (`FinStrG.CovidFristen.kalender2020`): Die Monatsfrist nach Bekanntgabe
    am 26. September endet wegen des Nationalfeiertags am 27. Oktober, die nach Bekanntgabe am 8. November
    wegen Mariä Empfängnis am 9. Dezember. -/
theorem bao254_kalender2020_verschiebt :
    monatsfrist323c true (tagNr 2020 9 26) = some (tagNr 2020 10 27) ∧
    monatsfrist323c true (tagNr 2020 11 8) = some (tagNr 2020 12 9) := by
  decide +kernel

/-! ## Wirkung der Beschwerde (§ 254) -/

/-- Was neben der Beschwerde Einbringungsmaßnahmen sperren kann. -/
structure Einhebungsschutz where
  /-- Ein Antrag auf Aussetzung der Einhebung ist gestellt und noch nicht erledigt (§ 230 Abs 6); er wirkt nur
      für die davon betroffenen Abgaben. -/
  aussetzungsantragOffen : Bool
  /-- Die Aussetzung ist bewilligt (§ 212a). -/
  aussetzungBewilligt : Bool
  /-- Ein Ansuchen um Zahlungserleichterung oder eine bewilligte Erleichterung sperrt nach § 230 Abs 3 bis 5. -/
  zahlungserleichterungSperrt : Wertung
  /-- Ein Vollstreckungsbescheid wegen Gefährdung ist zugestellt (§ 230 Abs 7). -/
  vollstreckungsbescheid : Bool

/-- §§ 254 und 230 BAO: Sind Einbringungsmaßnahmen gesperrt? Die Beschwerde selbst sperrt nichts (§ 254) und
    ist deshalb keine Eingabe.
    * @key 10003940/p254/t1 -/
def einbringungsmassnahmenGesperrt (s : Einhebungsschutz) : Wertung :=
  if s.vollstreckungsbescheid then .nein
  else if s.aussetzungsantragOffen || s.aussetzungBewilligt then .ja
  else s.zahlungserleichterungSperrt

/-- § 254 BAO: Eine Beschwerde ohne Aussetzungsantrag und ohne Zahlungserleichterung hält nichts auf; der
    Antrag sperrt, der Vollstreckungsbescheid hebt die Sperre auf.
    * @key 10003940/p254/t1 -/
theorem bao254_beschwerde_allein_haelt_nicht_auf :
    einbringungsmassnahmenGesperrt ⟨false, false, .nein, false⟩ = .nein ∧
    einbringungsmassnahmenGesperrt ⟨true, false, .nein, false⟩ = .ja ∧
    einbringungsmassnahmenGesperrt ⟨false, true, .nein, false⟩ = .ja ∧
    einbringungsmassnahmenGesperrt ⟨false, false, .offen, false⟩ = .offen ∧
    einbringungsmassnahmenGesperrt ⟨true, true, .ja, true⟩ = .nein := by decide

/-! ## Verzicht (§ 255) -/

/-- Form einer Erklärung (§ 255 Abs 1 Satz 2, § 256 Abs 1 Satz 2). -/
inductive Form where
  | schriftlich
  | muendlich
  /-- Etwa bloß schlüssig. -/
  | sonst
  deriving DecidableEq, Repr

/-- Die Tatsachen zu einem Verzicht auf die Beschwerde. -/
structure Verzicht where
  form : Form
  vorBescheid : Bool
  /-- Aus der Niederschrift geht hervor, dass der Inhalt des zu erwartenden Bescheides bekannt war. -/
  inhaltBekannt : Bool
  abgabenbescheid : Bool
  grundlagenBekannt : Bool
  hoeheBekannt : Bool
  abweichungenBekannt : Bool

/-- Ein Verzicht vor dem Bescheid, mit allem Bekannten. -/
def musterVerzicht : Verzicht := ⟨.schriftlich, true, true, true, true, true, true⟩

/-- § 255 Abs 1 und 2 BAO: Ist der Verzicht wirksam?
    * @key 10003940/p255/abs1/satz1
    * @key 10003940/p255/abs1/satz2
    * @key 10003940/p255/abs2/satz1 -/
def verzichtWirksam (v : Verzicht) : Bool :=
  (v.form != .sonst) &&
  (!v.vorBescheid || (v.inhaltBekannt &&
    (!v.abgabenbescheid || (v.grundlagenBekannt && v.hoeheBekannt && v.abweichungenBekannt))))

/-- § 255 Abs 2 BAO: Ohne Kenntnis der Höhe ist der Verzicht vor einem Abgabenbescheid unwirksam, nach dem
    Bescheid kommt es darauf nicht an.
    * @key 10003940/p255/abs2/satz1 -/
theorem bao254_verzicht_ohne_kenntnis_unwirksam :
    verzichtWirksam { musterVerzicht with hoeheBekannt := false } = false ∧
    verzichtWirksam { musterVerzicht with abweichungenBekannt := false } = false ∧
    verzichtWirksam { musterVerzicht with abgabenbescheid := false, hoeheBekannt := false } = true ∧
    verzichtWirksam { musterVerzicht with vorBescheid := false, hoeheBekannt := false, inhaltBekannt := false }
      = true ∧
    verzichtWirksam { musterVerzicht with form := .sonst } = false ∧
    verzichtWirksam { musterVerzicht with form := .muendlich } = true := by
  decide

/-- § 255 Abs 3 BAO: Hindert der Verzicht die Beschwerde? Die Anfechtung der Fälligkeit bleibt offen.
    * @key 10003940/p255/abs3/satz1
    * @key 10003940/p255/abs3/satz2 -/
def verzichtHindert (wirksamVerzichtet nurFaelligkeit : Bool) : Bool := wirksamVerzichtet && !nurFaelligkeit

/-- § 255 Abs 3: Trotz Verzicht kann die Fälligkeit angefochten werden.
    * @key 10003940/p255/abs3/satz2 -/
theorem bao254_verzicht_laesst_faelligkeit (v : Bool) : verzichtHindert v true = false ∧ verzichtHindert true false = true := by
  cases v <;> decide

/-! ## Zurücknahme (§ 256) -/

/-- Tatsachen einer Zurücknahme. -/
structure Zuruecknahme where
  form : Form
  erklaert : Tag
  /-- Bekanntgabe der Entscheidung über die Beschwerde; `none`, solange nicht bekanntgegeben. -/
  entschiedenBekanntgegeben : Option Tag
  /-- Zustimmung je beigetretener Person (leer: niemand ist beigetreten). -/
  zustimmungen : List Bool
  /-- Ist die Erklärung zweifelsfrei (VwGH 2013/13/0020)? -/
  zweifelsfrei : Wertung := .offen

/-- Ergebnis der Zurücknahme. -/
inductive Zurueck where
  /-- Wirksam: die Beschwerde ist als gegenstandslos zu erklären (Abs 3). -/
  | wirksam
  | zuSpaet
  /-- Am Tag der Bekanntgabe der Entscheidung. -/
  | offenGleicherTag
  | keineForm
  /-- Nicht alle Beigetretenen stimmen zu (Abs 2). -/
  | ohneZustimmung
  /-- Die Erklärung ist nicht zweifelsfrei. -/
  | keineZuruecknahme
  | offen
  deriving DecidableEq, Repr

/-- § 256 Abs 1 und 2 BAO.
    * @key 10003940/p256/abs1/satz1
    * @key 10003940/p256/abs1/satz2
    * @key 10003940/p256/abs2 -/
def zuruecknehmen (z : Zuruecknahme) : Zurueck :=
  if z.form = .sonst then .keineForm
  else match z.entschiedenBekanntgegeben with
    | some b =>
      if b < z.erklaert then .zuSpaet
      else if b = z.erklaert then .offenGleicherTag
      else pruefeRest
    | none => pruefeRest
where
  pruefeRest : Zurueck :=
    if !z.zustimmungen.all id then .ohneZustimmung
    else match z.zweifelsfrei with
      | .ja => .wirksam
      | .nein => .keineZuruecknahme
      | .offen => .offen

/-- § 256 Abs 3 BAO: Nach wirksamer Zurücknahme ist die Beschwerde als gegenstandslos zu erklären.
    * @key 10003940/p256/abs3 -/
def alsGegenstandslos256 (z : Zurueck) : Bool := z = .wirksam

/-- § 256 Abs 2 BAO: Verweigert auch nur eine beigetretene Person die Zustimmung, bleibt die Beschwerde.
    * @key 10003940/p256/abs2 -/
theorem bao254_ein_nein_hindert_zuruecknahme :
    let z : Zuruecknahme := ⟨.schriftlich, tagNr 2027 1 5, none, [true, false], .ja⟩
    zuruecknehmen z = .ohneZustimmung ∧ zuruecknehmen { z with zustimmungen := [true, true] } = .wirksam ∧
    zuruecknehmen { z with zustimmungen := [] } = .wirksam ∧
    zuruecknehmen { z with zustimmungen := [], zweifelsfrei := .offen } = .offen ∧
    zuruecknehmen { z with zustimmungen := [], zweifelsfrei := .nein } = .keineZuruecknahme ∧
    zuruecknehmen { z with form := .sonst } = .keineForm := by
  decide

/-- § 256 Abs 1 BAO: Grenze der Bekanntgabe: am Vortag erklärt wirksam, am selben Tag offen, danach zu spät.
    * @key 10003940/p256/abs1/satz1 -/
theorem bao254_zuruecknahme_grenze :
    let z : Zuruecknahme := ⟨.muendlich, tagNr 2027 3 9, some (tagNr 2027 3 10), [], .ja⟩
    zuruecknehmen z = .wirksam ∧
    zuruecknehmen { z with erklaert := tagNr 2027 3 10 } = .offenGleicherTag ∧
    zuruecknehmen { z with erklaert := tagNr 2027 3 11 } = .zuSpaet ∧
    alsGegenstandslos256 (zuruecknehmen z) = true ∧
    alsGegenstandslos256 (zuruecknehmen { z with erklaert := tagNr 2027 3 11 }) = false := by
  decide

/-! ## Beitritt (§§ 257 bis 259) -/

/-- § 257 Abs 1 BAO: Wer kann einer Bescheidbeschwerde beitreten? `inBetracht`: nach Abgabenvorschriften
    als Gesamtschuldner oder Haftungspflichtiger für die Abgabe.
    * @key 10003940/p257/abs1 -/
def beitrittsbefugt (inBetracht rechtskraeftigEntschieden : Bool) : Bool := inBetracht && !rechtskraeftigEntschieden

/-- Ergebnis einer Beitrittserklärung (§ 258). -/
inductive Beitritt where
  | wirksam
  /-- Durch Bescheid zurückzuweisen: die Entscheidung war beim Einlangen schon rechtskräftig (lit a). -/
  | zurueckzuweisenRechtskraft
  /-- Durch Bescheid zurückzuweisen: die Person ist nicht befugt (lit b). -/
  | zurueckzuweisenNichtBefugt
  /-- Falsche Stelle oder Form: keine Regel in § 258. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 258 Abs 1 und 2 BAO. `befugt`: nach § 257 Abs 1 (`beitrittsbefugt`) oder § 259 Abs 1
    (`beitrittZerlegung`) zum Beitritt befugt.
    * @key 10003940/p258/abs1
    * @key 10003940/p258/abs2/satz1
    * @key 10003940/p258/abs2/lita
    * @key 10003940/p258/abs2/litb/satz1 -/
def beitrittserklaerung (beiBescheidbehoerde : Bool) (form : Form)
    (rechtskraeftigBeimEinlangen befugt : Bool) : Beitritt :=
  if rechtskraeftigBeimEinlangen then .zurueckzuweisenRechtskraft
  else if !befugt then .zurueckzuweisenNichtBefugt
  else if beiBescheidbehoerde && form != .sonst then .wirksam
  else .nichtGeregelt

/-- § 258 Abs 2 lit b Satz 2 BAO: Ist das Erkenntnis gesperrt? Nach einer Zurückweisung wegen fehlender
    Befugnis darf es erst nach deren Rechtskraft ergehen; ob es sonst ergehen darf, sagt die Regel nicht.
    * @key 10003940/p258/abs2/litb/satz2 -/
def erkenntnisGesperrt258 (b : Beitritt) (zurueckweisungRechtskraeftig : Bool) : Bool :=
  b == .zurueckzuweisenNichtBefugt && !zurueckweisungRechtskraeftig

/-- § 258 BAO: Beispiele aller Ausgänge.
    * @key 10003940/p258/abs2/litb/satz2 -/
theorem bao_beitritt_beispiele :
    beitrittserklaerung true .schriftlich false true = .wirksam ∧
    beitrittserklaerung true .muendlich true true = .zurueckzuweisenRechtskraft ∧
    beitrittserklaerung true .muendlich false false = .zurueckzuweisenNichtBefugt ∧
    beitrittserklaerung false .schriftlich false true = .nichtGeregelt ∧
    erkenntnisGesperrt258 .zurueckzuweisenNichtBefugt false = true ∧
    erkenntnisGesperrt258 .zurueckzuweisenNichtBefugt true = false ∧
    erkenntnisGesperrt258 .zurueckzuweisenRechtskraft false = false ∧
    beitrittsbefugt true false = true ∧ beitrittsbefugt true true = false ∧ beitrittsbefugt false false = false := by
  decide

/-- § 259 Abs 1 BAO: Beitritt zur Beschwerde gegen einen Zerlegungs- oder Zuteilungsbescheid.
    * @key 10003940/p259/abs1 -/
def beitrittZerlegung (zerlegungOderZuteilung istKoerperschaft78 istAbgabepflichtiger : Bool) : Bool :=
  zerlegungOderZuteilung && (istKoerperschaft78 || istAbgabepflichtiger)

/-- § 259 Abs 2 BAO: Muss das Finanzamt verständigen? Nur bei Zerlegungs- und Zuteilungsbescheiden; den
    Abgabepflichtigen immer, die Körperschaften, wenn ihre Interessen berührt werden.
    * @key 10003940/p259/abs2 -/
def zuVerstaendigen (zerlegungOderZuteilung istAbgabepflichtiger koerperschaftBeruehrt : Bool) : Bool :=
  zerlegungOderZuteilung && (istAbgabepflichtiger || koerperschaftBeruehrt)

/-- § 259 Abs 3 BAO: letzter Tag für die Beitrittserklärung, ein Monat nach Zustellung der Mitteilung.
    * @key 10003940/p259/abs3 -/
def beitrittsfristEnde (k : Kalender) (zustellung : Datum) : Tag := fristEnde k (.monate 1) zustellung

/-- § 259 Abs 3 BAO: Wird die Erklärung nicht innerhalb der Frist abgegeben, läuft das Verfahren ohne die
    Berechtigten weiter. `abgegeben = none`: nie.
    * @key 10003940/p259/abs3 -/
def ohneTeilnahme (k : Kalender) (zustellung : Datum) (abgegeben : Option Tag) : Bool :=
  match abgegeben with
  | some t => decide (beitrittsfristEnde k zustellung < t)
  | none => true

/-- § 259: Beispiele. Zustellung 4. Jänner 2027: Frist bis 4. Februar 2027.
    * @key 10003940/p259/abs1
    * @key 10003940/p259/abs2 -/
theorem bao254_zerlegung_beispiele :
    beitrittZerlegung true true false = true ∧ beitrittZerlegung true false true = true ∧
    beitrittZerlegung true false false = false ∧ beitrittZerlegung false true true = false ∧
    zuVerstaendigen true true false = true ∧ zuVerstaendigen true false true = true ∧
    zuVerstaendigen true false false = false ∧ zuVerstaendigen false true true = false ∧
    ohneTeilnahme kalender2026 ⟨2027, 1, 4⟩ (some (tagNr 2027 2 4)) = false ∧
    ohneTeilnahme kalender2026 ⟨2027, 1, 4⟩ (some (tagNr 2027 2 5)) = true ∧
    ohneTeilnahme kalender2026 ⟨2027, 1, 4⟩ none = true := by
  decide

/-! ## Zurückweisung (§ 260) -/

/-- Ergebnis der Prüfung, ob die Beschwerde zurückzuweisen ist. -/
inductive Zurueckweisung where
  /-- Nicht zulässig (lit a). -/
  | unzulaessig
  /-- Nicht fristgerecht (lit b). -/
  | verspaetet
  /-- Es ist nichts eingelangt: es gibt keine Beschwerde, die zurückzuweisen wäre. -/
  | nichtEingebracht
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 260 Abs 1 und 2 BAO: `zulaessig` ist die Wertung der Zulässigkeit (ohne den Verzicht), `ausgang` die
    Rechtzeitigkeit (`Beschwerde.pruefe`). Vor Beginn der Frist eingebracht ist nicht verspätet.
    * @key 10003940/p260/abs1/satz1
    * @key 10003940/p260/abs1/lita
    * @key 10003940/p260/abs1/litb
    * @key 10003940/p260/abs2 -/
def zurueckweisung260 (verzichtHindert : Bool) (zulaessig : Wertung) (ausgang : Beschwerde.Ausgang) :
    Zurueckweisung :=
  if ausgang = .nichtEingelangt then .nichtEingebracht
  else if verzichtHindert || zulaessig = .nein then .unzulaessig
  else if ausgang = .verspaetet then .verspaetet
  else if zulaessig = .offen then .offen
  else .keine

/-- § 260 Abs 2 BAO: Ein Einbringen vor Beginn der Frist allein führt zu keiner Zurückweisung.
    * @key 10003940/p260/abs2 -/
theorem bao254_verfrueht_nicht_zurueckgewiesen :
    zurueckweisung260 false .ja .keinFristbeginn = .keine := by decide

/-- § 260 Abs 1 BAO: beide Gründe und ihre Grenzen.
    * @key 10003940/p260/abs1/satz1 -/
theorem bao_zurueckweisung_beispiele :
    zurueckweisung260 false .ja .rechtzeitig = .keine ∧
    zurueckweisung260 false .ja .verspaetet = .verspaetet ∧
    zurueckweisung260 false .nein .rechtzeitig = .unzulaessig ∧
    zurueckweisung260 true .ja .rechtzeitig = .unzulaessig ∧
    zurueckweisung260 false .offen .rechtzeitig = .offen ∧
    zurueckweisung260 false .offen .verspaetet = .verspaetet ∧
    zurueckweisung260 false .ja .nichtEingelangt = .nichtEingebracht := by
  decide

/-! ## Gegenstandslosigkeit (§ 261) -/

/-- Der spätere Bescheid (§ 261 Abs 1). -/
inductive Spaeter where
  /-- Tritt an die Stelle des angefochtenen Bescheides (lit a). -/
  | ersetzend
  /-- Ändert oder hebt ihn auf (lit b). -/
  | aendernd
  /-- Etwas anderes, etwa eine bloße Begründung. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 261 Abs 1 BAO: Ist die Beschwerde als gegenstandslos zu erklären? Andere Bescheide als die der lit a
    und b regelt Abs 1 nicht (`offen`).
    * @key 10003940/p261/abs1/satz1
    * @key 10003940/p261/abs1/lita
    * @key 10003940/p261/abs1/litb -/
def gegenstandslos261 (bescheid : Spaeter) (rechnungGetragen : Wertung) : Wertung :=
  if bescheid = .sonst then .offen else rechnungGetragen

/-- § 261 Abs 1: beide Arten des späteren Bescheides, ja und nein.
    * @key 10003940/p261/abs1/lita
    * @key 10003940/p261/abs1/litb -/
theorem bao254_gegenstandslos261_beispiele :
    gegenstandslos261 .ersetzend .ja = .ja ∧ gegenstandslos261 .aendernd .ja = .ja ∧
    gegenstandslos261 .aendernd .nein = .nein ∧ gegenstandslos261 .ersetzend .offen = .offen ∧
    gegenstandslos261 .sonst .ja = .offen := by
  decide

/-- § 261 Abs 2 BAO: Wird der Beschwerde gegen einen aufhebenden Bescheid (§ 299 Abs 1, § 300 Abs 1) oder
    gegen die Wiederaufnahme (§ 307 Abs 1) entsprochen, ist die Beschwerde gegen den ersetzenden Bescheid bzw.
    die Sachentscheidung gegenstandslos.
    * @key 10003940/p261/abs2 -/
def folgeBeschwerdeGegenstandslos (ersteBeschwerdeEntsprochen : Bool) (folgeGegenErsatzOderSache : Bool) : Bool :=
  ersteBeschwerdeEntsprochen && folgeGegenErsatzOderSache

/-- § 261 Abs 2: nur beides zusammen.
    * @key 10003940/p261/abs2 -/
theorem bao254_folge_nur_bei_entsprechen :
    folgeBeschwerdeGegenstandslos true true = true ∧ folgeBeschwerdeGegenstandslos false true = false ∧
    folgeBeschwerdeGegenstandslos true false = false := by decide

end AustrianLawLean.BAO.Beschwerdewirkung254
