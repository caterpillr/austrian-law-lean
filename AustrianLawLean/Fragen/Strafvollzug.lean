import AustrianLawLean.StVG.BedingteEntlassung
import AustrianLawLean.StVG.Hausarrest
import AustrianLawLean.StVG.Ausgang
import AustrianLawLean.StVG.Arbeitsverguetung
import AustrianLawLean.BewHG.Anordnung

/-!
# Fragen: Strafvollzug und Bewährungshilfe

Beispielfragen an die Module von AP 154 (Strafvollzugsgesetz, Bewährungshilfegesetz, §§ 46, 48, 50 und 52 StGB). Die Antworten gelten im Modell (siehe Dateikopf der Module). Wertungen des Gerichts
(Prognose, Missbrauchsgefahr, „geeignete“ Unterkunft) sind in den Fragen als gegeben angenommen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Strafvollzug

/-! ## Bedingte Entlassung: Zeit -/

open AustrianLawLean.AVG.Fristen AustrianLawLean.StVG.Strafzeit AustrianLawLean.StVG.BedingteEntlassung in
/-- **Frage:** Ich habe am 4. Jänner 2027 eine Freiheitsstrafe von fünf Monaten angetreten. Die Hälfte ist am 21. März 2027 vorbei. Kann ich dann schon bedingt entlassen werden, wenn die
    Prognose günstig ist? **Antwort:** Nein, nach § 46 Abs 1 StGB müssen mindestens drei Monate verbüßt sein; die Hälfte allein genügt nicht. Im Modell ist die zeitliche Voraussetzung am 4. April 2027
    erfüllt (90 Tage, drei Monate ab dem 4. Jänner, Lesart der Monatsrechnung); davor ist die bedingte Entlassung zeitlich nicht möglich, danach bei günstiger Prognose zu bewilligen. -/
theorem frage_kurze_strafe_bedingte_entlassung :
    let v : Vollzug := { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 5 } }
    pruefe v (tagNr 2027 3 21) true = .zeitNichtErreicht ∧ pruefe v (tagNr 2027 4 4) true = .bedingtNachzusehen := by
  decide

/-! ## Hausarrest: Höchstdauer -/

open AustrianLawLean.StVG.Strafzeit AustrianLawLean.StVG.Hausarrest in
/-- **Frage:** Ich habe wegen Betrugs eine Freiheitsstrafe zu verbüßen, bei der ich auch bei einer erwarteten bedingten Entlassung noch 24 Monate und einen Tag zu verbüßen hätte; ich habe Wohnung, Arbeit, Einkommen und
    Versicherung, die Mitbewohner stimmen zu. Kann ich den Strafvollzug im elektronisch überwachten Hausarrest beantragen? **Antwort:** Nein, die zu verbüßende oder noch zu verbüßende Strafzeit darf 24 Monate
    nicht übersteigen (§ 156c Abs 1 Z 1 StVG); bei 24 Monaten wäre er zu bewilligen. Eine längere verhängte Strafe schadet nicht, wenn der Rest nach der voraussichtlichen bedingten Entlassung die Grenze nicht übersteigt
    (§ 156c Abs 1 Z 1 mit § 145 Abs 2 StVG sinngemäß); das rechnet das Modell nicht, es nimmt die voraussichtlich zu verbüßende Strafzeit als gegeben. Bei Verurteilungen nach den Listen der Z 1 (etwa §§ 75, 76 StGB)
    liegt die Grenze bei zwölf Monaten. -/
theorem frage_hausarrest_24_monate :
    pruefe { antragBeispiel with strafzeit := { monate := 24, tage := 1 } } = .nichtZuBewilligen .strafzeit ∧
    pruefe { antragBeispiel with strafzeit := { monate := 24 } } = .zuBewilligen := by
  decide

/-! ## Strafunterbrechung: Begräbnis -/

open AustrianLawLean.AVG.Fristen AustrianLawLean.StVG.Strafzeit AustrianLawLean.StVG.Ausgang in
/-- **Frage:** Mein Vater wird begraben; ich verbüße seit 4. Jänner 2027 eine Strafe von 18 Monaten (am 5. Oktober 2027 sind 274 Tage verbüßt, ich bin nicht besonders gefährlich, eine Unterkunft ist
    gesichert). Bekomme ich dafür eine Unterbrechung des Strafvollzugs für neun Tage? **Antwort:** Nein, eine Unterbrechung aus diesem Anlass darf höchstens acht Tage dauern (§ 99 Abs 1 StVG); sieben Tage
    wären zu gewähren. Die Zeit der Unterbrechung wird in die Strafzeit eingerechnet; nur wenn sie widerrufen wird oder ich die Strafe nicht rechtzeitig
    wieder antrete, zählt die außerhalb der Strafhaft verbrachte Zeit nicht (§ 99 Abs 4 StVG, `nachUnterbrechung`). -/
theorem frage_begraebnis_unterbrechung :
    let v : Vollzug := { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 18 } }
    unterbrechung v (tagNr 2027 10 5) .begraebnis false 9 true = .dauerZuLang ∧
    unterbrechung v (tagNr 2027 10 5) .begraebnis false 7 true = .zuGewaehren := by
  decide

/-! ## Arbeitsvergütung: was bleibt -/

open AustrianLawLean.StVG.Arbeitsverguetung in
/-- **Frage:** Ich arbeite in der Justizanstalt im Monat 160 Stunden (9 600 Minuten) in leichter Hilfsarbeit. Bleibt mir von der Arbeitsvergütung nur ein Viertel? **Antwort:** Ja, höchstens: Von der Vergütung
    (7,79 Euro je Stunde nach § 52 Abs 1 StVG in der Fassung seit 1. Juli 2026, das sind 1 246,40 Euro) werden 75 vH als Vollzugskostenbeitrag abgezogen (§ 32 Abs 2 StVG, 934,80 Euro), von dem Rest geht noch der
    Anteil am Arbeitslosenversicherungsbeitrag ab (hier mit null angenommen); den Rest bekomme ich je zur Hälfte als Hausgeld (155,80 Euro, damit kann ich einkaufen) und als Rücklage (155,80 Euro, die
    bekomme ich bei der Entlassung; § 54 Abs 1 StVG). Die Verordnung BGBl. II Nr. 340/2025 nennt für 2026 höhere Stundensätze (8,15 Euro für leichte Hilfsarbeiten); die Materialien zur Novelle BGBl. I Nr. 43/2026
    wollen diese Beträge nicht mehr gelten lassen, entschieden ist das Verhältnis von Gesetz und Verordnung aber nicht: Lesart (siehe Dateikopf von `StVG.Arbeitsverguetung`). -/
theorem frage_arbeitsverguetung_viertel :
    verguetungCent .leichteHilfsarbeit 9600 = 124640 ∧ (abrechnung 124640 0).kostenbeitrag = 93480 ∧
    (abrechnung 124640 0).hausgeld = 15580 ∧ (abrechnung 124640 0).ruecklage = 15580 := by
  decide

/-! ## Bewährungshilfe: Anordnung -/

open AustrianLawLean.StVG.Strafzeit AustrianLawLean.BewHG.Anordnung in
/-- **Frage:** Ich werde nach drei von sechs Jahren Freiheitsstrafe (zwei Drittel sind noch nicht erreicht) bedingt entlassen; das Gericht hält mich für unbedenklich. Kann es von der Bewährungshilfe absehen?
    **Antwort:** Nein, bei einer mehr als fünfjährigen Freiheitsstrafe ist Bewährungshilfe stets anzuordnen (§ 50 Abs 2 Z 3 StGB), zumindest für das erste Jahr nach der Entlassung (Abs 3); ein Absehen kennt das Gesetz nur
    in den Fällen der Z 1 bis 2 (Entlassung vor zwei Dritteln, Tat vor dem 21. Lebensjahr), und selbst dort nur, wenn das Gericht annimmt, dass ich auch ohne Anordnung keine weiteren strafbaren Handlungen begehe. Wer
    gleichzeitig Z 1 und Z 3 erfüllt, fällt im Modell unter die strengere Regel (Lesart). -/
theorem frage_bewaehrungshilfe_ueber_fuenf_jahre :
    let e : Entlassung := { strafe := .zeitlich { monate := 72 }, vorZweiDrittel := true }
    anordnung e true false = .anzuordnen ∧ pflicht e = .stets := by
  decide

end AustrianLawLean.Fragen.Strafvollzug
