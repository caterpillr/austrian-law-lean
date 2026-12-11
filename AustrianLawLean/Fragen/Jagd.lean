import AustrianLawLean.Jagd

/-!
# Fragen: Jagd

Beispielfragen an die Module von AP 53. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.Jagd

/-! ## Jagdkarte: Alter -/

open NOeJagdG.Jagdkarte in
/-- **Frage:** Meine Tochter wurde am 1. Juni 2011 geboren und möchte in Niederösterreich die Jagdprüfung ablegen und die
    Jagdkarte beantragen. Bekommt sie die Jagdkarte am 5. Dezember 2026, und was ändert sich am 1. Juni 2027?
    **Antwort:** Nein, sie ist 15 und hat das 16. Lebensjahr noch nicht vollendet; dann ist die Ausstellung der Jagdkarte zu
    verweigern (§ 61 Abs 1 Z 3 NÖ Jagdgesetz 1974). Mit dem 1. Juni 2027 fällt dieser Grund weg, aber dann gilt als 16-Jährige die Zustimmungsregel (§ 61 Abs 1 Z 4): ohne Zustimmung der Eltern oder Ausnahmebewilligung gibt es die Karte auch dann nicht. -/
theorem frage_tochter_fuenfzehn :
    ausstellbarW { geb := ⟨2011, 6, 1⟩ } ⟨2026, 12, 5⟩ = .nein ∧
    ausstellbarW { geb := ⟨2011, 6, 1⟩ } ⟨2027, 6, 1⟩ = .nein ∧
    gruendeOhneZ11 { geb := ⟨2011, 6, 1⟩ } ⟨2026, 12, 5⟩ = [.z3] ∧
    gruendeOhneZ11 { geb := ⟨2011, 6, 1⟩ } ⟨2027, 6, 1⟩ = [.z4] := by
  decide

open NOeJagdG.Jagdkarte in
/-- **Frage:** Mein Sohn ist am 1. März 2009 geboren, also 17, hat die Jagdprüfung bestanden und beantragt in Niederösterreich die
    Jagdkarte. Wir Eltern stimmen zu. Bekommt er sie, und was gilt, wenn wir nicht zustimmen?
    **Antwort:** Ja, mit Zustimmung des gesetzlichen Vertreters bekommt er sie, wenn sonst kein Verweigerungsgrund vorliegt. Nein,
    ohne die Zustimmung (und ohne waffenrechtliche Ausnahmebewilligung) ist die Ausstellung zu verweigern (§ 61 Abs 1 Z 4 NÖ
    Jagdgesetz 1974). -/
theorem frage_sohn_siebzehn :
    ausstellbarW { geb := ⟨2009, 3, 1⟩, zustimmungVertreter := true } ⟨2026, 12, 5⟩ = .ja ∧
    ausstellbarW { geb := ⟨2009, 3, 1⟩, zustimmungVertreter := false } ⟨2026, 12, 5⟩ = .nein := by
  decide

/-! ## Jagdkarte und Waffenverbot -/

open NOeJagdG.Jagdkarte in
/-- **Frage:** Gegen mich wurde ein Waffenverbot nach dem Waffengesetz verhängt. Ich besitze seit Jahren eine niederösterreichische
    Jagdkarte, bin sonst unbescholten und nicht krank. Muss die Behörde mir die Jagdkarte entziehen, oder prüft sie noch, ob ich als
    Jäger trotzdem verlässlich bin?
    **Antwort:** Ja, sie muss sie für die Dauer des Verbots entziehen; eine zusätzliche Verlässlichkeitsprüfung ist nach dem
    Verwaltungsgerichtshof nicht nötig (§ 62 mit § 61 Abs 1 Z 2 NÖ Jagdgesetz 1974; VwGH Ra 2016/03/0022). -/
theorem frage_waffenverbot_jagdkarte :
    entziehenW { geb := ⟨1980, 5, 5⟩, waffenverbot := true } ⟨2026, 12, 5⟩ = .ja ∧
    entziehenW { geb := ⟨1980, 5, 5⟩ } ⟨2026, 12, 5⟩ = .nein := by
  decide

/-! ## Jagdgäste -/

open NOeJagdG.Jagdkarte in
/-- **Frage:** Ich bin Jagdpächter in Niederösterreich und lade einen Freund aus Bayern ein, der dort wohnt und eine bayerische
    Jagdkarte hat. Kann er mit einer Jagdgastkarte bei mir jagen, und wie lange gilt die längste Karte, wenn ich sie ihm am 1. August
    gebe und er am 14. August (13 Tage danach) noch einmal kommt? Am 15. August?
    **Antwort:** Ja, an Staatsangehörige eines EU- oder EWR-Staates mit Wohnsitz ausschließlich im Ausland und gültiger Jagdkarte
    kann eine Jagdgastkarte ausgegeben werden (§ 59 Abs 1 NÖ Jagdgesetz 1974). Die längste Karte gilt 14 Tage: Am 14. August ist sie
    noch gültig, am 15. August nicht mehr (im Modell zählt der Ausfolgungstag als Tag 0). -/
theorem frage_gast_aus_bayern :
    gastkarteZulaessig { staat := .euEwrCh, wohnsitzNurAusland := true, jagdkarteEuEwrCh := true } = true ∧
    gastkarteGueltig .vierzehnTage 13 = true ∧ gastkarteGueltig .vierzehnTage 14 = false := by
  decide

/-! ## Wildschaden -/

open NOeJagdG.Wild in
/-- **Frage:** Rehe haben in Niederösterreich mein Maisfeld im Jagdgebiet kahl gefressen. Der Jagdpächter hatte einen Schutzzaun
    aufgestellt, den ich selbst entfernt habe. Bekomme ich den Wildschaden ersetzt? Und wenn ich den Zaun nicht angerührt hätte?
    **Antwort:** Nein, wer die rechtmäßig getroffenen Schutzmaßnahmen unwirksam macht, verliert den Anspruch auf Ersatz von Wildschäden
    (§ 101 Abs 3 NÖ Jagdgesetz 1974). Ja, sonst ersetzt der Jagdausübungsberechtigte den Wildschaden, ohne dass es nach § 101 auf sein
    Verschulden ankommt (§ 101 Abs 1 Z 2 und Abs 2); die Beweisregel des § 99 Abs 2 Satz 2 (Verschulden des Geschädigten) ist im
    Modell nicht erfasst. -/
theorem frage_maisfeld_noe :
    ersatz { art := .wildschaden, schutzmassnahmeUnwirksam := true } = .keinErsatz .schutzmassnahmeUnwirksam ∧
    ersatz { art := .wildschaden } = .jagdausuebungsberechtigter := by
  decide

open OoeJagdG.Wild in
/-- **Frage:** In Oberösterreich hat ein ganzjährig geschontes Tier mein Feld im Jagdgebiet beschädigt. Muss mir die Jagdpächterin den
    Schaden ersetzen, und was gilt, wenn es ein nicht ganzjährig geschontes Tier war?
    **Antwort:** Nein, für Schäden durch ganzjährig geschontes Wild haften die Jagdausübungsberechtigten nicht (§ 63 Abs 6 Oö.
    Jagdgesetz 2024). Ja, bei einem nicht ganzjährig geschonten Tier ersetzt sie den Wildschaden, wenn sonst kein Ausschluss vorliegt. -/
theorem frage_geschontes_tier_ooe :
    ersatz { art := .wildschaden, ganzjaehrigGeschont := true } = .keinErsatz .ganzjaehrigGeschont ∧
    ersatz { art := .wildschaden, ganzjaehrigGeschont := false } = .jagdausuebungsberechtigter := by
  decide

end AustrianLawLean.Fragen.Jagd
