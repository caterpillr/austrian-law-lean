import AustrianLawLean.StmkGO.Mandate
import AustrianLawLean.StmkGO.Kontrolle
import AustrianLawLean.BgldGO.Mandate
import AustrianLawLean.BgldGO.Kontrolle

/-!
# Fragen: Mandate und Gemeindeorgane in der Steiermark und im Burgenland

Beispielfragen an die Module `StmkGO.Mandate`, `StmkGO.Kontrolle`, `BgldGO.Mandate` und `BgldGO.Kontrolle`. Die Antworten
gelten im Modell, für die genannten Stichtage und mit den dort genannten Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gemeindeorgane

/-- **Frage:** Sie sind in einer steirischen Gemeinde mit 3 500 Einwohnern. Hat der Gemeinderat 21 Mitglieder?
**Antwort:** Ja. Ab mehr als 3 000 und bis 5 000 Einwohnern sind es 21; die Zahl gilt für die ganze Funktionsperiode. -/
theorem frage_stmk_wie_viele_gemeinderaete :
    AustrianLawLean.StmkGO.Mandate.gemeinderaete ⟨2026, 3, 1⟩ 3500 = some 21 := by decide +kernel

/-- **Frage:** Sie sind Gemeinderat in der Steiermark und waren trotz Aufforderung dreimal hintereinander ohne
Entschuldigung nicht bei den Sitzungen. Gilt das als Weigerung, das Mandat auszuüben?
**Antwort:** Ja. Drei aufeinanderfolgende Male gelten als Weigerung. Das Mandat verliert man aber erst durch einen Bescheid der
Landesregierung. -/
theorem frage_stmk_drei_sitzungen :
    AustrianLawLean.StmkGO.Mandate.weigerungFingiert ⟨2026, 3, 1⟩ true 3 = some .ja := by decide +kernel

/-- **Frage:** Sie sind Gemeinderätin in der Steiermark und wollen ab 1. März 2026 bis 1. Juni 2026 wegen Ihres zweijährigen
Kindes auf das Mandat verzichten. Reicht die Dauer?
**Antwort:** Ja. Drei Monate sind in der Steiermark das Mindeste, und Ihr Kind ist unter drei Jahre alt. Ein Verzicht, der am 30. Mai
endet, wäre zu kurz. Für ein vierjähriges Kind ist ein solcher Verzicht nicht vorgesehen. -/
theorem frage_stmk_verzicht_dauer :
    AustrianLawLean.StmkGO.Mandate.verzichtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ (.kind ⟨2024, 1, 15⟩) = some .ja ∧
    AustrianLawLean.StmkGO.Mandate.verzichtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 5, 30⟩ (.kind ⟨2024, 1, 15⟩) = some .nein ∧
    AustrianLawLean.StmkGO.Mandate.verzichtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ (.kind ⟨2022, 1, 15⟩) = some .nein := by
  decide +kernel

/-- **Frage:** Bei der Gemeinderatswahl in der Steiermark erhielten drei Parteien 600, 400 und 100 Stimmen, und es sind fünf
Vorstandssitze zu vergeben. Bekommt die dritte Partei einen Sitz?
**Antwort:** Nein. Die Sitze gehen 3 zu 2 zu 0. -/
theorem frage_stmk_vorstandssitze :
    AustrianLawLean.StmkGO.Mandate.vorstandssitze ⟨2026, 3, 1⟩ [600, 400, 100] 5 none =
      some (.eindeutig [3, 2, 0]) := by decide +kernel

/-- **Frage:** Die Partei des Bürgermeisters ist in der Steiermark die stärkste und sitzt im Gemeindevorstand. Darf sie den
Obmann des Prüfungsausschusses vorschlagen, wenn außer ihr noch eine zweite Partei im Gemeinderat vertreten ist?
**Antwort:** Nein. Das Vorschlagsrecht hat hier die andere Partei. -/
theorem frage_stmk_obmann :
    AustrianLawLean.StmkGO.Kontrolle.vorschlagsrechtObmann ⟨2026, 3, 1⟩ [⟨900, true, true⟩, ⟨300, false, false⟩] = some [1] := by
  decide +kernel

/-- **Frage:** Kann die Landesregierung einen steirischen Gemeinderat auflösen, wenn die Gemeinde ihre Aufgaben ohne eigenes
Verschulden nicht erfüllen kann?
**Antwort:** Nein. Die Gemeinde muss die Gründe selbst zu vertreten haben (VwGH 93/01/0670). -/
theorem frage_stmk_aufloesung :
    AustrianLawLean.StmkGO.Kontrolle.aufloesungZulaessig ⟨2026, 3, 1⟩ .ja .nein = some .nein := by decide +kernel

/-- **Frage:** In einer burgenländischen Gemeinde waren bei der Wahlausschreibung 1 200 Menschen wahlberechtigt. Muss die
Landesregierung den Gemeinderat auflösen, wenn durch Verzichte nur noch 9 von 19 Mandaten besetzt sind und keine
Ersatzmitglieder mehr nachrücken?
**Antwort:** Ja. 9 ist weniger als die Hälfte von 19. Bei 10 besteht diese Pflicht nicht. -/
theorem frage_bgld_aufloesung_pflicht :
    AustrianLawLean.BgldGO.Kontrolle.aufloesungPflicht ⟨2026, 3, 1⟩ true 9 1200 = some (some true) ∧
    AustrianLawLean.BgldGO.Kontrolle.aufloesungPflicht ⟨2026, 3, 1⟩ true 10 1200 = some (some false) := by decide +kernel

/-- **Frage:** Im Burgenland geht es im Gemeinderat um eine Sache Ihrer Cousine. Sind Sie als Gemeinderat befangen?
**Antwort:** Ja. Die Cousine ist in der Seitenlinie im vierten Grad verwandt. Bei einer Wahl wäre das kein Ausschlussgrund. -/
theorem frage_bgld_cousine :
    AustrianLawLean.BgldGO.Kontrolle.befangen ⟨2026, 3, 1⟩ .sache (.verwandtSeite 4) false .nein = some .ja ∧
    AustrianLawLean.BgldGO.Kontrolle.befangen ⟨2026, 3, 1⟩ .wahl (.verwandtSeite 4) false .nein = some .nein := by
  decide +kernel

/-- **Frage:** Sie sind Ersatzmitglied im burgenländischen Gemeinderat. Dürfen Sie für ein verhindertes Mitglied in den
Gemeindevorstand gehen?
**Antwort:** Nein. Im Vorstand und in den Ausschüssen haben Ersatzmitglieder keine Vertretungsbefugnis. -/
theorem frage_bgld_ersatz_vorstand :
    AustrianLawLean.BgldGO.Mandate.ersatzDarfTeilnehmen ⟨2026, 3, 1⟩ .vorstand true true = some false := by decide +kernel

/-- **Frage:** Kann der Bürgermeister im Burgenland schon beim ersten Mal, dass er eine beantragte Gemeinderatssitzung nicht
einberuft, eine Ordnungsstrafe bekommen?
**Antwort:** Nein. Es braucht wiederholte Ordnungswidrigkeiten und einen rechtskräftigen Feststellungsbescheid. -/
theorem frage_bgld_ordnungsstrafe :
    AustrianLawLean.BgldGO.Kontrolle.ordnungsstrafeZulaessig ⟨2026, 3, 1⟩ false false true 10000 = some false := by
  decide +kernel

end AustrianLawLean.Fragen.Gemeindeorgane
