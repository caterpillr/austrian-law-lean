import AustrianLawLean.StGB.Ehre

/-!
# Verhetzung (§ 283 StGB)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Strafgesetzbuch (BGBl. Nr. 60/1974, Gesetzesnummer 10002296): § 283 (`NOR40229320`).
Keine kundgemachte künftige Fassung.

Zitate:
* **§ 283 Abs 1:** „Wer öffentlich auf eine Weise, dass es vielen Menschen zugänglich wird, 1. zu Gewalt gegen eine Kirche oder Religionsgesellschaft oder eine andere nach den vorhandenen oder fehlenden Kriterien der Rasse, der Hautfarbe, der Sprache, der Religion oder Weltanschauung, der Staatsangehörigkeit, der Abstammung oder nationalen oder ethnischen Herkunft, des Geschlechts, einer Behinderung, des Alters oder der sexuellen Ausrichtung definierte Gruppe von Personen oder gegen ein Mitglied einer solchen Gruppe ausdrücklich wegen der Zugehörigkeit zu dieser Gruppe auffordert oder zu Hass gegen sie aufstachelt, 2. eine der in Z 1 bezeichneten Gruppen oder eine Person wegen der Zugehörigkeit zu einer solchen Gruppe in der Absicht, die Menschenwürde der Mitglieder der Gruppe oder der Person zu verletzen, in einer Weise beschimpft, die geeignet ist, die Gruppe oder Person in der öffentlichen Meinung verächtlich zu machen oder herabzusetzen, oder 3. Verbrechen im Sinne der §§ 321 bis 321f sowie § 321k, die von einem inländischen oder einem internationalen Gericht rechtskräftig festgestellt wurden, billigt, leugnet, gröblich verharmlost oder rechtfertigt, wobei die Handlung gegen eine der in Z 1 bezeichneten Gruppen oder gegen ein Mitglied einer solchen Gruppe ausdrücklich wegen der Zugehörigkeit zu dieser Gruppe gerichtet ist und in einer Weise begangen wird, die geeignet ist, zu Gewalt oder Hass gegen solch eine Gruppe oder gegen ein Mitglied einer solchen Gruppe aufzustacheln, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 283 Abs 2:** „Wer die Tat nach Abs. 1 in einem Druckwerk, im Rundfunk oder sonst auf eine Weise begeht, wodurch die in Abs. 1 bezeichneten Handlungen einer breiten Öffentlichkeit zugänglich werden, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 283 Abs 3:** „Wer durch eine Tat nach Abs. 1 oder 2 bewirkt, dass andere Personen gegen eine in Abs. 1 Z 1 bezeichnete Gruppe oder gegen ein Mitglied einer solchen Gruppe wegen dessen Zugehörigkeit zu dieser Gruppe Gewalt ausüben, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 283 Abs 4:** „Wer, wenn er nicht als an einer Handlung nach den Abs. 1 bis 3 Beteiligter (§ 12) mit strengerer Strafe bedroht ist, schriftliches Material, Bilder oder andere Darstellungen von Ideen oder Theorien, die Hass oder Gewalt gegen eine in Abs. 1 Z 1 bezeichnete Gruppe oder gegen ein Mitglied einer solchen Gruppe wegen dessen Zugehörigkeit zu dieser Gruppe befürworten, fördern oder dazu aufstacheln, in einem Druckwerk, im Rundfunk oder sonst auf eine Weise, wodurch diese einer breiten Öffentlichkeit zugänglich werden, in gutheißender oder rechtfertigender Weise verbreitet oder anderweitig öffentlich verfügbar macht, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“

## Rechtsprechung

Gelesen am 11. 12. 2026 im RIS (Rechtssätze; die Entscheidungen selbst nicht):

* **OGH RS0131087** (14 Os 88/16x und weitere, 2. 4. 2025): § 283 Abs 1 Z 1 und 2 enthält „drei Tatbestandsvarianten, nämlich Auffordern zu Gewalt sowie (dem „Hetzen“ nach § 283 Abs 2 StGB aF entsprechenden) Aufstacheln zu Hass (Z 1) und das Beschimpfen einer der in Z 1 bezeichneten Gruppen in einer Weise, die geeignet ist, diese Gruppe in der öffentlichen Meinung verächtlich zu machen (Z 2).“ Das Öffentlichkeitserfordernis sei herabgesetzt: Es genüge, wenn die Tat „öffentlich [Richtwert von etwa zehn Personen] auf eine Weise begangen wird, dass sie vielen Menschen [Richtwert von 30 Personen] zugänglich wird“.
* **OGH RS0132087:** „Aufstacheln ist mehr als Auffordern und entspricht dem Begriff des Hetzens (§ 283 Abs 2 StGB idF BGBl I 2011/103). Hetze ist eine in einem Appell an Gefühle und Leidenschaften bestehende tendenziöse Aufreizung zu Hass und Verachtung. Hass ist eine menschliche Emotion scharfer und anhaltender Antipathie. Bloß abfällige Herabsetzungen, aber auch beleidigende und verletzende Äußerungen, die nicht auf die Erweckung von Hassgefühlen gegen andere abzielen, genügen nicht.“
* **OGH RS0131994:** „Die Menschenwürde wird verletzt, wenn durch die Tathandlung den Angehörigen der angegriffenen Gruppe unmittelbar oder mittelbar das Recht auf Menschsein schlechthin abgesprochen wird, indem etwa das Lebensrecht als gleichwertige Bürger bestritten wird oder sie als minderwertige oder wertlose Teile der Gesamtbevölkerung dargestellt oder wenn sie sonst einer unmenschlichen oder erniedrigenden Behandlung unterworfen werden.“ „Verächtlich macht derjenige, der den anderen als der Achtung seiner Mitmenschen unwert oder unwürdig hinstellt, ihn also deren Verachtung aussetzt.“
* **OGH RS0118413** (§ 115 und § 117 Abs 3 StGB): Eine Beschimpfung nach § 115 StGB, bei der der Betroffene wegen der Zugehörigkeit zu einer Gruppe nach § 283 Abs 1 „als ethnisch, kulturell oder moralisch schlechthin minderwertig abqualifiziert wird“, fällt unter § 117 Abs 3 StGB (siehe `StGB.Ehre.verfolgung`).
* Weitere Rechtssätze zu § 283 (RS0131433 geschützte Gruppen, RS0131770 Dauerdelikt, RS0079817 und RS0133817 Verfahrensfragen) sind im RIS vorhanden, hier nicht ausgewertet. Rechtsprechung des EGMR zu Hassrede ist nicht gelesen.

## Modell

`Verhetzung.beurteile` prüft die drei Ziffern des Abs 1 (`Variante.z1` bis `Variante.z3`; RS0131087 zählt innerhalb der Z 1 und 2 drei Tatbestandsvarianten: Auffordern, Aufstacheln, Beschimpfen, und betrifft Z 3 nicht) mit den Merkmalen: Öffentlichkeit und Zugänglichkeit für viele Menschen, Gruppenbezug (geschützter Katalog, `Merkmal.imKatalog`, und „ausdrücklich wegen der Zugehörigkeit“),
die Handlung der Variante, bei Z 2 die Absicht, die Menschenwürde zu verletzen, und die Eignung (Z 2: verächtlich machen; Z 3: zu Gewalt oder Hass aufstacheln), bei Z 3 die rechtskräftige Feststellung. Die Qualifikationen sind Abs 2 (breite Öffentlichkeit) und Abs 3 (Gewalt bewirkt).
Die Strafrahmen sind Daten mit beidseitigen Grenzen (`Strafrahmen`, Abs 3 mit Untergrenze sechs Monate); Abs 4 ist nur als Rahmen vorhanden.
**Lesart:** Das Merkmal „ausdrücklich wegen der Zugehörigkeit“ gilt im Modell für alle drei Ziffern; im Wortlaut steht es bei Z 1 und Z 3, bei Z 2 steht „wegen der Zugehörigkeit“ ohne „ausdrücklich“. Das Modell fordert es bei Z 2 mit, ohne dass ein Rechtssatz es sagt.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* Alle Tatbestandsmerkmale sind `Wertung` mit der Voreinstellung `offen`; `ja` und `nein` nennt der Aufrufer dort, wo der Leser das Ergebnis liest. Der Katalog der Gruppenmerkmale ist geschlossen (`Merkmal.imKatalog`): Ein Merkmal außerhalb ist `nein`, keine Wertung.
* **Richtwerte sind keine Grenzen:** RS0131087 nennt für „öffentlich“ etwa zehn und für „vielen Menschen zugänglich“ 30 Personen als Richtwert. `richtwertOeffentlich` und `richtwertViele` liefern ab dem Richtwert `ja`, darunter `offen`, nie `nein` (`unter_richtwert_nie_nein`); die Wertung bleibt dem Aufrufer. Dass der Richtwert („etwa zehn“, „30“) schon als `ja` gilt, ist eine **Entscheidung des Modells**; der Rechtssatz nennt Richtwerte, keine Schwelle, ab der das Merkmal feststeht.
* Ein feststehendes `nein` bei einem Merkmal schlägt jedes `offen` (`keinTatbestand_nur_bei_nein`); ein `offenes` Merkmal ergibt `offen`, nie „straflos“.

## Befunde

* **Bloße Beleidigung genügt nicht (`ohne_hassweckung_kein_tatbestand`):** Fehlt bei Z 1 die Handlung des Auffordern oder Aufstachelns (`nein`), ist § 283 Abs 1 nicht erfüllt, auch bei beleidigender Äußerung (RS0132087); in Betracht kommt dann etwa § 115 (`StGB.Ehre.Beleidigung`).
* **Z 2 verlangt eine Absicht (`ohne_absicht_kein_tatbestand_z2`):** Ohne die Absicht, die Menschenwürde zu verletzen, ist Z 2 nicht erfüllt.
* **Der Rahmen steigt mit Abs 2 und hat bei Abs 3 eine Untergrenze (`rahmen_grenzen`, `abs3_mindeststrafe`):** Abs 1 bis 24, Abs 2 bis 36, Abs 3 von 6 bis 60 Monaten; Abs 4 bis 12 Monate oder 720 Tagessätze.
* **Nur wer in Abs 1 bis 3 nicht strenger bedroht ist, wird nach Abs 4 bestraft:** Abs 4 ist nicht modelliert; der Rahmen steht als `rahmenAbs4`.

## Nicht modelliert

* Abs 4 als Tatbestand, die einzelnen Verbrechen der §§ 321 bis 321f und 321k (Z 3), die Dauerdeliktsstruktur (RS0131770), die Abgrenzung zu § 3g VerbotsG, § 282 StGB (Aufforderung zu mit Strafe bedrohten Handlungen und Gutheißung) und das Zusammentreffen mit §§ 115, 117.
* Die Prüfung der Meinungsfreiheit (Art 10 EMRK) und von Art 17 EMRK: siehe `StGG.Schranken` und `EMRK.Missbrauch`; dieses Modul sagt nur, ob der Tatbestand erfüllt ist.
* Strafzumessung, Tagessatzhöhe, Vorsatz im Einzelnen (nur die Absicht bei Z 2 als Merkmal).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGB.Verhetzung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Die Merkmale, nach denen eine Gruppe nach Abs 1 Z 1 „definiert“ sein kann (vorhandene oder fehlende Kriterien), dazu eine Kirche oder Religionsgesellschaft; `anderes` steht für jedes
    nicht genannte Merkmal (etwa Beruf oder politische Gesinnung). -/
inductive Merkmal where
  | rasse
  | hautfarbe
  | sprache
  | religionOderWeltanschauung
  | staatsangehoerigkeit
  | abstammungOderHerkunft
  | geschlecht
  | behinderung
  | alter
  | sexuelleAusrichtung
  /-- Eine Kirche oder Religionsgesellschaft (Z 1 nennt sie ausdrücklich). -/
  | kircheOderReligionsgesellschaft
  | anderes
  deriving DecidableEq, Repr

/-- Geschlossener Katalog: Steht das Merkmal im Wortlaut des Abs 1 Z 1? `anderes` nie. -/
def Merkmal.imKatalog : Merkmal → Bool
  | .anderes => false
  | _ => true

/-- **Satz (geschlossener Katalog):** Ein nicht genanntes Merkmal begründet keine geschützte Gruppe; jedes genannte steht im Katalog. -/
theorem katalog_geschlossen : Merkmal.anderes.imKatalog = false ∧ Merkmal.rasse.imKatalog = true ∧
    Merkmal.sexuelleAusrichtung.imKatalog = true ∧ Merkmal.kircheOderReligionsgesellschaft.imKatalog = true := by
  decide

/-- Die drei Ziffern des Abs 1: Z 1 Auffordern zu Gewalt oder Aufstacheln zu Hass; Z 2 Beschimpfen in Verletzungsabsicht; Z 3 Billigen, Leugnen, gröbliches Verharmlosen oder Rechtfertigen festgestellter Verbrechen (Wortlaut). RS0131087 nennt für Z 1 und 2 drei Tatbestandsvarianten (Auffordern, Aufstacheln, Beschimpfen); zu Z 3 wurde kein Rechtssatz gelesen. -/
inductive Variante where
  | z1
  | z2
  | z3
  deriving DecidableEq, Repr

/-- Ein Richtwert ist keine Grenze: ab dem Richtwert `ja`, darunter `offen`, nie `nein`. -/
def richtwert (schwelle personen : Nat) : Wertung := if schwelle ≤ personen then .ja else .offen

/-- „Öffentlich“: Richtwert von etwa zehn Personen (RS0131087). -/
def richtwertOeffentlich (personen : Nat) : Wertung := richtwert 10 personen

/-- „Vielen Menschen zugänglich“: Richtwert von 30 Personen (RS0131087). -/
def richtwertViele (personen : Nat) : Wertung := richtwert 30 personen

/-- **Satz (Richtwerte, beide Seiten):** Am Richtwert und darüber `ja`; knapp darunter `offen`, nie `nein`. -/
theorem unter_richtwert_nie_nein :
    richtwertOeffentlich 10 = .ja ∧ richtwertOeffentlich 9 = .offen ∧
    richtwertViele 30 = .ja ∧ richtwertViele 29 = .offen ∧ richtwertViele 0 = .offen := by
  decide

/-- **Satz (Richtwert allgemein):** Unter der Schwelle ist das Ergebnis nie `nein`. -/
theorem richtwert_nie_nein (schwelle personen : Nat) : richtwert schwelle personen ≠ .nein := by
  unfold richtwert
  split <;> simp

/-- Die Verhetzung nach Abs 1 bis 3. Jede Wertung ist ein Parameter mit der Voreinstellung `offen`. -/
structure Verhetzung where
  /-- Die Variante des Abs 1. -/
  variante : Variante
  /-- Das Merkmal, nach dem die Gruppe definiert ist (Zuordnung durch den Aufrufer). -/
  merkmal : Merkmal
  /-- Geschah die Tat öffentlich (Richtwert etwa zehn, `richtwertOeffentlich`)? -/
  oeffentlich : Wertung := .offen
  /-- Wurde sie auf eine Weise begangen, dass sie vielen Menschen zugänglich wird (Richtwert 30, `richtwertViele`)? -/
  vielenZugaenglich : Wertung := .offen
  /-- Richtet sich die Tat ausdrücklich wegen der Zugehörigkeit gegen die Gruppe oder ein Mitglied? -/
  ausdruecklichWegenZugehoerigkeit : Wertung := .offen
  /-- Die Handlung der Variante: Z 1 auffordern zu Gewalt oder aufstacheln zu Hass (mehr als bloße abfällige Herabsetzung, RS0132087); Z 2 beschimpfen; Z 3 billigen, leugnen, gröblich verharmlosen oder rechtfertigen. -/
  handlung : Wertung := .offen
  /-- Nur Z 2: Absicht, die Menschenwürde der Mitglieder oder der Person zu verletzen (RS0131994). Bei Z 1 und Z 3 ohne Bedeutung. -/
  absichtMenschenwuerde : Wertung := .offen
  /-- Z 2: geeignet, die Gruppe oder Person in der öffentlichen Meinung verächtlich zu machen oder herabzusetzen; Z 3: geeignet, zu Gewalt oder Hass aufzustacheln. Bei Z 1 ohne Bedeutung. -/
  eignung : Wertung := .offen
  /-- Nur Z 3: Die Verbrechen sind von einem inländischen oder internationalen Gericht rechtskräftig festgestellt. Bei Z 1 und Z 2 ohne Bedeutung. -/
  rechtskraeftigFestgestellt : Wertung := .offen
  /-- Abs 2: Wird die Handlung einer breiten Öffentlichkeit zugänglich (Druckwerk, Rundfunk oder sonst)? -/
  breiteOeffentlichkeit : Wertung := .offen
  /-- Abs 3: Bewirkt die Tat, dass andere Personen Gewalt gegen die Gruppe oder ein Mitglied ausüben? -/
  bewirktGewalt : Wertung := .offen

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Der Tatbestand des Abs 1 ist nicht erfüllt (feststehend). -/
  | keinTatbestand
  /-- Strafbar nach diesem Rahmen. -/
  | strafbar (rahmen : Strafrahmen)
  /-- Strafbar steht fest, der Absatz (und damit der Rahmen) ist offen. Nie wie „straflos“ zu lesen. -/
  | strafbarRahmenOffen
  /-- Nicht entschieden. Weder „strafbar“ noch „straflos“. -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 1: bis zu zwei Jahren. -/
def rahmenAbs1 : Strafrahmen := ⟨0, 24, none⟩

/-- Abs 2: bis zu drei Jahren. -/
def rahmenAbs2 : Strafrahmen := ⟨0, 36, none⟩

/-- Abs 3: sechs Monate bis fünf Jahre. -/
def rahmenAbs3 : Strafrahmen := ⟨6, 60, none⟩

/-- Abs 4 (Tatbestand nicht modelliert): bis zu einem Jahr oder bis zu 720 Tagessätzen. -/
def rahmenAbs4 : Strafrahmen := ⟨0, 12, some 720⟩

/-- **Satz (Grenzen beidseitig):** Obergrenze im Rahmen, eine Einheit mehr nicht; bei Abs 3 auch die Untergrenze (fünf Monate nicht, sechs ja). -/
theorem rahmen_grenzen :
    rahmenAbs1.zulaessig 24 = true ∧ rahmenAbs1.zulaessig 25 = false ∧
    rahmenAbs2.zulaessig 36 = true ∧ rahmenAbs2.zulaessig 37 = false ∧
    rahmenAbs3.zulaessig 60 = true ∧ rahmenAbs3.zulaessig 61 = false ∧
    rahmenAbs3.zulaessig 6 = true ∧ rahmenAbs3.zulaessig 5 = false ∧
    rahmenAbs4.zulaessig 12 = true ∧ rahmenAbs4.zulaessig 13 = false ∧
    rahmenAbs4.geldstrafeZulaessig 720 = true ∧ rahmenAbs4.geldstrafeZulaessig 721 = false := by
  decide

/-- **Satz (Abs 3 hat eine Mindeststrafe):** Anders als Abs 1 und 2 verlangt Abs 3 mindestens sechs Monate; keiner der anderen Rahmen kennt eine Untergrenze. Keine der Verhetzungsstrafen kennt eine Geldstrafe außer Abs 4. -/
theorem abs3_mindeststrafe :
    rahmenAbs3.vonMonaten = 6 ∧ rahmenAbs1.vonMonaten = 0 ∧ rahmenAbs2.vonMonaten = 0 ∧
    rahmenAbs1.geldstrafeBisTagessaetze = none ∧ rahmenAbs2.geldstrafeBisTagessaetze = none ∧
    rahmenAbs3.geldstrafeBisTagessaetze = none ∧ rahmenAbs4.geldstrafeBisTagessaetze = some 720 := by
  decide

namespace Verhetzung

/-- Der Gruppenbezug: Das Merkmal steht im Katalog und die Tat richtet sich ausdrücklich wegen der Zugehörigkeit gegen die Gruppe oder das Mitglied. -/
def gruppenbezug (s : Verhetzung) : Wertung :=
  und (ofBool s.merkmal.imKatalog) s.ausdruecklichWegenZugehoerigkeit

/-- Die Merkmale der jeweiligen Variante (ohne Öffentlichkeit und Gruppenbezug). -/
def variantenmerkmale (s : Verhetzung) : Wertung :=
  match s.variante with
  | .z1 => s.handlung
  | .z2 => und (und s.handlung s.absichtMenschenwuerde) s.eignung
  | .z3 => und (und s.handlung s.rechtskraeftigFestgestellt) s.eignung

/-- Der Tatbestand des Abs 1: öffentlich, für viele Menschen zugänglich, Gruppenbezug und die Merkmale der Variante. -/
def tatbestand (s : Verhetzung) : Wertung :=
  und (und s.oeffentlich s.vielenZugaenglich) (und (gruppenbezug s) (variantenmerkmale s))

/-- Der Rahmen, soweit er feststeht: Abs 3 bei bewirkter Gewalt, sonst Abs 2 bei breiter Öffentlichkeit, sonst Abs 1. `none`, wenn Abs 3 oder Abs 2 offen sind und den Rahmen beeinflussen. -/
def rahmen? (s : Verhetzung) : Option Strafrahmen :=
  match s.bewirktGewalt with
  | .ja => some rahmenAbs3
  | .offen => none
  | .nein =>
    match s.breiteOeffentlichkeit with
    | .ja => some rahmenAbs2
    | .nein => some rahmenAbs1
    | .offen => none

/-- § 283: kein Tatbestand bei `nein`; strafbar, wenn der Tatbestand `ja` ist (mit dem Rahmen, soweit er feststeht); sonst offen. -/
def beurteile (s : Verhetzung) : Ergebnis :=
  match tatbestand s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja =>
    match rahmen? s with
    | some r => .strafbar r
    | none => .strafbarRahmenOffen

/-- Ein vollständig bejahter Sachverhalt der Variante Z 1 (Beispiel): Aufstacheln zu Hass, im Katalog, breite Öffentlichkeit offen. -/
def beispielZ1 : Verhetzung :=
  { variante := .z1, merkmal := .religionOderWeltanschauung, oeffentlich := .ja, vielenZugaenglich := .ja,
    ausdruecklichWegenZugehoerigkeit := .ja, handlung := .ja, breiteOeffentlichkeit := .nein, bewirktGewalt := .nein }

/-- Alle Ausgänge am Beispiel. -/
example :
    beurteile beispielZ1 = .strafbar rahmenAbs1 ∧
    beurteile { beispielZ1 with breiteOeffentlichkeit := .ja } = .strafbar rahmenAbs2 ∧
    beurteile { beispielZ1 with bewirktGewalt := .ja } = .strafbar rahmenAbs3 ∧
    beurteile { beispielZ1 with breiteOeffentlichkeit := .offen } = .strafbarRahmenOffen ∧
    beurteile { beispielZ1 with handlung := .nein } = .keinTatbestand ∧
    beurteile { beispielZ1 with merkmal := .anderes } = .keinTatbestand ∧
    beurteile { beispielZ1 with oeffentlich := .offen } = .offen := by
  decide

/-- **Satz (kein Tatbestand nur bei `nein`):** `keinTatbestand` kommt genau dann heraus, wenn der Tatbestand `nein` ist; offene Merkmale ergeben nie `keinTatbestand`. -/
theorem keinTatbestand_nur_bei_nein (s : Verhetzung) : beurteile s = .keinTatbestand ↔ tatbestand s = .nein := by
  unfold beurteile
  cases h : tatbestand s <;> simp
  split <;> simp

/-- **Satz (nicht erfüllt, solange offen):** Ist der Tatbestand offen, ist das Ergebnis `offen`; nie ein Strafrahmen und nie `keinTatbestand`. -/
theorem offen_bleibt_offen (s : Verhetzung) (h : tatbestand s = .offen) : beurteile s = .offen := by
  simp [beurteile, h]

/-- **Satz (Katalog schlägt alles):** Ein Merkmal außerhalb des Katalogs ergibt feststehend `keinTatbestand`, gleich wie die übrigen Merkmale ausgehen (auch bei offenen Wertungen). -/
theorem anderes_merkmal_kein_tatbestand (s : Verhetzung) (h : s.merkmal = .anderes) : beurteile s = .keinTatbestand := by
  rw [keinTatbestand_nur_bei_nein]
  simp [tatbestand, gruppenbezug, h, Merkmal.imKatalog, ofBool, und]
  cases s.oeffentlich <;> cases s.vielenZugaenglich <;> simp

/-- **Satz (nur Hetzen, nicht bloß Beleidigen, RS0132087):** Fehlt bei Z 1 die Handlung (kein Auffordern, kein Aufstacheln: `nein`), ist der Tatbestand nicht erfüllt. -/
theorem ohne_hassweckung_kein_tatbestand (s : Verhetzung) (hv : s.variante = .z1) (h : s.handlung = .nein) :
    beurteile s = .keinTatbestand := by
  rw [keinTatbestand_nur_bei_nein]
  simp [tatbestand, variantenmerkmale, hv, h, und]
  cases gruppenbezug s <;> cases s.oeffentlich <;> cases s.vielenZugaenglich <;> simp

/-- **Satz (Z 2 verlangt die Absicht):** Fehlt die Absicht, die Menschenwürde zu verletzen (`nein`), ist Z 2 nicht erfüllt. -/
theorem ohne_absicht_kein_tatbestand_z2 (s : Verhetzung) (hv : s.variante = .z2) (h : s.absichtMenschenwuerde = .nein) :
    beurteile s = .keinTatbestand := by
  rw [keinTatbestand_nur_bei_nein]
  simp [tatbestand, variantenmerkmale, hv, h, und]
  cases gruppenbezug s <;> cases s.oeffentlich <;> cases s.vielenZugaenglich <;> cases s.handlung <;> simp

end Verhetzung

end AustrianLawLean.StGB.Verhetzung
