import AustrianLawLean.WrProstG.Querschnitt
import AustrianLawLean.StmkProstG.Querschnitt
import AustrianLawLean.KtnProstG.Querschnitt
import AustrianLawLean.NOeProstG.Querschnitt

/-!
# Landesrecht Prostitution im Vergleich (Wien, Steiermark, Kärnten, Niederösterreich)

Vergleich der vier Module `WrProstG`, `StmkProstG`, `KtnProstG` und `NOeProstG`. Die Gesetze selbst sind in
den Dateiköpfen der Module zitiert (RIS, Fassung vom 15. Dezember 2026). Verglichen werden die Regeln, die
in den jeweils genannten Gesetzen stehen; ungleiche Pflichten werden als solche genannt, nicht gleichgesetzt. Gesetze anderer Länder (Oberösterreich:
Oö. Sexualdienstleistungsgesetz, Tirol, Salzburg, Vorarlberg, Burgenland) sind nicht Teil dieses Vergleichs.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LandesProstitution

/-! ## Mindestalter -/

/-- In allen vier Ländern gilt die Grenze 18: bei 17 Jahren ist die Ausübung verboten, bei 18 nicht (ohne
pflegschaftsbehördliche Bedenken und ohne Gesundheitsmangel). Das Kärntner Gesetz spricht von
„eigenberechtigt“ (Lesart: Volljährigkeit, § 21 Abs 2 ABGB). -/
theorem altersgrenze_gleich :
    WrProstG.ausuebungVerboten 17 false false = true ∧ WrProstG.ausuebungVerboten 18 false false = false ∧
    StmkProstG.ausuebungVerboten 17 false = true ∧ StmkProstG.ausuebungVerboten 18 false = false ∧
    KtnProstG.eigenberechtigt 17 = false ∧ KtnProstG.eigenberechtigt 18 = true ∧
    NOeProstG.verboten 17 false = true ∧ NOeProstG.verboten 18 false = false := by
  decide

/-- Nicht-Leerheit: pflegschaftsbehördliche Bedenken wirken bei Volljährigen in Wien, der Steiermark und NÖ.
Kärnten kennt diesen Grund nicht. -/
example : WrProstG.ausuebungVerboten 30 true false = true ∧ StmkProstG.ausuebungVerboten 30 true = true ∧
    NOeProstG.verboten 30 true = true := by decide

/-! ## Umkreis um Schulen und ähnliche Einrichtungen -/

/-- Kärnten (300 m) ist strenger als Niederösterreich (250 m): jeder Abstand, der in Kärnten genügt, genügt
auch in Niederösterreich. Die Listen der Einrichtungen unterscheiden sich, das wird hier nicht verglichen. -/
theorem kaernten_strenger_als_noe (m : Nat) (h : KtnProstG.abstandAusreichend m = true) :
    NOeProstG.umkreisAusreichend m = true := by
  simp only [KtnProstG.abstandAusreichend, NOeProstG.umkreisAusreichend, decide_eq_true_eq] at h ⊢
  omega

/-- Die Grenze ist in beiden Ländern scharf: 300 m in Kärnten, 250 m in Niederösterreich, jeweils der letzte
Wert, der noch im Umkreis liegt. -/
theorem umkreis_grenzen :
    KtnProstG.abstandAusreichend 300 = false ∧ KtnProstG.abstandAusreichend 301 = true ∧
    NOeProstG.umkreisAusreichend 250 = false ∧ NOeProstG.umkreisAusreichend 251 = true := by
  decide

/-- Nicht-Leerheit: 260 m genügen in Niederösterreich, nicht in Kärnten. -/
example : NOeProstG.umkreisAusreichend 260 = true ∧ KtnProstG.abstandAusreichend 260 = false := by decide

/-! ## Anzeige und Meldung -/

/-- Die Fristen gelten für verschiedene Pflichten und sind nicht ineinander umrechenbar: Wien eine Woche für die
Änderung der Daten Ausübender, Steiermark drei Tage nach der Aufnahme, Kärnten spätestens einen Tag vor der
Ausübung (Lesart), Niederösterreich „vorher“ ohne Frist. -/
theorem meldefristen_grenzen :
    WrProstG.aenderungAnzeigeRechtzeitig 7 = true ∧ WrProstG.aenderungAnzeigeRechtzeitig 8 = false ∧
    StmkProstG.meldungRechtzeitig 3 = true ∧ StmkProstG.meldungRechtzeitig 4 = false ∧
    KtnProstG.meldungRechtzeitig 1 = true ∧ KtnProstG.meldungRechtzeitig 0 = false := by
  decide

/-! ## Genehmigung kraft Fristablauf -/

/-- Kärnten: die Bordellbewilligung gilt nach sechs Monaten als erteilt (§ 5 Abs 4). Steiermark: die
Genehmigung gilt nach drei Monaten nur in Verfahren nach § 9 (verantwortliche Vertretung), nicht für die
Bordellbewilligung (§ 11a Abs 1). Die beiden Fristen sind deshalb nicht vergleichbar. -/
theorem fiktionen :
    KtnProstG.fiktionErteilt 6 false = true ∧ KtnProstG.fiktionErteilt 5 false = false ∧
    StmkProstG.fiktionVertreter 3 false = true ∧ StmkProstG.fiktionVertreter 2 false = false := by
  decide

/-! ## Höchststrafen -/

/-- Die Steiermark droht für Bordelle ohne Bewilligung bis 10.000 Euro (§ 15 Abs 1 Z 4, Abs 2 Z 1), Kärnten bis
5.400 Euro. Niederösterreich kennt kein Bewilligungserfordernis für Bordelle; sein Höchstsatz von 3.600 Euro
gilt für alle Verstöße des § 6 und wird hier nicht verglichen. -/
theorem stmk_hoeher_als_ktn :
    StmkProstG.hoechststrafe 4 false = some 10000 ∧ KtnProstG.Tat.hoechststrafe .bordellOhneBewilligung false = 5400 ∧
    StmkProstG.hoechststrafe 4 false ≠ some (KtnProstG.Tat.hoechststrafe .bordellOhneBewilligung false) := by
  decide

/-- Die Wiederholung verdoppelt die Höchststrafe nicht überall: Steiermark (10.000 auf 20.000) und
Niederösterreich (3.600 auf 7.200) verdoppeln, Kärnten (5.400 auf 7.200) nicht. -/
theorem wiederholung_uneinheitlich :
    StmkProstG.hoechststrafe 4 true = some (2 * 10000) ∧
    NOeProstG.hoechststrafe true = 2 * NOeProstG.hoechststrafe false ∧
    KtnProstG.Tat.hoechststrafe .bordellOhneBewilligung true ≠
      2 * KtnProstG.Tat.hoechststrafe .bordellOhneBewilligung false := by
  decide

end AustrianLawLean.LandesProstitution
