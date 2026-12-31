import AustrianLawLean.WrGrvG.Gesetz
import AustrianLawLean.StmkGrvGDVO.Verordnung
import AustrianLawLean.SbgFluechtUnterkG.Gesetz

/-!
# Fragen: Grundversorgung in Wien, der Steiermark und Salzburg

Beispielfragen an `WrGrvG.Gesetz`, `StmkGrvGDVO.Verordnung` und `SbgFluechtUnterkG.Gesetz`. Die Antworten gelten im Modell
(Fassung am 31. Dezember 2026; Beträge in Cent). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Grundversorgung2

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Sie haben am 31. Oktober 2026 in Österreich Asyl nach dem Asylgesetz 1997 bekommen (Annahme). Zählen Sie in Wien
am 27. Februar 2027 noch zu den Schutzbedürftigen, denen Grundversorgung gewährt werden kann? **Antwort:** Ja. Die ersten vier
Monate nach der Asylgewährung laufen noch. Für Leistungen müssen Sie außerdem hilfsbedürftig sein und den Ortsbezug zu Wien haben
(Wiener Grundversorgungsgesetz, § 1 Abs 2 und 3, § 2 Abs 1). -/
theorem frage_wien_asyl_27_februar :
    AustrianLawLean.WrGrvG.Gesetz.schutzbeduerftig (.asylberechtigt ⟨2026, 10, 31⟩ ja) ⟨2027, 2, 27⟩ = ja := by
  decide

/-- **Frage:** Sie haben am 31. Oktober 2026 in Österreich Asyl nach dem Asylgesetz 1997 bekommen (Annahme). Zählen Sie in Wien
am 28. Februar 2027 noch als Asylberechtigte zu den Schutzbedürftigen? **Antwort:** Das ist offen. Der Wortlaut „während der ersten
vier Monate“ lässt offen, ob der Tag, an dem die vier Monate enden, noch dazugehört (Wiener Grundversorgungsgesetz, § 1 Abs 3 Z 5). -/
theorem frage_wien_asyl_28_februar :
    AustrianLawLean.WrGrvG.Gesetz.schutzbeduerftig (.asylberechtigt ⟨2026, 10, 31⟩ ja) ⟨2027, 2, 28⟩ = offen := by
  decide

/-- **Frage:** Sie haben Ihren Hauptwohnsitz in Niederösterreich, halten sich aber auch in Wien auf. Kann Wien Ihnen Grundversorgung
gewähren? **Antwort:** Nein. Der Ortsbezug zu Wien hängt am Hauptwohnsitz; nur ohne Hauptwohnsitz zählt der Aufenthalt in Wien
(Wiener Grundversorgungsgesetz, § 2 Abs 1). -/
theorem frage_wien_hauptwohnsitz_niederoesterreich :
    AustrianLawLean.WrGrvG.Gesetz.ortsbezug .hauptwohnsitzAnderswo = nein := by
  decide

/-- **Frage:** Sie sitzen in Wien in Haft. Ruht Ihre Grundversorgung während der Haft? **Antwort:** Ja, für die Dauer der
Anhaltung ruht die Unterstützung (Wiener Grundversorgungsgesetz, § 1 Abs 4). -/
theorem frage_wien_haft_ruht :
    AustrianLawLean.WrGrvG.Gesetz.ruhtWegAnhaltung true = ja := by
  decide

/-- **Frage:** Sie sind 13 Jahre alt, allein eingereist, und leben in der Steiermark. Dürfen Sie in einem Wohnheim untergebracht
werden? **Antwort:** Nein. Unter 14 Jahren kommen nur Pflegepersonen oder sozialpädagogische Einrichtungen in Betracht
(Stmk. StGVG-DVO, § 1a Abs 1). -/
theorem frage_stmk_unter_14_wohnheim :
    AustrianLawLean.StmkGrvGDVO.Verordnung.unterbringungPasst true
      (AustrianLawLean.StmkGrvGDVO.Verordnung.unter14 ⟨2010, 6, 15⟩ ⟨2024, 1, 1⟩) nein .wohnheim = nein := by
  decide

/-- **Frage:** Sie sind am 15. Juni 2024 14 Jahre alt geworden, allein eingereist, ohne besondere Bedürfnisse, und leben in der
Steiermark. Dürfen Sie bei einer Pflegeperson untergebracht werden? **Antwort:** Nein. Ab 14 Jahren sind die Formen des § 1a Abs 2
vorgesehen, und die Pflegeperson gehört nicht dazu (Stmk. StGVG-DVO, § 1a Abs 2). -/
theorem frage_stmk_14_pflegeperson :
    AustrianLawLean.StmkGrvGDVO.Verordnung.unterbringungPasst true
      (AustrianLawLean.StmkGrvGDVO.Verordnung.unter14 ⟨2010, 6, 15⟩ ⟨2024, 6, 15⟩) nein .pflegeOderSozialpaed = nein := by
  decide

/-- **Frage:** Wie viel Taschengeld pro Monat darf eine Person in der Grundversorgung in der Steiermark bekommen?
**Antwort:** Höchstens 40 Euro im Monat (Stmk. StGVG-DVO, § 1 Z 4). Das Modell gibt diesen Betrag nur für Tage ab dem
1. November 2022 aus; davor ist der Stand nicht geprüft (`none`). -/
theorem frage_stmk_taschengeld :
    AustrianLawLean.StmkGrvGDVO.Verordnung.hoechstsatz ⟨2026, 12, 31⟩
      AustrianLawLean.StmkGrvGDVO.Verordnung.Leistung.taschengeld = some 4000 := by
  decide

/-- **Frage:** Sie wohnen mit Ihrer Familie in der Steiermark in einer individuellen Unterkunft. Ist die Unterstützung für die
Miete bei 330 Euro im Monat für die ganze Familie gedeckelt? **Antwort:** Ja. Der Höchstsatz gilt für die Familie insgesamt, nicht
je Person, und ist doppelt so hoch wie für eine Einzelperson (Stmk. StGVG-DVO, § 1 Z 3). -/
theorem frage_stmk_miete_familie :
    AustrianLawLean.StmkGrvGDVO.Verordnung.betrag .mieteFamilie = 33000 ∧
    AustrianLawLean.StmkGrvGDVO.Verordnung.betrag .mieteFamilie =
      2 * AustrianLawLean.StmkGrvGDVO.Verordnung.betrag .mieteEinzelperson := by
  decide

/-- **Frage:** Gegen Sie wurde als Familienangehöriger eines Bewohners einer Grundversorgungs-Unterkunft in der Steiermark eine
Wegweisung ausgesprochen. Dürfen Sie die Unterkunft durch den vorgesehenen Eingang wieder betreten? **Antwort:** Nein. Nach der
Wegweisung dürfen Sie die Unterkunft nicht mehr betreten (Stmk. StGVG-DVO, § 3 Abs 3 Z 5). -/
theorem frage_stmk_weggewiesener_angehoeriger :
    AustrianLawLean.StmkGrvGDVO.Verordnung.befugt ⟨2026, 12, 31⟩ true true (.familienangehoeriger true) = nein := by
  decide

/-- **Frage:** Sie stellen in Salzburg am 15. März 2026 im Bauland einen Wohncontainer für eine Flüchtlingsunterkunft des Landes
auf und bauen ihn am 15. März 2028 wieder ab. Sind Sie bis dahin von der Baubewilligung befreit? **Antwort:** Ja. Die Befreiung
gilt für eine Aufstellung von höchstens zwei Jahren (Salzburger Flüchtlingsunterkünftegesetz 2022, § 3 Abs 2). -/
theorem frage_sbg_container_zwei_jahre :
    AustrianLawLean.SbgFluechtUnterkG.Gesetz.containerBefreit ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ ⟨2028, 3, 15⟩ true true = ja ∧
    AustrianLawLean.SbgFluechtUnterkG.Gesetz.containerBefreit ⟨2028, 3, 15⟩ ⟨2026, 3, 15⟩ ⟨2028, 3, 15⟩ true true = ja := by
  decide

/-- **Frage:** Sie stellen in Salzburg am 15. März 2026 im Bauland einen Wohncontainer für eine Flüchtlingsunterkunft des Landes
auf und wollen ihn fünf Jahre stehen lassen. Sind Sie nach dieser Regel von der Baubewilligung befreit? **Antwort:** Nein. Die
Befreiung gilt nur für höchstens zwei Jahre; was sonst gilt, richtet sich nach dem Baurecht (Salzburger
Flüchtlingsunterkünftegesetz 2022, § 3 Abs 2). -/
theorem frage_sbg_container_nach_zwei_jahren :
    AustrianLawLean.SbgFluechtUnterkG.Gesetz.containerBefreit ⟨2027, 1, 1⟩ ⟨2026, 3, 15⟩ ⟨2031, 3, 15⟩ true true = nein := by
  decide

/-- **Frage:** Gilt das Salzburger Flüchtlingsunterkünftegesetz 2022 am 1. März 2029 noch? **Antwort:** Nein. Es gilt zuletzt am
28. Februar 2029 (§ 4). -/
theorem frage_sbg_ende :
    AustrianLawLean.SbgFluechtUnterkG.Gesetz.gilt ⟨2029, 2, 28⟩ = ja ∧
    AustrianLawLean.SbgFluechtUnterkG.Gesetz.gilt ⟨2029, 3, 1⟩ = nein := by
  decide

end AustrianLawLean.Fragen.Grundversorgung2
