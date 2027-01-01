import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Wald- und Weideservituten-Landesgesetz 1980: Elementarholzbezug, Meldung und Erlöschen (§§ 37 und 38)

Fassung: RIS, geltende Fassung am 2. Jänner 2027, CC BY 4.0. Wald- und Weideservituten-Landesgesetz 1980 – NÖ WWSG,
Gesetzesnummer `20000590`: § 37 (`LNO40004377`) und § 38 (`LNO40004378`), beide seit 1. Jänner 2015 (im RIS keine frühere Fassung).

## Geltungsbeginn

`meldungRechtzeitig` und `anspruchNochMoeglich` geben vor dem 1. Jänner 2015 `offen`. § 38 Abs 2 betrifft Ereignisse vor dem
Inkrafttreten; die Frist dafür (drei Jahre nach Inkrafttreten) ist abgelaufen und wird nicht gerechnet.

Zitate:
* **§ 37 Abs 1 Satz 1 bis 3 NÖ WWSG:** „Steht einer Liegenschaft nach der Regulierungsurkunde der Anspruch auf Holz zur
  Wiederherstellung eines durch ein Elementarereignis beschädigten oder zerstörten Baues zu, so hat der Berechtigte, wenn er den
  Anspruch zu erheben beabsichtigt, dem Verpflichteten das Elementarereignis zu melden. Sind Baulichkeiten des Heimgutes selbst
  betroffen, so hat diese Meldung innerhalb von vier Wochen nach dem Elementarereignis zu erfolgen, wenn jedoch der Schaden andere,
  insbesondere abgelegene Bauten betraf, innerhalb von vier Wochen, nachdem der Schaden dem Berechtigten bekannt geworden ist.“
* **§ 38 Abs 1 Z 1 und 2 NÖ WWSG:** „Der Anspruch auf einen Elementarholzbezug erlischt für den einzelnen Fall: 1. wenn das
  beschädigte oder zerstörte Objekt vor der Anzeige an den Verpflichteten (§ 37 Abs. 1) auch nur teilweise abgetragen oder
  wiederhergestellt worden ist; 2. wenn bis zum Ende des Kalenderjahres, das auf das Jahr folgt, in dem das Elementarereignis
  eintrat, ein Anspruch nicht erhoben worden ist.“

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche nach dem Gesetzestitel Wald- und Weideservituten-Landesgesetz in Vwgh, Lvwg und Vfgh: kein Rechtssatz gefunden (Stand
1. Jänner 2027). Zu §§ 37 und 38 nicht abgefragt: das ist offen.

## Annahmen

* Die Zählweise der vier Wochen: der Tag, von dem an die Frist läuft, zählt nicht mit; das Fristende ist der Tag 28 Tage später.
  Das ist eine Annahme zur Zählung; der Text sagt nur „innerhalb von vier Wochen“.
* Ob das Heimgut selbst betroffen ist, und ob das Objekt vor der Anzeige teilweise abgetragen oder wiederhergestellt wurde, sind
  Tatsachen (Eingaben).
* Die Erhebung nach § 37 Abs 2 und die Entscheidung nach Abs 5 liegen nicht im Modell.

## Lesarten

1. § 37 Abs 1 nennt keine Rechtsfolge einer verspäteten Meldung. Das Modell sagt nur, ob die Meldung rechtzeitig war (`ja`,
   `nein`); eine Folge der Verspätung rechnet es nicht. Die Folgen des Anspruchs stehen in § 38: dort erlischt er nur in den
   beiden genannten Fällen.
2. Fällt das Fristende auf einen Samstag, Sonntag oder Feiertag, gilt die Meldung am nächsten Werktag als rechtzeitig (Lesart:
   § 903 ABGB, § 33 Abs 2 AVG und Art 5 EuFrÜb rücken dort gleich). `offen` ist nur, wo § 33 Abs 2 AVG und Art 5 EuFrÜb
   auseinandergehen (Fristende-Regel `rechtzeitigAvgOderArt5`). Die Meldefrist läuft gegenüber dem Verpflichteten, einer Privatperson, und nicht gegenüber einer Behörde oder einem Gericht.
   Die Unterbrechungen der COVID-19-Gesetze vom 22. März bis 30. April 2020 (COVID-19-VwBG, 1. COVID-19-JuBG) betreffen nach unserer
   Lesart nur Fristen vor Behörden und Gerichten. Diese Gesetze sind nicht im Volltext gelesen: ob sie hier greifen, ist offen.
   Das Modell rechnet ohne Unterbrechung; für einen Schaden, dessen Frist in diese Zeit fällt, gilt das Ergebnis nur mit dieser Lesart.
3. Fällt das Kalenderjahresende auf einen Samstag oder Sonntag, ist der Zeitraum bis zum nächsten Werktag (zwei Tage danach) offen:
   der Text sagt nicht, ob eine Frist verschoben wird (§ 33 AVG, § 903 ABGB). Nach diesem Zeitraum ist der Anspruch `nein`.
   Die Frist des § 38 Abs 1 Z 2 ist eine Ausschlussfrist ohne Zahl außer dem Kalenderjahr; das ist eine Lesart.
4. Die Zählung der Frist des § 38 Abs 1 Z 2 beginnt mit dem Jahr des Ereignisses, nicht mit dem Tag der Kenntnis.
5. Ist die Vier-Wochen-Meldung versäumt (verspätet, oder noch nicht erfolgt und die Frist abgelaufen), ist auch bei
   rechtzeitigem Erheben offen, ob der Anspruch besteht: § 37 Abs 1 nennt keine Folge.
6. Eine Angabe, die zeitlich nicht möglich ist (Meldung vor dem Ereignis oder vor der Kenntnis, Kenntnis vor dem Ereignis,
   Erheben vor dem Ereignis), ergibt `offen`.

## Nicht modelliert

* § 37 Abs 1 Satz 4 (gleichzeitige Angabe der beanspruchten Holzmenge): Inhalt der Meldung, nicht geprüft.
* § 37 Abs 2 bis 13 (agrarbehördliche Erhebung, Höchstausmaß der Holzgebühr, Anweisung des Holzes, feuerfester Aufbau): Werte aus
  der Regulierungsurkunde und aus Gutachten.
* § 37 Abs 4 (Unterlassung von Veränderungen bis zum Abschluss der Erhebungen): keine Frist im Sinne dieses Moduls.
* § 38 Abs 2 (Ansprüche aus Ereignissen vor dem Inkrafttreten, Frist drei Jahre nach Inkrafttreten): abgelaufen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37, 38 NÖ WWSG (Meldung eines Elementarschadens, vier Wochen, Erlöschen des Anspruchs) | `meldung_heimgut_vier_wochen`, `anspruch_jahresende`, `meldung_andere_bauten`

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
  /-- Das Objekt ist vor der Anzeige ganz oder teilweise abgetragen oder wiederhergestellt (§ 38 Abs 1 Z 1). -/
  wiederhergestelltVorAnzeige : Bool

/-- Vor dem 1. Jänner 2015 ist nichts gesagt. -/
def vorGeltung (stichtag : Datum) : Bool :=
  Datum.lt stichtag ⟨2015, 1, 1⟩

/-- Beginn der Meldefrist: das Elementarereignis, wenn das Heimgut selbst betroffen ist; sonst der Tag der Kenntnis
    (§ 37 Abs 1 Satz 2 und 3). -/
def fristbeginn (s : Schaden) : Datum :=
  if s.heimgutBetroffen then s.ereignis else s.bekanntAm

/-- Rechnerisches Ende der Meldefrist: vier Wochen, also 28 Tage nach dem Beginn (Annahme zur Zählung, siehe Kopf). -/
def meldefristEnde (s : Schaden) : Datum :=
  Datum.plusTage (fristbeginn s) 28

/-- Zeitlich unmöglich: Kenntnis vor dem Ereignis, oder eine Handlung vor dem Ereignis bzw. (bei anderen Bauten) vor der
    Kenntnis. -/
def zeitlichUnmoeglich (s : Schaden) (handlung : Datum) : Bool :=
  Datum.lt s.bekanntAm s.ereignis || Datum.lt handlung (fristbeginn s)

/-- Ist die Meldung rechtzeitig? Bis zum rechnerischen Ende `ja`; danach `nein`, soweit ein Verschieben des Fristendes auf den nächsten
    Werktag nicht in Betracht kommt, sonst `offen` (Fristende-Regel `rechtzeitigAvgOderArt5`: § 33 Abs 2 AVG oder Art 5 EuFrÜb,
    siehe Lesart 2). Eine verspätete Meldung nennt der Text ohne Rechtsfolge (§ 37), das Ergebnis sagt nur, ob sie rechtzeitig war. @key p37/abs1
    @nicht-modelliert p37/abs2-3: Erhebung der Agrarbehörde an Ort und Stelle und ihr Gegenstand; Verfahren.
    @nicht-modelliert p37/abs4: Wer bis zum Ende der Erhebung etwas verändert, muss beweisen, dass der Schaden nicht vergrößert wurde; eine Beweislastregel, keine Rechnung.
    @nicht-modelliert p37/abs5-13: Entscheidung, Holzgebühr, Anweisung des Holzes, feuerfester Aufbau; Werte aus der Regulierungsurkunde. -/
def meldungRechtzeitig (stichtag : Datum) (s : Schaden) (meldung : Datum) : Wertung :=
  if vorGeltung stichtag || zeitlichUnmoeglich s meldung then .offen
  else Fristende.rechtzeitigAvgOderArt5 (meldefristEnde s) meldung

/-- Erlöschen des Anspruchs (§ 38 Abs 1): `nein`, wenn das Objekt vor der Anzeige wiederhergestellt war (Z 1) oder der Anspruch
    nicht bis zum Ende des folgenden Kalenderjahres erhoben wurde (Z 2); `ja` bis zu diesem Tag. Fällt das Kalenderjahresende auf
    ein Wochenende, bleibt der Tag bis zum zweiten Tag danach `offen` (Lesart 3). `meldungAm`: Tag der Meldung nach § 37 Abs 1
    (`none`: noch nicht gemeldet). Ist die Meldung versäumt, wird aus `ja` ein `offen` (Lesart 5). @key p38/abs1
    @nicht-modelliert p38/abs2: Ansprüche aus Ereignissen vor dem Inkrafttreten; die Frist ist abgelaufen. -/
def anspruchNochMoeglich (stichtag : Datum) (s : Schaden) (meldungAm : Option Datum) (erhobenAm : Datum) : Wertung :=
  let jahresende : Datum := ⟨s.ereignis.jahr + 1, 12, 31⟩
  if vorGeltung stichtag || zeitlichUnmoeglich s erhobenAm then .offen
  else if s.wiederhergestelltVorAnzeige then .nein
  else if Datum.le erhobenAm jahresende then
    (if meldungRechtzeitig stichtag s (meldungAm.getD erhobenAm) = .ja then .ja else .offen)
  else if decide (Datum.wochentag jahresende ≥ 5) && Datum.le erhobenAm (Datum.plusTage jahresende 2) then .offen
  else .nein

/-- Heimgut betroffen: Beginn am Ereignis, der 28. Tag danach (29. Jänner 2027, ein Freitag) ist noch `ja`; am 30. Jänner (Samstag)
    ist die Frist abgelaufen, ohne Verschiebung: `nein`. -/
theorem meldung_heimgut_vier_wochen :
    meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩, false⟩ ⟨2027, 1, 29⟩ = .ja ∧
    meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩, false⟩ ⟨2027, 1, 30⟩ = .nein := by
  decide

/-- Andere Bauten: Beginn erst mit der Kenntnis (20. Jänner 2027), Ende 17. Februar 2027. Das Ereignis (1. Jänner) zählt nicht. -/
theorem meldung_andere_bauten :
    meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨false, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩, false⟩ ⟨2027, 2, 17⟩ = .ja ∧
    meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨false, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩, false⟩ ⟨2027, 2, 18⟩ = .nein := by
  decide

/-- Schaltjahr: Heimgut, Ereignis am 1. Februar 2028; das Ende ist der 29. Februar 2028. -/
theorem meldung_schaltjahr :
    meldungRechtzeitig ⟨2028, 1, 2⟩ ⟨true, ⟨2028, 2, 1⟩, ⟨2028, 2, 1⟩, false⟩ ⟨2028, 2, 29⟩ = .ja ∧
    meldungRechtzeitig ⟨2028, 1, 2⟩ ⟨true, ⟨2028, 2, 1⟩, ⟨2028, 2, 1⟩, false⟩ ⟨2028, 3, 1⟩ = .nein := by
  decide

/-- Kalenderjahresende: Ereignis 2026, Ende 31. Dezember 2027 (ein Freitag): bis dahin `ja`, am 1. Jänner 2028 `nein`. -/
theorem anspruch_jahresende :
    anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2026, 6, 1⟩, ⟨2026, 6, 1⟩, false⟩ (some ⟨2026, 6, 10⟩) ⟨2027, 12, 31⟩ = .ja ∧
    anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2026, 6, 1⟩, ⟨2026, 6, 1⟩, false⟩ (some ⟨2026, 6, 10⟩) ⟨2028, 1, 1⟩ = .nein := by
  decide

/-- Ein Wochenende am Jahresende: Ereignis 2027, Ende 31. Dezember 2028 (ein Sonntag): am 1. und 2. Jänner 2029 `offen`,
    danach `nein`. -/
theorem anspruch_wochenende :
    anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 6, 1⟩, ⟨2027, 6, 1⟩, false⟩ (some ⟨2027, 6, 10⟩) ⟨2029, 1, 2⟩ = .offen ∧
    anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 6, 1⟩, ⟨2027, 6, 1⟩, false⟩ (some ⟨2027, 6, 10⟩) ⟨2029, 1, 3⟩ = .nein := by
  decide

/-- Wiederhergestelltes Objekt vor der Anzeige: der Anspruch erlischt unabhängig vom Datum (§ 38 Abs 1 Z 1). -/
theorem wiederhergestellt_erlischt :
    anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2026, 6, 1⟩, ⟨2026, 6, 1⟩, true⟩ none ⟨2026, 7, 1⟩ = .nein := by
  decide

/-- Ereignis im Juni 2026: Ist die Vier-Wochen-Meldung versäumt (nie oder verspätet), ist trotz rechtzeitigen Erhebens offen,
    ob der Anspruch besteht; innerhalb der vier Wochen ist er gewahrt. -/
theorem noewwsg_versaeumte_meldung_offen :
    anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2026, 6, 1⟩, ⟨2026, 6, 1⟩, false⟩ none ⟨2027, 12, 31⟩ = .offen ∧
    anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2026, 6, 1⟩, ⟨2026, 6, 1⟩, false⟩ (some ⟨2026, 8, 1⟩) ⟨2027, 1, 10⟩ = .offen ∧
    anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2026, 6, 1⟩, ⟨2026, 6, 1⟩, false⟩ none ⟨2026, 6, 20⟩ = .ja := by decide +kernel

/-- Zeitlich unmögliche Angaben: Meldung vor dem Ereignis oder vor der Kenntnis, Kenntnis vor dem Ereignis. -/
theorem noewwsg_unmoegliche_daten_offen :
    meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 10⟩, ⟨2027, 1, 10⟩, false⟩ ⟨2027, 1, 9⟩ = .offen ∧
    meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨false, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩, false⟩ ⟨2027, 1, 19⟩ = .offen ∧
    meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 10⟩, ⟨2027, 1, 9⟩, false⟩ ⟨2027, 1, 11⟩ = .offen ∧
    anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 6, 1⟩, ⟨2027, 6, 1⟩, false⟩ none ⟨2027, 5, 31⟩ = .offen := by decide

/-- Beispiel: Vor dem Geltungsbeginn ist nichts gesagt. -/
example : meldungRechtzeitig ⟨2014, 12, 31⟩ ⟨true, ⟨2014, 12, 1⟩, ⟨2014, 12, 1⟩, false⟩ ⟨2014, 12, 2⟩ = .offen := by decide

/-- Ereignis am 2. Jänner 2027: die vier Wochen enden rechnerisch am Samstag, 30. Jänner; der Montag, 1. Februar, ist noch
    rechtzeitig, der Dienstag nicht. -/
example : meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 2⟩, ⟨2027, 1, 2⟩, false⟩ ⟨2027, 2, 1⟩ = .ja ∧
    meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 2⟩, ⟨2027, 1, 2⟩, false⟩ ⟨2027, 2, 2⟩ = .nein := by
  decide +kernel

/-! ## Grenzfälle -/

example : meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩, false⟩ ⟨2027, 1, 1⟩ = .ja ∧
    anspruchNochMoeglich ⟨2033, 1, 2⟩ ⟨true, ⟨2032, 6, 1⟩, ⟨2032, 6, 1⟩, false⟩ none ⟨2034, 1, 1⟩ = .offen ∧
    anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2026, 6, 1⟩, ⟨2026, 6, 1⟩, false⟩ none ⟨2026, 5, 1⟩ = .offen ∧
    anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2026, 6, 1⟩, ⟨2026, 6, 1⟩, true⟩ none ⟨2026, 5, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.NOeWWSG.Elementarholz
