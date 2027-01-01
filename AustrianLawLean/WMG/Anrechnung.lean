import AustrianLawLean.WMG.Mindeststandards

/-!
# Wiener Mindestsicherung: Einkommen, Vermögen, Anspruch (§§ 4, 10, 12 WMG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, für die WMG-VO 2027 am 1. Jänner 2027, CC BY 4.0. Wiener Mindestsicherungsgesetz (WMG,
Gesetzesnummer 20000246) § 4 (`LWI40012397`), § 10 (`LWI40017624`), § 12 (`LWI40017904`); WMG-VO 2026
(Gesetzesnummer 20000740) Art. 1 § 3 (`LWI40017916`); WMG-VO 2027 (LGBl. für Wien Nr. 54/2026, Gesetzesnummer
20000764) Art. 1 § 3 (`LWI40018502`).

Zitate:
* **§ 4 Abs 1 WMG:** „Anspruch auf Leistungen der Wiener Mindestsicherung hat, wer 1. zum
  anspruchsberechtigten Personenkreis (§ 5 Abs. 1 und 2) gehört, 2. seinen Lebensmittelpunkt in Wien hat,
  sich tatsächlich in Wien aufhält und seinen Lebensunterhalt in Wien bestreiten muss, 3. die in § 3
  definierten Bedarfe nicht durch den Einsatz seiner Arbeitskraft, mit eigenen Mitteln oder durch Leistungen
  Dritter abdecken kann, 4. einen Antrag stellt und am Verfahren und während des Bezuges von Leistungen der
  Bedarfsorientierten Mindestsicherung entsprechend mitwirkt.“
* **§ 10 Abs 1 WMG** (Auszug): „Bei der Berechnung der Mindestsicherung des Lebensunterhalts und Wohnbedarfs
  von mehreren Personen, die eine Bedarfsgemeinschaft bilden, erfolgt die Bemessung für die
  Bedarfsgemeinschaft. Dabei ist auf die Summe der heranzuziehenden Mindeststandards die Summe der
  Einkommen aller anspruchsberechtigten Personen der Bedarfsgemeinschaft anzurechnen, sofern nicht § 7 Abs.
  3 anzuwenden ist. Das Einkommen eines Elternteils, einer Ehegattin, eines Ehegatten, einer eingetragenen
  Partnerin, eines eingetragenen Partners, einer Lebensgefährtin oder eines Lebensgefährten, die nicht
  anspruchsberechtigt sind, ist jeweils in dem Maß anzurechnen, das 70 vH des Ausgleichszulagenrichtsatzes
  nach § 293 Abs. 1 lit. a sublit. bb ASVG abzüglich des Beitrages für die Krankenversicherung übersteigt.“
* **§ 10 Abs 6 Z 1 WMG** (Auszug): „Von der Anrechnung ausgenommen sind: 1. Leistungen nach dem
  Familienlastenausgleichsgesetz 1967 […]“
* **§ 11 WMG** (`LWI40012418`): „Sonderzahlungen (Urlaubs- und Weihnachtsgeld) aus eigener Erwerbstätigkeit
  sind bei der Bemessung von Leistungen zur Deckung des Lebensunterhalts und Wohnbedarfs von der Anrechnung
  ausgenommen.“
* **§ 12 Abs 1 WMG:** „Auf die Summe der Mindeststandards ist das verwertbare Vermögen von
  anspruchsberechtigten Personen der Bedarfsgemeinschaft anzurechnen.“
* **§ 12 Abs 3 Z 4 und 5 WMG:** „4. unbewegliches Vermögen, wenn dieses zur Deckung des angemessenen
  Wohnbedarfs der Bedarfsgemeinschaft oder der unterhaltsberechtigten Angehörigen der anspruchsberechtigten
  Person dient oder, wenn dieses aus rechtlichen oder tatsächlichen Gründen nicht verwertet werden kann; 5.
  verwertbares Vermögen nach Abs. 2 bis zu einem Freibetrag in Höhe des Sechsfachen des Mindeststandards
  nach § 8 Abs. 2 Z 1 pro anspruchsberechtigter Person der Bedarfsgemeinschaft (Vermögensfreibetrag)“
* **WMG-VO 2026 Art. 1 § 3:** „Als Vermögensfreibetrag sind EUR 7.379,34 pro anspruchsberechtigter Person
  der Bedarfsgemeinschaft zu berücksichtigen.“
* **WMG-VO 2027 Art. 1 § 3:** „Als Vermögensfreibetrag sind EUR 7.622,88 pro anspruchsberechtigter Person
  der Bedarfsgemeinschaft zu berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt wie in `Mindeststandards.lean` (`ris.py judikatur "WMG §8" --gericht Lvwg`); zu §§ 10 und 12
keine eigene Abfrage. Zur Anrechnung des Einkommens unterhaltspflichtiger Angehöriger im Grundsatzgesetz
(§ 7 Abs 1 SHG-G) hat der VfGH am 5. März 2026 entschieden (G 134/2025 u. a.,
`ECLI:AT:VFGH:2026:G134.2025`; Leitsatz: »verfassungskonforme Interpretation der Anrechnung von (nur) die
Bemessungsgrundlage übersteigenden Einkommensteilen eines unterhaltspflichtigen Angehörigen auf die
Sozialhilfeleistung«). `partnerAnrechnung` rechnet nur die Schwelle von 70 % und bildet weitere
Unterhaltspflichten des Partners nicht ab; ob § 10 Abs 1 WMG darüber hinaus anzupassen ist, ist hier nicht
geprüft.

## Befunde

* **Vermögensfreibetrag sechsfach (`vermoegensfreibetrag_sechsfach`, `vermoegensfreibetrag2027_sechsfach`):** Die
  Beträge der Verordnungen (7 379,34 Euro 2026, 7 622,88 Euro 2027) sind genau das Sechsfache des Mindeststandards
  nach Z 1 (1 229,89 und 1 270,48 Euro). Mit 8 000 Euro Ersparnissen liegt eine alleinstehende Person 2026 um 620,66
  Euro, 2027 um 377,12 Euro darüber (`acht_tausend_ueber_freibetrag`).
* **Freibetrag je Person (`freibetrag_waechst_mit_personen`):** Er wächst mit der Zahl der
  anspruchsberechtigten Personen der Bedarfsgemeinschaft.
* **Partnereinkommen (`partner_anrechnung`):** Das Einkommen eines nicht anspruchsberechtigten Partners
  zählt nur über 70 % des Mindeststandards nach Z 1 (2026 860,92 Euro, 2027 889,33 Euro; abgerundet, weil das Gesetz
  nicht rundet; die Verordnung 2027 nennt als Mindeststandard für das Paar kaufmännisch gerundet 889,34 Euro), und nie mehr, als es beträgt.
* **Ehrlicher Ausgang (`Ausgang`):** Liegt das Vermögen über dem Freibetrag, rechnet das Modell keinen
  Betrag aus, sondern meldet `vermoegenUeberFreibetrag`; das Gesetz sagt nur, das verwertbare Vermögen sei auf die
  Summe der Mindeststandards anzurechnen (§ 12 Abs 1).

**Annahmen:** `anspruch` nimmt Freibetrag, Summe der Mindeststandards, Zahl der anspruchsberechtigten Personen und
Einkommen als Parameter; `anspruchAm` leitet Freibetrag, Mindeststandards und Zuschläge für den Behindertenpass aus
dem Tag ab (2026 und 2027). Die Voraussetzungen des § 4 Abs 1 sind ein Bool je Ziffer.

## Nicht modelliert

* Welche Einkommen im Einzelnen zählen (§ 10 Abs 2 bis 6 bis auf Familienleistungen und Sonderzahlungen),
  fiktive Anrechnung (Abs 5), Unterhalt (§ 7 Abs 3 und 4), Sonderfälle wie die Ausnahmen vom
  Vermögen nach § 12 Abs 3 Z 1 bis 4 und 6, Zuerkennung gegen Sicherstellung (§ 13).
* Höhe der Anrechnung des Vermögens über dem Freibetrag, Mitwirkungspflichten, Kürzungen (§§ 14, 15).
* Die Mietbeihilfe in der Fünf-Euro-Schwelle des § 4 Abs 2 („einschließlich Mietbeihilfe“): `anspruch` rechnet ohne
  sie; die Zusammenrechnung mit Mietbeihilfe steht in `WMG.Gesamtleistung` (`anspruch_ohne_mietbeihilfe`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 10, 12 WMG, WMG-VO 2026 und 2027 (Einkommen, Vermögensfreibetrag) | `vermoegensfreibetrag_sechsfach`, `partner_anrechnung`, `ohne_voraussetzung_kein_anspruch`, `anspruch_jahreswechsel_2027`

namespace AustrianLawLean.WMG.Anrechnung

open Mindeststandards
open AustrianLawLean.Grundlagen (Datum)

/-- § 4 Abs 1 WMG: Allgemeine Anspruchsvoraussetzungen, eine je Ziffer. -/
structure Voraussetzungen where
  /-- Z 1: Zum anspruchsberechtigten Personenkreis gehörig (§ 5 Abs 1 und 2). -/
  personenkreis : Bool := true
  /-- Z 2: Lebensmittelpunkt und tatsächlicher Aufenthalt in Wien. -/
  lebensmittelpunktWien : Bool := true
  /-- Z 3: Der Bedarf ist nicht aus Arbeitskraft, eigenen Mitteln oder Leistungen Dritter gedeckt. -/
  bedarfUngedeckt : Bool := true
  /-- Z 4: Antrag gestellt und Mitwirkung. -/
  antragUndMitwirkung : Bool := true
  deriving DecidableEq, Repr

/-- Alle vier Voraussetzungen des § 4 Abs 1 WMG erfüllt. -/
def Voraussetzungen.alle (v : Voraussetzungen) : Bool :=
  v.personenkreis && v.lebensmittelpunktWien && v.bedarfUngedeckt && v.antragUndMitwirkung

/-- § 12 Abs 3 Z 5 WMG: Vermögensfreibetrag je anspruchsberechtigter Person, das Sechsfache des
    Mindeststandards nach Z 1, in Cent. -/
def vermoegensfreibetrag (mindeststandardZ1 : Nat) : Nat := 6 * mindeststandardZ1

/-- WMG-VO 2026 Art. 1 § 3: Vermögensfreibetrag je Person in Cent (7 379,34 Euro). -/
def vermoegensfreibetrag2026 : Nat := 737934

/-- WMG-VO 2027 Art. 1 § 3: Vermögensfreibetrag je Person in Cent (7 622,88 Euro). -/
def vermoegensfreibetrag2027 : Nat := 762288

/-- Vermögensfreibetrag je Person am Tag `am` (2026 und 2027), sonst `none`. -/
def vermoegensfreibetragAm (am : Datum) : Option Nat :=
  if am.jahr = 2026 then some vermoegensfreibetrag2026
  else if am.jahr = 2027 then some vermoegensfreibetrag2027
  else none

/-- § 12 Abs 3 Z 5 WMG: Freibetrag der Bedarfsgemeinschaft mit `personen` anspruchsberechtigten
    Personen bei dem Betrag `proPerson` je Person, in Cent. -/
def freibetragGesamt (proPerson personen : Nat) : Nat := personen * proPerson

/-- § 10 Abs 1 letzter Satz WMG: Einkommen eines nicht anspruchsberechtigten Partners oder Elternteils
    wird nur über 70 % des Mindeststandards nach Z 1 angerechnet (abgerundet auf ganze Cent). -/
def partnerAnrechnung (mindeststandardZ1 partnereinkommen : Nat) : Nat :=
  partnereinkommen - mindeststandardZ1 * 700 / 1000

/-- § 10 Abs 1 letzter Satz WMG mit dem Mindeststandard nach Z 1 des Tages `am`; außerhalb 2026 und 2027 `none`. -/
def partnerAnrechnungAm (am : Datum) (partnereinkommen : Nat) : Option Nat :=
  (mindeststandardAm am .alleinstehend).map (partnerAnrechnung · partnereinkommen)

/-- Ergebnis der Berechnung für eine Bedarfsgemeinschaft. -/
inductive Ausgang where
  /-- Eine Voraussetzung des § 4 Abs 1 fehlt. -/
  | keinAnspruch
  /-- Das verwertbare Vermögen übersteigt den Vermögensfreibetrag um `ueberschuss` Cent; das Modell
      rechnet die Anrechnung nach § 12 Abs 1 nicht aus. -/
  | vermoegenUeberFreibetrag (ueberschuss : Nat)
  /-- Das Einkommen deckt den Mindeststandard, oder der Unterschied liegt unter fünf Euro (§ 4 Abs 2), gerechnet ohne
      Mietbeihilfe (mit ihr siehe `WMG.Gesamtleistung.offen_gdw`). -/
  | keineLeistung
  /-- Monatliche Mindestsicherung in Cent. -/
  | monatlich (cent : Nat)
  deriving DecidableEq, Repr

/-- § 4 Abs 1 und 2, § 10 Abs 1, § 12 Abs 1 und 3 Z 5 WMG: Anspruch einer Bedarfsgemeinschaft.
    `summeMindeststandards` und `summeEinkommen` sind die Summen über die anspruchsberechtigten Personen,
    `personen` ihre Zahl, `vermoegen` das verwertbare Vermögen (ohne die Ausnahmen des § 12 Abs 3 Z 1 bis
    4), `proPerson` der Vermögensfreibetrag je Person der anzuwendenden Verordnung, alles in Cent. -/
def anspruch (proPerson : Nat) (v : Voraussetzungen)
    (summeMindeststandards summeEinkommen personen vermoegen : Nat) : Ausgang :=
  if !v.alle then .keinAnspruch
  else if freibetragGesamt proPerson personen < vermoegen then
    .vermoegenUeberFreibetrag (vermoegen - freibetragGesamt proPerson personen)
  else if monatsleistung summeMindeststandards summeEinkommen = 0 then .keineLeistung
  else .monatlich (monatsleistung summeMindeststandards summeEinkommen)

/-- Zahl der anspruchsberechtigten Personen für den Freibetrag: nur volljährige (§ 7 Abs 1 WMG, `LWI40017902`); den Bedarf der
    minderjährigen decken die Mindeststandards, die den volljährigen zuerkannt werden (§ 7 Abs 1 Satz 3). -/
def anspruchsberechtigteVolljaehrige (mitglieder : List Konstellation) : Nat :=
  (mitglieder.filter (fun k => k != .minderjaehrig)).length

/-- Anspruch am Tag `am` für die Bedarfsgemeinschaft `mitglieder`, davon `behindertenpaesse` mit Behindertenpass
    (§ 8 Abs 5): Mindeststandards, Zuschläge und Freibetrag folgen aus dem Tag; der Freibetrag zählt nur je
    volljähriger Person, `vermoegen` ist das der volljährigen (§ 12 Abs 1). `none`, wenn das Jahr nicht erfasst ist,
    keine volljährige Person dabei ist oder mehr Pässe als Personen angegeben sind. -/
def anspruchAm (am : Datum) (v : Voraussetzungen) (mitglieder : List Konstellation)
    (behindertenpaesse summeEinkommen vermoegen : Nat) : Option Ausgang :=
  if anspruchsberechtigteVolljaehrige mitglieder = 0 ∨ mitglieder.length < behindertenpaesse then none
  else match vermoegensfreibetragAm am, mindeststandardSummeAm am mitglieder, behindertenzuschlagAm am with
    | some f, some s, some z =>
        some (anspruch f v (s + behindertenpaesse * z) summeEinkommen
          (anspruchsberechtigteVolljaehrige mitglieder) vermoegen)
    | _, _, _ => none

/-- Beispiele: jeder Ausgang kommt vor. -/
example :
    anspruch vermoegensfreibetrag2026 {} (vo2026 .alleinstehend) 0 1 0 = .monatlich 122989 ∧
    anspruch vermoegensfreibetrag2026 {} (vo2026 .alleinstehend) 100000 1 500000 = .monatlich 22989 ∧
    anspruch vermoegensfreibetrag2026 {} (vo2026 .alleinstehend) 0 1 800000 = .vermoegenUeberFreibetrag 62066 ∧
    anspruch vermoegensfreibetrag2026 {} (vo2026 .alleinstehend) 130000 1 0 = .keineLeistung ∧
    anspruch vermoegensfreibetrag2026 { lebensmittelpunktWien := false } (vo2026 .alleinstehend) 0 1 0 = .keinAnspruch := by
  decide

/-- Beispiele an den Grenzen (Review PR #883, geschlossene Lücken): Das Vermögen genau in Höhe des Freibetrags
    (7 379,34 Euro) lässt den Anspruch zu, ein Cent mehr nicht (§ 12 Abs 3 Z 5); jede der vier Voraussetzungen des § 4 Abs 1
    für sich fehlt: kein Anspruch; die Anrechnung des Einkommens eines nicht anspruchsberechtigten Partners beginnt erst über
    70 % des Mindeststandards (860,92 Euro bei 1 229,89 Euro; abgerundet auf ganze Cent). -/
example :
    anspruch vermoegensfreibetrag2026 {} (vo2026 .alleinstehend) 0 1 737934 = .monatlich 122989 ∧
    anspruch vermoegensfreibetrag2026 {} (vo2026 .alleinstehend) 0 1 737935 = .vermoegenUeberFreibetrag 1 ∧
    anspruch vermoegensfreibetrag2026 {} (vo2026 .alleinstehend) 0 2 1475868 = .monatlich 122989 ∧
    anspruch vermoegensfreibetrag2026 {} (vo2026 .alleinstehend) 0 2 1475869 = .vermoegenUeberFreibetrag 1 ∧
    anspruch vermoegensfreibetrag2026 { personenkreis := false } (vo2026 .alleinstehend) 0 1 0 = .keinAnspruch ∧
    anspruch vermoegensfreibetrag2026 { bedarfUngedeckt := false } (vo2026 .alleinstehend) 0 1 0 = .keinAnspruch ∧
    anspruch vermoegensfreibetrag2026 { antragUndMitwirkung := false } (vo2026 .alleinstehend) 0 1 0 = .keinAnspruch ∧
    partnerAnrechnung (vo2026 .alleinstehend) 86092 = 0 ∧
    partnerAnrechnung (vo2026 .alleinstehend) 86093 = 1 ∧
    partnerAnrechnung (vo2026 .alleinstehend) 100000 = 13908 := by
  decide

/-- Befund: Der Betrag der Verordnung ist das Sechsfache des Mindeststandards nach Z 1. -/
theorem vermoegensfreibetrag_sechsfach : vermoegensfreibetrag (vo2026 .alleinstehend) = vermoegensfreibetrag2026 := by
  decide

/-- Befund: Mit 8 000 Euro Ersparnissen liegt eine alleinstehende Person über dem Freibetrag, mit
    7 379,34 Euro nicht. -/
theorem acht_tausend_ueber_freibetrag :
    freibetragGesamt vermoegensfreibetrag2026 1 < 800000 ∧ ¬ (freibetragGesamt vermoegensfreibetrag2026 1 < 737934) ∧
    freibetragGesamt vermoegensfreibetrag2027 1 < 800000 ∧ ¬ (freibetragGesamt vermoegensfreibetrag2027 1 < 762288) := by
  decide

/-- Befund: Auch der Betrag 2027 ist das Sechsfache des Mindeststandards nach Z 1. -/
theorem vermoegensfreibetrag2027_sechsfach :
    vermoegensfreibetrag (vo2027 .alleinstehend) = vermoegensfreibetrag2027 := by
  decide

/-- Befund: Am 1. Jänner 2027 wechseln Freibetrag, Mindeststandards und Zuschlag; vor 2026 und ab 2028 ist nichts
    erfasst. 8 000 Euro Ersparnisse liegen an beiden Tagen über dem Freibetrag, um verschiedene Beträge. -/
theorem anspruch_jahreswechsel_2027 :
    vermoegensfreibetragAm ⟨2026, 12, 31⟩ = some 737934 ∧ vermoegensfreibetragAm ⟨2027, 1, 1⟩ = some 762288 ∧
    vermoegensfreibetragAm ⟨2025, 12, 31⟩ = none ∧ vermoegensfreibetragAm ⟨2028, 1, 1⟩ = none ∧
    anspruchAm ⟨2026, 12, 31⟩ {} [.alleinstehend] 0 0 800000 = some (.vermoegenUeberFreibetrag 62066) ∧
    anspruchAm ⟨2027, 1, 1⟩ {} [.alleinstehend] 0 0 800000 = some (.vermoegenUeberFreibetrag 37712) ∧
    anspruchAm ⟨2027, 1, 1⟩ {} [.alleinstehend] 0 100000 762288 = some (.monatlich 27048) ∧
    anspruchAm ⟨2027, 1, 1⟩ {} [.paar, .paar] 1 0 1524576 = some (.monatlich 200737) ∧
    anspruchAm ⟨2027, 1, 1⟩ {} [.paar, .paar] 0 0 1524577 = some (.vermoegenUeberFreibetrag 1) ∧
    anspruchAm ⟨2027, 1, 1⟩ {} [.alleinstehend] 1 0 0 = some (.monatlich 149917) ∧
    anspruchAm ⟨2027, 1, 1⟩ {} [.alleinstehend] 2 0 0 = none ∧
    anspruchAm ⟨2027, 1, 1⟩ {} [] 0 0 0 = none ∧ anspruchAm ⟨2027, 1, 1⟩ {} [.minderjaehrig] 0 0 0 = none ∧
    anspruchAm ⟨2027, 1, 1⟩ {} [.alleinstehend, .minderjaehrig] 0 0 762288 = some (.monatlich 161351) ∧
    anspruchAm ⟨2027, 1, 1⟩ {} [.alleinstehend, .minderjaehrig] 0 0 762289 = some (.vermoegenUeberFreibetrag 1) ∧
    anspruchAm ⟨2027, 1, 1⟩ {} [.alleinstehend, .minderjaehrig] 2 0 0 = some (.monatlich 207089) ∧
    anspruchAm ⟨2028, 1, 1⟩ {} [.alleinstehend] 0 0 0 = none ∧
    partnerAnrechnungAm ⟨2026, 12, 31⟩ 100000 = some 13908 ∧
    partnerAnrechnungAm ⟨2027, 1, 1⟩ 100000 = some 11067 ∧ partnerAnrechnungAm ⟨2028, 1, 1⟩ 100000 = none := by
  decide

/-- Befund: Der Freibetrag der Bedarfsgemeinschaft wächst mit der Zahl der anspruchsberechtigten
    Personen. -/
theorem freibetrag_waechst_mit_personen (p n m : Nat) (h : n ≤ m) : freibetragGesamt p n ≤ freibetragGesamt p m := by
  unfold freibetragGesamt
  exact Nat.mul_le_mul_right _ h

/-- Befund: Die Anrechnung des Einkommens eines nicht anspruchsberechtigten Partners ist nie höher als
    dieses Einkommen und beginnt erst über 70 % des Mindeststandards. -/
theorem partner_anrechnung (ms e : Nat) :
    partnerAnrechnung ms e ≤ e ∧ (e ≤ ms * 700 / 1000 → partnerAnrechnung ms e = 0) := by
  unfold partnerAnrechnung; omega

/-- Befund: Ohne eine der Voraussetzungen des § 4 Abs 1 gibt es keinen Anspruch, gleich wie hoch Bedarf
    und Vermögen sind. -/
theorem ohne_voraussetzung_kein_anspruch (v : Voraussetzungen) (h : v.alle = false) (p a b c d : Nat) :
    anspruch p v a b c d = .keinAnspruch := by
  simp [anspruch, h]

end AustrianLawLean.WMG.Anrechnung
