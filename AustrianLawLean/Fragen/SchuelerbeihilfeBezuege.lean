import AustrianLawLean.SchBG.Anspruch

/-!
# Fragen zur Schülerbeihilfe: steuerfreie Bezüge (§ 3 Abs 6 Satz 2 SchBG)

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchuelerbeihilfeBezuege

open AustrianLawLean.SchBG.Anspruch

/-- **Frage:** Ich habe Arbeitslosengeld bezogen und gehe jetzt wieder zur Schule. Wird das Arbeitslosengeld bei der Schulbeihilfe ignoriert, wenn ich ab der Zuerkennung ein Jahr lang kein Einkommen habe, auch ohne dass ich dafür einen Beruf aufgegeben habe?
    **Antwort:** Ja, nach dem Wortlaut (§ 3 Abs 6 Satz 2 SchBG, Antrag ab 1. September 2013; Annahmen: ein steuerfreier Bezug nach § 5 Z 1, mindestens ein Jahr ab der Zuerkennung ohne Einkommen). Die Erläuterungen zur Novelle 1994 nennen den Bezug im Zusammenhang mit der Aufgabe der Berufstätigkeit, sagen aber nicht, dass ohne sie nichts wegfällt; Rechtsprechung dazu wurde nicht gefunden. -/
theorem frage_arbeitslosengeld_ohne_aufgabe :
    steuerfreieZaehlen ⟨2026, 9, 7⟩ .schueler .ja = some .nein := by decide

/-- **Frage:** Meine Mutter bekommt Arbeitslosengeld und danach ein Jahr lang nichts. Fällt ihr Arbeitslosengeld bei meiner Schulbeihilfe weg?
    **Antwort:** Offen. § 3 Abs 6 Satz 2 SchBG nennt keine Person; Satz 1 handelt nur von Schüler und Ehegatten oder eingetragenem Partner. Ob eine Schätzung nach § 3 Abs 4 zu einem anderen Einkommen führt, ist damit nicht gesagt. -/
theorem frage_arbeitslosengeld_mutter :
    steuerfreieZaehlen ⟨2026, 9, 7⟩ .elternteil .ja = some .offen := by decide

end AustrianLawLean.Fragen.SchuelerbeihilfeBezuege
