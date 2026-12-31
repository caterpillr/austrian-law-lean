import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Tiroler Stadt- und Ortsbildschutzgesetz 2021 (SOG 2021): Was darf man, und braucht es eine Bewilligung?

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer 20000845, abgerufen am 16. Dezember 2026. § 4 (`LTI40049829`), § 5
(`LTI40055122`), § 6 (`LTI40045058`), § 7 (`LTI40051494`), § 17 (`LTI40055123`), § 19 (`LTI40055124`), § 23 (`LTI40055126`),
§ 45 (`LTI40049270`).

**Geltungsbeginn (`geltungsbeginn`, 7. Juli 2026):** Die verwendeten Fassungen der §§ 5, 17, 19 und 23 gelten nach der
Novelle LGBl Nr 51/2026 (kundgemacht am 6. Juli 2026, Art X Abs 1) seit diesem Tag; §§ 4 und 7 und 43 seit früheren Tagen.
Für einen Sachverhalt vor dem 7. Juli 2026 geben alle Funktionen dieses Moduls und von `TirOBG.Strafen` `none`; frühere
Fassungen sind nicht modelliert.

Zitate:
* **§ 4 Abs 1:** „Der Abbruch charakteristischer Gebäude ist nicht zulässig.“
* **§ 5 Abs 1:** „Bei charakteristischen Gebäuden bedürfen einer Bewilligung: a) der Zubau, b) der Umbau und die sonstige
  Änderung, wenn dadurch für das Gebäude typische architektonische Elemente berührt werden, c) andere bauliche Maßnahmen,
  wenn dadurch das äußere Erscheinungsbild des Gebäudes berührt wird“.
* **§ 6 Abs 1:** „Ab der Zustellung dieser Mitteilung ist der Abbruch solcher Gebäude nicht zulässig und bedürfen
  Vorhaben nach § 5 vorläufig einer Bewilligung.“
* **§ 7 Abs 2:** „Auf den Inhalt der Bewilligung und deren Erlöschen, das Verfahren, die Verfahrenskonzentration, die
  Herstellung des gesetzmäßigen Zustandes und die Erhaltung von charakteristischen Gebäuden sind die §§ 21 bis 25 anzuwenden“.
* **§ 17 Abs 1:** „In der Schutzzone oder Ensembleschutzzone bedürfen einer Bewilligung: a) der Neu- und Zubau von Gebäuden
  sowie die Errichtung von sonstigen baulichen Anlagen, b) der Umbau und die sonstige Änderung von Gebäuden, wenn dadurch
  deren äußeres Erscheinungsbild berührt wird, bei charakteristischen Gebäuden jedenfalls dann, wenn dadurch für das Gebäude
  typische architektonische Elemente berührt werden“.
* **§ 19 Abs 3 letzter Satz:** „Die Bewilligung ist jedoch auch zu erteilen, wenn diese Interessen im Wesentlichen gewahrt
  werden und die Errichtung, Aufstellung oder Anbringung der Anlage an einer anderen, diese Interessen weniger
  beeinträchtigenden Stelle oder auf eine andere, diese Interessen weniger beeinträchtigende Weise rechtlich oder technisch
  nicht möglich oder wirtschaftlich nicht vertretbar ist.“
* **§ 23 Abs 1:** „Ist für die Ausführung eines Vorhabens eine Baubewilligung oder eine im eigenen Wirkungsbereich der
  Gemeinde zu erteilende Straßenbaubewilligung erforderlich, so entfällt die Bewilligungspflicht nach § 17 Abs. 1 oder § 18
  Abs. 1.“
* **§ 45 Abs 5:** „§ 17 Abs. 1 und § 18 ist auf Vorhaben, für die im Zeitpunkt des Inkrafttretens einer Verordnung über eine
  Schutzzone oder Ensembleschutzzone bzw. der Auflegung des Entwurfes einer Verordnung über eine Schutzzone oder
  Ensembleschutzzone eine wenn auch noch nicht rechtskräftig erteilte Baubewilligung oder Straßenbaubewilligung vorliegt,
  nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten:**
* § 23 Abs 1 nennt nur § 17 Abs 1 und § 18 Abs 1. Nach § 7 Abs 2 gelten die Bestimmungen zur Verfahrenskonzentration auch für
  die Bewilligung nach § 5; das Modell liest das so, dass auch sie in der Baubewilligung aufgeht.
* § 17 Abs 1 lit d Z 2 nimmt gesetzlich vorgeschriebene Geschäfts- und Betriebsstättenbezeichnungen von den dort genannten
  Werbeeinrichtungen aus. Weil die Aufzählung nur beispielhaft ist („insbesondere“), lässt das Modell offen, ob eine solche
  Bezeichnung, die das äußere Erscheinungsbild berührt, als andere Maßnahme bewilligungspflichtig ist.
* Dasselbe gilt für § 5 Abs 1 lit c Z 2.

**Ab 1. Jänner 2027 (EABG):** Eine Solaranlage auf oder an einem Gebäude unterliegt in der Regel keiner Genehmigungs-,
Anzeige- oder Meldepflicht mehr, auch wenn dieses Gesetz eine vorsieht (§ 13 Abs 4 EABG, `EABG.Verfahren.verfahren`; Ausnahmen
etwa Denkmalschutz). Anträge, die vor 2027 eingeleitet wurden, laufen nach altem Recht (§ 63 Abs 1 EABG). Das Modul rechnet
das nicht nach.

## Rechtsprechung

Abgefragt am 23. 12. 2026. Unter der RIS-Normbezeichnung `SOG 2021`: `Lvwg` 1 Treffer; Volltextsuche
„Stadt- und Ortsbildschutzgesetz 2021“ bei `Lvwg` 16 Treffer (die beiden folgenden gelesen; die übrigen betreffen nach den
angegebenen Normen die Bauordnung, das Umweltinformationsgesetz, das frühere Gesetz oder die Ortsbildschutzgesetze anderer
Länder und sind nicht gelesen). `Vwgh`, `SOG Tir 2003` (Vorgängergesetz): 2 Treffer.

* LVwG Tirol 7. 9. 2026, LVwG-2026/38/2108, ECLI:AT:LVWGTI:2026:LVwG.2026.38.2108: Werbebanner an einem Gebäude in einer
  Schutzzone sind nach § 17 Abs 1 lit d Z 2 SOG 2021 bewilligungspflichtig; ob sie das Erscheinungsbild beeinträchtigen, ist
  für die Pflicht unerheblich. Das Modell verlangt dafür nur, dass das Erscheinungsbild berührt wird (`beruehrtBild`), und
  setzt keine Beeinträchtigung voraus.
* LVwG Tirol 17. 11. 2023, LVwG-2022/26/2501-12, ECLI:AT:LVWGTI:2023:LVwG.2022.26.2501.12: Ein Bauansuchen wurde nach der
  Tiroler Bauordnung 2022 in Verbindung mit § 19 Abs 1 lit a und § 23 Abs 2 SOG 2021 abgewiesen; die Prüfung lief also im
  Bauverfahren.
* VwGH 17. 12. 2019, Ra 2019/06/0059, ECLI:AT:VWGH:2019:RA2019060059.L01 (zu § 18 SOG 2003, Verfahrenskonzentration): Ist eine
  Baubewilligung erforderlich, entfällt die Bewilligungspflicht nach dem SOG 2003, und die Baubewilligung gilt auch als
  Bewilligung danach. Der Rechtssatz betrifft das Vorgängergesetz; für § 23 SOG 2021 ist er eine **Analogie**.

## Befunde

* **Wo ein Bauverfahren nötig ist, gibt es keine eigene Bewilligung (`nie_neben_baubewilligung`):** Die Prüfung nach diesem
  Gesetz läuft dann im Bauverfahren; eine eigene Bewilligung nach dem SOG wird nicht zusätzlich verlangt. Für § 17 und § 18
  ist das Wortlaut (§ 23 Abs 1), für § 5 eine Lesart über § 7 Abs 2.
* **Die Schutzzone nimmt nie eine Pflicht weg (`zone_nimmt_nichts_weg`):** Braucht ein Vorhaben außerhalb jeder Zone eine
  Bewilligung oder ist es verboten, so ist es innerhalb nicht frei; ein Verbot bleibt ein Verbot.
* **Ausweichregel nur für Anlagen** (ausgewiesen, `ausweichregel`): Eine Antennen- oder Solaranlage in der Schutzzone (§ 19 Abs 3) ist auch dann zu bewilligen, wenn sie das
  Gepräge beeinträchtigt, solange es im Wesentlichen gewahrt bleibt und es keinen milderen Standort gibt.

## Nicht modelliert

* § 17 Abs 1 lit c (Änderung sonstiger baulicher Anlagen). Die §§ 5 Abs 3, 7 Abs 1, 19 Abs 1 und 2, 21 Abs 3, 22 Abs 5, 23a,
  24 und 25 stehen in `TirOBG.Verfahren`.
* § 3 und §§ 8, 9 (Erklärung zum charakteristischen Gebäude), § 6 Abs 2 bis 4 (Ende der vorläufigen Bewilligungspflicht;
  ob sie noch läuft, sagt der Aufrufer), § 10 bis § 16
  (Verordnung von Zonen), § 17 Abs 1 lit h bis j (Stadtmöblierung, Straßenoberflächen, öffentliche Flächen), § 26 bis § 42, § 46 bis § 48.
* § 18: Die vorläufige Bewilligungspflicht ab Auflegung des Entwurfes wird mit der Lage `entwurfAufgelegt` wie § 17
  behandelt; ihr Ende nach § 18 Abs 2 (zwei Jahre) prüft der Aufrufer.
* § 45 Abs 1 bis 4 und 6 bis 8 (Übergang bestehender Zonen, Beirat). § 45 Abs 4 nimmt § 5 bei schon erteilter Baubewilligung
  aus (Feld `baubewilligungVorErklaerung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 6, 17, 19, 23, 45 Tiroler Stadt- und Ortsbildschutzgesetz 2021 | `nie_neben_baubewilligung`, `zone_nimmt_nichts_weg`

namespace AustrianLawLean.TirOBG.Bewilligung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Datum)

/-- Ab diesem Tag gelten alle verwendeten Fassungen (§§ 5, 17, 19, 23 nach LGBl Nr 51/2026, siehe Modulkopf). -/
def geltungsbeginn : Datum := ⟨2026, 7, 7⟩

/-- Die Antwort, wenn der Sachverhalt am oder nach `geltungsbeginn` liegt, sonst `none` (nicht geregelt). -/
def geltend {α} (tag : Datum) (antwort : α) : Option α :=
  if tag.toTag < geltungsbeginn.toTag then none else some antwort

/-- Wo liegt das Objekt? -/
inductive Lage where
  | ausserhalb
  | schutzzone
  | ensembleschutzzone
  /-- § 18 Abs 1: Entwurf der Zonenverordnung aufgelegt, vorläufige Bewilligungspflicht (innerhalb der Frist des Abs 2). -/
  | entwurfAufgelegt
  deriving DecidableEq, Repr

/-- Was soll geschehen? -/
inductive Vorhaben where
  /-- Neubau oder Errichtung einer sonstigen baulichen Anlage (§ 17 Abs 1 lit a). -/
  | neubau
  | zubau
  /-- Umbau oder sonstige Änderung eines Gebäudes (§ 5 Abs 1 lit b, § 17 Abs 1 lit b). -/
  | umbau
  /-- Andere bauliche Maßnahme, etwa Fenstertausch, Werbeeinrichtung, Solaranlage (§ 5 Abs 1 lit c, § 17 Abs 1 lit d). -/
  | andereMassnahme
  /-- Gesetzlich vorgeschriebene Geschäfts- oder Betriebsstättenbezeichnung (§ 5 Abs 1 lit c Z 2, § 17 Abs 1 lit d Z 2). -/
  | gesetzlicheBezeichnung
  | abbruch
  /-- § 17 Abs 1 lit f: Errichtung, Aufstellung oder wesentliche Änderung einer freistehenden Werbeeinrichtung (ohne Anlagen
  nach § 56 Abs 2 TBO 2022); eine unwesentliche Änderung fällt nicht darunter. -/
  | freistehendeWerbung
  /-- § 17 Abs 1 lit g: Errichtung, Aufstellung oder wesentliche Änderung einer freistehenden Antennenanlage; eine
  unwesentliche Änderung fällt nicht darunter. -/
  | freistehendeAntenne
  deriving DecidableEq, Repr

/-- Die Tatsachen. -/
structure Sachverhalt where
  lage : Lage
  vorhaben : Vorhaben
  /-- Charakteristisches Gebäude nach § 3 Abs 1. -/
  charakteristisch : Bool
  /-- § 6 Abs 1: Die Mitteilung über die beabsichtigte Erklärung zum charakteristischen Gebäude ist zugestellt, und die
  vorläufige Wirkung dauert noch an (§ 6 Abs 2 und 3, vom Aufrufer geprüft). -/
  mitteilungZugestellt : Bool
  /-- Werden für das Gebäude typische architektonische Elemente berührt? -/
  beruehrtTypisch : Bool
  /-- Wird das äußere Erscheinungsbild berührt? -/
  beruehrtBild : Bool
  /-- § 23 Abs 1: Ist eine Baubewilligung oder eine im eigenen Wirkungsbereich der Gemeinde zu erteilende
  Straßenbaubewilligung erforderlich? -/
  baubewilligungErforderlich : Bool
  /-- § 45 Abs 4: Lag bei Rechtskraft der Erklärung zum charakteristischen Gebäude (oder Zustellung der Mitteilung nach § 6
  Abs 1) schon eine Baubewilligung vor? Nimmt nur § 5 aus. -/
  baubewilligungVorErklaerung : Bool
  /-- § 45 Abs 5: Lag bei Inkrafttreten der Zonenverordnung (oder Auflegung des Entwurfs) schon eine Bau- oder
  Straßenbaubewilligung vor? Nimmt nur §§ 17 Abs 1 und 18 aus. -/
  baubewilligungVorZone : Bool
  deriving DecidableEq, Repr

/-- Ergebnis. -/
inductive Verfahren where
  /-- § 4 Abs 1: Der Abbruch ist nicht zulässig. -/
  | verboten
  /-- Eigene Bewilligung nach dem SOG 2021. -/
  | bewilligung
  /-- § 23: Es entscheidet das Bau- oder Straßenbauverfahren mit. -/
  | imBauverfahren
  /-- Nach den modellierten Bestimmungen keine Bewilligung nach diesem Gesetz. -/
  | keine
  /-- Ob eine Bewilligung nötig ist, ist offen (gesetzlich vorgeschriebene Bezeichnung). -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 4, 6 Abs 1: Gebäude, für das Abbruchverbot und § 5 gelten (charakteristisch oder unter Mitteilung). -/
def geschuetzt (s : Sachverhalt) : Bool := s.charakteristisch || s.mitteilungZugestellt

/-- § 5 Abs 1 (mit § 6 Abs 1): Bewilligungsbedürftig bei einem charakteristischen oder unter Mitteilung stehenden Gebäude
(unabhängig von einer Zone). Hilfsdefinition ohne Zeitprüfung. -/
def nach5 (s : Sachverhalt) : Bool :=
  geschuetzt s && !s.baubewilligungVorErklaerung &&
    match s.vorhaben with
    | .zubau => true
    | .umbau => s.beruehrtTypisch
    | .andereMassnahme => s.beruehrtBild
    | _ => false

/-- § 17 Abs 1 (und § 18 Abs 1): Bewilligungsbedürftig in einer Zone. -/
def nach17 (s : Sachverhalt) : Bool :=
  decide (s.lage ≠ .ausserhalb) && !s.baubewilligungVorZone &&
    match s.vorhaben with
    | .neubau | .zubau | .freistehendeWerbung | .freistehendeAntenne => true
    | .umbau => s.beruehrtBild || (s.charakteristisch && s.beruehrtTypisch)
    | .andereMassnahme => s.beruehrtBild
    | .abbruch => !s.charakteristisch
    | .gesetzlicheBezeichnung => false

/-- Die Bezeichnung nach Z 2 ist offen, wo sie das Erscheinungsbild berührt und das Gebäude geschützt ist. -/
def bezeichnungOffen (s : Sachverhalt) : Bool :=
  decide (s.vorhaben = .gesetzlicheBezeichnung) && s.beruehrtBild &&
    ((geschuetzt s && !s.baubewilligungVorErklaerung) || (decide (s.lage ≠ .ausserhalb) && !s.baubewilligungVorZone))

/-- §§ 4, 5, 6, 17, 23 ohne Zeitprüfung (Hilfsdefinition). -/
def verfahrenInhalt (s : Sachverhalt) : Verfahren :=
  if geschuetzt s && decide (s.vorhaben = .abbruch) then .verboten
  else if nach5 s || nach17 s then
    (if s.baubewilligungErforderlich then .imBauverfahren else .bewilligung)
  else if bezeichnungOffen s then (if s.baubewilligungErforderlich then .imBauverfahren else .offen)
  else .keine

/-- §§ 4, 5, 6, 17, 23: Welches Verfahren braucht das Vorhaben am Tag `tag`? `none`: vor `geltungsbeginn`. -/
def verfahren (tag : Datum) (s : Sachverhalt) : Option Verfahren := geltend tag (verfahrenInhalt s)

/-- **§ 23 Abs 1:** Wo eine Baubewilligung erforderlich ist, gibt es keine eigene Bewilligung nach dem SOG. Für § 5 beruht das
auf der Lesart zu § 7 Abs 2 (siehe Modulkopf). -/
theorem nie_neben_baubewilligung (tag : Datum) (s : Sachverhalt) (h : s.baubewilligungErforderlich = true) :
    verfahren tag s ≠ some .bewilligung := by
  have : verfahrenInhalt s ≠ .bewilligung := by
    simp only [verfahrenInhalt, h, ↓reduceIte]
    split
    · simp
    · split
      · simp
      · split <;> simp
  simp only [verfahren, geltend]
  split
  · simp
  · exact fun hh => this (Option.some.inj hh)

/-- **Die Zone nimmt nichts weg:** Was außerhalb jeder Zone eine Bewilligung braucht, verboten ist oder offen ist, ist in einer
Zone nicht frei; und das Verbot bleibt ein Verbot. -/
theorem zone_nimmt_nichts_weg (tag : Datum) (s : Sachverhalt) (z : Lage) :
    (verfahren tag { s with lage := .ausserhalb } ≠ some .keine → verfahren tag { s with lage := z } ≠ some .keine) ∧
    (verfahren tag { s with lage := .ausserhalb } = some .verboten → verfahren tag { s with lage := z } = some .verboten) := by
  have h : (verfahrenInhalt { s with lage := .ausserhalb } ≠ .keine → verfahrenInhalt { s with lage := z } ≠ .keine) ∧
      (verfahrenInhalt { s with lage := .ausserhalb } = .verboten → verfahrenInhalt { s with lage := z } = .verboten) := by
    have h5 : nach5 { s with lage := z } = nach5 { s with lage := .ausserhalb } := rfl
    have hg : geschuetzt { s with lage := z } = geschuetzt { s with lage := .ausserhalb } := rfl
    have h17 : nach17 { s with lage := .ausserhalb } = false := by simp [nach17]
    have hb : bezeichnungOffen { s with lage := .ausserhalb } = true → bezeichnungOffen { s with lage := z } = true := by
      intro hh
      simp only [bezeichnungOffen, geschuetzt, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at hh ⊢
      obtain ⟨hv, hg'⟩ := hh
      exact ⟨hv, Or.inl (hg'.resolve_right (fun c => c.1 rfl))⟩
    simp only [verfahrenInhalt, h5, hg, h17, Bool.or_false]
    generalize nach5 { s with lage := .ausserhalb } = n5
    generalize nach17 { s with lage := z } = n17
    generalize bezeichnungOffen { s with lage := .ausserhalb } = bo at hb ⊢
    generalize bezeichnungOffen { s with lage := z } = bz at hb ⊢
    generalize (geschuetzt { s with lage := .ausserhalb } && decide (s.vorhaben = .abbruch)) = g
    generalize s.baubewilligungErforderlich = bb
    cases n5 <;> cases n17 <;> cases bo <;> cases bz <;> cases g <;> cases bb <;> simp_all
  simp only [verfahren, geltend]
  split
  · simp
  · exact ⟨fun h1 h2 => h.1 (fun e => h1 (by rw [e])) (Option.some.inj h2),
      fun h1 => by rw [h.2 (Option.some.inj h1)]⟩

/-- § 19 Abs 3: Bewilligung einer Antennen- oder Solaranlage in einer Schutzzone. `gewahrt`: das charakteristische Gepräge
wird nicht beeinträchtigt (bei charakteristischen Gebäuden bleibt auch die prägende Wirkung erhalten); `imWesentlichen`: diese
Interessen werden im Wesentlichen gewahrt; `milderMoeglich`: ein weniger beeinträchtigender Standort oder eine Weise ist
rechtlich, technisch und wirtschaftlich möglich. `ja` heißt: § 19 Abs 3 steht nicht entgegen; bei charakteristischen Gebäuden
ist zusätzlich § 7 zu erfüllen (§ 17 Abs 2, nicht modelliert). `none`: vor `geltungsbeginn`. -/
def anlageBewilligen (tag : Datum) (gewahrt imWesentlichen milderMoeglich : Wertung) : Option Wertung :=
  geltend tag (Wertung.oder gewahrt (Wertung.und imWesentlichen (Wertung.nicht milderMoeglich)))

/-- Ausgewiesen. **Ausweichregel:** Im Wesentlichen gewahrt und kein milderer Standort: § 19 Abs 3 steht nicht entgegen, auch
wenn das Gepräge beeinträchtigt wird. -/
theorem ausweichregel : anlageBewilligen ⟨2027, 1, 4⟩ .nein .ja .nein = some .ja := by decide +kernel

/-- Ausgewiesen: Ohne Wahrung im Wesentlichen hilft das Fehlen eines milderen Standorts nicht. -/
theorem ohne_wesentliche_wahrung_nein (m : Wertung) : anlageBewilligen ⟨2027, 1, 4⟩ .nein .nein m = some .nein := by
  cases m <;> decide +kernel

/-- Muster: Fenstertausch an einem charakteristischen Gebäude außerhalb jeder Zone, ohne Bauverfahren. -/
def musterFenster : Sachverhalt :=
  { lage := .ausserhalb, vorhaben := .andereMassnahme, charakteristisch := true, mitteilungZugestellt := false,
    beruehrtTypisch := false, beruehrtBild := true, baubewilligungErforderlich := false,
    baubewilligungVorErklaerung := false, baubewilligungVorZone := false }

/-- Beispiele: je ein Fall für jeden Ausgang. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    verfahren t musterFenster = some .bewilligung ∧
    verfahren t { musterFenster with vorhaben := .abbruch } = some .verboten ∧
    verfahren t { musterFenster with baubewilligungErforderlich := true } = some .imBauverfahren ∧
    verfahren t { musterFenster with charakteristisch := false } = some .keine ∧
    verfahren t { musterFenster with vorhaben := .gesetzlicheBezeichnung } = some .offen ∧
    verfahren t { musterFenster with charakteristisch := false, lage := .schutzzone, vorhaben := .abbruch } = some .bewilligung ∧
    verfahren t { musterFenster with vorhaben := .umbau } = some .keine ∧
    verfahren t { musterFenster with vorhaben := .umbau, lage := .schutzzone } = some .bewilligung ∧
    verfahren t { musterFenster with lage := .schutzzone, baubewilligungVorZone := true } = some .bewilligung ∧
    verfahren t { musterFenster with baubewilligungVorErklaerung := true } = some .keine := by decide +kernel

/-- § 6 Abs 1: Unter Mitteilung ist der Abbruch verboten und der Fenstertausch bewilligungspflichtig, auch ohne Erklärung. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    let m := { musterFenster with charakteristisch := false, mitteilungZugestellt := true }
    verfahren t m = some .bewilligung ∧ verfahren t { m with vorhaben := .abbruch } = some .verboten ∧
    verfahren t { m with baubewilligungVorErklaerung := true } = some .keine := by decide +kernel

/-- Grenztage: am 6. Juli 2026 nicht geregelt, am 7. Juli 2026 geregelt. -/
theorem tirol_sog_geltungsbeginn_grenze :
    verfahren ⟨2026, 7, 6⟩ musterFenster = none ∧ verfahren ⟨2026, 7, 7⟩ musterFenster = some .bewilligung ∧
    anlageBewilligen ⟨2026, 7, 6⟩ .ja .ja .ja = none ∧ anlageBewilligen ⟨2026, 7, 7⟩ .ja .ja .ja = some .ja := by
  decide +kernel

/-- Beispiel zu `nie_neben_baubewilligung` und `zone_nimmt_nichts_weg`. -/
example : verfahren ⟨2027, 1, 4⟩ { musterFenster with baubewilligungErforderlich := true } ≠ some .bewilligung :=
  nie_neben_baubewilligung _ _ rfl

example : verfahren ⟨2027, 1, 4⟩ { musterFenster with lage := .ensembleschutzzone } ≠ some .keine :=
  (zone_nimmt_nichts_weg _ musterFenster .ensembleschutzzone).1 (by decide +kernel)

/-- Die übrigen Zweige: Zubau, Neubau und freistehende Werbung; ein Umbau an einem nicht charakteristischen Gebäude, der nur
typische Elemente berührt, braucht auch in der Zone nichts; die gesetzliche Bezeichnung in der Zone ist offen, mit
Baubewilligung im Bauverfahren, mit Baubewilligung vor der Zone frei. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    let z := { musterFenster with charakteristisch := false, lage := .schutzzone }
    let b := { z with vorhaben := .gesetzlicheBezeichnung }
    verfahren t { musterFenster with vorhaben := .zubau } = some .bewilligung ∧
    verfahren t { z with vorhaben := .neubau } = some .bewilligung ∧
    verfahren t { z with vorhaben := .freistehendeWerbung } = some .bewilligung ∧
    verfahren t { z with vorhaben := .umbau, beruehrtTypisch := true, beruehrtBild := false } = some .keine ∧
    verfahren t b = some .offen ∧
    verfahren t { b with baubewilligungErforderlich := true } = some .imBauverfahren ∧
    verfahren t { b with baubewilligungVorZone := true } = some .keine ∧
    verfahren t { musterFenster with vorhaben := .gesetzlicheBezeichnung, baubewilligungVorErklaerung := true } = some .keine := by
  decide +kernel

end AustrianLawLean.TirOBG.Bewilligung
