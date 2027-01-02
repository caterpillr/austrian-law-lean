import AustrianLawLean.Grundlagen.Wertung

/-!
# Arzneimittel: Probennahme und Kontrolle von Lebensmitteln mit Arzneiverdacht (§§ 76, 76a AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 76 (`NOR40256847`), § 76a (`NOR40107451`).

Zitate:
* **§ 76 Abs 2:** „während der Betriebszeiten zu erfolgen.“ **Abs 6:** „Für die genommenen Proben gebührt keine Entschädigung.“ Wird bei Großhändlern, Kleinverkäufern oder Anwendern genommen, „so hat der
  Hersteller oder Depositeur dafür durch Überlassung gleicher Stücke Ersatz zu leisten.“
* **§ 76 Abs 5:** Die Probe ist, soweit möglich, „in zwei gleiche Teile zu teilen, die amtlich zu verschließen sind. Ein Teil ist der Partei zu Beweiszwecken zurückzulassen.“
* **§ 76a Abs 4:** „Ist eine Teilung nicht möglich, hat das Aufsichtsorgan die Probe ohne vorherige Teilung der Untersuchung zuzuführen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit „AMG §N“ und „AMG 1983 §N“ bei Justiz, VwGH und VfGH, nur in den Rechtssätzen (nicht in den Entscheidungstexten). Für §§ 76 und 76a keine Treffer.

## Spannungen

Keine gefunden.

## Annahmen

* **Anwender außerhalb der Betriebszeiten (§ 76 Abs 3):** Abs 2 verlangt die Betriebszeiten für die dort genannten Betriebe; ob das auch für die Kontrolle beim Anwender gilt, ist offen.
* **Ausbildung (§ 76a Abs 2):** Wer keine der beiden Ziffern erfüllt, ist offen, weil „gelten“ nichts Anderes ausschließt.

## Nicht modelliert

* @nicht-modelliert p76/abs1: Kontrollauftrag an die Behörden; keine Rechtsfolge für Betriebe außer den folgenden Absätzen.
* @nicht-modelliert p76a/abs3/satz1: Befugnis der Aufsichtsorgane, dort, wo Waren in Verkehr gebracht werden, Nachschau zu halten und Proben zu nehmen; außer der Zeit (Satz 3) nennt das Gesetz keine Bedingung.
* @nicht-modelliert p76a/abs3/satz2: Zutritt zu allen Orten, an denen sich Waren befinden; ohne weitere Bedingung.
* @nicht-modelliert p76a/abs3/satz4: Gebot, den Geschäftsbetrieb möglichst nicht zu stören; Verhaltensvorschrift ohne Rechtsfolge.
* @nicht-modelliert p76a/abs5/satz1: Ausfertigung des Begleitschreibens; Verfahrensvorschrift an das Organ.
* @nicht-modelliert p76a/abs5/satz2: Gestaltung des Begleitschreibens durch den Minister.
* @nicht-modelliert p76a/abs6/satz1: Übermittlung an die Untersuchungsanstalt; interner Ablauf.
* @nicht-modelliert p76a/abs6/satz2: Untersuchung, Befund und Gutachten; interner Ablauf.
* @nicht-modelliert p76a/abs6/satz3: Übermittlung an die probenziehende Stelle.
* @nicht-modelliert p76a/abs6/satz4: Information der Behörde durch die Anstalt.
* @nicht-modelliert p76a/abs7: Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 76, 76a AMG: Probennahme, Gegenprobe, Ersatz, Testkauf im Fernabsatz, Lebensmittel mit Arzneiverdacht | `amg_ersatz_nur_im_handel`, `amg_gegenprobe`

namespace AustrianLawLean.AMG.Probennahme

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-- Orte, an denen Proben genommen werden können (§ 76 Abs 2 und 3). -/
inductive Ort where
  | hersteller
  | depositeur
  | grosshaendler
  | kleinverkaeufer
  /-- Anwender von Arzneimitteln (etwa Krankenhaus). -/
  | anwender
  /-- Sonstiger Ort. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 76 Abs 2 und 3: Darf hier eine Kontrolle durch Probennahme stattfinden? `radioaktiv`: Es geht um ein radioaktives Arzneimittel.
    * @key p76/abs2/satz1
    * @key p76/abs2/z2
    * @key p76/abs2/z3
    * @key p76/abs2/z4
    * @key p76/abs2/s1
    * @key p76/abs3 -/
def probennahmeOrt (o : Ort) (radioaktiv betriebszeit : Bool) : Wertung :=
  match o with
  | .anderer => .offen
  | .anwender => if radioaktiv && betriebszeit then .ja else .offen
  | .hersteller | .depositeur | .grosshaendler | .kleinverkaeufer => if betriebszeit then .ja else .nein

/-- § 76 Abs 4: Muss Zutritt gewährt und die Probe geduldet werden? In den Betrieben des Abs 2 ja, beim Anwender bei radioaktiven Arzneimitteln sinngemäß.
    * @key p76/abs4/satz1
    * @key p76/abs4/satz2 -/
def zutrittGeschuldet (o : Ort) (radioaktiv : Bool) : Wertung :=
  match o with
  | .anderer => .offen
  | .anwender => if radioaktiv then .ja else .offen
  | .hersteller | .depositeur | .grosshaendler | .kleinverkaeufer => .ja

/-- Ersatz für die genommene Probe. -/
inductive Ersatz where
  /-- Hersteller oder Depositeur überlassen gleiche Stücke. -/
  | gleicheStuecke
  /-- Kein Ersatz. -/
  | keiner
  /-- Nicht geregelt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 76 Abs 6 und § 76a Abs 4 Satz 4: Wer bekommt etwas zurück? Geld gibt es nie. Bei Proben nach § 76 im Handel und beim Anwender leisten Hersteller oder Depositeur Ersatz in gleichen Stücken; bei der
    Lebensmittelkontrolle nach § 76a gibt es nichts. Der Anwender ist der des § 76 Abs 3, also nur bei radioaktiven Arzneimitteln.
    * @key p76/abs6/satz1
    * @key p76/abs6/satz2
    * @key p76a/abs4/satz4 -/
def ersatz (lebensmittelKontrolle : Bool) (o : Ort) : Ersatz :=
  if lebensmittelKontrolle then .keiner else
  match o with
  | .grosshaendler | .kleinverkaeufer | .anwender => .gleicheStuecke
  | .hersteller | .depositeur => .keiner
  | .anderer => .offen

/-- Ergebnis der Teilung einer Probe. -/
inductive Teilung where
  /-- Zwei amtlich verschlossene Teile, einer bleibt bei der Partei. -/
  | gegenprobe
  /-- Keine Teilung; die ganze Probe geht zur Untersuchung. -/
  | ungeteilt
  /-- Das Gesetz sagt nicht, was geschieht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 76 Abs 5 und § 76a Abs 4: Gegenprobe. `teilbar`: Die Probe ist ihrer Natur nach teilbar; `beurteilungBleibt`: Die Teilung vereitelt die Beurteilung nicht. Nur § 76a regelt den Fall, dass nicht geteilt wird.
    * @key p76/abs5/satz1
    * @key p76/abs5/satz2
    * @key p76a/abs4/satz1
    * @key p76a/abs4/satz2
    * @key p76a/abs4/satz3 -/
def teilung (lebensmittelKontrolle teilbar beurteilungBleibt : Bool) : Teilung :=
  if teilbar && beurteilungBleibt then .gegenprobe else if lebensmittelKontrolle then .ungeteilt else .offen

/-- § 76 Abs 7: Darf eine verdeckt beim Unternehmer angeforderte Probe für die amtliche Kontrolle verwendet werden (Angebot im Fernabsatz)?
    * @key p76/abs7/satz1 -/
def testkauf (fernabsatzAngebot basgUnerkanntAngefordert : Bool) : Wertung := if fernabsatzAngebot && basgUnerkanntAngefordert then .ja else .offen

/-- § 76 Abs 7 Satz 2: Muss das Bundesamt den Unternehmer danach unterrichten? Nur bei der verdeckt angeforderten Probe aus einem Fernabsatzangebot und erst nach deren Erhalt.
    * @key p76/abs7/satz2 -/
def unterrichtungGeschuldet (fernabsatzAngebot verdecktAngefordert probeErhalten : Bool) : Bool := fernabsatzAngebot && verdecktAngefordert && probeErhalten

/-- § 76a Abs 1: Fällt eine Ware unter die Überwachung durch den Landeshauptmann? Lebensmittel im Verkehr mit Arzneimittelverdacht oder Verdacht verbotener Wirkstoffe nach dem Anti-Doping-Gesetz.
    * @key p76a/abs1 -/
def warenDesLandeshauptmanns (lebensmittelImVerkehr arzneimittelVerdacht dopingVerdacht : Bool) : Bool :=
  lebensmittelImVerkehr && (arzneimittelVerdacht || dopingVerdacht)

/-- § 76a Abs 2: Ist jemand als Aufsichtsorgan besonders geschult?
    * @key p76a/abs2/satz1
    * @key p76a/abs2/satz2
    * @key p76a/abs2/z1
    * @key p76a/abs2/z2 -/
def besondersGeschult (arztMitPhysikatspruefung ausbildungNachLMSVG : Bool) : Wertung :=
  if arztMitPhysikatspruefung || ausbildungNachLMSVG then .ja else .offen

/-- § 76a Abs 3: Ist die Nachschau zu dieser Zeit zulässig? Außerhalb der Geschäftsstunden nur bei Beförderungsmitteln oder Gefahr im Verzug.
    * @key p76a/abs3/satz3 -/
def nachschauZulaessig (inGeschaeftsstunden befoerderungsmittel gefahrImVerzug : Bool) : Bool :=
  inGeschaeftsstunden || befoerderungsmittel || gefahrImVerzug

/-- Ersatz in gleichen Stücken gibt es nur im Handel und beim Anwender, nicht bei Hersteller und Depositeur. -/
theorem amg_ersatz_nur_im_handel :
    ersatz false .kleinverkaeufer = .gleicheStuecke ∧ ersatz false .grosshaendler = .gleicheStuecke ∧ ersatz false .anwender = .gleicheStuecke ∧
    ersatz false .hersteller = .keiner ∧ ersatz false .depositeur = .keiner ∧ ersatz false .anderer = .offen ∧
    ersatz true .kleinverkaeufer = .keiner := by decide

/-- Gegenprobe: Bei teilbarer Probe bleibt ein Teil bei der Partei; unteilbar regelt nur § 76a, was geschieht. -/
theorem amg_gegenprobe :
    teilung false true true = .gegenprobe ∧ teilung true true true = .gegenprobe ∧ teilung true false true = .ungeteilt ∧
    teilung true true false = .ungeteilt ∧ teilung false false true = .offen ∧ teilung false true false = .offen := by decide

/-- Während der Betriebszeiten ja, sonst nein; beim Anwender nur bei radioaktiven Arzneimitteln. -/
theorem amg_probennahme_ort :
    probennahmeOrt .kleinverkaeufer false true = .ja ∧ probennahmeOrt .kleinverkaeufer false false = .nein ∧
    probennahmeOrt .hersteller false true = .ja ∧ probennahmeOrt .depositeur true false = .nein ∧
    probennahmeOrt .grosshaendler false true = .ja ∧ probennahmeOrt .anwender true true = .ja ∧
    probennahmeOrt .anwender false true = .offen ∧ probennahmeOrt .anwender true false = .offen ∧
    probennahmeOrt .anderer false true = .offen ∧ zutrittGeschuldet .anwender true = .ja ∧
    zutrittGeschuldet .anwender false = .offen ∧ zutrittGeschuldet .anderer true = .offen ∧
    zutrittGeschuldet .kleinverkaeufer false = .ja := by decide

/-- Testkauf und Lebensmittelkontrolle. -/
theorem amg_testkauf_und_lebensmittel :
    testkauf true true = .ja ∧ testkauf true false = .offen ∧ testkauf false true = .offen ∧
    unterrichtungGeschuldet true true true = true ∧ unterrichtungGeschuldet true true false = false ∧ unterrichtungGeschuldet true false true = false ∧ unterrichtungGeschuldet false true true = false ∧
    warenDesLandeshauptmanns true true false = true ∧ warenDesLandeshauptmanns true false true = true ∧
    warenDesLandeshauptmanns true false false = false ∧ warenDesLandeshauptmanns false true true = false ∧
    besondersGeschult true false = .ja ∧ besondersGeschult false true = .ja ∧ besondersGeschult false false = .offen ∧
    nachschauZulaessig true false false = true ∧ nachschauZulaessig false true false = true ∧ nachschauZulaessig false false true = true ∧
    nachschauZulaessig false false false = false := by decide

end AustrianLawLean.AMG.Probennahme
