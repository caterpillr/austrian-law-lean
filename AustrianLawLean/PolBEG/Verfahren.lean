import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.PolBEG.Anspruch

/-!
# Polizeibefugnis-Entschädigung: Gutachtenschwelle und Klage (§§ 8 Abs 2, 9 Abs 1 PolBEG)

Fassung: RIS, Fassung vom 20. Dezember 2026, CC BY 4.0. Polizeibefugnis-Entschädigungsgesetz (PolBEG), Gesetzesnummer 10000978:
§ 8 (`NOR40154746`, Abs 2 in der Fassung BGBl. I Nr. 161/2013; die Euro-Fassung BGBl. I Nr. 98/2001 gilt nach § 17 Abs 2 seit
1. 1. 2002), § 9 (`NOR40154742`). Zitate:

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
* **Drei Monate (Lesart zur Zählung):** Die Frist läuft ab dem Einlangen und endet am Tag mit derselben Zahl drei Monate später,
  sonst am Monatsletzten (wie § 902 Abs 2 ABGB, `Datum.plusMonate`). Erst ‚nach Ablauf‘, also ab dem Folgetag, ist die Klage
  möglich. Sie ist eine Wartefrist, keine Frist für eine Handlung; das Ende rückt deshalb nicht auf einen Werktag
  (`Grundlagen.Fristende`, Zeitablauf).
* **Ob die Aufzählung in § 9 Abs 1 abschließend ist, bleibt Eingabe.** Der Text sagt ‚können … geltend gemacht werden 1. … oder
  2.‘ und nicht ‚nur‘. Trifft keiner der beiden Wege zu, ist die Antwort ‚nein‘ nur, wenn der Aufrufer die Aufzählung als
  abschließend wertet, sonst `offen` (`klage_lesarten`).
* **Klagetag:** Das Modell prüft den Tag, an dem geklagt wird. Ob eine verfrühte Klage zulässig wird, wenn Bescheid oder Fristablauf
  bis zum Schluss der Verhandlung eintreten (darauf stellte OLG Wien 14 R 110/25m ab), ist nicht modelliert.
* **Einlangen:** Der Aufrufer gibt den Tag ein, an dem der Antrag beim Bundesminister als eingebracht gilt, also auch nach der
  Fiktion des § 7 Abs 2.
* **Verzicht ist nicht eingegeben.** Ob ein Verzicht nach dem Bescheid nur den Weg über den Bescheid (Z 1) oder die Klage insgesamt
  betrifft, sagt der Text nicht. Die Sätze gelten deshalb nur ohne Verzicht.

## Befunde

* **Die Gutachtenschwelle ist strikt und exakt (`gutachten_grenze`, `gutachten_hundertstel_grenze`):** In Cent bleibt es bei
  2 180,00 Euro ohne Gutachten, bei 2 180,01 Euro ist es nötig; in Hundertstel-Cent liegt die Grenze ebenso scharf bei
  2 180 Euro (ein Hundertstel-Cent darüber genügt). Beide Fassungen stimmen für jeden Cent-Betrag überein
  (`gutachten_einheiten`).
* **Die Klage folgt dem Bescheid oder dem Ablauf dreier Monate (`klage_nach_ablauf`):** Ohne Bescheid steht sie genau ab dem Tag
  nach dem Fristende fest, für jeden Antragstag und Klagetag. Mit Bescheid braucht es keine Wartezeit (`klage_bescheid`,
  ausgewiesen); das sagt nichts über Verjährung oder Verzicht.

## Rechtsprechung

Abgefragt am 22. 12. 2026 (RIS-Web, Justiz): Normsuche ‚PolBEG §9‘ ohne Treffer, Wortsuche ‚PolBEG‘ sechs Entscheidungen.

* OLG Wien 14 R 110/25m vom 6. 11. 2025 (ECLI:AT:OLG0009:2025:01400R00110.25M.1106.000), zweite Instanz, tragend: Ein Antrag war
  gestellt, ein Bescheid noch nicht erlassen und die drei Monate nicht abgelaufen; die Zurückweisung der Klage wegen Unzulässigkeit
  des Rechtswegs wurde bestätigt. Das Gericht: »Bevor diese Voraussetzungen erfüllt sind, ist der ordentliche Rechtsweg unzulässig.«
  Es prüfte den Ablauf der drei Monate am Tag des Schlusses der Verhandlung erster Instanz, nicht am Tag der Klage.
* OLG Wien 14 R 47/25x vom 2. 5. 2025 (ECLI:AT:OLG0009:2025:01400R00047.25X.0502.000), zweite Instanz, beiläufig: dieselbe Aussage als
  Darstellung des Verfahrens; entschieden wurde eine Klage auf Auszahlung eines bereits zuerkannten Betrags.

Beides entspricht der abschließenden Lesart (`abschliessend` = `ja`). Ein Höchstgericht wurde dazu nicht gefunden; die Eingabe
bleibt beim Aufrufer.

## Nicht modelliert

* Der Verzicht nach dem Bescheid (§ 9 Abs 1 ‚soweit … verzichtet‘): offen, siehe Annahmen.
* § 8 Abs 1 und Abs 3 (Bescheid, Parteiengehör, Begründung): Verfahrensrecht, nicht Teil der Schwelle.
* § 8 Abs 4 (Anfechtung des Bescheides beim BVwG unzulässig) und § 9 Abs 2 (Anrufung des Gerichts setzt den Bescheid außer Kraft,
  eine zuerkannte Schadloshaltung gilt als anerkannt): Rechtsfolgen, hier nicht als Zahl modelliert.
* § 9 Abs 3 (Verweise auf das Amtshaftungsgesetz) und § 10 (Amtshaftungsanspruch gleichzeitig): nicht modelliert.
* § 7 (Antragstellung, Verständigung der Finanzprokuratur, 14-Tage-Regel für Anträge bei der Finanzprokuratur): nicht modelliert.
  Wann ein bei der Finanzprokuratur gestellter Antrag als eingebracht gilt (§ 7 Abs 2), bestimmt der Aufrufer.
* § 5 (Verjährung: drei Jahre ab Bekanntwerden, zehn Jahre ab Entstehung, Hemmung): nicht modelliert, Fristen sind nicht von Hand
  gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 Abs 2, 9 Abs 1 PolBEG | `gutachten_grenze`, `gutachten_hundertstel_grenze`, `gutachten_einheiten`, `klage_lesarten`

namespace AustrianLawLean.PolBEG.Verfahren

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- § 8 Abs 2 PolBEG: Gutachten der Finanzprokuratur, wenn die Schadloshaltung 2 180 Euro übersteigt (in Cent, strikt). -/
def gutachtenNoetig (schadloshaltungCent : Nat) : Bool :=
  decide (218000 < schadloshaltungCent)

/-- Dieselbe Schwelle für einen Betrag in Hundertstel-Cent (siehe `PolBEG.Anspruch.ersatzHundertstel`): 100 Hundertstel-Cent sind
ein Cent, also ist ‚übersteigt 218 000 Cent‘ genau ‚übersteigt 21 800 000 Hundertstel-Cent‘. -/
def gutachtenNoetigHundertstel (schadloshaltungHundertstel : Nat) : Bool :=
  decide (21800000 < schadloshaltungHundertstel)

/-- **Satz (Gutachtenschwelle, beidseitig):** Bei 2 180,00 Euro kein Gutachten, bei 2 180,01 Euro ein Gutachten. -/
theorem gutachten_grenze : gutachtenNoetig 218000 = false ∧ gutachtenNoetig 218001 = true := by
  decide

/-- **Satz (Gutachtenschwelle in Hundertstel-Cent, beidseitig):** Dieselbe Grenze in der anderen Einheit. -/
theorem gutachten_hundertstel_grenze :
    gutachtenNoetigHundertstel 21800000 = false ∧ gutachtenNoetigHundertstel 21800001 = true := by
  decide

/-- **Satz (beide Einheiten, für jeden Betrag):** Die Schwelle in Hundertstel-Cent ist dieselbe wie in Cent. -/
theorem gutachten_einheiten (c : Nat) : gutachtenNoetigHundertstel (100 * c) = gutachtenNoetig c := by
  unfold gutachtenNoetigHundertstel gutachtenNoetig
  exact decide_eq_decide.mpr (by omega)

/-- § 9 Abs 1 Z 2: Der Klagetag liegt nach dem Ablauf dreier Monate nach dem Einlangen des Antrags. Reiner Zeitablauf, das Ende
rückt nicht (`Grundlagen.Fristende.Fristfunktion.zeitablauf`); gerechnet mit `Datum.plusMonate`. -/
def dreiMonateAbgelaufen (einlangen klagetag : Datum) : Bool :=
  Datum.lt (Datum.plusMonate einlangen 3) klagetag

/-- § 9 Abs 1 PolBEG ohne Verzicht: Klage gegen den Bund nach einem Bescheid (Z 1) oder nach Ablauf dreier Monate (Z 2).
Trifft keines zu, folgt ‚nein‘ nur aus der Lesart, dass die Aufzählung abschließend ist (`abschliessend`); sonst offen. -/
def klageOhneVerzichtW (bescheidErlassen : Bool) (einlangen klagetag : Datum) (abschliessend : Wertung) : Wertung :=
  if bescheidErlassen || dreiMonateAbgelaufen einlangen klagetag then .ja
  else match abschliessend with
    | .ja => .nein
    | _ => .offen

/-- **Satz (Klage ohne Bescheid, ausgewiesen: entfaltet `klageOhneVerzichtW`):** Ohne Bescheid steht der Weg über den Zeitablauf genau dann fest, wenn der Klagetag nach dem
Fristende liegt. -/
theorem klage_nach_ablauf (e k : Datum) (a : Wertung) :
    klageOhneVerzichtW false e k a = .ja ↔ Datum.lt (Datum.plusMonate e 3) k = true := by
  unfold klageOhneVerzichtW dreiMonateAbgelaufen
  cases h : Datum.lt (Datum.plusMonate e 3) k <;> cases a <;> simp

/-- **Satz (Klage mit Bescheid, ausgewiesen):** Nach einem Bescheid ist die Klage ohne Wartezeit möglich. -/
theorem klage_bescheid (e k : Datum) (a : Wertung) : klageOhneVerzichtW true e k a = .ja := rfl

/-- **Satz (Lesarten, beidseitig an der Grenze):** Antrag am 15. 1. 2026, Fristende am 15. 4. 2026: an diesem Tag ist die Klage
ohne Bescheid bei abschließender Aufzählung nicht möglich und sonst offen; am 16. 4. ist sie möglich. -/
theorem klage_lesarten :
    klageOhneVerzichtW false ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ .ja = .nein ∧
    klageOhneVerzichtW false ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ .offen = .offen ∧
    klageOhneVerzichtW false ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ .offen = .ja := by
  decide

/-- **Rechtsprechungssatz (ausgewiesen: entfaltet `klageOhneVerzichtW` bei `abschliessend` = `ja`; OLG Wien 14 R 110/25m vom
6. 11. 2025, ECLI:AT:OLG0009:2025:01400R00110.25M.1106.000, zweite Instanz):** Ohne Bescheid und bis zum Ablauf dreier Monate ist der
Rechtsweg unzulässig. Der Inhalt der Entscheidung steckt in der Eingabe `ja`; der Wortlaut allein sagt nicht ‚nur‘. -/
theorem klage_vor_ablauf_olg (e k : Datum) (h : Datum.lt (Datum.plusMonate e 3) k = false) :
    klageOhneVerzichtW false e k .ja = .nein := by
  simp [klageOhneVerzichtW, dreiMonateAbgelaufen, h]

/-- **Beispiel (angewandt):** Antrag am 2. 3. 2026, Klage am 4. 5. 2026 ohne Bescheid. -/
example : klageOhneVerzichtW false ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ .ja = .nein :=
  klage_vor_ablauf_olg _ _ (by decide)

/-- **Beispiel (angewandt):** Antrag am 2. 3. 2026, Klage am 3. 6. 2026. -/
example : klageOhneVerzichtW false ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ .offen = .ja :=
  (klage_nach_ablauf _ _ _).mpr (by decide)

/-- **Beispiel (Monatsende):** Antrag am 30. 11. 2025: Das Ende ist der 28. 2. 2026, die Klage ist ab dem 1. 3. möglich. -/
example : klageOhneVerzichtW false ⟨2025, 11, 30⟩ ⟨2026, 2, 28⟩ .ja = .nein ∧
    klageOhneVerzichtW false ⟨2025, 11, 30⟩ ⟨2026, 3, 1⟩ .ja = .ja := by
  decide

/-- **Beispiel (Einheiten, angewandt):** 3 000 Euro in beiden Einheiten. -/
example : gutachtenNoetigHundertstel (100 * 300000) = gutachtenNoetig 300000 :=
  gutachten_einheiten 300000

/-- **Beispiel (Gutachten bei 3 000 Euro):** Die Schadloshaltung übersteigt 2 180 Euro. -/
example : gutachtenNoetig 300000 = true := by
  decide

/-- **Beispiel (mit Bescheid, angewandt):** Am Tag nach dem Antrag, mit Bescheid. -/
example : klageOhneVerzichtW true ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ .offen = .ja := klage_bescheid _ _ _

end AustrianLawLean.PolBEG.Verfahren
