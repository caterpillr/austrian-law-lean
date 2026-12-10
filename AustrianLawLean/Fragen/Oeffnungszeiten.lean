import AustrianLawLean.OeZG.Geltung
import AustrianLawLean.OeZG.Offenhaltezeiten

/-!
# Fragen: Öffnungszeiten

Beispielfragen an die Module von AP 71 (Öffnungszeitengesetz 2003). Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Oeffnungszeiten

/-! ## Samstag und Sonn- und Feiertage -/

open OeZG.Geltung OeZG.Offenhaltezeiten in
/-- **Frage:** Mein Modegeschäft liegt in einer Gemeinde ohne besondere Verordnung. Darf ich am Samstag, dem
    5. Dezember 2026, bis 19 Uhr offen halten? **Antwort:** Nein, an Samstagen dürfen die Verkaufsstellen von 6
    bis 18 Uhr offen gehalten werden (§ 4 Abs 1 ÖZG), danach sind sie geschlossen zu halten (§ 3). -/
theorem frage_samstag_19_uhr :
    darfOffenHalten keine mode ⟨2026, 12, 5⟩ 600 1140 = some false := by
  decide

open OeZG.Geltung OeZG.Offenhaltezeiten in
/-- **Frage:** Darf ich mein Geschäft am Dienstag, dem 8. Dezember 2026 (Mariä Empfängnis), offen halten, wenn der
    Landeshauptmann keine Verordnung erlassen hat? **Antwort:** Nein, an Feiertagen sind die Verkaufsstellen
    geschlossen zu halten, soweit nicht eine Verordnung nach § 5 Abs 2 ÖZG Zeiten festlegt (§ 3, § 5 Abs 1 ÖZG;
    der Feiertag steht in § 7 Abs 2 ARG). -/
theorem frage_feiertag_ohne_verordnung :
    darfOffenHalten keine mode ⟨2026, 12, 8⟩ 480 720 = some false := by
  decide

/-! ## Zeiten im Dezember -/

open OeZG.Geltung OeZG.Offenhaltezeiten in
/-- **Frage:** Darf mein Blumengeschäft am Heiligabend, Donnerstag, dem 24. Dezember 2026, bis 18 Uhr offen
    haben (ein Modegeschäft ebenso)? **Antwort:** Ja für das Blumengeschäft (Naturblumen), nein für das
    Modegeschäft, das nur bis 14 Uhr offen halten darf (§ 6 Abs 1 ÖZG). -/
theorem frage_heiligabend :
    darfOffenHalten keine { betrieb := blumenladen, ware := .naturblumen } ⟨2026, 12, 24⟩ 360 1080 = some true ∧
    darfOffenHalten keine mode ⟨2026, 12, 24⟩ 360 1080 = some false := by
  decide

/-! ## Kunden und Wochenstunden -/

open OeZG.Geltung OeZG.Offenhaltezeiten in
/-- **Frage:** Um 21 Uhr sperre ich zu, ein Kunde ist noch im Laden. Darf ich ihm um 21.10 Uhr noch etwas
    verkaufen? **Antwort:** Ja, Kunden, die am Ende der Ladenöffnungszeit im Laden anwesend sind, dürfen noch
    bedient werden (§ 10 ÖZG); einem Kunden, der erst nach 21 Uhr hereinkommt, im Modell nicht. -/
theorem frage_kunde_bei_ende :
    darfBedienen keine mode ⟨2026, 12, 7⟩ 1270 true = some true := by
  decide

open OeZG.Geltung OeZG.Offenhaltezeiten in
/-- **Frage:** Darf ich mein Modegeschäft Montag bis Freitag von 6 bis 21 Uhr und am Samstag von 6 bis 18 Uhr
    (also so lang, wie § 4 Abs 1 es je Tag erlaubt) offen halten (ohne Verordnung)? **Antwort:** Nein, die
    Gesamtoffenhaltezeit darf in einer Kalenderwoche 72 Stunden nicht überschreiten (§ 4 Abs 3 ÖZG); fünf
    Tage zu 15 Stunden und ein Tag zu 12 Stunden sind 87 Stunden. Länger als bis 18 Uhr am Samstag geht
    ohnehin nicht (§ 4 Abs 1, § 3). -/
theorem frage_72_stunden :
    gesamtOk keine .allgemein
      [(360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1080)] = false := by
  decide

open OeZG.Geltung OeZG.Offenhaltezeiten in
/-- **Frage:** Der Landeshauptmann hat festgelegt, dass die Verkaufsstellen ab 5 Uhr offen gehalten werden dürfen.
    Darf meine Bäckerei dann auch am Samstag, dem 5. Dezember 2026, schon um 5 Uhr aufsperren? **Antwort:** Nein,
    erst um 5.30 Uhr (§ 4 Abs 2 ÖZG). Die Festlegung nach § 4a Abs 1 Z 1 ÖZG gilt nur „an Werktagen ausgenommen
    Samstag“; sie verlegt den Beginn Montag bis Freitag auf 5 Uhr (am Montag, dem 7. Dezember, ab 5 Uhr). Das folgt
    aus dem Wortlaut des Gesetzes; eine Gerichtsentscheidung dazu wurde nicht gefunden. -/
theorem frage_baeckerei_samstag :
    fenster { ab5Uhr := true } { betrieb := blumenladen, ware := .baeckerei } ⟨2026, 12, 5⟩ = .offen 330 1080 ∧
    fenster { ab5Uhr := true } { betrieb := blumenladen, ware := .baeckerei } ⟨2026, 12, 7⟩ = .offen 300 1260 := by
  decide

end AustrianLawLean.Fragen.Oeffnungszeiten
