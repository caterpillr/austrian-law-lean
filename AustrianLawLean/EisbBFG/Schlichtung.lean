import AustrianLawLean.EisbBFG.Geltung

/-!
# Beförderungsausschluss, Beschwerdefristen und Schlichtung durch apf (§§ 19, 20 EisbBFG; §§ 22a, 78a EisbG; §§ 5, 6 PFAG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. EisbBFG § 19 (`NOR40263513`), § 20
(`NOR40263514`); EisbG § 22a (`NOR40263518`), § 78a (`NOR40263520`); Passagier- und
Fahrgastrechteagenturgesetz (PFAG, Bundesgesetz über die Agentur für Passagier- und Fahrgastrechte,
BGBl. I Nr. 61/2015) § 5 (`NOR40263460`), § 6 (`NOR40263461`).

Zitate:
* **§ 19 Abs 1 bis 3 EisbBFG:** „(1) Das Eisenbahnunternehmen kann Fahrgäste, welche 1. die
  vorgeschriebene Ordnung oder Sicherheit […] nicht beachten, 2. eine Gefahr für die Sicherheit […]
  darstellen, 3. bei tätlichen Angriffen […] oder 4. sonst auf Grund ihres Zustandes oder ihres
  Verhaltens die Mitreisenden in unzumutbarer Weise belästigen, von der Beförderung ohne Vorliegen
  eines rechtskräftigen Straferkenntnisses für maximal sechs Monate ausschließen; Fahrgäste mit
  Behinderung dürfen jedoch nicht aufgrund ihres auf die Behinderung zurückzuführenden Verhaltens
  ausgeschlossen werden. Soweit der Ausschluss rechtmäßig erfolgt ist, haben die Fahrgäste diesfalls
  keinen Anspruch auf Erstattung des Fahrpreises und der sonstigen Kosten oder auf Entschädigung.
  (2) Fahrgäste, gegen die ein rechtskräftiges Straferkenntnis wegen schwerwiegender bzw.
  wiederholter Verstöße […] vorliegt, können vom Eisenbahnunternehmen befristet oder gegebenenfalls
  auch dauerhaft von der Beförderung ausgeschlossen werden. (3) Das Eisenbahnunternehmen hat dem
  Fahrgast schriftlich über einen Beförderungsausschluss nach den Abs. 1 und 2 zu unterrichten.
  Unbeschadet der Zuständigkeit der ordentlichen Gerichte können betroffene Fahrgäste sich zur
  Überprüfung der Recht- und Verhältnismäßigkeit eines ausgesprochenen befristeten oder dauerhaften
  Beförderungsausschlusses an die Agentur für Passagier- und Fahrgastrechte wenden.“
* **§ 20 Abs 8 EisbBFG:** „Der Fahrgast hat die Beschwerde innerhalb von drei Monaten nach dem Vorfall
  einzubringen. Die Beantwortung der Beschwerde hat innerhalb von einem Monat, in entsprechend
  begründeten Fällen innerhalb höchstens drei Monate nach Einreichung der Beschwerde zu erfolgen.“
* **§ 22a EisbG:** „Die Tarife für die Erbringung von Eisenbahnverkehrsdiensten im Personenverkehr auf
  Hauptbahnen und vernetzten Nebenbahnen haben die Beförderungsbedingungen einschließlich der
  Entschädigungsbedingungen insbesondere gemäß dem Eisenbahn-Beförderungs- und
  Fahrgastrechtegesetz (EisbBFG), BGBl. I Nr. 40/2013, und der Verordnung (EU) 2021/782 […] zu
  enthalten.“
* **§ 78a Abs 2, 4 und 6 EisbG:** „(2) Unbeschadet der Zuständigkeit der ordentlichen Gerichte können
  Interessenvertretungen und Fahrgäste insbesondere auch Beschwerden wegen behaupteter Verstöße gegen
  anzuwendende Bestimmungen der Verordnung (EU) 2021/782, des Eisenbahn-Beförderungs- und
  Fahrgastrechtegesetzes oder der Beilage 1 der Verordnung über die Einführung des Klimatickets
  […] sowie wegen behaupteter rechtswidriger Regelungen in den Beförderungsbedingungen
  einschließlich der Entschädigungsbedingungen (§ 22a) bei der Agentur für Passagier- und
  Fahrgastrechte einbringen. […] (4) Eine Beschwerde gemäß Abs. 2 kann bei der Agentur für
  Passagier- und Fahrgastrechte eingebracht werden, nachdem die Interessenvertretung oder der
  Fahrgast das Eisenbahnunternehmen, den Fahrkartenverkäufer oder den Bahnhofsbetreiber gemäß Art. 28
  Abs. 2 der Verordnung (EU) 2021/782 befasst hat und es zu keiner Einigung gekommen ist oder binnen
  einem Monat, in begründeten Fällen binnen höchstens drei Monaten ab Eingang der Beschwerde keine
  endgültige Beantwortung durch das Eisenbahnunternehmen, den Fahrkartenverkäufer oder den
  Bahnhofsbetreiber erfolgte. […] (6) Die Agentur für Passagier- und Fahrgastrechte hat die
  Schienen-Control Kommission über gemäß Abs. 2 behandelte Beschwerden zu informieren, wenn es zu
  keiner einvernehmlichen Lösung kommt. Die Schienen-Control Kommission kann bei einer Beschwerde
  eines Fahrgasts über die Fahrpreisentschädigung, Erstattung sowie Hilfeleistung bei Verspätungen oder
  Zugausfällen, über den erhöhtem Fahrpreis oder sonstige Nebengebühren sowie über den Ausschluss von
  der Beförderung aussprechen, dass die Empfehlung der Agentur für Passagier- und Fahrgastrechte […]
  für verbindlich erklärt wird.“

* **§ 5 Abs 1 PFAG:** „Vor der Einbringung einer Beschwerde an die Agentur für Passagier- und
  Fahrgastrechte ist mit dem Anliegen der betroffene Unternehmer zu befassen. Anliegen, die dabei nicht
  befriedigend gelöst worden sind, können mit Beschwerde bei der Agentur für Passagier- und Fahrgastrechte
  eingebracht werden.“
* **§ 6 PFAG:** „(1) Die Agentur für Passagier- und Fahrgastrechte hat eine Beschwerde mit dem Ziel der
  Schlichtung zwischen den Beteiligten binnen neunzig Tagen zu behandeln. […] (2) Die Agentur für
  Passagier- und Fahrgastrechte kann die Behandlung einer Beschwerde jedoch ablehnen, wenn bei der Einbringung
  der Beschwerde der Zeitpunkt der Befassung des betroffenen Unternehmers mit dem Anliegen mehr als ein Jahr
  zurückliegt, […] (4) […] Sie kann dabei, wenn dies zur Lösung beitragen könnte, auch eine Empfehlung
  schriftlich abgeben, die unverbindlich und nicht anfechtbar ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 10. Dezember 2026 (`ris.py judikatur`):

* **VwGH zu § 22a EisbG** (Norm `EisenbahnG 1957 §22a`, drei Rechtssätze): VwGH 2013/03/0105, 23. 10. 2013,
  Rechtssatz X01: Der Ausschluss einer Fahrpreisentschädigung in Fällen höherer Gewalt in den
  Entschädigungsbedingungen sei „nicht mit Art 17 der Verordnung (EG) 1371/2007 … vereinbar“; das
  Eisenbahnunternehmen sei daher nicht berechtigt, derartige Ausschlussklauseln in seine
  Entschädigungsbedingungen aufzunehmen (Hinweis auf EuGH 26. 9. 2013, C-509/11, ÖBB-Personenverkehr).
  Rechtssatz X03: Die Entschädigungsbedingungen seien „Bedingungen des Eisenbahnunternehmens“, die das
  Unternehmen nach § 22a EisenbahnG 1957 in die Tarife aufnehmen müsse; der Schienen-Control-Kommission
  obliege es, sie nach dem Maßstab des Art 17 der VO 1371/2007 zu prüfen und gegebenenfalls ganz oder teilweise
  für unwirksam zu erklären. Beide Rechtssätze betreffen die Fassung 2010 und die VO (EG) 1371/2007, die
  durch die VO (EU) 2021/782 ersetzt ist; ob und wie weit sie für die geltende Fassung des § 22a EisbG und die
  neue VO gelten, ist eine Übertragung (Analogie). Die neue VO wurde am 10. Dezember 2026 im Wortlaut aus CELLAR
  gelesen (CELEX 32021R0782): Art 19 Abs 10 UAbs 1 nennt jetzt ausdrücklich Umstände, bei denen Eisenbahnunternehmen
  „nicht zur Zahlung einer Entschädigung verpflichtet“ sind, darunter „außerhalb des Eisenbahnbetriebs liegende,
  außergewöhnliche Umstände wie extreme Witterungsbedingungen, große Naturkatastrophen oder schwere Krisen im Bereich
  der öffentlichen Gesundheit“ (bei Verschulden des Fahrgasts oder Verhalten eines Dritten ebenso), und UAbs 2 nimmt
  „Streiks des Personals des Eisenbahnunternehmens“ von der Drittverhaltens-Ausnahme aus. Ob Rechtssatz X01 neben
  diesem Wortlaut trägt, ist nicht geprüft; die VO (EG) 1371/2007 wurde hier nicht gelesen. Das Modell bildet
  § 22a nicht ab (nur Zitat).
* **VwGH und Justiz zu `EisbBFG`:** kein Treffer; **zu § 78a EisbG:** beim VwGH und bei der Justiz kein
  Treffer. Beim BVwG (kein Höchstgericht, bindet nicht) zu § 78a EisbG zwei Entscheidungstexte, darunter die
  Vorlage W282 2315826-1 (16. 10. 2025) an den EuGH zum Begriff der „Verspätung“ (Art 3 Z 17 VO (EU) 2021/782)
  im Verfahren gegen einen Bescheid der Schienen-Control Kommission; sie trägt keinen Satz dieses Moduls.

## Befunde

* **Ohne rechtskräftiges Straferkenntnis höchstens sechs Monate Ausschluss (`ausschluss_dauer_grenze`,
  `behinderung_sperrt_ausschluss`):** Ein präventiver Beförderungsausschluss nach § 19 Abs 1 darf
  maximal sechs Monate dauern; erst ein rechtskräftiges Straferkenntnis wegen schwerwiegender bzw.
  wiederholter Verstöße trägt längere oder dauerhafte Ausschlüsse (§ 19 Abs 2), ohne dass zusätzlich ein
  Tatbestand nach Abs 1 Z 1 bis 4 vorliegen müsste. Ein auf Behinderung zurückzuführendes Verhalten berechtigt
  nicht zum Ausschluss nach Abs 1 (§ 19 Abs 1 Satz 1 Halbsatz 2); für Abs 2 sagt der Wortlaut dazu nichts.
* **Schlichtung durch apf braucht Vorbefassung des Unternehmens (`apf_braucht_vorbefassung`):** Eine
  Beschwerde an die apf (§ 78a Abs 4 EisbG) ist erst zulässig, nachdem das Unternehmen befasst wurde
  und entweder keine Einigung erzielt wurde oder die 1-Monats- bzw. begründete 3-Monats-Antwortfrist
  abgelaufen ist (`apf_antwortfrist_grenze`).
* **Verbindlicherklärung durch Schienen-Control Kommission (`sck_verbindlichkeit_nach_bereich`):**
  Nicht jede Beschwerde führt zur Verbindlichkeit: § 78a Abs 6 EisbG nennt ausdrücklich
  Fahrpreisentschädigung, Erstattung, Hilfeleistung bei Verspätung/Ausfall, erhöhten
  Fahrpreis/Nebengebühren und Beförderungsausschluss (und nur nach Informierung durch die apf ohne
  einvernehmliche Lösung). Die Empfehlung der apf ist für sich unverbindlich und nicht anfechtbar (§ 6 Abs 4
  PFAG); verbindlich wird sie erst durch die Erklärung der Kommission.
* **Vorbefassung auch nach dem PFAG:** Schon § 5 Abs 1 PFAG verlangt, vor jeder Beschwerde an die apf das
  Unternehmen mit dem Anliegen zu befassen; § 78a Abs 4 EisbG nennt dazu die Voraussetzungen für Beschwerden
  nach Abs 2 (keine Einigung oder keine endgültige Antwort binnen einem bzw. drei Monaten).

**Annahmen:** (1) Die Monatsfristen werden als Zahl voller Monate seit dem Eingang der Beschwerde
(`wartezeitMonate`) angegeben; `AVG.Fristen` wird nicht verwendet, ob § 33 Abs 2 AVG auf diese Fristen
anwendbar ist, ist nicht modelliert. (2) Unzumutbare Belästigung, schwerwiegender Verstoß und begründeter Fall
der Fristverlängerung auf drei Monate sind Parameter. (3) **Lesart:** § 20 Abs 8 Satz 1 sagt, der Fahrgast
„hat die Beschwerde innerhalb von drei Monaten nach dem Vorfall einzubringen“, nennt aber keine Rechtsfolge
und nicht ausdrücklich den Empfänger; das Modell versteht ihn als Beschwerde beim Unternehmen und behandelt
die Versäumung als Grund, die apf-Beschwerde nicht zuzulassen (`beschwerdefristVersaeumt`). Art 28 Abs 2 VO
(CELLAR, 10. Dezember 2026) stützt das: Fahrgäste können die Beschwerde „bei jedem Eisenbahnunternehmen oder
Bahnhofsbetreiber“ einreichen, und sie „muss innerhalb von drei Monaten nach dem Vorfall, auf den sich die
Beschwerde bezieht, eingereicht werden“; eine Rechtsfolge der Versäumung nennt auch die VO nicht. § 6 Abs 2 PFAG
nennt als Ablehnungsgrund nur, dass die Befassung des Unternehmens mehr als ein Jahr zurückliegt (nicht
modelliert). (4) **Lesart:** § 78a Abs 4 EisbG: Keine Einigung und Fristablauf ohne endgültige Antwort sind
Alternativen („oder“); das Modell lässt die apf-Beschwerde zu, sobald eine von beiden vorliegt. (5)
**Beförderungsausschluss:** Abs 1 und Abs 2 des § 19 sind getrennte Tatbestände. Die Klausel zugunsten von
Fahrgästen mit Behinderung steht nur in Abs 1; ob sie auch für Ausschlüsse nach Abs 2 gilt, sagt der
Wortlaut nicht, das Modell wendet sie nur auf Abs 1 an (Lesart; das Gleichbehandlungsrecht ist nicht
modelliert). (6) **Definitionssätze:** `behinderung_sperrt_ausschluss`, `apf_braucht_vorbefassung` und
`sck_verbindlichkeit_nach_bereich` entfalten nur die Definitionen; die Grenzsätze `ausschluss_dauer_grenze`
und `apf_antwortfrist_grenze` prüfen die Schwellen an beiden Seiten.

## Nicht modelliert

* Das Verfahren nach dem PFAG selbst (Behandlungsfrist von 90 Tagen, Ablehnung der Behandlung bei Befassung
  vor mehr als einem Jahr, Hemmung der Verjährung, § 6 PFAG) und die Stellung der apf als Stelle für
  alternative Streitbeilegung nach der Richtlinie 2013/11/EU (§ 1 PFAG; das AStG ist nicht geprüft), sowie die
  gerichtliche Anfechtung von Schienen-Control-Bescheiden.
* § 22a EisbG (Tarife mit Beförderungs- und Entschädigungsbedingungen) ist nur zitiert, nicht modelliert; die
  schriftliche Unterrichtung über den Beförderungsausschluss und der Hinweis auf die apf (§ 19 Abs 3), die
  Pflichten der Unternehmen im Schlichtungsverfahren (§ 78a Abs 3 EisbG) und § 19 Abs 4 (sinngemäß für
  Bahnhofsbetreiber).
* Fahrgastbeirat (§ 22 EisbBFG) und reine Güterbeförderung (§§ 23 ff EisbBFG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EisbBFG.Schlichtung

/-- Prüfung eines Beförderungsausschlusses nach § 19 Abs 1 und 2 EisbBFG. -/
structure AusschlussLage where
  /-- Liegt ein Tatbestand nach § 19 Abs 1 Z 1 bis 4 vor? -/
  grundZ1BisZ4 : Bool
  /-- Handelt es sich bloß um ein auf eine Behinderung zurückzuführendes Verhalten (Abs 1 Halbsatz 2)? -/
  aufBehinderungZurueckzufuehren : Bool := false
  /-- Liegt ein rechtskräftiges Straferkenntnis wegen schwerwiegender oder wiederholter Verstöße gegen die
      Ordnung oder Sicherheit vor (§ 19 Abs 2)? -/
  rechtskraeftigesStraferkenntnis : Bool := false
  /-- Vorgesehene Ausschlussdauer in Monaten (`none` = dauerhaft). -/
  dauerMonate : Option Nat
  deriving DecidableEq, Repr

/-- § 19 Abs 1 und 2 EisbBFG: Ist der Ausschluss zulässig? Abs 2 verlangt nur das rechtskräftige
    Straferkenntnis (dann befristet oder dauerhaft), nicht zusätzlich einen Tatbestand nach Abs 1 Z 1 bis 4.
    Abs 1 gilt ohne Straferkenntnis: Tatbestand Z 1 bis 4, höchstens sechs Monate, nicht wegen eines auf die
    Behinderung zurückzuführenden Verhaltens. Nicht berechnet: die schriftliche Unterrichtung (Abs 3) und der
    Wegfall von Erstattung und Entschädigung bei rechtmäßigem Ausschluss (Abs 1 Satz 2). -/
def ausschlussZulaessig (a : AusschlussLage) : Bool :=
  a.rechtskraeftigesStraferkenntnis ||
  (a.grundZ1BisZ4 && !a.aufBehinderungZurueckzufuehren &&
    (match a.dauerMonate with
     | none => false
     | some m => decide (m ≤ 6)))

/-- Befund (§ 19 Abs 1 Halbsatz 2; Definitionssatz, ausgewiesen): Ohne rechtskräftiges Straferkenntnis darf ein
    auf die Behinderung zurückzuführendes Verhalten nicht zum Ausschluss führen. Für Ausschlüsse nach Abs 2
    sagt der Wortlaut dazu nichts (Annahme 5). -/
theorem behinderung_sperrt_ausschluss (a : AusschlussLage)
    (h : a.aufBehinderungZurueckzufuehren = true) (h2 : a.rechtskraeftigesStraferkenntnis = false) :
    ausschlussZulaessig a = false := by
  simp [ausschlussZulaessig, h, h2]

/-- Befund (§ 19 Abs 1 vs. Abs 2): Beidseitige Grenze bei 6 Monaten ohne Straferkenntnis: 6 Monate
    zulässig, 7 Monate (oder dauerhaft) ohne Straferkenntnis unzulässig; mit Straferkenntnis dauerhaft
    zulässig, auch ohne Tatbestand nach Abs 1 Z 1 bis 4. -/
theorem ausschluss_dauer_grenze :
    ausschlussZulaessig { grundZ1BisZ4 := true, dauerMonate := some 6 } = true ∧
    ausschlussZulaessig { grundZ1BisZ4 := true, dauerMonate := some 7 } = false ∧
    ausschlussZulaessig { grundZ1BisZ4 := true, dauerMonate := none } = false ∧
    ausschlussZulaessig { grundZ1BisZ4 := true, rechtskraeftigesStraferkenntnis := true,
                          dauerMonate := none } = true ∧
    ausschlussZulaessig { grundZ1BisZ4 := false, rechtskraeftigesStraferkenntnis := true,
                          dauerMonate := none } = true ∧
    ausschlussZulaessig { grundZ1BisZ4 := false, dauerMonate := some 1 } = false := by
  decide

/-- Beschwerde des Fahrgasts nach § 20 Abs 8 EisbBFG und § 78a Abs 4 EisbG. -/
structure BeschwerdeLage where
  /-- Wurde die Beschwerde binnen drei Monaten nach dem Vorfall beim Unternehmen eingebracht
      (§ 20 Abs 8 Satz 1; Lesart, Annahme 3)? -/
  binnenDreiMonatenEingebracht : Bool := true
  /-- Wurde das Unternehmen gemäß Art 28 Abs 2 VO 2021/782 bereits vorbefasst (§ 78a Abs 4 EisbG)? -/
  unternehmenVorbefasst : Bool
  /-- Kam es nach der Vorbefassung zu keiner Einigung (§ 78a Abs 4)? `false` heißt hier: Es kam zu einer
      Einigung oder die Sache ist noch offen. -/
  keineEinigung : Bool := false
  /-- Volle Monate seit Eingang der Beschwerde beim Unternehmen. -/
  wartezeitMonate : Nat := 0
  /-- Liegt ein begründeter Fall vor, in dem die Beantwortung bis zu drei Monate statt einen Monat dauern darf
      (§ 20 Abs 8 Satz 2, § 78a Abs 4)? -/
  begruendeterFallDreiMonate : Bool := false
  /-- Liegt bereits eine endgültige Beantwortung durch das Unternehmen vor? -/
  endgueltigeAntwortVorhanden : Bool := false
  deriving DecidableEq, Repr

/-- Ausgang der Zulässigkeitsprüfung für eine apf-Schlichtung nach § 78a Abs 4 EisbG und § 20 Abs 8
    EisbBFG. -/
inductive ApfZulassung where
  /-- Zulässig nach § 78a Abs 4 EisbG (Vorbefassung erfolgt und keine Einigung bzw. Fristablauf). -/
  | zulaessig
  /-- Erst muss das Unternehmen befasst werden. -/
  | erstUnternehmenBefassen
  /-- Antwortfrist (1 bzw. begründet 3 Monate) läuft noch ohne endgültige Ablehnung. -/
  | antwortfristLaeuftNoch
  /-- Das Unternehmen hat endgültig geantwortet und es kam zu einer Einigung; nach § 78a Abs 4 liegt keine
      der beiden Voraussetzungen vor. -/
  | einigungErzielt
  /-- Beschwerdefrist von 3 Monaten beim Unternehmen versäumt (§ 20 Abs 8 Satz 1; Lesart, Annahme 3). -/
  | beschwerdefristVersaeumt
  deriving DecidableEq, Repr

/-- § 78a Abs 4 EisbG iVm § 20 Abs 8 EisbBFG: Darf die Agentur für Passagier- und Fahrgastrechte angerufen
    werden? Nach der Vorbefassung des Unternehmens genügt eine von zwei Voraussetzungen: keine Einigung oder
    Ablauf der Frist (ein Monat, im begründeten Fall drei Monate ab Eingang) ohne endgültige Antwort
    (Annahme 4). -/
def apfZulassung (b : BeschwerdeLage) : ApfZulassung :=
  let frist := if b.begruendeterFallDreiMonate then 3 else 1
  if !b.unternehmenVorbefasst then .erstUnternehmenBefassen
  else if !b.binnenDreiMonatenEingebracht then .beschwerdefristVersaeumt
  else if b.keineEinigung then .zulaessig
  else if !b.endgueltigeAntwortVorhanden then
    (if frist ≤ b.wartezeitMonate then .zulaessig else .antwortfristLaeuftNoch)
  else .einigungErzielt

/-- Befund (§ 78a Abs 4 EisbG, § 5 Abs 1 PFAG; Definitionssatz, ausgewiesen): Ohne Vorbefassung des
    Unternehmens ist der direkte Weg zur apf versperrt. -/
theorem apf_braucht_vorbefassung (b : BeschwerdeLage) (h : b.unternehmenVorbefasst = false) :
    apfZulassung b = .erstUnternehmenBefassen := by
  simp [apfZulassung, h]

/-- § 78a Abs 4 EisbG: Beidseitige Grenzabsicherung der Wartefrist vor apf (0 vs. 1 Monat im
    Regelfall, 2 vs. 3 Monate im begründeten Fall ohne endgültige Antwort) und die zweite Alternative:
    Keine Einigung genügt auch ohne Ablauf der Frist. -/
theorem apf_antwortfrist_grenze :
    apfZulassung { unternehmenVorbefasst := true, wartezeitMonate := 0 }
      = .antwortfristLaeuftNoch ∧
    apfZulassung { unternehmenVorbefasst := true, wartezeitMonate := 1 }
      = .zulaessig ∧
    apfZulassung { unternehmenVorbefasst := true,
                   begruendeterFallDreiMonate := true, wartezeitMonate := 2 }
      = .antwortfristLaeuftNoch ∧
    apfZulassung { unternehmenVorbefasst := true,
                   begruendeterFallDreiMonate := true, wartezeitMonate := 3 }
      = .zulaessig ∧
    apfZulassung { unternehmenVorbefasst := true, keineEinigung := true, wartezeitMonate := 0 }
      = .zulaessig := by
  decide

/-- Beschwerdegegenstände mit ausdrücklicher Verbindlichkeitserklärungsbefugnis der Schienen-Control
    Kommission nach § 78a Abs 6 Satz 2 EisbG. -/
inductive Beschwerdegegenstand where
  | fahrpreisEntschaedigung
  | erstattung
  | hilfeleistungVerspaetungAusfall
  | erhoehterFahrpreisNebengebuehren
  | befoerderungsausschluss
  | sonstigerTarifverstoss
  deriving DecidableEq, Repr

/-- § 78a Abs 6 EisbG: Darf die Schienen-Control Kommission eine Empfehlung der apf nach erfolglosem
    Schlichtungsversuch für verbindlich erklären? Die Aufzählung in Satz 2 ist abschließend gelesen:
    `false` bei `sonstigerTarifverstoss` heißt nur, dass Satz 2 der Kommission dort keine Befugnis gibt, nicht,
    dass die Beschwerde unzulässig wäre. Dass die apf die Kommission nur ohne einvernehmliche Lösung
    informiert, steht in Satz 1; als Bedingung der Befugnis liest das Modell es mit (Lesart). Satz 2 spricht
    von einer Beschwerde „eines Fahrgasts“; Beschwerden von Interessenvertretungen sind nicht modelliert. -/
def sckVerbindlichMoeglich (keineEinvernehmlicheLoesung : Bool) : Beschwerdegegenstand → Bool
  | .sonstigerTarifverstoss => false
  | _ => keineEinvernehmlicheLoesung

/-- Befund (§ 78a Abs 6; Definitionssatz, ausgewiesen): Nicht einvernehmliche apf-Fälle über Entschädigung,
    Erstattung oder Ausschluss erlauben Verbindlichkeitserklärung durch die Schienen-Control Kommission; bei
    einvernehmlicher Lösung oder sonstigem Verstoß außerhalb der Aufzählung greift Abs 6 Satz 2
    nicht. -/
theorem sck_verbindlichkeit_nach_bereich :
    sckVerbindlichMoeglich true .fahrpreisEntschaedigung = true ∧
    sckVerbindlichMoeglich true .erstattung = true ∧
    sckVerbindlichMoeglich true .befoerderungsausschluss = true ∧
    sckVerbindlichMoeglich false .fahrpreisEntschaedigung = false ∧
    sckVerbindlichMoeglich true .sonstigerTarifverstoss = false := by
  decide

/-- Nicht-Leerheit: Alle fünf Zweige von `apfZulassung` werden erreicht. -/
example :
    apfZulassung { unternehmenVorbefasst := false } = .erstUnternehmenBefassen ∧
    apfZulassung { unternehmenVorbefasst := true, binnenDreiMonatenEingebracht := false }
      = .beschwerdefristVersaeumt ∧
    apfZulassung { unternehmenVorbefasst := true, wartezeitMonate := 0 }
      = .antwortfristLaeuftNoch ∧
    apfZulassung { unternehmenVorbefasst := true, endgueltigeAntwortVorhanden := true,
                   keineEinigung := false } = .einigungErzielt ∧
    apfZulassung { unternehmenVorbefasst := true, endgueltigeAntwortVorhanden := true,
                   keineEinigung := true } = .zulaessig := by
  decide

end AustrianLawLean.EisbBFG.Schlichtung
