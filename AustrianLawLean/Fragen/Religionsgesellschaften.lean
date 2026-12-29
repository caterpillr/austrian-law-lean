import AustrianLawLean.BekenntnisgemeinschaftenG.Rechtspersoenlichkeit
import AustrianLawLean.AnerkennungG1874.Anerkennung

/-!
# Fragen: Religionsgesellschaften und religiöse Bekenntnisgemeinschaften

Beispielfragen an die Module `BekenntnisgemeinschaftenG.Rechtspersoenlichkeit` (Rechtspersönlichkeit nach dem Bundesgesetz, Austritt,
Aufhebung) und `AnerkennungG1874.Anerkennung` (gesetzliche Anerkennung nach dem Gesetz RGBl. Nr. 68/1874, Einwendungsfrist, Seelsorger).
Die Antworten gelten im Modell (Fassung vom 29. Dezember 2026, Zeitrechnung wie im Kopf der Module), mit den dort genannten Lesarten.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Religionsgesellschaften

open AustrianLawLean.Grundlagen AustrianLawLean.BekenntnisgemeinschaftenG AustrianLawLean.AnerkennungG1874

/-- **Frage:** Eine religiöse Bekenntnisgemeinschaft hat 17 999 Angehörige bei 9 000 000 Einwohnern Österreichs. Ihre Einnahmen dienen nur religiösen
Zwecken, und Grundeinstellung und Verhältnis zu den anerkannten Kirchen sind bejaht. Erfüllt sie § 11 insgesamt?
    **Antwort:** Nein. Zwei vom Tausend (2 vT) der Bevölkerung sind 18 000 Personen; mit einem Angehörigen weniger fehlt die Voraussetzung des § 11 Z 1 lit d, auch
    wenn alles andere erfüllt ist. Die Tatsache steht fest, deshalb ist das Ergebnis nein und nicht offen. -/
theorem frage_zwei_vermille_knapp :
    voraussetzungen11 ⟨2026, 12, 29⟩ ⟨⟨240, 120, 60⟩, ⟨false, 0, 0⟩, 17999, 9000000, true⟩ .ja .ja = .nein ∧
    voraussetzungen11 ⟨2026, 12, 29⟩ ⟨⟨240, 120, 60⟩, ⟨false, 0, 0⟩, 18000, 9000000, true⟩ .ja .ja = .ja := by
  decide

/-- **Frage:** Eine Bekenntnisgemeinschaft erfüllt die Zahlen, die Dauer und die Zweckbindung des § 11. Ob sie eine „positive Grundeinstellung gegenüber Gesellschaft
und Staat“ hat, ist nicht geprüft. Darf sie als anerkennungsfähig gelten?
    **Antwort:** Offen. Annahme: Z 4 (keine gesetzwidrige Störung) ist bejaht. § 11 Z 3 verlangt eine positive Grundeinstellung; das ist eine Wertung, die im
    Modell nicht entschieden ist. Ohne diese Wertung kann es kein „ja“ geben (`voraussetzungen11_ja_nur_mit_wertungen`). Ob die Gemeinschaft darüber hinaus
    anerkannt wird, entscheidet § 1 des Gesetzes von 1874 und ist hier nicht geprüft. -/
theorem frage_grundeinstellung_offen :
    voraussetzungen11 ⟨2026, 12, 29⟩ ⟨⟨240, 120, 60⟩, ⟨false, 0, 0⟩, 18000, 9000000, true⟩ .offen .ja = .offen := by
  decide

/-- **Frage:** Ein religionsmündiges, selbst erklärungsberechtigtes Mitglied erklärt seinen Austritt aus einer religiösen Bekenntnisgemeinschaft schriftlich gegenüber der Gemeinschaft, nicht vor der Bezirksverwaltungsbehörde.
Ist der Austritt damit wirksam?
    **Antwort:** Offen. § 8 Abs 1 nennt „jedenfalls“ die Erklärung vor der Bezirksverwaltungsbehörde. Andere Wege regeln die Statuten
    (§ 4 Abs 1 Z 4); sie sind nicht geprüft. Eine Erklärung vor der Behörde durch eine erklärungsberechtigte Person ist dagegen
    ein Austritt (`austrittVorBVB true = .ja`). -/
theorem frage_austritt_gegenueber_gemeinschaft :
    austrittVorBVB false = .offen ∧ austrittVorBVB true = .ja := by
  decide

/-- **Frage:** Eine Gemeinschaft hat eine unbedenkliche Lehre und eine Verfassung ohne Makel. Es ist aber nicht gesichert, dass eine Cultusgemeinde errichtet
und dauerhaft bestehen kann. Kann sie als Religionsgesellschaft anerkannt werden?
    **Antwort:** Nein. Nach § 1 Z 2 des Gesetzes von 1874 muss die Errichtung und der Bestand einer Cultusgemeinde gesichert sein; ist das nicht der Fall, ist das
    Ergebnis nein, auch wenn die übrigen Merkmale bejaht sind und die Voraussetzungen des § 11 des Bekenntnisgemeinschaftengesetzes offen sind (`anerkennung_ohne_cultusgemeinde`).
    Ist die Sicherung dagegen noch offen, bleibt es offen. -/
theorem frage_anerkennung_ohne_cultusgemeinde :
    anerkennung true ⟨.ja, .ja, .ja, .ja⟩ .nein .offen = .nein ∧ anerkennung true ⟨.ja, .ja, .ja, .ja⟩ .offen .offen = .offen := by
  decide

/-- **Frage:** Die Anzeige der Seelsorgerin ist am 2. März 2026 bei der Landesbehörde eingelangt. Darf sie ab dem 2. April 2026 ohne Einwendung angestellt werden?
    **Antwort:** Ja, soweit keine Einwendung entgegensteht. Die 30 Tage laufen bis 1. April 2026 (ein Mittwoch); wurde bis dahin keine fristgerechte Einwendung
    erhoben, steht der Anstellung nichts im Wege. Staatsbürgerschaft, Gymnasium, Vorwurfsfreiheit und bei mehr als einer Gemeinde die Bestätigung des Ministers
    bleiben nötig (§§ 10, 11 Satz 6). Das Modell rechnet die Frist als Behördenfrist (`GrundverkehrFrist.behoerdenfrist`). -/
theorem frage_seelsorge_ohne_einwendung :
    anstellungFrei ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ false false = .offen ∧ anstellungFrei ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ false false = .ja := by
  decide

/-- **Frage:** Die Anzeige ist am 10. März 2020 eingelangt. Darf die Seelsorgerin am 12. Mai 2020 angestellt werden, wenn keine Einwendung erhoben wurde?
    **Antwort:** Offen. Die Frist fällt in die Zeit vom 22. März bis 30. April 2020. Ob die Frühjahrshemmung eine Entscheidungsfrist (§ 2 COVID-19-VwBG) oder eine
    Frist im anhängigen Verfahren (§ 1) betrifft, ist nicht entschieden und führt zu verschiedenen Enden; das späteste ist der
    2. Juni 2020. Ab dem 3. Juni 2020 steht ohne Einwendung nichts im Wege. -/
theorem frage_seelsorge_fruehjahr_2020 :
    anstellungFrei ⟨2020, 3, 10⟩ ⟨2020, 5, 12⟩ false false = .offen ∧ anstellungFrei ⟨2020, 3, 10⟩ ⟨2020, 6, 3⟩ false false = .ja := by
  decide +kernel

/-- **Frage:** Eine Cultusgemeinde will einen Seelsorger anstellen, der österreichischer Staatsbürger ist, aber kein Gymnasium abgeschlossen hat. Ist das möglich?
    **Antwort:** Nein. Nach § 10 darf nur angestellt werden, wer Staatsbürger ist und das Gymnasialstudium vollendet hat; mit beiden ist nur diese Bedingung erfüllt,
    die Vorwurfsfreiheit ist dann noch zu prüfen. -/
theorem frage_seelsorger_ohne_gymnasium :
    seelsorgerBedingungErfuellt true false .ja = .nein ∧ seelsorgerBedingungErfuellt true true .ja = .ja := by
  decide

end AustrianLawLean.Fragen.Religionsgesellschaften
