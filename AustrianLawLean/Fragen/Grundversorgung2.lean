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

/-- **Frage:** Sie haben am 31. Oktober 2026 in Österreich Asyl bekommen, und zwar nach dem Asylgesetz 1997 (Annahme). Erhalten
Sie am 27. Februar 2027 in Wien noch Grundversorgung als Asylberechtigte? **Antwort:** Ja. Die ersten vier Monate nach der
Asylgewährung laufen noch (Wiener Grundversorgungsgesetz, § 1 Abs 3 Z 5). Ohne die Annahme, dass Ihr Asyl nach dem
Asylgesetz 1997 gewährt wurde, ist das offen. -/
theorem frage_wien_asyl_27_februar :
    AustrianLawLean.WrGrvG.Gesetz.schutzbeduerftig (.asylberechtigt ⟨2026, 10, 31⟩ ja) ⟨2027, 2, 27⟩ = ja := by
  decide

/-- **Frage:** Sie haben am 31. Oktober 2026 Asyl bekommen (Annahme: nach dem Asylgesetz 1997). Gilt für Sie am 28. Februar 2027
noch die Grundversorgung als Asylberechtigte in Wien? **Antwort:** Das ist offen. Der Wortlaut „während der ersten vier Monate“
lässt offen, ob der Tag, an dem die vier Monate enden, noch dazugehört (Wiener Grundversorgungsgesetz, § 1 Abs 3 Z 5). -/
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

/-- **Frage:** Sie wohnen mit Ihrer Familie in der Steiermark in einer individuellen Unterkunft. Wie hoch ist der Höchstsatz der
Miete für Ihre Familie? **Antwort:** Der Höchstsatz beträgt insgesamt 330 Euro im Monat, für die ganze Familie, nicht je Person;
das ist das Doppelte des Satzes für eine Einzelperson (Stmk. StGVG-DVO, § 1 Z 3). Die Verordnung legt Höchstsätze der
Geldleistungen fest, nicht die Miete selbst. -/
theorem frage_stmk_miete_familie :
    AustrianLawLean.StmkGrvGDVO.Verordnung.betrag .mieteFamilie =
      2 * AustrianLawLean.StmkGrvGDVO.Verordnung.betrag .mieteEinzelperson := by
  decide

/-- **Frage:** Ein Familienangehöriger eines Bewohners einer Grundversorgungs-Unterkunft in der Steiermark, gegen den eine
Wegweisung ausgesprochen wurde, möchte durch den vorgesehenen Eingang hinein. Darf er die Unterkunft betreten? **Antwort:** Nein.
Gegen einen Familienangehörigen, gegen den eine Wegweisung ausgesprochen wurde, darf die Unterkunft nicht mehr betreten werden
(Stmk. StGVG-DVO, § 3 Abs 3 Z 5). -/
theorem frage_stmk_fremder_eingang :
    AustrianLawLean.StmkGrvGDVO.Verordnung.befugt ⟨2026, 12, 31⟩ true
      (.familienangehoeriger true true) = nein := by
  decide

/-- **Frage:** Sie möchten in Salzburg für zwei Jahre einen Wohncontainer für eine Flüchtlingsunterkunft im Bauland aufstellen, am
15. März 2026 bis 15. März 2028. Brauchen Sie dafür keine Baubewilligung? **Antwort:** Ja. Die Befreiung gilt für eine Aufstellung
von höchstens zwei Jahren (Flüchtlingsunterkünftegesetz 2022, § 3 Abs 2). -/
theorem frage_sbg_container_zwei_jahre :
    AustrianLawLean.SbgFluechtUnterkG.Gesetz.containerBefreit ⟨2027, 1, 1⟩ ⟨2026, 3, 15⟩ ⟨2028, 3, 15⟩ true = ja := by
  decide

/-- **Frage:** Sie stellen in Salzburg einen Wohncontainer im Bauland am 15. März 2026 auf und planen, ihn fünf Jahre stehen zu
lassen. Brauchen Sie dafür keine Baubewilligung? **Antwort:** Nein. Die Befreiung gilt nur für eine Aufstellung von höchstens zwei
Jahren (Flüchtlingsunterkünftegesetz 2022, § 3 Abs 2). Was dann gilt, regelt das Baupolizeigesetz, das hier nicht gelesen ist. -/
theorem frage_sbg_container_nach_zwei_jahren :
    AustrianLawLean.SbgFluechtUnterkG.Gesetz.containerBefreit ⟨2027, 1, 1⟩ ⟨2026, 3, 15⟩ ⟨2031, 3, 15⟩ true = nein := by
  decide

/-- **Frage:** Bis wann gilt das Salzburger Flüchtlingsunterkünftegesetz 2022? **Antwort:** Sicher bis einschließlich 28. Februar 2029.
Das Gesetz tritt sieben Jahre nach dem 1. März 2022 außer Kraft (Flüchtlingsunterkünftegesetz 2022, § 4). Ob der 1. März 2029 noch
zur Geltung gehört, sagt der Wortlaut nicht: Das ist offen. -/
theorem frage_sbg_ende :
    AustrianLawLean.SbgFluechtUnterkG.Gesetz.gilt ⟨2029, 3, 1⟩ = offen := by
  decide

end AustrianLawLean.Fragen.Grundversorgung2
