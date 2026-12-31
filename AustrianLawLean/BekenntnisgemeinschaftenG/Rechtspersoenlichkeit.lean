import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Religiöse Bekenntnisgemeinschaften (BekenntnisgemeinschaftenG, Bund, Gesetzesnummer 10010098): Voraussetzungen der Rechtspersönlichkeit, Aufhebung, Austritt (§§ 3, 5, 8, 9, 11, 11a)

Fassung: RIS, BekenntnisgemeinschaftenG (Gesetzesnummer 10010098), Stand 29. Dezember 2026. Dokumentnummern (wörtlich geprüft):
§ 3 `NOR12127740`, § 8 `NOR12127745`, § 9 `NOR40129896` (ab 19. August 2011), § 11 `NOR40129897` (ab 19. August 2011), § 11a `NOR40129898`
(ab 19. August 2011), § 5 `NOR40129895` (ab 19. August 2011). § 2 Abs 1 `NOR40150835` (ab 1. Jänner 2014; die Fassung vom 19. August 2011
galt bis 31. Dezember 2013). § 12 Abs 2 und 3 nennen die Fassungen BGBl. I Nr. 75/2013 und Nr. 146/2021 selbst.

Zitate (wörtlich, RIS):
* **§ 3 Abs 3:** „mindestens 300 Personen mit Wohnsitz in Österreich angehören, welche weder einer religiösen Bekenntnisgemeinschaft mit
  Rechtspersönlichkeit nach diesem Bundesgesetz noch einer gesetzlich anerkannten Kirche oder Religionsgesellschaft angehören.“
* **§ 11 Z 1 lit d:** „über eine Anzahl an Angehörigen von mindestens 2 vT der Bevölkerung Österreichs nach der letzten Volkszählung verfügen.“
* **§ 11 Z 2:** „Einnahmen und Vermögen dürfen ausschließlich für religiöse Zwecke, wozu auch in der religiösen Zielsetzung begründete
  gemeinnützige und mildtätige Zwecke zählen, verwendet werden.“
* **§ 11a Abs 1 Z 2:** „die Religionsgesellschaft durch mindestens ein Jahr keine handlungsfähigen statutengemäß vertretungsbefugten Organe für den staatlichen Bereich besitzt“.
* **§ 8 Abs 1:** „Die Beendigung der Mitgliedschaft zu einer religiösen Bekenntnisgemeinschaft erfolgt jedenfalls durch die Erklärung des Austrittes vor der Bezirksverwaltungsbehörde.“
* **§ 5 Abs 1:** „hat den Erwerb der Rechtspersönlichkeit zu versagen, wenn“ und „2. die Statuten dem § 4 nicht entsprechen.“ (§ 5 Abs 1 Z 1 ist eine Wertung „notwendig“.)

Rechtsprechung (Rechtssätze, die über den Wortlaut hinausgehen):
* VwGH 2016-04-27, 2013/10/0256, ECLI:AT:VWGH:2016:2013100256.X05 (zu § 11 Z 1 lit d, Rechtssatz): Die bloße Berufung auf eine Zahl von
  Anhängern ist kein Nachweis nach § 11 Z 1 lit d; der Nachweis muss in „anderer geeigneter Form“ erbracht werden. Das Modell
  nimmt die Anzahl als Eingabe und prüft den Nachweis nicht.
* VwGH 2016-04-27, 2013/10/0256, ECLI:AT:VWGH:2016:2013100256.X02 (Rechtssatz zu § 11, aufgenommen in den Kopf der Anerkennungsmodule):
  Die Voraussetzungen des § 11 sind im Verfahren nach dem Anerkennungsgesetz 1874 zu beachten.
* VwGH 2004-09-14, 2001/10/0091, ECLI:AT:VWGH:2004:2001100091.X01 betrifft § 11 Abs 1 Z 1 in einer früheren Fassung (vor 2011) und
  wird hier nicht angewandt.

Lesarten des Modells:
* **Zeitrechnung in Monaten.** Dauern (§ 11 Z 1 lit a bis c, § 11a) sind ganze Monate; „20 Jahre“ sind 240 Monate, „100 Jahre“ 1 200,
  „200 Jahre“ 2 400, „5 Jahre“ 60 Monate. Ein Jahr ist zwölf Monate.
* **Gliederung des § 11 Z 1.** Der Text verbindet die Alternativen a) bis c) mit „oder“ und setzt lit d) mit „und“ an. Gelesen als
  `(a ∨ b ∨ c) ∧ d`. Lit b) und c) verlangen eine Einbindung in eine international tätige Religionsgesellschaft (Eingabe).
* **„Davon 10 Jahre in organisierter Form“** (lit a): als zwei Mindestdauern in Österreich gelesen, nicht als Teilmenge geprüft.
* **Jahresfrist** (§ 9 Abs 2 Z 2, § 11a Abs 1 Z 2): Jahrestag des Beginns der Organlosigkeit; ein 29. Februar wird zum 28. Februar
  (Klemmregel des Datummoduls). Ist die Organlosigkeit unterbrochen, zählt die Frist ab der neuen Unterbrechung.
* **Die Austrittserklärung** (§ 8 Abs 1) ist nach „jedenfalls“ ein Weg, kein ausschließlicher: Andere Wege regeln die Statuten (§ 4 Abs 1 Z 4); sie sind nicht
  geprüft. Wer erklären darf (Alter, Vertretung nach dem Gesetz über die religiöse Kindererziehung), ist nicht geprüft.
* **Nachweis** (§ 11 Z 1 lit d letzter Satz): Die „andere geeignete Form“ gilt nur, wenn die Volkszählung den Nachweis nicht erlaubt; das Modell nimmt die Zahl als Eingabe und prüft den Nachweis nicht.
* **Wertungen** (§ 11 Z 3 „positive Grundeinstellung“, Z 4 „keine gesetzwidrige Störung“, § 5 Abs 1 Z 1 „notwendig“) sind Wertungen
  und werden nicht entschieden: Sie kommen als Eingabe vom Aufrufer.

## Geltungsbeginn

Das Gesetz trat am Tag nach seiner Kundmachung in Kraft (§ 12 Abs 1; die Fassung ab 10. Jänner 1998 gilt für § 1 und § 3, wie das RIS sie ausweist).
Die Fassung vom 19. August 2011 (§§ 5, 9, 11, 11a) und dazu kommen Fassungen vom 1. Jänner 2014 (§ 2 Abs 1), 24. Mai 2013 (§ 12) und
27. Juli 2021 (§§ 0, 11b, 12, Titel). Dieses Modul rechnet mit dem Wortlaut der Fassung, die am 29. Dezember 2026 gilt. Vor
dem 19. August 2011 galt eine andere, nicht gelesene Fassung des § 11; das Modell rechnet sie nicht. Die Jahresfrist der §§ 9
und 11a ist als materielle Frist ohne Verschiebung und ohne Hemmung im Frühjahr 2020 gerechnet (Lesart).

## Nicht modelliert

* **§ 2 Abs 1** (Entscheidungsfrist nach § 73 AVG, Hemmung durch Verbesserung und Parteiengehör): nicht gerechnet; der Zeitraum 22. März bis 30. April 2020 und die Verschiebung nach § 33 AVG sind offen.
* **§ 3 Abs 1, 2 und 4** (Vertretungsbefugnis, Unterlagen, Parteistellung der Vereine): Verfahrensregeln ohne Rechenregel.
* **§ 4** (Pflichtinhalte der Statuten) und **§ 5 Abs 1 Z 2** als Tatsache: nur als Eingabe in den Grund der Versagung; die Prüfung der Statuten selbst ist nicht modelliert.
* **§ 5 Abs 1 Z 1** (Versagung im Hinblick auf die Lehre): Wertung, die der Aufrufer mitbringt; die Aufzählung „insbesondere“ ist kein Tatbestand.
* **§ 6, § 7, § 10** (Teilbereiche, Mitteilungspflichten, Register): Verwaltungsregeln ohne Ergebnis, das mit Eingaben gerechnet würde.
* **§ 8 Abs 2** (keine Gebühren beim Austritt): nur im Wortlaut.
* **§ 9 Abs 1 und Abs 2 Z 1, 3, 4** (Selbstauflösung, Aberkennung wegen Voraussetzungen, Aufforderung, Statutenverstoß): Wertungen oder Verfahren; nicht gerechnet.
* **§ 11a Abs 2** (Feststellungsbescheid binnen drei Werktagen), **§ 11b** (Koordination), **§§ 12, 13** (Inkrafttreten, Vollziehung): Verfahrens- und Schlussregeln; das Inkrafttreten ist im Kopf genannt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3, 5, 8, 9, 11, 11a BekenntnisgemeinschaftenG | `dreihundertPersonen`, `zweiVermille`, `voraussetzungen11`, `organlosJahr`, `austrittVorBVB`

namespace AustrianLawLean.BekenntnisgemeinschaftenG

open AustrianLawLean.Grundlagen

/-- § 3 Abs 3 Satz 1: mindestens 300 Personen mit Wohnsitz in Österreich, die keiner anderen Bekenntnisgemeinschaft mit
Rechtspersönlichkeit und keiner gesetzlich anerkannten Kirche angehören. Die Anzahl ist eine Eingabe (Nachweis nicht geprüft). -/
def dreihundertPersonen (anzahl : Nat) : Bool :=
  decide (300 ≤ anzahl)

/-- § 11 Z 1 lit d: „mindestens 2 vT der Bevölkerung Österreichs nach der letzten Volkszählung“. Ganzzahlig geschrieben:
1 000 · Angehörige ≥ 2 · Bevölkerung (Eingaben, Volkszählung als Stichtag). -/
def zweiVermille (angehoerige bevoelkerung : Nat) : Bool :=
  decide (2 * bevoelkerung ≤ 1000 * angehoerige)

/-- Dauer einer Bekenntnisgemeinschaft in Monaten (§ 11 Z 1 lit a). -/
structure Bestand where
  /-- Monate des Bestehens in Österreich. -/
  monateInOesterreich : Nat
  /-- Monate in organisierter Form (in Österreich). -/
  monateOrganisiert : Nat
  /-- Monate als religiöse Bekenntnisgemeinschaft mit Rechtspersönlichkeit nach diesem Gesetz. -/
  monateMitRechtspersoenlichkeit : Nat

/-- § 11 Z 1 lit b und c: Einbindung in eine international tätige Religionsgesellschaft. -/
structure Internat where
  /-- Organisatorisch und in der Lehre eingebunden (Tatsache). -/
  eingebunden : Bool
  /-- Monate, seit denen die Religionsgesellschaft besteht. -/
  alterMonate : Nat
  /-- Monate organisierter Tätigkeit in Österreich. -/
  oesterreichOrganisiertMonate : Nat

/-- § 11 Z 1 lit a bis c (ohne lit d): `(a ∨ b ∨ c)`. -/
def dauerAlternativen (b : Bestand) (i : Internat) : Bool :=
  (decide (240 ≤ b.monateInOesterreich) && decide (120 ≤ b.monateOrganisiert) && decide (60 ≤ b.monateMitRechtspersoenlichkeit))
  || (i.eingebunden && decide (1200 ≤ i.alterMonate) && decide (120 ≤ i.oesterreichOrganisiertMonate))
  || (i.eingebunden && decide (2400 ≤ i.alterMonate))

/-- Die Tatsachen des § 11 Z 1 und Z 2, die sich aus Eingaben berechnen; Z 3 und Z 4 sind Wertungen. -/
structure Tatsachen11 where
  bestand : Bestand
  internat : Internat
  /-- § 11 Z 1 lit d: Zahl der Angehörigen. -/
  angehoerige : Nat
  /-- § 11 Z 1 lit d: Bevölkerung Österreichs nach der letzten Volkszählung. -/
  bevoelkerung : Nat
  /-- § 11 Z 2: Einnahmen und Vermögen nur für religiöse (und gemeinnützige) Zwecke verwendet. -/
  zweckgebunden : Bool

/-- § 11 insgesamt, mit den Wertungen Z 3 („positive Grundeinstellung“) und Z 4 („keine gesetzwidrige Störung“).
Feststehend schlägt offen: Fehlt eine Tatsache, ist das Ergebnis `nein`, auch wenn Z 3 und Z 4 offen sind.
Stichtag `stichtag` (der Tag, auf den es ankommt, etwa die Antragstellung): Vor dem 19. August 2011 gilt eine andere Fassung von § 11,
die das Modell nicht gelesen hat; dann ist das Ergebnis `offen`. -/
def voraussetzungen11 (stichtag : Datum) (t : Tatsachen11) (z3 z4 : Wertung.Wertung) : Wertung.Wertung :=
  if Datum.lt stichtag ⟨2011, 8, 19⟩ then .offen
  else if dauerAlternativen t.bestand t.internat && zweiVermille t.angehoerige t.bevoelkerung && t.zweckgebunden then
    Wertung.Wertung.und z3 z4
  else .nein

/-- Die Jahresfrist des § 9 Abs 2 Z 2 und des § 11a Abs 1 Z 2: `seit` ist der Beginn der laufenden Organlosigkeit (`none`: keine).
Ergebnis für den Tag `heute`: `ja`, wenn der Jahrestag erreicht ist; sonst `nein` (für diesen Tag). -/
def organlosJahr (seit : Option Datum) (heute : Datum) : Wertung.Wertung :=
  match seit with
  | none => .nein
  | some s => if Datum.le (s.plusJahre 1) heute then .ja else .nein

/-- § 8 Abs 1: Der Austritt erfolgt „jedenfalls“ durch Erklärung vor der Bezirksverwaltungsbehörde. Eine Erklärung dort durch
eine erklärungsberechtigte Person (Alter und Vertretung nicht geprüft) ist ein Austritt (`ja`). Ohne sie bleibt es `offen`, weil „jedenfalls“ andere Wege nicht ausschließt. -/
def austrittVorBVB (erklaerungVorBVB : Bool) : Wertung.Wertung :=
  if erklaerungVorBVB then .ja else .offen

/-- § 5 Abs 1 („hat … zu versagen, wenn“): Die Pflicht zur Versagung besteht, wenn die Statuten dem § 4 nicht entsprechen (Z 2),
oder wenn die Versagung im Hinblick auf die Lehre notwendig ist (Z 1, Wertung). `ja` heißt „Versagung ist zu verfügen“;
`nein` heißt nur ‚keine Versagungspflicht aus diesen Gründen‘, nicht ‚Erwerb ist zugesagt‘. -/
def versagungPflicht (statutenMangel : Bool) (z1 : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.oder (Wertung.Wertung.ofBool statutenMangel) z1

/-- § 11a Abs 1 („hat … aufzuheben, wenn“): Aufhebung, wenn einer der Gründe Z 1 bis Z 5 vorliegt. Je Grund eine Eingabe-Wertung:
`z1Wegfall` ist nur der Wegfall einer Voraussetzung nach § 11 Z 2 bis 4 (nicht Z 1: Dauer und Zahl der Angehörigen); `z2Organlos` ist
`organlosJahr`; `z3Untersagung`, `z4Statuten` und `z5Pflichten` setzen nach Wortlaut eine Aufforderung und das Fortbestehen voraus, die
der Aufrufer prüft. Ein `ja` in einem Grund genügt. -/
def aufhebungNach11a (z1Wegfall z2Organlos z3Untersagung z4Statuten z5Pflichten : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.oder (Wertung.Wertung.oder (Wertung.Wertung.oder (Wertung.Wertung.oder z1Wegfall z2Organlos) z3Untersagung) z4Statuten) z5Pflichten

/-! ## Sätze -/

/-- Feststehend schlägt offen (§ 11): fehlt die Tatsache der Zweckbindung, ist das Ergebnis `nein`, auch bei offenen Wertungen. -/
theorem voraussetzungen11_ohne_zweck (s : Datum) (t : Tatsachen11) (z3 z4 : Wertung.Wertung)
    (hs : Datum.lt s ⟨2011, 8, 19⟩ = false) (h : t.zweckgebunden = false) :
    voraussetzungen11 s t z3 z4 = .nein := by
  unfold voraussetzungen11
  simp [hs, h]

/-- Ohne Wertung „ja“ kein Ergebnis „ja“ (§ 11): `ja` setzt voraus, dass Z 3 und Z 4 bejaht sind. -/
theorem voraussetzungen11_ja_nur_mit_wertungen (s : Datum) (t : Tatsachen11) (z3 z4 : Wertung.Wertung)
    (h : voraussetzungen11 s t z3 z4 = .ja) : z3 = .ja ∧ z4 = .ja := by
  unfold voraussetzungen11 at h
  split at h
  · cases h
  · split at h
    · cases z3 <;> cases z4 <;> simp_all [Wertung.Wertung.und]
    · cases h

/-- Der Austritt vor der Bezirksverwaltungsbehörde ist nie ein `nein` (§ 8 Abs 1 „jedenfalls“). -/
theorem bekenntnis_austritt_nie_nein (b : Bool) : austrittVorBVB b ≠ .nein := by
  unfold austrittVorBVB
  split <;> simp

/-- Beispiele zur Grenze der Mitgliederzahl (§ 3 Abs 3): 299 Personen reichen nicht, 300 genügen. -/
example : dreihundertPersonen 299 = false ∧ dreihundertPersonen 300 = true := by decide

/-- Beispiele zur Grenze des § 11 Z 1 lit d: 17 999 Angehörige bei 9 000 000 Einwohnern sind zu wenig, 18 000 genügen. -/
example : zweiVermille 17999 9000000 = false ∧ zweiVermille 18000 9000000 = true := by decide

/-- Grenze des § 11 Z 1 lit a: 239 Monate in Österreich reichen nicht, 240 Monate genügen (mit den übrigen Monaten). -/
example :
    dauerAlternativen ⟨239, 120, 60⟩ ⟨false, 0, 0⟩ = false ∧ dauerAlternativen ⟨240, 120, 60⟩ ⟨false, 0, 0⟩ = true := by decide

/-- Ein Beispiel für § 11 insgesamt: alle Tatsachen erfüllt, Wertungen bejaht → `ja`; ein Angehöriger zu wenig → `nein`. -/
example :
    voraussetzungen11 ⟨2026, 12, 29⟩ ⟨⟨240, 120, 60⟩, ⟨false, 0, 0⟩, 18000, 9000000, true⟩ .ja .ja = .ja ∧
    voraussetzungen11 ⟨2026, 12, 29⟩ ⟨⟨240, 120, 60⟩, ⟨false, 0, 0⟩, 17999, 9000000, true⟩ .ja .ja = .nein ∧
    voraussetzungen11 ⟨2010, 12, 29⟩ ⟨⟨240, 120, 60⟩, ⟨false, 0, 0⟩, 18000, 9000000, true⟩ .ja .ja = .offen := by
  decide

/-- Jahresfrist (§ 9 Abs 2 Z 2): seit dem 29. Dezember 2025 organlos. Am 28. Dezember 2026 noch nicht ein Jahr, am 29. Dezember 2026 schon. -/
example :
    organlosJahr (some ⟨2025, 12, 29⟩) ⟨2026, 12, 28⟩ = .nein ∧
    organlosJahr (some ⟨2025, 12, 29⟩) ⟨2026, 12, 29⟩ = .ja ∧
    organlosJahr none ⟨2026, 12, 29⟩ = .nein := by
  decide

/-- Versagung (§ 5 Abs 1): ein Statutenmangel verlangt die Versagung, auch wenn die Lehre-Wertung offen ist. -/
example : versagungPflicht true .offen = .ja ∧ versagungPflicht false .offen = .offen ∧ versagungPflicht false .nein = .nein := by
  decide

/-- Aufhebung (§ 11a): ein einziger bejahter Grund genügt, sonst nicht. -/
example : aufhebungNach11a .nein .ja .nein .nein .nein = .ja ∧ aufhebungNach11a .nein .nein .nein .nein .nein = .nein := by
  decide

end AustrianLawLean.BekenntnisgemeinschaftenG
