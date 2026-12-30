import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Forstgesetz 1975: Teilungsverbot für Waldgrundstücke (§§ 15 und 15a)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Forstgesetz 1975 (ForstG), BGBl. Nr. 440/1975, Gesetzesnummer `10010371`:
§ 15 (`NOR40152116`), § 15a (`NOR40152117`), beide seit 21. Juni 2013 (frühere Fassungen nicht modelliert).

## Geltungsbeginn

`verboten` (Stichtag: Tag der Teilung) und `antragRechtzeitig` (Tag der Eintragung) geben vor dem 21. Juni 2013 `none`;
`grundbuchHindertNicht` prüft keinen Stichtag.

Zitate:
* **§ 15 Abs 1 ForstG:** „Die Teilung von Grundstücken, die zumindest teilweise die Benützungsart Wald aufweisen, ist verboten,
  wenn durch die Teilung Grundflächen mit der Benützungsart Wald betroffen sind und Grundstücke entstehen, auf denen die
  Waldfläche das für die Walderhaltung und eine zweckmäßige Waldbewirtschaftung erforderliche Mindestausmaß unterschreitet.“
* **§ 15 Abs 2 ForstG:** „Vom Teilungsverbot nach Abs. 1 ausgenommen sind Teilungen, auf die die Voraussetzungen des § 15 des
  Liegenschaftsteilungsgesetzes, BGBl. Nr. 3/1930, zutreffen.“
* **§ 15 Abs 3 ForstG:** „Ferner hat die Behörde in besonders begründeten Fällen mit Bescheid eine Ausnahme vom Teilungsverbot
  gemäß Abs. 1 zu bewilligen.“
* **§ 15a Abs 1 ForstG:** „Das Grundbuchsgericht darf – mit Ausnahme der Fälle des § 15 Abs. 2 und 3 – die Teilung eines
  Grundstückes, das im Grenz- oder Grundsteuerkataster zumindest teilweise die Benützungsart Wald aufweist, nur dann bewilligen
  oder anordnen, wenn 1. keine Grundfläche mit der Benützungsart Wald geteilt werden soll oder 2. eine Bescheinigung der Behörde
  vorliegt, dass die Eintragung nicht gegen § 15 verstößt.“
* **§ 15a Abs 2 ForstG:** „Der Antrag ist nur innerhalb von drei Jahren nach der Grundbuchseintragung zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 30. Dezember 2026 auf der RIS-Webseite (Norm „ForstG 1975 §15“): VwGH 14 Treffer (gelesen: ein Rechtssatz), OGH
ein Rechtssatz. Inhalt in eigenen Worten:

* VwGH Ra 2016/10/0134 (`ECLI:AT:VWGH:2016:RA2016100134.L01`): Das Teilungsverbot soll Waldflächen in der für die
  Bewirtschaftung nötigen Größe erhalten; im Ausnahmeverfahren nach Abs 3 hat außer dem Waldeigentümer niemand Parteistellung.
* OGH 5 Ob 739/80 (`ECLI:AT:OGH0002:1981:RS0037990`): Gegen die Grenzen des niederösterreichischen Ausführungsgesetzes (ein
  Hektar und fünfzig Meter Mindestbreite) bestehen keine verfassungsrechtlichen Bedenken. Landesrecht kann also neben der
  Fläche auch eine Breite verlangen; die Breite ist hier nicht modelliert.

Zu den Lesarten 1 bis 3 wurde in den gelesenen Texten nichts gefunden.

## Lesarten

1. Ein entstehendes Grundstück ganz ohne Wald unterschreitet dem Wortlaut nach das Mindestausmaß auch; ob es mitgemeint ist,
   sagt der Text nicht: ist sonst kein Grundstück zu klein, ist das Ergebnis offen.
2. Das Mindestausmaß legt das Landesrecht fest (Abs 4); es ist hier eine Eingabe, ohne sie ist das Ergebnis offen.
3. Die Dreijahresfrist (§ 15a Abs 2) ist mit dem Fristende an einem freien Tag zwischen dem Jahrestag und dem nächsten Werktag
   offen (`GrundverkehrFrist.endeAvgOderArt5`).
4. Die Frist des § 15a Abs 2 ist eine Antragsfrist der Behörde beim Grundbuchsgericht. Für 2020 (Unterbrechungen durch das
   COVID-19-Justizrecht) ist sie nicht gerechnet: sie konnte erst für Eintragungen ab 21. Juni 2013 zwischen 2016 und 2020 enden,
   und ob die Unterbrechung sie erfasst, wurde nicht gelesen; ein `nein` für ein Ende im Frühjahr 2020 ist deshalb für Anträge bis 2. Mai 2023 `offen` (so weit reichte ein Neubeginn der
   drei Jahre am 1. Mai 2020).

## Nicht modelliert

Die Ausführungsgesetze der Länder (auch eine etwa verlangte Mindestbreite; `mindestM2` ist nur das Flächenmaß), die Voraussetzungen des § 15 Liegenschaftsteilungsgesetz und der Ausnahme nach Abs 3 (Eingaben),
die Anmerkung im Grundbuch (§ 15a Abs 3), die Wiederherstellung des früheren Grundbuchstandes und die Rechte Dritter.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 15a ForstG (Teilungsverbot für Waldgrundstücke, Grundbuch, Dreijahresfrist) | `forstg_ausnahme_hebt_auf`, `grundbuch_ohne_wald`, `antrag_drei_jahre`

namespace AustrianLawLean.ForstG.Teilung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (endeAvgOderArt5)

/-- Die Teilung. `waldM2` sind die Waldflächen der entstehenden Grundstücke in Quadratmetern. -/
structure Teilung where
  stichtag : Datum
  /-- Durch die Teilung sind Grundflächen mit der Benützungsart Wald betroffen. -/
  waldBetroffen : Bool
  waldM2 : List Nat
  /-- Mindestausmaß nach Landesrecht (§ 15 Abs 4); `none`: nicht bekannt. -/
  mindestM2 : Option Nat
  /-- § 15 Abs 2: die Voraussetzungen des § 15 Liegenschaftsteilungsgesetz. -/
  liegTG15 : Wertung
  /-- § 15 Abs 3: Ausnahmebescheid liegt vor. -/
  ausnahmebescheid : Bool
  deriving DecidableEq, Repr

/-- § 15 Abs 1: Unterschreitet ein entstehendes Grundstück das Mindestausmaß? -/
def zuKlein (waldM2 : List Nat) (mindest : Nat) : Wertung :=
  if waldM2.any (fun w => decide (0 < w) && decide (w < mindest)) then .ja
  else if waldM2.any (fun w => decide (w < mindest)) then .offen
  else .nein

/-- § 15 Abs 1 bis 3 ForstG: Ist die Teilung verboten? Ausnahmen entscheiden zuerst. `none`: Stichtag vor dem 21. Juni 2013.
    @key 10010371/p15/abs1
    @key 10010371/p15/abs2
    @key 10010371/p15/abs3
    @nicht-modelliert 10010371/p15/abs4: Ermächtigung der Landesgesetzgebung, hier Eingabe `mindestM2`. -/
def verboten (t : Teilung) : Option Wertung :=
  if Datum.lt t.stichtag ⟨2013, 6, 21⟩ then none
  else if !t.waldBetroffen || t.ausnahmebescheid || decide (t.liegTG15 = .ja) then some .nein
  else
    match t.mindestM2 with
    | none => some .offen
    | some m =>
      let k := zuKlein t.waldM2 m
      some (if k = .nein then .nein else Wertung.und k (Wertung.nicht t.liegTG15))

/-- § 15a Abs 1 ForstG: Darf das Grundbuchsgericht die Teilung bewilligen, soweit § 15a es betrifft? `ja` heißt nur, dass § 15a
    nicht entgegensteht. `bescheinigung`: Bescheinigung der Behörde, dass die Eintragung nicht gegen § 15 verstößt.
    `ausnahme15`: Fall des § 15 Abs 2 oder 3.
    @key 10010371/p15a/abs1
    @key 10010371/p15a/abs1/z1
    @key 10010371/p15a/abs1/z2 -/
def grundbuchHindertNicht (waldGeteilt bescheinigung ausnahme15 : Bool) : Bool :=
  ausnahme15 || !waldGeteilt || bescheinigung

/-- § 15a Abs 2 ForstG: Ist der Antrag der Behörde auf Wiederherstellung des früheren Grundbuchstandes am Tag `antrag` innerhalb
    von drei Jahren nach der Eintragung? `none`: Eintragung vor dem 21. Juni 2013. Ein Antrag
    vor der Eintragung ist offen.
    @key 10010371/p15a/abs2/satz3
    @nicht-modelliert 10010371/p15a/abs2/satz1: Feststellung durch Bescheid.
    @nicht-modelliert 10010371/p15a/abs2/satz2: Wiederherstellung und Rechte Dritter.
    @nicht-modelliert 10010371/p15a/abs3: Anmerkung im Grundbuch. -/
def antragRechtzeitig (eintragung antrag : Datum) : Option Wertung :=
  if Datum.lt eintragung ⟨2013, 6, 21⟩ then none
  else if Datum.lt antrag eintragung then some .offen
  else
    let ende := Datum.plusJahre eintragung 3
    let x := (endeAvgOderArt5 ende).rechtzeitig antrag.toTag
    some (if x = .nein && Datum.le ⟨2020, 3, 22⟩ ende && Datum.le ende ⟨2020, 4, 30⟩ && Datum.le antrag ⟨2023, 5, 2⟩ then .offen else x)

/-- Eine Teilung in zwei Waldstücke, das kleinere unter dem Mindestausmaß von 3 000 m². -/
def beispiel : Teilung := ⟨⟨2026, 12, 30⟩, true, [2999, 8000], some 3000, .nein, false⟩

/-- Die Ausnahmen (Bescheid, Liegenschaftsteilungsgesetz) heben das Verbot auf, ohne sie ist die Teilung verboten; genau das
    Mindestausmaß reicht. -/
theorem forstg_ausnahme_hebt_auf :
    verboten beispiel = some .ja ∧
    verboten { beispiel with ausnahmebescheid := true } = some .nein ∧
    verboten { beispiel with liegTG15 := .ja } = some .nein ∧
    verboten { beispiel with liegTG15 := .offen } = some .offen ∧
    verboten { beispiel with waldM2 := [3000, 8000] } = some .nein ∧
    verboten { beispiel with waldM2 := [0, 8000] } = some .offen ∧
    verboten { beispiel with mindestM2 := none } = some .offen ∧
    verboten { beispiel with stichtag := ⟨2013, 6, 20⟩ } = none := by decide +kernel

/-- Ohne betroffene Waldfläche ist nie etwas verboten (seit dem 21. Juni 2013). -/
theorem ohne_wald_nicht_verboten (t : Teilung) (h : Datum.lt t.stichtag ⟨2013, 6, 21⟩ = false) (hw : t.waldBetroffen = false) :
    verboten t = some .nein := by
  simp [verboten, h, hw]

/-- § 15a Abs 1: Wird keine Waldfläche geteilt oder liegt die Bescheinigung vor, steht § 15a nicht entgegen; sonst nur in den
    Fällen des § 15 Abs 2 und 3. -/
theorem grundbuch_ohne_wald :
    grundbuchHindertNicht false false false = true ∧ grundbuchHindertNicht true true false = true ∧
    grundbuchHindertNicht true false true = true ∧ grundbuchHindertNicht true false false = false := by decide

/-- Drei Jahre ab der Eintragung am 2. März 2026; am 2. März 2029 (Freitag) noch rechtzeitig, am 3. März (Samstag) nicht mehr. -/
theorem antrag_drei_jahre :
    antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2029, 3, 2⟩ = some .ja ∧ antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2029, 3, 3⟩ = some .nein ∧
    antragRechtzeitig ⟨2013, 6, 20⟩ ⟨2014, 1, 1⟩ = none ∧
    antragRechtzeitig ⟨2017, 4, 1⟩ ⟨2020, 6, 1⟩ = some .offen ∧
    antragRechtzeitig ⟨2017, 4, 1⟩ ⟨2023, 5, 3⟩ = some .nein ∧
    antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = some .offen := by decide +kernel

end AustrianLawLean.ForstG.Teilung
