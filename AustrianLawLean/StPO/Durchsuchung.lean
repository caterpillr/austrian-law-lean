import AustrianLawLean.StGG.Hausrecht
import AustrianLawLean.EMRK.Eingriff

/-!
# Durchsuchung von Orten und Gegenständen (§§ 117 Z 2, 119 Abs 1, 120, 121, 122 StPO)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Strafprozeßordnung 1975 (BGBl. Nr. 631/1975).

Zitate (wörtlich):

* **§ 117 Z 2 StPO** (`NOR40202492`): die „Durchsuchung von Orten und Gegenständen“ ist „das Durchsuchen a. eines nicht allgemein zugänglichen Grundstückes, Raumes, Fahrzeuges oder Behältnisses, b. einer Wohnung oder eines anderen Ortes, der durch das Hausrecht geschützt ist, und darin befindlicher Gegenstände“.
* **§ 119 Abs 1 StPO** (`NOR40050578`): „Durchsuchung von Orten und Gegenständen (§ 117 Z 2) ist zulässig, wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass sich dort eine Person verbirgt, die einer Straftat verdächtig ist, oder Gegenstände oder Spuren befinden, die sicherzustellen oder auszuwerten sind.“
* **§ 120 StPO** (`NOR40092930`): „(1) Durchsuchungen von Orten und Gegenständen nach § 117 Z 2 lit. b und von Personen nach § 117 Z 3 lit. b sind von der Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung anzuordnen; bei Gefahr im Verzug ist die Kriminalpolizei allerdings berechtigt, diese Durchsuchungen vorläufig ohne Anordnung und Bewilligung vorzunehmen. […] (2) Durchsuchungen nach § 117 Z 2 lit. a und nach § 117 Z 3 lit. a kann die Kriminalpolizei von sich aus durchführen.“
* **§ 121 Abs 1 StPO** (`NOR40050580`): „Vor jeder Durchsuchung ist der Betroffene unter Angabe der hiefür maßgebenden Gründe aufzufordern, die Durchsuchung zuzulassen oder das Gesuchte freiwillig herauszugeben. Von dieser Aufforderung darf nur bei Gefahr im Verzug sowie im Fall des § 119 Abs. 2 Z 1 abgesehen werden.“
* **§ 122 StPO** (`NOR40092931`): „(1) Über jede Durchsuchung nach § 120 Abs. 1 erster Satz letzter Halbsatz hat die Kriminalpolizei sobald wie möglich der Staatsanwaltschaft zu berichten (§ 100 Abs. 2 Z 2), welche im Nachhinein eine Entscheidung des Gerichts über die Zulässigkeit der Durchsuchung (§ 99 Abs. 3) zu beantragen hat. Wird die Bewilligung nicht erteilt, so haben Staatsanwaltschaft und Kriminalpolizei mit den ihnen zu Gebote stehenden rechtlichen Mitteln den der gerichtlichen Entscheidung entsprechenden Rechtszustand herzustellen. […] (3) In jedem Fall ist dem Betroffenen sogleich oder längstens binnen 24 Stunden eine Bestätigung über die Durchsuchung und deren Ergebnis sowie gegebenenfalls die Anordnung der Staatsanwaltschaft samt gerichtlicher Entscheidung auszufolgen oder zuzustellen.“

## Rechtsprechung

Gelesen am 11. 12. 2026 im RIS (Rechtssätze):

* **OGH RS0131252** (13Os67/16a ua; StPO §§ 117 Z 2, 119, 120): „Die Prüfung der Rechtmäßigkeit der Bewilligung einer Durchsuchung durch das Beschwerdegericht hat sich auf den Zeitpunkt der Entscheidung durch das Erstgericht zu beziehen („ex‑ante“ Perspektive). Nachträglich eingetretene oder bekannt gewordene Umstände, die aus späterer Sicht zur Annahme führen, es fehle an einer Durchsuchungsvoraussetzung, machen die seinerzeitige Entscheidung nicht rechtswidrig.“
* **OGH RS0125171** (14Os46/09k ua; StPO §§ 107 Abs 4, 120 Abs 1, 122 Abs 1): Die Rechtswirkung einer im Durchsuchungszeitpunkt gültigen, erst nachfolgend vom Rechtsmittelgericht verweigerten Bewilligung bestimme sich bei zugleich erledigtem Einspruch wegen Rechtsverletzung nach § 107 Abs 4 StPO, sonst in Analogie dazu. Allgemein (zweiter Satz des Rechtssatzes, für über Einspruch oder Beschwerde für unzulässig erklärte Ermittlungsmaßnahmen) bedeute die Herstellung des rechtmäßigen Zustands, wo eine gesetzliche Vernichtungsanordnung fehle, „bloß, dass solcherart erlangte Beweismittel ohne Einverständnis des Beschuldigten zu dessen Nachteil […] weder für die Entscheidung über die Beendigung des Ermittlungsverfahrens […] noch zur Begründung eines Festnahme oder Untersuchungshaft dieses Beschuldigten zugrunde liegenden Tatverdachts verwendet werden dürfen“.
* **VfGH G72/2019 ua** (siehe `StGG.Hausrecht`): Die Vorschriften der StPO, nach denen Hausdurchsuchungen zur Strafgerichtspflege gemäß § 5 HausrechtsG vorzunehmen sind, kennen die Aufforderung, das Anwesenheitsrecht und die Bestätigung binnen 24 Stunden (§§ 121, 122 Abs 3 StPO, Begründung Rn 2.7.10).

## Modell

* **Geschlossene Liste der Stellen und Wege (`Weg`):** Die Anordnung durch die Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung (`angeordnet`), die vorläufige Durchsuchung der Kriminalpolizei bei Gefahr im Verzug (`gefahrImVerzug`) und die Durchsuchung der Kriminalpolizei „von sich aus“ bei nicht allgemein zugänglichen Orten (`vonSichAus`, § 120 Abs 2).
* **Prüfung (`pruefe`):** Für Orte nach § 117 Z 2 lit b gilt: Anordnung und Bewilligung, sonst Gefahr im Verzug (Wertung); für lit a die Befugnis der Kriminalpolizei. Zusätzlich verlangt § 119 Abs 1 für beide „bestimmte Tatsachen“ (Wertung `tatsachen`). Ein feststehender Mangel (`Mangel`) schlägt das Offen der anderen Wertung.
* **Frist (`pruefeBestaetigung`):** § 122 Abs 3: Bestätigung „sogleich oder längstens binnen 24 Stunden“ (24 Stunden, Grenze eingeschlossen, als `Hausrecht.zustellfrist`; Lesart: der Beginn ist der Beginn der Durchsuchung). Anders als nach § 2 HausrechtsG ist die Bestätigung **von Amts wegen** auszufolgen („In jedem Fall“, nicht nur „auf sein Verlangen“).
* **Aufforderung (`aufforderungGenuegt`):** § 121 Abs 1: ohne Aufforderung ist die Durchsuchung nur bei Gefahr im Verzug zulässig (die Ausnahme des § 119 Abs 2 Z 1 betrifft Personen und ist nicht modelliert).
* **Anschluss an das Hausrecht (`hausrechtLage`, `art8Sachverhalt`):** Die StPO-Lage wird in die Lage des Hausrechtsgesetzes übersetzt und mit ihm zur gesetzlichen Grundlage der Eingriffsschablone `EMRK.Eingriff.pruefe` mit `art8` verbunden (Kleene-„und“ der beiden Seiten).
  **Lesarten des Modells:** (1) Die Anordnung der Staatsanwaltschaft auf Grund gerichtlicher Bewilligung gilt als „richterlicher Befehl“ des § 1 HausrechtsG, die Kriminalpolizei als „Beamten der Sicherheitsbehörden“ des § 2 Satz 1; (2) der Befehl ist begründet, wenn der Aufrufer es sagt (`begruendet`).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* `tatsachen` („auf Grund bestimmter Tatsachen anzunehmen“) und `gefahrImVerzug` sind `Wertung` mit der Voreinstellung `offen`; die Ergebnisse sind `zulaessig`, `unzulaessig` (mit Mangel) und `offen`. **Offen ist nie zulässig** (`offen_nicht_zulaessig`); `unzulaessig` steht fest, auch wenn die andere Wertung offen ist (`mangel_schlaegt_offen`).
* `Ergebnis.alsWertung` übersetzt in `ja`/`nein`/`offen` für den Anschluss an die Eingriffsschablone.

## Befunde

* **Die StPO verlangt keine schriftliche Ermächtigung, das Hausrechtsgesetz schon (`ohne_ermaechtigung_keine_grundlage`):** § 2 Satz 2 HausrechtsG (`NOR12000046`: „mit einer schriftlichen Ermächtigung zu versehen“) hat in § 120 StPO keine Entsprechung. Nimmt man die Ermächtigung (Lesart in `StGG.Hausrecht`) als Voraussetzung, kann eine nach der StPO zulässige vorläufige Durchsuchung ohne Ermächtigung nach dem Hausrechtsgesetz unzulässig sein: Die Schablone gibt dann `verletzt` wegen fehlender gesetzlicher Grundlage (`hausrecht_fehlt_verletzt`).
* **Die Bestätigung nach § 122 Abs 3 StPO ist von Amts wegen auszufolgen, nach § 2 HausrechtsG nur auf Verlangen.** Beide Fristen sind 24 Stunden; der Gegenstand ist verschieden.
* **Ohne Anordnung und ohne Gefahr im Verzug ist eine Durchsuchung der Wohnung unzulässig, auch wenn die bestimmten Tatsachen offen sind (`mangel_schlaegt_offen`).**

## Nicht modelliert

* Personendurchsuchung (§ 117 Z 3, § 119 Abs 2); die Anwesenheitsrechte und die Beiziehung von Personen (§ 121 Abs 2 und 3); die Sondervorschriften für Berufsgeheimnisträger (§ 157); die Sicherstellung gefundener Gegenstände (§ 122 Abs 2; Beschlagnahme siehe `StPO.Sicherstellung`).
* Die Fristrechnung nach § 84 Abs 1 StPO (Z 4: Stundenfristen von Moment zu Moment; Z 5: ein Fristende an einem Samstag, Sonntag oder Feiertag verschiebt sich auf den nächsten Werktag): Ob Z 5 auch für die 24 Stunden des § 122 Abs 3 gilt, ist nicht entschieden; das Modell rechnet Moment zu Moment ohne Z 5, die Beispiele liegen auf Werktagen.
* Der Rechtsschutz (Einspruch wegen Rechtsverletzung, Beschwerde) und die Rechtsfolgen einer nachträglich verweigerten Bewilligung im Einzelnen (RS0125171 nur genannt).
* Die Frage, ob die gerichtliche Bewilligung (mit Anordnung der Staatsanwaltschaft) im Sinn des § 1 HausrechtsG ein „richterlicher Befehl“ ist, ist nicht entschieden (Lesart des Modells, siehe oben).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StPO.Durchsuchung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.PersFrBVG.Festnahme (Zeitpunkt)
open AustrianLawLean.StGG
open AustrianLawLean.EMRK.Eingriff (Sachverhalt Ziel art8 ohne_grundlage_verletzt)

/-- Die Art des durchsuchten Ortes nach § 117 Z 2. -/
inductive Ort where
  /-- Lit a: nicht allgemein zugängliches Grundstück, Raum, Fahrzeug oder Behältnis. -/
  | nichtAllgemeinZugaenglich
  /-- Lit b: Wohnung oder anderer Ort, der durch das Hausrecht geschützt ist. -/
  | hausrechtGeschuetzt
  deriving DecidableEq, Repr

/-- Der Weg, auf dem die Durchsuchung zulässig wäre. -/
inductive Weg where
  /-- Die Staatsanwaltschaft hat auf Grund einer gerichtlichen Bewilligung angeordnet (§ 120 Abs 1 erster Halbsatz). -/
  | angeordnet
  /-- Die Kriminalpolizei durchsucht bei Gefahr im Verzug vorläufig ohne Anordnung und Bewilligung (§ 120 Abs 1). -/
  | gefahrImVerzug
  /-- Die Kriminalpolizei durchsucht von sich aus (§ 120 Abs 2, nur lit a). -/
  | vonSichAus
  deriving DecidableEq, Repr

/-- Woran die Durchsuchung scheitert. -/
inductive Mangel where
  /-- Kein „bestimmte Tatsachen“ im Sinn des § 119 Abs 1. -/
  | keineBestimmtenTatsachen
  /-- Keine Anordnung mit Bewilligung und keine Gefahr im Verzug (§ 120 Abs 1). -/
  | keineAnordnungKeineGefahr
  deriving DecidableEq, Repr

/-- Die Lage einer Durchsuchung nach § 117 Z 2. -/
structure Lage where
  /-- Die Art des Ortes. -/
  ort : Ort
  /-- Die Staatsanwaltschaft hat die Durchsuchung angeordnet (Tatsache). -/
  angeordnet : Bool := false
  /-- Das Gericht hat die Durchsuchung bewilligt (Tatsache). -/
  bewilligt : Bool := false
  /-- § 119 Abs 1: „auf Grund bestimmter Tatsachen anzunehmen“. -/
  tatsachen : Wertung := .offen
  /-- § 120 Abs 1: Gefahr im Verzug. -/
  gefahrImVerzug : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung: zulässig auf einem Weg, unzulässig mit Mangel, oder offen. -/
inductive Ergebnis where
  | zulaessig (weg : Weg)
  | unzulaessig (grund : Mangel)
  /-- Nicht entschieden: weder zulässig noch unzulässig. -/
  | offen
  deriving DecidableEq, Repr

/-- Die formale Seite des § 120: der Weg und die Wertung, ob er trägt. Lit a: die Kriminalpolizei von sich aus (immer). Lit b: Anordnung und Bewilligung, sonst Gefahr im Verzug. -/
def formal (l : Lage) : Weg × Wertung :=
  match l.ort with
  | .nichtAllgemeinZugaenglich => (.vonSichAus, .ja)
  | .hausrechtGeschuetzt =>
    if l.angeordnet = true ∧ l.bewilligt = true then (.angeordnet, .ja) else (.gefahrImVerzug, l.gefahrImVerzug)

/-- Die Prüfung nach § 119 Abs 1 und § 120: Ein feststehender Mangel ergibt `unzulaessig` (zuerst die Form, dann die Tatsachen), sonst `zulaessig`, wenn beide Seiten `ja` sind, sonst `offen`. -/
def pruefe (l : Lage) : Ergebnis :=
  match (formal l).2, l.tatsachen with
  | .nein, _ => .unzulaessig .keineAnordnungKeineGefahr
  | _, .nein => .unzulaessig .keineBestimmtenTatsachen
  | .ja, .ja => .zulaessig (formal l).1
  | _, _ => .offen

/-- Übersetzung in eine Wertung: zulässig `ja`, unzulässig `nein`, offen `offen`. -/
def Ergebnis.alsWertung : Ergebnis → Wertung
  | .zulaessig _ => .ja
  | .unzulaessig _ => .nein
  | .offen => .offen

/-- § 121 Abs 1: Der Betroffene wurde aufgefordert, die Durchsuchung zuzulassen (`aufgefordert`), oder die Aufforderung durfte bei Gefahr im Verzug unterbleiben: `ja` bei Aufforderung, sonst die Wertung der Gefahr im Verzug. -/
def aufforderungGenuegt (aufgefordert : Bool) (gefahrImVerzug : Wertung) : Wertung :=
  if aufgefordert then .ja else gefahrImVerzug

/-- § 122 Abs 3: Die Bestätigung ist „in jedem Fall“ (von Amts wegen) binnen 24 Stunden auszufolgen oder zuzustellen. -/
def pruefeBestaetigung (beginn : Zeitpunkt) (zugestellt : Option Zeitpunkt) (stichtag : Zeitpunkt) : Hausrecht.ZustellErgebnis :=
  Hausrecht.pruefeZustellung true beginn zugestellt stichtag

/-! ## Sätze -/

/-- **Satz (Offen ist nie zulässig):** Bei `offen` steht die Zulässigkeit nicht fest, und `offen` und `unzulaessig` sind verschieden. Das ist eine Setzung des Modells (folgt aus der Definition), kein Befund aus dem Gesetz. -/
theorem offen_nicht_zulaessig (l : Lage) (h : pruefe l = .offen) :
    (∀ w, pruefe l ≠ .zulaessig w) ∧ (∀ m, pruefe l ≠ .unzulaessig m) := by
  rw [h]; exact ⟨fun w => by simp, fun m => by simp⟩

/-- **Satz (Zulässig genau bei beiden `ja`):** Die Durchsuchung ist zulässig genau dann, wenn die formale Seite und die Tatsachen `ja` sind. -/
theorem zulaessig_iff (l : Lage) (w : Weg) :
    pruefe l = .zulaessig w ↔ (formal l).2 = .ja ∧ l.tatsachen = .ja ∧ (formal l).1 = w := by
  unfold pruefe
  generalize formal l = p
  obtain ⟨w', f⟩ := p
  cases f <;> cases l.tatsachen <;> simp

/-- **Satz (Mangel schlägt Offen):** Fehlen Anordnung und Gefahr im Verzug feststehend (Wohnung, nicht angeordnet), ist die Durchsuchung unzulässig, auch wenn die bestimmten Tatsachen offen sind. -/
theorem mangel_schlaegt_offen (l : Lage) (ho : l.ort = .hausrechtGeschuetzt) (ha : ¬ (l.angeordnet = true ∧ l.bewilligt = true))
    (hg : l.gefahrImVerzug = .nein) : pruefe l = .unzulaessig .keineAnordnungKeineGefahr := by
  simp [pruefe, formal, ho, ha, hg]

/-- **Satz (Wohnung ohne Anordnung nur bei Gefahr im Verzug):** Ohne Anordnung mit Bewilligung ist die Durchsuchung einer Wohnung nur zulässig, wenn Gefahr im Verzug `ja` ist, und dann auf dem Weg `gefahrImVerzug`. -/
theorem wohnung_ohne_anordnung (l : Lage) (ho : l.ort = .hausrechtGeschuetzt) (ha : ¬ (l.angeordnet = true ∧ l.bewilligt = true))
    (w : Weg) (h : pruefe l = .zulaessig w) : l.gefahrImVerzug = .ja ∧ w = .gefahrImVerzug := by
  rw [zulaessig_iff] at h
  simp [formal, ho, ha] at h
  exact ⟨h.1, h.2.2.symm⟩

/-- **Satz (nicht allgemein zugängliche Orte):** Bei lit a (nicht allgemein zugänglicher Raum) braucht die Kriminalpolizei weder Anordnung noch Bewilligung; es kommt allein auf die bestimmten Tatsachen an. -/
theorem lit_a_nur_tatsachen (l : Lage) (ho : l.ort = .nichtAllgemeinZugaenglich) :
    pruefe l = (match l.tatsachen with | .ja => .zulaessig .vonSichAus | .nein => .unzulaessig .keineBestimmtenTatsachen | .offen => .offen) := by
  cases h : l.tatsachen <;> simp [pruefe, formal, ho, h]

/-- **Satz (kein Befehl ohne Bewilligung):** Die Anordnung allein genügt nicht: Fehlt die Bewilligung (`bewilligt = false`) und ist Gefahr im Verzug `nein`, ist die Durchsuchung der Wohnung unzulässig. -/
theorem anordnung_ohne_bewilligung (l : Lage) (ho : l.ort = .hausrechtGeschuetzt) (_ha : l.angeordnet = true)
    (hb : l.bewilligt = false) (hg : l.gefahrImVerzug = .nein) : pruefe l = .unzulaessig .keineAnordnungKeineGefahr := by
  exact mangel_schlaegt_offen l ho (by simp [hb]) hg

/-! ## Anschluss an das Hausrechtsgesetz und an Art 8 EMRK -/

/-- Übersetzung der Lage in die Lage des Hausrechtsgesetzes (Lesarten siehe Modulkopf): Anordnung und Bewilligung gelten als richterlicher Befehl (`begruendet` sagt der Aufrufer), sonst handelt die Kriminalpolizei als Beamte der Sicherheitsbehörden bei Gefahr im Verzug (`ermaechtigt` sagt der Aufrufer). -/
def hausrechtLage (l : Lage) (raum : Hausrecht.Raumart) (begruendet ermaechtigt : Wertung) : Hausrecht.Lage :=
  { raum := raum, zweck := .strafgerichtspflege, durchsuchung := .ja,
    anordnung := if l.angeordnet = true ∧ l.bewilligt = true then .richter else .sicherheitsbehoerde,
    begruendet := begruendet, gefahrAmVerzug := l.gefahrImVerzug, ermaechtigt := ermaechtigt }

/-- Der Sachverhalt der Eingriffsprüfung nach Art 8 EMRK (Wohnung): Die gesetzliche Grundlage ist das Kleene-„und“ der Seite des Hausrechtsgesetzes und der Seite der StPO; Eingriff ist die Durchsuchung (`ja`: Annahme des Modells, dass die Durchsuchung einer Wohnung ein Eingriff in Art 8 EMRK ist; seit AP 204 ist der Eingriff eine Wertung); Ziel ist die Verhinderung von strafbaren Handlungen (Annahme des Modells: das Ziel des Strafverfahrens; ob es tatsächlich verfolgt wird und ob der Eingriff verhältnismäßig ist, bestimmt der Aufrufer). -/
def art8Sachverhalt (l : Lage) (h : Hausrecht.Ergebnis) (schutzbereich zielVerfolgt verhaeltnismaessig : Wertung) :
    Sachverhalt Ziel :=
  { schutzbereich := schutzbereich, eingriff := .ja,
    gesetzlicheGrundlage := Wertung.und (Hausrecht.hausrechtsgesetzGewahrt h) (pruefe l).alsWertung,
    ziel := some .verbrechensverhuetung, zielVerfolgt := zielVerfolgt, verhaeltnismaessig := verhaeltnismaessig }

/-- **Satz (StPO unzulässig, Eingriff verletzt):** Ist die Durchsuchung nach der StPO unzulässig (`unzulaessig`), ist der Eingriff in die Wohnung (Schutzbereich `ja`) nach Art 8 EMRK verletzt, wegen fehlender gesetzlicher Grundlage, gleich wie die übrigen Wertungen ausfallen. -/
theorem stpo_unzulaessig_verletzt (l : Lage) (h : Hausrecht.Ergebnis) (m : Mangel) (hm : pruefe l = .unzulaessig m)
    (zv vm : Wertung) :
    EMRK.Eingriff.pruefe art8 (art8Sachverhalt l h .ja zv vm) = .verletzt .keineGesetzlicheGrundlage := by
  apply ohne_grundlage_verletzt <;> simp [art8Sachverhalt, hm, Ergebnis.alsWertung]
  cases Hausrecht.hausrechtsgesetzGewahrt h <;> rfl

/-- **Satz (Hausrecht unzulässig, Eingriff verletzt):** Ist die Durchsuchung nach dem Hausrechtsgesetz unzulässig (`fehlt`), ist der Eingriff in die Wohnung nach Art 8 EMRK verletzt, auch wenn die StPO sie zulässt. -/
theorem hausrecht_fehlt_verletzt (l : Lage) (zv vm : Wertung) :
    EMRK.Eingriff.pruefe art8 (art8Sachverhalt l .fehlt .ja zv vm) = .verletzt .keineGesetzlicheGrundlage := by
  apply ohne_grundlage_verletzt <;> simp [art8Sachverhalt, Hausrecht.hausrechtsgesetzGewahrt, Wertung.und]

/-- **Satz (Lesart: StPO-Anordnung ist ein Befehl):** Ist die Durchsuchung einer Wohnung nach der StPO auf dem Weg `angeordnet` zulässig und der Befehl begründet (`ja`), trägt ihn auch das Hausrechtsgesetz (`mitBefehl`). -/
theorem angeordnet_mit_befehl (l : Lage) (hw : pruefe l = .zulaessig .angeordnet) (e : Wertung) :
    Hausrecht.pruefe (hausrechtLage l .wohnung .ja e) = .mitBefehl := by
  rw [zulaessig_iff] at hw
  obtain ⟨h1, _, h3⟩ := hw
  have ho : ¬ (l.ort = .nichtAllgemeinZugaenglich) := by
    intro ho; simp [formal, ho] at h3
  have hort : l.ort = .hausrechtGeschuetzt := by cases h : l.ort <;> simp_all
  have ha : l.angeordnet = true ∧ l.bewilligt = true := by
    by_cases hc : l.angeordnet = true ∧ l.bewilligt = true
    · exact hc
    · simp [formal, hort, hc] at h3
  simp [Hausrecht.pruefe, Hausrecht.schutzbereich, Hausrecht.befehl, hausrechtLage, ha, Hausrecht.Raumart.geschuetzt, Wertung.und]

/-- **Satz (StPO strenger als die Ermächtigung):** Eine vorläufige Durchsuchung der Kriminalpolizei bei Gefahr im Verzug ohne Anordnung ist nach der StPO zulässig (Tatsachen `ja`); fehlt die schriftliche Ermächtigung nach § 2 Satz 2 HausrechtsG feststehend (`nein`), ist sie nach dem Hausrechtsgesetz `fehlt`. -/
theorem ohne_ermaechtigung_keine_grundlage (l : Lage) (ho : l.ort = .hausrechtGeschuetzt) (ha : ¬ (l.angeordnet = true ∧ l.bewilligt = true))
    (hg : l.gefahrImVerzug = .ja) (ht : l.tatsachen = .ja) (b : Wertung) :
    pruefe l = .zulaessig .gefahrImVerzug ∧ Hausrecht.pruefe (hausrechtLage l .wohnung b .nein) = .fehlt := by
  refine ⟨by simp [pruefe, formal, ho, ha, hg, ht], ?_⟩
  simp [Hausrecht.pruefe, Hausrecht.schutzbereich, Hausrecht.befehl, hausrechtLage, ha, hg, Hausrecht.wegGefahr,
    Hausrecht.wegEigeneMacht, Hausrecht.wegAufsicht, Hausrecht.Raumart.geschuetzt, Hausrecht.Anordnung.gefahrAnordnender, Wertung.und]

/-- **Satz (Grenze beidseitig, § 122 Abs 3):** 24 Stunden nach dem Beginn sind die Bestätigung noch rechtzeitig, eine Minute später nicht. -/
theorem bestaetigung_grenze_beidseitig (b : Nat) :
    Hausrecht.zustellfrist.haeltMin b (b + 1440) = true ∧ Hausrecht.zustellfrist.haeltMin b (b + 1441) = false :=
  Hausrecht.zustellfrist_beidseitig b

/-! ## Beispiele -/

/-- Beispiel: Wohnung mit Anordnung und Bewilligung und bestimmten Tatsachen: zulässig (angeordnet); ohne Tatsachen feststehend: unzulässig; Tatsachen offen: offen. -/
example :
    pruefe { ort := .hausrechtGeschuetzt, angeordnet := true, bewilligt := true, tatsachen := .ja } = .zulaessig .angeordnet ∧
    pruefe { ort := .hausrechtGeschuetzt, angeordnet := true, bewilligt := true, tatsachen := .nein } = .unzulaessig .keineBestimmtenTatsachen ∧
    pruefe { ort := .hausrechtGeschuetzt, angeordnet := true, bewilligt := true } = .offen := by decide

/-- Beispiel: Wohnung ohne Anordnung: bei Gefahr im Verzug zulässig (vorläufig), ohne feststehend nicht, bei offener Gefahr offen; die Anordnung ohne Bewilligung genügt nicht. -/
example :
    pruefe { ort := .hausrechtGeschuetzt, tatsachen := .ja, gefahrImVerzug := .ja } = .zulaessig .gefahrImVerzug ∧
    pruefe { ort := .hausrechtGeschuetzt, tatsachen := .ja, gefahrImVerzug := .nein } = .unzulaessig .keineAnordnungKeineGefahr ∧
    pruefe { ort := .hausrechtGeschuetzt, tatsachen := .ja } = .offen ∧
    pruefe { ort := .hausrechtGeschuetzt, angeordnet := true, tatsachen := .ja, gefahrImVerzug := .nein } = .unzulaessig .keineAnordnungKeineGefahr := by decide

/-- Beispiel: Nicht allgemein zugänglicher Raum: die Kriminalpolizei durchsucht von sich aus. -/
example :
    pruefe { ort := .nichtAllgemeinZugaenglich, tatsachen := .ja } = .zulaessig .vonSichAus ∧
    pruefe { ort := .nichtAllgemeinZugaenglich, tatsachen := .nein } = .unzulaessig .keineBestimmtenTatsachen := by decide

/-- Beispiel: Aufforderung nach § 121 Abs 1: aufgefordert genügt; ohne Aufforderung nur bei Gefahr im Verzug (`ja`), bei `nein` nicht, bei `offen` offen. -/
example :
    aufforderungGenuegt true .nein = .ja ∧ aufforderungGenuegt false .ja = .ja ∧
    aufforderungGenuegt false .nein = .nein ∧ aufforderungGenuegt false .offen = .offen := by decide

/-- Beispiel (Grenzen beidseitig): Durchsuchung am Montag, 14. Dezember 2026 um 10:00 Uhr; Bestätigung am 15. Dezember um 10:00 Uhr (24:00) rechtzeitig, um 10:01 Uhr (24:01) versäumt. -/
example :
    let b := Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0
    pruefeBestaetigung b (some (Zeitpunkt.um ⟨2026, 12, 15⟩ 10 0)) b = .rechtzeitig ∧
    pruefeBestaetigung b (some (Zeitpunkt.um ⟨2026, 12, 15⟩ 10 1)) b = .versaeumt := by decide

end AustrianLawLean.StPO.Durchsuchung
