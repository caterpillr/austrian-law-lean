import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.Grundlagen.Fristende

/-!
# Unfallfürsorge für Strafgefangene (§§ 76 bis 78, 83, 84 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 76 (`NOR12028237`), § 77 (`NOR40214674`), § 78 (`NOR40281210`), § 83 (`NOR12028244`), § 84 (`NOR40281212`).
Die Änderungen der §§ 78 und 84 zum 1. November 2026 (§ 181 Abs 34) betreffen im gelesenen Vergleich mit `NOR40214675` und `NOR40214676` nur die Bezeichnung des Ministeriums.

Zitate:
* **§ 76 StVG:**
  * § 76 Abs 1: „Einem Strafgefangenen, der einen nicht von ihm selbst vorsätzlich herbeigeführten Arbeitsunfall erleidet, ist auch über die in diesem Bundesgesetz hinsichtlich der ärztlichen Betreuung sonst getroffenen Vorschriften hinaus Unfallfürsorge zu gewähren.“
  * § 76 Abs 2: „Arbeitsunfälle sind Unfälle, die sich im örtlichen, zeitlichen und ursächlichen Zusammenhang mit der einem Strafgefangenen zugewiesenen oder auf Rechnung des Bundes oder für wohltätige Zwecke in der Freizeit geleisteten Arbeit ereignen.“
  * § 76 Abs 3: „Den Arbeitsunfällen sind Unfälle gleichgestellt, die sich auf einem mit der dem Strafgefangenen zugewiesenen oder auf Rechnung des Bundes oder für wohltätige Zwecke in der Freizeit geleisteten Arbeit zusammenhängenden Weg zur oder von der Arbeitsstätte, bei Rettung eines Menschen aus tatsächlicher oder vermuteter Lebensgefahr, dem Versuch einer solchen Rettung, bei der Hilfeleistung in sonstigen Unglücksfällen oder allgemeiner Gefahr oder Not oder bei Heranziehung zum Blutspenden ereignen.“
  * § 76 Abs 4: „Einem Strafgefangenen ist Unfallfürsorge unter den in der Anlage 1 des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, in der jeweils geltenden Fassung, angeführten Voraussetzungen auch im Falle einer der dort bezeichneten, nicht von ihm selbst vorsätzlich herbeigeführten Krankheit zu gewähren, sofern die Krankheit durch eine dem Strafgefangenen zugewiesene oder auf Rechnung des Bundes oder für wohltätige Zwecke in der Freizeit geleistete Arbeit verursacht ist.“
* **§ 77 StVG:**
  * § 77 Abs 1: „Die Unfallfürsorge umfaßt die zur Wiederherstellung der Gesundheit, Wiedererlangung der Erwerbsfähigkeit, Linderung der Beschwerden und Verhütung einer Verschlimmerung notwendige Heilfürsorge und die zur Wiedergewinnung oder Erhöhung der geminderten Erwerbsfähigkeit und die zur Behebung oder Erleichterung der Unfall(Krankheits)folgen erforderliche Versorgung mit Körperersatzstücken, orthopädischen und anderen Hilfsmitteln sowie deren Wiederherstellung und Erneuerung.“
  * § 77 Abs 2: „Die Heilfürsorge umfaßt die notwendige Heilbehandlung (ärztliche Hilfe, Zahnbehandlung, Beistellung von Heilmitteln und Heilbehelfen, Pflege in Kranken-, Kur- und sonstigen Anstalten) sowie ab dem Zeitpunkt der Entlassung aus der Strafhaft die Gewährung von Tag- und Familiengeld.“
  * § 77 Abs 3: „Die Vorschriften der §§ 190, 195 und 196 des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, in der jeweils geltenden Fassung, über die Dauer der Unfallheilbehandlung, das Familien- und Taggeld bei Gewährung der Anstaltspflege als Unfallheilbehandlung und die besondere Unterstützung gelten dem Sinne nach.“
  * § 77 Abs 4 Satz 1: „Heilfürsorge und Versorgung nach Abs. 1 sind erforderlichenfalls auch nach der Entlassung fortzusetzen, soweit der Verletzte nicht Anspruch auf entsprechende Leistungen aus einer gesetzlichen Krankenversicherung hat.“
  * § 77 Abs 4 Satz 2: „Der Verletzte ist zur fortgesetzten Heilfürsorge und Versorgung der Österreichischen Gesundheitskasse seines Wohnsitzes zuzuteilen.“
  * § 77 Abs 4 Satz 3: „Zugeteilte erhalten die Heilfürsorge und Versorgung nach Art und Umfang, wie sie die Österreichische Gesundheitskasse den bei ihr Pflichtversicherten auf Grund gesetzlicher oder satzungsmäßiger Vorschriften zu gewähren hat, Tag- und Familiengeld jedoch nur in der durch Abs. 3 festgesetzten Höhe.“
* **§ 78 StVG:**
  * § 78 Abs 1 Satz 1: „Der nach den Vorschriften dieses Bundesgesetzes zur Gewährung von Unfallfürsorge verpflichteten Österreichischen Gesundheitskasse werden die ihr entstandenen Kosten und der entsprechende Anteil an den Verwaltungskosten ersetzt.“
  * § 78 Abs 1 Satz 2: „Der Bund kann diesen Ersatz in Pauschbeträgen gewähren.“
  * § 78 Abs 1 Satz 3: „Das Bundesministerium für Justiz hat die Pauschbeträge nach Anhörung des Dachverbandes der Sozialversicherungsträger (§ 31 des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, in der jeweils geltenden Fassung) im Einvernehmen mit dem Bundesministerium für Finanzen festzusetzen.“
  * § 78 Abs 2: „Die Ersatzansprüche nach Abs. 1 sind ausgeschlossen, wenn sie nicht spätestens sechs Monate nach Beendigung der Leistungen beim Bundesministerium für Justiz geltend gemacht werden.“
  * § 78 Abs 3: „Für Streitigkeiten über Ersatzansprüche gelten die Vorschriften über das Verfahren bei Streitigkeiten über Ersatzansprüche der Fürsorgeträger gemäß Abschnitt II des Fünften Teiles des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, in der jeweils geltenden Fassung, dem Sinne nach.“
* **§ 83 StVG:**
  * § 83 Abs 1 Satz 1: „Können Personen, denen nach den Bestimmungen dieses Bundesgesetzes Leistungen zustehen, den Ersatz des Schadens, der ihnen aus einer der im § 76 genannten Ursachen erwachsen ist, auf Grund anderer gesetzlicher Vorschriften beanspruchen, so geht der Anspruch auf den Bund insoweit über, als dieser Leistungen zu erbringen hat.“
  * § 83 Abs 1 Satz 2: „Ansprüche auf Schmerzengeld gehen auf den Bund nicht über.“
  * § 83 Abs 2: „Erbringt der Bund Leistungen nach diesem Bundesgesetz, die der Berechtigte auch auf Grund der Vorschriften des Amtshaftungsgesetzes, BGBl. Nr. 20/1949, in der jeweils geltenden Fassung, hätte beanspruchen können, so kann der Bund Rückersatz nach den Vorschriften des Amtshaftungsgesetzes begehren.“
* **§ 84 StVG:**
  * § 84 Abs 1: „Über die nach diesem Bundesgesetz gebührenden Leistungen entscheidet das Bundesministerium für Justiz.“
  * § 84 Abs 2: „Für das Verfahren in Angelegenheiten der Unfallfürsorge und Rentenversorgung gelten die auf die Unfallversicherung anwendbaren Bestimmungen des Siebenten Teiles des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, in der jeweils geltenden Fassung, dem Sinne nach.“
  * § 84 Abs 3 Satz 1: „Insoweit die Leistung der Unfallfürsorge der Österreichischen Gesundheitskasse übertragen ist, sind Streitigkeiten zwischen dem Verletzten und der Österreichischen Gesundheitskasse nach den im Siebenten Teil des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, in der jeweils geltenden Fassung für Leistungssachen (§ 354 ASVG) vorgesehenen Verfahrensbestimmungen, zu entscheiden; dieses Verfahren greift nicht Platz, wenn nur die Frage strittig ist, ob ein Unfall (§ 76 Abs. 2 und 3) oder eine Krankheit (§ 76 Abs. 4) mit der dem Verletzten zugewiesenen oder in der Freizeit auf Rechnung des Bundes oder für wohltätige Zwecke geleisteten Arbeit ursächlich zusammenhängt.“
  * § 84 Abs 3 Satz 2: „Die Entscheidung darüber steht dem Bundesministerium für Justiz zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (höchstens 30 je Bestimmung: § 76 1 Treffer, §§ 77, 78, 83, 84 0), VwGH (§§ 76, 77, 83, 84 je 0 Treffer; § 78 nicht abgefragt) und VfGH (§§ 76, 84 0).
* **§ 76, OGH RS0126136:** Arbeitsunfälle nach § 76 fallen nicht unter § 235 Abs 3 lit a ASVG (Pensionsversicherung).

## Spannungen

**Wortlautfragen:**
* § 78 Abs 2: ‚spätestens sechs Monate nach Beendigung der Leistungen‘: ob § 33 Abs 2 AVG oder Art 5 Europäisches Fristenübereinkommen gilt, ist offen; `ersatzanspruchRechtzeitig` antwortet bei Abweichung ‚offen‘.
* § 83 Abs 1: Der Anspruch geht ‚insoweit‘ über, als der Bund leisten muss; eine Vorrangregel zugunsten des Verletzten (Quotenvorrecht) sagt der Wortlaut nicht und wurde hier nicht belegt.

## Befunde

* **Vorsatz schließt aus (`stvgArbeitsunfallGrenzen`):** Ein selbst vorsätzlich herbeigeführter Unfall gibt keine Unfallfürsorge.
* **Schmerzengeld bleibt beim Verletzten (`stvgUebergangGrenzen`).**

**Annahmen:** Ob ein Ereignis im örtlichen, zeitlichen und ursächlichen Zusammenhang steht, ob eine Krankheit nach Anlage 1 ASVG vorliegt und ob der Verletzte Anspruch aus einer Krankenversicherung hat, sind Eingaben.

## Nicht modelliert

* Die sinngemäße Anwendung der §§ 190, 195 und 196 ASVG (Dauer der Unfallheilbehandlung, Familien- und Taggeld bei Anstaltspflege, besondere Unterstützung) und die Versorgung nach Art und Umfang der Kasse (§ 77 Abs 3, Abs 4 Satz 3).
* @nicht-modelliert p78/abs3: Streitigkeiten nach dem ASVG-Verfahren für Ersatzansprüche der Fürsorgeträger
* @nicht-modelliert p77/abs3: sinngemäße Anwendung dreier ASVG-Bestimmungen
* @nicht-modelliert p77/abs4/satz3: Art und Umfang nach den Vorschriften für Pflichtversicherte der Kasse
* @nicht-modelliert p84/abs2: Verfahren nach dem Siebenten Teil des ASVG

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 76 bis 78, 83, 84 StVG (Arbeitsunfall, Berufskrankheit, Heilfürsorge, Kostenersatz, Forderungsübergang, Zuständigkeit), OGH RS0126136 | `stvgArbeitsunfallGrenzen`, `stvgFortsetzungUndErsatzGrenzen`, `stvgUebergangGrenzen`

namespace AustrianLawLean.StVG.Unfallfuersorge

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)

/-! ## § 76: Arbeitsunfall und Berufskrankheit -/

/-- Wobei sich der Unfall ereignete. -/
inductive Ereignis where
  /-- Im örtlichen, zeitlichen und ursächlichen Zusammenhang mit zugewiesener Arbeit oder Arbeit in der Freizeit auf Rechnung des Bundes oder für wohltätige Zwecke. -/
  | beiDerArbeit
  /-- Auf einem damit zusammenhängenden Weg zur oder von der Arbeitsstätte. -/
  | arbeitsweg
  /-- Rettung eines Menschen aus Lebensgefahr oder deren Versuch. -/
  | lebensrettung
  /-- Hilfeleistung in sonstigen Unglücksfällen oder allgemeiner Gefahr oder Not. -/
  | hilfeleistung
  /-- Heranziehung zum Blutspenden. -/
  | blutspende
  /-- Ohne eine dieser Verbindungen. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 76 Abs 2 und 3: Arbeitsunfall und gleichgestellte Unfälle. -/
def arbeitsunfall : Ereignis → Bool
  | .sonstiges => false
  | _ => true

/-- § 76 Abs 1 bis 3: Unfallfürsorge bei einem Arbeitsunfall oder gleichgestellten Unfall, den der Gefangene nicht selbst vorsätzlich herbeigeführt hat.
@key p76/abs1
@key p76/abs2
@key p76/abs3 -/
def unfallfuersorgeUnfall (e : Ereignis) (selbstVorsaetzlichHerbeigefuehrt : Wertung) : Folge :=
  Folge.wenn (Wertung.und (Wertung.ofBool (arbeitsunfall e)) (Wertung.nicht selbstVorsaetzlichHerbeigefuehrt))

/-- § 76 Abs 4: Berufskrankheit unter den Voraussetzungen der Anlage 1 ASVG, durch die Arbeit verursacht und nicht vorsätzlich herbeigeführt.
@key p76/abs4 -/
def unfallfuersorgeKrankheit (voraussetzungenDerAnlage1 durchDieseArbeitVerursacht selbstVorsaetzlichHerbeigefuehrt : Wertung) : Folge :=
  Folge.wenn (Wertung.und voraussetzungenDerAnlage1 (Wertung.und durchDieseArbeitVerursacht (Wertung.nicht selbstVorsaetzlichHerbeigefuehrt)))

/-! ## § 77: Umfang -/

/-- § 77 Abs 1: Die Unfallfürsorge umfaßt die notwendige Heilfürsorge (Gesundheit, Erwerbsfähigkeit, Beschwerden, Verschlimmerung) und die erforderliche Versorgung mit Körperersatzstücken und Hilfsmitteln samt Wiederherstellung.
Ob die Leistung dafür notwendig oder erforderlich ist, ist die Eingabe.
@key p77/abs1 -/
def unfallfuersorgeUmfasst (notwendigOderErforderlich : Wertung) : Folge := Folge.wenn notwendigOderErforderlich

/-- § 77 Abs 2: Tag- und Familiengeld gibt es erst ab der Entlassung aus der Strafhaft.
@key p77/abs2 -/
def tagUndFamiliengeld (ausDerStrafhaftEntlassen : Bool) : Folge := Folge.wenn (Wertung.ofBool ausDerStrafhaftEntlassen)

/-- § 77 Abs 4 Satz 1 und 2: Nach der Entlassung wird, wenn erforderlich und kein Anspruch auf entsprechende Leistungen aus einer gesetzlichen Krankenversicherung besteht, fortgesetzt; der Verletzte wird dafür der Österreichischen Gesundheitskasse seines Wohnsitzes zugeteilt.
@key p77/abs4/satz1
@key p77/abs4/satz2 -/
def fortsetzungNachEntlassung (erforderlich anspruchAusKrankenversicherung : Wertung) : Folge :=
  Folge.wenn (Wertung.und erforderlich (Wertung.nicht anspruchAusKrankenversicherung))

/-! ## § 78: Ersatz an die Österreichische Gesundheitskasse -/

/-- § 78 Abs 1: Ersetzt werden die Kosten und der Anteil an den Verwaltungskosten; der Bund kann das stattdessen in einem Pauschbetrag gewähren (Beträge in Cent).
@key p78/abs1/satz1
@key p78/abs1/satz2
@nicht-modelliert p78/abs1/satz3: Festsetzung der Pauschbeträge durch das Justizministerium -/
def ersatzAnDieKasse (kosten verwaltungsanteil : Nat) (festgesetzterPauschbetrag : Option Nat) : Nat :=
  match festgesetzterPauschbetrag with
  | some p => p
  | none => kosten + verwaltungsanteil

/-- § 78 Abs 2: Die Ersatzansprüche sind ausgeschlossen, wenn sie nicht spätestens sechs Monate nach Beendigung der Leistungen geltend gemacht werden. Bei einem freien Tag am Ende nach § 33 Abs 2 AVG und Art 5 Europäisches Fristenübereinkommen gerechnet.
@key p78/abs2 -/
def ersatzanspruchRechtzeitig (leistungenBeendet geltendGemacht : Datum) : Wertung :=
  AustrianLawLean.Grundlagen.Fristende.rechtzeitigAvgOderArt5 (Datum.plusMonate leistungenBeendet 6) geltendGemacht

/-! ## § 83: Forderungsübergang und Rückersatz -/

/-- § 83 Abs 1: Der Ersatzanspruch geht insoweit auf den Bund über, als dieser leisten muss; Schmerzengeld geht nicht über (Beträge in Cent, `anspruchOhneSchmerzengeld` ist der übrige Schaden).
@key p83/abs1/satz1
@key p83/abs1/satz2 -/
def uebergang (anspruchOhneSchmerzengeld schmerzengeld leistungenDesBundes : Nat) : Nat × Nat :=
  let geht := min anspruchOhneSchmerzengeld leistungenDesBundes
  (geht, anspruchOhneSchmerzengeld - geht + schmerzengeld)

/-- § 83 Abs 2: Rückersatz nach dem Amtshaftungsgesetz, wenn der Berechtigte die Leistung auch danach hätte verlangen können.
@key p83/abs2 -/
def rueckersatzNachAmtshaftung (leistungErbracht : Bool) (auchNachAhgBeanspruchbar : Wertung) : Folge :=
  Folge.wenn (Wertung.und (Wertung.ofBool leistungErbracht) auchNachAhgBeanspruchbar)

/-! ## § 84: Wer entscheidet -/

/-- Wer über den Fall entscheidet oder welches Verfahren gilt. -/
inductive Zustaendigkeit where
  /-- Das Justizministerium. -/
  | justizministerium
  /-- Die Verfahrensbestimmungen des ASVG für Leistungssachen (§ 354). -/
  | leistungssachenNachAsvg
  deriving DecidableEq, Repr

/-- § 84 Abs 1 und 3: Grundsätzlich entscheidet das Justizministerium. Ist die Leistung der Österreichischen Gesundheitskasse übertragen, gelten für Streit zwischen Verletztem und Kasse die Verfahrensregeln für Leistungssachen, außer es ist nur strittig, ob Unfall oder Krankheit mit der Arbeit ursächlich zusammenhängt.
@key p84/abs1
@key p84/abs3/satz1
@key p84/abs3/satz2 -/
def zustaendig (leistungDerKasseUebertragen streitVerletzterGegenKasse nurUrsachenzusammenhangStrittig : Bool) : Zustaendigkeit :=
  if leistungDerKasseUebertragen && streitVerletzterGegenKasse && !nurUrsachenzusammenhangStrittig then .leistungssachenNachAsvg
  else .justizministerium

/-! ## Grenzfälle -/

/-- § 76: Jede Art des Ereignisses, Vorsatz, Krankheit. -/
theorem stvgArbeitsunfallGrenzen :
    unfallfuersorgeUnfall .beiDerArbeit .nein = .besteht ∧ unfallfuersorgeUnfall .arbeitsweg .nein = .besteht
      ∧ unfallfuersorgeUnfall .lebensrettung .nein = .besteht ∧ unfallfuersorgeUnfall .hilfeleistung .nein = .besteht
      ∧ unfallfuersorgeUnfall .blutspende .nein = .besteht ∧ unfallfuersorgeUnfall .sonstiges .nein = .ausgeschlossen
      ∧ unfallfuersorgeUnfall .beiDerArbeit .ja = .ausgeschlossen ∧ unfallfuersorgeUnfall .beiDerArbeit .offen = .offen
      ∧ unfallfuersorgeKrankheit .ja .ja .nein = .besteht ∧ unfallfuersorgeKrankheit .nein .ja .nein = .ausgeschlossen
      ∧ unfallfuersorgeKrankheit .ja .nein .nein = .ausgeschlossen ∧ unfallfuersorgeKrankheit .ja .ja .ja = .ausgeschlossen
      ∧ unfallfuersorgeUmfasst .ja = .besteht ∧ unfallfuersorgeUmfasst .nein = .ausgeschlossen := by decide

/-- §§ 77, 78: nach der Entlassung, Pauschbetrag, die Frist auf den Tag. -/
theorem stvgFortsetzungUndErsatzGrenzen :
    tagUndFamiliengeld true = .besteht ∧ tagUndFamiliengeld false = .ausgeschlossen
      ∧ fortsetzungNachEntlassung .ja .nein = .besteht ∧ fortsetzungNachEntlassung .ja .ja = .ausgeschlossen
      ∧ fortsetzungNachEntlassung .nein .nein = .ausgeschlossen
      ∧ ersatzAnDieKasse 1000 50 none = 1050 ∧ ersatzAnDieKasse 1000 50 (some 900) = 900
      ∧ ersatzanspruchRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 7, 12⟩ = .ja ∧ ersatzanspruchRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 7, 13⟩ = .nein := by decide +kernel

/-- §§ 83, 84: Schmerzengeld bleibt, Übergang höchstens in Höhe der Leistungen, Zuständigkeit. -/
theorem stvgUebergangGrenzen :
    uebergang 1000 500 700 = (700, 800) ∧ uebergang 600 500 700 = (600, 500) ∧ uebergang 0 500 700 = (0, 500)
      ∧ rueckersatzNachAmtshaftung true .ja = .besteht ∧ rueckersatzNachAmtshaftung false .ja = .ausgeschlossen
      ∧ rueckersatzNachAmtshaftung true .nein = .ausgeschlossen
      ∧ zustaendig true true false = .leistungssachenNachAsvg ∧ zustaendig true true true = .justizministerium
      ∧ zustaendig false true false = .justizministerium ∧ zustaendig true false false = .justizministerium := by decide

end AustrianLawLean.StVG.Unfallfuersorge
