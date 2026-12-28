import AustrianLawLean.ASVG.Inland3
import AustrianLawLean.ASVG.Pflichtversicherung
import AustrianLawLean.ASVG.VersicherungsBeginn10
import AustrianLawLean.ASVG.VersicherungsEnde11
import AustrianLawLean.ASVG.FreiwilligeVersicherung16

/-!
# Fragen: Versichert oder nicht: Beginn, Ende, Selbstversicherung

Beispielfragen an die Module zu den §§ 1 bis 22a ASVG. Die Antworten gelten im Modell (siehe Dateikopf der Module), für
Fälle ab 2026. Bei Auslandsbezug geht die Verordnung (EG) Nr. 883/2004 oder ein Abkommen vor. Keine Rechtsauskunft. Siehe
README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Fragen.Pflichtversicherung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Arbeitsverhältnis -/

open ASVG.VersicherungsBeginn10 in
/-- **Frage:** Ihr Dienstgeber in Österreich hat Sie nicht angemeldet. Sind Sie trotzdem versichert?
    **Antwort:** Ja, wenn die Beschäftigung pflichtversichert ist. Die Pflichtversicherung beginnt mit dem Tag, an dem Sie
    zu arbeiten beginnen, unabhängig von der Anmeldung (§ 10 Abs 1 ASVG). Ein vereinbarter späterer Beginn zählt erst ab der
    tatsächlichen Arbeitsaufnahme. Verhindert ein Unfall am ersten Arbeitsweg den Antritt, gilt der vereinbarte Tag. -/
theorem frage_asvg_nicht_angemeldet :
    beginn (.beschaeftigung ⟨2026, 3, 5⟩ none) = some (some ⟨2026, 3, 5⟩) ∧
    beginn (.beschaeftigung ⟨2026, 3, 5⟩ (some ⟨2026, 3, 2⟩)) = some (some ⟨2026, 3, 2⟩) := by
  decide

open ASVG.Pflichtversicherung in
/-- **Frage:** Sie beginnen in Österreich am 20. eines Monats eine unbefristete Stelle und bekommen in diesem Monat nur 300
    Euro. Sind Sie voll versichert?
    **Antwort:** Ja, wenn das Entgelt nur wegen des späten Beginns unter der Geringfügigkeitsgrenze von 551,10 Euro bleibt.
    Dann ist die Beschäftigung in diesem Monat nicht geringfügig (§ 5 Abs 3 Z 1 ASVG). Das gilt für eine Vereinbarung von
    mindestens einem Monat oder auf unbestimmte Zeit. -/
theorem frage_asvg_beginn_im_monat :
    versicherung grenze2026 { art := .dienstnehmer, entgelt := 300_00, nurTeilmonatOderKurzarbeit := true } 0 = .vollversichert ∧
    versicherung grenze2026 { art := .dienstnehmer, entgelt := 300_00 } 0 = .nurUnfallversichert := by
  decide

open ASVG.VersicherungsEnde11 in
/-- **Frage:** Sie nehmen in Österreich drei Wochen unbezahlten Urlaub, oder sechs. Bleiben Sie versichert?
    **Antwort:** Bei drei Wochen ja: Ein unbezahlter Urlaub bis zu einem Monat lässt die Pflichtversicherung bestehen (§ 11
    Abs 3 lit a ASVG). Bei sechs Wochen nicht nach dieser Regel; das Modell liest sie so, dass dann auch der erste Monat
    nicht zählt. Für eine Familienzeit gilt die Regel nicht. Prüfen Sie eine Mitversicherung oder eine Selbstversicherung. -/
theorem frage_asvg_unbezahlter_urlaub :
    weiterBeiUnterbrechung (.unbezahlterUrlaub ⟨2026, 3, 1⟩ ⟨2026, 3, 21⟩ false) true = .ja ∧
    weiterBeiUnterbrechung (.unbezahlterUrlaub ⟨2026, 3, 1⟩ ⟨2026, 4, 11⟩ false) true = .nein ∧
    weiterBeiUnterbrechung (.unbezahlterUrlaub ⟨2026, 3, 1⟩ ⟨2026, 3, 21⟩ true) true = .nein := by
  decide

set_option maxRecDepth 10000 in
open ASVG.VersicherungsEnde11 in
/-- **Frage:** Ihr Dienstverhältnis in Österreich endet am 30. Juni 2026 und Sie bekommen Urlaub ausbezahlt, der sieben
    Kalendertage abdeckt. Wie lange sind Sie noch versichert?
    **Antwort:** Bis 7. Juli 2026. Die Pflichtversicherung läuft für die Zeit der Urlaubsersatzleistung weiter (§ 11 Abs 2
    ASVG). Bei einer zusätzlichen Kündigungsentschädigung kommt zuerst diese, dann der Urlaub. Sind andere Zahlungen offen,
    kann sich das Ende verschieben. -/
theorem frage_asvg_urlaub_ausbezahlt :
    endeBeschaeftigung ⟨⟨2026, 6, 30⟩, none, 0, 0, 7, 0⟩ = some ⟨2026, 7, 7⟩ ∧
    urlaubsersatzZeitraum ⟨⟨2026, 6, 30⟩, none, 0, 0, 7, 0⟩ = some (⟨2026, 7, 1⟩, ⟨2026, 7, 7⟩) := by
  decide

/-! ## Selbstversicherung -/

set_option maxRecDepth 10000 in
open ASVG.FreiwilligeVersicherung16 in
/-- **Frage:** Ihre Mitversicherung bei den Eltern in Österreich endet. Wie können Sie sich in der Krankenversicherung selbst
    versichern, und bis wann?
    **Antwort:** Mit Antrag bei der Österreichischen Gesundheitskasse, wenn Sie im Inland wohnen und nicht pflichtversichert
    sind (§ 16 ASVG). Stellen Sie ihn binnen sechs Wochen, beginnt die Versicherung nahtlos am Tag nach dem Ende, später erst
    am Tag nach dem Antrag. Waren Sie über Eltern mit gewerblicher oder bäuerlicher Versicherung (GSVG oder BSVG)
    mitversichert, beginnt sie immer erst am Tag nach dem Antrag. Die Wartezeit auf Leistungen (§ 124 ASVG) entfällt, wenn
    Sie unmittelbar davor mindestens sechs Wochen oder im Jahr davor 26 Wochen versichert oder mitversichert waren. -/
theorem frage_asvg_mitversicherung_weg :
    selbstversicherungKv ⟨2026, 3, 31⟩ .allgemein true false false false = .ja ∧
    beginnKv .andere ⟨2026, 3, 31⟩ ⟨2026, 4, 20⟩ false = some ⟨2026, 4, 1⟩ ∧
    beginnKv .andere ⟨2026, 3, 31⟩ ⟨2026, 7, 1⟩ false = some ⟨2026, 7, 2⟩ ∧
    beginnKv .angehoerigGsvgOderBsvg ⟨2026, 3, 31⟩ ⟨2026, 4, 20⟩ false = some ⟨2026, 4, 21⟩ := by
  decide

set_option maxRecDepth 10000 in
open ASVG.FreiwilligeVersicherung16 in
/-- **Frage:** Sie haben sich in Österreich in der Krankenversicherung selbst versichert. Dürfen Sie nach zwei Monaten
    wieder aussteigen?
    **Antwort:** Nicht unbedingt. Die Versicherung endet frühestens nach sechs Kalendermonaten (§ 16 Abs 6 ASVG). Treten Sie
    aus, weil Sie jetzt mitversichert sind, endet sie mit dem Monatsende. Nach einem Ende durch Austritt oder
    Beitragsrückstand kann ein neuer Antrag erst nach weiteren sechs Monaten gestellt werden. -/
theorem frage_asvg_selbstversicherung_kuendigen :
    endeKv ⟨2026, 3, 1⟩ (.austritt ⟨2026, 4, 15⟩ false) = some ⟨2026, 8, 31⟩ ∧
    endeKv ⟨2026, 3, 1⟩ (.austritt ⟨2026, 4, 15⟩ true) = some ⟨2026, 4, 30⟩ ∧
    wiederantragKv ⟨2026, 8, 31⟩ (.austritt ⟨2026, 4, 15⟩ false) = some (some ⟨2027, 2, 28⟩) := by
  decide

set_option maxRecDepth 10000 in
open ASVG.FreiwilligeVersicherung16 in
/-- **Frage:** Sie waren in Österreich selbständig und gewerblich pflichtversichert und haben Ihr Gewerbe zurückgelegt.
    Können Sie sich sofort nach dem ASVG selbst versichern?
    **Antwort:** Nicht unbedingt. Nach einer Pflichtversicherung nach § 2 GSVG beginnt die Selbstversicherung in der
    Krankenversicherung frühestens 60 Kalendermonate nach dem Ausscheiden (§ 16 Abs 3 Z 2 ASVG). Bei der Pflege eines
    behinderten Kindes oder eines Angehörigen gilt diese Frist nicht. Eine Mitversicherung oder andere Versicherung bleibt
    davon unberührt. -/
theorem frage_asvg_nach_gewerbe :
    beginnKv .gsvgOderBsvg ⟨2026, 3, 31⟩ ⟨2026, 4, 10⟩ false = some ⟨2031, 4, 1⟩ ∧
    beginnKv .gsvgOderBsvg ⟨2026, 3, 31⟩ ⟨2026, 4, 10⟩ true = some ⟨2026, 4, 11⟩ := by
  decide

set_option maxRecDepth 10000 in
open ASVG.FreiwilligeVersicherung16 in
/-- **Frage:** Sie hören in Österreich auf zu arbeiten. Können Sie in die Pensionsversicherung freiwillig weiter einzahlen?
    **Antwort:** Ja, wenn Sie in den letzten 24 Monaten mindestens zwölf oder in den letzten fünf Jahren jedes Jahr drei
    Versicherungsmonate hatten, zuletzt hier versichert waren, keine eigene Pension haben und nicht
    pflichtversichert sind (§ 17 ASVG). Der Antrag ist bis zum Ende des sechsten Monats
    nach dem Ausscheiden möglich, bei einem Ausscheiden im Jänner bis 31. Juli. Mit 60 Versicherungsmonaten (ohne die
    Selbstversicherung nach § 16a) können Sie den Antrag jederzeit stellen; ob dann auch die Mindestzeiten entfallen, ist
    unsicher, stellen Sie ihn also trotzdem früh und fragen Sie bei der Pensionsversicherungsanstalt nach. -/
theorem frage_asvg_weiterversicherung :
    weiterversicherung ⟨2026, 3, 1⟩ ⟨true, 12, false, false, false, true, false, false⟩ = .ja ∧
    weiterAntragRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 7, 31⟩ 0 false = .ja ∧
    weiterAntragRechtzeitig ⟨2026, 1, 15⟩ ⟨2027, 8, 3⟩ 0 true = .ja ∧
    weiterversicherung ⟨2026, 3, 1⟩ ⟨true, 0, false, false, true, true, false, false⟩ = .offen := by
  decide

set_option maxRecDepth 10000 in
open ASVG.FreiwilligeVersicherung16 in
/-- **Frage:** Sie pflegen in Österreich Ihr behindertes Kind zu Hause. Können Sie dafür Pensionszeiten erwerben?
    **Antwort:** Ja, mit einer Selbstversicherung in der Pensionsversicherung (§ 18a ASVG). Nötig sind erhöhte
    Familienbeihilfe, überwiegende Beanspruchung Ihrer Arbeitskraft und ein Wohnsitz im Inland. Sie geht längstens bis zum 40.
    Geburtstag des Kindes und nur für eine Person. Eine eigene Pension, eine Ausnahme als öffentlich Bedienstete oder eine
    andere Selbstversicherung wegen Pflege schließen sie aus. -/
theorem frage_asvg_pflege_behindertes_kind :
    selbstversicherungKindPflege ⟨2026, 3, 1⟩ ⟨⟨2010, 1, 1⟩, true, true, true, true, false, false, false, false⟩ = .ja ∧
    selbstversicherungKindPflege ⟨2051, 1, 1⟩ ⟨⟨2010, 1, 1⟩, true, true, true, true, false, false, false, false⟩ = .nein := by
  decide

/-! ## Arbeiten im Ausland -/

set_option maxRecDepth 10000 in
open ASVG.Inland3 in
/-- **Frage:** Ihre Firma in Österreich schickt Sie für drei Jahre nach Brasilien. Bleiben Sie hier versichert?
    **Antwort:** Nicht unbedingt. Nach dem ASVG ja, wenn die Firma ihren Sitz in Österreich hat und die Entsendung von
    vornherein befristet ist, auf ihre Rechnung läuft und Sie beim Abschluss des Vertrags gewöhnlich in Österreich lebten,
    bis zu fünf Jahre (§ 3 Abs 2 lit d ASVG). Ein Abkommen über soziale Sicherheit mit dem Land
    geht aber vor, und ob es eines gibt, ist hier nicht geprüft. Innerhalb der EU und mit der Schweiz gilt die Verordnung
    (EG) Nr. 883/2004 mit 24 Monaten. -/
theorem frage_asvg_entsendung :
    imInland ⟨2027, 3, 1⟩ false (.entsendet ⟨true, true, true, ⟨2026, 3, 1⟩, ⟨2029, 2, 28⟩, none, true⟩) = .ja ∧
    imInland ⟨2027, 3, 1⟩ true (.entsendet ⟨true, true, true, ⟨2026, 3, 1⟩, ⟨2029, 2, 28⟩, none, true⟩) = .offen := by
  decide

end AustrianLawLean.Fragen.Pflichtversicherung
