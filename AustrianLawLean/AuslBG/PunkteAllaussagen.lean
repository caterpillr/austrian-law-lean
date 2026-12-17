import AustrianLawLean.AuslBG.Punkte

/-!
# Punktesystem des AuslBG (Anlagen A bis C): Aussagen für alle Eingaben

Fassung: RIS, geltende Fassung am 17. Dezember 2026, CC BY 4.0. AuslBG (Gesetzesnummer 10008365):
§ 12 (`NOR40245601`), § 12a (`NOR40257948`), § 12b (`NOR40245602`), § 12c (`NOR40245603`), Anlage A
(`NOR40252044`), Anlage B (`NOR40252045`), Anlage C (`NOR40252046`). Die Tabellen der drei Anlagen sind
am 17. Dezember 2026 gegen den RIS-Text gelesen; Punktwerte, Höchstpunkte je Gruppe, Summen (100, 90 plus 5,
90 plus 20 plus 5) und Mindestpunkte (70, 55, 55) stimmen mit `AuslBG.Punkte` überein.

`AuslBG.Punkte` rechnet die Punkte und prüft Einzelwerte sowie drei Obergrenzen. Dieses Modul sagt, was
darüber hinaus für **jede** Eingabe gilt, und zeigt es an Zahlenbeispielen:

* Die Summen der Anlagen sind **scharf**: Es gibt Profile mit genau 100, 95 und 115 Punkten
  (`hoechstpunkte_scharf_a`, `hoechstpunkte_scharf_b`, `hoechstpunkte_scharf_c`).
* Die **Altersstufen** sind beidseitig genau (`alterA_stufen`, `alterB_stufen`, `alterC_stufen`) und
  nie vorteilhaft für Ältere (`alter_antiton`).
* **Jede Verbesserung hilft**: Ist ein Profil in jedem Kriterium mindestens so günstig, hat es nie weniger Punkte
  (`punkteA_mono`, `punkteB_mono`, `punkteC_mono`) und, wo die Zulassung an den Mindestpunkten hängt, erreicht
  es mit ihnen auch die Zulassung nicht schwerer (`zulassungHochqualifiziert_mono`,
  `zulassungFachkraft_mono_punkte`, `zulassungSchluesselkraft_mono_punkte`).
* **Anlage A: ohne Qualifikationspunkte nie 70** (`anlageA_ohne_qualifikation_nie_70`); wer 70 erreicht, hat
  mindestens 20 Qualifikationspunkte (`anlageA_70_braucht_qualifikation`). In keiner der Anlagen A bis C
  macht ein Alter die Mindestpunkte unerreichbar: Zu jedem Alter gibt es ein Profil mit den Mindestpunkten
  (`alter_sperrt_nicht`, Zeuge ist das Höchstprofil mit diesem Alter).
* **Sprachpunkte sättigen**: Mit Deutsch B1 und Englisch B1 sind die 25 Punkte der Anlagen B und C voll,
  weitere Sprachen ändern nichts (`spracheBC_gedeckelt`); in Anlage A genügt Deutsch A2 (`spracheA_deutsch_a2`).
* **Englisch A1** zählt im Modell nur in Anlage A; Beispiel und Gegenbeispiel zu ‚Sprachpunkte A höchstens B/C‘
  (`englisch_a1_beispiel_anlage_a`).
* **Mindestentgelt der sonstigen Schlüsselkraft** (§ 12b Z 1): die Grenze liegt bei ungerader Höchstbeitragsgrundlage
  auf der aufgerundeten Hälfte (`entgelt_schluesselkraft_grenze`), das Entgelt wirkt nur in eine Richtung
  (`zulassungSchluesselkraft_mono_entgelt`).
* **Blaue Karte EU** (§ 12c Abs 1): eine Erhöhung durch Verordnung kann die Zulassung nur erschweren
  (`blaueKarte_faktor_antiton`); mehr Jahresgehalt macht sie nie schwerer (`blaueKarte_gehalt_mono`).

Zitate (Wortlaut der Norm, RIS):
* **§ 12b Z 1 AuslBG:** „die erforderliche Mindestpunkteanzahl für die in Anlage C angeführten Kriterien erreichen
  und für die beabsichtigte Beschäftigung ein monatliches Bruttoentgelt erhalten, das mindestens 50 vH der
  monatlichen Höchstbeitragsgrundlage gemäß § 108 Abs. 3 des Allgemeinen Sozialversicherungsgesetzes (ASVG),
  BGBl. Nr. 189/1955, zuzüglich Sonderzahlungen beträgt“
* **§ 12a Abs 1 AuslBG:** „1. eine einschlägige abgeschlossene Berufsausbildung nachweisen können, 2. die erforderliche
  Mindestpunkteanzahl für die in Anlage B angeführten Kriterien erreichen“

## Rechtsprechung

Keine eigene Abfrage in diesem Modul. Die Rechtssätze zu `§ 12a` und `§ 12b Z 1` (VwGH Ra 2023/09/0009,
`ECLI:AT:VWGH:2024:RA2023090009.L01`) stehen im Kopf von `AuslBG.Punkte`; `fachkraft_ohne_ausbildung_nie_zugelassen`
bildet nur den Wortlaut von § 12a Abs 1 Z 1 und Z 2 als zwei getrennte Voraussetzungen ab, nicht mehr.

## Befunde

* **Im Modell** sind die Summen 100, 95 und 115 erreichbar, nicht nur Obergrenzen. Die Obergrenze in
  `AuslBG.Punkte` ist damit sprachlich eine Höchstzahl, nicht bloß eine Abschätzung.
* **Anlage A ist ohne Qualifikationspunkte unerreichbar** (höchstens 60 von 70): Erfahrung, Sprachen, Alter
  und Studium in Österreich zusammen genügen nie. Qualifikationspunkte sind in der Tabelle in Stufen zu 20 und mehr
  vergeben (`qualifikationA_null_oder_ab_20`); wer 70 erreicht, hat deshalb mindestens 20 davon
  (`anlageA_70_braucht_qualifikation`).
* **Das Alter schließt im Modell nie aus** (Anlagen A bis C): mit 99 Jahren ist 70 beziehungsweise 55 noch erreichbar.
* **Annahmen:** Alle Aussagen gelten für das Modell aus `AuslBG.Punkte` mit dessen Lesarten (Alter in vollendeten
  Lebensjahren, Erfahrung in Halbjahren, die bessere Sprache in Anlage A, Entgelt ohne Sonderzahlungen).
  ‚In jedem Kriterium mindestens so günstig‘ ist die im Modul definierte Ordnung (`ProfilA.besser` usw.), keine Wertung des
  Gesetzes; sie folgt der Reihenfolge der Stufen in der Tabelle.

## Nicht modelliert

* Alles, was `AuslBG.Punkte` nicht modelliert (Mangelberufsliste, Verfahren, § 12c Abs 2 bis 5 im Einzelnen).
* Eine Aussage zur Auslegung der Tabellenzeilen (zum Beispiel Gehaltsgrenzen 60 000 und 70 000 Euro): bleibt Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlagen A bis C AuslBG (§§ 12, 12a, 12b, 12c): Allaussagen | `punkteA_mono`, `anlageA_70_braucht_qualifikation`, `alter_sperrt_nicht`, `hoechstpunkte_scharf_a`, `spracheBC_gedeckelt`, `entgelt_schluesselkraft_grenze`, `blaueKarte_faktor_antiton`

namespace AustrianLawLean.AuslBG.PunkteAllaussagen

open AustrianLawLean.AuslBG.Punkte

/-! ## Ordnungen auf den Stufen der Tabellen (Hilfsdefinitionen, keine Gesetzesaussage) -/

/-- Rang der Sprachstufe in der Reihenfolge der Tabelle (keine, A1, A2, B1). -/
def _root_.AustrianLawLean.AuslBG.Punkte.Stufe.rang : Stufe → Nat
  | .keine => 0
  | .a1 => 1
  | .a2 => 2
  | .b1 => 3

/-- Rang des Studienabschlusses nach der Reihenfolge der Punkte in Anlage A. -/
def _root_.AustrianLawLean.AuslBG.Punkte.Studienabschluss.rang : Studienabschluss → Nat
  | .keiner => 0
  | .vierJahre => 1
  | .vierJahreMint => 2
  | .habilitationOderPhd => 3

/-- Rang der Gehaltsstufe (Anlage A). -/
def _root_.AustrianLawLean.AuslBG.Punkte.Gehaltsstufe.rang : Gehaltsstufe → Nat
  | .keine => 0
  | .von50bis60 => 1
  | .von60bis70 => 2
  | .ueber70 => 3

/-- Rang des Studiums in Österreich (Anlage A). -/
def _root_.AustrianLawLean.AuslBG.Punkte.StudiumAT.rang : StudiumAT → Nat
  | .keines => 0
  | .zweiterAbschnitt => 1
  | .gesamt => 2

/-- Rang der Ausbildung (Anlage C). -/
def _root_.AustrianLawLean.AuslBG.Punkte.Ausbildung.rang : Ausbildung → Nat
  | .keine => 0
  | .berufsausbildungOderKenntnisse => 1
  | .universitaetsreife => 2
  | .studiumDreiJahre => 3

/-- Die Sprachkenntnisse `t` sind in jeder Sprache mindestens so gut wie `s` (Hilfsordnung: Rang der
    Stufen, ausgeprägt `true` mindestens so weit wie `false`). -/
abbrev _root_.AustrianLawLean.AuslBG.Punkte.Sprachen.besser (s t : Sprachen) : Prop :=
  s.deutsch.rang ≤ t.deutsch.rang ∧ s.englisch.rang ≤ t.englisch.rang ∧
  (s.franzoesischB1 = true → t.franzoesischB1 = true) ∧
  (s.spanischB1 = true → t.spanischB1 = true) ∧ (s.bksB1 = true → t.bksB1 = true)

/-- Hilfsordnung: `e'` hat in beiden Zählern mindestens so viele Halbjahre. -/
abbrev _root_.AustrianLawLean.AuslBG.Punkte.Erfahrung.besser (e e' : Erfahrung) : Prop :=
  e.ausland ≤ e'.ausland ∧ e.oesterreich ≤ e'.oesterreich

/-- Hilfsordnung: `q` ist in jedem Kriterium der Anlage A mindestens so günstig wie `p`
    (Alter: nicht älter). -/
abbrev _root_.AustrianLawLean.AuslBG.Punkte.ProfilA.besser (p q : ProfilA) : Prop :=
  p.abschluss.rang ≤ q.abschluss.rang ∧ p.gehalt.rang ≤ q.gehalt.rang ∧
  (p.forschung = true → q.forschung = true) ∧ (p.auszeichnung = true → q.auszeichnung = true) ∧
  Erfahrung.besser p.erfahrung q.erfahrung ∧ Sprachen.besser p.sprachen q.sprachen ∧
  q.alter ≤ p.alter ∧ p.studiumAT.rang ≤ q.studiumAT.rang

/-- Hilfsordnung für Anlage B. -/
abbrev _root_.AustrianLawLean.AuslBG.Punkte.ProfilB.besser (p q : ProfilB) : Prop :=
  (p.berufsausbildung = true → q.berufsausbildung = true) ∧
  Erfahrung.besser p.erfahrung q.erfahrung ∧ Sprachen.besser p.sprachen q.sprachen ∧
  q.alter ≤ p.alter ∧
  (p.englischUnternehmenssprache = true → q.englischUnternehmenssprache = true)

/-- Hilfsordnung für Anlage C. -/
abbrev _root_.AustrianLawLean.AuslBG.Punkte.ProfilC.besser (p q : ProfilC) : Prop :=
  p.ausbildung.rang ≤ q.ausbildung.rang ∧
  Erfahrung.besser p.erfahrung q.erfahrung ∧ Sprachen.besser p.sprachen q.sprachen ∧
  q.alter ≤ p.alter ∧ (p.profisport = true → q.profisport = true) ∧
  (p.englischUnternehmenssprache = true → q.englischUnternehmenssprache = true)

/-! ## Bausteine: jeder Teil ist monoton (Hilfssätze, aus den Tabellen) -/

private theorem ite20_mono (x y : Bool) (h : x = true → y = true) :
    (if x = true then 20 else 0) ≤ (if y = true then 20 else 0) := by
  cases x <;> cases y <;> simp_all

private theorem ite5_mono (x y : Bool) (h : x = true → y = true) :
    (if x = true then 5 else 0) ≤ (if y = true then 5 else 0) := by
  cases x <;> cases y <;> simp_all

private theorem ite30_mono (x y : Bool) (h : x = true → y = true) :
    (if x = true then 30 else 0) ≤ (if y = true then 30 else 0) := by
  cases x <;> cases y <;> simp_all

private theorem deutschBC_mono (a b : Stufe) (h : a.rang ≤ b.rang) : deutschBC a ≤ deutschBC b := by
  cases a <;> cases b <;> simp_all [Stufe.rang, deutschBC]

private theorem englischBC_mono (a b : Stufe) (h : a.rang ≤ b.rang) : englischBC a ≤ englischBC b := by
  cases a <;> cases b <;> simp_all [Stufe.rang, englischBC]

private theorem stufeA_mono (a b : Stufe) (h : a.rang ≤ b.rang) : stufeA a ≤ stufeA b := by
  cases a <;> cases b <;> simp_all [Stufe.rang, stufeA]

private theorem andere_mono (s t : Sprachen) (h : Sprachen.besser s t) :
    andereSprachen s ≤ andereSprachen t := by
  obtain ⟨-, -, h3, h4, h5⟩ := h
  have a := ite5_mono _ _ h3
  have b := ite5_mono _ _ h4
  have c := ite5_mono _ _ h5
  unfold andereSprachen
  omega

/-- Mehr Sprachkenntnisse bringen in den Anlagen B und C nie weniger Punkte. -/
theorem spracheBC_mono (s t : Sprachen) (h : Sprachen.besser s t) : spracheBC s ≤ spracheBC t := by
  have h1 := deutschBC_mono _ _ h.1
  have h2 := englischBC_mono _ _ h.2.1
  have h3 := andere_mono s t h
  unfold spracheBC
  omega

/-- Mehr Sprachkenntnisse bringen in Anlage A nie weniger Punkte. -/
theorem spracheA_mono (s t : Sprachen) (h : Sprachen.besser s t) : spracheA s ≤ spracheA t := by
  have h1 := stufeA_mono _ _ h.1
  have h2 := stufeA_mono _ _ h.2.1
  have h3 := andere_mono s t h
  unfold spracheA
  omega

private theorem abschluss_mono (a b : Studienabschluss) (h : a.rang ≤ b.rang) :
    abschlussPunkte a ≤ abschlussPunkte b := by
  cases a <;> cases b <;> simp_all [Studienabschluss.rang, abschlussPunkte]

private theorem gehalt_mono (a b : Gehaltsstufe) (h : a.rang ≤ b.rang) :
    gehaltPunkte a ≤ gehaltPunkte b := by
  cases a <;> cases b <;> simp_all [Gehaltsstufe.rang, gehaltPunkte]

private theorem studiumAT_mono (a b : StudiumAT) (h : a.rang ≤ b.rang) :
    studiumATPunkte a ≤ studiumATPunkte b := by
  cases a <;> cases b <;> simp_all [StudiumAT.rang, studiumATPunkte]

private theorem ausbildung_mono (a b : Ausbildung) (h : a.rang ≤ b.rang) :
    ausbildungPunkte a ≤ ausbildungPunkte b := by
  cases a <;> cases b <;> simp_all [Ausbildung.rang, ausbildungPunkte]

/-- Berufserfahrung: Mehr Halbjahre, nie weniger Punkte (Anlagen A, B und C). Die Aussage ist
    `AuslBG.Punkte.mehr_erfahrung_nie_schlechter` in der Form der Hilfsordnung. -/
theorem erfahrung_mono (e e' : Erfahrung) (h : Erfahrung.besser e e') :
    erfahrungA e ≤ erfahrungA e' ∧ erfahrungBC e ≤ erfahrungBC e' :=
  mehr_erfahrung_nie_schlechter e e' h.1 h.2

/-! ## Alter: Stufen genau, nie vorteilhaft für Ältere -/

/-- **Anlage A, Alter:** Punkte und Altersbereich genau (jeweils beidseitig). „Bis 35 Jahre“ heißt im Modell
    vollendete Lebensjahre höchstens 35 (Lesart `AuslBG.Punkte`, Annahme 3). -/
theorem alterA_stufen (a : Nat) :
    (alterA a = 20 ↔ a ≤ 35) ∧ (alterA a = 15 ↔ 36 ≤ a ∧ a ≤ 40) ∧
    (alterA a = 10 ↔ 41 ≤ a ∧ a ≤ 45) ∧ (alterA a = 0 ↔ 46 ≤ a) := by
  unfold alterA; split <;> (try split) <;> (try split) <;> omega

/-- **Anlage B, Alter:** genaue Stufen (bis 30, bis 40, bis 50 Jahre). -/
theorem alterB_stufen (a : Nat) :
    (alterB a = 15 ↔ a ≤ 30) ∧ (alterB a = 10 ↔ 31 ≤ a ∧ a ≤ 40) ∧
    (alterB a = 5 ↔ 41 ≤ a ∧ a ≤ 50) ∧ (alterB a = 0 ↔ 51 ≤ a) := by
  unfold alterB; split <;> (try split) <;> (try split) <;> omega

/-- **Anlage C, Alter:** genaue Stufen (bis 30, bis 40 Jahre). -/
theorem alterC_stufen (a : Nat) :
    (alterC a = 15 ↔ a ≤ 30) ∧ (alterC a = 10 ↔ 31 ≤ a ∧ a ≤ 40) ∧ (alterC a = 0 ↔ 41 ≤ a) := by
  unfold alterC; split <;> (try split) <;> omega

/-- Wer älter ist, bekommt in keiner Anlage mehr Alterspunkte. -/
theorem alter_antiton (a b : Nat) (h : a ≤ b) :
    alterA b ≤ alterA a ∧ alterB b ≤ alterB a ∧ alterC b ≤ alterC a := by
  refine ⟨?_, ?_, ?_⟩
  · unfold alterA; repeat' split
    all_goals omega
  · unfold alterB; repeat' split
    all_goals omega
  · unfold alterC; repeat' split
    all_goals omega

/-- Beispiele der Grenzen: 35 und 36, 45 und 46 Jahre (Anlage A), 30 und 31, 50 und 51 (B), 40 und 41 (C). -/
example :
    alterA 35 = 20 ∧ alterA 36 = 15 ∧ alterA 45 = 10 ∧ alterA 46 = 0 ∧
    alterB 30 = 15 ∧ alterB 31 = 10 ∧ alterB 50 = 5 ∧ alterB 51 = 0 ∧
    alterC 40 = 10 ∧ alterC 41 = 0 := by
  decide

/-! ## Jede Verbesserung hilft -/

/-- **Anlage A:** Ein Profil, das in jedem Kriterium mindestens so günstig ist, hat nie weniger Punkte. -/
theorem punkteA_mono (p q : ProfilA) (h : ProfilA.besser p q) : punkteA p ≤ punkteA q := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := h
  have a1 := abschluss_mono _ _ h1
  have a2 := gehalt_mono _ _ h2
  have a3 := ite20_mono _ _ h3
  have a4 := ite20_mono _ _ h4
  have a5 := (erfahrung_mono _ _ h5).1
  have a6 := spracheA_mono _ _ h6
  have a7 := (alter_antiton _ _ h7).1
  have a8 := studiumAT_mono _ _ h8
  unfold punkteA qualifikationA
  omega

/-- **Anlage B:** wie `punkteA_mono`. -/
theorem punkteB_mono (p q : ProfilB) (h : ProfilB.besser p q) : punkteB p ≤ punkteB q := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  have a1 := ite30_mono _ _ h1
  have a2 := (erfahrung_mono _ _ h2).2
  have a3 := spracheBC_mono _ _ h3
  have a4 := (alter_antiton _ _ h4).2.1
  have a5 := ite5_mono _ _ h5
  unfold punkteB
  omega

/-- **Anlage C:** wie `punkteA_mono`. -/
theorem punkteC_mono (p q : ProfilC) (h : ProfilC.besser p q) : punkteC p ≤ punkteC q := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h
  have a1 := ausbildung_mono _ _ h1
  have a2 := (erfahrung_mono _ _ h2).2
  have a3 := spracheBC_mono _ _ h3
  have a4 := (alter_antiton _ _ h4).2.2
  have a5 := ite20_mono _ _ h5
  have a6 := ite5_mono _ _ h6
  unfold punkteC
  omega

/-- Folgerung zu § 12: Hat ein Profil die Zulassung als besonders Hochqualifizierter, hat sie auch jedes
    in jedem Kriterium günstigere Profil (bei gleicher Beurteilung von Beschäftigung und § 4 Abs 1). -/
theorem zulassungHochqualifiziert_mono (p q : ProfilA) (h : ProfilA.besser p q) (b a : Bool)
    (hz : zulassungHochqualifiziert p b a = .zugelassen) :
    zulassungHochqualifiziert q b a = .zugelassen := by
  have hp := punkteA_mono p q h
  clear h
  cases b <;> cases a <;> by_cases h1 : mindestpunkteA ≤ punkteA p <;>
    simp [zulassungHochqualifiziert, ersterGrund, h1] at hz <;>
    (have h2 : mindestpunkteA ≤ punkteA q := by omega) <;>
    simp [zulassungHochqualifiziert, ersterGrund, h2]

/-- Folgerung zu § 12a: Mit allen anderen Voraussetzungen gleich bleibt die Zulassung bei besserem Profil. -/
theorem zulassungFachkraft_mono_punkte (p q : ProfilB) (h : ProfilB.besser p q)
    (m e : Bool) (entgelt mind ueber : Nat) (a : Bool)
    (hz : zulassungFachkraft p m e entgelt mind ueber a = .zugelassen) :
    zulassungFachkraft q m e entgelt mind ueber a = .zugelassen := by
  have hp := punkteB_mono p q h
  clear h
  cases m <;> cases e <;> cases a <;> by_cases h1 : mindestpunkteB ≤ punkteB p <;>
    simp [zulassungFachkraft, ersterGrund, h1] at hz <;>
    (have h2 : mindestpunkteB ≤ punkteB q := by omega) <;>
    simp [zulassungFachkraft, ersterGrund, h2] <;> simp_all

/-- Folgerung zu § 12b Z 1: wie oben, für die sonstige Schlüsselkraft. -/
theorem zulassungSchluesselkraft_mono_punkte (p q : ProfilC) (h : ProfilC.besser p q)
    (hbg e : Nat) (a : Bool)
    (hz : zulassungSchluesselkraft p hbg e a = .zugelassen) :
    zulassungSchluesselkraft q hbg e a = .zugelassen := by
  have hp := punkteC_mono p q h
  clear h
  cases a <;> by_cases h1 : mindestpunkteC ≤ punkteC p <;>
    simp [zulassungSchluesselkraft, ersterGrund, h1] at hz <;>
    (have h2 : mindestpunkteC ≤ punkteC q := by omega) <;>
    simp [zulassungSchluesselkraft, ersterGrund, h2] <;> simp_all

/-! ## Scharfe Höchstpunkte -/

/-- Profil der Anlage A mit allen Höchstwerten: Habilitation (40), zwei Halbjahre in Österreich (20),
    Deutsch A2 (10), 35 Jahre (20), gesamtes Studium in Österreich (10). -/
def hoechstA : ProfilA :=
  { abschluss := .habilitationOderPhd, erfahrung := { oesterreich := 2 },
    sprachen := { deutsch := .a2 }, alter := 35, studiumAT := .gesamt }

/-- Profil der Anlage B mit 90 plus 5: Berufsausbildung (30), 20 Halbjahre (20), Deutsch B1 und Englisch B1
    (25), 30 Jahre (15), Englisch als Unternehmenssprache (5). -/
def hoechstB : ProfilB :=
  { berufsausbildung := true, erfahrung := { ausland := 20 },
    sprachen := { deutsch := .b1, englisch := .b1 }, alter := 30, englischUnternehmenssprache := true }

/-- Profil der Anlage C mit 90 plus 20 plus 5. -/
def hoechstC : ProfilC :=
  { ausbildung := .studiumDreiJahre, erfahrung := { ausland := 20 },
    sprachen := { deutsch := .b1, englisch := .b1 }, alter := 30, profisport := true,
    englischUnternehmenssprache := true }

/-- Die Summe der Anlage A (100) ist erreichbar und nie zu übertreffen. -/
theorem hoechstpunkte_scharf_a : (∀ p : ProfilA, punkteA p ≤ 100) ∧ punkteA hoechstA = 100 :=
  ⟨punkte_a_hoechstens_100, by decide⟩

/-- Die Summe der Anlage B (90 plus 5 Zusatzpunkte) ist erreichbar und nie zu übertreffen. -/
theorem hoechstpunkte_scharf_b : (∀ p : ProfilB, punkteB p ≤ 95) ∧ punkteB hoechstB = 95 :=
  ⟨punkte_b_hoechstens_95, by decide⟩

/-- Die Summe der Anlage C (90 plus 20 plus 5) ist erreichbar und nie zu übertreffen. -/
theorem hoechstpunkte_scharf_c : (∀ p : ProfilC, punkteC p ≤ 115) ∧ punkteC hoechstC = 115 :=
  ⟨punkte_c_hoechstens_115, by decide⟩

/-! ## Was die Mindestpunkte voraussetzen -/

/-- Die Qualifikationspunkte der Anlage A sind 0 oder mindestens 20 (die kleinste vergebene Stufe ist 20). -/
theorem qualifikationA_null_oder_ab_20 (p : ProfilA) :
    qualifikationA p = 0 ∨ 20 ≤ qualifikationA p := by
  unfold qualifikationA
  cases p.abschluss <;> cases p.gehalt <;> cases p.forschung <;> cases p.auszeichnung <;>
    simp [abschlussPunkte, gehaltPunkte]

/-- Anlage A: Ohne Qualifikationspunkte sind höchstens 60 Punkte möglich (Erfahrung 20, Sprachen 10, Alter 20,
    Studium in Österreich 10), also nie die 70. -/
theorem anlageA_ohne_qualifikation_nie_70 (p : ProfilA) (h : qualifikationA p = 0) :
    punkteA p < mindestpunkteA := by
  have h2 : erfahrungA p.erfahrung ≤ 20 := by unfold erfahrungA; omega
  have h3 : spracheA p.sprachen ≤ 10 := by unfold spracheA; omega
  have := alterA_le' p.alter
  have := studiumAT_le' p.studiumAT
  unfold punkteA mindestpunkteA
  omega
where
  alterA_le' (a : Nat) : alterA a ≤ 20 := by
    unfold alterA; split <;> (try split) <;> (try split) <;> omega
  studiumAT_le' (s : StudiumAT) : studiumATPunkte s ≤ 10 := by cases s <;> decide

/-- Anlage A: Wer die 70 Punkte erreicht, hat mindestens 20 Qualifikationspunkte, also wenigstens einen der
    vier Posten Studienabschluss, Führungsgehalt, Forschung oder Auszeichnung. -/
theorem anlageA_70_braucht_qualifikation (p : ProfilA) (h : mindestpunkteA ≤ punkteA p) :
    20 ≤ qualifikationA p := by
  rcases qualifikationA_null_oder_ab_20 p with h0 | h20
  · have := anlageA_ohne_qualifikation_nie_70 p h0
    omega
  · exact h20

/-- In keiner Anlage schließt das Alter die Mindestpunkte aus: Zu jedem Alter gibt es ein Profil
    dieses Alters mit den Mindestpunkten (Modell, Annahme 3 in `AuslBG.Punkte`). -/
theorem alter_sperrt_nicht (a : Nat) :
    (∃ p : ProfilA, p.alter = a ∧ mindestpunkteA ≤ punkteA p) ∧
    (∃ p : ProfilB, p.alter = a ∧ mindestpunkteB ≤ punkteB p) ∧
    (∃ p : ProfilC, p.alter = a ∧ mindestpunkteC ≤ punkteC p) := by
  refine ⟨⟨{ hoechstA with alter := a }, rfl, ?_⟩, ⟨{ hoechstB with alter := a }, rfl, ?_⟩,
    ⟨{ hoechstC with alter := a }, rfl, ?_⟩⟩
  · have e : punkteA { hoechstA with alter := a } = 80 + alterA a := by
      simp [punkteA, hoechstA, qualifikationA, erfahrungA, spracheA, studiumATPunkte, abschlussPunkte,
        gehaltPunkte, stufeA, andereSprachen]
      omega
    unfold mindestpunkteA
    omega
  · have e : punkteB { hoechstB with alter := a } = 80 + alterB a := by
      simp [punkteB, hoechstB, erfahrungBC, spracheBC, deutschBC, englischBC, andereSprachen]
      omega
    unfold mindestpunkteB
    omega
  · have e : punkteC { hoechstC with alter := a } = 100 + alterC a := by
      simp [punkteC, hoechstC, erfahrungBC, spracheBC, deutschBC, englischBC, andereSprachen,
        ausbildungPunkte]
      omega
    unfold mindestpunkteC
    omega

/-- § 12a Abs 1 Z 1 und Z 2 sind getrennte Voraussetzungen: Ohne einschlägige abgeschlossene Berufsausbildung
    (Eingabe `einschlaegigeAusbildung := false`) wird im Modell **jedes** Profil der Anlage B nicht zugelassen,
    gleich wie viele Punkte es hat. Dass Punkte vorhanden sein können, zeigt der Zeuge `hoechstB` (95 Punkte). Im
    Modell ist die Ausbildung ein eigener Parameter neben dem Punktekriterium `berufsausbildung`; wie beide
    zusammenhängen, regelt `AuslBG.Punkte` nicht. -/
theorem fachkraft_ohne_ausbildung_nie_zugelassen :
    (∀ (p : ProfilB) (m : Bool) (e m' u : Nat) (a : Bool),
      zulassungFachkraft p m false e m' u a ≠ .zugelassen) ∧
    (mindestpunkteB ≤ punkteB hoechstB ∧
      zulassungFachkraft hoechstB true false 300000 280000 10000 true = .abgelehnt .berufsausbildungFehlt) := by
  refine ⟨fun p m e m' u a => ?_, by decide, by decide⟩
  cases m <;> simp [zulassungFachkraft, ersterGrund]

/-! ## Sprachpunkte -/

/-- Anlagen B und C: Mit Deutsch B1 und Englisch B1 sind die 25 Punkte voll, die Zahl der weiteren
    Sprachen (Französisch, Spanisch, Bosnisch-Kroatisch-Serbisch) ändert nichts mehr. -/
theorem spracheBC_gedeckelt (s : Sprachen) (hd : s.deutsch = .b1) (he : s.englisch = .b1) :
    spracheBC s = 25 := by
  unfold spracheBC
  rw [hd, he]
  simp [deutschBC, englischBC]

/-- Anlage A: Mit Deutsch auf A2 oder besser sind die 10 Punkte voll. -/
theorem spracheA_deutsch_a2 (s : Sprachen) (h : 2 ≤ s.deutsch.rang) : spracheA s = 10 := by
  unfold spracheA
  have : 10 ≤ stufeA s.deutsch := by
    revert h; cases s.deutsch <;> simp [Stufe.rang, stufeA]
  omega

/-- Beispiel und Gegenbeispiel: Englisch auf A1 bringt in Anlage A 5 Punkte, in den Anlagen B und C keinen
    (Tabellen). Daraus folgt für alle Sprachkenntnisse nicht `spracheA s ≤ spracheBC s`: Der Satz ist falsch. -/
theorem englisch_a1_beispiel_anlage_a :
    spracheA { englisch := .a1 } = 5 ∧ spracheBC { englisch := .a1 } = 0 ∧
    ¬ (∀ s : Sprachen, spracheA s ≤ spracheBC s) := by
  refine ⟨by decide, by decide, fun h => ?_⟩
  have := h { englisch := .a1 }
  revert this; decide

/-! ## Mindestentgelt der sonstigen Schlüsselkraft (§ 12b Z 1) -/

/-- Die Grenze liegt genau bei der aufgerundeten Hälfte der monatlichen Höchstbeitragsgrundlage in Cent:
    Bei gerader Grundlage bei der Hälfte, bei ungerader einen halben Cent darüber. Das Modell rundet nicht; der
    Satz sagt nur, welcher ganze Cent genügt. -/
theorem entgelt_schluesselkraft_grenze (hbg b : Nat) :
    entgeltSchluesselkraftOk hbg b = true ↔ (hbg + 1) / 2 ≤ b := by
  unfold entgeltSchluesselkraftOk
  simp
  omega

/-- Mehr Entgelt macht die Zulassung der sonstigen Schlüsselkraft nie schwerer. -/
theorem zulassungSchluesselkraft_mono_entgelt (p : ProfilC) (hbg e e' : Nat) (a : Bool) (h : e ≤ e')
    (hz : zulassungSchluesselkraft p hbg e a = .zugelassen) :
    zulassungSchluesselkraft p hbg e' a = .zugelassen := by
  cases a <;> by_cases h1 : mindestpunkteC ≤ punkteC p <;> by_cases h2 : hbg ≤ 2 * e <;>
    simp [zulassungSchluesselkraft, entgeltSchluesselkraftOk, ersterGrund, h1, h2] at hz <;>
    (have h3 : hbg ≤ 2 * e' := by omega) <;>
    simp [zulassungSchluesselkraft, entgeltSchluesselkraftOk, ersterGrund, h1, h3]

/-- Beispiel: bei der Höchstbeitragsgrundlage 2026 (693 000 Cent) genügt 346 500; der Satz gilt für jede Eingabe; die
    Grundlage 30 mal täglich ist im Modell stets gerade, eine ungerade wie 693 001 kommt dort nicht vor und zeigt nur die Rundungsrichtung: erst 346 501. -/
example :
    entgeltSchluesselkraftOk 693000 346500 = true ∧ entgeltSchluesselkraftOk 693000 346499 = false ∧
    entgeltSchluesselkraftOk 693001 346500 = false ∧ entgeltSchluesselkraftOk 693001 346501 = true := by
  decide

/-! ## Blaue Karte EU (§ 12c Abs 1): Gehalt und Faktor -/

/-- Eine Erhöhung des Faktors durch Verordnung (100 bis 150 vH des Durchschnitts) kann die Zulassung nie
    erleichtern: Wer beim höheren Faktor zugelassen wird, wird es auch beim niedrigeren. -/
theorem blaueKarte_faktor_antiton (st ikt : Bool) (gehalt schnitt f f' : Nat) (r n a : Bool)
    (h : f ≤ f')
    (hz : zulassungBlaueKarte st ikt gehalt schnitt f' r n a = .zugelassen) :
    zulassungBlaueKarte st ikt gehalt schnitt f r n a = .zugelassen := by
  have hm : schnitt * f ≤ schnitt * f' := Nat.mul_le_mul_left _ h
  cases st <;> cases ikt <;> cases r <;> cases n <;> cases a <;>
    by_cases h1 : schnitt * f' ≤ gehalt * 100 <;>
    simp [zulassungBlaueKarte, ersterGrund, h1] at hz <;>
    (have h2 : schnitt * f ≤ gehalt * 100 := by omega) <;>
    simp [zulassungBlaueKarte, ersterGrund, h2]

/-- Mehr Jahresgehalt macht die Zulassung mit der Blauen Karte EU nie schwerer. -/
theorem blaueKarte_gehalt_mono (st ikt : Bool) (gehalt gehalt' schnitt f : Nat) (r n a : Bool)
    (h : gehalt ≤ gehalt')
    (hz : zulassungBlaueKarte st ikt gehalt schnitt f r n a = .zugelassen) :
    zulassungBlaueKarte st ikt gehalt' schnitt f r n a = .zugelassen := by
  have hm : gehalt * 100 ≤ gehalt' * 100 := Nat.mul_le_mul_right _ h
  cases st <;> cases ikt <;> cases r <;> cases n <;> cases a <;>
    by_cases h1 : schnitt * f ≤ gehalt * 100 <;>
    simp [zulassungBlaueKarte, ersterGrund, h1] at hz <;>
    (have h2 : schnitt * f ≤ gehalt' * 100 := by omega) <;>
    simp [zulassungBlaueKarte, ersterGrund, h2]

/-- Beispiel: Durchschnitt 5 000 000 Cent; bei Faktor 100 genügt dieses Gehalt, bei Faktor 150 braucht
    es 7 500 000. Beide Seiten der Grenze (Beispielzahlen, nicht aus dem RIS). -/
example :
    zulassungBlaueKarte true false 5000000 5000000 100 false false true = .zugelassen ∧
    zulassungBlaueKarte true false 5000000 5000000 101 false false true
      = .abgelehnt .entgeltZuNiedrig ∧
    zulassungBlaueKarte true false 7500000 5000000 150 false false true = .zugelassen ∧
    zulassungBlaueKarte true false 7499999 5000000 150 false false true
      = .abgelehnt .entgeltZuNiedrig := by
  decide

/-! ## Beispiele zu den Allaussagen -/

/-- Profil der Anlage A ohne Qualifikationspunkte (kein Abschluss, kein Führungsgehalt, keine Forschung, keine Auszeichnung), sonst mit Erfahrung, Deutsch A2, 35 Jahren und gesamtem Studium in Österreich. -/
def ohneQualifikation : ProfilA :=
  { erfahrung := { oesterreich := 2 }, sprachen := { deutsch := .a2 }, alter := 35,
    studiumAT := .gesamt }

/-- Beispiele zu `anlageA_ohne_qualifikation_nie_70`, `anlageA_70_braucht_qualifikation` und
    `alter_sperrt_nicht`: ohne Qualifikation höchstens 60 (Erfahrung 20, Deutsch A2 10, 35 Jahre 20,
    Studium in Österreich 10); mit 99 Jahren und Habilitation 80. -/
example :
    qualifikationA ohneQualifikation = 0 ∧ punkteA ohneQualifikation = 60 ∧
    punkteA { hoechstA with alter := 99 } = 80 ∧
    mindestpunkteA ≤ punkteA { hoechstA with alter := 99 } := by
  decide

/-- Beispiel zu `spracheBC_gedeckelt` und `spracheA_deutsch_a2`: Deutsch B1, Englisch B1 und alle drei
    weiteren Sprachen geben 25 wie Deutsch B1 und Englisch B1 allein; Deutsch A2 allein gibt in Anlage A 10,
    mit allen weiteren Sprachen ebenfalls 10. -/
example :
    spracheBC { deutsch := .b1, englisch := .b1 } = 25 ∧
    spracheBC { deutsch := .b1, englisch := .b1, franzoesischB1 := true, spanischB1 := true, bksB1 := true }
      = 25 ∧
    spracheA { deutsch := .a2 } = 10 ∧
    spracheA { deutsch := .a2, franzoesischB1 := true, spanischB1 := true, bksB1 := true } = 10 := by
  decide

/-- Beispiele zu `zulassungSchluesselkraft_mono_entgelt` und `zulassungHochqualifiziert_mono`:
    mit 346 500 Cent zugelassen, mit 400 000 ebenfalls; `forscherin` ist zugelassen, ebenso mit Auszeichnung
    zusätzlich (die Qualifikation ist dort schon auf 40 gedeckelt, die Punktzahl steigt nicht; der Satz sagt nur,
    dass sie nie sinkt). -/
example :
    zulassungSchluesselkraft akademikerC hoechstbeitragsgrundlageMonat2026 346500 true = .zugelassen ∧
    zulassungSchluesselkraft akademikerC hoechstbeitragsgrundlageMonat2026 400000 true = .zugelassen ∧
    zulassungHochqualifiziert forscherin true true = .zugelassen ∧
    zulassungHochqualifiziert { forscherin with auszeichnung := true } true true = .zugelassen := by
  decide

/-! ## Beispiele für die Monotonie -/

/-- Ein Profil der Anlage A mit Studium (20), 38 Jahren (15): zu wenig; mit Forschung und Auszeichnung in
    jedem Kriterium besser. `besser` gilt, die Punkte steigen (Rechenbeispiel zu `punkteA_mono`). -/
example :
    ProfilA.besser absolventA { absolventA with forschung := true, auszeichnung := true } ∧
    punkteA absolventA = 35 ∧
    punkteA { absolventA with forschung := true, auszeichnung := true } = 55 := by
  decide

/-- Anlage B: Das Profil `facharbeiter` (68 Punkte) gewinnt mit drei Jahren weniger Lebensalter 5 Punkte:
    bis 30 Jahre 15 statt 10 (Rechenbeispiel zu `punkteB_mono`). -/
example :
    ProfilB.besser facharbeiter { facharbeiter with alter := 30 } ∧
    punkteB facharbeiter = 68 ∧ punkteB { facharbeiter with alter := 30 } = 73 := by
  decide

/-- Anlage C: Das Profil `akademikerC` mit Profisport als Zusatz (Rechenbeispiel zu `punkteC_mono`). -/
example :
    ProfilC.besser akademikerC { akademikerC with profisport := true } ∧
    punkteC akademikerC = 72 ∧ punkteC { akademikerC with profisport := true } = 92 := by
  decide

end AustrianLawLean.AuslBG.PunkteAllaussagen
