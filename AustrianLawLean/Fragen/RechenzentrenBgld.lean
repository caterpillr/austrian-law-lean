import AustrianLawLean.BgldRPG.Rechenzentren

/-!
# Fragen zu Rechenzentren im Burgenland

Beispielfragen an `BgldRPG.Rechenzentren`. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.RechenzentrenBgld

open AustrianLawLean.BgldRPG.Rechenzentren
open Grundlagen.Wertung.Wertung

/-- **Frage:** Ich will im Burgenland 2027 ein kleines Rechenzentrum bauen, das Rechenleistung an andere vermietet. Brauche ich dafür einen
    Standort, den die Landesregierung festgelegt hat?
    **Antwort:** Ja. Ausgenommen sind nur Anlagen unter 10 Megawatt, die unmittelbar zu einem Betrieb mit anderem Hauptzweck gehören und vor
    allem ihm dienen (§ 22j Abs. 1 und 2 Bgld. RPG 2019). -/
theorem frage_standort : standortErforderlich ⟨2027, 1, 1⟩ ja 2000 nein nein = ja := by decide

/-- **Frage:** Unser Betrieb im Burgenland will 2027 einen eigenen kleinen Serverraum für die eigenen Aufgaben errichten. Brauchen wir dafür einen
    festgelegten Rechenzentrumsstandort?
    **Antwort:** Nein, wenn die Anlage unter 10 Megawatt hat, unmittelbar beim Betrieb steht, dessen Hauptzweck nicht darin liegt, Rechenzentrumsleistungen
    oder vergleichbare IT-Dienstleistungen anzubieten, und überwiegend ihm dient (§ 22j Abs. 2 Bgld. RPG 2019). -/
theorem frage_serverraum : standortErforderlich ⟨2027, 1, 1⟩ ja 200 ja ja = nein := by decide

/-- **Frage:** Kann ich im Burgenland ein großes Rechenzentrum auf zwei kleinere Anlagen aufteilen, um unter 10 Megawatt zu bleiben?
    **Antwort:** Nein, wenn die Anlagen räumlich und funktionell zusammenhängen: Dann werden ihre Leistungen zusammengerechnet (§ 22j Abs. 3 Bgld. RPG 2019). -/
theorem frage_teilen : gross (bezugsleistung [6000, 6000]) = true := by decide

end AustrianLawLean.Fragen.RechenzentrenBgld
