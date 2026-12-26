import AustrianLawLean.KlGG.Aufkuendigung
import AustrianLawLean.KlGG.Pachtzins

/-!
# Fragen: Kleingarten, Kündigung vor Gericht und Verlängerung

Beispielfragen an die Module `KlGG.Aufkuendigung`, `KlGG.Kuendigung` und `KlGG.Pachtzins` (Bundes-Kleingartengesetz, Fassung am
25. Dezember 2026). Die Antworten gelten im Modell und unter den genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KleingartenAufkuendigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.KlGG
open AustrianLawLean.KlGG.Aufkuendigung

/-- **Frage:** Ihr Verein in Österreich schickt Ihnen am 1. Dezember 2026 einen eingeschriebenen Brief und kündigt
    darin Ihren Kleingarten zum 31. März 2027. Ist damit wirksam gekündigt? **Antwort:** Nein. In Österreich kann der
    Unterpachtvertrag für einen Kleingarten nur gerichtlich gekündigt werden. Das gilt auch, wenn es einen wichtigen
    Grund gibt. -/
theorem frage_brief :
    unterpachtKuendigungW Kuendigung.beispielKalender false ⟨2026, 12, 1⟩ ⟨2027, 3, 31⟩ true .ja = .nein := by
  decide +kernel

/-- **Frage:** Ein Freund besucht Sie in Ihrem Kleingarten in Österreich und streitet laut mit den Nachbarn. Kann das
    gegen Sie zählen? **Antwort:** Ja, wenn Sie nichts dagegen tun, obwohl Sie könnten. Haben Sie die mögliche Abhilfe
    nicht unterlassen, wird Ihnen sein Verhalten in Österreich nicht zugerechnet. -/
theorem frage_besuch :
    verhaltenZurechenbar .b false true .ja = .ja ∧ verhaltenZurechenbar .b false true .nein = .nein := by
  decide

/-- **Frage:** In Ihrer Vereinbarung über einen Kleingarten in Österreich steht, der Verein dürfe jederzeit ohne Grund
    kündigen. Gilt das? **Antwort:** Nein. Eine Vereinbarung über ein unbeschränktes Kündigungsrecht ist in Österreich
    nichtig. -/
theorem frage_klausel : unterpachtKlauselNichtig true none = .ja := by
  decide

/-- **Frage:** Sie haben in Österreich eine Kleingartenanlage auf bestimmte Zeit gepachtet, und die Zeit läuft ab. Die
    Gärten werden weiter genutzt, der Grundeigentümer widerspricht nicht und klagt nicht binnen 14 Tagen. Ist Ihr
    Vertrag trotzdem zu Ende? **Antwort:** Nein. In Österreich gilt er dann als auf unbestimmte Zeit verlängert. -/
theorem frage_generalpacht_verlaengert : generalpachtVerlaengert true true true .ja .nein = some .ja := by
  decide

/-- **Frage:** Der Grundeigentümer in Österreich kündigt Ihren Kleingarten zum 31. Dezember 2027, um zu bauen. Der Bau
    soll im März 2029 beginnen. Scheitert die Kündigung schon an der Jahresfrist? **Antwort:** Offen. Die Frist von
    einem Jahr läuft in Österreich nach der Rechtsprechung erst ab der Räumung. Wann geräumt wird, steht noch nicht
    fest. -/
theorem frage_jahresfrist :
    Kuendigung.bebauungInnerhalbEinesJahresW none ⟨2027, 12, 31⟩ ⟨2029, 3, 1⟩ = .offen := by
  decide

/-- **Frage:** Sie pachten in Österreich einen Kleingarten von einem Generalpächter. Gelten die heutigen Regeln für die
    Jahresabrechnung auch für seine Abrechnung für 1999? **Antwort:** Nein. Diese Regeln des österreichischen
    Kleingartengesetzes gelten erst für Abrechnungszeiträume, die nach dem 31. Dezember 1999 beginnen. -/
theorem frage_1999 :
    Pachtzins.abrechnungNachPar11a .zivilrecht Pachtzins.beispielKalender 1999 ⟨2000, 6, 30⟩ = none := by
  decide +kernel

end AustrianLawLean.Fragen.KleingartenAufkuendigung
