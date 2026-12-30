import AustrianLawLean.SaatG.Sortenzulassung
import AustrianLawLean.SaatG.Strafen
import AustrianLawLean.DuengMG.Zulassung

/-!
# Fragen: Saatgut und Düngemittel

Beispielfragen an die Module `SaatG.Sortenzulassung`, `SaatG.Strafen` und `DuengMG.Zulassung`. Die Antworten gelten
im Modell (Fassung am 30. Dezember 2026; Geltungsbeginn je Bestimmung im Abschnitt „Geltungsbeginn“ der Modulköpfe).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SaatgutDuenger

open AustrianLawLean.SaatG.Sortenzulassung AustrianLawLean.SaatG.Strafen AustrianLawLean.DuengMG.Zulassung
open AustrianLawLean.Grundlagen

/-- **Frage:** Ist in Österreich ein Antrag auf Verlängerung einer Sortenzulassung, die 2036 abläuft, am 3. Jänner 2035
    noch rechtzeitig?
    **Antwort:** Nein. Der Antrag ist spätestens zwei Jahre vor Ablauf einzubringen (§ 60 Abs 3 Saatgutgesetz 1997), also
    bis 31. Dezember 2034. Dieser Tag ist ein Sonntag; für den 31. Dezember 2034 und den 2. Jänner 2035 (Feiertag am
    1. Jänner davor) ist die Verschiebung auf einen Werktag nicht geregelt, dort ist es offen. Am 3. Jänner 2035 ist der
    Antrag zu spät. -/
theorem frage_saatgut_verlaengerung :
    antragsfrist 2036 = ⟨2034, 12, 31⟩ ∧
    antragAusgang 2036 ⟨2035, 1, 3⟩ = .verspaetet ∧
    antragAusgang 2036 ⟨2035, 1, 2⟩ = .offen := by
  decide

/-- **Frage:** Gilt in Österreich eine Sortenzulassung, die im Jahr 2026 erteilt wurde, bis zum 31. Dezember 2036?
    **Antwort:** Ja, wenn sie nicht vorher verlängert oder beendet wird (§ 59 Abs 1 Saatgutgesetz 1997: bis zum Ende des
    zehnten auf die Zulassung folgenden Kalenderjahres). -/
theorem frage_saatgut_dauer :
    endeOhneVerlaengerung 2026 = ⟨2036, 12, 31⟩ := by
  decide

/-- **Frage:** Darf in Österreich eine Geldstrafe nach § 71 Abs 1 Z 1 Saatgutgesetz 1997 bei einem Wiederholungsfall
    (das zweite Mal genetisch verändertes Saatgut in Verkehr bringen, § 5 Abs 6) höher sein als 21 800 Euro?
    **Antwort:** Nein. Der Höchstbetrag ist 21 800 Euro; bei der ersten Tat sind es 14 530 Euro. -/
theorem frage_saatgut_strafe :
    hoechststrafe ⟨2026, 5, 1⟩ .z1l true = some 21800 ∧ hoechststrafe ⟨2026, 5, 1⟩ .z1l false = some 14530 := by
  decide

/-- **Frage:** Kann mir in Österreich eine Strafe drohen, wenn ich ein Düngeprodukt am 2. März 2026 zu verkaufen beginne und
    der Behörde am selben Tag melde?
    **Antwort:** Offen. Die Meldung ist „vor Aufnahme der Tätigkeit“ abzugeben (§ 16 Düngemittelgesetz 2021); meldet man
    am Tag davor, ist es rechtzeitig. Ob der Tag der Aufnahme selbst genügt, sagt der Text nicht, deshalb ist die
    Strafbarkeit nach § 19 Abs 1 Z 2 `offen`. Wer gar nicht meldet, dem droht eine Strafe bis 4 000 Euro. -/
theorem frage_duenger_meldung :
    meldungStrafbar ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) = .offen ∧
    meldungStrafbar ⟨2026, 3, 2⟩ none = .ja := by
  decide

/-- **Frage:** Darf die Behörde in Österreich eine Düngemittel-Zulassung für zwölf Jahre befristen?
    **Antwort:** Nein. Die Befristung darf höchstens zehn Jahre betragen (§ 9 Abs 5 Düngemittelgesetz 2021). -/
theorem frage_duenger_befristung :
    zulassungsEnde ⟨2026, 3, 15⟩ 12 = none ∧ zulassungsEnde ⟨2026, 3, 15⟩ 10 = some ⟨2036, 3, 15⟩ := by
  decide

end AustrianLawLean.Fragen.SaatgutDuenger
