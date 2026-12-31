import AustrianLawLean.BgldRPG.Rechenzentren

/-!
# Fragen zu Rechenzentren im Burgenland

Beispielfragen an `BgldRPG.Rechenzentren`. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.RechenzentrenBgld

open AustrianLawLean.BgldRPG.Rechenzentren
open Grundlagen.Wertung.Wertung

/-- **Frage:** Sie wollen im Burgenland 2027 ein kleines Rechenzentrum bauen, das Rechenleistung an andere vermietet. Brauchen Sie dafür einen
    Standort, den die Landesregierung festgelegt hat?
    **Antwort:** Ja. Ausgenommen sind nur Anlagen unter 10 Megawatt, die unmittelbar zu einem Betrieb mit anderem Hauptzweck gehören und vor
    allem ihm dienen (§ 22j Abs. 1 und 2 Bgld. RPG 2019). Ein erster Standort ist seit 24. Dezember 2026 in Nickelsdorf festgelegt, für höchstens 500 Megawatt
    insgesamt und mit Auflagen, etwa zu Bebauung und Kühlwasser (Landesgesetzblatt Nr. 99/2026). -/
theorem frage_standort : standortErforderlich ⟨2027, 1, 1⟩ ja 2000 nein nein = ja := by decide

/-- **Frage:** Ihr Betrieb im Burgenland will 2027 einen eigenen kleinen Serverraum für die eigenen Aufgaben errichten. Brauchen Sie dafür einen
    festgelegten Rechenzentrumsstandort?
    **Antwort:** Nein, wenn die Anlage unter 10 Megawatt hat, unmittelbar beim Betrieb steht, dessen Hauptzweck nicht darin liegt, Rechenzentrumsleistungen
    oder vergleichbare IT-Dienstleistungen anzubieten, und überwiegend ihm dient (§ 22j Abs. 2 Bgld. RPG 2019). -/
theorem frage_serverraum : standortErforderlich ⟨2027, 1, 1⟩ ja 200 ja ja = nein := by decide

end AustrianLawLean.Fragen.RechenzentrenBgld
