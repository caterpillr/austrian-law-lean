import AustrianLawLean.WeinGFormularV.Formblaetter
import AustrianLawLean.WeinGKontrollV.Kontrolle

/-!
# Fragen: Weingesetz-Formularverordnung und Weingesetz-Kontrollverordnung

Beispielfragen an `WeinGFormularV/Formblaetter.lean` und `WeinGKontrollV/Kontrolle.lean` (Formblätter, Begleitpapier,
Wochen- und Jahresfristen, Aufbewahrung; Brennwert und Einspruchsfrist). Wo der Text schweigt oder eine Ausnahme offen
bleibt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WeinVerordnungen

open AustrianLawLean.WeinGFormularV.Formblaetter
open AustrianLawLean.WeinGKontrollV.Kontrolle

/-- **Frage:** Sie bringen Wein in Behältnissen von je 60 Litern aus Ihrem Weingarten in Ihren Keller in Österreich. Brauchen Sie ein Begleitpapier?
    **Antwort:** Nach der österreichischen Formularverordnung nein: bis 60 Liter genügt eine Rechnung, ein Lieferschein oder eine andere
    kaufmännische Unterlage (§ 2 Abs 2). Die Verordnung stützt sich aber auf aufgehobenes EU-Recht. Was das neue EU-Recht dazu
    verlangt, ist hier nicht geprüft, fragen Sie im Zweifel beim Bundeskellereiinspektor nach. -/
theorem frage_sechzig_liter_kein_begleitpapier :
    begleitdokument 60 true true false false .nein = .geschaeftspapier ∧
    begleitdokument 60 true true false false .offen = .offen := by
  decide +kernel

/-- **Frage:** Sie liefern Wein in Behältnissen von je 100 Litern von Ihrem Betrieb in Österreich nach Deutschland, ohne dass das Eigentum wechselt. Brauchen Sie eine Transportbescheinigung?
    **Antwort:** Nach der österreichischen Verordnung nein, ein Begleitpapier genügt (§ 2 Abs 1), außer Sie verwenden die
    EU-Dokumente für die Steueraussetzung (§ 2 Abs 4). Verständigen Sie mindestens drei Tage vor dem Versand den zuständigen
    Bundeskellereiinspektor. Schicken Sie ihm innerhalb einer Woche ab Versand eine Kopie des Begleitpapiers (§ 4 Abs 4). Die
    Verordnung stützt sich auf aufgehobenes EU-Recht; was das neue verlangt, ist hier nicht geprüft. -/
theorem frage_export_begleitpapier :
    begleitdokument 100 true false false false .nein = .begleitpapier ∧
    begleitdokument 100 true false false false .offen = .offen ∧
    vorlaufEingehalten ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ = true ∧ vorlaufEingehalten ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ = false := by
  decide +kernel

/-- **Frage:** Sie haben in Österreich am Samstag, 2. Jänner 2027, Weinbauerzeugnisse als inländischer Empfänger erhalten. Dürfen Sie
    die Kopie des Begleitpapiers am Montag, 11. Jänner 2027, schicken?
    **Antwort:** Das ist offen. Die Frist von einer Woche endet am Samstag, 9. Jänner 2027 (§ 4 Abs 3). Ob sie auf den Montag
    rückt, sagt die Verordnung nicht. Am Dienstag, 12. Jänner 2027, ist die Kopie zu spät. -/
theorem frage_wochenfrist_wochenende :
    wochenfristAusgang ⟨2027, 1, 2⟩ ⟨2027, 1, 11⟩ = .offen ∧
    wochenfristAusgang ⟨2027, 1, 2⟩ ⟨2027, 1, 12⟩ = .verspaetet := by
  decide +kernel

/-- **Frage:** Sie haben in Österreich im Jahr 2027 Formblätter für Transportbescheinigungen ausgegeben. Dürfen Sie die Formblätter am
    31. Dezember 2034 vernichten?
    **Antwort:** Nein. Die Formblätter sind nach dem Ende des Kalenderjahres der Ausgabe mindestens sieben Jahre aufzubewahren
    (§ 4 Abs 8 Weingesetz-Formularverordnung). Ab dem 1. Jänner 2035 steht die Pflicht der Vernichtung nicht mehr entgegen. -/
theorem frage_aufbewahrung_vernichtung :
    aufbewahrungStehtNichtEntgegen ⟨2027, 6, 1⟩ ⟨2034, 12, 31⟩ = .nein ∧
    aufbewahrungStehtNichtEntgegen ⟨2027, 6, 1⟩ ⟨2035, 1, 2⟩ = .ja := by
  decide +kernel

/-- **Frage:** Ihr Weinbaubetrieb in Österreich hat am 16. Dezember 2027 das Stammdatenerhebungsblatt weder bei der Gemeinde abgegeben
    noch über die Weindatenbank übermittelt. Ist das zu spät?
    **Antwort:** Ja, das ist zu spät. Das Blatt ist bis zum 15. Dezember abzugeben oder zu übermitteln, auch wenn sich nichts geändert hat
    (§ 9 Weingesetz-Formularverordnung). Der 16. Dezember 2027 ist ein Donnerstag, auf ihn verschiebt sich nichts. -/
theorem frage_stammdaten_zu_spaet :
    stammdatenAusgang 2027 ⟨2027, 12, 16⟩ = .verspaetet := by
  decide +kernel

/-- **Frage:** Ihr österreichischer Prädikatswein hat 100 g/l vorhandenen Alkohol, 2 g/l Gesamtzucker, 6 g/l titrierbare Säure und 20 g/l zuckersäurefreier Extrakt.
    Welchen Brennwert müssen Sie ausweisen?
    **Antwort:** Das ist offen. Für Prädikatswein verlangt die Kontrollverordnung den Brennwert auf der Basis des Glyceringehalts,
    nennt aber keine Formel (§ 1 Abs 6 Weingesetz-Kontrollverordnung). Die Formel des § 1 Abs 5 nennt Prädikatswein nicht. -/
theorem frage_praedikat_brennwert_offen :
    brennwertAm ⟨2027, 1, 1⟩ .praedikatswein 100 2 6 20 = none := by
  decide +kernel

/-- **Frage:** Ihr österreichischer Qualitätswein hat 100 g/l vorhandenen Alkohol, 2 g/l Gesamtzucker, 6 g/l titrierbare Säure und 20 g/l zuckersäurefreier Extrakt.
    Müssen Sie den Brennwert bei der Prüfnummer ausweisen?
    **Antwort:** Ja, wenn der Wein bei der systematischen Kontrolle für die Prüfnummer untersucht wird (§ 1 Abs 4 und 5
    Weingesetz-Kontrollverordnung). Dann gilt die Formel des § 1 Abs 5 ab dem 17. September 2024: 73,9944 kcal je
    100 ml. Der Text nennt keine Rundung, der Wert ist deshalb genau angegeben. -/
theorem frage_qualitaetswein_brennwert :
    brennwertAm ⟨2027, 1, 1⟩ .qualitaetswein 100 2 6 20 = some (92493 / 1250) := by
  decide +kernel

/-- **Frage:** Die Fachpublikation mit einem Schutzantrag für einen österreichischen Wein ist am 1. März 2027 erschienen. Dürfen Sie am 4. Mai 2027 noch
    Einspruch erheben?
    **Antwort:** Nein. Die Frist von zwei Monaten (§ 5 Abs 4 Weingesetz-Kontrollverordnung) endet am Samstag, 1. Mai 2027. Am
    3. Mai 2027 ist das offen, weil die Verordnung nicht sagt, ob die Frist auf den nächsten Werktag rückt. -/
theorem frage_einspruch_spaet :
    einspruchAusgang ⟨2027, 3, 1⟩ ⟨2027, 5, 4⟩ = .verspaetet ∧
    einspruchAusgang ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.WeinVerordnungen
