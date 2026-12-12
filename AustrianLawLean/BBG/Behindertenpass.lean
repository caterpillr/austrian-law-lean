import AustrianLawLean.BBG.Einschaetzung
import AustrianLawLean.BEinstG.Beschaeftigungspflicht

/-!
# Behindertenpass: wer ihn bekommt, wie lange er gilt, wann er eingezogen wird (§§ 40, 42 bis 45 BBG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Bundesbehindertengesetz (BBG), BGBl. Nr. 283/1990,
Gesetzesnummer 10008713: § 40 (`NOR40035675`, seit 1. 1. 2003), § 41 (`NOR40278486`, seit 1. 9. 2026; hier nur Abs 1 Satz 2 Z 3
zitiert), § 42 (`NOR40263948`, seit 19. 7. 2024), § 43 (`NOR40263949`, seit 19. 7. 2024), § 44 (`NOR12104729`, seit 1. 7. 1990),
§ 45 (`NOR40263950`, seit 19. 7. 2024).

Zitate:
* **§ 40 Abs 1 BBG:** „Behinderten Menschen mit Wohnsitz oder gewöhnlichem Aufenthalt im Inland und einem Grad der Behinderung
  oder einer Minderung der Erwerbsfähigkeit von mindestens 50% ist auf Antrag vom Bundesamt für Soziales und Behindertenwesen
  (§ 45) ein Behindertenpaß auszustellen, wenn 1. ihr Grad der Behinderung (ihre Minderung der Erwerbsfähigkeit) nach
  bundesgesetzlichen Vorschriften durch Bescheid oder Urteil festgestellt ist oder 2. sie nach bundesgesetzlichen Vorschriften
  wegen Invalidität, Berufsunfähigkeit, Dienstunfähigkeit oder dauernder Erwerbsunfähigkeit Geldleistungen beziehen oder 3. sie
  nach bundesgesetzlichen Vorschriften ein Pflegegeld, eine Pflegezulage, eine Blindenzulage oder eine gleichartige Leistung
  erhalten oder 4. für sie erhöhte Familienbeihilfe bezogen wird oder sie selbst erhöhte Familienbeihilfe beziehen oder 5. sie
  dem Personenkreis der begünstigten Behinderten im Sinne des Behinderteneinstellungsgesetzes, BGBl. Nr. 22/1970, angehören.“
* **§ 40 Abs 2 BBG:** „Behinderten Menschen, die nicht dem im Abs. 1 angeführten Personenkreis angehören, ist ein Behindertenpaß
  auszustellen, wenn und insoweit das Bundesamt für Soziales und Behindertenwesen auf Grund von Vereinbarungen des Bundes mit dem
  jeweiligen Land oder auf Grund anderer Rechtsvorschriften hiezu ermächtigt ist.“
* **§ 42 Abs 1 BBG:** „Der Behindertenpass ist ein amtlicher Lichtbildausweis und hat den Vornamen sowie den Familiennamen, das
  Geburtsdatum und den festgestellten Grad der Behinderung zu enthalten und ist mit einem Lichtbild auszustatten. Zusätzliche
  Eintragungen, die dem Nachweis von Rechten und Vergünstigungen dienen, sind auf Antrag des Menschen mit Behinderungen zulässig.
  […]“
* **§ 42 Abs 2 BBG:** „Der Behindertenpaß ist unbefristet auszustellen, wenn keine Änderung in den Voraussetzungen zu erwarten
  ist.“
* **§ 43 Abs 1 BBG:** „Treten Änderungen ein, durch die behördliche Eintragungen im Behindertenpaß berührt werden, hat das
  Bundesamt für Soziales und Behindertenwesen diese zu berichtigen oder erforderlichenfalls einen neuen Behindertenpaß
  auszustellen. Bei Wegfall der Voraussetzungen ist der Behindertenpaß einzuziehen.“
* **§ 44 BBG:** „(1) Ein Behindertenpaß ist ungültig, wenn die behördlichen Eintragungen, Unterschriften oder Stempel unkenntlich
  geworden sind, das Lichtbild fehlt oder den Besitzer nicht mehr einwandfrei erkennen läßt oder Beschädigungen oder Merkmale
  seine Vollständigkeit, Einheit oder Echtheit in Frage stellen. (2) Wenn der Behindertenpaß gemäß Abs. 1 ungültig ist oder der
  Verlust des Behindertenpasses glaubhaft gemacht wurde, ist ein neuer Behindertenpaß auszustellen.“
* **§ 45 Abs 2 BBG:** „Ein Bescheid ist nur dann zu erteilen, wenn einem Antrag gemäß Abs. 1 nicht stattgegeben, das Verfahren
  eingestellt (§ 41 Abs. 3), der Behindertenpass gemäß § 43 Abs. 1 oder der Parkausweis für Menschen mit Behinderungen gemäß
  § 43 Abs. 1a eingezogen wird. Dem ausgestellten Behindertenpass kommt Bescheidcharakter zu. Der Behindertenpass ist kein
  Nachweis im Sinne des § 14 Abs. 1 des Behinderteneinstellungsgesetzes (BEinstG), BGBl. Nr. 22/1970, in der jeweils geltenden
  Fassung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 11. 12. 2026: `ris.py judikatur "BBG §40" --gericht Vwgh` (49 Treffer, die ersten 20 in der Normenzeile gesehen),
`"BBG §41"` (11 Treffer, alle gelesen), `"BBG §42"` (52 Treffer, die ersten 20 in der Normenzeile gesehen). Die meisten Treffer
betreffen das Verfahren (Gutachten, mündliche Verhandlung); gelesen und hier verwendet:
* **VwGH 2007/11/0228, 21. 9. 2010 (`ECLI:AT:VWGH:2010:2007110228.X01`):** „Die Ausstellung eines Behindertenpasses durch das
  Bundessozialamt kommt nach § 40 Abs. 1 BBG 1990 nur dann in Betracht, wenn ein Grad der Behinderung oder eine Minderung der
  Erwerbsfähigkeit von mindestens 50 v.H. vorliegt, und zwar zusätzlich zu den in Z. 1 bis 5 genannten Voraussetzungen. Dies
  ergibt sich nicht nur aus dem insoweit klaren Wortlaut des § 40 Abs. 1 BBG 1990 […]. Der Umstand allein, dass der Bf nach
  bundesgesetzlichen Vorschriften eine Geldleistung iSd. § 40 Abs. 1 Z. 2 BBG 1990 bezieht, reicht für die Ausstellung eines
  Behindertenpasses nicht aus.“ Der Rechtssatz bestätigt den Wortlaut (`geldleistung_allein_genuegt_nicht`, ausgewiesen); weiter geht er, wo
  er sagt, dass Invalidität nach § 255 Abs 3 ASVG „nicht zwingend dazu führt, dass ein Grad der Behinderung iSd. BBG 1990 von
  wenigstens 50 % vorliegt“. Das Modell führt den Grad deshalb als eigene Eingabe, die keine Grundlage der Z 1 bis 5 ersetzt;
  einen Satz über diese Aussage gibt es nicht.
* **VwGH Ra 2020/11/0190, 8. 2. 2021 (`ECLI:AT:VWGH:2021:RA2020110190.L01`):** „Seit dem Ablauf der Befristung des
  Behindertenpasses (dem gemäß § 45 Abs. 2 BBG 1990 Bescheidcharakter zukam) vermag dieser in Bezug auf den darin festgestellten
  Grad der Behinderung (§ 42 Abs. 1 BBG 1990) keine Rechtskraftwirkung mehr zu entfalten […]“. Der Rechtssatz sagt, dass der abgelaufene Pass in Bezug auf den darin festgestellten
  Grad der Behinderung nichts mehr bindet; er sagt nichts darüber, ob der Ausweis „gültig“ ist, und nennt den letzten Tag der
  Befristung nicht. Dass das Modell einen abgelaufenen Pass in `gueltigAm` als ungültig führt, ist eine **Anwendung** davon
  (der Grad bindet nicht mehr), der letzte Tag „einschließlich“ eine Lesart.
* **VwGH Ro 2021/11/0008, 14. 3. 2024 (`ECLI:AT:VWGH:2024:RO2021110008.J01`):** „Aus § 42 Abs. 2 BBG 1990 kann eine Ermächtigung
  der Behörde zur Befristung eines Behindertenpasses abgeleitet werden, aber kein Rechtsanspruch - und folglich auch kein
  Antragsrecht - auf Änderung oder Streichung einer eingetragenen Befristung, wenn sich deren Voraussetzungen ändern oder
  wegfallen.“ Im Modell: `Befristung.befristungZulaessig` (Ermächtigung, keine Pflicht) und `BBG.Verfahren.antragsrecht`.
* **VwGH 93/09/0377, 23. 3. 1994 (`ECLI:AT:VWGH:1994:1993090377.X08`, Stammrechtssatz 92/08/0035):** „Auch Alterspensionisten
  können Behinderte iSd BBG 1990 sein; […]“. Der Rechtssatz betrifft den Nachweis nach § 41 Abs 1 BBG, wenn aus Gründen des Bezugs einer Alterspension die
  Nichtzugehörigkeit zum Kreis der begünstigten Personen nach § 2 und § 14 Abs 2 BEinstG festgestellt worden ist, nicht den Pass
  nach § 40 Abs 1. Dass das Modell für § 40 kein Alter kennt, ist keine Aussage dieses Rechtssatzes; die Übertragung auf § 40 ist
  eine **Analogie** (`alterspensionistin_beispiel` ist nur ein Beispiel).

## Befunde

* **Ohne 50 vH kein Pass nach Abs 1, auch mit Pflegegeld oder Invaliditätspension (Wortlaut des § 40 Abs 1, bestätigt durch VwGH
  2007/11/0228):** Die Grundlagen der Z 1 bis 5 treten zur Schwelle hinzu und ersetzen sie nicht. Die Sätze
  `abs1_braucht_fuenfzig` und `geldleistung_allein_genuegt_nicht` folgen aus der Definition `kreisAbs1`. Umgekehrt genügen 50 vH
  ohne eine der Grundlagen nach Abs 1 nicht (`fuenfzig_ohne_grundlage`); dann bleibt nur Abs 2. **Grenze beidseitig**
  (`grenze_fuenfzig`): 49 vH nicht, 50 vH schon.
* **Wer nicht zum Kreis des Abs 1 gehört, hängt im Modell allein an der Ermächtigung des Abs 2
  (`ausserhalb_abs1_entscheidet_abs2`):** Was die Vereinbarungen mit den Ländern oder andere Rechtsvorschriften erlauben, steht
  nicht im BBG; das Modell lässt es offen (Ergebnis `.offen`, nie „kein Pass“ ohne Entscheidung). Ob Abs 2 auch Menschen unter
  50 vH erfasst, sagt der Wortlaut nicht. **Lesart:** Eine Einschätzung des Grades im selben Passverfahren zählt im Modell nicht
  selbst als Z 1. Das stützt sich auf § 41 Abs 1 Z 3 BBG: Das Bundesamt schätzt den Grad ein, „wenn […] 3. ein Fall des § 40
  Abs. 2 vorliegt“, behandelt solche Personen also als Fälle des Abs 2. Ein früherer Bescheid über den Grad zählt dagegen nach
  Z 1 (Eingabe `Grundlage.feststellung`).
* **Begünstigte nach dem BEinstG haben stets einen Anspruch nach Abs 1, wenn sie im Inland wohnen (`beguenstigt_hat_anspruch`,
  ausgewiesen):** § 2 Abs 1 BEinstG verlangt selbst schon 50 vH. Der Pass ist aber kein Nachweis der Begünstigung (§ 45 Abs 2
  Satz 3; die Richtung ist nicht umkehrbar, `pass_ohne_beguenstigung`).
* **Befristung ist eine Ermächtigung, keine Pflicht (§ 42 Abs 2, VwGH Ro 2021/11/0008):** Unbefristet ist auszustellen, wenn
  keine Änderung zu erwarten ist; ist eine zu erwarten, darf befristet werden. Die Tabelle der Definition `befristung` steht in
  `befristung_nur_wenn_aenderung_moeglich`, die Umkehrung in `befristung_unbefristet_iff` (beide ausgewiesen). Die Prognose ist
  eine Wertung, das Ergebnis monoton und exakt in ihr (`befristung_monoton_exakt`).
* **Ein abgelaufener Pass ist im Modell ungültig (`abgelaufen_ungueltig`):** am letzten Tag der Befristung noch, am Tag danach
  nicht (Lesart „bis einschließlich“). Die Rechtsprechung (VwGH Ra 2020/11/0190) sagt nur, dass der abgelaufene Pass in Bezug auf
  den festgestellten Grad keine Rechtskraftwirkung mehr entfaltet; das Modell wendet das auf die Gültigkeit an. Die Merkmale
  `eingezogen` und `mangelAbs44` sind der Stand am Tag der Prüfung (Lesart: Stichtagsbetrachtung, nicht rückwirkend).

## Nicht modelliert

* Was ein Behinderter Mensch ist (§ 1 Abs 2, nur die Dauer in `BBG.Einschaetzung.nichtNurVoruebergehend`), wie der Grad ermittelt
  wird (`BBG.Einschaetzung`), Nachweise nach § 41 Abs 1 und die Fälle, in denen das Bundesamt selbst einschätzt (§ 41 Abs 1 Z 1
  bis 3).
* § 55 Abs 5 Satz 2 BBG (`NOR40263963`): „Im Falle einer von Amts wegen durchgeführten Nachuntersuchung bleibt – bei objektiv
  unverändertem Gesundheitszustand – der festgestellte Grad der Behinderung unberührt.“ `einzuziehen` nimmt das neue Ergebnis
  der Prüfung nach § 40 als gegeben; wer den Grad für die neue Lage bestimmt, hat diese Regel schon angewandt.
* Inhalt der Vereinbarungen nach § 40 Abs 2 (Parameter `ermaechtigtAbs2`); Form, Muster und Lichtbild (§ 42 Abs 1, § 45 Abs 1a
  bis 1c, Verordnung BGBl. II Nr. 495/2013 §§ 1 Abs 1 bis 3, 2); wer was zu „berichtigen“ hat (§ 43 Abs 1 Satz 1).
* Die Gleichwertigkeit der „gleichartigen Leistung“ (Z 3) und der Bezug „nach bundesgesetzlichen Vorschriften“; die Eingaben
  `Grundlage` sind Tatsachen, die der Aufrufer feststellt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BBG.Behindertenpass

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## Wer einen Pass bekommt (§ 40) -/

/-- § 40 Abs 1 Z 1 bis 5: die Grundlagen, von denen eine zur Schwelle von 50 vH hinzutreten muss. -/
inductive Grundlage where
  /-- Z 1: Grad der Behinderung oder Minderung der Erwerbsfähigkeit nach Bundesrecht durch Bescheid oder Urteil festgestellt. -/
  | feststellung
  /-- Z 2: Geldleistung wegen Invalidität, Berufsunfähigkeit, Dienstunfähigkeit oder dauernder Erwerbsunfähigkeit. -/
  | geldleistung
  /-- Z 3: Pflegegeld, Pflegezulage, Blindenzulage oder gleichartige Leistung nach Bundesrecht. -/
  | pflegegeld
  /-- Z 4: erhöhte Familienbeihilfe (für die Person oder von ihr selbst bezogen). -/
  | erhoehteFamilienbeihilfe
  /-- Z 5: begünstigte Behinderte im Sinne des Behinderteneinstellungsgesetzes. -/
  | beguenstigt
  deriving DecidableEq, Repr

/-- Die Lage eines Menschen mit Behinderung, der einen Pass beantragt. Alle Felder sind Pflichtfelder. -/
structure Antragsteller where
  /-- § 40 Abs 1: Wohnsitz oder gewöhnlicher Aufenthalt im Inland. -/
  inland : Bool
  /-- § 40 Abs 1: Grad der Behinderung oder Minderung der Erwerbsfähigkeit in vH (festgestellt, in Zehnersätzen). -/
  grad : Nat
  /-- § 40 Abs 1 Z 1 bis 5: die zutreffenden Grundlagen (Tatsachen). -/
  grundlagen : List Grundlage
  /-- § 40 Abs 2: ob eine Vereinbarung des Bundes mit dem Land oder eine andere Rechtsvorschrift das Bundesamt für diesen Fall
      ermächtigt. Der Inhalt dieser Vorschriften steht nicht im Modell; `.offen` heißt: nicht geprüft. -/
  ermaechtigtAbs2 : Wertung
  deriving DecidableEq, Repr

/-- § 40 Abs 1: Personenkreis des Abs 1 (Inland, mindestens 50 vH und eine der Grundlagen der Z 1 bis 5). -/
def kreisAbs1 (a : Antragsteller) : Bool :=
  a.inland && decide (50 ≤ a.grad) && !a.grundlagen.isEmpty

/-- Ergebnis der Prüfung nach § 40. -/
inductive Ergebnis where
  /-- § 40 Abs 1: Pass auszustellen. -/
  | ausstellenAbs1
  /-- § 40 Abs 2: Pass auszustellen, weil eine Ermächtigung den Fall deckt. -/
  | ausstellenAbs2
  /-- Weder Abs 1 noch (nach entschiedener Wertung) Abs 2: kein Pass. -/
  | keinPass
  /-- Nicht im Kreis des Abs 1, und ob Abs 2 greift, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Ergebnistyp als flacher Typ mit dem Offen-Ausgang `Ergebnis.offen` (Schnittstelle). -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- § 40 Abs 1 und 2: Abs 1 geht vor; außerhalb seines Kreises entscheidet die Ermächtigung nach Abs 2. -/
def pruefe (a : Antragsteller) : Ergebnis :=
  if kreisAbs1 a then .ausstellenAbs1
  else match a.ermaechtigtAbs2 with
    | .ja => .ausstellenAbs2
    | .nein => .keinPass
    | .offen => .offen

/-- **Satz:** Ausgewiesen (folgt aus der Definition `kreisAbs1`). Ein Pass nach Abs 1 setzt alle drei Voraussetzungen voraus: Inland, mindestens 50 vH, eine der Grundlagen. -/
theorem abs1_braucht_fuenfzig (a : Antragsteller) (h : pruefe a = .ausstellenAbs1) :
    a.inland = true ∧ 50 ≤ a.grad ∧ a.grundlagen ≠ [] := by
  unfold pruefe at h
  by_cases hk : kreisAbs1 a = true
  · simp [kreisAbs1] at hk
    obtain ⟨⟨h1, h2⟩, h3⟩ := hk
    exact ⟨h1, h2, h3⟩
  · simp [hk] at h
    revert h; cases a.ermaechtigtAbs2 <;> simp

/-- **Satz (VwGH 2007/11/0228, bestätigt den Wortlaut):** Ausgewiesen (folgt aus der Definition `kreisAbs1`; kein Rechtsprechungssatz,
    weil der Rechtssatz hier nur den Wortlaut bestätigt). Eine Geldleistung wegen Invalidität (Z 2) oder jede andere Grundlage
    genügt für Abs 1 nicht, wenn der Grad unter 50 vH liegt. -/
theorem geldleistung_allein_genuegt_nicht (a : Antragsteller) (h : a.grad < 50) : pruefe a ≠ .ausstellenAbs1 := by
  intro hp
  have := (abs1_braucht_fuenfzig a hp).2.1
  omega

/-- **Satz:** Ausgewiesen (folgt aus der Definition `kreisAbs1`). 50 vH ohne eine der Grundlagen der Z 1 bis 5 genügen für Abs 1 nicht. -/
theorem fuenfzig_ohne_grundlage (a : Antragsteller) (h : a.grundlagen = []) : pruefe a ≠ .ausstellenAbs1 := by
  intro hp
  exact (abs1_braucht_fuenfzig a hp).2.2 h

/-- Musterantragsteller für die Beispiele: im Inland, Bezug einer Invaliditätspension (Z 2), Abs 2 nicht geprüft. -/
def muster (grad : Nat) : Antragsteller :=
  { inland := true, grad := grad, grundlagen := [.geldleistung], ermaechtigtAbs2 := .offen }

/-- **Grenze beidseitig:** 49 vH mit Invaliditätspension: kein Pass nach Abs 1 (offen nach Abs 2); 50 vH: Pass nach Abs 1. -/
theorem grenze_fuenfzig : pruefe (muster 49) = .offen ∧ pruefe (muster 50) = .ausstellenAbs1 := by decide

/-- **Satz (Monotonie im Grad):** Ausgewiesen (folgt aus der Definition `kreisAbs1`). Wer mit einem Grad nach Abs 1 einen Pass bekommt, bekommt ihn mit jedem höheren Grad. -/
theorem abs1_monoton_im_grad (a : Antragsteller) (g : Nat) (h : pruefe a = .ausstellenAbs1) (hg : a.grad ≤ g) :
    pruefe { a with grad := g } = .ausstellenAbs1 := by
  obtain ⟨h1, h2, h3⟩ := abs1_braucht_fuenfzig a h
  have : kreisAbs1 { a with grad := g } = true := by
    simp [kreisAbs1, h1, h3]; omega
  simp [pruefe, this]

/-- **Satz (Vorrang von Abs 1):** Ausgewiesen (folgt aus der Definition `pruefe`). Im Kreis des Abs 1 spielt die Ermächtigung nach Abs 2 keine Rolle. -/
theorem abs1_vorrang (a : Antragsteller) (w : Wertung) (h : kreisAbs1 a = true) :
    pruefe { a with ermaechtigtAbs2 := w } = .ausstellenAbs1 := by
  have : kreisAbs1 { a with ermaechtigtAbs2 := w } = true := by simpa [kreisAbs1] using h
  simp [pruefe, this]

/-- **Satz:** Ausgewiesen (folgt aus der Definition `pruefe`). Außerhalb des Kreises des Abs 1 entscheidet allein die Ermächtigung nach Abs 2; ohne Entscheidung ist das Ergebnis
    offen, nie „kein Pass“. -/
theorem ausserhalb_abs1_entscheidet_abs2 (a : Antragsteller) (h : kreisAbs1 a = false) :
    (a.ermaechtigtAbs2 = .ja → pruefe a = .ausstellenAbs2) ∧ (a.ermaechtigtAbs2 = .nein → pruefe a = .keinPass) ∧
    (a.ermaechtigtAbs2 = .offen → pruefe a = .offen) := by
  refine ⟨fun hw => ?_, fun hw => ?_, fun hw => ?_⟩ <;> simp [pruefe, h, hw]

/-- Beispiele (jeder Ausgang): 60 vH im Ausland mit Ermächtigung (Abs 2), ohne (kein Pass), ungeprüft (offen); 60 vH im Inland
    mit Pflegegeld (Abs 1). -/
theorem pruefe_beispiele :
    pruefe { inland := false, grad := 60, grundlagen := [.pflegegeld], ermaechtigtAbs2 := .ja } = .ausstellenAbs2 ∧
    pruefe { inland := false, grad := 60, grundlagen := [.pflegegeld], ermaechtigtAbs2 := .nein } = .keinPass ∧
    pruefe { inland := false, grad := 60, grundlagen := [.pflegegeld], ermaechtigtAbs2 := .offen } = .offen ∧
    pruefe { inland := true, grad := 60, grundlagen := [.pflegegeld], ermaechtigtAbs2 := .nein } = .ausstellenAbs1 := by
  decide

/-- **Satz (Schnittstelle, `pruefe`):** Bei fester Tatsachenlage ist die Prüfung monoton und exakt in der Wertung nach Abs 2. -/
theorem pruefe_monoton_exakt (inland : Bool) (grad : Nat) (gl : List Grundlage) :
    Monoton (fun w => pruefe { inland := inland, grad := grad, grundlagen := gl, ermaechtigtAbs2 := w }) ∧
    Exakt (fun w => pruefe { inland := inland, grad := grad, grundlagen := gl, ermaechtigtAbs2 := w }) := by
  let k : Antragsteller := { inland := inland, grad := grad, grundlagen := gl, ermaechtigtAbs2 := .offen }
  have hk : ∀ w : Wertung, kreisAbs1 { inland := inland, grad := grad, grundlagen := gl, ermaechtigtAbs2 := w } = kreisAbs1 k :=
    fun _ => rfl
  by_cases h : kreisAbs1 k = true
  · refine ⟨fun _ _ _ => Or.inr (by simp [pruefe, hk, h]), fun w ho => ?_⟩
    exact absurd (by simp [pruefe, hk, h] : pruefe _ ≠ Ergebnis.offen) ho
  · have h' : kreisAbs1 k = false := by simpa using h
    exact flach_monoton_exakt Ergebnis.offen (fun w => w) (fun _ => .ausstellenAbs2) (fun _ => .keinPass)
      (fun w => by simp only [pruefe, hk, h']; rfl) (fun _ _ h => h) exakt_wertung
      (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)

/-! ## Verhältnis zum Behinderteneinstellungsgesetz (§ 40 Abs 1 Z 5, § 45 Abs 2 Satz 3) -/

open AustrianLawLean.BEinstG.Beschaeftigungspflicht in
/-- **Satz:** Ausgewiesen (folgt aus der Definition `kreisAbs1`). Wer begünstigter Behinderter nach § 2 BEinstG ist (im Modell `Person.beguenstigt`) und im Inland wohnt, gehört zum
    Kreis des § 40 Abs 1 (Z 5), denn § 2 Abs 1 BEinstG verlangt selbst schon mindestens 50 vH. -/
theorem beguenstigt_hat_anspruch (p : Person) (h : p.beguenstigt = true) (w : Wertung) :
    pruefe { inland := true, grad := p.grad, grundlagen := [.beguenstigt], ermaechtigtAbs2 := w } = .ausstellenAbs1 := by
  have h50 : 50 ≤ p.grad := by
    simp only [Person.beguenstigt, Person.kreisAbs1, Bool.and_eq_true, decide_eq_true_eq] at h
    exact h.1.2
  have : kreisAbs1 { inland := true, grad := p.grad, grundlagen := [.beguenstigt], ermaechtigtAbs2 := w } = true := by
    simp [kreisAbs1, h50]
  simp [pruefe, this]

open AustrianLawLean.BEinstG.Beschaeftigungspflicht in
/-- **Beispiel (nicht umkehrbar):** Eine Pensionistin über 65, nicht beschäftigt, mit 70 vH und Pflegegeld bekommt einen Pass
    nach Abs 1 (Z 3), ist aber nach § 2 Abs 2 lit b BEinstG keine begünstigte Behinderte. Der Pass ist auch kein Nachweis
    der Begünstigung (§ 45 Abs 2 Satz 3); das Modell leitet aus dem Pass nichts für das BEinstG ab. -/
theorem pass_ohne_beguenstigung :
    pruefe { inland := true, grad := 70, grundlagen := [.pflegegeld], ermaechtigtAbs2 := .offen } = .ausstellenAbs1 ∧
    ({ grad := 70, ueber65 := true, inBeschaeftigung := false } : Person).beguenstigt = false := by
  decide

/-- **Beispiel:** Eine Alterspensionistin mit 80 vH und Pflegegeld hat einen Anspruch nach Abs 1. Das Modell kennt für § 40 kein
    Alter (`Antragsteller` hat kein Altersfeld); das Beispiel zeigt nur das Ergebnis von `pruefe` und beweist keinen Ausschluss
    wegen des Alters. Der Rechtssatz VwGH 93/09/0377 betrifft den Nachweis nach § 41 Abs 1 BBG bei festgestellter
    Nichtzugehörigkeit zum Kreis der Begünstigten (§ 2 und § 14 Abs 2 BEinstG); die Übertragung auf § 40 Abs 1 ist eine Analogie.
    Ausgewiesen: folgt aus der Definition. -/
theorem alterspensionistin_beispiel :
    pruefe { inland := true, grad := 80, grundlagen := [.pflegegeld], ermaechtigtAbs2 := .nein } = .ausstellenAbs1 := by
  decide

/-! ## Befristung und Gültigkeit (§ 42 Abs 2, § 44, VwGH Ra 2020/11/0190) -/

/-- § 42 Abs 2: Wie der Pass auszustellen ist. -/
inductive Befristung where
  /-- Keine Änderung zu erwarten: unbefristet. -/
  | unbefristet
  /-- Eine Änderung ist zu erwarten: Die Behörde darf befristen (Ermächtigung, VwGH Ro 2021/11/0008), muss aber nicht. -/
  | befristungZulaessig
  /-- Die Prognose ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Ergebnistyp als flacher Typ mit dem Offen-Ausgang `Befristung.offen` (Schnittstelle). -/
instance : Verfeinerbar Befristung := Verfeinerbar.flach Befristung.offen

/-- § 42 Abs 2: `aenderungZuErwarten` ist die Prognose des Gutachtens (Wertung). -/
def befristung (aenderungZuErwarten : Wertung) : Befristung :=
  match aenderungZuErwarten with
  | .nein => .unbefristet
  | .ja => .befristungZulaessig
  | .offen => .offen

/-- **Satz (Schnittstelle, `befristung`):** monoton und exakt in der Prognose. -/
theorem befristung_monoton_exakt : Monoton befristung ∧ Exakt befristung :=
  flach_monoton_exakt Befristung.offen (fun w => w) (fun _ => .befristungZulaessig) (fun _ => .unbefristet)
    (fun w => by cases w <;> rfl) (fun _ _ h => h) exakt_wertung
    (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)

/-- Ausgewiesen (folgt aus der Definition `befristung`, die § 42 Abs 2 und VwGH Ro 2021/11/0008 umsetzt): Tabelle der drei
    Ausgänge; ist keine Änderung zu erwarten, ist unbefristet auszustellen, ist eine zu erwarten, ist die Befristung zulässig. -/
theorem befristung_nur_wenn_aenderung_moeglich :
    befristung .nein = .unbefristet ∧ befristung .ja = .befristungZulaessig ∧ befristung .offen = .offen := by decide

/-- Ausgewiesen (folgt aus der Definition `befristung`): Unbefristet auszustellen ist genau dann, wenn feststeht, dass keine
    Änderung zu erwarten ist; bei zu erwartender oder offener Änderung ist es nicht der Ausgang. -/
theorem befristung_unbefristet_iff (w : Wertung) : befristung w = .unbefristet ↔ w = .nein := by
  cases w <;> simp [befristung]

/-- Ein Pass mit Ausstellungstag und allenfalls letztem Gültigkeitstag. -/
structure Pass where
  /-- Tag der Ausstellung. -/
  ausgestellt : Datum
  /-- Letzter Tag der Befristung (`none`: unbefristet). -/
  befristetBis : Option Datum
  /-- § 44 Abs 1: Eintragungen, Unterschriften oder Stempel unkenntlich, Lichtbild fehlt oder erkennt den Besitzer nicht mehr,
      Beschädigungen oder Merkmale stellen Vollständigkeit, Einheit oder Echtheit in Frage (Tatsache, Pflichtfeld). -/
  mangelAbs44 : Bool
  /-- § 43 Abs 1 Satz 2: Pass wegen Wegfalls der Voraussetzungen eingezogen. -/
  eingezogen : Bool
  deriving DecidableEq, Repr

/-- Gültig am Tag `d`: ausgestellt, nicht eingezogen, kein Mangel nach § 44 Abs 1, und (befristet) `d` nicht nach dem letzten
    Tag der Befristung. **Lesart (Stichtagsbetrachtung):** `eingezogen` und `mangelAbs44` sind der Stand am Tag `d`; das Modell
    sagt nichts darüber, ab wann sie gelten. **Lesart:** Die Befristung gilt bis einschließlich zum eingetragenen Tag.
    **Anwendung** von VwGH Ra 2020/11/0190: Der Rechtssatz sagt, dass der Pass seit dem Ablauf der Befristung „in Bezug auf den
    darin festgestellten Grad der Behinderung (§ 42 Abs. 1 BBG 1990) keine Rechtskraftwirkung mehr zu entfalten“ vermag; das
    Modell führt den abgelaufenen Pass daher als ungültig. -/
def gueltigAm (p : Pass) (d : Datum) : Bool :=
  Datum.le p.ausgestellt d && !p.eingezogen && !p.mangelAbs44 &&
    (match p.befristetBis with
     | none => true
     | some b => Datum.le d b)

/-- **Grenze beidseitig:** Ein bis 31. März 2027 befristeter Pass gilt an diesem Tag noch, am 1. April 2027 nicht mehr; ein
    unbefristeter gilt weiter. -/
theorem abgelaufen_ungueltig :
    let p : Pass := { ausgestellt := ⟨2025, 4, 1⟩, befristetBis := some ⟨2027, 3, 31⟩, mangelAbs44 := false, eingezogen := false }
    gueltigAm p ⟨2027, 3, 31⟩ = true ∧ gueltigAm p ⟨2027, 4, 1⟩ = false ∧
    gueltigAm { p with befristetBis := none } ⟨2040, 1, 1⟩ = true := by
  decide

/-- **Beispiele (jeder Zweig von `gueltigAm`):** Am Tag vor der Ausstellung ist der Pass nicht gültig, am Ausstellungstag schon;
    ein eingezogener Pass und ein Pass mit Mangel nach § 44 Abs 1 sind nicht gültig, auch an einem Tag in der Befristung. -/
theorem gueltigAm_zweige :
    let p : Pass := { ausgestellt := ⟨2025, 4, 1⟩, befristetBis := some ⟨2027, 3, 31⟩, mangelAbs44 := false, eingezogen := false }
    gueltigAm p ⟨2025, 3, 31⟩ = false ∧ gueltigAm p ⟨2025, 4, 1⟩ = true ∧
    gueltigAm { p with eingezogen := true } ⟨2026, 1, 1⟩ = false ∧
    gueltigAm { p with mangelAbs44 := true } ⟨2026, 1, 1⟩ = false ∧ gueltigAm p ⟨2026, 1, 1⟩ = true := by
  decide

/-- § 44 Abs 2: Ein neuer Pass ist auszustellen, wenn der alte nach Abs 1 ungültig ist oder sein Verlust glaubhaft gemacht wurde
    (`verlustGlaubhaft` ist eine Wertung der Behörde). -/
def neuerPassNach44 (mangelAbs44 : Bool) (verlustGlaubhaft : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool mangelAbs44) verlustGlaubhaft

/-- Ausgewiesen: Ein beschädigter Pass (Abs 1) wird ersetzt, ohne dass es auf den Verlust ankommt; sonst entscheidet, ob der
    Verlust glaubhaft gemacht ist. -/
theorem neuer_pass_beispiele :
    neuerPassNach44 true .offen = .ja ∧ neuerPassNach44 false .offen = .offen ∧ neuerPassNach44 false .nein = .nein := by
  decide

/-! ## Einziehung und Bescheid (§ 43 Abs 1, § 45 Abs 2) -/

/-- Was das Bundesamt bei einer Erledigung tut (§ 45 Abs 2 Satz 1 und 2). -/
inductive Erledigung where
  /-- Dem Antrag wird stattgegeben: Pass ausgestellt oder Eintragung vorgenommen. -/
  | stattgegeben
  /-- Dem Antrag wird nicht stattgegeben. -/
  | nichtStattgegeben
  /-- Das Verfahren wird eingestellt (§ 41 Abs 3). -/
  | eingestellt
  /-- Der Pass wird nach § 43 Abs 1 eingezogen. -/
  | passEingezogen
  /-- Der Parkausweis wird nach § 43 Abs 1a eingezogen. -/
  | parkausweisEingezogen
  deriving DecidableEq, Repr

/-- § 45 Abs 2 Satz 1: Ein eigener Bescheid ergeht nur bei Nicht-Stattgeben, Einstellung oder Einziehung. Satz 2: Der ausgestellte
    Pass hat selbst Bescheidcharakter. -/
def eigenerBescheid : Erledigung → Bool
  | .stattgegeben => false
  | _ => true

/-- **Satz:** Jede Erledigung außer dem Stattgeben ergeht als eigener Bescheid; dem Pass selbst kommt Bescheidcharakter zu
    (§ 45 Abs 2 Satz 2, nicht modelliert). Ausgewiesen: Fallunterscheidung über die Definition. -/
theorem jede_erledigung_bescheid (e : Erledigung) :
    eigenerBescheid e = true ∨ e = .stattgegeben := by
  cases e <;> simp [eigenerBescheid]

/-- **Beispiel (jede Erledigung):** Das Stattgeben ergeht ohne eigenen Bescheid (der ausgestellte Pass hat selbst Bescheidcharakter,
    § 45 Abs 2 Satz 2); Nicht-Stattgeben, Einstellung, Einziehung des Passes und Einziehung des Parkausweises ergehen als Bescheid
    (§ 45 Abs 2 Satz 1). -/
theorem eigenerBescheid_beispiele :
    eigenerBescheid .stattgegeben = false ∧ eigenerBescheid .nichtStattgegeben = true ∧ eigenerBescheid .eingestellt = true ∧
    eigenerBescheid .passEingezogen = true ∧ eigenerBescheid .parkausweisEingezogen = true := by
  decide

/-- § 43 Abs 1 Satz 2: Bei Wegfall der Voraussetzungen ist einzuziehen. `voraussetzungenBestehen` ist das Ergebnis der Prüfung
    nach § 40 (`pruefe`), angewandt auf die neue Lage. **Lesart:** Ein offenes Ergebnis zieht keine Einziehung nach sich, es
    bleibt offen. -/
def einzuziehen (neu : Ergebnis) : Wertung :=
  match neu with
  | .ausstellenAbs1 | .ausstellenAbs2 => .nein
  | .keinPass => .ja
  | .offen => .offen

/-- **Beispiel:** Sinkt der Grad einer Person ohne Ermächtigung nach Abs 2 von 50 auf 40 vH, ist der Pass einzuziehen; ist Abs 2
    nicht geprüft, ist das offen; deckt eine Ermächtigung nach Abs 2 den Fall (Ergebnis `.ausstellenAbs2`), ist nicht einzuziehen. -/
theorem einziehung_beispiel :
    einzuziehen (pruefe { muster 50 with ermaechtigtAbs2 := .nein }) = .nein ∧
    einzuziehen (pruefe { muster 40 with ermaechtigtAbs2 := .nein }) = .ja ∧
    einzuziehen (pruefe (muster 40)) = .offen ∧
    pruefe { muster 40 with ermaechtigtAbs2 := .ja } = .ausstellenAbs2 ∧
    einzuziehen (pruefe { muster 40 with ermaechtigtAbs2 := .ja }) = .nein ∧
    eigenerBescheid .passEingezogen = true := by
  decide

/-- **Satz (Schnittstelle, `einzuziehen`):** Ein entschiedenes Ergebnis der Prüfung nach § 40 bleibt bei der Einziehung bestimmt: Wer
    ein offenes Ergebnis verfeinert, verfeinert auch das Ergebnis von `einzuziehen`. -/
theorem einzuziehen_monoton : Monoton einzuziehen := by
  intro a a' h
  show Wertung.Verfeinert _ _
  rcases (h : a = Ergebnis.offen ∨ a = a') with h | h
  · subst h; exact Wertung.offen_verfeinert _
  · subst h; exact Wertung.verfeinert_refl _

end AustrianLawLean.BBG.Behindertenpass
