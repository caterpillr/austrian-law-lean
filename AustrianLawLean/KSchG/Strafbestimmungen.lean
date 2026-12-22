import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Strafbestimmungen und Unterlassungsexekution (§§ 32, 32a KSchG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`): § 32 (`NOR40245467`), § 32a (`NOR40245469`).
Verweise: §§ 5a, 7a, 11, 12, 25a bis 25c, 26d KSchG (modelliert in `KSchG.Informationspflichten`, `KSchG.Verzug`, `KSchG.Sicherungsverbote`, `KSchG.Interzession`, `KSchG.Werkleistungen`);
§ 6 KSchG und § 879 Abs 3 ABGB (Klauselkontrolle, `KSchG.Klauseln`); §§ 355 ff und § 359 Abs 1 EO (Unterlassungsexekution; modelliert in `EO.Unterlassung355`, der Höchstbetrag in `EO.Unterlassung355.hoechstbetrag359`); Verordnung (EU) 2017/2394.

Zitate:
* **§ 32 KSchG:**
  * § 32 Abs 1 Satz 1: „Sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, begeht ein Unternehmer oder der für ihn handelnde Vertreter eine Verwaltungsübertretung und ist mit einer Geldstrafe bis 1 450 Euro zu bestrafen, der“
  * § 32 Abs 1 Z 1 Satz 1: „es unterläßt,“
  * § 32 Abs 1 Z 1 lit a: „die Informationspflicht nach § 5a vollständig und mit zutreffenden Angaben zu erfüllen,“
  * § 32 Abs 1 Z 1 lit b: „die Ware im Sinn des § 7a rechtzeitig bereitzustellen oder abzuliefern,“
  * § 32 Abs 1 Z 1 lit c: „die in § 26d Abs. 1 vorgesehene Urkunde mit den in § 26d Abs. 2 vorgeschriebenen Angaben zu errichten oder“
  * § 32 Abs 1 Z 1 lit d: „Kreditnehmer oder Interzedenten den §§ 25a bis 25c entsprechend zu belehren oder zu informieren,“
  * § 32 Abs 1 Z 2: „dem § 26d Abs. 3 zuwiderhandelt,“
  * § 32 Abs 1 Z 3: „dem § 11 Abs. 1 zuwiderhandelt,“
  * § 32 Abs 1 Z 4: „dem § 12 Abs. 1 zuwiderhandelt,“
  * § 32 Abs 1 Z 5: „einem Verbraucher ohne dessen Veranlassung Waren übersendet oder Dienstleistungen erbringt und damit eine Zahlungsaufforderung verbindet,“
  * § 32 Abs 1 Z 6 Satz 1: „in die dem Verbraucher gemäß § 3 Abs. 1 auszufolgende Urkunde unrichtige Angaben aufnimmt.“
  * § 32 Abs 2: „Macht im Fall des Abs. 1 Z 3 ein Dritter gegen den Verbraucher oder dessen Bürgen die Wechselschuld wechselmäßig oder im Fall des Abs. 1 Z 4 der Unternehmer oder ein Dritter die abgetretene Lohn- oder Gehaltsforderung gegen den Dienstgeber geltend, so kann die Obergrenze der Geldstrafe bis zum Betrag der Wechselsumme beziehungsweise dem Betrag, dessen Zahlung vom Dienstgeber verlangt worden ist, jedenfalls aber bis zum Doppelten überschritten werden.“
  * § 32 Abs 3: „Die Verjährungsfrist beginnt in den Fällen des Abs. 1 Z 3 und 4 – je nachdem, welcher Zeitpunkt früher liegt – mit der wechselmäßigen Geltendmachung oder mit der Rückstellung oder Vernichtung des Wechsels beziehungsweise mit der Geltendmachung der abgetretenen Lohn- oder Gehaltsforderung gegenüber dem Dienstgeber oder mit dem Zeitpunkt zu laufen, an dem die Abtretung rückgängig gemacht wird.“
  * § 32 Abs 4 Satz 1: „In den Fällen des Abs. 1 Z 1 lit. a und b sind bei der Strafbemessung insbesondere zu berücksichtigen:“
  * § 32 Abs 4 Z 1: „die Art, die Schwere, der Umfang und die Dauer des Verstoßes,“
  * § 32 Abs 4 Z 2: „Maßnahmen des Unternehmers zur Minderung oder Beseitigung des Schadens, der Verbrauchern entstanden ist,“
  * § 32 Abs 4 Z 3: „frühere Verstöße des Unternehmers,“
  * § 32 Abs 4 Z 4: „vom Unternehmer aufgrund des Verstoßes erlangte finanzielle Vorteile oder vermiedene Verluste, wenn dazu die entsprechenden Daten verfügbar sind,“
  * § 32 Abs 4 Z 5: „Sanktionen, die gegen den Unternehmer für denselben Verstoß in grenzüberschreitenden Fällen in anderen Mitgliedstaaten verhängt wurden, sofern Informationen über solche Sanktionen im Rahmen des aufgrund der Verordnung (EU) 2017/2394 über die Zusammenarbeit zwischen den für die Durchsetzung der Verbraucherschutzgesetze zuständigen nationalen Behörden und zur Aufhebung der Verordnung (EG) Nr. 2006/2004, ABl. Nr. L 345 vom 27.12.2017 S. 1, errichteten Mechanismus verfügbar sind.“
  * § 32 Abs 5 Satz 1: „In den Fällen des Abs. 1 Z 1 lit. a und b können Geldstrafen bis zu einer Höhe von 4 % des Jahresumsatzes des Unternehmers verhängt werden, wenn das Verwaltungsstrafverfahren im Rahmen der Verhängung von Sanktionen nach Artikel 21 der Verordnung (EU) 2017/2394 geführt wird.“
  * § 32 Abs 5 Satz 2: „Maßgeblich ist der Jahresumsatz in den von dem Verstoß betroffenen Mitgliedstaaten.“
  * § 32 Abs 5 Satz 3: „Sofern keine Informationen über den Jahresumsatz des Unternehmers verfügbar sind, können Geldstrafen bis zu zwei Millionen Euro verhängt werden.“
* **§ 32a KSchG:**
  * § 32a Abs 1 Satz 1: „Wird Unterlassungsexekution (§§ 355 ff. EO) geführt, weil ein Unternehmer eine Vertragsbestimmung weiter verwendet, die gegen § 6 dieses Bundesgesetzes oder gegen § 879 Abs. 3 ABGB verstößt, so sind bei der Bemessung der Geldstrafe insbesondere zu berücksichtigen:“
  * § 32a Abs 1 Z 1: „die Art, die Schwere, der Umfang und die Dauer des Verstoßes,“
  * § 32a Abs 1 Z 2: „Maßnahmen des Unternehmers zur Minderung oder Beseitigung des Schadens, der Verbrauchern entstanden ist,“
  * § 32a Abs 1 Z 3: „frühere Verstöße des Unternehmers,“
  * § 32a Abs 1 Z 4: „vom Unternehmer aufgrund des Verstoßes erlangte finanzielle Vorteile oder vermiedene Verluste, wenn dazu die entsprechenden Daten verfügbar sind,“
  * § 32a Abs 1 Z 5: „Sanktionen, die gegen den Unternehmer für denselben Verstoß in grenzüberschreitenden Fällen in anderen Mitgliedstaaten verhängt wurden, sofern Informationen über solche Sanktionen im Rahmen des aufgrund der Verordnung (EU) 2017/2394 über die Zusammenarbeit zwischen den für die Durchsetzung der Verbraucherschutzgesetze zuständigen nationalen Behörden und zur Aufhebung der Verordnung (EG) Nr. 2006/2004, ABl. Nr. L 345 vom 27.12.2017 S. 1, errichteten Mechanismus verfügbar sind.“
  * § 32a Abs 2 Satz 1: „In den in Abs. 1 genannten Fällen können die Geldstrafen abweichend von § 359 Abs. 1 EO bis zu 4 % des Jahresumsatzes des Unternehmers erreichen, wenn die Unterlassungsexekution im Rahmen der Verhängung von Sanktionen nach Artikel 21 der Verordnung (EU) 2017/2394 geführt wird.“
  * § 32a Abs 2 Satz 2: „Maßgeblich ist der Jahresumsatz in den von dem Verstoß betroffenen Mitgliedstaaten.“
  * § 32a Abs 2 Satz 3: „Sofern keine Informationen über den Jahresumsatz des Unternehmers verfügbar sind, können die Geldstrafen bis zu zwei Millionen Euro erreichen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modul bildet die Verwaltungsübertretung des § 32 mit ihrem Strafrahmen (Grenze, Erhöhung bei Wechsel und Lohnabtretung, umsatzbezogene Grenze bei grenzüberschreitenden Verstößen), den Verjährungsbeginn und die Bemessungsfaktoren
ab; § 32a überträgt die Faktoren und die Umsatzgrenze auf die Geldstrafen der Unterlassungsexekution. Ob die Tat eines Tatbestands verwirklicht ist, ist Eingabe (Wertung): der Inhalt der verwiesenen Pflichten steht in den genannten Modulen.

## Rechtsprechung

Abfragen am 15. 12. 2026 (`tools/paket_vorbereiten.py`, RIS Justiz): § 32 und § 32a: je 0 Treffer. 0 Treffer heißt nur, dass das RIS unter „KSchG §32“ und „KSchG §32a“ nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft.
VwGH und VfGH: nicht abgefragt (die Verwaltungsstrafen sind Sache der Verwaltungsgerichte; Rechtsprechung dazu wäre dort zu suchen). Rechtssätze zu § 32 und § 32a: keine gelesen, keine gestrichen.

## Spannungen

Keine Rechtsprechung gelesen, daher keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt.

**Wortlautfragen** (nicht als Spannung geführt):
* § 32 Abs 2 erlaubt, die Obergrenze „bis zum Betrag der Wechselsumme beziehungsweise dem Betrag, dessen Zahlung vom Dienstgeber verlangt worden ist, jedenfalls aber bis zum Doppelten“ zu überschreiten. Der Wortlaut lässt zwei Lesarten:
  (I) Die neue Obergrenze ist der Betrag, mindestens aber das Doppelte der Grundgrenze; (II) die Überschreitung darf bis zum Betrag gehen, die neue Grenze also Grundgrenze plus Betrag, mindestens aber das Doppelte der Grundgrenze. Das Modell führt beide
  (`LesartAbs2`, `obergrenzeAbs2Cent`) und beweist, dass sie bei großen Beträgen verschieden ausgehen (`lesarten_weichen_ab`) und beide mindestens das Doppelte ergeben (`beide_mindestens_doppelt`).
  Dass „das Doppelte“ sich auf die Grundgrenze und nicht auf den Betrag bezieht, ist Annahme 2.
* § 32 Abs 5 und § 32a Abs 2 sprechen von Geldstrafen „bis zu 4 %“ des Jahresumsatzes. Bei kleinem Jahresumsatz liegt dieser Wert unter der Grundgrenze von 1 450 Euro (`kleiner_umsatz_unter_grundgrenze`). Der Wortlaut sagt nicht, ob die Grundgrenze dann weiter gilt
  oder ob die Umsatzgrenze sie ersetzt (Satz 1 führt mit „können … verhängt werden“ eine Möglichkeit ein, sagt aber nicht, dass sie die allgemeine Grenze des Abs 1 verdrängt und senkt; bei § 32a Abs 2 „abweichend von § 359 Abs. 1 EO … erreichen“ ebenso).
  Das Modell nimmt die Lesart „zusätzliche Möglichkeit“: Die Obergrenze ist das **Maximum** von Grundgrenze und Umsatzgrenze (`hoechststrafeCent`, `obergrenze32aCent`; `kleiner_umsatz_hoechststrafe_grundgrenze`, `hoechststrafe_ge_beide`). Die andere Lesart steht daneben (`hoechststrafeErsetzendCent`, `obergrenze32aErsetzendCent`); wann beide auseinandergehen, zeigen `lesarten_umsatz_weichen_ab_genau_bei_kleinem_umsatz` und `lesarten32a_weichen_ab_genau_bei_kleiner_umsatzgrenze`.
  Wer die Lesart „Ersetzung“ vertritt, rechnet mit `umsatzgrenzeCent` allein; beide fallen erst ab einem Jahresumsatz von 36 250 Euro zusammen (4 % sind dann 1 450 Euro).
* § 32 Abs 3 nennt für Z 3 die wechselmäßige Geltendmachung sowie die Rückstellung oder Vernichtung des Wechsels; für Z 4 die Geltendmachung der abgetretenen Forderung und den Zeitpunkt, an dem die Abtretung rückgängig gemacht wird. Das Modell nimmt jeweils
  den früheren der eingetretenen Zeitpunkte; ob schon der Eintritt eines einzigen genügt, ist der Sinn von „je nachdem, welcher Zeitpunkt früher liegt“. Die Dauer der Frist nennt § 32 nicht.
* § 32a Abs 1 und § 32 Abs 4 wiederholen die fünf Bemessungsfaktoren; § 32 Abs 4 gilt nur für Z 1 lit a und b, § 32a nur für die Unterlassungsexekution wegen einer Vertragsbestimmung, die gegen § 6 KSchG oder § 879 Abs 3 ABGB verstößt.

## Befunde

* **Verwaltungsübertretung (§ 32 Abs 1): Ist die Tat gerichtlich strafbar, ist sie keine Verwaltungsübertretung, auch wenn der Tatbestand offen ist; ohne Unternehmer oder Vertreter als Täter ebenso nicht (`gerichtlich_strafbar_nein`, `kein_taeter_nein`).**
* **Strafrahmen: Grenze 1 450 Euro, bei Z 1 lit a und b im Sanktionsverfahren der Verordnung (EU) 2017/2394 4 % des Jahresumsatzes, ohne Umsatzangabe zwei Millionen Euro (`grundgrenze`, `umsatzgrenze_beispiele`, `nur_z1ab_umsatzbezogen`); bei kleinem Umsatz bleibt es bei der Grundgrenze (`kleiner_umsatz_hoechststrafe_grundgrenze`, Wortlautfrage).**
  Die Umsatzgrenze wächst mit dem Umsatz (`umsatzgrenze_mono`).
* **Verjährungsbeginn (§ 32 Abs 3): der früheste eingetretene Zeitpunkt; ohne Ereignis kein Beginn (`verjaehrungsbeginn_ohne_ereignis`, `verjaehrungsbeginn_frueher`).**
* **Bemessung (§ 32 Abs 4, § 32a Abs 1): Immer zu berücksichtigen sind Art, Schwere, Umfang und Dauer, Schadensminderung und frühere Verstöße; finanzielle Vorteile und Sanktionen in anderen Mitgliedstaaten nur, wenn die Daten verfügbar sind (`bemessung_immer`, `bemessung_nur_bei_daten`).**
* **Unterlassungsexekution (§ 32a): Die umsatzbezogene Grenze gilt nur in den Fällen des Abs 1 und im Sanktionsverfahren; sonst bleibt die Grenze des § 359 Abs 1 EO (Eingabe; 100 000 Euro je Antrag nach `EO.Unterlassung355.hoechstbetrag359`); außerhalb des Abs 1 sagt § 32a nichts (`ausserhalb_abs1_keine_regel`, `grenze32a_umsatz`).**
* **Nicht-Leerheit:** `beispiele_uebertretung` erreicht alle drei Ausgänge der Verwaltungsübertretung.

**Annahmen:** (1) Beträge in Cent; 1 450 Euro sind 145 000 Cent, zwei Millionen Euro 200 000 000 Cent; 4 % werden abgerundet. (2) „Das Doppelte“ in § 32 Abs 2 ist das Doppelte der Grundgrenze (Abs 1). (3) Der Jahresumsatz ist der in den betroffenen Mitgliedstaaten
(Abs 5 Satz 2) und wird als Eingabe übergeben; fehlt die Angabe, ist er `none`. (4) Die Grenze des § 359 Abs 1 EO ist Eingabe; ihr Wert (100 000 Euro je Antrag) steht in `EO.Unterlassung355.hoechstbetrag359`.

## Nicht modelliert

* @nicht-modelliert p32/abs1/z6/satz2: Anmerkung des RIS (Aufhebung der Z 7 durch BGBl. I Nr. 33/2014), kein Normtext.
* Der Inhalt der verwiesenen Pflichten selbst (§§ 5a, 7a, 11, 12, 25a bis 25c, 26d), das Verfahren nach dem VStG und die Dauer der Verjährungsfrist; die Zuständigkeit der Behörde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32, 32a KSchG (Verwaltungsübertretung, Strafrahmen, 4 % des Jahresumsatzes, Verjährungsbeginn, Bemessung, Unterlassungsexekution) | `gerichtlich_strafbar_nein`, `umsatzgrenze_beispiele`, `lesarten_weichen_ab`, `kleiner_umsatz_unter_grundgrenze`, `verjaehrungsbeginn_frueher`, `bemessung_nur_bei_daten`

namespace AustrianLawLean.KSchG.Strafbestimmungen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Die Tatbestände (§ 32 Abs 1) -/

/-- Die Tatbestände des § 32 Abs 1. -/
inductive Tatbestand where
  /-- @key p32/abs1/z1/satz1, p32/abs1/z1/lita

      Z 1 lit a: Unterlassen, die Informationspflicht nach § 5a vollständig und mit zutreffenden Angaben zu erfüllen. -/
  | z1a
  /-- @key p32/abs1/z1/litb

      Z 1 lit b: Unterlassen, die Ware im Sinn des § 7a rechtzeitig bereitzustellen oder abzuliefern. -/
  | z1b
  /-- @key p32/abs1/z1/litc

      Z 1 lit c: Unterlassen, die in § 26d Abs 1 vorgesehene Urkunde mit den Angaben nach § 26d Abs 2 zu errichten. -/
  | z1c
  /-- @key p32/abs1/z1/litd

      Z 1 lit d: Unterlassen, Kreditnehmer oder Interzedenten nach den §§ 25a bis 25c zu belehren oder zu informieren. -/
  | z1d
  /-- @key p32/abs1/z2

      Z 2: Zuwiderhandeln gegen § 26d Abs 3. -/
  | z2
  /-- @key p32/abs1/z3

      Z 3: Zuwiderhandeln gegen § 11 Abs 1 (Wechsel). -/
  | z3
  /-- @key p32/abs1/z4

      Z 4: Zuwiderhandeln gegen § 12 Abs 1 (Lohn- oder Gehaltsabtretung). -/
  | z4
  /-- @key p32/abs1/z5

      Z 5: Übersenden von Waren oder Erbringen von Dienstleistungen ohne Veranlassung des Verbrauchers, verbunden mit einer Zahlungsaufforderung. -/
  | z5
  /-- @key p32/abs1/z6/satz1

      Z 6: Aufnahme unrichtiger Angaben in die dem Verbraucher nach § 3 Abs 1 auszufolgende Urkunde. -/
  | z6
  deriving DecidableEq, Repr

/-- @key p32/abs1/satz1

    Sachverhalt einer möglichen Verwaltungsübertretung (§ 32 Abs 1 Satz 1). Alle Felder sind Pflichtfelder. -/
structure Uebertretung where
  /-- Die Tat eines der Tatbestände (`Tatbestand`) liegt vor (Eingabe; welcher Tatbestand, bestimmt nur den Strafrahmen, siehe `hoechststrafeCent`; Inhalt in den Modulen der verwiesenen Pflichten). -/
  tatVerwirklicht : Wertung
  /-- Täter ist ein Unternehmer oder der für ihn handelnde Vertreter. -/
  taeterUnternehmerOderVertreter : Bool
  /-- Die Tat bildet den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung (Subsidiarität). -/
  gerichtlichStrafbar : Wertung

/-- @key p32/abs1/satz1

    § 32 Abs 1 Satz 1: Liegt eine Verwaltungsübertretung vor? Nur, sofern die Tat nicht gerichtlich strafbar ist, ein Unternehmer oder Vertreter sie begeht und der Tatbestand verwirklicht ist. -/
def verwaltungsuebertretung (u : Uebertretung) : Wertung :=
  und (nicht u.gerichtlichStrafbar) (und (ofBool u.taeterUnternehmerOderVertreter) u.tatVerwirklicht)

/-- Befund (§ 32 Abs 1 Satz 1): Ist die Tat gerichtlich strafbar, ist sie keine Verwaltungsübertretung, was immer der Tatbestand ergibt (feststehend schlägt offen). -/
theorem gerichtlich_strafbar_nein (u : Uebertretung) (h : u.gerichtlichStrafbar = .ja) : verwaltungsuebertretung u = .nein := by
  simp [verwaltungsuebertretung, h, nicht, und]

/-- Befund (§ 32 Abs 1 Satz 1): Ohne Unternehmer oder Vertreter als Täter keine Verwaltungsübertretung, was immer sonst offen ist. -/
theorem kein_taeter_nein (u : Uebertretung) (h : u.taeterUnternehmerOderVertreter = false) : verwaltungsuebertretung u = .nein := by
  cases hg : u.gerichtlichStrafbar <;> simp [verwaltungsuebertretung, h, hg, nicht, und, ofBool]

/-- Beispiele (alle Ausgänge): Tat verwirklicht, nicht gerichtlich strafbar, Unternehmer: ja. Tat gerichtlich strafbar: nein. Tat offen: offen. -/
theorem beispiele_uebertretung :
    verwaltungsuebertretung ⟨.ja, true, .nein⟩ = .ja ∧ verwaltungsuebertretung ⟨.ja, true, .ja⟩ = .nein ∧
    verwaltungsuebertretung ⟨.offen, true, .nein⟩ = .offen := by
  decide

/-! ## Strafrahmen (§ 32 Abs 1, 2 und 5; § 32a Abs 2) -/

/-- @key p32/abs1/satz1

    § 32 Abs 1 Satz 1: Die Grundgrenze der Geldstrafe: 1 450 Euro, in Cent. -/
def grundgrenzeCent : Nat := 145000

/-- @key p32/abs5/satz1, p32/abs5/satz2, p32/abs5/satz3

    § 32 Abs 5 Satz 1 bis 3 und § 32a Abs 2 Satz 1 bis 3: Die umsatzbezogene Grenze: 4 % des Jahresumsatzes (abgerundet), ohne Angabe zwei Millionen Euro (in Cent). -/
def umsatzgrenzeCent : Option Nat → Nat
  | some umsatzCent => umsatzCent * 4 / 100
  | none => 200000000

/-- @key p32/abs5/satz1, p32/abs5/satz2, p32/abs5/satz3

    § 32 Abs 1 und 5: Die Obergrenze der Geldstrafe in Cent. Bei Z 1 lit a und b, wenn das Verfahren im Rahmen der Verhängung von Sanktionen nach Artikel 21 der Verordnung (EU) 2017/2394 geführt wird (`sanktionsverfahren`),
    das Maximum aus Grundgrenze und umsatzbezogener Grenze (Wortlautfrage: Abs 5 führt eine zusätzliche Möglichkeit ein, die bei kleinem Umsatz nicht unter die Grundgrenze senkt); sonst die Grundgrenze. -/
def hoechststrafeCent (t : Tatbestand) (sanktionsverfahren : Bool) (jahresumsatzCent : Option Nat) : Nat :=
  if sanktionsverfahren && (decide (t = .z1a) || decide (t = .z1b)) then max grundgrenzeCent (umsatzgrenzeCent jahresumsatzCent) else grundgrenzeCent

/-- Die andere Lesart des § 32 Abs 5 („Ersetzung“): Im Sanktionsverfahren gilt bei Z 1 lit a und b allein die umsatzbezogene Grenze, auch wenn sie unter der Grundgrenze liegt. Die Vorgabe des Moduls ist `hoechststrafeCent` (Maximum). -/
def hoechststrafeErsetzendCent (t : Tatbestand) (sanktionsverfahren : Bool) (jahresumsatzCent : Option Nat) : Nat :=
  if sanktionsverfahren && (decide (t = .z1a) || decide (t = .z1b)) then umsatzgrenzeCent jahresumsatzCent else grundgrenzeCent

/-- Wortlautfrage (§ 32 Abs 5): Die beiden Lesarten gehen genau dann auseinander, wenn die Umsatzgrenze unter der Grundgrenze liegt (bis 36 249,99 Euro Jahresumsatz, 3 624 999 Cent); sonst stimmen sie überein. -/
theorem lesarten_umsatz_weichen_ab_genau_bei_kleinem_umsatz (u : Nat) :
    hoechststrafeCent .z1a true (some u) ≠ hoechststrafeErsetzendCent .z1a true (some u) ↔ u < 3625000 := by
  simp only [hoechststrafeCent, hoechststrafeErsetzendCent, umsatzgrenzeCent, grundgrenzeCent]
  simp
  omega

/-- Befund (§ 32 Abs 1): Ohne Sanktionsverfahren gilt die Grundgrenze von 1 450 Euro. -/
theorem grundgrenze (t : Tatbestand) (u : Option Nat) : hoechststrafeCent t false u = 145000 := by
  simp [hoechststrafeCent, grundgrenzeCent]

/-- Befund (§ 32 Abs 5): Nur Z 1 lit a und b haben die umsatzbezogene Grenze, die anderen Tatbestände behalten die Grundgrenze. -/
theorem nur_z1ab_umsatzbezogen (t : Tatbestand) (ht : t ≠ .z1a ∧ t ≠ .z1b) (u : Option Nat) :
    hoechststrafeCent t true u = grundgrenzeCent := by
  simp [hoechststrafeCent, ht.1, ht.2]

/-- Beispiele (§ 32 Abs 5, beidseitig): Jahresumsatz 100 Millionen Euro (10 000 000 000 Cent): 4 % sind vier Millionen Euro. Ohne Umsatzangabe: zwei Millionen Euro. Bei einem Umsatz von genau 36 250 Euro (3 625 000 Cent) sind 4 % genau
    1 450 Euro, darüber (3 625 100 Cent) 1 450,04 Euro. -/
theorem umsatzgrenze_beispiele :
    hoechststrafeCent .z1a true (some 10000000000) = 400000000 ∧ hoechststrafeCent .z1b true none = 200000000 ∧
    hoechststrafeCent .z2 true none = 145000 ∧ umsatzgrenzeCent (some 3625000) = 145000 ∧ umsatzgrenzeCent (some 3625100) = 145004 := by
  decide

/-- Befund (§ 32 Abs 5): Je größer der Jahresumsatz, desto höher die Umsatzgrenze. Strukturelle Eigenschaft: Eine Mutation der Zahlen (4 oder 100) lässt sie wahr; die Zahlen prüft `umsatzgrenze_beispiele`. -/
theorem umsatzgrenze_mono (a b : Nat) (h : a ≤ b) : umsatzgrenzeCent (some a) ≤ umsatzgrenzeCent (some b) := by
  simp only [umsatzgrenzeCent]
  omega

/-- Wortlautfrage (§ 32 Abs 5): Bei einem Jahresumsatz von 30 000 Euro liegt die Umsatzgrenze (1 200 Euro) unter der Grundgrenze von 1 450 Euro. -/
theorem kleiner_umsatz_unter_grundgrenze : umsatzgrenzeCent (some 3000000) < grundgrenzeCent := by
  decide

/-- Wortlautfrage (§ 32 Abs 5): Bei kleinem Jahresumsatz bleibt die Obergrenze die Grundgrenze (Lesart „zusätzliche Möglichkeit“); sie sinkt nie unter 1 450 Euro. -/
theorem kleiner_umsatz_hoechststrafe_grundgrenze :
    hoechststrafeCent .z1a true (some 3000000) = grundgrenzeCent ∧ hoechststrafeCent .z1b true (some 0) = grundgrenzeCent := by
  decide

/-- Befund (§ 32 Abs 5): Im Sanktionsverfahren ist die Obergrenze bei Z 1 lit a und b nie niedriger als die Grundgrenze und nie niedriger als die Umsatzgrenze. -/
theorem hoechststrafe_ge_beide (t : Tatbestand) (u : Option Nat) :
    grundgrenzeCent ≤ hoechststrafeCent t true u ∧ (t = .z1a ∨ t = .z1b → umsatzgrenzeCent u ≤ hoechststrafeCent t true u) := by
  cases t <;> simp [hoechststrafeCent] <;> omega

/-- Die Lesarten des § 32 Abs 2 (siehe Wortlautfragen). -/
inductive LesartAbs2 where
  /-- (I) Die neue Obergrenze ist der Betrag, mindestens das Doppelte der Grundgrenze. -/
  | neueObergrenzeIstBetrag
  /-- (II) Die Überschreitung darf bis zum Betrag gehen: Grundgrenze plus Betrag, mindestens das Doppelte der Grundgrenze. -/
  | ueberschreitungBisZumBetrag
  deriving DecidableEq, Repr

/-- @key p32/abs2

    § 32 Abs 2: Die Obergrenze in Cent, wenn im Fall der Z 3 ein Dritter die Wechselschuld wechselmäßig geltend macht oder im Fall der Z 4 der Unternehmer oder ein Dritter die abgetretene Forderung gegen den Dienstgeber geltend macht
    (`geltendGemacht`); `betragCent` ist die Wechselsumme beziehungsweise der vom Dienstgeber verlangte Betrag. Sonst die Grundgrenze. -/
def obergrenzeAbs2Cent (l : LesartAbs2) (t : Tatbestand) (geltendGemacht : Bool) (betragCent : Nat) : Nat :=
  if geltendGemacht && (decide (t = .z3) || decide (t = .z4)) then
    match l with
    | .neueObergrenzeIstBetrag => max betragCent (2 * grundgrenzeCent)
    | .ueberschreitungBisZumBetrag => max (grundgrenzeCent + betragCent) (2 * grundgrenzeCent)
  else grundgrenzeCent

/-- Befund (§ 32 Abs 2): Beide Lesarten ergeben bei Geltendmachung mindestens das Doppelte der Grundgrenze („jedenfalls aber bis zum Doppelten“). -/
theorem beide_mindestens_doppelt (l : LesartAbs2) (t : Tatbestand) (ht : t = .z3 ∨ t = .z4) (b : Nat) :
    2 * grundgrenzeCent ≤ obergrenzeAbs2Cent l t true b := by
  rcases ht with h | h <;> subst h <;> cases l <;> simp [obergrenzeAbs2Cent, grundgrenzeCent] <;> omega

/-- Befund (§ 32 Abs 2): Bei einem Betrag von 5 000 Euro gehen die Lesarten auseinander (500 000 gegen 645 000 Cent); bei 1 000 Euro nicht. -/
theorem lesarten_weichen_ab :
    obergrenzeAbs2Cent .neueObergrenzeIstBetrag .z3 true 500000 = 500000 ∧
    obergrenzeAbs2Cent .ueberschreitungBisZumBetrag .z3 true 500000 = 645000 ∧
    obergrenzeAbs2Cent .neueObergrenzeIstBetrag .z4 true 100000 = obergrenzeAbs2Cent .ueberschreitungBisZumBetrag .z4 true 100000 := by
  decide

/-- Befund (§ 32 Abs 2): Ohne Geltendmachung oder bei anderen Tatbeständen bleibt es bei der Grundgrenze. -/
theorem abs2_sonst_grundgrenze (l : LesartAbs2) (b : Nat) :
    obergrenzeAbs2Cent l .z3 false b = grundgrenzeCent ∧ obergrenzeAbs2Cent l .z1a true b = grundgrenzeCent := by
  cases l <;> simp [obergrenzeAbs2Cent]

/-! ## Verjährungsbeginn (§ 32 Abs 3) -/

/-- Der frühere von zwei Tagen. -/
def frueher (a b : Datum) : Datum := if Datum.le a b then a else b

/-- Der früheste eingetretene Zeitpunkt von zwei Ereignissen (`none`: nicht eingetreten). -/
def fruehesterZeitpunkt : Option Datum → Option Datum → Option Datum
  | none, b => b
  | a, none => a
  | some a, some b => some (frueher a b)

/-- @key p32/abs3

    § 32 Abs 3 für Z 3: Die Verjährungsfrist beginnt mit dem früheren Zeitpunkt der wechselmäßigen Geltendmachung und der Rückstellung oder Vernichtung des Wechsels (hier: Rückstellung und Vernichtung als zwei Ereignisse, das früheste zählt). -/
def verjaehrungsbeginnZ3 (wechselmaessigGeltendgemacht rueckstellung vernichtung : Option Datum) : Option Datum :=
  fruehesterZeitpunkt wechselmaessigGeltendgemacht (fruehesterZeitpunkt rueckstellung vernichtung)

/-- @key p32/abs3

    § 32 Abs 3 für Z 4: Die Verjährungsfrist beginnt mit dem früheren Zeitpunkt der Geltendmachung der abgetretenen Forderung gegenüber dem Dienstgeber und des Zeitpunkts, an dem die Abtretung rückgängig gemacht wird. -/
def verjaehrungsbeginnZ4 (geltendmachungGegenDienstgeber abtretungRueckgaengig : Option Datum) : Option Datum :=
  fruehesterZeitpunkt geltendmachungGegenDienstgeber abtretungRueckgaengig

/-- Befund (§ 32 Abs 3): Ist noch kein Ereignis eingetreten, gibt es keinen Beginn. Beide Zweige liefern `none`; keine Mutation ändert einen Wert, die Zweige mit Ereignis prüft `verjaehrungsbeginn_frueher`. -/
theorem verjaehrungsbeginn_ohne_ereignis : verjaehrungsbeginnZ3 none none none = none ∧ verjaehrungsbeginnZ4 none none = none := ⟨rfl, rfl⟩

/-- Befund (§ 32 Abs 3, beidseitig): Geltendmachung am 7. 3. 2026, Rückgängigmachung am 5. 3. 2026: Beginn am 5. 3.; umgekehrt am 5. 3. Gleicher Tag: dieser Tag. Nur ein Ereignis: dessen Tag. -/
theorem verjaehrungsbeginn_frueher :
    verjaehrungsbeginnZ4 (some ⟨2026, 3, 7⟩) (some ⟨2026, 3, 5⟩) = some ⟨2026, 3, 5⟩ ∧
    verjaehrungsbeginnZ4 (some ⟨2026, 3, 5⟩) (some ⟨2026, 3, 7⟩) = some ⟨2026, 3, 5⟩ ∧
    verjaehrungsbeginnZ4 (some ⟨2026, 3, 5⟩) (some ⟨2026, 3, 5⟩) = some ⟨2026, 3, 5⟩ ∧
    verjaehrungsbeginnZ4 none (some ⟨2026, 3, 7⟩) = some ⟨2026, 3, 7⟩ ∧
    verjaehrungsbeginnZ3 (some ⟨2026, 4, 1⟩) (some ⟨2026, 3, 20⟩) (some ⟨2026, 3, 10⟩) = some ⟨2026, 3, 10⟩ := by
  decide

/-! ## Bemessungsfaktoren (§ 32 Abs 4, § 32a Abs 1) -/

/-- @key p32/abs4/satz1, p32/abs4/z1, p32/abs4/z2, p32/abs4/z3, p32/abs4/z4, p32/abs4/z5, p32a/abs1/satz1, p32a/abs1/z1, p32a/abs1/z2, p32a/abs1/z3, p32a/abs1/z4, p32a/abs1/z5

    Die Faktoren der Strafbemessung: Art, Schwere, Umfang und Dauer des Verstoßes; Maßnahmen zur Minderung oder Beseitigung des Schadens; frühere Verstöße; erlangte finanzielle Vorteile oder vermiedene Verluste (wenn die Daten verfügbar sind);
    Sanktionen in anderen Mitgliedstaaten (wenn Informationen verfügbar sind). „Insbesondere“: weitere Umstände sind nicht ausgeschlossen. -/
inductive Bemessungsfaktor where
  | artSchwereUmfangDauer
  | schadensminderung
  | fruehereVerstoesse
  | finanzielleVorteile
  | sanktionenAnderswo
  deriving DecidableEq, Repr

/-- Gemeinsame Regel von § 32 Abs 4 und § 32a Abs 1: Der Faktor ist zu berücksichtigen; die beiden letzten nur, wenn die Daten beziehungsweise Informationen verfügbar sind. -/
def zuBeruecksichtigen (b : Bemessungsfaktor) (datenVerfuegbar : Bool) : Bool :=
  match b with
  | .finanzielleVorteile => datenVerfuegbar
  | .sanktionenAnderswo => datenVerfuegbar
  | _ => true

/-- @key p32/abs4/satz1

    § 32 Abs 4: Bei Z 1 lit a und b ist der Faktor zu berücksichtigen. Das sagt nichts über andere Tatbestände (dort sind die Faktoren nicht „vorgeschrieben“, aber auch nicht verboten). -/
def pflichtAbs4 (t : Tatbestand) (b : Bemessungsfaktor) (datenVerfuegbar : Bool) : Bool :=
  (decide (t = .z1a) || decide (t = .z1b)) && zuBeruecksichtigen b datenVerfuegbar

/-- @key p32a/abs1/satz1

    § 32a Abs 1: Bei der Unterlassungsexekution wegen weiterer Verwendung einer Vertragsbestimmung, die gegen § 6 KSchG oder § 879 Abs 3 ABGB verstößt (`wegenKlauselverstoss`), ist der Faktor bei der Bemessung der Geldstrafe zu berücksichtigen. -/
def pflichtParagraph32a (wegenKlauselverstoss : Bool) (b : Bemessungsfaktor) (datenVerfuegbar : Bool) : Bool :=
  wegenKlauselverstoss && zuBeruecksichtigen b datenVerfuegbar

/-- Befund (§ 32 Abs 4, § 32a Abs 1): Art, Schwere, Umfang und Dauer, Schadensminderung und frühere Verstöße sind immer zu berücksichtigen. -/
theorem bemessung_immer (d : Bool) :
    zuBeruecksichtigen .artSchwereUmfangDauer d = true ∧ zuBeruecksichtigen .schadensminderung d = true ∧ zuBeruecksichtigen .fruehereVerstoesse d = true := by
  simp [zuBeruecksichtigen]

/-- Befund (§ 32 Abs 4 Z 4 und 5): Finanzielle Vorteile und Sanktionen in anderen Mitgliedstaaten nur, wenn die Daten verfügbar sind. -/
theorem bemessung_nur_bei_daten (d : Bool) :
    zuBeruecksichtigen .finanzielleVorteile d = d ∧ zuBeruecksichtigen .sanktionenAnderswo d = d := by
  simp [zuBeruecksichtigen]

/-- Befund (§ 32a Abs 1): Die Faktoren gelten nur bei der Unterlassungsexekution wegen eines Klauselverstoßes, und dort mit der Einschränkung für Daten. -/
theorem paragraph32a_beispiele :
    pflichtParagraph32a true .artSchwereUmfangDauer false = true ∧ pflichtParagraph32a false .artSchwereUmfangDauer false = false ∧
    pflichtParagraph32a true .finanzielleVorteile false = false ∧ pflichtParagraph32a true .finanzielleVorteile true = true ∧
    pflichtParagraph32a false .sanktionenAnderswo true = false := by
  decide

/-- Befund (§ 32 Abs 4): Der Absatz gilt nur bei Z 1 lit a und b. -/
theorem abs4_nur_z1ab (b : Bemessungsfaktor) (d : Bool) : pflichtAbs4 .z2 b d = false ∧ pflichtAbs4 .z1a b d = zuBeruecksichtigen b d := by
  simp [pflichtAbs4]

/-! ## Unterlassungsexekution (§ 32a Abs 2) -/

/-- @key p32a/abs2/satz1, p32a/abs2/satz2, p32a/abs2/satz3

    § 32a Abs 2: Die Obergrenze der Geldstrafen der Unterlassungsexekution in Cent. In den Fällen des Abs 1 (`fallAbs1`) und wenn die Unterlassungsexekution im Rahmen der Verhängung von Sanktionen nach Artikel 21 der Verordnung (EU) 2017/2394 geführt wird
    (`sanktionsverfahren`), das Maximum aus der umsatzbezogenen Grenze und der Grenze des § 359 Abs 1 EO (Wortlautfrage wie bei § 32 Abs 5: „abweichend“ nennt die Möglichkeit, senkt aber nicht); sonst die Grenze des § 359 Abs 1 EO
    (`grenzeEoCent`, Eingabe, Annahme 4). Außerhalb der Fälle des Abs 1 sagt § 32a nichts (`none`). -/
def obergrenze32aCent (fallAbs1 sanktionsverfahren : Bool) (jahresumsatzCent : Option Nat) (grenzeEoCent : Nat) : Option Nat :=
  if fallAbs1 then some (if sanktionsverfahren then max grenzeEoCent (umsatzgrenzeCent jahresumsatzCent) else grenzeEoCent) else none

/-- Die andere Lesart des § 32a Abs 2 („Ersetzung“): Im Sanktionsverfahren gilt allein die umsatzbezogene Grenze, auch wenn sie unter der Grenze des § 359 Abs 1 EO liegt. Die Vorgabe ist `obergrenze32aCent` (Maximum). -/
def obergrenze32aErsetzendCent (fallAbs1 sanktionsverfahren : Bool) (jahresumsatzCent : Option Nat) (grenzeEoCent : Nat) : Option Nat :=
  if fallAbs1 then some (if sanktionsverfahren then umsatzgrenzeCent jahresumsatzCent else grenzeEoCent) else none

/-- Wortlautfrage (§ 32a Abs 2): Die Lesarten gehen im Sanktionsverfahren genau dann auseinander, wenn die Umsatzgrenze unter der EO-Grenze liegt. -/
theorem lesarten32a_weichen_ab_genau_bei_kleiner_umsatzgrenze (u : Option Nat) (g : Nat) :
    obergrenze32aCent true true u g ≠ obergrenze32aErsetzendCent true true u g ↔ umsatzgrenzeCent u < g := by
  simp only [obergrenze32aCent, obergrenze32aErsetzendCent, ite_true, ne_eq, Option.some.injEq]
  omega

/-- Befund (§ 32a Abs 2): Außerhalb der Fälle des Abs 1 gibt § 32a keine Grenze an. -/
theorem ausserhalb_abs1_keine_regel (s : Bool) (u : Option Nat) (g : Nat) : obergrenze32aCent false s u g = none := by
  simp [obergrenze32aCent]

/-- Befund (§ 32a Abs 2): Im Sanktionsverfahren gilt das Maximum aus der umsatzbezogenen Grenze (4 % des Jahresumsatzes, ohne Angabe zwei Millionen Euro) und der Grenze des § 359 Abs 1 EO, sonst diese Grenze. -/
theorem grenze32a_umsatz (u : Option Nat) (g : Nat) :
    obergrenze32aCent true true u g = some (max g (umsatzgrenzeCent u)) ∧ obergrenze32aCent true false u g = some g := by
  simp [obergrenze32aCent]

/-- Befund (§ 32a Abs 2, Wortlautfrage): Bei kleinem Jahresumsatz (30 000 Euro) und einer EO-Grenze von 1 450 Euro bleibt es bei dieser Grenze; bei 100 Millionen Euro Umsatz gelten vier Millionen Euro; ohne Umsatzangabe zwei Millionen Euro. -/
theorem grenze32a_beispiele :
    obergrenze32aCent true true (some 3000000) 145000 = some 145000 ∧ obergrenze32aCent true true (some 10000000000) 145000 = some 400000000 ∧
    obergrenze32aCent true true none 145000 = some 200000000 := by
  decide

end AustrianLawLean.KSchG.Strafbestimmungen
