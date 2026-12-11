import AustrianLawLean.TNG.Zahlung

/-!
# Fragen: Timesharing und langfristige Urlaubsprodukte

Beispielfragen an die Module zum Teilzeitnutzungsgesetz 2011 (`TNG/Begriffe.lean`, `TNG/Ruecktritt.lean`,
`TNG/Zahlung.lean`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Teilzeitnutzung

/-! ## Timesharing und Urlaubsclubs -/

open TNG.Ruecktritt in
/-- **Frage:** Ich habe am 10. Juli 2027 im Urlaub einen Timesharing-Vertrag unterschrieben und alle Unterlagen samt
    Rücktrittsformular sofort bekommen. Kann ich am 24. Juli noch per Brief zurücktreten?
    **Antwort:** Ja, nach § 8 TNG 2011 läuft die Frist 14 Tage ab dem Abschluss, und nach § 10 Abs 1 genügt es, den Brief
    am letzten Tag abzusenden. Der 24. Juli 2027 ist ein Samstag; ob man auch noch am Montag, 26. Juli absenden kann
    (§ 903 Satz 3 ABGB, Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen), sagt das Modell nicht.
    Am 27. Juli wäre es zu spät. -/
theorem frage_ruecktritt_14_tage :
    rechtzeitig sofort.lage (tag 2027 7 24) true = some true ∧
    rechtzeitig sofort.lage (tag 2027 7 26) true = none ∧
    rechtzeitig sofort.lage (tag 2027 7 27) true = some false := by decide

open TNG.Ruecktritt in
/-- **Frage:** Im Vertrag fehlte das Formblatt für den Rücktritt, und es kam auch später nie. Kann ich im März 2028 noch
    zurücktreten?
    **Antwort:** Ja, nach § 9 Abs 2 TNG 2011 kann der Rücktritt dann bis zum Ablauf von einem Jahr und 14 Tagen erklärt
    werden, bei einem Abschluss am 10. Juli 2027 bis 24. Juli 2028 (im Modell: erst ein Jahr, dann 14 Tage). -/
theorem frage_ohne_formblatt :
    rechtzeitig { sofort with ruecktrittsformular := none }.lage (tag 2028 3 15) true = some true ∧
    rechtzeitig { sofort with ruecktrittsformular := none }.lage (tag 2028 7 25) true = some false := by decide

open TNG.Ruecktritt in
/-- **Frage:** Bei meinem Timesharing-Vertrag (abgeschlossen ab dem 23. Februar 2011, also nach dem TNG 2011) habe ich
    das Vertragsdokument bekommen, aber die Informationen oder das Rücktrittsformular fehlten. Kann das Ende der
    Rücktrittsfrist dadurch mehr als 380 Tage nach dem Zeitpunkt nach § 8 Abs 2 (Abschluss oder späterer Erhalt des
    Vertragsdokuments) liegen, vor einer Verschiebung von einem Samstag, Sonntag oder Feiertag gerechnet?
    **Antwort:** Nein. Nach § 9 Abs 1 TNG 2011 kann der Rücktritt nach dem Ablauf von drei Monaten und 14 Tagen, nach
    § 9 Abs 2 nach dem Ablauf von einem Jahr und 14 Tagen ab diesem Zeitpunkt nicht mehr ausgeübt werden, und ein Jahr
    hat höchstens 366 Tage. Im Modell gilt das in beiden Lesarten des Zusammentreffens zweier Mängel
    (`Fristlage.frist_grenzen`; Annahme: der Zeitpunkt nach § 8 Abs 2 ist ein gültiges Datum ab 2000, die Grenze der
    Kalenderrechnung). Erreicht werden die 380 Tage bei einem Abschluss am 10. Juli 2027 ohne Rücktrittsformular (Ende
    24. Juli 2028, das Jahr enthält den 29. Februar 2028). Ob sich ein Ende an einem Samstag, Sonntag oder Feiertag auf
    den nächsten Werktag verschiebt (§ 903 Satz 3 ABGB nennt Sonntag und anerkannten Feiertag, Art 5 des Europäischen
    Übereinkommens über die Berechnung von Fristen auch den Samstag), sagt das Modell nicht, siehe `TNG/Ruecktritt.lean`. -/
theorem frage_hoechstens_380_tage :
    (∀ f : Fristlage, f.beginnDatum.gueltig = true → 2000 ≤ f.beginnDatum.jahr →
      endeKumulativ f.lage ≤ f.lage.beginn + 380 ∧ endeGetrennt f.lage ≤ f.lage.beginn + 380) ∧
    endeGetrennt { sofort with ruecktrittsformular := none }.lage =
      ({ sofort with ruecktrittsformular := none } : Fristlage).lage.beginn + 380 :=
  ⟨fun f hd h2000 =>
    let h := Fristlage.frist_grenzen f hd h2000
    ⟨Nat.le_trans h.2.1 h.2.2, h.2.2⟩, by decide⟩

open TNG.Ruecktritt TNG.Zahlung in
/-- **Frage:** Der Verkäufer will am Tag der Unterschrift 500 € Anzahlung in bar. Darf er das?
    **Antwort:** Nein, nach § 12 Abs 1 TNG 2011 wird bei einem Teilzeitnutzungsvertrag vor Ablauf der Rücktrittsfrist
    nichts fällig, der Unternehmer darf nichts fordern oder annehmen. Bezahltes kann man zurückfordern, verzinst mit
    6 Prozentpunkten über dem Basiszinssatz (§ 12 Abs 3; der dritte Teil des Satzes entfaltet nur die Definition des
    Zinssatzes, *ausgewiesen*). -/
theorem frage_anzahlung :
    annahme .teilzeitnutzung sofort.lage (tag 2027 7 10) false = .gesperrt ∧
    rueckforderbarNach12 (annahme .teilzeitnutzung sofort.lage (tag 2027 7 10) false) 50000 = some 50000 ∧
    (∀ b : Int, rueckzahlungszinssatzBp b = b + 600) := ⟨by decide, by decide, fun _ => rfl⟩

open TNG.Zahlung in
/-- **Frage:** Ich bin in einem Urlaubsclub mit Rabatten (Vertrag über ein langfristiges Urlaubsprodukt) und habe die
    erste Jahresrate bezahlt. Kann ich schon kündigen?
    **Antwort:** Nein, nach § 16 TNG 2011 kann der Verbraucher erst ab Entrichtung der zweiten Ratenzahlung kündigen, dann
    jeweils zum nächsten Fälligkeitstermin, spätestens 14 Tage nach Erhalt der Zahlungsaufforderung. -/
theorem frage_kuendigung_erste_rate :
    kuendigungRechtzeitig 1 none 0 = false ∧ kuendigungRechtzeitig 2 none 0 = true := by decide

open TNG.Begriffe in
/-- **Frage:** Ich miete jeden Sommer dieselbe Ferienwohnung, der Vertrag läuft genau ein Jahr ab 1. Jänner 2027. Ist
    das ein Timesharing-Vertrag nach dem TNG?
    **Antwort:** Nein, ein Teilzeitnutzungsvertrag braucht nach § 2 Abs 1 Z 1 TNG 2011 eine Dauer von mehr als einem Jahr.
    Anders, wenn der Vertrag eine Verlängerungsmöglichkeit vorsieht: Sie zählt nach § 2 Abs 2 mit, und dann fällt er
    darunter (im Modell zählt der letzte Tag mit, eine Lesart). -/
theorem frage_ferienwohnung_ein_jahr :
    imAnwendungsbereich jahresvertrag = false ∧
    imAnwendungsbereich { jahresvertrag with letzterTag := ⟨2028, 12, 31⟩ } = true := by decide

end AustrianLawLean.Fragen.Teilzeitnutzung
