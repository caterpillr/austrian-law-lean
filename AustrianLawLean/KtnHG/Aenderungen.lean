import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Heimrecht.Rueckfrist

/-!
# Kärntner Heimgesetz (K-HG): Änderungsanzeigen, Untersagungsfristen und Betriebseinstellung (§ 18 Abs 2a, 3a und 4 K-HG)

Fassung: RIS, Landesrecht Kärnten, Gesamte Rechtsvorschrift für Kärntner Heimgesetz – K-HG, Fassung vom 21. Dezember 2026
(Abfrage des geltenden Stands, CC BY 4.0). Gesetzesnummer `10000206`, StF LGBl Nr 7/1996. Dokumentnummer des § 18: `LKT40017110`.
Die Änderungen des Gesetzes sind im RIS-Gesamttext bis LGBl Nr 28/2024 aufgeführt.

Zitate (wörtlich nach dem RIS-Text):
* **§ 18 Abs 2a K-HG:** „Änderungen gemäß Abs. 2, die auch der Baubewilligungspflicht unterliegen oder bauliche oder technische Anforderungen gemäß § 13 betreffen, sind nach ihrer Durchführung und vor Inbetriebnahme oder Nutzung der Landesregierung anzuzeigen. Die Landesregierung darf die Inbetriebnahme oder Nutzung binnen zwei Monaten untersagen, wenn die Durchführung der Änderungen nicht der Bewilligung gemäß Abs. 2 entspricht. Vor Ablauf der Untersagungsfrist ist eine Inbetriebnahme oder Nutzung unzulässig.“
* **§ 18 Abs 3a K-HG:** „Änderungen bei der Qualitätsentwicklung und Qualitätssicherung sind der Landesregierung acht Wochen vor der Durchführung anzuzeigen. Die Landesregierung darf die Durchführung der Änderungen binnen sechs Wochen ab der Anzeige untersagen, wenn die Änderung nicht den Vorgaben des § 14a oder einer auf Grundlage des § 14a erlassenen Verordnung entspricht.“
* **§ 18 Abs 4 K-HG:** „Die beabsichtigte Einstellung oder wesentliche Einschränkung des Betriebes einer Einrichtung nach § 16 ist der Landesregierung mindestens drei Monate vorher schriftlich anzuzeigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Monatsfristen („zwei Monate“, „drei Monate“) rechnet das Modell mit `Datum.plusMonate`: gleicher Tag im Zielmonat, am
    Monatsende der letzte Tag des Zielmonats. Die Zählweise (der Tag der Anzeige zählt nicht mit) ist nicht im Gesetz gesagt;
    das Modell übernimmt sie als Annahme.
(2) Der Rahmen, nach dem ein Fristende auf einen freien Tag rückt, ist im Text nicht geregelt. Er ist Parameter (`Regel`), und
    wo beide Rahmen gerechnet werden und auseinandergehen, ist das Ende offen (`untersagungsEndeOffen`).
(3) „Vor Ablauf der Untersagungsfrist“ heißt: bis einschließlich des letzten Tages der Frist. Ein Untersagungsbescheid
    ist eine Tatsache, die das Modell als Eingabe nimmt (`untersagt`), nicht erfunden.
(4) Nach Ablauf der Frist ohne Untersagung sagt § 18 Abs 2a nichts ausdrücklich über die Zulässigkeit. Das Modell
    schließt daraus nicht „erlaubt“ (Schweigen ist kein Nein und kein Ja): der Ausgang heißt `nichtGeregelt`.
(5) § 18 Abs 2a Satz 2 nennt keinen Beginn der Zweimonatsfrist. Das Modell rechnet ab dem Tag der Anzeige (Lesart);
    das ist eine Wortlautfrage, im Gegensatz zu Abs 3a („ab der Anzeige“).
(6) Die Rückwärtsfristen (Abs 3a Satz 1: acht Wochen vor der Durchführung; Abs 4: mindestens drei Monate vorher) sind
    zurückberechnet (`Heimrecht/Rueckfrist`); „acht Wochen vor der Durchführung“ ist als ‚spätestens acht Wochen vorher‘
    gelesen: Wo die Zählweisen oder ein freier Tag auseinandergehen, ist die Antwort offen.

## Rechtsprechung

Abgefragt im RIS (Stichwort ‚Heimgesetz‘, Stand 21. Dezember 2026, Abfrage dieses Pakets): keine Entscheidung gefunden, die § 18 Abs 2a, 3a oder 4 K-HG auslegt. Die Entscheidungen zum K-HG betreffen die Bewilligung und den Bestand (siehe `KtnHG/Bewilligung`), nicht die Anzeigefristen.

## Befunde

* **Acht Wochen vor der Durchführung (`acht_wochen_grenze`):** Acht Wochen sind im Modell 56 Tage; endet die Rückrechnung an einem Sonntag,
  ist die Anzeige an diesem Sonntag und am Samstag davor im Beispiel offen (`acht_wochen_sonntag`).
* **Nach Ablauf der Untersagungsfrist sagt der Text nichts ausdrücklich (`inbetriebnahme_nach_ablauf_nicht_geregelt`):** Der Ausgang ist `nichtGeregelt`, nie „erlaubt“ und nie „verboten“. Das ist ein Unterschied zum Wiener Gesetz, das für die in § 22 Abs 7 WWPG genannten Maßnahmen die Erlaubnis ausdrücklich ausspricht (`WrWWPG/Anzeige`).
* **Fällt das Ende der Frist auf einen Feiertag, hängt die Antwort am Rahmen (`untersagungsEnde_rahmen_offen`):** Der Text regelt den Rahmen nicht; das Ende bleibt offen.
* **Zwei Rechenwege am Monatsende (`einstellung_monatsende`):** Für die Einstellung am 28. Februar 2027 ist eine Anzeige am 30. November
  2026 im Beispiel weder sicher rechtzeitig noch sicher verspätet.
* **Im Beispiel endet die Untersagungsfrist nach Abs 3a (sechs Wochen) vor der nach Abs 2a (zwei Monate) (`sechs_wochen_vor_zwei_monaten`).**

## Nicht modelliert

Die unverzügliche Anzeige eines neuen Leiters (§ 18 Abs 3), der Inhalt der Änderungen (Baubewilligungspflicht, bauliche oder technische Anforderungen nach § 13, Qualitätsentwicklung nach § 14a und die Verordnungen dazu), die Auflagen nach § 18 Abs 1, die Bewilligung nach § 18 Abs 2 (nur als Voraussetzung des Abs 2a genannt) und § 18a.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18 Abs 2a, 3a und 4 K-HG (Landesrecht Kärnten) | `untersagungsEnde_beispiel`, `untersagungsEnde_rahmen_offen`, `inbetriebnahme_nach_ablauf_nicht_geregelt`, `acht_wochen_grenze`, `acht_wochen_sonntag`, `sechs_wochen_vor_zwei_monaten`, `einstellung_monatsende`, `inbetriebnahme_verfeinert`

namespace AustrianLawLean.KtnHG.Aenderungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar)
open AustrianLawLean.Heimrecht.Rueckfrist (rechtzeitig)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-! ## Abs 2a: Untersagung binnen zwei Monaten nach der Anzeige -/

/-- § 18 Abs 2a Satz 2: Das Ende der Untersagungsfrist ist der Tag zwei Monate nach der Anzeige (Annahme 1), rechnerisch,
    und rückt auf einen freien Tag nach der Regel `r` (Parameter, Annahme 2). -/
def untersagungsEndeAbs2a (r : Regel) (anzeige : Datum) : Ende :=
  r.ende (argKalender .offen) (anzeige.plusMonate 2).toTag

/-- Der Rahmen der Verschiebung ist im Text nicht geregelt: Gerechnet werden die Regel ohne Verschiebung (`Regel.keine`) und die
    Regel des § 33 Abs 2 AVG (`Regel.avg33`). Wo sie auseinandergehen, ist das Ende offen (zwischen dem früheren und dem späteren Tag). -/
def untersagungsEndeOffen (anzeige : Datum) : Ende :=
  let a := untersagungsEndeAbs2a .keine anzeige
  let b := untersagungsEndeAbs2a .avg33 anzeige
  Ende.aus (min a.frueh b.frueh) (max a.spaet b.spaet)

/-- **Beispiel (Anzeige am 15. März 2026):** Das rechnerische Ende ist der 15. Mai 2026, ein Freitag ohne Feiertag,
    also ein festes Ende unter jeder Regel. -/
theorem untersagungsEnde_beispiel :
    untersagungsEndeAbs2a .keine ⟨2026, 3, 15⟩ = .am (⟨2026, 5, 15⟩ : Datum).toTag ∧
      untersagungsEndeAbs2a .avg33 ⟨2026, 3, 15⟩ = .am (⟨2026, 5, 15⟩ : Datum).toTag := by
  decide

/-- **Beispiel mit Feiertag (Anzeige am 15. Juni 2026):** Das rechnerische Ende ist der 15. August 2026, ein Samstag und
    Feiertag (Mariä Himmelfahrt). Ohne Verschiebung endet die Frist dort; nach § 33 Abs 2 AVG am Montag, dem 17. August.
    Der Text sagt nicht, welcher Rahmen gilt, deshalb ist die Frist in der Gesamtrechnung offen. -/
theorem untersagungsEnde_rahmen_offen :
    untersagungsEndeAbs2a .keine ⟨2026, 6, 15⟩ = .am (⟨2026, 8, 15⟩ : Datum).toTag ∧
      untersagungsEndeAbs2a .avg33 ⟨2026, 6, 15⟩ = .am (⟨2026, 8, 17⟩ : Datum).toTag ∧
      untersagungsEndeOffen ⟨2026, 6, 15⟩ = .offen (⟨2026, 8, 15⟩ : Datum).toTag (⟨2026, 8, 17⟩ : Datum).toTag := by
  decide

/-! ## Die Inbetriebnahme nach der Anzeige (Abs 2a letzter Satz) -/

/-- Wie eine Inbetriebnahme oder Nutzung nach einer Änderungsanzeige nach Abs 2a zu beurteilen ist. -/
inductive Inbetriebnahme where
  /-- Vor Ablauf der Untersagungsfrist oder nach einer Untersagung: unzulässig (§ 18 Abs 2a letzter Satz). -/
  | unzulaessig
  /-- Nach Ablauf der Frist ohne Untersagung: § 18 Abs 2a sagt nichts ausdrücklich. Das ist weder „erlaubt“ noch „verboten“. -/
  | nichtGeregelt
  /-- Das Ende der Frist ist offen (Annahme 2), und der Tag liegt dazwischen: die Zulässigkeit hängt vom Rahmen ab. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Inbetriebnahme := Verfeinerbar.flach .offen

/-- § 18 Abs 2a letzter Satz für den Tag `tag` (Tageszahl, `Datum.toTag`), bei dem Fristende `e`. `untersagt`: Tatsache, dass die
    Landesregierung innerhalb der Frist untersagt hat (Annahme 3). -/
def inbetriebnahmeAbs2a (e : Ende) (untersagt : Bool) (tag : Nat) : Inbetriebnahme :=
  if untersagt then .unzulaessig
  else if tag ≤ e.frueh then .unzulaessig
  else if e.spaet < tag then .nichtGeregelt
  else .offen

/-- Ausgewiesen (entfaltet die Definition): Vor Ablauf der Frist (bis einschließlich des Endtages) ist die Inbetriebnahme unzulässig, auch ohne Untersagung. -/
theorem inbetriebnahme_vor_ablauf (e : Ende) (tag : Nat) (h : tag ≤ e.frueh) :
    inbetriebnahmeAbs2a e false tag = .unzulaessig := by
  unfold inbetriebnahmeAbs2a
  simp [h]

/-- Nach Ablauf der Frist ohne Untersagung ist die Inbetriebnahme nicht ausdrücklich zulässig: der Ausgang ist `nichtGeregelt`, nie
    `unzulaessig` (ein Verbot steht im Text nicht) und nie „erlaubt“ (der Ausgang kennt kein Ja). -/
theorem inbetriebnahme_nach_ablauf_nicht_geregelt (e : Ende) (tag : Nat)
    (hord : e.frueh ≤ e.spaet) (h : e.spaet < tag) :
    inbetriebnahmeAbs2a e false tag = .nichtGeregelt := by
  unfold inbetriebnahmeAbs2a
  have h1 : ¬ tag ≤ e.frueh := fun hc => Nat.not_le_of_lt h (Nat.le_trans hc hord)
  simp [h1, h]

/-- Ausgewiesen (entfaltet die Definition): Eine Untersagung innerhalb der Frist macht die Inbetriebnahme unzulässig, auch nach dem Ende der Frist (Annahme 3). -/
theorem untersagt_bleibt_unzulaessig (e : Ende) (tag : Nat) :
    inbetriebnahmeAbs2a e true tag = .unzulaessig := by
  simp [inbetriebnahmeAbs2a]

/-- **Beispiel (Anzeige am 15. März 2026, Regel ohne Verschiebung):** Am 15. Mai 2026 ist die Frist noch nicht abgelaufen,
    am 16. Mai 2026 ist sie es. Dazwischen liegt kein Tag, weil das Ende fest ist. -/
theorem inbetriebnahme_beispiel :
    inbetriebnahmeAbs2a (untersagungsEndeAbs2a .keine ⟨2026, 3, 15⟩) false (⟨2026, 5, 15⟩ : Datum).toTag = .unzulaessig ∧
      inbetriebnahmeAbs2a (untersagungsEndeAbs2a .keine ⟨2026, 3, 15⟩) false (⟨2026, 5, 16⟩ : Datum).toTag = .nichtGeregelt ∧
      inbetriebnahmeAbs2a (untersagungsEndeAbs2a .keine ⟨2026, 3, 15⟩) true (⟨2026, 5, 16⟩ : Datum).toTag = .unzulaessig := by
  decide

/-- **Monotonie (Schnittstelle für Offen-Ausgänge):** Steht das Ende der Frist fest (`d` zwischen den beiden offenen Tagen), ändert sich
    kein schon entschiedener Ausgang. -/
theorem inbetriebnahme_verfeinert (f s d tag : Nat) (u : Bool) (h1 : f ≤ d) (h2 : d ≤ s) :
    Verfeinerbar.Verfeinert (inbetriebnahmeAbs2a (.offen f s) u tag) (inbetriebnahmeAbs2a (.am d) u tag) := by
  show inbetriebnahmeAbs2a (.offen f s) u tag = .offen ∨ inbetriebnahmeAbs2a (.offen f s) u tag = inbetriebnahmeAbs2a (.am d) u tag
  cases u
  · by_cases a : tag ≤ f
    · have b : tag ≤ d := Nat.le_trans a h1
      right; simp [inbetriebnahmeAbs2a, Ende.frueh, a, b]
    · by_cases c : s < tag
      · have e : d < tag := Nat.lt_of_le_of_lt h2 c
        have e' : ¬ tag ≤ d := Nat.not_le_of_lt e
        right; simp [inbetriebnahmeAbs2a, Ende.frueh, Ende.spaet, a, c, e, e']
      · left; simp [inbetriebnahmeAbs2a, Ende.frueh, Ende.spaet, a, c]
  · right; simp [inbetriebnahmeAbs2a]

example : Verfeinerbar.Verfeinert (inbetriebnahmeAbs2a (.offen 10 12) false 13) (inbetriebnahmeAbs2a (.am 11) false 13) :=
  inbetriebnahme_verfeinert 10 12 11 13 false (by decide) (by decide)

/-! ## Abs 3a: acht Wochen Anzeige vor der Durchführung, sechs Wochen Untersagung -/

/-- § 18 Abs 3a Satz 1: Die Anzeige liegt „acht Wochen vor der Durchführung“, im Modell 56 Tage, zurückberechnet (Annahme 6). -/
def anzeigeAbs3aRechtzeitig (anzeige durchfuehrung : Datum) : Wertung :=
  rechtzeitig (durchfuehrung.toTag - 56) anzeige.toTag (decide (anzeige.toTag + 56 ≤ durchfuehrung.toTag))

/-- § 18 Abs 3a Satz 2: Die Untersagung ist binnen „sechs Wochen ab der Anzeige“ zu verfügen, das ist der Tag 42 nach der Anzeige
    (Annahme 1, Tage ohne Monatsrechnung). Die Regel für freie Tage ist Parameter. -/
def untersagungsEndeAbs3a (r : Regel) (anzeige : Datum) : Ende :=
  r.ende (argKalender .offen) (anzeige.toTag + 42)

/-- **Grenze (acht Wochen):** Eine Anzeige am 2. Jänner 2026 reicht für die Durchführung am 27. Februar 2026 (56 Tage), nicht für
    eine am 26. Februar 2026 (55 Tage; der rechnerische letzte Tag wäre der 1. Jänner). -/
theorem acht_wochen_grenze :
    anzeigeAbs3aRechtzeitig ⟨2026, 1, 2⟩ ⟨2026, 2, 27⟩ = .ja ∧
      anzeigeAbs3aRechtzeitig ⟨2026, 1, 2⟩ ⟨2026, 2, 26⟩ = .nein := by
  decide +kernel

/-- **Sonntag am Ende der Rückrechnung:** 56 Tage vor dem 1. März 2026 ist Sonntag, der 4. Jänner. Eine Anzeige an diesem Tag ist
    offen, ebenso eine am Samstag davor (gegenüber der Landesregierung ist auch er ein freier Tag, § 33 Abs 2 AVG), eine am
    Freitag, dem 2. Jänner, rechtzeitig. -/
theorem acht_wochen_sonntag :
    anzeigeAbs3aRechtzeitig ⟨2026, 1, 4⟩ ⟨2026, 3, 1⟩ = .offen ∧
      anzeigeAbs3aRechtzeitig ⟨2026, 1, 3⟩ ⟨2026, 3, 1⟩ = .offen ∧
      anzeigeAbs3aRechtzeitig ⟨2026, 1, 2⟩ ⟨2026, 3, 1⟩ = .ja := by
  decide +kernel

/-- **Sechs Wochen sind kürzer als zwei Monate (Beispiel):** Dieselbe Anzeige am 4. März 2026 führt nach Abs 3a zum Ende am
    15. April 2026, nach Abs 2a zum Ende am 4. Mai 2026 (beide Werktage). -/
theorem sechs_wochen_vor_zwei_monaten :
    untersagungsEndeAbs3a .avg33 ⟨2026, 3, 4⟩ = .am (⟨2026, 4, 15⟩ : Datum).toTag ∧
      untersagungsEndeAbs2a .avg33 ⟨2026, 3, 4⟩ = .am (⟨2026, 5, 4⟩ : Datum).toTag := by
  decide

/-! ## Abs 4: Einstellung mindestens drei Monate vorher -/

/-- § 18 Abs 4: Die beabsichtigte Einstellung oder wesentliche Einschränkung ist „mindestens drei Monate vorher“ anzuzeigen,
    zurückberechnet (Annahmen 1 und 6). -/
def einstellungAbs4Rechtzeitig (anzeige einstellung : Datum) : Wertung :=
  rechtzeitig (monateZurueck einstellung 3).toTag anzeige.toTag (decide ((anzeige.plusMonate 3).toTag ≤ einstellung.toTag))

/-- **Monatsende (Beispiel):** Für die Einstellung am 28. Februar 2027 ist eine Anzeige am 30. November 2026 offen (vorwärts gerechnet
    reicht sie, rückwärts wäre der 28. November der letzte Tag), eine am 27. November 2026 rechtzeitig und eine am 1. Dezember 2026
    verspätet. Der 28. November 2026 ist ein Samstag, eine
    Anzeige an diesem Tag ist darum offen. -/
theorem einstellung_monatsende :
    einstellungAbs4Rechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = .offen ∧
      einstellungAbs4Rechtzeitig ⟨2026, 11, 28⟩ ⟨2027, 2, 28⟩ = .offen ∧
      einstellungAbs4Rechtzeitig ⟨2026, 11, 27⟩ ⟨2027, 2, 28⟩ = .ja ∧
      einstellungAbs4Rechtzeitig ⟨2026, 12, 1⟩ ⟨2027, 2, 28⟩ = .nein := by
  decide +kernel

end AustrianLawLean.KtnHG.Aenderungen
