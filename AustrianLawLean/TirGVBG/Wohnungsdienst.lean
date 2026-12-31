import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# G-VBG 2012 Tirol: Dienst in der Wohnung, Entsendung und Informationspflicht (§§ 6a, 19, 21a)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung zum
31. Dezember 2026, gelesen am 30. Dezember 2026. Fassung: § 6a (`LTI40049687`, seit 18. November 2023), § 19
(`LTI40049688`, seit 18. November 2023), § 21a (`LTI40052240`, seit 1. September 2025).

**§ 6a Abs 3 G-VBG:** „Die Informationen nach Abs. 1 sind dem Vertragsbediensteten spätestens eine Woche nach dem Beginn
des Dienstverhältnisses schriftlich in Form eines oder mehrerer Dokumente zur Verfügung zu stellen. Über Änderungen ist
unverzüglich, spätestens am Tag ihres Wirksamkeitsbeginns schriftlich in Form eines Dokumentes zu informieren; ausgenommen
hiervon sind Änderungen, die sich aufgrund von Änderungen der Rechtsvorschriften, auf die nach Abs. 2 verwiesen wird,
ergeben.“ „In elektronischer Form können Informationen nur dann zur Verfügung gestellt werden, wenn sichergestellt ist,
dass die Informationen vom Vertragsbediensteten gespeichert und ausgedruckt werden können und der Dienstgeber einen
Übermittlungs- oder Empfangsnachweis erhält.“

**§ 19 Abs 1 G-VBG:** „Der Dienstgeber kann den Vertragsbediensteten mit seiner Zustimmung“ zu den in lit a bis d genannten
Zwecken entsenden. Abs 3: „Eine Entsendung nach Abs. 1 lit. b darf eine Gesamtdauer von sechs Jahren im Rahmen des
Dienstverhältnisses zur Gemeinde bzw. zum Gemeindeverband, eine Entsendung nach Abs. 1 lit. c die dem Anlass angemessene
Dauer nicht übersteigen.“ Abs 5: „Eine Entsendung nach Abs. 1 lit. d ist nur zulässig, wenn sich die das Projekt
finanzierende Einrichtung verpflichtet, der Gemeinde bzw. dem Gemeindeverband den laufenden Aktivitätsaufwand samt
Nebenkosten für den Vertragsbediensteten zu ersetzen.“ Abs 7: bei Entsendung in einen anderen Staat „vor seiner Abreise
schriftlich in Form eines Dokumentes“ informieren.

**§ 21a G-VBG:** Abs 1: „die regelmäßige Erbringung eines Teiles der Dienstleistung in seiner Wohnung schriftlich vereinbart
werden, sofern dem nicht dienstliche oder sonstige öffentliche Interessen entgegenstehen und er sich verpflichtet, die für
die Wahrung der Datensicherheit und anderer Geheimhaltungspflichten erforderlichen Vorkehrungen zu treffen.“ Abs 2:
„Dienstleistung in der Wohnung kann für die Dauer von bis zu drei Jahren vereinbart werden. Verlängerungen um jeweils
höchstens zwei Jahre sind zulässig.“ Abs 3: bei besonderem Grund „unter Einhaltung einer Frist von zwei Wochen zum Letzten
eines Kalendermonats durch schriftliche Erklärung aufgelöst“. Abs 7: anlassbezogen tageweise, wobei „von den im Abs. 1
genannten Voraussetzungen der Regelmäßigkeit und Schriftlichkeit sowie vom Abs. 4“ (Arbeitsmittel) abgewichen werden kann.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 30. Dezember 2026 in den Rechtssätzen (Norm ‚G-VBG § 6a‘, ‚§ 19‘ und ‚§ 21a‘ bei VwGH und Justiz) gesucht: keine
Treffer. Die Entscheidungstexte sind nicht durchsucht.

## Lesarten

* **Fristen:** Die Wochenfrist des § 6a Abs 3 und die Frist „spätestens am Tag“ rücken an Samstagen, Sonn- und Feiertagen;
  dass § 903 ABGB gilt, ist eine Anwendung. Bei der Änderungsinformation, die schon mit dem Wirksamkeitstag endet, ist die
  Verschiebung `offen`.
* **Abreise:** „vor seiner Abreise“: am Tag der Abreise selbst ist `offen` (vor der Abreise am selben Tag möglich).
* **Auflösung (§ 21a Abs 3):** Die Erklärung muss dem anderen Teil mindestens 14 Tage vor einem Monatsletzten zugehen; die
  Auflösung wirkt mit dem ersten solchen Monatsletzten.
* **Gesamtdauer (§ 19 Abs 3):** gerechnet in vollen Monaten und übrigen Tagen der zusammengezählten Entsendungen.

## Geltungsbeginn

§ 6a und § 19 gelten in der gerechneten Fassung seit 18. November 2023, § 21a seit 1. September 2025; davor geben die
Prüffunktionen `none` (frühere Fassungen nicht gelesen); `wirksamZum` rechnet nur den Monatsletzten, den `aufloesung` nach dieser Prüfung
verwendet.

## Befunde

* **Auch tageweiser Dienst zu Hause setzt voraus, dass keine dienstlichen oder öffentlichen Interessen entgegenstehen und
  die Datensicherheit zugesagt ist; von den gerechneten Voraussetzungen fallen nur Schriftform und Regelmäßigkeit weg
  (außerdem kann von der Regel über die Arbeitsmittel, Abs 4, abgewichen werden; `tageweise_nur_form_frei`, `ohne_datensicherheit_nein`,
  `interessen_entgegen_nein`).**
* **Nach einer Erklärung bleiben mindestens 14 Tage bis zum Ende der Vereinbarung (`aufloesung_frist_eingehalten`).**

## Nicht modelliert

* Bei § 19 Abs 7 die Information über Änderungen der Angaben (nach dem Strichpunkt).
* @nicht-modelliert 20000488/p6a/abs1: Inhalt der Information (Katalog lit a bis j).
* @nicht-modelliert 20000488/p6a/abs2: Hinweis statt Wiedergabe.
* @nicht-modelliert 20000488/p6a/abs3/satz3: Informationen im Dienstvertrag.
* @nicht-modelliert 20000488/p19/abs2: Entsendung gilt als Dienstzuteilung.
* @nicht-modelliert 20000488/p19/abs4: Zuwendungen Dritter sind abzuführen.
* @nicht-modelliert 20000488/p19/abs6: Katalog der Angaben bei Entsendung ins Ausland.
* @nicht-modelliert 20000488/p21a/abs4: Arbeitsmittel und pauschale Abgeltung (angemessen).
* @nicht-modelliert 20000488/p21a/abs5: Zählt zur Dienstzeit.
* @nicht-modelliert 20000488/p21a/abs6: Fahrtkostenzuschuss bleibt.
-/

-- Modultabelle: §§ 6a, 19, 21a G-VBG 2012 (Tirol): Informationen, Entsendung, Dienst in der Wohnung | `tageweise_nur_form_frei`, `aufloesung_frist_eingehalten`

namespace AustrianLawLean.TirGVBG.Wohnungsdienst

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Informationen zum Dienstverhältnis (§ 6a) -/

/-- § 6a gerechnet ab 18. November 2023. -/
def informationGiltAbTag : Datum := ⟨2023, 11, 18⟩

/-- Ab diesem Tag rechnet das Modell. -/
def informationGiltAb (tag : Datum) : Bool := Datum.le informationGiltAbTag tag

/-- § 6a Abs 3 Satz 1: Wurde die Erstinformation am Tag `zugang` rechtzeitig (eine Woche nach dem Beginn)?
    @key 20000488/p6a/abs3/satz1 -/
def erstinformationRechtzeitig (beginn zugang : Datum) : Option Wertung :=
  if !informationGiltAb beginn then none
  else some (MaterielleFrist.inFrist (argKalender .offen) (beginn.plusTage 7) zugang)

/-- § 6a Abs 3 Satz 2: Wurde über eine Änderung, die am `wirksam` in Kraft tritt, am `zugang` rechtzeitig informiert?
    `nurDurchVerwieseneNormen`: Die Änderung folgt aus Änderungen der Rechtsvorschriften, auf die nur verwiesen wurde; dann
    besteht keine Pflicht (`.ja`). `unverzueglich`: ob ohne unnötigen Aufschub informiert wurde (Wertung); beides ist
    verlangt.
    @key 20000488/p6a/abs3/satz2 -/
def aenderungRechtzeitig (nurDurchVerwieseneNormen : Bool) (unverzueglich : Wertung) (wirksam zugang : Datum) : Option Wertung :=
  if !informationGiltAb wirksam then none
  else if nurDurchVerwieseneNormen then some .ja
  else some (und unverzueglich (MaterielleFrist.inFristVerschiebungOffen (argKalender .offen) wirksam zugang))

/-- § 6a Abs 3 Satz 4: Darf elektronisch informiert werden?
    @key 20000488/p6a/abs3/satz4 -/
def elektronischZulaessig (speicherbarUndDruckbar nachweis : Bool) : Bool := speicherbarUndDruckbar && nachweis

/-! ## Entsendung (§ 19) -/

/-- § 19 Abs 1: die vier Zwecke. -/
inductive Zweck where
  /-- lit a: EU- oder OECD-Einrichtung, nationaler Experte. -/
  | europaeischeEinrichtung
  /-- lit b: sonstige zwischenstaatliche Einrichtung. -/
  | zwischenstaatlich
  /-- lit c: Aus- oder Fortbildung bei einem inländischen Rechtsträger. -/
  | inlaendischeFortbildung
  /-- lit d: Partnerschaftsprojekte der EU. -/
  | partnerschaftsprojekt
  deriving DecidableEq, Repr

/-- § 19 gerechnet ab 18. November 2023. -/
def entsendungGiltAbTag : Datum := ⟨2023, 11, 18⟩

/-- Ab diesem Tag rechnet das Modell. -/
def entsendungGiltAb (tag : Datum) : Bool := Datum.le entsendungGiltAbTag tag

/-- § 19 Abs 1, 3 und 5: Sind die Voraussetzungen der Entsendung erfüllt? `.ja`: der Dienstgeber *kann* entsenden.
    `monate` und `resttage`: Gesamtdauer aller Entsendungen nach lit b einschließlich der beabsichtigten; `angemessen`:
    Dauer angemessen (lit c, Wertung); `ersatzZugesagt`: Kostenersatz der finanzierenden Einrichtung (lit d).
    @key 20000488/p19/abs1
    @key 20000488/p19/abs3
    @key 20000488/p19/abs5 -/
def entsendungVoraussetzungen (tag : Datum) (zweck : Zweck) (zustimmung : Bool) (monate resttage : Nat) (angemessen : Wertung)
    (ersatzZugesagt : Bool) : Option Wertung :=
  if !entsendungGiltAb tag then none
  else
    let jeZweck : Wertung :=
      match zweck with
      | .europaeischeEinrichtung => .ja
      | .zwischenstaatlich => ofBool (decide (monate < 72 ∨ (monate = 72 ∧ resttage = 0)))
      | .inlaendischeFortbildung => angemessen
      | .partnerschaftsprojekt => ofBool ersatzZugesagt
    some (und (ofBool zustimmung) jeZweck)

/-- § 19 Abs 7 erster Halbsatz: Wurden die Angaben nach Abs 6 am Tag `zugang` vor der Abreise am `abreise` gegeben?
    @key 20000488/p19/abs7 -/
def abreiseInformationRechtzeitig (zugang abreise : Datum) : Option Wertung :=
  if !entsendungGiltAb zugang then none
  else some (if Datum.lt zugang abreise then .ja else if zugang == abreise then .offen else .nein)

/-! ## Dienstleistung in der Wohnung (§ 21a) -/

/-- § 21a gerechnet ab 1. September 2025. -/
def wohnungGiltAbTag : Datum := ⟨2025, 9, 1⟩

/-- Ab diesem Tag rechnet das Modell. -/
def wohnungGiltAb (tag : Datum) : Bool := Datum.le wohnungGiltAbTag tag

/-- § 21a Abs 1 und 7: Sind die Voraussetzungen erfüllt? `.ja`: es *kann* vereinbart werden, kein Anspruch.
    `nurEinTeil`: nur ein Teil der Dienstleistung wird in der Wohnung erbracht.
    `tageweise`: anlassbezogen für einzelne Tage; dann sind Schriftlichkeit und Regelmäßigkeit verzichtbar.
    @key 20000488/p21a/abs1
    @key 20000488/p21a/abs7 -/
def wohnungVoraussetzungen (tag : Datum) (tageweise nurEinTeil schriftlich regelmaessig datensicherheit : Bool) (interessenEntgegen : Wertung) :
    Option Wertung :=
  if !wohnungGiltAb tag then none
  else some (und (ofBool (nurEinTeil && (tageweise || (schriftlich && regelmaessig))))
    (und (ofBool datensicherheit) (nicht interessenEntgegen)))

/-- § 21a Abs 2: Hält eine Vereinbarung vom `beginn` bis `letzter` (einschließlich) die Höchstdauer ein? `verlaengerung`:
    eine Verlängerung (höchstens zwei Jahre) statt der erstmaligen Vereinbarung (höchstens drei Jahre).
    @key 20000488/p21a/abs2 -/
def dauerImRahmen (verlaengerung : Bool) (beginn letzter : Datum) : Option Bool :=
  if !wohnungGiltAb beginn || Datum.lt letzter beginn then none
  else some (Datum.lt letzter (beginn.plusJahre (if verlaengerung then 2 else 3)))

/-- § 21a Abs 3: der Monatsletzte, mit dem eine am `zugang` zugegangene Auflösungserklärung wirkt: der erste, der mindestens
    14 Tage danach liegt. -/
def wirksamZum (zugang : Datum) : Datum :=
  let e := zugang.plusTage 14
  ⟨e.jahr, e.monat, Datum.tageImMonat e.jahr e.monat⟩

/-- § 21a Abs 3: die Auflösung. `besondererGrund` ist eine Wertung, `schriftlich` eine Formvorschrift. `none`, wenn die Erklärung
    vor dem 1. September 2025 zugeht; `some (datum, w)`: mit welchem Monatsletzten die Auflösung wirken würde, und ob sie
    wirkt.
    @key 20000488/p21a/abs3 -/
def aufloesung (zugang : Datum) (besondererGrund : Wertung) (schriftlich : Bool) : Option (Datum × Wertung) :=
  if !wohnungGiltAb zugang then none
  else some (wirksamZum zugang, und (ofBool schriftlich) besondererGrund)

/-! ## Sätze -/

/-- Beim tageweisen Dienst zu Hause ändern Schriftform und Regelmäßigkeit nichts am Ergebnis. -/
theorem tageweise_nur_form_frei (tag : Datum) (t s r d : Bool) (i : Wertung) :
    wohnungVoraussetzungen tag true t s r d i = wohnungVoraussetzungen tag true t true true d i := by
  simp [wohnungVoraussetzungen]

example : wohnungVoraussetzungen ⟨2026, 1, 1⟩ true true false false true .nein = some .ja ∧
    wohnungVoraussetzungen ⟨2026, 1, 1⟩ true false false false true .nein = some .nein ∧
    wohnungVoraussetzungen ⟨2026, 1, 1⟩ true true false false true .ja = some .nein ∧
    wohnungVoraussetzungen ⟨2026, 1, 1⟩ false true false true true .nein = some .nein ∧
    wohnungVoraussetzungen ⟨2026, 1, 1⟩ false true true true false .nein = some .nein ∧
    wohnungVoraussetzungen ⟨2026, 1, 1⟩ false true true true true .offen = some .offen ∧
    wohnungVoraussetzungen ⟨2025, 8, 31⟩ false true true true true .nein = none := by decide +kernel

/-- Ohne zugesagte Datensicherheit gibt es keine Vereinbarung, auch nicht tageweise. -/
theorem ohne_datensicherheit_nein (tag : Datum) (h : wohnungGiltAb tag = true) (t n s r : Bool) (i : Wertung) :
    wohnungVoraussetzungen tag t n s r false i = some .nein := by
  cases n <;> cases t <;> cases s <;> cases r <;> cases i <;> simp [wohnungVoraussetzungen, h] <;> rfl

/-- Stehen dienstliche oder öffentliche Interessen entgegen, gibt es keine Vereinbarung, auch nicht tageweise. -/
theorem interessen_entgegen_nein (tag : Datum) (h : wohnungGiltAb tag = true) (t n s r d : Bool) :
    wohnungVoraussetzungen tag t n s r d .ja = some .nein := by
  cases n <;> cases t <;> cases s <;> cases r <;> cases d <;> simp [wohnungVoraussetzungen, h] <;> rfl

example : wohnungVoraussetzungen ⟨2027, 1, 1⟩ true true false false false .nein = some .nein :=
  ohne_datensicherheit_nein _ (by decide) _ _ _ _ _
example : wohnungVoraussetzungen ⟨2027, 1, 1⟩ true true false false true .ja = some .nein :=
  interessen_entgegen_nein _ (by decide) _ _ _ _ _

/-- Zwischen Zugang und Ende der Vereinbarung liegen mindestens 14 Tage. -/
theorem aufloesung_frist_eingehalten (z : Datum) :
    z.toTag + 14 ≤ (wirksamZum z).toTag := by
  have hg : (z.plusTage 14).gueltig = true := Datum.plusTage_gueltig _ _
  have ht : (z.plusTage 14).toTag = z.toTag + 14 := Datum.toTag_plusTage z 14
  unfold wirksamZum
  dsimp only
  have hle : (z.plusTage 14).tag ≤ Datum.tageImMonat (z.plusTage 14).jahr (z.plusTage 14).monat := by
    simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg; omega
  have : (z.plusTage 14).toTag ≤
      (⟨(z.plusTage 14).jahr, (z.plusTage 14).monat,
        Datum.tageImMonat (z.plusTage 14).jahr (z.plusTage 14).monat⟩ : Datum).toTag := by
    simp only [Datum.toTag]; omega
  omega

example : wirksamZum ⟨2027, 1, 17⟩ = ⟨2027, 1, 31⟩ ∧ wirksamZum ⟨2027, 1, 18⟩ = ⟨2027, 2, 28⟩ ∧
    wirksamZum ⟨2027, 12, 18⟩ = ⟨2028, 1, 31⟩ := by decide +kernel

example : (aufloesung ⟨2027, 1, 17⟩ .ja true).map (·.2) = some .ja ∧ (aufloesung ⟨2027, 1, 17⟩ .ja false).map (·.2) = some .nein ∧
    (aufloesung ⟨2027, 1, 17⟩ .offen true).map (·.2) = some .offen ∧ aufloesung ⟨2025, 8, 31⟩ .ja true = none := by
  decide +kernel

/-- Drei Jahre erstmals (1. Jänner 2027 bis 31. Dezember 2029), einen Tag länger nicht; Verlängerung höchstens zwei Jahre. -/
example : dauerImRahmen false ⟨2027, 1, 1⟩ ⟨2029, 12, 31⟩ = some true ∧ dauerImRahmen false ⟨2027, 1, 1⟩ ⟨2030, 1, 1⟩ = some false ∧
    dauerImRahmen true ⟨2030, 1, 1⟩ ⟨2031, 12, 31⟩ = some true ∧ dauerImRahmen true ⟨2030, 1, 1⟩ ⟨2032, 1, 1⟩ = some false ∧
    dauerImRahmen false ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ = none := by decide +kernel

/-- Beginn am Montag, 4. Jänner 2027: bis Montag, 11. Jänner. Beginn am Samstag, 2. Jänner 2027: Das Ende fällt auf einen
    Samstag und rückt auf Montag, den 11. Jänner. -/
example : erstinformationRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ = some .ja ∧
    erstinformationRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ = some .nein ∧
    erstinformationRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 1, 11⟩ = some .ja ∧
    erstinformationRechtzeitig ⟨2023, 11, 17⟩ ⟨2023, 11, 20⟩ = none := by decide +kernel

example : aenderungRechtzeitig false .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    aenderungRechtzeitig false .offen ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some .offen ∧
    aenderungRechtzeitig false .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some .nein ∧
    aenderungRechtzeitig false .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    aenderungRechtzeitig false .ja ⟨2027, 5, 1⟩ ⟨2027, 5, 3⟩ = some .offen ∧
    aenderungRechtzeitig true .offen ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ = some .ja ∧
    elektronischZulaessig true true = true ∧ elektronischZulaessig true false = false ∧
    elektronischZulaessig false true = false := by decide +kernel

/-- Entsendung nach lit b: 72 Monate genau sind zulässig, ein Tag mehr nicht; ohne Zustimmung nie. -/
example : entsendungVoraussetzungen ⟨2027, 1, 1⟩ .zwischenstaatlich true 72 0 .nein false = some .ja ∧
    entsendungVoraussetzungen ⟨2027, 1, 1⟩ .zwischenstaatlich true 72 1 .nein false = some .nein ∧
    entsendungVoraussetzungen ⟨2027, 1, 1⟩ .zwischenstaatlich true 71 30 .nein false = some .ja ∧
    entsendungVoraussetzungen ⟨2027, 1, 1⟩ .europaeischeEinrichtung false 0 0 .ja true = some .nein ∧
    entsendungVoraussetzungen ⟨2027, 1, 1⟩ .europaeischeEinrichtung true 100 0 .nein false = some .ja ∧
    entsendungVoraussetzungen ⟨2027, 1, 1⟩ .inlaendischeFortbildung true 0 0 .offen false = some .offen ∧
    entsendungVoraussetzungen ⟨2027, 1, 1⟩ .partnerschaftsprojekt true 0 0 .ja false = some .nein ∧
    entsendungVoraussetzungen ⟨2023, 1, 1⟩ .zwischenstaatlich true 1 0 .ja true = none ∧
    abreiseInformationRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 2⟩ = some .ja ∧
    abreiseInformationRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 1, 2⟩ = some .offen ∧
    abreiseInformationRechtzeitig ⟨2027, 1, 3⟩ ⟨2027, 1, 2⟩ = some .nein := by decide +kernel

end AustrianLawLean.TirGVBG.Wohnungsdienst
