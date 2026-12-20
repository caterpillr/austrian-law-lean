import AustrianLawLean.PolBEG.Anspruch

/-!
# Polizeibefugnis-Entschädigung: Gutachtenschwelle und Klage (§§ 8 Abs 2, 9 Abs 1 PolBEG)

Fassung: RIS, Fassung vom 20. Dezember 2026, CC BY 4.0. Polizeibefugnis-Entschädigungsgesetz (PolBEG), Gesetzesnummer 10000978:
§ 8 (`NOR40154746`, Abs 2 in der Fassung BGBl. I Nr. 98/2001, seit 1. 1. 2002; der Betrag 2 180 Euro steht im Text dieser Fassung),
§ 9 (`NOR40154742`, Abs 1 seit 1. 1. 2014 in der Fassung BGBl. I Nr. 161/2013). Zitate:

* **§ 8 Abs 2:** „Übersteigt der Betrag der Schadloshaltung, die einem Geschädigten zuerkannt werden soll, 2 180 Euro, so hat der
  Bundesminister für Inneres ein Gutachten der Finanzprokuratur nach § 2 Abs. 1 Z 6 des Finanzprokuraturgesetzes – ProkG, BGBl. I Nr.
  110/2008, einzuholen.“
* **§ 9 Abs 1:** „Ersatzansprüche nach § 2 können, soweit darauf nicht nach Erlassung eines Bescheides gemäß § 8 verzichtet wurde, durch
  Klage gegen den Bund geltend gemacht werden 1. nach Erlassung eines Bescheides gemäß § 8 oder 2. nach Ablauf dreier Monate nach
  Einlangen eines Antrages gemäß § 7 beim Bundesminister für Inneres.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
* **Beträge in Cent.** 2 180 Euro sind 218 000 Cent. Die Schwelle ist „übersteigt“, also strikt: genau 2 180 Euro lösen das Gutachten
  nicht aus. Die Hundertstel-Fassung (`gutachtenNoetigHundertstel`) ist exakt dieselbe Schwelle, weil 100 Hundertstel-Cent einen Cent
  ergeben und die Umrechnung nicht rundet.
* **Drei Monate** zählt das Modell als vollendete Monate seit dem Einlangen des Antrags. Wie der Tag des Monats zählt, sagt der Text
  nicht; das Modell rechnet nicht nach Tagen.
* **Die Aufzählung in § 9 Abs 1 ist abschließend (Lesart).** Der Text sagt „können … geltend gemacht werden 1. … oder 2.“ und nicht
  „nur“. Das Modell liest die beiden Wege als alle Wege der Klage nach diesem Gesetz.
* **Verzicht ist nicht eingegeben.** Ob ein Verzicht nach dem Bescheid nur den Weg über den Bescheid (Z 1) oder die Klage insgesamt
  betrifft, sagt der Text nicht. Die Sätze gelten deshalb nur ohne Verzicht.

## Befunde

* **Die Gutachtenschwelle ist strikt und exakt (`gutachten_grenze`, `gutachten_hundertstel_grenze`):** Bei 2 180,00 Euro bleibt es
  ohne Gutachten, bei 2 180,01 Euro ist es nötig. Das ist die kleinste Einheit des Modells (ein Cent).
* **Die Klage folgt dem Bescheid oder dem Zeitablauf (`klage_grenze`):** Ohne Bescheid ist die Klage nach zwei Monaten noch nicht
  möglich, nach drei Monaten schon; mit Bescheid ist sie jederzeit möglich (`klage_bescheid`).

## Nicht modelliert

* Der Verzicht nach dem Bescheid (§ 8 Abs 1 und § 9 Abs 1 „soweit … verzichtet“): offen, siehe Annahmen.
* § 8 Abs 1 und Abs 3 (Bescheid, Parteiengehör, Begründung): Verfahrensrecht, nicht Teil der Schwelle.
* § 8 Abs 4 (Anfechtung des Bescheides beim BVwG unzulässig) und § 9 Abs 2 (Anrufung des Gerichts setzt den Bescheid außer Kraft,
  eine zuerkannte Schadloshaltung gilt als anerkannt): Rechtsfolgen, hier nicht als Zahl modelliert.
* § 9 Abs 3 (Verweise auf das Amtshaftungsgesetz) und § 10 (Amtshaftungsanspruch gleichzeitig): nicht modelliert.
* § 7 (Antragstellung, Verständigung der Finanzprokuratur, 14-Tage-Regel für Anträge bei der Finanzprokuratur): nicht modelliert.
  Die Zählung der drei Monate beginnt nach dem Modell mit dem Einlangen beim Bundesminister, nicht mit der Fiktion des § 7 Abs 2.
* § 5 (Verjährung: drei Jahre ab Bekanntwerden, zehn Jahre ab Entstehung, Hemmung): nicht modelliert, Fristen sind nicht von Hand
  gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 Abs 2, 9 Abs 1 PolBEG | `gutachten_grenze`, `gutachten_hundertstel_grenze`, `klage_grenze`, `klage_bescheid`

namespace AustrianLawLean.PolBEG.Verfahren

/-- § 8 Abs 2 PolBEG: Gutachten der Finanzprokuratur, wenn die Schadloshaltung 2 180 Euro übersteigt (in Cent, strikt). -/
def gutachtenNoetig (schadloshaltungCent : Nat) : Bool :=
  decide (218000 < schadloshaltungCent)

/-- Dieselbe Schwelle für einen Betrag in Hundertstel-Cent (siehe `PolBEG.Anspruch.ersatzHundertstel`): 100 Hundertstel-Cent sind
ein Cent, also ist „übersteigt 218 000 Cent“ genau „übersteigt 21 800 000 Hundertstel-Cent“. -/
def gutachtenNoetigHundertstel (schadloshaltungHundertstel : Nat) : Bool :=
  decide (21800000 < schadloshaltungHundertstel)

/-- **Satz (Gutachtenschwelle, beidseitig):** Bei 2 180,00 Euro kein Gutachten, bei 2 180,01 Euro ein Gutachten. -/
theorem gutachten_grenze : gutachtenNoetig 218000 = false ∧ gutachtenNoetig 218001 = true := by
  decide

/-- **Satz (Gutachtenschwelle in Hundertstel-Cent, beidseitig):** Dieselbe Grenze in der anderen Einheit. -/
theorem gutachten_hundertstel_grenze :
    gutachtenNoetigHundertstel 21800000 = false ∧ gutachtenNoetigHundertstel 21800001 = true := by
  decide

/-- § 9 Abs 1 PolBEG ohne Verzicht: Klage gegen den Bund nach einem Bescheid (Z 1) oder nach drei vollendeten Monaten seit dem
Einlangen des Antrags (Z 2). Der Verzicht ist nicht eingegeben (siehe Dateikopf). -/
def klageMoeglichOhneVerzicht (bescheidErlassen : Bool) (vollendeteMonateSeitAntrag : Nat) : Bool :=
  bescheidErlassen || decide (3 ≤ vollendeteMonateSeitAntrag)

/-- **Satz (Klage ohne Bescheid, beidseitig):** Nach zwei Monaten noch nicht, nach drei Monaten schon. -/
theorem klage_grenze :
    klageMoeglichOhneVerzicht false 2 = false ∧ klageMoeglichOhneVerzicht false 3 = true := by
  decide

/-- **Satz (Klage mit Bescheid):** Nach einem Bescheid ist die Klage ohne Wartezeit möglich. -/
theorem klage_bescheid (m : Nat) : klageMoeglichOhneVerzicht true m = true := by
  simp [klageMoeglichOhneVerzicht]

/-- **Beispiel (Gutachten bei 3 000 Euro):** Die Schadloshaltung übersteigt 2 180 Euro. -/
example : gutachtenNoetig 300000 = true := by
  decide

end AustrianLawLean.PolBEG.Verfahren
