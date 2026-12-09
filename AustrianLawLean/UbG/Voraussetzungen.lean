import AustrianLawLean.UbG.Fristen

/-!
# Unterbringung: Voraussetzungen, Unterbringung auf Verlangen und ihre Dauer (§§ 3, 4, 7 UbG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Unterbringungsgesetz (UbG, Gesetzesnummer 10002936):
§ 3 (`NOR40245842`), § 4 (`NOR40245843`), § 7 (`NOR40245845`). Alle drei lauten auch in der Fassung vom 1. Jänner 2030 gleich
(`--datum 2030-01-01`); eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 3 UbG:** „In einer psychiatrischen Abteilung darf nur untergebracht werden, wer 1. an einer psychischen Krankheit leidet und im
  Zusammenhang damit sein Leben oder seine Gesundheit oder das Leben oder die Gesundheit anderer ernstlich und erheblich gefährdet und
  2. nicht in anderer Weise, insbesondere außerhalb einer psychiatrischen Abteilung, ausreichend ärztlich behandelt oder betreut werden kann.“
* **§ 4 Abs 1 UbG:** „Eine Person, bei der die Voraussetzungen der Unterbringung vorliegen, darf auf ihr eigenes Verlangen nur dann untergebracht
  werden, wenn sie entscheidungsfähig ist. Eine nicht entscheidungsfähige Person darf weder auf ihr Verlangen noch auf Verlangen ihres Vertreters
  untergebracht werden.“ **Abs 2:** „Das Verlangen muss vor der Unterbringung eigenhändig schriftlich gestellt werden. Dies hat in Gegenwart des
  Abteilungsleiters zu geschehen.“ **Abs 3 Satz 1 und 2:** „Das Verlangen kann jederzeit widerrufen werden. Dazu genügt es, dass die Person zu
  erkennen gibt, dass sie nicht mehr untergebracht sein will.“
* **§ 7 UbG:** „Die Unterbringung auf Verlangen darf nur sechs Wochen, auf erneutes Verlangen aber insgesamt längstens zehn Wochen dauern; für das
  erneute Verlangen gelten die §§ 3 bis 6 sinngemäß. Eine Verlängerung der Unterbringung über diese Fristen hinaus ist nicht zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UbG §3" --gericht Justiz --text` (34 Treffer, die ersten zehn gelesen); zu § 4 und § 7 wurde nicht gesondert abgefragt.
* **OGH RS0075921** (ECLI:AT:OGH0002:1991:RS0075921): „Die Gefährdung muss eine "ernstliche" sein. Darunter ist eine hohe Wahrscheinlichkeit des
  Schadenseintrittes zu verstehen, darüber hinaus hat die Schädigung direkt aus der Krankheit zu drohen. Eine bloß vage Möglichkeit einer Selbstschädigung
  oder Fremdschädigung ist nicht ausreichend.“ Im Modell ist die Gefährdung ein Parameter (`Sachverhalt.gefaehrdungImZusammenhang`); das Gericht beurteilt sie,
  das Modell nicht.
* **OGH RS0075908** (ECLI:AT:OGH0002:1991:RS0075908): „Die bloße geistige Behinderung kann daher - selbst bei Vorliegen der übrigen Voraussetzungen des § 3 UbG -
  die Aufnahme in eine solche Anstalt nicht rechtfertigen.“ Der Rechtssatz sagt vorher: Geistig Behinderte dürfen „nur dann in Abteilungen und Sonderanstalten für
  Psychiatrie aufgenommen werden, wenn neben der geistigen Behinderung auch Symptome einer psychischen Erkrankung auftreten“. Das ist eine Schranke, die der
  Wortlaut von § 3 nicht ausdrücklich enthält (siehe `HeimAufG.Freiheitsbeschraenkung.behinderung_genuegt_nur_im_heim`, wo die geistige Behinderung genügt).
* **OGH RS0075933** (ECLI:AT:OGH0002:1991:RS0075933): „Der Begriff psychische Krankheit ist ein Rechtsbegriff. Das Vorliegen einer geistigen Behinderung schließt nicht
  notwendig auch ein psychische Erkrankung ein.“
* **OGH RS0130367** (ECLI:AT:OGH0002:2015:RS0130367): „Das Vorliegen einer „Depression mit psychotischen Symptomen und Suizidalität“ ist als „Störung mit
  Symptomen einer psychischen Krankheit“ und damit als psychische Krankheit iSd § 3 Z 1 UbG zu qualifizieren.“

## Befunde

* **Alle drei Voraussetzungen zugleich (`pruefe_erfuellt_iff`):** Die Voraussetzungen der Unterbringung liegen nur vor, wenn eine psychische Krankheit besteht, die
  Gefährdung im Zusammenhang damit ernstlich und erheblich ist und keine ausreichende Behandlung oder Betreuung in anderer Weise möglich ist. Fehlt eine, ist die
  Unterbringung unzulässig (`ohne_krankheit_nie_unterbringung`). Das ist der Inhalt von § 3; die Sätze sind hier nur ausgewiesen, wo sie die Definition entfalten.
* **Unterbringung auf Verlangen setzt Entscheidungsfähigkeit voraus (`nicht_entscheidungsfaehig_nie_zulaessig`):** Wer nicht entscheidungsfähig ist, wird nie auf Verlangen
  untergebracht, auch dann nicht, wenn das Verlangen eigenhändig und schriftlich vor dem Abteilungsleiter gestellt wurde (§ 4 Abs 1 Satz 2). Gegenbeispiel zu einer
  voreiligen Lesart „Wer es unterschrieben hat, ist freiwillig da“: `schriftlich_aber_nicht_entscheidungsfaehig`.
* **Zehn Wochen sind das Äußerste (`dauer_hoechstens_zehn_wochen`):** Auch mit erneutem Verlangen darf die Unterbringung auf Verlangen nicht länger als zehn Wochen
  dauern; ohne erneutes Verlangen sind es sechs Wochen (`sechs_wochen_ohne_erneutes_verlangen`). Das erneute Verlangen verlängert nie nachteilig
  (`erneutes_verlangen_verlaengert_nur`).

**Annahmen:** Die Wochen werden vom Tag des Beginns der Unterbringung an gezählt: Sechs Wochen enden mit Ablauf des Tages, der durch seine Benennung dem Beginntag entspricht
(§ 125 Abs 2 ZPO, nach § 23 Abs 1 AußStrG sinngemäß anwendbar, `UbG.Fristen`); der letzte Tag der Unterbringung auf Verlangen ist also der Beginntag plus 42 beziehungsweise 70 Tage. Ob auch der Wortlaut des § 7
(eine Höchstdauer, keine Frist für eine Handlung) so zu rechnen ist, ist Lesart; eine Verschiebung wegen eines Wochenendes gibt es für eine Höchstdauer nicht. Tage sind Tageszahlen
ab dem 1. Jänner 2000 (`AVG.Fristen.tagNr`).

## Nicht modelliert

* Ob die Gefährdung ernstlich und erheblich ist, ob eine andere Behandlung oder Betreuung „ausreichend“ möglich ist und ob die Person entscheidungsfähig ist (Wertungen, Parameter).
* Der Hinweis auf das Recht zum Widerruf (§ 4 Abs 3 Satz 3, Verzicht ist unwirksam), das Verlangen des Vertreters einer entscheidungsfähigen Person, die Aufnahmeuntersuchung (§ 6) und die
  Folgen bei Widerruf oder Fristablauf, wenn die Voraussetzungen weiter vorliegen (§ 11 Z 2 UbG: dann gilt § 10 UbG wie bei einer Unterbringung ohne Verlangen).
* Minderjährige und Kinder- und Jugendpsychiatrie im Einzelnen (§§ 4 und 5 UbG für den Vertreter), die Dokumentation der Entscheidungsfähigkeit.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UbG.Voraussetzungen

open AustrianLawLean.AVG.Fristen (tagNr)

/-- Wie eine Person in die psychiatrische Abteilung kommt: auf ihr eigenes Verlangen (3. Abschnitt, §§ 4 bis 7) oder ohne Verlangen (4. Abschnitt, §§ 8 bis 11). -/
inductive Aufnahmeart where
  /-- Unterbringung ohne Verlangen. -/
  | ohneVerlangen
  /-- Unterbringung auf Verlangen. -/
  | aufVerlangen
  deriving DecidableEq, Repr

/-! ## Voraussetzungen der Unterbringung (§ 3) -/

/-- Der Sachverhalt, auf den § 3 UbG abstellt. Alle Wertungen sind Parameter; die Strukturfelder haben keine Voreinstellung. -/
structure Sachverhalt where
  /-- § 3 Z 1: Die Person leidet an einer psychischen Krankheit (Rechtsbegriff, OGH RS0075933; geistige Behinderung allein genügt nicht, RS0075908). -/
  psychischeKrankheit : Bool
  /-- § 3 Z 1: Sie gefährdet im Zusammenhang mit der Krankheit ihr Leben oder ihre Gesundheit oder Leben oder Gesundheit anderer ernstlich und erheblich
      (hohe Wahrscheinlichkeit des Schadenseintritts, RS0075921). -/
  gefaehrdungImZusammenhang : Bool
  /-- § 3 Z 2: Sie kann in anderer Weise, insbesondere außerhalb einer psychiatrischen Abteilung, ausreichend ärztlich behandelt oder betreut werden. -/
  anderweitigAusreichendBehandelbar : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung von § 3 UbG: Die Voraussetzungen liegen vor oder die erste Voraussetzung, die fehlt (in der Reihenfolge des Gesetzes). -/
inductive Voraussetzung where
  /-- Alle Voraussetzungen des § 3 liegen vor. -/
  | erfuellt
  /-- § 3 Z 1: keine psychische Krankheit. -/
  | keinePsychischeKrankheit
  /-- § 3 Z 1: keine ernstliche und erhebliche Gefährdung im Zusammenhang mit der Krankheit. -/
  | keineErnstlicheGefaehrdung
  /-- § 3 Z 2: Eine ausreichende Behandlung oder Betreuung in anderer Weise ist möglich. -/
  | andereBehandlungAusreichend
  deriving DecidableEq, Repr

/-- § 3 UbG: Die Prüfung der Voraussetzungen der Unterbringung. -/
def pruefe (s : Sachverhalt) : Voraussetzung :=
  if s.psychischeKrankheit = false then .keinePsychischeKrankheit
  else if s.gefaehrdungImZusammenhang = false then .keineErnstlicheGefaehrdung
  else if s.anderweitigAusreichendBehandelbar = true then .andereBehandlungAusreichend
  else .erfuellt

/-- § 3 UbG: Die Voraussetzungen liegen genau dann vor, wenn eine psychische Krankheit besteht, die Gefährdung ernstlich und erheblich im Zusammenhang damit steht und
    eine ausreichende Behandlung in anderer Weise nicht möglich ist (ausgewiesen: entfaltet die Definition von `pruefe`). -/
theorem pruefe_erfuellt_iff (s : Sachverhalt) :
    pruefe s = .erfuellt ↔
      s.psychischeKrankheit = true ∧ s.gefaehrdungImZusammenhang = true ∧ s.anderweitigAusreichendBehandelbar = false := by
  obtain ⟨a, b, c⟩ := s
  cases a <;> cases b <;> cases c <;> simp [pruefe]

/-- Ohne psychische Krankheit liegen die Voraussetzungen der Unterbringung nie vor, wie schwer die Gefährdung auch ist (§ 3 Z 1) (ausgewiesen: entfaltet `pruefe`). -/
theorem ohne_krankheit_nie_unterbringung (s : Sachverhalt) (h : s.psychischeKrankheit = false) :
    pruefe s ≠ .erfuellt := by
  simp [pruefe, h]

/-- Ist eine ausreichende Behandlung in anderer Weise möglich, liegen die Voraussetzungen nie vor, auch bei Krankheit und Gefährdung (§ 3 Z 2) (ausgewiesen: entfaltet `pruefe`). -/
theorem andere_behandlung_geht_vor (s : Sachverhalt) (h : s.anderweitigAusreichendBehandelbar = true) :
    pruefe s ≠ .erfuellt := by
  obtain ⟨a, b, c⟩ := s
  cases a <;> cases b <;> simp_all [pruefe]

/-! ## Unterbringung auf Verlangen (§ 4) -/

/-- Das Verlangen einer Person, auf eigenes Verlangen untergebracht zu werden (§ 4). -/
structure Verlangen where
  /-- § 4 Abs 1: Die Person ist entscheidungsfähig. -/
  entscheidungsfaehig : Bool
  /-- § 4 Abs 2 Satz 1: Das Verlangen wurde eigenhändig schriftlich gestellt. -/
  eigenhaendigSchriftlich : Bool
  /-- § 4 Abs 2 Satz 2: Das geschah in Gegenwart des Abteilungsleiters. -/
  inGegenwartDesAbteilungsleiters : Bool
  /-- § 4 Abs 2 Satz 1: Das Verlangen wurde vor der Unterbringung gestellt. -/
  vorDerUnterbringung : Bool
  /-- § 4 Abs 3: Das Verlangen wurde widerrufen (auch durch bloßes Zu-erkennen-Geben, nicht mehr untergebracht sein zu wollen). -/
  widerrufen : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer Unterbringung auf Verlangen. -/
inductive AufVerlangen where
  /-- Die Unterbringung auf Verlangen ist (im Rahmen des § 7) zulässig. -/
  | zulaessig
  /-- § 4 Abs 1 Satz 1 setzt voraus, dass die Voraussetzungen der Unterbringung (§ 3) vorliegen. -/
  | voraussetzungenFehlen
  /-- § 4 Abs 1: Die Person ist nicht entscheidungsfähig (weder auf ihr Verlangen noch auf das ihres Vertreters). -/
  | nichtEntscheidungsfaehig
  /-- § 4 Abs 2: Das Verlangen ist nicht eigenhändig schriftlich, nicht vor dem Abteilungsleiter oder nicht vor der Unterbringung gestellt worden. -/
  | formmangel
  /-- § 4 Abs 3: Das Verlangen ist widerrufen; die Unterbringung auf Verlangen endet, ob die Person ohne Verlangen weiter untergebracht wird, regelt § 11 Z 2
      (nicht modelliert). -/
  | widerrufen
  deriving DecidableEq, Repr

/-- § 4 UbG: Prüfung einer Unterbringung auf Verlangen. Die Reihenfolge entspricht dem Aufbau des Paragraphen (Voraussetzungen, Entscheidungsfähigkeit, Form, Widerruf). -/
def aufVerlangen (s : Sachverhalt) (v : Verlangen) : AufVerlangen :=
  if pruefe s ≠ .erfuellt then .voraussetzungenFehlen
  else if v.entscheidungsfaehig = false then .nichtEntscheidungsfaehig
  else if v.eigenhaendigSchriftlich = false ∨ v.inGegenwartDesAbteilungsleiters = false ∨ v.vorDerUnterbringung = false then .formmangel
  else if v.widerrufen = true then .widerrufen
  else .zulaessig

/-- § 4 Abs 1 Satz 2: Wer nicht entscheidungsfähig ist, wird nie auf Verlangen untergebracht, gleichgültig, wie das Verlangen gestellt wurde (ausgewiesen: entfaltet `aufVerlangen`). -/
theorem nicht_entscheidungsfaehig_nie_zulaessig (s : Sachverhalt) (v : Verlangen) (h : v.entscheidungsfaehig = false) :
    aufVerlangen s v ≠ .zulaessig := by
  unfold aufVerlangen
  by_cases hp : pruefe s ≠ .erfuellt
  · simp [hp]
  · simp [hp, h]

/-- § 4: Die Unterbringung auf Verlangen ist genau dann zulässig, wenn die Voraussetzungen des § 3 vorliegen, die Person entscheidungsfähig ist, das Verlangen
    eigenhändig schriftlich, in Gegenwart des Abteilungsleiters und vor der Unterbringung gestellt und nicht widerrufen wurde (ausgewiesen: entfaltet `aufVerlangen`). -/
theorem aufVerlangen_zulaessig_iff (s : Sachverhalt) (v : Verlangen) :
    aufVerlangen s v = .zulaessig ↔
      pruefe s = .erfuellt ∧ v.entscheidungsfaehig = true ∧ v.eigenhaendigSchriftlich = true ∧
        v.inGegenwartDesAbteilungsleiters = true ∧ v.vorDerUnterbringung = true ∧ v.widerrufen = false := by
  obtain ⟨a, b, c, d, e⟩ := v
  by_cases hp : pruefe s = .erfuellt <;> cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp [aufVerlangen, hp]

/-- Ein Widerruf beendet die Unterbringung auf Verlangen, auch wenn alles andere in Ordnung war (§ 4 Abs 3) (ausgewiesen: entfaltet `aufVerlangen`). -/
theorem widerruf_beendet (s : Sachverhalt) (v : Verlangen) (hs : pruefe s = .erfuellt) (he : v.entscheidungsfaehig = true)
    (hf1 : v.eigenhaendigSchriftlich = true) (hf2 : v.inGegenwartDesAbteilungsleiters = true) (hf3 : v.vorDerUnterbringung = true)
    (hw : v.widerrufen = true) :
    aufVerlangen s v = .widerrufen := by
  simp [aufVerlangen, hs, he, hf1, hf2, hf3, hw]

/-! ## Dauer der Unterbringung auf Verlangen (§ 7) -/

/-- Ergebnis der Prüfung der Dauer einer Unterbringung auf Verlangen an einem bestimmten Tag. -/
inductive Dauer where
  /-- Der Tag liegt innerhalb der ersten sechs Wochen. -/
  | innerhalbSechsWochen
  /-- Der Tag liegt nach den sechs Wochen, aber innerhalb der zehn Wochen, und ein erneutes Verlangen (§§ 3 bis 6 sinngemäß) liegt vor. -/
  | innerhalbZehnWochenMitErneutemVerlangen
  /-- Der Tag liegt hinter der zulässigen Dauer; eine Verlängerung der Unterbringung auf Verlangen ist nicht zulässig (§ 7 Satz 2). Eine Fortsetzung ohne Verlangen, wenn die Voraussetzungen weiter vorliegen, regelt § 11 Z 2 UbG (nicht modelliert). -/
  | ueberschritten
  deriving DecidableEq, Repr

/-- § 7 Satz 1: Der letzte Tag der Unterbringung auf Verlangen: sechs Wochen nach dem Beginn, bei erneutem Verlangen zehn Wochen nach dem Beginn (der Beginntag plus
    7 mal Wochenzahl Tage, ohne Verschiebung, Lesart siehe oben). -/
def letzterTag (beginn : Nat) (erneutesVerlangen : Bool) : Nat :=
  beginn + 7 * (if erneutesVerlangen then 10 else 6)

/-- § 7 UbG: Wie lange darf die Unterbringung auf Verlangen am Tag `heute` noch dauern, wenn sie am Tag `beginn` begonnen hat? erneutesVerlangen heißt, dass ein wirksames erneutes
    Verlangen vorliegt. -/
def pruefeDauer (beginn heute : Nat) (erneutesVerlangen : Bool) : Dauer :=
  if heute ≤ letzterTag beginn false then .innerhalbSechsWochen
  else if erneutesVerlangen = true ∧ heute ≤ letzterTag beginn true then .innerhalbZehnWochenMitErneutemVerlangen
  else .ueberschritten

/-- § 7: Die Unterbringung auf Verlangen dauert nie länger als zehn Wochen (70 Tage nach dem Beginn), auch mit erneutem Verlangen. -/
theorem dauer_hoechstens_zehn_wochen (beginn heute : Nat) (e : Bool) (h : pruefeDauer beginn heute e ≠ .ueberschritten) :
    heute ≤ beginn + 70 := by
  by_cases h1 : heute ≤ beginn + 42
  · omega
  · by_cases h2 : heute ≤ beginn + 70
    · exact h2
    · exfalso
      apply h
      simp [pruefeDauer, letzterTag, h1, h2]

/-- § 7: Ohne erneutes Verlangen endet die Unterbringung auf Verlangen mit dem 42. Tag nach dem Beginn; am 43. Tag ist die Dauer überschritten (ausgewiesen: entfaltet `pruefeDauer`). -/
theorem sechs_wochen_ohne_erneutes_verlangen (beginn : Nat) :
    pruefeDauer beginn (beginn + 42) false = .innerhalbSechsWochen ∧ pruefeDauer beginn (beginn + 43) false = .ueberschritten := by
  simp [pruefeDauer, letzterTag]

/-- Ein erneutes Verlangen verkürzt nie: Ist eine Dauer auch ohne erneutes Verlangen nicht überschritten, so ist sie es auch mit erneutem Verlangen nicht. -/
theorem erneutes_verlangen_verlaengert_nur (beginn heute : Nat) (h : pruefeDauer beginn heute false ≠ .ueberschritten) :
    pruefeDauer beginn heute true ≠ .ueberschritten := by
  by_cases h1 : heute ≤ beginn + 42
  · simp [pruefeDauer, letzterTag, h1]
  · by_cases h2 : heute ≤ beginn + 70
    · simp [pruefeDauer, letzterTag, h1, h2]
    · simp [pruefeDauer, letzterTag, h1, h2] at h

/-! ## Beispiele (jeder Ausgang) -/

/-- Eine Person mit psychischer Krankheit und ernstlicher Gefährdung, die nicht anderweitig ausreichend behandelt werden kann. -/
def voll : Sachverhalt := ⟨true, true, false⟩

/-- Ein vollständiges, wirksames Verlangen einer entscheidungsfähigen Person. -/
def wirksam : Verlangen := ⟨true, true, true, true, false⟩

/-- Die vier Ausgänge von § 3 (`pruefe`): erfüllt, ohne Krankheit, ohne ernstliche Gefährdung, mit anderer ausreichender Behandlung. -/
theorem pruefe_beispiele :
    pruefe voll = .erfuellt ∧
    pruefe ⟨false, true, false⟩ = .keinePsychischeKrankheit ∧
    pruefe ⟨true, false, false⟩ = .keineErnstlicheGefaehrdung ∧
    pruefe ⟨true, true, true⟩ = .andereBehandlungAusreichend := by
  decide

/-- Die fünf Ausgänge von § 4 (`aufVerlangen`). -/
theorem aufVerlangen_beispiele :
    aufVerlangen voll wirksam = .zulaessig ∧
    aufVerlangen ⟨true, true, true⟩ wirksam = .voraussetzungenFehlen ∧
    aufVerlangen voll { wirksam with entscheidungsfaehig := false } = .nichtEntscheidungsfaehig ∧
    aufVerlangen voll { wirksam with eigenhaendigSchriftlich := false } = .formmangel ∧
    aufVerlangen voll { wirksam with widerrufen := true } = .widerrufen := by
  decide

/-- Gegenbeispiel zu „Wer es unterschrieben hat, ist freiwillig da“: Das Verlangen ist eigenhändig, schriftlich, in Gegenwart des Abteilungsleiters und vor der Unterbringung
    gestellt, die Person ist aber nicht entscheidungsfähig: nicht zulässig. -/
theorem schriftlich_aber_nicht_entscheidungsfaehig :
    aufVerlangen voll { wirksam with entscheidungsfaehig := false } ≠ .zulaessig :=
  nicht_entscheidungsfaehig_nie_zulaessig _ _ rfl

/-- Beginn Montag 11. Jänner 2027: Die sechs Wochen enden mit Ablauf des Montags 22. Februar 2027, die zehn Wochen mit Ablauf des Montags 22. März 2027. Am 22. Februar
    ist die Unterbringung noch zulässig, am 23. Februar nur mit erneutem Verlangen, am 23. März gar nicht mehr. -/
theorem dauer_beispiele :
    letzterTag (tagNr 2027 1 11) false = tagNr 2027 2 22 ∧
    letzterTag (tagNr 2027 1 11) true = tagNr 2027 3 22 ∧
    pruefeDauer (tagNr 2027 1 11) (tagNr 2027 2 22) false = .innerhalbSechsWochen ∧
    pruefeDauer (tagNr 2027 1 11) (tagNr 2027 2 23) false = .ueberschritten ∧
    pruefeDauer (tagNr 2027 1 11) (tagNr 2027 2 23) true = .innerhalbZehnWochenMitErneutemVerlangen ∧
    pruefeDauer (tagNr 2027 1 11) (tagNr 2027 3 23) true = .ueberschritten := by
  decide

end AustrianLawLean.UbG.Voraussetzungen
