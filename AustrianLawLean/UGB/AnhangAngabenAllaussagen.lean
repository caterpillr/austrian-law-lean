import AustrianLawLean.UGB.AnhangAngaben

/-!
# Anhang (§§ 236 bis 242 UGB): Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `UGB.AnhangAngaben` für **alle** Größenklassen, Rechtsformen, Angaben, Wertungen und Listen, wo das
Ausgangsmodul einzelne Werte prüft. Es ändert keine Definition und fügt dem Gesetzestext nichts hinzu; Wortlaut, Fassung (geltende Fassung
vom 16. Dezember 2026) und Dokumentnummern (`NOR40167663` bis `NOR40216777`) stehen im Kopf von `UGB.AnhangAngaben`.

Alle Sätze gelten für das **Modell** (Größenklasse und Wertungen liefert der Aufrufer), nicht unmittelbar für den Gesetzestext. Was ein Satz über
das Gesetz sagt, steht in seinem Docstring.

## Befunde

* **Die Pflicht wächst mit der Größenklasse (`pflicht_mono_klasse`):** Für jede Angabe und jede Rechtsform gilt: Besteht die Pflicht bei einer Klasse,
  besteht sie bei jeder größeren (Rang aus `Klasse.rang`). Im Modell ist die Größe also nie ein Grund, eine Angabe zu verlieren.
* **`pflicht` kennt nur zwei Ausgänge (`pflicht_nur_besteht_oder_nicht_geregelt`):** Für alle Eingaben ist das Ergebnis `besteht` oder `nichtGeregelt`, nie
  `ausgeschlossen` oder `offen`; die Gruppen des Gesetzes hängen an Klasse und Rechtsform, nicht an Wertungen. Die Angaben des § 237 Abs 1 treffen jede Gesellschaft
  (`pflicht_alle_gruppe`), die Umsatzaufgliederung des § 240 genau die großen (`pflicht_umsatz_gdw_gross`), die Angaben des § 241 genau die mittelgroßen und großen Aktiengesellschaften
  (`pflicht_aktien_gdw`).
* **Kleine Aktiengesellschaften (§ 237 Abs 2, `pflicht_klein_ag_gdw`):** Für kleine und Kleinstgesellschaften besteht die Pflicht zur Angabe der Ereignisse nach dem
  Abschlussstichtag (§ 238 Abs 1 Z 11) genau bei der Rechtsform Aktiengesellschaft (die Klasse `kleinst` gilt im Modell wie klein).
* **Hundertprozentige Töchter (`nahestehende_tochter_*`):** Bei hundertprozentigem Anteilsbesitz der Töchter ist die Angabe über nahe stehende Geschäfte für mittelgroße und große Gesellschaften
  **ausgeschlossen**, wie auch immer Wesentlichkeit und Marktunüblichkeit entschieden werden; für kleine nicht geregelt.
* **Feststehend schlägt offen (`umsatz_nein_entscheidet`, `nahestehende_nein_entscheidet`):** Steht fest, dass die Umsätze sich nicht erheblich unterscheiden oder dass ein erheblicher Nachteil droht
  (§ 240) bzw. dass die Geschäfte nicht wesentlich oder nicht marktunüblich sind (§ 238 Abs 1 Z 12), ist das Ergebnis `nichtGeregelt`, auch wenn die andere Wertung offen ist.
* **Zwei Lesarten der „folgenden fünf Jahre“ (`fuenfJahresSummen_unterschied`):** Bei sechs oder mehr Jahresbeträgen unterscheiden sich die beiden Lesarten genau um den Unterschied
  zwischen dem sechsten und dem ersten Jahr (`erste + sechstes = zweite + erstes`); Beträge ab dem siebten Jahr gehen in keine Lesart ein. Bei höchstens fünf Jahren ist die erste Lesart der Gesamtbetrag
  (`fuenfJahresSummen_kurz`).
* **Gesamtbezüge (`gesamtbezuege_ohne_verbundene`):** Die Bezüge von verbundenen Unternehmen sind für die Gesamtbezüge unerheblich und die gesonderte Angabe hängt nur an ihnen (`gesondertAnzugeben_nur_verbundene`).
* **Ausgeschiedene Mitglieder (`anzugebendeMitglieder_mem`):** Eine Person steht in der Angabe genau dann, wenn sie im Geschäftsjahr tätig war; ob sie ausgeschieden ist, ändert nichts (`anzugebendeMitglieder_ausgeschieden_egal`).
* **Aufschlüsselung bei weniger als drei Personen (`aufschluesselung_gdw`):** Sie darf genau dann unterbleiben, wenn weniger als drei Personen betroffen sind und kein Corporate-Governance-Bericht
  aufzustellen ist; bei weniger Personen bleibt das Ergebnis (`aufschluesselung_mono`).

**Annahmen:** Die Klasse, die Rechtsform und die Wertungen sind Eingaben des Aufrufers (`UGB.AnhangAngaben`). Die Sätze über die Lesarten der fünf Jahre sind Sätze über das Modell, kein Beleg für eine der Lesarten.

## Nicht modelliert

Der Inhalt der Angaben und die Erwähnung der Ausnahmen im Anhang (siehe `UGB.AnhangAngaben`): Dieses Modul fügt dazu nichts hinzu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 236 bis 242 UGB (Allaussagen zum Anhang) | `pflicht_mono_klasse`, `pflicht_klein_ag_gdw`, `nahestehende_tochter_ausgeschlossen`, `fuenfJahresSummen_unterschied`, `anzugebendeMitglieder_mem`

namespace AustrianLawLean.UGB.AnhangAngabenAllaussagen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Rechnungslegung (Klasse)
open AustrianLawLean.UGB.JahresabschlussGliederung (Regelungslage Rechtsform nichtKlein wennDann)
open AustrianLawLean.UGB.AnhangAngaben

/-- **Satz (Pflicht wächst mit der Klasse):** Für jede Angabe und Rechtsform: Besteht die Pflicht bei der Klasse `k`, besteht sie bei jeder Klasse `k'` mit größerem oder gleichem Rang.
    Modellsatz (die Gruppen des Gesetzes sind im Modell Klassenschwellen). -/
theorem pflicht_mono_klasse (k k' : Klasse) (r : Rechtsform) (a : Angabe) (h : k.rang ≤ k'.rang)
    (hb : pflicht k r a = .besteht) : pflicht k' r a = .besteht := by
  unfold pflicht at *
  cases hg : gruppe a <;>
    cases k <;> cases k' <;> cases r <;> simp_all [nichtKlein, Klasse.rang]

/-- **Satz (nur zwei Ausgänge):** `pflicht` liefert für alle Eingaben `besteht` oder `nichtGeregelt`. -/
theorem pflicht_nur_besteht_oder_nicht_geregelt (k : Klasse) (r : Rechtsform) (a : Angabe) :
    pflicht k r a = .besteht ∨ pflicht k r a = .nichtGeregelt := by
  unfold pflicht
  cases hg : gruppe a <;> cases k <;> cases r <;> by_cases ha : a = .ereignisseNachStichtag <;>
    simp_all [nichtKlein, Klasse.rang]

/-- **Satz (§ 237 Abs 1):** Jede Angabe der Gruppe `alle` besteht für jede Klasse und jede Rechtsform. -/
theorem pflicht_alle_gruppe (k : Klasse) (r : Rechtsform) (a : Angabe) (h : gruppe a = .alle) :
    pflicht k r a = .besteht := by
  unfold pflicht; rw [h]

/-- **Satz (§ 240):** Die Umsatzaufgliederung besteht genau für große Gesellschaften. -/
theorem pflicht_umsatz_gdw_gross (k : Klasse) (r : Rechtsform) :
    pflicht k r .umsatzAufgliederung = .besteht ↔ k = .gross := by
  unfold pflicht gruppe
  cases k <;> simp

/-- **Satz (§ 241):** Die Angabe über Aktiengattungen besteht genau für mittelgroße und große Gesellschaften in der Rechtsform Aktiengesellschaft. -/
theorem pflicht_aktien_gdw (k : Klasse) (r : Rechtsform) :
    pflicht k r .aktienGattungen = .besteht ↔ (2 ≤ k.rang ∧ r = .ag) := by
  unfold pflicht gruppe
  cases k <;> cases r <;> simp [nichtKlein, Klasse.rang]

/-- **Satz (§ 237 Abs 2):** Bei kleinen und Kleinstgesellschaften besteht die Pflicht zur Angabe der Ereignisse nach dem Abschlussstichtag genau bei der Rechtsform Aktiengesellschaft. -/
theorem pflicht_klein_ag_gdw (k : Klasse) (r : Rechtsform) (h : k.rang ≤ 1) :
    pflicht k r .ereignisseNachStichtag = .besteht ↔ r = .ag := by
  unfold pflicht gruppe
  cases k <;> cases r <;> simp_all [nichtKlein, Klasse.rang]

/-- **Satz (hundertprozentige Töchter, mittelgroß und groß):** Für jede Entscheidung über Wesentlichkeit und Marktunüblichkeit ist die Angabe ausgeschlossen. -/
theorem nahestehende_tochter_ausgeschlossen (k : Klasse) (h : 2 ≤ k.rang) (w m : Wertung) :
    nahestehendeAngabe k w m true = .ausgeschlossen := by
  cases k <;> simp_all [nahestehendeAngabe, nichtKlein, Klasse.rang]

/-- **Satz (kleine Gesellschaften):** Für kleine und Kleinstgesellschaften ist die Angabe nicht geregelt, auch bei hundertprozentigen Töchtern. -/
theorem nahestehende_klein_nicht_geregelt (k : Klasse) (h : k.rang ≤ 1) (w m : Wertung) (t : Bool) :
    nahestehendeAngabe k w m t = .nichtGeregelt := by
  cases k <;> simp_all [nahestehendeAngabe, nichtKlein, Klasse.rang]

/-- **Satz (Feststehend schlägt offen, § 238 Abs 1 Z 12):** Steht fest, dass die Geschäfte nicht wesentlich oder nicht marktunüblich sind, ist die Angabe nicht geregelt, auch wenn die andere Wertung offen ist. -/
theorem nahestehende_nein_entscheidet (k : Klasse) (w m : Wertung) (t : Bool) (h : w = .nein ∨ m = .nein) :
    nahestehendeAngabe k w m t = .nichtGeregelt ∨ nahestehendeAngabe k w m t = .ausgeschlossen := by
  cases k <;> cases t <;> cases w <;> cases m <;>
    simp_all [nahestehendeAngabe, nichtKlein, Klasse.rang, AustrianLawLean.UGB.JahresabschlussGliederung.pflichtNichtKlein, wennDann, Wertung.und]

/-- **Satz (Feststehend schlägt offen, § 240):** Unterscheiden sich die Umsätze nicht erheblich oder droht ein erheblicher Nachteil, ist die Aufgliederung nicht geregelt, ob die andere Wertung offen ist oder nicht. -/
theorem umsatz_nein_entscheidet (k : Klasse) (v n : Wertung) (h : v = .nein ∨ n = .ja) :
    umsatzAufgliederungErforderlich k v n = .nichtGeregelt := by
  cases k <;> cases v <;> cases n <;> simp_all [umsatzAufgliederungErforderlich, wennDann, Wertung.und, Wertung.nicht]

/-- **Satz (Bezüge):** Die Bezüge von verbundenen Unternehmen ändern die Gesamtbezüge nicht. -/
theorem gesamtbezuege_ohne_verbundene (b : Bezuege) (v : Nat) : gesamtbezuege { b with vonVerbundenen := v } = gesamtbezuege b := rfl

/-- **Satz (gesonderte Angabe):** Die gesondert anzugebenden Bezüge hängen nur an den Bezügen von verbundenen Unternehmen. -/
theorem gesondertAnzugeben_nur_verbundene (b : Bezuege) (g u : Nat) :
    gesondertAnzugeben { b with gehaelterUndEntgelte := g, umgewandelt := u } = gesondertAnzugeben b := rfl

/-- **Satz (Mitglieder):** Die Nummer einer Person steht in der Angabe genau dann, wenn eine Eintragung dieser Person als im Geschäftsjahr tätig vorliegt. -/
theorem anzugebendeMitglieder_mem (l : List (Nat × Bool × Bool)) (i : Nat) :
    i ∈ anzugebendeMitglieder l ↔ ∃ b, (i, true, b) ∈ l := by
  unfold anzugebendeMitglieder
  simp only [List.mem_map, List.mem_filter]
  constructor
  · rintro ⟨⟨i', t, b⟩, ⟨hm, ht⟩, rfl⟩
    simp at ht; subst ht; exact ⟨b, hm⟩
  · rintro ⟨b, hm⟩; exact ⟨(i, true, b), ⟨hm, rfl⟩, rfl⟩

/-- **Satz (ausgeschieden ist belanglos):** Die Angabe ändert sich nicht, wenn man bei allen Personen das Merkmal „ausgeschieden“ anders setzt. -/
theorem anzugebendeMitglieder_ausgeschieden_egal (l : List (Nat × Bool × Bool)) (f : Nat → Bool) :
    anzugebendeMitglieder (l.map (fun m => (m.1, m.2.1, f m.1))) = anzugebendeMitglieder l := by
  unfold anzugebendeMitglieder
  induction l with
  | nil => rfl
  | cons m rest ih => by_cases h : m.2.1 = true <;> simp_all

/-- **Satz (fünf Jahre, kurze Listen):** Bei höchstens fünf Jahresbeträgen ist die erste Lesart die Summe aller. -/
theorem fuenfJahresSummen_kurz (a b c d e : Nat) :
    (fuenfJahresSummen [a, b, c, d, e]).1 = a + b + c + d + e ∧ (fuenfJahresSummen [a, b, c, d, e]).2 = b + c + d + e := by
  simp [fuenfJahresSummen, List.foldl]

/-- **Satz (Unterschied der beiden Lesarten):** Ab sechs Jahresbeträgen gilt `erste + sechstes = zweite + erstes`: Die Lesarten unterscheiden sich um den Unterschied
    zwischen sechstem und erstem Jahr; was nach dem sechsten Jahr kommt, geht in keine Lesart ein. -/
theorem fuenfJahresSummen_unterschied (a b c d e f : Nat) (rest : List Nat) :
    (fuenfJahresSummen (a :: b :: c :: d :: e :: f :: rest)).1 + f = (fuenfJahresSummen (a :: b :: c :: d :: e :: f :: rest)).2 + a := by
  simp [fuenfJahresSummen, List.foldl]
  omega

/-- **Satz (Aufschlüsselung):** Sie darf genau dann unterbleiben, wenn weniger als drei Personen betroffen sind und kein Corporate-Governance-Bericht aufzustellen ist. -/
theorem aufschluesselung_gdw (n : Nat) (cg : Bool) :
    aufschluesselungUnterbleibt n cg = .besteht ↔ (n < 3 ∧ cg = false) := by
  cases cg <;> simp [aufschluesselungUnterbleibt]

/-- **Satz (weniger Personen):** Darf sie bei `n` Personen unterbleiben, dann auch bei jeder kleineren Zahl. -/
theorem aufschluesselung_mono (n m : Nat) (cg : Bool) (h : m ≤ n) (hb : aufschluesselungUnterbleibt n cg = .besteht) :
    aufschluesselungUnterbleibt m cg = .besteht := by
  rw [aufschluesselung_gdw] at hb ⊢
  exact ⟨by omega, hb.2⟩

/-- **Satz (Fiktion des Abs 2):** Die Ware gilt kraft Abs 2 genau dann als Derivat, wenn beide zur Barabgeltung berechtigt sind und nicht zugleich der Eigenbedarf besteht und der Vertrag mit Lieferung erfüllt gilt. -/
theorem giltAlsDerivat_gdw (a b c : Bool) :
    giltAlsDerivatKraftAbs2 a b c = true ↔ (a = true ∧ ¬ (b = true ∧ c = true)) := by
  cases a <;> cases b <;> cases c <;> simp [giltAlsDerivatKraftAbs2]

/-! ## Beispiele zu den allgemeinen Sätzen -/

example : pflicht .klein .ag .ereignisseNachStichtag = .besteht ∧ pflicht .mittel .ag .ereignisseNachStichtag = .besteht ∧
    pflicht .kleinst .ag .ereignisseNachStichtag = .besteht ∧ pflicht .klein .gmbh .ereignisseNachStichtag = .nichtGeregelt := by decide
example : pflicht .klein .gmbh .derivate = .nichtGeregelt ∧ pflicht .mittel .gmbh .derivate = .besteht := by decide
example : nahestehendeAngabe .mittel .offen .nein true = .ausgeschlossen ∧ nahestehendeAngabe .gross .nein .offen false = .nichtGeregelt := by decide
example : umsatzAufgliederungErforderlich .gross .nein .offen = .nichtGeregelt ∧ umsatzAufgliederungErforderlich .gross .offen .ja = .nichtGeregelt := by decide
example : (fuenfJahresSummen [1, 2, 3, 4, 5, 6, 7]).1 + 6 = (fuenfJahresSummen [1, 2, 3, 4, 5, 6, 7]).2 + 1 := by decide
example : anzugebendeMitglieder [(1, true, false), (2, true, true), (3, false, true)] = [1, 2] := by decide
example : aufschluesselungUnterbleibt 2 false = .besteht ∧ aufschluesselungUnterbleibt 3 false = .nichtGeregelt := by decide
example : gesamtbezuege ⟨100, 20, 5⟩ = gesamtbezuege ⟨100, 20, 999⟩ := by decide

end AustrianLawLean.UGB.AnhangAngabenAllaussagen
