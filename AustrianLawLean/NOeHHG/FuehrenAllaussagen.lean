import AustrianLawLean.NOeHHG.Fuehren

/-!
# NÖ Hundehaltegesetz: Allaussagen zu Haftpflicht, Sachkundefrist und Leinen- und Maulkorbpflicht (§§ 4, 8, 10)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (Landesrecht Niederösterreich, Gesetzesnummer 20000995).
§ 4 (`LNO40062823`), § 8 (`LNO40043939`); § 10 (`LNO40062832`) wie im Modul `NOeHHG.Fuehren`. Dieses Modul
ändert keine Definition aus `NOeHHG.Fuehren`; es beweist dazu Aussagen für alle Eingaben, wo dort nur
Einzelwerte mit `decide` geprüft sind.

Zitate (wörtlich, RIS):
* **§ 4 Abs 5:** „Wenn der Nachweis der erweiterten Sachkunde (Abs. 1 Z 5 lit. b) nicht bereits bei der
  Meldung erbracht werden kann, ist er binnen sechs Monaten ab diesem Zeitpunkt der Gemeinde vorzulegen.
  Handelt es sich um einen jungen Hund, ist er innerhalb des ersten Lebensjahres des Hundes vorzulegen.“
* **§ 4 Abs 8 Satz 1:** „Der Nachweis einer ausreichenden Haftpflichtversicherung ist dann gegeben, wenn der
  Hundehalter oder die Hundehalterin eine auf seinen oder ihren Namen lautende Haftpflichtversicherung mit
  einer Mindestversicherungssumme in der Höhe von“ […] „pro Hund für Personen- und Sachschäden
  abgeschlossen hat und aufrechterhält.“ (Betrag im Wortlaut: 725.000 Euro)
* **§ 8 Abs 3 und 4:** „Hunde müssen an öffentlichen Orten im Ortsbereich mit Maulkorb oder an der Leine
  geführt werden.“ und „Hunde gemäß § 2 und § 3 müssen an öffentlichen Orten im Ortsbereich immer mit
  Maulkorb und an der Leine geführt werden.“
* Die übrigen Zitate (§ 8 Abs 5 bis 8, § 10) stehen im Kopf von `NOeHHG.Fuehren`.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene. Zur Kernbestimmung ist im Kopf von `NOeHHG.Fuehren` die Abfrage `ris.py judikatur
"NÖ HundehalteG §8"` (VwGH und LVwG) dokumentiert; zu § 4 Abs 5 und 8 und zu den Folgerungen unten wurde nichts
gefunden, was über den Wortlaut hinausgeht. Die Lesart zum Attest (§ 8 Abs 6) ist Issue #66.

## Befunde

* **Haftpflicht, Summenkriterium für alle Beträge (`haftpflicht_gdw`, `haftpflicht_monoton`, `haftpflicht_in_euro`):**
  Das Summenkriterium des Nachweises ist genau dann erfüllt, wenn die Summe mindestens 72 500 000 Cent beträgt; mehr Versicherungssumme
  schadet nie; in ganzen Euro (abgerundet) ist es 725 000 Euro. Das ist eine Folge der Definition
  (**ausgewiesen**, die Grenzwerte beidseitig stehen in `haftpflicht_grenze`).
* **Sachkunde (`sachkunde_stunden_zerlegt`, `sachkunde_monoton`):** Die Stundenzahl ist für jeden Hund
  mindestens drei und für einen Hund nach § 2 oder § 3 genau um zehn Stunden höher.
* **Frist für den Nachweis der erweiterten Sachkunde (`frist_nicht_junger_hund`, `frist_junger_hund_geburtstag`,
  `lesarten_unterscheiden_sich_gdw`):** Für einen nicht jungen Hund sind es immer sechs Monate. Für einen jungen
  Hund endet die Frist nach dem Modell am ersten Geburtstag, gleich wann gemeldet wird (Alter bei Meldung plus
  Frist gleich zwölf Monate). Der Wortlaut sagt nicht ausdrücklich, ob die Frist des ersten Lebensjahres die
  Sechsmonatsfrist **ersetzt** (so das Modell) oder neben ihr gilt (dann die frühere von beiden): **Lesart,
  keine Rechtsprechung**. Beide Lesarten führen nur dann zu verschiedenen Fristen, wenn der junge Hund bei der
  Meldung jünger als sechs Monate ist (`lesarten_unterscheiden_sich_gdw`).
* **Modellgrenze „junger Hund“ (`frist_ab_zwoelf_monaten_null`):** Was ein „junger Hund“ ist, sagt § 4 Abs 5 nicht;
  das Modell nimmt es als Parameter. Ab zwölf Monaten Alter bei der Meldung gibt die Rechnung null Monate (natürliche
  Subtraktion), das ist keine Aussage des Gesetzes.
* **Leine und Maulkorb (§ 8 Abs 3 bis 8) für alle Hunde, Orte und Ausstattungen:**
  `verletzt_nur_abs_3_4_5` (nur die Absätze 3, 4 und 5 kommen vor), `einsatzhund_nie_verletzt` (Abs 8),
  `privat_nie_verletzt` (ohne öffentlichen Ort im Ortsbereich und ohne Ort nach Abs 5 keine Verletzung),
  `mehr_ausstattung_weniger_verletzungen` (wer mehr trägt, verletzt nie mehr), `abs3_verletzt_dann_abs4`
  (beim Listenhund im Ortsbereich schließt eine Verletzung des Abs 3 eine des Abs 4 ein),
  `ohne_leine_attest_ohne_wirkung` (Lesart zum Attest: ohne Leine und ohne Tragen ändert das Attest nichts) und
  `listenhund_ohne_leine_verletzt_abs4`.
* **Verfall nur bei Abs 4 oder 5 (`verfall_nur_bei_abs4_oder_5`):** Von den Verstößen gegen § 8 Abs 3 bis 5
  kommt Verfall (§ 10 Abs 3) nur bei den Absätzen 4 und 5 in Betracht (Modell der Zuordnung nach § 10 Abs 1 Z 14
  und 15).

**Annahmen:** Die Sätze zur Haftpflicht gelten für die Summe; dass die Versicherung auf den Namen des Halters lautet,
je Hund gilt, Personen- und Sachschäden deckt und aufrechterhalten wird (§ 4 Abs 8 Satz 1), ist vorausgesetzt und nicht
modelliert. Wie in `NOeHHG.Fuehren`: Das Attest befreit nur vom Maulkorb (Lesart, Issue #66); „im Ortsbereich“
und die Orte nach Abs 5 sind Parameter. Die Sätze zu `verletzt` gelten für das dortige Modell, nicht für jede
Auslegung des Gesetzes.

## Nicht modelliert

* Wie in `NOeHHG.Fuehren`; zusätzlich die übrigen Voraussetzungen des Haftpflichtnachweises (Name, je Hund, Deckung,
  Aufrechterhalten), die Bedeutung von „junger Hund“, der Beginn der Fristen bei Umzug (§ 4 Abs 9
  und 10) und die Frage, ob Satz 2 des Abs 5 die Sechsmonatsfrist ersetzt oder ergänzt (nur als Lesart verglichen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOeHHG.FuehrenAllaussagen

open AustrianLawLean.NOeHHG.Fuehren

/-! ## § 4 Abs 8: Haftpflichtversicherung -/

/-- § 4 Abs 8 Satz 1, Summenkriterium: Es ist genau dann erfüllt, wenn die Summe mindestens 72 500 000 Cent beträgt.
    (Ausgewiesen: entfaltet die Definition `haftpflichtGenuegt`.) -/
theorem haftpflicht_gdw (s : Nat) : haftpflichtGenuegt s = true ↔ 72500000 ≤ s := by
  unfold haftpflichtGenuegt mindestsumme
  exact decide_eq_true_iff

/-- Befund: Eine höhere Versicherungssumme macht den Nachweis nie ungültig. -/
theorem haftpflicht_monoton (s t : Nat) (h : s ≤ t) (hs : haftpflichtGenuegt s = true) :
    haftpflichtGenuegt t = true := by
  have := (haftpflicht_gdw s).1 hs
  exact (haftpflicht_gdw t).2 (by omega)

/-- Befund: In ganzen Euro (abgerundet) genügt eine Summe genau dann, wenn sie mindestens 725 000 Euro ist. -/
theorem haftpflicht_in_euro (s : Nat) : haftpflichtGenuegt s = true ↔ 725000 ≤ s / 100 := by
  rw [haftpflicht_gdw]
  omega

/-- Grenzen beidseitig: 725 000,00 Euro genügen, 724 999,99 Euro nicht, ebenso wenig ganze 724 999 Euro;
    1 000 000 Euro genügen. -/
theorem haftpflicht_grenze :
    haftpflichtGenuegt 72500000 = true ∧ haftpflichtGenuegt 72499999 = false ∧
    haftpflichtGenuegt 72499900 = false ∧ haftpflichtGenuegt 100000000 = true := by
  decide

/-! ## § 4 Abs 4 bis 6: Sachkunde -/

/-- Befund: Jeder Hund braucht mindestens drei Stunden; ein Hund nach § 2 oder § 3 braucht genau zehn
    Stunden mehr als ein anderer. -/
theorem sachkunde_stunden_zerlegt (l : Bool) :
    3 ≤ sachkundeStunden l ∧ sachkundeStunden true = sachkundeStunden false + 10 := by
  cases l <;> decide

/-- Befund: Ein Listenhund braucht nie weniger Sachkundestunden als ein anderer Hund. -/
theorem sachkunde_monoton (l : Bool) : sachkundeStunden false ≤ sachkundeStunden l := by
  cases l <;> decide

/-! ## § 4 Abs 5: Frist für die erweiterte Sachkunde -/

/-- Befund: Bei einem nicht jungen Hund sind es immer sechs Monate, gleich wie alt der Hund bei der Meldung ist. -/
theorem frist_nicht_junger_hund (alter : Nat) : fristErweiterteSachkunde false alter = 6 := by
  simp [fristErweiterteSachkunde]

/-- Befund (§ 4 Abs 5 Satz 2): Bei einem jungen Hund, der bei der Meldung höchstens zwölf Monate alt ist, endet
    die Frist am ersten Geburtstag: Alter bei der Meldung plus Frist sind zwölf Monate. -/
theorem frist_junger_hund_geburtstag (alter : Nat) (h : alter ≤ 12) :
    alter + fristErweiterteSachkunde true alter = 12 := by
  simp [fristErweiterteSachkunde]
  omega

/-- Modellgrenze: Ab zwölf Monaten Alter bei der Meldung gibt die Rechnung null Monate (natürliche Subtraktion).
    Das Gesetz sagt dazu nichts; was „junger Hund“ ist, ist nicht modelliert. -/
theorem frist_ab_zwoelf_monaten_null (alter : Nat) (h : 12 ≤ alter) :
    fristErweiterteSachkunde true alter = 0 := by
  simp [fristErweiterteSachkunde]
  omega

/-- **Lesart B** zu § 4 Abs 5: Die Frist des ersten Lebensjahres gilt neben der Sechsmonatsfrist; bei einem jungen
    Hund endet die frühere von beiden. Der Wortlaut ordnet das nicht ausdrücklich an. -/
def fristBeideGelten (jungerHund : Bool) (alterBeiMeldungMonate : Nat) : Nat :=
  if jungerHund then min 6 (12 - alterBeiMeldungMonate) else 6

/-- Befund: Beide Lesarten (das Modell `fristErweiterteSachkunde`: Satz 2 ersetzt Satz 1; Lesart B: die frühere
    von beiden) ergeben bei einem jungen Hund, der bei der Meldung höchstens zwölf Monate alt ist, genau dann
    verschiedene Fristen, wenn er bei der Meldung jünger als sechs Monate ist. -/
theorem lesarten_unterscheiden_sich_gdw (alter : Nat) (h : alter ≤ 12) :
    fristErweiterteSachkunde true alter ≠ fristBeideGelten true alter ↔ alter < 6 := by
  simp [fristErweiterteSachkunde, fristBeideGelten]
  omega

/-- Beispiele: Hund mit 3 Monaten bei der Meldung: das Modell gibt neun Monate (bis zum ersten Geburtstag), Lesart B
    sechs; mit 5 Monaten gehen die Lesarten auseinander (sieben gegen sechs), mit genau 6 Monaten nicht; mit 8 Monaten
    gibt jede Lesart vier; ein nicht junger Hund: sechs. -/
theorem frist_beispiele :
    fristErweiterteSachkunde true 3 = 9 ∧ fristBeideGelten true 3 = 6 ∧
    fristErweiterteSachkunde true 8 = 4 ∧ fristBeideGelten true 8 = 4 ∧
    fristErweiterteSachkunde true 5 = 7 ∧ fristBeideGelten true 5 = 6 ∧
    fristErweiterteSachkunde true 6 = 6 ∧ fristBeideGelten true 6 = 6 ∧
    fristErweiterteSachkunde true 12 = 0 ∧
    fristErweiterteSachkunde false 30 = 6 ∧ fristBeideGelten false 30 = 6 := by
  decide

/-! ## § 8 Abs 3 bis 8: Leine und Maulkorb für alle Hunde, Orte und Ausstattungen -/

/-- Befund: Es kommen nur die Absätze 3, 4 und 5 als verletzt vor. -/
theorem verletzt_nur_abs_3_4_5 (h : Hund) (o : Ort) (a : Ausstattung) (n : Nat)
    (hn : n ∈ verletzt h o a) : n = 3 ∨ n = 4 ∨ n = 5 := by
  cases h with | mk l g t e =>
  cases o with | mk p q =>
  cases a with | mk m le =>
  cases l <;> cases g <;> cases t <;> cases e <;> cases p <;> cases q <;> cases m <;> cases le <;>
    simp [verletzt] at hn <;> omega

/-- Befund (§ 8 Abs 8): Ein Einsatzhund bei Ausbildung, Training oder bestimmungsgemäßer Verwendung verletzt
    an keinem Ort und mit keiner Ausstattung einen Absatz. -/
theorem einsatzhund_nie_verletzt (h : Hund) (o : Ort) (a : Ausstattung) (he : h.einsatz = true) :
    verletzt h o a = [] := by
  simp [verletzt, he]

/-- Befund (§ 8 Abs 3 bis 5): Ohne öffentlichen Ort im Ortsbereich und ohne Ort nach Abs 5 (etwa auf dem
    eigenen Grundstück) verletzt kein Hund einen Absatz. -/
theorem privat_nie_verletzt (h : Hund) (a : Ausstattung) :
    verletzt h { oeffentlichImOrtsbereich := false, abs5 := false } a = [] := by
  simp [verletzt]

/-- Befund: Wer mehr trägt (Maulkorb und Leine nur dazu, nie weg), verletzt nie mehr Absätze. Jeder Absatz,
    den er mit der größeren Ausstattung verletzt, wird auch mit der kleineren verletzt. -/
theorem mehr_ausstattung_weniger_verletzungen (h : Hund) (o : Ort) (a b : Ausstattung)
    (hm : a.maulkorb = true → b.maulkorb = true) (hl : a.leine = true → b.leine = true) (n : Nat)
    (hn : n ∈ verletzt h o b) : n ∈ verletzt h o a := by
  cases h with | mk l g t e =>
  cases o with | mk p q =>
  cases a with | mk m le =>
  cases b with | mk m' le' =>
  cases l <;> cases g <;> cases t <;> cases e <;> cases p <;> cases q <;> cases m <;> cases le <;>
    cases m' <;> cases le' <;> simp_all [verletzt]

/-- Befund (§ 8 Abs 3 und 4): Bei einem Hund nach § 2 oder § 3 im Ortsbereich, der kein Einsatzhund ist, zieht
    eine Verletzung des Abs 3 immer auch eine des Abs 4 nach sich (wer nicht einmal „Maulkorb oder Leine“
    erfüllt, erfüllt erst recht nicht „Maulkorb und Leine“). -/
theorem abs3_verletzt_dann_abs4 (h : Hund) (o : Ort) (a : Ausstattung) (hl : h.listenhund = true)
    (hn : 3 ∈ verletzt h o a) : 4 ∈ verletzt h o a := by
  cases h with | mk l g t e =>
  cases o with | mk p q =>
  cases a with | mk m le =>
  cases l <;> cases g <;> cases t <;> cases e <;> cases p <;> cases q <;> cases m <;> cases le <;>
    simp_all [verletzt]

/-- Befund (§ 8 Abs 4): Ein Hund nach § 2 oder § 3 ohne Leine, nicht getragen und kein Einsatzhund, verletzt
    im Ortsbereich auf einem öffentlichen Ort Abs 4, mit oder ohne Maulkorb und Attest. -/
theorem listenhund_ohne_leine_verletzt_abs4 (h : Hund) (a : Ausstattung) (hl : h.listenhund = true)
    (hg : h.getragen = false) (he : h.einsatz = false) (hle : a.leine = false) (o : Ort)
    (ho : o.oeffentlichImOrtsbereich = true) : 4 ∈ verletzt h o a := by
  cases h with | mk l g t e =>
  cases o with | mk p q =>
  cases a with | mk m le =>
  simp_all [verletzt]

/-- Befund (Lesart zu § 8 Abs 6, Issue #66): Das Atemwegs-Attest befreit im Modell nur vom Maulkorb. Hat der Hund
    keine Leine und wird nicht getragen, ändert das Attest an den verletzten Absätzen nichts. -/
theorem ohne_leine_attest_ohne_wirkung (h : Hund) (o : Ort) (a : Ausstattung) (hg : h.getragen = false)
    (hle : a.leine = false) :
    verletzt { h with attestAtemwege := true } o a = verletzt { h with attestAtemwege := false } o a := by
  cases h with | mk l g t e =>
  cases o with | mk p q =>
  cases a with | mk m le =>
  simp_all [verletzt]

/-- Beispiele (nicht leer): Der Listenhund ohne Leine verletzt Abs 4 auch mit Maulkorb; das Attest ohne Leine
    ändert nichts, mit Leine befreit es vom Maulkorb; der Einsatzhund verletzt nichts; im Garten verletzt der
    Listenhund ohne alles nichts; die Verletzung des Abs 3 zieht beim Listenhund Abs 4 nach sich, beim gewöhnlichen
    Hund nicht (Abs 4 gilt für ihn nicht). -/
theorem leine_beispiele :
    verletzt { listenhund := true } { oeffentlichImOrtsbereich := true } ⟨true, false⟩ = [4] ∧
    verletzt { attestAtemwege := true } { oeffentlichImOrtsbereich := true } ⟨false, false⟩ =
      verletzt {} { oeffentlichImOrtsbereich := true } ⟨false, false⟩ ∧
    verletzt { attestAtemwege := true, listenhund := true } { oeffentlichImOrtsbereich := true } ⟨false, true⟩ = [] ∧
    verletzt { einsatz := true, listenhund := true } { oeffentlichImOrtsbereich := true, abs5 := true } ⟨false, false⟩ = [] ∧
    verletzt { listenhund := true } { oeffentlichImOrtsbereich := false } ⟨false, false⟩ = [] ∧
    verletzt { listenhund := true } { oeffentlichImOrtsbereich := true } ⟨false, false⟩ = [3, 4] ∧
    verletzt {} { oeffentlichImOrtsbereich := true } ⟨false, false⟩ = [3] := by
  decide

/-! ## § 10 Abs 1 Z 14 und 15, Abs 3: Zuordnung der verletzten Absätze zu den Tatbeständen -/

/-- § 10 Abs 1 Z 14 und 15: Der verletzte Absatz des § 8 und der Tatbestand: Abs 3 gehört zu Z 14 (§ 8 Abs 1 bis 3),
    Abs 4 und 5 zu Z 15 (`none`: kein modellierter Absatz). -/
def deliktZuAbsatz : Nat → Option Delikt
  | 3 => some .fuehrenAbs1Bis3
  | 4 => some .fuehrenAbs4Oder5
  | 5 => some .fuehrenAbs4Oder5
  | _ => none

/-- Befund (§ 10 Abs 3 Satz 1 mit Abs 1 Z 14 und 15): Verfall des Hundes kommt unter den Verstößen, die das Modell
    für einen Hund, einen Ort und eine Ausstattung feststellt, nur bei einem Verstoß gegen § 8 Abs 4 oder 5 in
    Betracht, nie bei Abs 3. -/
theorem verfall_nur_bei_abs4_oder_5 (h : Hund) (o : Ort) (a : Ausstattung) (n : Nat) (hn : n ∈ verletzt h o a)
    (d : Delikt) (hd : deliktZuAbsatz n = some d) (hv : verfallMoeglich d = true) : n = 4 ∨ n = 5 := by
  rcases verletzt_nur_abs_3_4_5 h o a n hn with rfl | rfl | rfl
  · simp [deliktZuAbsatz] at hd; subst hd; simp [verfallMoeglich] at hv
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- Beispiel: Der Listenhund ohne Maulkorb und Leine verletzt Abs 3 und 4; bei Abs 3 kein Verfall,
    bei Abs 4 möglich (bis 10 000 Euro). -/
theorem verfall_beispiel :
    verletzt { listenhund := true } { oeffentlichImOrtsbereich := true } ⟨false, false⟩ = [3, 4] ∧
    (deliktZuAbsatz 3).map verfallMoeglich = some false ∧
    (deliktZuAbsatz 4).map verfallMoeglich = some true ∧
    (deliktZuAbsatz 4).map hoechst = some 1000000 := by
  decide

end AustrianLawLean.NOeHHG.FuehrenAllaussagen
