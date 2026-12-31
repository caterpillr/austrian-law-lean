import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Wohnbeihilfegesetz (K-WBHG): Höhe der Wohnbeihilfe und der Betriebskostenunterstützung (§§ 6 bis 8, § 9 Abs 7)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Wohnbeihilfegesetz, Gesetzesnummer `20000951`, Stand 29. Dezember 2026. Dokumentnummern
der zitierten Fassungen: § 6 `LKT40020782` (ab 1. Jänner 2026; vorher `LKT40020269` 1. Juni bis 31. Dezember 2025 und `LKT40019878`),
§ 7 `LKT40019879` (ab 1. Jänner 2025, unverändert), § 8 `LKT40020783` (ab 1. Jänner 2026), § 9 `LKT40020784` (ab 1. Jänner 2026, Abs 7
unverändert seit 2025). Dazu die Kärntner Wohnbeihilfeverordnung 2026 (LGBl. Nr. 72/2025, erlassen nach § 8 Abs 4),
Gesetzesnummer `20001003`: § 1 `LKT40020742` (ab 1. Jänner 2026). Sie setzt für 2026 die Einkommensgrenzen 1.027, 1.233, 1.438, 1.643
und 1.849 Euro an die Stelle der im Gesetzestext genannten 1.000 bis 1.800 Euro; das Modell rechnet mit den Grenzen der Verordnung.

Fassung ab 1. Jänner 2027: Landesgesetzblatt für Kärnten, LGBl. Nr. 95/2026 (ausgegeben am 22. Dezember 2026; Art. II ändert
§§ 6 und 7 K-WBHG, Art. III regelt Inkrafttreten und Übergang) und Kärntner Wohnbeihilfeverordnung 2027, LGBl. Nr. 79/2026
(Einkommensgrenzen 1.056, 1.268, 1.478, 1.689 und 1.901 Euro; ersetzt die Verordnung 2026). Die konsolidierte Fassung im RIS
zeigte am 30. Dezember 2026 noch den alten Text; maßgeblich ist der kundgemachte. Gerechnet wird nach dem Monat der Beihilfe
(Parameter `stichtag`): 2026 die alte, 2027 die neue Fassung, auch für schon laufende Leistungen (Art. III Abs 3 und 4).
Spätere und frühere Jahre sind `nichtGeregelt` (die Grenzen werden jährlich verordnet, § 8 Abs 4).

Zitate (wörtlich, RIS, CC BY 4.0; die mit ‚…‘ stehen nur im Landesgesetzblatt, noch nicht in einer konsolidierten
Fassung, und sind von Hand mit dem kundgemachten Text verglichen):

* **Kärntner Wohnbeihilfeverordnung 2026 § 1:** „für den Einkommensteil bis zu 1.027 Euro“
* **§ 6 Abs 2:** „maximal jedoch im Ausmaß einer Wohnungsgröße von […] für eine Person und […] für jede weitere im gemeinsamen
  Haushalt lebende Person“
* **§ 6 Abs 4:** „Übersteigt der im Mietvertrag festgelegte, gesetzlich zulässige Hauptmietzins bzw. das Entgelt gemäß dem
  Wohnungsgemeinnützigkeitsgesetz, jeweils einschließlich Umsatzsteuer, 11,66 Euro pro Quadratmeter, wird keine Wohnbeihilfe gewährt.“
* **§ 6 Abs 8:** „Die Höhe der Wohnbeihilfe beträgt maximal 500 Euro pro Monat.“
* **§ 7 Abs 4:** „Die zumutbaren Betriebskosten betragen 38,46% der nach § 6 Abs. 6 und 7 zumutbaren Wohn- und Betriebskosten.“
* **§ 9 Abs 7:** „Die Wohnbeihilfe oder die Betriebskostenunterstützung werden nur geleistet, wenn mindestens fünf Euro zuerkannt werden.“
* **LGBl. Nr. 95/2026 Art. III Abs 1:** ‚Dieses Gesetz tritt an dem der Kundmachung folgenden Monatsersten in Kraft.‘
* **LGBl. Nr. 95/2026 Art. III Abs 3:** ‚Im Zeitpunkt des Inkrafttretens dieses Gesetzes zuerkannte Leistungen der Wohnbeihilfe oder der Betriebskostenunterstützung sind auf Grundlage der Änderungen nach Art. II Z 1, 4 und 5 neu zu bemessen.‘
* **LGBl. Nr. 95/2026 Art. II Z 3 (neuer § 6 Abs 7a):** ‚Bei Kindern mit Behinderung sind die Beträge nach Abs. 7 Z 1 oder 2 und Abs. 7 Z 3 zu summieren.‘
* **Kärntner Wohnbeihilfeverordnung 2027 § 1:** ‚für den Einkommensteil bis zu 1.056 Euro‘

## Geltungsbeginn

Gelesen: § 14 (Inkrafttreten 1. Jänner 2025; Abs 2 und 3 für Wohnbeihilfen, die vor diesem Tag zuerkannt wurden: Bemessung
nach dem K-WBFG 2017 bis zum Auslaufen) und Anlage 1 mit den Übergangsregeln zu LGBl. Nr. 82/2024, 30/2025 und 86/2025
(Letztere zu § 9 Abs 6a; nicht modelliert). Für Monate 2026 nimmt das Modell an, dass der Bewilligungszeitraum 2026 begonnen
hat. Für Monate 2027 gilt LGBl. Nr. 95/2026 (Inkrafttreten am 1. Jänner 2027, dem ersten Monatsersten nach der Kundmachung).

Lesarten (der Wortlaut lässt die Frage offen):

* **Ergebnis des § 6 Abs 1:** „ergibt sich aus … abzüglich …, maximal jedoch den tatsächlich geleisteten Wohn- und Betriebskosten“.
  Modelliert: min(förderrelevant minus zumutbar; tatsächlich geleistet). Die Deckelung gilt also für das Ergebnis.
* **Stufen des § 6 Abs 6:** Die Einkommensteile zwischen den Grenzen werden stetig gerechnet (1.027,01 Euro: 30 % des Teils über
  1.027 Euro); der Unterschied zu einer Rechnung mit Cent-Lücke beträgt höchstens 0,01 Euro je Stufe.
* **Fläche bei der Mietzinsgrenze (§ 6 Abs 4):** Der Hauptmietzins je m² wird mit der tatsächlichen Wohnungsgröße gerechnet,
  nicht mit der fiktiven Größe nach § 6 Abs 3.
* **Zuschüsse (§ 8 Abs 1):** Der Abzug trifft die förderrelevanten Kosten, nicht die tatsächlich geleisteten.
* **Pauschalmiete (§ 6 Abs 5):** Die 61,54 % gelten als Hauptmietzins (Mietzinsgrenze nach Abs 4); tatsächlich geleistet bleibt
  die ganze Pauschale samt den zusätzlich gezahlten Beträgen, weil die übrigen 38,46 % darin die Betriebskosten sind.
* **Einkommensgrenzen laufender Leistungen 2027:** Art. III Abs 3 nennt nur die Z 1, 4 und 5 des Art. II; die Grenzen der
  Verordnung 2027 gelten aber ab 1. Jänner 2027, weil die Verordnung 2026 mit diesem Tag außer Kraft tritt und eine
  Übergangsregel fehlt. Das Modell rechnet auch laufende Leistungen damit.

Nicht modelliert: § 2 (Leistungsarten; kein gleichzeitiger Bezug nach Abs 2), § 3 Z 1 bis 5 (Begriffe; Eingaben sind schon die
Kosten), § 4 (persönliche Voraussetzungen, Abwesenheit, Nahestehende), § 5 (Einkommen nach EStG: die Eingabe `einkommen` ist das
Ergebnis des § 5 Abs 2 bis 7; Einkommensteile nach Abs 3 und 4 sind nicht nachgerechnet), § 6 Abs 7 Satz 2 und Abs 7a (Begriff Mensch mit Behinderung; die Eingabe zählt sie), LGBl. Nr. 95/2026 Art. III Abs 4
(das Land fragt Haushalte mit minderjährigem Kind nach dem Alter und bemisst gegebenenfalls neu; das Modell rechnet 2027 mit den
Altersangaben wie bei einem neuen Antrag. Für laufende Leistungen mit volljährigem Kind nennt Abs 4 keine Neubemessung der
Grenzbeträge), § 8 Abs 3 (Todesfall, Zeitraum von drei Jahren), § 8 Abs 4 (Valorisierung; nur die Grenzen der Verordnung 2026 sind eingesetzt),
§ 9 Abs 1 bis 6a (Antrag, Fristen, Dauer, Rückwirkung), § 10 (Meldepflicht; Satz 1 bis 3: Neubemessung und ab wann der neue Betrag ausbezahlt wird), § 11 und § 12 (Einstellung, Rückzahlung, Daten),
§ 14 und Anlage 1 (Übergang vom K-WBFG 2017 und Art. II bis V), LGBl. Nr. 95/2026 Art. I (Kärntner Familienförderungsgesetz).

Stellen ohne Modell:

@nicht-modelliert 20000951/p6/abs7/satz2: Begriff Mensch mit Behinderung: die Zahl dieser Personen ist eine Eingabe.
@nicht-modelliert 20000951/p8/abs2: Verweis auf die Begriffe der Wohn- und Betriebskosten: die Beträge sind Eingaben.
@nicht-modelliert 20000951/p8/abs3: Nach einem Todesfall zählt die bisherige Personenzahl bis zu drei Jahre: die Eingabe `personen` ist die maßgebliche Zahl, die Frist ist noch nicht gerechnet.
@nicht-modelliert 20000951/p8/abs4, 20000951/p8/abs5: Verordnungsermächtigung zur Anpassung der Beträge; verwendet sind die verordneten Grenzen.
@nicht-modelliert 20000951/p9/abs1, 20000951/p9/abs2, 20000951/p9/abs2a, 20000951/p9/abs3, 20000951/p9/abs4: Antrag, Nachweise und Zustimmung der Miteigentümer: Verfahren vor dem Land ohne Wirkung auf die Höhe.
@nicht-modelliert 20000951/p9/abs5, 20000951/p9/abs6, 20000951/p9/abs6a: Entscheidungsfrist von drei Monaten, Zuerkennungsdauer (ein Jahr, befristet bis 24 Monate) und Beginn: noch nicht gerechnet.
@nicht-modelliert 20000951/p9/abs8, 20000951/p9/abs9: Auszahlungsweise und Vereinbarungen über die Auszahlung: ohne Wirkung auf die Höhe.

Mutation (`tools/mutiere.py`): Überlebende sind gleichwertig (`≤` statt `<` an stetigen Grenzen, vertauschte Argumente von `minR`,
der unerreichbare Zweig `none` nach der Prüfung der Personenzahl).

-/

-- Modultabelle: §§ 6 bis 9 K-WBHG (Wohnbeihilfe, Betriebskostenunterstützung, Fünf-Euro-Grenze), Fassungen 2026 und 2027 | `wbAusBetrag_bereich`, `zumutbarWohnBK`

namespace AustrianLawLean.KtnWBHG.Beihilfe

/-! ## Hinweis

Geprüft ist nur die Höhe der Beihilfe. Ob Sie die übrigen Voraussetzungen erfüllen (zum Beispiel Staatsbürgerschaft,
Hauptmiete oder Eigentum, dauerndes Wohnen, Einkommensnachweis), ist nicht geprüft. Die Beträge ändern sich mit dem
1. Jänner 2027, auch für laufende Beihilfen; Antworten für 2028 und später gibt es noch nicht. Für 2026 ist angenommen, dass
Ihr Bewilligungszeitraum 2026 begonnen hat.
-/

open AustrianLawLean.Grundlagen

/-- Angaben zum Antrag. Alle Felder sind Pflichtfelder; keine Voreinstellung. Beträge in Euro, Flächen in m². -/
structure Antrag where
  /-- Zahl der im gemeinsamen Haushalt lebenden Personen, die Antragstellerin oder Antragsteller mitgezählt. -/
  personen : Nat
  /-- § 6 Abs 7 (Fassung 2026): minderjährige haushaltsangehörige Kinder (§ 3 Z 5) und Menschen mit Behinderung; je 200 Euro höhere
      Stufengrenzen. Ob ein Kind mit Behinderung einmal oder zweimal zählt, sagt der Text nicht; die Zahl ist eine Eingabe. -/
  kinderUndBehinderte : Nat
  /-- § 6 Abs 7 Z 1 (Fassung 2027): haushaltsangehörige Kinder (§ 3 Z 5) bis zur Vollendung des 6. Lebensjahres. -/
  kinderUnter6 : Nat
  /-- § 6 Abs 7 Z 2 (Fassung 2027): haushaltsangehörige Kinder ab Vollendung des 6. Lebensjahres. -/
  kinderAb6 : Nat
  /-- § 6 Abs 7 Z 3 und Abs 7a (Fassung 2027): alle haushaltsangehörigen Menschen mit Behinderung, Kinder eingeschlossen (die
      Beträge werden bei Kindern mit Behinderung summiert). -/
  mitBehinderung : Nat
  /-- Tatsächliche Wohnungsgröße in m² (§ 3 Z 2). Muss größer als null sein. -/
  flaeche : Rat
  /-- Hauptmietzins einschließlich USt je Monat (§ 3 Z 3); bei `pauschal` der ganze Pauschalbetrag. -/
  wohnkosten : Rat
  /-- § 6 Abs 5: Der Mietzins ist ein Pauschalbetrag inklusive Betriebskosten und Umsatzsteuer oder einzelne Bestandteile sind
      nicht nachvollziehbar. -/
  pauschal : Bool
  /-- Betriebskosten einschließlich Heizkosten und USt je Monat (§ 3 Z 4), soweit nicht schon im Pauschalbetrag enthalten. -/
  betriebskosten : Rat
  /-- Anderweitige Zuschüsse zur Minderung der Wohn- und Betriebskosten je Monat (§ 8 Abs 1). -/
  zuschuesse : Rat
  /-- Monatliches Familieneinkommen nach § 5 Abs 2 (Eingabe). -/
  einkommen : Rat

/-- Ergebnis für die Wohnbeihilfe. -/
inductive WBAusgang where
  /-- § 6 Abs 1 und 8: Wohnbeihilfe in Euro je Monat, höchstens 500 Euro (ab 2027: 540 Euro), mindestens 5 Euro. -/
  | leistung (euro : Rat)
  /-- § 9 Abs 7: Der Betrag erreicht nicht 5 Euro; dann wird nichts geleistet. -/
  | unterFuenfEuro
  /-- § 6 Abs 4: Der Hauptmietzins übersteigt 11,66 Euro je m²; dann wird keine Wohnbeihilfe gewährt. -/
  | mietzinsZuHoch
  /-- Keine Antwort: Das Jahr ist nicht 2026 oder 2027, oder die Angaben sind unmöglich (negative Beträge, mehr Kinder als
      Personen außer der Antragstellerin oder dem Antragsteller, mehr Menschen mit Behinderung als Personen). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Werte eines Jahres: Faktoren (§§ 6 Abs 2, 7 Abs 2), Höchstbetrag (§ 6 Abs 8) und die Einkommensgrenzen der Verordnung. -/
structure Jahreswerte where
  wohnFaktor : Rat
  bkFaktor : Rat
  hoechstbetrag : Rat
  g1 : Rat
  g2 : Rat
  g3 : Rat
  g4 : Rat
  g5 : Rat

/-- Fassung 2026: 4 und 2,50 Euro, höchstens 500 Euro, Grenzen der Verordnung 2026 § 1.

    @key 20001003/p1/t1, 20001003/p1/z1, 20001003/p1/z2, 20001003/p1/z3, 20001003/p1/z4, 20001003/p1/z5, 20001003/p1/z6 -/
def werte2026 : Jahreswerte := ⟨4, 5 / 2, 500, 1027, 1233, 1438, 1643, 1849⟩

/-- Fassung 2027: 4,30 und 2,70 Euro, höchstens 540 Euro (LGBl. Nr. 95/2026), Grenzen der Verordnung 2027 § 1. -/
def werte2027 : Jahreswerte := ⟨43 / 10, 27 / 10, 540, 1056, 1268, 1478, 1689, 1901⟩

/-- Datumsweiche: die Werte nach dem Jahr des Monats der Beihilfe; sonst keine. -/
def werte (stichtag : Grundlagen.Datum) : Option Jahreswerte :=
  if stichtag.jahr = 2026 then some werte2026 else if stichtag.jahr = 2027 then some werte2027 else none

/-- § 6 Abs 7: Betrag, um den sich die Grenzbeträge erhöhen. 2026: 200 Euro je Kind oder Mensch mit Behinderung; ab 2027:
    400 Euro je Kind bis 6, 200 Euro je Kind ab 6, 200 Euro je Mensch mit Behinderung (Abs 7a: bei Kindern mit Behinderung
    summiert).

    @key 20000951/p6/abs7/satz1 -/
def zuschlag (stichtag : Grundlagen.Datum) (a : Antrag) : Rat :=
  if stichtag.jahr = 2027 then
    400 * (a.kinderUnter6 : Rat) + 200 * (a.kinderAb6 : Rat) + 200 * (a.mitBehinderung : Rat)
  else 200 * (a.kinderUndBehinderte : Rat)

/-- § 6 Abs 2 und 3: förderrelevante Fläche in m². Unter 50 m² zählt 50 m²; höchstens 50 m² für eine Person und 10 m² für jede weitere.
    `none` ohne Person im Haushalt.

    @key 20000951/p6/abs3 -/
def foerderFlaeche (a : Antrag) : Option Rat :=
  if a.personen = 0 then none
  else
    let obergrenze : Rat := 50 + 10 * ((a.personen - 1 : Nat) : Rat)
    let grund : Rat := if a.flaeche < 50 then 50 else a.flaeche
    some (if grund ≤ obergrenze then grund else obergrenze)

/-- Kleinerer der beiden Werte. -/
def minR (a b : Rat) : Rat := if a ≤ b then a else b

/-- Ein Teil des Einkommens zwischen den Grenzen `lo` und `hi` (stetig gerechnet, siehe Kopf). -/
def anteil (e lo hi : Rat) : Rat :=
  if e ≤ lo then 0 else if e ≤ hi then e - lo else hi - lo

/-- § 6 Abs 6 und 7: zumutbare Wohn- und Betriebskosten je Monat; die Anteile sind 0 %, 30 %, 40 %, 50 %, 60 % und 70 %, die
    Grenzen die der Verordnung des Jahres, jeweils um den Zuschlag `v` erhöht.

    @key 20000951/p6/abs6 -/
def zumutbarWohnBK (w : Jahreswerte) (einkommen v : Rat) : Rat :=
  let t1 : Rat := w.g1 + v
  let t2 : Rat := w.g2 + v
  let t3 : Rat := w.g3 + v
  let t4 : Rat := w.g4 + v
  let t5 : Rat := w.g5 + v
  let oberhalb : Rat := if einkommen ≤ t5 then 0 else einkommen - t5
  3 / 10 * anteil einkommen t1 t2 + 4 / 10 * anteil einkommen t2 t3
    + 5 / 10 * anteil einkommen t3 t4 + 6 / 10 * anteil einkommen t4 t5 + 7 / 10 * oberhalb

/-- § 6 Abs 2 und § 8 Abs 1: förderrelevante Wohn- und Betriebskosten je Monat: Fläche mal Wohnkostenfaktor und
    Betriebskostenfaktor, abzüglich der Zuschüsse. Lesart: beide Faktoren gelten für dieselbe Fläche.

    @key 20000951/p6/abs2, 20000951/p8/abs1 -/
def foerderRelevantWB (w : Jahreswerte) (a : Antrag) : Option Rat :=
  (foerderFlaeche a).map (fun f => f * (w.wohnFaktor + w.bkFaktor) - a.zuschuesse)

/-- § 7 Abs 2 und § 8 Abs 1: förderrelevante Betriebskosten je Monat: Fläche mal Betriebskostenfaktor, abzüglich der Zuschüsse.

    @key 20000951/p7/abs2, 20000951/p7/abs3 -/
def foerderRelevantBK (w : Jahreswerte) (a : Antrag) : Option Rat :=
  (foerderFlaeche a).map (fun f => f * w.bkFaktor - a.zuschuesse)

/-- § 6 Abs 4 und 5: der für die Mietzinsgrenze maßgebliche Hauptmietzins; bei Pauschalmiete 61,54 % des vereinbarten Betrags.

    @key 20000951/p6/abs5 -/
def hauptmietzins (a : Antrag) : Rat :=
  if a.pauschal then 6154 / 10000 * a.wohnkosten else a.wohnkosten

/-- Unmögliche Angaben: negative Beträge, keine Person, keine Fläche, mehr Kinder als Personen außer der antragstellenden, mehr
    Menschen mit Behinderung als Personen. -/
def unmoeglich (a : Antrag) : Bool :=
  decide (a.personen = 0 ∨ a.flaeche ≤ 0 ∨ a.wohnkosten < 0 ∨ a.betriebskosten < 0 ∨ a.zuschuesse < 0 ∨ a.einkommen < 0
    ∨ a.personen ≤ a.kinderUnter6 + a.kinderAb6 ∨ a.personen < a.mitBehinderung)

/-- § 6 Abs 4: Grenze des Hauptmietzinses je m² in Cent. -/
def mietzinsGrenzeCent : Nat := 1166

/-- § 9 Abs 7: Ein Betrag unter fünf Euro wird nicht geleistet, sonst höchstens der Betrag selbst.

    @key 20000951/p9/abs7 -/
def wbAusBetrag (roh : Rat) (obergrenze : Rat) : WBAusgang :=
  let betrag : Rat := if roh ≤ obergrenze then roh else obergrenze
  if betrag < 5 then .unterFuenfEuro else .leistung betrag

/-- § 6 Abs 1 bis 8: Wohnbeihilfe je Monat (Monat der Beihilfe `stichtag`). Der Mietzins über 11,66 Euro je m² (§ 6 Abs 4)
    schließt zuerst aus.

    @key 20000951/p6/abs1, 20000951/p6/abs4, 20000951/p6/abs8 -/
def wohnbeihilfe (stichtag : Grundlagen.Datum) (a : Antrag) : WBAusgang :=
  match werte stichtag with
  | none => .nichtGeregelt
  | some w =>
    if unmoeglich a then .nichtGeregelt
    else if hauptmietzins a / a.flaeche > (mietzinsGrenzeCent : Rat) / 100 then .mietzinsZuHoch
    else
      match foerderRelevantWB w a with
      | none => .nichtGeregelt
      | some fwb =>
        let zum := zumutbarWohnBK w a.einkommen (zuschlag stichtag a)
        let tat := a.wohnkosten + a.betriebskosten
        wbAusBetrag (minR (fwb - zum) tat) w.hoechstbetrag

/-- § 7 Abs 1 bis 5: Betriebskostenunterstützung je Monat; die zumutbaren Betriebskosten betragen 38,46 % der zumutbaren Wohn- und
    Betriebskosten, die Höchstgrenze 38,46 % des Höchstbetrags des § 6 Abs 8. Der Aufrufer prüft, dass die Antragstellerin oder der Antragsteller (Mit-)Eigentum, Fruchtgenuss oder ein Wohnrecht hat (§ 4 Abs 1 Z 5); der Kreis ist weiter als Eigentum allein.

    @key 20000951/p7/abs1, 20000951/p7/abs4, 20000951/p7/abs5 -/
def betriebskostenunterstuetzung (stichtag : Grundlagen.Datum) (a : Antrag) : WBAusgang :=
  match werte stichtag with
  | none => .nichtGeregelt
  | some w =>
    if unmoeglich a then .nichtGeregelt
    else
      match foerderRelevantBK w a with
      | none => .nichtGeregelt
      | some fbk =>
        let zum := 3846 / 10000 * zumutbarWohnBK w a.einkommen (zuschlag stichtag a)
        wbAusBetrag (minR (fbk - zum) a.betriebskosten) (3846 / 10000 * w.hoechstbetrag)

/-- Satz: Eine geleistete Wohnbeihilfe liegt zwischen 5 Euro und der Obergrenze im Monat (§ 6 Abs 8). -/
theorem wbAusBetrag_bereich (roh obergrenze x : Rat) (hx : wbAusBetrag roh obergrenze = .leistung x) :
    5 ≤ x ∧ x ≤ obergrenze := by
  unfold wbAusBetrag at hx
  by_cases h5 : (if roh ≤ obergrenze then roh else obergrenze) < 5
  · simp only [h5, ↓reduceIte] at hx
    cases hx
  · simp only [h5, ↓reduceIte] at hx
    cases hx
    exact ⟨Rat.not_lt.mp h5, by split <;> simp_all⟩

/-- Alleinlebende Person ohne Kinder, 45 m², 400 + 100 Euro, 1.000 Euro Einkommen. -/
def musterAllein : Antrag :=
  { personen := 1, kinderUndBehinderte := 0, kinderUnter6 := 0, kinderAb6 := 0, mitBehinderung := 0, flaeche := 45,
    wohnkosten := 400, pauschal := false, betriebskosten := 100, zuschuesse := 0, einkommen := 1000 }

/-- Vierpersonenhaushalt ohne Einkommen, 80 m². -/
def musterVier : Antrag :=
  { personen := 4, kinderUndBehinderte := 0, kinderUnter6 := 0, kinderAb6 := 0, mitBehinderung := 0, flaeche := 80,
    wohnkosten := 800, pauschal := false, betriebskosten := 200, zuschuesse := 0, einkommen := 0 }

/-- Beispiel: Alleinlebende: 2026 zumutbar null, 325 Euro (50 m² mal 6,50 Euro); 2027 350 Euro (50 m² mal 7,00 Euro). -/
example : wohnbeihilfe ⟨2026, 1, 1⟩ musterAllein = .leistung 325 := by decide +kernel
example : wohnbeihilfe ⟨2027, 1, 1⟩ musterAllein = .leistung 350 := by decide +kernel

/-- Grenze der Datumsweiche: Dezember 2026 alt, Jänner 2027 neu; 2025 und 2028 keine Antwort. -/
example : wohnbeihilfe ⟨2026, 12, 31⟩ musterAllein = .leistung 325 := by decide +kernel
example : wohnbeihilfe ⟨2025, 12, 31⟩ musterAllein = .nichtGeregelt := by decide +kernel
example : wohnbeihilfe ⟨2028, 1, 1⟩ musterAllein = .nichtGeregelt := by decide +kernel
example : betriebskostenunterstuetzung ⟨2028, 1, 1⟩ musterAllein = .nichtGeregelt := by decide +kernel

/-- Beispiel: 1.500 Euro Einkommen 2026: die Stufen 1.027 bis 1.233 (30 %), 1.233 bis 1.438 (40 %) und 1.438 bis 1.500 (50 %)
    ergeben 174,80 Euro zumutbar; an der ersten Grenze ist noch nichts zumutbar. -/
example : zumutbarWohnBK werte2026 1500 0 = 1748 / 10 := by decide +kernel
example : zumutbarWohnBK werte2026 1027 0 = 0 := by decide +kernel
example : zumutbarWohnBK werte2027 1056 0 = 0 := by decide +kernel
example : zumutbarWohnBK werte2027 2000 0 = 4496 / 10 := by decide +kernel
example : wohnbeihilfe ⟨2026, 1, 1⟩ { musterAllein with einkommen := 1500 } = .leistung (1502 / 10) := by decide +kernel

/-- Beispiel: 2.000 Euro Einkommen: zumutbar mehr als die förderrelevanten Kosten, in beiden Jahren nichts. -/
example : wohnbeihilfe ⟨2026, 1, 1⟩ { musterAllein with flaeche := 50, einkommen := 2000 } = .unterFuenfEuro := by decide +kernel
example : wohnbeihilfe ⟨2027, 1, 1⟩ { musterAllein with flaeche := 50, einkommen := 2000 } = .unterFuenfEuro := by decide +kernel

/-- Beispiel: Mietzins von 600 Euro auf 45 m² sind mehr als 11,66 Euro je m². -/
example : wohnbeihilfe ⟨2026, 1, 1⟩ { musterAllein with wohnkosten := 600 } = .mietzinsZuHoch := by decide +kernel

/-- Beispiel: 583 Euro auf 50 m² sind genau 11,66 Euro je m², ein Cent mehr ist zu viel. -/
example : wohnbeihilfe ⟨2026, 1, 1⟩ { musterAllein with flaeche := 50, wohnkosten := 583 } = .leistung 325 := by decide +kernel
example : wohnbeihilfe ⟨2026, 1, 1⟩ { musterAllein with flaeche := 50, wohnkosten := 58301 / 100 } = .mietzinsZuHoch := by
  decide +kernel

/-- Beispiel § 6 Abs 5: 600 Euro Pauschalmiete auf 45 m² gelten als 369,24 Euro Hauptmietzins (8,21 Euro je m²); ohne die
    Regel wäre die Grenze überschritten. -/
example : wohnbeihilfe ⟨2026, 1, 1⟩ { musterAllein with wohnkosten := 600, pauschal := true, betriebskosten := 0 }
    = .leistung 325 := by decide +kernel

/-- Beispiel: Die Höchstgrenze greift: 500 Euro 2026, 540 Euro 2027. -/
example : wohnbeihilfe ⟨2026, 1, 1⟩ musterVier = .leistung 500 := by decide +kernel
example : wohnbeihilfe ⟨2027, 1, 1⟩ musterVier = .leistung 540 := by decide +kernel

/-- Beispiel § 6 Abs 7: 2026 verschiebt ein Kind die Stufen um 200 Euro; ab 2027 ein Kind unter 6 um 400 Euro, ein Kind ab 6 um
    200 Euro, ein Kind mit Behinderung zusätzlich um 200 Euro. -/
example : zumutbarWohnBK werte2026 1500 200 = 886 / 10 := by decide +kernel
example : zuschlag ⟨2027, 1, 1⟩ { musterVier with kinderUnter6 := 1, kinderAb6 := 1, mitBehinderung := 1 } = 800 := by
  decide +kernel
example : zuschlag ⟨2026, 1, 1⟩ { musterVier with kinderUndBehinderte := 2, kinderUnter6 := 2 } = 400 := by decide +kernel
example : wohnbeihilfe ⟨2027, 1, 1⟩ { musterVier with einkommen := 2000, kinderAb6 := 1 } = .leistung (2403 / 10) := by
  decide +kernel
example : wohnbeihilfe ⟨2027, 1, 1⟩ { musterVier with einkommen := 2000, kinderUnter6 := 1 } = .leistung (3514 / 10) := by
  decide +kernel

/-- Beispiel Betriebskostenunterstützung: 125 Euro förderrelevant, 38,46 % von 174,80 Euro zumutbar: 57,77192 Euro (2026). -/
example : betriebskostenunterstuetzung ⟨2026, 1, 1⟩ { musterAllein with flaeche := 50, einkommen := 1500 }
    = .leistung (5777192 / 100000) := by decide +kernel
/-- 2027: 135 Euro förderrelevant (50 m² mal 2,70), 38,46 % von 158,60 Euro zumutbar: 74,00244 Euro. -/
example : betriebskostenunterstuetzung ⟨2027, 1, 1⟩ { musterAllein with flaeche := 50, einkommen := 1500 }
    = .leistung (7400244 / 100000) := by decide +kernel

/-- Beispiel: Die Grenze von fünf Euro: 4,99 Euro werden nicht geleistet, 5 Euro schon. -/
example : wbAusBetrag (499 / 100) 500 = .unterFuenfEuro := by decide +kernel
example : wbAusBetrag 5 500 = .leistung 5 := by decide +kernel

/-- Unmögliche Angaben: ein negativer Zuschuss würde die Beihilfe erhöhen. -/
example : wohnbeihilfe ⟨2026, 1, 1⟩ { musterAllein with zuschuesse := -100 } = .nichtGeregelt := by decide +kernel
example : wohnbeihilfe ⟨2026, 1, 1⟩ { musterAllein with einkommen := -1 } = .nichtGeregelt := by decide +kernel
example : wohnbeihilfe ⟨2026, 1, 1⟩ { musterAllein with wohnkosten := -1 } = .nichtGeregelt := by decide +kernel
example : wohnbeihilfe ⟨2026, 1, 1⟩ { musterAllein with betriebskosten := -1 } = .nichtGeregelt := by decide +kernel
example : wohnbeihilfe ⟨2027, 1, 1⟩ { musterAllein with kinderUnter6 := 1 } = .nichtGeregelt := by decide +kernel
example : wohnbeihilfe ⟨2027, 1, 1⟩ { musterAllein with mitBehinderung := 2 } = .nichtGeregelt := by decide +kernel
example : wohnbeihilfe ⟨2026, 1, 1⟩ { musterAllein with personen := 0 } = .nichtGeregelt := by decide +kernel
example : wohnbeihilfe ⟨2026, 1, 1⟩ { musterAllein with flaeche := 0 } = .nichtGeregelt := by decide +kernel

/-- Alle Einkommensstufen: 2.000 Euro ergeben 2026 zumutbar 475,60 Euro. -/
example : zumutbarWohnBK werte2026 2000 0 = 4756 / 10 := by decide +kernel
example : zuschlag ⟨2027, 1, 1⟩ { musterVier with personen := 6, kinderUnter6 := 2, kinderAb6 := 2, mitBehinderung := 2 } = 1600 := by
  decide +kernel

/-- Fläche: höchstens 50 m² für eine Person und 10 m² mehr je weiterer, mindestens 50 m². -/
example : foerderFlaeche { musterAllein with flaeche := 100 } = some 50 := by decide +kernel
example : foerderFlaeche { musterAllein with personen := 3, flaeche := 100 } = some 70 := by decide +kernel
example : foerderFlaeche { musterAllein with flaeche := 99 / 2 } = some 50 := by decide +kernel
example : foerderFlaeche { musterAllein with personen := 2, flaeche := 101 / 2 } = some (101 / 2) := by decide +kernel

example : foerderFlaeche { musterAllein with personen := 2, flaeche := 40 } = some 50 := by decide +kernel

/-- Zuschüsse werden abgezogen. -/
example : foerderRelevantWB werte2026 { musterAllein with zuschuesse := 50 } = some 275 := by decide +kernel
example : foerderRelevantBK werte2026 { musterAllein with zuschuesse := 50 } = some 75 := by decide +kernel
/-- § 6 Abs 5: 61,54 % der Pauschalmiete. -/
example : hauptmietzins { musterAllein with wohnkosten := 10000, pauschal := true } = 6154 := by decide +kernel

/-- Grenzen der unmöglichen Angaben. -/
example : unmoeglich { musterAllein with flaeche := 1, wohnkosten := 0, mitBehinderung := 1 } = false := by decide +kernel
example : unmoeglich { musterAllein with personen := 2, kinderAb6 := 2 } = true := by decide +kernel
example : betriebskostenunterstuetzung ⟨2026, 1, 1⟩ { musterAllein with zuschuesse := -1 } = .nichtGeregelt := by decide +kernel

/-- § 7: die Obergrenze ist 38,46 % des Höchstbetrags, 2026 also 192,30 Euro. -/
example : betriebskostenunterstuetzung ⟨2026, 1, 1⟩ musterVier = .leistung (1923 / 10) := by decide +kernel

end AustrianLawLean.KtnWBHG.Beihilfe
