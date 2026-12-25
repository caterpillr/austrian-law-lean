import AustrianLawLean.SchFG.Verkehr
import AustrianLawLean.SchFG.Strafen
import AustrianLawLean.SchFG.Zulassung
import AustrianLawLean.SchFG.Konzession
import AustrianLawLean.SchFG.Schiffsfuehrer

/-!
# Fragen: Boot, Schiff und Schifffahrtsbetrieb (Schifffahrtsgesetz 1997)

Beispielfragen an die Module unter `SchFG`. Die Antworten gelten im Modell (siehe Dateikopf der Module) für den Stichtag
1. Juli 2026, soweit nichts anderes gesagt ist, und für die Donau (auf Bodensee, Alpenrhein und sonstigen Privatgewässern
gelten zum Teil andere Regeln, §§ 1, 3, 99, 116 SchFG). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schifffahrt

open AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.SchFG.Verkehr in
/-- **Frage:** Ich fahre privat mit meinem Motorboot und habe 0,6 Promille. Gelte ich als durch Alkohol beeinträchtigt, und ist das
    ein Anlass nach § 125 Abs 2 Z 2? (Auf der Donau.) **Antwort:** Ja, als beeinträchtigt gilt man ab 0,5 g/l
    jedenfalls (§ 6 Abs 1 SchFG). Ein Anlass nach Z 2 ist es aber nicht: Anlass für die Aussetzung wegen Alkohols ist außerhalb der gewerbsmäßigen Schifffahrt erst
    0,8 g/l (§ 125 Abs 2 Z 2). Strafbar ist das Führen in diesem Zustand trotzdem (§ 42 Abs 2 Z 2). Ist die Beeinträchtigung offenbar, ist trotzdem nach § 125 Abs 1 auszusetzen (nicht gerechnet). -/
theorem frage_privatboot_alkohol :
    alkoholBeeintraechtigt ⟨2026, 7, 1⟩ .sonstigeBeteiligte ⟨some 600, none⟩ = .ja ∧
    alkoholAnlass ⟨2026, 7, 1⟩ false ⟨some 600, none⟩ = some false := by decide

open AustrianLawLean.SchFG.Verkehr in
/-- **Frage:** Ich steuere ein Ausflugsschiff (gewerbsmäßig) und habe 0,08 Promille. Bin ich damit geeignet? **Antwort:** Offen:
    Die Grenze von 0,1 g/l ist nicht erreicht, aber das Gesetz sagt nur, wann der Zustand jedenfalls beeinträchtigt ist (§ 6
    Abs 1). -/
theorem frage_ausflugsschiff_alkohol :
    alkoholBeeintraechtigt ⟨2026, 7, 1⟩ .fuehrerGewerblich ⟨some 80, none⟩ = .offen := by decide

open AustrianLawLean.SchFG.Verkehr in
/-- **Frage:** Zu zweit schulen wir gewerbsmäßig eine Gruppe auf einem See (keine Wasserstraße, nicht Bodensee) mit Booten, für die
    kein Befähigungsausweis vorgeschrieben ist; eine Lehrperson ist 40, die andere 16
    Jahre alt. Geht das vom Alter her? **Antwort:** Ja, höchstens die Hälfte darf 16 sein (§ 5 Abs 2d). -/
theorem frage_lehrteam_see :
    lehrteamAlterZulaessig ⟨2026, 7, 1⟩ false [⟨1986, 1, 1⟩, ⟨2010, 6, 1⟩] = some true := by decide

open AustrianLawLean.SchFG.Zulassung in
/-- **Frage:** Braucht mein Segelboot mit Kajüte, 12 Meter lang, eine Zulassung? **Antwort:** Ja: Mit Aufbauten oder
    Wohneinrichtungen sind nur Segelfahrzeuge bis 10 m ausgenommen (§ 101 Abs 1 Z 4). Die Ausnahmen für ausländisch zugelassene
    Fahrzeuge sind nicht geprüft. -/
theorem frage_segelboot_kajuete :
    ausgenommen ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .segel, laengeCm := 1200 } = some false := by decide

open AustrianLawLean.SchFG.Zulassung in
/-- **Frage:** Braucht ein Ruderboot mit 6 Metern Länge eine Zulassung? **Antwort:** Nein (§ 101 Abs 1 Z 3); fahrtauglich muss es
    trotzdem sein (§ 101 Abs 7). -/
theorem frage_ruderboot :
    ausgenommen ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .ruder, laengeCm := 600 } = some true ∧
    ohneZulassungVerwendbar ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .ruder, laengeCm := 600 } false = some .nein := by
  decide

open AustrianLawLean.SchFG.Schiffsfuehrer in
/-- **Frage:** Ich fahre zum Vergnügen ein Boot mit 4 kW Motor. Brauche ich ein Befähigungszeugnis? **Antwort:** Nein, unter 4,4
    kW nicht (§ 119 Abs 1 Z 6). Ob das Boot eine Zulassung braucht, hängt vom Antrieb ab: Nach dem Antrieb ist nur ein Elektroantrieb mit Akkumulatoren unter
    4,4 kW ausgenommen (andere Ausnahmen, etwa für Beiboote, bleiben). -/
theorem frage_kleiner_motor :
    befaehigungEntbehrlich ⟨2026, 7, 1⟩ true 4000 = some true ∧
    AustrianLawLean.SchFG.Zulassung.ausgenommen ⟨2026, 7, 1⟩
      { AustrianLawLean.SchFG.Zulassung.musterFahrzeug with antrieb := .andererMotor, leistungW := 4000 } = some false := by
  decide

open AustrianLawLean.SchFG.Schiffsfuehrer in
/-- **Frage:** Ich habe ein altes Schifferpatent nach der EU-Richtlinie 96/50/EG. Gilt es noch im Juni 2032? **Antwort:** Nein, es
    gilt längstens bis 17. Jänner 2032 (§ 156 Abs 6). Auf Antrag kann es durch ein neues
    Zeugnis ersetzt werden (§ 156). -/
theorem frage_altpatent : altausweisGilt .richtlinie ⟨2012, 4, 1⟩ ⟨2032, 6, 1⟩ = some false := by decide

open AustrianLawLean.SchFG.Konzession in
/-- **Frage:** Mein Vater hatte eine Konzession für Rundfahrten und ist am 1. Jänner 2026 gestorben. Ich bin 25 und habe das
    innerhalb eines Jahres angezeigt. Darf ich die Konzession nach Ende des Verlassenschaftsverfahrens ausüben? **Antwort:** Nein,
    Kinder nur bis zur Vollendung des 24. Lebensjahres (§ 85 Abs 4). -/
theorem frage_kind_konzession :
    kindDarfFortfuehren ⟨2001, 3, 1⟩ ⟨2026, 1, 1⟩ (some ⟨2026, 6, 1⟩) ⟨2026, 7, 1⟩ = .nein := by decide

open AustrianLawLean.SchFG.Konzession in
/-- **Frage:** Ich habe vier Monate Freiheitsstrafe, die noch nicht getilgt ist. Gelte ich für eine Schifffahrtskonzession als
    verlässlich? **Antwort:** Nein (§ 79 Abs 1 Z 1: mehr als drei Monate). Bei guter Prognose ist aber Nachsicht zu erteilen
    (§ 79 Abs 4, hier nicht gerechnet). -/
theorem frage_verlaesslich : verlaesslichkeit ⟨2026, 7, 1⟩ ⟨4, 0, true, false⟩ = .nein := by decide

open AustrianLawLean.SchFG.Strafen in
/-- **Frage:** Ich führe ein Schiff mit gefährlichen Gütern und bin dafür nicht geeignet. Gilt die höhere Strafspanne?
    **Antwort:** Ja, 726 bis 50 870 Euro (§ 42 Abs 3) statt 72 bis 3 633 Euro, sofern die Tat nicht gerichtlich strafbar ist. -/
theorem frage_gefahrgut_strafe :
    rahmen ⟨2026, 7, 1⟩ .gefaehrlicheGueter = some ⟨72600, 5087000⟩ ∧ rahmen ⟨2026, 7, 1⟩ .polizei = some ⟨7200, 363300⟩ := by
  decide

open AustrianLawLean.SchFG.Zulassung in
/-- **Frage:** Die Zulassung meines Bootes ist am 1. Juli 2026 abgelaufen. Muss ich die Urkunde zurückgeben? **Antwort:** Nein,
    beim Erlöschen durch Zeitablauf besteht diese Pflicht nicht (§ 106 Abs 3). Ohne neue
    Zulassung darf ein zulassungspflichtiges Boot aber nicht mehr verwendet werden. -/
theorem frage_urkunde_zeitablauf : rueckstellungBis ⟨2026, 7, 1⟩ .zeitablauf .keine {} = some none := by decide

end AustrianLawLean.Fragen.Schifffahrt
