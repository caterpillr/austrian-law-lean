import AustrianLawLean.BierStG.SteuerAllaussagen

/-!
# Fragen: Biersteuer für kleine Brauereien (Staffel und Erstattung, § 3 BierStG 2022)

Beispielfragen zu `BierStG.SteuerAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Biersteuer

open AustrianLawLean.BierStG.Steuer AustrianLawLean.BierStG.SteuerAllaussagen

/-- **Frage:** Meine kleine unabhängige Brauerei braut 1 249 999 l (12 499,99 hl) im Jahr. Wenn ich auf 12 500 hl wachse, rutsche ich in die
    nächste Staffelstufe (70 statt 60 vH des Steuersatzes). Zahle ich dann insgesamt mehr oder weniger Steuer als mit 12 499,99 hl?
    **Antwort:** Mehr. Der Satz steigt an der Grenze von 60 auf 70 vH, die Steuer insgesamt also auch (bei 12 Grad Plato und der ganzen Erzeugung zur Staffel:
    rund 179 999,86 Euro bei 1 249 999 l gegen 210 000 Euro bei 1 250 000 l). Allgemein (`gesamtsteuer_streng_monoton`, Annahme: ganze Erzeugung zur Staffel, kein Lizenzbier): Wer mehr erzeugt, zahlt bei gleichem Grad nie weniger. -/
theorem frage_wachsen_zahlt_mehr :
    staffelProzent 1249999 = 60 ∧ staffelProzent 1250000 = 70 ∧
    gesamtsteuerHc 1249999 12 < gesamtsteuerHc 1250000 12 := by decide

/-- **Frage:** Bekomme ich als Brauerei mit 51 000 hl Gesamtjahreserzeugung etwas von der Biersteuer erstattet?
    **Antwort:** Nein. Die Ermäßigung nach § 3 Abs 3 gibt es nur für kleine unabhängige Brauereien mit höchstens 50 000 hl; bei 51 000 hl (5 100 000 l) ist die
    Erstattung null, gleich wie viel Bier und welcher Grad Plato (`grosse_brauerei_keine_erstattung`; hier am Beispiel 10 000 l und 12 Grad gezeigt). -/
theorem frage_ueber_50000_hl :
    erstattungHc (brauereiMit 5100000) true false 10000 12 = 0 ∧
    erstattungHc (brauereiMit 5000000) true false 10000 12 = 2400000 := by decide

/-- **Frage:** Bekomme ich als Brauerei mit 12 499,99 hl mehr Steuer erstattet als eine mit 12 500 hl (beide mit der ganzen Erzeugung zur Staffel)?
    **Antwort:** Ja. Mit 60 vH ist die Erstattung 40 vH der vollen Steuer, mit 70 vH nur 30 vH; die Erstattung ist also nicht in der Erzeugung gewachsen (die
    verbleibende Steuer dagegen schon). Gezeigt bei 12 Grad Plato; Annahme: Bier unter Steueraussetzung gebraut, kein Lizenzbier. -/
theorem frage_erstattung_faellt :
    erstattungHc (brauereiMit 1250000) true false 1250000 12 < erstattungHc (brauereiMit 1249999) true false 1249999 12 := by
  decide

/-- **Frage:** Meine Brauerei braut daneben Lizenzbier, genau die Hälfte meiner Erzeugung, versteuert zum Regelsatz. Bin ich noch eine
    kleine unabhängige Brauerei?
    **Antwort:** Nein. § 3 Abs 5 Satz 2 verlangt, dass die Lizenzherstellung „weniger als die Hälfte“ der Gesamtjahreserzeugung beträgt; bei genau der Hälfte entfällt
    die Ermäßigung (bei einem Liter weniger als die Hälfte bleibt sie, wenn zum Regelsatz versteuert). -/
theorem frage_lizenz_haelfte :
    kleineUnabhaengigeBrauerei { brauereiMit 1000000 with lizenzLiter := 500000, lizenzZumRegelsatzVersteuert := true } = false ∧
    kleineUnabhaengigeBrauerei { brauereiMit 1000000 with lizenzLiter := 499999, lizenzZumRegelsatzVersteuert := true } = true := by decide

end AustrianLawLean.Fragen.Biersteuer
