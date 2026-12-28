import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Kinder- und Jugendhilfegesetz (StKJHG): Gefährdungsabklärung und Erziehungshilfen (§§ 24 bis 30, § 50 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026. Gesetzesnummer 20001012. Dokumentnummern: § 24 `LST40014810`, § 25
`LST40022784` (ab 10. 7. 2018; davor `LST40014811`), § 26 `LST40014812`, § 27 `LST40014813`, § 28 `LST40014814`, § 29 `LST40014815`, § 30
`LST40014816`, § 50 `LST40014836` (außer § 25 ab 31. 12. 2013). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wortlaut

§ 24 Abs 1: „Voraussetzung für die Gewährung von Erziehungshilfen sind die Gefährdungsabklärung (§ 25) und die Erstellung eines
Hilfeplanes (§ 26).“

§ 25 Abs 1 (Auszug): „ist die Gefährdungsabklärung unter Berücksichtigung der Dringlichkeit unverzüglich einzuleiten und
durchzuführen, um das Gefährdungsrisiko einzuschätzen.“ Abs 6: „Die Gefährdungseinschätzung hat im Zusammenwirken von zumindest
zwei Fachkräften zu erfolgen.“

§ 26 Abs 2: „Der Hilfeplan und die Wirkung der gewährten Erziehungshilfen sind in angemessenen Zeitabständen, zumindest einmal
jährlich, zu überprüfen und die gewährte Hilfe gegebenenfalls anzupassen oder abzuschließen.“

§ 27 Abs 1: „Wird das Kindeswohl nicht gewährleistet und ist zu erwarten, dass eine (potentielle) Gefährdung bei Verbleib in der
Familie oder im sonstigen bisherigen Wohnumfeld abgewendet werden kann, ist Kindern und Jugendlichen Unterstützung der
Erziehung zu gewähren.“

§ 28 Abs 1: „Ist das Kindeswohl gefährdet und ist zu erwarten, dass die Gefährdung nur durch Betreuung außerhalb der Familie
oder des sonstigen bisherigen Wohnumfeldes abgewendet werden kann, ist Kindern und Jugendlichen volle Erziehung zu gewähren,
sofern der Kinder- und Jugendhilfeträger mit der Pflege und Erziehung zur Gänze betraut ist.“

§ 29 Abs 2: „Der Abschluss, die Abänderung und die Aufkündigung dieser Vereinbarung bedürfen der Schriftform.“ Abs 3: „Die
Vereinbarung muss den Umfang der Übertragung der Obsorge, die vereinbarte Hilfe und deren erwartete Dauer enthalten.“

§ 30 Abs 1: „Stimmen die Eltern oder sonst mit Pflege und Erziehung betraute Personen notwendigen Erziehungshilfen nicht zu, hat
der Kinder- und Jugendhilfeträger bei Gericht die nötigen gerichtlichen Verfügungen, wie etwa die Entziehung der Obsorge oder von
Teilbereichen der Obsorge (§ 181 ABGB), zu beantragen.“ Abs 2: „Bei Gefahr im Verzug hat der Kinder- und Jugendhilfeträger
unverzüglich erforderliche Erziehungshilfen zu gewähren und die notwendigen Anträge bei einem ordentlichen Gericht zu stellen
(§ 211 ABGB).“

## Rechtsprechung

* LVwG Steiermark 40.14-2407/2025 (11. 7. 2025), ECLI:AT:LVWGST:2025:LVwG.40.14.2407.2025.5 (Rechtssatz): »Nach der
  Rechtsprechung des VwGH ist die Jugendwohlfahrtsbehörde bei der Gewährung von Hilfen zur Erziehung nicht zu hoheitlichem
  Einschreiten ermächtigt.« (VwGH 93/11/0221 zum Jugendwohlfahrtsrecht vor diesem Gesetz; der Rechtssatz nennt daneben 2011/11/0055; unter dieser Zahl steht im RIS eine
  Entscheidung zum Tiroler Krankenanstaltenrecht, gemeint ist offenbar 2011/11/0005, siehe unten). Über die Erziehungshilfe wird nicht mit Bescheid entschieden; ohne
  Zustimmung ist nach § 30 Abs 1 das Gericht anzurufen (`grundlage`).
* VwGH 2011/11/0005 (26. 6. 2012), ECLI:AT:VWGH:2012:2011110005.X02 (Rechtssatz, zum Jugendwohlfahrtsgesetz 1991): Bei der
  Gewährung von Hilfen zur Erziehung schreitet die Behörde nicht hoheitlich ein; die Verwaltungsverfahrensgesetze gelten
  insoweit nicht.
* Suchen (28. 12. 2026) nach den Normen `KJHG Stmk 2013` (Vwgh, Lvwg) und `JWG Stmk 1991` (Vwgh): keine weitere Entscheidung
  zu §§ 24 bis 30 außer der folgenden.
* VwGH Ra 2024/11/0149 (22. 10. 2025), Rechtssatz 4, ECLI:AT:VWGH:2025:RA2024110149.L03: Die Betreuung junger Erwachsener bei
  Pflegepersonen (§ 31) knüpft an die Umschreibung der vollen Erziehung in § 28 Abs 2 an; deshalb stehen die Leistungen des § 34
  auch dann zu. Betrifft die hier nicht modellierten Formen des § 28 Abs 2.

## Lesarten

* **Volle Erziehung ohne Betrauung.** § 28 gewährt sie nur, „sofern“ der Träger zur Gänze betraut ist. Ist nur die Betreuung
  außerhalb geeignet, der Träger aber nicht betraut, meldet `art` `betrauungFehlt`; dann zeigt § 30 den Weg.
* **Gefahr im Verzug und § 24.** § 30 Abs 2 verlangt sofortiges Gewähren; ob dafür Abklärung und Hilfeplan schon vorliegen
  müssen, sagt der Text nicht. `voraussetzungen` gibt dann ohne beides `offen`.
* **Jährliche Überprüfung.** ‚Zumindest einmal jährlich‘ lässt offen, ob zwölf Monate oder ein Kalenderjahr gemeint sind.
  Bis zum Jahrestag der letzten Überprüfung ist sie eingehalten; ist ein ganzes Kalenderjahr ohne Überprüfung verstrichen,
  nicht; dazwischen `offen`. Kürzere „angemessene“ Abstände können früher verlangen; das prüft das Modell nicht.

## Geltungsbeginn

§§ 24 bis 30 seit 31. 12. 2013. Die frühere Fassung des § 25 (`LST40014811`, bis 9. 7. 2018) wurde gelesen; sie unterscheidet
sich nur in Abs 4 (‚Daten‘ statt ‚personenbezogene Daten‘), der nicht modelliert ist. § 50 Abs 1: Hilfen
zur Erziehung nach dem 5. Abschnitt StJWG 1991 sind als Erziehungshilfen weiterzuführen, Vereinbarungen nach § 38 Abs 1 StJWG
1991 „bleiben aufrecht und gelten als Vereinbarungen gemäß § 29“ (`grundlage` mit `vereinbarungBesteht`).

## Fristen neben diesem Gesetz (nicht hier gerechnet)

* § 211 Abs 1 ABGB: Bei Gefahr im Verzug beantragt der Träger die gerichtliche Entscheidung unverzüglich, jedenfalls innerhalb
  von acht Tagen (`ABGB.KjhtAufgaben`).
* § 107a AußStrG: Das Kind oder die Person, in deren Obsorge eingegriffen wurde, kann die vorläufige Maßnahme binnen vier
  Wochen nach ihrem Beginn prüfen lassen, nach ihrem Ende binnen drei Monaten (`AussStrG.VorlaeufigeMassnahmenKjht`).

## Nicht modelliert

* § 25 Abs 2 bis 4 (Inhalt, Erkenntnisquellen, Beteiligung und Pflichten der Eltern) und Abs 5 (Mitwirkung der Mitteilungspflichtigen).
* § 26 Abs 1 (Inhalt des Hilfeplans, Wille der Beteiligten) und Abs 3 (zwei Fachkräfte „erforderlichenfalls“): Wertungen.
* § 27 Abs 2 (Umfang der Unterstützung) und § 28 Abs 2 (Formen der vollen Erziehung; `Einrichtungen`, `Pflege`).
-/

-- Modultabelle: §§ 24 bis 30, 50 Abs 1 StKJHG | `stkjhg_keine_hilfe_ohne_hilfeplan`, `stkjhg_ohne_zustimmung_nie_vereinbarung`

namespace AustrianLawLean.StKJHG.Erziehungshilfen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 25 Abs 1: Ist die Gefährdungsabklärung einzuleiten? Bei konkretem Verdacht der Gefährdung des Kindeswohls, insbesondere
aus gesetzlichen Mitteilungen, berufsrechtlichen Verpflichtungen oder glaubhaften Mitteilungen Dritter. Ausgewiesen: gibt bis
auf den Stichtag die Eingabe weiter. -/
def abklaerungPflicht (stichtag : Datum) (konkreterVerdacht : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen else konkreterVerdacht

/-- § 25 Abs 6: Erfolgte die Gefährdungseinschätzung im Zusammenwirken von zumindest zwei Fachkräften? -/
def einschaetzungOrdnungsgemaess (stichtag : Datum) (fachkraefte : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then none else some (decide (2 ≤ fachkraefte))

/-- § 24 Abs 1, § 50 Abs 1 Satz 1: Liegen die Voraussetzungen der Erziehungshilfe vor? Gefährdungsabklärung und Hilfeplan sind
nötig; bei Gefahr im Verzug ist offen, ob beides schon vorliegen muss. Eine weiterzuführende Hilfe nach dem StJWG 1991
(`altHilfe`) ist nicht an diesem Maßstab zu messen (`offen`). `ja` heißt nur: diese beiden Voraussetzungen sind erfüllt. -/
def voraussetzungen (stichtag : Datum) (abklaerung hilfeplan gefahrImVerzug altHilfe : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen
  else if abklaerung && hilfeplan then .ja
  else if gefahrImVerzug || altHilfe then .offen else .nein

/-- Befund der Gefährdungseinschätzung. -/
structure Lage where
  /-- Das Kindeswohl wird nicht gewährleistet (§ 27). -/
  wohlNichtGewaehrleistet : Wertung
  /-- Das Kindeswohl ist gefährdet (§ 28). -/
  gefaehrdet : Wertung
  /-- Die Gefährdung ist zu Hause bzw. im bisherigen Wohnumfeld abwendbar (zu erwarten). -/
  abwendbarZuHause : Wertung
  /-- § 28 Abs 1: Der Träger ist mit der Pflege und Erziehung zur Gänze betraut. -/
  zurGaenzeBetraut : Bool

/-- Welche Erziehungshilfe zu gewähren ist (§ 24 Abs 2). -/
inductive Art where
  /-- § 27. -/
  | unterstuetzung
  /-- § 28. -/
  | volleErziehung
  /-- Betreuung außerhalb wäre nötig, der Träger ist aber nicht betraut (§ 30). -/
  | betrauungFehlt
  /-- Keine dieser Pflichten ist ausgelöst. -/
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 27 Abs 1 und § 28 Abs 1: Art der Erziehungshilfe. Ist die Gefährdung zu Hause abwendbar, gilt § 27; ist sie nur außerhalb
abwendbar, § 28 (nur bei Betrauung zur Gänze). Ein gefährdetes Kindeswohl ist auch nicht gewährleistet: Für § 27 genügt eines
von beiden. Vorausgesetzt ist, dass es um Kinder oder Jugendliche geht (§§ 27, 28); das Alter wird nicht geprüft. -/
def art (stichtag : Datum) (l : Lage) : Art :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen
  else match l.abwendbarZuHause with
    | .ja => match Wertung.oder l.wohlNichtGewaehrleistet l.gefaehrdet with
      | .ja => .unterstuetzung
      | .nein => .keine
      | .offen => .offen
    | .nein => match l.gefaehrdet with
      | .ja => if l.zurGaenzeBetraut then .volleErziehung else .betrauungFehlt
      | .nein => .keine
      | .offen => .offen
    | .offen => if l.wohlNichtGewaehrleistet = .nein && l.gefaehrdet = .nein then .keine else .offen

/-- Grundlage, auf der die Hilfe gewährt wird (§§ 29, 30). -/
inductive Grundlage where
  /-- § 29: schriftliche Vereinbarung. -/
  | vereinbarung
  /-- § 29 Abs 2: Zustimmung, aber die Schriftform fehlt. -/
  | schriftformFehlt
  /-- § 29 Abs 2: Die Vereinbarung ist nicht schriftlich aufgekündigt, die Zustimmung fehlt aber; ob dann das Gericht anzurufen
  ist, sagt der Text nicht. -/
  | kuendigungFehlt
  /-- § 30 Abs 1: Antrag bei Gericht. -/
  | gerichtsantrag
  /-- § 30 Abs 2: sofort gewähren und Anträge stellen. -/
  | sofortUndAntrag
  /-- § 30 Abs 2 bei Einverständnis oder noch bestehender Vereinbarung: sofort gewähren; welche Anträge dann „notwendig“ sind, ist offen. -/
  | sofortAntragOffen
  deriving DecidableEq, Repr

/-- §§ 29 und 30, § 50 Abs 1: Auf welcher Grundlage wird gewährt? `vereinbarungBesteht`: eine schriftlich geschlossene und nicht
schriftlich aufgekündigte Vereinbarung, auch eine alte nach § 38 Abs 1 StJWG 1991. Bei Gefahr im Verzug ist sofort zu
gewähren; sonst entscheiden Vereinbarung und Zustimmung. Vorausgesetzt ist, dass die Erziehungshilfe notwendig ist (§ 30 Abs 1); das
prüft die Funktion nicht. `none` vor dem 31. 12. 2013. -/
def grundlage (stichtag : Datum) (gefahrImVerzug zustimmung schriftlich vereinbarungBesteht : Bool) : Option Grundlage :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then none
  else some (if gefahrImVerzug then
      (if zustimmung || vereinbarungBesteht then .sofortAntragOffen else .sofortUndAntrag)
    else if vereinbarungBesteht then (if zustimmung then .vereinbarung else .kuendigungFehlt)
    else if !zustimmung then .gerichtsantrag
    else if schriftlich then .vereinbarung else .schriftformFehlt)

/-- § 29 Abs 3: Was die Vereinbarung enthalten muss. -/
inductive Pflichtangabe where
  | obsorgeUmfang
  | hilfe
  | erwarteteDauer
  deriving DecidableEq, Repr

def pflichtangaben : List Pflichtangabe := [.obsorgeUmfang, .hilfe, .erwarteteDauer]

/-- § 29 Abs 3: Fehlende Pflichtangaben. -/
def fehlendeAngaben (angaben : List Pflichtangabe) : List Pflichtangabe :=
  pflichtangaben.filter (fun a => !angaben.contains a)

/-- § 26 Abs 2: Ist die jährliche Überprüfung am Tag `heute` eingehalten? `letzte`: Tag der letzten Überprüfung (bzw. der
Erstellung des Plans). Liegt `heute` davor, `offen` (unmögliche Angabe). Bis zum Jahrestag ja, nach Ablauf eines ganzen Kalenderjahres ohne Überprüfung nein, dazwischen offen. -/
def jahresueberpruefung (letzte heute : Datum) : Wertung :=
  if Datum.lt letzte ⟨2013, 12, 31⟩ || Datum.lt heute letzte then .offen
  else if Datum.le heute (Datum.plusJahre letzte 1) then .ja
  else if letzte.jahr + 1 < heute.jahr then .nein
  else .offen

/-! ## Sätze und Beispiele -/

/-- Ohne Hilfeplan sind die Voraussetzungen nicht erfüllt, wenn keine Gefahr im Verzug ist und keine Alt-Hilfe (§ 50 Abs 1)
weiterzuführen ist. -/
theorem stkjhg_keine_hilfe_ohne_hilfeplan (stichtag : Datum) (h : Datum.lt stichtag ⟨2013, 12, 31⟩ = false) (abklaerung : Bool) :
    voraussetzungen stichtag abklaerung false false false = .nein := by
  simp [voraussetzungen, h]

/-- Ohne Zustimmung wird die Hilfe nie auf eine Vereinbarung gestützt. -/
theorem stkjhg_ohne_zustimmung_nie_vereinbarung (stichtag : Datum) (gefahr schriftlich besteht : Bool) :
    grundlage stichtag gefahr false schriftlich besteht ≠ some .vereinbarung := by
  unfold grundlage
  split
  · decide
  · cases gefahr <;> cases schriftlich <;> cases besteht <;> decide

/-- Muster: Gefährdung nur außerhalb abwendbar, Träger betraut. -/
def musterVoll : Lage := ⟨.ja, .ja, .nein, true⟩

example : art ⟨2026, 3, 1⟩ musterVoll = .volleErziehung := by decide
example : art ⟨2026, 3, 1⟩ { musterVoll with zurGaenzeBetraut := false } = .betrauungFehlt := by decide
example : art ⟨2026, 3, 1⟩ { musterVoll with abwendbarZuHause := .ja } = .unterstuetzung := by decide
example : art ⟨2026, 3, 1⟩ ⟨.nein, .nein, .ja, true⟩ = .keine := by decide
example : art ⟨2026, 3, 1⟩ ⟨.nein, .nein, .offen, true⟩ = .keine := by decide
example : art ⟨2026, 3, 1⟩ ⟨.offen, .ja, .ja, true⟩ = .unterstuetzung := by decide
example : art ⟨2026, 3, 1⟩ ⟨.ja, .nein, .ja, true⟩ = .unterstuetzung := by decide
example : art ⟨2026, 3, 1⟩ ⟨.offen, .nein, .ja, true⟩ = .offen := by decide
example : art ⟨2026, 3, 1⟩ ⟨.ja, .ja, .offen, true⟩ = .offen := by decide
example : art ⟨2013, 12, 30⟩ musterVoll = .offen := by decide
example : abklaerungPflicht ⟨2026, 3, 1⟩ .ja = .ja := by decide
example : abklaerungPflicht ⟨2013, 12, 30⟩ .ja = .offen := by decide
example : einschaetzungOrdnungsgemaess ⟨2026, 3, 1⟩ 2 = some true := by decide
example : einschaetzungOrdnungsgemaess ⟨2026, 3, 1⟩ 1 = some false := by decide
example : voraussetzungen ⟨2026, 3, 1⟩ false false false false = .nein := by decide
example : voraussetzungen ⟨2026, 3, 1⟩ true false false false = .nein :=
  stkjhg_keine_hilfe_ohne_hilfeplan ⟨2026, 3, 1⟩ (by decide) true
example : voraussetzungen ⟨2026, 3, 1⟩ false true false false = .nein := by decide
example : voraussetzungen ⟨2026, 3, 1⟩ true true false false = .ja := by decide
example : voraussetzungen ⟨2026, 3, 1⟩ false false true false = .offen := by decide
example : voraussetzungen ⟨2026, 3, 1⟩ false false false true = .offen := by decide
example : grundlage ⟨2026, 3, 1⟩ false true true false = some .vereinbarung := by decide
example : grundlage ⟨2026, 3, 1⟩ false true false false = some .schriftformFehlt := by decide
example : grundlage ⟨2026, 3, 1⟩ false true false true = some .vereinbarung := by decide
example : grundlage ⟨2026, 3, 1⟩ false false false true = some .kuendigungFehlt := by decide
example : grundlage ⟨2026, 3, 1⟩ false false true false = some .gerichtsantrag := by decide
example : grundlage ⟨2026, 3, 1⟩ true false false false = some .sofortUndAntrag := by decide
example : grundlage ⟨2026, 3, 1⟩ true true true false = some .sofortAntragOffen := by decide
example : grundlage ⟨2026, 3, 1⟩ true false false true = some .sofortAntragOffen := by decide
example : fehlendeAngaben [.obsorgeUmfang, .hilfe] = [.erwarteteDauer] := by decide
example : fehlendeAngaben pflichtangaben = [] := by decide
/-! Grenztage der Jahresüberprüfung nach der Überprüfung am 15. 3. 2025. -/
example : jahresueberpruefung ⟨2025, 3, 15⟩ ⟨2025, 3, 14⟩ = .offen := by decide +kernel
example : jahresueberpruefung ⟨2025, 3, 15⟩ ⟨2026, 3, 15⟩ = .ja := by decide +kernel
example : jahresueberpruefung ⟨2025, 3, 15⟩ ⟨2026, 3, 16⟩ = .offen := by decide +kernel
example : jahresueberpruefung ⟨2025, 3, 15⟩ ⟨2026, 12, 31⟩ = .offen := by decide +kernel
example : jahresueberpruefung ⟨2025, 3, 15⟩ ⟨2027, 1, 1⟩ = .nein := by decide +kernel
example : jahresueberpruefung ⟨2024, 2, 29⟩ ⟨2025, 2, 28⟩ = .ja := by decide +kernel
example : jahresueberpruefung ⟨2024, 2, 29⟩ ⟨2025, 3, 1⟩ = .offen := by decide +kernel
example : jahresueberpruefung ⟨2013, 12, 31⟩ ⟨2013, 12, 31⟩ = .ja := by decide +kernel
example : jahresueberpruefung ⟨2013, 12, 30⟩ ⟨2014, 1, 15⟩ = .offen := by decide +kernel

end AustrianLawLean.StKJHG.Erziehungshilfen
