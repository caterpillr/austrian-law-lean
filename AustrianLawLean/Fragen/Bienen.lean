import AustrianLawLean.VbgBZG.Bienenstand
import AustrianLawLean.BgldBZG.Bienenstand
import AustrianLawLean.KtnBiWG.Bienenstand
import AustrianLawLean.StmkBZG.Bienenstand
import AustrianLawLean.TirBWG.Bienenstand
import AustrianLawLean.OoeBZG.Bienenstand

/-!
# Fragen: Bienenstände und Wanderbienenstände in sechs Ländern

Beispielfragen an die Module der sechs Landesgesetze (Vorarlberg, Burgenland, Kärnten, Steiermark, Tirol, Oberösterreich). Die
Antworten gelten im Modell (siehe Dateikopf der Module), mit Fassung vom 24. Dezember 2026 und ohne Bestandsschutz oder Übergangsrecht,
wenn nicht anders gesagt. ‚Nein, dieses Gesetz verlangt mehr‘ und ‚Ja, diese Vorschrift steht nicht entgegen‘ sagen nichts über
Baurecht oder § 364 ABGB. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bienen

open AustrianLawLean.Grundlagen.Mindestabstand

/-! ## Vorarlberg -/

open AustrianLawLean.VbgBZG.Bienenstand in
/-- **Frage:** Ich will in Vorarlberg meinen neuen Bienenstand 6 m von der Grenze aufstellen, die Flugöffnung zeigt zum Nachbarn.
Genügt das?
**Antwort:** Nein, auf der Flugseite sind 7 m nötig (§ 2 Abs 1). Annahmen: Nachbar nicht sensibel, keine Zustimmung, kein
Flughindernis. -/
theorem frage_vbg_sechs_meter_flugseite : genuegt (heimRegel musterLage) 6 = some false := by
  decide

open AustrianLawLean.VbgBZG.Bienenstand in
/-- **Frage:** Mein Wanderbienenstand in Vorarlberg steht 450 m vom Heimbienenstand entfernt, stört dort aber die Bienenhaltung.
Darf er bleiben?
**Antwort:** Nein. 400 m sind nur die Untergrenze; der Abstand muss so groß sein, dass die Haltung nicht beeinträchtigt wird
(§ 3 Abs 1). Annahme: Der Platz ist kein Altplatz nach Abs 2. -/
theorem frage_vbg_vierhundert_reicht_nicht : wanderHeimZulaessig false 450 .ja = some .nein := by
  decide

/-! ## Burgenland -/

open AustrianLawLean.BgldBZG.Bienenstand in
/-- **Frage:** Im Burgenland ist mein Nachbar einverstanden, dass mein Hausbienenstand 5 m von seiner Grenze steht. Die Flugfront
ist zugleich 5 m von einer öffentlichen Straße. Ist das in Ordnung?
**Antwort:** Nein. Das Einverständnis wirkt nur zur Grundgrenze (§ 3 Abs 2); von öffentlichen Verkehrswegen muss die Flugfront
mindestens 10 m entfernt sein (§ 3 Abs 4). -/
theorem frage_bgld_strasse :
    genuegt (heimRegel { musterLage with zustimmung := true }) 5 = some true ∧
    genuegt (verkehrswegRegel false) 5 = some false := by
  decide

open AustrianLawLean.BgldBZG.Bienenstand in
/-- **Frage:** Ich will im Burgenland meinen Wanderbienenstand 550 m vom nächsten besiedelten Hausbienenstand aufstellen. Die Ortsimker haben
einem geringeren Abstand zugestimmt. Ist das nach § 9 zulässig?
**Antwort:** Ja, geringere Abstände als 600 m können mit den benachbarten Ortsimkern vereinbart werden (§ 9 Abs 3). Annahme: Die
550 m sind das Vereinbarte. Nicht geprüft ist § 9 Abs 1 Satz 2 (‚genügend weiter Abstand‘). -/
theorem frage_bgld_wander_vereinbart : genuegt (wanderHausRegel ⟨false, true, false⟩) 550 = some true := by
  decide

/-! ## Kärnten -/

open AustrianLawLean.KtnBiWG.Bienenstand in
/-- **Frage:** In Kärnten steht mein Bienenstand 15 m vor einer Schule, ohne Hindernis. Genügt das?
**Antwort:** Nein, vor Schulen sind 20 m nötig (§ 4 Abs 1 lit a). Mit einem 2,5 m hohen Hindernis und ohne zu befürchtende
Belästigung wären es 15 m (Abs 2). -/
theorem frage_ktn_schule_zwanzig : genuegt (heimRegel ⟨.sensibel, false, false, false, .ja⟩) 15 = some false := by
  decide

open AustrianLawLean.KtnBiWG.Bienenstand in
/-- **Frage:** Kann ich in Kärnten gegenüber einem sonstigen Nachbarn auf 4 m gehen, wenn ein 2,5 m hohes Hindernis steht, aber
offen ist, ob Belästigungen zu befürchten sind?
**Antwort:** Offen. Die Verringerung nach Abs 2 setzt voraus, dass Belästigungen nicht zu befürchten sind. Annahme: keine Zustimmung der
Nachbarn (Abs 1 lit c). -/
theorem frage_ktn_offen_belaestigung : genuegt (heimRegel ⟨.sonst, true, false, false, .offen⟩) 4 = none := by
  decide

/-! ## Steiermark -/

open AustrianLawLean.StmkBZG.Bienenstand in
/-- **Frage:** In der Steiermark steht mein neuer Bienenstand 5 m vom Verkehrsweg, die Flugöffnungen zeigen dorthin. Davor steht
in 4 m Abstand eine 2 m hohe, zweckentsprechende Mauer, die beidseitig 2 m länger ist als der Stand. Lässt § 4 das zu?
**Antwort:** Ja, mit Scheidemittel ist ein geringerer Abstand als 7 m zulässig (§ 4 Abs 2 lit a). Annahme: kein Bescheid des
Bürgermeisters mit Abweichungen; andere Abstandsvorschriften bleiben unberührt (§ 2). -/
theorem frage_stmk_scheidemittel : genuegt (heimRegel { musterLage with scheidemittel := true }) 5 = some true := by
  decide

open AustrianLawLean.StmkBZG.Bienenstand in
/-- **Frage:** Ich stelle in der Steiermark einen Wanderbienenstand mit 60 Völkern 900 m vom nächsten Ortsbienenstand auf. Reicht
das?
**Antwort:** Nein, bei mehr als 50 Völkern sind 1000 m nötig (§ 12 Abs 2). Annahme: kein Einverständnis der Ortsimker. -/
theorem frage_stmk_wander_900 : genuegt (wanderOrtRegel 60 false) 900 = some false := by
  decide

/-! ## Tirol -/

open AustrianLawLean.TirBWG.Bienenstand in
/-- **Frage:** Mein Bienenstand in Tirol hat 45 Stöcke (ohne Begattungskästchen) und wird neu aufgestellt. Reichen 150 m zu einem
anderen Bienenstand?
**Antwort:** Nein, bei mehr als 40 Stöcken sind 200 m nötig (§ 4). Annahme: keine Vereinbarung zwischen den Haltern. -/
theorem frage_tirol_45_stoecke : genuegt (standRegel .keine 45 false) 150 = some false := by
  decide

open AustrianLawLean.TirBWG.Bienenstand in
/-- **Frage:** Mein Stand mit 70 Stöcken stand schon rechtmäßig und eingetragen, als die Novelle 2025 in Kraft trat, und wurde
nicht verlegt oder erweitert. Muss er jetzt 500 m Abstand halten?
**Antwort:** Nein, für ihn gilt § 4 in der alten Fassung weiter, also 200 m (§ 14 Abs 6). Annahme: kein Fall des § 14 Abs 2 bis 4
und keine Vereinbarung. -/
theorem frage_tirol_altbestand : standRegel .bestand2025 70 false = .mindestens 200 := by
  decide

/-! ## Oberösterreich -/

open AustrianLawLean.OoeBZG.Bienenstand in
/-- **Frage:** In Oberösterreich stelle ich einen Heimbienenstand 8 m von der Grenze auf, mit Vereinbarung mit den Eigentümern
der betroffenen Nachbargrundstücke über diesen Abstand. Ist das nach § 3 zulässig?
**Antwort:** Ja, ein geringerer Abstand als 10 m ist zulässig, wenn er vereinbart wird (§ 3 Abs 2 lit a). -/
theorem frage_ooe_vereinbarung : genuegt (heimRegel { musterLage with vereinbart := true }) 8 = some true := by
  decide

open AustrianLawLean.OoeBZG.Bienenstand in
/-- **Frage:** In Oberösterreich soll ein Wanderbienenstand mit 31 Völkern 800 m von einem Heimbienenstand stehen. Reicht das?
**Antwort:** Nein, bei mehr als 30 Völkern sind 1000 m nötig (§ 8 Abs 2). Annahme: keine Vereinbarung nach Abs 3. -/
theorem frage_ooe_wander_31 (w : AustrianLawLean.Grundlagen.Wertung.Wertung) :
    wanderStandZulaessig 31 false 800 w = some .nein :=
  mitBeeintraechtigung_zu_nah 1000 800 w (by decide)

end AustrianLawLean.Fragen.Bienen
