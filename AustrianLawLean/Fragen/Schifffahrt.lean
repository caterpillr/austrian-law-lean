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
/-- **Frage:** Sie fahren privat mit Ihrem Motorboot auf der Donau und haben 0,6 Promille. Wird Ihr Befähigungszeugnis allein
    wegen dieses Werts ausgesetzt? **Antwort:** Nein. Der Wert allein reicht erst ab 0,8 Promille. Strafbar ist das Fahren trotzdem,
    mit einer Geldstrafe von 72 bis 3 633 Euro. -/
theorem frage_privatboot_alkohol :
    alkoholBeeintraechtigt ⟨2026, 7, 1⟩ .sonstigeBeteiligte ⟨some 600, none⟩ = .ja ∧
    alkoholAnlass ⟨2026, 7, 1⟩ false ⟨some 600, none⟩ = some false ∧
    AustrianLawLean.SchFG.Strafen.rahmen ⟨2026, 7, 1⟩ .polizei = some ⟨7200, 363300⟩ := by decide

open AustrianLawLean.SchFG.Verkehr in
/-- **Frage:** Sie führen gewerbsmäßig ein Ausflugsschiff und haben 0,08 Promille. Sind Sie damit geeignet?
    **Antwort:** Offen. Ab 0,1 Promille gelten Sie jedenfalls als beeinträchtigt. Darunter sagt das Gesetz nichts. -/
theorem frage_ausflugsschiff_alkohol :
    alkoholBeeintraechtigt ⟨2026, 7, 1⟩ .fuehrerGewerblich ⟨some 80, none⟩ = .offen := by decide

open AustrianLawLean.SchFG.Verkehr in
/-- **Frage:** Sie schulen gewerbsmäßig zu zweit mit Booten ohne vorgeschriebenen Befähigungsausweis auf einem See, der keine
    Wasserstraße und nicht der Bodensee ist. Eine Lehrperson ist 40, die andere 16 Jahre alt. Passt das vom Alter her?
    **Antwort:** Ja. Höchstens die Hälfte des Lehrteams darf 16 sein. -/
theorem frage_lehrteam_see :
    lehrteamAlterZulaessig ⟨2026, 7, 1⟩ false [⟨1986, 1, 1⟩, ⟨2010, 6, 1⟩] = some true := by decide

open AustrianLawLean.SchFG.Zulassung in
/-- **Frage:** Ihr Segelboot mit Kajüte ist 12 Meter lang und nicht im Ausland zugelassen.
    Braucht es eine Zulassung? **Antwort:** Ja. Segelboote mit Aufbauten oder Wohneinrichtungen sind nur bis 10 Meter ausgenommen. -/
theorem frage_segelboot_kajuete :
    ausgenommen ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .segel, laengeCm := 1200 } = some false := by decide

open AustrianLawLean.SchFG.Zulassung in
/-- **Frage:** Ihr Ruderboot ist 6 Meter lang. Braucht es eine Zulassung? **Antwort:** Nein. Fahrtauglich muss es trotzdem
    sein, sonst dürfen Sie es nicht verwenden. -/
theorem frage_ruderboot :
    ausgenommen ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .ruder, laengeCm := 600 } = some true ∧
    ohneZulassungVerwendbar ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .ruder, laengeCm := 600 } false = some .nein := by
  decide

open AustrianLawLean.SchFG.Schiffsfuehrer in
/-- **Frage:** Sie fahren zum Vergnügen ein Motorboot mit 4 Kilowatt Leistung. Brauchen Sie ein Befähigungszeugnis?
    **Antwort:** Nein. Unter 4,4 Kilowatt ist das nicht nötig. -/
theorem frage_kleiner_motor : befaehigungEntbehrlich ⟨2026, 7, 1⟩ true 4000 = some true := by decide

open AustrianLawLean.SchFG.Schiffsfuehrer in
/-- **Frage:** Sie haben ein altes Schifferpatent nach der EU-Richtlinie 96/50/EG. Gilt es noch im Juni 2032?
    **Antwort:** Nein. Es gilt längstens bis 17. Jänner 2032. -/
theorem frage_altpatent : altausweisGilt .richtlinie ⟨2012, 4, 1⟩ ⟨2032, 6, 1⟩ = some false := by decide

open AustrianLawLean.SchFG.Konzession in
/-- **Frage:** Ihr Vater hatte eine Konzession für Rundfahrten und ist am 1. Jänner 2026 gestorben. Sie sind 25 und haben das
    innerhalb eines Jahres angezeigt. Dürfen Sie die Konzession nach dem Verlassenschaftsverfahren ausüben?
    **Antwort:** Nein. Kinder dürfen das nur bis zum 24. Geburtstag. -/
theorem frage_kind_konzession :
    kindDarfFortfuehren ⟨2001, 3, 1⟩ ⟨2026, 1, 1⟩ (some ⟨2026, 6, 1⟩) ⟨2026, 7, 1⟩ = .nein := by decide

open AustrianLawLean.SchFG.Konzession in
/-- **Frage:** Sie haben eine noch nicht getilgte Freiheitsstrafe von vier Monaten, und die Behörde hat keine Nachsicht erteilt.
    Gelten Sie für eine Schifffahrtskonzession als verlässlich?
    **Antwort:** Nein. Bei mehr als drei Monaten fehlt die Verlässlichkeit. -/
theorem frage_verlaesslich : verlaesslichkeit ⟨2026, 7, 1⟩ ⟨4, 0, true, false⟩ = .nein := by decide

open AustrianLawLean.SchFG.Strafen in
/-- **Frage:** Sie befördern als Schiffsführer gefährliche Güter, ohne dafür geeignet zu sein. Gilt dafür die höhere
    Strafspanne? **Antwort:** Ja. Die Strafe beträgt 726 bis 50 870 Euro, außer die Tat ist gerichtlich strafbar. -/
theorem frage_gefahrgut_strafe :
    rahmen ⟨2026, 7, 1⟩ .gefaehrlicheGueter = some ⟨72600, 5087000⟩ ∧ gesperrt .gefaehrlicheGueter true false = true := by
  decide

open AustrianLawLean.SchFG.Zulassung in
/-- **Frage:** Die Zulassung Ihres Bootes ist am 1. Juli 2026 abgelaufen. Müssen Sie die Urkunde zurückgeben?
    **Antwort:** Nein. Erlischt die Zulassung durch Zeitablauf, besteht diese Pflicht nicht. -/
theorem frage_urkunde_zeitablauf : rueckstellungBis ⟨2026, 7, 1⟩ .zeitablauf .keine {} = some none := by decide

end AustrianLawLean.Fragen.Schifffahrt
