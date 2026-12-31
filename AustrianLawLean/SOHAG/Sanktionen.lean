import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreich: Kürzung und Einstellung der Sozialhilfe (§ 19 und § 7 Abs 4a Oö. SOHAG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Oö. Sozialhilfe-Ausführungsgesetz (Oö.
SOHAG, Gesetzesnummer `20001049`) § 19 (`LOO40026612`) und § 7 Abs 4a (`LOO40026608`), beide in Kraft seit
1. Februar 2026 (LGBl. Nr. 98/2025). Frühere Fassungen des § 19: `LOO40020521` (1. 1. 2020 bis 31. 12. 2022)
und `LOO40023702` (1. 1. 2023 bis 31. 1. 2026), beide mit den Stufen 10 %, 20 % und 50 %.

Zitate:
* **§ 19 Abs 1 Oö. SOHAG** (Eingang): „sofern keine Bereitschaft zum dauernden Einsatz der Arbeitskraft“
* **§ 19 Abs 3 Z 1 Oö. SOHAG:** „bei einer bezugsberechtigten Person, deren Leistungen nach Abs. 1 bereits für
  die Dauer von drei Monaten um 50 % des jeweils anzuwendenden Richtsatzes nach Abs. 6 gekürzt wurden oder“
* **§ 19 Abs 3a Oö. SOHAG:** „Abweichend von Abs. 3 tritt in Fällen des Abs. 2 Z 3 an die Stelle der Einstellung
  die Kürzung des jeweils anzuwendenden Richtsatzes um 50 %. Abs. 4 ist nicht anzuwenden.“
* **§ 19 Abs 3b Oö. SOHAG:** „Leistungen der Sozialhilfe, die nach Abs. 3 gänzlich eingestellt wurden, dürfen
  frühestens nach Ablauf von sechs Monaten ab dem Zeitpunkt der Einstellung erneut gewährt werden, sofern die
  hilfesuchende Person nicht nachweisen kann, dass die Umstände, die zur Einstellung geführt haben, beseitigt
  wurden oder zum Zeitpunkt der Antragstellung nachgewiesen werden kann, dass § 12 Abs. 3 zur Anwendung
  kommt.“
* **§ 19 Abs 5 Oö. SOHAG:** „Die Kürzung erfolgt für die Dauer der Pflichtverletzung, mindestens jedoch für drei
  Monate.“
* **§ 19 Abs 6 Satz 3 Oö. SOHAG:** „Bei Vorliegen von mehreren der im Abs. 1 und 5 angeführten
  Pflichtverletzungen sind die Kürzungsanteile zusammenzuzählen.“
* **§ 7 Abs 4a Satz 1 Oö. SOHAG:** „Gelingt einer hilfesuchenden Person die Glaubhaftmachung bzw. der Nachweis
  im Sinn des § 21 Abs. 4a bei der Antragstellung nicht, so reduzieren sich so lange, bis der Person die
  Glaubhaftmachung bzw. der Nachweis gelingt, die nach Abs. 2 bis 4 zustehenden Richtsätze und Zuschläge um
  50 %.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Übergangsbestimmung des LGBl. Nr. 98/2025 (Artikel III, kundgemacht am 18. Dezember 2025) steht nicht im
konsolidierten Gesetzestext. Artikel III Abs 2: Sofern vor Inkrafttreten zuerkannte Leistungen bereits nach
§ 19 Abs 1 gekürzt wurden, ist § 19 Abs 1 für die Dauer der zuerkannten Leistung in der bisher geltenden
Fassung anzuwenden.

## Geltungsbeginn

Das Gesetz gilt seit 1. Januar 2020 (§ 45 Abs 1), die Novelle mit den neuen Stufen seit 1. Februar 2026. Die
Funktionen nehmen den Tag des Bescheids und den Tag der Pflichtverletzung als Eingabe.

## Rechtsprechung

Abgefragt am 30. 12. 2026 (`ris.py judikatur "SHG AusführungsG OÖ 2020 §19" --gericht Vwgh`): ein Treffer
(VwGH Ra 2025/10/0185, keine Bindung an AlVG-Bescheide, siehe `SOHAG/Arbeitskraft.lean`). Keine
Rechtsprechung zur Höhe oder Dauer der Kürzung gefunden.

## Befunde

* **Neue Stufen (`neu_strenger_je_stufe`):** Seit Februar 2026 kürzt die erste Stufe um 30 % für einen Monat (vorher
  10 %), die zweite um 50 % für drei Monate (vorher 20 %); eine dritte Stufe gibt es nicht mehr. Nach der
  dreimonatigen Kürzung um 50 % folgt bei einer weiteren Verletzung (Annahme 2) die Einstellung, nach dreimonatiger
  Halbierung nach § 7 Abs 4a ohne weiteres, im Fall der
  Ausbildungspflicht (Abs 3a) statt dessen eine Kürzung um 50 %.
* **Wer schon gekürzt war, bleibt in der alten Tabelle (`alte_kuerzung_behaelt_alte_saetze`):** Für die Dauer der
  zuerkannten Leistung gelten nach Artikel III Abs 2 die alten Sätze.
* **Zwischenfälle sind offen (`alte_tat_neuer_bescheid_offen`):** Für eine Pflichtverletzung vor Februar 2026, über
  die erst danach entschieden wird und bei der noch nicht gekürzt war, sagt das Gesetz nichts Eindeutiges:
  § 26 Abs 4 stellt auf die Sach- und Rechtslage beim Bescheid ab, Artikel III regelt nur schon gekürzte
  Leistungen.
* **Mehrere Verletzungen werden addiert (`summe_drei_erste`):** Drei gleichzeitige, verschiedene Verletzungen der ersten
  Stufe ergeben seit Februar 2026 eine Kürzung um 90 %.

**Reichweite:** Die Summe und die Staffel gelten für die zuerkannte Leistung.

**Annahmen:** (1) Die Stufe ist die wievielte Kürzung, eine Eingabe; wann eine Verletzung eine neue Stufe
auslöst, sagt das Gesetz nicht. (2) Die Einstellung nach Abs 3 Z 1 setzt im Modell eine weitere Pflichtverletzung
nach der dreimonatigen Kürzung voraus (Eingabe `weitereVerletzung`, Voreinstellung offen): Der Wortlaut nennt
sie nicht, die frühere Fassung verlangte sie („weiterhin“). (3) Eine Summe über 100 % ist `none`.
(4) Prozentbeträge in Cent sind nur dort ein Betrag, wo sie aufgehen; eine Rundung sagt das Gesetz nicht.

## Nicht modelliert

* Die Kürzung oder Nichtgewährung im Einzelfall über Abs 1 hinaus (Abs 4), die Aufzählung der fehlenden Bereitschaft (Abs 2 Z 1 und 2),
  Ermahnung vor der Kürzung in der Fassung 2020 bis 2022, die Sachleistungen nach Abs 7 Satz 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 und § 7 Abs 4a Oö. SOHAG (Kürzung und Einstellung, Übergang 2026) | `alte_kuerzung_behaelt_alte_saetze`, `summe_drei_erste`

namespace AustrianLawLean.SOHAG.Sanktionen

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- § 45 Abs 1: Beginn des Gesetzes. -/
def geltungsbeginn : Datum := ⟨2020, 1, 1⟩

/-- Artikel III Abs 1 LGBl. Nr. 98/2025. -/
def novelle2026 : Datum := ⟨2026, 2, 1⟩

/-- Eine Kürzungsstufe: Ausmaß in Prozent der Berechnungsgrundlage und Dauer in Monaten. -/
structure Kuerzung where
  prozent : Nat
  monate : Nat
  deriving DecidableEq, Repr

/-- § 19 Abs 1 in der Fassung bis 31. Januar 2026: 10 % für einen, 20 % und 50 % für je drei Monate. -/
def tabelleAlt : Nat → Option Kuerzung
  | 1 => some ⟨10, 1⟩
  | 2 => some ⟨20, 3⟩
  | 3 => some ⟨50, 3⟩
  | _ => none

/-- § 19 Abs 1 seit 1. Februar 2026: 30 % für einen Monat, 50 % für drei Monate. @key p19/abs1 -/
def tabelleNeu : Nat → Option Kuerzung
  | 1 => some ⟨30, 1⟩
  | 2 => some ⟨50, 3⟩
  | _ => none

/-- Welche Tabelle gilt. -/
inductive Recht where
  | alt
  | neu
  /-- Die Verletzung liegt vor der Novelle, der Bescheid danach, ohne frühere Kürzung. -/
  | offen
  /-- Vor dem 1. Januar 2020 galt das Gesetz nicht. -/
  | nichtInKraft
  deriving DecidableEq, Repr

/-- Art III Abs 2 LGBl. Nr. 98/2025 und § 26 Abs 4: `altGekuerzt` heißt, die laufende Leistung wurde schon vor
    dem 1. Februar 2026 nach § 19 Abs 1 gekürzt und der Bescheid betrifft die Dauer dieser Leistung. -/
def recht (verletzung bescheid : Datum) (altGekuerzt : Bool) : Recht :=
  if Datum.lt verletzung geltungsbeginn then .nichtInKraft
  else if altGekuerzt then .alt
  else if Datum.lt bescheid novelle2026 then .alt
  else if Datum.lt verletzung novelle2026 then .offen
  else .neu

/-- Die Kürzung der Stufe `stufe`: `none` heißt, das Modell kennt keinen sicheren Wert. 2020 bis 2022 ging bei
    Verletzungen nach Abs 1 Z 1 eine einmalige Ermahnung voraus (§ 19 Abs 2 alt); die Stufe zählt erst danach.
    @nicht-modelliert p19/abs2: Beispiele fehlender Bereitschaft; der Fall der Z 3 ist in `folge` eine Eingabe.
    @nicht-modelliert p19/abs4: weitere Kürzung im Einzelfall, Ermessen ohne Grenze. -/
def kuerzung (stufe : Nat) (verletzung bescheid : Datum) (altGekuerzt : Bool) : Option Kuerzung :=
  match recht verletzung bescheid altGekuerzt with
  | .alt => tabelleAlt stufe
  | .neu => tabelleNeu stufe
  | _ => none

/-- § 19 Abs 6 Satz 3: Summe der Kürzungsanteile mehrerer Verletzungen nach Abs 1 und 5 in Prozent. Über
    100 % ist das Ergebnis `none`. @key p19/abs6/satz3 -/
def summe (anteile : List Nat) : Option Nat :=
  let s := anteile.foldl (· + ·) 0
  if s ≤ 100 then some s else none

/-- § 19 Abs 5: Kürzung um 25 % bei schuldhafter Verletzung der Pflichten nach § 16c Abs 1 Integrationsgesetz. -/
def integrationProzent : Nat := 25

/-- § 19 Abs 5 Satz 2: Dauer in Monaten: die Dauer der Pflichtverletzung, mindestens drei.
    @key p19/abs5/satz2 -/
def integrationMonate (dauerVerletzung : Nat) : Nat := max 3 dauerVerletzung

/-- Ergebnis des § 19 Abs 5. -/
inductive Integrationsfolge where
  | kuerzt (k : Kuerzung)
  | keineNachAbs5
  deriving DecidableEq, Repr

/-- § 19 Abs 5: Bei schuldhafter Verletzung der Pflichten nach § 16c Abs 1 Integrationsgesetz wird, unabhängig von einer
    Kürzung nach Abs 1, um 25 % für die Dauer der Verletzung, mindestens drei Monate, gekürzt. `none`: die Schuld ist
    nicht geklärt. @key p19/abs5/satz1 -/
def integrationKuerzung (schuldhaftVerletzt : Wertung) (dauerVerletzung : Nat) : Option Integrationsfolge :=
  match schuldhaftVerletzt with
  | .ja => some (.kuerzt ⟨integrationProzent, integrationMonate dauerVerletzung⟩)
  | .nein => some .keineNachAbs5
  | .offen => none

/-- § 19 Abs 6 Satz 1: Berechnungsgrundlage für die Kürzung nach Abs 1 bis 5 sind die der Person grundsätzlich
    zustehenden Richtsätze und Zuschläge nach § 7 Abs 2 bis 4 (in Cent). @key p19/abs6/satz1 -/
def berechnungsgrundlage (richtsaetzeCent zuschlaegeCent : Nat) : Nat := richtsaetzeCent + zuschlaegeCent

/-- § 19 Abs 6 Satz 2: Die Kürzung ist vorrangig auf die Geldleistung anzurechnen. Ergebnis: Teil, der von der
    Geldleistung abgeht, und Rest. @key p19/abs6/satz2 -/
def anrechnung (kuerzungCent geldCent : Nat) : Nat × Nat :=
  (min kuerzungCent geldCent, kuerzungCent - geldCent)

/-- § 19 Abs 7 Satz 1, sinngemäß auch für die Halbierung nach § 7 Abs 4a (dort Satz 2): Die Deckung des Wohnbedarfs
    unterhaltsberechtigter Angehöriger im Haushalt darf durch Sanktionen nicht gefährdet werden. `ja`: die Sanktion
    steht dem nicht entgegen. `gefaehrdet`: die Sanktion würde den Wohnbedarf gefährden (Einzelfall).
    @key p19/abs7/satz1 @key p7/abs4a/satz2
    @nicht-modelliert p19/abs7/satz2: „soll vorzugsweise“ Sachleistungen, Ordnungsvorschrift. -/
def sanktionWahrtWohnbedarf (unterhaltsberechtigteImHaushalt : Bool) (gefaehrdet : Wertung) : Wertung :=
  if unterhaltsberechtigteImHaushalt then nicht gefaehrdet else .ja

/-- Betrag der Kürzung in Cent, nur wenn er auf den Cent aufgeht. -/
def betrag (grundlageCent prozent : Nat) : Option Nat :=
  if grundlageCent * prozent % 100 = 0 then some (grundlageCent * prozent / 100) else none

/-- Was nach einer Pflichtverletzung bei bereits dreimonatiger Kürzung um 50 % geschieht. -/
inductive Folge where
  /-- § 19 Abs 3: Die Leistung ist gänzlich einzustellen. -/
  | einstellung
  /-- § 19 Abs 3a: Statt der Einstellung 50 % Kürzung (Ausbildungspflicht). -/
  | kuerzungUmHalbe
  /-- Keine Einstellung nach Abs 3. -/
  | keine
  /-- Das Gesetz sagt es nicht eindeutig. -/
  | offen
  deriving DecidableEq, Repr

/-- § 19 Abs 3 und 3a (Fassung ab 1. Februar 2026): `dreiMonateGekuerzt` heißt, die Leistung wurde nach Abs 1
    bereits für drei Monate um 50 % gekürzt (Abs 3 Z 1); `dreiMonateNachAbs4a`, der Anspruch wurde nach § 7
    Abs 4a bereits für drei Monate nur zu 50 % gewährt (Z 2). Nach Z 2 ist nach dem Wortlaut ohne weiteres
    einzustellen. Für Z 1 setzt das Modell eine weitere Pflichtverletzung voraus (**Lesart**, Annahme 2: die
    frühere Fassung sagte „weiterhin“, die geltende nicht). `ausbildungspflichtFall` ist der Fall des Abs 2 Z 3.
    Vor der Novelle `offen`.
    @key p19/abs3 @key p19/abs3a -/
def folge (tag : Datum) (dreiMonateGekuerzt dreiMonateNachAbs4a ausbildungspflichtFall : Bool)
    (weitereVerletzung : Wertung := .offen) : Folge :=
  if Datum.lt tag novelle2026 then .offen
  else if dreiMonateNachAbs4a && !ausbildungspflichtFall then .einstellung
  else if dreiMonateNachAbs4a && !dreiMonateGekuerzt then .offen
  else if !dreiMonateGekuerzt then .keine
  else match weitereVerletzung with
    | .ja => if ausbildungspflichtFall then .kuerzungUmHalbe else .einstellung
    | .nein => .offen
    | .offen => .offen

/-- § 19 Abs 3b (seit 1. Februar 2026): Wiedergewährung nach einer Einstellung. Gesperrt ist das Gewähren, nicht
    der Antrag: `gewaehrung` ist der Tag, ab dem die Leistung erneut gewährt werden soll. `ja`, wenn diese Vorschrift
    nicht entgegensteht (nicht: dass ein Anspruch besteht). Sechs Monate ab Einstellung, früher bei nachgewiesener
    Beseitigung der Umstände oder (nachgewiesen beim Antrag) bei § 12 Abs 3. Am Tag sechs Monate nach der
    Einstellung `offen`. Vor der Novelle gab es die Sperre nicht; eine Einstellung davor mit Gewährung danach ist
    `offen`. @key p19/abs3b -/
def wiedergewaehrungNichtGesperrt (einstellung gewaehrung : Datum)
    (umstaendeBeseitigt ausnahmeArbeitskraft : Wertung := .offen) : Wertung :=
  let ende := Datum.plusMonate einstellung 6
  if Datum.lt gewaehrung novelle2026 then .ja
  else oder (oder umstaendeBeseitigt ausnahmeArbeitskraft)
    (if Datum.lt einstellung novelle2026 then .offen
     else if Datum.lt ende gewaehrung then .ja else if gewaehrung = ende then .offen else .nein)

/-- § 7 Abs 4a: Halbierung von Richtsätzen und Zuschlägen, solange bei einem Antrag die Bereitschaft nach § 21
    Abs 4a (oder ein Fall des § 12 Abs 3) nicht glaubhaft gemacht oder nachgewiesen ist. `antrag` ist der Tag der
    Antragstellung, `tag` der Bezugstag; in Cent, nur wenn die Hälfte aufgeht. Bezug vor der Novelle: keine Kürzung
    dieser Art. Antrag vor, Bezug nach der Novelle ohne Nachweis: `none`. @key p7/abs4a/satz1
    @nicht-modelliert p7/abs4a/satz3-4: Anmerkung des RIS zur Novelle (LGBl. Nr. 98/2025), kein Norminhalt.
    @nicht-modelliert p7/abs1: Form und Zahl der Leistungen (zwölfmal im Jahr), keine Rechenfolge hier.
    @nicht-modelliert p7/abs2: Richtsätze, gerechnet in `SOHAG/Richtsaetze.lean`.
    @nicht-modelliert p7/abs3: Alleinerzieherbonus, gerechnet in `SOHAG/Richtsaetze.lean`.
    @nicht-modelliert p7/abs4: Behindertenzuschlag, gerechnet in `SOHAG/Richtsaetze.lean`.
    @nicht-modelliert p7/abs5: Haushaltsgemeinschaft und die beiden ältesten Personen.
    @nicht-modelliert p7/abs6: Begriff der Haushaltsgemeinschaft.
    @nicht-modelliert p7/abs7: stationäre Einrichtungen.
    @nicht-modelliert p7/abs8: Begriff der Alleinerziehenden, in `SOHAG/Richtsaetze.lean` eine Eingabe.
    @nicht-modelliert p7/abs9: Wohnaufwand, Satz 1 in `SOHAG/Richtsaetze.lean` (`ohneWohnaufwand`), Rest offen.
    @nicht-modelliert p7/abs10: gleichmäßige Aufteilung der Summe auf die Minderjährigen, ändert die Summe nicht. -/
def richtsatzNachAbs4a (antrag tag : Datum) (richtsatzCent : Nat) (glaubhaft : Bool) : Option Nat :=
  if Datum.lt tag novelle2026 || glaubhaft then some richtsatzCent
  else if Datum.lt antrag novelle2026 then none
  else betrag richtsatzCent 50

/-- **Satz (strenger):** In jeder Stufe, die es in beiden Fassungen gibt, kürzt die neue Fassung mehr. -/
theorem neu_strenger_je_stufe (s : Nat) (a n : Kuerzung) (ha : tabelleAlt s = some a) (hn : tabelleNeu s = some n) :
    a.prozent < n.prozent := by
  match s, ha, hn with
  | 1, ha, hn => cases ha; cases hn; decide
  | 2, ha, hn => cases ha; cases hn; decide
  | 3, _, hn => cases hn

/-- **Satz (Art III Abs 2):** Wer schon vor der Novelle gekürzt war, wird nach den alten Sätzen gekürzt, gleich wann innerhalb der schon zuerkannten Leistung
    die neue Verletzung liegt und der Bescheid ergeht (innerhalb der zuerkannten Leistung, `altGekuerzt`). -/
theorem alte_kuerzung_behaelt_alte_saetze (s : Nat) (verletzung bescheid : Datum)
    (h : Datum.lt verletzung geltungsbeginn = false) : kuerzung s verletzung bescheid true = tabelleAlt s := by
  simp [kuerzung, recht, h]

/-- **Satz:** Ein Bescheid vor der Novelle folgt der alten Tabelle. -/
theorem bescheid_vor_novelle (s : Nat) (verletzung bescheid : Datum) (h : Datum.lt verletzung geltungsbeginn = false)
    (hb : Datum.lt bescheid novelle2026 = true) (alt : Bool) : kuerzung s verletzung bescheid alt = tabelleAlt s := by
  cases alt <;> simp [kuerzung, recht, h, hb]

/-- **Satz:** Die Verletzung vor der Novelle und der Bescheid danach ergeben ohne frühere Kürzung keinen Wert. -/
theorem alte_tat_neuer_bescheid_offen (s : Nat) (verletzung bescheid : Datum)
    (h : Datum.lt verletzung geltungsbeginn = false) (hv : Datum.lt verletzung novelle2026 = true)
    (hb : Datum.lt bescheid novelle2026 = false) : kuerzung s verletzung bescheid false = none := by
  simp [kuerzung, recht, h, hv, hb]

/-- **Satz:** Drei Verletzungen der ersten Stufe ergeben seit der Novelle 90 %; drei der zweiten Stufe übersteigen 100 %. -/
theorem summe_drei_erste : summe [30, 30, 30] = some 90 ∧ summe [50, 50, 50] = none ∧ summe [30, integrationProzent] = some 55 := by
  decide

/-- Beispiele zu `recht` an den Grenztagen. -/
example : recht ⟨2026, 2, 1⟩ ⟨2026, 2, 1⟩ false = .neu ∧ recht ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ false = .alt ∧
    recht ⟨2026, 1, 31⟩ ⟨2026, 2, 1⟩ false = .offen ∧ recht ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ true = .alt ∧
    recht ⟨2020, 1, 1⟩ ⟨2020, 1, 1⟩ false = .alt ∧ recht ⟨2019, 12, 31⟩ ⟨2026, 3, 1⟩ false = .nichtInKraft := by
  decide +kernel

/-- Beispiele zu Kürzung und Beträgen. -/
example : kuerzung 1 ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ false = some ⟨30, 1⟩ ∧
    kuerzung 2 ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ false = some ⟨50, 3⟩ ∧
    kuerzung 3 ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ false = none ∧
    kuerzung 1 ⟨2025, 3, 1⟩ ⟨2025, 4, 1⟩ false = some ⟨10, 1⟩ ∧
    betrag 100000 30 = some 30000 ∧ betrag 100001 30 = none ∧ integrationMonate 1 = 3 ∧ integrationMonate 5 = 5 := by
  decide +kernel

/-- Beispiele zu Einstellung und Wiedergewährung: Einstellung am 1. März 2026, Sperre bis zum 1. September 2026. -/
example : folge ⟨2026, 7, 1⟩ true false false .ja = .einstellung ∧ folge ⟨2026, 7, 1⟩ true false true .ja = .kuerzungUmHalbe ∧
    folge ⟨2026, 7, 1⟩ true false true .nein = .offen ∧ folge ⟨2026, 7, 1⟩ false false false .ja = .keine ∧
    folge ⟨2026, 7, 1⟩ true false false = .offen ∧ folge ⟨2026, 1, 31⟩ true false false .ja = .offen ∧
    folge ⟨2026, 7, 1⟩ false true false = .einstellung ∧ folge ⟨2026, 7, 1⟩ false true true .ja = .offen ∧
    wiedergewaehrungNichtGesperrt ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ .nein .nein = .nein ∧
    wiedergewaehrungNichtGesperrt ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ .nein .nein = .offen ∧
    wiedergewaehrungNichtGesperrt ⟨2026, 3, 1⟩ ⟨2026, 9, 2⟩ .nein .nein = .ja ∧
    wiedergewaehrungNichtGesperrt ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ .ja .nein = .ja ∧
    wiedergewaehrungNichtGesperrt ⟨2025, 3, 1⟩ ⟨2025, 5, 1⟩ .nein .nein = .ja ∧
    wiedergewaehrungNichtGesperrt ⟨2025, 12, 1⟩ ⟨2026, 3, 1⟩ .nein .nein = .offen := by decide +kernel

/-- Beispiele zu § 19 Abs 5 bis 7. -/
example : integrationKuerzung .ja 1 = some (.kuerzt ⟨25, 3⟩) ∧ integrationKuerzung .nein 1 = some .keineNachAbs5 ∧
    integrationKuerzung .offen 1 = none ∧ berechnungsgrundlage 100000 12000 = 112000 ∧
    anrechnung 30000 100000 = (30000, 0) ∧ anrechnung 30000 20000 = (20000, 10000) ∧
    sanktionWahrtWohnbedarf true .ja = .nein ∧ sanktionWahrtWohnbedarf true .nein = .ja ∧
    sanktionWahrtWohnbedarf true .offen = .offen ∧ sanktionWahrtWohnbedarf false .ja = .ja := by decide

/-- Beispiele zu § 7 Abs 4a. -/
example : richtsatzNachAbs4a ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ 100000 false = some 50000 ∧
    richtsatzNachAbs4a ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ 100000 true = some 100000 ∧
    richtsatzNachAbs4a ⟨2026, 1, 1⟩ ⟨2026, 1, 31⟩ 100000 false = some 100000 ∧
    richtsatzNachAbs4a ⟨2026, 1, 31⟩ ⟨2026, 3, 1⟩ 100000 false = none ∧
    richtsatzNachAbs4a ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ 100001 false = none := by decide +kernel

end AustrianLawLean.SOHAG.Sanktionen
