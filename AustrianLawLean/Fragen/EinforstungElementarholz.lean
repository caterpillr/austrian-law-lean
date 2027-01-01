import AustrianLawLean.StmkEinfG.Elementarholz
import AustrianLawLean.StmkEinfG.Verfahren
import AustrianLawLean.StmkEinfG.Bezuege
import AustrianLawLean.TirWWSG.Bestand

/-!
# Fragen: Holzbezugsrechte nach Schäden, Fristen und Verfahren in der Steiermark und in Tirol

Beispielfragen zu den Modulen `StmkEinfG/Elementarholz.lean`, `StmkEinfG/Verfahren.lean`, `StmkEinfG/Bezuege.lean` und
`TirWWSG/Bestand.lean`. Die Antworten gelten nur für die modellierten Sätze (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.EinforstungElementarholz

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ihr Wirtschaftsgebäude mit Holzbezugsrecht in der Steiermark ist am 3. Juni 2026 abgebrannt. Sie haben es wieder aufgebaut und
erst danach der Agrarbehörde und dem Verpflichteten gemeldet. Bekommen Sie dafür noch Elementarholz?
    **Antwort:** Nein. War das Gebäude vor der ordnungsgemäßen Anzeige an die Agrarbehörde und den Verpflichteten wiederhergestellt, erlischt Ihr Anspruch für diesen Fall (§ 46 Abs 1
    lit a Steiermärkisches Einforstungs-Landesgesetz 1983). Ob anderes Holz in Frage kommt, hängt von Ihrer Regulierungsurkunde ab. -/
theorem frage_stmk_erst_gebaut :
    AustrianLawLean.StmkEinfG.Elementarholz.erloschen46 .heimgut ⟨2026, 6, 3⟩ ⟨2026, 6, 3⟩ (some ⟨2026, 8, 3⟩) (some ⟨2026, 8, 3⟩) (some ⟨2026, 7, 1⟩)
      ⟨2026, 9, 1⟩ = some .ja := by decide +kernel

/-- **Frage:** Ihr Hof in der Steiermark ist am 3. Juni 2026 abgebrannt, Sie haben ihn noch nicht wieder aufgebaut und melden erst am 2. Juli
2026 der Agrarbehörde und dem Verpflichteten. Ist Ihr Holzanspruch damit verloren?
    **Antwort:** Offen. Die Vierwochenfrist war am 1. Juli 2026 abgelaufen. Erlöschen lässt § 46 Abs 1 den Anspruch aber nur beim Wiederaufbau
    vor der Anzeige oder wenn Sie ihn bis Ende 2027 nicht erheben; was die versäumten vier Wochen allein bewirken, sagt das Gesetz nicht (§§ 45
    Abs 1 und 46 Abs 1 Steiermärkisches Einforstungs-Landesgesetz 1983). Melden Sie sofort beiden, der Agrarbehörde und dem Verpflichteten, geben Sie die geschätzte Holzmenge an und bauen Sie nicht vor der Meldung wieder auf. -/
theorem frage_stmk_vier_wochen :
    AustrianLawLean.StmkEinfG.Elementarholz.meldungRechtzeitig .heimgut ⟨2026, 6, 3⟩ ⟨2026, 6, 3⟩ (some ⟨2026, 7, 2⟩) (some ⟨2026, 7, 2⟩) = some .nein ∧
    AustrianLawLean.StmkEinfG.Elementarholz.erloschen46 .heimgut ⟨2026, 6, 3⟩ ⟨2026, 6, 3⟩ (some ⟨2026, 7, 2⟩) (some ⟨2026, 7, 2⟩) none ⟨2026, 7, 2⟩
      = some .nein := by
  decide +kernel

/-- **Frage:** Ihre abgelegene Hütte mit Holzbezugsrecht in der Steiermark wurde bei einem Sturm beschädigt, Sie haben erst am 1. September 2026 davon
erfahren. Reicht es, wenn Sie bis Ende September der Agrarbehörde und dem
Verpflichteten melden?
    **Antwort:** Nein. Bei anderen Bauten als denen des Heimgutes laufen die vier Wochen ab Ihrer Kenntnis; melden Sie beiden spätestens am
    29. September 2026, der 30. ist schon zu spät (§ 45 Abs 1 Steiermärkisches Einforstungs-Landesgesetz 1983). -/
theorem frage_stmk_huette :
    AustrianLawLean.StmkEinfG.Elementarholz.meldungRechtzeitig .andere ⟨2026, 6, 3⟩ ⟨2026, 9, 1⟩ (some ⟨2026, 9, 29⟩) (some ⟨2026, 9, 29⟩) = some .ja ∧
    AustrianLawLean.StmkEinfG.Elementarholz.meldungRechtzeitig .andere ⟨2026, 6, 3⟩ ⟨2026, 9, 1⟩ (some ⟨2026, 9, 30⟩) (some ⟨2026, 9, 30⟩) = some .nein := by
  decide +kernel

/-- **Frage:** Sie haben in der Steiermark Ihr Holzrecht jahrzehntelang nicht genutzt. Ist es deshalb verjährt?
    **Antwort:** Nein. Nutzungsrechte verjähren durch Nichtausübung nicht (§ 2 Abs 1 Steiermärkisches Einforstungs-Landesgesetz 1983). -/
theorem frage_einforstungelementarholz_stmk_verjaehrung :
    AustrianLawLean.StmkEinfG.Verfahren.verjaehrtDurchNichtausuebung ⟨2026, 12, 31⟩ 40 = some .nein := by decide

/-- **Frage:** Sie wollen in der Steiermark auf Ihr Weiderecht verzichten und haben das mit dem Waldeigentümer vereinbart. Reicht das?
    **Antwort:** Nein. Auch ein Verzicht braucht die Bewilligung der Agrarbehörde; das hat der Verwaltungsgerichtshof so entschieden (§ 5 Abs 1
    Steiermärkisches Einforstungs-Landesgesetz 1983). -/
theorem frage_stmk_verzicht :
    AustrianLawLean.StmkEinfG.Bezuege.vereinbarungWirksam ⟨2026, 12, 31⟩ .verzicht .offen .nein = some .nein := by decide

/-- **Frage:** Die Behörde in der Steiermark will Wald und Weide trennen; dafür sollen 25 Hektar zusammenhängend gerodet werden. Braucht es
eine Umweltverträglichkeitsprüfung?
    **Antwort:** Ja, wenn die Rodung der Schaffung reiner Weide in einem Neuregulierungs- oder Regulierungsverfahren oder bei der Ablösung von
    Weiderechten dient und dafür 2001 noch kein Rodungsbescheid vorlag (§§ 24a Abs 2 und 6 und 68 Abs 3 Steiermärkisches Einforstungs-Landesgesetz 1983). -/
theorem frage_stmk_uvp :
    AustrianLawLean.StmkEinfG.Verfahren.uvpErforderlich ⟨2026, 12, 31⟩ false .ja .ja .nein 250000 = some .ja := by decide

/-- **Frage:** Sie teilen Ihren Hof in Tirol und geben eine Fläche von 1 500 m² ab. Alle Nutzungsrechte samt Ansprüchen auf Renten, Zinse und Entschädigungen bleiben laut Teilungsurkunde beim Hof.
Braucht das die Genehmigung der Agrarbehörde?
    **Antwort:** Nein. Bei höchstens 2 000 m² und dieser Bestimmung in der Teilungsurkunde ist keine Genehmigung nötig (§ 3 Abs 3 Tiroler
    Wald- und Weideservitutengesetz). -/
theorem frage_tir_teilung :
    AustrianLawLean.TirWWSG.Bestand.teilungGenehmigungNoetig ⟨2026, 12, 31⟩ 1500 .ja = some .nein := by decide

/-- **Frage:** Sie haben in Tirol Ihr Weiderecht seit Jahren nicht genutzt. Verliert man das so?
    **Antwort:** Nein. Eine Verjährung durch Nichtausübung gibt es nicht; das Recht bleibt bestehen (§ 2 Abs 2 Tiroler Wald- und
    Weideservitutengesetz). -/
theorem frage_tir_verjaehrung :
    AustrianLawLean.TirWWSG.Bestand.verjaehrtDurchNichtausuebungTir ⟨2026, 12, 31⟩ 15 = some .nein := by decide

end AustrianLawLean.Fragen.EinforstungElementarholz
