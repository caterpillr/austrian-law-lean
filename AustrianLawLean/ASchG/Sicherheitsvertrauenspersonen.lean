/-!
# Sicherheitsvertrauenspersonen nach der Betriebsgröße (§ 10 ASchG, § 130 Abs 1 Z 12 ASchG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. ArbeitnehmerInnenschutzgesetz (ASchG)
§ 10 (`NOR40166425`), § 130 (`NOR40196065`). Künftige Fassungen: keine angekündigt (abgefragt mit
`--datum 2027-07-01`).

Zitate:
* **§ 10 Abs 1 Satz 3 ASchG:** „Sicherheitsvertrauenspersonen sind Arbeitnehmervertreter/innen mit einer
  besonderen Funktion bei der Sicherheit und beim Gesundheitsschutz der Arbeitnehmer/innen.“
* **§ 10 Abs 2 Z 1 ASchG:** „Sicherheitsvertrauenspersonen sind zu bestellen, wenn in einem Betrieb
  regelmäßig mehr als 10 Arbeitnehmer beschäftigt werden.“
* **§ 10 Abs 2 Z 3 ASchG:** „Die Bestellung bedarf der Zustimmung der zuständigen Belegschaftsorgane.“
* **§ 10 Abs 2 Z 4 Satz 2 ASchG:** „Für jene Arbeitsstätten des Betriebes, in denen regelmäßig mehr als
  50 Arbeitnehmer beschäftigt werden, muß eine gesonderte Bestellung von Sicherheitsvertrauenspersonen
  erfolgen.“
* **§ 10 Abs 3 ASchG:** „Abs. 2 gilt sinngemäß für jene nicht unter den II. Teil des
  Arbeitsverfassungsgesetzes fallenden Betriebe, in denen Organe der Personalvertretung nach bundes- oder
  landesgesetzlichen Vorschriften bestehen.“
* **§ 10 Abs 4 Z 1 und 2 ASchG:** „Für Arbeitsstätten, in denen regelmäßig mehr als 10 Arbeitnehmer
  beschäftigt werden, sind Sicherheitsvertrauenspersonen zu bestellen. Die auf Baustellen und
  auswärtigen Arbeitsstellen beschäftigten Arbeitnehmer sind einzurechnen. 2. Über die beabsichtigte
  Bestellung sind alle Arbeitnehmer schriftlich zu informieren. Wenn mindestens ein Drittel der
  Arbeitnehmer binnen vier Wochen gegen die beabsichtigte Bestellung schriftlich Einwände erhebt, muß
  eine andere Person bestellt werden.“
* **§ 10 Abs 5 ASchG:** „Die Bestellung von Sicherheitsvertrauenspersonen hat auf die Dauer von vier
  Jahren zu erfolgen. Eine vorzeitige Abberufung von Sicherheitsvertrauenspersonen hat bei Betrieben im
  Sinne der Abs. 2 und 3 auf Verlangen der zuständigen Belegschaftsorgane, im Fall des Abs. 4 auf
  Verlangen von mindestens einem Drittel der Arbeitnehmer zu erfolgen.“
* **§ 10 Abs 6 Satz 1 ASchG:** „Als Sicherheitsvertrauenspersonen dürfen nur Arbeitnehmer/innen bestellt
  werden.“
* **§ 10 Abs 9 Satz 2 ASchG:** „Den Sicherheitsvertrauenspersonen kann die Verantwortlichkeit für die
  Einhaltung von Arbeitnehmerschutzvorschriften nicht rechtswirksam übertragen werden.“
* **§ 130 Abs 1 Eingang und Z 12 ASchG:** „Eine Verwaltungsübertretung, die mit Geldstrafe von 166 bis
  8 324 €, im Wiederholungsfall mit Geldstrafe von 333 bis 16 659 € zu bestrafen ist, begeht, wer als
  Arbeitgeber entgegen diesem Bundesgesetz oder den dazu erlassenen Verordnungen […] 12. die
  Verpflichtung zur Bestellung von Sicherheitsvertrauenspersonen in Betrieben gemäß § 10 Abs. 2 und 3,
  in denen regelmäßig mehr als 50 Arbeitnehmer beschäftigt werden, oder in Arbeitsstätten gemäß § 10
  Abs. 4, in denen regelmäßig mehr als 50 Arbeitnehmer beschäftigt werden, oder die Pflichten
  gegenüber den Sicherheitsvertrauenspersonen verletzt,“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ASchG §10" --gericht Justiz` (keine Treffer) und `--gericht Vwgh`
(6 Rechtssätze).
* **VwGH 2005/02/0198** (23. 5. 2006, ECLI:AT:VWGH:2006:2005020198.X01): § 10 Abs 9 Satz 2 »regelt zwar ausdrücklich nur, dass (bereits bestellte) Sicherheitsvertrauenspersonen nicht rechtswirksam zu verantwortlichen Beauftragten […] bestellt werden können«; aus der „Unvereinbarkeit“ dieser beiden Funktionen ist der Schluss zu ziehen, dass »umgekehrt auch die Bestellung eines solchen
  verantwortlichen Beauftragten zur Sicherheitsvertrauensperson nicht rechtswirksam erfolgen kann«. Das
  Modell setzt das in `bestellbar` um (Rechtsprechungssatz über den Wortlaut hinaus).

## Befunde

* **Pflicht ab dem elften Arbeitnehmer (`pflicht_iff`):** Sicherheitsvertrauenspersonen sind zu
  bestellen, wenn regelmäßig mehr als 10 Arbeitnehmer beschäftigt werden, im Betrieb mit
  Belegschaftsorgan (Abs 2, 3) wie in der Arbeitsstätte ohne (Abs 4); nur das Verfahren unterscheidet
  sich (`bestellung_mit_organ_ohne_einwandsrecht`, `bestellung_ohne_organ_ohne_zustimmungsrecht`).
* **Die Pflicht ist zwischen 11 und 50 Arbeitnehmern nach § 130 Abs 1 nicht strafbar (`luecke_11_bis_50`):**
  Wer in einer Arbeitsstätte mit 11 bis 50 Arbeitnehmern keine Sicherheitsvertrauensperson bestellt,
  verletzt Abs 2 oder 4, begeht aber nach dem Wortlaut der Z 12 des § 130 Abs 1 keine Verwaltungsübertretung;
  die Strafbarkeit der Nichtbestellung beginnt dort erst bei mehr als 50. Alle 31 Ziffern des Abs 1 sind
  gelesen: Nur Z 12 nennt die Bestellung von Sicherheitsvertrauenspersonen. Z 11 betrifft Information,
  Anhörung, Beteiligung und Unterweisung (§§ 12 bis 14) und erfasst die Bestellung nicht; sie erfasst aber
  die Folge, dass ohne Sicherheitsvertrauenspersonen alle Arbeitnehmer anzuhören und zu beteiligen sind
  (§ 13 Abs 2). Die Lücke betrifft nur die Nichtbestellung. § 130 Abs 2 ASchG („Eine Verwaltungsübertretung, die mit
  Geldstrafe von 166 bis 8 324 €, im Wiederholungsfall mit Geldstrafe von 333 bis 16 659 € zu bestrafen ist,
  begeht, wer als Arbeitgeber Verpflichtungen, die ihm nach einem aufgrund dieses Bundesgesetzes erlassenen
  Bescheid oder verwaltungsgerichtlichen Erkenntnis obliegen, nicht einhält.“; der Absatz hat keine Ziffern)
  straft nur das Nichteinhalten einer Pflicht aus einem Bescheid oder Erkenntnis. Ob ein solcher Bescheid zur
  Bestellung von Sicherheitsvertrauenspersonen bei 11 bis 50 Arbeitnehmern überhaupt ergehen kann, regelt das
  ASchG nach dem, was gelesen wurde, nicht: § 10 enthält keine Bescheidbefugnis; § 96 ASchG ermächtigt zu
  Bescheiden nur zur Abwehr einer Gefahr für Leben oder Gesundheit (Beschäftigungsverbot, Sicherungsmaßnahmen);
  nach § 9 Abs 1 und 2 ArbIG 1993 fordert das Arbeitsinspektorat bei einer Übertretung formlos zur Herstellung
  des rechtmäßigen Zustands auf und erstattet bei Nichtentsprechen Anzeige wegen der Übertretung der
  Vorschrift, die hier nach Z 12 nicht strafbar ist. Ob jemals nach Abs 2 gestraft werden kann, bleibt daher
  offen (kein Bescheid im Modell; keine Rechtsprechung gefunden).
  Issue #53, Beispiel: Betrieb mit 20 Arbeitnehmern, ohne Betriebsrat, ohne Sicherheitsvertrauensperson
  (`beispiel_20_arbeitnehmer`): Die Pflicht besteht, nach Z 12 ist die Nichtbestellung nicht strafbar.
  Abgefragt (Issue #53, Stand 9. 12. 2026): VwGH, VfGH und OGH mit den Suchworten „Sicherheitsvertrauenspersonen“
  und „Sicherheitsvertrauensperson Bestellung Arbeitsinspektorat Bescheid“ (nur die Rechtssätze VwGH
  2005/02/0198 und 2007/09/0151, Letzterer zur Sicherheitsfachkraft und nicht einschlägig; OGH-Rechtssätze
  nur zum Haftungsrecht); LVwG (10 Treffer zu „Sicherheitsvertrauensperson Bestellung 130“, Entscheidungen
  2014 bis 2026) und BVwG (2 Treffer): keine betrifft die Nichtbestellung oder eine Strafe nach § 130 Abs 2
  wegen einer nicht bestellten Sicherheitsvertrauensperson. Erlässe des Zentral-Arbeitsinspektorats: keine
  gefunden. Die Websuche fand nur Hinweise der Arbeitsinspektion, die die Strafbarkeit erst ab mehr als 50
  Arbeitnehmern nennen (Wegweiser, kein Beleg).
* **Das Drittel (`einwand_bei_genau_einem_drittel`):** Genau ein Drittel der Arbeitnehmer genügt für
  den Einwand (mindestens ein Drittel); ein Arbeitnehmer weniger nicht.
* **Gesonderte Bestellung (`gesondert_pflicht_iff`):** Nur im Betrieb mit Belegschaftsorgan muss für
  eine Arbeitsstätte mit mehr als 50 Arbeitnehmern gesondert bestellt werden.

**Annahmen:** Die Arbeitnehmerzahl ist die regelmäßig beschäftigte (ganze Köpfe); ob jemand
„Arbeitnehmer“ ist oder „regelmäßig“ beschäftigt wird, ist ein Parameter. Die Vierwochenfrist ist nicht
tagegenau, die Einwände sind als in der Frist erhoben gezählt. Betrieb und Arbeitsstätte werden mit
derselben Zahl behandelt (Abs 2 Z 1 spricht vom Betrieb, Abs 4 Z 1 von der Arbeitsstätte).

## Nicht modelliert

* @nicht-modelliert 10008910/p10/abs1/satz2: Mindestanzahl, durch Verordnung festgelegt.
* @nicht-modelliert 10008910/p10/abs1/satz3: Beschreibung der Funktion.
* @nicht-modelliert 10008910/p10/abs2/z4/satz1: gesonderte Bestellung, wenn zweckmäßig.
* @nicht-modelliert 10008910/p10/abs4/z2/satz1: schriftliche Information aller über die geplante Bestellung. Was gilt, wenn sie fehlt, sagt das Gesetz nicht.
* @nicht-modelliert 10008910/p10/abs4/z3: gesonderte Bestellung für Baustellen.
* @nicht-modelliert 10008910/p10/abs6/satz3: Gelegenheit zur Fortbildung.
* @nicht-modelliert 10008910/p10/abs7: Zeit, Mittel und Unterweisung.
* @nicht-modelliert 10008910/p10/abs8: Mitteilung der Namen an das Arbeitsinspektorat.
* @nicht-modelliert 10008910/p10/abs9/satz1: Verantwortung des Arbeitgebers.
* @nicht-modelliert 10008910/p10/abs9/satz3: Pflichten wie andere Arbeitnehmer.
* @nicht-modelliert 10008910/p10/abs10: gleichzeitige Bestellung als Sicherheitsfachkraft oder Arbeitsmediziner.
* Aufgaben, Rechte und Nachbesetzung: `ASchG.Mitsprache`. Kündigungsschutz (siehe `ArbVG/Kuendigungsanfechtung`, Motiv lit g).
* Die weiteren Fälle der Z 12 („Pflichten gegenüber den Sicherheitsvertrauenspersonen“), die auch bei
  weniger als 51 Arbeitnehmern gelten, und alle anderen Strafziffern; die Strafhöhe steht in
  `ASchG/Strafbestimmungen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10, § 130 Abs 1 Z 12 ASchG, VwGH 2005/02/0198 | `pflicht_iff`, `luecke_11_bis_50`, `einwand_bei_genau_einem_drittel`

namespace AustrianLawLean.ASchG.Sicherheitsvertrauenspersonen

/-- Betrieb oder Arbeitsstätte. -/
structure Stelle where
  /-- Regelmäßig beschäftigte Arbeitnehmer (§ 10 Abs 2 Z 1, Abs 4 Z 1; Baustellen und auswärtige
      Arbeitsstellen eingerechnet). -/
  arbeitnehmer : Nat
  /-- Es bestehen Belegschaftsorgane (Betriebsrat, § 10 Abs 2) oder Organe der Personalvertretung
      (Abs 3). -/
  belegschaftsorgan : Bool
  deriving DecidableEq, Repr

/-- § 10 Abs 2 Z 1, Abs 3 und Abs 4 Z 1: Sicherheitsvertrauenspersonen sind zu bestellen, wenn
    regelmäßig mehr als 10 Arbeitnehmer beschäftigt werden.
    * @key 10008910/p10/abs1/satz1
    * @key 10008910/p10/abs2/satz1
    * @key 10008910/p10/abs2/z1/satz1
    * @key 10008910/p10/abs3/satz1
    * @key 10008910/p10/abs3/satz2
    * @key 10008910/p10/abs4/satz1
    * @key 10008910/p10/abs4/z1/satz1
    * @key 10008910/p10/abs4/z1/satz2 -/
def pflicht (s : Stelle) : Bool := decide (10 < s.arbeitnehmer)

/-- § 10 Abs 2 Z 4 Satz 2 (mit Abs 3): Für eine Arbeitsstätte mit mehr als 50 Arbeitnehmern muss in
    einem Betrieb mit Belegschaftsorgan gesondert bestellt werden. Im Fall des Abs 4 Z 3 ist die
    gesonderte Bestellung nur für Baustellen und auswärtige Arbeitsstellen vorgesehen.
    * @key 10008910/p10/abs2/z4/satz2 -/
def gesondertPflicht (s : Stelle) : Bool := s.belegschaftsorgan && decide (50 < s.arbeitnehmer)

/-- Mindestens ein Drittel: § 10 Abs 4 Z 2 Satz 2 und Abs 5 Satz 2 (`n` Arbeitnehmer, `k` davon). -/
def mindestensEinDrittel (n k : Nat) : Bool := decide (0 < n) && decide (n ≤ 3 * k)

/-- § 10 Abs 2 Z 3 und Abs 4 Z 2: Ist die Bestellung wirksam? Mit Belegschaftsorgan bedarf sie dessen
    Zustimmung (`organStimmtZu`). Ohne Belegschaftsorgan sind alle Arbeitnehmer zu informieren; erhebt
    mindestens ein Drittel (`einwendende`) binnen vier Wochen schriftlich Einwände, muss eine andere
    Person bestellt werden.
    * @key 10008910/p10/abs2/z3/satz1
    * @key 10008910/p10/abs2/z3/satz2
    * @key 10008910/p10/abs4/z2/satz2 -/
def bestellungWirksam (s : Stelle) (organStimmtZu : Bool) (einwendende : Nat) : Bool :=
  if s.belegschaftsorgan then organStimmtZu
  else !(mindestensEinDrittel s.arbeitnehmer einwendende)

/-- § 10 Abs 5 Satz 2: Eine vorzeitige Abberufung hat zu erfolgen auf Verlangen der Belegschaftsorgane
    (`organVerlangt`), ohne Belegschaftsorgan auf Verlangen von mindestens einem Drittel der
    Arbeitnehmer (`verlangende`).
    * @key 10008910/p10/abs5/satz2 -/
def abberufungMuss (s : Stelle) (organVerlangt : Bool) (verlangende : Nat) : Bool :=
  if s.belegschaftsorgan then organVerlangt else mindestensEinDrittel s.arbeitnehmer verlangende

/-- § 10 Abs 5 Satz 1: Dauer der Bestellung in Jahren.
    * @key 10008910/p10/abs5/satz1 -/
def bestellungsdauerJahre : Nat := 4

/-- § 10 Abs 6 Satz 1, Abs 9 Satz 2 und VwGH 2005/02/0198: Bestellbar ist nur, wer Arbeitnehmer ist, die
    persönlichen und fachlichen Voraussetzungen erfüllt (Abs 6 Satz 2, Parameter) und nicht
    verantwortlicher Beauftragter für die Einhaltung der Arbeitnehmerschutzvorschriften ist. Der letzte
    Punkt steht nicht im Wortlaut, sondern im Rechtssatz des VwGH.
    * @key 10008910/p10/abs6/satz1
    * @key 10008910/p10/abs6/satz2
    * @key 10008910/p10/abs9/satz2 -/
def bestellbar (istArbeitnehmer voraussetzungenErfuellt verantwortlicherBeauftragter : Bool) : Bool :=
  istArbeitnehmer && voraussetzungenErfuellt && !verantwortlicherBeauftragter

/-- § 130 Abs 1 Z 12 (erster Fall): Die Nichtbestellung ist als Verwaltungsübertretung nach dieser
    Ziffer nur strafbar, wenn die Pflicht besteht und regelmäßig mehr als 50 Arbeitnehmer beschäftigt
    werden. Andere Ziffern sind nicht berücksichtigt.
    * @key 10008910/p130/abs1/z12 -/
def strafbarNachZ12 (s : Stelle) (bestellt : Bool) : Bool :=
  pflicht s && !bestellt && decide (50 < s.arbeitnehmer)

/-- Die Pflicht besteht genau ab dem elften Arbeitnehmer. -/
theorem pflicht_iff (s : Stelle) : pflicht s = true ↔ 11 ≤ s.arbeitnehmer := by
  simp [pflicht]; omega

/-- Mehr Arbeitnehmer lassen die Pflicht nie wegfallen. -/
theorem pflicht_monoton (s t : Stelle) (h : s.arbeitnehmer ≤ t.arbeitnehmer)
    (hp : pflicht s = true) : pflicht t = true := by
  simp [pflicht] at *; omega

/-- Zwischen 11 und 50 Arbeitnehmern besteht die Pflicht, die Nichtbestellung ist aber nach Z 12 nicht
    strafbar; eine andere Ziffer des § 130 Abs 1 nennt die Bestellung nicht (Befund im Dateikopf). -/
theorem luecke_11_bis_50 (s : Stelle) (h1 : 11 ≤ s.arbeitnehmer) (h2 : s.arbeitnehmer ≤ 50) :
    pflicht s = true ∧ strafbarNachZ12 s false = false := by
  simp [pflicht, strafbarNachZ12]; omega

/-- Strafbar nach Z 12 ist die Nichtbestellung nur bei bestehender Pflicht und mehr als 50
    Arbeitnehmern. -/
theorem strafbar_nur_wenn (s : Stelle) (b : Bool) (h : strafbarNachZ12 s b = true) :
    pflicht s = true ∧ 50 < s.arbeitnehmer ∧ b = false := by
  cases b <;> simp [strafbarNachZ12, pflicht] at * <;> omega

/-- Wer bestellt hat, ist nach Z 12 (erster Fall) nie strafbar. -/
theorem bestellt_nie_strafbar (s : Stelle) : strafbarNachZ12 s true = false := by
  simp [strafbarNachZ12]

/-- Mit Belegschaftsorgan entscheiden dessen Zustimmung, nicht die Einwände der Arbeitnehmer. -/
theorem bestellung_mit_organ_ohne_einwandsrecht (n : Nat) (z : Bool) (e e' : Nat) :
    bestellungWirksam { arbeitnehmer := n, belegschaftsorgan := true } z e
      = bestellungWirksam { arbeitnehmer := n, belegschaftsorgan := true } z e' := by
  simp [bestellungWirksam]

/-- Ohne Belegschaftsorgan hat eine Zustimmung nichts zu sagen; es zählen allein die Einwände. -/
theorem bestellung_ohne_organ_ohne_zustimmungsrecht (n : Nat) (z z' : Bool) (e : Nat) :
    bestellungWirksam { arbeitnehmer := n, belegschaftsorgan := false } z e
      = bestellungWirksam { arbeitnehmer := n, belegschaftsorgan := false } z' e := by
  simp [bestellungWirksam]

/-- Genau ein Drittel genügt für den Einwand, ein Arbeitnehmer weniger nicht (bei 30 Arbeitnehmern:
    10 ja, 9 nein). -/
theorem einwand_bei_genau_einem_drittel :
    mindestensEinDrittel 30 10 = true ∧ mindestensEinDrittel 30 9 = false := by
  decide

/-- Die gesonderte Bestellung ist Pflicht genau dann, wenn Belegschaftsorgane bestehen und mehr als
    50 Arbeitnehmer beschäftigt sind. -/
theorem gesondert_pflicht_iff (s : Stelle) :
    gesondertPflicht s = true ↔ s.belegschaftsorgan = true ∧ 51 ≤ s.arbeitnehmer := by
  simp [gesondertPflicht]; omega

/-- Issue #53, Beispiel: Betrieb mit 20 Arbeitnehmern ohne Betriebsrat und ohne Sicherheitsvertrauensperson.
    Die Pflicht besteht, die Nichtbestellung ist nach Z 12 nicht strafbar; ein Bescheid, an dem § 130 Abs 2
    anknüpfen könnte, ist im Modell nicht vorgesehen. Zur Gegenprobe: Mit 51 Arbeitnehmern ist sie strafbar. -/
theorem beispiel_20_arbeitnehmer :
    pflicht { arbeitnehmer := 20, belegschaftsorgan := false } = true ∧
    strafbarNachZ12 { arbeitnehmer := 20, belegschaftsorgan := false } false = false ∧
    strafbarNachZ12 { arbeitnehmer := 51, belegschaftsorgan := false } false = true := by
  decide

/-- Beispiele, damit beide Ausgänge jeder Entscheidung vorkommen. -/
example :
    pflicht { arbeitnehmer := 10, belegschaftsorgan := false } = false ∧
    pflicht { arbeitnehmer := 11, belegschaftsorgan := false } = true ∧
    gesondertPflicht { arbeitnehmer := 60, belegschaftsorgan := true } = true ∧
    gesondertPflicht { arbeitnehmer := 60, belegschaftsorgan := false } = false ∧
    bestellungWirksam { arbeitnehmer := 30, belegschaftsorgan := false } false 9 = true ∧
    bestellungWirksam { arbeitnehmer := 30, belegschaftsorgan := false } false 10 = false ∧
    bestellungWirksam { arbeitnehmer := 30, belegschaftsorgan := true } true 30 = true ∧
    bestellungWirksam { arbeitnehmer := 30, belegschaftsorgan := true } false 0 = false ∧
    abberufungMuss { arbeitnehmer := 30, belegschaftsorgan := true } true 0 = true ∧
    abberufungMuss { arbeitnehmer := 30, belegschaftsorgan := false } false 10 = true ∧
    abberufungMuss { arbeitnehmer := 30, belegschaftsorgan := false } true 9 = false ∧
    bestellbar true true false = true ∧ bestellbar true true true = false ∧
    bestellbar false true false = false ∧
    strafbarNachZ12 { arbeitnehmer := 51, belegschaftsorgan := true } false = true ∧
    strafbarNachZ12 { arbeitnehmer := 50, belegschaftsorgan := true } false = false := by
  decide

end AustrianLawLean.ASchG.Sicherheitsvertrauenspersonen
