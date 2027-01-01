import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Wald- und Weideservituten-Landesgesetz 1980: Meldung eines Elementarschadens (§ 37 Abs 1)

Fassung: RIS, geltende Fassung am 2. Jänner 2027, CC BY 4.0. Wald- und Weideservituten-Landesgesetz 1980 – NÖ WWSG,
Gesetzesnummer `20000590`: § 37 (`LNO40004377`), seit 1. Jänner 2015 (im RIS keine frühere Fassung).

## Geltungsbeginn

`meldungRechtzeitig` gibt vor dem 1. Jänner 2015 `offen`.

Zitat:
* **§ 37 Abs 1 Satz 1 bis 3 NÖ WWSG:** „Steht einer Liegenschaft nach der Regulierungsurkunde der Anspruch auf Holz zur
  Wiederherstellung eines durch ein Elementarereignis beschädigten oder zerstörten Baues zu, so hat der Berechtigte, wenn er den
  Anspruch zu erheben beabsichtigt, dem Verpflichteten das Elementarereignis zu melden. Sind Baulichkeiten des Heimgutes selbst
  betroffen, so hat diese Meldung innerhalb von vier Wochen nach dem Elementarereignis zu erfolgen, wenn jedoch der Schaden andere,
  insbesondere abgelegene Bauten betraf, innerhalb von vier Wochen, nachdem der Schaden dem Berechtigten bekannt geworden ist.“

Quelle des Zitats: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche nach dem Gesetzestitel „Wald- und Weideservituten-Landesgesetz“ in Vwgh, Lvwg und Vfgh: kein Rechtssatz gefunden (Stand
1. Jänner 2027). Zu § 37 nicht abgefragt: das ist offen.

## Annahmen

* Die Zählweise: der Tag, von dem an die Frist läuft, zählt nicht mit; das Fristende ist der Tag vier Wochen (28 Tage) später.
  Das ist eine Annahme zur Zählung; der Text sagt nur „innerhalb von vier Wochen“.
* Ob das Fristende auf einen Samstag, Sonntag oder Feiertag fällt und dann auf den nächsten Werktag rückt, sagt der Text nicht.
  Ob das Verwaltungsverfahrensrecht oder das bürgerliche Recht gilt, ist eine offene Frage (§ 33 AVG, § 903 ABGB, NÖ Verfahrensrecht):
  das Modell rechnet den rechnerischen Tag und gibt nach dem Tag `offen`, nie `nein`.
* Ob die Heimgutgebäude betroffen sind, ist eine Tatsache (Eingabe).

## Lesarten

1. Der Text nennt keine Rechtsfolge einer verspäteten Meldung. Das Modell sagt deshalb nur „rechtzeitig“ (`ja`) oder „offen“,
   nie „nein“, und folgert aus einer verspäteten Meldung nicht den Verlust des Anspruchs.
2. Die Zeit bis zur Meldung (§ 37 Abs 1 Satz 2 und 3) ist die Frist für die Meldung des Elementarereignisses, nicht die für die
   Erhebung der Agrarbehörde (§ 37 Abs 2, zwei Wochen nach Antragstellung; das ist eine Frist der Behörde ohne genannte Rechtsfolge
   und hier nicht gerechnet).
3. Die Meldefrist läuft gegenüber dem Verpflichteten, einer Privatperson, und nicht gegenüber einer Behörde oder einem Gericht.
   Die Unterbrechungen der COVID-19-Gesetze vom 22. März bis 30. April 2020 (COVID-19-VwBG, 1. COVID-19-JuBG) betreffen nach unserer
   Lesart nur Fristen vor Behörden und Gerichten. Diese Gesetze sind nicht im Volltext gelesen: ob sie hier greifen, ist offen.
   Das Modell rechnet ohne Unterbrechung; für einen Schaden, dessen Frist in diese Zeit fällt, gilt das Ergebnis nur mit dieser Lesart.

## Nicht modelliert

* § 37 Abs 2 bis 13 (agrarbehördliche Erhebung, Höchstausmaß der Holzgebühr, Anweisung des Holzes, feuerfester Aufbau): Werte aus
  der Regulierungsurkunde und aus Gutachten.
* § 37 Abs 4 (Unterlassung von Veränderungen bis zum Abschluss der Erhebungen): keine Frist im Sinne dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 37 Abs 1 NÖ WWSG (Meldung eines Elementarschadens, vier Wochen, Heimgut oder andere Bauten) | `meldung_heimgut_vier_wochen`, `meldung_andere_bauten`, `meldung_nie_nein`

namespace AustrianLawLean.NOeWWSG.Elementarholz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ein Elementarschaden, für den Holz beansprucht wird. Tatsachen, keine Voreinstellung. -/
structure Schaden where
  /-- Baulichkeiten des Heimgutes selbst sind betroffen (§ 37 Abs 1 Satz 2). -/
  heimgutBetroffen : Bool
  /-- Tag des Elementarereignisses. -/
  ereignis : Datum
  /-- Tag, an dem der Schaden dem Berechtigten bekannt geworden ist. -/
  bekanntAm : Datum

/-- Beginn der Meldefrist: das Elementarereignis, wenn das Heimgut selbst betroffen ist; sonst der Tag der Kenntnis
    (§ 37 Abs 1 Satz 2 und 3). -/
def fristbeginn (s : Schaden) : Datum :=
  if s.heimgutBetroffen then s.ereignis else s.bekanntAm

/-- Rechnerisches Ende der Meldefrist: vier Wochen, also 28 Tage nach dem Beginn (Annahme zur Zählung, siehe Kopf). -/
def meldefristEnde (s : Schaden) : Datum :=
  Datum.plusTage (fristbeginn s) 28

/-- Ist die Meldung rechtzeitig? Vor dem 1. Jänner 2015 `offen`. Meldung bis zum rechnerischen Ende: `ja`. Danach `offen`,
    weil der Text keine Rechtsfolge nennt und ein Rückrücken auf einen Werktag nicht geregelt ist. @key p37/abs1
    @nicht-modelliert p37/abs2-13: Erhebung der Agrarbehörde, Holzgebühr, Anweisung des Holzes, feuerfester Aufbau; Werte aus der Regulierungsurkunde. -/
def meldungRechtzeitig (stichtag : Datum) (s : Schaden) (meldung : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2015, 1, 1⟩ then .offen
  else if Datum.le meldung (meldefristEnde s) then .ja
  else .offen

/-- Heimgut betroffen: Beginn am Ereignis, der 28. Tag danach (29. Jänner 2027) ist noch `ja`, der 30. Jänner `offen`. -/
theorem meldung_heimgut_vier_wochen :
    meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩⟩ ⟨2027, 1, 29⟩ = .ja ∧
    meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩⟩ ⟨2027, 1, 30⟩ = .offen := by
  decide

/-- Andere Bauten: Beginn erst mit der Kenntnis (20. Jänner 2027), Ende 17. Februar 2027. Das Ereignis (1. Jänner) zählt nicht. -/
theorem meldung_andere_bauten :
    meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨false, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩⟩ ⟨2027, 2, 17⟩ = .ja ∧
    meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨false, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩⟩ ⟨2027, 2, 18⟩ = .offen := by
  decide

/-- Schaltjahr: Heimgut, Ereignis am 1. Februar 2028; das Ende ist der 29. Februar 2028. -/
theorem meldung_schaltjahr :
    meldungRechtzeitig ⟨2028, 1, 2⟩ ⟨true, ⟨2028, 2, 1⟩, ⟨2028, 2, 1⟩⟩ ⟨2028, 2, 29⟩ = .ja ∧
    meldungRechtzeitig ⟨2028, 1, 2⟩ ⟨true, ⟨2028, 2, 1⟩, ⟨2028, 2, 1⟩⟩ ⟨2028, 3, 1⟩ = .offen := by
  decide

/-- Eine verspätete Meldung ist nie `nein`: der Text nennt keine Folge, und die Werktagsregel ist nicht entschieden. -/
theorem meldung_nie_nein (stichtag : Datum) (s : Schaden) (m : Datum) :
    meldungRechtzeitig stichtag s m ≠ .nein := by
  unfold meldungRechtzeitig
  repeat' split
  all_goals simp

/-- Beispiel: Vor dem Geltungsbeginn ist nichts gesagt. -/
example : meldungRechtzeitig ⟨2014, 12, 31⟩ ⟨true, ⟨2014, 12, 1⟩, ⟨2014, 12, 1⟩⟩ ⟨2014, 12, 2⟩ = .offen := by decide

end AustrianLawLean.NOeWWSG.Elementarholz
