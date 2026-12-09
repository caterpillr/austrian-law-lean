import AustrianLawLean.AVG.Fristen

/-!
# Wettbewerbsgesetz: Anmeldegebühr für Zusammenschlüsse und Beginn der Prüfungsfrist (§ 10a WettbG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Wettbewerbsgesetz (WettbG) § 10a (`NOR40277151`, in dieser Fassung seit
24. April 2026). Vor dem 24. April 2026 galt § 10a in der Fassung `NOR40236076`: derselbe Betrag und dieselbe Fristregel, in Abs 2 mit dem Verweis
auf „§ 11 Abs. 1 KartG 2005“ statt „§ 11 KartG 2005“. Eine Abfrage mit `--datum 2028-01-01` liefert dieselbe Dokumentnummer wie die geltende
Fassung; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 10a Abs 1 WettbG:** „Für Zusammenschlussanmeldungen (§ 9 KartG 2005) ist eine Pauschalgebühr von 6 000 Euro zu entrichten. Die
  Bundeswettbewerbsbehörde hat die zulässigen Entrichtungsarten nach Maßgabe der vorhandenen technisch-organisatorischen Voraussetzungen
  festzulegen und auf ihrer Website bekannt zu machen. Die Bundeswettbewerbsbehörde hat halbjährlich ein Neuntel der eingenommenen
  Anmeldegebühren an die Bundesministerin für Justiz zu überweisen und diese hat die überwiesenen Beträge als Justizverwaltungsgebühren zu
  vereinnahmen.“
* **§ 10a Abs 2 WettbG:** „Die Frist zur Stellung eines Prüfungsantrags (§ 11 KartG 2005) beginnt erst mit ordnungsgemäßer Vergebührung zu
  laufen, frühestens aber mit Einlangen der Anmeldung. Die ordnungsgemäße Vergebührung ist in der Anmeldung nachzuweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WettbG §10a" --gericht Justiz`: kein Treffer. Zur Gebühr der Prüfung vor dem Kartellgericht (§ 54 KartG, nicht § 10a WettbG)
gibt es Rechtssätze, die hier nicht modelliert werden.

## Modellannahmen

* Der Betrag steht in Cent: 6 000 Euro sind 600 000 Cent. Die Gebühr ist eine Pauschale; sie hängt nicht von Umsatz oder Art des Zusammenschlusses ab.
* „Ordnungsgemäß“ vergebührt ist im Modell, was mindestens 600 000 Cent erreicht (Lesart: ein höherer Betrag schadet nicht, ein niedrigerer genügt nicht).
  Die Entrichtungsart (nach der Festlegung der Behörde) ist nicht modelliert.
* Der Beginn der Prüfungsfrist ist der spätere der beiden Tage: Einlangen der Anmeldung und ordnungsgemäße Vergebührung (`fristbeginn`). Ist
  noch nicht ordnungsgemäß vergebührt, hat die Frist noch nicht begonnen (`none`).
* Das „halbjährlich ein Neuntel“ ist gerundet: Das Neuntel wird auf ganze Cent abgerundet (Lesart; das Gesetz sagt nichts zur Rundung).

## Befunde

* Das Zahlen der Gebühr entscheidet über den Beginn einer Frist, die Amtsparteien vier Wochen Zeit gibt: Wer zu spät zahlt, schiebt den Fristbeginn und damit
  die Durchführungsfreigabe hinaus (`fristbeginn_nie_vor_einlangen`, `fristbeginn_monoton`).
* Ohne Vergebührung beginnt die Frist nie (`ohne_vergebuehrung_kein_beginn`).
* **Ausgewiesen:** `fristbeginn_nie_vor_einlangen`, `fristbeginn_monoton` und `ohne_vergebuehrung_kein_beginn` entfalten `fristbeginn` (`max` und `Option.map`); der Wortlaut „erst … frühestens“ ist dasselbe. Gehalt haben der Betrag und die Beispiele.

## Nicht modelliert

* Die Entrichtungsarten, die Festlegung der Behörde, die Überweisung an die Justiz im Einzelnen, Rückerstattung bei Rücknahme, Gebühren des Kartellgerichts
  (§ 54 KartG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WettbG.Anmeldegebuehr

open AustrianLawLean.AVG.Fristen

/-- § 10a Abs 1 WettbG: Die Pauschalgebühr für eine Zusammenschlussanmeldung in Cent (6 000 Euro). -/
def pauschalgebuehrCent : Nat := 600000

/-- § 10a Abs 2 WettbG: Ordnungsgemäß vergebührt, wenn die Pauschalgebühr in voller Höhe entrichtet ist (Lesart: mindestens 600 000 Cent). -/
def ordnungsgemaess (entrichtetCent : Nat) : Bool := decide (pauschalgebuehrCent ≤ entrichtetCent)

/-- § 10a Abs 2 WettbG: Beginn der Frist zur Stellung eines Prüfungsantrags: der spätere von Einlangen der Anmeldung und ordnungsgemäßer Vergebührung;
    ohne ordnungsgemäße Vergebührung (`none`) hat die Frist nicht begonnen. -/
def fristbeginn (einlangen : Tag) (vergebuehrtAm : Option Tag) : Option Tag :=
  vergebuehrtAm.map (fun v => max einlangen v)

/-- § 10a Abs 1 WettbG: Der Anteil der Justiz an den Anmeldegebühren eines Halbjahrs: ein Neuntel der Einnahmen, auf ganze Cent abgerundet (Lesart). -/
def justizanteilCent (einnahmenCent : Nat) : Nat := einnahmenCent / 9

/-- Die Frist beginnt nie vor dem Einlangen der Anmeldung. -/
theorem fristbeginn_nie_vor_einlangen (einlangen v : Tag) (b : Tag) (h : fristbeginn einlangen (some v) = some b) : einlangen ≤ b := by
  simp only [fristbeginn, Option.map_some, Option.some.injEq] at h
  subst h
  exact Nat.le_max_left _ _

/-- Wer später vergebührt, kann den Fristbeginn nicht früher haben: Der Beginn ist monoton im Tag der Vergebührung. -/
theorem fristbeginn_monoton (einlangen v v' : Tag) (h : v ≤ v') :
    ∃ b b', fristbeginn einlangen (some v) = some b ∧ fristbeginn einlangen (some v') = some b' ∧ b ≤ b' := by
  refine ⟨max einlangen v, max einlangen v', rfl, rfl, ?_⟩
  exact Nat.max_le.2 ⟨Nat.le_max_left _ _, Nat.le_trans h (Nat.le_max_right _ _)⟩

/-- Ohne ordnungsgemäße Vergebührung hat die Frist noch nicht begonnen. -/
theorem ohne_vergebuehrung_kein_beginn (einlangen : Tag) : fristbeginn einlangen none = none := rfl

/-- Beispiele: Einlangen am Montag, 4. Jänner 2027, Vergebührung am Mittwoch, 6. Jänner 2027 (Feiertag, aber Zahlung möglich): Beginn 6. Jänner; Vergebührung vor
    dem Einlangen (am 28. Dezember 2026): Beginn am 4. Jänner 2027, dem Einlangen. 5 999,99 Euro genügen nicht, 6 000 Euro ja. Ein Neuntel von 6 000 Euro sind
    666,66 Euro (abgerundet). -/
theorem gebuehr_beispiele :
    fristbeginn (tagNr 2027 1 4) (some (tagNr 2027 1 6)) = some (tagNr 2027 1 6) ∧
    fristbeginn (tagNr 2027 1 4) (some (tagNr 2026 12 28)) = some (tagNr 2027 1 4) ∧
    ordnungsgemaess 599999 = false ∧ ordnungsgemaess 600000 = true ∧
    justizanteilCent 600000 = 66666 := by
  decide

end AustrianLawLean.WettbG.Anmeldegebuehr
