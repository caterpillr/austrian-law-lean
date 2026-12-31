import AustrianLawLean.GSVG.Beitragsgrundlage
import AustrianLawLean.GSVG.Faelligkeit
import AustrianLawLean.GSVG.Mehrfachversicherung
import AustrianLawLean.GSVG.Eintreibung

/-!
# Fragen: Beiträge zahlen als Selbständige

Beispielfragen an die Module zu den §§ 25 bis 40 GSVG. Die Antworten gelten im Modell (siehe Dateikopf der Module; Lesarten sind
dort ausgewiesen), Stand 31.12.2026. Keine Rechtsauskunft. Siehe README.
-/

/-! ## Vorläufige Beiträge und Nachzahlung -/

open AustrianLawLean.GSVG.Beitragsgrundlage in
/-- **Frage:** Ich habe in Österreich ein Gewerbe und verdiene 2026 viel weniger als 2023. Kann ich meine vorläufigen Beiträge
    für 2026 senken lassen?
    **Antwort:** Ja, auf Antrag bis Jahresende, wenn Sie glaubhaft machen, dass die Einkünfte wesentlich abweichen, und die Senkung nach
    Ihren wirtschaftlichen Verhältnissen gerechtfertigt ist. Unter die Mindestbeitragsgrundlage geht es nicht (§ 25a Abs 5 GSVG). -/
theorem AustrianLawLean.Fragen.GewerblichBeitraege.frage_gsvg_herabsetzung :
    aenderungZulaessig true true .ja .ja = .ja ∧ aenderungZulaessig false true .ja .ja = .nein ∧
    aenderungZulaessig true true .ja .nein = .nein ∧ aenderung mindest2026 hbgMonat2026 100 = mindest2026 ∧
    aenderungsAntragRechtzeitig 2026 ⟨2026, 12, 31⟩ = .ja := by
  decide +kernel

open AustrianLawLean.GSVG.Faelligkeit in
/-- **Frage:** Die Sozialversicherung der Selbständigen in Österreich schreibt mir nach dem Steuerbescheid hohe Nachzahlungen vor.
    Muss ich alles auf einmal zahlen?
    **Antwort:** Nein, solange Ihre Versicherung läuft, ist die Nachzahlung im folgenden Jahr in vier Raten zu zahlen. In den ersten
    drei Jahren Ihrer ersten Versicherung kann man bis 31. März zwölf Raten auf drei Jahre beantragen, soweit die wirtschaftlichen Verhältnisse das
    rechtfertigen (§ 35 Abs 3 GSVG). -/
theorem AustrianLawLean.Fragen.GewerblichBeitraege.frage_gsvg_raten :
    teilbetraege 4 false .ja .ja = some 4 ∧ teilbetraege 2 true .ja .ja = some 12 ∧ teilbetraege 4 true .ja .ja = some 4 ∧
    ratenAntragRechtzeitig 2026 ⟨2027, 3, 31⟩ = .ja := by
  decide +kernel

open AustrianLawLean.GSVG.Faelligkeit in
/-- **Frage:** Ich zahle meine Beiträge in Österreich ein paar Tage zu spät. Kommen sofort Verzugszinsen dazu?
    **Antwort:** Nein, erst wenn nicht binnen 15 Tagen ab Fälligkeit und auch nicht in den drei Tagen danach gezahlt wird. Der Zinssatz
    ist der Basiszinssatz vom 31. Oktober des Vorjahres plus vier Prozentpunkte (§ 35 Abs 5 GSVG). -/
theorem AustrianLawLean.Fragen.GewerblichBeitraege.frage_gsvg_verzug :
    verzugsfolgenlos ⟨2027, 5, 31⟩ ⟨2027, 6, 18⟩ = .ja ∧ verzugsfolgenlos ⟨2027, 5, 31⟩ ⟨2027, 6, 19⟩ = .nein ∧
    zinssatzBp 2027 (fun d => if d = ⟨2026, 10, 31⟩ then some 150 else none) = some 550 := by
  decide +kernel

open AustrianLawLean.GSVG.Faelligkeit in
/-- **Frage:** Erst mein Steuerbescheid zeigt, dass ich als Neue Selbständige in Österreich versicherungspflichtig war. Kostet das
    mehr als die normalen Beiträge?
    **Antwort:** Ja, meist kommt ein Zuschlag von 9,3 Prozent dazu. Er entfällt, wenn Sie das binnen acht Wochen ab Ausstellung des
    Bescheids melden oder einen Antrag nach § 3 Abs 1 Z 2 gestellt haben (§ 35 Abs 6 GSVG). -/
theorem AustrianLawLean.Fragen.GewerblichBeitraege.frage_gsvg_zuschlag :
    zuschlagPflicht true false ⟨2027, 3, 1⟩ none = .ja ∧
    zuschlagPflicht true false ⟨2027, 3, 1⟩ (some ⟨2027, 4, 26⟩) = .nein ∧
    zuschlagPflicht true true ⟨2027, 3, 1⟩ none = .nein := by
  decide +kernel

/-! ## Verjährung und Doppelversicherung -/

open AustrianLawLean.GSVG.Eintreibung in
/-- **Frage:** Kann die Sozialversicherung der Selbständigen in Österreich Beiträge noch nach vielen Jahren von mir verlangen?
    **Antwort:** Das hängt von den Angaben ab: Das Recht, sie festzustellen, verjährt drei Jahre ab Fälligkeit, bei schuldhaft
    unterlassener Meldung oder erkennbar falschen Angaben fünf. Eine Maßnahme der Versicherung, von der Sie erfahren, unterbricht die
    Frist. Festgestellte Schulden verjähren zwei Jahre nach der Verständigung, wenn nichts die Frist unterbricht oder hemmt (§ 40 GSVG). -/
theorem AustrianLawLean.Fragen.GewerblichBeitraege.frage_gsvg_verjaehrung :
    feststellungsJahre .ordnungsgemaess = some 3 ∧ feststellungsJahre (.unterlassen .ja) = some 5 ∧
    feststellungsJahre (.unrichtig .ja) = some 5 ∧ feststellungsJahre (.unrichtig .nein) = some 3 ∧
    feststellungNochMoeglich (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2023, 5, 31⟩ .ordnungsgemaess
      (some ⟨2026, 3, 1⟩) none ⟨2027, 6, 30⟩ = .ja ∧
    einforderungNochMoeglich (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) true ⟨2025, 5, 7⟩ none none false
      ⟨2027, 6, 1⟩ = .nein := by
  decide +kernel

open AustrianLawLean.GSVG.Mehrfachversicherung in
/-- **Frage:** Ich bin in Österreich angestellt und nebenbei selbständig. Zahle ich auf beides zusammen unbegrenzt
    Krankenversicherungsbeiträge?
    **Antwort:** Nein, die Krankenversicherungsbeiträge sind je Jahr durch die Höchstbeitragsgrundlage begrenzt. Die vorläufige
    Grundlage aus der Selbständigkeit wird so gedeckelt, dass alle Grundlagen zusammen die Grenze voraussichtlich nicht
    überschreiten. Wurde doch zu viel gezahlt, bekommen Sie den von Ihnen getragenen Teil zurück, bis 30. Juni nach dem Jahr der
    vollständigen Zahlung (§§ 35b, 36 GSVG). -/
theorem AustrianLawLean.Fragen.GewerblichBeitraege.frage_gsvg_doppelt :
    differenzKv true false 12 808500 9702000 3000000 = 0 ∧ erstattung 12 808500 9702100 680 = 68000 ∧
    erstattung 12 808500 9702000 680 = 0 ∧ erstattungBis 2027 = ⟨2028, 6, 30⟩ := by
  decide
