import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arzneiwaren-Einfuhr: Meldungen und ihre Fristen (§§ 6, 6a, 7, 8, 9, 14 Arzneiwareneinfuhrgesetz 2010)

Fassung: Arzneiwareneinfuhrgesetz 2010, Gesetzesnummer 20006868, geltende Fassung am 31. Dezember 2026 (RIS): § 6 (`NOR40259241`), § 6a (`NOR40259246`), § 7 (`NOR40259242`), § 8 (`NOR40256753`), § 9 (`NOR40256754`), § 14 (`NOR40256757`), § 26 (`NOR40259245`).

Zitate (Wortlaut der Fassung):
* **§ 6 Abs 3:** „Eine Meldung gemäß Abs. 1 hat spätestens zwei Monate nach dem Verbringen zu erfolgen.“ **§ 26 Abs 2:** „§ 6 Abs. 3 tritt mit Inkrafttreten einer
  Verordnung gemäß § 81a des Arzneimittelgesetzes in Kraft.“
* **§ 6a Abs 2:** „Die Meldung hat spätestens zwei Wochen nach dem Verbringen zu erfolgen.“
* **§ 7 Abs 2:** „Die Meldung hat mindestens drei Wochen vor dem Verbringen in das Bundesgebiet zu erfolgen.“ **§ 7 Abs 4:** „Erfolgt innerhalb von drei Wochen
  nach Einlangen der Meldung im Bundesamt für Sicherheit im Gesundheitswesen keine Untersagung, so gilt das Verbringen als bewilligt.“
* **§ 8 Abs 2:** die Meldung „mindestens zwei Wochen vor dem Verbringen“; **§ 8 Abs 4:** die Fiktion nach „zwei Wochen nach Einlangen der Meldung“. **§ 8 Abs 6:**
  „Handelt es sich nicht um das erstmalige Verbringen derselben Charge einer Veterinärarzneispezialität, beträgt die Frist gemäß Abs. 2 und 4 eine Woche.“
* **§ 9 Abs 4:** „Die Meldung gemäß Abs. 1 hat mindestens zwei Wochen vor dem Verbringen zu erfolgen.“ Die Fiktion nach zwei Wochen.
* **§ 14 Abs 1:** die Meldung für Blutprodukte „mindestens drei Wochen vor dem Verbringen“; **§ 14 Abs 5:** Fiktion nach drei Wochen. **§ 14 Abs 7:** für Blutprodukte,
  die Arzneispezialitäten sind und in einer Vertragspartei des EWR zugelassen sind, „spätestens zwei Monate nach dem Verbringen“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Annahmen (Lesarten)

* **Zählweise:** Die Frist beginnt am Tag nach dem Ereignis (Verbringen oder Einlangen). Wochen sind sieben Kalendertage. ‚Zwei Monate‘
  endet am gleichen Tag des zweiten Monats (`Datum.plusMonate`; der 31. wird zum letzten Tag des Monats). Diese Zählweise ist eine Lesart; das Gesetz sagt
  sie nicht.
* **Verschiebung am freien Tag:** Das Gesetz sagt nichts. Die Modelle rechnen die Enden mit `endeAvgOderArt5` (Art 5 EuFrÜb oder § 33 Abs 2 AVG): fällt das
  rechnerische Ende auf einen Samstag, Sonntag oder Feiertag, steht das Ende fest, wenn beide Regeln gleich ausgehen, sonst ist es zwischen zwei Tagen
  offen. Die Bescheid-Fiktion ist eine Frist der Behörde; ob § 33 AVG hier gilt, bleibt offen.
* **Vorlauf** (mindestens N Tage vor dem Verbringen) ist rückwärts gerechnet: der späte Rand ist der rechnerische Tag, der frühe der vorangehende Tag nach § 903 ABGB oder § 33 Abs 2 AVG, je nachdem, welcher früher liegt (Lesart, siehe `rueckwaerts_vorlauf`).
* **§ 6 Abs 3:** Ob die Verordnung nach § 81a AMG erlassen ist, ist eine Tatsache, die das Modell nicht kennt: Eingabe `verordnung` (der Aufrufer nennt sie). Ohne Verordnung gibt es aus dieser Fassung keine Zwei-Monats-Frist; das Ergebnis ist `none`, nie ‚zu spät‘.

## Rechtsprechung

Keine Entscheidung zu diesen Fristen gefunden: Die Volltexte der neuesten Treffer im Cache nennen das Gesetz nicht.

## Befunde

* **Die Fiktion (`bewilligt`, `bewilligt_nach_ende`):** Nach dem Ende der Frist gilt das Verbringen ohne bis dahin ergangene Untersagung als bewilligt (`ja`);
  solange die Frist läuft, bleibt es `offen`, nie `nein`. Eine ergangene Untersagung ergibt `nein`.
* **Die Meldefrist des § 6 Abs 3 gibt es erst mit der Verordnung (`meldefrist6`):** Ohne sie liefert das Modell kein Ende, weil das Gesetz
  dann keine Zwei-Monats-Frist nennt (§ 26 Abs 2).

## Nicht modelliert

* Gilt für die Meldung das AVG, zählt der Postlauf nicht in die Frist (§ 33 Abs 3 AVG); `rechtzeitig` und `vorlauf` nehmen den Tag der Meldung, wie ihn der Aufrufer nennt.
* Die früheren Fassungen der Meldefristen (vor 1. Jänner 2024, zum Teil aus den Jahren 2010 bis 2013; der RIS-Index nennt sie je Paragraph).
* Der Inhalt der Meldung (§ 6 Abs 4, § 7 Abs 5, § 8 Abs 5, § 9 Abs 3) und die Befugnis, sie elektronisch zu erstatten (§ 4 Abs 2).
* Die Verordnungen nach § 81a AMG und nach § 14 Abs 6 (Unterlagen) sind nicht geprüft.
* Reichweite: § 1 Abs 2 (Medizinprodukte), § 11 Abs 1 (Ausnahmen von §§ 3 bis 10, auch Z 1 für zugelassene Spezialitäten), § 6 Abs 6, § 8 Abs 7 und § 16 (Blutprodukte in kleiner Menge) sind nicht modelliert. § 26 Abs 2 Satz 2: bis zur Verordnung gilt § 2 Abs 6 AWEG 2002 weiter (nicht geprüft).
* Die Befreiung von der Meldung für klinische Prüfungen (§ 6 Abs 2, § 14 Abs 8) und das Gutachten nach § 8 Abs 2 sind nicht modelliert.
* Die Frage, ob die Meldung beim Bundesamt eingelangt sein muss oder schon abgesendet sein darf, ist nicht geregelt; das Modell nimmt das Einlangen an.

## Geltungsbeginn

Die Fristen gelten in der Fassung des RIS (Stand 31. Dezember 2026). Nach der Übergangsbestimmung § 26 Abs 8 gilt die Fassung von BGBl. I Nr. 186/2023 ab 1. Jänner 2024
für § 7 Abs 1 (Einleitungssatz) und § 7 Abs 5 Z 1, § 8 Abs 1 (Eingangssatz und Z 2), Abs 2, 4, 5 Z 1 und 2, Abs 6 und 7 sowie § 9 Abs 1 bis 5. § 6a stammt aus BGBl. I Nr. 194/2023 (§ 26 Abs 9); er gilt ab dem Tag nach der Kundmachung, das Datum ist nicht gelesen. Nicht namentlich genannt
sind § 6 Abs 3 (nur mit Verordnung nach § 26 Abs 2), § 7 Abs 2 und 4 sowie § 14 Abs 1, 5 und 7: Ob ihr Wortlaut seit 2010 unverändert ist, ist nicht verglichen (siehe
‚Nicht modelliert‘). `inGeltung` zeigt den Tag; die Ergebnisfunktionen rufen es nicht auf, Sachverhalte vor 2024 sind nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 6a, 7, 8, 9, 14 AWEG (Meldefristen: zwei Monate, zwei und drei Wochen, Fiktion der Bewilligung, Wiederholungscharge) | `vorlauf`, `bewilligt`, `bewilligt_nach_ende`, `meldefrist6`, `frist8Tage`

namespace AustrianLawLean.AWEG.Meldung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Der Tag, ab dem die Fristen dieses Moduls in der geprüften Fassung gelten (1. Jänner 2024, § 26 Abs 8 AWEG; § 6a nach § 26 Abs 9). -/
def geltungsbeginn : Datum := ⟨2024, 1, 1⟩

/-- `ja` ab dem Geltungsbeginn, `offen` davor. Die Ergebnisfunktionen rufen es nicht auf. -/
def inGeltung (tag : Datum) : Wertung :=
  if Datum.le geltungsbeginn tag then ja else offen

/-- Rückwärts gerechnetes Ende des Vorlaufs: `tage` Kalendertage vor dem Verbringen. Der späte Rand ist der rechnerische Tag (keine Verschiebung), der
    frühe der frühere der beiden vorangehenden Tage nach § 903 ABGB und nach der Spiegelung des § 33 Abs 2 AVG (Lesart: ob das Gesetz rückwärts
    verschiebt, sagt es nicht). -/
def rueckwaerts_vorlauf (verbringen : Datum) (tage : Nat) : Ende :=
  let rechnerisch := Datum.toTag verbringen - tage
  Ende.aus (min (vorangehenderWerktag (argKalender .offen) rechnerisch) (vorangehenderTagAvg (argKalender .offen) rechnerisch)) rechnerisch

/-- Vorlauf: Die Meldung liegt `tage` Tage vor dem Verbringen oder früher. `ja` bis zum frühen Rand, `nein` nach dem späten, dazwischen `offen`. -/
def vorlauf (meldung verbringen : Datum) (tage : Nat) : Wertung :=
  (rueckwaerts_vorlauf verbringen tage).rechtzeitig meldung.toTag

/-- § 8 Abs 2 und Abs 4, Abs 6: zwei Wochen (14 Tage); bei nicht erstmaligem Verbringen derselben Charge eine Woche (7 Tage). `erstmals` ist eine Tatsache (Eingabe). -/
def frist8Tage (erstmals : Bool) : Nat := if erstmals then 14 else 7

/-- Das Ende einer Frist von `tage` Tagen nach dem Ereignis `ereignis` (Fristbeginn am Tag danach): ein Tag oder ein Ende zwischen zwei Tagen, je nach
    `endeAvgOderArt5`. -/
def endeTage (ereignis : Datum) (tage : Nat) : Ende :=
  endeAvgOderArt5 (ereignis.plusTage tage)

/-- § 6 Abs 3 mit § 26 Abs 2: die Zwei-Monats-Frist nach dem Verbringen gilt nur mit der Verordnung nach § 81a AMG (`verordnung`, Eingabe). Ohne sie
    (`nein`) und bei offener Frage (`offen`) liefert das Modell kein Ende. -/
def meldefrist6 (verordnung : Wertung) (verbringen : Datum) : Option Ende :=
  match verordnung with
  | .ja => some (endeAvgOderArt5 (verbringen.plusMonate 2))
  | _ => none

/-- § 6a Abs 2: spätestens zwei Wochen nach dem Verbringen. -/
def meldefrist6a (verbringen : Datum) : Ende := endeTage verbringen 14

/-- Rechtzeitig, wenn die Meldung am Tag `meldung` erfolgt? `ja` bis zum frühesten Ende, `nein` nach dem spätesten, dazwischen `offen`. -/
def rechtzeitig (e : Ende) (meldung : Datum) : Wertung := e.rechtzeitig meldung.toTag

/-- Die Fiktion der Bewilligung (§ 7 Abs 4, § 8 Abs 4, § 9 Abs 4, § 14 Abs 5) nach `tage` Tagen ab dem Einlangen. `untersagt` sagt, ob eine Untersagung innerhalb der Frist ergangen ist (Eingabe; eine Untersagung nach Fristende gehört nicht hierher). Ergebnis: `nein` bei Untersagung, `ja` erst nach Ende der Frist ohne
    Untersagung, sonst `offen` (die Frist läuft noch oder ihr Ende steht nicht fest). -/
def bewilligt (einlangen tag : Datum) (tage : Nat) (untersagt : Wertung) : Wertung :=
  match untersagt with
  | .ja => .nein
  | .offen => .offen
  | .nein =>
    match (endeTage einlangen tage).rechtzeitig tag.toTag with
    | .nein => .ja
    | _ => .offen

/-- Die Frist des § 14 Abs 7 (Blutprodukte als Arzneispezialitäten, zwei Monate): gleiche Rechnung wie § 6 Abs 3, ohne Verordnungsbedingung. -/
def meldefrist14Abs7 (verbringen : Datum) : Ende :=
  endeAvgOderArt5 (verbringen.plusMonate 2)

/-- Ein Tag nach dem spätesten Ende ist `rechtzeitig` nicht mehr `ja` oder `offen`, sondern `nein`. -/
theorem rechtzeitig_nach_spaet (e : Ende) (tag : Nat) (hfs : e.frueh ≤ e.spaet) (h : e.spaet < tag) :
    e.rechtzeitig tag = .nein := by
  cases e with
  | am t =>
    have h' : t < tag := h
    have h1 : ¬ tag ≤ t := Nat.not_le.mpr h'
    simp [Ende.rechtzeitig, Wertung.ofBool, h1]
  | offen f s =>
    have h' : s < tag := h
    have hf : f ≤ s := hfs
    have h1 : ¬ tag ≤ f := Nat.not_le.mpr (Nat.lt_of_le_of_lt hf h')
    simp [Ende.rechtzeitig, h1, h']

/-- Die Fiktion: Ist nach Ablauf der Frist keine Untersagung ergangen, gilt das Verbringen als bewilligt. -/
theorem bewilligt_nach_ende (einlangen tag : Datum) (tage : Nat) (h : (endeTage einlangen tage).spaet < tag.toTag)
    (hfs : (endeTage einlangen tage).frueh ≤ (endeTage einlangen tage).spaet) :
    bewilligt einlangen tag tage .nein = .ja := by
  unfold bewilligt
  rw [rechtzeitig_nach_spaet _ _ hfs h]

/-- Beispiele zum Vorlauf: drei Wochen vor dem Verbringen am 10. Februar 2027 ist der 20. Jänner 2027 noch genug, der 21. nicht mehr. -/
example : vorlauf ⟨2027, 1, 20⟩ ⟨2027, 2, 10⟩ 21 = .ja ∧ vorlauf ⟨2027, 1, 21⟩ ⟨2027, 2, 10⟩ 21 = .nein ∧
    inGeltung ⟨2023, 12, 31⟩ = .offen ∧ inGeltung ⟨2024, 1, 1⟩ = .ja := by
  decide

/-- Beispiele zur Fiktion: Einlangen am 4. Jänner 2027, drei Wochen bis zum Montag 25. Jänner 2027 (kein freier Tag: beide Regeln gleich). Am 25. ist
    es noch offen, am 26. ohne Untersagung bewilligt, mit Untersagung nicht. -/
example : bewilligt ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ 21 .nein = .offen ∧ bewilligt ⟨2027, 1, 4⟩ ⟨2027, 1, 26⟩ 21 .nein = .ja ∧
    bewilligt ⟨2027, 1, 4⟩ ⟨2027, 1, 26⟩ 21 .ja = .nein ∧ bewilligt ⟨2027, 1, 4⟩ ⟨2027, 1, 26⟩ 21 .offen = .offen := by
  decide

/-- Beispiel zu § 6 Abs 3: Verbringen am 31. Dezember 2026, zwei Monate später der 28. Februar 2027 (Sonntag), verschoben auf Montag 1. März 2027 (beide
    Regeln gleich). Nur mit der Verordnung nach § 81a AMG; ohne sie kein Ende. -/
example : meldefrist6 .ja ⟨2026, 12, 31⟩ = some (.am (Datum.toTag ⟨2027, 3, 1⟩)) ∧ meldefrist6 .nein ⟨2026, 12, 31⟩ = none ∧
    meldefrist6 .offen ⟨2026, 12, 31⟩ = none := by
  decide

/-- Beispiel zu § 14 Abs 7. -/
example : meldefrist14Abs7 ⟨2027, 2, 10⟩ = .am (Datum.toTag ⟨2027, 4, 12⟩) := by
  decide

/-- Vorlauf über ein Wochenende: rechnerisch Samstag, 23. Jänner 2027; bis Freitag sicher rechtzeitig, am Samstag offen. -/
example : vorlauf ⟨2027, 1, 22⟩ ⟨2027, 2, 13⟩ 21 = .ja ∧ vorlauf ⟨2027, 1, 23⟩ ⟨2027, 2, 13⟩ 21 = .offen ∧
    vorlauf ⟨2027, 1, 24⟩ ⟨2027, 2, 13⟩ 21 = .nein := by
  decide

/-- Beispiele zu § 8 Abs 6: eine Woche bei der Folgecharge, zwei Wochen beim ersten Verbringen. -/
example : frist8Tage true = 14 ∧ frist8Tage false = 7 ∧ vorlauf ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ (frist8Tage false) = .ja ∧
    vorlauf ⟨2027, 3, 2⟩ ⟨2027, 3, 8⟩ (frist8Tage false) = .nein := by
  decide

end AustrianLawLean.AWEG.Meldung
