import AustrianLawLean.Grundlagen.Vollendung

/-!
# NÖ Landesverwaltungsgerichtsgesetz: Ende des Amtes durch Ruhestand und durch Verurteilung (§ 5 Abs 2 Z 1, 3, 4; § 27 Abs 2; § 38)

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Fassung: RIS, Gesetzesnummer 20000045, geltende Fassung am 30. Dezember 2026. § 5 steht in LNO40000480, § 27 in
LNO40000502 und § 38 in LNO40000513; alle drei gelten seit 1. Jänner 2015, es gibt keine frühere Fassung, die
nach dem Index gilt. Das Gesetz selbst gilt seit 1. Jänner 2014 (§ 43 Abs 1); die Zeit vor dem 1. Jänner 2015 rechnet das
Modell nicht (`ruhestandEndeAm` gibt dafür `none`).

## Quellen

Art 134 Abs 7 B-VG (Wortlaut nach VfGH G 396/2018, ECLI:AT:VFGH:2019:G396.2018, und G 29/2018 ua, ECLI:AT:VFGH:2018:G29.2018): »… dass die Altersgrenze, mit deren Erreichung die Mitglieder der Verwaltungsgerichte der Länder in den dauernden Ruhestand treten oder ihr Dienstverhältnis endet, durch Landesgesetz bestimmt wird.« Die Altersgrenze steht also im Landesgesetz; die Verfassung nennt sie nicht.

§ 5 Abs 2 Z 1: „mit Ablauf des Jahres, in dem das Mitglied des Landesverwaltungsgerichtes das 65. Lebensjahr vollendet hat, durch Pensionierung bzw. Übertritt in den Ruhestand von Gesetzes wegen,“
§ 5 Abs 2 Z 3 und Z 4 mit dem Schlussteil (Schlussteil zu Z 3 und Z 4:) „Das Amt endet im Fall der Z 3 und 4 auch dann, wenn die Rechtsfolge der Verurteilung bedingt nachgesehen wurde.“
§ 27 Abs 2: „Die Wirksamkeit einer Pensionierung bzw. Versetzung in den Ruhestand oder Ausscheidung eines Mitgliedes des Landesverwaltungsgerichtes kann erst mit dem Zeitpunkt einer Amtsenthebung gemäß § 5 Abs. 3 Z 2 wirksam werden.“
§ 38: „… kommen die pensionsrechtlichen Bestimmungen des NÖ LBG weiterhin zur Anwendung.“

## Lesarten

* **Vollendung des 65. Lebensjahres (Lesart).** Der Wortlaut knüpft an das Jahr an, in dem das 65. Lebensjahr vollendet wird.
  Dafür gibt es zwei Lesarten (`Grundlagen/Vollendung`): VwGH 84/03/0354 (am Geburtstag) und VwGH 95/08/0240 (mit Ablauf des
  Tages vor dem Geburtstag). Das Modell gibt ein Datum nur, wenn beide dasselbe Jahr nennen; sonst `none`. Das trifft
  Geburten am 1. Jänner.
* **Wirksamkeit (Lesart).** § 27 Abs 2 sagt, dass die Pensionierung „erst mit dem Zeitpunkt einer Amtsenthebung … wirksam
  werden“ kann. Er nennt den Übertritt von Gesetzes wegen nicht; ob dieser eine Enthebung braucht, ist offen. Das Modell
  liest die Vorschrift für die Altersgrenze als Untergrenze: Liegt die Enthebung am oder nach dem Jahresende, gilt ihr Tag.
  Liegt sie davor (vorzeitige Pensionierung, § 5 Abs 2 Z 2), ist das nicht der Fall der Altersgrenze, und das Modell gibt
  `none`.
* **Schlussteil.** Er betrifft die bedingt nachgesehene Rechtsfolge der Verurteilung (§ 44 Abs 2 StGB), nicht die bedingt
  nachgesehene Strafe. An der Schwelle der Z 4 ändert er nichts.
* **Altrecht (§ 38).** Für Bedienstete, auf die vor der Ernennung schon die Pensionsbestimmungen des NÖ LBG oder der
  DPL 1972 angewendet wurden, gelten diese Bestimmungen weiter (Satz 1 für das NÖ LBG, Satz 2 für die DPL 1972). Das Modell
  kennt diese Regeln nicht und gibt dafür `none`.

## Befunde

* **Geburt am 1. Jänner.** Wer am 1. Jänner 1960 geboren ist, vollendet das 65. Lebensjahr am 1. Jänner 2025 (Lesart am
  Geburtstag: Ende 31. Dezember 2025) oder am 31. Dezember 2024 (Lesart Vortag: Ende 31. Dezember 2024). Das Modell gibt
  für diesen Tag kein Datum.
* **Bedingte Strafe.** Eine zur Gänze bedingt nachgesehene Freiheitsstrafe von acht Monaten für eine Tat mit Vorsatz
  beendet das Amt nach Z 4 nicht, weil ihr zweiter Fall nur die nicht bedingt nachgesehene Strafe zählt.

## Modell

`ruhestandEnde` gibt den letzten Tag des Amtes nach Z 1 an (oder `none`), `ruhestandWirksam` berücksichtigt die Enthebung
(§ 27 Abs 2), `endetDurchVerurteilung` prüft Z 3 und Z 4 mit den Tatsachen des Urteils. Die Tatsachen (Delikt, Vorsatz,
Strafdauer, bedingt oder unbedingt) sind Eingaben ohne Voreinstellung.

## Nicht modelliert

* Z 2 (Enthebung) und § 5 Abs 3 (Enthebungsgründe, außer Z 2 durch § 27 Abs 2): Verfahren, keine Zahl.
* § 5 Abs 3 Z 6 (zweite negative Beurteilung) und § 5 Abs 4 bis 6 (Disziplinarerkenntnis, Suspendierung, Unvereinbarkeit): eigene Verfahren.
* Die Liste der Vorsatzdelikte in Z 3 (§§ 92, 201 bis 217, 312, 312a StGB) ist nicht im Modell; das Gericht nennt, ob das Urteil darunter fällt.
* Rechtskraft und Zeitpunkt der Verurteilung: Eingabe der Anwendung, nicht des Modells.

## Rechtsprechung

RIS-Suche am 30. Dezember 2026: Vfgh und Vwgh ohne Entscheidung zu dieser Regel (Treffer betreffen andere Gesetze, zum Beispiel Wien, G 29/2018); keine Entscheidung zur Altersgrenze gelesen.

## Stand der Suche

Keine Entscheidung zum Schlussteil oder zur Wirksamkeit gelesen.

## Stellen

@nicht-modelliert 20000045/p5/abs1: Beginn des Amtes.
@key 20000045/p5/abs2
@nicht-modelliert 20000045/p5/abs3: Enthebung; Verfahren, außer über § 27 Abs 2.
@nicht-modelliert 20000045/p5/abs4-6: Disziplinarerkenntnis, Untersuchungshaft, Unvereinbarkeit; eigene Verfahren.
@nicht-modelliert 20000045/p27@LNO40000502/abs1: Ende des Dienstverhältnisses; die Fälle des § 5 Abs 2 sind oben gerechnet.
@key 20000045/p27@LNO40000502/abs2
@key 20000045/p38/t1

-/
-- Modultabelle: § 5 Abs 2 Z 1, 3, 4, § 27 Abs 2, § 38 NÖ LVwGG | `ruhestandEnde`, `endetDurchVerurteilung`, `ruhestandWirksam`

namespace AustrianLawLean.NOeLVwG.Ruhestand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- § 5 Abs 2 Z 1: letzter Tag im Amt. Wird das 65. Lebensjahr im Jahr `J` vollendet, ist es der 31. Dezember `J`.
Liefern beide Lesarten (`Vollendung.Lesart`) verschiedene Jahre, ist das Ergebnis `none`. -/
def ruhestandEnde (geb : Datum) : Option Datum :=
  Vollendung.eindeutig (fun l => (⟨(Vollendung.tag l geb 65).jahr, 12, 31⟩ : Datum))

/-- Das Ende für einen Stichtag `stichtag`: vor dem 1. Jänner 2015 (Beginn der Fassung) `none`, sonst `ruhestandEnde`. -/
def ruhestandEndeAm (stichtag geb : Datum) : Option Datum :=
  if Datum.lt stichtag ⟨2015, 1, 1⟩ then none else ruhestandEnde geb

/-- § 27 Abs 2, für die Altersgrenze gelesen (Lesart im Kopf): wirksam ab dem Enthebungstag, wenn er nicht vor dem
Jahresende liegt. Ohne Enthebungstag, ohne Jahresende oder bei früherer Enthebung (anderer Endigungsgrund) `none`. -/
def ruhestandWirksam (geb : Datum) (enthebung : Option Datum) : Option Datum :=
  match ruhestandEnde geb, enthebung with
  | some e, some t => if Datum.le e t then some t else none
  | _, _ => none

/-- § 38: für Bedienstete, auf die vor der Ernennung schon die Pensionsbestimmungen des NÖ LBG oder der DPL 1972
angewendet wurden, gelten diese weiter; das Modell rechnet dafür nicht und gibt `none`. -/
def ruhestandEndeAltrecht (geb : Datum) (altrecht : Bool) : Option Datum :=
  if altrecht then none else ruhestandEnde geb

/-- Die Tatsachen einer rechtskräftigen Verurteilung nach § 5 Abs 2 Z 3 und Z 4. Alle Felder sind Pflichtangaben,
ohne Voreinstellung. Dass die Verurteilung durch ein inländisches Gericht erging (Z 3 und Z 4), ist Eingabe der
Anwendung und nicht im Modell. `listenDelikt`: Vorsatzdelikt nach §§ 92, 201 bis 217, 312, 312a StGB (Z 3, jede Strafe).
`vorsatz`: strafbare Handlung mit Vorsatz (Z 4). `ueberEinJahr`: die Freiheitsstrafe übersteigt ein Jahr (Z 4 erster Fall).
`unbedingtUeberSechsMonate`: die nicht bedingt nachgesehene Freiheitsstrafe übersteigt sechs Monate (Z 4 zweiter Fall). -/
structure Verurteilung where
  /-- Vorsatzdelikt nach den genannten Paragraphen (Z 3). -/
  listenDelikt : Bool
  /-- Mit Vorsatz begangene strafbare Handlung (Z 4). -/
  vorsatz : Bool
  /-- Die Freiheitsstrafe übersteigt ein Jahr (Z 4 erster Fall). -/
  ueberEinJahr : Bool
  /-- Die nicht bedingt nachgesehene Freiheitsstrafe übersteigt sechs Monate (Z 4 zweiter Fall). -/
  unbedingtUeberSechsMonate : Bool

/-- Endet das Amt durch die Verurteilung (§ 5 Abs 2 Z 3 und Z 4)? `ja`: ja nach Z 3, oder Z 4 erster Fall, oder Z 4
zweiter Fall. `nein`: keiner dieser Fälle trifft zu. -/
def endetDurchVerurteilung (v : Verurteilung) : Wertung :=
  if v.listenDelikt then .ja
  else if !v.vorsatz then .nein
  else if v.ueberEinJahr || v.unbedingtUeberSechsMonate then .ja
  else .nein

/-! ## Sätze -/

/-- Wer am 15. Juni 1960 geboren ist, geht mit Ablauf des 31. Dezember 2025 in den Ruhestand. -/
example : ruhestandEnde ⟨1960, 6, 15⟩ = some ⟨2025, 12, 31⟩ := by decide

/-- Am zweiten Tag des Jahres ist es nicht anders: wer am 2. Jänner 1960 geboren ist, endet am 31. Dezember 2025. -/
example : ruhestandEnde ⟨1960, 1, 2⟩ = some ⟨2025, 12, 31⟩ := by decide

/-- Wer am 1. Jänner 1960 geboren ist, hat kein eindeutiges Ende: die beiden Lesarten nennen 2024 und 2025. -/
example : ruhestandEnde ⟨1960, 1, 1⟩ = none := by decide

/-- Der Ruhestand wird erst mit der Enthebung wirksam, wenn sie später liegt als das Jahresende. -/
example : ruhestandWirksam ⟨1960, 6, 15⟩ (some ⟨2026, 3, 1⟩) = some ⟨2026, 3, 1⟩ := by decide

/-- Eine Enthebung vor dem Jahresende beendet das Amt auf anderem Weg: die Funktion für die Altersgrenze gibt `none`. -/
example : ruhestandWirksam ⟨1960, 6, 15⟩ (some ⟨2025, 6, 30⟩) = none := by decide

/-- Ohne Angabe der Enthebung ist die Wirksamkeit offen. -/
example : ruhestandWirksam ⟨1960, 6, 15⟩ none = none := by decide

/-- Altrecht nach § 38 wird nicht gerechnet. -/
example : ruhestandEndeAltrecht ⟨1960, 6, 15⟩ true = none := by decide

/-- Eine Verurteilung wegen eines Delikts der Liste (Z 3) beendet das Amt auch bei einer bedingten Strafe von einem Monat. -/
example : endetDurchVerurteilung ⟨true, true, false, false⟩ = .ja := by decide

/-- Eine Freiheitsstrafe von mehr als einem Jahr mit Vorsatz beendet das Amt (Z 4 erster Fall). -/
example : endetDurchVerurteilung ⟨false, true, true, false⟩ = .ja := by decide

/-- Ohne Vorsatz und ohne Delikt der Liste endet das Amt durch Verurteilung nicht: `nein`. -/
example : endetDurchVerurteilung ⟨false, false, true, true⟩ = .nein := by decide

/-- Z 4: ohne Delikt der Liste, ohne Strafe über ein Jahr und ohne unbedingten Teil über sechs Monate bleibt das Amt,
auch bei Vorsatz (etwa acht Monate zur Gänze bedingt). -/
theorem bedingte_strafe_bis_ein_jahr_nein (v : Verurteilung) (h1 : v.listenDelikt = false)
    (h3 : v.ueberEinJahr = false) (h4 : v.unbedingtUeberSechsMonate = false) :
    endetDurchVerurteilung v = .nein := by
  unfold endetDurchVerurteilung
  cases h : v.vorsatz <;> simp [h1, h3, h4]

/-- Ausgewiesen: ohne Delikt der Liste und ohne Vorsatz ergibt die Funktion `nein`. -/
theorem ohne_vorsatz_und_ohne_liste_nein (v : Verurteilung) (h1 : v.listenDelikt = false) (h2 : v.vorsatz = false) :
    endetDurchVerurteilung v = .nein := by
  unfold endetDurchVerurteilung
  simp [h1, h2]

end AustrianLawLean.NOeLVwG.Ruhestand
