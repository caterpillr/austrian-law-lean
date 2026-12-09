import AustrianLawLean.AerzteG.Dokumentation
import AustrianLawLean.AerzteG.Verschwiegenheit

/-!
# Gesundheits- und Krankenpflege: Dokumentation, Verschwiegenheit, Anzeige, Fortbildung, Ausbildung (§§ 5, 6, 7, 63, 92 GuKG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Gesundheits- und Krankenpflegegesetz (GuKG,
Gesetzesnummer 10011026): § 5 (`NOR40264584`), § 6 (`NOR40217991`), § 7 (`NOR40217992`), § 63 (`NOR40264600`), § 92
(`NOR40185050`). Eine kundgemachte
künftige Fassung gibt es nicht (Abfrage aller fünf Paragraphen mit Fassungsdatum 1. Jänner 2027 und 1. Jänner 2030 liefert dieselben Dokumentnummern).

Zitate:
* **§ 5 Abs 1 bis 4 GuKG:** „Angehörige der Gesundheits- und Krankenpflegeberufe haben bei Ausübung ihres Berufes die von
  ihnen gesetzten gesundheits- und krankenpflegerischen Maßnahmen zu dokumentieren.“ Abs 2: „Die Dokumentation hat
  insbesondere die Pflegeanamnese, die Pflegediagnose, die Pflegeplanung und die Pflegemaßnahmen zu enthalten.“ Abs 3: „Auf
  Verlangen ist 1. den betroffenen Patienten, Klienten oder pflegebedürftigen Menschen, 2. deren gesetzlichen Vertretern oder
  3. Personen, die von den betroffenen Patienten, Klienten oder pflegebedürftigen Menschen bevollmächtigt wurden, Einsicht in
  die Pflegedokumentation zu gewähren und eine erste Kopie unentgeltlich zur Verfügung zu stellen.“ Abs 4: „Bei
  freiberuflicher Berufsausübung (§ 36) sind die Aufzeichnungen sowie die sonstigen der Dokumentation dienlichen Unterlagen
  mindestens zehn Jahre aufzubewahren.“
* **§ 6 GuKG:** „(1) Angehörige der Gesundheits- und Krankenpflegeberufe sind zur Verschwiegenheit über alle ihnen in
  Ausübung ihres Berufes anvertrauten oder bekannt gewordenen Geheimnisse verpflichtet. (2) Die Verschwiegenheitspflicht besteht
  nicht, wenn 1. die durch die Offenbarung des Geheimnisses betroffene Person den Angehörigen eines Gesundheits- und
  Krankenpflegeberufes von der Geheimhaltung entbunden hat oder 2. die Offenbarung des Geheimnisses für die nationale
  Sicherheit, die öffentliche Ruhe und Ordnung, das wirtschaftliche Wohl des Landes, die Verteidigung der Ordnung und zur
  Verhinderung von strafbaren Handlungen, zum Schutz der Gesundheit und der Moral oder zum Schutz der Rechte und Freiheiten
  anderer notwendig ist oder 3. Mitteilungen des Angehörigen eines Gesundheits- und Krankenpflegeberufes über den Versicherten
  an Träger der Sozialversicherung und Krankenfürsorgeanstalten zum Zweck der Honorarabrechnung, auch im
  automationsunterstützten Verfahren, erforderlich sind. (3) Weiters besteht die Verschwiegenheitspflicht nicht, soweit der
  Berufsangehörige 1. der Anzeigepflicht gemäß § 7 oder 2. der Mitteilungspflicht gemäß § 37 Bundes-Kinder- und
  Jugendhilfegesetz 2013 (B-KJHG 2013), BGBl. I Nr. 69/2013, nachkommt.“
* **§ 7 Abs 1 GuKG:** „Angehörige der Gesundheits- und Krankenpflegeberufe sind zur Anzeige an die Kriminalpolizei oder die
  Staatsanwaltschaft verpflichtet, wenn sich in Ausübung der beruflichen Tätigkeit der begründete Verdacht ergibt, dass durch
  eine gerichtlich strafbare Handlung 1. der Tod, eine schwere Körperverletzung oder eine Vergewaltigung herbeigeführt wurde
  oder 2. Kinder oder Jugendliche misshandelt, gequält, vernachlässigt oder sexuell missbraucht werden oder worden sind oder 3.
  nicht handlungs- oder entscheidungsfähige oder wegen Gebrechlichkeit, Krankheit oder einer geistigen Behinderung wehrlose
  Volljährige misshandelt, gequält, vernachlässigt oder sexuell missbraucht werden oder worden sind.“ **Abs 2:** „Eine Pflicht
  zur Anzeige nach Abs. 1 besteht nicht, wenn 1. die Anzeige dem ausdrücklichen Willen des volljährigen handlungs- oder
  entscheidungsfähigen Patienten, Klienten oder pflegebedürftigen Menschen widersprechen würde, sofern keine unmittelbare
  Gefahr für diese oder eine andere Person besteht, oder 2. die Anzeige im konkreten Fall die berufliche Tätigkeit
  beeinträchtigen würde, deren Wirksamkeit eines persönlichen Vertrauensverhältnisses bedarf, sofern nicht eine unmittelbare
  Gefahr für diese oder eine andere Person besteht, oder 3. der Berufsangehörige, der seine berufliche Tätigkeit im
  Dienstverhältnis ausübt, eine entsprechende Meldung an den Dienstgeber erstattet hat und durch diesen eine Anzeige an die
  Kriminalpolizei oder die Staatsanwaltschaft erfolgt ist.“
* **§ 63 Abs 1 GuKG:** „Angehörige des gehobenen Dienstes für Gesundheits- und Krankenpflege sind verpflichtet, zur 1.
  Information über die neuesten Entwicklungen und Erkenntnisse insbesondere der Pflegewissenschaft sowie der medizinischen
  Wissenschaft oder 2. Vertiefung der in der Ausbildung erworbenen Kenntnisse und Fertigkeiten innerhalb von jeweils fünf
  Jahren Fortbildungen in der Dauer von mindestens 60 Stunden zu besuchen.“
* **§ 92 Abs 1 und 2 GuKG:** „Die Ausbildung in der Pflegeassistenz dauert bei Vollzeitausbildung ein Jahr und umfasst eine
  theoretische und praktische Ausbildung in der Dauer von insgesamt 1 600 Stunden, wobei mindestens die Hälfte auf die
  theoretische Ausbildung und mindestens ein Drittel auf die praktische Ausbildung zu entfallen hat.“ Abs 2: „Die Ausbildung in
  der Pflegefachassistenz dauert bei Vollzeitausbildung zwei Jahre und umfasst eine theoretische und praktische Ausbildung in
  der Dauer von insgesamt 3 200 Stunden, wobei mindestens die Hälfte auf die theoretische Ausbildung und mindestens ein Drittel
  auf die praktische Ausbildung zu entfallen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GuKG §6" --gericht Justiz --text` (1 Treffer).
* **OGH RS0131709** (2Ob162/16m, `ECLI:AT:OGH0002:2017:RS0131709`, zu GuKG § 6 und § 54 ÄrzteG): „Die Aussage‑(verweigerungs‑)pflicht des
  Arztes in einem Verfahren, in welchem die Testierfähigkeit des Erblassers geklärt werden muss, richtet sich nach dem feststellbaren oder
  mutmaßlichen Willen des Erblassers, den Arzt von seiner Verschwiegenheitspflicht zu entbinden.“ Der Rechtssatz betrifft die Entbindung nach dem
  Willen einer verstorbenen Person im Verfahren über die Testierfähigkeit; das Modell hat die Entbindung nur als Wahrheitswert
  (`entbunden`), diese Wertung und der mutmaßliche Wille sind nicht modelliert. Zu § 7 ergab die Abfrage `ris.py judikatur "GuKG §7"
  --gericht Justiz` keinen Treffer; zu §§ 5, 63 und 92 wurde nicht abgefragt. Für die hier gesetzten Lesarten (siehe Annahmen) gibt es keine
  Rechtsprechung im Paket.

## Befunde

* **Anzeigepflicht: weniger streng als bei Ärzten (`anzeige_pflege_ohne_spuren`, `aerzte_ausnahme_gilt_auch_pflege`):** Eine volljährige
  handlungsfähige Patientin, die die Anzeige ausdrücklich nicht will, befreit die Pflegeperson von der Anzeigepflicht, wenn keine
  unmittelbare Gefahr besteht (§ 7 Abs 2 Z 1 GuKG). Bei Ärztinnen und Ärzten verlangt § 54 Abs 5 Z 1 ÄrzteG zusätzlich, dass die
  klinisch-forensischen Spuren ärztlich gesichert sind; das steht im GuKG nicht. Wo für Ärzte eine Ausnahme gilt, gilt sie auch für Pflegepersonen.
* **Gleiche erste Kopie und gleiche Frist (`kopie_wie_aerztegesetz`, `aufbewahrung_wie_aerztegesetz`):** Die erste Kopie der Dokumentation
  ist unentgeltlich, die Aufbewahrung beträgt bei freiberuflicher Tätigkeit mindestens zehn Jahre, wie bei Ärzten (§ 51 ÄrzteG). Zu weiteren
  Kopien sagt § 5 Abs 3 GuKG nichts (anders § 51 Abs 1 ÄrzteG: „gegen Kostenersatz“); `kopie_wie_aerztegesetz` ist **ausgewiesen** und
  verwendet für sie die Regel des Ärztegesetzes (Analogie).
  Für Pflegepersonen im Dienstverhältnis regelt § 5 GuKG die Aufbewahrungsdauer nicht (`angestellt_keine_frist_in_para5`).
* **Entbindung wirkt überall (`entbindung_wirkt_in_beiden_gesetzen`):** Die Entbindung von der Verschwiegenheit durch die betroffene Person
  hebt die Verschwiegenheitspflicht sowohl nach § 6 GuKG als auch nach § 54 ÄrzteG auf.
* **60 Stunden in fünf Jahren (`fortbildung_59_stunden_nicht`):** Wer in einem Zeitraum von fünf Jahren 59 Stunden Fortbildung hat, erfüllt die
  Pflicht nicht, mit 60 Stunden schon.
* **Pflegeassistenz 1 600 Stunden (`pflegeassistenz_theorie_spanne`):** In der Ausbildung zur Pflegeassistenz müssen von den 1 600 Stunden mindestens 800 auf die
  Theorie und mindestens 534 (ein Drittel, aufgerundet) auf die Praxis entfallen; die Theorie liegt daher zwischen 800 und 1 066 Stunden.

**Annahmen:** (1) Lesart zu § 63: „innerhalb von jeweils fünf Jahren“ wird als aufeinanderfolgende Zeiträume von fünf Jahren gelesen; wann
ein Zeitraum beginnt, sagt § 63 nicht. (2) Ein Drittel von 1 600 Stunden ist 533,33 Stunden; mit ganzen Stunden heißt „mindestens ein
Drittel“ mindestens 534 Stunden. (3) Z 2 des § 6 Abs 2 ist eine Generalklausel und hängt an der Wertung „notwendig“ (Parameter). (4) Die
Pflicht zur Anzeige hat dieselben Bausteine wie in § 54 Abs 4 bis 6 ÄrzteG; das Modell verwendet dafür den Verdachtsfall des Ärztegesetzes (Abs 6, Unterbleiben
der Anzeige bei Verdacht gegen Angehörige, steht in § 7 Abs 3 GuKG).

## Nicht modelliert

* Die Ausbildung des gehobenen Dienstes (§ 28: Fachhochschul-Bachelorstudium, Dauer und Umfang nach Verordnung und Fachhochschulrecht, Zahlen nicht im Gesetz),
  die Ausbildung zur Pflegeassistenz im Einzelnen (§§ 93 bis 104), die Berufsberechtigung der Pflegeassistenzberufe, die Fortbildung der Pflegeassistenz
  (§ 64 ff), Weiter- und Sonderausbildungen, die Pflicht zur Meldung an das Gesundheitsberuferegister.
* Die Mitteilungspflicht nach § 37 B-KJHG 2013 und das Unterbleiben der Anzeige nach § 7 Abs 3 (Verdacht gegen Angehörige): im Modell steht der Verdachtsfall des
  Ärztegesetzes (`AerzteG.Verschwiegenheit.Verdachtsfall`) mit Abs 6, soweit er gleich lautet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GuKG.Pflichten

open AerzteG

/-! ## Dokumentation (§ 5) -/

/-- § 5 Abs 4: Mindestdauer der Aufbewahrung in Jahren bei freiberuflicher Berufsausübung; für Pflegepersonen im Dienstverhältnis nennt § 5
    keine Dauer (`none`: nicht geregelt, nicht „keine Aufbewahrung“). -/
def aufbewahrungJahre (freiberuflich : Bool) : Option Nat :=
  if freiberuflich then some 10 else none

/-- Befund (§ 5 Abs 4 GuKG, § 51 Abs 3 ÄrzteG): Die Mindestdauer bei freiberuflicher Ausübung ist dieselbe wie bei Ärzten. -/
theorem aufbewahrung_wie_aerztegesetz :
    aufbewahrungJahre true = some Dokumentation.aufbewahrungMindestJahre := by
  decide

/-- Befund (§ 5 Abs 4): Im Dienstverhältnis steht in § 5 keine Dauer. -/
theorem angestellt_keine_frist_in_para5 : aufbewahrungJahre false = none := by
  decide

/-- Befund (§ 5 Abs 3 GuKG, § 51 Abs 1 ÄrzteG), ausgewiesen (wiederholt die Regel der Funktion `Dokumentation.kopieEntgelt`): Die erste
    Kopie der Pflegedokumentation ist unentgeltlich (§ 5 Abs 3 GuKG, Wortlaut). Dass jede weitere Kostenersatz verlangen darf, steht nur
    im Ärztegesetz; für die Pflege ist es eine Analogie (§ 5 GuKG schweigt). -/
theorem kopie_wie_aerztegesetz :
    Dokumentation.kopieEntgelt 1 = .unentgeltlich ∧ Dokumentation.kopieEntgelt 2 = .kostenersatz := by
  decide

/-! ## Verschwiegenheit (§ 6) -/

/-- Die Umstände der beabsichtigten Offenbarung. Keine Voreinstellungen. -/
structure Offenbarung where
  /-- Abs 2 Z 1: Die betroffene Person hat die Pflegeperson von der Geheimhaltung entbunden. -/
  entbunden : Bool
  /-- Abs 2 Z 2: Die Offenbarung ist für einen der genannten Zwecke (nationale Sicherheit, öffentliche Ruhe und Ordnung, wirtschaftliches
      Wohl des Landes, Verteidigung der Ordnung, Verhinderung strafbarer Handlungen, Schutz der Gesundheit und der Moral, Schutz der Rechte
      und Freiheiten anderer) notwendig (Wertung). -/
  notwendigFuerGeschuetzteZwecke : Bool
  /-- Abs 2 Z 3: Mitteilung über den Versicherten an Sozialversicherung oder Krankenfürsorge zur Honorarabrechnung. -/
  mitteilungHonorarabrechnung : Bool
  /-- Abs 3: Anzeige nach § 7 oder Mitteilung nach § 37 B-KJHG 2013. -/
  anzeigeOderMitteilung : Bool
  deriving DecidableEq, Repr

/-- Der Grund der Ausnahme. -/
inductive Grund where
  | entbindung
  | geschuetzteZwecke
  | honorarabrechnung
  | anzeigeOderMitteilung
  deriving DecidableEq, Repr

/-- Das Ergebnis. -/
inductive Ergebnis where
  /-- Die Verschwiegenheit gilt (Abs 1). -/
  | verschwiegenheitGilt
  /-- Die Verschwiegenheitspflicht besteht nicht (Abs 2 oder 3). -/
  | erlaubt (g : Grund)
  deriving DecidableEq, Repr

/-- § 6 Abs 1 bis 3: Die Verschwiegenheit gilt, außer ein Ausnahmegrund liegt vor. -/
def offenbarung (o : Offenbarung) : Ergebnis :=
  if o.entbunden then .erlaubt .entbindung
  else if o.notwendigFuerGeschuetzteZwecke then .erlaubt .geschuetzteZwecke
  else if o.mitteilungHonorarabrechnung then .erlaubt .honorarabrechnung
  else if o.anzeigeOderMitteilung then .erlaubt .anzeigeOderMitteilung
  else .verschwiegenheitGilt

/-- Befund (§ 6 Abs 2 Z 1, § 54 Abs 2 Z 3 ÄrzteG): Die Entbindung durch die betroffene Person hebt die Verschwiegenheit in beiden Gesetzen auf. -/
theorem entbindung_wirkt_in_beiden_gesetzen :
    offenbarung { entbunden := true, notwendigFuerGeschuetzteZwecke := false, mitteilungHonorarabrechnung := false,
                  anzeigeOderMitteilung := false } = .erlaubt .entbindung ∧
    Verschwiegenheit.offenbarung { Verschwiegenheit.keinGrund with entbunden := true } = .erlaubt .entbindung := by
  decide

/-- Beispiele für alle Ausgänge von `offenbarung`. -/
example :
    offenbarung { entbunden := false, notwendigFuerGeschuetzteZwecke := false, mitteilungHonorarabrechnung := false,
                  anzeigeOderMitteilung := false } = .verschwiegenheitGilt ∧
    offenbarung { entbunden := false, notwendigFuerGeschuetzteZwecke := true, mitteilungHonorarabrechnung := false,
                  anzeigeOderMitteilung := false } = .erlaubt .geschuetzteZwecke ∧
    offenbarung { entbunden := false, notwendigFuerGeschuetzteZwecke := false, mitteilungHonorarabrechnung := true,
                  anzeigeOderMitteilung := false } = .erlaubt .honorarabrechnung ∧
    offenbarung { entbunden := false, notwendigFuerGeschuetzteZwecke := false, mitteilungHonorarabrechnung := false,
                  anzeigeOderMitteilung := true } = .erlaubt .anzeigeOderMitteilung := by
  decide

/-! ## Anzeigepflicht (§ 7) -/

/-- § 7 Abs 1 bis 3 GuKG: wie § 54 Abs 4 bis 6 ÄrzteG, aber ohne die Voraussetzung gesicherter klinisch-forensischer Spuren in der Ausnahme
    für den Willen der Patientin oder des Patienten (§ 7 Abs 2 Z 1). Das Modell wendet daher die Regel des Ärztegesetzes an, wobei die
    Spurensicherung als erfüllt gilt. -/
def anzeigePflege (f : Verschwiegenheit.Verdachtsfall) : Verschwiegenheit.Anzeige :=
  Verschwiegenheit.anzeige { f with spurenGesichert := true }

/-- Befund (§ 7 Abs 2 Z 1 GuKG, § 54 Abs 5 Z 1 ÄrzteG): Ein volljähriger Patient widerspricht der Anzeige, keine unmittelbare Gefahr, Spuren nicht gesichert:
    Der Arzt muss anzeigen, die Pflegeperson nicht. -/
theorem anzeige_pflege_ohne_spuren :
    Verschwiegenheit.anzeige Verschwiegenheit.widerspruchSpuren = .entfaelltAbs5 ∧
    Verschwiegenheit.anzeige { Verschwiegenheit.widerspruchSpuren with spurenGesichert := false } = .pflicht ∧
    anzeigePflege { Verschwiegenheit.widerspruchSpuren with spurenGesichert := false } = .entfaelltAbs5 := by
  decide

/-- Hilfssatz: Die Ausnahme nach Abs 5 bleibt bestehen, wenn die Spuren als gesichert gelten. -/
theorem ausnahmeAbs5_mono (f : Verschwiegenheit.Verdachtsfall) (h : Verschwiegenheit.ausnahmeAbs5 f = true) :
    Verschwiegenheit.ausnahmeAbs5 { f with spurenGesichert := true } = true := by
  rcases f with ⟨v, w, g, s, b, d, a, k, m⟩
  cases w <;> cases g <;> cases s <;> cases b <;> cases d <;> simp_all [Verschwiegenheit.ausnahmeAbs5]

/-- Hilfssatz: Die Pflicht entfällt nach Abs 5 genau dann, wenn es einen Verdacht gibt und eine Ausnahme nach Abs 5 vorliegt. -/
theorem anzeige_entfaellt_iff (f : Verschwiegenheit.Verdachtsfall) :
    Verschwiegenheit.anzeige f = .entfaelltAbs5 ↔
      (f.verdacht.isSome = true ∧ Verschwiegenheit.ausnahmeAbs5 f = true) := by
  unfold Verschwiegenheit.anzeige
  cases hv : f.verdacht with
  | none => simp
  | some v =>
    simp only [Option.isSome_some, true_and]
    split
    · simp_all
    · split <;> simp_all

/-- Befund (§ 7 Abs 2 GuKG, § 54 Abs 5 ÄrzteG): Gilt für Ärzte eine Ausnahme nach Abs 5, gilt sie auch für Pflegepersonen. -/
theorem aerzte_ausnahme_gilt_auch_pflege (f : Verschwiegenheit.Verdachtsfall)
    (h : Verschwiegenheit.anzeige f = .entfaelltAbs5) : anzeigePflege f = .entfaelltAbs5 := by
  unfold anzeigePflege
  rw [anzeige_entfaellt_iff] at h ⊢
  exact ⟨h.1, ausnahmeAbs5_mono f h.2⟩

/-! ## Fortbildung (§ 63) -/

/-- § 63 Abs 1: Innerhalb von jeweils fünf Jahren Fortbildungen in der Dauer von mindestens 60 Stunden. -/
def fortbildungErfuellt (stundenInFuenfJahren : Nat) : Bool := decide (60 ≤ stundenInFuenfJahren)

/-- Befund (§ 63 Abs 1): 59 Stunden genügen nicht, 60 schon. -/
theorem fortbildung_59_stunden_nicht : fortbildungErfuellt 59 = false ∧ fortbildungErfuellt 60 = true := by
  decide

/-! ## Ausbildung in den Pflegeassistenzberufen (§ 92 Abs 1 und 2) -/

/-- Die beiden Pflegeassistenzberufe. -/
inductive Pflegeassistenz where
  | pflegeassistenz
  | pflegefachassistenz
  deriving DecidableEq, Repr

/-- § 92 Abs 1 und 2: Gesamtstunden der Vollzeitausbildung (1 600 bzw. 3 200). -/
def Pflegeassistenz.stunden : Pflegeassistenz → Nat
  | .pflegeassistenz => 1600
  | .pflegefachassistenz => 3200

/-- § 92 Abs 1 und 2: Die Dauer der Vollzeitausbildung in Jahren (ein Jahr bzw. zwei Jahre). -/
def Pflegeassistenz.jahre : Pflegeassistenz → Nat
  | .pflegeassistenz => 1
  | .pflegefachassistenz => 2

/-- § 92 Abs 1 und 2: Die Verteilung genügt, wenn Theorie und Praxis zusammen die Gesamtstunden ergeben, mindestens die Hälfte auf die Theorie und
    mindestens ein Drittel auf die Praxis entfällt (ganzzahlig: `2 * theorie ≥ gesamt`, `3 * praxis ≥ gesamt`). -/
def verteilungOk (a : Pflegeassistenz) (theorie praxis : Nat) : Bool :=
  decide (theorie + praxis = a.stunden) && decide (a.stunden ≤ 2 * theorie) && decide (a.stunden ≤ 3 * praxis)

/-- Befund (§ 92 Abs 1): In der Pflegeassistenz liegen die Theoriestunden zwischen 800 und 1 066. -/
theorem pflegeassistenz_theorie_spanne (t p : Nat) (h : verteilungOk .pflegeassistenz t p = true) :
    800 ≤ t ∧ t ≤ 1066 := by
  simp only [verteilungOk, Bool.and_eq_true] at h
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  have h1 := of_decide_eq_true h1
  have h2 := of_decide_eq_true h2
  have h3 := of_decide_eq_true h3
  simp only [Pflegeassistenz.stunden] at h1 h2 h3
  omega

/-- Befund (§ 92 Abs 2): Die Pflegefachassistenz hat doppelt so viele Stunden, die Spanne verdoppelt sich: 1 600 bis 2 133 Theoriestunden. -/
theorem pflegefachassistenz_theorie_spanne (t p : Nat) (h : verteilungOk .pflegefachassistenz t p = true) :
    1600 ≤ t ∧ t ≤ 2133 := by
  simp only [verteilungOk, Bool.and_eq_true] at h
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  have h1 := of_decide_eq_true h1
  have h2 := of_decide_eq_true h2
  have h3 := of_decide_eq_true h3
  simp only [Pflegeassistenz.stunden] at h1 h2 h3
  omega

/-- Beispiele (§ 92 Abs 1): 800 Stunden Theorie und 800 Praxis genügen; 700 und 900 nicht (zu wenig Theorie), 1 100 und 500 nicht (zu wenig Praxis). -/
example :
    verteilungOk .pflegeassistenz 800 800 = true ∧ verteilungOk .pflegeassistenz 700 900 = false ∧
    verteilungOk .pflegeassistenz 1100 500 = false ∧ verteilungOk .pflegefachassistenz 1600 1600 = true := by
  decide

/-- Beispiel (§ 92): Dauer und Stunden: Pflegeassistenz ein Jahr und 1 600 Stunden, Pflegefachassistenz zwei Jahre und 3 200 Stunden. -/
example : Pflegeassistenz.pflegeassistenz.jahre = 1 ∧ Pflegeassistenz.pflegeassistenz.stunden = 1600 ∧
    Pflegeassistenz.pflegefachassistenz.jahre = 2 ∧ Pflegeassistenz.pflegefachassistenz.stunden = 3200 := by
  decide

end AustrianLawLean.GuKG.Pflichten
