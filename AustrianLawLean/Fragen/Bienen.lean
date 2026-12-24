import AustrianLawLean.VbgBZG.Bienenstand
import AustrianLawLean.BgldBZG.Bienenstand
import AustrianLawLean.KtnBiWG.Bienenstand
import AustrianLawLean.StmkBZG.Bienenstand
import AustrianLawLean.TirBWG.Bienenstand
import AustrianLawLean.OoeBZG.Bienenstand

/-!
# Fragen: Bienenstände und Wanderbienenstände in sechs Ländern

Beispielfragen an die Module der sechs Landesgesetze (Vorarlberg, Burgenland, Kärnten, Steiermark, Tirol, Oberösterreich). Die
Antworten gelten im Modell (siehe Dateikopf der Module), mit Fassung vom 24. Dezember 2026 und ohne Bestandsschutz, wenn nicht
anders gesagt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bienen

/-! ## Vorarlberg: Abstand zur Grenze -/

open AustrianLawLean.VbgBZG.Bienenstand in
/-- **Frage:** Ich will in Vorarlberg meinen Bienenstand 6 m von der Grenze aufstellen, und die Flugöffnung zeigt zum Nachbarn.
Darf ich das?
**Antwort:** Nein, auf der Flugseite sind 7 m nötig (§ 2 Abs 1). Annahmen: Nachbar nicht sensibel, keine Zustimmung, kein
Flughindernis. -/
theorem frage_vbg_sechs_meter_flugseite :
    heimEingehalten 6 true false false false false = some false := by
  decide

open AustrianLawLean.VbgBZG.Bienenstand in
/-- **Frage:** Mein Nachbar ist eine Volksschule. Mein Bienenstand steht 6 m von der Grenze, die Flugöffnungen zeigen zur Seite.
Reicht das in Vorarlberg?
**Antwort:** Nein, gegenüber Schulen sind an jeder Seite 7 m nötig (§ 2 Abs 3), auch ohne Flugseite zum Nachbarn. -/
theorem frage_vbg_schule_sieben :
    heimEingehalten 6 false true false false false = some false := by
  decide

/-! ## Burgenland: Hausbienenstand und Wanderbienenstand -/

open AustrianLawLean.BgldBZG.Bienenstand in
/-- **Frage:** Im Burgenland stelle ich einen neuen Hausbienenstand auf, seine Flugöffnungen zeigen zum fremden Grundstück. Wie
weit muss er von der Grenze weg sein, und sind 9 m genug?
**Antwort:** Nein, 9 m genügen nicht, es sind 10 m nötig (§ 3 Abs 1). Annahmen: Neuaufstellung, ohne Trennwand, ohne Zustimmung. -/
theorem frage_bgld_neun_meter :
    heimMindestabstand true true false false false = some 10 ∧ decide (10 ≤ 9) = false := by
  decide

open AustrianLawLean.BgldBZG.Bienenstand in
/-- **Frage:** Ich will einen Wanderbienenstand 550 m vom nächsten besiedelten Hausbienenstand aufstellen. Ist das zulässig?
**Antwort:** Nein, es sind mindestens 600 m Luftlinie nötig (§ 9 Abs 2). Annahmen: keine Vereinbarung mit den Ortsimkern (§ 9 Abs 3), keine Zulassung durch den Bürgermeister (§ 9 Abs 4), und der Wanderplatz ist nicht im Fünfjahres-Anspruch des Satzes 2. -/
theorem frage_bgld_wander_550 :
    wanderAbstandHaus false = some 600 ∧ decide (600 ≤ 550) = false := by
  decide

/-! ## Kärnten: Abstand zu Schulen und Straßen -/

open AustrianLawLean.KtnBiWG.Bienenstand in
/-- **Frage:** In Kärnten steht mein Bienenstand 15 m vor einer Schule. Ist das genug?
**Antwort:** Nein, vor Schulen sind 20 m nötig (§ 4 Abs 1 lit a). Annahme: kein Flughindernis und keine Höhe nach Abs 2; mit einem
2,5 m hohen Hindernis und Belästigungsfreiheit wären 15 m genug. -/
theorem frage_ktn_schule_zwanzig :
    heimMindestabstand .sensibel false false false .nein = some 20 ∧ decide (20 ≤ 15) = false := by
  decide

open AustrianLawLean.KtnBiWG.Bienenstand in
/-- **Frage:** Kann ich in Kärnten gegenüber einem sonstigen Nachbarn auf 4 m gehen, wenn ein 2,5 m hohes Hindernis steht, aber
offen ist, ob Belästigungen zu befürchten sind?
**Antwort:** Offen. Die Verringerung nach Abs 2 hängt an der Wertung ‚Belästigungen nicht zu befürchten‘. Das Modell entscheidet
sie nicht und sagt daher `none`. -/
theorem frage_ktn_offen_belaestigung :
    heimMindestabstand .sonst true false false .offen = none := by
  decide

/-! ## Steiermark: Hausbienenstand mit Scheidemittel und Ortsbienenstand -/

open AustrianLawLean.StmkBZG.Bienenstand in
/-- **Frage:** In der Steiermark steht mein Bienenstand 5 m vom Verkehrsweg, dessen Flugöffnungen dorthin zeigen. Davor steht eine
2 m hohe Mauer in 4 m Abstand, die beidseitig 2 m länger ist als der Stand. Ist das zulässig?
**Antwort:** Offen. Das Gesetz lässt mit Scheidemittel einen geringeren Abstand als 7 m zu (§ 4 Abs 2 lit a), nennt aber keine
Untergrenze. Ob 5 m genügen, sagt das Modell nicht; es sagt `none`. -/
theorem frage_stmk_scheidemittel_offen :
    heimMindestabstand true true false true false false = none := by
  decide

open AustrianLawLean.StmkBZG.Bienenstand in
/-- **Frage:** Ich stelle in der Steiermark einen Wanderbienenstand mit 60 Völkern auf, 900 m vom nächsten Ortsbienenstand entfernt.
Reicht das?
**Antwort:** Nein, bei mehr als 50 Völkern sind 1000 m nötig (§ 12 Abs 2). Annahme: kein Einverständnis der Ortsimker nach Abs 3. -/
theorem frage_stmk_wander_900 :
    wanderAbstandOrt 60 false = some 1000 ∧ decide (1000 ≤ 900) = false := by
  decide

/-! ## Tirol: Abstand zur Grenze und zwischen Ständen -/

open AustrianLawLean.TirBWG.Bienenstand in
/-- **Frage:** In Tirol stelle ich einen Bienenstand mit den Flugöffnungen zum Nachbarn 5 m von der Grenze auf, ohne Hindernis
und ohne Zustimmung. Ist das genug?
**Antwort:** Nein, auf der Flugseite sind 7 m nötig (§ 3 Abs 1 lit a). Annahme: der Nachbar ist nicht sensibel und die Lage ist
nicht nach Abs 2 begünstigt. -/
theorem frage_tirol_fuenf_meter :
    heimMindestabstand false true false false false .nein = some 7 ∧ decide (7 ≤ 5) = false := by
  decide

open AustrianLawLean.TirBWG.Bienenstand in
/-- **Frage:** Mein Bienenstand in Tirol hat 45 Bienenstöcke. Wie weit muss er von anderen Bienenständen weg sein? Reichen 150 m?
**Antwort:** Nein, bei mehr als 40 Stöcken sind 200 m nötig (§ 4). -/
theorem frage_tirol_45_stoecke :
    standAbstand 45 = some 200 ∧ decide (200 ≤ 150) = false := by
  decide

/-! ## Oberösterreich: Vereinbarung und Wanderbienenstand -/

open AustrianLawLean.OoeBZG.Bienenstand in
/-- **Frage:** In Oberösterreich stelle ich einen Heimbienenstand 8 m von der Grenze auf, mit schriftlicher Vereinbarung mit dem
Nachbarn. Ist das zulässig?
**Antwort:** Ja, eine schriftliche Vereinbarung mit dem Nachbarn lässt einen geringeren Abstand als 10 m zu (§ 3 Abs 2 lit a); welcher
Abstand genau, nennt das Gesetz nicht. Das Modell sagt deshalb `none`. -/
theorem frage_ooe_vereinbarung_offen :
    heimMindestabstand false true false false false = none := by
  decide

open AustrianLawLean.OoeBZG.Bienenstand in
/-- **Frage:** Ein Wanderbienenstand in Oberösterreich mit 31 Völkern soll 800 m vom nächsten Heimbienenstand stehen. Reicht das?
**Antwort:** Nein, bei mehr als 30 Völkern sind 1000 m nötig (§ 8 Abs 2). -/
theorem frage_ooe_wander_31 :
    wanderAbstandStand 31 false = some 1000 ∧ decide (1000 ≤ 800) = false := by
  decide

end AustrianLawLean.Fragen.Bienen
