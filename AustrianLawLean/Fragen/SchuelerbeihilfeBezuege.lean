import AustrianLawLean.SchBG.Anspruch

/-!
# Fragen zur Schülerbeihilfe: steuerfreie Bezüge (§ 3 Abs 6 Satz 2 SchBG)

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchuelerbeihilfeBezuege

open AustrianLawLean.SchBG.Anspruch

/-- **Frage:** Ich habe Arbeitslosengeld bezogen und gehe jetzt wieder zur Schule. Wird das Arbeitslosengeld bei der Schulbeihilfe ignoriert, wenn ich ab der Zuerkennung ein Jahr lang kein Einkommen habe, auch ohne dass ich dafür einen Beruf aufgegeben habe?
    **Antwort:** Offen. Der Wortlaut des § 3 Abs 6 Satz 2 SchBG verlangt keine Berufsaufgabe (Antrag ab 1. September 2013; Annahmen: ein steuerfreier Bezug nach § 5 Z 1, mindestens ein Jahr ab der Zuerkennung ohne Einkommen). BVwG 29. 6. 2026, W128 2344811-2, liest § 3 Abs 6 aber nach den Materialien so, dass Einkommen nur bei Aufgabe der Berufstätigkeit aus schulischen Gründen außer Betracht bleibt; der Fall betraf Erwerbseinkommen. -/
theorem frage_arbeitslosengeld_ohne_aufgabe :
    steuerfreieZaehlen ⟨2026, 9, 7⟩ .schueler .ja .nein = some .offen := by decide

/-- **Frage:** Meine Mutter bekommt Arbeitslosengeld und danach ein Jahr lang nichts. Fällt ihr Arbeitslosengeld bei meiner Schulbeihilfe weg?
    **Antwort:** Offen. § 3 Abs 6 Satz 2 SchBG nennt keine Person; Satz 1 handelt nur von Schüler und Ehegatten oder eingetragenem Partner. Ob eine Schätzung nach § 3 Abs 4 zu einem anderen Einkommen führt, ist damit nicht gesagt. -/
theorem frage_arbeitslosengeld_mutter :
    steuerfreieZaehlen ⟨2026, 9, 7⟩ .elternteil .ja .ja = some .offen := by decide

end AustrianLawLean.Fragen.SchuelerbeihilfeBezuege
