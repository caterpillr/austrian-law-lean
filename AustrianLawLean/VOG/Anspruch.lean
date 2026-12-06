import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Delikte

/-!
# Kreis der Anspruchsberechtigten (§ 1 VOG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Verbrechensopfergesetz § 1
(`NOR40218026`).

Zitate:
* **§ 1 Abs 1 Z 1 VOG:** „Anspruch auf Hilfe haben österreichische Staatsbürger, wenn mit
  Wahrscheinlichkeit anzunehmen ist, dass sie 1. durch eine zum Entscheidungszeitpunkt mit einer mehr
  als sechsmonatigen Freiheitsstrafe bedrohte rechtswidrige und vorsätzliche Handlung eine
  Körperverletzung oder eine Gesundheitsschädigung erlitten haben oder 2. durch eine an einer anderen
  Person begangene Handlung im Sinne der Z 1 nach Maßgabe der bürgerlich-rechtlichen Kriterien einen
  Schock mit psychischer Beeinträchtigung von Krankheitswert erlitten haben oder 3. als Unbeteiligte im
  Zusammenhang mit einer Handlung im Sinne der Z 1 eine Körperverletzung oder Gesundheitsschädigung
  erlitten haben, soweit nicht hieraus Ansprüche nach dem Amtshaftungsgesetz, BGBl. Nr. 20/1949,
  bestehen, und ihnen dadurch Heilungskosten erwachsen sind oder ihre Erwerbsfähigkeit gemindert ist.“
* **§ 1 Abs 1 letzter Satz VOG:** „Wird die österreichische Staatsbürgerschaft erst nach der Handlung im
  Sinne der Z 1 erworben, gebührt die Hilfe nur, sofern diese Handlung im Inland oder auf einem
  österreichischen Schiff oder Luftfahrzeug (Abs. 6 Z 1) begangen wurde.“
* **§ 1 Abs 2 VOG:** „Hilfe ist auch dann zu leisten, wenn 1. die mit Strafe bedrohte Handlung im
  Zustand der Zurechnungsunfähigkeit begangen worden ist oder der Täter in entschuldigendem Notstand
  gehandelt hat, 2. die strafgerichtliche Verfolgung des Täters wegen seines Todes, wegen Verjährung
  oder aus einem anderen Grund unzulässig ist oder 3. der Täter nicht bekannt ist oder wegen seiner
  Abwesenheit nicht verfolgt werden kann.“
* **§ 1 Abs 3 VOG:** „Wegen einer Minderung der Erwerbsfähigkeit ist Hilfe nur zu leisten, wenn 1. dieser
  Zustand voraussichtlich mindestens sechs Monate dauern wird oder 2. durch die Handlung nach Abs. 1 eine
  schwere Körperverletzung (§ 84 Abs. 1 StGB, BGBl. Nr. 60/1974) bewirkt wird.“
* **§ 1 Abs 4 VOG:** „Hatte die Handlung im Sinne des Abs. 1 den Tod eines Menschen zur Folge, dann ist
  den Hinterbliebenen, für deren Unterhalt der Getötete nach dem Gesetz zu sorgen hatte, Hilfe zu leisten,
  wenn sie österreichische Staatsbürger sind und ihnen durch den Tod der Unterhalt entgangen ist.“
* **§ 1 Abs 5 VOG** (Auszug): „Kindern ist Hilfe gemäß Abs. 4 bis zur Vollendung des 18. Lebensjahres zu
  leisten. Darüber hinaus ist ihnen auch dann Hilfe zu leisten, wenn sie 1. wegen wissenschaftlicher oder
  sonstiger regelmäßiger Schul- oder Berufsausbildung sich noch nicht selbst erhalten können, bis zur
  ordnungsmäßigen Beendigung der Ausbildung, längstens jedoch bis zur Vollendung des 27. Lebensjahres.
  […] 2. infolge körperlicher oder geistiger Gebrechen dauernd außerstande sind, sich selbst den Unterhalt
  zu verschaffen, sofern das Gebrechen vor Vollendung des 18. Lebensjahres oder während des in Z 1
  bezeichneten Zeitraumes eingetreten ist und solange dieser Zustand dauert.“
* **§ 1 Abs 6 VOG:** „Hilfe ist Unionsbürgern sowie Staatsbürgern von Vertragsparteien des Abkommens
  über den Europäischen Wirtschaftsraum in gleicher Weise wie österreichischen Staatsbürgern zu leisten,
  wenn die Handlung nach Abs. 1 1. im Inland oder auf einem österreichischen Schiff oder Luftfahrzeug,
  unabhängig davon, wo sich dieses befindet, begangen wurde oder 2. im Ausland begangen wurde, die
  betroffenen Personen ihren rechtmäßigen gewöhnlichen Aufenthalt in Österreich haben und die Handlung
  nach dessen Begründung begangen wurde.“
* **§ 1 Abs 7 Satz 1 VOG:** „Hilfe ist ferner den nicht in den Abs. 1 und 6 genannten Personen zu
  leisten, wenn die Handlung nach Abs. 1 nach dem 30. Juni 2005 im Inland oder auf einem
  österreichischen Schiff oder Luftfahrzeug, unabhängig davon, wo sich dieses befindet, begangen wurde
  und sie sich zum Zeitpunkt der Handlung dort rechtmäßig aufgehalten haben.“

Anschluss an das Strafrecht: Die Strafdrohung kommt aus `StGB.Delikte.strafrahmenKv`
(§§ 83, 84, 88 StGB), die schwere Körperverletzung aus `StGB.Delikte.istSchwereKv` (§ 84 Abs 1 StGB).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "VOG §1" --gericht Vwgh` (5. 12. 2026): 46 Treffer, die ersten zehn
gesichtet. Der Wortlaut der Rechtssätze zu § 1 Abs 1 (AVG §§ 37, 52, Sachverständigenbeweis, etwa
Ra 2023/11/0095, ECLI:AT:VWGH:2025:RA2023110095.L01) wurde hier nicht ausgewertet; sie betreffen das
Beweisverfahren, das nicht modelliert ist.
* **VwGH 2012/11/0209 (ECLI:AT:VWGH:2015:2012110209.X04):** „[…] im Falle einer tätlichen Teilnahme des
  Beschwerdeführers am Raufhandel [blieben] nicht nur die Tatbestandsvoraussetzungen des § 1 Abs. 1 Z 2
  VOG 1972 unerfüllt, sondern auch der Ausschlussgrund des § 8 Abs. 1 Z 3 VOG 1972 verwirklicht“ (zur
  Fassung vor BGBl. I Nr. 58/2013; die Ziffer „Z 2“ heißt dort der Unbeteiligte, heute Z 3). Siehe
  `Ausschluss`.
* **VwGH 2011/11/0102 (ECLI:AT:VWGH:2012:2011110102.X01):** „Bei dem Anspruch auf Hilfeleistung nach
  dem VOG 1972 geht es somit um einen verschuldensunabhängigen Schadenersatzanspruch aus der Übernahme
  eines fremden Risikos“. Das erklärt, warum § 1 Abs 2 den Anspruch von Schuld und Verfolgbarkeit des
  Täters löst.

## Befunde

* **Jede vorsätzliche Körperverletzung genügt (`vorsaetzliche_kv_ist_vog_tat`):** Schon § 83 Abs 1 StGB
  (bis zu einem Jahr) ist „mit einer mehr als sechsmonatigen Freiheitsstrafe bedroht“. Die Schwere der
  Verletzung entscheidet nicht über das Ob der Hilfe nach § 1 Abs 1 Z 1, sondern über einzelne
  Leistungen (siehe `Leistungen`).
* **Fahrlässigkeit nie (`fahrlaessige_kv_keine_vog_tat`):** Jede fahrlässige Körperverletzung ist keine
  Handlung im Sinn des § 1 Abs 1 Z 1: bei leichter und grober Fahrlässigkeit ohne schwere Verletzung ist
  die Drohung höchstens sechs Monate, und bei schwerer Verletzung fehlt der Vorsatz (auch dort, wo die
  Strafdrohung mit bis zu drei Jahren hoch genug wäre).
* **Täter und Schuld spielen keine Rolle (`tat_unabhaengig_von_taeter`):** Das Modell fragt nach
  Strafdrohung, Rechtswidrigkeit und Vorsatz, nie nach Schuld, Bekanntheit oder Verfolgbarkeit des Täters
  (§ 1 Abs 2).
* **Staatsangehörigkeit und Tatort (`erwerb_nach_tat_nur_inland`, `unionsbuerger_ausland_braucht_aufenthalt`):**
  Wer die Staatsbürgerschaft erst nach der Tat erwirbt, bekommt nur Hilfe bei einer Inlandstat. Eine
  Unionsbürgerin braucht bei einer Auslandstat den rechtmäßigen gewöhnlichen Aufenthalt in Österreich
  schon vor der Tat; Drittstaatsangehörige haben nach Abs 7 nur bei einer Inlandstat nach dem 30. Juni
  2005 und rechtmäßigem Aufenthalt Anspruch.

**Annahmen:** (1) Die Tat gilt als „im Inland“ (Parameter `Tatort.inland`), wenn sie im Inland oder auf
einem österreichischen Schiff oder Luftfahrzeug begangen wurde. (2) „Wahrscheinlichkeit“ (Beweismaß) ist
nicht modelliert; das Modell rechnet mit dem angenommenen Sachverhalt. (3) Alter in vollendeten Jahren;
„bis zur Vollendung des 27. Lebensjahres“ gilt im Modell als „Alter unter 27“.

## Nicht modelliert

* Beweismaß „mit Wahrscheinlichkeit“ und Sachverständigenbeweis (AVG), Amtshaftung nach § 1 Abs 1 Z 3 als
  bloßer Parameter, Menschenhandel (§ 1 Abs 7 Satz 2), Hilfsmittel (Abs 8: Brille, Zahnersatz) und
  Einbruchsdiebstahl in die eigene Wohnung (Abs 9: nur Leistungen nach § 4 Abs 5 und § 4a).
* Der Schock nach Abs 1 Z 2 „nach Maßgabe der bürgerlich-rechtlichen Kriterien“ (hier als Parameter: Schock
  mit Krankheitswert liegt vor), die Beziehung der Hinterbliebenen im Einzelnen (wer nach dem Gesetz
  Unterhalt beanspruchen konnte: Parameter), Studienförderung und Familienlastenausgleich bei Kindern im
  Studium (Abs 5 Z 1 Satz 2), Dauer von Gebrechen im Einzelnen.
* Die Klausel „und ihnen dadurch Heilungskosten erwachsen sind oder ihre Erwerbsfähigkeit gemindert ist“
  steht nach Z 3, bezieht sich nach dem OGH aber auf alle drei Ziffern (OGH RS0032805, 5Ob527/94: der
  Anspruchswerber muss mit Wahrscheinlichkeit durch die Handlung verletzt sein „und ihm dadurch
  Heilungskosten oder eine Minderung der Erwerbsfähigkeit entstanden sind“). **Lesart:** Das Modell prüft
  die Klausel nur bei `unbeteiligter`; bei Z 1 und Z 2 steckt sie in den Leistungen (Heilfürsorge,
  Verdienstentgang setzen konkrete Kosten oder Minderung voraus), nicht in `Betroffenheit.erfuellt`.
* Körperverletzung mit schweren Dauerfolgen (§ 85 StGB, 1 bis 10 Jahre) ist in `strafrahmenKv` nicht
  abgebildet (nur §§ 83, 84, 88); `Betroffenheit` und `istVogTat` unterschätzen dort die Strafdrohung,
  die Schwelle von mehr als sechs Monaten wäre aber ohnehin überschritten. Für Sachverhalte mit §§ 85 bis
  87 leitet `VOG/Leistungen` (`handlungTat`, `pauschaleCentTat`) Handlung und Pauschale aus
  `StGB.Koerperverletzung.Tat` ab.
* Die Vorstufe: dass die Handlung zum Entscheidungszeitpunkt (nicht zum Tatzeitpunkt) mit der Strafe bedroht
  sein muss, wird nur dadurch abgebildet, dass das Modell die heutige Strafdrohung aus dem StGB nimmt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VOG.Anspruch

open StGB.AllgemeinerTeil StGB.Delikte

/-! ## Die Handlung (§ 1 Abs 1 Z 1, Abs 2) -/

/-- Mehr als sechs Monate Freiheitsstrafe bedroht (§ 1 Abs 1 Z 1 VOG). Maßgeblich ist das Höchstmaß der
    Strafdrohung: mehr als sechs Monate oder lebenslang. Nur Geldstrafe oder Straflosigkeit genügen nie. -/
def mehrAlsSechsMonate : Strafdrohung → Bool
  | .freiheitsstrafeMonate _ maxMonate => decide (6 < maxMonate)
  | .lebenslang => true
  | .straflos => false
  | .nurGeldstrafe => false

/-- Die Handlung, die zur Hilfe führt (§ 1 Abs 1 Z 1 VOG). Schuld, Zurechnungsfähigkeit, Bekanntheit
    und Verfolgbarkeit des Täters sind absichtlich keine Felder (§ 1 Abs 2). -/
structure Handlung where
  /-- Strafdrohung zum Entscheidungszeitpunkt. -/
  strafdrohung : Strafdrohung
  /-- „rechtswidrige“ Handlung (nicht etwa durch Notwehr gerechtfertigt). -/
  rechtswidrig : Bool
  /-- „vorsätzliche“ Handlung. -/
  vorsaetzlich : Bool
  deriving DecidableEq, Repr

/-- § 1 Abs 1 Z 1: rechtswidrig, vorsätzlich und mit mehr als sechs Monaten bedroht. -/
def Handlung.istVogTat (h : Handlung) : Bool :=
  h.rechtswidrig && h.vorsaetzlich && mehrAlsSechsMonate h.strafdrohung

/-- Ob eine Schuldform Vorsatz ist (`StGB.Delikte.KvSchuldform`). -/
def schuldIstVorsatz : KvSchuldform → Bool
  | .verletzungsvorsatz => true
  | .misshandlungsvorsatz => true
  | .leichteFahrlaessigkeit => false
  | .grobeFahrlaessigkeit => false

/-- Die Körperverletzung nach §§ 83, 84, 88 StGB als Handlung im Sinn des § 1 Abs 1 Z 1 VOG; die
    Strafdrohung kommt aus `strafrahmenKv`. -/
def handlungKv (k : Koerperverletzung) : Handlung :=
  { strafdrohung := strafrahmenKv k, rechtswidrig := true, vorsaetzlich := schuldIstVorsatz k.schuld }

/-- Beispiel einer leichten Körperverletzung: Faustschlag mit Misshandlungsvorsatz, vier Tage. -/
def faustschlag : Koerperverletzung :=
  { schuld := .misshandlungsvorsatz, gesundheitsschaedigungTage := 4, anSichSchwer := false,
    geschuetzteBerufsgruppe := false, beamterZeugeSachverstaendiger := false,
    qualifikation84Abs5 := false, opferAngehoeriger := false, taeterGesundheitsberuf := false,
    groessereZahlMenschen := false }

/-- Beispiel einer schweren Körperverletzung mit Verletzungsvorsatz, 40 Tage Heilungsdauer. -/
def schwereKv : Koerperverletzung := { faustschlag with schuld := .verletzungsvorsatz, gesundheitsschaedigungTage := 40 }

/-- Beispiel einer fahrlässigen Körperverletzung (leicht), 20 Tage. -/
def unfallKv : Koerperverletzung := { faustschlag with schuld := .leichteFahrlaessigkeit, gesundheitsschaedigungTage := 20 }

/-- Beispiel einer grob fahrlässigen schweren Körperverletzung vieler Menschen (§ 88 Abs 4: bis drei
    Jahre), nicht vorsätzlich. -/
def grobFahrlaessigVieleKv : Koerperverletzung :=
  { faustschlag with schuld := .grobeFahrlaessigkeit, gesundheitsschaedigungTage := 40, groessereZahlMenschen := true }

/-- Die Beispiele: Faustschlag und schwere Körperverletzung sind VOG-Taten (§ 83 Abs 2: bis ein Jahr;
    § 84 Abs 4: sechs Monate bis fünf Jahre); die leichte fahrlässige (bis drei Monate) und die grob
    fahrlässige (sogar bis drei Jahre, aber ohne Vorsatz) sind es nicht. -/
theorem beispiele_vog_tat :
    (handlungKv faustschlag).istVogTat = true ∧
    (handlungKv schwereKv).istVogTat = true ∧
    (handlungKv unfallKv).istVogTat = false ∧
    (handlungKv grobFahrlaessigVieleKv).istVogTat = false ∧
    strafrahmenKv grobFahrlaessigVieleKv = .freiheitsstrafeMonate 0 36 := by
  decide

private theorem mas_ite (c : Prop) [Decidable c] (a b : Strafdrohung)
    (ha : mehrAlsSechsMonate a = true) (hb : mehrAlsSechsMonate b = true) :
    mehrAlsSechsMonate (if c then a else b) = true := by
  by_cases hc : c <;> simp [hc, ha, hb]

/-- Befund: Jede vorsätzliche Körperverletzung nach §§ 83, 84 StGB ist mit mehr als sechs Monaten
    bedroht, auch die leichte (bis zu einem Jahr). -/
theorem vorsaetzliche_kv_ist_vog_tat (k : Koerperverletzung) (h : schuldIstVorsatz k.schuld = true) :
    (handlungKv k).istVogTat = true := by
  have hs : k.schuld = .verletzungsvorsatz ∨ k.schuld = .misshandlungsvorsatz := by
    cases hk : k.schuld <;> simp [schuldIstVorsatz, hk] at h ⊢
  simp only [handlungKv, Handlung.istVogTat, h, Bool.true_and, Bool.and_true]
  rcases hs with hs | hs <;> simp only [strafrahmenKv, hs] <;> repeat' (first | decide | apply mas_ite)

/-- Befund: Eine fahrlässige Körperverletzung ist nie eine Handlung nach § 1 Abs 1 Z 1 VOG. -/
theorem fahrlaessige_kv_keine_vog_tat (k : Koerperverletzung) (h : schuldIstVorsatz k.schuld = false) :
    (handlungKv k).istVogTat = false := by
  simp [handlungKv, Handlung.istVogTat, h]

/-- Befund (§ 1 Abs 2): Die Frage, ob eine Handlung eine VOG-Tat ist, hängt nur von Strafdrohung,
    Rechtswidrigkeit und Vorsatz ab, nicht von Schuld, Bekanntheit oder Verfolgbarkeit des Täters; im
    Modell trivial, weil diese Merkmale nicht vorkommen. Zwei Handlungen mit gleichen Merkmalen sind
    gleich zu behandeln. -/
theorem tat_unabhaengig_von_taeter (h h' : Handlung) (hs : h.strafdrohung = h'.strafdrohung)
    (hr : h.rechtswidrig = h'.rechtswidrig) (hv : h.vorsaetzlich = h'.vorsaetzlich) :
    h.istVogTat = h'.istVogTat := by
  simp [Handlung.istVogTat, hs, hr, hv]

/-! ## Das Opfer: Betroffenheit (§ 1 Abs 1 Z 1 bis 3, Abs 3) -/

/-- Wie das Opfer betroffen ist (§ 1 Abs 1 Z 1 bis 3). -/
inductive Betroffenheit where
  /-- Z 1: Körperverletzung oder Gesundheitsschädigung durch die Handlung. -/
  | koerperverletzung
  /-- Z 2: Schock mit psychischer Beeinträchtigung von Krankheitswert wegen einer Tat an einer anderen
      Person (Parameter: „nach Maßgabe der bürgerlich-rechtlichen Kriterien“ erfüllt). -/
  | schock (krankheitswert : Bool)
  /-- Z 3: Unbeteiligter, verletzt im Zusammenhang mit der Handlung; `amtshaftung`: es bestehen
      Ansprüche nach dem Amtshaftungsgesetz; `heilungskostenOderMinderung`: ihm sind dadurch
      Heilungskosten erwachsen oder seine Erwerbsfähigkeit ist gemindert. -/
  | unbeteiligter (amtshaftung heilungskostenOderMinderung : Bool)
  deriving DecidableEq, Repr

/-- § 1 Abs 1 Z 1 bis 3: Ist die Betroffenheit gegeben? -/
def Betroffenheit.erfuellt : Betroffenheit → Bool
  | .koerperverletzung => true
  | .schock k => k
  | .unbeteiligter a h => !a && h

/-- § 1 Abs 3: Wegen einer Minderung der Erwerbsfähigkeit ist Hilfe nur zu leisten, wenn der Zustand
    voraussichtlich mindestens sechs Monate dauert oder die Handlung eine schwere Körperverletzung
    (§ 84 Abs 1 StGB) bewirkt. -/
def erwerbsminderungHilfe (voraussichtlichMonate : Nat) (schwereKv : Bool) : Bool :=
  decide (6 ≤ voraussichtlichMonate) || schwereKv

/-- Befund (§ 1 Abs 3): Eine schwere Körperverletzung (im Modell `istSchwereKv` aus dem StGB, mehr als
    24 Tage) rechtfertigt Hilfe wegen Erwerbsminderung auch bei kurzer Dauer; ohne sie braucht es sechs
    Monate. -/
theorem erwerbsminderung_schwere_genuegt (k : Koerperverletzung) (h : istSchwereKv k = true) (m : Nat) :
    erwerbsminderungHilfe m (istSchwereKv k) = true := by
  simp [erwerbsminderungHilfe, h]

/-! ## Staatsangehörigkeit und Tatort (§ 1 Abs 1 letzter Satz, Abs 6, Abs 7) -/

/-- Staatsangehörigkeit des Opfers. -/
inductive Staatsangehoerigkeit where
  /-- Österreichische Staatsbürgerschaft; `erstNachTat`: erst nach der Handlung erworben. -/
  | oesterreich (erstNachTat : Bool)
  /-- Unionsbürger oder Staatsbürger einer Vertragspartei des EWR-Abkommens (§ 1 Abs 6). -/
  | unionOderEwr
  /-- Alle anderen (§ 1 Abs 7). -/
  | drittstaat
  deriving DecidableEq, Repr

/-- Tatort: im Inland oder auf einem österreichischen Schiff oder Luftfahrzeug, oder im Ausland. -/
inductive Tatort where
  | inland
  | ausland
  deriving DecidableEq, Repr

/-- Das Opfer mit den Angaben, die § 1 für den Personenkreis braucht. -/
structure Person where
  staat : Staatsangehoerigkeit
  tatort : Tatort
  /-- § 1 Abs 6 Z 2: rechtmäßiger gewöhnlicher Aufenthalt in Österreich, begründet vor der Handlung. -/
  aufenthaltVorTat : Bool := false
  /-- § 1 Abs 7: Handlung nach dem 30. Juni 2005 und rechtmäßiger Aufenthalt zum Tatzeitpunkt im
      Inland. -/
  rechtmaessigImInlandNach2005 : Bool := false
  deriving DecidableEq, Repr

/-- Gehört die Person zum Kreis des § 1 Abs 1 letzter Satz, Abs 6 und Abs 7? -/
def Person.imKreis (p : Person) : Bool :=
  match p.staat with
  | .oesterreich erstNachTat => !erstNachTat || p.tatort == .inland
  | .unionOderEwr => p.tatort == .inland || p.aufenthaltVorTat
  | .drittstaat => p.tatort == .inland && p.rechtmaessigImInlandNach2005

/-- Ergebnis der Prüfung des § 1 Abs 1 bis 3, 6 und 7 für ein Opfer selbst. -/
def anspruchsberechtigt (p : Person) (b : Betroffenheit) (h : Handlung) : Bool :=
  h.istVogTat && b.erfuellt && p.imKreis

/-- Befund (§ 1 Abs 1 letzter Satz): Wer die österreichische Staatsbürgerschaft erst nach der Tat
    erwirbt, hat bei einer Auslandstat keinen Anspruch. -/
theorem erwerb_nach_tat_nur_inland (p : Person) (b : Betroffenheit) (h : Handlung)
    (hs : p.staat = .oesterreich true) (ht : p.tatort = .ausland) :
    anspruchsberechtigt p b h = false := by
  simp [anspruchsberechtigt, Person.imKreis, hs, ht]

/-- Befund (§ 1 Abs 6 Z 2): Eine Unionsbürgerin, die im Ausland Opfer wurde, hat nur Anspruch, wenn sie
    schon vor der Tat rechtmäßig in Österreich gewöhnlich aufhältig war. -/
theorem unionsbuerger_ausland_braucht_aufenthalt (p : Person) (hs : p.staat = .unionOderEwr)
    (ht : p.tatort = .ausland) : p.imKreis = p.aufenthaltVorTat := by
  simp [Person.imKreis, hs, ht]

/-- Befund (§ 1 Abs 7): Drittstaatsangehörige haben bei Auslandstaten nie Anspruch. -/
theorem drittstaat_ausland_nie (p : Person) (hs : p.staat = .drittstaat) (ht : p.tatort = .ausland) :
    p.imKreis = false := by
  simp [Person.imKreis, hs, ht]

/-- Nicht-Leerheit der Befunde und Ausgänge: Österreicherin im Inland, Unionsbürgerin im Ausland mit
    und ohne Aufenthalt, Drittstaatsangehörige im Inland mit und ohne rechtmäßigen Aufenthalt,
    Unbeteiligter mit Amtshaftungsanspruch, Schock mit und ohne Krankheitswert. -/
theorem beispiele_anspruch :
    anspruchsberechtigt ⟨.oesterreich false, .inland, false, false⟩ .koerperverletzung
      (handlungKv schwereKv) = true ∧
    anspruchsberechtigt ⟨.oesterreich true, .ausland, false, false⟩ .koerperverletzung
      (handlungKv schwereKv) = false ∧
    anspruchsberechtigt ⟨.oesterreich true, .inland, false, false⟩ .koerperverletzung
      (handlungKv schwereKv) = true ∧
    anspruchsberechtigt ⟨.unionOderEwr, .ausland, true, false⟩ .koerperverletzung
      (handlungKv schwereKv) = true ∧
    anspruchsberechtigt ⟨.unionOderEwr, .ausland, false, false⟩ .koerperverletzung
      (handlungKv schwereKv) = false ∧
    anspruchsberechtigt ⟨.drittstaat, .inland, false, true⟩ .koerperverletzung
      (handlungKv schwereKv) = true ∧
    anspruchsberechtigt ⟨.drittstaat, .inland, false, false⟩ .koerperverletzung
      (handlungKv schwereKv) = false ∧
    anspruchsberechtigt ⟨.oesterreich false, .inland, false, false⟩ (.unbeteiligter true true)
      (handlungKv schwereKv) = false ∧
    anspruchsberechtigt ⟨.oesterreich false, .inland, false, false⟩ (.unbeteiligter false true)
      (handlungKv schwereKv) = true ∧
    anspruchsberechtigt ⟨.oesterreich false, .inland, false, false⟩ (.schock true)
      (handlungKv schwereKv) = true ∧
    anspruchsberechtigt ⟨.oesterreich false, .inland, false, false⟩ (.schock false)
      (handlungKv schwereKv) = false ∧
    anspruchsberechtigt ⟨.oesterreich false, .inland, false, false⟩ .koerperverletzung
      (handlungKv unfallKv) = false := by
  decide

/-! ## Hinterbliebene (§ 1 Abs 4 und 5) -/

/-- Ein Kind des Getöteten (§ 1 Abs 5). -/
structure Kind where
  /-- Alter in vollendeten Jahren. -/
  alter : Nat
  /-- § 1 Abs 5 Z 1: regelmäßige Schul- oder Berufsausbildung, noch nicht selbsterhaltungsfähig. -/
  inAusbildung : Bool := false
  /-- § 1 Abs 5 Z 2: wegen Gebrechens dauernd außerstande, sich selbst zu erhalten; das Gebrechen ist vor
      Vollendung des 18. Lebensjahres oder während des Ausbildungszeitraums nach Z 1 eingetreten (das
      Modell nimmt das als gegeben, wenn das Feld `true` ist). -/
  dauerndAusserstande : Bool := false
  deriving DecidableEq, Repr

/-- § 1 Abs 5: Hilfe für ein Kind bis zur Vollendung des 18. Lebensjahres; darüber hinaus bei Ausbildung
    längstens bis zur Vollendung des 27. Lebensjahres, und bei dauernder Unfähigkeit zur
    Selbsterhaltung, solange sie dauert. -/
def Kind.hilfeNachAbs5 (k : Kind) : Bool :=
  decide (k.alter < 18) || (k.inAusbildung && decide (k.alter < 27)) || k.dauerndAusserstande

/-- Hinterbliebene nach § 1 Abs 4: Die Handlung hatte den Tod zur Folge, die Hinterbliebenen sind
    österreichische Staatsbürger, der Getötete hatte nach dem Gesetz für ihren Unterhalt zu sorgen, und
    ihnen ist der Unterhalt entgangen. -/
def hinterbliebeneHilfe (h : Handlung) (todDurchHandlung oesterreichischerStaatsbuerger
    unterhaltspflichtGegeben unterhaltEntgangen : Bool) : Bool :=
  h.istVogTat && todDurchHandlung && oesterreichischerStaatsbuerger && unterhaltspflichtGegeben &&
    unterhaltEntgangen

/-- Befund (§ 1 Abs 5): Ein Kind in Ausbildung bekommt Hilfe längstens bis zur Vollendung des 27.
    Lebensjahres (mit 26 Jahren ja, mit vollendeten 27 nein); ein Kind ohne Ausbildung nur bis zur
    Vollendung des 18. Lebensjahres. -/
theorem kinder_altersgrenzen :
    ({ alter := 17 } : Kind).hilfeNachAbs5 = true ∧ ({ alter := 18 } : Kind).hilfeNachAbs5 = false ∧
    ({ alter := 26, inAusbildung := true } : Kind).hilfeNachAbs5 = true ∧
    ({ alter := 27, inAusbildung := true } : Kind).hilfeNachAbs5 = false ∧
    ({ alter := 40, dauerndAusserstande := true } : Kind).hilfeNachAbs5 = true := by
  decide

/-- Befund (§ 1 Abs 4): Ohne entgangenen Unterhalt keine Hilfe für Hinterbliebene; mit allen Voraussetzungen
    schon. -/
theorem hinterbliebene_beispiele :
    hinterbliebeneHilfe (handlungKv schwereKv) true true true true = true ∧
    hinterbliebeneHilfe (handlungKv schwereKv) true true true false = false ∧
    hinterbliebeneHilfe (handlungKv schwereKv) true false true true = false := by
  decide

/-- Befund (§ 1 Abs 5): Wer bis zur Vollendung des 18. Lebensjahres Hilfe bekommt, bekommt sie auch
    bei Ausbildung nie weniger (die Altersgrenze der Ausbildung ist höher). -/
theorem ausbildung_nie_schlechter (k : Kind) :
    k.hilfeNachAbs5 = true → { k with inAusbildung := true }.hilfeNachAbs5 = true := by
  obtain ⟨a, b, c⟩ := k
  cases b <;> cases c <;> simp [Kind.hilfeNachAbs5] <;> omega

end AustrianLawLean.VOG.Anspruch
