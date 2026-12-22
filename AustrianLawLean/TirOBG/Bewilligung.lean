import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Stadt- und Ortsbildschutzgesetz 2021 (SOG 2021): Was darf man, und braucht es eine Bewilligung?

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer 20000845, abgerufen am 16. Dezember 2026. § 4 (`LTI40049829`), § 5
(`LTI40055122`), § 7 (`LTI40051494`), § 17 (`LTI40055123`), § 19 (`LTI40055124`), § 23 (`LTI40055126`), § 45
(`LTI40049270`).

Zitate:
* **§ 4 Abs 1:** „Der Abbruch charakteristischer Gebäude ist nicht zulässig.“
* **§ 5 Abs 1:** „Bei charakteristischen Gebäuden bedürfen einer Bewilligung: a) der Zubau, b) der Umbau und die sonstige
  Änderung, wenn dadurch für das Gebäude typische architektonische Elemente berührt werden, c) andere bauliche Maßnahmen,
  wenn dadurch das äußere Erscheinungsbild des Gebäudes berührt wird“.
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

## Rechtsprechung

Abgefragt am 22. 12. 2026 bei `Vwgh` mit den RIS-Normbezeichnungen: `SOG Tir 2021` 0 Treffer, `SOG Tir 2003` (Vorgängergesetz)
2 Treffer; bei `Lvwg` `SOG Tir 2021` 0 Treffer.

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

* § 7 Abs 1 (Bewilligungsvoraussetzungen), § 24 (Herstellung des gesetzmäßigen Zustandes), § 17 Abs 1 lit c (Änderung
  sonstiger baulicher Anlagen).
* § 3 und §§ 8, 9 (Erklärung zum charakteristischen Gebäude), § 6 (vorläufige Wirkungen der Mitteilung), § 10 bis § 16
  (Verordnung von Zonen), § 17 Abs 1 lit h bis j (Stadtmöblierung, Straßenoberflächen, öffentliche Flächen), § 19 Abs 1 und 2
  (Bewilligungsvoraussetzungen der Gebäude, Abbruch), § 20 bis § 22, § 25 (Instandsetzung), § 26 bis § 42, § 46 bis § 48.
* § 18: Die vorläufige Bewilligungspflicht ab Auflegung des Entwurfes wird mit der Lage `entwurfAufgelegt` wie § 17
  behandelt; ihr Ende nach § 18 Abs 2 (zwei Jahre) prüft der Aufrufer.
* § 45 Abs 1 bis 4 und 6 bis 8 (Übergang bestehender Zonen, Beirat). § 45 Abs 4 nimmt § 5 bei schon erteilter Baubewilligung
  aus (Feld `baubewilligungVorErklaerung`).
* § 5 Abs 3 (Entscheidungsfrist mit Genehmigungsfiktion für Solaranlagen bis 11 kW) und § 23a (Unionsrecht, Fristen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 17, 19, 23, 45 Tiroler Stadt- und Ortsbildschutzgesetz 2021 | `nie_neben_baubewilligung`, `zone_nimmt_nichts_weg`

namespace AustrianLawLean.TirOBG.Bewilligung

open AustrianLawLean.Grundlagen.Wertung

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
  /-- § 17 Abs 1 lit f: freistehende Werbeeinrichtung (ohne Anlagen nach § 56 Abs 2 TBO 2022). -/
  | freistehendeWerbung
  /-- § 17 Abs 1 lit g: freistehende Antennenanlage. -/
  | freistehendeAntenne
  deriving DecidableEq, Repr

/-- Die Tatsachen. -/
structure Sachverhalt where
  lage : Lage
  vorhaben : Vorhaben
  /-- Charakteristisches Gebäude nach § 3 Abs 1. -/
  charakteristisch : Bool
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

/-- § 5 Abs 1: Bewilligungsbedürftig bei einem charakteristischen Gebäude (unabhängig von einer Zone). -/
def nach5 (s : Sachverhalt) : Bool :=
  s.charakteristisch && !s.baubewilligungVorErklaerung &&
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
    ((s.charakteristisch && !s.baubewilligungVorErklaerung) || (decide (s.lage ≠ .ausserhalb) && !s.baubewilligungVorZone))

/-- §§ 4, 5, 17, 23: Welches Verfahren braucht das Vorhaben? -/
def verfahren (s : Sachverhalt) : Verfahren :=
  if s.charakteristisch && decide (s.vorhaben = .abbruch) then .verboten
  else if nach5 s || nach17 s then
    (if s.baubewilligungErforderlich then .imBauverfahren else .bewilligung)
  else if bezeichnungOffen s then (if s.baubewilligungErforderlich then .imBauverfahren else .offen)
  else .keine

/-- **§ 23 Abs 1:** Wo eine Baubewilligung erforderlich ist, gibt es keine eigene Bewilligung nach dem SOG. Für § 5 beruht das
auf der Lesart zu § 7 Abs 2 (siehe Modulkopf). -/
theorem nie_neben_baubewilligung (s : Sachverhalt) (h : s.baubewilligungErforderlich = true) :
    verfahren s ≠ .bewilligung := by
  simp only [verfahren, h, ↓reduceIte]
  split
  · simp
  · split
    · simp
    · split <;> simp

/-- **Die Zone nimmt nichts weg:** Was außerhalb jeder Zone eine Bewilligung braucht, verboten ist oder offen ist, ist in einer
Zone nicht frei; und das Verbot bleibt ein Verbot. -/
theorem zone_nimmt_nichts_weg (s : Sachverhalt) (z : Lage) :
    (verfahren { s with lage := .ausserhalb } ≠ .keine → verfahren { s with lage := z } ≠ .keine) ∧
    (verfahren { s with lage := .ausserhalb } = .verboten → verfahren { s with lage := z } = .verboten) := by
  obtain ⟨l, v, c, t, b, bb, se, sz⟩ := s
  cases z <;> cases v <;> cases c <;> cases t <;> cases b <;> cases bb <;> cases se <;> cases sz <;>
    simp [verfahren, nach5, nach17, bezeichnungOffen]

/-- § 19 Abs 3: Bewilligung einer Antennen- oder Solaranlage in einer Schutzzone. `gewahrt`: das charakteristische Gepräge
wird nicht beeinträchtigt (bei charakteristischen Gebäuden bleibt auch die prägende Wirkung erhalten); `imWesentlichen`: diese
Interessen werden im Wesentlichen gewahrt; `milderMoeglich`: ein weniger beeinträchtigender Standort oder eine Weise ist
rechtlich, technisch und wirtschaftlich möglich. -/
def anlageBewilligen (gewahrt imWesentlichen milderMoeglich : Wertung) : Wertung :=
  Wertung.oder gewahrt (Wertung.und imWesentlichen (Wertung.nicht milderMoeglich))

/-- Ausgewiesen. **Ausweichregel:** Im Wesentlichen gewahrt und kein milderer Standort: zu bewilligen, auch wenn das Gepräge
beeinträchtigt wird. -/
theorem ausweichregel : anlageBewilligen .nein .ja .nein = .ja := by decide

/-- Ausgewiesen: Ohne Wahrung im Wesentlichen hilft das Fehlen eines milderen Standorts nicht. -/
theorem ohne_wesentliche_wahrung_nein (m : Wertung) : anlageBewilligen .nein .nein m = .nein := by
  cases m <;> rfl

/-- Muster: Fenstertausch an einem charakteristischen Gebäude außerhalb jeder Zone, ohne Bauverfahren. -/
def musterFenster : Sachverhalt :=
  { lage := .ausserhalb, vorhaben := .andereMassnahme, charakteristisch := true, beruehrtTypisch := false,
    beruehrtBild := true, baubewilligungErforderlich := false, baubewilligungVorErklaerung := false, baubewilligungVorZone := false }

/-- Beispiele: je ein Fall für jeden Ausgang. -/
example : verfahren musterFenster = .bewilligung ∧
    verfahren { musterFenster with vorhaben := .abbruch } = .verboten ∧
    verfahren { musterFenster with baubewilligungErforderlich := true } = .imBauverfahren ∧
    verfahren { musterFenster with charakteristisch := false } = .keine ∧
    verfahren { musterFenster with vorhaben := .gesetzlicheBezeichnung } = .offen ∧
    verfahren { musterFenster with charakteristisch := false, lage := .schutzzone, vorhaben := .abbruch } = .bewilligung ∧
    verfahren { musterFenster with vorhaben := .umbau } = .keine ∧
    verfahren { musterFenster with vorhaben := .umbau, lage := .schutzzone } = .bewilligung ∧
    verfahren { musterFenster with lage := .schutzzone, baubewilligungVorZone := true } = .bewilligung ∧
    verfahren { musterFenster with baubewilligungVorErklaerung := true } = .keine := by decide

/-- Beispiel zu `nie_neben_baubewilligung` und `zone_nimmt_nichts_weg`. -/
example : verfahren { musterFenster with baubewilligungErforderlich := true } ≠ .bewilligung :=
  nie_neben_baubewilligung _ rfl

example : verfahren { musterFenster with lage := .ensembleschutzzone } ≠ .keine :=
  (zone_nimmt_nichts_weg musterFenster .ensembleschutzzone).1 (by decide)

end AustrianLawLean.TirOBG.Bewilligung
