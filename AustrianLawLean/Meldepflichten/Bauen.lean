import AustrianLawLean.Bauordnung.Baubeginn

/-!
# Mitteilungen an die Baubehörde für die Übersicht (Burgenland, Kärnten, Steiermark)

Die Zeilen der Seite „Meldepflichten“ zu kleinen Bauvorhaben, die ohne Bewilligung, aber nicht ohne Mitteilung ausgeführt werden: § 16 Abs 1 Bgld. BauG 1997 (`LBG40020734`),
§ 7 Abs 4 K-BO 1996 (`LKT40020954`), § 21 Abs 3 Stmk. BauG (`LST40035841`). Abgerufen am 30. Dezember 2026.

Die Sätze sagen, dass das Modell für ein Beispiel eine Mitteilung verlangt und wann man danach beginnen darf. Die Grenzen, bis zu denen die Mitteilung genügt, stehen in den Querschnitten der Länder.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Mitteilung kleiner Bauvorhaben in Burgenland, Kärnten und der Steiermark | `bgld_mitteilung_14_tage`, `ktn_mitteilung_vorher`, `stmk_mitteilung_vorher`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.Bauen

open AustrianLawLean.Grundlagen.Bauen AustrianLawLean.Bauordnung

/-- § 16 Abs 1 Bgld. BauG: Ein Gartenhaus mit 15 m² ist mitzuteilen, spätestens 14 Tage vor Baubeginn. -/
theorem bgld_mitteilung_14_tage :
    verfahren .burgenland (.gartenhaus (qm 15) 250 400 true) Lage.hausgarten = some .mitteilung ∧
    start .burgenland .mitteilung = some (.tageNachMitteilung 14) ∧ BgldBauG.mitteilungsfristTage = 14 := by decide +kernel

/-- § 7 Abs 4 K-BO: Ein Gartenhaus mit 15 m² ist vor dem Beginn der Ausführung mitzuteilen. -/
theorem ktn_mitteilung_vorher :
    verfahren .kaernten (.gartenhaus (qm 15) 250 400 true) Lage.hausgarten = some .mitteilung ∧
    start .kaernten .mitteilung = some .nachMitteilung := by decide +kernel

/-- § 21 Abs 3 Stmk. BauG: Ein Gartenhaus mit 15 m² als Nebengebäude ist vor der Ausführung der Gemeinde mitzuteilen. -/
theorem stmk_mitteilung_vorher :
    verfahren .steiermark (.gartenhaus (qm 15) 250 400 true) Lage.hausgarten = some .mitteilung ∧
    start .steiermark .mitteilung = some .nachMitteilung := by decide +kernel

end AustrianLawLean.Meldepflichten.Bauen
