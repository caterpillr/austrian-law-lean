import AustrianLawLean.ABGB.Geschaeftsfaehigkeit
import AustrianLawLean.ABGB.Testierfaehigkeit
import AustrianLawLean.EheG.Ehefaehigkeit
import AustrianLawLean.FSG.Mindestalter
import AustrianLawLean.JGG.Strafmuendigkeit
import AustrianLawLean.KJBG.Altersgrenzen
import AustrianLawLean.NRWO.Wahlrecht
import AustrianLawLean.WrJSchG.Strafen

/-!
# Altersgrenzen im österreichischen Bundesrecht (Übersicht)

Fassung: RIS, geltende Fassung am 3. Dezember 2026. Die genauen Fassungsdaten, Dokumentnummern und
Wortlaute stehen in den jeweils importierten Modulen (`ABGB.Geschaeftsfaehigkeit`,
`ABGB.Testierfaehigkeit`, `EheG.Ehefaehigkeit`, `FSG.Mindestalter`, `JGG.Strafmuendigkeit`,
`KJBG.Altersgrenzen`, `NRWO.Wahlrecht`, `WrJSchG.Strafen`).

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* In den acht hier importierten Modulen treten genau zehn Altersstufen auf: **7, 13, 14, 15, 16, 17, 18, 20, 21
  und 24** Jahre. In den Zwischenjahren (etwa 8 bis 12, 19, 22 und 23) ändert sich im Modell keine
  einzige Rechtsstellung (`zwischen_7_und_12_unveraendert`, `mit_18_und_19_gleich`,
  `mit_21_bis_23_gleich`).
* **Bündelung bei 14 Jahren (`vierzehn_buendel`):** Mit der Mündigkeit (§ 21 Abs 2 ABGB) ändern sich
  fünf Rechtsstellungen zugleich: freie Verfügung über eigenes Einkommen (§ 170 Abs 2 ABGB),
  selbständiger Dienstvertrag (§ 171 ABGB), notarielles Testament (§ 569 ABGB), Strafmündigkeit im
  Verwaltungsstrafrecht (§ 4 Abs 1 VStG) und im gerichtlichen Strafrecht (§ 4 JGG — dort nach OGH
  RS0103987 aber erst ab Ablauf des 14. Geburtstages). Auch für § 4 Abs 1 VStG sagt VwGH 84/03/0354
  (Rechtssatz), die Strafmündigkeit trete ‚erst am Tag NACH dem 14. Geburtstag‘ ein. Die Tabelle rechnet
  mit ganzen Jahren (Mindestalter, notwendige Bedingung) und zeigt diesen einen Tag weder für das JGG noch
  für das VStG; die tagesgenauen Regeln stehen in `JGG.Strafmuendigkeit.strafmuendigAmTag` und
  `WrJSchG.strafmuendigAmTag` (Issue 81, siehe `Grundlagen/Lebensalter.lean`).
* **Spannung zwischen Zivil- und Arbeitsrecht (`dienstvertrag_aber_kinderarbeit`):** Mit 14 darf man
  nach § 171 ABGB zivilrechtlich selbst einen Dienstvertrag schließen, gilt aber nach § 2 KJBG (unter
  15 oder noch in der Schulpflicht) arbeitsrechtlich noch als Kind.
* **Strafmündigkeit vor Wahlrecht vor Volljährigkeit (`strafmuendig_vor_wahlrecht`):** Man ist ab 14
  strafmündig, darf erst ab 16 den Nationalrat wählen (Art 26 Abs 1 B-VG) und erst ab 18 heiraten
  (§ 1 EheG), ein eigenhändiges Testament errichten (§ 569 ABGB) oder kandidieren (Art 26 Abs 4 B-VG).
* **Volljährigkeit ist nicht das Ende (`volljaehrig_aber_nicht_alles`):** Mit 18 ist man volljährig,
  aber drei Bundesgrenzen liegen darüber: 20 (Klasse A mit Vorbesitz A2), 21 (Ende des Status „junger
  Erwachsener“ im JGG, C/CE, D1, dreirädrige Klasse A über 15 kW) und 24 (Klasse A direkt, D/DE).
  Erst ab 24 ist jede modellierte Grenze erreicht (`mit_24_alles_erreicht`).

## Nicht modelliert

* Altersgrenzen im Landesrecht (insbesondere Jugendschutz: siehe `Jugendschutz` und `WrJSchG`).
* Weitere Gesetze mit Altersgrenzen (etwa Wehrpflicht, Pensionsantrittsalter, StGB-Schutzalter, Familienbeihilfe,
  Bundespräsidentenwahl ab 35): Diese Zeilen stehen in `Altersgrenzen.Uebersicht`, nicht in dieser Datei.
* Alle nicht vom Alter abhängigen Voraussetzungen der einzelnen Rechte (Entscheidungsfähigkeit,
  Staatsbürgerschaft, Schulpflichtende, Reife, Vorbesitz) werden hier in den jeweiligen Standardfällen
  auf „erfüllt“ gesetzt; die vollen Bedingungen stehen in den Einzelmodulen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übersicht der Altersgrenzen im Bundesrecht (acht Module) | `erreicht_iff_schwelle`, `vierzehn_buendel`, `dienstvertrag_aber_kinderarbeit`, `mit_24_alles_erreicht`

namespace AustrianLawLean.Altersgrenzen

/-- Ausgewählte Rechtsstellungen und Altersstufen des österreichischen Bundesrechts. -/
inductive Stellung
  /-- § 865 Abs 4 ABGB: Rechtsgeschäft mit Genehmigung des gesetzlichen Vertreters wirksam (ab 7). -/
  | geschaeftMitGenehmigung
  /-- § 5a KJBG: leichte, vereinzelte Arbeiten außerhalb der Schulzeit zulässig (ab 13). -/
  | leichteKinderarbeit
  /-- § 170 Abs 2 ABGB: freie Verfügung über eigenes Einkommen ohne Gefährdung der Lebensbedürfnisse (ab 14). -/
  | freieVerfuegungEinkommen
  /-- § 171 ABGB: selbständiger Abschluss eines gewöhnlichen Dienstvertrags (ab 14). -/
  | dienstvertragSelbststaendig
  /-- § 569 ABGB: mündliches Testament vor einem Notar mit Prüfungsprotokoll (ab 14). -/
  | testamentNotar
  /-- § 4 Abs 1 VStG: Verwaltungsstrafmündigkeit (ab 14). -/
  | verwaltungsstrafmuendig
  /-- § 4 JGG: gerichtliche Strafmündigkeit bei einem Verbrechen und vorhandener Reife (ab 14). -/
  | gerichtlichStrafmuendigVerbrechen
  /-- § 6 Abs 1 Z 1 FSG: Lenkberechtigung Klasse AM (ab 15). -/
  | fuehrerscheinAM
  /-- § 3 KJBG: nicht mehr Kind, wenn Schulpflicht beendet (ab 15). -/
  | jugendlicherKJBG
  /-- Art 26 Abs 1 B-VG, § 21 NRWO: aktives Wahlrecht zum Nationalrat (ab 16). -/
  | aktivesWahlrechtNR
  /-- § 4 Abs 2 Z 2 JGG: Ende des Vergehensprivilegs unter 16 (ab 16). -/
  | keinVergehensprivilegJGG
  /-- § 6 Abs 1 Z 2 FSG: Lenkberechtigung Klasse A1 (ab 16). -/
  | fuehrerscheinA1
  /-- § 19 Abs 3 FSG: vorgezogene Lenkberechtigung Klasse B (L17, ab 17). -/
  | fuehrerscheinL17
  /-- § 21 Abs 2, § 865 Abs 1 ABGB: Volljährigkeit und volle Geschäftsfähigkeit (ab 18). -/
  | volljaehrig
  /-- § 171 ABGB: Lehr- oder Ausbildungsvertrag ohne Genehmigung der Eltern (ab 18). -/
  | lehrvertragSelbststaendig
  /-- § 569 ABGB: eigenhändiges Testament ohne Notar (ab 18). -/
  | testamentEigenhaendig
  /-- § 1 EheG: Ehefähigkeit (ab 18, seit 1. August 2025 ohne Ausnahme). -/
  | ehefaehig
  /-- Art 26 Abs 4 B-VG: passives Wahlrecht zum Nationalrat (ab 18). -/
  | passivesWahlrechtNR
  /-- § 6 Abs 1 Z 6 FSG: reguläre Lenkberechtigung Klasse B (ab 18). -/
  | fuehrerscheinB
  /-- § 6 Abs 1 Z 4 FSG: Klasse A zweirädrig mit zweijährigem Vorbesitz A2 (ab 20). -/
  | fuehrerscheinAMitVorbesitz
  /-- § 1 Abs 1 Z 5 JGG: nicht mehr „junger Erwachsener“ im JGG (ab 21). -/
  | nichtMehrJungerErwachsenerJGG
  /-- § 6 Abs 1 Z 8 FSG: reguläre Lenkberechtigung Klasse C (ab 21). -/
  | fuehrerscheinC
  /-- § 6 Abs 1 Z 5 FSG: Direkteinstieg Klasse A ohne Vorbesitz A2 (ab 24). -/
  | fuehrerscheinADirekt
  /-- § 6 Abs 1 Z 10 FSG: reguläre Lenkberechtigung Klasse D (ab 24). -/
  | fuehrerscheinD
  deriving DecidableEq, Repr

/-- Tritt die Rechtsstellung `s` im Alter `alter` (in vollendeten Lebensjahren) ein, wenn alle
    altersunabhängigen Voraussetzungen der jeweiligen Bestimmung erfüllt sind?
    Jeder Zweig ruft die Definition des jeweiligen Einzelmoduls auf. -/
def erreicht (s : Stellung) (alter : Nat) : Bool :=
  match s with
  | .geschaeftMitGenehmigung =>
      ABGB.Geschaeftsfaehigkeit.Geschaeft.wirksam ⟨alter, true, false, false, false, false⟩
  | .leichteKinderarbeit =>
      KJBG.Altersgrenzen.Beschaeftigung.zulaessig
        ⟨alter, false, true, 1, 5, false, Grundlagen.Uhrzeit.um 15 0, true⟩
  | .freieVerfuegungEinkommen =>
      ABGB.Geschaeftsfaehigkeit.Geschaeft.wirksam ⟨alter, false, false, true, false, false⟩
  | .dienstvertragSelbststaendig =>
      ABGB.Geschaeftsfaehigkeit.dienstvertragWirksam alter .dienstvertrag false
  | .testamentNotar =>
      ABGB.Testierfaehigkeit.Testament.wirksam ⟨alter, true, .muendlichNotar, true, false⟩
  | .verwaltungsstrafmuendig =>
      WrJSchG.strafmuendig alter
  | .gerichtlichStrafmuendigVerbrechen =>
      JGG.Strafmuendigkeit.Tat.strafbarNachJGG ⟨alter, .verbrechen, true, false, false⟩
  | .fuehrerscheinAM =>
      FSG.Mindestalter.alterGenuegt .AM alter
  | .jugendlicherKJBG =>
      decide (KJBG.Altersgrenzen.status alter true ≠ .kind)
  | .aktivesWahlrechtNR =>
      NRWO.Wahlrecht.wahlberechtigt ⟨true, alter, false⟩
  | .keinVergehensprivilegJGG =>
      JGG.Strafmuendigkeit.Tat.strafbarNachJGG ⟨alter, .vergehen, true, false, false⟩
  | .fuehrerscheinA1 =>
      FSG.Mindestalter.alterGenuegt .A1 alter
  | .fuehrerscheinL17 =>
      FSG.Mindestalter.alterGenuegt .B alter { l17 := true }
  | .volljaehrig =>
      !ABGB.Geschaeftsfaehigkeit.minderjaehrig alter
  | .lehrvertragSelbststaendig =>
      ABGB.Geschaeftsfaehigkeit.dienstvertragWirksam alter .lehrOderAusbildung false
  | .testamentEigenhaendig =>
      ABGB.Testierfaehigkeit.Testament.wirksam ⟨alter, true, .eigenhaendig, false, false⟩
  | .ehefaehig =>
      EheG.Ehefaehigkeit.ehefaehig alter true
  | .passivesWahlrechtNR =>
      NRWO.Wahlrecht.waehlbar ⟨true, alter, false⟩
  | .fuehrerscheinB =>
      FSG.Mindestalter.alterGenuegt .B alter
  | .fuehrerscheinAMitVorbesitz =>
      FSG.Mindestalter.alterGenuegt .A alter { vorbesitzA2ZweiJahre := true }
  | .nichtMehrJungerErwachsenerJGG =>
      decide (JGG.Strafmuendigkeit.altersgruppe alter = .erwachsen)
  | .fuehrerscheinC =>
      FSG.Mindestalter.alterGenuegt .C alter
  | .fuehrerscheinADirekt =>
      FSG.Mindestalter.alterGenuegt .A alter
  | .fuehrerscheinD =>
      FSG.Mindestalter.alterGenuegt .D alter

/-- Das gesetzliche Mindestalter jeder Stellung. -/
def schwelle : Stellung → Nat
  | .geschaeftMitGenehmigung => 7
  | .leichteKinderarbeit => 13
  | .freieVerfuegungEinkommen => 14
  | .dienstvertragSelbststaendig => 14
  | .testamentNotar => 14
  | .verwaltungsstrafmuendig => 14
  | .gerichtlichStrafmuendigVerbrechen => 14
  | .fuehrerscheinAM => 15
  | .jugendlicherKJBG => 15
  | .aktivesWahlrechtNR => 16
  | .keinVergehensprivilegJGG => 16
  | .fuehrerscheinA1 => 16
  | .fuehrerscheinL17 => 17
  | .volljaehrig => 18
  | .lehrvertragSelbststaendig => 18
  | .testamentEigenhaendig => 18
  | .ehefaehig => 18
  | .passivesWahlrechtNR => 18
  | .fuehrerscheinB => 18
  | .fuehrerscheinAMitVorbesitz => 20
  | .nichtMehrJungerErwachsenerJGG => 21
  | .fuehrerscheinC => 21
  | .fuehrerscheinADirekt => 24
  | .fuehrerscheinD => 24

/-- Hauptsatz: Jede der 24 Rechtsstellungen tritt genau ab ihrer Schwelle ein — abgeleitet direkt aus
    den acht Einzelmodulen. -/
theorem erreicht_iff_schwelle (s : Stellung) (alter : Nat) :
    erreicht s alter = true ↔ schwelle s ≤ alter := by
  cases s
  · simp [erreicht, schwelle, ABGB.Geschaeftsfaehigkeit.Geschaeft.wirksam,
      ABGB.Geschaeftsfaehigkeit.minderjaehrig]; omega
  · simp [erreicht, schwelle, KJBG.Altersgrenzen.Beschaeftigung.zulaessig,
      KJBG.Altersgrenzen.inVerbotenerNachtzeit, Grundlagen.Uhrzeit.zwischen, Grundlagen.Uhrzeit.um]
  · simp [erreicht, schwelle, ABGB.Geschaeftsfaehigkeit.Geschaeft.wirksam,
      ABGB.Geschaeftsfaehigkeit.minderjaehrig, ABGB.Geschaeftsfaehigkeit.unmuendig]; omega
  · simp [erreicht, schwelle, ABGB.Geschaeftsfaehigkeit.dienstvertragWirksam,
      ABGB.Geschaeftsfaehigkeit.minderjaehrig, ABGB.Geschaeftsfaehigkeit.unmuendig]; omega
  · simp [erreicht, schwelle, ABGB.Testierfaehigkeit.Testament.wirksam,
      ABGB.Geschaeftsfaehigkeit.unmuendig, ABGB.Geschaeftsfaehigkeit.minderjaehrig]
  · simp [erreicht, schwelle, WrJSchG.strafmuendig]
  · simp only [erreicht, schwelle, JGG.Strafmuendigkeit.Tat.strafbarNachJGG,
      JGG.Strafmuendigkeit.altersgruppe]
    by_cases h14 : alter < 14
    · simp [h14]
    · by_cases h18 : alter < 18
      · simp [h14, h18]; omega
      · by_cases h21 : alter < 21 <;> (simp [h14, h18, h21]; omega)
  · simp only [erreicht, schwelle, FSG.Mindestalter.alterGenuegt, FSG.Mindestalter.mindestalter]
    exact decide_eq_true_iff
  · simp only [erreicht, schwelle, KJBG.Altersgrenzen.status,
      ABGB.Geschaeftsfaehigkeit.minderjaehrig]
    by_cases h18 : alter < 18
    · by_cases h15 : alter < 15
      · simp [h18, h15]
      · simp [h18, h15]; omega
    · simp [h18]; omega
  · simp [erreicht, schwelle, NRWO.Wahlrecht.wahlberechtigt]
  · simp only [erreicht, schwelle, JGG.Strafmuendigkeit.Tat.strafbarNachJGG,
      JGG.Strafmuendigkeit.altersgruppe]
    by_cases h14 : alter < 14
    · simp [h14]; omega
    · by_cases h18 : alter < 18
      · simp [h14, h18]
      · by_cases h21 : alter < 21 <;> (simp [h14, h18, h21]; omega)
  · simp only [erreicht, schwelle, FSG.Mindestalter.alterGenuegt, FSG.Mindestalter.mindestalter]
    exact decide_eq_true_iff
  · simp [erreicht, schwelle, FSG.Mindestalter.alterGenuegt, FSG.Mindestalter.mindestalter]
  · simp [erreicht, schwelle, ABGB.Geschaeftsfaehigkeit.minderjaehrig]
  · simp [erreicht, schwelle, ABGB.Geschaeftsfaehigkeit.dienstvertragWirksam,
      ABGB.Geschaeftsfaehigkeit.minderjaehrig]
  · simp [erreicht, schwelle, ABGB.Testierfaehigkeit.Testament.wirksam,
      ABGB.Geschaeftsfaehigkeit.unmuendig, ABGB.Geschaeftsfaehigkeit.minderjaehrig]; omega
  · simp [erreicht, schwelle, EheG.Ehefaehigkeit.ehefaehig,
      ABGB.Geschaeftsfaehigkeit.minderjaehrig]
  · simp [erreicht, schwelle, NRWO.Wahlrecht.waehlbar, NRWO.Wahlrecht.wahlberechtigt]; omega
  · simp [erreicht, schwelle, FSG.Mindestalter.alterGenuegt, FSG.Mindestalter.mindestalter,
      FSG.Mindestalter.standard]
  · simp [erreicht, schwelle, FSG.Mindestalter.alterGenuegt, FSG.Mindestalter.mindestalter]
  · simp only [erreicht, schwelle, JGG.Strafmuendigkeit.altersgruppe]
    by_cases h14 : alter < 14
    · simp [h14]; omega
    · by_cases h18 : alter < 18
      · simp [h14, h18]; omega
      · by_cases h21 : alter < 21
        · simp [h14, h18, h21]
        · simp [h14, h18, h21]; omega
  · simp [erreicht, schwelle, FSG.Mindestalter.alterGenuegt, FSG.Mindestalter.mindestalter,
      FSG.Mindestalter.standard]
  · simp [erreicht, schwelle, FSG.Mindestalter.alterGenuegt, FSG.Mindestalter.mindestalter,
      FSG.Mindestalter.standard]
  · simp [erreicht, schwelle, FSG.Mindestalter.alterGenuegt, FSG.Mindestalter.mindestalter,
      FSG.Mindestalter.standard]

/-- Monotonie über alle Rechtsstellungen: Älter bedeutet nie weniger. -/
theorem aelter_nie_weniger (s : Stellung) {a b : Nat} (hab : a ≤ b) (h : erreicht s a = true) :
    erreicht s b = true := by
  rw [erreicht_iff_schwelle] at h ⊢
  omega

/-- Bündelung bei 14: Mit 14 fallen Mündigkeit im Zivilrecht, notarielles Testament und
    Strafmündigkeit im Verwaltungs- wie im gerichtlichen Strafrecht zusammen. -/
theorem vierzehn_buendel :
    schwelle .freieVerfuegungEinkommen = 14 ∧
    schwelle .dienstvertragSelbststaendig = 14 ∧
    schwelle .testamentNotar = 14 ∧
    schwelle .verwaltungsstrafmuendig = 14 ∧
    schwelle .gerichtlichStrafmuendigVerbrechen = 14 := by
  decide

/-- Man ist in Österreich zwei Jahre vor dem aktiven Wahlrecht strafmündig und vier Jahre vor der
    Volljährigkeit. -/
theorem strafmuendig_vor_wahlrecht :
    schwelle .verwaltungsstrafmuendig + 2 = schwelle .aktivesWahlrechtNR ∧
    schwelle .aktivesWahlrechtNR + 2 = schwelle .volljaehrig := by
  decide

/-- Spannung zwischen ABGB und KJBG: Mit 14 ist ein gewöhnlicher Dienstvertrag nach § 171 ABGB
    zivilrechtlich selbständig möglich, arbeitsrechtlich gilt man nach § 2 KJBG aber noch als Kind. -/
theorem dienstvertrag_aber_kinderarbeit :
    erreicht .dienstvertragSelbststaendig 14 = true ∧
    erreicht .jugendlicherKJBG 14 = false := by
  decide

/-- Mit 16 darf man wählen, aber weder heiraten noch eigenhändig testieren noch einen Lehrvertrag
    ohne Eltern schließen. -/
theorem waehlen_ohne_ehe_und_privattestament :
    erreicht .aktivesWahlrechtNR 16 = true ∧
    erreicht .ehefaehig 16 = false ∧
    erreicht .testamentEigenhaendig 16 = false ∧
    erreicht .lehrvertragSelbststaendig 16 = false := by
  decide

/-- Volljährigkeit (18) schließt nicht alle Altersgrenzen des Bundesrechts ab: 20, 21 und 24 bleiben
    noch offen. -/
theorem volljaehrig_aber_nicht_alles :
    erreicht .volljaehrig 18 = true ∧
    erreicht .fuehrerscheinAMitVorbesitz 18 = false ∧
    erreicht .nichtMehrJungerErwachsenerJGG 18 = false ∧
    erreicht .fuehrerscheinD 18 = false := by
  decide

/-- Ab 24 sind alle modellierten Altersgrenzen des Bundesrechts erreicht. -/
theorem mit_24_alles_erreicht (s : Stellung) (alter : Nat) (h : 24 ≤ alter) :
    erreicht s alter = true := by
  rw [erreicht_iff_schwelle]
  cases s <;> simp [schwelle] <;> omega

/-- Zwischen 7 und 12 ändert sich im Modell keine einzige Bundesrechts-Altersgrenze. -/
theorem zwischen_7_und_12_unveraendert (s : Stellung) (a : Nat) (h1 : 7 ≤ a) (h2 : a ≤ 12) :
    erreicht s a = erreicht s 7 := by
  apply Bool.eq_iff_iff.mpr
  rw [erreicht_iff_schwelle, erreicht_iff_schwelle]
  cases s <;> simp [schwelle] <;> omega

/-- Zwischen 18 und 19 ändert sich im Modell keine einzige Bundesrechts-Altersgrenze. -/
theorem mit_18_und_19_gleich (s : Stellung) : erreicht s 19 = erreicht s 18 := by
  apply Bool.eq_iff_iff.mpr
  rw [erreicht_iff_schwelle, erreicht_iff_schwelle]
  cases s <;> simp [schwelle] <;> omega

/-- Zwischen 21, 22 und 23 ändert sich im Modell keine einzige Bundesrechts-Altersgrenze. -/
theorem mit_21_bis_23_gleich (s : Stellung) (a : Nat) (h1 : 21 ≤ a) (h2 : a ≤ 23) :
    erreicht s a = erreicht s 21 := by
  apply Bool.eq_iff_iff.mpr
  rw [erreicht_iff_schwelle, erreicht_iff_schwelle]
  cases s <;> simp [schwelle] <;> omega

end AustrianLawLean.Altersgrenzen
