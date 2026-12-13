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
    wenig. -/
theorem frage_nachtarbeit_sechs_stunden :
    nachtarbeit (22 * 60) 480 .nein = .ja ∧ nachtarbeit 1 360 .nein = .nein := by
  decide +kernel

open NSchG.Begriffe in
/-- **Frage:** Ich arbeite in einem Tiefkühllager bei minus 21 Grad, überwiegend im Kühlraum, in der Nachtschicht von 22 bis 6 Uhr.
    Ist das Nachtschwerarbeit? **Antwort:** Nein, jedenfalls nicht nach der Temperatur: Der Kühlraum muss „niedriger als –21
    Grad Celsius“ haben (Art. VII Abs. 2 Z 3), bei genau –21 Grad ist die Temperatur nicht erfüllt, bei –22 Grad schon. Ein
    „ständiger Wechsel“ zwischen Kühlraum und Arbeitsräumen, hier nicht angegeben, wäre eine andere Möglichkeit; ob er auch ohne
    die Temperatur unter –21 Grad genügt, ist im Wortlaut nicht eindeutig (zwei Lesarten im Modell). -/
theorem frage_kuehlraum_grenze :
    kuehlraumTemperaturZ3 (-21) = false ∧ kuehlraumTemperaturZ3 (-22) = true ∧
    kuehlraumEng true (kuehlraumTemperaturZ3 (-21)) false = false ∧
    kuehlraumWeit true (kuehlraumTemperaturZ3 (-21)) false = false := by
  decide

/-! ## Nachtschwerarbeitsmonate und Beitrag -/

open NSchG.Monat in
/-- **Frage:** Im Vormonat habe ich an 7 Tagen Nachtschwerarbeit geleistet, in diesem Monat nur an 5. Ist dieser Monat ein
    Nachtschwerarbeitsmonat? Und wenn ich im Vormonat nur an 6 Tagen war? **Antwort:** Ja, mit 7 und 5 Tagen: Zusammen sind
    es zwölf Tage in diesem und dem unmittelbar vorangegangenen Kalendermonat (Art. XI Abs. 6). Nein, mit 6 und 5: elf Tage
    genügen nicht, und die Achtzehn-Tage-Regel braucht 18 Tage in drei Monaten. Annahme: pflichtversichert, in den zwei Monaten davor
    keine Nachtschwerarbeitstage (mit 7 Tagen im zweiten Monat davor wären es 18 Tage in drei Monaten und der Monat zählte), kein
    Durchrechnungszeitraum über drei Monate, kein Ausfall nur wegen des Monatsrandes. -/
theorem frage_nachtschwerarbeitsmonat :
    nachtschwerarbeitsmonat true false false ⟨5, 7, 0, 0, 0, 0⟩ = true ∧
    nachtschwerarbeitsmonat true false false ⟨5, 6, 0, 0, 0, 0⟩ = false := by
  decide

open NSchG.Monat in
/-- **Frage:** Mein Dienstgeber muss für mich einen Nachtschwerarbeits-Beitrag leisten. Wie hoch ist er bei einer allgemeinen
    Beitragsgrundlage von 3.000 Euro und einer Sonderzahlung von 1.000 Euro in einem Nachtschwerarbeitsmonat?
    **Antwort:** 80 Euro: 2 vH von 4.000 Euro (Art. XI Abs. 3; der Beitrag ist auch von den Sonderzahlungen zu entrichten).
    Ob der Satz im betreffenden Jahr 2 vH beträgt oder durch Verordnung (Art. XI Abs. 5) geändert wurde, ist nicht geprüft. -/
theorem frage_nachtschwerarbeitsbeitrag :
    beitragMonat true satzGesetz 300000 100000 / 100 = 8000 := by
  decide

open NSchG.Monat in
/-- **Frage:** Bis wann muss mein Dienstgeber meine Nachtschwerarbeit des vergangenen Monats melden, drei Tage nach Monatsende?
    **Antwort:** Offen. Art. VIII Abs. 2 lit. b verweist auf „die im § 33 Abs. 1 des Allgemeinen Sozialversicherungsgesetzes
    festgesetzte Frist von drei Tagen“, die dort in der heutigen Fassung nicht (mehr) steht; das Modell nennt keine Frist. -/
theorem frage_meldefrist : meldefrist 12 = .nichtBestimmbar := by
  decide

/-! ## Sonderruhegeld -/

open NSchG.Sonderruhegeld in
/-- **Frage:** Ich bin eine Frau, 52 Jahre alt, habe in den letzten 360 Kalendermonaten 180 Monate mit Nachtschwerarbeits-Beitrag
    und gehe keiner Erwerbstätigkeit nach. Habe ich Anspruch auf Sonderruhegeld? Und wenn ich 51 bin, oder nur 179 solche
    Monate hätte? **Antwort:** Ja, mit 52 Jahren und 180 Monaten (die Hälfte von 360): Alter und Wartezeit sind erfüllt
    (Art. X Abs. 1). Nein mit 51 Jahren, und nein mit 179 Monaten, wenn auch insgesamt weniger als 240 Beitragsmonate vorliegen.
    Ein Mann braucht 57 Jahre. -/
theorem frage_sonderruhegeld_frau :
    anspruch { geschlecht := .frau, alterJahre := 52, beitragsmonate360 := 180, beitragsmonateGesamt := 180,
               erwerbstaetig := false, einkommenCent := 0, grenzeCent := 55110 } = true ∧
    anspruch { geschlecht := .frau, alterJahre := 51, beitragsmonate360 := 180, beitragsmonateGesamt := 180,
               erwerbstaetig := false, einkommenCent := 0, grenzeCent := 55110 } = false ∧
    anspruch { geschlecht := .frau, alterJahre := 52, beitragsmonate360 := 179, beitragsmonateGesamt := 179,
               erwerbstaetig := false, einkommenCent := 0, grenzeCent := 55110 } = false ∧
    anspruch { geschlecht := .mann, alterJahre := 56, beitragsmonate360 := 180, beitragsmonateGesamt := 180,
               erwerbstaetig := false, einkommenCent := 0, grenzeCent := 55110 } = false := by
  decide

end AustrianLawLean.Fragen.Nachtschwerarbeit
