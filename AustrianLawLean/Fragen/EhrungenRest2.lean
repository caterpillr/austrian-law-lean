import AustrianLawLean.SbgWappen.Landeswappen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fragen: Salzburger Landeswappen

Beispielfragen an das Modul `SbgWappen.Landeswappen`. Die Antworten gelten im Modell
(Fassung am 2. Jänner 2027; für Vorgänge vor dem 1. März 2017 siehe den Kopf des Moduls).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.EhrungenRest2

open AustrianLawLean.SbgWappen.Landeswappen
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Ich habe in Salzburg ein Schild mit dem Landeswappen über meinem Geschäft, ohne je eine Verleihung bekommen zu haben. Ist das erlaubt?
    **Antwort:** Das ist offen. Erweckt das Schild den Eindruck einer öffentlichen Berechtigung oder Auszeichnung, ist es Führung, und die darf nur, wer berechtigt ist (§ 2 Abs 2 und 5). Erweckt es diesen Eindruck nicht und wird das Ansehen des Wappens nicht herabgesetzt, ist die Verwendung gestattet (§ 5). -/
theorem frage_er2_sbg_schild :
    verwendungGestattet ⟨2027, 1, 2⟩ .offen .nein = some .offen ∧
    verwendungGestattet ⟨2027, 1, 2⟩ .nein .nein = some .ja := by
  decide

/-- **Frage:** Ich habe das Recht zur Führung des Salzburger Landeswappens verliehen bekommen. Jetzt bin ich vom Wahlrecht zum Salzburger Landtag ausgeschlossen. Verliere ich das Recht?
    **Antwort:** Ja. Bei einer natürlichen Person erlischt das Recht, wenn sie vom Wahlrecht zum Salzburger Landtag ausgeschlossen ist (§ 4 Abs 1, Fassung ab 1. März 2017). -/
theorem frage_er2_sbg_wahlausschluss :
    erloschen ⟨2027, 1, 2⟩ beispielWahlausschluss = true := by
  decide

/-- **Frage:** Unser Verein mit Sitz in Salzburg verlegt seinen Sitz nach Wien. Geht dadurch das Recht zur Führung des Landeswappens verloren?
    **Antwort:** Nein. Seit dem 1. März 2017 ist die Sitzverlegung kein Grund mehr, der das Recht erlöschen lässt (§ 4 Abs 1). Für Vorgänge bis 28. Februar 2017 gilt der frühere Grund noch. -/
theorem frage_er2_sbg_sitz :
    erloschen ⟨2027, 1, 2⟩ beispielSitzverlegung = false ∧
    erloschen ⟨2017, 2, 28⟩ beispielSitzverlegung = true := by
  decide

end AustrianLawLean.Fragen.EhrungenRest2
