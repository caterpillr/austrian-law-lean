import AustrianLawLean.EisbBFG.Geltung

/-!
# Beförderungsausschluss, Beschwerdefristen und Schlichtung durch apf (§§ 19, 20 EisbBFG; §§ 22a, 78a EisbG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. EisbBFG § 19 (`NOR40263513`), § 20
(`NOR40263514`); EisbG § 22a (`NOR40263518`), § 78a (`NOR40263520`).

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

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EisbBFG"` und `--suchworte "Fahrgastrechte"` beim VwGH und Justiz
(0 Treffer). Das Modell bildet den Wortlaut ab.

## Befunde

* **Ohne rechtskräftiges Straferkenntnis höchstens sechs Monate Ausschluss (`ausschluss_dauer_grenze`,
  `behinderung_sperrt_ausschluss`):** Ein präventiver Beförderungsausschluss nach § 19 Abs 1 darf
  maximal sechs Monate dauern; erst ein rechtskräftiges Straferkenntnis wegen schwerwiegender bzw.
  wiederholter Verstöße trägt längere oder dauerhafte Ausschlüsse (§ 19 Abs 2). Ein auf Behinderung
  zurückzuführendes Verhalten berechtigt nie zum Ausschluss (§ 19 Abs 1 Satz 1 Halbsatz 2).
* **Schlichtung durch apf braucht Vorbefassung des Unternehmens (`apf_braucht_vorbefassung`):** Eine
  Beschwerde an die apf (§ 78a Abs 4 EisbG) ist erst zulässig, nachdem das Unternehmen befasst wurde
  und entweder keine Einigung erzielt wurde oder die 1-Monats- bzw. begründete 3-Monats-Antwortfrist
  abgelaufen ist (`apf_antwortfrist_grenze`).
* **Verbindlicherklärung durch Schienen-Control Kommission (`sck_verbindlichkeit_nach_bereich`):**
  Nicht jede Beschwerde führt zur Verbindlichkeit: § 78a Abs 6 EisbG nennt ausdrücklich
  Fahrpreisentschädigung, Erstattung, Hilfeleistung bei Verspätung/Ausfall, erhöhten
  Fahrpreis/Nebengebühren und Beförderungsausschluss (und nur nach Informierung durch die apf ohne
  einvernehmliche Lösung).

**Annahmen:** (1) Monatsfristen werden über ganze Monate bzw. `AVG.Fristen.plusMonate` abgebildet; ob
§ 33 Abs 2 AVG auf zivilrechtliche Entgeltrückerstattungs- und Beschwerdefristen anwendbar ist, ist
nicht modelliert. (2) Unzumutbare Belästigung, schwerwiegender Verstoß und „begründeter Fall“ der
Fristverlängerung auf drei Monate sind Parameter.

## Nicht modelliert

* Das Verfahren nach dem Bundesgesetz über die Agentur für Passagier- und Fahrgastrechte (PFG, BGBl.
  I Nr. 61/2015) selbst sowie die gerichtliche Anfechtung von Schienen-Control-Bescheiden.
* Fahrgastbeirat (§ 22 EisbBFG) und reine Güterbeförderung (§§ 23 ff EisbBFG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EisbBFG.Schlichtung

open AustrianLawLean.AVG.Fristen

/-- Prüfung eines Beförderungsausschlusses nach § 19 Abs 1 bis 3 EisbBFG. -/
structure AusschlussLage where
  /-- Liegt ein Tatbestand nach § 19 Abs 1 Z 1 bis 4 vor? -/
  grundZ1BisZ4 : Bool
  /-- Handelt es sich bloß um ein auf eine Behinderung zurückzuführendes Verhalten? -/
  aufBehinderungZurueckzufuehren : Bool := false
  /-- Liegt ein rechtskräftiges Straferkenntnis wegen schwerwiegender/wiederholter Verstöße vor
      (§ 19 Abs 2)? -/
  rechtskraeftigesStraferkenntnis : Bool := false
  /-- Vorgesehene Ausschlussdauer in Monaten (`none` = dauerhaft). -/
  dauerMonate : Option Nat
  /-- Schriftliche Unterrichtung samt Hinweis auf die apf (§ 19 Abs 3)? -/
  schriftlichMitApfHinweis : Bool := true
  deriving DecidableEq, Repr

/-- § 19 Abs 1 bis 3 EisbBFG: Ist der Ausschluss zulässig und (im Rahmen des Modells) ordnungsgemäß
    mitgeteilt? Bei rechtmäßigem Ausschluss entfällt Erstattungs- und Entschädigungsanspruch (Abs 1
    Satz 2). -/
def ausschlussZulaessig (a : AusschlussLage) : Bool :=
  a.grundZ1BisZ4 &&
  !a.aufBehinderungZurueckzufuehren &&
  a.schriftlichMitApfHinweis &&
  (match a.dauerMonate with
   | none => a.rechtskraeftigesStraferkenntnis
   | some m => decide (m ≤ 6) || a.rechtskraeftigesStraferkenntnis)

/-- Befund (§ 19 Abs 1): Ein auf die Behinderung zurückzuführendes Verhalten darf niemals zum
    Ausschluss führen. -/
theorem behinderung_sperrt_ausschluss (a : AusschlussLage)
    (h : a.aufBehinderungZurueckzufuehren = true) :
    ausschlussZulaessig a = false := by
  simp [ausschlussZulaessig, h]

/-- Befund (§ 19 Abs 1 vs. Abs 2): Beidseitige Grenze bei 6 Monaten ohne Straferkenntnis:
    6 Monate zulässig, 7 Monate (oder dauerhaft) ohne Straferkenntnis unzulässig. -/
theorem ausschluss_dauer_grenze :
    ausschlussZulaessig { grundZ1BisZ4 := true, dauerMonate := some 6 } = true ∧
    ausschlussZulaessig { grundZ1BisZ4 := true, dauerMonate := some 7 } = false ∧
    ausschlussZulaessig { grundZ1BisZ4 := true, dauerMonate := none } = false ∧
    ausschlussZulaessig { grundZ1BisZ4 := true, rechtskraeftigesStraferkenntnis := true,
                          dauerMonate := none } = true := by
  decide

/-- Beschwerde des Fahrgasts nach § 20 Abs 8 EisbBFG und § 78a Abs 4 EisbG. -/
structure BeschwerdeLage where
  /-- Wurde die Beschwerde binnen drei Monaten nach dem Vorfall beim Unternehmen eingebracht
      (§ 20 Abs 8 Satz 1)? -/
  binnenDreiMonatenEingebracht : Bool := true
  /-- Wurde das Unternehmen gemäß Art 28 Abs 2 VO 2021/782 bereits vorbefasst (§ 78a Abs 4 EisbG)? -/
  unternehmenVorbefasst : Bool
  /-- Kam es trotz Vorbefassung zu keiner Einigung? -/
  keineEinigung : Bool := false
  /-- Volle Monate seit Eingang der Beschwerde beim Unternehmen. -/
  wartezeitMonate : Nat := 0
  /-- Liegt ein begründeter Verlängerungsfall (bis 3 Monate statt 1 Monat) nach § 20 Abs 8 / § 78a
      Abs 4 vor? -/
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
  /-- Nach endgültiger Beantwortung wurde eine Einigung erzielt; kein Schlichtungsbedarf. -/
  | einigungErzielt
  /-- Beschwerdefrist von 3 Monaten beim Unternehmen abgelaufen (§ 20 Abs 8 Satz 1). -/
  | beschwerdefristVersaeumt
  deriving DecidableEq, Repr

/-- § 78a Abs 4 EisbG iVm § 20 Abs 8 EisbBFG: Darf die Agentur für Passagier- und Fahrgastrechte
    angerufen werden? -/
def apfZulassung (b : BeschwerdeLage) : ApfZulassung :=
  if !b.unternehmenVorbefasst then .erstUnternehmenBefassen
  else if !b.binnenDreiMonatenEingebracht then .beschwerdefristVersaeumt
  else
    let frist := if b.begruendeterFallDreiMonate then 3 else 1
    if !b.endgueltigeAntwortVorhanden then
      if frist ≤ b.wartezeitMonate then .zulaessig else .antwortfristLaeuftNoch
    else if b.keineEinigung then .zulaessig
    else .einigungErzielt

/-- Befund (§ 78a Abs 4 EisbG): Ohne Vorbefassung des Unternehmens ist der direkte Weg zur apf
    versperrt. -/
theorem apf_braucht_vorbefassung (b : BeschwerdeLage) (h : b.unternehmenVorbefasst = false) :
    apfZulassung b = .erstUnternehmenBefassen := by
  simp [apfZulassung, h]

/-- § 78a Abs 4 EisbG: Beidseitige Grenzabsicherung der Wartefrist vor apf (0 vs. 1 Monat im
    Regelfall, 2 vs. 3 Monate im begründeten Fall ohne endgültige Antwort). -/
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
    Schlichtungsversuch für verbindlich erklären? -/
def sckVerbindlichMoeglich (keineEinvernehmlicheLoesung : Bool) : Beschwerdegegenstand → Bool
  | .sonstigerTarifverstoss => false
  | _ => keineEinvernehmlicheLoesung

/-- Befund (§ 78a Abs 6): Nicht einvernehmliche apf-Fälle über Entschädigung, Erstattung oder
    Ausschluss erlauben Verbindlichkeitserklärung durch die Schienen-Control Kommission; bei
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
