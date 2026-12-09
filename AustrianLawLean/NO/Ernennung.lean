import AustrianLawLean.Grundlagen.Datum

/-!
# Notare: Voraussetzungen der Ernennung, Praxisdauer, Unvereinbarkeit und Amtssitz (§§ 6, 7, 9 NO)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Notariatsordnung (NO) § 6 (`NOR40244390`), § 7 (`NOR40263733`), § 9 (`NOR40015658`).
Keiner der drei Paragraphen hat eine kundgemachte spätere Fassung (abgefragt mit `--datum 2029-06-01`: dieselben Dokumentnummern).

Zitate:
* **§ 6 Abs 1 NO:** „Voraussetzungen für die Ernennung zum Notar sind: 1. die Staatsangehörigkeit eines Mitgliedstaats der Europäischen Union oder eines anderen Vertragsstaats des Abkommens über den Europäischen Wirtschaftsraum oder der Schweizerischen Eidgenossenschaft, 2. Geschäftsfähigkeit in allen Belangen, freie Vermögensverwaltung und ehrenhaftes Vorleben, 3. das Nichtbestehen einer aufrechten gesetzlichen Vertretung im Sinn des § 1034 ABGB, 4. der Abschluss eines Studiums des österreichischen Rechts (§ 6a), 5. die erfolgreiche Ablegung der Notariatsprüfung, 6. eine siebenjährige praktische Verwendung in der gesetzlichen Art und 7. dass der Bewerber das 64. Lebensjahr noch nicht vollendet hat.“
* **§ 6 Abs 2 NO:** „Von der Dauer der praktischen Verwendung im Sinn des Abs. 1 Z 6 sind mindestens drei Jahre als Notariatskandidat nach Ablegung der Notariatsprüfung zu verbringen. Die übrige Zeit kann als Notariatskandidat, Rechtspraktikant, Richteramtsanwärter, Richter, Staatsanwalt, Rechtsanwaltsanwärter, Rechtsanwalt, als rechtskundiger Beamter beim Bundesministerium für Justiz oder bei der Finanzprokuratur oder als rechtskundiger Angestellter der Österreichischen Notariatskammer, einer Notariatskammer oder der Versorgungsanstalt des österreichischen Notariates verbracht werden.“
* **§ 6 Abs 3 NO (Auszug):** „Auf die Dauer der praktischen Verwendung, die nicht zwingend als Notariatskandidat zu verbringen ist, sind anzurechnen: 1. […] bis zu einem Höchstausmaß von insgesamt einem Jahr; 2. […] bis zu einem Höchstausmaß von insgesamt einem Jahr; 3. […] bis zum Höchstausmaß von einem Jahr, […]; 4. […] insgesamt im Höchstausmaß von zwei Jahren, wobei pro Kind eine Anrechnung höchstens im Ausmaß von einem Jahr erfolgen kann.“
* **§ 6 Abs 5 NO:** „Erfüllt ein geeigneter Bewerber um die zu besetzende Stelle alle gesetzlichen Voraussetzungen mit Ausnahme der Dauer der praktischen Verwendung, so genügt zur Erlangung dieser Stelle eine praktische Verwendung in der Dauer von vier Jahren, wenn sonst kein geeigneter, allen gesetzlichen Voraussetzungen entsprechender Bewerber vorhanden ist. Von diesen vier Jahren müssen ohne Rücksicht auf den Zeitpunkt der Ablegung der Notariatsprüfung mindestens zwei Jahre als Notariatskandidat verbracht worden sein. Die übrige Zeit kann auch in einer anderen der im Abs. 2 angeführten Verwendungen verbracht worden sein. Nach Abs. 3 angerechnete Zeiten sind hiebei nicht zu berücksichtigen.“
* **§ 7 Abs 1 NO (Satz 1 und letzter Satz):** „Die Führung der Rechtsanwaltschaft oder eines besoldeten Staatsamtes, mit Ausnahme des Lehramtes, kann mit dem Amte des Notars nicht vereinigt werden. […] Keine Unvereinbarkeit liegt im Fall der Bekleidung eines Mandats einer gesetzgebenden Körperschaft vor.“
* **§ 7 Abs 2 NO:** „Auch ist dem Notare jedes Geschäft untersagt, welches an sich oder dessen fortgesetzter Betrieb mit der Ehre und Würde des Standes unvereinbar ist, oder durch welches das volle Vertrauen in seine Unparteilichkeit und in die Glaubwürdigkeit der von ihm ausgehenden Urkunden erschüttert werden könnte.“
* **§ 9 Abs 1 NO (Satz 1 und 2):** „Der Bundesminister für Justiz wird ermächtigt, durch Verordnung weitere Notarstellen zu errichten oder den Amtssitz von Notarstellen an einen anderen Ort zu verlegen, wenn dies zur ortsnahen Betreuung der Bevölkerung unter Bedachtnahme auf den Grundsatz der persönlichen Amtsausübung durch den Notar, insbesondere wegen einer wesentlichen Änderung der Gerichtsorganisation, der Bevölkerungszahl, der wirtschaftlichen oder der Verkehrsverhältnisse in dem in Betracht kommenden Gerichtsbezirk oder wegen einer wesentlichen Änderung des Wirkungskreises der Notare, erforderlich ist. Desgleichen wird der Bundesminister für Justiz ermächtigt, durch Verordnung bestehende Notarstellen aufzulassen, wenn sich die Verhältnisse entsprechend geändert haben.“
* **§ 9 Abs 2 NO:** „Vor der Vermehrung oder Verminderung der Zahl der Notarstellen und vor Verlegung des Amtssitzes an einen anderen Ort ist ein Gutachten der Notariatskammer einzuholen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NO §6"` (1 Treffer, ein Rechtssatz von 1952 zur Fassung vor den Novellen, nicht verwendet), `"NO §7"` (3 Treffer, alle gelesen) beim OGH.
* **OGH RS0071112:** Zu § 7 Abs 2: „Erfaßt lediglich Geschäfte außerhalb des Notaramtes, somit nicht Beglaubigungen.“ Das Modell kennt deshalb bei Abs 2 nur den Parameter (`geschaeftUntersagt`).
* **OGH RS0026334:** „Auf eine Tätigkeit des Notars im Rahmen des § 5 NO sind nicht die Bestimmungen des § 7 NO, sondern nur die der §§ 1299, 1300 ABGB anwendbar.“ (Nicht modelliert.)
* **OGH RS0142785:** „Die Berufstrennung zwischen Notaren und Rechtsanwälten in Österreich steht der Anerkennung der in Liechtenstein vorgenommenen Beglaubigung der Echtheit der Unterschrift auf Privaturkunden im Firmenbuchverfahren durch einen liechtensteinischen Notar, der als Rechtsanwalt in Österreich eingetragen ist, nicht entgegen.“ Das betrifft die Anerkennung ausländischer Beglaubigungen und liegt außerhalb des Modells.

## Befunde

* **Drei Jahre nach der Prüfung sind unverzichtbar:** Die Regelpraxis braucht mindestens 36 Monate als Notariatskandidat nach der Notariatsprüfung; die übrigen Monate bis 84 können auch aus anderen Verwendungen und Anrechnungen kommen (`regelpraxis_drei_jahre_nach_pruefung`).
* Die **vierjährige Ausnahme** des Abs 5 kennt keine Anrechnung nach Abs 3 (`ausnahme_ohne_anrechnung`) und gilt nur, wenn sonst kein Bewerber mit voller Praxis vorhanden ist (`ausnahme_nur_ohne_vollen_bewerber`). Die Anrechnung nach Abs 3 kann höchstens fünf Jahre ausmachen (`anrechenbar_hoechstens_60`).
* **Alter:** Das Modell liest „das 64. Lebensjahr noch nicht vollendet“ so, dass am 64. Geburtstag das Lebensjahr bereits vollendet ist (Lesart, siehe unten).
* Sätze, die nur Definitionen entfalten (ausgewiesen): `fehlt_nichts_iff`, `lehramt_nicht_unvereinbar`, `mandat_nicht_unvereinbar`, `verordnung_nur_mit_gutachten`.

## Annahmen und Lesarten

* Zeiten in vollen Monaten. Die Zeiten der Anrechnung nach Abs 3 sind Eingabe; das Modell rechnet nur die Höchstmaße der Ziffern 1 bis 4 (`anrechenbar`).
* **Alter (Abs 1 Z 7):** Der Wortlaut nennt keinen Stichtag; das Modell prüft am Tag der Ernennung oder Bewerbung (Parameter). **Lesart** (Issue-Kandidat): Das 64. Lebensjahr ist an dem Tag vollendet, der dem Geburtstag 64 Jahre später entspricht; für Geburten am 29. Februar gilt die Klemmregel (`Datum.plusJahre`, 28. Februar).
* **Höchstausmaße nach Abs 3:** Jede Ziffer hat ihr eigenes Höchstmaß (je zwölf Monate in Z 1 bis 3, 24 in Z 4); das Gesetz nennt kein gemeinsames Höchstmaß, das Modell auch nicht.
* **Ausnahme nach Abs 5** gilt „zur Erlangung dieser Stelle“; ob andere Bewerber „geeignet“ sind, ist Parameter.
* **Unvereinbarkeit:** Das Modell kennt die vier Fälle des Abs 1; alle anderen Tätigkeiten ergeben „nicht geregelt“, nicht „vereinbar“.

## Nicht modelliert

* Die Zulassung zur Notariatsprüfung, das Studium (§ 6a), die Bewerbung (§ 11), die Ernennung durch den Bundesminister, die Besetzung der Stelle, die Eignung und Reihung der Bewerber, die Wehr- und Zivildienstzeiten im Einzelnen (Abs 3 Z 2), die Anrechnung beschäftigungsloser Zeiten (Abs 3 Z 4) im Einzelnen, der Antrag auf Anrechnung binnen sechs Monaten (Abs 4), die Definition des besoldeten Staatsamtes in § 7 Abs 1 Z 1 bis 3 (nur als Wort), die Berufsbezeichnung (Abs 3), die Verordnung selbst.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NO.Ernennung

open AustrianLawLean.Grundlagen

/-! ## Praktische Verwendung (§ 6 Abs 1 Z 6, Abs 2, 3, 5 NO) -/

/-- Die praktische Verwendung eines Bewerbers in vollen Monaten, nach § 6 Abs 2 und 3 NO. -/
structure Praxis where
  /-- Als Notariatskandidat nach Ablegung der Notariatsprüfung. -/
  kandidatNachPruefung : Nat
  /-- Als Notariatskandidat vor Ablegung der Notariatsprüfung. -/
  kandidatVorPruefung : Nat
  /-- In einer anderen Verwendung des Abs 2 Satz 2 (Rechtspraktikant, Richter, Staatsanwalt, Rechtsanwalt usw.). -/
  andereVerwendung : Nat
  /-- Nach Abs 3 angerechnete Zeiten. -/
  angerechnet : Nat
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 6 und Abs 2 NO: Regelpraxis: sieben Jahre (84 Monate), davon mindestens drei Jahre (36 Monate) als Notariatskandidat nach der Notariatsprüfung. -/
def regelpraxis (p : Praxis) : Bool :=
  36 ≤ p.kandidatNachPruefung && 84 ≤ p.kandidatNachPruefung + p.kandidatVorPruefung + p.andereVerwendung + p.angerechnet

/-- § 6 Abs 5 NO: Ausnahmepraxis: vier Jahre (48 Monate), davon mindestens zwei Jahre (24 Monate) als Notariatskandidat ohne Rücksicht auf die Prüfung; angerechnete Zeiten zählen nicht. -/
def ausnahmepraxis (p : Praxis) : Bool :=
  24 ≤ p.kandidatNachPruefung + p.kandidatVorPruefung && 48 ≤ p.kandidatNachPruefung + p.kandidatVorPruefung + p.andereVerwendung

/-- Ergebnis der Prüfung der praktischen Verwendung. -/
inductive Praxisergebnis where
  /-- Die Regelpraxis nach Abs 1 Z 6 und Abs 2 ist erfüllt. -/
  | regelErfuellt
  /-- Nur die Ausnahme nach Abs 5 ist erfüllt: sie genügt „zur Erlangung dieser Stelle“, wenn sonst kein Bewerber mit voller Praxis vorhanden ist. -/
  | nurNachAbs5
  /-- Weder die Regelpraxis noch (bei Anwendbarkeit) die Ausnahme ist erfüllt. -/
  | nichtErfuellt
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 6, Abs 2 und 5 NO: Prüfung der praktischen Verwendung. `keinVollerBewerber`: Für die Stelle ist sonst kein geeigneter Bewerber vorhanden, der alle Voraussetzungen erfüllt. -/
def praxisergebnis (p : Praxis) (keinVollerBewerber : Bool) : Praxisergebnis :=
  if regelpraxis p then .regelErfuellt
  else if keinVollerBewerber && ausnahmepraxis p then .nurNachAbs5
  else .nichtErfuellt

/-- § 6 Abs 3 Z 1 bis 4 NO: Höchstens anrechenbare Monate: je höchstens zwölf Monate für Z 1 (Auslands- und andere Verwendungen), Z 2 (Wehr- und Zivildienst) und Z 3 (weitere universitäre Ausbildung);
    Z 4 (beschäftigungslose Zeiten und Teilzeit) insgesamt höchstens 24 Monate, je Kind höchstens zwölf Monate (`kinder`: die Monate je Kind). -/
def anrechenbar (z1 z2 z3 : Nat) (kinder : List Nat) : Nat :=
  min z1 12 + min z2 12 + min z3 12 + min 24 (kinder.map (fun m => min m 12)).sum

/-- Befund: Die Anrechnung nach Abs 3 ergibt höchstens 60 Monate (fünf Jahre). -/
theorem anrechenbar_hoechstens_60 (z1 z2 z3 : Nat) (kinder : List Nat) : anrechenbar z1 z2 z3 kinder ≤ 60 := by
  unfold anrechenbar
  omega

/-- Befund: Die Regelpraxis verlangt mindestens 36 Monate als Notariatskandidat nach der Prüfung, wie viele andere Zeiten auch vorliegen. -/
theorem regelpraxis_drei_jahre_nach_pruefung (p : Praxis) (h : p.kandidatNachPruefung < 36) : regelpraxis p = false := by
  unfold regelpraxis
  have : ¬ (36 ≤ p.kandidatNachPruefung) := by omega
  simp [this]

/-- Befund: Auf die Ausnahme nach Abs 5 wirkt eine Anrechnung nach Abs 3 nicht. -/
theorem ausnahme_ohne_anrechnung (p : Praxis) (n : Nat) : ausnahmepraxis { p with angerechnet := n } = ausnahmepraxis p := by
  rfl

/-- Befund: Ist ein anderer Bewerber mit voller Praxis vorhanden, ergibt sich die Ausnahme nie. -/
theorem ausnahme_nur_ohne_vollen_bewerber (p : Praxis) : praxisergebnis p false ≠ .nurNachAbs5 := by
  unfold praxisergebnis
  split <;> simp

/-! ## Voraussetzungen der Ernennung (§ 6 Abs 1 NO) -/

/-- Die sieben Voraussetzungen des § 6 Abs 1 NO. -/
inductive Voraussetzung where
  /-- Z 1: Staatsangehörigkeit eines EU-, EWR-Staates oder der Schweiz. -/
  | staatsangehoerigkeit
  /-- Z 2: Geschäftsfähigkeit, freie Vermögensverwaltung, ehrenhaftes Vorleben. -/
  | persoenlicheEignung
  /-- Z 3: Nichtbestehen einer gesetzlichen Vertretung (§ 1034 ABGB). -/
  | keineGesetzlicheVertretung
  /-- Z 4: Studium des österreichischen Rechts. -/
  | studium
  /-- Z 5: Notariatsprüfung. -/
  | notariatspruefung
  /-- Z 6: siebenjährige praktische Verwendung. -/
  | praxis
  /-- Z 7: das 64. Lebensjahr noch nicht vollendet. -/
  | alter
  deriving DecidableEq, Repr

/-- Alle sieben Voraussetzungen in der Reihenfolge des Gesetzes. -/
def alleVoraussetzungen : List Voraussetzung :=
  [.staatsangehoerigkeit, .persoenlicheEignung, .keineGesetzlicheVertretung, .studium, .notariatspruefung, .praxis, .alter]

/-- § 6 Abs 1 Z 7 NO (**Lesart**, siehe Dateikopf): Das 64. Lebensjahr ist am Stichtag noch nicht vollendet, wenn der Stichtag vor dem Tag liegt, der dem Geburtstag 64 Jahre später entspricht. -/
def jungGenug (geburt stichtag : Datum) : Bool := stichtag.lt (geburt.plusJahre 64)

/-- Ein Bewerber um eine Notarstelle. -/
structure Bewerber where
  /-- Z 1. -/
  staatsangehoerigkeitOk : Bool
  /-- Z 2 (Wertung, Parameter). -/
  persoenlichGeeignet : Bool
  /-- Z 3. -/
  ohneGesetzlicheVertretung : Bool
  /-- Z 4. -/
  studiumAbgeschlossen : Bool
  /-- Z 5. -/
  pruefungBestanden : Bool
  /-- Z 6: die Praxis. -/
  praxis : Praxis
  /-- Geburtsdatum für Z 7. -/
  geburt : Datum
  deriving DecidableEq, Repr

/-- Nicht erfüllte Voraussetzungen des Abs 1 für einen Bewerber am `stichtag`; bei der Praxis ist die Ausnahme nach Abs 5 nur mit `keinVollerBewerber` zu berücksichtigen. -/
def fehlendeVoraussetzungen (b : Bewerber) (stichtag : Datum) (keinVollerBewerber : Bool) : List Voraussetzung :=
  alleVoraussetzungen.filter (fun v =>
    match v with
    | .staatsangehoerigkeit => !b.staatsangehoerigkeitOk
    | .persoenlicheEignung => !b.persoenlichGeeignet
    | .keineGesetzlicheVertretung => !b.ohneGesetzlicheVertretung
    | .studium => !b.studiumAbgeschlossen
    | .notariatspruefung => !b.pruefungBestanden
    | .praxis => praxisergebnis b.praxis keinVollerBewerber == .nichtErfuellt
    | .alter => !jungGenug b.geburt stichtag)

/-- (ausgewiesen: entfaltet `fehlendeVoraussetzungen`) Es fehlt nichts genau dann, wenn für jede Voraussetzung die zugehörige Prüfung besteht. -/
theorem fehlt_nichts_iff (b : Bewerber) (s : Datum) (k : Bool) :
    fehlendeVoraussetzungen b s k = [] ↔
      (b.staatsangehoerigkeitOk = true ∧ b.persoenlichGeeignet = true ∧ b.ohneGesetzlicheVertretung = true ∧
       b.studiumAbgeschlossen = true ∧ b.pruefungBestanden = true ∧ praxisergebnis b.praxis k ≠ .nichtErfuellt ∧
       jungGenug b.geburt s = true) := by
  simp [fehlendeVoraussetzungen, alleVoraussetzungen, List.filter_eq_nil_iff]

/-! ## Unvereinbarkeit (§ 7 NO) -/

/-- Tätigkeiten, die § 7 Abs 1 NO anspricht. -/
inductive Taetigkeit where
  /-- Die Führung der Rechtsanwaltschaft. -/
  | rechtsanwaltschaft
  /-- Ein besoldetes Staatsamt im Sinn des Abs 1 Z 1 bis 3. -/
  | besoldetesStaatsamt
  /-- Das Lehramt. -/
  | lehramt
  /-- Ein Mandat einer gesetzgebenden Körperschaft. -/
  | mandatGesetzgebendeKoerperschaft
  /-- Jede andere Tätigkeit. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ergebnis nach § 7 Abs 1 NO. -/
inductive Vereinbarkeit where
  /-- Kann mit dem Amt des Notars „nicht vereinigt werden“. -/
  | unvereinbar
  /-- Nach Abs 1 keine Unvereinbarkeit (Lehramt, Mandat); Abs 2 bleibt unberührt. -/
  | keineUnvereinbarkeitNachAbs1
  /-- Von Abs 1 nicht geregelt. -/
  | nichtGeregeltInAbs1
  deriving DecidableEq, Repr

/-- § 7 Abs 1 NO: Vereinbarkeit einer Tätigkeit mit dem Amt des Notars. -/
def vereinbarkeit : Taetigkeit → Vereinbarkeit
  | .rechtsanwaltschaft => .unvereinbar
  | .besoldetesStaatsamt => .unvereinbar
  | .lehramt => .keineUnvereinbarkeitNachAbs1
  | .mandatGesetzgebendeKoerperschaft => .keineUnvereinbarkeitNachAbs1
  | .sonstige => .nichtGeregeltInAbs1

/-- (ausgewiesen: entfaltet `vereinbarkeit`) Das Lehramt ist nach Abs 1 nicht unvereinbar. -/
theorem lehramt_nicht_unvereinbar : vereinbarkeit .lehramt = .keineUnvereinbarkeitNachAbs1 := by decide

/-- (ausgewiesen: entfaltet `vereinbarkeit`) Ein Mandat einer gesetzgebenden Körperschaft ist nach Abs 1 nicht unvereinbar. -/
theorem mandat_nicht_unvereinbar : vereinbarkeit .mandatGesetzgebendeKoerperschaft = .keineUnvereinbarkeitNachAbs1 := by decide

/-- § 7 Abs 2 NO: Ein Geschäft außerhalb des Notaramtes ist untersagt, wenn es mit der Ehre und Würde des Standes unvereinbar ist oder das Vertrauen in die Unparteilichkeit und Glaubwürdigkeit erschüttern könnte (beides Wertungen, Parameter). -/
def geschaeftUntersagt (standesunvereinbar vertrauenserschuetternd : Bool) : Bool := standesunvereinbar || vertrauenserschuetternd

/-! ## Amtssitz und Notarstellen (§ 9 NO) -/

/-- Maßnahme nach § 9 NO. -/
inductive Massnahme where
  /-- Weitere Notarstellen errichten (Abs 1 Satz 1). -/
  | errichten
  /-- Den Amtssitz an einen anderen Ort verlegen (Abs 1 Satz 1). -/
  | verlegen
  /-- Bestehende Notarstellen auflassen (Abs 1 Satz 2). -/
  | auflassen
  deriving DecidableEq, Repr

/-- Lage der Verordnung nach § 9 NO. -/
inductive Verordnungslage where
  /-- Die Verordnung ist nach Abs 1 und 2 erlassbar (Voraussetzung gegeben, Gutachten eingeholt). -/
  | erlassbar
  /-- Die Voraussetzung des Abs 1 liegt nicht vor (nicht erforderlich bzw. Verhältnisse nicht geändert). -/
  | voraussetzungFehlt
  /-- Das Gutachten der Notariatskammer nach Abs 2 fehlt. -/
  | gutachtenFehlt
  deriving DecidableEq, Repr

/-- § 9 NO: Eine Verordnung zur Errichtung, Verlegung oder Auflassung ist erlassbar, wenn die Voraussetzung des Abs 1 gegeben ist (errichten und verlegen: „erforderlich“ zur ortsnahen Betreuung; auflassen: Verhältnisse entsprechend geändert) und vor der Vermehrung oder Verminderung
    der Zahl der Notarstellen oder der Verlegung des Amtssitzes das Gutachten der Notariatskammer eingeholt wurde (Abs 2). -/
def verordnungslage (_m : Massnahme) (voraussetzungGegeben gutachtenEingeholt : Bool) : Verordnungslage :=
  if !voraussetzungGegeben then .voraussetzungFehlt else if !gutachtenEingeholt then .gutachtenFehlt else .erlassbar

/-- (ausgewiesen: entfaltet `verordnungslage`) Ohne Gutachten der Notariatskammer ist die Verordnung bei gegebener Voraussetzung nie erlassbar. -/
theorem verordnung_nur_mit_gutachten (m : Massnahme) : verordnungslage m true false = .gutachtenFehlt := by
  cases m <;> decide

example :
    regelpraxis ⟨36, 30, 6, 12⟩ = true ∧ regelpraxis ⟨35, 40, 20, 12⟩ = false ∧ regelpraxis ⟨36, 30, 6, 11⟩ = false := by
  decide

example :
    praxisergebnis ⟨36, 30, 6, 12⟩ false = .regelErfuellt ∧ praxisergebnis ⟨12, 12, 24, 0⟩ true = .nurNachAbs5 ∧
    praxisergebnis ⟨12, 12, 24, 0⟩ false = .nichtErfuellt ∧ praxisergebnis ⟨12, 8, 24, 40⟩ true = .nichtErfuellt := by
  decide

example :
    anrechenbar 20 6 0 [12, 12, 12] = 12 + 6 + 0 + 24 ∧ anrechenbar 0 0 0 [] = 0 ∧ anrechenbar 12 12 12 [12, 12] = 60 := by
  decide

/-- Geburt am 15. März 1963: Am 14. März 2027 ist das 64. Lebensjahr noch nicht vollendet, am 15. März 2027 schon. -/
example : jungGenug ⟨1963, 3, 15⟩ ⟨2027, 3, 14⟩ = true ∧ jungGenug ⟨1963, 3, 15⟩ ⟨2027, 3, 15⟩ = false := by decide

example :
    fehlendeVoraussetzungen ⟨true, true, true, true, true, ⟨36, 30, 6, 12⟩, ⟨1980, 5, 5⟩⟩ ⟨2027, 1, 15⟩ false = [] ∧
    fehlendeVoraussetzungen ⟨true, true, true, true, false, ⟨30, 30, 6, 12⟩, ⟨1960, 5, 5⟩⟩ ⟨2027, 1, 15⟩ false =
      [.notariatspruefung, .praxis, .alter] := by
  decide

example :
    vereinbarkeit .rechtsanwaltschaft = .unvereinbar ∧ vereinbarkeit .sonstige = .nichtGeregeltInAbs1 ∧
    geschaeftUntersagt false false = false ∧ geschaeftUntersagt true false = true := by
  decide

example :
    verordnungslage .errichten true true = .erlassbar ∧ verordnungslage .verlegen false true = .voraussetzungFehlt ∧
    verordnungslage .auflassen true false = .gutachtenFehlt := by
  decide

end AustrianLawLean.NO.Ernennung
