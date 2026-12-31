import AustrianLawLean.SbgFLG.Agrargemeinschaft

/-!
# Fragen: Agrargemeinschaften in Salzburg (Salzburger Flurverfassungs-Landesgesetz 1973, §§ 37 bis 40)

Beispielfragen an das Modul `SbgFLG.Agrargemeinschaft`. Die Antworten gelten im Modell, für die Fassung in Kraft seit
1. November 2026 und für Tage ab dem 1. November 2026 (siehe Dateikopf des Moduls). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FlurverfassungSalzburg

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.SbgFLG.Agrargemeinschaft in
/-- **Frage:** Ich habe in Salzburg seit dem 15. Jänner 2006 einen Anteil an einer Agrargemeinschaft genutzt, ohne dass
    jemand widersprochen hat, gutgläubig, und der Anteil steht im Grundbuch. Bekomme ich ihn am 15. Jänner 2027 anerkannt?
    **Antwort:** Ja, wenn keine Verfügung den Anteil konkret bezeichnet und kein Grund nach § 38 Abs 5 lit b oder c
    vorliegt: dass der Erwerb nicht aus wirtschaftlichen, sondern aus anderen Gründen angestrebt wird, oder dass er keinem
    land- oder forstwirtschaftlichen Betrieb nützt oder dem Zweck der Gemeinschaft widerspricht. Liegt einer dieser Gründe vor,
    wird der Anteil nicht anerkannt; das Gesetz sieht dann die Absonderung zu einem angemessenen Preis vor. Die Prüfung setzt die Voraussetzungen als gegeben voraus (Eingaben im Modell). -/
theorem frage_anerkennung_ja : anerkennung ⟨2006, 1, 15⟩ ⟨2027, 1, 15⟩ .ja .ja .ja .nein true = .ja := by decide

open AustrianLawLean.SbgFLG.Agrargemeinschaft in
/-- **Frage:** Ich möchte in Salzburg von meiner Liegenschaft, mit der eine Mitgliedschaft an einer Agrargemeinschaft verbunden ist,
    10 000 m² abtrennen. Auf der abgetrennten Fläche liegt kein
    Anteilsrecht an der Agrargemeinschaft, und dort steht kein Haus, das für die Mitgliedschaft wichtig ist. Brauche ich
    eine Genehmigung der Agrarbehörde?
    **Antwort:** Nein, eine Genehmigung ist dann nicht nötig (§ 38 Abs 8 dritter Satz). Bei 10 001 m² ist sie nötig. -/
theorem frage_teilung_nein : teilungGenehmigungsfrei ⟨2027, 3, 1⟩ 10000 false .nein = .ja := by decide

open AustrianLawLean.SbgFLG.Agrargemeinschaft in
/-- **Frage:** Ich will in Salzburg ein Grundstück einer Agrargemeinschaft mit 10 001 m² verkaufen. Der Wirtschaftsbetrieb der
    Gemeinschaft und die berechtigten Liegenschaften werden dadurch nicht gefährdet. Brauche ich eine Genehmigung?
    **Antwort:** Ja, ab mehr als 10 000 m² braucht es die Genehmigung der Agrarbehörde (§ 39). Sie wird nicht versagt, wenn der
    Betrieb nicht gefährdet ist und keine Interessen der Landeskultur dagegensprechen. -/
theorem frage_veraeusserung_ja :
    veraeusserung ⟨2027, 3, 1⟩ 10001 .nein .nein = .genehmigungNoetig .ja := by decide

open AustrianLawLean.SbgFLG.Agrargemeinschaft in
/-- **Frage:** In Salzburg wurde mir am 5. Jänner 2027 ein Beschluss des Ausschusses (nicht der Vollversammlung) meiner
    Agrargemeinschaft bekannt, gegen den ich mich wehren will. Kann ich am 19. Jänner 2027 noch Beschwerde erheben?
    **Antwort:** Ja, zwei Wochen nach dem Bekanntwerden endet die Frist am 19. Jänner 2027 (§ 40 Abs 6). Am 20. Jänner ist es zu
    spät; bei Postaufgabe zählt der Tag der Aufgabe. Das gilt, wenn die Verwaltungssatzungen nicht zuerst die Anrufung der
    Vollversammlung vorsehen. Bei einem Beschluss der Vollversammlung gilt: Wer ordnungsgemäß geladen war, hat zwei Wochen ab
    Beschlussfassung und darf nur Beschwerde erheben, wenn er anwesend oder vertreten war und dagegen gestimmt hat. Sonst beträgt
    die Frist drei Monate. -/
theorem frage_beschwerde_zwei_wochen :
    beschwerdeRechtzeitig .sonst ⟨2027, 1, 5⟩ ⟨2027, 1, 19⟩ = .ja ∧
    beschwerdeRechtzeitig .sonst ⟨2027, 1, 5⟩ ⟨2027, 1, 20⟩ = .nein := by decide

end AustrianLawLean.Fragen.FlurverfassungSalzburg
