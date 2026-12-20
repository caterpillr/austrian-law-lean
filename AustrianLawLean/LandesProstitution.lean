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

-- Modultabelle: Vergleich der vier Gesetze (WPG 2011, Stmk ProstG, K-PRG, NÖ ProstG) | `altersgrenze_gleich`, `kaernten_abstand_genuegt_auch_noe`, `umkreis_grenzen`, `meldefristen_grenzen`, `fiktionen`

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
theorem kaernten_abstand_genuegt_auch_noe (m : Nat) (h : KtnProstG.abstandAusreichend (some m) = .ja) :
    NOeProstG.umkreisAusreichend (some m) = .ja := by
  simp only [KtnProstG.abstandAusreichend, NOeProstG.umkreisAusreichend] at h ⊢
  by_cases h1 : 300 < m
  · have h2 : 250 < m := by omega
    simp [h2, Grundlagen.Wertung.Wertung.ofBool]
  · simp [h1, Grundlagen.Wertung.Wertung.ofBool] at h

/-- Die Grenze ist in beiden Ländern scharf: 300 m in Kärnten, 250 m in Niederösterreich, jeweils der letzte
Wert, der noch im Umkreis liegt. -/
theorem umkreis_grenzen :
    KtnProstG.abstandAusreichend (some 300) = .nein ∧ KtnProstG.abstandAusreichend (some 301) = .ja ∧
    NOeProstG.umkreisAusreichend (some 250) = .nein ∧ NOeProstG.umkreisAusreichend (some 251) = .ja := by
  decide

/-- Nicht-Leerheit: 260 m genügen in Niederösterreich, nicht in Kärnten. -/
example : NOeProstG.umkreisAusreichend (some 260) = .ja ∧ KtnProstG.abstandAusreichend (some 260) = .nein := by decide

/-! ## Anzeige und Meldung -/

/-- Die Fristen gelten für verschiedene Pflichten und sind nicht ineinander umrechenbar: Wien eine Woche für die
Änderung der Daten Ausübender, Steiermark drei Tage nach der Aufnahme, Kärnten spätestens einen Tag vor der
Ausübung, Niederösterreich „vorher“ ohne Frist. Beispiel mit einem Ereignis am Montag, 1. 3. 2027 (Wien, Steiermark) bzw. einer Ausübung am
Mittwoch, 10. 3. 2027 (Kärnten); das Fristende ist hier kein freier Tag. -/
theorem meldefristen_grenzen :
    WrProstG.aenderungAnzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja ∧
    WrProstG.aenderungAnzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein ∧
    StmkProstG.meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ = .ja ∧
    StmkProstG.meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ = .nein ∧
    KtnProstG.meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = .ja ∧
    KtnProstG.meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .nein := by
  decide +kernel

/-! ## Genehmigung kraft Fristablauf -/

/-- Kärnten: die Bordellbewilligung gilt nach sechs Monaten als erteilt (§ 5 Abs 4). Steiermark: die
Genehmigung gilt nach drei Monaten nur in Verfahren nach § 9 (verantwortliche Vertretung), nicht für die
Bordellbewilligung (§ 11a Abs 1). Die beiden Fristen sind deshalb nicht vergleichbar. Beispiel: derselbe Antragstag (Montag, 8. 3. 2027),
am 9. 6. 2027 ist die steirische Frist von drei Monaten abgelaufen (`ja`), die Kärntner Frist von sechs Monaten noch nicht (`nein`); am 9. 9.
2027 ist die Kärntner Fiktion eingetreten, unter der Annahme, dass die Voraussetzungen der §§ 9 und 10 K-DLG erfüllt sind. -/
theorem fiktionen :
    StmkProstG.fiktionVertreter ⟨2027, 3, 8⟩ 0 none ⟨2027, 6, 9⟩ .ja = .ja ∧
    KtnProstG.fiktionErteilt ⟨2027, 3, 8⟩ none ⟨2027, 6, 9⟩ .ja = .nein ∧
    KtnProstG.fiktionErteilt ⟨2027, 3, 8⟩ none ⟨2027, 9, 9⟩ .ja = .ja := by
  decide +kernel

/-! ## Höchststrafen -/

/-- Die Steiermark droht für Bordelle ohne Bewilligung bis 10.000 Euro (§ 15 Abs 1 Z 4, Abs 2 Z 1), Kärnten bis
5.400 Euro. Niederösterreich kennt kein Bewilligungserfordernis für Bordelle; sein Höchstsatz von 3.600 Euro
gilt für alle Verstöße des § 6 und wird hier nicht verglichen. Vergleich der eingetragenen Beträge (entfaltet die
Definitionen). -/
theorem stmk_hoeher_als_ktn :
    StmkProstG.hoechststrafe 4 false = some 10000 ∧ KtnProstG.Tat.hoechststrafe .bordellOhneBewilligung false = 5400 ∧
    StmkProstG.hoechststrafe 4 false ≠ some (KtnProstG.Tat.hoechststrafe .bordellOhneBewilligung false) := by
  decide

/-- Die Wiederholung verdoppelt die Höchststrafe nicht überall: Steiermark (10.000 auf 20.000) und
Niederösterreich (3.600 auf 7.200) verdoppeln, Kärnten (5.400 auf 7.200) nicht. Vergleich der eingetragenen Beträge (entfaltet
die Definitionen). -/
theorem wiederholung_uneinheitlich :
    StmkProstG.hoechststrafe 4 true = some (2 * 10000) ∧
    NOeProstG.hoechststrafe true = 2 * NOeProstG.hoechststrafe false ∧
    KtnProstG.Tat.hoechststrafe .bordellOhneBewilligung true ≠
      2 * KtnProstG.Tat.hoechststrafe .bordellOhneBewilligung false := by
  decide

end AustrianLawLean.LandesProstitution
