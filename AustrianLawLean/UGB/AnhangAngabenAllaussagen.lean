import AustrianLawLean.UGB.AnhangAngaben

/-!
# Anhang (§§ 236 bis 242 UGB): Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `UGB.AnhangAngaben` für **alle** Größenklassen, Rechtsformen, Angaben, Wertungen und Listen, wo das
Ausgangsmodul einzelne Werte prüft. Es ändert keine Definition und fügt dem Gesetzestext nichts hinzu; Wortlaut, Fassung (geltende Fassung
vom 16. Dezember 2026) und Dokumentnummern (`NOR40167663`, `NOR40167664`, `NOR40258760`, `NOR40167666`, `NOR40167667`, `NOR40167668`, `NOR40216777`) stehen im Kopf von `UGB.AnhangAngaben`.

Alle Sätze gelten für das **Modell** (Größenklasse und Wertungen liefert der Aufrufer), nicht unmittelbar für den Gesetzestext. Was ein Satz über
das Gesetz sagt, steht in seinem Docstring.

## Befunde

* **Die Pflicht wächst mit der Größenklasse (`pflicht_mono_klasse`):** Für jede Angabe und jede Rechtsform gilt: Besteht die Pflicht bei einer Klasse,
  besteht sie bei jeder größeren (Rang aus `Klasse.rang`). Im Modell ist die Größe also nie ein Grund, eine Angabe zu verlieren.
* **`pflicht` kennt nur zwei Ausgänge (`pflicht_nur_besteht_oder_nicht_geregelt`):** Für alle Eingaben ist das Ergebnis `besteht` oder `nichtGeregelt`, nie
  `ausgeschlossen` oder `offen`; die Gruppen des Gesetzes hängen an Klasse und Rechtsform, nicht an Wertungen. Alle Sätze lassen die Entlastungen des § 242 außer Betracht (etwa für Kleinstkapitalgesellschaften nach Abs 1; `UGB.AnhangAngaben.anhangEntbehrlich`).
* **Feststehend schlägt offen (`nahestehende_nein_entscheidet`, `umsatz_unterschied_nein_entscheidet`):** Steht fest, dass die Geschäfte nicht wesentlich oder nicht marktunüblich sind (§ 238 Abs 1 Z 12), ist das Ergebnis
  `nichtGeregelt` oder `ausgeschlossen` (je nach Eingabe `hundertProzentTochter`), nie `offen`. Unterscheiden sich Tätigkeitsbereiche und Märkte nicht erheblich und steht kein Nachteil fest, ist es für § 240 `nichtGeregelt`.
  Die Ausnahme des § 240 Satz 2 (erheblicher Nachteil) gibt das Modell bei großen Gesellschaften als `ausgeschlossen` aus (`umsatz_nachteil_ausgeschlossen`, ausgewiesen).
* **Zwei Lesarten der „folgenden fünf Jahre“ (`fuenfJahresSummen_unterschied`):** Bei sechs oder mehr Jahresbeträgen unterscheiden sich die beiden Lesarten genau um den Unterschied
  zwischen dem sechsten und dem ersten Jahr (`erste + sechstes = zweite + erstes`); Bewiesen ist nur diese Gleichung (eine gemeinsame Restsumme kürzt sich); dass Beträge ab dem siebten Jahr in keine Lesart eingehen, folgt aus der Definition (`take`) und ist nicht eigens bewiesen. Bei genau fünf Jahresbeträgen ist die erste Lesart der Gesamtbetrag
  (`fuenfJahresSummen_kurz`).
* **Gesamtbezüge (`gesamtbezuege_ohne_verbundene`):** Im Modell (Lesart des Ausgangsmoduls; der Text von Satz 3 lässt offen, ob die Bezüge von verbundenen Unternehmen in die Gesamtbezüge einzurechnen sind) fließen sie nicht in die Gesamtbezüge ein, und die gesonderte Angabe hängt nur an ihnen (`gesondertAnzugeben_nur_verbundene`). Beide Sätze sind Entfaltungen der Definitionen (ausgewiesen, `rfl`).
* **Ausgeschiedene Mitglieder (`anzugebendeMitglieder_ausgeschieden_egal`):** Ob eine Person ausgeschieden ist, ändert nichts daran, wer anzugeben ist.
* **Aufschlüsselung bei weniger als drei Personen (`aufschluesselung_mono`):** Das Modell liefert `besteht` genau dann, wenn weniger als drei Personen betroffen sind und kein Corporate-Governance-Bericht
  aufzustellen ist; sonst sagt § 242 Abs 4 nichts (`nichtGeregelt`, kein Umkehrschluss auf „darf nicht unterbleiben“). Bei weniger Personen bleibt `besteht`.

**Annahmen:** Die Klasse, die Rechtsform und die Wertungen sind Eingaben des Aufrufers (`UGB.AnhangAngaben`). Die Sätze über die Lesarten der fünf Jahre sind Sätze über das Modell, kein Beleg für eine der Lesarten.

## Ausgewiesene Entfaltungen (keine Befunde)

`pflicht_alle_gruppe`, `pflicht_umsatz_gdw_gross`, `pflicht_aktien_gdw` (Aktiengattungen nach § 241 Z 1 genau für mittelgroße und große Aktiengesellschaften), `pflicht_klein_ag_gdw` (§ 237 Abs 2: bei kleinen und Kleinstgesellschaften
Ereignisse nach dem Stichtag genau bei der Aktiengesellschaft), `nahestehende_tochter_ausgeschlossen`, `nahestehende_klein_nicht_geregelt`, `umsatz_nachteil_ausgeschlossen`, `anzugebendeMitglieder_mem`, `aufschluesselung_gdw`,
`gesamtbezuege_ohne_verbundene`, `gesondertAnzugeben_nur_verbundene` (Lesart des Ausgangsmoduls: Bezüge von verbundenen Unternehmen zählen nicht zu den Gesamtbezügen), `giltAlsDerivat_gdw`, `gruppe_nie_kleine_ag`.

## Nicht modelliert

Der Inhalt der Angaben und die Erwähnung der Ausnahmen im Anhang (siehe `UGB.AnhangAngaben`): Dieses Modul fügt dazu nichts hinzu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 236 bis 242 UGB (Allaussagen zum Anhang) | `pflicht_mono_klasse`, `nahestehende_nein_entscheidet`, `umsatz_unterschied_nein_entscheidet`, `fuenfJahresSummen_unterschied`, `anzugebendeMitglieder_ausgeschieden_egal`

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

/-- **Satz (§ 237 Abs 1):** Jede Angabe der Gruppe `alle` besteht für jede Klasse und jede Rechtsform. (ausgewiesen: entfaltet die Definition). -/
theorem pflicht_alle_gruppe (k : Klasse) (r : Rechtsform) (a : Angabe) (h : gruppe a = .alle) :
    pflicht k r a = .besteht := by
  unfold pflicht; rw [h]

/-- **Satz (§ 240):** Die Umsatzaufgliederung besteht dem Grunde nach genau für große Gesellschaften (ohne die weiteren Voraussetzungen und Entlastungen des § 240). (ausgewiesen: entfaltet die Definition). -/
theorem pflicht_umsatz_gdw_gross (k : Klasse) (r : Rechtsform) :
    pflicht k r .umsatzAufgliederung = .besteht ↔ k = .gross := by
  unfold pflicht gruppe
  cases k <;> simp

/-- **Satz (§ 241 Z 1, Beispiel der Gruppe):** Die Angabe über Aktiengattungen besteht genau für mittelgroße und große Gesellschaften in der Rechtsform Aktiengesellschaft. (ausgewiesen: entfaltet die Definition). -/
theorem pflicht_aktien_gdw (k : Klasse) (r : Rechtsform) :
    pflicht k r .aktienGattungen = .besteht ↔ (2 ≤ k.rang ∧ r = .ag) := by
  unfold pflicht gruppe
  cases k <;> cases r <;> simp [nichtKlein, Klasse.rang]

/-- **Satz (§ 237 Abs 2):** Bei kleinen und Kleinstgesellschaften besteht die Pflicht zur Angabe der Ereignisse nach dem Abschlussstichtag genau bei der Rechtsform Aktiengesellschaft. (ausgewiesen: entfaltet die Definition). -/
theorem pflicht_klein_ag_gdw (k : Klasse) (r : Rechtsform) (h : k.rang ≤ 1) :
    pflicht k r .ereignisseNachStichtag = .besteht ↔ r = .ag := by
  unfold pflicht gruppe
  cases k <;> cases r <;> simp_all [nichtKlein, Klasse.rang]

/-- **Satz (hundertprozentige Töchter, mittelgroß und groß):** Für jede Entscheidung über Wesentlichkeit und Marktunüblichkeit ist die Angabe ausgeschlossen. (ausgewiesen: entfaltet die Definition). -/
theorem nahestehende_tochter_ausgeschlossen (k : Klasse) (h : 2 ≤ k.rang) (w m : Wertung) :
    nahestehendeAngabe k w m true = .ausgeschlossen := by
  cases k <;> simp_all [nahestehendeAngabe, nichtKlein, Klasse.rang]

/-- **Satz (kleine Gesellschaften):** Für kleine und Kleinstgesellschaften ist die Angabe nicht geregelt, auch bei hundertprozentigen Töchtern. (ausgewiesen: entfaltet die Definition). -/
theorem nahestehende_klein_nicht_geregelt (k : Klasse) (h : k.rang ≤ 1) (w m : Wertung) (t : Bool) :
    nahestehendeAngabe k w m t = .nichtGeregelt := by
  cases k <;> simp_all [nahestehendeAngabe, nichtKlein, Klasse.rang]

/-- **Satz (Feststehend schlägt offen, § 238 Abs 1 Z 12):** Steht fest, dass die Geschäfte nicht wesentlich oder nicht marktunüblich sind, ist das Ergebnis `nichtGeregelt` oder (bei hundertprozentigen Töchtern) `ausgeschlossen`, nie `offen`, auch wenn die andere Wertung offen ist. -/
theorem nahestehende_nein_entscheidet (k : Klasse) (w m : Wertung) (t : Bool) (h : w = .nein ∨ m = .nein) :
    nahestehendeAngabe k w m t = .nichtGeregelt ∨ nahestehendeAngabe k w m t = .ausgeschlossen := by
  cases k <;> cases t <;> cases w <;> cases m <;>
    simp_all [nahestehendeAngabe, nichtKlein, Klasse.rang, AustrianLawLean.UGB.JahresabschlussGliederung.pflichtNichtKlein, wennDann, Wertung.und]

/-- **Satz (Feststehend schlägt offen, § 240 Satz 1):** Unterscheiden sich die Tätigkeitsbereiche und geographisch bestimmten Märkte nicht erheblich und steht kein erheblicher Nachteil fest, besteht im Modell keine Pflicht zur
    Aufgliederung (`nichtGeregelt`), auch wenn offen ist, ob ein Nachteil droht. -/
theorem umsatz_unterschied_nein_entscheidet (k : Klasse) (n : Wertung) (h : n ≠ .ja) :
    umsatzAufgliederungErforderlich k .nein n = .nichtGeregelt := by
  cases k <;> cases n <;> simp_all [umsatzAufgliederungErforderlich, wennDann, Wertung.und]

/-- **Satz (§ 240 Satz 2):** Steht bei einer großen Gesellschaft ein erheblicher Nachteil fest, ist die Pflicht zur Aufgliederung `ausgeschlossen`, gleich ob sich die Tätigkeitsbereiche und Märkte erheblich unterscheiden; die Ausnahme ist
    im Anhang zu erwähnen (`UGB.AnhangAngaben.ausnahmeErwaehnen`). (ausgewiesen: entfaltet die Definition). -/
theorem umsatz_nachteil_ausgeschlossen (v : Wertung) :
    umsatzAufgliederungErforderlich .gross v .ja = .ausgeschlossen := by
  simp [umsatzAufgliederungErforderlich]

/-- **Satz (Bezüge, ausgewiesen als Entfaltung von `gesamtbezuege`, Lesart):** Die Bezüge von verbundenen Unternehmen ändern die Gesamtbezüge nicht. -/
theorem gesamtbezuege_ohne_verbundene (b : Bezuege) (v : Nat) : gesamtbezuege { b with vonVerbundenen := v } = gesamtbezuege b := rfl

/-- **Satz (gesonderte Angabe, ausgewiesen als Entfaltung von `gesondertAnzugeben`):** Die gesondert anzugebenden Bezüge hängen nur an den Bezügen von verbundenen Unternehmen. -/
theorem gesondertAnzugeben_nur_verbundene (b : Bezuege) (g u : Nat) :
    gesondertAnzugeben { b with gehaelterUndEntgelte := g, umgewandelt := u } = gesondertAnzugeben b := rfl

/-- **Satz (Mitglieder):** Die Nummer einer Person steht in der Angabe genau dann, wenn eine Eintragung dieser Person als im Geschäftsjahr tätig vorliegt. (ausgewiesen: entfaltet die Definition). -/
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

/-- **Satz (fünf Jahre, genau fünf Beträge):** Bei genau fünf Jahresbeträgen ist die erste Lesart die Summe aller (die zweite lässt das erste Jahr weg). -/
theorem fuenfJahresSummen_kurz (a b c d e : Nat) :
    (fuenfJahresSummen [a, b, c, d, e]).1 = a + b + c + d + e ∧ (fuenfJahresSummen [a, b, c, d, e]).2 = b + c + d + e := by
  simp [fuenfJahresSummen, List.foldl]

/-- **Satz (Unterschied der beiden Lesarten):** Ab sechs Jahresbeträgen gilt `erste + sechstes = zweite + erstes`: Die Lesarten unterscheiden sich um den Unterschied
    zwischen sechstem und erstem Jahr. -/
theorem fuenfJahresSummen_unterschied (a b c d e f : Nat) (rest : List Nat) :
    (fuenfJahresSummen (a :: b :: c :: d :: e :: f :: rest)).1 + f = (fuenfJahresSummen (a :: b :: c :: d :: e :: f :: rest)).2 + a := by
  simp [fuenfJahresSummen, List.foldl]
  omega

/-- **Satz (Aufschlüsselung):** Das Modell liefert `besteht` genau dann, wenn weniger als drei Personen betroffen sind und kein Corporate-Governance-Bericht aufzustellen ist. (ausgewiesen: entfaltet die Definition). -/
theorem aufschluesselung_gdw (n : Nat) (cg : Bool) :
    aufschluesselungUnterbleibt n cg = .besteht ↔ (n < 3 ∧ cg = false) := by
  cases cg <;> simp [aufschluesselungUnterbleibt]

/-- **Satz (weniger Personen):** Liefert das Modell bei `n` Personen `besteht`, dann auch bei jeder kleineren Zahl. -/
theorem aufschluesselung_mono (n m : Nat) (cg : Bool) (h : m ≤ n) (hb : aufschluesselungUnterbleibt n cg = .besteht) :
    aufschluesselungUnterbleibt m cg = .besteht := by
  rw [aufschluesselung_gdw] at hb ⊢
  exact ⟨by omega, hb.2⟩

/-- **Satz (Fiktion des Abs 2):** Der Vertrag über Waren gilt kraft Abs 2 genau dann als Derivat, wenn jede Partei zur Abgeltung in bar oder durch ein anderes Finanzinstrument berechtigt ist (`a`) und nicht beides zutrifft:
    Der Vertrag sichert einen erwarteten Bedarf für Erwerb, Veräußerung oder eigenen Gebrauch ab, und diese Zweckwidmung bestand von Anfang an und besteht noch (`b`); und der Vertrag gilt mit der Lieferung als erfüllt (`c`). (ausgewiesen: entfaltet die Definition). -/
theorem giltAlsDerivat_gdw (a b c : Bool) :
    giltAlsDerivatKraftAbs2 a b c = true ↔ (a = true ∧ ¬ (b = true ∧ c = true)) := by
  cases a <;> cases b <;> cases c <;> simp [giltAlsDerivatKraftAbs2]

/-- **Satz (nie erreichter Konstruktor):** `gruppe` liefert nie `Gruppe.kleineAktiengesellschaften`; die Angabe der kleinen Aktiengesellschaften steckt in `pflicht` (Sonderfall der Gruppe `mittelUndGross`). (ausgewiesen: entfaltet die Definition). -/
theorem gruppe_nie_kleine_ag (a : Angabe) : gruppe a ≠ .kleineAktiengesellschaften := by
  cases a <;> simp [gruppe]

/-! ## Beispiele zu den allgemeinen Sätzen -/

example : pflicht .klein .ag .ereignisseNachStichtag = .besteht ∧ pflicht .mittel .ag .ereignisseNachStichtag = .besteht ∧
    pflicht .kleinst .ag .ereignisseNachStichtag = .besteht ∧ pflicht .klein .gmbh .ereignisseNachStichtag = .nichtGeregelt := by decide
example : pflicht .mittel .ag .aktienGattungen = .besteht ∧ pflicht .klein .ag .aktienGattungen = .nichtGeregelt ∧ pflicht .gross .gmbh .umsatzAufgliederung = .besteht ∧ pflicht .mittel .gmbh .umsatzAufgliederung = .nichtGeregelt := by decide
example : nahestehendeAngabe .klein .ja .ja true = .nichtGeregelt := by decide
example : pflicht .klein .gmbh .derivate = .nichtGeregelt ∧ pflicht .mittel .gmbh .derivate = .besteht := by decide
example : nahestehendeAngabe .mittel .offen .nein true = .ausgeschlossen ∧ nahestehendeAngabe .gross .nein .offen false = .nichtGeregelt := by decide
example : umsatzAufgliederungErforderlich .gross .nein .offen = .nichtGeregelt ∧ umsatzAufgliederungErforderlich .gross .offen .ja = .ausgeschlossen := by decide
example : (fuenfJahresSummen [1, 2, 3, 4, 5, 6, 7]).1 + 6 = (fuenfJahresSummen [1, 2, 3, 4, 5, 6, 7]).2 + 1 := by decide
example : anzugebendeMitglieder [(1, true, false), (2, true, true), (3, false, true)] = [1, 2] := by decide
example : aufschluesselungUnterbleibt 2 false = .besteht ∧ aufschluesselungUnterbleibt 3 false = .nichtGeregelt := by decide
example : gesamtbezuege ⟨100, 20, 5⟩ = gesamtbezuege ⟨100, 20, 999⟩ := by decide

end AustrianLawLean.UGB.AnhangAngabenAllaussagen
