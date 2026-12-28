import AustrianLawLean.NOeGO.Haushaltsfuehrung

/-!
# Fragen: Gemeinde ohne Voranschlag, Gemeindeschulden und Haftungen in Niederösterreich, der Steiermark und dem Burgenland

Beispielfragen an die Module zur Haushaltsführung in den drei Gemeindeordnungen. Die Antworten gelten im Modell und für die
angegebenen Tage (Stand der Texte: 28. Dezember 2026).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindeHaushaltsfuehrung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ihre niederösterreichische Gemeinde hat im Juli 2027 noch immer keinen Voranschlag beschlossen. Darf der
Bürgermeister Rechnungen aus laufenden Verträgen noch bezahlen?
**Antwort:** Ja, die gesetzlichen und vertraglichen Verpflichtungen darf er erfüllen, solange kein Voranschlag beschlossen ist. Der
niederösterreichische Text nennt dafür keine zeitliche Grenze. -/
theorem frage_noe_juli :
    NOeGO.Haushaltsfuehrung.ermaechtigt false .verpflichtung ⟨2027, 7, 1⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Ihre niederösterreichische Gemeinde will für einen Verein bürgen. Der Verein kann die Rückzahlung nachweisen, und die
Gemeinde hat ein besonderes Interesse daran, will die Bürgschaft aber ohne Ablaufdatum übernehmen. Geht das?
    **Antwort:** Nein, in Niederösterreich müssen Haftungen befristet sein, und der Betrag muss ziffernmäßig bestimmt sein. -/
theorem frage_noe_buergschaft :
    NOeGO.Haushaltsfuehrung.haftungAusgeschlossen
      { NOeGO.Haushaltsfuehrung.musterHaftung with befristet := false } ⟨2027, 1, 1⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Ihre steirische Gemeinde hat im Februar 2027 noch keinen Voranschlag. Darf der Bürgermeister ein neues Vorhaben
beginnen, zu dem die Gemeinde weder verpflichtet ist noch das für notwendige Aufgaben unaufschiebbar ist?
**Antwort:** Nein, in der Steiermark ist er im ersten Viertel ausschließlich zu dem berechtigt, was das Gesetz aufzählt. -/
theorem frage_stmk_neues_vorhaben :
    StmkGO.Haushaltsfuehrung.ermaechtigt 2027 false (.verpflichtetOderUnaufschiebbar .nein .nein) ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ihre steirische Gemeinde möchte ein Darlehen aufnehmen, um laufende Ausgaben zu decken. Darf sie das?
    **Antwort:** Nein, in der Steiermark gibt es Darlehen nur für die im Gesetz genannten Investitionsvorhaben. Ob das auch für
    eine Umschuldung gilt, ist offen. -/
theorem frage_stmk_laufende_ausgaben :
    StmkGO.Haushaltsfuehrung.darlehenAusgeschlossen .anderer .nein ⟨2027, 1, 1⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Der Gemeinderat Ihrer burgenländischen Gemeinde hat für Anfang 2027 ein Voranschlagsprovisorium beschlossen. Kann der
Bürgermeister im Februar daneben noch auf seine eigene gesetzliche Ermächtigung zurückgreifen?
    **Antwort:** Nein, die Ermächtigung nach der Burgenländischen Gemeindeordnung besteht nur, solange kein solcher Beschluss
    vorliegt. -/
theorem frage_bgld_provisorium :
    BgldGO.Haushaltsfuehrung.ermaechtigt ⟨2027, false, true⟩ .pflichtausgabe ⟨2027, 2, 1⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ihre burgenländische Gemeinde ist in der Haushaltskonsolidierung und will 2027 ein Darlehen für laufende Ausgaben aufnehmen.
Ist das von vornherein ausgeschlossen?
    **Antwort:** Nein, im Burgenland ist das seit dem 12. Dezember 2025 in der Konsolidierung möglich, wenn auch die übrigen
    Voraussetzungen erfüllt sind. In der Konsolidierung gibt es ein solches Darlehen nur einmal in fünf Jahren, und die
    Genehmigung der Landesregierung kann zusätzlich nötig sein. -/
theorem frage_bgld_konsolidierung :
    BgldGO.Haushaltsfuehrung.darlehenAusgeschlossen
      { BgldGO.Haushaltsfuehrung.musterDarlehen with investivesProjekt := false, konsolidierung := true, operativeAuszahlung := true } ⟨2027, 1, 1⟩ =
      some .nein := by
  decide +kernel

/-- **Frage:** Darf der Kassier Ihrer burgenländischen Gemeinde vom Bürgermeister das Recht bekommen, Zahlungen anzuordnen?
    **Antwort:** Nein, nach der Burgenländischen Gemeindeordnung ist davon ausgenommen, wer bei den Kassen- oder
    Rechnungsgeschäften mitwirkt. -/
theorem frage_bgld_kassier :
    BgldGO.Haushaltsfuehrung.uebertragungAusgeschlossen .bediensteter true true true ⟨2027, 1, 1⟩ = some .ja := by
  decide +kernel

end AustrianLawLean.Fragen.GemeindeHaushaltsfuehrung
