import AustrianLawLean.SchBG.Anspruch

/-!
# Fragen zur Schülerbeihilfe: steuerfreie Bezüge (§ 3 Abs 6 Satz 2 SchBG)

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchuelerbeihilfeBezuege

open AustrianLawLean.SchBG.Anspruch

/-- **Frage:** Ich habe Arbeitslosengeld bekommen und gehe jetzt wieder in die Schule. Zählt das Arbeitslosengeld bei der
    Schulbeihilfe nicht mit, wenn ich ab der Zuerkennung der Beihilfe mindestens ein Jahr lang kein Einkommen mehr habe,
    obwohl ich dafür keinen Beruf aufgegeben habe?
    **Antwort:** Offen. Im Gesetz steht nicht, dass man einen Beruf aufgegeben haben muss (§ 3 Abs 6 SchBG). Das
    Bundesverwaltungsgericht versteht die Regel nach den Erläuterungen aber so (BVwG 29. 6. 2026, W128 2344811-2; dort ging
    es um Einkommen aus Arbeit). Praktisch: Den Antrag an die Bildungsdirektion richten (an den meisten Schulen zuständig)
    und bis Ende Dezember einbringen, sonst gebührt nur ein Teil; das Arbeitslosengeld samt Bestätigung der auszahlenden
    Stelle angeben und dazuschreiben, dass Sie kein Einkommen mehr haben. Bei Minderjährigen stellen die
    Erziehungsberechtigten den Antrag. Gegen den Bescheid gibt es ein Rechtsmittel; die Frist steht darin. Angenommen: Antrag
    ab 1. September 2013, Arbeitslosengeld ist ein solcher steuerfreier Bezug. -/
theorem frage_arbeitslosengeld_ohne_aufgabe :
    steuerfreieZaehlen ⟨2026, 9, 7⟩ .schueler .ja .nein = some .offen := by decide

/-- **Frage:** Meine Mutter bekommt Arbeitslosengeld und danach ein Jahr lang nichts. Fällt ihr Arbeitslosengeld bei meiner
    Schulbeihilfe weg?
    **Antwort:** Offen. Das Gesetz sagt an dieser Stelle nicht, wessen Geld gemeint ist; der Satz davor handelt nur von Ihnen
    und Ihrem Ehegatten oder eingetragenen Partner (§ 3 Abs 6 SchBG). Praktisch: Den Antrag an die Bildungsdirektion richten
    (an den meisten Schulen zuständig), bis Ende Dezember einbringen, das Arbeitslosengeld angeben und dazuschreiben, dass
    Ihre Mutter danach nichts bekommt. Sinkt das Einkommen dadurch voraussichtlich mindestens ein Jahr lang um mindestens
    10 Prozent, ist es zu schätzen (§ 3 Abs 4); ob das zutrifft, prüft die Behörde. -/
theorem frage_arbeitslosengeld_mutter :
    steuerfreieZaehlen ⟨2026, 9, 7⟩ .elternteil .ja .ja = some .offen := by decide

end AustrianLawLean.Fragen.SchuelerbeihilfeBezuege
