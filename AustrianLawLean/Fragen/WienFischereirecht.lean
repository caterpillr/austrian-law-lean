import AustrianLawLean.WrFischG.Fischereirecht
import AustrianLawLean.WrFischG.Revierbildung
import AustrianLawLean.WrFischG.Bewirtschafter
import AustrianLawLean.WrFischG.Uebergang

/-!
# Fragen: Fischereirecht, Reviere und alte Fischerkarten in Wien

Beispielfragen an die Module `WrFischG.Fischereirecht`, `WrFischG.Revierbildung`, `WrFischG.Bewirtschafter` und
`WrFischG.Uebergang`. Die Antworten gelten im Modell (siehe die Dateiköpfe) nach dem Wiener Fischereigesetz für die genannten Tage;
Verordnungen und Bescheide sind nicht gelesen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WienFischereirecht

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

open AustrianLawLean.WrFischG.Fischereirecht in
/-- **Frage:** Ihr Grundstück in Wien grenzt an ein Gewässer. Haben Sie deshalb schon ein Fischereirecht darin? **Antwort:** Nein.
In Wien ist das Eigentum am Ufer kein Rechtstitel dafür. -/
theorem frage_ufer : rechtstitel .uferEigentum = false := by decide +kernel

open AustrianLawLean.WrFischG.Fischereirecht in
/-- **Frage:** Sie wollen in Wien in einem Gewässer fischen, dessen Bett öffentliches Gut ohne eingetragenen Eigentümer ist.
Gehört das Fischereirecht darin der Stadt Wien? **Antwort:** Ja, in Wien gehört es der Stadt, außer jemand hat ein altes Recht
oder das Gewässer ist neu entstanden (etwa durch einen Durchstich oder als neu angelegter Teich). Dann kann es jemand anderem
gehören (§§ 4 und 7). -/
theorem frage_stadt : berechtigter ⟨2026, 6, 1⟩ (.oeffentlichErsichtlich false) false = some .stadtWien := by decide +kernel

open AustrianLawLean.WrFischG.Fischereirecht in
/-- **Frage:** Sie behaupten in Wien ein altes Fischereirecht in einem fremden Gewässer, das nie beim Magistrat angemeldet wurde.
Besteht es noch? **Antwort:** Nein, nach dem heutigen Wiener Fischereigesetz nicht. Wer bis 31. Dezember 1948 nicht angemeldet
hat, dessen Recht steht ohne Entschädigung dem Eigentümer des Bettes oder der Stadt Wien zu. -/
theorem frage_altes_recht : altesRecht none ja = .bettOderStadt := by decide +kernel

open AustrianLawLean.WrFischG.Fischereirecht in
/-- **Frage:** Dürfen Sie in Wien aus einem Fischwasser ohne Erlaubnis Muscheln mitnehmen (keine Untersuchung, keine Pflegearbeit,
keine Teichwirtschaft)? **Antwort:** Nein. In Wien darf das nur der Fischereiausübungsberechtigte oder wer seine Erlaubnis hat. -/
theorem frage_muscheln : darfEntnehmen ⟨2026, 6, 1⟩ false false .keiner = some .verboten := by decide +kernel

open AustrianLawLean.WrFischG.Revierbildung in
/-- **Frage:** Kommt Ihr künstlich angelegter Gartenteich in Wien in ein Fischereirevier? **Antwort:** Nein. In Wien werden
künstliche Wasseransammlungen nicht einbezogen. -/
theorem frage_gartenteich : einbeziehung ⟨2026, 6, 1⟩ .kuenstlicheAnsammlung nein = some .nicht := by decide +kernel

open AustrianLawLean.WrFischG.Revierbildung in
/-- **Frage:** Kann der Magistrat in Wien Ihr Eigenrevier auf 12 Jahre widerrufen? **Antwort:** Nein. In Wien geht der Widerruf
höchstens auf zehn Jahre, auch bei einem Verstoß und nach Androhung. -/
theorem frage_widerruf_wien_revier : befugt ⟨2026, 6, 1⟩ .eigenrevier (.widerruf 144) ja true nein = some nein := by decide +kernel

open AustrianLawLean.WrFischG.Bewirtschafter in
/-- **Frage:** Sie bekommen in Wien den Zuschlag für ein Pachtrevier und werden am 7. April 2026 aufgefordert, die
Pachtbedingungen zu unterschreiben. Sie geben sie bis 5. Mai weder ab noch zur Post. Legt der Magistrat die Bedingungen selbst
fest? **Antwort:** Ja. In Wien legt der Magistrat ab dem 6. Mai 2026 Bedingungen, Pachtzins und Fälligkeit fest. -/
theorem frage_pachtbedingungen :
    magistratLegtFest AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2026, 4, 7⟩ none ⟨2026, 5, 6⟩ = some ja ∧
    magistratLegtFest AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2026, 4, 7⟩ none ⟨2026, 5, 5⟩ = some nein := by decide +kernel

open AustrianLawLean.WrFischG.Uebergang in
/-- **Frage:** Sie hatten 2019 eine Wiener Fischerkarte. Können Sie sich 2027 noch auf die Übergangsregel des § 28a Abs 3 berufen,
damit diese Karte den Eignungsnachweis ersetzt? **Antwort:** Nein. In Wien ist die Regel seit 14. Dezember 2024 außer Kraft.
Eine Prüfung verlangt § 28a Abs 2 bei der erstmaligen Bewerbung. -/
theorem frage_alte_karte : karteErsetztNachweis ⟨2027, 3, 1⟩ ⟨2019, 3, 1⟩ = some nein := by decide +kernel

open AustrianLawLean.WrFischG.Uebergang in
/-- **Frage:** Die Wiener Polizei bemerkt im Dienst, dass Sie gegen § 28 Abs 2 Wiener Fischereigesetz (Fischerkarte) verstoßen.
Muss sie das anzeigen? **Antwort:** Ja. In Wien muss die Polizei Übertretungen anzeigen, die sie im Dienst bemerkt. -/
theorem frage_polizei : polizeiMussAnzeigen ⟨2026, 6, 1⟩ true .p28abs2 = some true := by decide +kernel

end AustrianLawLean.Fragen.WienFischereirecht
