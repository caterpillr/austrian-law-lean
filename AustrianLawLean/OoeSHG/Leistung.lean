import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Oberösterreichisches Sozialhilfegesetz 1998: Kostenbeitrag, Anspruch auf den Heimplatz, Kosten Dritter (§§ 9, 17 Abs 5 und 61 Oö. SHG)

Fassung: RIS, Landesrecht Oberösterreich, Stand 25. Dezember 2026, CC BY 4.0. Gesetzesnummer 10000617. § 9 `LOO40021453`
(ab 1. Jänner 2021), § 17 `LOO40025460` (ab 1. Jänner 2025), § 61 `LOO40011522` (ab 1. Oktober 2011).

Zitate (wörtlich, Auszüge):
* **§ 9 Abs 2:** „Für Leistungen sozialer Hilfe in Form von persönlicher Hilfe (§ 12) haben Hilfebedürftige einen angemessenen
  Kostenbeitrag zu entrichten.“ und „Der Kostenbeitrag kann die Höhe eines kostendeckenden Entgelts erreichen“
* **§ 9 Abs 3:** „Für persönliche Hilfe in Form von Beratung darf kein Kostenbeitrag verlangt werden.“
* **§ 17 Abs 5:** „Sofern 1. eine hilfesuchende Person vorwiegend auf Grund ihrer altersbedingten Betreuungs- und Hilfebedürftigkeit
  nicht imstande ist, ein selbständiges und unabhängiges Leben zu führen oder besonderer Pflege bedarf, 2. der Pflegebedarf nicht
  durch andere Hilfen gemäß § 12 abgedeckt werden kann und 3. die Zusicherung der Hilfeleistung durch den Träger der Einrichtung
  vorliegt, besteht auf Hilfe in stationären Einrichtungen und Hilfe in spezifischen Wohnformen für pflegebedürftige chronisch
  Kranke ein Rechtsanspruch.“
* **§ 61 Abs 1:** „Musste Hilfe zur Pflege so dringend geleistet werden, dass die Behörde nicht rechtzeitig benachrichtigt werden
  konnte, sind der Person oder Einrichtung, die diese Hilfe geleistet hat, auf ihren Antrag die Kosten zu ersetzen.“
* **§ 61 Abs 2:** „wenn 1. der Antrag auf Kostenersatz innerhalb von vier Monaten ab Beginn der Hilfeleistung bei der Behörde, die
  gemäß § 66 Abs. 7 über den Kostenersatzanspruch zu entscheiden hat, eingebracht wurde; 2. die Person oder Einrichtung, die Hilfe
  nach Abs. 1 geleistet hat, Ersatz der aufgewendeten Kosten nach keiner anderen gesetzlichen Grundlage trotz angemessener
  Rechtsverfolgung erhält.“
* **§ 61 Abs 3:** „Kosten einer Hilfe nach Abs. 1 sind nur bis zu jenem Betrag zu ersetzen, der aufgelaufen wäre, wenn soziale Hilfe
  zur Pflege geleistet worden wäre.“

## Geltungsbeginn

§ 9: Die Fassung bis 31. Dezember 2020 (`LOO40018736`) hatte keinen Abs 2a (Familienhilfe). § 17 Abs 5: Die Fassung bis 31.
Dezember 2024 (`LOO40018738`) hatte dieselben drei Voraussetzungen; Satz 2 (Feststellung unter Beiziehung des regionalen Trägers)
kam dazu. Die Funktionen antworten vor den genannten Tagen mit `none`; ältere Fassungen sind nur so weit gelesen, wie hier genannt.

## Lesarten

* § 17 Abs 5 Z 1: ‚vorwiegend auf Grund ihrer altersbedingten … Hilfebedürftigkeit‘ steht vor ‚nicht imstande …‘ und vor ‚oder besonderer
  Pflege bedarf‘. Ob besondere Pflege auch ohne Altersbedingtheit genügt, ist offen; darum gibt `besonderePflege` allein nur `offen`.
* `antrag` ist der Tag des Einlangens. Die Aufgabe zur Post (§ 33 Abs 3 AVG) ist nicht modelliert; ein `nein` steht daher nur
  für persönlich oder elektronisch Eingebrachtes fest.
* § 61 Abs 2 Z 1: Ob die vier Monate eine Verfahrensfrist (AVG) oder eine materiellrechtliche Frist sind (Art 5 EuFrÜb), ist offen;
  wo beide dasselbe ergeben, steht die Antwort fest.
* **COVID-19:** § 2 Abs 1 Z 1 des Verwaltungsrechtlichen COVID-19-Begleitgesetzes (`NOR40222503`): „Die Zeit vom 22. März 2020 bis zum
  Ablauf des 30. April 2020 wird nicht eingerechnet“ in die Zeit, in der ein verfahrenseinleitender Antrag zu stellen ist. Der Antrag
  nach § 61 ist ein solcher; das Fristende verschiebt sich um die nicht eingerechneten Tage. Endet die Frist rechnerisch am
  21. März 2020 (Samstag) oder beginnt sie im Zeitraum, rechnet das Modell beide Zählungen und sagt `offen`, wo sie auseinandergehen.

## Rechtsprechung

Abfragen (RIS, 25. Dezember 2026) beim VwGH: `§9` 30 Treffer (10 gelesen), `§17` 10, `§61` 2.

* VwGH 9. 9. 2009, 2006/10/0026 (ECLI:AT:VWGH:2009:2006100026.X01): Kostenersatz nach § 61 (ergangen zur Fassung LGBl. Nr. 68/2002) nur für Hilfeleistungen, »für die soziale
  Hilfe im Sinne des Gesetzes zu leisten gewesen wäre, somit nur dann und nur insoweit, als der Hilfeempfänger Anspruch auf
  Gewährung von sozialer Hilfe gehabt hätte«.
* VwGH 5. 10. 2016, Ro 2014/10/0045 (ECLI:AT:VWGH:2016:RO2014100045.J02): »Es entspricht nicht dem Gesetz, die Familienbeihilfe in den
  Einkommensbegriff einzubeziehen, wenn der Lebensunterhalt des Hilfeempfängers einschließlich der besonderen Bedürfnisse, die
  dieser als behinderter Mensch hat, erst im Zusammenwirken zwischen den im Rahmen der Unterbringung gewährten Leistungen
  einerseits und weiteren, dem Hilfeempfänger von anderen Stellen und aus anderen Titeln zugewendeten Geldleistungen andererseits
  sichergestellt ist«.

## Befunde

* **Beratung ist beitragsfrei (`beratung_frei`).**
* **Der Heimplatz ist erst ein Recht mit allen drei Voraussetzungen (`heim_ohne_zusicherung`):** Ohne Zusage der Einrichtung besteht
  kein Rechtsanspruch.
* **Vier Monate für die Kosten Dritter (`antrag_vier_monate`).** Im Frühjahr 2020 kamen die nicht eingerechneten Tage dazu
  (`antrag_frueh_2020`).

## Nicht modelliert

* § 9 Abs 1 (Einsatz der Mittel, Verordnung nach Abs 4), Abs 2 Satz 2 (Beitrag von Ehegatten), Abs 2a (Familienhilfe).
* § 17 Abs 5 Satz 2 (Verfahren der Feststellung) und die Dringlichkeit.
* Die allgemeinen Voraussetzungen des Heimanspruchs (§§ 6, 7, § 17 Abs 1): angenommen.
* Wie die Voraussetzungen festzustellen sind (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 17 Abs 5 und 61 Oö. SHG 1998 (Kostenbeitrag, Heimanspruch, Kosten Dritter) | `antrag_vier_monate`, `drittkosten_grenze`

namespace AustrianLawLean.OoeSHG.Leistung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5 argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder)

/-! ## Kostenbeitrag (§ 9 Abs 2 und 3) -/

/-- Die Form der Hilfe, soweit § 9 sie unterscheidet. -/
inductive Hilfeform where
  /-- Persönliche Hilfe in Form von Beratung. -/
  | beratung
  /-- Andere persönliche Hilfe (§ 12). -/
  | persoenlich
  /-- Eine andere Form (Geld- oder Sachleistung). -/
  | sonstige
deriving DecidableEq

/-- Seit diesem Tag gilt § 9 in der geltenden Fassung. -/
def giltAb9 : Datum := ⟨2021, 1, 1⟩

/-- § 9 Abs 2 Satz 1 und Abs 3: Ist ein Kostenbeitrag zu entrichten? Ausnahmen durch Verordnung (Abs 3 Satz 2) sind die Eingabe
    `verordnungsausnahme`. `none` vor 2021 und für andere Formen der Hilfe, für die § 9 Abs 2 und 3 nichts sagen. -/
def beitragspflichtig (tag : Datum) (form : Hilfeform) (verordnungsausnahme : Bool) : Option Bool :=
  if Datum.lt tag giltAb9 then none
  else match form with
    | .beratung => some false
    | .persoenlich => some (!verordnungsausnahme)
    | .sonstige => none

/-- **Beratung ist frei.** Ausgewiesen (entfaltet `beitragspflichtig`). -/
theorem beratung_frei (t : Datum) (a : Bool) (h : ¬ Datum.lt t giltAb9 = true) :
    beitragspflichtig t .beratung a = some false := by
  simp [beitragspflichtig, h]

example : beitragspflichtig ⟨2026, 1, 1⟩ .beratung false = some false := beratung_frei _ _ (by decide +kernel)
example : beitragspflichtig ⟨2026, 1, 1⟩ .persoenlich false = some true ∧ beitragspflichtig ⟨2026, 1, 1⟩ .persoenlich true = some false ∧
    beitragspflichtig ⟨2026, 1, 1⟩ .sonstige false = none ∧ beitragspflichtig ⟨2020, 12, 31⟩ .persoenlich false = none := by
  decide +kernel

/-- § 9 Abs 2 Satz 3: Der Beitrag kann höchstens die Höhe eines kostendeckenden Entgelts erreichen (Cent). -/
def beitragImRahmen (beitrag kostendeckend : Nat) : Bool := decide (beitrag ≤ kostendeckend)

example : beitragImRahmen 5000 5000 = true ∧ beitragImRahmen 5001 5000 = false := by decide

/-! ## Anspruch auf den Heimplatz (§ 17 Abs 5) -/

/-- Seit diesem Tag gilt § 17 Abs 5 in der geltenden Fassung. -/
def giltAb17 : Datum := ⟨2025, 1, 1⟩

/-- § 17 Abs 5 Z 1 bis 3: `altersbedingtUnselbststaendig` (Z 1) und `besonderePflege` (allein nur `offen`, Lesart im Kopf), `andereHilfenGenuegen` (Z 2: ist der
    Bedarf durch andere Hilfen nach § 12 abdeckbar?), `zusicherung` der Einrichtung (Z 3). `ja` nur unter der Annahme, dass auch §§ 6, 7 und 17 Abs 1 erfüllt sind (persönliche
    Voraussetzungen, soziale Notlage, Bedarf). `none` vor 2025. -/
def rechtsanspruchHeim (tag : Datum) (altersbedingtUnselbststaendig besonderePflege andereHilfenGenuegen : Wertung)
    (zusicherung : Bool) : Option Wertung :=
  if Datum.lt tag giltAb17 then none
  else some (und (oder altersbedingtUnselbststaendig (und besonderePflege .offen))
    (und (andereHilfenGenuegen.nicht) (Wertung.ofBool zusicherung)))

/-- **Ohne Zusicherung der Einrichtung kein Rechtsanspruch.** Ausgewiesen (entfaltet `rechtsanspruchHeim`). -/
theorem heim_ohne_zusicherung (t : Datum) (a b c : Wertung) (h : ¬ Datum.lt t giltAb17 = true) :
    rechtsanspruchHeim t a b c false = some .nein := by
  unfold rechtsanspruchHeim
  rw [ite_eq_right h]
  cases a <;> cases b <;> cases c <;> rfl

example : rechtsanspruchHeim ⟨2026, 1, 1⟩ .ja .nein .nein false = some .nein := heim_ohne_zusicherung _ _ _ _ (by decide +kernel)
example : rechtsanspruchHeim ⟨2026, 1, 1⟩ .ja .nein .nein true = some .ja ∧
    rechtsanspruchHeim ⟨2026, 1, 1⟩ .nein .ja .nein true = some .offen ∧
    rechtsanspruchHeim ⟨2026, 1, 1⟩ .nein .nein .nein true = some .nein ∧
    rechtsanspruchHeim ⟨2026, 1, 1⟩ .ja .ja .ja true = some .nein ∧
    rechtsanspruchHeim ⟨2026, 1, 1⟩ .ja .nein .offen true = some .offen ∧
    rechtsanspruchHeim ⟨2024, 12, 31⟩ .ja .nein .nein true = none := by decide +kernel

/-! ## Kosten Dritter (§ 61) -/

/-- Seit diesem Tag gilt § 61 in der geltenden Fassung. -/
def giltAb61 : Datum := ⟨2011, 10, 1⟩

/-- § 61 Abs 2 Z 1: War der Antrag rechtzeitig? Rechnerisch vier Monate ab Beginn der Hilfeleistung (§ 32 Abs 2 AVG), ohne die Zeit
    vom 22. März bis 30. April 2020 (COVID-19, siehe Kopf). `none`, wenn die Hilfe vor dem 1. Oktober 2011 begann oder der Antrag
    vor dem Beginn der Hilfe liegt. -/
def antragRechtzeitig (beginn antrag : Datum) : Option Wertung :=
  if Datum.lt beginn giltAb61 || Datum.lt antrag beginn then none
  else some (HemmungFruehjahr2020.beideEnden
    (HemmungFruehjahr2020.endenMonate (argKalender .offen) beginn (fun d => d.plusMonate 4))
    (fun ende => rechtzeitigAvgOderArt5 ende antrag))

/-- **Vier Monate:** Beginn der Hilfe am 2. März 2026: Antrag am 2. Juli rechtzeitig, am 3. Juli nicht. Beginn am 4. April 2026: Das
    rechnerische Ende 4. August ist ein Dienstag, der 5. zu spät. Beginn am 7. März 2026: Antrag am 7. Juli rechtzeitig. -/
theorem antrag_vier_monate :
    antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ = some .ja ∧ antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 7, 3⟩ = some .nein ∧
      antragRechtzeitig ⟨2026, 4, 4⟩ ⟨2026, 8, 5⟩ = some .nein ∧ antragRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 7, 7⟩ = some .ja := by
  decide +kernel

/-- **COVID-19:** Beginn am 1. Dezember 2019: Das rechnerische Ende 1. April 2020 rückt um 40 Tage auf den 11. Mai (Montag). Beginn
    am 1. November 2019: Das Ende liegt vor dem Zeitraum (1. März, ein Sonntag, also 2. März). Beginn am 30. April 2020: nicht berührt
    (31. August). Beginn am 21. November 2019: Ende am Samstag, 21. März: bis 23. März ja, danach bis 30. April offen. -/
theorem antrag_frueh_2020 :
    antragRechtzeitig ⟨2019, 12, 1⟩ ⟨2020, 4, 15⟩ = some .ja ∧ antragRechtzeitig ⟨2019, 12, 1⟩ ⟨2020, 5, 11⟩ = some .ja ∧
      antragRechtzeitig ⟨2019, 12, 1⟩ ⟨2020, 5, 12⟩ = some .nein ∧ antragRechtzeitig ⟨2019, 11, 1⟩ ⟨2020, 3, 2⟩ = some .ja ∧
      antragRechtzeitig ⟨2019, 11, 1⟩ ⟨2020, 3, 3⟩ = some .nein ∧ antragRechtzeitig ⟨2020, 4, 30⟩ ⟨2020, 8, 31⟩ = some .ja ∧
      antragRechtzeitig ⟨2020, 4, 30⟩ ⟨2020, 9, 1⟩ = some .nein ∧ antragRechtzeitig ⟨2019, 11, 21⟩ ⟨2020, 3, 23⟩ = some .ja ∧
      antragRechtzeitig ⟨2019, 11, 21⟩ ⟨2020, 3, 24⟩ = some .offen ∧ antragRechtzeitig ⟨2019, 11, 21⟩ ⟨2020, 5, 1⟩ = some .nein := by
  decide +kernel

/-- **Unmögliche Eingaben:** Antrag vor dem Beginn der Hilfe oder Beginn vor dem 1. Oktober 2011: keine Antwort. -/
example : antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧ antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    antragRechtzeitig ⟨2011, 9, 30⟩ ⟨2011, 10, 3⟩ = none := by decide +kernel

/-- § 61: Ersatz der Kosten Dritter in Cent. `dringend` (Behörde nicht rechtzeitig zu benachrichtigen, Abs 1), `rechtzeitig`
    (Abs 2 Z 1), `keinAndererErsatz` (Abs 2 Z 2, trotz angemessener Rechtsverfolgung), `anspruchAusSozialhilfe` (VwGH
    2006/10/0026: der Hilfeempfänger hätte Anspruch gehabt). `kosten`: die Kosten der Hilfe; `vergleichsbetrag`: was bei sozialer
    Hilfe zur Pflege aufgelaufen wäre (Abs 3). `none` vor 1. Oktober 2011 oder wenn eine Voraussetzung offen ist. -/
def drittkostenCent (beginn : Datum) (dringend rechtzeitig keinAndererErsatz anspruchAusSozialhilfe : Wertung)
    (kosten vergleichsbetrag : Nat) : Option Nat :=
  if Datum.lt beginn giltAb61 then none
  else match und dringend (und rechtzeitig (und keinAndererErsatz anspruchAusSozialhilfe)) with
    | .ja => some (min kosten vergleichsbetrag)
    | .nein => some 0
    | .offen => none

/-- **Nie mehr als bei sozialer Hilfe und nie mehr als die Kosten.** -/
theorem drittkosten_grenze (b : Datum) (d r k a : Wertung) (x v n : Nat) (h : drittkostenCent b d r k a x v = some n) :
    n ≤ x ∧ n ≤ v := by
  unfold drittkostenCent at h
  split at h
  · cases h
  · split at h
    · cases h; omega
    · cases h; omega
    · cases h

example : drittkostenCent ⟨2026, 3, 2⟩ .ja .ja .ja .ja 500000 400000 = some 400000 ∧
    drittkostenCent ⟨2026, 3, 2⟩ .ja .ja .ja .ja 300000 400000 = some 300000 ∧
    drittkostenCent ⟨2026, 3, 2⟩ .ja .nein .ja .ja 300000 400000 = some 0 ∧
    drittkostenCent ⟨2026, 3, 2⟩ .ja .ja .ja .offen 300000 400000 = none ∧
    drittkostenCent ⟨2011, 9, 30⟩ .ja .ja .ja .ja 300000 400000 = none := by decide +kernel

example : (400000 : Nat) ≤ 500000 ∧ (400000 : Nat) ≤ 400000 :=
  drittkosten_grenze ⟨2026, 3, 2⟩ .ja .ja .ja .ja 500000 400000 400000 (by decide +kernel)

/-! ## Familienbeihilfe als Einkommen (VwGH Ro 2014/10/0045) -/

/-- Darf die Familienbeihilfe in das Einkommen eines untergebrachten Menschen mit Behinderung einbezogen werden? Nein, wenn der
    Lebensunterhalt erst im Zusammenwirken mit weiteren Geldleistungen gesichert ist (`vollGedeckt = false`); ist er durch die
    Unterbringung voll gedeckt, sagt der Rechtssatz nur, dass es dann nicht ausgeschlossen ist (`offen`). -/
def familienbeihilfeZaehlt (vollGedeckt : Bool) : Wertung := if vollGedeckt then .offen else .nein

example : familienbeihilfeZaehlt false = .nein ∧ familienbeihilfeZaehlt true = .offen := by decide

/-- Erster Tag der Geltung des § 61. -/
example : antragRechtzeitig ⟨2011, 10, 1⟩ ⟨2011, 10, 3⟩ = some .ja := by decide +kernel

end AustrianLawLean.OoeSHG.Leistung
