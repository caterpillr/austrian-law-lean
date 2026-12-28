import AustrianLawLean.SchBG.Heimgruende

/-!
# Fragen: Schülerbeihilfe – welche Schule, welche Schüler, welcher Wohnort

Beispielfragen an `SchBG/Schulbegriff.lean` und `SchBG/Heimgruende.lean`. Die Antworten gelten im Modell (siehe die
Dateiköpfe). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schulbegriff

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SchBG.Schulbegriff
open AustrianLawLean.SchBG.Heimgruende

/-- **Frage:** Unsere Tochter besucht eine öffentliche Schule, die in einem einzigen Unterrichtsjahr acht Monate mit
    25 Wochenstunden in den Pflichtgegenständen dauert. Ist das eine Schule, für deren Besuch es Schülerbeihilfe gibt?
    **Antwort:** Nein. Ein Jahr braucht mindestens acht Monate mit mindestens 30 Wochenstunden (§ 1b Abs 1 SchBG), sonst
    gilt die Schule nicht als mittlere oder höhere Schule. Annahme: eine Schulart nach dem Schulorganisationsgesetz. -/
theorem frage_stundenmass :
    giltAlsSchule ⟨2026, 9, 1⟩ ⟨.gesetzlicheSchulart, .oeffentlich, .einJahr 8 25⟩ = some .nein := by decide

/-- **Frage:** Unsere Privatschule hat erstmals um das Öffentlichkeitsrecht angesucht. Gilt sie schon als Schule im Sinn
    des Schülerbeihilfengesetzes?
    **Antwort:** Ja, sie wird dann so behandelt, als hätte sie das Recht schon (§ 1b Abs 2 Z 1 SchBG). Annahme: eine
    Schulart nach dem Schulorganisationsgesetz mit zwei vollen Jahren zu je 600 Stunden. -/
theorem frage_privatschule :
    giltAlsSchule ⟨2026, 9, 1⟩ ⟨.gesetzlicheSchulart, .privat true false false false, .mehrJahre [600, 600] []⟩ =
      some .ja := by decide

/-- **Frage:** Ich wurde nur wegen meiner Deutschkenntnisse als außerordentliche Schülerin aufgenommen. Zähle ich für die
    Schülerbeihilfe wie eine ordentliche Schülerin?
    **Antwort:** Ja (§ 1b Abs 4 SchBG). Kommt ein anderer Aufnahmegrund dazu, nicht (Lesart zu „nur wegen“). -/
theorem frage_deutsch :
    wieOrdentlich (.ausserordentlich .unterrichtssprache []) = true ∧
    wieOrdentlich (.ausserordentlich .unterrichtssprache [.anderer]) = false := by decide

/-- **Frage:** Ich studiere an einer in Semester gegliederten Sonderform und bin im ersten Semester. Muss ich für die
    Schulbeihilfe erst die 10. Schulstufe erreichen?
    **Antwort:** Nein. § 9 Abs 1 SchBG nennt die Semester-Sonderformen neben der „10. Schulstufe“ eigens (Lesart: die
    Grenze gilt für sie nicht). Die übrigen Voraussetzungen (Bedürftigkeit, Alter, Staatsbürgerschaft) bleiben. -/
theorem frage_semester :
    schuleFuerSchulbeihilfeMitSemester .mittlereOderHoehere 9 true = true := by decide

/-- **Frage:** Mein Sohn muss im Schülerheim seiner landwirtschaftlichen Fachschule in einem anderen Ort wohnen, weil
    die Schule das gesetzlich vorschreibt. Der Weg nach Hause wäre zumutbar. Ist der Schulbesuch trotzdem „auswärtig“?
    **Antwort:** Ja. Wer wegen einer land- oder forstwirtschaftlichen Schule im Heim wohnen muss, braucht keinen
    unzumutbaren Weg (§ 11 Abs 1 Z 4 SchBG). Annahme: eine gesetzliche Wohnpflicht besteht. -/
theorem frage_heimpflicht : auswaerts ⟨2026, 9, 1⟩ fachschueler = some .ja := by decide

/-- **Frage:** Ich bin Vollwaise, niemand ist mir unterhaltspflichtig, und die Schule liegt dort, wo ich gewöhnlich wohne.
    Ist der Schulbesuch auswärtig?
    **Antwort:** Nein. An die Stelle des Wohnortes der Eltern tritt Ihr eigener gewöhnlicher Wohnort (§ 11 Abs 1 letzter
    Satz SchBG). -/
theorem frage_vollwaise :
    auswaerts ⟨2026, 9, 1⟩ ⟨.vollwaiseOhne 5, 5, .ja, false, false, false⟩ = some .nein := by decide

/-- **Frage:** Ich wohne im Schülerheim der Forstfachschule, mein Schulweg wäre zumutbar, und eine Wohnpflicht gibt es
    nicht. Ist mein Schulbesuch für die Heimbeihilfe „auswärtig“?
    **Antwort:** Offen. § 11 Abs 1 Z 3 SchBG stellt auf § 123 des Forstgesetzes 1975 ab, der seit 2002 nicht mehr gilt;
    ob die Unterbringung im heutigen Schülerheim genügt, sagt kein Gesetzestext. -/
theorem frage_forstheim :
    auswaerts ⟨2026, 9, 1⟩ ⟨.eltern 1, 2, .nein, true, true, false⟩ = some .offen := by decide

end AustrianLawLean.Fragen.Schulbegriff
