import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Gemeindeverbandsverordnung: Vereinbarungen, Austritt, Finanzkraft, Abschluss 2020 bis 2022

Gesetzesnummer `20000049` (Vorarlberg; dieselbe Nummer trägt in Wien ein anderes Gesetz). Die Verordnung gilt für Gemeindeverbände,
die durch Vereinbarung der Gemeinden gebildet werden (§ 1), nicht für die durch Verordnung der Landesregierung gebildeten.
Quelle: RIS, Gesamtfassung (Abruf 1. Jänner 2027, Geltung 2. Jänner 2027). Dokumentnummern: `LVB40000716` (§ 3), `LVB40037884` (§ 4),
`LVB40037885` (§ 5), `LVB40045366` (§ 6), `LVB40037887` (§ 7), `LVB40042795` (§ 11). Frühere Fassung des § 4: `LVB40000717`
(1986-12-31 bis 2019-04-18).

Wörtlich (Auszüge):

§ 3 Abs 3: „Jede verbandsangehörige Gemeinde muss in der Verbandsversammlung mit mindestens einem Mitglied und mindestens einer Stimme vertreten sein.“

§ 4 Abs 2: „Dieser Zeitraum darf zehn Jahre, gerechnet vom Inkrafttreten der Vereinbarung, nicht übersteigen.“

§ 7: „als Finanzkraft im ersten Jahr 50 v.H. der Summe der Einzahlungen der operativen Gebarung des Finanzierungsvoranschlages des laufenden Haushaltsjahres, in den Folgejahren des vorausgegangenen Haushaltsjahres, anzusehen sind.“

§ 11 Abs 1: „die Finanzkraft im Jahr 2020 bestimmt sich nach dem Voranschlag 2019.“

§ 11 Abs 2: „der Verbandsobmann hat der Landesregierung den vorläufigen Rechnungsabschluss innerhalb von vier Monaten nach Ablauf des Haushaltsjahres zur Kenntnis zu bringen; im Weiteren hat die Verbandsversammlung den Rechnungsabschluss bis spätestens 21. Mai zu beschließen“

## Rechtsprechung

Nicht abgefragt für die einzelnen Bestimmungen. Die Suche nach dem Titel „Gemeindeverbandsverordnung“ (Vwgh, Lvwg, Vfgh) ergab keinen
Rechtssatz (Abruf 1. Jänner 2027).

## Spannungen

Keine belegte Spannung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 6: Das Gemeindegesetz hat eigene Schwellen für das Verlangen einer Sitzung, eines Tagesordnungspunktes und der namentlichen
  Abstimmung. Ob die Abweichung sie ersetzt oder nur einen weiteren Weg gibt, sagt der Text nicht (`verlangenDerGemeinde` gibt ohne
  Mehrheit `none`).
* § 11 Abs 2: Fällt der 30. April oder der 21. Mai auf ein Wochenende oder einen Feiertag, sagt die Verordnung nichts über eine
  Verschiebung; das Modell gibt zwischen dem rechnerischen Tag und dem nächsten Werktag `offen`.
* § 4 Abs 2: Das Zehnjahresende liest das Modell als den gleich bezeichneten Tag zehn Jahre später.

## Befunde

* **Austritt höchstens zehn Jahre sperrbar (`austrittssperreDauerGewahrt`):** Eine Vereinbarung darf den einseitigen Austritt nicht für
  länger als zehn Jahre ab ihrem Inkrafttreten ausschließen.
* **Rechnungsabschluss 2020 bis 2022 (`abschlussRechtzeitig`):** Für diese drei Haushaltsjahre durfte ein vorläufiger Abschluss binnen vier
  Monaten vorgelegt werden; wer das nutzte, hatte ihn bis 21. Mai beschließen zu lassen und in derselben Frist der Landesregierung zur
  Kenntnis zu bringen. Für andere Jahre nennt diese Verordnung keine Frist.

## Annahmen

* Zeitpunkte und Beträge sind Eingaben, Beträge in Cent. Die Finanzkraft wird nicht gerundet.
* § 11 Abs 2 ist eine Möglichkeit („hat … folgende Möglichkeit“); die Fristen gelten für den Verband, der sie nutzt.

## Geltungsbeginn

Die Verordnung gilt seit 1986-12-31; die Zehnjahresgrenze des § 4 Abs 2 steht seither (`LVB40000717`, heute `LVB40037884`). Die Regel zur
Finanzkraft in § 7 wird ab dem Haushaltsjahr 2021 gerechnet; für 2020 und früher `none` (schon der frühere § 8 hatte einen Satz zur
Finanzkraft, mit den Gesamteinnahmen des Voranschlages als Maß; er ist nicht modelliert). Die Abweichungen zum
Verlangen einer Sitzung in § 6 stehen in der Fassung `LVB40045366` (seit 2025-11-11) und werden nur für diese Fassung beantwortet.

## Nicht modelliert

* @nicht-modelliert 20000049/p1@LVB40037883: Pflicht der Vereinbarungen, der Verordnung zu entsprechen, und Aufzählung des Inhalts.
* @nicht-modelliert 20000049/p2@LVB40000715: Aufgaben, Name und Sitz in der Vereinbarung.
* @nicht-modelliert 20000049/p11@LVB40042795/abs1: Finanzkraft 2020; der Satz nennt die Größe nicht.
* @nicht-modelliert 20000049/p3@LVB40000716/abs1: Organe; der Vorstand kann entfallen.
* @nicht-modelliert 20000049/p3@LVB40000716/abs2: Aufteilung der Aufgaben nach dem Gemeindegesetz.
* @nicht-modelliert 20000049/p3@LVB40000716/abs4-5: Geschäftsstelle, Umlage, Überschuss und Haftung nach der Vereinbarung.
* @nicht-modelliert 20000049/p4@LVB40037884/abs1: Beitritt nach der Vereinbarung.
* @nicht-modelliert 20000049/p4@LVB40037884/abs4: Auflösung durch Beschlüsse aller Gemeinden und Genehmigung; ohne Rechnung.
* @nicht-modelliert 20000049/p5@LVB40037885: Wahl der Organe (Verweise auf das Gemeindegesetz).
* @nicht-modelliert 20000049/p9@LVB40042792: Entsprechung der Organe zum Gemeindegesetz.
* @nicht-modelliert 20000049/p10@LVB40042794: Inkrafttreten.
* @nicht-modelliert 20000049/p12@LVB40042887: Übergang für vor dem 1. Juli 2022 begonnene Kundmachungen.
* @nicht-modelliert 20000049/p13@LVB40043398: Übergang für vor dem 1. Juli 2023 begonnene Kundmachungen.

Von den mit `@key` genannten Bestimmungen ist nur ein Teil abgebildet:

* § 3 Abs 3: nur Satz 2 (Mindestvertretung).
* § 4 Abs 2: nur die Zehnjahresgrenze, nicht die Pflicht, den Austritt vorzusehen. § 4 Abs 3: nur das Wirksamwerden (Satz 3 und 4),
  nicht die Kenntnisnahme und die Änderung der Vereinbarung.
* § 6: nur das Verlangen durch die Mehrheit der Entsandten. Alle übrigen Verweise auf das Gemeindegesetz fehlen, auch die
  Mitunterfertigung von Urkunden durch ein Mitglied der Verbandsversammlung, wenn es keinen Vorstand gibt (§ 69).
* § 7: nur die Finanzkraft.
* § 11 Abs 1 (Finanzkraft 2020 nach dem Voranschlag 2019): der Satz nennt die Größe nicht, aus der sie 2020 zu bilden ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 6, 7, 8, 11 Gemeindeverbandsverordnung Vorarlberg (Austritt, Vertretung, Finanzkraft) | `austrittssperreDauerGewahrt`, `finanzkraftCent`, `abschlussRechtzeitig`

set_option autoImplicit false

namespace AustrianLawLean.VlbgGemeindeverbaende.Verbandsverordnung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Jede verbandsangehörige Gemeinde ist mit mindestens einem Mitglied und einer Stimme vertreten (§ 3 Abs 3 Satz 2).
    @key 20000049/p3@LVB40000716/abs3 -/
def jedeGemeindeVertreten (vertretung : List (Nat × Nat)) : Bool :=
  vertretung.all fun v => decide (1 ≤ v.1 ∧ 1 ≤ v.2)

/-- Hält eine Sperre des einseitigen Austritts die Höchstdauer ein (§ 4 Abs 2)? Sie darf höchstens zehn Jahre ab dem Inkrafttreten der
    Vereinbarung dauern. `none` für Vereinbarungen, die vor dem 31. Dezember 1986 in Kraft getreten sind.
    @key 20000049/p4@LVB40037884/abs2 -/
def austrittssperreDauerGewahrt (inkraft sperreBis : Datum) : Option Bool :=
  if Datum.lt inkraft ⟨1986, 12, 31⟩ then none else some (Datum.le sperreBis (Datum.plusJahre inkraft 10))

/-- Ab wann ein Beitritt oder Austritt wirkt (§ 4 Abs 3 Satz 3 und 4): mit dem Inkrafttreten der Genehmigungsverordnung, oder zu dem in
    der Erklärung festgelegten späteren Zeitpunkt. `none`, wenn die Genehmigungsverordnung vor dem 19. April 2019 in Kraft getreten
    ist; die frühere Fassung des § 4 regelt das nicht.
    @key 20000049/p4@LVB40037884/abs3 -/
def wirksamAb (verordnungInkraft : Datum) (erklaerterZeitpunkt : Option Datum) : Option Datum :=
  if Datum.lt verordnungInkraft ⟨2019, 4, 19⟩ then none
  else match erklaerterZeitpunkt with
  | some t => some (if Datum.lt verordnungInkraft t then t else verordnungInkraft)
  | none => some verordnungInkraft

/-- Genügt das Verlangen der Mitglieder, die eine Gemeinde entsandt hat, für eine Sitzung, einen Tagesordnungspunkt oder eine namentliche
    Abstimmung (§ 6, Abweichungen zu §§ 40, 41 und 44 Gemeindegesetz)? Die Mehrheit dieser Mitglieder kann es stellen (`some true`).
    Ob weniger nach den Schwellen des Gemeindegesetzes genügen, sagt die Abweichung nicht (`none`). `none` auch vor der geltenden
    Fassung und bei mehr Verlangenden als Entsandten.
    @key 20000049/p6@LVB40045366 -/
def verlangenDerGemeinde (stichtag : Datum) (entsandt verlangend : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2025, 11, 11⟩ then none
  else if entsandt < verlangend then none
  else if entsandt < 2 * verlangend then some true
  else none

/-- Wo ein Verband ohne eigene Homepage veröffentlichen kann (§ 8). -/
inductive Veroeffentlichungsort where
  | verbandsHomepage
  | gemeindeDerGeschaeftsstelle
  | sitzgemeinde
  deriving DecidableEq, Repr

/-- Welche Veröffentlichung im Internet genügt (§ 8): hat der Verband keine Homepage, die der Gemeinde, deren Gemeindeamt die
    Geschäfte besorgt (lit a), sonst die der Sitzgemeinde (lit b). `none` vor der geltenden Fassung (30. Juli 2022).
    @key 20000049/p8@LVB40042791 -/
def veroeffentlichungsort (stichtag : Datum) (verbandHatHomepage geschaefteImGemeindeamt : Bool) : Option Veroeffentlichungsort :=
  if Datum.lt stichtag ⟨2022, 7, 30⟩ then none
  else if verbandHatHomepage then some .verbandsHomepage
  else if geschaefteImGemeindeamt then some .gemeindeDerGeschaeftsstelle
  else some .sitzgemeinde

/-- Finanzkraft in Cent (§ 7): 50 v.H. der Einzahlungen der operativen Gebarung laut Finanzierungsvoranschlag, im ersten Jahr
    des laufenden, danach des vorausgegangenen Haushaltsjahres. `none` bis 2020 (§ 11 Abs 1 nennt für 2020 nur den Voranschlag 2019,
    nicht die Größe) und wenn die Hälfte keine ganzen Cent sind.
    @key 20000049/p7@LVB40037887 -/
def finanzkraftCent (haushaltsjahr : Nat) (erstesJahr : Bool) (laufendCent vorausgegangenCent : Nat) : Option Nat :=
  if haushaltsjahr ≤ 2020 then none
  else
    let basis := if erstesJahr then laufendCent else vorausgegangenCent
    if basis % 2 = 0 then some (basis / 2) else none

/-- Schritt nach § 11 Abs 2. -/
inductive Abschlussschritt where
  | vorlaeufigVorlegen
  | beschliessen
  | beschlossenenVorlegen
  deriving DecidableEq, Repr

/-- Rechnerischer letzter Tag und der nächste Werktag danach (gleich, wenn der Tag ein Werktag ist), je Haushaltsjahr 2020 bis 2022.
    30. April 2022 und 21. Mai 2022 waren Samstage, 30. April 2023 und 21. Mai 2023 Sonntage (1. Mai ist Feiertag).
    @key 20000049/p11@LVB40042795/abs2 -/
def abschlussTermin (schritt : Abschlussschritt) (haushaltsjahr : Nat) : Option (Datum × Datum) :=
  match schritt, haushaltsjahr with
  | .vorlaeufigVorlegen, 2020 => some (⟨2021, 4, 30⟩, ⟨2021, 4, 30⟩)
  | .vorlaeufigVorlegen, 2021 => some (⟨2022, 4, 30⟩, ⟨2022, 5, 2⟩)
  | .vorlaeufigVorlegen, 2022 => some (⟨2023, 4, 30⟩, ⟨2023, 5, 2⟩)
  | .beschliessen, 2020 => some (⟨2021, 5, 21⟩, ⟨2021, 5, 21⟩)
  | .beschliessen, 2021 => some (⟨2022, 5, 21⟩, ⟨2022, 5, 23⟩)
  | .beschliessen, 2022 => some (⟨2023, 5, 21⟩, ⟨2023, 5, 22⟩)
  | .beschlossenenVorlegen, 2020 => some (⟨2021, 5, 21⟩, ⟨2021, 5, 21⟩)
  | .beschlossenenVorlegen, 2021 => some (⟨2022, 5, 21⟩, ⟨2022, 5, 23⟩)
  | .beschlossenenVorlegen, 2022 => some (⟨2023, 5, 21⟩, ⟨2023, 5, 22⟩)
  | _, _ => none

/-- War ein Schritt am Tag `am` rechtzeitig? `none` für andere Haushaltsjahre. -/
def abschlussRechtzeitig (schritt : Abschlussschritt) (haushaltsjahr : Nat) (am : Datum) : Option Wertung :=
  (abschlussTermin schritt haushaltsjahr).map fun t =>
    if Datum.le am t.1 then .ja else if Datum.lt t.2 am then .nein else .offen

/-! ## Sätze -/

/-- Die Grenze liegt beim gleich bezeichneten Tag zehn Jahre nach dem Inkrafttreten. -/
theorem vlbgAustrittGrenze_zehn_Jahre :
    austrittssperreDauerGewahrt ⟨2027, 1, 1⟩ ⟨2037, 1, 1⟩ = some true
      ∧ austrittssperreDauerGewahrt ⟨2027, 1, 1⟩ ⟨2037, 1, 2⟩ = some false := by
  decide

/-- Ein erklärter Zeitpunkt zieht die Wirksamkeit nie vor die Verordnung. -/
theorem vlbgWirksam_nie_frueher (v t w : Datum) (h : wirksamAb v (some t) = some w) : w = v ∨ Datum.lt v w = true := by
  simp only [wirksamAb] at h
  split at h
  · simp at h
  · simp only [Option.some.injEq] at h
    subst h
    split
    · next ht => exact Or.inr ht
    · exact Or.inl rfl

example : wirksamAb ⟨2027, 3, 1⟩ (some ⟨2027, 1, 1⟩) = some ⟨2027, 3, 1⟩ := by decide
example : wirksamAb ⟨2027, 3, 1⟩ (some ⟨2028, 1, 1⟩) = some ⟨2028, 1, 1⟩ := by decide
example : wirksamAb ⟨2027, 3, 1⟩ none = some ⟨2027, 3, 1⟩ := by decide
example : wirksamAb ⟨2019, 4, 18⟩ none = none := by decide
example : wirksamAb ⟨2019, 4, 19⟩ none = some ⟨2019, 4, 19⟩ := by decide
example : jedeGemeindeVertreten [(1, 1), (2, 3)] = true := by decide
example : jedeGemeindeVertreten [(1, 1), (0, 3)] = false := by decide
example : jedeGemeindeVertreten [(1, 0)] = false := by decide
example : austrittssperreDauerGewahrt ⟨1986, 12, 30⟩ ⟨1990, 1, 1⟩ = none := by decide
example : austrittssperreDauerGewahrt ⟨2028, 2, 29⟩ ⟨2038, 2, 28⟩ = some true := by decide
example : austrittssperreDauerGewahrt ⟨2028, 2, 29⟩ ⟨2038, 3, 1⟩ = some false := by decide
example : verlangenDerGemeinde ⟨2027, 1, 1⟩ 4 2 = none := by decide
example : veroeffentlichungsort ⟨2027, 1, 1⟩ true false = some .verbandsHomepage := by decide
example : veroeffentlichungsort ⟨2027, 1, 1⟩ false true = some .gemeindeDerGeschaeftsstelle := by decide
example : veroeffentlichungsort ⟨2027, 1, 1⟩ false false = some .sitzgemeinde := by decide
example : veroeffentlichungsort ⟨2022, 7, 29⟩ false false = none := by decide
example : abschlussRechtzeitig .beschlossenenVorlegen 2020 ⟨2021, 6, 1⟩ = some .nein := by decide
example : verlangenDerGemeinde ⟨2027, 1, 1⟩ 4 3 = some true := by decide
example : verlangenDerGemeinde ⟨2027, 1, 1⟩ 2 3 = none := by decide
example : verlangenDerGemeinde ⟨2025, 11, 10⟩ 4 3 = none := by decide
example : finanzkraftCent 2027 false 100 200 = some 100 := by decide
example : finanzkraftCent 2027 true 100 200 = some 50 := by decide
example : finanzkraftCent 2020 true 100 200 = none := by decide
example : finanzkraftCent 2021 true 100 200 = some 50 := by decide
example : finanzkraftCent 2019 false 100 200 = none := by decide
example : finanzkraftCent 2027 false 100 201 = none := by decide
example : abschlussRechtzeitig .vorlaeufigVorlegen 2021 ⟨2022, 4, 30⟩ = some .ja := by decide
example : abschlussRechtzeitig .vorlaeufigVorlegen 2021 ⟨2022, 5, 2⟩ = some .offen := by decide
example : abschlussRechtzeitig .vorlaeufigVorlegen 2021 ⟨2022, 5, 3⟩ = some .nein := by decide
example : abschlussRechtzeitig .beschliessen 2020 ⟨2021, 5, 22⟩ = some .nein := by decide
example : abschlussRechtzeitig .beschliessen 2023 ⟨2024, 5, 1⟩ = none := by decide

end AustrianLawLean.VlbgGemeindeverbaende.Verbandsverordnung
