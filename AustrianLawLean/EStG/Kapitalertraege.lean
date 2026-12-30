import AustrianLawLean.EStG.Tarif
import AustrianLawLean.KStG.Koerperschaftsteuer

/-!
# Kapitalertragsteuer auf Ausschüttungen (§§ 27, 27a, 93, 94, 95, 97 EStG 1988)

Fassung: RIS, geltende Fassung am 30. Dezember 2026. EStG 1988 § 27 (`NOR40282696`), § 27a
(`NOR40263362`), § 93 (`NOR40282706`), § 94 (`NOR40274899`), § 95 (`NOR40274900`), § 97
(`NOR40254919`).
Zitate ohne Änderungsvermerk wurden am 4. Dezember 2026 gelesen, damals: § 27 `NOR40278425`, § 93 `NOR40254915`.

Zitate:
* **§ 27 Abs 7 EStG:** „Steuerfrei sind 75% der Ausschüttungen aus Anteilen und Genussrechten an natürliche Personen bis zu einer Höhe von 15 000 Euro pro Kalenderjahr, die von Mittelstandsfinanzierungsgesellschaften im Sinne des § 6b Abs. 1 des Körperschaftsteuergesetzes 1988 in der Fassung des Bundesgesetzes BGBl. I Nr. 106/2017 ausgegeben worden sind.“
* **§ 27 Abs 2 Z 1 lit a EStG:** „Zu den Einkünften aus der Überlassung von Kapital gehören: 1. a)
  Gewinnanteile (Dividenden) und sonstige Bezüge aus Aktien, Anteilen an Gesellschaften mit
  beschränkter Haftung oder Flexiblen Kapitalgesellschaften;“
* **§ 27a Abs 1 EStG:** „Einkünfte aus Kapitalvermögen unterliegen 1. im Fall von Geldeinlagen und
  nicht verbrieften sonstigen Geldforderungen bei Kreditinstituten, ausgenommen Ausgleichzahlungen und
  Leihgebühren gemäß § 27 Abs. 5 Z 4, einem besonderen Steuersatz von 25%, 2. in allen anderen Fällen
  einem besonderen Steuersatz von 27,5% und sind bei der Berechnung der Einkommensteuer des
  Steuerpflichtigen weder beim Gesamtbetrag der Einkünfte noch beim Einkommen (§ 2 Abs. 2) zu
  berücksichtigen, sofern nicht die Regelbesteuerung (Abs. 5) anzuwenden ist.“
* **§ 27a Abs 2 Z 1 und 3 EStG:** „Abs. 1 gilt nicht für 1. Einkünfte aus Darlehen und nicht
  verbrieften sonstigen Forderungen, denen kein Bankgeschäft zu Grunde liegt;“ und „3. Einkünfte aus
  der Beteiligung an einem Unternehmen als stiller Gesellschafter sowie aus der Beteiligung nach Art
  eines stillen Gesellschafters;“
* **§ 27a Abs 5 Satz 1 EStG:** „Anstelle der besonderen Steuersätze gemäß Abs. 1 kann auf Antrag der
  allgemeine Steuertarif angewendet werden (Regelbesteuerungsoption).“
* **§ 93 Abs 1 Satz 1 EStG:** „Bei inländischen Einkünften aus Kapitalvermögen wird die
  Einkommensteuer durch Steuerabzug erhoben (Kapitalertragsteuer).“
* **§ 93 Abs 1a EStG:** „Der Abzugsverpflichtete (§ 95 Abs. 2) kann bei inländischen Einkünften aus
  Kapitalvermögen stets Kapitalertragsteuer in Höhe von 24% für im Kalenderjahr 2023 zugeflossene
  Einkünfte und in Höhe von 23% für ab dem Kalenderjahr 2024 zugeflossene Einkünfte einbehalten, wenn
  der Schuldner der Kapitalertragsteuer (§ 95 Abs. 1) eine Körperschaft im Sinne des § 1 Abs. 1 des
  Körperschaftsteuergesetzes 1988 ist.“
* **§ 94 Z 2 EStG:** „Der Abzugsverpflichtete (§ 95 Abs. 2) hat keine Kapitalertragsteuer abzuziehen:
  […] 2. Unter folgenden Voraussetzungen bei den Kapitalerträgen von Körperschaften im Sinne des § 1
  Abs. 2 des Körperschaftsteuergesetzes 1988: – Es handelt sich um Gewinnanteile (Dividenden) und
  sonstige Bezüge aus Aktien, Anteilen an Gesellschaften mit beschränkter Haftung, Flexiblen
  Kapitalgesellschaften oder an Erwerbs- und Wirtschaftsgenossenschaften und – die Körperschaft ist
  mindestens zu einem Zehntel mittel- oder unmittelbar am Grund- oder Stammkapital beteiligt.“
* **§ 95 Abs 1 Satz 1 und 2 EStG:** „Schuldner der Kapitalertragsteuer ist der Empfänger der
  Kapitalerträge. Der Abzugsverpflichtete (Abs. 2) haftet dem Bund für die Einbehaltung und Abfuhr der
  Kapitalertragsteuer.“
* **§ 95 Abs 3 Z 1 EStG:** „Der Abzugsverpflichtete hat die Kapitalertragsteuer im Zeitpunkt des
  Zufließens der Kapitalerträge abzuziehen. Die Kapitalerträge gelten für Zwecke der Einbehaltung der
  Kapitalertragsteuer als zugeflossen: 1. Bei Kapitalerträgen, deren Ausschüttung von einer
  Körperschaft oder deren Zuwendung durch eine nicht unter § 5 Z 6 des Körperschaftsteuergesetzes 1988
  fallende Privatstiftung beschlossen wird, an jenem Tag, der im Beschluss als Tag der Auszahlung
  bestimmt ist. Wird im Beschluss kein Tag der Auszahlung bestimmt, gilt der Tag nach der
  Beschlussfassung als Zeitpunkt des Zufließens.“
* **§ 97 Abs 1 Satz 1 EStG:** „Für natürliche Personen und für nicht unter § 7 Abs. 3 des
  Körperschaftsteuergesetzes 1988 fallende Körperschaften gilt die Einkommensteuer
  (Körperschaftsteuer) für Einkünfte aus Kapitalvermögen, auf deren Erträge ein besonderer Steuersatz
  gemäß § 27a Abs. 1 anwendbar ist, durch die Kapitalertragsteuer als abgegolten, ausgenommen in den
  Fällen der Regelbesteuerungsoption (§ 27a Abs. 5) und der Verlustausgleichsoption (Abs. 2).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** EStR 2000 Rz 7703, 6223 und 7778 (BMF-Findok, Fassung 24 ab 21. 4. 2026, GZ 2026-0.265.879; abgerufen am 14. 12. 2026; Quelle: Bundesministerium für Finanzen, Findok):
* **EStR 2000 Rz 7703** (Abschnitt 29.2, Kapitelfassung ab 8. 5. 2025; Register-Id `bmf-findok/estr-2000/rz-7703`): „Bei inländischen Einkünften aus Kapitalvermögen wird gemäß § 93 Abs. 1 EStG 1988 die Einkommensteuer durch Kapitalertragsteuerabzug erhoben, sofern es sich nicht um in § 27a Abs. 2 EStG 1988 genannte Einkünfte handelt.“ Verhältnis zum modellierten Gesetz (§ 93 Abs 1 EStG 1988, `NOR40254915`): **deckt** beide Sätze des Abs 1 (Steuerabzug bei inländischen Einkünften, Ausnahme für die in § 27a Abs 2 genannten Einkünfte). Wann die Einkünfte inländisch sind (§ 93 Abs 2), nimmt das Modell als gegeben.
* **EStR 2000 Rz 6223** (Abschnitt 20.3.1, Kapitelfassung ab 21. 4. 2026; Register-Id `bmf-findok/estr-2000/rz-6223`): „Mit einem besonderen Steuersatz in Höhe von 25% werden weiterhin Einkünfte aus Geldeinlagen und nicht verbrieften sonstigen Geldforderungen bei Kreditinstituten besteuert“. Und: „Sämtliche sonstigen Einkünfte aus der Überlassung von Kapital, aus realisierten Wertsteigerungen und aus Derivaten unterliegen hingegen einem besonderen Steuersatz von 27,5%, sofern keine Ausnahme des § 27a Abs. 2 EStG 1988 die Tarifbesteuerung anordnet.“ Verhältnis zum modellierten Gesetz (§ 27a Abs 1 und 2 EStG 1988, `NOR40263362`): **deckt** die Sätze 25 % und 27,5 % (`geldeinlage_25`, `dividende_gmbh_27_5`) und die Ausnahme nach Abs 2. Die Randzahl **ergänzt** Hintergrund, den das Gesetz nicht nennt (Anhebung von 25 % auf 27,5 % durch das StRefG 2015/2016, Abgeltungswirkung des § 27a Abs 1 zweiter Halbsatz). Das Modell kennt nur vier Arten von Erträgen (`Ertrag`: Geldeinlage bei Kreditinstituten, Dividende, Privatdarlehen, stille Beteiligung); die übrigen Erträge der Randzahl sind nicht abgebildet (**offen**).
* **EStR 2000 Rz 7778** (Abschnitt 29.7, Kapitelfassung ab 31. 3. 2023; Register-Id `bmf-findok/estr-2000/rz-7778`): „Der Begriff "Steuerabgeltung" bedeutet im Anwendungsbereich des BBG 2011 lediglich, dass die davon erfassten, dem Kapitalertragsteuerabzug unterliegenden Einkünfte - von der Regelbesteuerungsoption nach § 27a Abs. 5 EStG 1988 und der Verlustausgleichsoption nach § 97 Abs. 2 EStG 1988 abgesehen - grundsätzlich nicht in der Steuererklärung zu deklarieren sind.“ Verhältnis zum modellierten Gesetz (§ 97 Abs 1 Satz 1 EStG 1988, `NOR40254919`): **deckt** die Abgeltung mit den beiden Ausnahmen (Regelbesteuerungsoption und Verlustausgleichsoption). Die Randzahl erläutert, was die Abgeltung für die Steuererklärung bedeutet; die Erklärungspflicht bildet das Modell nicht ab (**offen**).

## Rechtsprechung

Abfrage: `ris.py judikatur "EStG 1988 §27a" --gericht Vwgh` (12 Treffer, zehn gesehen): Die Rechtssätze
betreffen Derivate und Stillhalter (VwGH 20.10.2022, Ra 2022/13/0017), nicht die Ausschüttung einer
GmbH. Keine Rechtsprechung zu dem hier Modellierten gefunden.

## Befunde

* **Die Kapitalertragsteuer auf die Ausschüttung einer GmbH an eine Privatperson beträgt 27,5 %
  (`dividende_gmbh_27_5`)**, nicht 25 %: Der Satz von 25 % gilt nur für Geldeinlagen bei Kreditinstituten
  (`geldeinlage_25`).
* **Bei 100 000 Euro Ausschüttung bleiben 72 500 Euro (`beispiel_ausschuettung`)**, die Kapitalertragsteuer
  von 27 500 Euro ist durch den Abzug abgegolten (§ 97 Abs 1), außer bei der Regelbesteuerungsoption.
* **Die Regelbesteuerungsoption lohnt hinreichend dann, wenn das Gesamteinkommen höchstens den ersten
  Grenzbetrag des Tarifs erreicht (`regelbesteuerung_bei_kleinem_einkommen`):** Bis dahin ist die
  Tarifsteuer null. Das ist nur die bewiesene hinreichende Richtung: Wer sonst nichts verdient, für den
  lohnt die Option im Modell (Tarif 2026) noch bei einer Dividende von 68 422 Euro, aber nicht bei
  68 423 Euro (`option_grenze_ohne_anderes_einkommen`); bei 100 000 Euro sonstigem Einkommen lohnt sie
  für 10 000 Euro Dividende nicht.
* **Eine Mutter-Kapitalgesellschaft mit mindestens einem Zehntel Beteiligung bekommt ohne Abzug
  ausgeschüttet (`mutter_ohne_abzug`)**, eine Privatperson nie (`privatperson_immer_abzug`).
* **Deckel der Befreiung für Mittelstandsfinanzierungsgesellschaften (§ 27 Abs 7, Offenes Recht Befund 23):** Die 15 000 Euro können die Ausschüttungen oder den steuerfreien Betrag begrenzen (`mifiFreiAusschuettungGedeckeltCent`, `mifiFreiBetragGedeckeltCent`, `mifi_lesarten_weichen_ab_gdw`). Die Verwaltung deckelt den steuerfreien Betrag: **EStR 2000 Rz 6220** (Register-Id `bmf-findok/estr-2000/rz-6220`): „75% des Ausschüttungsbetrages betragen 18.750 Euro, daher sind lediglich 15.000 Euro steuerfrei.“ Keine der Lesarten ist hier Voreinstellung; die Ziffern 1 und 2 (Erstattung der Kapitalertragsteuer, Liste) sind nicht modelliert. Rechtsprechung nicht abgefragt.

**Annahmen:** Beträge in Cent, die Steuer wird auf volle Cent abgerundet (Rundung ist im Gesetz hier
nicht geregelt). Die Regelbesteuerungsoption vergleicht den Tarif mit der Kapitalertragsteuer nur dann
sinnvoll, wenn das Einkommen aus den übrigen Einkünften plus Ausschüttung gegeben ist; die Anrechnung
der einbehaltenen Steuer und Absetzbeträge (§ 27a Abs 5 Satz 2) sind nicht modelliert. Anteile an der
Beteiligung in Hundertstelprozent (10 000 sind 100 %).

## Nicht modelliert

* Veräußerungsgewinne, Derivate, Kryptowährungen, Verlustausgleich (§ 27 Abs 8, § 93 Abs 6, § 97
  Abs 2), Anschaffungskosten (§ 27a Abs 4), die weiteren Ausnahmen des § 94, Missbrauchsvorbehalt
  des § 94 Z 2 (Parameter wäre nötig), die Befreiung ausländischer Mutterkörperschaften, Doppelbesteuerungsabkommen,
  Rückzahlung von Einlagen nach § 4 Abs 12 EStG (gesellschaftsrechtliche Einlagenrückzahlung), verdeckte Ausschüttungen.
* Die Kapitalertragsteuer des § 93 Abs 1a (23 %) ist nur der Satz, kein eigener Fall.

**Änderung BGBl. I Nr. 129/2026** (seit 29. Dezember 2026): § 27 Abs 5 Z 7 erfasst auch vergleichbare ausländische Stiftungen (`NOR40282696`); § 93 Abs 3 verlangt den Abzug bei betrieblichen Einkünften nur noch für „Z 1 bis 3“ (`NOR40282706`). Beides ist im Modell keine Rechengröße.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 27a, 93, 94, 95, 97 EStG 1988 | `dividende_gmbh_27_5`, `beispiel_ausschuettung`, `regelbesteuerung_bei_kleinem_einkommen`, `mutter_ohne_abzug`

namespace AustrianLawLean.EStG.Kapitalertraege

/-- Art des Kapitalertrags einer natürlichen Person (Ausschnitt). -/
inductive Ertrag where
  /-- § 27a Abs 1 Z 1: Geldeinlage oder nicht verbriefte Geldforderung bei einem Kreditinstitut. -/
  | geldeinlageKreditinstitut
  /-- § 27 Abs 2 Z 1 lit a: Gewinnanteil (Dividende, Ausschüttung) aus einer GmbH oder FlexCo. -/
  | dividende
  /-- § 27a Abs 2 Z 1: Darlehen ohne Bankgeschäft, etwa von Privat. -/
  | privatdarlehen
  /-- § 27a Abs 2 Z 3: Beteiligung als stiller Gesellschafter. -/
  | stilleBeteiligung
  deriving DecidableEq, Repr

/-- Besteuerung nach § 27a. -/
inductive Besteuerung where
  /-- Besonderer Steuersatz in Promille (250 oder 275), durch den Abzug abgegolten. -/
  | besonderer (promille : Nat)
  /-- § 27a Abs 2: der besondere Steuersatz gilt nicht, der allgemeine Tarif ist anzuwenden. -/
  | tarif
  deriving DecidableEq, Repr

/-- § 27a Abs 1 und 2: Welche Besteuerung für einen Kapitalertrag gilt. -/
def besteuerung : Ertrag → Besteuerung
  | .geldeinlageKreditinstitut => .besonderer 250
  | .dividende => .besonderer 275
  | .privatdarlehen => .tarif
  | .stilleBeteiligung => .tarif

/-- § 27a Abs 1 und § 93: die Kapitalertragsteuer auf einen Betrag in Cent, auf volle Cent
    abgerundet. `none`: Der Ertrag unterliegt dem Tarif, nicht dem besonderen Satz. -/
def kest (e : Ertrag) (betrag : Nat) : Option Nat :=
  match besteuerung e with
  | .besonderer p => some (betrag * p / 1000)
  | .tarif => none

/-- Was von einer Ausschüttung an eine Privatperson nach Abzug der Kapitalertragsteuer bleibt. -/
def nettoDividende (betrag : Nat) : Nat := betrag - betrag * 275 / 1000

/-- § 93 Abs 1a: Satz in Prozent für Körperschaften als Schuldner, wenn der Abzugsverpflichtete den
    Körperschaftsteuersatz einbehält: 24 % (2023), 23 % ab 2024 (der Grundsatz; der erhöhte Satz von
    24 % über 1 000 000 Euro ab 2028, `KStG.Koerperschaftsteuer.satzObere`, ist hier nicht
    übernommen). Für frühere Jahre `none`. -/
def kestKoerperschaft (jahr : Nat) : Option Nat := KStG.Koerperschaftsteuer.satz jahr

/-- § 94 Z 2: Keine Kapitalertragsteuer, wenn der Empfänger eine Körperschaft (§ 1 Abs 2 KStG) ist,
    es um Gewinnanteile aus Anteilen an einer GmbH oder AG geht und die Beteiligung mindestens ein
    Zehntel beträgt (`anteil` in Hundertstelprozent; mindestens 1 000). Der Missbrauchsvorbehalt am
    Ende der Z 2 ist nicht modelliert. -/
def ohneAbzug (empfaengerKoerperschaft : Bool) (anteil : Nat) : Bool :=
  empfaengerKoerperschaft && decide (1000 ≤ anteil)

/-- § 95 Abs 3 Z 1: Zeitpunkt des Zufließens einer beschlossenen Ausschüttung. Im Beschluss ist ein
    Auszahlungstag bestimmt (`some t`) oder nicht (`none`); dann gilt der Tag nach dem Beschluss.
    Tage als Zahlen. -/
def zufluss (beschlussTag : Nat) (auszahlungstag : Option Nat) : Nat :=
  match auszahlungstag with
  | some t => t
  | none => beschlussTag + 1

/-- § 27a Abs 5: Die Regelbesteuerungsoption lohnt, wenn die Tarifsteuer, die durch die Ausschüttung
    `d` (Cent) zu den anderen Einkünften `anderes` (Cent) hinzukommt, kleiner ist als die
    Kapitalertragsteuer von 27,5 % auf `d`. Verglichen wird in Hundertstel Cent; Absetzbeträge und
    die Anrechnung sind nicht modelliert. -/
def optionLohnt (t : Tarif.Tarif) (anderes d : Nat) : Bool :=
  decide (Tarif.steuerGenau t (anderes + d) - Tarif.steuerGenau t anderes < 100 * (d * 275 / 1000))

/-! ## Sätze -/

/-- Die Ausschüttung einer GmbH an eine Privatperson unterliegt 27,5 %. -/
theorem dividende_gmbh_27_5 : besteuerung .dividende = .besonderer 275 := rfl

/-- Geldeinlagen bei Kreditinstituten: 25 %. -/
theorem geldeinlage_25 : besteuerung .geldeinlageKreditinstitut = .besonderer 250 := rfl

/-- Von 100 000 Euro Ausschüttung bleiben 72 500 Euro. -/
theorem beispiel_ausschuettung :
    kest .dividende 10000000 = some 2750000 ∧ nettoDividende 10000000 = 7250000 := by decide

/-- Eine Mutter-Kapitalgesellschaft mit einem Zehntel bekommt ohne Abzug ausgeschüttet; mit 9,99 %
    nicht. -/
theorem mutter_ohne_abzug : ohneAbzug true 1000 = true ∧ ohneAbzug true 999 = false := by decide

/-- Eine Privatperson erhält nie ohne Abzug, gleich wie hoch ihr Anteil ist. -/
theorem privatperson_immer_abzug (anteil : Nat) : ohneAbzug false anteil = false := by
  simp [ohneAbzug]

/-- Die Kapitalertragsteuer auf eine Dividende ist nie niedriger als die auf Sparzinsen im selben
    Betrag. -/
theorem dividende_nie_niedriger_als_zinsen (b : Nat) :
    (kest .geldeinlageKreditinstitut b).get! ≤ (kest .dividende b).get! := by
  simp only [kest, besteuerung, Option.get!_some]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left b (by decide))

/-- Die Regelbesteuerungsoption: Bis zum ersten Grenzbetrag des Tarifs (13 539 Euro für 2026) ist die
    Tarifsteuer auf das gesamte Einkommen null, die Option erspart dann die ganze Kapitalertragsteuer. -/
theorem regelbesteuerung_bei_kleinem_einkommen (t : Tarif.Tarif) {anderes d : Nat}
    (h : anderes + d ≤ 100 * t.g1) (hd : 4 ≤ d) : optionLohnt t anderes d = true := by
  have h0 : Tarif.steuerGenau t (anderes + d) = 0 := Tarif.steuerfrei t h
  have h1 : Tarif.steuerGenau t anderes = 0 := Tarif.steuerfrei t (by omega)
  unfold optionLohnt
  rw [h0, h1]
  simp
  omega

/-- Gegenbeispiel: Wer sonst schon 100 000 Euro verdient, bei dem lohnt die Option für 10 000 Euro
    Dividende nicht; wer sonst nichts verdient, bei dem lohnt sie. -/
example : optionLohnt Tarif.tarif2026 10000000 1000000 = false ∧
    optionLohnt Tarif.tarif2026 0 1000000 = true := by decide

/-- Grenze der Option ohne sonstiges Einkommen (Tarif 2026): bei 68 422 Euro Dividende lohnt sie, bei
    68 423 Euro nicht. -/
theorem option_grenze_ohne_anderes_einkommen :
    optionLohnt Tarif.tarif2026 0 6842200 = true ∧ optionLohnt Tarif.tarif2026 0 6842300 = false := by
  decide

/-- Alle vier Ertragsarten und die Zuflusstage: jeder Ausgang kommt vor. -/
example : kest .privatdarlehen 100 = none ∧ kest .stilleBeteiligung 100 = none ∧
    kest .geldeinlageKreditinstitut 1000 = some 250 ∧ kest .dividende 1000 = some 275 := by decide

example : zufluss 10 (some 20) = 20 ∧ zufluss 10 none = 11 := by decide

example : kestKoerperschaft 2026 = some 23 ∧ kestKoerperschaft 2023 = some 24 := by decide

/-! ## § 27 Abs 7: Mittelstandsfinanzierungsgesellschaften -/

/-- Lesart A zu § 27 Abs 7: „bis zu einer Höhe von 15 000 Euro“ begrenzt die Ausschüttungen; davon sind 75 % frei. -/
def mifiFreiAusschuettungGedeckeltCent (ausschuettungCent : Nat) : Nat := min ausschuettungCent 1500000 * 75 / 100

/-- Lesart B zu § 27 Abs 7 (so EStR 2000 Rz 6220): Die 15 000 Euro begrenzen den steuerfreien Betrag. -/
def mifiFreiBetragGedeckeltCent (ausschuettungCent : Nat) : Nat := min (ausschuettungCent * 75 / 100) 1500000

/-- Die Lesarten weichen genau dann ab, wenn 75 % der Ausschüttungen über 11 250 Euro liegen. -/
theorem mifi_lesarten_weichen_ab_gdw (a : Nat) :
    mifiFreiAusschuettungGedeckeltCent a ≠ mifiFreiBetragGedeckeltCent a ↔ 1125000 < a * 75 / 100 := by
  unfold mifiFreiAusschuettungGedeckeltCent mifiFreiBetragGedeckeltCent
  omega

/-- 15 000 Euro Ausschüttung: beide 11 250 Euro. 25 000 Euro: 11 250 oder 15 000 Euro. -/
theorem mifi_fall :
    mifiFreiAusschuettungGedeckeltCent 1500000 = 1125000 ∧ mifiFreiBetragGedeckeltCent 1500000 = 1125000 ∧
    mifiFreiAusschuettungGedeckeltCent 2500000 = 1125000 ∧ mifiFreiBetragGedeckeltCent 2500000 = 1500000 := by
  decide

end AustrianLawLean.EStG.Kapitalertraege
