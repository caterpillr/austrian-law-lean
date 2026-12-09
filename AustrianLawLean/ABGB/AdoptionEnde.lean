import AustrianLawLean.ABGB.Adoption
import AustrianLawLean.ABGB.AdoptionWirkung

/-!
# Widerruf und Aufhebung der Annahme an Kindesstatt (§§ 200 bis 203 ABGB)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. ABGB § 200 (`NOR40192997`), § 201
(`NOR40192998`), § 202 (`NOR40192999`), § 203 (`NOR40146818`). Mit `--datum 2028-01-01` abgefragt: dieselben Dokumentnummern, keine bekannte künftige
Fassung.

Zitate:
* **§ 200 Abs 1 ABGB:** „Die gerichtliche Bewilligung ist vom Gericht mit rückwirkender Kraft zu
  widerrufen: 1. von Amts wegen oder auf Antrag eines Vertragsteiles, wenn beim Abschluss des
  Annahmevertrages der Annehmende nicht entscheidungsfähig gewesen ist, außer er hat nach der Erlangung
  seiner Entscheidungsfähigkeit zu erkennen gegeben, dass er die Wahlkindschaft fortsetzen wolle; 2. von
  Amts wegen oder auf Antrag eines Vertragsteiles, wenn ein nicht entscheidungsfähiges Wahlkind selbst
  den Annahmevertrag geschlossen hat, außer es hat der gesetzliche Vertreter oder nach Erlangung der
  Entscheidungsfähigkeit das Wahlkind nachträglich zugestimmt oder das Gericht die verweigerte
  nachträgliche Zustimmung des gesetzlichen Vertreters im Sinne des § 192 Abs. 3 ersetzt; 3. von Amts
  wegen oder auf Antrag eines Vertragsteiles, wenn das Wahlkind durch mehr als eine Person angenommen
  worden ist, außer die Annehmenden sind im Zeitpunkt der Bewilligung miteinander verheiratet gewesen; 4.
  von Amts wegen oder auf Antrag eines Vertragsteiles, wenn der Annahmevertrag ausschließlich oder
  vorwiegend in der Absicht geschlossen worden ist, dem Wahlkind die Führung des Familiennamens des
  Wahlvaters oder der Wahlmutter zu ermöglichen oder den äußeren Schein einer Wahlkindschaft zur
  Verdeckung rechtswidriger geschlechtlicher Beziehungen zu schaffen; 5. auf Antrag eines Vertragsteiles,
  wenn der Annahmevertrag nicht schriftlich geschlossen worden ist und seit dem Eintritt der Rechtskraft
  des Bewilligungsbeschlusses nicht mehr als fünf Jahre verstrichen sind.“
* **§ 200 Abs 2 ABGB:** „Hat einer der Vertragsteile den Widerrufsgrund (Abs. 1 Z 1 bis 3 und 5) bei
  Abschließung des Annahmevertrages nicht gekannt, so gilt in seinem Verhältnis zum anderen Vertragsteil
  der Widerruf insoweit als Aufhebung (§ 201), als er dies beansprucht.“
* **§ 200 Abs 3 ABGB:** „Einem Dritten, der im Vertrauen auf die Gültigkeit der Annahme an Kindesstatt vor
  dem Widerruf Rechte erworben hat, kann nicht eingewendet werden, dass die Bewilligung widerrufen worden
  ist. Zum Nachteil eines der Vertragsteile, der den Widerrufsgrund bei Abschließung des Annahmevertrages
  nicht gekannt hat, kann ein Dritter nicht die Wirkungen des Widerrufes beanspruchen.“
* **§ 201 Abs 1 ABGB:** „Die Wahlkindschaft ist vom Gericht aufzuheben: 1. wenn die Erklärung eines
  Vertragsteiles oder eines Zustimmungsberechtigten durch List oder ungerechte und gegründete Furcht
  veranlasst worden ist und der Betroffene die Aufhebung binnen Jahresfrist nach Entdeckung der Täuschung
  oder Wegfall der Zwangslage beantragt; 2. von Amts wegen, wenn die Aufrechterhaltung der Wahlkindschaft
  das Wohl des minderjährigen oder nicht entscheidungsfähigen Wahlkindes ernstlich gefährden würde; 3. auf
  Antrag des Wahlkindes, wenn die Aufhebung nach Auflösung oder Nichtigerklärung der Ehe der Wahleltern
  oder des leiblichen Elternteils mit dem Wahlelternteil oder nach Auflösung oder Nichtigerklärung der
  eingetragenen Partnerschaft des leiblichen Elternteils mit dem Wahlelternteil oder nach dem Tode des
  Wahlvaters (der Wahlmutter) dem Wohle des Wahlkindes dient und nicht einem gerechtfertigten Anliegen
  des (der) von der Aufhebung betroffenen, wenn auch bereits verstorbenen Wahlvaters (Wahlmutter)
  widerspricht; 4. wenn der Wahlvater (die Wahlmutter) und das Wahlkind die Aufhebung beantragen.“
* **§ 201 Abs 2 ABGB:** „Besteht die Wahlkindschaft gegenüber einem Wahlvater und einer Wahlmutter, so
  darf die Aufhebung im Sinne des Abs. 1 nur beiden gegenüber bewilligt werden; die Aufhebung gegenüber
  einem von ihnen allein ist nur im Falle der Auflösung oder Nichtigerklärung ihrer Ehe zulässig.“
* **§ 202 ABGB:** „(1) Mit dem Eintritt der Rechtskraft des Aufhebungsbeschlusses erlöschen die durch die
  Annahme zwischen dem Wahlvater (der Wahlmutter) und dessen (deren) Nachkommen einerseits und dem
  Wahlkind und dessen Nachkommen andererseits begründeten Rechtsbeziehungen. (2) Mit diesem Zeitpunkt
  leben die familienrechtlichen Beziehungen zwischen den leiblichen Eltern und deren Verwandten einerseits
  und dem Wahlkind und dessen Nachkommen andererseits, soweit sie nach dem § 197 erloschen sind, wieder
  auf.“
* **§ 203 ABGB:** „Ein Widerruf oder eine Aufhebung aus anderen als den in den §§ 200 und 201
  angeführten Gründen ist unzulässig; ebenso eine vertragliche Einigung oder ein Rechtsstreit über die
  Anfechtung des Annahmevertrages.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 200 Abs 1 Z 3 und gemeinsamer Annahme durch Lebensgefährten: VfGH G247/2021 (Pkt 2.5.4, 2.6) äußert sich nur zu § 191 Abs 2, siehe „Spannungen“ in `Adoption.lean`.

**Herkunft der Z 3 (Issue #92, teilweise, 9. 12. 2026; Normtext im RIS gelesen):** Der Widerrufsgrund ist älter als die
Öffnung der gemeinsamen Annahme und wurde bei keiner der späteren Änderungen angepasst. In der Fassung vom 1. 1. 2012
stand er wortgleich in § 184 Abs 1 Z 3 ABGB (`NOR12017905`): „wenn das Wahlkind durch mehr als eine Person angenommen
worden ist, außer die Annehmenden sind im Zeitpunkt der Bewilligung miteinander verheiratet gewesen“. Ihm entsprach
damals das Verbot in § 179 Abs 2 Satz 1 ABGB (`NOR12017895`): „Die Annahme eines Wahlkindes durch mehr als eine Person,
sei es gleichzeitig, sei es, solange die Wahlkindschaft besteht, nacheinander, ist nur zulässig, wenn die Annehmenden
miteinander verheiratet sind.“ Das Verbot ist seither geändert (§ 191 Abs 2, VfGH G119-120/2014 und G247/2021), der
Widerrufsgrund in § 200 Abs 1 Z 3 (`NOR40192997`) nicht. Dass Z 3 deshalb als Gegenstück des alten Verbots zu lesen ist
(`z3Lesart`), ist eine eigene Überlegung aus dem Normvergleich, keine Aussage eines Gerichts oder der Materialien. Im Verfahren
G247/2021 kommt Z 3 nur in der Äußerung der Bundesregierung vor: Der VfGH habe in VfSlg 19.942/2014 (Rz 30 ff) einen
untrennbaren Zusammenhang zwischen § 191 Abs 2 erster Satz idF BGBl I Nr 15/2013 „und den §§193, 197 und 200 Abs1 Z3 ABGB
ausdrücklich verneint“. Eine Entscheidung zur Anwendung der Z 3 auf Lebensgefährten fehlt (OGH-Volltextsuche ab 6. 12. 2021
zu „Lebensgefährten“, „Wahlkind“, „Annahme an Kindes statt“, „G 247/2021“; VfGH-Volltext „200 Abs 1 Z 3“: keine Treffer).

Abgefragt wurde beim OGH (Justiz) zu `ABGB §193` bis `§195` und `§199`; zu §§ 200 bis 203 keine eigene
Abfrage, weil die Bestimmungen die Wirkungen der Annahme nur beenden und im Modul nichts über den Wortlaut
hinaus behauptet wird. Keine einschlägige Rechtsprechung gefunden (siehe `Adoption.lean`).

## Befunde

* **Ein mündlicher Vertrag blockiert die Bewilligung nicht, ist aber fünf Jahre widerrufbar
  (`muendlich_widerrufbar_nur_fuenf_jahre`):** § 192 Abs 1 verlangt den schriftlichen Vertrag; ist er
  trotzdem nicht schriftlich, widerruft das Gericht nur auf Antrag eines Vertragsteils, und nur bis fünf
  Jahre nach der Rechtskraft (§ 200 Abs 1 Z 5). Danach bleibt die Annahme bestehen. Alle anderen Gründe
  sind nicht befristet.
* **Zwei Annehmende ohne Paarbeziehung: widerrufbar (`ohne_paarbeziehung_widerrufbar`).** Für Lebensgefährten und
  eingetragene Partner folgt das Modell einer Lesart, nicht dem Wortlaut (`lebensgefaehrten_wortlaut_ne_lesart`,
  siehe „Spannungen“ in `Adoption.lean`).
* **Gutgläubige Dritte (`dritter_geschuetzt`):** Wer im Vertrauen auf die Gültigkeit Rechte erworben hat,
  muss den Widerruf nicht gegen sich gelten lassen (§ 200 Abs 3).
* **Aufhebung auch durch gemeinsamen Antrag (`gemeinsamer_antrag_hebt_auf`):** Wahlelternteil und Wahlkind
  können gemeinsam die Aufhebung beantragen (§ 201 Abs 1 Z 4). Dass eine vertragliche Einigung oder ein
  Rechtsstreit über die Anfechtung des Annahmevertrages unzulässig ist (§ 203 zweiter Halbsatz), ist nicht
  modelliert; `ohne_grund_unzulaessig` zeigt nur den ersten Halbsatz (kein Grund, keine Beendigung).
* **Beide oder keiner (`aufhebung_nur_gegen_beide`):** Die Aufhebung gegenüber nur einem von zwei
  Wahleltern ist nur bei Auflösung oder Nichtigerklärung ihrer Ehe zulässig (§ 201 Abs 2).
* **Aufhebung stellt wieder her (`aufhebung_stellt_leibliche_her`):** Mit der Rechtskraft des
  Aufhebungsbeschlusses leben die nach § 197 erloschenen Beziehungen zu den leiblichen Eltern wieder auf;
  die zu den Wahleltern erlöschen (§ 202). Das gilt für jede Annahmeart.
* **Kein sonstiger Grund (`ohne_grund_unzulaessig`):** Ohne einen Grund der §§ 200, 201 ist weder
  Widerruf noch Aufhebung zulässig (§ 203).

**Annahmen:** Gründe sind Tatsachen (Parameter); das Gericht prüft sie. Das Modell sagt, welche Gründe
zusammentreffen und ob die Annahme widerrufbar oder aufhebbar ist, nicht, ob das Gericht es tut. „Binnen
Jahresfrist“ heißt im Modell höchstens zwölf Monate seit der Entdeckung; „nicht mehr als fünf Jahre“
heißt höchstens 60 Monate (das Modell zählt ganze Monate, nicht Tage).

## Nicht modelliert

* Rückabwicklung (Folgen des Widerrufs im Einzelnen, Namensänderung, Unterhalt, Erbrechte bei
  Aufhebung), die Verfahren, die Abstufung zwischen Amtswegigkeit und Antrag nach Abs 1 Z 1 bis 4 (nur
  Z 5 ist nur auf Antrag), die Mitwirkung von Dritten und Wirkungen auf Nachkommen im Einzelnen.
* Der Tod des Wahlelternteils in § 201 Abs 1 Z 3 (als Tatsache `ereignis`), die Prüfung des Wohls des
  Wahlkindes und des gerechtfertigten Anliegens des Wahlelternteils (Wertungen, Parameter).
* Was „beanspruchen“ in § 200 Abs 2 im Einzelnen bewirkt (Aufhebung statt Widerruf).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.AdoptionEnde

open AustrianLawLean.ABGB.AdoptionWirkung
open AustrianLawLean.ABGB.Adoption (Paarbeziehung)

/-! ## Widerruf (§ 200) -/

/-- Die Gründe des § 200 Abs 1 Z 1 bis 5. -/
inductive Widerrufsgrund where
  /-- Z 1: Der Annehmende war beim Vertragsabschluss nicht entscheidungsfähig. -/
  | annehmenderNichtEntscheidungsfaehig
  /-- Z 2: Ein nicht entscheidungsfähiges Wahlkind hat selbst den Vertrag geschlossen. -/
  | wahlkindNichtEntscheidungsfaehig
  /-- Z 3: Mehrere Annehmende, nicht miteinander verheiratet. -/
  | mehrereNichtVerheiratet
  /-- Z 4: Namens- oder Scheinabsicht. -/
  | namensOderScheinabsicht
  /-- Z 5: Der Vertrag wurde nicht schriftlich geschlossen und seit der Rechtskraft sind nicht mehr als
      fünf Jahre verstrichen. -/
  | nichtSchriftlich
  deriving DecidableEq, Repr

/-- Die Tatsachen für den Widerruf. -/
structure WiderrufLage where
  /-- Z 1: Der Annehmende war nicht entscheidungsfähig. -/
  annehmenderNichtEntscheidungsfaehig : Bool := false
  /-- Z 1 Ausnahme: Er hat nach Erlangung der Entscheidungsfähigkeit zu erkennen gegeben, dass er die
      Wahlkindschaft fortsetzen wolle. -/
  annehmenderSetztFort : Bool := false
  /-- Z 2: Ein nicht entscheidungsfähiges Wahlkind hat selbst den Vertrag geschlossen. -/
  wahlkindNichtEntscheidungsfaehigSelbst : Bool := false
  /-- Z 2 Ausnahme: nachträgliche Zustimmung des gesetzlichen Vertreters oder (nach Erlangung der
      Entscheidungsfähigkeit) des Wahlkindes, oder gerichtliche Ersetzung nach § 192 Abs 3. -/
  nachtraeglichZugestimmt : Bool := false
  /-- Z 3: Das Wahlkind ist durch mehr als eine Person angenommen worden. -/
  mehrAlsEineAnnehmende : Bool := false
  /-- Z 3 Ausnahme („im Zeitpunkt der Bewilligung miteinander verheiratet“) und ihre Erweiterung:
      Beziehung der Annehmenden zueinander. Die Lesart (siehe „Spannungen“ in `Adoption.lean`) nimmt
      eingetragene Partner und Lebensgefährten von Z 3 aus. -/
  beziehung : Paarbeziehung := .verheiratet
  /-- Z 4: Der Vertrag wurde ausschließlich oder vorwiegend in Namens- oder Scheinabsicht geschlossen. -/
  namensOderSchein : Bool := false
  /-- Z 5: Der Vertrag wurde schriftlich geschlossen. -/
  schriftlich : Bool := true
  /-- Z 5: Monate seit dem Eintritt der Rechtskraft des Bewilligungsbeschlusses. -/
  monateSeitRechtskraft : Nat := 0
  deriving DecidableEq, Repr

/-- § 200 Abs 1 Z 3 nach dem reinen Wortlaut: Nur Annehmende, die „im Zeitpunkt der Bewilligung miteinander
    verheiratet gewesen“ sind, sind ausgenommen. -/
def z3Wortlaut (l : WiderrufLage) : Bool := l.mehrAlsEineAnnehmende && l.beziehung != .verheiratet

/-- § 200 Abs 1 Z 3 nach der Lesart des Modells (Lesart, keine Entscheidung): Die Ausnahme gilt auch für
    eingetragene Partner und Lebensgefährten, denn der VfGH hat die gemeinsame Annahme durch sie für
    zulässig erklärt (G119-120/2014, G247/2021); Z 3 trifft nur Annehmende ohne Paarbeziehung. -/
def z3Lesart (l : WiderrufLage) : Bool := l.mehrAlsEineAnnehmende && l.beziehung == .keine

/-- § 200 Abs 1 ABGB: Alle erfüllten Widerrufsgründe, in der Reihenfolge der Ziffern (Z 3 nach der
    Lesart `z3Lesart`). -/
def widerrufsgruende (l : WiderrufLage) : List Widerrufsgrund :=
  (if l.annehmenderNichtEntscheidungsfaehig && !l.annehmenderSetztFort
   then [Widerrufsgrund.annehmenderNichtEntscheidungsfaehig] else []) ++
  (if l.wahlkindNichtEntscheidungsfaehigSelbst && !l.nachtraeglichZugestimmt
   then [Widerrufsgrund.wahlkindNichtEntscheidungsfaehig] else []) ++
  (if z3Lesart l then [Widerrufsgrund.mehrereNichtVerheiratet] else []) ++
  (if l.namensOderSchein then [Widerrufsgrund.namensOderScheinabsicht] else []) ++
  (if !l.schriftlich && decide (l.monateSeitRechtskraft ≤ 60) then [Widerrufsgrund.nichtSchriftlich] else [])

/-- Wie `widerrufsgruende`, aber Z 3 nach dem reinen Wortlaut (`z3Wortlaut`). -/
def widerrufsgruendeWortlaut (l : WiderrufLage) : List Widerrufsgrund :=
  (if l.annehmenderNichtEntscheidungsfaehig && !l.annehmenderSetztFort
   then [Widerrufsgrund.annehmenderNichtEntscheidungsfaehig] else []) ++
  (if l.wahlkindNichtEntscheidungsfaehigSelbst && !l.nachtraeglichZugestimmt
   then [Widerrufsgrund.wahlkindNichtEntscheidungsfaehig] else []) ++
  (if z3Wortlaut l then [Widerrufsgrund.mehrereNichtVerheiratet] else []) ++
  (if l.namensOderSchein then [Widerrufsgrund.namensOderScheinabsicht] else []) ++
  (if !l.schriftlich && decide (l.monateSeitRechtskraft ≤ 60) then [Widerrufsgrund.nichtSchriftlich] else [])

/-- Ist die Bewilligung zu widerrufen (mindestens ein Grund)? -/
def widerrufbar (l : WiderrufLage) : Bool := !(widerrufsgruende l).isEmpty

/-- § 200 Abs 1: Von Amts wegen oder auf Antrag (Z 1 bis 4), nur auf Antrag (Z 5). -/
def Widerrufsgrund.vonAmtsWegen : Widerrufsgrund → Bool
  | .nichtSchriftlich => false
  | _ => true

/-- § 200 Abs 2: Hat ein Vertragsteil den Grund (Z 1 bis 3 und 5; nicht Z 4) nicht gekannt, so gilt der
    Widerruf ihm gegenüber, wenn er es beansprucht, als Aufhebung. -/
def gilt_als_aufhebung (g : Widerrufsgrund) (nichtGekannt beansprucht : Bool) : Bool :=
  decide (g ≠ .namensOderScheinabsicht) && nichtGekannt && beansprucht

/-- § 200 Abs 3 ABGB: Kann einem Dritten, der im Vertrauen auf die Gültigkeit Rechte erworben hat, der
    Widerruf eingewendet werden? Nur wenn er nicht (im Vertrauen) Rechte erworben hat. -/
def widerrufGegenDritten (imVertrauenErworben : Bool) : Bool := !imVertrauenErworben

/-- § 200 Abs 1 Z 5: Ein mündlicher Vertrag ist nur bis fünf Jahre nach der Rechtskraft widerrufbar:
    Nach fünf Jahren ist er (aus diesem Grund) nicht mehr widerrufbar. -/
theorem muendlich_widerrufbar_nur_fuenf_jahre (l : WiderrufLage) (h : l.schriftlich = false) :
    Widerrufsgrund.nichtSchriftlich ∈ widerrufsgruende l ↔ l.monateSeitRechtskraft ≤ 60 := by
  simp [widerrufsgruende, h]

/-- § 200 Abs 1 Z 3: Wurde das Wahlkind von mehreren Personen angenommen, die keine Paarbeziehung haben,
    ist die Bewilligung zu widerrufen (Wortlaut und Lesart stimmen hier überein). -/
theorem ohne_paarbeziehung_widerrufbar (l : WiderrufLage) (h1 : l.mehrAlsEineAnnehmende = true)
    (h2 : l.beziehung = .keine) : widerrufbar l = true := by
  have hm : Widerrufsgrund.mehrereNichtVerheiratet ∈ widerrufsgruende l := by
    simp [widerrufsgruende, z3Lesart, h1, h2]
  unfold widerrufbar
  cases hl : widerrufsgruende l with
  | nil => rw [hl] at hm; simp at hm
  | cons _ _ => rfl

/-- Der Unterschied zwischen Wortlaut und Lesart am Beispiel: Zwei Lebensgefährten haben gemeinsam
    angenommen. Nach dem reinen Wortlaut von § 200 Abs 1 Z 3 wäre die Bewilligung zu widerrufen, nach der
    Lesart des Modells nicht (eine Entscheidung dazu gibt es nicht). -/
theorem lebensgefaehrten_wortlaut_ne_lesart :
    widerrufsgruendeWortlaut { mehrAlsEineAnnehmende := true, beziehung := .lebensgefaehrten } ≠
      widerrufsgruende { mehrAlsEineAnnehmende := true, beziehung := .lebensgefaehrten } := by decide

/-- § 200 Abs 3 Satz 1: Gegen einen gutgläubigen Dritten wirkt der Widerruf nicht. -/
theorem dritter_geschuetzt : widerrufGegenDritten true = false := by decide

/-- § 200 Abs 1 Z 1: Setzt der Annehmende nach Erlangung der Entscheidungsfähigkeit die Wahlkindschaft
    fort, entfällt dieser Grund; dann bleibt (ohne andere Gründe) kein Widerrufsgrund. -/
theorem fortsetzung_heilt (l : WiderrufLage) (h : l.annehmenderSetztFort = true) :
    Widerrufsgrund.annehmenderNichtEntscheidungsfaehig ∉ widerrufsgruende l := by
  simp [widerrufsgruende, h]

/-! ## Aufhebung (§ 201), Wirkungen (§ 202) und Unzulässigkeit sonstiger Gründe (§ 203) -/

/-- Die Gründe des § 201 Abs 1 Z 1 bis 4. -/
inductive Aufhebungsgrund where
  /-- Z 1: List oder Furcht, Antrag binnen Jahresfrist. -/
  | listOderFurcht
  /-- Z 2: von Amts wegen, Wohl des Wahlkindes ernstlich gefährdet. -/
  | wohlGefaehrdet
  /-- Z 3: Antrag des Wahlkindes nach Auflösung der Ehe oder Partnerschaft oder dem Tod. -/
  | antragWahlkindNachEreignis
  /-- Z 4: gemeinsamer Antrag von Wahlelternteil und Wahlkind. -/
  | gemeinsamerAntrag
  deriving DecidableEq, Repr

/-- Die Tatsachen für die Aufhebung. -/
structure AufhebungLage where
  /-- Z 1: Die Erklärung wurde durch List oder ungerechte und gegründete Furcht veranlasst. -/
  listOderFurcht : Bool := false
  /-- Z 1: Monate seit der Entdeckung der Täuschung oder dem Wegfall der Zwangslage (Antrag binnen
      Jahresfrist, also höchstens zwölf). -/
  monateSeitEntdeckung : Nat := 0
  /-- Z 1: Der Betroffene hat die Aufhebung beantragt. -/
  antragGestellt : Bool := false
  /-- Z 2: Die Aufrechterhaltung würde das Wohl des minderjährigen oder nicht entscheidungsfähigen
      Wahlkindes ernstlich gefährden. Wertung. -/
  wohlErnstlichGefaehrdet : Bool := false
  /-- Z 3: Auflösung oder Nichtigerklärung der Ehe oder der Partnerschaft oder Tod des Wahlelternteils. -/
  ereignis : Bool := false
  /-- Z 3: Das Wahlkind hat die Aufhebung beantragt. -/
  antragWahlkind : Bool := false
  /-- Z 3: Die Aufhebung dient dem Wohl des Wahlkindes. Wertung. -/
  dientWohlDesWahlkindes : Bool := false
  /-- Z 3: Die Aufhebung widerspricht einem gerechtfertigten Anliegen des betroffenen Wahlelternteils.
      Wertung. -/
  widerspricht : Bool := false
  /-- Z 4: Wahlelternteil und Wahlkind beantragen gemeinsam die Aufhebung. -/
  beideBeantragen : Bool := false
  deriving DecidableEq, Repr

/-- § 201 Abs 1 ABGB: Alle erfüllten Aufhebungsgründe. -/
def aufhebungsgruende (l : AufhebungLage) : List Aufhebungsgrund :=
  (if l.listOderFurcht && l.antragGestellt && decide (l.monateSeitEntdeckung ≤ 12)
   then [Aufhebungsgrund.listOderFurcht] else []) ++
  (if l.wohlErnstlichGefaehrdet then [Aufhebungsgrund.wohlGefaehrdet] else []) ++
  (if l.ereignis && l.antragWahlkind && l.dientWohlDesWahlkindes && !l.widerspricht
   then [Aufhebungsgrund.antragWahlkindNachEreignis] else []) ++
  (if l.beideBeantragen then [Aufhebungsgrund.gemeinsamerAntrag] else [])

/-- Ist die Wahlkindschaft aufzuheben (mindestens ein Grund)? -/
def aufhebbar (l : AufhebungLage) : Bool := !(aufhebungsgruende l).isEmpty

/-- § 201 Abs 2 ABGB: Besteht die Wahlkindschaft gegenüber einem Wahlvater und einer Wahlmutter, so ist
    die Aufhebung nur beiden gegenüber zulässig; gegenüber nur einem von ihnen allein nur bei Auflösung
    oder Nichtigerklärung ihrer Ehe. -/
def aufhebungZulaessigGegenueber (zweiWahleltern gegenNurEinen eheAufgeloest : Bool) : Bool :=
  !(zweiWahleltern && gegenNurEinen) || eheAufgeloest

/-- § 203 ABGB: Zulässig ist nur, was einen Grund der §§ 200, 201 hat. -/
def beendigungZulaessig (w : WiderrufLage) (a : AufhebungLage) : Bool := widerrufbar w || aufhebbar a

/-- § 201 Abs 1 Z 4: Beantragen Wahlelternteil und Wahlkind gemeinsam die Aufhebung, ist die
    Wahlkindschaft aufzuheben. -/
theorem gemeinsamer_antrag_hebt_auf (l : AufhebungLage) (h : l.beideBeantragen = true) :
    aufhebbar l = true := by
  have hm : Aufhebungsgrund.gemeinsamerAntrag ∈ aufhebungsgruende l := by simp [aufhebungsgruende, h]
  unfold aufhebbar
  cases hl : aufhebungsgruende l with
  | nil => rw [hl] at hm; simp at hm
  | cons _ _ => rfl

/-- § 201 Abs 2: Gegenüber einem von zwei Wahleltern allein nur bei aufgelöster Ehe zulässig. -/
theorem aufhebung_nur_gegen_beide :
    aufhebungZulaessigGegenueber true true false = false ∧
    aufhebungZulaessigGegenueber true true true = true ∧
    aufhebungZulaessigGegenueber true false false = true ∧
    aufhebungZulaessigGegenueber false true false = true := by decide

/-- § 203: Ohne einen Widerrufs- und ohne einen Aufhebungsgrund ist die Beendigung unzulässig. -/
theorem ohne_grund_unzulaessig (w : WiderrufLage) (a : AufhebungLage)
    (hw : widerrufsgruende w = []) (ha : aufhebungsgruende a = []) :
    beendigungZulaessig w a = false := by
  simp [beendigungZulaessig, widerrufbar, aufhebbar, hw, ha]

/-- Die Standardlage hat keinen Grund. -/
example : beendigungZulaessig {} {} = false := by decide

/-! ### Wirkungen der Aufhebung (§ 202) -/

/-- Welche Beziehungen bestehen (familienrechtlich) noch. -/
structure Beziehungen where
  /-- Zu den Wahleltern (und deren Nachkommen). -/
  wahl : Bool
  /-- Zur leiblichen Mutter (und ihren Verwandten). -/
  mutter : Bool
  /-- Zum leiblichen Vater (und seinen Verwandten). -/
  vater : Bool
  deriving DecidableEq, Repr

/-- Die Beziehungen nach der Annahme (§ 197): zu den Wahleltern, und zu den leiblichen Eltern, soweit
    nicht erloschen. -/
def nachAnnahme (art : Annahmeart) : Beziehungen :=
  ⟨true, !(erloschen art).mutter, !(erloschen art).vater⟩

/-- § 202 Abs 1 und 2 ABGB: Mit der Rechtskraft der Aufhebung erlöschen die Beziehungen zu den Wahleltern
    und die nach § 197 erloschenen Beziehungen zu den leiblichen Eltern leben wieder auf. -/
def nachAufhebung (art : Annahmeart) (b : Beziehungen) : Beziehungen :=
  ⟨false, b.mutter || (erloschen art).mutter, b.vater || (erloschen art).vater⟩

/-- Nach der Aufhebung bestehen zu beiden leiblichen Eltern wieder Beziehungen und keine zu den
    Wahleltern, bei jeder Annahmeart. -/
theorem aufhebung_stellt_leibliche_her (art : Annahmeart) :
    nachAufhebung art (nachAnnahme art) = ⟨false, true, true⟩ := by
  cases art with
  | ehegattenGemeinsam => rfl
  | einzelnerWahlvater a => cases a <;> rfl
  | einzelneWahlmutter a => cases a <;> rfl
  | partnerKind e => cases e <;> rfl

example : (nachAnnahme .ehegattenGemeinsam) = ⟨true, false, false⟩ := by decide
example : (nachAnnahme (.partnerKind .vater)) = ⟨true, true, false⟩ := by decide

/-! ## Beispiele (Nicht-Leerheit) -/

example : widerrufsgruende {} = [] := by decide
example : widerrufbar {} = false := by decide
example : widerrufsgruende { annehmenderNichtEntscheidungsfaehig := true } =
    [.annehmenderNichtEntscheidungsfaehig] := by decide
example : widerrufsgruende { annehmenderNichtEntscheidungsfaehig := true, annehmenderSetztFort := true } = [] := by
  decide
example : widerrufsgruende { wahlkindNichtEntscheidungsfaehigSelbst := true } =
    [.wahlkindNichtEntscheidungsfaehig] := by decide
example : widerrufsgruende { wahlkindNichtEntscheidungsfaehigSelbst := true, nachtraeglichZugestimmt := true } =
    [] := by decide
example : widerrufsgruende { mehrAlsEineAnnehmende := true, beziehung := .keine } =
    [.mehrereNichtVerheiratet] := by decide
example : widerrufsgruende { mehrAlsEineAnnehmende := true } = [] := by decide
example : widerrufsgruende { mehrAlsEineAnnehmende := true, beziehung := .lebensgefaehrten } = [] := by decide
example : widerrufsgruende { mehrAlsEineAnnehmende := true, beziehung := .eingetragenePartner } = [] := by decide
example : widerrufsgruendeWortlaut { mehrAlsEineAnnehmende := true, beziehung := .lebensgefaehrten } =
    [.mehrereNichtVerheiratet] := by decide
example : widerrufsgruende { namensOderSchein := true } = [.namensOderScheinabsicht] := by decide
example : widerrufsgruende { schriftlich := false, monateSeitRechtskraft := 60 } = [.nichtSchriftlich] := by decide
example : widerrufsgruende { schriftlich := false, monateSeitRechtskraft := 61 } = [] := by decide
example : Widerrufsgrund.nichtSchriftlich.vonAmtsWegen = false := by decide
example : Widerrufsgrund.namensOderScheinabsicht.vonAmtsWegen = true := by decide
example : gilt_als_aufhebung .nichtSchriftlich true true = true := by decide
example : gilt_als_aufhebung .namensOderScheinabsicht true true = false := by decide
example : widerrufGegenDritten false = true := by decide

example : aufhebungsgruende {} = [] := by decide
example : aufhebungsgruende { listOderFurcht := true, antragGestellt := true, monateSeitEntdeckung := 12 } =
    [.listOderFurcht] := by decide
example : aufhebungsgruende { listOderFurcht := true, antragGestellt := true, monateSeitEntdeckung := 13 } =
    [] := by decide
example : aufhebungsgruende { wohlErnstlichGefaehrdet := true } = [.wohlGefaehrdet] := by decide
example : aufhebungsgruende { ereignis := true, antragWahlkind := true, dientWohlDesWahlkindes := true } =
    [.antragWahlkindNachEreignis] := by decide
def aufhebungMitWiderspruch : AufhebungLage :=
  { ereignis := true, antragWahlkind := true, dientWohlDesWahlkindes := true, widerspricht := true }

example : aufhebungsgruende aufhebungMitWiderspruch = [] := by decide
example : aufhebungsgruende { beideBeantragen := true } = [.gemeinsamerAntrag] := by decide
example : beendigungZulaessig { namensOderSchein := true } {} = true := by decide
example : beendigungZulaessig {} { beideBeantragen := true } = true := by decide

end AustrianLawLean.ABGB.AdoptionEnde
