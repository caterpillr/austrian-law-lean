import AustrianLawLean.DHG.Haftung

/-!
# Dienstnehmerhaftung gegenüber Dritten: Vergütung und Rückgriff, Streitverkündung (§§ 3, 4 DHG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Dienstnehmerhaftpflichtgesetz (Gesetzesnummer 10008209), Art. I § 3 (`NOR12095206`) und § 4
(`NOR12095207`). Eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 3 Abs 1 DHG:** „Wird ein Dienstnehmer zum Ersatz des Schadens herangezogen, den er bei Erbringung seiner Dienstleistungen einem Dritten zugefügt hat, so hat er dies dem Dienstgeber
  unverzüglich mitzuteilen und ihm im Falle der Klage den Streit zu verkündigen.“
* **§ 3 Abs 2 DHG:** „Hat der Dienstnehmer im Einverständnis mit dem Dienstgeber oder auf Grund eines rechtskräftigen Urteils dem Dritten den durch ein Versehen zugefügten Schaden ersetzt, so
  kann er die Vergütung des solcherart Geleisteten und der ihm erwachsenen notwendigen Prozeß- und Exekutionskosten zum Teil oder, sofern der Schaden durch einen minderen Grad des Versehens
  zugefügt worden ist, zur Gänze vom Dienstgeber verlangen, wenn der Dienstgeber auf Grund der §§ 1313a bis 1316 des allgemeinen bürgerlichen Gesetzbuches oder auf Grund einer anderen
  gesetzlichen Verpflichtung vom Dritten zum Ersatz des Schadens in Anspruch hätte genommen werden können und das Verlangen des Dienstnehmers der Billigkeit entspricht. § 2 Abs. 2 ist anzuwenden.“
* **§ 3 Abs 3 DHG:** „Hat der Dienstnehmer im Einverständnis mit dem Dienstgeber oder auf Grund eines rechtskräftigen Urteils dem Dritten den durch eine entschuldbare Fehlleistung zugefügten
  Schaden ersetzt, so kann er jedoch die Vergütung des solcherart Geleisteten und der ihm erwachsenen notwendigen Prozeß- und Exekutionskosten zur Gänze vom Dienstgeber verlangen, wenn dieser auf Grund
  der §§ 1313a bis 1316 des allgemeinen bürgerlichen Gesetzbuches oder auf Grund einer anderen gesetzlichen Verpflichtung von Dritten zum Ersatz des Schadens in Anspruch hätte genommen werden können.“
* **§ 3 Abs 4 DHG:** „Unterläßt es der Dienstnehmer, dem Dienstgeber den Streit zu verkündigen, so verliert er zwar nicht das Recht auf Vergütung gegenüber dem Dienstgeber, doch kann ihm dieser alle wider
  den Dritten unausgeführt gebliebenen Einwendungen entgegensetzen und sich dadurch von der Verfügung in dem Maße befreien, als erkannt wird, daß diese Einwendungen, wenn von ihnen der gehörige Gebrauch gemacht
  worden wäre, eine andere Entscheidung gegen den Dritten veranlaßt hätten.“
* **§ 4 Abs 1 DHG:** „Wird ein Dienstgeber auf Grund der §§ 1313a bis 1316 des allgemeinen bürgerlichen Gesetzbuches oder auf Grund einer anderen gesetzlichen Verpflichtung vom Dritten zum Ersatz des Schadens
  herangezogen, den sein Dienstnehmer bei Erbringung seiner Dienstleistungen einem Dritten zugefügt hat, so hat er dies dem Dienstnehmer unverzüglich mitzuteilen und ihm im Falle der Klage den Streit zu verkündigen.“
* **§ 4 Abs 2 DHG:** „Hat der Dienstgeber im Einverständnis mit dem Dienstnehmer oder auf Grund eines rechtskräftigen Urteils dem Dritten den Schaden ersetzt, so hat er einen die Vergütung des solcherart
  Geleisteten und der ihm erwachsenen notwendigen Prozeß- und Exekutionskosten umfassenden Rückgriffsanspruch gegen den Dienstnehmer, es sei denn, daß der Dienstnehmer den Schaden durch ein Versehen zugefügt
  hat und das Gericht aus Gründen der Billigkeit den Rückersatz mäßigt oder, sofern der Schaden durch einen minderen Grad des Versehens zugefügt worden ist, ganz erläßt. § 2 Abs. 2 ist anzuwenden.“
* **§ 4 Abs 3 DHG:** „Hat der Dienstgeber dem Dritten den Schaden ersetzt, den der Dienstnehmer dem Dritten durch eine entschuldbare Fehlleistung zugefügt hat, so hat der Dienstgeber jedoch gegen den Dienstnehmer
  keinen Rückgriffsanspruch.“
* **§ 4 Abs 4 DHG:** „Unterläßt es der Dienstgeber, dem Dienstnehmer den Streit zu verkündigen, so verliert er zwar nicht das Recht auf Vergütung gegenüber dem Dienstnehmer, doch kann ihm dieser (alle) wider den
  Dritten unausgeführt gebliebenen Einwendungen entgegensetzen und sich dadurch von der Vergütung in dem Maße befreien, als erkannt wird, daß diese Einwendungen, wenn von ihnen der gehörige Gebrauch gemacht worden
  wäre, eine andere Entscheidung gegen den Dritten veranlaßt hätten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "DHG §4" --gericht Justiz --text` und `"DHG §6"` (je die zehn ersten Rechtssätze). Aus dem Wortlaut der Rechtssätze:
* **OGH RS0054917** (Norm DHG § 3; DHG § 4): „Die Fassung der Bestimmung des § 4 Abs 2 DHG („Hat der Dienstgeber .... ersetzt, so hat er einen .... Rückgriffsanspruch gegen den Dienstnehmer“) läßt nur den (Umkehrschluß)
  Schluß zu, daß eine Ersatzleistung des Arbeitgebers ohne Einverständnis mit dem Arbeitnehmer und ohne rechtskräftiges Urteil den Rückgriffsanspruch gegen den Arbeitnehmer überhaupt ausschließt (entgegen Rainer in JBl 1980,469 ff).“
  Das Modell folgt dem: `Zahlungsgrund.ohneEinverstaendnisOderUrteil` gibt keinen Anspruch.
* **OGH RS0054490** (Norm DHG § 4 Abs 2): „„Auf Grund eines Urteils“ gemäß § 4 Abs 2 DHG setzt voraus, daß die Zahlungspflicht durch ein Urteil auferlegt wurde; daher bewirkt eine Leistung auf Grund eines außergerichtlichen Vergleiches aus
  Anlaß und im Zuge des Schadenersatzprozesses den Verlust des Rückgriffsrechtes.“ Ein solcher Vergleich ohne Einverständnis des Dienstnehmers ist im Modell der Zahlungsgrund `ohneEinverstaendnisOderUrteil`.
* **OGH RS0038121** (Norm DHG § 3; DHG § 4; DHG § 6): „Der Rückgriffsanspruch entsteht erst nach Ersatzleistung des Dienstgebers an den Dritten. Solange der Dienstgeber dem Dritten den Schaden nicht ersetzt hat, steht ihm ein
  Rückgriffsanspruch gegen den Dienstnehmer daher nicht zu.“ Im Modell der Parameter `geleistetCent` (0 heißt: noch nicht ersetzt).
* **OGH RS0035598** (Norm DHG § 3; DHG § 4): „Im Falle der Unterlassung einer Streitverkündigung bleiben der Anspruch des einen Teiles, aber auch die Einwendungen des anderen Teiles, die gegen den Dritten zu seinem Nachteil
  nicht angeführt wurden, gewahrt; im Falle einer freiwilligen Zahlung ohne Einverständnis des anderen Partners und ohne Vorliegen eines rechtskräftigen Urteils aus dem sich die Zahlungspflicht ergibt, besteht der
  Rückgriffsanspruch überhaupt nicht […].“
* **OGH RS0117947** (Norm DHG § 2; DHG § 4): „Der Rückgriffsanspruch eines Dienstgebers, der ohne Einverständnis mit dem schadensverursachenden Dienstnehmer dem Geschädigten Ersatz leistet, ist nur bei Leistungen nach
  Schadenersatzrecht ausgeschlossen, nicht aber bei erbrachten Erfüllungshandlungen und (oder) erfüllten Gewährleistungsansprüchen. Hier liegt kein Drittschaden sondern ein Eigenschaden des Dienstgebers vor.“
  Ob eine Leistung Ersatz eines Drittschadens oder Erfüllung ist, ist Einzelfall; das Modell nimmt einen Drittschaden an (siehe Parameter).

Kein Praxisfall: Zu den Beträgen gibt es keinen gefestigten Rechtssatz mit Zahlen; die Mäßigung im Rückgriff folgt § 2 Abs 2 und ist Ermessen (siehe `DHG.Haftung`).

## Befunde

* Der Rückgriff des Dienstgebers entsteht nur, wenn der Dienstgeber tatsächlich geleistet hat und entweder der Dienstnehmer einverstanden war oder ein rechtskräftiges Urteil vorliegt
  (`rueckgriff_nur_nach_leistung`, `rueckgriff_nur_bei_einverstaendnis_oder_urteil`). Ohne beides gibt es keinen Anspruch, nicht „einen geminderten“ (RS0054917).
* Beide Seiten bekommen höchstens die tatsächlich geleistete Summe samt notwendigen Kosten (`rueckgriff_hoechstens_summe`, `verguetung_hoechstens_summe`); der Dienstnehmer bekommt bei grobem Versehen
  nur einen Teil, nie die Gänze (`verguetung_grob_nie_gaenze`), bei entschuldbarer Fehlleistung die Gänze (`verguetung_entschuldbar_gaenze`), der Dienstgeber bei dieser Fehlleistung nichts (`rueckgriff_entschuldbar_nie`).
* Die unterlassene Streitverkündung kürzt nie über das hinaus, was die unausgeführten Einwendungen bewirkt hätten, und gar nicht bei erfolgter Streitverkündung (`streitverkuendung_nie_mehr`,
  `verkuendet_keine_kuerzung`).

## Nicht modelliert

* Vorsatz beim Rückgriff des Dienstnehmers: § 3 Abs 2 nennt das „Versehen“; das Modell gibt dem Dienstnehmer bei Vorsatz keinen Anspruch (Lesart, ohne gelesenen Rechtssatz), der Dienstgeber behält den vollen Rückgriff.
* Der Umfang der Mäßigung und der Billigkeitsprüfung (Parameter `billig`); die Einordnung als Drittschaden oder Erfüllung (RS0117947), mehrere Schädiger und Regressquoten (RS0109980).
* Die unverzügliche Mitteilung (Abs 1) und ihre Folgen; die Wirkung der Streitverkündung im Einzelnen (Bindung an die Feststellungen des Vorprozesses, RS0107338, RS0038096).
* Verjährung und Erlöschen der Ansprüche (siehe `DHG.Fristen`), der Anspruch aus § 1014 ABGB.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.DHG.Rueckgriff

open AustrianLawLean.DHG.Haftung (Grad Geltung untergrenze obergrenze)

/-- Warum der Dritte bezahlt wurde: Voraussetzung für Vergütung und Rückgriff (§ 3 Abs 2 und 3, § 4 Abs 2). -/
inductive Zahlungsgrund where
  /-- Im Einverständnis mit dem anderen Teil des Dienstverhältnisses. -/
  | einverstaendnis
  /-- Auf Grund eines rechtskräftigen Urteils. -/
  | rechtskraeftigesUrteil
  /-- Freiwillig oder durch außergerichtlichen Vergleich, ohne Einverständnis und ohne rechtskräftiges Urteil (RS0054917, RS0054490). -/
  | ohneEinverstaendnisOderUrteil
  deriving DecidableEq, Repr

/-- Ob der Zahlungsgrund Vergütung oder Rückgriff überhaupt eröffnet. -/
def Zahlungsgrund.eroeffnet : Zahlungsgrund → Bool
  | .einverstaendnis => true
  | .rechtskraeftigesUrteil => true
  | .ohneEinverstaendnisOderUrteil => false

/-- Warum es keinen Anspruch gibt. -/
inductive Grund where
  /-- § 4 Abs 3: entschuldbare Fehlleistung, kein Rückgriff des Dienstgebers. -/
  | entschuldbareFehlleistung
  /-- RS0038121: Der Anspruch entsteht erst nach der Ersatzleistung an den Dritten (hier: noch nichts geleistet). -/
  | nochNichtGeleistet
  /-- RS0054917: Leistung ohne Einverständnis und ohne rechtskräftiges Urteil. -/
  | ohneEinverstaendnisOderUrteil
  /-- § 3 Abs 2 und 3: Der Dienstgeber hätte vom Dritten nicht in Anspruch genommen werden können. -/
  | dienstgeberHaetteNichtGehaftet
  /-- § 3 Abs 2 am Ende: Das Verlangen entspricht nicht der Billigkeit. -/
  | nichtBillig
  /-- § 3 Abs 2: Vorsatz ist kein Versehen (Lesart). -/
  | vorsatzKeinVersehen
  deriving DecidableEq, Repr

/-- Der Anspruch: Summen, die das Gericht zusprechen darf. -/
inductive Anspruch where
  /-- Das DHG gilt nicht (aus dem genannten Grund, `Haftung.Geltung`). -/
  | ausserhalbDHG (grund : Geltung)
  /-- Kein Anspruch. -/
  | keiner (grund : Grund)
  /-- Anspruch: zwischen `unter` und `ober` Cent (beide eingeschlossen). -/
  | zwischen (unter ober : Nat)
  deriving DecidableEq, Repr

/-- Ob der Betrag z (Cent) zulässig ist: `none` außerhalb des DHG, `some false` ohne Anspruch, sonst innerhalb der Grenzen. -/
def Anspruch.zulaessig : Anspruch → Nat → Option Bool
  | .ausserhalbDHG _, _ => none
  | .keiner _, z => some (decide (z = 0))
  | .zwischen u o, z => some (decide (u ≤ z ∧ z ≤ o))

/-! ## § 4: Rückgriff des Dienstgebers -/

/-- Sachverhalt für den Rückgriff des Dienstgebers (§ 4 Abs 2 und 3). -/
structure Regress where
  /-- Ob das DHG gilt (`Haftung.geltung`). -/
  geltung : Geltung
  /-- Grad des Verschuldens des Dienstnehmers (Parameter). -/
  grad : Grad
  /-- Warum der Dienstgeber den Dritten bezahlt hat. -/
  zahlungsgrund : Zahlungsgrund
  /-- Das, was der Dienstgeber dem Dritten tatsächlich ersetzt hat, in Cent (0: noch nichts). -/
  geleistetCent : Nat
  /-- Die dem Dienstgeber erwachsenen notwendigen Prozeß- und Exekutionskosten in Cent. -/
  kostenCent : Nat

/-- § 4 Abs 2: Die Vergütung des Geleisteten samt notwendigen Prozeß- und Exekutionskosten. -/
def Regress.summe (r : Regress) : Nat := r.geleistetCent + r.kostenCent

/-- § 4 Abs 2 und 3: Die Rechtsfolge des Rückgriffs. Zuerst die Geltung (`Haftung.Geltung.gilt`), dann Leistung (RS0038121), dann Zahlungsgrund (RS0054917), dann der Grad: entschuldbare
    Fehlleistung kein Rückgriff (Abs 3), sonst nach `Haftung.untergrenze` und `Haftung.obergrenze` mit der Summe als Anspruch (Abs 2). -/
def rueckgriff (r : Regress) : Anspruch :=
  if !r.geltung.gilt then .ausserhalbDHG r.geltung
  else if r.geleistetCent = 0 then .keiner .nochNichtGeleistet
  else if !r.zahlungsgrund.eroeffnet then .keiner .ohneEinverstaendnisOderUrteil
  else match r.grad with
    | .entschuldbareFehlleistung => .keiner .entschuldbareFehlleistung
    | g => .zwischen (untergrenze g r.summe) (obergrenze g r.summe)

/-! ### Sätze zu § 4 -/

/-- Befund (§ 4 Abs 2, RS0038121): Wer nichts geleistet hat, hat keinen Rückgriff, wo das DHG gilt. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem rueckgriff_nur_nach_leistung (r : Regress) (hg : r.geltung.gilt = true) (h : r.geleistetCent = 0) :
    rueckgriff r = .keiner .nochNichtGeleistet := by
  simp [rueckgriff, hg, h]

/-- Befund (§ 4 Abs 2, RS0054917): Ohne Einverständnis und ohne rechtskräftiges Urteil gibt es keinen Rückgriff, auch wenn der Dienstgeber geleistet hat. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem rueckgriff_nur_bei_einverstaendnis_oder_urteil (r : Regress) (hg : r.geltung.gilt = true) (h0 : r.geleistetCent ≠ 0)
    (hz : r.zahlungsgrund = .ohneEinverstaendnisOderUrteil) : rueckgriff r = .keiner .ohneEinverstaendnisOderUrteil := by
  simp [rueckgriff, hg, h0, hz, Zahlungsgrund.eroeffnet]

/-- Befund (§ 4 Abs 3): Bei entschuldbarer Fehlleistung hat der Dienstgeber nie einen Rückgriff, wenn das DHG gilt (ob aus dem einen oder anderen Grund). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem rueckgriff_entschuldbar_nie (r : Regress) (hg : r.geltung.gilt = true) (h : r.grad = .entschuldbareFehlleistung) :
    ∃ g, rueckgriff r = .keiner g := by
  by_cases h0 : r.geleistetCent = 0
  · exact ⟨_, rueckgriff_nur_nach_leistung r hg h0⟩
  · by_cases hz : r.zahlungsgrund.eroeffnet = true
    · exact ⟨.entschuldbareFehlleistung, by simp [rueckgriff, hg, h0, hz, h]⟩
    · exact ⟨.ohneEinverstaendnisOderUrteil, by simp [rueckgriff, hg, h0, hz]⟩

/-- Befund (§ 4 Abs 2): Der Rückgriff übersteigt nie die Summe aus dem Geleisteten und den notwendigen Kosten (Obergrenze höchstens `summe`). -/
theorem rueckgriff_hoechstens_summe (r : Regress) (u o : Nat) (h : rueckgriff r = .zwischen u o) : o ≤ r.summe := by
  unfold rueckgriff at h
  by_cases hg : r.geltung.gilt = true
  · by_cases h0 : r.geleistetCent = 0
    · simp [hg, h0] at h
    · by_cases hz : r.zahlungsgrund.eroeffnet = true
      · cases hgr : r.grad <;> simp [hg, h0, hz, hgr] at h <;> obtain ⟨-, rfl⟩ := h <;> simp [obergrenze]
      · simp [hg, h0, hz] at h
  · simp [hg] at h

/-- Befund (§ 4 Abs 2): Beim minderen Grad ist ein ganzer Erlass des Rückgriffs zulässig (0 liegt in den Grenzen), beim groben Grad nicht, beim Vorsatz (Lesart) auch nicht. -/
theorem rueckgriff_erlass_nur_bei_minderem_grad (r : Regress) (hg : r.geltung.gilt = true) (h0 : r.geleistetCent ≠ 0)
    (hz : r.zahlungsgrund.eroeffnet = true) :
    (r.grad = .mindererGrad → (rueckgriff r).zulaessig 0 = some true) ∧
    (r.grad = .groberGrad → (rueckgriff r).zulaessig 0 = some false) ∧
    (r.grad = .vorsatz → (rueckgriff r).zulaessig 0 = some false) := by
  have hpos : 0 < r.summe := by unfold Regress.summe; omega
  refine ⟨?_, ?_, ?_⟩
  · intro h
    simp [rueckgriff, hg, h0, hz, h, Anspruch.zulaessig, untergrenze]
  · intro h
    simp [rueckgriff, hg, h0, hz, h, Anspruch.zulaessig, untergrenze, hpos]
  · intro h
    have hne : ¬ r.summe = 0 := by omega
    simp [rueckgriff, hg, h0, hz, h, Anspruch.zulaessig, untergrenze, hne]

/-! ## § 3: Vergütung durch den Dienstgeber -/

/-- Sachverhalt für die Vergütung, die der Dienstnehmer vom Dienstgeber verlangt (§ 3 Abs 2 und 3). -/
structure Verguetung where
  /-- Ob das DHG gilt (`Haftung.geltung`). -/
  geltung : Geltung
  /-- Grad des Verschuldens des Dienstnehmers (Parameter). -/
  grad : Grad
  /-- Warum der Dienstnehmer den Dritten bezahlt hat. -/
  zahlungsgrund : Zahlungsgrund
  /-- Das, was der Dienstnehmer dem Dritten ersetzt hat, in Cent. -/
  geleistetCent : Nat
  /-- Die ihm erwachsenen notwendigen Prozeß- und Exekutionskosten in Cent. -/
  kostenCent : Nat
  /-- Ob der Dienstgeber vom Dritten auf Grund der §§ 1313a bis 1316 ABGB oder einer anderen gesetzlichen Verpflichtung zum Ersatz hätte herangezogen werden können. -/
  dienstgeberHaetteGehaftet : Bool
  /-- Ob das Verlangen des Dienstnehmers der Billigkeit entspricht (Abs 2; Parameter, Einzelfall; § 2 Abs 2 ist anzuwenden). -/
  billig : Bool

/-- Die Vergütung samt notwendigen Kosten (Abs 2 und 3). -/
def Verguetung.summe (v : Verguetung) : Nat := v.geleistetCent + v.kostenCent

/-- § 3 Abs 2 und 3: Was der Dienstnehmer vom Dienstgeber verlangen kann. Entschuldbare Fehlleistung (Abs 3): zur Gänze, wenn der Dienstgeber hätte gehaftet haben können (die Billigkeit nennt Abs 3
    nicht). Minderer Grad (Abs 2): zum Teil oder zur Gänze, bei Billigkeit; „zum Teil“ heißt mindestens ein Cent (es gibt keinen „Erlass“ des Verlangens, anders als beim Rückgriff). Grober Grad (Abs 2): nur zum Teil, also mindestens ein Cent und höchstens die Summe weniger ein Cent (Lesart des „zum Teil“). Vorsatz: kein Versehen (Lesart),
    kein Anspruch. -/
def verguetung (v : Verguetung) : Anspruch :=
  if !v.geltung.gilt then .ausserhalbDHG v.geltung
  else if !v.zahlungsgrund.eroeffnet then .keiner .ohneEinverstaendnisOderUrteil
  else if !v.dienstgeberHaetteGehaftet then .keiner .dienstgeberHaetteNichtGehaftet
  else match v.grad with
    | .entschuldbareFehlleistung => .zwischen v.summe v.summe
    | .mindererGrad => if v.billig then .zwischen (min 1 v.summe) v.summe else .keiner .nichtBillig
    | .groberGrad => if v.billig then .zwischen (min 1 (v.summe - 1)) (v.summe - 1) else .keiner .nichtBillig
    | .vorsatz => .keiner .vorsatzKeinVersehen

/-! ### Sätze zu § 3 -/

/-- Befund (§ 3 Abs 3): Bei entschuldbarer Fehlleistung kann der Dienstnehmer die Gänze verlangen (wenn der Dienstgeber hätte haften können und der Zahlungsgrund trägt) und nur diese: genau die Summe
    ist zulässig, nichts darunter. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem verguetung_entschuldbar_gaenze (v : Verguetung) (hg : v.geltung.gilt = true) (hz : v.zahlungsgrund.eroeffnet = true)
    (hd : v.dienstgeberHaetteGehaftet = true) (h : v.grad = .entschuldbareFehlleistung) :
    verguetung v = .zwischen v.summe v.summe := by
  simp [verguetung, hg, hz, hd, h]

/-- Befund (§ 3 Abs 2): Bei grobem Versehen verlangt der Dienstnehmer nie die Gänze: Die Obergrenze liegt unter der Summe (sobald es eine Summe gibt). -/
theorem verguetung_grob_nie_gaenze (v : Verguetung) (u o : Nat) (hsum : 0 < v.summe) (h : verguetung v = .zwischen u o)
    (hgr : v.grad = .groberGrad) : o < v.summe := by
  unfold verguetung at h
  by_cases hg : v.geltung.gilt = true
  · by_cases hz : v.zahlungsgrund.eroeffnet = true
    · by_cases hd : v.dienstgeberHaetteGehaftet = true
      · by_cases hb : v.billig = true
        · simp [hg, hz, hd, hgr, hb] at h
          omega
        · simp [hg, hz, hd, hgr, hb] at h
      · simp [hg, hz, hd] at h
    · simp [hg, hz] at h
  · simp [hg] at h

/-- Befund (§ 3 Abs 2 und 3): Die Vergütung übersteigt nie die tatsächlich geleistete Summe samt Kosten. -/
theorem verguetung_hoechstens_summe (v : Verguetung) (u o : Nat) (h : verguetung v = .zwischen u o) : o ≤ v.summe := by
  unfold verguetung at h
  by_cases hg : v.geltung.gilt = true
  · by_cases hz : v.zahlungsgrund.eroeffnet = true
    · by_cases hd : v.dienstgeberHaetteGehaftet = true
      · by_cases hb : v.billig = true
        · cases hgr : v.grad <;> simp [hg, hz, hd, hb, hgr] at h <;> omega
        · cases hgr : v.grad <;> simp [hg, hz, hd, hb, hgr] at h <;> omega
      · simp [hg, hz, hd] at h
    · simp [hg, hz] at h
  · simp [hg] at h

/-! ## Streitverkündung (§ 3 Abs 4, § 4 Abs 4) -/

/-- § 3 Abs 4, § 4 Abs 4: Wer den Streit nicht verkündet hat, verliert nicht das Recht auf Vergütung, doch kann ihm der andere die unausgeführt gebliebenen Einwendungen entgegensetzen, „in dem Maße“,
    als erkannt wird, dass sie eine andere Entscheidung gegen den Dritten veranlasst hätten. befreitUm ist dieses Maß in Cent (Parameter, durch das Gericht zu erkennen). Das Ergebnis ist der Anspruch
    nach der Kürzung (abgeschnitten bei 0). -/
def nachStreitverkuendung (anspruchCent : Nat) (verkuendet : Bool) (befreitUm : Nat) : Nat :=
  if verkuendet then anspruchCent else anspruchCent - befreitUm

/-- Befund (RS0035598): Wurde der Streit verkündet, gibt es keine Kürzung. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem verkuendet_keine_kuerzung (a b : Nat) : nachStreitverkuendung a true b = a := by
  simp [nachStreitverkuendung]

/-- Befund (§ 3 Abs 4, § 4 Abs 4): Die Streitverkündung ändert nur zum Nachteil des Unterlassenden: Der Anspruch ist nach der Kürzung nie größer als vorher, und nie kleiner als bei
    Kürzung um das ganze Maß, dh. der Verlust übersteigt nie befreitUm. -/
theorem streitverkuendung_nie_mehr (a b : Nat) (v : Bool) :
    nachStreitverkuendung a v b ≤ a ∧ a ≤ nachStreitverkuendung a v b + b := by
  cases v <;> simp [nachStreitverkuendung] <;> omega

/-! ### Beispiele (Nicht-Leerheit) -/

/-- Beispiel (Rückgriff des Dienstgebers): Der Dienstgeber hat einem Dritten 8 000 Euro (800 000 Cent) samt 1 200 Euro (120 000 Cent) Kosten auf Grund eines rechtskräftigen Urteils ersetzt. Minderer Grad: 0 bis 920 000 Cent;
    grober Grad: 1 bis 920 000 Cent; Vorsatz: genau 920 000 Cent; entschuldbare Fehlleistung: kein Rückgriff; Zahlung ohne Einverständnis und Urteil: kein Rückgriff; noch nichts bezahlt: kein Rückgriff;
    Organ in Vollziehung: außerhalb des DHG. -/
theorem beispiele_rueckgriff :
    let r : Regress :=
      { geltung := .unmittelbar, grad := .mindererGrad, zahlungsgrund := .rechtskraeftigesUrteil, geleistetCent := 800000, kostenCent := 120000 }
    rueckgriff r = .zwischen 0 920000 ∧
    rueckgriff { r with grad := .groberGrad } = .zwischen 1 920000 ∧
    rueckgriff { r with grad := .vorsatz } = .zwischen 920000 920000 ∧
    rueckgriff { r with grad := .entschuldbareFehlleistung } = .keiner .entschuldbareFehlleistung ∧
    rueckgriff { r with zahlungsgrund := .ohneEinverstaendnisOderUrteil } = .keiner .ohneEinverstaendnisOderUrteil ∧
    rueckgriff { r with geleistetCent := 0 } = .keiner .nochNichtGeleistet ∧
    rueckgriff { r with geltung := .organhaftung } = .ausserhalbDHG .organhaftung ∧
    (rueckgriff r).zulaessig 0 = some true ∧ (rueckgriff r).zulaessig 920001 = some false := by
  decide

/-- Beispiel (Vergütung durch den Dienstgeber): Der Dienstnehmer hat dem Dritten 5 000 Euro samt 600 Euro Kosten im Einverständnis mit dem Dienstgeber ersetzt (560 000 Cent). Entschuldbare Fehlleistung: die ganze Summe;
    minderer Grad bei Billigkeit: 1 bis 560 000; grober Grad bei Billigkeit: 1 bis 559 999 (nie die Gänze); ohne Billigkeit: kein Anspruch; wenn der Dienstgeber nicht hätte haften können: kein Anspruch; Vorsatz: kein Anspruch. -/
theorem beispiele_verguetung :
    let v : Verguetung :=
      { geltung := .unmittelbar, grad := .mindererGrad, zahlungsgrund := .einverstaendnis, geleistetCent := 500000, kostenCent := 60000,
        dienstgeberHaetteGehaftet := true, billig := true }
    verguetung { v with grad := .entschuldbareFehlleistung } = .zwischen 560000 560000 ∧
    verguetung v = .zwischen 1 560000 ∧
    verguetung { v with grad := .groberGrad } = .zwischen 1 559999 ∧
    verguetung { v with billig := false } = .keiner .nichtBillig ∧
    verguetung { v with dienstgeberHaetteGehaftet := false } = .keiner .dienstgeberHaetteNichtGehaftet ∧
    verguetung { v with grad := .vorsatz } = .keiner .vorsatzKeinVersehen ∧
    verguetung { v with geltung := .nichtErfasst } = .ausserhalbDHG .nichtErfasst := by
  decide

/-- Beispiel (Streitverkündung): Der Anspruch beträgt 900 000 Cent; Einwendungen im Wert von 200 000 Cent blieben unausgeführt. Mit Streitverkündung 900 000, ohne 700 000; würden die Einwendungen mehr bewirken
    als der Anspruch, bleibt 0. -/
theorem beispiel_streitverkuendung :
    nachStreitverkuendung 900000 true 200000 = 900000 ∧ nachStreitverkuendung 900000 false 200000 = 700000 ∧
    nachStreitverkuendung 900000 false 2000000 = 0 := by
  decide

end AustrianLawLean.DHG.Rueckgriff
