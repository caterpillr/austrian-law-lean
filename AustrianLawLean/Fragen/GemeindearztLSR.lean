import AustrianLawLean.BgldGSG.Gesetz
import AustrianLawLean.StmkGSDG.Gesetz
import AustrianLawLean.TirLSRGO.Geschaeftsordnung
import AustrianLawLean.TirGSDGDV.Durchfuehrung

/-!
# Fragen: Gemeindeärztinnen und Gemeindeärzte, Landessanitätsrat, Friedhof (Burgenland, Steiermark, Tirol)

Beispielfragen an die Module zu Gemeindesanitätsdienst und Landessanitätsrat. Die Antworten gelten im Modell. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindearztLSR

/-! ## Burgenland: Gemeindeärztin oder Gemeindearzt -/

open AustrianLawLean.BgldGSG.Gesetz in
/-- **Frage:** Muss die Gemeinde im Burgenland den Vertrag mit ihrem Gemeindearzt schriftlich abschließen und der Ärztekammer mitteilen?
    **Antwort:** Ja. Der Vertrag ist schriftlich abzufassen, der Ärztekammer für Burgenland bekannt zu geben und muss vier Punkte enthalten
    (§ 2 Abs 3). Fehlt die Mitteilung an die Ärztekammer, ist diese Pflicht nicht erfüllt. Eine Rechtsfolge nennt das Gesetz dafür nicht. -/
theorem frage_bgld_vertrag_mitteilung : pflichtenAbs3Erfuellt true false true = false := by decide

open AustrianLawLean.BgldGSG.Gesetz in
/-- **Frage:** Gilt die Fassung von 2025 der Gemeindeärzte-Regeln im Burgenland auch für einen Vertrag aus dem Jahr 2020?
    **Antwort:** Nein, im Jahr 2020 galt sie noch nicht: die Fassung von § 2 Abs 1, 3 und 4 gilt erst seit 1. September 2025 (§ 6 Abs 2).
    Was damals im Einzelnen zu vereinbaren war, ist hier nicht beantwortet. -/
theorem frage_bgld_fassung : fassung2025Gilt ⟨2020, 5, 1⟩ = none := by decide

/-! ## Steiermark: Gemeindearzt, Kostenersatz für Distriktsärzte -/

open AustrianLawLean.StmkGSDG.Gesetz in
/-- **Frage:** Wie viel muss eine Gemeinde in der Steiermark dem Land für einen Distriktsarzt ersetzen?
    **Antwort:** Das ist offen, fest steht nur der Satz: 80 Prozent der Aktivbezüge, im Verhältnis der Einwohnerzahl (§ 6 Abs 4). Das Gesetz nennt
    die Bezugsgröße nicht; bei 600 von 1 000 Einwohnern und 10 000 Euro Aktivbezügen wären es 4 800 Euro. -/
theorem frage_stmk_kostenersatz : kostenersatz 1000000 600 1000 = some (48000000000, 100000) := by decide

open AustrianLawLean.StmkGSDG.Gesetz in
/-- **Frage:** Ab wann gilt in der Steiermark ein neues Ergebnis der Volkszählung für den Kostenersatz?
    **Antwort:** Das Ergebnis gilt nicht schon im Jahr der Veröffentlichung, sondern erst ab 1. Jänner des Jahres nach der Veröffentlichung (§ 6 Abs 4 Satz 2). Ein Ergebnis, das 2021 veröffentlicht wurde,
    gilt am 31. Dezember 2021 noch nicht, am 1. Jänner 2022 schon. -/
theorem frage_stmk_volkszaehlung :
    volkszaehlungAnwendbar 2021 ⟨2021, 12, 31⟩ = false ∧ volkszaehlungAnwendbar 2021 ⟨2022, 1, 1⟩ = true := by decide

/-! ## Tirol: Landessanitätsrat -/

open AustrianLawLean.TirLSRGO.Geschaeftsordnung in
/-- **Frage:** Ist der Landessanitätsrat in Tirol beschlussfähig, wenn sieben von vierzehn Mitgliedern da sind?
    **Antwort:** Ja, wenn der Vorsitz oder seine Stellvertretung unter den Anwesenden ist (§ 5 Abs 1); ohne sie nicht. Sechs Anwesende reichen nie. -/
theorem frage_tirol_beschlussfaehig :
    beschlussfaehig 7 true = some true ∧ beschlussfaehig 7 false = some false ∧ beschlussfaehig 6 true = some false := by decide

open AustrianLawLean.TirLSRGO.Geschaeftsordnung in
/-- **Frage:** Reicht in Tirol ein Umlaufbeschluss mit acht Stimmen, wenn die Stimmen binnen sieben Tagen eingehen?
    **Antwort:** Ja, wenn darunter der Vorsitz oder seine Stellvertretung ist (§ 4 Abs 8). Sieben Stimmen reichen nicht, denn es braucht mehr als die
    Hälfte von vierzehn Mitgliedern. Das gilt für dringende Angelegenheiten; angenommen ist der Antrag erst mit Stimmenmehrheit (§ 5 Abs 2).
    Der Text sagt nicht, ab wann die sieben Tage laufen; gerechnet wird ab Übersendung. -/
theorem frage_tirol_umlauf :
    umlaufGueltig ⟨2025, 1, 10⟩ 8 true 7 = some true ∧ umlaufGueltig ⟨2025, 1, 10⟩ 7 true 7 = some false := by decide

/-! ## Tirol: Gräber, Wiederbelegung -/

open AustrianLawLean.TirGSDGDV.Durchfuehrung in
/-- **Frage:** Wie tief muss ein Grab in Tirol sein, und wie weit müssen zwei Gräber auseinander liegen?
    **Antwort:** Das Grab muss bis zur Grabsohle mindestens 1,80 m tief sein, der Abstand zwischen den Grabstellen mindestens 0,30 m (§ 1 Abs 1 der
    Durchführungsverordnung von 1953, die sich auf eine frühere Fassung des Gesetzes stützt; daneben gilt die Friedhofsordnung). -/
theorem frage_tirol_grabtiefe :
    grabtiefeGenuegt 180 = true ∧ grabtiefeGenuegt 179 = false ∧ abstandGenuegt 30 = true := by decide

open AustrianLawLean.TirGSDGDV.Durchfuehrung in
/-- **Frage:** Darf in Tirol ein Grab acht Jahre nach der Beisetzung wieder belegt werden?
    **Antwort:** Nein, nicht ohne Weiteres. Vor Ablauf der zehnjährigen Ruhefrist ist eine neue Belegung nur möglich, wenn der frühere Sarg mindestens
    in 2,20 m Tiefe eingestellt war (§ 2 Abs 1). Sonst muss vorher exhumiert und tiefer gelegt werden. Ist der Sarg so tief, bleibt die Frage
    offen: Das Gesetz verlangt bei Erdgräbern mindestens zehn Jahre Ruhefrist und nennt diese Ausnahme nicht (§ 33 Abs 5 Gemeindesanitätsdienstgesetz). Die Durchführungsverordnung von 1953 stützt sich auf eine frühere Fassung des Gesetzes. -/
theorem frage_tirol_wiederbelegung :
    wiederbelegung ⟨2010, 3, 15⟩ ⟨2018, 3, 15⟩ 100 = .nurMitExhumierung ∧
    wiederbelegung ⟨2010, 3, 15⟩ ⟨2018, 3, 15⟩ 220 = .sargTiefNichtAusgeschlossen := by decide

end AustrianLawLean.Fragen.GemeindearztLSR
