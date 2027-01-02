import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiergesundheitsfonds-Verordnung 2023 (Vorarlberg, TGF-VO): Beiträge, Mindestalter und Sonderbeträge

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer 20001721, in Kraft seit dem 1. Jänner 2023 (§ 12 Abs 1). Gelesen wurden der
Gesamttext in der Fassung vom 2. Jänner 2027 sowie § 3 (`LVB40043176`), § 4 (`LVB40043177`) und § 6 (`LVB40043179`).

## Geltungsbeginn

Die Verordnung gilt seit dem 1. Jänner 2023 (§ 12 Abs 1). Die Verordnung von 2002 (ABl. Nr. 8/2002) ist nach § 12 Abs 2 außer Kraft
und nicht modelliert. Die Funktionen `beitragFuer`, `entschaedigungsAltGenug` und `piRinderZusatzCent` antworten für Daten vor
`geltungAb` nicht (`none`); die Fassungen der §§ 3, 4 und 6 sind seit diesem Tag ohne frühere Fassung dieser Paragraphen
im RIS.

Modelliert sind die Sätze, die über einen Betrag, ein Alter oder einen Anteil entscheiden:

* § 3 (Beitrag pro Tier und Jahr, Mindestalter für den Beitrag),
* § 4 (Mindestalter für die Entschädigung),
* § 6 Abs 1 (Zusatzentschädigung für persistent infizierte Rinder bis zu acht Monaten),
* § 6 Abs 3 und 4 (Paratuberkulose: Anteil am geschätzten Tierwert).

Der Stichtag des § 2 Abs 2 (1. April) steht als Funktion `beitragsStichtag`; der Aufrufer gibt den Stichtag an. Die Zählung der
Tiere (§ 2 Abs 1, Tierlisten) ist Eingabe.

## Nicht modelliert

Mit Begründung:

@nicht-modelliert 20001721/p1: Katalog der Tierkrankheiten je Tierart; seine Rechtsfolge liegt in § 2 Abs 2 lit b TGFG, ohne eigenen Betrag.
@nicht-modelliert 20001721/p2/abs1: Zählung der Tiere (Kennzeichnungssysteme, Mehrfachantrag-Tierlisten) ist Eingabe, kein Rechtssatz mit Zahl oder Frist.
@nicht-modelliert 20001721/p5: Verweigerung der Gesundheitsmaßnahmen als Tatsache; ihre Folge (keine Entschädigung nach § 5) ist im TGFG als Eingabe `verordnungGreift` der Entschädigung erfasst.
@nicht-modelliert 20001721/p6/abs2: Notschlachtung: Entschädigung in Höhe des entgangenen Schlachterlöses, höchstens 75 % des Tierwertes; der Schlachterlös steht nicht im Gesetz, und die Höchstgrenze ist noch nicht als Satz gebaut.
@nicht-modelliert 20001721/p7: Einberufung, Antragsrecht, Fristen der Sitzungen des Kuratoriums; keine Rechtsfolge für Beitrag oder Entschädigung.
@nicht-modelliert 20001721/p8: Videokonferenz und Umlaufbeschluss; Organisation.
@nicht-modelliert 20001721/p9: Niederschrift; Organisation.
@nicht-modelliert 20001721/p10: Sitzungsgeld der Mitglieder; kein Beitrag und keine Entschädigung des Fonds-Zwecks.
@nicht-modelliert 20001721/p11: Gemeinnützigkeit des Fonds; Zweckbindung ohne Betrag.
@nicht-modelliert 20001721/p12/abs2: Außerkrafttreten der Verordnung von 2002; nur als Grenze erwähnt.

Verwandte Verordnungen des Landes, die nicht gelesen sind und Entschädigungen bei Tuberkulose ändern könnten: die
Tuberkulose-Reihenuntersuchungsverordnung (Landesrecht, Gesetzesnummer 20000392), die Verordnung des Landeshauptmannes über die
Bekämpfung der Tuberkulose der Rinder (20000584) und die Verordnung über die periodische Untersuchung von Rindern (20000582). Die
Funktionen unterscheiden nicht nach Krankheit; die Aussagen zu Tierverlusten gelten für Tuberkulose deshalb nur, soweit diese
Verordnungen nicht eingreifen (nicht gelesen).

## Lesarten

* **Monate.** „ab einem halben Jahr“, „ein Jahr“ und „drei Monate“ sind vollendete Monate, gezählt mit `Datum.plusMonate` (Monatsende
  wie in `Grundlagen/Datum.lean`). Ein Tier ist am Tag, an dem es das Alter erreicht, bereits alt genug (Beginn des Geburtstags).
  Das ist eine Lesart nach § 902 ABGB, kein Wort der Verordnung.
* **„Bis zu acht Monaten“** (§ 6 Abs 1) heißt: am Feststellungstag nicht älter als acht Monate; der Tag, an dem das Tier acht
  Monate alt wird, gehört noch dazu. Die Gegenlesart (schon mit Vollendung des achten Monats nicht mehr „bis zu“) ist nicht gewählt.
* **Schweigen.** Sagt die Verordnung für ein Tier (Alter, Fall) nichts, ist das Ergebnis `none` („nicht geregelt“), nie 0 oder
  „kein Anspruch“.

## Rechtsprechung

Keine. Die Suche im RIS nach dem Titel „Tiergesundheitsfonds-Verordnung“ (Vwgh, Lvwg, Vfgh) ergab keine Rechtssätze zu dieser Verordnung
(Abruf 1. Jänner 2027). Die Sätze dieses Moduls stützen sich auf den Wortlaut.

## Befunde

* **Lücke bei Schweinen und Geflügel (offen, kein Betrag).** § 2 Abs 1 des Tiergesundheitsfondsgesetzes erfasst Schweine und Geflügel
  als Tiere, § 10 Abs 3 dieses Gesetzes verlangt die Beitragshöhe je Tierart, und § 10 Abs 1 verpflichtet die Halter zu Beiträgen für
  ihre Tiere. § 3 der Verordnung nennt aber nur Rinder, Einhufer, Schafe und Ziegen. Ob für Schweine und Geflügel kein Beitrag anfällt,
  sagt der Text nicht; das Modell nennt dafür keinen Wert.
* **Rinder unter einem halben Jahr:** Der Beitrag ist für sie nicht genannt (`none`); die Verordnung sagt nicht, dass sie beitragsfrei sind.
* **Ungleiche Altersgrenzen:** Schafe und Ziegen sind ab drei Monaten entschädigungsfähig (§ 4), zahlen aber erst ab einem Jahr Beitrag
  (§ 3). Das ist ein Unterschied der Regelungen, kein Widerspruch.
* **Paratuberkulose:** Abs 3 und Abs 4 treffen verschiedene Tatsachen (das Tier selbst, der Bestand). Die Vorrangregel „bleiben davon
  unberührt“ ist als „Abs 3 geht vor“ gelesen. Der Dreijahreszeitraum ist Tatsache und Eingabe des Aufrufers.
-/
-- Modultabelle: TGF-VO §§ 3, 4, 6 Abs 1, 3, 4 (Beitrag, Mindestalter, Sonderbeträge, Paratuberkulose) | `beitragFuer`, `paratuberkuloseAnteil`

namespace AustrianLawLean.TGFVO

open AustrianLawLean.Grundlagen

/-- Die Tierarten, für die die Verordnung Beitrag, Mindestalter oder Sonderbetrag nennt (§ 3 lit a bis d, § 4 lit a bis d).
Schweine und Geflügel (§ 2 Abs 1 Tiergesundheitsfondsgesetz) kommen in § 3 und § 4 nicht vor; siehe den Abschnitt „Befunde“. -/
inductive Tierart where
  | rind
  | einhufer
  | schaf
  | ziege
  deriving DecidableEq, Repr

/-- § 3 lit a bis d: Beitrag pro Tier und Jahr in Cent (Rinder 1,80 Euro, Einhufer 80 Cent, Schafe 50 Cent, Ziegen 80 Cent). -/
def beitragCent : Tierart → Nat
  | .rind => 180
  | .einhufer => 80
  | .schaf => 50
  | .ziege => 80

/-- § 3 lit a bis d: das Mindestalter für den Beitrag in Monaten. Rinder „ab einem halben Jahr“ (sechs Monate), die übrigen
„ab einem Jahr“ (zwölf Monate). -/
def beitragsAlterMonate : Tierart → Nat
  | .rind => 6
  | .einhufer => 12
  | .schaf => 12
  | .ziege => 12

/-- § 4 lit a bis d: das Mindestalter für eine Entschädigung bei Verlust in Monaten. Rinder, Schafe und Ziegen drei Monate,
Einhufer ein Jahr. -/
def entschaedigungsAlterMonate : Tierart → Nat
  | .rind => 3
  | .einhufer => 12
  | .schaf => 3
  | .ziege => 3

/-- Inkrafttreten der Verordnung (§ 12 Abs 1): Ab diesem Tag gelten die gelesenen Fassungen; davor antwortet das Modell nicht.
@key 20001721/p12/abs1 -/
def geltungAb : Datum := ⟨2023, 1, 1⟩

/-- Hat das Tier, das am `geb` geboren ist, am `stichtag` mindestens `n` vollendete Monate? Ab dem Tag, an dem `Datum.plusMonate`
den Tag ergibt, gilt die Grenze als erreicht (Lesart, siehe Kopf). -/
def mindestalterMonate (geb stichtag : Datum) (n : Nat) : Bool :=
  Datum.le (Datum.plusMonate geb n) stichtag

/-- § 2 Abs 2: Stichtag für die Zählung der beitragspflichtigen Tiere ist jeweils der 1. April des Beitragsjahres.
@key 20001721/p2/abs2 -/
def beitragsStichtag (jahr : Nat) : Datum := ⟨jahr, 4, 1⟩

/-- @key 20001721/p3
§ 3 mit § 2 Abs 2: der Beitrag eines Tieres am Stichtag, den der Aufrufer angibt (nach § 2 Abs 2 der 1. April, `beitragsStichtag`),
wenn das Tier das Mindestalter des § 3 erreicht hat. Ist es jünger, nennt die Verordnung keinen Betrag: das Ergebnis ist `none`
(nicht geregelt, nicht „kein Beitrag“). Für Schweine und Geflügel gibt es keinen Betrag, deshalb ist die Funktion auf die vier
Tierarten beschränkt. Vor `geltungAb` ist das Ergebnis `none`. -/
def beitragFuer (t : Tierart) (geb stichtag : Datum) : Option Nat :=
  if Datum.le geltungAb stichtag && mindestalterMonate geb stichtag (beitragsAlterMonate t) then some (beitragCent t) else none

/-- @key 20001721/p4
§ 4: Ist ein Tier, das am `geb` geboren ist, am Tag des Verlustes `verlust` alt genug für eine Entschädigung? Vor `geltungAb`
ist das Ergebnis `none` (die frühere Verordnung ist nicht modelliert); danach prüft die Funktion das Alter. -/
def entschaedigungsAltGenug (t : Tierart) (geb verlust : Datum) : Option Bool :=
  if Datum.le geltungAb verlust then some (mindestalterMonate geb verlust (entschaedigungsAlterMonate t)) else none

/-- @key 20001721/p6/abs1
§ 6 Abs 1: Zusatzentschädigung von 100 Euro (10 000 Cent) für persistent infizierte Rinder (PI-Rinder) bis zu acht Monaten,
die im Rahmen der BVD/MD-Untersuchungen festgestellt und nach der BVD-Verordnung ausgemerzt werden. Die Zusatzentschädigung
kommt zu den Entschädigungen aus Bundesmitteln hinzu. `none`: Abs 1 erfasst den Fall nicht (keine Aussage über die übrige
Entschädigung). Die Eingaben `piFestgestellt` und `ausgemerzt` sind Tatsachen. Ob das Mindestalter des § 4 (drei Monate) daneben
gilt, nennt die Verordnung nicht; das Modell setzt es nicht voraus (Gegenlesart: offen). -/
def piRinderZusatzCent (geb feststellung : Datum) (piFestgestellt ausgemerzt : Bool) : Option Nat :=
  if Datum.le geltungAb feststellung && piFestgestellt && ausgemerzt && Datum.le feststellung (Datum.plusMonate geb 8) then some 10000 else none

/-- @key 20001721/p6/abs3
@key 20001721/p6/abs4
§ 6 Abs 3 und 4: Anteil am geschätzten Tierwert bei Verlust wegen Paratuberkulose von Rindern, Schafen oder Ziegen.
* Abs 3: Das Tier selbst ist innerhalb von drei Jahren vor der Feststellung von klinischen Anzeichen aus einem Bestand
  zugegangen, der nicht dem Überwachungsprogramm (Paratuberkulose-Verordnung) unterliegt: `some 0`.
* Abs 4: Der Bestand wurde in diesen drei Jahren durch solche Zugänge ergänzt: `some (1/2)` (50 %). Abs 3 „bleiben davon
  unberührt“: Der Zugang des Tieres selbst geht vor.
* Sonst sagt § 6 nichts: `none` (dann gilt die allgemeine Entschädigung des § 13 Abs 4 TGFG).
Die Eingaben sind Tatsachen, die der Aufrufer bestimmt (Zeitraum von drei Jahren vor der Feststellung der Anzeichen). Für Einhufer nennt die
Verordnung keine Paratuberkulose-Regel, und vor `geltungAb` gilt sie nicht: beides `none`. -/
def paratuberkuloseAnteil (t : Tierart) (verlust : Datum) (tierZugangInnerhalb bestandErgaenztInnerhalb : Bool) : Option Rat :=
  if t == .einhufer || !(Datum.le geltungAb verlust) then none
  else if tierZugangInnerhalb then some 0
  else if bestandErgaenztInnerhalb then some (1 / 2)
  else none

/-! ## Beispiele und Sätze -/

/-- Beispiel: Ein Rind wird am 1. Jänner 2020 geboren. Am Stichtag 1. April 2026 ist es sechs Monate oder älter, der Beitrag
beträgt 1,80 Euro (180 Cent). -/
example : beitragFuer .rind ⟨2020, 1, 1⟩ (beitragsStichtag 2026) = some 180 := by decide

/-- Grenzfall „ab einem halben Jahr“: Am 1. Juli ist ein am 1. Jänner geborenes Rind genau sechs Monate alt, am 30. Juni noch nicht
(der Stichtag ist hier frei gewählt, nicht der 1. April). -/
example : beitragFuer .rind ⟨2026, 1, 1⟩ ⟨2026, 7, 1⟩ = some 180 ∧
    beitragFuer .rind ⟨2026, 1, 1⟩ ⟨2026, 6, 30⟩ = none := by decide

/-- Vor `geltungAb` gibt es keine Antwort, auch nicht für ein älteres Rind (Verordnung von 2002 nicht modelliert). -/
example : beitragFuer .rind ⟨2010, 1, 1⟩ ⟨2020, 4, 1⟩ = none := by decide

/-- Nicht-Leerheit der Sätze über die Entschädigung: Ein Schaflamm, das am 1. Jänner 2026 geboren ist, ist am 1. April 2026
für eine Entschädigung alt genug (drei Monate); für den Beitrag (zwölf Monate) nennt die Verordnung am Stichtag keinen Betrag
(`none`, nicht geregelt). -/
example : entschaedigungsAltGenug .schaf ⟨2026, 1, 1⟩ ⟨2026, 4, 1⟩ = some true ∧
    beitragFuer .schaf ⟨2026, 1, 1⟩ (beitragsStichtag 2026) = none := by decide

/-- Einhufer: Entschädigung erst ab einem Jahr (§ 4 lit b); am 31. Mai 2026, einen Tag vor dem ersten Geburtstag, nicht, am 1. Juni 2026 ja. -/
example : entschaedigungsAltGenug .einhufer ⟨2025, 6, 1⟩ ⟨2026, 5, 31⟩ = some false ∧
    entschaedigungsAltGenug .einhufer ⟨2025, 6, 1⟩ ⟨2026, 6, 1⟩ = some true ∧
    entschaedigungsAltGenug .rind ⟨2010, 1, 1⟩ ⟨2022, 12, 31⟩ = none := by decide

/-- § 6 Abs 1: Ein PI-Rind, am 15. Jänner 2026 geboren, ist am 15. September 2026 (acht Monate) noch „bis zu acht Monaten“
alt; am 16. September nicht mehr. -/
example : piRinderZusatzCent ⟨2026, 1, 15⟩ ⟨2026, 9, 15⟩ true true = some 10000 ∧
    piRinderZusatzCent ⟨2026, 1, 15⟩ ⟨2026, 9, 16⟩ true true = none := by decide

/-- Paratuberkulose: Der Zugang des Tieres selbst (Abs 3) ergibt null, auch wenn der Bestand ergänzt wurde; ohne beide
Tatsachen sagt § 6 nichts. -/
example : paratuberkuloseAnteil .rind ⟨2026, 1, 1⟩ true true = some 0 ∧
    paratuberkuloseAnteil .rind ⟨2026, 1, 1⟩ false true = some (1 / 2) ∧
    paratuberkuloseAnteil .rind ⟨2026, 1, 1⟩ false false = none ∧
    paratuberkuloseAnteil .einhufer ⟨2026, 1, 1⟩ true true = none ∧
    paratuberkuloseAnteil .rind ⟨2022, 12, 31⟩ true true = none := by
  refine ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Der Zugang des Tieres geht vor: Ist die Abs-3-Tatsache erfüllt, gibt das Ergebnis 0 unabhängig davon, ob der Bestand
ergänzt wurde (Satz zur Vorrangregel des Abs 4: „bleiben davon unberührt“). -/
theorem tierZugang_geht_vor (b : Bool) : paratuberkuloseAnteil .rind ⟨2026, 1, 1⟩ true b = some 0 := by
  cases b <;> rfl

end AustrianLawLean.TGFVO
