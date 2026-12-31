import AustrianLawLean.KAKuG.Versorgungsstufen

/-!
# Wer ein Spital ärztlich leitet, Qualitätssicherung (§§ 5b, 6a, 7, 7a, 7b KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 5b (`NOR40211920`), § 6a (`NOR40179626`), § 7 (`NOR40179627`), § 7a (`NOR40112688`), § 7b (`NOR40179628`).

* **Ärztlicher Leiter:** Eine Krankenanstalt braucht einen geeigneten Arzt als Leiter, und bei dessen Verhinderung einen geeigneten Arzt als Vertretung. Für Zahnambulatorien gilt eine eigene Regel. Sonst kann nur bei Pflegeanstalten für chronisch Kranke das Land darauf verzichten, wenn ein Arzt die Aufsicht hat.
* **Abteilungen:** Sie leitet ein Facharzt des Fachs, auch als Vertretung. Für zusammengelegte Abteilungen für Orthopädie und Traumatologie gibt es eine Sonderregel.
* **Genehmigung:** Den ärztlichen Leiter, den Leiter der Prosektur (Pathologie) und den Leiter eines Zahnambulatoriums muss die Landesregierung genehmigen, Leiter von Abteilungen nach § 7 nicht. Stellen, die nach Universitätsrecht besetzt werden, sind ausgenommen.
* **Rücknahme:** Bei schweren oder wiederholten Pflichtverletzungen muss die Landesregierung die Genehmigung zurücknehmen.
* **Zahnambulatorium:** Es wird von einem Zahnarzt oder einem Facharzt für Mund-, Kiefer- und Gesichtschirurgie geleitet, je nach Angebot.
* **Qualität:** Jedes Spital mit Betten braucht eine Kommission für Qualitätssicherung.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 5b gilt in dieser Fassung seit 16. Jänner 2019, §§ 6a, 7 und 7b seit 24. Februar 2016, § 7a seit 17. Dezember 2009. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §5b`, `§6a`, `§7`, `§7a` und `§7b`. Zwei weitere Treffer betreffen Tierspitäler und Kärntner Landesrecht.

* **VwGH 9. 11. 2016, Ro 2014/11/0092:** Auch ein selbständiges Ambulatorium braucht die verantwortliche Leitung eines Arztes, der selbständig arbeiten darf.
* **VwGH 24. 11. 2026, Ro 2025/11/0003:** Den Titel „Primarius“ darf ein Zahnarzt nur führen, wenn er zum Leiter eines selbständigen Zahnambulatoriums bestellt ist und ihm dort eine Mindestzahl hauptberuflicher Zahnärzte unterstellt ist. Zahnärzte, die ihm anderswo unterstellt sind, zählen nicht.

## Zweifel

* **Verweis in § 7b:** Er nennt „Departments gemäß § 3 Abs. 4“. Dort steht nichts über Departments. Das Modell versteht darunter die Departments nach § 2a Abs 5 und § 2b.
* **„entsprechend dem vorgesehenen Leistungsspektrum“ (§ 7a Abs 1):** Das Modell liest daraus: Bei reiner Zahnmedizin leitet ein Zahnarzt, bei reiner Kieferchirurgie ein Kieferchirurg. Ausdrücklich steht das nicht im Gesetz.
* **Wiederholte Verstöße:** Das Modell nimmt sie ab dem zweiten Verstoß an.

## Nicht modelliert

* @nicht-modelliert 10010285/p5b/abs1/satz1: Auftrag an die Länder, Maßnahmen ohne nähere Regel.
* @nicht-modelliert 10010285/p5b/abs1/satz2: Vergleichbarkeit der Maßnahmen.
* @nicht-modelliert 10010285/p5b/abs2: Inhalt der internen Qualitätssicherung.
* @nicht-modelliert 10010285/p5b/abs5: Aufgaben der Kommission, nur beratend.
* @nicht-modelliert 10010285/p5b/abs6: Berichte an das Ministerium und Befragungen von Patienten, ohne Bedingung.
* @nicht-modelliert 10010285/p6a/abs1: Die Länder können eine kollegiale Führung vorsehen.
* @nicht-modelliert 10010285/p6a/abs2: beratende Stimme der Universität.
* @nicht-modelliert 10010285/p7/abs1/satz3: wirtschaftliche Entscheidungen bleiben beim Träger.
* @nicht-modelliert 10010285/p7/abs2/satz2: hauptberufliche Leitung, wenn die Größe es erfordert, keine Zahl.
* @nicht-modelliert 10010285/p7a/abs1/satz3: „ausreichend“ Zahnärzte und Fachärzte, keine Zahl.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 5b, 6a, 7, 7a, 7b KAKuG: Ärztlicher Leiter, Leitung von Abteilungen und Zahnambulatorien, Genehmigung, Kommission für Qualitätssicherung | `abteilung_nur_mit_facharzt`, `genehmigung_der_leitung`, `zahnambulatorium_leitung`

namespace AustrianLawLean.KAKuG.Leitung

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- § 7 Abs 1 Satz 1 und 2: Muss es einen Arzt als ärztlichen Leiter geben? `zahnambulatorium`: Dort gilt § 7a, die Leitung kann auch ein Zahnarzt haben (`imZahnambulatorium`). `landVerzichtet`: Die Landesregierung sieht davon ab. Das kann sie nur bei Pflegeanstalten für chronisch Kranke unter der Aufsicht eines geeigneten Arztes.
    * @key 10010285/p7/abs1/satz1
    * @key 10010285/p7/abs1/satz2 -/
def leiterNoetig (zahnambulatorium pflegeanstalt aerztlicheAufsicht landVerzichtet : Bool) : Bool :=
  !zahnambulatorium && !(pflegeanstalt && aerztlicheAufsicht && landVerzichtet)

/-- § 7 Abs 1 Satz 1 und Abs 2 Satz 1: Kann diese Person ärztlicher Leiter sein oder ihn bei Verhinderung vertreten? Für beides verlangt das Gesetz einen geeigneten Arzt.
    * @key 10010285/p7/abs2/satz1 -/
def alsLeiterOderVertretung (istArzt : Bool) (geeignet : Wertung) : Wertung := und (ofBool istArzt) geeignet

/-- Ausbildung der Person, die leiten soll. -/
inductive Ausbildung where
  /-- Facharzt des Fachs der Abteilung. -/
  | facharztDesFachs
  /-- Facharzt für Orthopädie und Orthopädische Chirurgie. `fachlichQualifiziert`: Er kennt das Gebiet der Abteilung. -/
  | facharztOrthopaedie (fachlichQualifiziert : Bool)
  /-- Facharzt für Unfallchirurgie. -/
  | facharztUnfallchirurgie (fachlichQualifiziert : Bool)
  /-- Anderer Arzt. `fachlichQualifiziert`: Er kennt das Gebiet der Abteilung. -/
  | andererArzt (fachlichQualifiziert : Bool)
  deriving DecidableEq, Repr

/-- Was für eine Abteilung geleitet wird. -/
inductive Abteilung where
  /-- Es gibt ein eigenes medizinisches Sonderfach dafür. -/
  | mitSonderfach
  | ohneSonderfach
  /-- Aus Orthopädie und Unfallchirurgie zusammengelegte Abteilung für Orthopädie und Traumatologie, mit der Zahl der Fachärzte beider Fächer, die dort arbeiten. -/
  | zusammengelegt (orthopaeden unfallchirurgen : Nat)
  deriving DecidableEq, Repr

/-- § 7 Abs 4 und 4a: Hat die Person die Ausbildung, die für die Leitung einer Abteilung, Prosektur oder Ambulanz verlangt wird? Dasselbe gilt nach Abs 4 Satz 2 für die Vertretung. `fachlichQualifiziert` zählt nur, wenn es kein eigenes Sonderfach gibt.
    * @key 10010285/p7/abs4
    * @key 10010285/p7/abs4a -/
def ausbildungGenuegt : Abteilung → Ausbildung → Bool
  | _, .facharztDesFachs => true
  | .ohneSonderfach, .andererArzt qualifiziert | .ohneSonderfach, .facharztOrthopaedie qualifiziert | .ohneSonderfach, .facharztUnfallchirurgie qualifiziert => qualifiziert
  | .zusammengelegt _ unfallchirurgen, .facharztOrthopaedie _ => decide (2 ≤ unfallchirurgen)
  | .zusammengelegt orthopaeden _, .facharztUnfallchirurgie _ => decide (2 ≤ orthopaeden)
  | _, _ => false

/-- Was ein Zahnambulatorium anbietet. -/
inductive Angebot where
  | zahnmedizin
  /-- Mund-, Kiefer- und Gesichtschirurgie. -/
  | kieferchirurgie
  | beides
  deriving DecidableEq, Repr

/-- Beruf im ärztlichen oder zahnärztlichen Dienst. Die Person darf ihn in Österreich ausüben. -/
inductive Beruf where
  | zahnarzt
  /-- Facharzt für Mund-, Kiefer- und Gesichtschirurgie. -/
  | kieferchirurg
  | andererArzt
  deriving DecidableEq, Repr

/-- § 7a Abs 1 und 2: Ist dieser Beruf in einem Zahnambulatorium mit diesem Angebot vorgesehen, für die Leitung, die Vertretung oder den Dienst? Für den Dienst nennt Abs 2 Zahnärzte ohne Einschränkung, für die Leitung kommt es auf das Angebot an.
    * @key 10010285/p7a/abs1/satz1
    * @key 10010285/p7a/abs1/satz2
    * @key 10010285/p7a/abs1/satz4
    * @key 10010285/p7a/abs2 -/
def imZahnambulatorium (leitung : Bool) (a : Angebot) : Beruf → Bool
  | .zahnarzt => !leitung || decide (a ≠ .kieferchirurgie)
  | .kieferchirurg => decide (a ≠ .zahnmedizin)
  | .andererArzt => false

/-- § 7 Abs 3: Darf diese Person ärztlichen Dienst in einer anderen Krankenanstalt versehen? `none`: Sie darf den ärztlichen Beruf nicht ausüben.
    * @key 10010285/p7/abs3 -/
def aerztlicherDienst : Option Beruf → Bool
  | some .kieferchirurg | some .andererArzt => true
  | some .zahnarzt | none => false

/-- Leitende Stellen. -/
inductive Stelle where
  | aerztlicherLeiter
  | prosektur
  | abteilung
  | zahnambulatorium
  deriving DecidableEq, Repr

/-- § 7 Abs 5 und 6, § 7a Abs 3 und 4: Schreiben diese Absätze eine Genehmigung der Landesregierung vor? `nachUniversitaetsrecht`: Die Stelle wird nach Universitätsvorschriften besetzt.
    * @key 10010285/p7/abs5/satz1
    * @key 10010285/p7/abs6
    * @key 10010285/p7a/abs3/satz1
    * @key 10010285/p7a/abs4 -/
def genehmigungNoetig (nachUniversitaetsrecht : Bool) (s : Stelle) : Bool := !nachUniversitaetsrecht && decide (s ≠ .abteilung)

/-- § 7 Abs 5 Satz 2, § 7a Abs 3 Satz 2: Muss die Landesregierung die Bestellung genehmigen? `geeignet`: Die Person ist für die Stelle geeignet. `ausbildungUndBeruf`: Sie hat die verlangte Ausbildung und darf den Beruf ausüben.
    * @key 10010285/p7/abs5/satz2
    * @key 10010285/p7a/abs3/satz2 -/
def genehmigen (geeignet : Wertung) (ausbildungUndBeruf : Bool) : Wertung := und (ofBool ausbildungUndBeruf) geeignet

/-- Wann das Land die Bestellung genehmigen muss. -/
inductive Zeitpunkt where
  | mitDerBetriebsbewilligung
  | vorDienstantritt
  deriving DecidableEq, Repr

/-- § 7 Abs 5 Satz 3, § 7a Abs 3 Satz 3: Wann ist die Genehmigung zu erteilen? `neuesHaus`: Die Krankenanstalt wird gerade errichtet. `none`: Diese Absätze verlangen keine Genehmigung.
    * @key 10010285/p7/abs5/satz3
    * @key 10010285/p7a/abs3/satz3 -/
def wannGenehmigen (nachUniversitaetsrecht neuesHaus : Bool) (s : Stelle) : Option Zeitpunkt :=
  if !genehmigungNoetig nachUniversitaetsrecht s then none else some (if neuesHaus then .mitDerBetriebsbewilligung else .vorDienstantritt)

/-- § 7 Abs 7, § 7a Abs 5: Muss die Landesregierung die Genehmigung zurücknehmen? `voraussetzungFehlt`: Eine Voraussetzung ist weggefallen, oder es stellt sich heraus, dass sie nie vorlag. `verstoesse`: Zahl der Verstöße gegen die Pflichten.
    * @key 10010285/p7/abs7
    * @key 10010285/p7a/abs5 -/
def zuruecknehmen (voraussetzungFehlt schwererVerstoss : Wertung) (verstoesse : Nat) : Wertung :=
  oder voraussetzungFehlt (oder schwererVerstoss (ofBool (decide (2 ≤ verstoesse))))

/-- Wo behandelt wird, soweit § 7b es unterscheidet. -/
inductive Einheit where
  | abteilung
  /-- Klinische Abteilung einer Universitätsklinik oder eines Klinischen Instituts. -/
  | klinischeAbteilung
  | department
  /-- Gemeinsame Einrichtung von Kliniken einer Medizinischen Universität oder Fakultät. `aerztlicheLeistungen`: Zu ihren Aufgaben gehören auch ärztliche Leistungen. -/
  | gemeinsameEinrichtung (aerztlicheLeistungen : Bool)
  deriving DecidableEq, Repr

/-- § 7b: Verlagert dieser Paragraf die Verantwortung für die ärztlichen Aufgaben auf den Leiter dieser Einheit? `false` heißt nicht, dass ihr Leiter keine Verantwortung hat: In einer gewöhnlichen Abteilung bleibt sie beim Arzt, der sie nach § 7 Abs 4 führt, § 7b ändert daran nichts.
    * @key 10010285/p7b -/
def verantwortungVerlagert : Einheit → Bool
  | .abteilung => false
  | .klinischeAbteilung | .department => true
  | .gemeinsameEinrichtung aerztlicheLeistungen => aerztlicheLeistungen

/-- Verbindung des Hauses zu einer Universität. -/
inductive Universitaet where
  | keine
  | medizinischeUniversitaet
  /-- Universität mit Medizinischer Fakultät. -/
  | medizinischeFakultaet
  deriving DecidableEq, Repr

/-- Kommission für Qualitätssicherung. -/
structure Kommission where
  leitungGeeignet : Bool
  aerztlicherDienst : Bool
  pflegedienst : Bool
  medizinischTechnischerDienst : Bool
  verwaltung : Bool
  /-- Rektorat oder vorgeschlagener Professor, bei einer Fakultät der zuständige Vizerektor oder ein von ihm vorgeschlagener Professor. -/
  universitaet : Bool
  deriving DecidableEq, Repr

/-- § 5b Abs 4: Hat das Haus eine Kommission für Qualitätssicherung, wie sie das Gesetz verlangt? `mitBetten`: Es ist eine bettenführende Krankenanstalt. Für Ambulatorien schreibt der Absatz keine vor.
    * @key 10010285/p5b/abs4 -/
def kommissionPasst (mitBetten : Bool) (u : Universitaet) (k : Option Kommission) : Bool :=
  !mitBetten || k.any (fun k => k.leitungGeeignet && k.aerztlicherDienst && k.pflegedienst && k.medizinischTechnischerDienst && k.verwaltung && (decide (u = .keine) || k.universitaet))

/-- § 5b Abs 1 Satz 3: Ist die Abteilung, die ein Fachschwerpunkt in die Qualitätssicherung einbindet, die richtige? Sie muss Betten im selben Fach haben und in einer anderen Krankenanstalt sein. Ein anderer Standort desselben Hauses genügt hier nicht.
    * @key 10010285/p5b/abs1/satz3 -/
def qualitaetspartnerPasst (ort : Versorgungsstufen.Ort) (gleichesFach mitBetten : Bool) : Bool :=
  decide (ort = .andereKrankenanstalt) && gleichesFach && mitBetten

/-- Wer für die Qualitätssicherung sorgt. -/
inductive Zustaendig where
  | kollegialeFuehrung
  | traeger
  deriving DecidableEq, Repr

/-- § 5b Abs 3: Wer muss dafür sorgen, dass Maßnahmen zur Qualitätssicherung durchgeführt werden?
    * @key 10010285/p5b/abs3 -/
def fuerQualitaetZustaendig (kollegialeFuehrung : Bool) : Zustaendig := if kollegialeFuehrung then .kollegialeFuehrung else .traeger

/-- **Ärztlicher Leiter:** Verzichten kann das Land auf ihn nur in einer Pflegeanstalt, und nur, wenn ein Arzt die Aufsicht hat. Für Zahnambulatorien gilt § 7a. -/
theorem wann_es_einen_aerztlichen_leiter_braucht :
    leiterNoetig false false true true = true ∧ leiterNoetig false true true true = false ∧ leiterNoetig false true false true = true ∧ leiterNoetig false true true false = true ∧ leiterNoetig true false false false = false := by decide

/-- **Vertretung des ärztlichen Leiters:** Auch sie muss ein geeigneter Arzt übernehmen. -/
theorem vertretung_des_leiters :
    alsLeiterOderVertretung true .ja = .ja ∧ alsLeiterOderVertretung false .ja = .nein ∧ alsLeiterOderVertretung true .nein = .nein := by decide

/-- **Abteilung:** Es braucht einen Facharzt des Fachs. Ein anderer qualifizierter Arzt genügt nur, wenn es für das Gebiet kein Sonderfach gibt. -/
theorem abteilung_nur_mit_facharzt :
    ausbildungGenuegt .mitSonderfach .facharztDesFachs = true ∧ ausbildungGenuegt .mitSonderfach (.andererArzt true) = false ∧ ausbildungGenuegt .ohneSonderfach (.andererArzt true) = true ∧ ausbildungGenuegt .ohneSonderfach (.andererArzt false) = false ∧ ausbildungGenuegt .mitSonderfach (.facharztOrthopaedie true) = false ∧
    ausbildungGenuegt .ohneSonderfach (.facharztOrthopaedie true) = true ∧ ausbildungGenuegt .ohneSonderfach (.facharztOrthopaedie false) = false ∧ ausbildungGenuegt .ohneSonderfach (.facharztUnfallchirurgie true) = true ∧ ausbildungGenuegt .ohneSonderfach (.facharztUnfallchirurgie false) = false := by decide

/-- **Orthopädie und Traumatologie zusammengelegt:** Ein Orthopäde darf leiten, wenn dort mindestens zwei Unfallchirurgen arbeiten, und umgekehrt. -/
theorem orthopaedie_und_traumatologie :
    ausbildungGenuegt (.zusammengelegt 1 2) (.facharztOrthopaedie false) = true ∧ ausbildungGenuegt (.zusammengelegt 5 1) (.facharztOrthopaedie true) = false ∧ ausbildungGenuegt (.zusammengelegt 2 1) (.facharztUnfallchirurgie false) = true ∧ ausbildungGenuegt (.zusammengelegt 1 5) (.facharztUnfallchirurgie true) = false ∧
    ausbildungGenuegt (.zusammengelegt 5 5) (.andererArzt true) = false := by decide

/-- **Zahnambulatorium:** Bietet es beides an, kann ein Zahnarzt oder ein Kieferchirurg leiten. Ein anderer Arzt nie. -/
theorem zahnambulatorium_leitung :
    imZahnambulatorium true .zahnmedizin .zahnarzt = true ∧ imZahnambulatorium true .zahnmedizin .kieferchirurg = false ∧ imZahnambulatorium true .kieferchirurgie .zahnarzt = false ∧ imZahnambulatorium true .kieferchirurgie .kieferchirurg = true ∧
    imZahnambulatorium true .beides .zahnarzt = true ∧ imZahnambulatorium true .beides .kieferchirurg = true ∧ imZahnambulatorium true .beides .andererArzt = false ∧ imZahnambulatorium false .kieferchirurgie .zahnarzt = true ∧ imZahnambulatorium false .zahnmedizin .kieferchirurg = false := by decide

/-- **Ärztlicher Dienst im Spital:** nur mit Berechtigung nach dem Ärztegesetz. -/
theorem aerztlicher_dienst_nur_aerzte :
    aerztlicherDienst (some .andererArzt) = true ∧ aerztlicherDienst (some .kieferchirurg) = true ∧ aerztlicherDienst (some .zahnarzt) = false ∧ aerztlicherDienst none = false := by decide

/-- **Genehmigung der Leitung:** nötig für ärztliche Leiter, Prosektur und Zahnambulatorium, nicht für Abteilungen und nicht nach Universitätsrecht. -/
theorem genehmigung_der_leitung :
    [Stelle.aerztlicherLeiter, .prosektur, .abteilung, .zahnambulatorium].map (genehmigungNoetig false) = [true, true, false, true] ∧ genehmigungNoetig true .aerztlicherLeiter = false ∧
    genehmigen .ja true = .ja ∧ genehmigen .ja false = .nein ∧ genehmigen .nein true = .nein ∧ genehmigen .offen true = .offen := by decide

/-- **Wann genehmigt wird:** bei einem neuen Haus zugleich mit der Betriebsbewilligung, sonst vor dem Dienstantritt. -/
theorem genehmigung_vor_dienstantritt :
    [Stelle.aerztlicherLeiter, .prosektur, .zahnambulatorium].all (fun s => wannGenehmigen false false s == some .vorDienstantritt && wannGenehmigen false true s == some .mitDerBetriebsbewilligung && wannGenehmigen true false s == none) = true ∧
    wannGenehmigen false false .abteilung = none := by decide

/-- **Genehmigung verlieren:** Ein schwerer Verstoß genügt, sonst braucht es wiederholte. -/
theorem genehmigung_zuruecknehmen :
    zuruecknehmen .nein .nein 1 = .nein ∧ zuruecknehmen .nein .nein 2 = .ja ∧ zuruecknehmen .nein .ja 1 = .ja ∧ zuruecknehmen .ja .nein 0 = .ja ∧ zuruecknehmen .nein .offen 1 = .offen := by decide

/-- **Verantwortung im Department:** Sie liegt beim Leiter des Departments, nicht beim Leiter der Abteilung. In einer gewöhnlichen Abteilung ändert § 7b nichts, sie bleibt bei deren Leiter. -/
theorem department_eigene_verantwortung :
    [Einheit.klinischeAbteilung, .department, .gemeinsameEinrichtung true].all verantwortungVerlagert = true ∧ verantwortungVerlagert .abteilung = false ∧ verantwortungVerlagert (.gemeinsameEinrichtung false) = false := by decide

/-- Vollständige Kommission ohne Universität. -/
def musterKommission : Kommission := ⟨true, true, true, true, true, false⟩

/-- **Kommission für Qualitätssicherung:** Jede der vier Gruppen muss vertreten sein, an einem Universitätsspital auch die Universität. -/
theorem kommission_vollstaendig :
    kommissionPasst true .keine (some musterKommission) = true ∧ kommissionPasst true .keine none = false ∧ kommissionPasst false .keine none = true ∧
    [{ musterKommission with leitungGeeignet := false }, { musterKommission with aerztlicherDienst := false }, { musterKommission with pflegedienst := false }, { musterKommission with medizinischTechnischerDienst := false }, { musterKommission with verwaltung := false }].any (fun k => kommissionPasst true .keine (some k)) = false ∧
    kommissionPasst true .medizinischeUniversitaet (some musterKommission) = false ∧ kommissionPasst true .medizinischeFakultaet (some musterKommission) = false ∧ kommissionPasst true .medizinischeFakultaet (some { musterKommission with universitaet := true }) = true := by decide

/-- **Fachschwerpunkt:** Seine Qualität sichert eine Abteilung in einer anderen Krankenanstalt mit. -/
theorem fachschwerpunkt_qualitaet :
    qualitaetspartnerPasst .andereKrankenanstalt true true = true ∧ qualitaetspartnerPasst .andererStandort true true = false ∧ qualitaetspartnerPasst .andereKrankenanstalt false true = false ∧ qualitaetspartnerPasst .andereKrankenanstalt true false = false ∧
    fuerQualitaetZustaendig true = .kollegialeFuehrung ∧ fuerQualitaetZustaendig false = .traeger := by decide

end AustrianLawLean.KAKuG.Leitung
