import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ausbildung zum eingetragenen Mediator: Ausbildungseinheiten (§§ 29, 34 ZivMediatG, ZivMediat-AV)

Zivilrechts-Mediations-Gesetz (ZivMediatG), BGBl. I Nr. 29/2003, Gesetzesnummer 20002753, und Zivilrechts-Mediations-Ausbildungsverordnung
(ZivMediat-AV), BGBl. II Nr. 47/2004, Gesetzesnummer 20003180. Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 29
(`NOR40041434`), § 34 (`NOR40041439`), ZivMediat-AV § 3 (`NOR40049502`), § 4 (`NOR40049503`), § 5 (`NOR40049504`), § 6
(`NOR40049505`), Anlage 1 (`NOR40049506`), Anlage 2 (`NOR40049507`), Anlage 3 (`NOR40049508`), Anlage 4 (`NOR40049509`).

Zitate:
* **§ 29 Abs 2 Satz 1 ZivMediatG:** „Der theoretische Teil der Ausbildung ist, aufgegliedert nach einzelnen Ausbildungsinhalten, mit 200 bis 300, der anwendungsorientierte Teil mit 100 bis 200 Ausbildungseinheiten festzulegen.“
* **§ 29 Abs 3 ZivMediatG:** „Die für einen Beruf erforderliche Ausbildung und die bei dessen Ausübung typischerweise erworbene Praxis ist angemessen zu berücksichtigen (§ 10).“
* **§ 34 ZivMediatG:** „Wer spätestens am 30. Dezember 2004 einen Antrag auf Eintragung in die Liste der Mediatoren stellt und eine theoretische und anwendungsorientierte Ausbildung in Mediation im Gesamtausmaß von mindestens 200 Ausbildungseinheiten absolviert hat, die, wenn auch nicht umfänglich, so doch inhaltlich einer Ausbildung nach § 29 gleich zu halten ist, gilt als fachlich qualifiziert.“
* **§ 3 ZivMediat-AV:** „Die Ausbildung zum Mediator umfasst einen theoretischen und einen anwendungsorientierten Teil in der sich aus den Anlagen 1 bis 4 zu dieser Verordnung ergebenden Dauer, sofern sich aus der Anwendung des § 10 Abs. 2 ZivMediatG im Einzelfall nichts anderes ergibt.“
* **§ 5 ZivMediat-AV:** „Das nach der Anlage 1 erforderliche Ausmaß der Ausbildung vermindert sich im Einzelfall gemäß § 10 Abs. 2 ZivMediatG, soweit der Auszubildende im Rahmen seiner Ausbildung für seine sonstige berufliche Tätigkeit Kenntnisse und Fertigkeiten erworben hat, die den in der Anlage angeführten Ausbildungsinhalten entsprechen, und soweit er auf Grund dieser beruflichen Tätigkeit in der Bearbeitung und Lösung von Konflikten praktische Erfahrung gewonnen hat, die ihm bei der Ausübung der Mediation zustatten kommt.“

Die Anlagen sind Tabellen der Mindesteinheiten je Ausbildungsinhalt (Teil 1 Theorie, neun Inhalte; Teil 2 Anwendung, fünf Inhalte). Sie
sind Zahlen, mit denen gerechnet wird, und stehen unten als Daten (`mindest`). Die in den Anlagen angegebenen Summen (Theorie 200 bzw.
136, Anwendung 165 bzw. 84, Gesamt 365 bzw. 220) stimmen mit den Einzelwerten überein (`summen_anlagen`).

## Geltungsbeginn

§ 6 ZivMediat-AV: die Verordnung gilt seit 1. Mai 2004, für die Eintragung von Mediatoren seit 1. März 2004, für Ausbildungseinrichtungen
und Lehrgänge seit dem auf die Kundmachung folgenden Tag. § 34 ZivMediatG (Übergang) bleibt unberührt (§ 6 Abs 3). Das RIS führt für
§ 29, § 34 und die Verordnung keine spätere Fassung; das Modell rechnet ohne Stichtag, außer bei § 34 (`uebergang34`).

## Lesarten

* **Anlage 3, Fußnote zu Ziviltechnikern:** Die Fußnote „*) Für Ziviltechniker zusätzlich 8 Mindesteinheiten“ steht an der Summe des
  theoretischen Teils, am Inhalt 9 (ökonomische Zusammenhänge, dort 0) und an der Gesamtsumme. Das Modell rechnet die 8 Einheiten dem
  Inhalt 9 zu (**Lesart**; der Text ordnet sie keinem Inhalt ausdrücklich zu). Theorie dann 144, gesamt 228 (`ziviltechniker_zuschlag`).
* **Fehlende Einheiten:** Fehlt bei einem Inhalt etwas, entscheidet nach § 3 die Anwendung des § 10 Abs 2 ZivMediatG im Einzelfall, ob das
  Fehlende durch Berufsausbildung und Praxis gedeckt ist; das ist eine Wertung. § 5 nennt nur die Anlage 1 und verlangt beides (Kenntnisse
  aus der Berufsausbildung **und** Konfliktpraxis); für die Anlagen 2 bis 4 nimmt das Modell die Anrechnung nach § 3 ebenfalls als eine
  offene Wertung (**Lesart**: § 3 nennt alle Anlagen).
* **„Ab Ablegung der Berufsprüfung“, „ab Eintragung“, „mit dreijähriger Berufspraxis“:** Die Bedingungen stehen in den Titeln der
  Anlagen; ohne sie gilt die Anlage 1 (**Lesart**: die Anlage 1 nennt keine Berufsgruppe und ist die Grundanlage). Die dreijährige
  Berufspraxis zählt das Modell in vollendeten Monaten (36).
* **§ 34, Antragstag:** „spätestens am 30. Dezember 2004“: Der 30. Dezember 2004 war ein Donnerstag; nichts verschiebt sich. Der Antrag
  konnte nach § 33 Abs 4 ab 1. März 2004 gestellt werden.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 29 Abs 2 sagt, der theoretische Teil sei mit 200 bis 300, der anwendungsorientierte mit 100 bis 200 Einheiten „festzulegen“. Die Anlagen
  2 bis 4 setzen 136 und 84 fest (Anlage 3 für Ziviltechniker 144), also unter beiden Rahmen (`anlagen_2_bis_4_unter_rahmen`). § 29 Abs 3
  verlangt zugleich, die Berufsausbildung und Praxis „angemessen zu berücksichtigen“. Ob der Rahmen des Abs 2 für jede Anlage gilt oder
  nur für die Ausbildung ohne Berücksichtigung eines Berufs, sagt der Wortlaut nicht; die Materialien sind nicht gelesen.

## Rechtsprechung

Abgefragt am 25. 12. 2026: VwGH zu `ZivMediatG 2003 §29` (4 Rechtssätze), `§34` (7), `ZivMediat-AV` (2); BVwG und Justiz zu §§ 29 (0).

* **VwGH 2006/06/0220, 23. 6. 2010** (`ECLI:AT:VWGH:2010:2006060220.X03`; §§ 11, 29, 34): »Der Umfang der geforderten inhaltlich gleichartigen Ausbildung ist dabei auf 200 Ausbildungseinheiten reduziert (statt sonst geforderter Einheiten von insgesamt 300 bis 500 Ausbildungseinheiten).« Weiter: »dass es sich bei den nachzuweisenden Ausbildungseinheiten um solche handeln muss, die einen besonderen Mediationskontext aufweisen.«
* **VwGH 2006/06/0220** (`ECLI:AT:VWGH:2010:2006060220.X02`; §§ 9, 10, 29, 34): Die Eintragungserfordernisse sind im Sinn der Grundsätze
  des § 5 ZivMediat-AV auszulegen, gerade auch bei § 34. Ob das die 200 Einheiten des § 34 berührt, sagt der Rechtssatz nicht; das Modell
  nimmt auf die 200 keine Anrechnung vor (**Lesart**).
* **VwGH 2006/06/0220** (`ECLI:AT:VWGH:2010:2006060220.X05`): »dass auch ein Antragsteller nach § 34 eine Ausbildung (in Mediation) nachweisen muss, die grundsätzlich den Ausbildungsinhalten des § 29 Abs. 2 Z. 1 und 2 gleichzuhalten ist«. Das Modell führt die inhaltliche Gleichwertigkeit als Wertung; nur Einheiten mit Mediationszusammenhang zählen (Eingabe).
* **VwGH 2006/06/0220** (`ECLI:AT:VWGH:2010:2006060220.X04`; § 10 Abs 2): »Daraus kann nicht abgeleitet werden, dass die Ausbildung zu einem solchen Beruf die Ausbildung zum Mediator gänzlich oder weitgehend ersetzen könnte.«

## Befunde

* **Drei von vier Anlagen liegen unter dem Rahmen des § 29 Abs 2** (`anlagen_2_bis_4_unter_rahmen`, `anlage1_im_rahmen`): Die Anlage 1
  erfüllt den Rahmen (Theorie 200, die Untergrenze; Anwendung 165), die Anlagen 2 bis 4 mit 136 und 84 nicht.
* **Ziviltechniker brauchen 228, die anderen Berufe der Anlage 3 nur 220** (`ziviltechniker_zuschlag`).

## Nicht modelliert

* § 4 ZivMediat-AV (Inhalt: praktische Umsetzung, Verbindung beider Teile, getrennte Zeugnisangaben) außer dem Mindestausmaß.
* § 29 Abs 1 und 2 Satz 2 (Inhaltskatalog der Ausbildung): Katalog; die Zahlen stehen in den Anlagen.
* Die Berücksichtigung nach § 10 Abs 2 ZivMediatG selbst (welche Kenntnisse „entsprechen“): Wertung.
* §§ 1 und 2 ZivMediat-AV (Begriffe, Ausbildungsziel): ohne Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 34 ZivMediatG, §§ 3, 5, 6 und Anlagen 1 bis 4 ZivMediat-AV | `summen_anlagen`, `anlagen_2_bis_4_unter_rahmen`, `ziviltechniker_zuschlag`, `uebergang34_grenzen`

namespace AustrianLawLean.ZivMediatG.Ausbildung

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Die Anlagen als Daten -/

/-- Die vier Anlagen der ZivMediat-AV (§ 3). -/
inductive Anlage where
  /-- Grundanlage. -/
  | eins
  /-- Rechtsberufe und juristische Hochschullehrer. -/
  | zwei
  /-- Wirtschaftstreuhänder, Unternehmensberater, Ziviltechniker und einschlägige Hochschullehrer. -/
  | drei
  /-- Psychotherapeuten, Psychologen, Lebens- und Sozialberater, Sozialarbeiter. -/
  | vier
  deriving DecidableEq, Repr

/-- Die Ausbildungsinhalte beider Teile in der Reihenfolge der Anlagen. -/
inductive Inhalt where
  /-- Teil 1 Nr 1: Grundzüge und Entwicklung. -/
  | grundzuege
  /-- Teil 1 Nr 2: Verfahrensablauf, Methoden, Phasen. -/
  | verfahren
  /-- Teil 1 Nr 3: Kommunikation. -/
  | kommunikation
  /-- Teil 1 Nr 4: Konfliktanalysen. -/
  | konfliktanalyse
  /-- Teil 1 Nr 5: Gestaltungen und Anwendungsbereiche. -/
  | anwendungsbereiche
  /-- Teil 1 Nr 6: Persönlichkeitstheorien. -/
  | persoenlichkeit
  /-- Teil 1 Nr 7: ethische Fragen. -/
  | ethik
  /-- Teil 1 Nr 8: rechtliche Bestimmungen. -/
  | recht
  /-- Teil 1 Nr 9: ökonomische Zusammenhänge. -/
  | oekonomie
  /-- Teil 2 Nr 1: Einzel- und Gruppenselbsterfahrung. -/
  | selbsterfahrung
  /-- Teil 2 Nr 2: Praxisseminare. -/
  | praxisseminar
  /-- Teil 2 Nr 3: Peergruppenarbeit. -/
  | peergruppe
  /-- Teil 2 Nr 4: Fallarbeit. -/
  | fallarbeit
  /-- Teil 2 Nr 5: Praxissupervision. -/
  | supervision
  deriving DecidableEq, Repr

/-- Die neun Inhalte des theoretischen Teils. -/
def theorieInhalte : List Inhalt :=
  [.grundzuege, .verfahren, .kommunikation, .konfliktanalyse, .anwendungsbereiche, .persoenlichkeit, .ethik, .recht, .oekonomie]

/-- Die fünf Inhalte des anwendungsorientierten Teils. -/
def praxisInhalte : List Inhalt := [.selbsterfahrung, .praxisseminar, .peergruppe, .fallarbeit, .supervision]

/-- Die Mindesteinheiten je Anlage und Inhalt (Anlagen 1 bis 4, ohne den Zuschlag für Ziviltechniker). -/
def mindestEinheiten : Anlage → Inhalt → Nat
  | .eins, i => match i with
    | .grundzuege => 12 | .verfahren => 26 | .kommunikation => 32 | .konfliktanalyse => 15 | .anwendungsbereiche => 20
    | .persoenlichkeit => 20 | .ethik => 15 | .recht => 40 | .oekonomie => 20
    | .selbsterfahrung => 40 | .praxisseminar => 58 | .peergruppe => 24 | .fallarbeit => 17 | .supervision => 26
  | .zwei, i => match i with
    | .grundzuege => 8 | .verfahren => 24 | .kommunikation => 32 | .konfliktanalyse => 14 | .anwendungsbereiche => 18
    | .persoenlichkeit => 20 | .ethik => 12 | .recht => 0 | .oekonomie => 8
    | .selbsterfahrung => 20 | .praxisseminar => 32 | .peergruppe => 10 | .fallarbeit => 6 | .supervision => 16
  | .drei, i => match i with
    | .grundzuege => 8 | .verfahren => 24 | .kommunikation => 32 | .konfliktanalyse => 14 | .anwendungsbereiche => 18
    | .persoenlichkeit => 20 | .ethik => 12 | .recht => 8 | .oekonomie => 0
    | .selbsterfahrung => 20 | .praxisseminar => 32 | .peergruppe => 10 | .fallarbeit => 6 | .supervision => 16
  | .vier, i => match i with
    | .grundzuege => 8 | .verfahren => 24 | .kommunikation => 12 | .konfliktanalyse => 10 | .anwendungsbereiche => 18
    | .persoenlichkeit => 5 | .ethik => 12 | .recht => 35 | .oekonomie => 12
    | .selbsterfahrung => 20 | .praxisseminar => 32 | .peergruppe => 10 | .fallarbeit => 6 | .supervision => 16

/-- Mindesteinheiten mit dem Zuschlag der Anlage 3 für Ziviltechniker: 8 Einheiten im Inhalt 9 (**Lesart**, siehe Dateikopf). -/
def mindest (a : Anlage) (ziviltechniker : Bool) (i : Inhalt) : Nat :=
  mindestEinheiten a i + (if a = .drei ∧ ziviltechniker ∧ i = .oekonomie then 8 else 0)

/-- Summe der Mindesteinheiten über eine Liste von Inhalten. -/
def summe (a : Anlage) (ziviltechniker : Bool) (is : List Inhalt) : Nat :=
  (is.map (mindest a ziviltechniker)).sum

/-- **Die Summen der Anlagen** (ohne Zuschlag) stimmen mit den angegebenen Summen überein: Anlage 1 200 und 165, die Anlagen 2 bis 4
    136 und 84. -/
theorem summen_anlagen :
    summe .eins false theorieInhalte = 200 ∧ summe .eins false praxisInhalte = 165 ∧
    summe .zwei false theorieInhalte = 136 ∧ summe .zwei false praxisInhalte = 84 ∧
    summe .drei false theorieInhalte = 136 ∧ summe .drei false praxisInhalte = 84 ∧
    summe .vier false theorieInhalte = 136 ∧ summe .vier false praxisInhalte = 84 := by decide

/-- **Zuschlag für Ziviltechniker:** Anlage 3 dann 144 Theorie- und 228 Gesamteinheiten, ohne ihn 136 und 220; auf die anderen
    Anlagen wirkt er nicht. -/
theorem ziviltechniker_zuschlag :
    summe .drei true theorieInhalte = 144 ∧
    summe .drei true theorieInhalte + summe .drei true praxisInhalte = 228 ∧
    summe .drei false theorieInhalte + summe .drei false praxisInhalte = 220 ∧
    summe .zwei true theorieInhalte = 136 ∧ summe .eins true theorieInhalte = 200 := by decide

/-! ## Der Rahmen des § 29 Abs 2 -/

/-- § 29 Abs 2: Theorie 200 bis 300 Einheiten. -/
def imTheorieRahmen (n : Nat) : Bool := decide (200 ≤ n) && decide (n ≤ 300)

/-- § 29 Abs 2: Anwendung 100 bis 200 Einheiten. -/
def imPraxisRahmen (n : Nat) : Bool := decide (100 ≤ n) && decide (n ≤ 200)

/-- **Beide Grenzen beider Rahmen:** 199 und 301 liegen außerhalb des Theorierahmens, 200 und 300 innerhalb; 99 und 201 außerhalb
    des Praxisrahmens, 100 und 200 innerhalb. -/
theorem rahmen_grenzen_mediat :
    imTheorieRahmen 199 = false ∧ imTheorieRahmen 200 = true ∧ imTheorieRahmen 300 = true ∧ imTheorieRahmen 301 = false ∧
    imPraxisRahmen 99 = false ∧ imPraxisRahmen 100 = true ∧ imPraxisRahmen 200 = true ∧ imPraxisRahmen 201 = false := by decide

/-- Die Anlage 1 hält beide Rahmen ein; die Theorie liegt an der Untergrenze. -/
theorem anlage1_im_rahmen :
    imTheorieRahmen (summe .eins false theorieInhalte) = true ∧ imPraxisRahmen (summe .eins false praxisInhalte) = true ∧
    summe .eins false theorieInhalte = 200 := by decide

/-- **Die Anlagen 2 bis 4 liegen unter beiden Rahmen des § 29 Abs 2**, auch für Ziviltechniker. -/
theorem anlagen_2_bis_4_unter_rahmen :
    ∀ zt : Bool, ∀ a ∈ [Anlage.zwei, Anlage.drei, Anlage.vier],
      imTheorieRahmen (summe a zt theorieInhalte) = false ∧ imPraxisRahmen (summe a zt praxisInhalte) = false := by
  decide

/-! ## Welche Anlage gilt -/

/-- Der sonstige Beruf, soweit die Titel der Anlagen ihn nennen. -/
inductive Beruf where
  /-- Rechtsanwalt, Notar, Richter, Staatsanwalt, Jurist der Finanzprokuratur. -/
  | rechtsberuf
  /-- Hochschullehrer aus einem juristischen Fach. -/
  | hochschullehrerJus
  /-- Wirtschaftstreuhänder, Unternehmensberater. -/
  | wirtschaft
  /-- Ziviltechniker. -/
  | ziviltechniker
  /-- Hochschullehrer aus einem einschlägigen Fach der Anlage 3. -/
  | hochschullehrerEinschlaegig
  /-- Psychotherapeut, klinischer Psychologe, Gesundheitspsychologe. -/
  | psychotherapiePsychologie
  /-- Lebens- und Sozialberater, Sozialarbeiter. -/
  | beratungSozialarbeit
  /-- Jeder andere Beruf. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Lage der Person: Beruf, abgelegte Berufsprüfung, Eintragung (Berufsliste) und Monate der Berufspraxis. -/
structure Berufslage where
  /-- Der sonstige Beruf. -/
  beruf : Beruf
  /-- Die Berufsprüfung ist abgelegt (Anlagen 2 und 3). -/
  berufspruefung : Bool
  /-- Die Eintragung als Psychotherapeut oder Psychologe ist erfolgt (Anlage 4). -/
  eingetragen : Bool
  /-- Vollendete Monate Berufspraxis (Anlage 4, Beratung und Sozialarbeit). -/
  praxisMonate : Nat
  deriving DecidableEq, Repr

/-- Welche Anlage gilt (Titel der Anlagen 2 bis 4; sonst Anlage 1). -/
def Berufslage.anlage (b : Berufslage) : Anlage :=
  match b.beruf with
  | .rechtsberuf => if b.berufspruefung then .zwei else .eins
  | .hochschullehrerJus => .zwei
  | .wirtschaft | .ziviltechniker => if b.berufspruefung then .drei else .eins
  | .hochschullehrerEinschlaegig => .drei
  | .psychotherapiePsychologie => if b.eingetragen then .vier else .eins
  | .beratungSozialarbeit => if 36 ≤ b.praxisMonate then .vier else .eins
  | .sonstiger => .eins

/-- **Bedingungen der Anlagen (beide Seiten):** Rechtsanwalt erst ab der Berufsprüfung Anlage 2; Sozialarbeit erst mit 36 Monaten
    Anlage 4 (35 Monate: Anlage 1); Psychotherapie erst ab Eintragung; Hochschullehrer ohne Prüfung. -/
theorem anlage_wahl :
    (⟨.rechtsberuf, false, false, 0⟩ : Berufslage).anlage = .eins ∧ (⟨.rechtsberuf, true, false, 0⟩ : Berufslage).anlage = .zwei ∧
    (⟨.hochschullehrerJus, false, false, 0⟩ : Berufslage).anlage = .zwei ∧
    (⟨.wirtschaft, false, false, 0⟩ : Berufslage).anlage = .eins ∧ (⟨.wirtschaft, true, false, 0⟩ : Berufslage).anlage = .drei ∧
    (⟨.ziviltechniker, true, false, 0⟩ : Berufslage).anlage = .drei ∧
    (⟨.hochschullehrerEinschlaegig, false, false, 0⟩ : Berufslage).anlage = .drei ∧
    (⟨.psychotherapiePsychologie, false, false, 99⟩ : Berufslage).anlage = .eins ∧
    (⟨.psychotherapiePsychologie, false, true, 0⟩ : Berufslage).anlage = .vier ∧
    (⟨.beratungSozialarbeit, false, false, 35⟩ : Berufslage).anlage = .eins ∧
    (⟨.beratungSozialarbeit, false, false, 36⟩ : Berufslage).anlage = .vier ∧
    (⟨.sonstiger, true, true, 600⟩ : Berufslage).anlage = .eins := by decide

/-! ## Genügt die absolvierte Ausbildung? -/

/-- Alle Mindesteinheiten der Anlage sind erreicht (`einheiten`: absolvierte Einheiten je Inhalt mit Mediationszusammenhang). -/
def alleMindestErreicht (a : Anlage) (ziviltechniker : Bool) (einheiten : Inhalt → Nat) : Bool :=
  (theorieInhalte ++ praxisInhalte).all (fun i => decide (mindest a ziviltechniker i ≤ einheiten i))

/-- Ist die Anrechnung nach § 10 Abs 2 ZivMediatG iVm §§ 3, 5 ZivMediat-AV gegeben? § 5 (Anlage 1) verlangt Kenntnisse aus der
    Berufsausbildung **und** Konfliktpraxis. -/
def anrechnung (kenntnisse konfliktpraxis : Wertung) : Wertung := Wertung.und kenntnisse konfliktpraxis

/-- Die absolvierten Einheiten in allen vierzehn Inhalten. -/
def absolviert (einheiten : Inhalt → Nat) : Nat := ((theorieInhalte ++ praxisInhalte).map einheiten).sum

/-- **Genügt die Ausbildung nach der Anlage?** `ja`, wenn alle Mindesteinheiten erreicht sind und unter den Einheiten der
    Praxissupervision mindestens drei Einzelsupervisionen sind (»davon 3 Einheiten Einzelsupervisionen«, alle vier Anlagen). Ohne jede
    Einheit `nein` (§ 10 Abs 1: »auf Grund einer entsprechenden Ausbildung«; VwGH 2006/06/0220, X04: die Berufsausbildung ersetzt sie
    nicht »gänzlich oder weitgehend«; **Analogie**, der Rechtssatz erging zu § 34). Sonst entscheidet, ob die Anrechnung das Fehlende
    deckt (`anrechnungDeckt`, §§ 3 und 5); wie viel sie höchstens ersetzen darf (»weitgehend«), ist Teil dieser Wertung. -/
def genuegt (a : Anlage) (ziviltechniker : Bool) (einheiten : Inhalt → Nat) (einzelsupervisionen : Nat)
    (anrechnungDeckt : Wertung) : Wertung :=
  if alleMindestErreicht a ziviltechniker einheiten && decide (3 ≤ einzelsupervisionen) then .ja
  else if absolviert einheiten = 0 then .nein
  else anrechnungDeckt

/-- **Alle Mindestzahlen erreicht** (mit drei Einzelsupervisionen): `ja`, unabhängig von der Anrechnung. -/
theorem mindest_genuegt (a : Anlage) (zt : Bool) (w : Wertung) : genuegt a zt (mindest a zt) 3 w = .ja := by
  have h : alleMindestErreicht a zt (mindest a zt) = true := by
    simp [alleMindestErreicht]
  simp [genuegt, h]

/-- Ein Beispiel unter der Grenze: in Anlage 1 eine Einheit Recht zu wenig. -/
def einRechtZuWenig : Inhalt → Nat := fun i => if i = .recht then 39 else mindest .eins false i

/-- Eine Einheit zu wenig: ohne Anrechnung nicht ausreichend, mit Anrechnung ausreichend, offen ohne Entscheidung. -/
theorem eine_einheit_zu_wenig :
    genuegt .eins false einRechtZuWenig 3 .nein = .nein ∧ genuegt .eins false einRechtZuWenig 3 .offen = .offen ∧
    genuegt .eins false einRechtZuWenig 3 .ja = .ja ∧ genuegt .zwei false einRechtZuWenig 3 .nein = .ja := by decide

/-- **Einzelsupervisionen und leere Ausbildung:** Mit nur zwei Einzelsupervisionen reicht auch die volle Stundenzahl nicht ohne
    Anrechnung; ohne jede Einheit hilft keine Anrechnung. -/
theorem einzelsupervision_und_null :
    genuegt .eins false (mindest .eins false) 2 .nein = .nein ∧ genuegt .eins false (mindest .eins false) 3 .nein = .ja ∧
    genuegt .eins false (fun _ => 0) 0 .ja = .nein := by decide

/-- Wie `genuegt`, mit dem Tag des Antrags (`stichtag`): Die Verordnung gilt für die Eintragung von Mediatoren seit 1. März 2004 (§ 6
    Abs 2 Z 2); für einen früheren Tag sagt das Modell nichts (`none`). -/
def genuegtAm (stichtag : Datum) (a : Anlage) (ziviltechniker : Bool) (einheiten : Inhalt → Nat) (einzelsupervisionen : Nat)
    (anrechnungDeckt : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2004, 3, 1⟩ then none
  else some (genuegt a ziviltechniker einheiten einzelsupervisionen anrechnungDeckt)

/-- **Geltungsbeginn (beide Seiten):** am 29. Februar 2004 `none`, am 1. März 2004 wird geprüft. -/
theorem genuegtAm_grenze :
    genuegtAm ⟨2004, 2, 29⟩ .eins false einRechtZuWenig 3 .nein = none ∧
    genuegtAm ⟨2004, 3, 1⟩ .eins false einRechtZuWenig 3 .nein = some .nein := by decide

/-- § 5: Ohne eine der beiden Voraussetzungen keine Anrechnung; ohne Entscheidung offen. -/
theorem anrechnung_beides :
    anrechnung .ja .nein = .nein ∧ anrechnung .nein .ja = .nein ∧ anrechnung .ja .ja = .ja ∧ anrechnung .ja .offen = .offen := by
  decide

/-! ## Übergang (§ 34) -/

/-- § 34: Gilt die Person wegen der Übergangsausbildung als fachlich qualifiziert? Antrag spätestens am 30. Dezember 2004, eine
    theoretische **und** eine anwendungsorientierte Ausbildung von zusammen mindestens 200 Einheiten, inhaltlich gleichzuhalten
    (Wertung). `nein` heißt nur: § 34 verschafft die Qualifikation nicht; die Qualifikation nach § 10 bleibt unberührt. `none` für
    einen Antragstag vor dem 1. März 2004: Anträge nach § 11 konnten erst ab diesem Tag gestellt werden (§ 33 Abs 4). -/
def uebergang34 (antragstag : Datum) (theorie anwendung : Nat) (inhaltlichGleich : Wertung) : Option Wertung :=
  if Datum.lt antragstag ⟨2004, 3, 1⟩ then none
  else some (Wertung.und (Wertung.ofBool (Datum.le antragstag ⟨2004, 12, 30⟩ && decide (0 < theorie) && decide (0 < anwendung)
    && decide (200 ≤ theorie + anwendung))) inhaltlichGleich)

/-- **Grenzen des § 34 (beide Seiten):** Antrag am 30. 12. 2004 und 200 Einheiten; einen Tag später, mit 199 Einheiten oder ohne
    einen der beiden Teile `nein`, auch wenn die inhaltliche Gleichwertigkeit offen ist. -/
theorem uebergang34_grenzen :
    uebergang34 ⟨2004, 12, 30⟩ 120 80 .ja = some .ja ∧ uebergang34 ⟨2004, 12, 31⟩ 120 80 .ja = some .nein ∧
    uebergang34 ⟨2004, 12, 30⟩ 120 79 .offen = some .nein ∧ uebergang34 ⟨2004, 3, 1⟩ 120 80 .offen = some .offen ∧
    uebergang34 ⟨2004, 3, 1⟩ 200 0 .ja = some .nein ∧ uebergang34 ⟨2004, 3, 1⟩ 0 200 .ja = some .nein ∧
    uebergang34 ⟨2004, 2, 29⟩ 120 80 .ja = none ∧ uebergang34 ⟨2002, 6, 1⟩ 120 80 .ja = none ∧
    uebergang34 ⟨2004, 3, 1⟩ 1 199 .ja = some .ja ∧ uebergang34 ⟨2004, 3, 1⟩ 199 1 .ja = some .ja ∧
    uebergang34 ⟨2026, 1, 15⟩ 300 200 .ja = some .nein := by decide

end AustrianLawLean.ZivMediatG.Ausbildung
