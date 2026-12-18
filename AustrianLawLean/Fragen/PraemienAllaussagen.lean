import AustrianLawLean.EStG.PraemienZukunftsvorsorgeAllaussagen

/-!
# Fragen: Prämien nach §§ 108d bis 108g EStG 1988

Beispielfragen an das Modul `EStG.PraemienZukunftsvorsorgeAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf von
`EStG.PraemienZukunftsvorsorge`; Fassung vom 15. Dezember 2026); das Abrunden auf ganze Cent ist dort eine Lesart. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PraemienAllaussagen

open EStG.PraemienZukunftsvorsorge

/-- **Frage:** Ich habe nach dem Hochwasser 2005 Anlagegüter ersatzbeschafft und die Sonderprämie nach § 108d EStG in zwei Verzeichnissen geltend gemacht. Bekomme ich
insgesamt mehr, als wenn ich alles in einem Verzeichnis geltend gemacht hätte?
**Antwort:** Nein. Im Modell (Abrunden auf ganze Cent je Verzeichnis, Lesart; das Gesetz sagt zur Rundung nichts) ist die Summe der beiden Prämien nie höher als die
Prämie auf die Summe der Aufwendungen und um höchstens einen Cent niedriger. Beispiel Gebäude, Einkommensteuer (5 %): 2 × 1,50 Euro Aufwendungen ergeben 7 + 7 Cent, die
3,00 Euro in einem Verzeichnis 15 Cent. -/
theorem frage_sonderpraemie_aufteilen :
    (∀ (art : Steuerpflichtiger) (gut : Gut) (a b : Nat),
      sonderpraemieCent art gut a + sonderpraemieCent art gut b ≤ sonderpraemieCent art gut (a + b)) ∧
    sonderpraemieCent .einkommensteuer .gebaeude 150 + sonderpraemieCent .einkommensteuer .gebaeude 150 = 14 ∧
    sonderpraemieCent .einkommensteuer .gebaeude 300 = 15 :=
  ⟨fun art gut a b => (sonderpraemie_teilung art gut a b).1, by decide, by decide⟩

/-- **Frage:** Bei der Lehrlingsausbildungsprämie nach § 108f EStG hat das Ministerium die Prämie für Lehrlinge in Mangelberufen durch Verordnung auf einen sehr hohen Betrag
festgesetzt. Kann die Prämie dann über 2 000 Euro liegen?
**Antwort:** Nein. Im Modell liegt der Betrag für jede verordnete Höhe zwischen 1 000 und 2 000 Euro (Abs 2: Erhöhung auf bis zu 2 000 Euro); eine niedrigere Verordnung hebt nicht über 1 000 Euro
an, eine höhere gilt nur bis 2 000 Euro. Ohne Mangelberuf ist die Verordnung ganz ohne Wirkung (Annahme: die übrigen Voraussetzungen des § 108f liegen vor). -/
theorem frage_lehrlingspraemie_hoechstens_2000 :
    (∀ (m : Bool) (v : Option Nat), praemienhoeheCent m v ≤ 200000) ∧
    praemienhoeheCent true (some 500000) = 200000 ∧ praemienhoeheCent false (some 500000) = 100000 :=
  ⟨fun m v => (praemienhoehe_zwischen m v).2, by decide, by decide⟩

/-- **Frage:** Ich beziehe eine Alterspension und zahle weiter in eine Zukunftsvorsorge ein. Erstattet mir der Staat nach § 108g EStG etwas?
**Antwort:** Nein. Wer eine gesetzliche Alterspension bezieht, bekommt im Modell nie eine Erstattung, gleich wie hoch die Prämie ist und welche Beitragsgrundlage und welchen Satz man
ansetzt. Auch ohne Alterspension steigt die Erstattung ab der Höchstleistung des Abs 2 nicht mehr, wenn die Prämie weiter wächst. -/
theorem frage_zukunftsvorsorge_alterspension (z : Zukunftsvorsorge) (h : z.beziehtAlterspension = true) :
    (∀ p hb s : Nat, erstattungCent z p hb s = none) ∧
    (∀ p q hb s : Nat, hoechstleistungCent hb ≤ p → p ≤ q → erstattungCent z p hb s = erstattungCent z q hb s) :=
  ⟨fun p hb s => erstattung_nicht_bei_alterspension z h p hb s,
   fun p q hb s hp hpq => erstattung_saettigung z p q hb s hp hpq⟩

end AustrianLawLean.Fragen.PraemienAllaussagen
