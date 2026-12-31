import AustrianLawLean.WrGrvG.Gesetz
import AustrianLawLean.StmkGrvGDVO.Verordnung
import AustrianLawLean.SbgFluechtUnterkG.Gesetz

/-!
# Fragen: Grundversorgung in Wien, der Steiermark und Salzburg

Beispielfragen an `WrGrvG.Gesetz`, `StmkGrvGDVO.Verordnung` und `SbgFluechtUnterkG.Gesetz` (Fassung am 31. Dezember 2026;
Beträge in Cent). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Grundversorgung2

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Wien -/

/-- **Frage:** Sie wurden am 31. Oktober 2026 in Österreich als Asylberechtigte anerkannt. Zählen Sie in Wien am 15. Dezember 2026
als Asylberechtigte zu den Schutzbedürftigen? **Antwort:** Das ist offen. Das Wiener Gesetz nennt Asyl nach dem Asylgesetz 1997;
es sagt nicht, ob eine Anerkennung nach heutigem Recht gleichsteht. Das Verwaltungsgericht Wien hat 2025 eine Person mit subsidiärem
Schutz nach heutigem Recht als schutzbedürftig behandelt; das spricht für Sie. Nach den ersten vier Monaten zählt diese Gruppe nicht mehr, und
auch davor brauchen Sie Hilfsbedürftigkeit und den Bezug zu Wien. Fragen Sie bei der Grundversorgung in Wien nach
(§ 1 Abs 2 und 3, § 2 Abs 1 Wiener Grundversorgungsgesetz). -/
theorem frage_wien_asyl_heute :
    AustrianLawLean.WrGrvG.Gesetz.schutzbeduerftig (.asylberechtigt ⟨2026, 10, 31⟩ offen) ⟨2026, 12, 15⟩ = offen ∧
    AustrianLawLean.WrGrvG.Gesetz.schutzbeduerftig (.asylberechtigt ⟨2026, 10, 31⟩ offen) ⟨2027, 3, 1⟩ = nein := by
  decide

/-- **Frage:** Sie wurden aus der Ukraine vertrieben und haben in Österreich das vorübergehende Aufenthaltsrecht für Vertriebene.
Zählen Sie in Wien zu den Schutzbedürftigen? **Antwort:** Das ist offen. Das Wiener Gesetz nennt die Verordnung für Vertriebene
aus der Ukraine nicht; es zählt nur Aufenthaltsrechte nach älteren Gesetzen auf. Ihr Aufenthaltsrecht besteht derzeit bis 4. März 2028
und erlischt, wenn Sie Österreich nicht nur kurz verlassen. Fragen Sie bei der Grundversorgung in Wien nach (§ 1 Abs 3 Z 3 Wiener
Grundversorgungsgesetz; Vertriebenen-Verordnung § 4). -/
theorem frage_wien_ukraine :
    AustrianLawLean.WrGrvG.Gesetz.schutzbeduerftig (.aufenthaltsrecht offen) ⟨2026, 12, 31⟩ = offen := by
  decide

/-- **Frage:** Sie haben Ihren Hauptwohnsitz in Niederösterreich, halten sich aber auch in Wien auf. Kann Wien Ihnen Grundversorgung
gewähren? **Antwort:** Nein. Wer einen Hauptwohnsitz hat, muss ihn in Wien haben; nur ohne Hauptwohnsitz zählt der Aufenthalt in
Wien (§ 2 Abs 1 Wiener Grundversorgungsgesetz). -/
theorem frage_wien_hauptwohnsitz_niederoesterreich :
    AustrianLawLean.WrGrvG.Gesetz.ortsbezug .hauptwohnsitzAnderswo = nein := by
  decide

/-- **Frage:** Sie werden in Wien angehalten, etwa in Haft. Ruht Ihre Grundversorgung in dieser Zeit? **Antwort:** Ja. Die
Unterstützung ruht für die Dauer der Anhaltung; danach fällt dieser Grund weg (§ 1 Abs 4 Wiener Grundversorgungsgesetz). -/
theorem frage_wien_haft_ruht :
    AustrianLawLean.WrGrvG.Gesetz.ruhtWegAnhaltung true = ja := by
  decide

/-- **Frage:** Sie bekommen in Wien Grundversorgung und wohnen privat in einer individuellen Unterkunft. Gehört ein monatliches
Taschengeld dazu? **Antwort:** Nein. Taschengeld ist für Personen in organisierten Unterkünften und für unbegleitete Minderjährige
vorgesehen, nicht bei individueller Unterbringung (§ 3 Abs 1 Z 3 Wiener Grundversorgungsgesetz). -/
theorem frage_wien_taschengeld_privat :
    AustrianLawLean.WrGrvG.Gesetz.taschengeldUmfasst false false true = nein ∧
    AustrianLawLean.WrGrvG.Gesetz.taschengeldUmfasst false true true = nein := by
  decide

/-! ## Steiermark -/

/-- **Frage:** Sie sind 13 Jahre alt, ohne Eltern in die Steiermark gekommen und in der Grundversorgung. Darf man Sie in einem
Wohnheim unterbringen? **Antwort:** Nein. Unter 14 Jahren kommen nur geeignete Pflegepersonen oder sozialpädagogische
Einrichtungen der Kinder- und Jugendhilfe in Betracht (§ 1a Abs 1 Stmk. StGVG-DVO). -/
theorem frage_stmk_unter_14_wohnheim :
    AustrianLawLean.StmkGrvGDVO.Verordnung.unterbringungPasst true
      (AustrianLawLean.StmkGrvGDVO.Verordnung.unter14 ⟨2010, 6, 15⟩ ⟨2024, 1, 1⟩) nein .wohnheim = nein := by
  decide

/-- **Frage:** Darf eine Person in der Grundversorgung in der Steiermark mehr als 40 Euro Taschengeld im Monat bekommen?
**Antwort:** Nein. 40 Euro je Person und Monat sind der Höchstsatz für das in Geld ausbezahlte Taschengeld
(§ 1 Z 4 Stmk. StGVG-DVO). -/
theorem frage_stmk_taschengeld :
    AustrianLawLean.StmkGrvGDVO.Verordnung.hoechstsatz ⟨2026, 12, 31⟩
      AustrianLawLean.StmkGrvGDVO.Verordnung.Leistung.taschengeld = some 4000 := by
  decide

/-- **Frage:** Sie wohnen mit Ihrer Familie in der Steiermark in einer individuellen Unterkunft. Ist das Geld für die Miete bei
330 Euro im Monat für die ganze Familie begrenzt? **Antwort:** Ja. Der Höchstsatz von 330 Euro gilt für die Familie ab zwei Personen
insgesamt, nicht je Person; eine Einzelperson bekommt höchstens 165 Euro (§ 1 Z 3 Stmk. StGVG-DVO). -/
theorem frage_stmk_miete_familie :
    AustrianLawLean.StmkGrvGDVO.Verordnung.betrag .mieteFamilie = 33000 ∧
    AustrianLawLean.StmkGrvGDVO.Verordnung.betrag .mieteFamilie =
      2 * AustrianLawLean.StmkGrvGDVO.Verordnung.betrag .mieteEinzelperson := by
  decide

/-- **Frage:** Sie wollen in der Steiermark eine Angehörige in einer Grundversorgungs-Unterkunft besuchen. Sie kommen durch den
vorgesehenen Eingang, haben die Verwandtschaft vorher glaubhaft gemacht, wollen wirklich nur besuchen und wurden nicht weggewiesen.
Dürfen Sie hinein? **Antwort:** Ja. Ein solcher Besuch ist ein berechtigtes Interesse; er darf nicht bloß vorgeschoben sein, um dort
vorwiegend anderes zu tun oder zu wohnen (§ 3 Abs 2 und 3 Z 5 Stmk. StGVG-DVO). -/
theorem frage_stmk_besuch_angehoerige :
    AustrianLawLean.StmkGrvGDVO.Verordnung.befugt ⟨2026, 12, 31⟩ true false (.familienangehoeriger true ja) = ja := by
  decide

/-- **Frage:** Gegen Sie wurde als Familienangehöriger eines Bewohners einer Grundversorgungs-Unterkunft in der Steiermark eine
Wegweisung ausgesprochen. Dürfen Sie die Unterkunft wieder betreten? **Antwort:** Nein. Nach der Wegweisung dürfen Sie die
Unterkunft nicht mehr betreten, auch nicht durch den vorgesehenen Eingang (§ 3 Abs 3 Z 5 Stmk. StGVG-DVO). -/
theorem frage_stmk_weggewiesener_angehoeriger :
    AustrianLawLean.StmkGrvGDVO.Verordnung.befugt ⟨2026, 12, 31⟩ true true (.familienangehoeriger true ja) = nein := by
  decide

/-! ## Salzburg -/

/-- **Frage:** Sie vermieten in Salzburg ein bestehendes Haus mit Wohnräumen als Flüchtlingsunterkunft, die das Land beauftragt
hat. Brauchen Sie für diese Verwendung eine Baubewilligung nach § 2 Abs 1 Z 5 des Baupolizeigesetzes? **Antwort:** Nein. Solange
das Flüchtlingsunterkünftegesetz 2022 gilt, also bis 28. Februar 2029, ist diese Verwendung davon befreit; andere Genehmigungen
prüft diese Regel nicht (§§ 3 Abs 1, 4 Salzburger Flüchtlingsunterkünftegesetz 2022). -/
theorem frage_sbg_bestandsbau :
    AustrianLawLean.SbgFluechtUnterkG.Gesetz.bestandBaubewilligungFrei ⟨2027, 1, 1⟩ true true true = ja := by
  decide

/-- **Frage:** Sie stellen in Salzburg am 15. März 2026 im Bauland einen Wohncontainer für eine Flüchtlingsunterkunft des Landes
auf und bauen ihn spätestens am 15. März 2028 wieder ab. Sind Sie bis dahin von der Baubewilligung befreit? **Antwort:** Ja. Die
Befreiung gilt, wenn die Aufstellung höchstens zwei Jahre dauert, auch von der Bauplatzerklärung. Bauen Sie besser etwas früher ab,
falls die Behörde beide Tage mitzählt. Planen Sie länger, gilt die Befreiung nicht, dann richtet sich alles nach dem Baurecht (§ 3 Abs 2 Salzburger Flüchtlingsunterkünftegesetz 2022). -/
theorem frage_sbg_container_zwei_jahre :
    AustrianLawLean.SbgFluechtUnterkG.Gesetz.containerBefreit ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ ⟨2028, 3, 15⟩ true true = ja ∧
    AustrianLawLean.SbgFluechtUnterkG.Gesetz.containerBefreit ⟨2028, 3, 15⟩ ⟨2026, 3, 15⟩ ⟨2028, 3, 15⟩ true true = ja ∧
    AustrianLawLean.SbgFluechtUnterkG.Gesetz.containerBefreit ⟨2027, 1, 1⟩ ⟨2026, 3, 15⟩ ⟨2031, 3, 15⟩ true true = nein := by
  decide

end AustrianLawLean.Fragen.Grundversorgung2
