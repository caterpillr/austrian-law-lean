import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ausnahmen, Vorschreibungen und Sperre durch die Behörde (§§ 94 bis 96a, 100 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 94 (`NOR40144447`), § 95 (`NOR40026484`), § 96 (`NOR40149488`), § 96a (`NOR40137992`), § 100 (`NOR12108997`).

* **Ausnahme im Einzelfall:** Die Behörde kann sie auf begründeten Antrag des Betriebs bewilligen, aber nur von Verordnungen, nicht vom Gesetz selbst. Beschäftigte müssen gleich gut geschützt bleiben.
* **Mehr Schutz:** Reichen die Auflagen nicht, muss die Behörde andere oder zusätzliche vorschreiben, auch nach der Genehmigung.
* **Sperre:** Ist Leben oder Gesundheit in Gefahr, muss die Behörde die Beschäftigung untersagen, Maschinen stilllegen oder die Arbeitsstätte ganz oder teilweise schließen. Eine Beschwerde schiebt das nicht auf.
* **Dauer der Sperre:** höchstens ein Jahr ab dem Bescheid. Fällt der Grund weg, muss die Behörde sie auf Antrag des Betriebs aufheben.
* **Neuer Chef:** Auflagen und Ausnahmen bleiben bei einem Wechsel des Arbeitgebers bestehen, Ausnahmen nur, wenn sich sonst nichts geändert hat.
* **Seit wann:** § 94 gilt in dieser Fassung seit 1. Jänner 2013, § 95 seit 1. Jänner 2002, § 96 seit 1. Jänner 2014, § 96a seit 1. Juli 2012, § 100 seit 1. Jänner 1995. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §94`, `§95`, `§96`, `§96a` und `§100`. Treffer gibt es nur beim VwGH zu §§ 94 und 100.

* **VwGH 1. 2. 2017, Ra 2016/04/0033, und 15. 9. 1999, 99/04/0028:** Von mehreren gleich wirksamen Auflagen darf die Behörde nur die vorschreiben, die den Betrieb am wenigsten belastet.
* **VwGH 19. 6. 2024, Ra 2023/03/0140:** Auch bei Vorhaben, die keine Genehmigung brauchen, gilt der Arbeitnehmerschutz, und die Behörde kann Maßnahmen nach § 94 vorschreiben.
* **VwGH 18. 4. 2023, Ra 2022/03/0249:** § 100 Abs 1 setzt von den Ausnahmen der EU-Richtlinie nur die für den Katastrophenschutz um, nicht die für Militär und Polizei.

## Zweifel

* **Letzter Tag der Sperre:** Das Jahr läuft „vom Tag ihrer Erlassung an gerechnet“. Ob der gleiche Tag im nächsten Jahr noch dazugehört, ist `offen`.
* **Betriebe mit Betriebspflicht:** Für sie gelten § 96 Abs 1 und 2 nicht. Welche anderen Maßnahmen die Behörde dann treffen kann, steht nicht im Paragrafen.
* **Lohn während der Sperre:** regelt das ASchG nicht. Dafür gilt vor allem § 1155 ABGB.

## Nicht modelliert

* @nicht-modelliert 10008910/p94/abs1: Liste der Verfahren, in denen Arbeitnehmerschutz zu berücksichtigen ist.
* @nicht-modelliert 10008910/p94/abs2: Voraussetzungen der Genehmigung in diesen Verfahren.
* @nicht-modelliert 10008910/p94/abs5: zuständige Behörde für Baustellen und auswärtige Arbeitsstellen.
* @nicht-modelliert 10008910/p94/abs5a: zuständige Behörde für mehrere identische Arbeitsstätten.
* @nicht-modelliert 10008910/p94/abs5b: Vorschreibung gegenüber anderen Personen.
* @nicht-modelliert 10008910/p94/abs6: Verweis auf § 92 Abs 2.
* @nicht-modelliert 10008910/p95/abs2: Abweichungen durch Verordnung.
* @nicht-modelliert 10008910/p95/abs4/satz1: Befristung und Auflagen einer Ausnahme.
* @nicht-modelliert 10008910/p95/abs6: Antrag durch andere Personen.
* @nicht-modelliert 10008910/p95/abs7: zuständige Behörde für mehrere Baustellen oder Arbeitsstätten.
* @nicht-modelliert 10008910/p96/abs5: Kopie für die Interessenvertretungen.
* @nicht-modelliert 10008910/p96/abs6/satz2: aufgehobener Absatz.
* @nicht-modelliert 10008910/p96a: Zustellung an ausländische Schifffahrts- und Eisenbahnunternehmen.
* @nicht-modelliert 10008910/p100/abs1/satz1: Bruchstück der Satztrennung, siehe Satz 2.
* @nicht-modelliert 10008910/p100/abs1/satz3: größtmögliche Sicherheit im Katastrophendienst.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 94 bis 96a, 100 ASchG: Ausnahme im Einzelfall, zusätzliche Auflagen, Sperre bei Gefahr, Katastrophen | `keine_ausnahme_vom_gesetz`, `sperre_hoechstens_ein_jahr`, `beschwerde_hebt_sperre_nicht_auf`, `auflagen_auch_nachtraeglich`

namespace AustrianLawLean.ASchG.Ausnahmen

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Wovon der Betrieb eine Ausnahme will. -/
inductive Regel where
  /-- Eine Bestimmung des ASchG selbst. -/
  | gesetz
  /-- Verordnung zu § 6 Abs 4 oder zum 2., 3., 4. oder 6. Abschnitt, etwa Arbeitsstättenverordnung oder Arbeitsmittelverordnung. `keineAusnahme`: Die Verordnung schließt Ausnahmen von dieser Bestimmung aus. -/
  | verordnung (keineAusnahme : Bool)
  /-- Verordnung zu einem anderen Abschnitt, zum Beispiel über Gesundheitsuntersuchungen. -/
  | andereVerordnung
  deriving DecidableEq, Repr

/-- § 95 Abs 1 und 3: Kann die Behörde auf dieser Grundlage eine Ausnahme bewilligen? `gleicherSchutz`: Sicherheit und Gesundheit bleiben im Einzelfall gewährleistet, oder eine andere Maßnahme schützt mindestens gleich gut. `nein` heißt nur, dass § 95 Abs 3 es nicht erlaubt.
    * @key 10008910/p95/abs1
    * @key 10008910/p95/abs3 -/
def ausnahmeMoeglich (r : Regel) (begruendeterAntrag : Bool) (gleicherSchutz : Wertung) : Wertung :=
  match r with
  | .gesetz | .andereVerordnung => .nein
  | .verordnung keineAusnahme => und (ofBool (begruendeterAntrag && !keineAusnahme)) gleicherSchutz

/-- § 95 Abs 4 Satz 2: Muss die Behörde die Ausnahme aufheben? `voraussetzungen`: Die Voraussetzungen liegen noch vor.
    * @key 10008910/p95/abs4/satz2 -/
def ausnahmeAufheben (auflagenEingehalten voraussetzungen : Bool) : Bool := !auflagenEingehalten || !voraussetzungen

/-- Was die Behörde früher entschieden hat. -/
inductive Entscheidung where
  /-- Auflage oder andere Vorschreibung nach § 94. -/
  | vorschreibung
  /-- Ausnahme nach § 95 Abs 3. -/
  | ausnahme
  deriving DecidableEq, Repr

/-- § 94 Abs 7 Satz 1 und § 95 Abs 5: Gilt die Entscheidung nach einem Wechsel des Arbeitgebers weiter? `sachverhaltGleich`: Der für die Ausnahme maßgebliche Sachverhalt hat sich nicht geändert. Hat er sich geändert, ist es bei der Ausnahme `offen`.
    * @key 10008910/p94/abs7/satz1
    * @key 10008910/p95/abs5 -/
def giltNachWechsel (e : Entscheidung) (sachverhaltGleich : Bool) : Wertung :=
  match e with
  | .vorschreibung => .ja
  | .ausnahme => if sachverhaltGleich then .ja else .offen

/-- § 94 Abs 7 Satz 2 und § 96 Abs 2: Muss die Behörde Vorschreibung oder Sperre aufheben oder, bei Vorschreibungen, ändern? Nur auf Antrag des Arbeitgebers und wenn die Voraussetzungen weggefallen sind.
    * @key 10008910/p94/abs7/satz2
    * @key 10008910/p96/abs2 -/
def aufheben (antragDesArbeitgebers voraussetzungenWeggefallen : Bool) : Bool := antragDesArbeitgebers && voraussetzungenWeggefallen

/-- Genehmigung einer Arbeitsstätte. -/
inductive Genehmigung where
  /-- Rechtskräftige Arbeitsstättenbewilligung oder Genehmigung nach § 93 Abs 1, zum Beispiel als Betriebsanlage. -/
  | genehmigt
  /-- Weder nötig noch vorhanden, etwa ein kleines Büro. -/
  | keine
  deriving DecidableEq, Repr

/-- § 94 Abs 3 und 4: Muss die Behörde Maßnahmen vorschreiben? `schutzReicht`: Sicherheit und Gesundheit sind ausreichend geschützt, bei einer Genehmigung mit den dort vorgeschriebenen Auflagen.
    * @key 10008910/p94/abs3
    * @key 10008910/p94/abs4 -/
def massnahmenVorschreiben (_ : Genehmigung) (schutzReicht : Wertung) : Wertung := schutzReicht.nicht

/-- § 96 Abs 1 und 6: Muss die Behörde die Beschäftigung untersagen oder andere Sicherungsmaßnahmen anordnen, etwa eine Schließung? `noetigGegenGefahr`: Es ist zur Abwehr einer Gefahr für Leben oder Gesundheit der Beschäftigten erforderlich. `betriebspflicht`: Für die Arbeitsstätte besteht eine gesetzliche Betriebspflicht, dann gilt Abs 1 nicht.
    * @key 10008910/p96/abs1
    * @key 10008910/p96/abs6/satz1 -/
def sperren (noetigGegenGefahr : Wertung) (betriebspflicht : Bool) : Wertung := und noetigGegenGefahr (ofBool (!betriebspflicht))

/-- Eine Sperre nach § 96 Abs 1. -/
structure Sperre where
  /-- Tag, an dem der Bescheid erlassen wurde. -/
  erlassen : Datum
  /-- Letzter Tag nach dem Bescheid, wenn er kürzer befristet ist. -/
  befristetBis : Option Datum
  /-- Tag, ab dem die Behörde die Sperre aufgehoben hat. -/
  aufgehobenAb : Option Datum
  /-- Der Betrieb hat Beschwerde erhoben, das Gericht hat noch nicht entschieden. -/
  beschwerde : Bool
  deriving DecidableEq, Repr

/-- Muster für Beispiele: eine Sperre ohne kürzere Frist, nicht aufgehoben und ohne Beschwerde. -/
def sperreOhneBesonderes (erlassen : Datum) : Sperre :=
  { erlassen := erlassen, befristetBis := none, aufgehobenAb := none, beschwerde := false }

/-- § 96 Abs 3 und 4: Wirkt die Sperre an diesem Tag? Die Beschwerde ändert nichts. Nach einem Jahr ist Schluss, der Jahrestag selbst ist `offen`.
    * @key 10008910/p96/abs3
    * @key 10008910/p96/abs4 -/
def wirkt (s : Sperre) (tag : Datum) : Wertung :=
  let jahrestag := s.erlassen.plusJahre 1
  let nochNichtAus : Bool := (match s.befristetBis with | some b => tag.le b | none => true) && (match s.aufgehobenAb with | some a => tag.lt a | none => true)
  if tag.lt s.erlassen || !nochNichtAus then .nein
  else if tag.lt jahrestag then .ja else if tag = jahrestag then .offen else .nein

/-- § 100 Abs 1 Satz 2: Gelten der 1. bis 6. Abschnitt und die Verordnungen dazu für diese Arbeit im Katastrophenhilfsdienst? `zwingendEntgegen`: Besonderheiten der Tätigkeit stehen der Anwendung zwingend entgegen.
    * @key 10008910/p100/abs1/satz2 -/
def giltImKatastrophendienst (zwingendEntgegen : Wertung) : Wertung := zwingendEntgegen.nicht

/-- § 100 Abs 2: Darf der Arbeitgeber kurzfristig von Gesetz und Verordnungen abweichende Anordnungen geben? `gefahrBesteht`: Leben und Gesundheit der Beschäftigten sind unmittelbar bedroht oder schon gefährdet. `zumSchutzGeboten`: Die Abweichung ist in ihrem Interesse geboten, um die Gefahr abzuwenden.
    * @key 10008910/p100/abs2 -/
def abweichendeAnordnung (gefahrBesteht zumSchutzGeboten : Wertung) : Wertung := und gefahrBesteht zumSchutzGeboten

/-- **Keine Ausnahme vom Gesetz:** Die Behörde kann nur von bestimmten Verordnungen befreien, und auch das nur auf Antrag und bei gleich gutem Schutz. -/
theorem keine_ausnahme_vom_gesetz :
    ausnahmeMoeglich .gesetz true .ja = .nein ∧ ausnahmeMoeglich .andereVerordnung true .ja = .nein ∧ ausnahmeMoeglich (.verordnung false) true .ja = .ja ∧ ausnahmeMoeglich (.verordnung true) true .ja = .nein ∧ ausnahmeMoeglich (.verordnung false) false .ja = .nein ∧ ausnahmeMoeglich (.verordnung false) true .nein = .nein ∧ ausnahmeMoeglich (.verordnung false) true .offen = .offen := by decide

/-- **Ausnahme verloren:** Wer die Auflagen nicht einhält, verliert die Ausnahme. -/
theorem ausnahme_ohne_auflagen_weg : ausnahmeAufheben false true = true ∧ ausnahmeAufheben true false = true ∧ ausnahmeAufheben true true = false := by decide

/-- **Betrieb gekauft:** Auflagen gelten auch für den neuen Arbeitgeber. Eine Ausnahme gilt weiter, wenn sich nichts Wesentliches geändert hat. -/
theorem neuer_arbeitgeber_alte_auflagen :
    giltNachWechsel .vorschreibung false = .ja ∧ giltNachWechsel .ausnahme true = .ja ∧ giltNachWechsel .ausnahme false = .offen ∧ aufheben true true = true ∧ aufheben false true = false ∧ aufheben true false = false := by decide

/-- **Auch nachträglich:** Reicht der Schutz nicht, muss die Behörde Maßnahmen vorschreiben, auch bei einer genehmigten Anlage und auch bei einem kleinen Büro ohne Genehmigung. -/
theorem auflagen_auch_nachtraeglich :
    massnahmenVorschreiben .genehmigt .nein = .ja ∧ massnahmenVorschreiben .keine .nein = .ja ∧ massnahmenVorschreiben .genehmigt .ja = .nein ∧ massnahmenVorschreiben .keine .offen = .offen := by decide

/-- **Sperre bei Gefahr:** Ist sie gegen eine Gefahr für Leben oder Gesundheit nötig, muss die Behörde handeln. Bei gesetzlicher Betriebspflicht gilt das nicht. -/
theorem sperre_bei_gefahr : sperren .ja false = .ja ∧ sperren .nein false = .nein ∧ sperren .ja true = .nein ∧ sperren .offen false = .offen := by decide

/-- **Höchstens ein Jahr:** Eine Sperre vom 1. März 2027 wirkt sicher bis 29. Februar 2028. Am 1. März 2028 ist es offen, danach ist sie vorbei. Der Bescheid kann sie kürzer befristen. -/
theorem sperre_hoechstens_ein_jahr :
    wirkt (sperreOhneBesonderes ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = .ja ∧ wirkt (sperreOhneBesonderes ⟨2027, 3, 1⟩) ⟨2028, 2, 29⟩ = .ja ∧ wirkt (sperreOhneBesonderes ⟨2027, 3, 1⟩) ⟨2028, 3, 1⟩ = .offen ∧ wirkt (sperreOhneBesonderes ⟨2027, 3, 1⟩) ⟨2028, 3, 2⟩ = .nein ∧ wirkt (sperreOhneBesonderes ⟨2027, 3, 1⟩) ⟨2027, 2, 28⟩ = .nein ∧
    wirkt { sperreOhneBesonderes ⟨2027, 3, 1⟩ with befristetBis := some ⟨2027, 4, 1⟩ } ⟨2027, 4, 1⟩ = .ja ∧ wirkt { sperreOhneBesonderes ⟨2027, 3, 1⟩ with befristetBis := some ⟨2027, 4, 1⟩ } ⟨2027, 4, 2⟩ = .nein := by decide +kernel

/-- **Beschwerde hilft nicht sofort:** Die Sperre wirkt weiter, bis das Gericht entscheidet oder die Behörde sie aufhebt. -/
theorem beschwerde_hebt_sperre_nicht_auf :
    wirkt { sperreOhneBesonderes ⟨2027, 3, 1⟩ with beschwerde := true } ⟨2027, 5, 1⟩ = .ja ∧ wirkt { sperreOhneBesonderes ⟨2027, 3, 1⟩ with aufgehobenAb := some ⟨2027, 4, 15⟩ } ⟨2027, 4, 14⟩ = .ja ∧ wirkt { sperreOhneBesonderes ⟨2027, 3, 1⟩ with aufgehobenAb := some ⟨2027, 4, 15⟩ } ⟨2027, 4, 15⟩ = .nein := by decide +kernel

/-- **Katastrophe und Notfall:** Im Katastrophendienst gelten die Regeln, soweit die Arbeit das zulässt. In akuter Gefahr darf der Betrieb abweichen, wenn es die Beschäftigten schützt. -/
theorem notfall_nur_zum_schutz :
    giltImKatastrophendienst .nein = .ja ∧ giltImKatastrophendienst .ja = .nein ∧ abweichendeAnordnung .ja .ja = .ja ∧ abweichendeAnordnung .ja .nein = .nein ∧ abweichendeAnordnung .nein .ja = .nein := by decide

end AustrianLawLean.ASchG.Ausnahmen
