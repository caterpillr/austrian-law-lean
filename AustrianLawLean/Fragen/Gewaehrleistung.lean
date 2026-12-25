import AustrianLawLean.VGG.Frist
import AustrianLawLean.VGG.Behelfe
import AustrianLawLean.VGG.Zwingend
import AustrianLawLean.VGG.Garantie

import AustrianLawLean.ABGB.Gewaehrleistung
import AustrianLawLean.KSchG.Herstellerreparatur
/-!
# Fragen: Gewährleistung und Garantie beim Konsumentenkauf

Beispielfragen an die Module von AP 149 (Verbrauchergewährleistung nach dem VGG, Garantie und Reparaturpflicht nach dem KSchG).
Die Antworten gelten im Modell (siehe Dateikopf der Module). Alle Beträge, Daten und Geschäfte sind erfunden. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gewaehrleistung

/-! ## Mangel nach dem Kauf: Beweislast und Frist -/

open VGG.Frist in
/-- **Frage:** Ich habe am 10. November 2026 bei einem Händler einen Geschirrspüler gekauft, übernommen am 20. November 2026. Am
    15. September 2027 geht die Pumpe kaputt. Muss ich beweisen, dass der Fehler schon bei der Übergabe da war? Und wie wäre es,
    wenn ich das Gerät von einer Privatperson gekauft hätte?
    **Antwort:** Nein, beim Händler nicht: Ein Mangel, der binnen eines Jahres nach der Übergabe hervorkommt, wird als schon bei
    der Übergabe vorhanden vermutet; der Händler müsste das Gegenteil beweisen (§ 11 Abs 1 VGG). Dass überhaupt ein Mangel
    vorliegt, muss man aber weiter zeigen. Ja, beim Kauf von einer Privatperson: Dort gilt die Vermutung nur sechs Monate
    (§ 924 ABGB), im 10. Monat müsste man den Fehler bei der Übergabe selbst beweisen. -/
theorem frage_vermutung_geschirrspueler :
    beweislage true ⟨2026, 11, 20⟩ ⟨2027, 9, 15⟩ false = .vermutungBeiUebergabe ∧
    beweislage false ⟨2026, 11, 20⟩ ⟨2027, 9, 15⟩ false = .verbraucherBeweist := by
  decide

open VGG.Frist in
/-- **Frage:** Ich habe am 5. November 2026 ein Handy gekauft (übernommen am 10. November 2026). Im April 2027 repariert der Händler
    den Akku. Gilt meine Gewährleistung danach bis 10. November 2029? Und wie wäre es, wenn ich schon am 29. September 2026
    gekauft (und am 2. Oktober 2026 übernommen) hätte?
    **Antwort:** Ja: Bei Verträgen ab 1. Oktober 2026 verlängert eine Verbesserung die Gewährleistungsfrist einmal um ein Jahr,
    also von 24 auf 36 Monate ab Übergabe (§ 10 Abs 2a VGG, § 29 Abs 4 VGG). Nein beim Kauf am 29. September 2026 (übernommen
    am 2. Oktober 2026): Dort gilt die neue Regel nicht (maßgebend ist der Vertragsabschluss), die Frist bleibt bei 24 Monaten, also bis 2. Oktober 2028. -/
theorem frage_verlaengerung_nach_reparatur :
    fristEnde ⟨2026, 11, 10⟩ (fristMonate (fassung ⟨2026, 11, 5⟩) false 1) = ⟨2029, 11, 10⟩ ∧
    fristEnde ⟨2026, 10, 2⟩ (fristMonate (fassung ⟨2026, 9, 29⟩) false 1) = ⟨2028, 10, 2⟩ := by
  decide

/-! ## Was kann ich vom Händler verlangen? -/

open VGG.Behelfe in
/-- **Frage:** Bei meiner neuen Waschmaschine flackert das Display (ein kleiner Mangel). Der Händler weigert sich, es zu beheben.
    Kann ich den Kauf rückgängig machen? Und den Preis mindern?
    **Antwort:** Nein, den Kauf nicht, wenn der Mangel nur geringfügig ist (§ 12 Abs 5 VGG). Ja, den Preis mindern: Weil der Händler
    die Herstellung verweigert, darf man auf Preisminderung umsteigen (§ 12 Abs 4 Z 2 VGG). Zweifel über die Geringfügigkeit
    gehen aber zu Lasten des Händlers: Kann er sie nicht beweisen, kann man auch auflösen. Annahme der Antwort: Der Aufwand von
    Verbesserung und Austausch ist nicht unverhältnismäßig (`beideMoeglich`); andernfalls ist offen, ob man sie verlangen kann. -/
theorem frage_display_flackert :
    behelfeFeststehend true beideMoeglich beideMoeglich { offeneGruende with unternehmerVerweigert := true } true =
      [.verbesserung, .austausch, .preisminderung] ∧
    behelfeFeststehend true beideMoeglich beideMoeglich { offeneGruende with unternehmerVerweigert := true } false =
      [.verbesserung, .austausch, .preisminderung, .aufloesung] := by
  decide

open VGG.Zwingend in
/-- **Frage:** In meinem Kaufvertrag für einen neuen Laptop, den ich als Privatperson im Geschäft unterschrieben habe, steht
    „Gewährleistung ausgeschlossen“. Gilt das? Und wenn ich nach einer Mängelanzeige mit dem Händler vereinbare, dass er mir
    100 Euro gibt und ich dafür auf alles weitere verzichte?
    **Antwort:** Nein, der Ausschluss im Kaufvertrag gilt nicht: Eine Vereinbarung, die die Gewährleistung zum Nachteil des
    Verbrauchers ändert, ist vor der Verständigung des Händlers vom Mangel unwirksam (§ 3 VGG, § 9 KSchG). Ja, der Vergleich
    nach der Mängelanzeige: Er ist wirksam, auch wenn er für den Verbraucher nachteilig ist. -/
theorem frage_gewaehrleistung_ausgeschlossen :
    beurteile .warenkauf true true .vorKenntnis = .unwirksamNachVGG3 ∧
    beurteile .warenkauf true true .nachVerstaendigung = .wirksam := by
  decide

/-! ## Garantie -/

open VGG.Garantie in
/-- **Frage:** Auf der Garantiekarte meines Fernsehers (Hersteller, fünf Jahre) steht nichts darüber, dass mir auch die gesetzliche
    Gewährleistung des Händlers zusteht. Ist die Garantie deshalb ungültig?
    **Antwort:** Nein: Auch wenn die Garantieerklärung gegen die Pflichtangaben des § 9a Abs 3 KSchG verstößt (hier: die beiden
    Hinweise zur Gewährleistung fehlen), bleibt die Garantie verbindlich (§ 9a Abs 4 Satz 1 KSchG). Der Garant haftet außerdem
    für einen dadurch verschuldeten Schaden (Satz 2). -/
theorem frage_garantiekarte_ohne_hinweis :
    fehler { vollstaendig with hinweisAufGewaehrleistung := false, hinweisKeineEinschraenkung := false } =
      [.hinweisGewaehrleistungFehlt, .hinweisKeineEinschraenkungFehlt] ∧
    (folge { vollstaendig with hinweisAufGewaehrleistung := false, hinweisKeineEinschraenkung := false }).verbindlich = true ∧
    (folge { vollstaendig with hinweisAufGewaehrleistung := false, hinweisKeineEinschraenkung := false }).haftungWegenVerstoss =
      true := by
  decide

/-! ## Kauf von privat und Reparatur durch den Hersteller -/

/-- **Frage:** Sie haben ein altes Fahrrad von privat gekauft, und nach vier Monaten bricht der Rahmen. Müssen Sie beweisen,
    dass der Schaden schon beim Kauf da war?
    **Antwort:** Nein, solange die Vermutung gilt: Kommt der Mangel binnen sechs Monaten hervor, wird er als schon vorhanden
    vermutet (§ 924 ABGB). Dass überhaupt ein Mangel vorliegt, müssen Sie aber selbst beweisen. Der Verkäufer kann das Gegenteil
    beweisen; die Vermutung entfällt, wenn sie zur Art des Mangels nicht passt, und ein wirksamer Ausschluss kann alles ändern. -/
theorem frage_fahrrad_von_privat :
    ABGB.Gewaehrleistung.regelwerk { verbrauchergeschaeft := false, gegenstand := .ware } ⟨2026, 3, 10⟩ = .abgb ∧
    ABGB.Gewaehrleistung.uebergabelage ⟨2026, 3, 10⟩ ⟨2026, 7, 10⟩ false false = .vermutet := by
  decide

/-- **Frage:** Ihre Waschmaschine geht nach Ablauf der Gewährleistung kaputt. Muss der Hersteller sie reparieren?
    **Antwort:** Ja, grundsätzlich, wenn Sie die Reparatur seit 1. Oktober 2026 verlangen. Das gilt für Waschmaschinen, solange
    der Hersteller die Reparierbarkeit sicherstellen muss und die Reparatur möglich ist (§ 9b KSchG). Er darf dafür einen
    angemessenen Preis verlangen. -/
theorem frage_waschmaschine_hersteller :
    KSchG.Herstellerreparatur.inAnhangII .waschmaschineOderWaschtrockner = true ∧
    KSchG.Herstellerreparatur.pflichtAm ⟨2026, 11, 2⟩ .waschmaschineOderWaschtrockner VGG.Garantie.pflichtLage = some .vertragsschlussPflicht := by
  decide

end AustrianLawLean.Fragen.Gewaehrleistung
