/-!
# Geschäftsführer: Bestellung, Vertretung, Haftung (§§ 15, 18, 20, 25 GmbHG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. GmbHG § 15 (`NOR40258362`), § 18
(`NOR40070212`), § 20 (`NOR12023007`), § 25 (`NOR40173820`).

Zitate:
* **§ 15 Abs 1 GmbHG:** „Die Gesellschaft muß einen oder mehrere Geschäftsführer haben. Zu
  Geschäftsführern können nur physische, handlungsfähige Personen bestellt werden. Die Bestellung
  erfolgt durch Beschluß der Gesellschafter.“
* **§ 15 Abs 1a GmbHG:** „Geschäftsführer darf nicht sein, wer von einem inländischen Gericht
  rechtskräftig zu einer mehr als sechsmonatigen Freiheitsstrafe verurteilt worden ist, sofern die
  Verurteilung ausschließlich oder auch wegen zumindest einer der folgenden strafbaren Handlungen
  erfolgt ist (Disqualifikation): Betrug (§ 146 StGB), Untreue (§ 153 StGB), […] Die Rechtsfolge der
  Disqualifikation endet drei Jahre nach Rechtskraft der Verurteilung.“
* **§ 18 Abs 1 und 2 GmbHG:** „Die Gesellschaft wird durch die Geschäftsführer gerichtlich und
  außergerichtlich vertreten. (2) Zu Willenserklärungen, insbesondere zur Zeichnung der Geschäftsführer
  für die Gesellschaft bedarf es der Mitwirkung sämtlicher Geschäftsführer, wenn im
  Gesellschaftsvertrage nicht etwas anderes bestimmt ist.“
* **§ 18 Abs 3 GmbHG:** „Der Gesellschaftsvertrag kann, wenn mehrere Geschäftsführer vorhanden sind,
  zur Vertretung der Gesellschaft auch einen Geschäftsführer in Gemeinschaft mit einem Prokuristen,
  der zur Mitzeichnung der Firma berechtigt ist (§ 48 Abs. 2 UGB), berufen.“
* **§ 20 GmbHG:** „(1) Die Geschäftsführer sind der Gesellschaft gegenüber verpflichtet, alle
  Beschränkungen einzuhalten, die in dem Gesellschaftsvertrage, durch Beschluß der Gesellschafter oder
  in einer für die Geschäftsführer verbindlichen Anordnung des Aufsichtsrates für den Umfang ihrer
  Befugnis, die Gesellschaft zu vertreten, festgesetzt sind. (2) Gegen dritte Personen hat eine
  Beschränkung der Vertretungsbefugnis jedoch keine rechtliche Wirkung.“
* **§ 25 Abs 1 GmbHG:** „Die Geschäftsführer sind der Gesellschaft gegenüber verpflichtet, bei ihrer
  Geschäftsführung die Sorgfalt eines ordentlichen Geschäftsmannes anzuwenden.“
* **§ 25 Abs 1a GmbHG:** „Ein Geschäftsführer handelt jedenfalls im Einklang mit der Sorgfalt eines
  ordentlichen Geschäftsmannes, wenn er sich bei einer unternehmerischen Entscheidung nicht von
  sachfremden Interessen leiten lässt und auf der Grundlage angemessener Information annehmen darf,
  zum Wohle der Gesellschaft zu handeln.“
* **§ 25 Abs 2 und 3 GmbHG:** „Geschäftsführer, die ihre Obliegenheiten verletzen, haften der
  Gesellschaft zur ungeteilten Hand für den daraus entstandenen Schaden. (3) Insbesondere sind sie zum
  Ersatze verpflichtet, wenn 1. gegen die Vorschriften dieses Gesetzes oder des Gesellschaftsvertrages
  Gesellschaftsvermögen verteilt wird, namentlich Stammeinlagen oder Nachschüsse an Gesellschafter
  gänzlich oder teilweise zurückgegeben, Zinsen oder Gewinnanteile ausgezahlt, […] 2. nach dem
  Zeitpunkte, in dem sie die Eröffnung des Insolvenzverfahrens zu begehren verpflichtet waren,
  Zahlungen geleistet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene zitiert.

## Befunde

* **Gesamtvertretung ist der Normalfall (`gesamtvertretung_ist_standard`):** Ohne abweichende Regel
  im Gesellschaftsvertrag müssen bei zwei Geschäftsführern beide mitwirken; eine Einzelvertretung muss
  im Vertrag stehen.
* **Beschränkungen wirken nur nach innen (`beschraenkung_nur_innen`):** Überschreitet ein
  Geschäftsführer eine Beschränkung, ist das Geschäft nach außen wirksam und er verletzt seine Pflicht
  gegenüber der Gesellschaft (§ 20 Abs 1 und 2).
* **Der sichere Hafen schützt nicht bei Ausschüttung und Zahlung nach Insolvenzreife
  (`ausschuettung_nie_sorgfaltsgemaess`):** § 25 Abs 3 Z 1 und 2 führen zur Ersatzpflicht, die
  Business Judgment Rule des Abs 1a greift dann nicht. Bei der Zahlung nach Insolvenzreife gilt das
  nach OGH RS0131906 nicht für sorgfaltsgemäße Zahlungen (`zahlungNachInsolvenzreife true`); siehe
  `IO.InsolvenzGmbH` und dort `## Spannungen`.

**Annahmen:** Die Disqualifikation endet im Modell nach 36 ganzen Monaten ab Rechtskraft; ob eine
konkrete Straftat zum Katalog des § 15 Abs 1a gehört, ist ein Parameter. Ob eine Entscheidung auf
„angemessener Information“ beruht, ist ein Parameter (unbestimmter Rechtsbegriff).

## Nicht modelliert

* Verurteilung durch ein ausländisches Gericht wegen einer vergleichbaren Tat (§ 15 Abs 1b: gilt wie
  Abs 1a; im Modell nur über den Parameter `katalogtat`, den der Aufrufer setzt).
* Bestellung im Gesellschaftsvertrag (§ 15 Abs 1 Satz 4, Abs 2, 3), Abberufung (§ 16), Eintragung, die
  Vertretung bei Insichgeschäften (§ 18 Abs 5), passive Vertretung (§ 18 Abs 4).
* Verjährung (§ 25 Abs 6), Verzicht und Vergleich (§ 25 Abs 7 mit § 10 Abs 6), Haftung nach § 25
  Abs 4 und 5, Innenhaftung gegenüber Gesellschaftern, Haftung gegenüber Dritten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GmbHG.Organe

/-- Eine Person, die als Geschäftsführer bestellt werden soll (§ 15 Abs 1 und 1a). -/
structure Person where
  /-- Physische Person (§ 15 Abs 1 Satz 2). -/
  physisch : Bool
  /-- Handlungsfähig (§ 15 Abs 1 Satz 2). -/
  handlungsfaehig : Bool
  /-- Rechtskräftige Verurteilung zu mehr als sechs Monaten Freiheitsstrafe. -/
  verurteiltUeber6Monate : Bool := false
  /-- Wegen einer Straftat des Katalogs in § 15 Abs 1a (Parameter). -/
  katalogtat : Bool := false
  /-- Ganze Monate seit Rechtskraft der Verurteilung. -/
  monateSeitRechtskraft : Nat := 0
  deriving DecidableEq, Repr

/-- § 15 Abs 1a: Disqualifiziert, wer wegen einer Katalogtat zu mehr als sechs Monaten verurteilt
    wurde, bis drei Jahre nach Rechtskraft. -/
def disqualifiziert (p : Person) : Bool :=
  p.verurteiltUeber6Monate && p.katalogtat && decide (p.monateSeitRechtskraft < 36)

/-- § 15 Abs 1 und 1a: Zum Geschäftsführer kann bestellt werden, wer physisch und handlungsfähig und
    nicht disqualifiziert ist. -/
def kannGeschaeftsfuehrerSein (p : Person) : Bool :=
  p.physisch && p.handlungsfaehig && !disqualifiziert p

/-- Vertretungsregel des Gesellschaftsvertrags. -/
inductive Vertretung where
  /-- § 18 Abs 2: alle Geschäftsführer gemeinsam (Regelfall, wenn der Vertrag nichts anderes sagt). -/
  | gesamt
  /-- Der Gesellschaftsvertrag erlaubt Einzelvertretung (§ 18 Abs 2 letzter Halbsatz). -/
  | einzel
  /-- § 18 Abs 3: ein Geschäftsführer gemeinsam mit einem zeichnungsberechtigten Prokuristen. -/
  | mitProkurist
  deriving DecidableEq, Repr

/-- Ist eine Willenserklärung wirksam abgegeben? `anzahl`: Geschäftsführer, `mitwirkend`: wie viele
    unterschreiben, `prokurist`: ein zeichnungsberechtigter Prokurist unterschreibt mit. -/
def wirksamVertreten (v : Vertretung) (anzahl mitwirkend : Nat) (prokurist : Bool) : Bool :=
  match v with
  | .gesamt => decide (0 < anzahl) && decide (anzahl ≤ mitwirkend)
  | .einzel => decide (0 < mitwirkend)
  | .mitProkurist => decide (1 < anzahl) && decide (0 < mitwirkend) && prokurist

/-- Folge der Überschreitung einer Beschränkung der Vertretungsbefugnis (§ 20). -/
inductive Wirkung where
  /-- Nach außen wirksam (§ 20 Abs 2), nach innen eine Pflichtverletzung (§ 20 Abs 1). -/
  | aussenWirksamInnenPflichtverletzung
  /-- Keine Beschränkung verletzt. -/
  | keineVerletzung
  deriving DecidableEq, Repr

/-- § 20: Wirkung eines Geschäfts, das eine Beschränkung überschreitet. Nach außen immer wirksam. -/
def ueberschreitung (beschraenkungVerletzt : Bool) : Wirkung :=
  if beschraenkungVerletzt then .aussenWirksamInnenPflichtverletzung else .keineVerletzung

/-- Dem Dritten gegenüber wirkt die Beschränkung nie (§ 20 Abs 2): das Geschäft ist wirksam. -/
def aussenWirksam (_beschraenkungVerletzt : Bool) : Bool := true

/-- Handlungen eines Geschäftsführers, soweit § 25 sie unterscheidet. -/
inductive Handlung where
  /-- Unternehmerische Entscheidung (§ 25 Abs 1a): `sachfremd`: von sachfremden Interessen geleitet;
      `angemesseneInfo`: auf angemessener Informationsgrundlage. -/
  | unternehmerischeEntscheidung (sachfremd angemesseneInfo : Bool)
  /-- Vermögensverteilung entgegen Gesetz oder Gesellschaftsvertrag (§ 25 Abs 3 Z 1). -/
  | ausschuettungEntgegenGesetz
  /-- Zahlung nach Eintritt der materiellen Insolvenz (§ 25 Abs 3 Z 2 mit OGH RS0131905);
      `sorgfaltsgemaess`: Zahlung, die auch danach mit der Sorgfalt eines ordentlichen Geschäftsleiters
      vereinbar ist (OGH RS0131906, etwa Zahlung an Aussonderungsberechtigte oder zur
      Fortführung notwendig; siehe `IO.InsolvenzGmbH`). -/
  | zahlungNachInsolvenzreife (sorgfaltsgemaess : Bool)
  deriving DecidableEq, Repr

/-- Sorgfaltsbefund. -/
inductive Sorgfalt where
  /-- § 25 Abs 1a: jedenfalls im Einklang mit der Sorgfalt. -/
  | jedenfallsSorgfaltsgemaess
  /-- Nach § 25 Abs 1 zu beurteilen (unbestimmter Rechtsbegriff, vom Modell nicht entschieden). -/
  | offenNachAbs1
  /-- § 25 Abs 3: Ersatzpflicht (zur ungeteilten Hand, Abs 2). -/
  | ersatzpflichtig
  /-- Keine Ersatzpflicht nach Abs 3 Z 2, weil die Zahlung sorgfaltsgemäß war (RS0131906). -/
  | nichtErsatzpflichtig
  deriving DecidableEq, Repr

/-- Sorgfaltsbefund nach § 25. Der sichere Hafen des Abs 1a sagt nie „pflichtwidrig“, sondern nur
    „jedenfalls sorgfaltsgemäß“; sonst bleibt die Frage offen. -/
def sorgfalt : Handlung → Sorgfalt
  | .unternehmerischeEntscheidung sachfremd info =>
      if !sachfremd && info then .jedenfallsSorgfaltsgemaess else .offenNachAbs1
  | .ausschuettungEntgegenGesetz => .ersatzpflichtig
  | .zahlungNachInsolvenzreife ausnahme => if ausnahme then .nichtErsatzpflichtig else .ersatzpflichtig

/-! ## Sätze und Beispiele -/

/-- Unbescholtene, physische, handlungsfähige Person. -/
def unbescholten : Person := { physisch := true, handlungsfaehig := true }

/-- Wegen Betrugs zu acht Monaten verurteilt, vor `m` Monaten rechtskräftig. -/
def verurteilt (m : Nat) : Person :=
  { unbescholten with verurteiltUeber6Monate := true, katalogtat := true, monateSeitRechtskraft := m }

/-- Beispiele: Wer verurteilt wurde (Betrug, 8 Monate, vor 12 Monaten), ist disqualifiziert; nach
    36 Monaten nicht mehr; eine juristische Person kann nie Geschäftsführerin sein. -/
theorem geschaeftsfuehrer_beispiele :
    kannGeschaeftsfuehrerSein unbescholten = true ∧
    kannGeschaeftsfuehrerSein (verurteilt 12) = false ∧
    kannGeschaeftsfuehrerSein (verurteilt 36) = true ∧
    kannGeschaeftsfuehrerSein { unbescholten with physisch := false } = false := by
  decide

/-- Befund (§ 18 Abs 2): Bei zwei Geschäftsführern genügt eine Unterschrift nur bei Einzelvertretung;
    der Regelfall ist die Gesamtvertretung. -/
theorem gesamtvertretung_ist_standard :
    wirksamVertreten .gesamt 2 1 false = false ∧ wirksamVertreten .gesamt 2 2 false = true ∧
    wirksamVertreten .einzel 2 1 false = true ∧
    wirksamVertreten .mitProkurist 2 1 true = true ∧ wirksamVertreten .mitProkurist 2 1 false = false := by
  decide

/-- Hilfssatz: Mehr Unterschriften schaden nie. -/
theorem vertretung_monoton (v : Vertretung) (n m m' : Nat) (p : Bool) (h : m ≤ m')
    (hv : wirksamVertreten v n m p = true) : wirksamVertreten v n m' p = true := by
  cases v <;> simp_all [wirksamVertreten] <;> omega

/-- Befund (§ 20): Eine überschrittene Beschränkung wirkt nach außen nie. -/
theorem beschraenkung_nur_innen :
    (∀ b, aussenWirksam b = true) ∧
    ueberschreitung true = .aussenWirksamInnenPflichtverletzung ∧
    ueberschreitung false = .keineVerletzung := by
  exact ⟨fun _ => rfl, rfl, rfl⟩

/-- Befund (§ 25): Ausschüttung entgegen dem Gesetz und Zahlung nach Insolvenzreife (außer der
    sorgfaltsgemäßen nach RS0131906) sind nie „jedenfalls sorgfaltsgemäß“; bei unternehmerischen Entscheidungen gibt es sowohl den sicheren Hafen
    als auch die offene Beurteilung. -/
theorem ausschuettung_nie_sorgfaltsgemaess :
    sorgfalt .ausschuettungEntgegenGesetz = .ersatzpflichtig ∧
    sorgfalt (.zahlungNachInsolvenzreife false) = .ersatzpflichtig ∧
    sorgfalt (.zahlungNachInsolvenzreife true) = .nichtErsatzpflichtig ∧
    sorgfalt (.unternehmerischeEntscheidung false true) = .jedenfallsSorgfaltsgemaess ∧
    sorgfalt (.unternehmerischeEntscheidung true true) = .offenNachAbs1 ∧
    sorgfalt (.unternehmerischeEntscheidung false false) = .offenNachAbs1 := by
  decide

end AustrianLawLean.GmbHG.Organe
