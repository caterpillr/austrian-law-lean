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
/-- **Frage:** Gehört in Wien das Fischereirecht in einem Gewässer, dessen Bett öffentliches Gut ohne eingetragenen Eigentümer ist,
der Stadt Wien? **Antwort:** Ja, außer es besteht ein altes Recht oder das Gewässer ist neu entstanden (etwa Durchstich oder neu angelegter
Teich); dann kann es anderen zustehen (§§ 4 und 7). -/
theorem frage_stadt : berechtigter ⟨2026, 6, 1⟩ (.oeffentlichErsichtlich false) false = some .stadtWien := by decide +kernel

open AustrianLawLean.WrFischG.Fischereirecht in
/-- **Frage:** Sie behaupten in Wien ein altes Fischereirecht in einem fremden Gewässer, das nie beim Magistrat angemeldet wurde.
Besteht es noch? **Antwort:** Nein. Wer bis 31. Dezember 1948 nicht angemeldet hat, dessen Recht steht ohne Entschädigung dem
Eigentümer des Bettes oder der Stadt Wien zu. -/
theorem frage_altes_recht : altesRecht none ja = .bettOderStadt := by decide +kernel

open AustrianLawLean.WrFischG.Fischereirecht in
/-- **Frage:** Dürfen Sie in Wien aus einem Fischwasser ohne Erlaubnis Muscheln mitnehmen (keine Untersuchung, keine Pflegearbeit,
keine Teichwirtschaft)? **Antwort:** Nein. Das darf nur der Fischereiausübungsberechtigte oder wer seine Erlaubnis hat. -/
theorem frage_muscheln : darfEntnehmen ⟨2026, 6, 1⟩ false false .keiner = some .verboten := by decide +kernel

open AustrianLawLean.WrFischG.Revierbildung in
/-- **Frage:** Kommt Ihr künstlich angelegter Gartenteich in Wien in ein Fischereirevier? **Antwort:** Nein. Künstliche Wasseransammlungen werden nicht
einbezogen. -/
theorem frage_gartenteich : einbeziehung ⟨2026, 6, 1⟩ .kuenstlicheAnsammlung nein = some .nicht := by decide +kernel

open AustrianLawLean.WrFischG.Revierbildung in
/-- **Frage:** Kann der Magistrat in Wien ein Eigenrevier auf 12 Jahre widerrufen? **Antwort:** Nein. Der Widerruf geht höchstens
auf zehn Jahre, auch bei einem Verstoß und nach Androhung. -/
theorem frage_widerruf : befugt ⟨2026, 6, 1⟩ .eigenrevier (.widerruf 144) ja true nein = some nein := by decide +kernel

open AustrianLawLean.WrFischG.Bewirtschafter in
/-- **Frage:** Sie bekommen in Wien den Zuschlag für ein Pachtrevier und werden am 7. April 2026 aufgefordert, die Pachtbedingungen
zu unterschreiben. Sie geben sie bis 5. Mai weder ab noch zur Post. Legt der Magistrat die Bedingungen selbst fest? **Antwort:** Ja, ab dem
6. Mai 2026 legt er Bedingungen, Pachtzins und Fälligkeit fest. -/
theorem frage_pachtbedingungen :
    magistratLegtFest AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2026, 4, 7⟩ none ⟨2026, 5, 6⟩ = some ja ∧
    magistratLegtFest AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2026, 4, 7⟩ none ⟨2026, 5, 5⟩ = some nein := by decide +kernel

open AustrianLawLean.WrFischG.Uebergang in
/-- **Frage:** Sie hatten 2019 eine Wiener Fischerkarte. Können Sie sich 2027 noch auf die Übergangsregel des § 28a Abs 3 berufen,
damit diese Karte den Eignungsnachweis ersetzt? **Antwort:** Nein. Die Regel ist seit 14. Dezember 2024 außer Kraft. Ob Sie
überhaupt eine Prüfung brauchen, ist damit nicht beantwortet: § 28a Abs 2 verlangt sie bei der erstmaligen Bewerbung. -/
theorem frage_alte_karte : karteErsetztNachweis ⟨2027, 3, 1⟩ ⟨2019, 3, 1⟩ = some nein := by decide +kernel

open AustrianLawLean.WrFischG.Uebergang in
/-- **Frage:** Muss die Wiener Polizei eine Übertretung des § 28 Abs 2 Wiener Fischereigesetz (Fischerkarte), die sie dienstlich
bemerkt, anzeigen? **Antwort:** Ja. -/
theorem frage_polizei : polizeiMussAnzeigen ⟨2026, 6, 1⟩ true .p28abs2 = some true := by decide +kernel

end AustrianLawLean.Fragen.WienFischereirecht
