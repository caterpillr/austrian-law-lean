import AustrianLawLean.GrStG.Steuer
import AustrianLawLean.GrStG.Befreiung
import AustrianLawLean.GebG.Mietvertrag

/-!
# Fragen: Grundsteuer und Mietvertragsgebühr

Beispielfragen an die Module von AP 64. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Grundsteuer

/-! ## Grundsteuer -/

open AustrianLawLean.GrStG.Steuer in
/-- **Frage:** Mein Einfamilienhaus hat einen Einheitswert von 50 000 Euro, die Gemeinde hat einen
    Hebesatz von 500 Prozent. Zahle ich im Jahr 436,10 Euro Grundsteuer?
    **Antwort:** Ja, im Modell: Der Steuermessbetrag beträgt 87,22 Euro (ermäßigte Steuermesszahlen für
    Einfamilienhäuser nach § 19 Z 2 lit a GrStG) und der Jahresbetrag davon 500 Prozent (§ 27 GrStG).
    Der Einheitswert und der Hebesatz sind Eingaben; ob Ihre Gemeinde 500 Prozent verlangt, steht nicht im
    Modell. -/
theorem frage_einfamilienhaus :
    grundsteuer .einfamilienhaus 5000000 500 = some 43610 := by
  decide

open AustrianLawLean.GrStG.Befreiung in
/-- **Frage:** Unser Sportverein hat ein Grundstück mit Sportplatz, betreibt aber gewerbsmäßig Berufssport.
    Sind wir von der Grundsteuer befreit?
    **Antwort:** Nein. Vereine, die den Sport gewerbsmäßig betreiben (Berufssport), sind nach § 2 Z 4 lit b
    GrStG nicht begünstigt; das Modell gibt „Tatbestand nicht erfüllt“ aus, nicht „befreit“. -/
theorem frage_berufssport :
    befreiung { grund := .sportverein true, unmittelbar := true, wohnzweck := false,
                wohnAusnahme := false, landForstGenutzt := false, landForstAusnahme := false,
                miteigentumSperrt := false, monate := 24 } = .keine .tatbestandNichtErfuellt := by
  decide

open AustrianLawLean.GrStG.Befreiung in
/-- **Frage:** Das Rote Kreuz nutzt unser Heim für seine Aufgaben, aber der Hausmeister wohnt dort mit seiner
    Familie. Gilt die Befreiung auch für diesen Teil?
    **Antwort:** Nein, im Modell. Grundbesitz, der Wohnzwecken dient, gilt nach § 3 Abs 1 GrStG nicht als für
    den begünstigten Zweck benutzt, solange keine der Ausnahmen des § 3 Abs 1 Z 1 bis 6 greift. Ist die
    Wohnung räumlich abgegrenzt, ist nach § 4 Abs 2 GrStG nur der für den Zweck benutzte Teil befreit
    (im Modell `mischnutzung`). -/
theorem frage_hausmeisterwohnung :
    befreiung { grund := .rotesKreuz, unmittelbar := true, wohnzweck := true,
                wohnAusnahme := false, landForstGenutzt := false, landForstAusnahme := false,
                miteigentumSperrt := false, monate := 24 } = .keine .wohnzweck := by
  decide

open AustrianLawLean.GrStG.Steuer AustrianLawLean.MRG.Mietvertrag in
/-- **Frage:** Ich vermiete eine Wohnung im Vollanwendungsbereich des MRG. Darf ich die Grundsteuer
    anteilig auf den Mieter überwälzen?
    **Antwort:** Ja, im Modell: Die laufenden öffentlichen Abgaben der Liegenschaft sind nach § 21 Abs 2
    MRG anteilig anrechenbar, außer wenn Landesrecht die Überwälzung verbietet. Die Aufteilung unter den
    Mietern steht nicht im Modell. -/
theorem frage_abwaelzung :
    abwaelzung .voll false = .nachMrg21 := by
  decide

/-! ## Mietvertragsgebühr -/

open AustrianLawLean.GebG.Mietvertrag in
/-- **Frage:** Ich miete eine Wohnung zu 800 Euro im Monat, unbefristet. Muss ich die Vertragsgebühr
    zahlen?
    **Antwort:** Nein, Verträge über die Miete von Wohnräumen sind nach § 33 Tarifpost 5 Abs 4 Z 1 GebG
    gebührenfrei, gleich wie hoch die Miete ist und wie lange der Vertrag läuft. -/
theorem frage_wohnung_gebuehrenfrei :
    gebuehr .wohnraum .unbestimmt 80000 0 = .befreit .wohnraum := by
  decide

open AustrianLawLean.GebG.Mietvertrag in
/-- **Frage:** Ich vermiete ein Geschäftslokal um 1 500 Euro im Monat auf fünf Jahre. Beträgt die
    Vertragsgebühr 900 Euro?
    **Antwort:** Ja, im Modell: Die Bemessungsgrundlage ist die Miete für die bestimmte Dauer, hier
    60 mal 1 500 Euro, also 90 000 Euro (höchstens das Achtzehnfache des Jahreswertes), davon ein Prozent
    (§ 33 Tarifpost 5 Abs 1 und 3 GebG). Der Vermieter berechnet die Gebühr selbst. -/
theorem frage_geschaeftslokal_fuenf_jahre :
    gebuehr .sonstig (.bestimmt 60) 150000 0 = .gebuehr 90000 := by
  decide

open AustrianLawLean.GebG.Mietvertrag in
/-- **Frage:** Wird die Gebühr billiger, wenn derselbe Mietvertrag über das Geschäftslokal unbefristet
    abgeschlossen wird?
    **Antwort:** Ja, bei diesem Beispiel: Bei unbestimmter Dauer ist der dreifache Jahreswert
    maßgeblich, also 54 000 Euro und 540 Euro Gebühr statt 900 Euro. Erst ab 36 Monaten bestimmter Dauer
    wäre die befristete Variante nicht mehr billiger. -/
theorem frage_unbefristet_billiger :
    gebuehr .sonstig .unbestimmt 150000 0 = .gebuehr 54000 ∧
    gebuehr .sonstig .unbestimmt 150000 0 ≠ gebuehr .sonstig (.bestimmt 60) 150000 0 := by
  decide

end AustrianLawLean.Fragen.Grundsteuer
