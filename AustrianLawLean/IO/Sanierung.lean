import AustrianLawLean.IO.Insolvenzgruende

/-!
# Sanierungsplan und Sanierungsverfahren mit Eigenverwaltung (§§ 140 bis 148, 167, 169, 170 IO)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. IO § 140 (`NOR40117962`), § 141 (`NOR40117963`),
§ 143 (`NOR40236978`), § 147 (`NOR40117970`), § 148 (`NOR40117971`), § 167 (`NOR40118001`), § 169
(`NOR40118003`), § 170 (`NOR40118004`).

Zitate:
* **§ 140 Abs 1 IO:** „Der Schuldner kann bereits zugleich mit dem Antrag auf Eröffnung des
  Insolvenzverfahrens oder danach bis zur Aufhebung des Insolvenzverfahrens den Abschluss eines
  Sanierungsplans beantragen.“
* **§ 141 Abs 1 IO:** „Den Insolvenzgläubigern muss angeboten werden, die Quote innerhalb von längstens
  zwei Jahren vom Tag der Annahme des Sanierungsplans zu zahlen. Die Quote hat mindestens 20 % der
  Forderungen zu betragen. Natürliche Personen, die kein Unternehmen betreiben, können eine Zahlungsfrist
  von über zwei Jahren in Anspruch nehmen; diese Zahlungsfrist darf jedoch fünf Jahre nicht übersteigen.“
* **§ 141 Abs 2 IO:** „Der Antrag ist unzulässig: 1. solange der Schuldner flüchtig ist; 2. wenn der
  Schuldner nach Eintritt der Zahlungsunfähigkeit wegen betrügerischer Krida rechtskräftig verurteilt
  worden ist; 3. solange der Schuldner trotz Auftrag das Vermögensverzeichnis nicht vorgelegt und nicht
  vor dem Insolvenzgericht unterfertigt hat; 4. wenn der Inhalt des Vorschlags gegen die §§ 149 bis 151
  oder gegen zwingende Rechtsvorschriften verstößt; 5. wenn der Schuldner den Sanierungsplan
  missbräuchlich vorschlägt, insbesondere wenn der Antrag offenbar Verschleppungszwecken dient; 6. wenn
  die Erfüllung des Sanierungsplans offensichtlich nicht möglich sein wird, wobei Forderungen aus
  Eigenkapital ersetzenden Leistungen nicht zu berücksichtigen sind.“
* **§ 141 Abs 3 IO:** „Ist der Schuldner eine juristische Person, so ist Abs. 2 mit der Besonderheit
  anzuwenden, dass 1. die Voraussetzungen des Abs. 2 Z 1 und 3 auf alle organschaftlichen Vertreter
  zutreffen müssen und 2. die Voraussetzung des Abs. 2 Z 2 auf zumindest einen der organschaftlichen
  Vertreter zutreffen muss.“
* **§ 143 Abs 1 IO:** „Gläubigern, deren Rechte durch den Inhalt des Sanierungsplans keinen Abbruch
  erleiden, gebührt kein Stimmrecht.“
* **§ 147 Abs 1 Satz 1 IO:** „Zur Annahme des Sanierungsplans ist erforderlich, dass die Mehrheit der bei
  der Tagsatzung anwesenden stimmberechtigten Insolvenzgläubiger dem Antrag zustimmt und dass die
  Gesamtsumme der Forderungen der zustimmenden Insolvenzgläubiger mehr als die Hälfte der Gesamtsumme der
  Forderungen der bei der Tagsatzung anwesenden stimmberechtigten Insolvenzgläubiger beträgt.“
* **§ 147 Abs 2 IO:** „Wird nur eine der Mehrheiten erreicht, so kann der Schuldner bis zum Schluss der
  Tagsatzung begehren, dass bei einer neuerlichen Tagsatzung abermals abgestimmt wird.“
* **§ 148 Satz 1 IO:** „Die nahen Angehörigen des Schuldners (§ 32) sowie Rechtsnachfolger, die deren
  Forderungen nicht früher als sechs Monate vor der Eröffnung des Insolvenzverfahrens erworben haben,
  werden bei Berechnung der Mehrheit der Insolvenzgläubiger und deren Forderungen bei Berechnung der
  Gesamtsumme der Forderungen nur mitgezählt, wenn sie gegen den Vorschlag stimmen.“
* **§ 167 Abs 1 und 2 IO:** „Das Insolvenzverfahren ist als Sanierungsverfahren zu bezeichnen, wenn der
  Schuldner 1. dessen Eröffnung sowie 2. unter Anschluss eines zulässigen Sanierungsplans die Annahme
  eines Sanierungsplans beantragt und dieser Antrag vom Gericht nicht zugleich mit der Eröffnung des
  Insolvenzverfahrens zurückgewiesen wird.“ „Das Sanierungsverfahren kann auch bei drohender
  Zahlungsunfähigkeit eröffnet werden, jedoch nicht während eines Konkursverfahrens über das Vermögen des
  Schuldners.“
* **§ 167 Abs 3 IO:** „Die Bezeichnung ist auf Konkursverfahren abzuändern, wenn 1. der
  Insolvenzverwalter angezeigt hat, dass die Insolvenzmasse nicht ausreicht, um die Masseforderungen zu
  erfüllen, oder 2. der Schuldner den Sanierungsplanantrag zurückzieht oder das Gericht den Antrag
  zurückweist oder 3. der Sanierungsplan in der Sanierungsplantagsatzung abgelehnt und die Tagsatzung
  nicht erstreckt wurde oder 4. dem Sanierungsplan vom Gericht die Bestätigung versagt wurde.“
* **§ 169 Abs 1 IO** (Auszug): „Im Sanierungsverfahren steht dem Schuldner die Verwaltung der
  Insolvenzmasse unter Aufsicht eines Insolvenzverwalters (Sanierungsverwalters) nach den Bestimmungen
  des Vierten Teils zu (Eigenverwaltung), wenn er vor dessen Eröffnung 1. folgende Urkunden vorgelegt
  hat: a) einen Sanierungsplan, in dem den Insolvenzgläubigern angeboten wird, innerhalb von längstens
  zwei Jahren vom Tag der Annahme des Sanierungsplans mindestens 30% der Forderungen zu zahlen; b) ein
  genaues Vermögensverzeichnis; c) eine aktuelle und vollständige Übersicht über den Vermögens- und
  Schuldenstand“ […] „(Status); d) eine Gegenüberstellung der voraussichtlichen Einnahmen und Ausgaben für
  die folgenden 90 Tage“ […] „(Finanzplan), und e) ein Verzeichnis der nach §§ 75 und 145 Abs. 2 zu
  Verständigenden sowie 2. der Antrag folgende Angaben enthält: a) darüber, wie die zur Erfüllung des
  Sanierungsplans nötigen Mittel aufgebracht werden sollen, b) über die Anzahl der Beschäftigten und über
  deren im Unternehmen errichteten Organe und c) über die zur Erfüllung des Sanierungsplans nötigen
  Reorganisationsmaßnahmen, insbesondere Finanzierungsmaßnahmen.“
* **§ 169 Abs 5 IO:** „Fehlt im Antrag das gesetzlich vorgeschriebene Vorbringen oder sind ihm nicht alle
  vorgeschriebenen Urkunden angeschlossen, so ist der Schriftsatz zur Verbesserung zurückzustellen. Wird
  der Antrag nicht fristgerecht verbessert, so ist das Sanierungsverfahren nach dem Dritten Teil oder der
  Konkurs zu eröffnen.“
* **§ 170 Abs 1 IO:** „Das Gericht hat dem Schuldner die Eigenverwaltung zu entziehen und einen
  Masseverwalter zu bestellen, wenn 1. Umstände bekannt sind, die erwarten lassen, dass die
  Eigenverwaltung zu Nachteilen für die Gläubiger führen wird“ […] „2. die Voraussetzungen des § 167
  Abs. 3 erfüllt sind; 3. der Sanierungsplan nicht innerhalb von 90 Tagen nach Eröffnung des Verfahrens
  von den Gläubigern angenommen wurde oder 4. der Schuldner dies beantragt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "IO §141"`, Gericht `Justiz` (drei Treffer).
* **OGH RS0134010** (ECLI:AT:OGH0002:2022:RS0134010), im Wortlaut: »Nach § 141 Abs 2 Z 2 IO ist ein
  (wirtschaftlicher) Zusammenhang zwischen den der strafgerichtlichen Verurteilung des Schuldners wegen
  betrügerischer Krida zugrundeliegenden Handlungen und dem zur Insolvenzeröffnung führenden Vermögensfall
  zu verlangen.« Das Modell setzt diesen Zusammenhang beim Parameter `betruegerischeKridaVerurteilt`
  voraus.
* **OGH RS0127774**: Gegen die Aufhebung der Zurückweisung eines Sanierungsplanantrags durch das
  Rekursgericht steht dem Verwalter und einzelnen Gläubigern kein Revisionsrekurs zu (nicht modelliert).
* **OGH RS0126627** gilt zum Zahlungsplan (§§ 194, 195 IO, siehe `Schuldenregulierung`) und ist hier nicht
  übertragen.

## Befunde

* **Mindestquote 20 %, Eigenverwaltung 30 % (`beispiele_angebot`, `eigenverwaltung_strenger`):** Ein
  Sanierungsplan muss mindestens 20 % der Forderungen binnen zwei Jahren bieten; für die Eigenverwaltung
  sind es 30 %. Wer die Voraussetzungen der Eigenverwaltung erfüllt, bietet damit auch eine zulässige Quote.
* **Zwei Mehrheiten (`beispiele_abstimmung`):** Die Annahme braucht Kopf- und Summenmehrheit (jeweils mehr
  als die Hälfte); wird nur eine erreicht, kann der Schuldner eine neuerliche Tagsatzung begehren.
* **Nahe Angehörige zählen nur dagegen (`naher_angehoeriger_zustimmung_zaehlt_nicht`,
  `angehoerige_zustimmung_aendert_nichts`):** Die Zustimmung naher Angehöriger des Schuldners geht in keine
  der beiden Mehrheiten ein; sie kann das Ergebnis nie ändern.
* **Juristische Personen und Unzulässigkeit (`flucht_juristische_person_enger`):** Bei einer
  juristischen Person ist der Sanierungsplanantrag wegen Flucht oder fehlendem Vermögensverzeichnis nur
  unzulässig, wenn das auf alle organschaftlichen Vertreter zutrifft, wegen betrügerischer Krida schon,
  wenn es auf einen zutrifft (§ 141 Abs 3).
* **Neunzig Tage (`eigenverwaltung_90_tage`, `entziehung_monoton`):** Die Eigenverwaltung wird entzogen,
  wenn der Sanierungsplan nicht binnen 90 Tagen nach Eröffnung angenommen wurde (ab dem 91. Tag); mit
  der Zeit wird der Entzug nie unwahrscheinlicher.

**Annahmen:** (1) Quoten in Promille, Fristen in Monaten und Tagen. (2) Bei natürlichen Personen ist die
Liste der Vertreter ein einziger Eintrag, der Schuldner selbst. (3) Für § 148 gilt jeder als naher
Angehöriger, den der Aufrufer so kennzeichnet (Begriff § 32 IO, sechs Monate und Erwerb nach Eintritt der
Zahlungsunfähigkeit sind dort vorzuprüfen). (4) Wer „stimmberechtigt“ ist (§ 143 Abs 1, § 93), steht im
Parameter `stimmberechtigt`, ebenso die Anwesenheit bei der Tagsatzung.

## Nicht modelliert

* In eigenen Modulen: Antrag, Unzulässigkeit Z 2 und 6 im Einzelnen und Vorprüfung (§§ 140 bis 142,
  `IO.SanierungsplanAntrag`), Ablauf der Tagsatzung und nahe Angehörige (§§ 143 bis 148a,
  `IO.SanierungsplanTagsatzung`), Inhalt (§§ 149 bis 151, `IO.SanierungsplanInhalt`), Bestätigung (§§ 152 bis
  155, `IO.SanierungsplanBestaetigung`), Wirkung (§§ 156, 156c, `IO.SanierungsplanWirkung`), Verzug
  (§§ 156a, 156b, `IO.SanierungsplanVerzug`), Überwachung (§§ 157 ff, `IO.SanierungsplanUeberwachung`),
  Stimmrecht (§ 93, `IO.Glaeubigerversammlung`), Zahlungsplan (`IO.Schuldenregulierung`).
* Unzulässigkeit Z 4 und 5 nur als Parameter. Bezeichnung und Ablauf des Sanierungsverfahrens (§§ 166 bis 168)
  in `IO.Sanierungsverfahren`, Eigenverwaltung im Einzelnen und Tag der Entziehung (§§ 169 bis 171, 173 bis 175)
  in `IO.Eigenverwaltung`, Sanierungsverwalter (§§ 172, 176 bis 179) in `IO.Sanierungsverwalter`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 141, 143, 147, 148, 167, 169, 170 IO, OGH RS0134010 | `beispiele_angebot`, `flucht_juristische_person_enger`, `angehoerige_zustimmung_aendert_nichts`, `eigenverwaltung_strenger`, `eigenverwaltung_90_tage`, `entziehung_monoton`

namespace AustrianLawLean.IO.Sanierung

open AustrianLawLean.IO.Insolvenzgruende

/-! ## Inhalt des Sanierungsplans (§ 141 Abs 1) -/

/-- Das Angebot an die Insolvenzgläubiger. -/
structure Angebot where
  /-- Angebotene Quote in Promille der Forderungen (20 % sind 200 Promille). -/
  quotePromille : Nat
  /-- Zahlungsfrist in Monaten ab dem Tag der Annahme. -/
  zahlungsfristMonate : Nat
  /-- Der Schuldner ist eine natürliche Person, die kein Unternehmen betreibt (§ 141 Abs 1 Satz 3). -/
  natuerlichePersonOhneUnternehmen : Bool
  deriving DecidableEq, Repr

/-- § 141 Abs 1: Mindestens 20 % der Forderungen, innerhalb von längstens zwei Jahren; natürliche
    Personen ohne Unternehmen dürfen bis zu fünf Jahre in Anspruch nehmen. -/
def angebotZulaessig (a : Angebot) : Bool :=
  decide (200 ≤ a.quotePromille) &&
    (decide (a.zahlungsfristMonate ≤ 24) ||
      (a.natuerlichePersonOhneUnternehmen && decide (a.zahlungsfristMonate ≤ 60)))

/-- Beispiele: genau 20 % in 24 Monaten ist zulässig, 19,9 % nicht, 25 Monate nicht; eine natürliche
    Person ohne Unternehmen darf 60 Monate, aber nicht 61. -/
theorem beispiele_angebot :
    angebotZulaessig ⟨200, 24, false⟩ = true ∧ angebotZulaessig ⟨199, 24, false⟩ = false ∧
    angebotZulaessig ⟨200, 25, false⟩ = false ∧ angebotZulaessig ⟨200, 60, true⟩ = true ∧
    angebotZulaessig ⟨200, 61, true⟩ = false := by
  decide

/-! ## Unzulässigkeit (§ 141 Abs 2 und 3) -/

/-- Ein organschaftlicher Vertreter (oder der Schuldner selbst, wenn er eine natürliche Person ist). -/
structure Vertreter where
  /-- Z 1: flüchtig. -/
  fluechtig : Bool
  /-- Z 3: Das Vermögensverzeichnis trotz Auftrag nicht vorgelegt und nicht unterfertigt. -/
  verzeichnisFehlt : Bool
  /-- Z 2: Nach Eintritt der Zahlungsunfähigkeit wegen betrügerischer Krida rechtskräftig verurteilt
      (mit dem Zusammenhang nach OGH RS0134010). -/
  betruegerischeKridaVerurteilt : Bool
  deriving DecidableEq, Repr

/-- § 141 Abs 3 Z 1: Bei juristischen Personen müssen Z 1 und 3 auf alle organschaftlichen Vertreter
    zutreffen (und es muss mindestens einen geben); bei natürlichen Personen auf den Schuldner. -/
def alleOderDerSchuldner (juristisch : Bool) (p : Vertreter → Bool) (vs : List Vertreter) : Bool :=
  if juristisch then !vs.isEmpty && vs.all p else vs.any p

/-- Z 1 oder Z 3 des Abs 2 (Flucht, fehlendes Vermögensverzeichnis), mit Abs 3 Z 1. -/
def fluchtOderVerzeichnis (juristisch : Bool) (vs : List Vertreter) : Bool :=
  alleOderDerSchuldner juristisch (·.fluechtig) vs ||
    alleOderDerSchuldner juristisch (·.verzeichnisFehlt) vs

/-- Z 2 des Abs 2, mit Abs 3 Z 2: Bei juristischen Personen genügt ein Vertreter. -/
def kridaVerurteilung (vs : List Vertreter) : Bool :=
  vs.any (·.betruegerischeKridaVerurteilt)

/-- § 141 Abs 2 Z 4 bis 6: Inhalt gegen §§ 149 bis 151 oder zwingendes Recht, missbräuchlich,
    Erfüllung offensichtlich nicht möglich (Parameter). -/
structure Sonstige where
  inhaltVerstoesst : Bool
  missbraeuchlich : Bool
  erfuellungOffensichtlichUnmoeglich : Bool
  deriving DecidableEq, Repr

/-- § 141 Abs 2 und 3: Der Antrag auf Abschluss eines Sanierungsplans ist unzulässig. -/
def antragUnzulaessig (juristisch : Bool) (vs : List Vertreter) (s : Sonstige) : Bool :=
  fluchtOderVerzeichnis juristisch vs || kridaVerurteilung vs || s.inhaltVerstoesst ||
    s.missbraeuchlich || s.erfuellungOffensichtlichUnmoeglich

/-- Der Schuldner ist nicht flüchtig und hat nichts verabsäumt. -/
def sauber : Vertreter := ⟨false, false, false⟩

/-- Ohne Besonderheiten. -/
def nichts : Sonstige := ⟨false, false, false⟩

/-- Befund (§ 141 Abs 3): Bei einer juristischen Person mit zwei Geschäftsführern genügt es für die
    Unzulässigkeit nicht, dass einer flüchtig ist; eine rechtskräftige Verurteilung wegen betrügerischer
    Krida bei einem von beiden genügt aber. -/
theorem beispiele_unzulaessigkeit :
    antragUnzulaessig true [⟨true, false, false⟩, sauber] nichts = false ∧
    antragUnzulaessig true [⟨true, false, false⟩, ⟨true, false, false⟩] nichts = true ∧
    antragUnzulaessig true [sauber, ⟨false, false, true⟩] nichts = true ∧
    antragUnzulaessig false [⟨true, false, false⟩] nichts = true ∧
    antragUnzulaessig true [sauber, sauber] ⟨false, true, false⟩ = true ∧
    antragUnzulaessig true [sauber] nichts = false := by
  decide

/-- Befund (§ 141 Abs 3 Z 1): Bei juristischen Personen ist die Unzulässigkeit wegen Flucht oder
    fehlendem Vermögensverzeichnis enger als bei natürlichen: Trifft es auf alle Vertreter zu, trifft es
    auch auf mindestens einen zu. -/
theorem flucht_juristische_person_enger (p : Vertreter → Bool) (vs : List Vertreter)
    (h : alleOderDerSchuldner true p vs = true) : alleOderDerSchuldner false p vs = true := by
  unfold alleOderDerSchuldner at *
  cases vs with
  | nil => simp at h
  | cons v vs =>
    simp only [ite_true, Bool.and_eq_true, List.all_cons, List.isEmpty_cons, Bool.not_false,
      true_and] at h
    simp only [Bool.false_eq_true, ite_false, List.any_cons, Bool.or_eq_true]
    exact Or.inl h.1

/-! ## Annahme des Sanierungsplans (§§ 143, 147, 148) -/

/-- Ein Insolvenzgläubiger bei der Tagsatzung. Forderungen in Cent. -/
structure Glaeubiger where
  forderung : Nat
  /-- Bei der Tagsatzung anwesend und stimmberechtigt (§ 143, § 147 Abs 1). -/
  stimmberechtigt : Bool
  /-- Stimmt dem Antrag zu. -/
  zustimmend : Bool
  /-- Naher Angehöriger des Schuldners (§ 148, mit seinen Voraussetzungen vorgeprüft). -/
  naherAngehoeriger : Bool
  deriving DecidableEq, Repr

/-- § 147 Abs 1 mit § 148: Der Gläubiger wird bei der Berechnung mitgezählt; nahe Angehörige nur, wenn
    sie gegen den Vorschlag stimmen. -/
def zaehlt (g : Glaeubiger) : Bool :=
  g.stimmberechtigt && (!g.naherAngehoeriger || !g.zustimmend)

/-- Der Gläubiger wird mitgezählt und stimmt zu. -/
def zustimmungZaehlt (g : Glaeubiger) : Bool := zaehlt g && g.zustimmend

/-- Gesamtsumme der Forderungen. -/
def summe (gs : List Glaeubiger) : Nat := gs.foldl (fun acc g => acc + g.forderung) 0

/-- § 147 Abs 1: mehr als die Hälfte der mitgezählten Gläubiger stimmt zu (Kopfmehrheit). -/
def kopfMehrheit (gs : List Glaeubiger) : Bool :=
  decide ((gs.filter zaehlt).length < 2 * (gs.filter zustimmungZaehlt).length)

/-- § 147 Abs 1: Die Forderungen der Zustimmenden machen mehr als die Hälfte der Gesamtsumme der
    mitgezählten Forderungen aus (Summenmehrheit). -/
def summenMehrheit (gs : List Glaeubiger) : Bool :=
  decide (summe (gs.filter zaehlt) < 2 * summe (gs.filter zustimmungZaehlt))

/-- Ergebnis der Abstimmung. -/
inductive Abstimmung where
  /-- Beide Mehrheiten erreicht: der Sanierungsplan ist angenommen (§ 147 Abs 1). -/
  | angenommen
  /-- Keine Mehrheit erreicht: abgelehnt. -/
  | abgelehnt
  /-- Nur eine der Mehrheiten erreicht: Der Schuldner kann eine neuerliche Tagsatzung begehren (§ 147
      Abs 2). -/
  | neuerlicheTagsatzungBegehrbar
  deriving DecidableEq, Repr

/-- § 147: Ergebnis der Abstimmung. -/
def abstimmung (gs : List Glaeubiger) : Abstimmung :=
  match kopfMehrheit gs, summenMehrheit gs with
  | true, true => .angenommen
  | false, false => .abgelehnt
  | _, _ => .neuerlicheTagsatzungBegehrbar

/-- Befund (§ 148): Die Zustimmung eines nahen Angehörigen wird nicht mitgezählt. -/
theorem naher_angehoeriger_zustimmung_zaehlt_nicht (g : Glaeubiger) (h1 : g.naherAngehoeriger = true)
    (h2 : g.zustimmend = true) : zaehlt g = false ∧ zustimmungZaehlt g = false := by
  simp [zaehlt, zustimmungZaehlt, h1, h2]

/-- Befund (§ 148): Fügt man der Gläubigerliste einen zustimmenden nahen Angehörigen hinzu, ändert sich
    das Abstimmungsergebnis nie. -/
theorem angehoerige_zustimmung_aendert_nichts (g : Glaeubiger) (gs : List Glaeubiger)
    (h1 : g.naherAngehoeriger = true) (h2 : g.zustimmend = true) :
    abstimmung (g :: gs) = abstimmung gs := by
  have hz : zaehlt g = false := (naher_angehoeriger_zustimmung_zaehlt_nicht g h1 h2).1
  have hu : zustimmungZaehlt g = false := (naher_angehoeriger_zustimmung_zaehlt_nicht g h1 h2).2
  simp [abstimmung, kopfMehrheit, summenMehrheit, hz, hu]

/-- Fünf Gläubiger: A 100, B 100, C 100 (zustimmend), D 700 und E 700 (ablehnend). -/
def fuenfGlaeubiger (zD zE : Bool) : List Glaeubiger :=
  [⟨10000, true, true, false⟩, ⟨10000, true, true, false⟩, ⟨10000, true, true, false⟩,
   ⟨70000, true, zD, false⟩, ⟨70000, true, zE, false⟩]

/-- Befund (§ 148): Ein stimmberechtigter naher Angehöriger, der gegen den Vorschlag stimmt, wird
    mitgezählt (Kopf und Summe), ein zustimmender nicht. -/
theorem naher_angehoeriger_ablehnung_zaehlt (g : Glaeubiger) (h1 : g.naherAngehoeriger = true)
    (h2 : g.zustimmend = false) (h3 : g.stimmberechtigt = true) :
    zaehlt g = true ∧ zustimmungZaehlt g = false := by
  simp [zaehlt, zustimmungZaehlt, h1, h2, h3]

/-- Beispiele: Drei von fünf nach Köpfen, aber nur 300 von 1 700 nach Summen: nur eine Mehrheit, also
    neuerliche Tagsatzung; stimmen auch D und E zu: angenommen; stimmen nur D zu: 3 plus 1 Köpfe, 1 000
    von 1 700: beide Mehrheiten; keine Mehrheit bei einer einzigen Zustimmung; Gläubiger ohne
    Stimmrecht zählen nicht; ein naher Angehöriger zählt nur, wenn er dagegen stimmt : im vorletzten Beispiel
    verhindert der ablehnende Angehörige die Annahme, die zustimmenden Angehörigen zählen nicht. -/
theorem beispiele_abstimmung :
    abstimmung (fuenfGlaeubiger false false) = .neuerlicheTagsatzungBegehrbar ∧
    abstimmung (fuenfGlaeubiger true true) = .angenommen ∧
    abstimmung (fuenfGlaeubiger true false) = .angenommen ∧
    abstimmung [⟨10000, true, true, false⟩, ⟨10000, true, false, false⟩, ⟨10000, true, false, false⟩,
      ⟨10000, true, false, false⟩] = .abgelehnt ∧
    abstimmung [⟨10000, true, true, false⟩, ⟨90000, false, false, false⟩] = .angenommen ∧
    abstimmung [⟨10000, true, true, false⟩, ⟨10000, true, true, true⟩, ⟨10000, true, false, false⟩]
      = .abgelehnt ∧
    abstimmung [⟨10000, true, true, false⟩, ⟨10000, true, true, true⟩, ⟨10000, true, true, true⟩]
      = .angenommen ∧
    abstimmung [⟨10000, true, true, false⟩, ⟨10000, true, false, true⟩, ⟨10000, true, true, true⟩]
      = .abgelehnt ∧
    zaehlt ⟨10000, true, false, true⟩ = true ∧ zaehlt ⟨10000, true, true, true⟩ = false := by
  decide

/-! ## Sanierungsverfahren (§ 167) -/

/-- § 167 Abs 1: Das Insolvenzverfahren ist als Sanierungsverfahren zu bezeichnen, wenn der Schuldner
    die Eröffnung und unter Anschluss eines zulässigen Plans dessen Annahme beantragt und das Gericht den
    Antrag nicht zugleich mit der Eröffnung zurückweist. -/
def istSanierungsverfahren (eroeffnungBeantragt planBeantragt planZulaessig
    zugleichZurueckgewiesen : Bool) : Bool :=
  eroeffnungBeantragt && planBeantragt && planZulaessig && !zugleichZurueckgewiesen

/-- § 167 Abs 2: Das Sanierungsverfahren kann bei einem Eröffnungsgrund (§§ 66, 67) oder bei drohender
    Zahlungsunfähigkeit eröffnet werden, nicht aber während eines Konkursverfahrens. -/
def sanierungsverfahrenEroeffenbar (grund : Grund) (drohendeZahlungsunfaehigkeit
    konkursLaeuft : Bool) : Bool :=
  !konkursLaeuft && (grund != .keiner || drohendeZahlungsunfaehigkeit)

/-- § 167 Abs 3: Die Bezeichnung ist auf Konkursverfahren abzuändern, wenn die Masse nicht reicht,
    der Plan zurückgezogen oder zurückgewiesen wird, er in der Tagsatzung abgelehnt und diese nicht
    erstreckt wurde oder ihm die Bestätigung versagt wurde. -/
def aufKonkursAbzuaendern (masseReichtNicht planZurueckgezogenOderZurueckgewiesen
    abgelehntOhneErstreckung bestaetigungVersagt : Bool) : Bool :=
  masseReichtNicht || planZurueckgezogenOderZurueckgewiesen || abgelehntOhneErstreckung ||
    bestaetigungVersagt

/-- Beispiele: Antrag mit zulässigem Plan ist ein Sanierungsverfahren, ohne zulässigen Plan nicht; bei
    bloß drohender Zahlungsunfähigkeit kann es eröffnet werden, nicht während eines Konkurses; mit
    Ablehnung in der Tagsatzung wird es zum Konkurs. -/
theorem beispiele_sanierungsverfahren :
    istSanierungsverfahren true true true false = true ∧
    istSanierungsverfahren true true false false = false ∧
    sanierungsverfahrenEroeffenbar .keiner true false = true ∧
    sanierungsverfahrenEroeffenbar .keiner false false = false ∧
    sanierungsverfahrenEroeffenbar .zahlungsunfaehigkeit false true = false ∧
    aufKonkursAbzuaendern false false true false = true ∧
    aufKonkursAbzuaendern false false false false = false := by
  decide

/-! ## Eigenverwaltung (§§ 169, 170) -/

/-- Antrag auf Sanierungsverfahren mit Eigenverwaltung: Plan, Urkunden und Angaben nach § 169 Abs 1. -/
structure Eigenverwaltungsantrag where
  /-- Angebotene Quote in Promille (Abs 1 Z 1 lit a: mindestens 30 %, also 300). -/
  quotePromille : Nat
  /-- Zahlungsfrist in Monaten (längstens zwei Jahre). -/
  zahlungsfristMonate : Nat
  /-- Z 1 lit b: genaues Vermögensverzeichnis. -/
  vermoegensverzeichnis : Bool
  /-- Z 1 lit c: Status. -/
  status : Bool
  /-- Z 1 lit d: Finanzplan für 90 Tage. -/
  finanzplan : Bool
  /-- Z 1 lit e: Verzeichnis der zu Verständigenden. -/
  verstaendigtenverzeichnis : Bool
  /-- Abs 2: Jahresabschlüsse vorgelegt, soweit nach Unternehmensrecht verpflichtend (sonst `true`). -/
  jahresabschluesse : Bool
  /-- Z 2 lit a: Angabe zur Aufbringung der Mittel. -/
  mittelaufbringung : Bool
  /-- Z 2 lit b: Angabe zu Beschäftigten und Organen. -/
  beschaeftigte : Bool
  /-- Z 2 lit c: Angabe zu Reorganisationsmaßnahmen. -/
  reorganisationsmassnahmen : Bool
  deriving DecidableEq, Repr

/-- § 169 Abs 1 Z 1 lit a: Plan mit mindestens 30 % binnen längstens zwei Jahren. -/
def planAusreichend (a : Eigenverwaltungsantrag) : Bool :=
  decide (300 ≤ a.quotePromille) && decide (a.zahlungsfristMonate ≤ 24)

/-- § 169 Abs 1 Z 1 lit b bis e, Z 2 und Abs 2: alle Urkunden und Angaben vorhanden. -/
def vollstaendig (a : Eigenverwaltungsantrag) : Bool :=
  a.vermoegensverzeichnis && a.status && a.finanzplan && a.verstaendigtenverzeichnis &&
    a.jahresabschluesse && a.mittelaufbringung && a.beschaeftigte && a.reorganisationsmassnahmen

/-- Entscheidung über die Eigenverwaltung. -/
inductive Entscheidung where
  /-- Eigenverwaltung nach § 169 Abs 1. -/
  | eigenverwaltung
  /-- Schriftsatz zur Verbesserung zurückstellen (§ 169 Abs 5 Satz 1). -/
  | verbesserungAuftragen
  /-- Keine Eigenverwaltung: nach nicht fristgerechter Verbesserung ein Sanierungsverfahren nach dem
      Dritten Teil oder der Konkurs (§ 169 Abs 5 Satz 2). -/
  | keineEigenverwaltung
  deriving DecidableEq, Repr

/-- § 169: Eigenverwaltung nur bei einem Plan mit mindestens 30 % und vollständigem Antrag; fehlt etwas,
    ist zur Verbesserung zurückzustellen, und nach nicht fristgerechter Verbesserung
    (`verbesserungsfristVerstrichen`) gibt es keine Eigenverwaltung. Auch inhaltliche Mängel wie eine zu
    niedrige Quote sind zu verbessern (OLG Wien 6 R 142/24g). -/
def entscheidung (a : Eigenverwaltungsantrag) (verbesserungsfristVerstrichen : Bool) : Entscheidung :=
  if planAusreichend a && vollstaendig a then .eigenverwaltung
  else if verbesserungsfristVerstrichen then .keineEigenverwaltung
  else .verbesserungAuftragen

/-- Ein vollständiger Antrag mit 30 % in 24 Monaten. -/
def antragVollstaendig : Eigenverwaltungsantrag :=
  ⟨300, 24, true, true, true, true, true, true, true, true⟩

/-- Beispiele: der vollständige Antrag erhält die Eigenverwaltung; bietet er 29,9 % oder 25 Monate oder
    fehlt der Finanzplan, wird zur Verbesserung zurückgestellt; nach Fristablauf gibt es keine
    Eigenverwaltung. -/
theorem beispiele_eigenverwaltung :
    entscheidung antragVollstaendig false = .eigenverwaltung ∧
    entscheidung { antragVollstaendig with quotePromille := 299 } false = .verbesserungAuftragen ∧
    entscheidung { antragVollstaendig with quotePromille := 299 } true = .keineEigenverwaltung ∧
    entscheidung { antragVollstaendig with finanzplan := false } false = .verbesserungAuftragen ∧
    entscheidung { antragVollstaendig with finanzplan := false } true = .keineEigenverwaltung ∧
    entscheidung { antragVollstaendig with zahlungsfristMonate := 25 } false = .verbesserungAuftragen ∧
    entscheidung { antragVollstaendig with zahlungsfristMonate := 25 } true = .keineEigenverwaltung := by
  decide

/-- Befund (§ 169 mit § 141): Wer die Eigenverwaltung erhält, hat ein Angebot, das auch nach § 141
    Abs 1 zulässig ist (30 % statt 20 %, derselbe Zeitrahmen von zwei Jahren). -/
theorem eigenverwaltung_strenger (a : Eigenverwaltungsantrag) (v : Bool)
    (h : entscheidung a v = .eigenverwaltung) :
    angebotZulaessig ⟨a.quotePromille, a.zahlungsfristMonate, false⟩ = true := by
  unfold entscheidung at h
  unfold angebotZulaessig
  by_cases hp : planAusreichend a = true
  · simp only [planAusreichend, Bool.and_eq_true, decide_eq_true_eq] at hp
    simp only [decide_eq_true_eq, Bool.and_eq_true, Bool.or_eq_true]
    exact ⟨by omega, Or.inl hp.2⟩
  · cases v <;> simp [hp] at h

/-- Entziehung der Eigenverwaltung. -/
structure Verfahrenslage where
  /-- Tage seit der Eröffnung des Verfahrens. -/
  tageSeitEroeffnung : Nat
  /-- Der Sanierungsplan wurde von den Gläubigern angenommen. -/
  planAngenommen : Bool
  /-- Z 1: Umstände lassen Nachteile für die Gläubiger erwarten (Parameter). -/
  nachteileErwartet : Bool
  /-- Z 2: Die Voraussetzungen des § 167 Abs 3 sind erfüllt (Umwandlung in Konkurs). -/
  umwandlungInKonkurs : Bool
  /-- Z 4: Der Schuldner beantragt die Entziehung. -/
  schuldnerBeantragt : Bool
  deriving DecidableEq, Repr

/-- § 170 Abs 1: Die Eigenverwaltung ist zu entziehen bei erwarteten Nachteilen (Z 1), bei Umwandlung in
    Konkurs (Z 2), wenn der Plan nicht innerhalb von 90 Tagen nach Eröffnung angenommen wurde (Z 3: ab
    dem 91. Tag) oder auf Antrag des Schuldners (Z 4). -/
def eigenverwaltungEntzogen (l : Verfahrenslage) : Bool :=
  l.nachteileErwartet || l.umwandlungInKonkurs ||
    (decide (90 < l.tageSeitEroeffnung) && !l.planAngenommen) || l.schuldnerBeantragt

/-- Befund (§ 170 Abs 1 Z 3): Ohne sonstigen Grund wird die Eigenverwaltung bis zum 90. Tag nicht
    entzogen, ab dem 91. Tag ohne angenommenen Plan schon, mit angenommenem Plan nie wegen der Frist. -/
theorem eigenverwaltung_90_tage :
    eigenverwaltungEntzogen ⟨90, false, false, false, false⟩ = false ∧
    eigenverwaltungEntzogen ⟨91, false, false, false, false⟩ = true ∧
    eigenverwaltungEntzogen ⟨200, true, false, false, false⟩ = false ∧
    eigenverwaltungEntzogen ⟨10, true, true, false, false⟩ = true ∧
    eigenverwaltungEntzogen ⟨10, false, false, true, false⟩ = true ∧
    eigenverwaltungEntzogen ⟨10, false, false, false, true⟩ = true := by
  decide

/-- Befund: Mit der Zeit wird die Entziehung nie unwahrscheinlicher: Ist die Eigenverwaltung nach `t`
    Tagen zu entziehen, dann auch nach jeder späteren Zeit (bei sonst gleicher Lage). -/
theorem entziehung_monoton (l : Verfahrenslage) (t : Nat) (h : l.tageSeitEroeffnung ≤ t)
    (he : eigenverwaltungEntzogen l = true) :
    eigenverwaltungEntzogen { l with tageSeitEroeffnung := t } = true := by
  unfold eigenverwaltungEntzogen at *
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at *
  rcases he with ((h1 | h2) | ⟨h3, h4⟩) | h5
  · exact Or.inl (Or.inl (Or.inl h1))
  · exact Or.inl (Or.inl (Or.inr h2))
  · exact Or.inl (Or.inr ⟨by omega, h4⟩)
  · exact Or.inr h5

end AustrianLawLean.IO.Sanierung
