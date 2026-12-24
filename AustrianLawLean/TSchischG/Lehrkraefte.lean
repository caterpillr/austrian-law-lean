import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TSchischG.Betrieb

/-!
# Tiroler Schischulgesetz 1995: Lehrkräfte und Zulassung zu den Prüfungen (§ 9, §§ 18 bis 32b, § 39)

Fassung: RIS, Landesrecht Tirol, geltende Fassung vom 13. Dezember 2026, Gesetz LGBl. Nr. 15/1995, zuletzt geändert durch LGBl. Nr. 22/2026
(Gesetzesnummer 10000183). Dokumentnummern: § 9 `LTI40041911`, § 18 `LTI40029394`, § 20 `LTI40029396`, § 22 `LTI40029398`, § 24 `LTI40029400`,
§ 26 `LTI40029402`, § 28 `LTI40029404`, § 30 `LTI40029406`, § 32 `LTI40029408`, § 32b `LTI40029410`, § 39 `LTI40029417`.

* **§ 9 Abs 1 TSchischG:** „Als Lehrkräfte an einer Schischule dürfen verwendet werden: a) für die Erteilung von Unterricht im alpinen Schilaufen
  1. Diplomschilehrer und Landesschilehrer, 2. Diplomsnowboardlehrer, jedoch nur vorübergehend in der Zeit, in der ein Diplomschilehrer oder ein
  Landesschilehrer nicht zur Verfügung steht, 3. Schilehreranwärter, jedoch nur auf Pisten; b) für die Erteilung von Unterricht im
  Snowboardfahren 1. Diplomsnowboardlehrer und Snowboardlehrer, 2. Diplomschilehrer, jedoch nur vorübergehend in der Zeit, in der ein
  Diplomsnowboardlehrer oder ein Snowboardlehrer nicht zur Verfügung steht, 3. Snowboardlehreranwärter, jedoch nur auf Pisten; c) für die
  Erteilung von Unterricht im Langlaufen 1. Diplomlanglauflehrer, 2. Diplomschilehrer und Diplomsnowboardlehrer, jedoch nur vorübergehend in
  der Zeit, in der ein Diplomlanglauflehrer oder ein Langlauflehrer nicht zur Verfügung steht, 3. Langlauflehrer und Langlauflehreranwärter,
  jedoch nur auf Loipen und Pisten; d) für das Führen und Begleiten von Personen auf Schitouren 1. Schiführer und Snowboardführer, 2. Berg- und
  Schiführer.“
* **§ 9 Abs 2 und 2a TSchischG:** „Die im Abs. 1 genannten Lehrkräfte dürfen nur dann verwendet werden, wenn sie ihrer Verpflichtung zur
  Fortbildung nach § 40 dieses Gesetzes bzw. nach § 13 Abs. 2 des Tiroler Bergsportführergesetzes nachgekommen sind.“ „Fremdsprachige Personen
  dürfen als Lehrkräfte an einer Schischule nur dann verwendet werden, wenn sie über die im Interesse der Sicherheit der Gäste unbedingt
  erforderlichen Kenntnisse der deutschen Sprache verfügen.“
* **§ 18 Abs 1 TSchischG:** „Zur Schilehrer-Anwärterprüfung dürfen nur Personen zugelassen werden, die das 16. Lebensjahr vollendet und an einem
  Ausbildungslehrgang nach § 17 Abs. 1 teilgenommen haben.“ Ebenso § 26 Abs 1 (Snowboardlehrer-Anwärterprüfung) und § 30 Abs 1
  (Langlauflehrer-Anwärterprüfung) jeweils mit dem Lehrgang nach § 25 Abs. 1 bzw. § 29 Abs. 1.
* **§ 20 Abs 1 Satz 1 TSchischG:** „Zur Landesschilehrerprüfung dürfen nur Personen zugelassen werden, die das 17. Lebensjahr vollendet haben,
  eine mindestens dreiwöchige Tätigkeit als Lehrkraft an einer inländischen Schischule oder an einer Sportanstalt des Bundes nachweisen und an
  einem Ausbildungslehrgang nach § 19 Abs. 1 teilgenommen haben.“ Ebenso § 28 Abs 1 (Snowboardlehrerprüfung) und § 32 Abs 1
  (Langlauflehrerprüfung).
* **§ 22 Abs 1 Satz 1 TSchischG:** „Zur Diplomschilehrerprüfung dürfen nur Personen zugelassen werden, die das 18. Lebensjahr vollendet haben, eine
  mindestens dreimonatige Tätigkeit als Landesschilehrer an einer inländischen Schischule oder an einer Sportanstalt des Bundes nachweisen und
  an einem Ausbildungslehrgang nach § 21 Abs. 1 teilgenommen haben.“ Ebenso § 32b Abs 1 (Diplomlanglauflehrerprüfung, Tätigkeit als
  Langlauflehrer).
* **§ 24 Abs 1 Satz 1 TSchischG:** „Zur Schiführerprüfung dürfen nur Personen zugelassen werden, die an einem Ausbildungslehrgang nach § 23 Abs. 1
  teilgenommen haben.“
* **§ 39 TSchischG:** „Die Bezirksverwaltungsbehörde kann einer Person auf deren Antrag die Nachsicht vom Erfordernis der Teilnahme am
  entsprechenden Ausbildungslehrgang für die Zulassung zur Prüfung nach § 18, § 20, § 22, § 24, § 26, § 28, § 30, § 32, § 32b oder § 33
  erteilen, wenn auf Grund einer sonstigen Ausbildung und der bisherigen Tätigkeit dieser Person angenommen werden kann, daß sie über die
  entsprechenden Fertigkeiten und Kenntnisse verfügt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "Tiroler Schischulgesetz"` bei VfGH, OGH (Justiz) und VwGH (auch mit „§ 3“): jeweils 0 Treffer; beim Landesverwaltungsgericht
Tirol ein Treffer zu § 5 und § 57 (siehe `TSchischG.Vorbehalt`), keiner zu § 9 oder zu den Prüfungen (13. 12. 2026). Kein Rechtsprechungssatz in
diesem Modul.

## Befunde

* **Anwärter dürfen nur auf Pisten (Langlauf: Loipen und Pisten) unterrichten (`anwaerter_nur_auf_pisten_und_loipen`):** Für jede Kombination aus
  Qualifikation, Fach, Gelände und Verfügbarkeit gilt: Ist eine Anwärterin oder ein Anwärter nach § 9 Abs 1 vorgesehen, dann im alpinen Schilauf
  und im Snowboarden nur auf der Piste, im Langlauf auf der Loipe oder der Piste; im freien Schiraum nie.
* **Die Vertretung ist eng (`diplomschilehrer_fremdes_fach_nur_vertretung`):** Ein Diplomschilehrer darf Snowboard oder Langlauf nur unterrichten,
  wenn die dafür vorgesehene Lehrkraft nicht zur Verfügung steht; der Satz sagt nur, dass Snowboard und Langlauf an diese Bedingung gebunden sind, nichts über das alpine Fach.
* **Das Führen auf Schitouren ist den Führern vorbehalten (`tour_nur_fuehrer`):** Für das Führen und Begleiten sind nur Schiführer,
  Snowboardführer sowie Berg- und Schiführer vorgesehen; umgekehrt sind diese drei nirgends sonst vorgesehen (`fuehrer_nur_tour`). Ein
  Diplomschilehrer kann also nach § 9 Abs 1 nie Gäste auf einer Schitour führen.
* **Fehlende Fortbildung schlägt jede offene Frage (`ohne_fortbildung_nie`):** Wer seiner Fortbildungspflicht nicht nachgekommen ist, darf nicht
  verwendet werden, auch wenn die Deutschkenntnisse offen sind (feststehend schlägt offen).
* **Zu jung ist zu jung (`zu_jung_nie_zugelassen`):** Hat die Person das Mindestalter am Stichtag nicht vollendet, ist sie nicht zugelassen,
  gleichgültig, wie es mit Tätigkeit und Lehrgang steht; ein bloßes „offen“ in der Tätigkeit ändert daran nichts.
* **Wer zur Diplomschilehrerprüfung zugelassen ist, ist auch alt genug für die Landesschilehrerprüfung (`diplom_alter_genuegt_fuer_landes`):**
  Das Mindestalter der Stufen steigt von 16 über 17 auf 18 Jahre; wer die 18 hat, hat die 17.
* **Das Alter zählt nach der zivilrechtlichen Regel (Lesart):** „das 17. Lebensjahr vollendet“ ist am Tag des 17. Geburtstags erfüllt
  (`alter_grenze_beidseitig`: der Tag vor dem Geburtstag nicht, der Geburtstag selbst schon). Die Gegenmeinung des VwGH zur Vollendung nach
  Ablauf des Geburtstags steht in `Grundlagen.Lebensalter`.

## Nicht modelliert

* Die „vorübergehende“ Dauer einer Vertretung (§ 9 Abs 1, Verfügbarkeit der vorrangigen Lehrkraft): `vorgesehen` nimmt die Verfügbarkeit als Tatsache der Eingabe und misst keine Dauer.
* § 10 (Kinderbetreuungspersonen): „bis zum 7. Lebensjahr“ lässt mehrere Lesarten zu (Kinder unter sechs, unter sieben oder bis zum siebenten
  Geburtstag); das Modell entscheidet das nicht, ohne dass eine Quelle es klärt.
* § 22 Abs 1 Satz 2 und 3 (Diplomschilehrerprüfung im Bereich Snowboard, Tätigkeit dann als Snowboardlehrer): `Pruefung.diplomschilehrer` meint die alpine Fassung. Die Lehrgänge der einzelnen Prüfungen unterscheidet `Bewerber.lehrgangBesucht` nicht (gemeint ist der für die jeweilige Prüfung vorgesehene). Für Anwärter, die nach § 40 Abs 2 keine Fortbildungspflicht trifft, ist `fortbildungNachgekommen` mit `true` anzugeben.
* Die Unternehmerprüfung (§ 33), die Prüfungen der Schilehrer-Anwärter über den Lehrgang hinaus, der Prüfungsstoff, Wiederholung und Bescheide
  über die Ablehnung der Zulassung (§ 35); die Fortbildung selbst (§ 40, `TSchischG.Fortbildung`), die Gleichwertigkeit
  ausländischer Tätigkeit (§ 20 Abs 1 Satz 2) und die Anerkennung anderer Ausbildungen (§ 37).
* Ob die nachgewiesene Tätigkeit die verlangte Rolle hatte („als Lehrkraft“, „als Landesschilehrer“, „als Langlauflehrer“) und an einer
  inländischen Schischule oder Sportanstalt des Bundes erfolgte: `Bewerber.taetigkeit` setzt das voraus (Tatsache der Eingabe).
* Die Nachsicht nach § 39 selbst (Ermessen der Bezirksverwaltungsbehörde): `Bewerber.nachsichtErteilt` ist eine Tatsache der Eingabe; wer
  sie nicht hat, aber beantragt hat, ist `false`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9, §§ 18 bis 32b, § 39 Tiroler Schischulgesetz 1995 | `anwaerter_nur_auf_pisten_und_loipen`, `tour_nur_fuehrer`, `ohne_fortbildung_nie`, `zu_jung_nie_zugelassen`, `diplom_alter_genuegt_fuer_landes`, `wochen_gegen_monate`

namespace AustrianLawLean.TSchischG.Lehrkraefte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TSchischG.Betrieb

/-! ## Wer darf an einer Schischule unterrichten oder führen (§ 9) -/

/-- § 9 Abs 1: die Qualifikationen, die die lit a bis d nennen. -/
inductive Qualifikation where
  | diplomSchilehrer
  | landesSchilehrer
  | schilehrerAnwaerter
  | diplomSnowboardlehrer
  | snowboardlehrer
  | snowboardlehreranwaerter
  | diplomLanglauflehrer
  | langlauflehrer
  | langlauflehreranwaerter
  /-- Schiführer (Prüfung nach § 24). -/
  | schifuehrer
  /-- Snowboardführer (Schiführerprüfung im Bereich Snowboard, § 24 Abs 1 Satz 2). -/
  | snowboardfuehrer
  /-- Berg- und Schiführer nach dem Tiroler Bergsportführergesetz. -/
  | bergUndSchifuehrer
  deriving DecidableEq, Repr

/-- § 9 Abs 1 lit a bis d: das Fach, für das die Lehrkraft verwendet wird. -/
inductive Fach where
  /-- lit a: Unterricht im alpinen Schilaufen. -/
  | alpin
  /-- lit b: Unterricht im Snowboardfahren. -/
  | snowboard
  /-- lit c: Unterricht im Langlaufen. -/
  | langlauf
  /-- lit d: Führen und Begleiten von Personen auf Schitouren. -/
  | tour
  deriving DecidableEq, Repr

/-- § 9 Abs 1: das Gelände, auf dem die Lehrkraft verwendet wird. -/
inductive Gelaende where
  | piste
  | loipe
  | freierSchiraum
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Ist die Qualifikation `q` für `fach` auf `gelaende` vorgesehen? `fachkraftVerfuegbar` ist die Tatsache, ob die in der jeweiligen
    Ziffer genannte vorrangige Lehrkraft (zu lit a Z 2: ein Diplomschilehrer oder Landesschilehrer, zu lit b Z 2: ein Diplomsnowboardlehrer
    oder Snowboardlehrer, zu lit c Z 2: ein Diplomlanglauflehrer oder Langlauflehrer) zur Verfügung steht; die „vorübergehende“ Dauer der
    Vertretung ist dabei nicht gemessen (siehe `Nicht modelliert` in diesem Modul). -/
def vorgesehen (q : Qualifikation) (fach : Fach) (g : Gelaende) (fachkraftVerfuegbar : Bool) : Bool :=
  match fach with
  | .alpin =>
    match q with
    | .diplomSchilehrer | .landesSchilehrer => true
    | .diplomSnowboardlehrer => !fachkraftVerfuegbar
    | .schilehrerAnwaerter => g == .piste
    | _ => false
  | .snowboard =>
    match q with
    | .diplomSnowboardlehrer | .snowboardlehrer => true
    | .diplomSchilehrer => !fachkraftVerfuegbar
    | .snowboardlehreranwaerter => g == .piste
    | _ => false
  | .langlauf =>
    match q with
    | .diplomLanglauflehrer => true
    | .diplomSchilehrer | .diplomSnowboardlehrer => !fachkraftVerfuegbar
    | .langlauflehrer | .langlauflehreranwaerter => g == .loipe || g == .piste
    | _ => false
  | .tour =>
    match q with
    | .schifuehrer | .snowboardfuehrer | .bergUndSchifuehrer => true
    | _ => false

/-- § 9 Abs 1, 2 und 2a: Darf die Lehrkraft verwendet werden? Neben der Vorsehung nach Abs 1 verlangt Abs 2 die erfüllte Fortbildungspflicht und
    Abs 2a bei fremdsprachigen Personen ausreichende Deutschkenntnisse (Wertung des Aufrufers, nur bei Fremdsprachigkeit von Belang). Ein
    feststehendes „nein“ (nicht vorgesehen, Fortbildung fehlt) geht der offenen Deutschfrage vor. -/
def darfVerwendetWerden (q : Qualifikation) (fach : Fach) (g : Gelaende) (fachkraftVerfuegbar fortbildungNachgekommen fremdsprachig : Bool)
    (deutschAusreichend : Wertung) : Wertung :=
  if !vorgesehen q fach g fachkraftVerfuegbar then .nein
  else if !fortbildungNachgekommen then .nein
  else if fremdsprachig then deutschAusreichend
  else .ja

/-- **Satz (§ 9 Abs 1 lit a Z 3, lit b Z 3, lit c Z 3):** Anwärter sind für alpin und Snowboard nur auf der Piste vorgesehen, die
    Langlauf-Anwärter auf der Loipe oder der Piste; im freien Schiraum nie. -/
theorem anwaerter_nur_auf_pisten_und_loipen (q : Qualifikation) (fach : Fach) (g : Gelaende) (v : Bool)
    (h : vorgesehen q fach g v = true) :
    ((q = .schilehrerAnwaerter ∨ q = .snowboardlehreranwaerter) → g = .piste) ∧
    (q = .langlauflehreranwaerter → g = .loipe ∨ g = .piste) := by
  cases q <;> cases fach <;> cases g <;> cases v <;> simp [vorgesehen] at h ⊢

/-- **Satz (§ 9 Abs 1 lit b Z 2, lit c Z 2):** Ein Diplomschilehrer ist für Snowboard und Langlauf nur vorgesehen, wenn die vorrangige Lehrkraft
    nicht zur Verfügung steht. (Der Satz sagt nur das; wann er im alpinen Fach vorgesehen ist, zeigt `vorgesehen`, nicht dieser Satz.) -/
theorem diplomschilehrer_fremdes_fach_nur_vertretung (fach : Fach) (g : Gelaende) (v : Bool)
    (h : vorgesehen .diplomSchilehrer fach g v = true) :
    fach = .alpin ∨ ((fach = .snowboard ∨ fach = .langlauf) ∧ v = false) := by
  cases fach <;> cases v <;> simp [vorgesehen] at h ⊢

/-- **Satz (§ 9 Abs 1 lit d):** Für das Führen und Begleiten auf Schitouren sind nur Schiführer, Snowboardführer sowie Berg- und Schiführer
    vorgesehen. -/
theorem tour_nur_fuehrer (q : Qualifikation) (g : Gelaende) (v : Bool) (h : vorgesehen q .tour g v = true) :
    q = .schifuehrer ∨ q = .snowboardfuehrer ∨ q = .bergUndSchifuehrer := by
  cases q <;> simp [vorgesehen] at h ⊢

/-- **Satz (§ 9 Abs 1 lit d, Umkehrung):** Schiführer, Snowboardführer sowie Berg- und Schiführer sind für den Unterricht in keinem Fach
    vorgesehen, sondern nur für das Führen. -/
theorem fuehrer_nur_tour (q : Qualifikation) (hq : q = .schifuehrer ∨ q = .snowboardfuehrer ∨ q = .bergUndSchifuehrer)
    (fach : Fach) (g : Gelaende) (v : Bool) (h : vorgesehen q fach g v = true) : fach = .tour := by
  rcases hq with rfl | rfl | rfl <;> cases fach <;> simp [vorgesehen] at h ⊢

/-- **Satz (§ 9 Abs 2, feststehend schlägt offen):** Ist die Fortbildungspflicht nicht erfüllt, darf die Lehrkraft nicht verwendet werden,
    gleichgültig, wie die Deutschfrage steht. -/
theorem ohne_fortbildung_nie (q : Qualifikation) (fach : Fach) (g : Gelaende) (v fremd : Bool) (d : Wertung) :
    darfVerwendetWerden q fach g v false fremd d = .nein := by
  unfold darfVerwendetWerden
  cases h : vorgesehen q fach g v <;> simp

/-- **Satz (§ 9 Abs 2a):** Bei einer vorgesehenen, fortgebildeten, fremdsprachigen Lehrkraft entscheidet allein die Deutschfrage; offen bleibt
    offen. Bei nicht fremdsprachigen: ja. -/
theorem deutsch_entscheidet (q : Qualifikation) (fach : Fach) (g : Gelaende) (v : Bool) (hv : vorgesehen q fach g v = true) (d : Wertung) :
    darfVerwendetWerden q fach g v true true d = d ∧ darfVerwendetWerden q fach g v true false d = .ja := by
  simp [darfVerwendetWerden, hv]

/-- Beispiele für jeden Ausgang von `darfVerwendetWerden`: ja, nein (Anwärter im freien Schiraum), offen (fremdsprachig, Deutsch offen). -/
theorem verwendung_alle_ausgaenge :
    darfVerwendetWerden .schilehrerAnwaerter .alpin .piste true true false .nein = .ja ∧
    darfVerwendetWerden .schilehrerAnwaerter .alpin .freierSchiraum true true false .ja = .nein ∧
    darfVerwendetWerden .diplomSchilehrer .snowboard .piste false true true .offen = .offen ∧
    darfVerwendetWerden .diplomSchilehrer .snowboard .piste true true true .offen = .nein := by decide

/-! ## Zulassung zu den Prüfungen (§§ 18, 20, 22, 24, 26, 28, 30, 32, 32b, § 39) -/

/-- Die Prüfungen mit Zulassungsvoraussetzungen in den §§ 18 bis 32b. -/
inductive Pruefung where
  /-- § 18. -/
  | schilehrerAnwaerter
  /-- § 20. -/
  | landesschilehrer
  /-- § 22. -/
  | diplomschilehrer
  /-- § 24 (ohne Mindestalter und ohne Tätigkeitsnachweis). -/
  | schifuehrer
  /-- § 26. -/
  | snowboardlehrerAnwaerter
  /-- § 28. -/
  | snowboardlehrer
  /-- § 30. -/
  | langlauflehrerAnwaerter
  /-- § 32. -/
  | langlauflehrer
  /-- § 32b. -/
  | diplomlanglauflehrer
  deriving DecidableEq, Repr

/-- Die Dauer einer Tätigkeit: in Wochen oder in Monaten, wie das Gesetz sie nennt. -/
inductive Dauer where
  | wochen (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- Dauer in Tagen: Untergrenze (Wochen zu sieben Tagen, Monate nach `Datum.monateUntergrenze`). -/
def Dauer.tageMin : Dauer → Nat
  | .wochen n => 7 * n
  | .monate n => Datum.monateUntergrenze n

/-- Dauer in Tagen: Obergrenze (Wochen zu sieben Tagen, Monate nach `Datum.monateObergrenze`). -/
def Dauer.tageMax : Dauer → Nat
  | .wochen n => 7 * n
  | .monate n => Datum.monateObergrenze n

/-- Genügt die nachgewiesene Dauer `nachgewiesen` der verlangten `verlangt`? Gleiche Einheit: Zahlenvergleich. Verschiedene Einheiten: `ja`, wenn
    selbst die kürzeste mögliche Länge der nachgewiesenen Dauer die längste mögliche der verlangten erreicht, `nein`, wenn die längste mögliche
    der nachgewiesenen die kürzeste der verlangten unterschreitet, sonst `offen`. -/
def Dauer.genuegt (nachgewiesen verlangt : Dauer) : Wertung :=
  match nachgewiesen, verlangt with
  | .wochen a, .wochen b => Wertung.ofBool (decide (b ≤ a))
  | .monate a, .monate b => Wertung.ofBool (decide (b ≤ a))
  | _, _ =>
    if verlangt.tageMax ≤ nachgewiesen.tageMin then .ja
    else if nachgewiesen.tageMax < verlangt.tageMin then .nein
    else .offen

/-- § 18 Abs 1, § 20 Abs 1, § 22 Abs 1, § 24 Abs 1, § 26 Abs 1, § 28 Abs 1, § 30 Abs 1, § 32 Abs 1, § 32b Abs 1: das Mindestalter in vollendeten
    Lebensjahren; `none` bei der Schiführerprüfung (§ 24 nennt keines). -/
def mindestalter : Pruefung → Option Nat
  | .schilehrerAnwaerter | .snowboardlehrerAnwaerter | .langlauflehrerAnwaerter => some 16
  | .landesschilehrer | .snowboardlehrer | .langlauflehrer => some 17
  | .diplomschilehrer | .diplomlanglauflehrer => some 18
  | .schifuehrer => none

/-- § 20 Abs 1, § 22 Abs 1, § 28 Abs 1, § 32 Abs 1, § 32b Abs 1: die verlangte Mindestdauer der Tätigkeit; `none`, wo das Gesetz keine verlangt. -/
def taetigkeitVerlangt : Pruefung → Option Dauer
  | .landesschilehrer | .snowboardlehrer | .langlauflehrer => some (.wochen 3)
  | .diplomschilehrer | .diplomlanglauflehrer => some (.monate 3)
  | .schilehrerAnwaerter | .snowboardlehrerAnwaerter | .langlauflehrerAnwaerter | .schifuehrer => none

/-- Eine Person, die sich zu einer Prüfung meldet. Alle Felder sind Pflichtfelder. -/
structure Bewerber where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Teilnahme am Ausbildungslehrgang (Tatsache). -/
  lehrgangBesucht : Bool
  /-- § 39: die Nachsicht von der Teilnahme am Lehrgang ist erteilt (Tatsache; Ermessen der Behörde, nicht modelliert). -/
  nachsichtErteilt : Bool
  /-- Nachgewiesene einschlägige Tätigkeit (Rolle und Ort wie im Gesetz verlangt, Tatsache der Eingabe). -/
  taetigkeit : Dauer
  deriving DecidableEq, Repr

/-- Zulassung zu einer Prüfung am `stichtag`: Mindestalter (**Lesart:** nach § 903 Satz 1 ABGB mit Beginn des Geburtstages vollendet,
    `Datum.vollendetAmAnfang`), Lehrgang (oder Nachsicht nach § 39) und Tätigkeitsdauer, nach Kleene verknüpft. Ein feststehendes „nein“ eines
    Merkmals bestimmt das Ergebnis, auch wenn ein anderes offen ist. -/
def zugelassen (p : Pruefung) (b : Bewerber) (stichtag : Datum) : Wertung :=
  let alter : Wertung :=
    match mindestalter p with
    | none => .ja
    | some n => Wertung.ofBool (Datum.vollendetAmAnfang b.geburt stichtag n)
  let lehrgang : Wertung := Wertung.ofBool (b.lehrgangBesucht || b.nachsichtErteilt)
  let dauer : Wertung :=
    match taetigkeitVerlangt p with
    | none => .ja
    | some v => b.taetigkeit.genuegt v
  Wertung.und alter (Wertung.und lehrgang dauer)

/-- **Satz (§ 18 Abs 1 und folgende, feststehend schlägt offen):** Hat die Person das Mindestalter am Stichtag nicht vollendet, ist sie nicht
    zugelassen; das gilt unabhängig von Lehrgang und Tätigkeit. -/
theorem zu_jung_nie_zugelassen (p : Pruefung) (b : Bewerber) (stichtag : Datum) (n : Nat) (hn : mindestalter p = some n)
    (hjung : Datum.vollendetAmAnfang b.geburt stichtag n = false) : zugelassen p b stichtag = .nein := by
  simp [zugelassen, hn, hjung, Wertung.ofBool, Wertung.und]

/-- **Satz (§ 18 Abs 1 und folgende, § 39):** Ohne Lehrgang und ohne Nachsicht ist die Person nicht zugelassen. -/
theorem ohne_lehrgang_nie (p : Pruefung) (b : Bewerber) (stichtag : Datum) (h1 : b.lehrgangBesucht = false)
    (h2 : b.nachsichtErteilt = false) : zugelassen p b stichtag = .nein := by
  have key : ∀ a d : Wertung, Wertung.und a (Wertung.und .nein d) = .nein := by
    intro a d; cases a <;> cases d <;> rfl
  unfold zugelassen
  simp only [h1, h2, Bool.or_self, Wertung.ofBool]
  exact key _ _

/-- **Satz (§ 22 Abs 1 mit § 20 Abs 1):** Wer zur Diplomschilehrerprüfung (18 Jahre) zugelassen ist, hat am Stichtag auch das Mindestalter
    der Landesschilehrerprüfung (17 Jahre) vollendet. -/
theorem diplom_alter_genuegt_fuer_landes (b : Bewerber) (stichtag : Datum) (h : zugelassen .diplomschilehrer b stichtag = .ja) :
    Datum.vollendetAmAnfang b.geburt stichtag 17 = true := by
  have h18 : Datum.vollendetAmAnfang b.geburt stichtag 18 = true := by
    unfold zugelassen at h
    simp only [mindestalter] at h
    cases hv : Datum.vollendetAmAnfang b.geburt stichtag 18 <;> simp [hv, Wertung.ofBool, Wertung.und] at h ⊢
  have hm := Datum.geburtstag_monoton b.geburt (m := 17) (n := 18) (by omega)
  simp only [Datum.vollendetAmAnfang, le_wahr] at h18 hm ⊢
  omega

/-- **Satz (§ 20 Abs 1, Grenze beidseitig, Lesart):** Wer am 12. März 2010 geboren ist, hat am 11. März 2027 das 17. Lebensjahr noch nicht,
    am 12. März 2027 schon vollendet (Anfang des Geburtstages, § 903 Satz 1 ABGB). -/
theorem alter_grenze_beidseitig :
    Datum.vollendetAmAnfang ⟨2010, 3, 12⟩ ⟨2027, 3, 11⟩ 17 = false ∧ Datum.vollendetAmAnfang ⟨2010, 3, 12⟩ ⟨2027, 3, 12⟩ 17 = true := by decide

/-- **Satz (§ 20 Abs 1, § 22 Abs 1, Grenzen der Tätigkeit):** Drei Wochen genügen für die Landesschilehrerprüfung, zwei nicht; drei Monate für
    die Diplomschilehrerprüfung, zwei nicht. -/
theorem taetigkeit_grenzen :
    (Dauer.wochen 3).genuegt (.wochen 3) = .ja ∧ (Dauer.wochen 2).genuegt (.wochen 3) = .nein ∧
    (Dauer.monate 3).genuegt (.monate 3) = .ja ∧ (Dauer.monate 2).genuegt (.monate 3) = .nein := by decide

/-- **Satz (Einheiten):** Hat jemand 13 Wochen gearbeitet, genügt das für „dreimonatig“ nicht sicher (drei Monate können bis zu 92 Tage sein, 13
    Wochen sind 91): `offen`; 14 Wochen (98 Tage) genügen sicher, 12 Wochen (84 Tage) sicher nicht (kürzere Dreimonatsfrist: 89 Tage). -/
theorem wochen_gegen_monate :
    (Dauer.wochen 13).genuegt (.monate 3) = .offen ∧ (Dauer.wochen 14).genuegt (.monate 3) = .ja ∧
    (Dauer.wochen 12).genuegt (.monate 3) = .nein := by decide

/-- Beispiele (Nicht-Leerheit): Eine Bewerberin, geboren am 12. März 2010, mit Lehrgang und drei Wochen Tätigkeit, ist am 12. März 2027 zur
    Landesschilehrerprüfung zugelassen (`ja`), einen Tag vorher nicht (`nein`); zur Diplomschilehrerprüfung am 12. März 2028 mit drei Monaten
    Tätigkeit zugelassen, mit nur 13 Wochen Tätigkeit `offen`. -/
theorem zulassung_beispiele :
    zugelassen .landesschilehrer ⟨⟨2010, 3, 12⟩, true, false, .wochen 3⟩ ⟨2027, 3, 12⟩ = .ja ∧
    zugelassen .landesschilehrer ⟨⟨2010, 3, 12⟩, true, false, .wochen 3⟩ ⟨2027, 3, 11⟩ = .nein ∧
    zugelassen .diplomschilehrer ⟨⟨2010, 3, 12⟩, true, false, .monate 3⟩ ⟨2028, 3, 12⟩ = .ja ∧
    zugelassen .diplomschilehrer ⟨⟨2010, 3, 12⟩, true, false, .wochen 13⟩ ⟨2028, 3, 12⟩ = .offen ∧
    zugelassen .landesschilehrer ⟨⟨2010, 3, 12⟩, false, true, .wochen 3⟩ ⟨2027, 3, 12⟩ = .ja ∧
    zugelassen .schifuehrer ⟨⟨2010, 3, 12⟩, true, false, .wochen 0⟩ ⟨2027, 1, 1⟩ = .ja := by decide

/-- **Satz (§§ 18, 22, Grenzen 16 und 18 Jahre beidseitig):** Die Anwärterprüfung ist ab dem 16. Geburtstag zugelassen, am Vortag nicht; die
    Diplomschilehrerprüfung ab dem 18. Geburtstag, am Vortag nicht. -/
theorem alter_grenzen_16_18 :
    zugelassen .schilehrerAnwaerter ⟨⟨2010, 3, 12⟩, true, false, .wochen 0⟩ ⟨2026, 3, 11⟩ = .nein ∧
    zugelassen .schilehrerAnwaerter ⟨⟨2010, 3, 12⟩, true, false, .wochen 0⟩ ⟨2026, 3, 12⟩ = .ja ∧
    zugelassen .diplomschilehrer ⟨⟨2010, 3, 12⟩, true, false, .monate 3⟩ ⟨2028, 3, 11⟩ = .nein ∧
    zugelassen .diplomschilehrer ⟨⟨2010, 3, 12⟩, true, false, .monate 3⟩ ⟨2028, 3, 12⟩ = .ja := by decide

end AustrianLawLean.TSchischG.Lehrkraefte
