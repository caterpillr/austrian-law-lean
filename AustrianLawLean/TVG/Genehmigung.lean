import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tierversuchsgesetz 2012: Schweregrade, Unzulässigkeit, Wiederverwendung, Entscheidungsfrist und Strafrahmen (TVG 2012)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, geltende Fassung vom 23. Dezember 2026, Tierversuchsgesetz 2012, BGBl. I Nr. 114/2012, zuletzt geändert durch
BGBl. I Nr. 76/2020 und BGBl. I Nr. 50/2025 (Gesetzesnummer 20008142). Dokumentnummern: Gesamtfassung `NOR40224543`; § 3 `NOR40145497`;
§ 4 `NOR40145541`; § 9 `NOR40145547`; § 26 `NOR40224548`; § 30 `NOR40145524`; § 39 `NOR40145533`; § 42 `NOR40145542`; § 44 `NOR40271213`.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2013 (§ 44 Abs 1); es ersetzt das Tierversuchsgesetz, BGBl. Nr. 501/1989 (§ 44 Abs 2). Die Übergangsbestimmungen
(§ 42) betreffen Verfahren und Genehmigungen aus der Zeit bis 2013 und 2017 und sind hier nicht modelliert. Die Funktionen `inKraftAm` und `hoechststrafeAbs1Am` geben am Stichtag vor dem 1. 1. 2013 „nein“ bzw. keinen Betrag. Die Strafbeträge und die Fristen
stehen in der geltenden Fassung; Fassungen vor den Änderungen 2018, 2020 und 2025 sind nicht gegen den Wortlaut geprüft. Die Modelle
gelten für den Wortlaut vom 23. 12. 2026.

## Modellierte Bestimmungen

* **§ 3 Abs 1 TVG (Schweregrade):** vier Stufen: „keine Wiederherstellung der Lebensfunktion“, „gering“, „mittel“, „schwer“.
* **§ 4 TVG (unzulässige Tierversuche), Auszug:** „Ein Tierversuch ist jedenfalls unzulässig, wenn 1. es eine wissenschaftlich
  zufriedenstellende und rechtlich zulässige Methode oder Versuchsstrategie gibt, bei der keine lebenden Tiere verwendet werden, …
  5. der Tierversuch an a) allen Arten und Unterarten der Schimpansen …, Bonobos … und Gorillas …, sowie … Orang Utans … und Gibbons … oder b)
  streunenden oder verwilderten Tieren durchgeführt werden soll, … 10. der Tierversuch gemäß Art. 18 der Verordnung (EG) Nr. 1223/2009 über
  kosmetische Mittel … unzulässig ist, …“ Die Ziffern 2 bis 4, 6 bis 9 und 11 bleiben außerhalb dieses Moduls.
* **§ 9 Abs 1 TVG (erneute Verwendung):** „Tiere, die bereits in einem oder mehreren Tierversuchen verwendet wurden, dürfen nur dann in einem
  neuen Tierversuch … verwendet werden, wenn 1. der tatsächliche Schweregrad des vorherigen Tierversuchs „gering“ oder „mittel“ war, 2. der
  allgemeine Gesundheitszustand und das Wohlergehen der Tiere erwiesenermaßen vollständig wiederhergestellt ist, 3. der weitere Tierversuch
  als „gering“, „mittel“ oder „keine Wiederherstellung der Lebensfunktion“ eingestuft ist und 4. eine tierärztliche Empfehlung vorliegt, …“
* **§ 26 Abs 4 und 5 TVG (Entscheidungsfrist):** „Entscheidungen über Genehmigungen gemäß Abs. 6 haben innerhalb von sechs Wochen nach Einlangen
  des vollständig und korrekt ausgefüllten Antrags zu ergehen. In den Fällen des Abs. 3 beträgt die Entscheidungsfrist drei Wochen, wobei eine
  Erstreckung der Entscheidungsfrist gemäß Abs. 5 ausgeschlossen ist.“ Abs 5: „Die zuständige Behörde darf die Entscheidungsfrist um höchstens
  15 Werktage erstrecken, wenn …“
* **§ 30 Abs 1 und 2 TVG (rückblickende Bewertung):** „Eine rückblickende Bewertung ist jedenfalls durchzuführen, wenn 1. die zuständige Behörde
  dies in ihrer Projektbeurteilung … ausspricht oder 2. Projekte die Verwendung nichtmenschlicher Primaten vorsehen oder 3. Projekte als „schwer“
  … eingestufte Tierversuche umfassen. (2) Für Projekte, die ausschließlich als „gering“ … oder „keine Wiederherstellung der Lebensfunktion“ …
  eingestufte Tierversuche umfassen, ist keine rückblickende Bewertung erforderlich.“
* **§ 39 Abs 1 bis 3 TVG (Strafen, Auszug):** „… begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde bei vorsätzlicher
  Begehung mit Geldstrafe bis zu 10 000 Euro, im Wiederholungsfall bis zu 20 000 Euro, zu bestrafen. Die fahrlässige Begehung ist mit Geldstrafe
  bis zu 5 000 Euro, im Wiederholungsfall bis zu 10 000 Euro, zu bestrafen.“ Abs 2 (andere Pflichten, etwa Aufzeichnungen): bei Vorsatz bis
  5 000 Euro, im Wiederholungsfall bis zu 10 000 Euro, bei Fahrlässigkeit bis 2 500 Euro, im Wiederholungsfall bis 5 000 Euro. Abs 3: „Eine
  Verwaltungsübertretung nach den Abs. 1 und 2 liegt nicht vor, wenn die Tat den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
  strafbaren Handlung bildet.“

## Lesarten

* **Wiederholungsfall (Lesart):** „im Wiederholungsfall bis zu … Euro“ ist als eigener Höchstbetrag gelesen, nicht als Zuschlag. Der Wortlaut
  nennt ausdrücklich einen Betrag; eine Verdopplung ist dort nicht gesagt, sie stimmt aber mit den Zahlen überein (`wiederholung_verdoppelt`).
* **Abs 3 bei § 26 (Lesart, Eingabe):** Der Wortlaut zählt drei Bedingungen auf (Z 1: gesetzlich vorgesehen oder Produktionszwecke; Z 2: nur
  Tierversuche der Stufen „keine Wiederherstellung“, „gering“ oder „mittel“; Z 3: keine Primaten). Die naheliegende Lesart ist die Kumulation:
  alle drei zusammen. Das Modell nimmt die Frage als Wertung entgegen; `offen` lässt die Frist `none`.
* **Anordnung vor Ausnahme (Lesart):** § 30 Abs 1 Z 1 sagt „jedenfalls“, Abs 2 „ist keine … erforderlich“. Der Vorrang der behördlichen
  Anordnung ist als Lesart gewählt; die Funktion `rueckblickendPflichtig` gibt ihn als `true` zurück.

## Rechtsprechung

Abfrage `ris.py judikatur "Tierversuchsgesetz"` bei OGH (Justiz), VwGH und VfGH, 23. 12. 2026: je 0 Treffer in den Rechtssätzen. Die
Landesverwaltungsgerichte sind in diesem Zusammenhang nicht gesondert abgefragt. Kein Rechtsprechungssatz in diesem Modul.

## Befunde

* **Eine feststehende Unzulässigkeit schlägt jede offene Ersatzfrage (`unzulaessig_feststehend_schlaegt_offen`):** Trifft Ziffer 5 oder 10
  zu, ist der Tierversuch unzulässig, auch wenn die Ersatzmethode offen bleibt.
* **Schweigen ist nicht „zulässig“ (`unzulaessig_nie_nein`):** Ohne feststehenden Tatbestand und ohne Ersatzmethode bleibt die Unzulässigkeit
  `offen`, weil die übrigen Ziffern des § 4 hier nicht modelliert sind. Das Modell sagt nie „nein“.
* **Schwere ist der Maßstab für die Pflicht zur rückblickenden Bewertung (`nur_leicht_keine_schwere`):** Ein Projekt, das nur gering oder ohne
  Wiederherstellung ist, braucht keine rückblickende Bewertung, außer die Behörde ordnet sie an oder Primaten werden verwendet.
* **Ein „schwerer“ neuer Tierversuch ist nie `ja` (`schwer_nie_ja`):** § 9 Abs 1 verbietet die erneute Verwendung nur, wenn andere, noch
  nicht verwendete Tiere in Betracht kommen; sonst gilt Abs 1 nicht und das Modell sagt `offen`. Ob die Ausnahme des Abs 2 greift, ist
  nicht modelliert, daher nie `nein`.
* **Die Erstreckung braucht mehr als eine Zahl (Nicht modelliert):** § 26 Abs 5 verlangt Begründung und Mitteilung innerhalb der Frist;
  `erstreckungWerktage` gibt nur die Obergrenze an, die Werktagesrechnung ist nicht als Datum gerechnet.

## Nicht modelliert

* Die Voraussetzungen der Erstreckung (§ 26 Abs 5 Z 1 bis 3) und die Subsidiarität nur als Gerichtsdelikt (§ 39 Abs 3) über den Befund hinaus.
* § 4 Z 2 bis 4, 6 bis 9 und 11 (Verfügbarkeit von Ergebnissen, Verbote für Primaten und Weißohrseidenäffchen, Betäubung, LD-50), die Verordnungen nach § 43,
  die Genehmigung von Züchtern, Lieferanten und Verwendern (§§ 16 bis 25), die Projektbeurteilung (§ 29), die Kontrollen (§§ 32 bis 34), die
  Kommissionen und die Zusammenarbeit mit der Europäischen Kommission (§§ 35 bis 38) sowie die Arbeitnehmerschutzregel des § 40.
* Abweichende Tötungsmethoden (§ 7 Abs 4), Ausnahmen bei Wiederverwendung (§ 9 Abs 2), Ausnahmen von der Betäubung (§ 8) und die
  Übergangsbestimmungen des § 42.
-/

-- Modultabelle: §§ 3, 4, 9, 26, 30, 39, 44 TVG 2012 | `nur_leicht_keine_schwere`, `schwer_nie_ja`, `wiederholung_verdoppelt`

namespace AustrianLawLean.TVG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Schweregrade des § 3 Abs 1 TVG 2012. -/
inductive Schwere where
  | keineWiederherstellung
  | gering
  | mittel
  | schwer
  deriving DecidableEq, Repr

/-- § 4 TVG 2012 (nur die Ziffern 5 und 10 als feststehende Fälle, Ziffer 1 als Wertung): der Tierversuch ist unzulässig. Feststehend
    schlägt offen: trifft ein feststehender Tatbestand zu, ist das Ergebnis `ja`. Sonst gilt nur die Ersatzmethode der Ziffer 1 als `ja`;
    alles andere bleibt `offen`, weil die übrigen Ziffern nicht modelliert sind (kein `nein`). -/
def unzulaessig (feststehend : Bool) (ersatzOhneTiere : Wertung) : Wertung :=
  if feststehend then .ja
  else match ersatzOhneTiere with
    | .ja => .ja
    | _ => .offen

/-- § 30 Abs 1 TVG 2012: rückblickende Bewertung ist jedenfalls durchzuführen, wenn die Behörde sie ausspricht, Primaten verwendet werden
    oder ein „schwer“ eingestufter Tierversuch vorkommt. Die Schweregrade sind eine Liste der Tierversuche des Projekts. -/
def rueckblickendPflichtig (behoerde primaten : Bool) (schweregrade : List Schwere) : Bool :=
  behoerde || primaten || schweregrade.any (fun s => s == .schwer)

/-- § 30 Abs 2 TVG 2012: Projekte, die ausschließlich „gering“ oder „keine Wiederherstellung der Lebensfunktion“ umfassen. -/
def nurLeicht (schweregrade : List Schwere) : Bool :=
  schweregrade.all (fun s => s == .gering || s == .keineWiederherstellung)

/-- § 9 Abs 1 TVG 2012: erneute Verwendung eines Tieres. Abs 1 greift nur, wenn für den neuen Tierversuch auch andere, noch nicht verwendete
    Tiere in Betracht kommen (`andere`, Tatsache). Dann ist `ja` der Ausgang, wenn der vorherige Tierversuch „gering“ oder „mittel“ war, der
    neue nicht „schwer“ ist und Wiederherstellung sowie tierärztliche Empfehlung vorliegen. Sonst `offen`: die Ausnahme des Abs 2 ist nicht
    modelliert, daher wird nie `nein` gesagt. -/
def erneuteVerwendung (andere : Bool) (vorher neu : Schwere) (wiederhergestellt tieraerztlicheEmpfehlung : Bool) : Wertung :=
  if andere && (vorher == .gering || vorher == .mittel) && neu != .schwer && wiederhergestellt && tieraerztlicheEmpfehlung then .ja
  else .offen

/-- § 26 Abs 4 TVG 2012: Entscheidungsfrist in Tagen. Der Regelfall beträgt sechs Wochen (42 Tage), der vereinfachte Fall des Abs 3 drei
    Wochen (21 Tage). Ob Abs 3 greift, ist eine Wertung (Lesart, siehe Kopf); bei `offen` bleibt die Frist ungeklärt (`none`). Die Frist
    wird hier nicht als Datum gerechnet. -/
def entscheidungsfristTage (vereinfacht : Wertung) : Option Nat :=
  match vereinfacht with
  | .ja => some 21
  | .nein => some 42
  | .offen => none

/-- § 26 Abs 5 TVG 2012: Erstreckung um höchstens 15 Werktage; im vereinfachten Fall des Abs 3 ist sie ausgeschlossen (0). Die
    Voraussetzungen des Abs 5 Z 1 bis 3 (Begründung, Mitteilung innerhalb der Frist) sind nicht modelliert; `some 15` ist nur die Obergrenze. -/
def erstreckungWerktage (vereinfacht : Wertung) : Option Nat :=
  match vereinfacht with
  | .ja => some 0
  | .nein => some 15
  | .offen => none

/-- § 39 Abs 1 TVG 2012: Höchstbetrag in Euro bei Vorsatz und Wiederholung. -/
def hoechststrafeAbs1 (vorsatz wiederholt : Bool) : Nat :=
  match vorsatz, wiederholt with
  | true, false => 10000
  | true, true => 20000
  | false, false => 5000
  | false, true => 10000

/-- § 39 Abs 2 TVG 2012: Höchstbetrag in Euro bei Vorsatz und Wiederholung. -/
def hoechststrafeAbs2 (vorsatz wiederholt : Bool) : Nat :=
  match vorsatz, wiederholt with
  | true, false => 5000
  | true, true => 10000
  | false, false => 2500
  | false, true => 5000

/-- § 39 Abs 3 TVG 2012 (nur die Subsidiarität): ist die Tat gerichtlich strafbar, liegt keine Verwaltungsübertretung vor. Ob ein Tatbestand
    des Abs 1 oder 2 erfüllt ist, sagt diese Funktion nicht. -/
def verwaltungsuebertretungSubsidiaer (gerichtlichStrafbar : Bool) : Bool :=
  !gerichtlichStrafbar

/-- Das Gesetz gilt seit 1. 1. 2013 (§ 44 Abs 1). Für einen Stichtag davor gilt es nicht (`nein`); es ersetzt dann das Tierversuchsgesetz
    1989 (§ 44 Abs 2), das hier nicht modelliert ist. -/
def inKraftAm (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2013, 1, 1⟩ then .nein else .ja

/-- § 39 Abs 1 am Stichtag der Tat: vor dem 1. 1. 2013 nicht dieses Gesetz (`none`). -/
def hoechststrafeAbs1Am (stichtag : Datum) (vorsatz wiederholt : Bool) : Option Nat :=
  if Datum.lt stichtag ⟨2013, 1, 1⟩ then none else some (hoechststrafeAbs1 vorsatz wiederholt)

/-! ## Beispiele -/

example : unzulaessig true .offen = .ja := by decide
example : unzulaessig false .ja = .ja := by decide
example : unzulaessig false .nein = .offen := by decide
example : unzulaessig false .offen = .offen := by decide
example : rueckblickendPflichtig false false [.gering, .keineWiederherstellung] = false := by decide
example : rueckblickendPflichtig false false [.gering, .schwer] = true := by decide
example : rueckblickendPflichtig false true [.gering] = true := by decide
example : rueckblickendPflichtig true false [.gering] = true := by decide
example : nurLeicht [.gering, .keineWiederherstellung] = true := by decide
example : nurLeicht [.gering, .mittel] = false := by decide
example : erneuteVerwendung true .gering .mittel true true = .ja := by decide
example : erneuteVerwendung true .schwer .gering true true = .offen := by decide
example : erneuteVerwendung true .gering .schwer true true = .offen := by decide
example : erneuteVerwendung false .gering .mittel true true = .offen := by decide
example : entscheidungsfristTage .ja = some 21 := by decide
example : entscheidungsfristTage .offen = none := by decide
example : erstreckungWerktage .ja = some 0 := by decide
example : erstreckungWerktage .nein = some 15 := by decide
example : hoechststrafeAbs1 true true = 20000 := by decide
example : hoechststrafeAbs2 false false = 2500 := by decide
example : verwaltungsuebertretungSubsidiaer true = false := by decide
example : inKraftAm ⟨2012, 12, 31⟩ = .nein := by decide
example : inKraftAm ⟨2013, 1, 1⟩ = .ja := by decide
example : hoechststrafeAbs1Am ⟨2012, 12, 31⟩ true false = none := by decide
example : hoechststrafeAbs1Am ⟨2026, 1, 1⟩ true false = some 10000 := by decide

/-! ## Sätze -/

/-- Eine feststehende Unzulässigkeit entscheidet die Frage, auch wenn die Ersatzmethode offen ist. -/
theorem unzulaessig_feststehend_schlaegt_offen (w : Wertung) : unzulaessig true w = .ja := by
  unfold unzulaessig
  simp

/-- Das Modell sagt nie „nein“ zur Unzulässigkeit: Schweigen des Textes ist kein „zulässig“. -/
theorem unzulaessig_nie_nein (f : Bool) (w : Wertung) : unzulaessig f w ≠ .nein := by
  cases f <;> cases w <;> decide

/-- Ein Projekt, das nur gering oder ohne Wiederherstellung ist, und ohne Behördenanordnung und ohne Primaten, braucht keine rückblickende
    Bewertung (§ 30 Abs 2 im Zusammenspiel mit Abs 1). -/
theorem nur_leicht_keine_schwere (s : List Schwere) (h : nurLeicht s = true) :
    rueckblickendPflichtig false false s = false := by
  induction s with
  | nil => rfl
  | cons x xs ih =>
    simp only [nurLeicht, List.all_cons, Bool.and_eq_true] at h
    cases x <;> simp_all [rueckblickendPflichtig, nurLeicht]

/-- Ein „schwer“ eingestufter neuer Tierversuch ist nie `ja`, egal wie die übrigen Voraussetzungen liegen. -/
theorem schwer_nie_ja (a : Bool) (v : Schwere) (g e : Bool) : erneuteVerwendung a v .schwer g e ≠ .ja := by
  cases a <;> cases v <;> cases g <;> cases e <;> decide

/-- Die Strafbeträge bei Wiederholung betragen das Doppelte des Grundbetrags (§ 39 Abs 1 und 2). -/
theorem wiederholung_verdoppelt (v : Bool) :
    hoechststrafeAbs1 v true = 2 * hoechststrafeAbs1 v false ∧
      hoechststrafeAbs2 v true = 2 * hoechststrafeAbs2 v false := by
  cases v <;> decide

/-- Im vereinfachten Fall des § 26 Abs 3 ist keine Erstreckung zulässig; im Regelfall höchstens 15 Werktage. -/
theorem vereinfacht_keine_erstreckung :
    erstreckungWerktage .ja = some 0 ∧ erstreckungWerktage .nein = some 15 := by
  decide

end AustrianLawLean.TVG
