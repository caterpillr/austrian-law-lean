import AustrianLawLean.SPG.Aufschub
import AustrianLawLean.SPG.Behoerden

/-!
# Fehlalarm, falscher Notruf, Bergung: Wer zahlt den Polizeieinsatz? Und wann zahlt der Staat? (§§ 92, 92a SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 92 (`NOR40154234`) in Kraft ab 1. September 2013, § 92a (`NOR40263028`) in Kraft ab 23. Juli 2024.

* **Fehlalarm:** Löst eine Alarmanlage einen Polizeieinsatz aus, ohne dass Gefahr bestand, zahlt der, den die Anlage schützt: 87 Euro, bei direkter Verbindung zur Polizei oder Telefonwählgerät 218 Euro, unter bestimmten Bedingungen 131.
* **Falscher Notruf:** Wer absichtlich falschen Alarm schlägt, zahlt den Einsatz.
* **Grob leichtsinnig in Gefahr:** Wer sich grob fahrlässig in Lebensgefahr bringt, zahlt den Einsatz ebenfalls: 34 Euro je Polizist und angefangener Stunde, 53 Euro je Hubschrauberminute.
* **Der Bund zahlt,** wenn die Polizei bewusst zugewartet hat, wenn sie eine fremde Sache benützt und beschädigt hat oder wenn eine Tarnidentität Schaden anrichtet.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 92 und 92a SPG. Beim VfGH gab es keine Treffer. Zu § 92 Z 1 siehe `SPG.Aufschub`.

* **VwGH Ra 2017/01/0040** (Dokumentnummer `JWR_2017010040_20170228L01`): Ein technischer Defekt, eine zu empfindliche Einstellung oder ein Blitzschlag sind Fehlalarme; dann »ist Ersatz zu leisten«. Flieht ein Einbrecher wegen des Alarms, tritt »keine Ersatzpflicht ein, auch wenn keine sichtbaren Spuren einer Gewaltanwendung vorliegen«.
* **VwGH Ra 2017/01/0040** (Dokumentnummer `JWR_2017010040_20170228L02`): Gibt es »keine konkreten Anhaltspunkte« für eine Gefahr, muss die Behörde keine annehmen.
* **VwGH Ra 2016/01/0266** (Dokumentnummer `JWR_2016010266_20170425L03`): »Allein das Unterbrechen des vor Alarmauslösung verrichteten Dienstes und die darauf folgende Kontrolle des alarmgesicherten Objekts stellt bereits ein Einschreiten« dar.
* **VwGH Ro 2021/01/0022** (`ECLI:AT:VWGH:2022:RO2021010022.J01`): Die Behörde hat »kein verwaltungsbehördliches Mäßigungs- oder Verzichtsrecht«.
* **VwGH Ro 2021/01/0022** (`ECLI:AT:VWGH:2022:RO2021010022.J03`): Werden mehrere gerettet und lässt sich der Aufwand aufteilen, gibt es »keine Grundlage für die Vorschreibung der gesamten Aufwendungen an lediglich eine dieser Personen«.
* **VwGH Ro 2020/01/0009** (Dokumentnummer `JWR_2020010009_20200722J02`): Der Bund zahlt nicht an sich selbst, etwa für den Fehlalarm in einem Gerichtsgebäude.

## Befunde

* **Auf Verschulden kommt es beim Fehlalarm nicht an** (`spg_fehlalarm`): Auch ein technischer Defekt kostet. War ein Einbrecher am Werk, zahlt man nichts.
* **Melden spart 87 Euro** (`spg_fehlalarm_hoehe`): Wer eine direkt verbundene Anlage bei der Polizei meldet und einer verlangten Datenverarbeitung zustimmt, zahlt 131 statt 218 Euro.
* **Leichte Unachtsamkeit am Berg kostet nach § 92a nichts** (`spg_einsatzkosten`): Nötig ist grobe Fahrlässigkeit.
* **Der Hubschrauber macht den Einsatz teuer** (`spg_einsatzkosten_hoehe`): Zwei Polizisten für zwei Stunden kosten 136 Euro, eine Stunde Hubschrauber 3 180.
* **Irrtum ist frei** (`spg_einsatzkosten`): Wer glaubt, dass jemand in Gefahr ist, und den Notruf wählt, zahlt nichts, auch wenn nichts war.

## Auslegung

* **Grob fahrlässig** ist nach § 6 Abs 3 StGB, wer ungewöhnlich und auffallend sorgfaltswidrig handelt, sodass ein Schaden geradezu wahrscheinlich vorhersehbar war. Ob das zutrifft, ist eine Eingabe.
* **Nur die Kosten der Polizei:** Bergrettung, Rettung und private Hubschrauber verrechnen eigene Kosten; dazu sagt § 92a nichts.
* **Luftfahrzeug:** Der Minutensatz enthält die Kosten der Besatzung. Die Stunden der übrigen Polizisten kommen dazu.
* **Beträge:** §§ 4 (`NOR40202424`) und 4a (`NOR40202425`) der Sicherheitsgebühren-Verordnung, BGBl. Nr. 389/1996 (Gesetzesnummer 10005982), geltende Fassung.
* **Schäden durch rechtswidriges Handeln** ersetzt der Bund nach dem Amtshaftungsgesetz, Schäden durch Zwang gegen Unbeteiligte nach dem Polizeibefugnis-Entschädigungsgesetz (`PolBEG.Anspruch`).

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder: § 92 seit 1. September 2013, § 92a seit 23. Juli 2024. Für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p92/s1: Verweis auf das Polizeibefugnis-Entschädigungsgesetz (Verfahren und Verjährung); siehe `PolBEG.Verfahren`.
* Strafen für den Missbrauch von Notrufen und für falsche Anzeigen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 92, 92a SPG, VwGH Ra 2017/01/0040, Ra 2016/01/0266, Ro 2021/01/0022, Ro 2020/01/0009 | `spg_entschaedigung`, `spg_fehlalarm`, `spg_fehlalarm_hoehe`, `spg_einsatzkosten`, `spg_einsatzkosten_hoehe`, `spg_kostenersatz_behoerde`

namespace AustrianLawLean.SPG.Kostenersatz

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Der Bund zahlt (§ 92) -/

/-- Woher ein Schaden kommt. -/
inductive Schadensgrund where
  /-- Die Polizei hat das Einschreiten aufgeschoben (§ 23); Eingaben wie bei `Aufschub.bundHaftet`. -/
  | aufschub (bewusst verhinderbar : Wertung)
  /-- Die Polizei hat eine fremde Sache in Anspruch genommen. `fuerHilfeOderAbwehr`: für die erste allgemeine Hilfeleistung oder zur Abwehr eines gefährlichen Angriffs. `anDerSache`: Der Schaden entstand beim Gebrauch an dieser Sache. -/
  | sacheBenuetzt (fuerHilfeOderAbwehr anDerSache : Wertung)
  /-- Eine Urkunde, die über die Identität eines Menschen täuscht (§ 54a), wurde im Rechtsverkehr verwendet. -/
  | tarnurkunde (dadurchEntstanden : Wertung)
  deriving DecidableEq, Repr

/-- § 92: Haftet der Bund, auch wenn niemand einen Fehler gemacht hat?
    * @key p92/t1/satz1
    * @key p92/z1
    * @key p92/z2
    * @key p92/z3 -/
def Schadensgrund.bundHaftet : Schadensgrund → Wertung
  | .aufschub bewusst verhinderbar => Aufschub.bundHaftet bewusst verhinderbar
  | .sacheBenuetzt zweck anSache => und zweck anSache
  | .tarnurkunde w => w

/-! ## Der Bürger zahlt (§ 92a) -/

/-- Eine Alarmanlage hat angeschlagen. -/
structure Alarm where
  /-- Die Polizei ist deswegen eingeschritten; es genügt, dass sie den Dienst unterbricht und nachsieht. -/
  polizeiKam : Bool
  /-- Als der Alarm losging, bestand Gefahr für Leben, Gesundheit, Freiheit, Eigentum oder Vermögen. -/
  gefahr : Wertung
  /-- Die Anlage schützt eine Einrichtung des Bundes. -/
  schuetztBund : Bool
  deriving DecidableEq, Repr

/-- § 92a Abs 1: Muss der zahlen, zu dessen Schutz die Anlage eingerichtet ist?
    * @key p92a/abs1/satz1
    * @key p92a/abs1/satz2 -/
def Alarm.kostet (a : Alarm) : Wertung := und (ofBool (a.polizeiKam && !a.schuetztBund)) (nicht a.gefahr)

/-- Die Alarmanlage. -/
structure Anlage where
  /-- Tonfrequenz- oder ähnliches System mit direkter Verbindung zu einer Polizeidienststelle oder Telefonwählgerät. -/
  direktOderWaehlgeraet : Bool
  /-- Der nächsten Polizeidienststelle gemeldet. -/
  gemeldet : Bool
  /-- Die Behörde will für Verständigungen im Alarmfall Daten automationsunterstützt verarbeiten. -/
  behoerdeWillDaten : Bool
  /-- Der zu Verständigende und der Geschützte stimmen dem zu. -/
  zugestimmt : Bool
  deriving DecidableEq, Repr

/-- § 4 Sicherheitsgebühren-Verordnung: Was kostet ein Fehlalarm in Euro? -/
def Anlage.betrag (a : Anlage) : Nat := if a.direktOderWaehlgeraet then (if a.gemeldet && (!a.behoerdeWillDaten || a.zugestimmt) then 131 else 218) else 87

/-- Warum jemand den Einsatz ausgelöst hat. -/
inductive Einsatzgrund where
  /-- Eine falsche Notmeldung. `vorsaetzlich`: Er wusste, dass sie falsch ist. -/
  | notmeldung (falsch vorsaetzlich : Wertung)
  /-- Er hat sich selbst einer Gefahr für Leben oder Gesundheit ausgesetzt. -/
  | selbstInGefahr (grobFahrlaessigOderVorsaetzlich : Wertung)
  /-- Etwas anderes, etwa hat ein anderer ihn in Gefahr gebracht. -/
  | andere
  deriving DecidableEq, Repr

/-- § 92a Abs 1a: Muss er den Polizeieinsatz ersetzen? Bei der falschen Notmeldung zahlt, wer sie ausgelöst hat, bei der Selbstgefährdung, wer geschützt wird.
    * @key p92a/abs1a/satz1
    * @key p92a/abs1a/z1
    * @key p92a/abs1a/z2
    * @key p92a/abs1a/s1/satz2 -/
def Einsatzgrund.kostet (g : Einsatzgrund) (polizeiKam : Bool) : Wertung := und (ofBool polizeiKam) (match g with
  | .notmeldung falsch vorsatz => und falsch vorsatz
  | .selbstInGefahr grob => grob
  | .andere => nein)

/-- Angefangene Stunden zählen voll. -/
def angefangeneStunden (minuten : Nat) : Nat := (minuten + 59) / 60

/-- § 92a Abs 1a Schlussteil Satz 1, § 4a Sicherheitsgebühren-Verordnung: Pauschalbetrag in Euro, abhängig von den eingesetzten Mitteln. `minutenJePolizist`: Einsatzdauer jedes Polizisten außerhalb des Luftfahrzeugs. `flugminuten`: Einsatz des Luftfahrzeugs mit Besatzung. Das ist der Betrag für den ganzen Einsatz; bei mehreren Geretteten ist er aufzuteilen, soweit das möglich ist (VwGH Ro 2021/01/0022).
    * @key p92a/abs1a/s1/satz1 -/
def einsatzbetrag (minutenJePolizist : List Nat) (flugminuten : Nat) : Nat := 34 * (minutenJePolizist.map angefangeneStunden).sum + 53 * flugminuten

/-- § 92a Abs 2: Welche Behörde schreibt die Gebühr vor? `none`: Wer gleich zahlt, bekommt keinen Bescheid. Es zählt der Ort des Einschreitens, bei mehreren Gebieten der Ort, an dem es begonnen hat.
    * @key p92a/abs2/satz1
    * @key p92a/abs2/satz2 -/
def vorschreibung (gleichBezahlt : Bool) (begonnenIn : Behoerden.Ort) : Option Behoerden.Behoerde := if gleichBezahlt then none else some begonnenIn.ersteInstanz

/-- Der Bund haftet für bewusstes Zuwarten, für Schäden an benützten Sachen und für Schäden durch Tarnurkunden. -/
theorem spg_entschaedigung :
    (Schadensgrund.aufschub ja ja).bundHaftet = ja ∧ (Schadensgrund.aufschub nein ja).bundHaftet = nein ∧ (Schadensgrund.sacheBenuetzt ja ja).bundHaftet = ja ∧ (Schadensgrund.sacheBenuetzt nein ja).bundHaftet = nein ∧
    (Schadensgrund.sacheBenuetzt ja nein).bundHaftet = nein ∧ (Schadensgrund.tarnurkunde ja).bundHaftet = ja ∧ (Schadensgrund.tarnurkunde nein).bundHaftet = nein := by
  decide

/-- Befund: Ein Fehlalarm kostet, sobald die Polizei nachsieht, auch bei einem Defekt. Bestand Gefahr, ist der Einsatz frei. -/
theorem spg_fehlalarm :
    let a : Alarm := ⟨true, nein, false⟩
    a.kostet = ja ∧ { a with gefahr := ja }.kostet = nein ∧ { a with polizeiKam := false }.kostet = nein ∧ { a with gefahr := offen }.kostet = offen ∧ { a with schuetztBund := true }.kostet = nein := by
  decide

/-- Befund: 218 Euro bei direkter Verbindung oder Telefonwählgerät, 131 mit Meldung und nötiger Zustimmung, sonst 87. -/
theorem spg_fehlalarm_hoehe :
    let a : Anlage := ⟨true, false, false, false⟩
    a.betrag = 218 ∧ { a with gemeldet := true }.betrag = 131 ∧ { a with gemeldet := true, behoerdeWillDaten := true }.betrag = 218 ∧ { a with gemeldet := true, behoerdeWillDaten := true, zugestimmt := true }.betrag = 131 ∧
    { a with zugestimmt := true, behoerdeWillDaten := true }.betrag = 218 ∧ { a with direktOderWaehlgeraet := false }.betrag = 87 := by
  decide

/-- Befund: Wer absichtlich falschen Alarm schlägt oder sich grob fahrlässig in Gefahr bringt, zahlt. Ein Irrtum oder leichte Fahrlässigkeit kostet nichts. -/
theorem spg_einsatzkosten :
    (Einsatzgrund.notmeldung ja ja).kostet true = ja ∧ (Einsatzgrund.notmeldung ja nein).kostet true = nein ∧ (Einsatzgrund.notmeldung nein ja).kostet true = nein ∧ (Einsatzgrund.notmeldung ja ja).kostet false = nein ∧
    (Einsatzgrund.selbstInGefahr ja).kostet true = ja ∧ (Einsatzgrund.selbstInGefahr nein).kostet true = nein ∧ (Einsatzgrund.selbstInGefahr offen).kostet true = offen ∧ Einsatzgrund.andere.kostet true = nein := by
  decide

/-- Befund: Zwei Polizisten je zwei Stunden: 136 Euro. Eine Minute darüber zählt als weitere Stunde. 60 Flugminuten: 3 180 Euro. -/
theorem spg_einsatzkosten_hoehe :
    einsatzbetrag [120, 120] 0 = 136 ∧ einsatzbetrag [121, 120] 0 = 170 ∧ einsatzbetrag [1] 0 = 34 ∧ einsatzbetrag [] 60 = 3180 ∧ einsatzbetrag [120, 120] 60 = 3316 := by
  decide

/-- Zahlt man nicht gleich, schreibt die Behörde am Einsatzort den Betrag vor: in Innsbruck die Landespolizeidirektion, auf dem Land die Bezirksverwaltungsbehörde. -/
theorem spg_kostenersatz_behoerde :
    vorschreibung false (.stadt .innsbruck) = some .landespolizeidirektion ∧ vorschreibung false (.andererOrt .tirol) = some .bezirksverwaltungsbehoerde ∧ vorschreibung true (.stadt .innsbruck) = none := by
  decide

end AustrianLawLean.SPG.Kostenersatz
