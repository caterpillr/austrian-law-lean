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
    **Antwort:** Nein, wenn keine Ausnahme nach Art. 25 lit. b der Verordnung (EG) Nr. 436/2009 vorliegt. Bei 60 Litern oder
    weniger genügt ein Geschäftspapier wie eine Rechnung oder ein Lieferschein (§ 2 Abs 2 Weingesetz-Formularverordnung). -/
theorem frage_sechzig_liter_kein_begleitpapier :
    begleitdokument 60 true true false false = .geschaeftspapier := by
  decide +kernel

/-- **Frage:** Sie liefern Wein in Behältnissen von je 100 Litern von Ihrem Betrieb in Österreich nach Deutschland. Brauchen Sie eine Transportbescheinigung?
    **Antwort:** Nein, ein Begleitpapier genügt (§ 2 Abs 1 Z 1 Weingesetz-Formularverordnung). Eine Transportbescheinigung
    braucht es nur, wenn die Fahrt in Österreich beginnt und endet. Das gilt nicht, wenn Sie Dokumente nach den EWG-Verordnungen
    über die Steueraussetzung verwenden (§ 2 Abs 4). -/
theorem frage_export_begleitpapier :
    begleitdokument 100 true false false false = .begleitpapier := by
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

/-- **Frage:** Ihr Betrieb in Österreich hat am 16. Dezember 2027 noch kein Stammdatenerhebungsblatt bei der Gemeinde abgegeben. Ist das zu spät?
    **Antwort:** Ja, das ist zu spät. Das Blatt ist bis zum 15. Dezember abzugeben, auch wenn sich nichts geändert hat
    (§ 9 Weingesetz-Formularverordnung). Der 16. Dezember 2027 ist ein Donnerstag, auf ihn verschiebt sich nichts. -/
theorem frage_stammdaten_zu_spaet :
    stammdatenAusgang 2027 ⟨2027, 12, 16⟩ = .verspaetet := by
  decide +kernel

/-- **Frage:** Ihr österreichischer Prädikatswein hat 10 g/l vorhandenen Alkohol, 2 g/l Gesamtzucker, 6 g/l titrierbare Säure und 20 g/l zuckersäurefreier Extrakt.
    Welchen Brennwert müssen Sie ausweisen?
    **Antwort:** Das ist offen. Für Prädikatswein verlangt die Kontrollverordnung den Brennwert auf der Basis des Glyceringehalts,
    nennt aber keine Formel (§ 1 Abs 6 Weingesetz-Kontrollverordnung). Die Formel des § 1 Abs 5 nennt Prädikatswein nicht. -/
theorem frage_praedikat_brennwert_offen :
    brennwertAm ⟨2027, 1, 1⟩ .praedikatswein 10 2 6 20 = none := by
  decide +kernel

/-- **Frage:** Ihr österreichischer Qualitätswein hat 10 g/l vorhandenen Alkohol, 2 g/l Gesamtzucker, 6 g/l titrierbare Säure und 20 g/l zuckersäurefreier Extrakt.
    Müssen Sie den Brennwert bei der Prüfnummer ausweisen?
    **Antwort:** Ja, wenn der Wein bei der systematischen Kontrolle für die Prüfnummer untersucht wird (§ 1 Abs 4 und 5
    Weingesetz-Kontrollverordnung). Dann gilt die Formel des § 1 Abs 5 ab dem 17. September 2024: 11,6154 kcal je
    100 ml. Der Text nennt keine Rundung, der Wert ist deshalb genau angegeben. -/
theorem frage_qualitaetswein_brennwert :
    brennwertAm ⟨2027, 1, 1⟩ .qualitaetswein 10 2 6 20 = some (58077 / 5000) := by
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
