import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorläufiges Absehen vom Vollzug der Unterbringung (§ 434g StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 434g (`NOR40250179`).

Das Modul rechnet, **was das Gericht prüfen und einholen muss** (Abs 1: Prüfung von Amts wegen, Beauftragung des Leiters bei vorläufiger Unterbringung, Stellungnahme der behandelnden Stelle, Äußerungen anderer Einrichtungen), **den Inhalt des Gutachtens** (Abs 2), **den Bericht der Bewährungshilfe** (Abs 3: Vorlage bis zum Beginn der Hauptverhandlung, Anhörung des Bewährungshelfers), **die Vertagung** (Abs 4: mit Zustimmung des Betroffenen für längstens zwei Monate, gerechnet über `Grundlagen.Datum.plusMonate`), **die Anfechtung** (Abs 5 und 6: Berufung zugunsten und zum Nachteil, gesonderte Anfechtung des Beschlusses über die Bedingungen) und **die Verständigung des Opfers** (Abs 7).

Zitate:
* **§ 434g StPO:**
  * § 434g Abs 1 Satz 1: „Das Gericht hat von Amts wegen zu prüfen, ob vom Vollzug der Unterbringung nach § 157a StVG durch Festlegung von Bedingungen und Anordnung der Bewährungshilfe (§ 157b StVG) vorläufig abzusehen ist.“
  * § 434g Abs 1 Satz 2: „Ist der Betroffene vorläufig untergebracht, so hat das Gericht den Leiter des forensisch-therapeutischen Zentrums, in dem der Betroffene vorläufig untergebracht ist, zu beauftragen, das Vorliegen der Voraussetzungen für ein vorläufiges Absehen von der Unterbringung – gegebenenfalls unter Ausrichtung einer Sozialnetzkonferenz (§ 29e BewHG) – zu erheben und darüber zu berichten, ob ein vorläufiges Absehen vom Vollzug der Unterbringung befürwortet werden kann sowie gegebenenfalls spätestens in der Hauptverhandlung einen Plan für die Anwendung alternativer Maßnahmen (§§ 157a bis 157e StVG) vorzulegen.“
  * § 434g Abs 1 Satz 3: „§ 433 Abs. 3 letzter Satz gilt sinngemäß.“
  * § 434g Abs 1 Satz 4: „Wird der Betroffene sonst wegen seiner psychischen Störung ärztlich behandelt, so ist die behandelnde Stelle um eine entsprechende Stellungnahme zu ersuchen.“
  * § 434g Abs 1 Satz 5: „Soweit dies zur Beurteilung des vorläufigen Absehens vom Vollzug der Unterbringung erforderlich ist, hat das Gericht Äußerungen von psychiatrischen Einrichtungen und von anderen Betreuungseinrichtungen, in denen der Betroffene zuletzt behandelt oder betreut wurde, einzuholen.“
  * § 434g Abs 2: „Das Gutachten des Sachverständigen (§ 430 Abs. 1 Z 2) hat sich auch darauf zu erstrecken, ob es alternative Behandlungs- oder Betreuungsmaßnahmen gibt, die ein vorläufiges Absehen vom Vollzug einer Unterbringung ermöglichen könnten (§ 157a StVG).“
  * § 434g Abs 3: „Ist vorläufige Bewährungshilfe angeordnet (§ 433 Abs. 4), so hat der Leiter einer Geschäftsstelle der Bewährungshilfe seinen Bericht spätestens bis zum Beginn der Hauptverhandlung vorzulegen, der Bewährungshelfer ist vor der Entscheidung zu hören.“
  * § 434g Abs 4: „Soweit das Gericht dies für erforderlich hält, kann die Hauptverhandlung mit Zustimmung des Betroffenen zur Klärung der Voraussetzungen des Absehens vom Vollzug der Unterbringung für längstens zwei Monate vertagt werden.“
  * § 434g Abs 5: „Das vorläufige Absehen vom Vollzug der Unterbringung in einem forensisch-therapeutischen Zentrum (§ 157a StVG) ist Teil des Ausspruches über die Unterbringung und kann zugunsten und zum Nachteil des Betroffenen mit Berufung angefochten werden.“
  * § 434g Abs 6 Satz 1: „Zugleich legt das Gericht mit Beschluss die Bedingungen für das vorläufige Absehen vom Vollzug der Unterbringung fest (§ 157a Abs. 4 StVG).“
  * § 434g Abs 6 Satz 2: „Der Beschluss ist gesondert anfechtbar (§ 87).“
  * § 434g Abs 7: „Wird eine Bedingung festgelegt, die die Interessen des Opfers unmittelbar berührt, so ist das Opfer über deren Inhalt und ihre Bedeutung zu verständigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text): § 434g (0 Treffer). Dass das RIS unter dieser Norm nichts verzeichnet, heißt nicht, dass es dazu keine Rechtsprechung gibt, die sie anders zitiert (nicht geprüft). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Soweit das Gericht dies für erforderlich hält … mit Zustimmung des Betroffenen‘ (Abs 4):** Die Zustimmung ist notwendig (‚mit‘): Ohne sie ist die Vertagung ausgeschlossen; mit ihr entscheidet die Ansicht des Gerichts (Wertung, hinreichend). ‚Soweit‘ ist keine harte Grenze.
* **‚längstens zwei Monate‘ (Abs 4):** Der Text sagt nicht, wie zwei Monate gezählt werden und ob das Ende nach § 84 Abs 1 Z 5 verschoben wird. Das Modell rechnet sie wie `Grundlagen.Datum.plusMonate` (Tag mit gleicher Zahl, sonst letzter Tag des Monats) und nimmt die Grenze als Obergrenze: Ein späterer Termin ist ausgeschlossen, bis zur Grenze folgt daraus allein nichts (Annahme).
* **‚spätestens bis zum Beginn der Hauptverhandlung‘ (Abs 3):** Das Modell vergleicht die Tage (Annahme: Tageszählung ohne Verschiebung).
* **‚soweit dies erforderlich ist‘ (Abs 1 Satz 5):** Wertung als Eingabe; ‚soweit‘ ist keine harte Grenze.

## Befunde

* **Prüfung (`pruefung_beispiele`):** Die Pflichten treffen nur, wenn ihre Voraussetzung vorliegt (je Pflicht getrennt).
* **Bericht (`bericht_beispiele`):** Vorlage am Tag des Beginns genügt, einen Tag später nicht.
* **Vertagung (`vertagung_beispiele`, `vertagung_ohne_zustimmung_ausgeschlossen`, `vertagung_grenze_zwei_monate`):** Zwei Monate Obergrenze; ohne Zustimmung nie.

**Annahmen:** Alle Wertungen sind Eingaben (Voreinstellung nur offen).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 20 Mutanten, 19 gültig, 19 getötet, 0 überlebt, 1 ungültig. Für `aeusserungenEinholen`, `vertagungErmaechtigt` und `opferVerstaendigen` hat das Werkzeug keinen gültigen Mutanten; gezielte Mutanten (Hinreichend gegen Auslösend) wurden getötet. Siehe den Bericht zum Paket (`reviews/2026-12-21-stpo-paket-16.md`).

## Nicht modelliert

* @nicht-modelliert p434g/abs1/satz3: Verweis auf § 433 Abs 3 letzter Satz; der Pflichtenträger wird in `VorlaeufigeUnterbringung.pflichtentraegerNachOrt` gerechnet.
* @nicht-modelliert p434g/abs6/satz1: Das Festlegen der Bedingungen im Beschluss (§ 157a Abs 4 StVG) hat keinen eigenen Tatbestand im Text; die gesonderte Anfechtbarkeit steht in Satz 2.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 434g StPO, §§ 157a bis 157e StVG | `pruefung_beispiele`, `bericht_beispiele`, `vertagung_beispiele`, `vertagung_ohne_zustimmung_ausgeschlossen`, `vertagung_grenze_zwei_monate`

namespace AustrianLawLean.StPO.VorlaeufigesAbsehenVollzug

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Abs 1 und 2: Prüfung, Einholung, Gutachten -/

/-- § 434g Abs 1 Satz 1: Das Gericht hat von Amts wegen zu prüfen, ob vom Vollzug der Unterbringung vorläufig abzusehen ist (Pflicht, `besteht`, im Verfahren zur Unterbringung; sonst nicht geregelt).
    * @key p434g/abs1/satz1 -/
def absehenVonAmtsWegenPruefen (verfahrenZurUnterbringung : Bool) : Ausgang :=
  if verfahrenZurUnterbringung then .besteht else .nichtGeregelt

/-- § 434g Abs 1 Satz 2: Ist der Betroffene vorläufig untergebracht, hat das Gericht den Leiter des Zentrums zu beauftragen, die Voraussetzungen des vorläufigen Absehens zu klären (Pflicht, `besteht`, bei vorläufiger Unterbringung; sonst nicht geregelt).
    * @key p434g/abs1/satz2 -/
def leiterBeauftragen (vorlaeufigUntergebracht : Bool) : Ausgang :=
  if vorlaeufigUntergebracht then .besteht else .nichtGeregelt

/-- § 434g Abs 1 Satz 4: Wird der Betroffene sonst wegen seiner psychischen Störung ärztlich behandelt, ist die behandelnde Stelle um eine Stellungnahme zu ersuchen (Pflicht bei ärztlicher Behandlung; sonst nicht geregelt).
    * @key p434g/abs1/satz4 -/
def behandelndeStelleErsuchen (sonstAerztlichBehandelt : Bool) : Ausgang :=
  if sonstAerztlichBehandelt then .besteht else .nichtGeregelt

/-- § 434g Abs 1 Satz 5: Soweit dies zur Beurteilung erforderlich ist, hat das Gericht Äußerungen von psychiatrischen und anderen Betreuungseinrichtungen, in denen der Betroffene zuletzt behandelt oder betreut wurde, einzuholen (hinreichend: erforderlich `besteht`; nein: nicht geregelt, ‚soweit‘ ist keine harte Grenze; offen: offen).
    * @key p434g/abs1/satz5 -/
def aeusserungenEinholen (erforderlich : Wertung) : Ausgang := vonWertungHinreichend erforderlich

/-- § 434g Abs 2: Das Gutachten des Sachverständigen (§ 430 Abs 1 Z 2) hat sich auch darauf zu erstrecken, ob es alternative Behandlungs- oder Betreuungsmaßnahmen gibt, die ein vorläufiges Absehen ermöglichen könnten (Pflicht, `besteht`, wenn ein Gutachten erstattet wird; sonst nicht geregelt).
    * @key p434g/abs2 -/
def gutachtenErstrecktSichAufAlternativen (gutachtenErstattet : Bool) : Ausgang :=
  if gutachtenErstattet then .besteht else .nichtGeregelt

/-- Beispiele zu den Pflichten des Gerichts (beidseitig, je Pflicht). -/
theorem pruefung_beispiele :
    absehenVonAmtsWegenPruefen true = .besteht ∧ absehenVonAmtsWegenPruefen false = .nichtGeregelt ∧
    leiterBeauftragen true = .besteht ∧ leiterBeauftragen false = .nichtGeregelt ∧
    behandelndeStelleErsuchen true = .besteht ∧ behandelndeStelleErsuchen false = .nichtGeregelt ∧
    aeusserungenEinholen .ja = .besteht ∧ aeusserungenEinholen .nein = .nichtGeregelt ∧ aeusserungenEinholen .offen = .offen ∧
    gutachtenErstrecktSichAufAlternativen true = .besteht ∧ gutachtenErstrecktSichAufAlternativen false = .nichtGeregelt := by
  decide

/-! ## Abs 3: Bericht der Bewährungshilfe -/

/-- § 434g Abs 3: Ist vorläufige Bewährungshilfe angeordnet, hat der Leiter der Geschäftsstelle seinen Bericht spätestens bis zum Beginn der Hauptverhandlung vorzulegen: Die Vorlage am Tag des Beginns oder davor erfüllt die Pflicht (`besteht`), eine spätere nicht (`ausgeschlossen`); ohne angeordnete Bewährungshilfe nicht geregelt. Der Tag wird als Tageszahl verglichen (Annahme).
    * @key p434g/abs3 -/
def berichtVorgelegt (bewaehrungshilfeAngeordnet : Bool) (vorlage beginnHauptverhandlung : Datum) : Ausgang :=
  if !bewaehrungshilfeAngeordnet then .nichtGeregelt
  else if vorlage.toTag ≤ beginnHauptverhandlung.toTag then .besteht else .ausgeschlossen

/-- Beispiele zum Bericht: am Tag des Beginns (10. Dezember 2026) und davor; einen Tag später. -/
theorem bericht_beispiele :
    berichtVorgelegt true ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩ = .besteht ∧ berichtVorgelegt true ⟨2026, 12, 9⟩ ⟨2026, 12, 10⟩ = .besteht ∧
    berichtVorgelegt true ⟨2026, 12, 11⟩ ⟨2026, 12, 10⟩ = .ausgeschlossen ∧ berichtVorgelegt false ⟨2026, 12, 11⟩ ⟨2026, 12, 10⟩ = .nichtGeregelt := by
  decide

/-! ## Abs 4: Vertagung -/

/-- § 434g Abs 4: Soweit das Gericht dies für erforderlich hält, kann die Hauptverhandlung mit Zustimmung des Betroffenen zur Klärung der Voraussetzungen für längstens zwei Monate vertagt werden. Die Zustimmung ist notwendig: ohne sie ausgeschlossen; mit ihr entscheidet die Ansicht des Gerichts (hinreichend: ja `besteht`, nein nicht geregelt); ist die Zustimmung offen, bleibt das Ergebnis offen.
    * @key p434g/abs4 -/
def vertagungErmaechtigt (gerichtHaeltFuerErforderlich zustimmungDesBetroffenen : Wertung) : Ausgang :=
  match zustimmungDesBetroffenen with
  | .nein => .ausgeschlossen
  | .ja => vonWertungHinreichend gerichtHaeltFuerErforderlich
  | .offen => .offen

/-- Die Obergrenze: ein neuer Termin liegt später als zwei Monate nach dem bisherigen Beginn (`Datum.plusMonate`): ausgeschlossen; bis dahin folgt daraus allein nichts (nicht geregelt).
    * @key p434g/abs4 -/
def vertagungsdauer (bisherigerBeginn neuerTermin : Datum) : Ausgang :=
  if neuerTermin.toTag ≤ (bisherigerBeginn.plusMonate 2).toTag then .nichtGeregelt else .ausgeschlossen

/-- Ohne Zustimmung des Betroffenen keine Vertagung nach Abs 4 (Allsatz). -/
theorem vertagung_ohne_zustimmung_ausgeschlossen (w : Wertung) : vertagungErmaechtigt w .nein = .ausgeschlossen := rfl

/-- Die Grenze der zwei Monate (Allsatz): Ein Termin, der nicht später liegt, wird nicht ausgeschlossen. -/
theorem vertagung_grenze_zwei_monate (d t : Datum) (h : t.toTag ≤ (d.plusMonate 2).toTag) : vertagungsdauer d t ≠ .ausgeschlossen := by
  simp [vertagungsdauer, h]

/-- Beispiele zur Vertagung: Beginn am 10. Dezember 2026, Grenze der 10. Februar 2027; am Februartag 28. ein Tag später als die Grenze, am Grenztag nicht; Zustimmung beidseitig. -/
theorem vertagung_beispiele :
    vertagungsdauer ⟨2026, 12, 10⟩ ⟨2027, 2, 10⟩ = .nichtGeregelt ∧ vertagungsdauer ⟨2026, 12, 10⟩ ⟨2027, 2, 11⟩ = .ausgeschlossen ∧
    vertagungsdauer ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = .nichtGeregelt ∧ vertagungsdauer ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = .ausgeschlossen ∧
    vertagungErmaechtigt .ja .ja = .besteht ∧ vertagungErmaechtigt .nein .ja = .nichtGeregelt ∧
    vertagungErmaechtigt .offen .ja = .offen ∧ vertagungErmaechtigt .ja .offen = .offen := by
  decide

/-! ## Abs 5 bis 7: Anfechtung und Verständigung -/

/-- § 434g Abs 5: Das vorläufige Absehen vom Vollzug ist Teil des Ausspruchs über die Unterbringung und kann zugunsten und zum Nachteil des Betroffenen mit Berufung angefochten werden (`besteht`, wenn über das Absehen entschieden wurde; sonst nicht geregelt).
    * @key p434g/abs5 -/
def berufungGegenAbsehen (absehenEntschieden : Bool) : Ausgang :=
  if absehenEntschieden then .besteht else .nichtGeregelt

/-- § 434g Abs 6 Satz 2: Der Beschluss über die Bedingungen ist gesondert anfechtbar (§ 87): `besteht`, wenn ein solcher Beschluss ergangen ist; sonst nicht geregelt.
    * @key p434g/abs6/satz2 -/
def beschlussGesondertAnfechtbar (bedingungenFestgelegt : Bool) : Ausgang :=
  if bedingungenFestgelegt then .besteht else .nichtGeregelt

/-- § 434g Abs 7: Wird eine Bedingung festgelegt, die die Interessen des Opfers unmittelbar berührt, ist das Opfer über deren Inhalt und Bedeutung zu verständigen (Pflicht, `besteht`: ja bei Wertung ja; nein: nicht geregelt; offen: offen).
    * @key p434g/abs7 -/
def opferVerstaendigen (bedingungBeruehrtOpferUnmittelbar : Wertung) : Ausgang :=
  vonWertungHinreichend bedingungBeruehrtOpferUnmittelbar

/-- Beispiele zu Anfechtung und Verständigung (beidseitig). -/
theorem anfechtung_beispiele :
    berufungGegenAbsehen true = .besteht ∧ berufungGegenAbsehen false = .nichtGeregelt ∧
    beschlussGesondertAnfechtbar true = .besteht ∧ beschlussGesondertAnfechtbar false = .nichtGeregelt ∧
    opferVerstaendigen .ja = .besteht ∧ opferVerstaendigen .nein = .nichtGeregelt ∧ opferVerstaendigen .offen = .offen := by
  decide

end AustrianLawLean.StPO.VorlaeufigesAbsehenVollzug
