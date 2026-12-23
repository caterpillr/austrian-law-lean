import AustrianLawLean.NSchG.Begriffe
import AustrianLawLean.NSchG.Monat
import AustrianLawLean.NSchG.Sonderruhegeld

/-!
# Fragen: Nachtschwerarbeit

Beispielfragen an die Module `NSchG/Begriffe.lean`, `NSchG/Monat.lean` und `NSchG/Sonderruhegeld.lean`. Die Antworten gelten
im Modell (siehe Dateikopf der Module, besonders die Lesarten). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Nachtschwerarbeit

/-! ## Nachtarbeit und Nachtschwerarbeit -/

open NSchG.Begriffe in
/-- **Frage:** Ich arbeite regelmäßig von 22 Uhr bis 6 Uhr, ohne dass regelmäßig und in erheblichem Umfang Arbeitsbereitschaft
    anfällt. Leiste ich Nachtarbeit im Sinn des Nachtschwerarbeitsgesetzes? Und wenn ich von 0:01 Uhr bis 6:01 Uhr arbeite?
    **Antwort:** Ja, von 22 bis 6 Uhr: Das sind acht Stunden zwischen 22 Uhr und 6 Uhr, verlangt sind mindestens sechs
    (Art. VII Abs. 1). Nein, von 0:01 bis 6:01 Uhr: Es sind nur 359 Minuten zwischen 22 Uhr und 6 Uhr, also eine Minute zu
    wenig. Angenommen ist Arbeit ohne Pausen (Pausen sind nicht modelliert). -/
theorem frage_nachtarbeit_sechs_stunden :
    nachtarbeit (22 * 60) 480 .nein = .ja ∧ nachtarbeit 1 360 .nein = .nein := by
  decide +kernel

open NSchG.Begriffe in
/-- **Frage:** Ich arbeite überwiegend in einem begehbaren Kühlraum mit genau minus 21 Grad, ohne ständigen Wechsel in andere
    Räume. Ist damit die Kühlraum-Bedingung (Art. VII Abs. 2 Z 3) erfüllt? **Antwort:** Nein. Die Temperatur muss „niedriger als –21
    Grad Celsius“ sein; bei –21,1 Grad wäre die Bedingung erfüllt. Über die anderen Belastungen ist damit nichts gesagt. -/
theorem frage_kuehlraum_grenze :
    kuehlraumZ3 true (kuehlraumTemperaturZ3 (-210)) false = .nein ∧
    kuehlraumZ3 true (kuehlraumTemperaturZ3 (-211)) false = .ja := by
  decide

open NSchG.Begriffe in
/-- **Frage:** Ich wechsle ständig zwischen Kühlräumen mit minus 10 Grad und anderen Arbeitsräumen. Ist damit die
    Kühlraum-Bedingung erfüllt? **Antwort:** Offen. Ob „solchen Kühlräumen“ die Temperatur unter –21 Grad voraussetzt, sagt der
    Wortlaut nicht eindeutig, und eine Entscheidung dazu wurde nicht gefunden. -/
theorem frage_kuehlraum_wechsel :
    kuehlraumZ3 false (kuehlraumTemperaturZ3 (-100)) true = .offen := by
  decide

/-! ## Nachtschwerarbeitsmonate und Beitrag -/

open NSchG.Monat in
/-- **Frage:** Im Vormonat habe ich an 7 Tagen Nachtschwerarbeit geleistet, in diesem Monat nur an 5. Ist dieser Monat ein
    Nachtschwerarbeitsmonat? Und wenn ich im Vormonat nur an 6 Tagen war? **Antwort:** Ja, mit 7 und 5 Tagen: Zusammen sind
    es zwölf Tage in diesem und dem unmittelbar vorangegangenen Kalendermonat (Art. XI Abs. 6). Nein, mit 6 und 5: elf Tage
    genügen nicht, und die Achtzehn-Tage-Regel braucht 18 Tage in drei Monaten. Annahme: pflichtversichert, im Monat vor dem Vormonat keine
    Nachtschwerarbeitstage (mit 7 solchen Tagen wären es 18 Tage in drei Monaten und der Monat zählte), keine
    Arbeitsunterbrechung, kein
    Durchrechnungszeitraum über drei Monate, kein Ausfall nur wegen des Monatsrandes. -/
theorem frage_nachtschwerarbeitsmonat :
    nachtschwerarbeitsmonat true false false ⟨5, 7, 0, 0, 0, 0⟩ = true ∧
    nachtschwerarbeitsmonat true false false ⟨5, 6, 0, 0, 0, 0⟩ = false := by
  decide

open NSchG.Monat in
/-- **Frage:** Beträgt der Nachtschwerarbeits-Beitrag für den Nachtschwerarbeitsmonat Juni 2026 mit einer allgemeinen Beitragsgrundlage
    von 3.000 Euro und einer Sonderzahlung von 1.000 Euro 80 Euro? **Antwort:** Nein, 152 Euro: Für Beitragszeiträume ab Jänner 2020 gelten 3,8 vH
    (Verordnung BGBl. II Nr. 373/2019); die 80 Euro ergäben sich aus den 2 vH im Wortlaut des Art. XI Abs. 3. Stand: 23. 12. 2026, keine spätere
    Verordnung gefunden. -/
theorem frage_nachtschwerarbeitsbeitrag :
    beitragImZeitraum 2026 true 300000 100000 = some (15200 * 1000) ∧
    beitragMonat true satzGesetz 300000 100000 = some (8000 * 1000) := by
  decide

/-! ## Sonderruhegeld -/

open NSchG.Sonderruhegeld in
/-- **Frage:** Ich bin eine Frau, 52 Jahre alt, habe in den letzten 360 Kalendermonaten 180 Monate mit Nachtschwerarbeits-Beitrag
    und gehe keiner Erwerbstätigkeit nach. Habe ich Anspruch auf Sonderruhegeld? Und wenn ich 51 bin, oder nur 179 solche
    Monate hätte? **Antwort:** Ja, mit 52 Jahren und 180 Monaten (die Hälfte von 360): Alter und Wartezeit sind erfüllt
    (Art. X Abs. 1). Nein mit 51 Jahren, und nein mit 179 Monaten, wenn auch insgesamt weniger als 240 Beitragsmonate vorliegen.
    Ein Mann braucht 57 Jahre: mit 56 nein, mit 57 ja. Die Altersgrenzen sind die des Wortlauts von Art. X Abs. 1; die schrittweise
    Anhebung der Frauen-Altersgrenzen nennt das Sonderruhegeld nicht. -/
theorem frage_sonderruhegeld_frau :
    anspruch { geschlecht := .frau, alterJahre := 52, beitragsmonate360 := 180, beitragsmonateGesamt := 180,
               erwerbstaetig := false, einkommenCent := 0, grenzeCent := 55110 } = true ∧
    anspruch { geschlecht := .frau, alterJahre := 51, beitragsmonate360 := 180, beitragsmonateGesamt := 180,
               erwerbstaetig := false, einkommenCent := 0, grenzeCent := 55110 } = false ∧
    anspruch { geschlecht := .frau, alterJahre := 52, beitragsmonate360 := 179, beitragsmonateGesamt := 179,
               erwerbstaetig := false, einkommenCent := 0, grenzeCent := 55110 } = false ∧
    anspruch { geschlecht := .mann, alterJahre := 56, beitragsmonate360 := 180, beitragsmonateGesamt := 180,
               erwerbstaetig := false, einkommenCent := 0, grenzeCent := 55110 } = false ∧
    anspruch { geschlecht := .mann, alterJahre := 57, beitragsmonate360 := 180, beitragsmonateGesamt := 180,
               erwerbstaetig := false, einkommenCent := 0, grenzeCent := 55110 } = true := by
  decide

end AustrianLawLean.Fragen.Nachtschwerarbeit
