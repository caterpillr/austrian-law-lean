import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Diversion: Rücktritt von der Verfolgung (§§ 198 bis 205 StPO)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Strafprozeßordnung 1975
(Gesetzesnummer 10002326): § 198 (`NOR40189442`), § 199 (`NOR40189463`), § 200 (`NOR40092944`),
§ 201 (`NOR40092945`), § 202 (`NOR40050661`), § 203 (`NOR40092946`), § 204 (`NOR40173771`),
§ 205 (`NOR40164029`).

Zitate:
* **§ 198 Abs 1 StPO:** „Die Staatsanwaltschaft hat nach diesem Hauptstück vorzugehen und von
  Verfolgung einer Straftat zurückzutreten, wenn auf Grund hinreichend geklärten Sachverhalts
  feststeht, dass eine Einstellung des Verfahrens nach den §§ 190 bis 192 nicht in Betracht kommt,
  eine Bestrafung jedoch im Hinblick auf 1. die Zahlung eines Geldbetrages (§ 200) oder 2. die
  Erbringung gemeinnütziger Leistungen (§ 201) oder 3. die Bestimmung einer Probezeit, in Verbindung
  mit Bewährungshilfe und der Erfüllung von Pflichten (§ 203), oder 4. einen Tatausgleich (§ 204)
  nicht geboten erscheint, um den Beschuldigten von der Begehung strafbarer Handlungen abzuhalten
  oder der Begehung strafbarer Handlungen durch andere entgegenzuwirken.“
* **§ 198 Abs 2 StPO:** „Ein Vorgehen nach diesem Hauptstück ist jedoch nur zulässig, wenn 1. die Tat
  nicht mit mehr als fünf Jahren Freiheitsstrafe bedroht ist, 2. die Schuld des Beschuldigten nicht
  als schwer (§ 32 StGB) anzusehen wäre und 3. die Tat nicht den Tod eines Menschen zur Folge gehabt
  hat, es sei denn, dass ein Angehöriger des Beschuldigten fahrlässig getötet worden ist und eine
  Bestrafung im Hinblick auf die durch den Tod des Angehörigen beim Beschuldigten verursachte
  schwere psychische Belastung nicht geboten erscheint.“
* **§ 198 Abs 3 StPO:** „Nach diesem Hauptstück darf im Fall des Missbrauchs der Amtsgewalt nach
  § 302 Abs. 1 StGB nur vorgegangen werden, soweit der Beschuldigte durch die Tat keine oder eine
  bloß geringfügige oder sonst unbedeutende Schädigung an Rechten herbeigeführt hat und die Tat nicht
  auch nach §§ 304 oder 307 StGB mit Strafe bedroht ist. Im Übrigen ist ein Vorgehen nach diesem
  Hauptstück ausgeschlossen, soweit es sich um eine im Zehnten Abschnitt des Besonderen Teils des
  StGB geregelte strafbare Handlung handelt, die mit mehr als dreijähriger Freiheitsstrafe bedroht
  ist.“
* **§ 200 Abs 2 StPO:** „Der Geldbetrag darf den Betrag nicht übersteigen, der einer Geldstrafe von
  180 Tagessätzen zuzüglich der im Fall einer Verurteilung zu ersetzenden Kosten des Strafverfahrens
  (§§ 389 Abs. 2 und 3, 391 Abs. 1) entspricht. Er ist innerhalb von 14 Tagen nach Zustellung der
  Mitteilung nach Abs. 4 zu bezahlen. Sofern dies den Beschuldigten unbillig hart träfe, kann ihm
  jedoch ein Zahlungsaufschub für längstens sechs Monate gewährt oder die Zahlung von Teilbeträgen
  innerhalb dieses Zeitraums gestattet werden.“
* **§ 200 Abs 3 StPO:** „Soweit nicht aus besonderen Gründen darauf verzichtet werden kann, ist der
  Rücktritt von der Verfolgung nach Zahlung eines Geldbetrages überdies davon abhängig zu machen,
  dass der Beschuldigte binnen einer zu bestimmenden Frist von höchstens sechs Monaten den aus der
  Tat entstandenen Schaden gutmacht und dies unverzüglich nachweist.“
* **§ 201 Abs 1 StPO:** „Unter den Voraussetzungen des § 198 kann die Staatsanwaltschaft von der
  Verfolgung einer Straftat vorläufig zurücktreten, wenn sich der Beschuldigte ausdrücklich bereit
  erklärt hat, innerhalb einer zu bestimmenden Frist von höchstens sechs Monaten unentgeltlich
  gemeinnützige Leistungen zu erbringen.“
* **§ 202 Abs 1 Satz 1 StPO:** „Gemeinnützige Leistungen dürfen täglich nicht mehr als acht Stunden,
  wöchentlich nicht mehr als 40 Stunden und insgesamt nicht mehr als 240 Stunden in Anspruch nehmen;
  auf eine gleichzeitige Aus- und Fortbildung oder eine Berufstätigkeit des Beschuldigten ist Bedacht
  zu nehmen.“
* **§ 203 Abs 1 StPO:** „Unter den Voraussetzungen des § 198 kann die Staatsanwaltschaft von der
  Verfolgung einer Straftat unter Bestimmung einer Probezeit von einem Jahr bis zu zwei Jahren
  vorläufig zurücktreten. Der Lauf der Probezeit beginnt mit der Zustellung der Verständigung über
  den vorläufigen Rücktritt von der Verfolgung.“
* **§ 204 Abs 2 Satz 2 StPO:** „Das Zustandekommen eines Ausgleichs ist von der Zustimmung des
  Opfers abhängig, es sei denn, dass es diese aus Gründen nicht erteilt, die im Strafverfahren nicht
  berücksichtigungswürdig sind.“
* **§ 205 Abs 1 StPO:** „Nach einem nicht bloß vorläufigen Rücktritt von der Verfolgung des
  Beschuldigten nach diesem Hauptstück (§§ 200 Abs. 5, 201 Abs. 5, 203 Abs. 4 und 204 Abs. 1) ist
  eine Fortsetzung des Strafverfahrens nur unter den Voraussetzungen der ordentlichen
  Wiederaufnahme zulässig. Vor einem solchen Rücktritt ist das Strafverfahren jedenfalls dann
  fortzusetzen, wenn der Beschuldigte dies verlangt.“
* **§ 205 Abs 2 StPO** (Z 1 bis 3, gekürzt): „[…] so hat sie das Strafverfahren fortzusetzen, wenn
  1. der Beschuldigte den Geldbetrag samt allfälliger Schadensgutmachung, oder die gemeinnützigen
  Leistungen samt allfälligem Tatfolgenausgleich nicht vollständig oder nicht rechtzeitig zahlt oder
  erbringt oder wenn eine Ausgleichsvereinbarung nicht zustande kommt oder diese vom Beschuldigten
  nicht erfüllt wird, 2. der Beschuldigte übernommene Pflichten nicht hinreichend erfüllt, den
  Pauschalkostenbeitrag (§ 388 Abs. 1 und 2) nicht leistet oder sich beharrlich dem Einfluss des
  Bewährungshelfers entzieht oder 3. gegen den Beschuldigten vor Ablauf der Probezeit oder vor
  Erstattung des abschließenden Berichts nach § 204 Abs. 4 wegen einer anderen Straftat ein
  Strafverfahren eingeleitet wird. In diesem Fall ist die nachträgliche Fortsetzung des Verfahrens
  zulässig, sobald gegen den Beschuldigten wegen der neuen oder neu hervorgekommenen Straftat Anklage
  eingebracht wird, […]“
* **§ 205 Abs 3 StPO:** „Von der Fortsetzung des Verfahrens kann jedoch abgesehen werden, wenn dies
  in den Fällen des Abs. 2 Z 1 aus besonderen Gründen vertretbar erscheint, in den Fällen des Abs. 2
  Z 2 und 3 nach den Umständen nicht geboten ist, um den Beschuldigten von der Begehung strafbarer
  Handlungen abzuhalten. Im Übrigen ist die Fortsetzung des Verfahrens in den im Abs. 2 angeführten
  Fällen außer unter den in Z 1 bis 3 angeführten Voraussetzungen nur zulässig, wenn der
  Beschuldigte den dort erwähnten Vorschlag der Staatsanwaltschaft nicht annimmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "StPO §198" --gericht Justiz`.
* **OGH RS0126734** (ECLI:AT:OGH0002:2011:RS0126734, Normen JGG § 7, StPO § 198): „Die für eine
  diversionelle Erledigung unentbehrliche Verantwortungsübernahme erfordert die bei allen
  Diversionsvarianten vorgesehene innere Bereitschaft zur Schadensgutmachung oder zum
  Tatfolgenausgleich, welche nur bei entsprechendem Unrechtsbewusstsein möglich ist.“ Im Modell
  steckt das in den Parametern `bestrafungGeboten` und `verantwortungUebernommen`: wer keine
  Verantwortung übernimmt, bekommt keine Diversion. Das ist eine **Anwendung** des Rechtssatzes,
  er nennt die Parameter nicht.
* **OGH RS0124801** (ECLI:AT:OGH0002:2009:RS0124801, Normen StPO § 198, § 281 Abs 1 Z 10a): „Die
  Darstellung einer Diversionsrüge ist - unter Beachtung der Notwendigkeit des kumulativen
  Vorliegens der Voraussetzungen nach § 198 StPO - auf der Basis der Urteilsfeststellungen
  methodisch korrekt zu entwickeln“. Das „kumulativ“ bildet `ergebnis` ab (alle Voraussetzungen
  zugleich, `diversion_nur_wenn_alles_erfuellt`).

## Befunde

* **Fünf Jahre sind die Grenze (`diversion_nie_bei_mehr_als_5_jahren`):** Bei einem Höchstmaß über
  60 Monate Freiheitsstrafe (oder lebenslang) gibt es nie eine Diversion, egal wie gering die Schuld
  ist. Genau 60 Monate (etwa Körperverletzung nach § 84 Abs 4 StGB, 6 Monate bis 5 Jahre) gehen noch.
* **Schwere Schuld sperrt immer (`schwere_schuld_sperrt`):** Auch bei kleinster Strafdrohung.
  Was „schwer“ ist (§ 32 StGB), ist ein Parameter des Aufrufers.
* **Einstellung geht vor (`einstellung_geht_vor`):** Kommt eine Einstellung nach §§ 190 bis 192 in
  Betracht, gibt es keine Diversion.
* **Die Obergrenze des Geldbetrags hängt am Tagessatz (`geldbetrag_hoechst_monoton`):** Je höher der
  Tagessatz, desto höher die Grenze; bei Tagessatz 0 bleiben nur die Verfahrenskosten.
* **Fortsetzung nach § 205 (`fortsetzung_nach_endgueltigem_ruecktritt`):** Nach einem endgültigen
  Rücktritt gibt es keine Fortsetzung mehr, nur die ordentliche Wiederaufnahme.

**Annahmen:** (1) Alle unbestimmten Begriffe (schwere Schuld, „hinreichend geklärten Sachverhalts“,
ob eine Bestrafung aus spezial- oder generalpräventiven Gründen geboten ist, ob Verantwortung
übernommen wird) sind Parameter. (2) Strafdrohungen kommen aus `StGB.AllgemeinerTeil.Strafdrohung`
(Freiheitsstrafe in Monaten; die Geldstrafe daneben und das Mindestmaß spielen hier keine Rolle).
(3) Probezeit und Fristen von Monaten werden in Monaten gerechnet, die Zahlungsfrist in Tagen.

## Nicht modelliert

* Wer welche Variante wählt (§§ 200 bis 204 „kann“, Ermessen der Staatsanwaltschaft), die Höhe des
  Geldbetrags im Einzelfall, Pauschalkostenbeitrag (§ 388), Zahlungsaufschub im Einzelfall.
* Haftung bei gemeinnützigen Leistungen (§ 202 Abs 2 bis 5), Rolle des Konfliktreglers (§ 204
  Abs 3, 4), Opferrechte nach § 206 und Information nach § 207, Zuständigkeit des Gerichts
  (§§ 199, 209; § 199 tritt mit Ablauf des 31. Dezember 2028 außer Kraft, § 514 Abs 35 `NOR40281256`, und hat
  im RIS ab 2029 keine Folgefassung), Diversion nach dem JGG (siehe `JGG.Strafmuendigkeit`), Diversion bei
  Verbandsverantwortlichkeit (§ 19 VbVG).
* Die Drei-Monats-Frist nach Anklage in § 205 Abs 2 Z 3, die Anrechnung von Leistungen nach § 205
  Abs 5, Änderung der Verpflichtung nach § 205 Abs 4.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StPO.Diversion

open StGB.AllgemeinerTeil

/-! ## Hilfsfunktion: Höchstmaß der Freiheitsstrafe -/

/-- Ist die Tat mit mehr als `monate` Monaten Freiheitsstrafe bedroht? Maßgeblich ist das Höchstmaß;
    „lebenslang“ ist immer mehr, reine Geldstrafe und Straflosigkeit nie. Das Modell der Fristen in
    §§ 170, 173, 191, 198 StPO („mehr als sechs Monate“, „mehr als drei Jahre“, „mehr als fünf Jahre“). -/
def hoechstmassUeber (d : Strafdrohung) (monate : Nat) : Bool :=
  match d with
  | .straflos => false
  | .nurGeldstrafe => false
  | .freiheitsstrafeMonate _ mx => decide (monate < mx)
  | .lebenslang => true

/-! ## § 198: Voraussetzungen -/

/-- § 198 Abs 3 StPO: Sonderregeln für Delikte des Zehnten Abschnitts des Besonderen Teils. -/
inductive Amtsdelikt where
  /-- Kein solches Delikt. -/
  | keines
  /-- Missbrauch der Amtsgewalt nach § 302 Abs 1 StGB; `geringfuegig`: keine oder bloß geringfügige
      oder sonst unbedeutende Schädigung an Rechten; `auch304Oder307`: die Tat ist auch nach §§ 304
      oder 307 StGB mit Strafe bedroht (§ 198 Abs 3 Satz 1). -/
  | missbrauchAmtsgewalt302Abs1 (geringfuegig auch304Oder307 : Bool)
  /-- Anderes Delikt des Zehnten Abschnitts (§ 198 Abs 3 Satz 2). -/
  | zehnterAbschnitt
  deriving DecidableEq, Repr

/-- Der Sachverhalt aus Sicht des § 198 StPO; unbestimmte Begriffe sind Parameter. -/
structure Fall where
  /-- Strafdrohung der Tat (§ 198 Abs 2 Z 1). -/
  drohung : Strafdrohung
  /-- § 198 Abs 1: Der Sachverhalt ist hinreichend geklärt. -/
  sachverhaltGeklaert : Bool := true
  /-- § 198 Abs 1: Eine Einstellung nach §§ 190 bis 192 kommt in Betracht. -/
  einstellungKommtInBetracht : Bool := false
  /-- § 198 Abs 2 Z 2: Die Schuld ist als schwer (§ 32 StGB) anzusehen (Wertung, Parameter). -/
  schwereSchuld : Bool := false
  /-- § 198 Abs 2 Z 3: Die Tat hatte den Tod eines Menschen zur Folge. -/
  todesfolge : Bool := false
  /-- § 198 Abs 2 Z 3 Halbsatz 2: Ein Angehöriger wurde fahrlässig getötet und eine Bestrafung ist im
      Hinblick auf die schwere psychische Belastung nicht geboten (Wertung, Parameter). -/
  todAngehoerigerAusnahme : Bool := false
  /-- § 198 Abs 3: Sonderregel für Amtsdelikte. -/
  amtsdelikt : Amtsdelikt := .keines
  /-- § 198 Abs 1 am Ende: Eine Bestrafung ist trotz einer Diversionsmaßnahme geboten, um den
      Beschuldigten abzuhalten oder anderen entgegenzuwirken (Spezial- und Generalprävention,
      Wertung, Parameter; nach OGH RS0126734 gehört dazu auch fehlende Verantwortungsübernahme,
      Anwendung). -/
  bestrafungGeboten : Bool := false
  deriving DecidableEq, Repr

/-- § 198 Abs 3: Ist das Amtsdelikt der Diversion zugänglich? -/
def amtsdeliktOk (a : Amtsdelikt) (d : Strafdrohung) : Bool :=
  match a with
  | .keines => true
  | .missbrauchAmtsgewalt302Abs1 geringfuegig auch304Oder307 => geringfuegig && !auch304Oder307
  | .zehnterAbschnitt => !hoechstmassUeber d 36

/-- § 198 Abs 2 StPO: die drei Zulässigkeitsvoraussetzungen (Z 1 bis 3) samt Abs 3. -/
def zulaessig (f : Fall) : Bool :=
  !hoechstmassUeber f.drohung 60 && !f.schwereSchuld &&
  (!f.todesfolge || f.todAngehoerigerAusnahme) && amtsdeliktOk f.amtsdelikt f.drohung

/-- Ausgang der Prüfung nach § 198 StPO. -/
inductive Ergebnis where
  /-- § 198 Abs 1: Der Sachverhalt ist nicht hinreichend geklärt, keine Diversion. -/
  | nichtGeklaert
  /-- § 198 Abs 1: Eine Einstellung nach §§ 190 bis 192 geht vor. -/
  | einstellungVorrang
  /-- § 198 Abs 2 oder 3: Diversion unzulässig. -/
  | unzulaessig
  /-- § 198 Abs 1 Ende: Bestrafung ist geboten, Diversion unzulässig. -/
  | bestrafungGeboten
  /-- Die Staatsanwaltschaft hat nach dem 11. Hauptstück vorzugehen; welche Variante, ist offen. -/
  | diversionGeboten
  deriving DecidableEq, Repr

/-- § 198 StPO: Prüfreihenfolge Sachverhalt, Einstellung, Zulässigkeit (Abs 2, 3), Prävention. -/
def ergebnis (f : Fall) : Ergebnis :=
  if !f.sachverhaltGeklaert then .nichtGeklaert
  else if f.einstellungKommtInBetracht then .einstellungVorrang
  else if !zulaessig f then .unzulaessig
  else if f.bestrafungGeboten then .bestrafungGeboten
  else .diversionGeboten

/-- Befund (§ 198 Abs 2 Z 1): Über fünf Jahre Höchstmaß gibt es nie eine Diversion. -/
theorem diversion_nie_bei_mehr_als_5_jahren (f : Fall)
    (h : hoechstmassUeber f.drohung 60 = true) : ergebnis f ≠ .diversionGeboten := by
  unfold ergebnis zulaessig
  simp [h]
  split <;> (try split) <;> simp

/-- Befund (§ 198 Abs 2 Z 2): Schwere Schuld sperrt die Diversion immer. -/
theorem schwere_schuld_sperrt (f : Fall) (h : f.schwereSchuld = true) :
    ergebnis f ≠ .diversionGeboten := by
  unfold ergebnis zulaessig
  simp [h]
  split <;> (try split) <;> simp

/-- Befund (§ 198 Abs 1): Kommt eine Einstellung in Betracht, gibt es keine Diversion. -/
theorem einstellung_geht_vor (f : Fall) (h : f.einstellungKommtInBetracht = true) :
    ergebnis f ≠ .diversionGeboten := by
  unfold ergebnis
  simp [h]
  split <;> simp

/-- Befund (RS0124801, kumulativ): Diversion ist nur geboten, wenn alle Voraussetzungen zugleich
    erfüllt sind. -/
theorem diversion_nur_wenn_alles_erfuellt (f : Fall) (h : ergebnis f = .diversionGeboten) :
    f.sachverhaltGeklaert = true ∧ f.einstellungKommtInBetracht = false ∧ zulaessig f = true ∧
      f.bestrafungGeboten = false := by
  unfold ergebnis at h
  cases hs : f.sachverhaltGeklaert <;> cases he : f.einstellungKommtInBetracht <;>
    cases hz : zulaessig f <;> cases hb : f.bestrafungGeboten <;> simp_all

/-- Nicht-Leerheit: Alle fünf Ausgänge kommen vor. Körperverletzung mit 6 Monaten bis 5 Jahren
    (§ 84 Abs 4 StGB) ist gerade noch zulässig, 6 Jahre nicht. -/
theorem beispiele_ergebnis :
    ergebnis { drohung := .freiheitsstrafeMonate 0 12, sachverhaltGeklaert := false } = .nichtGeklaert ∧
    ergebnis { drohung := .freiheitsstrafeMonate 0 12, einstellungKommtInBetracht := true }
      = .einstellungVorrang ∧
    ergebnis { drohung := .freiheitsstrafeMonate 6 72 } = .unzulaessig ∧
    ergebnis { drohung := .lebenslang } = .unzulaessig ∧
    ergebnis { drohung := .freiheitsstrafeMonate 0 12, schwereSchuld := true } = .unzulaessig ∧
    ergebnis { drohung := .freiheitsstrafeMonate 0 12, bestrafungGeboten := true }
      = .bestrafungGeboten ∧
    ergebnis { drohung := .freiheitsstrafeMonate 6 60 } = .diversionGeboten ∧
    ergebnis { drohung := .nurGeldstrafe } = .diversionGeboten := by
  decide

/-- Nicht-Leerheit zu Abs 2 Z 3 und Abs 3: Tod eines Menschen sperrt, außer ein Angehöriger wurde
    fahrlässig getötet und Bestrafung ist nicht geboten; Amtsmissbrauch nur bei geringfügiger
    Schädigung ohne §§ 304, 307; andere Delikte des Zehnten Abschnitts nur bis 3 Jahre. -/
theorem beispiele_sonderfaelle :
    ergebnis { drohung := .freiheitsstrafeMonate 0 36, todesfolge := true } = .unzulaessig ∧
    ergebnis { drohung := .freiheitsstrafeMonate 0 36, todesfolge := true, todAngehoerigerAusnahme := true }
      = .diversionGeboten ∧
    ergebnis { drohung := .freiheitsstrafeMonate 6 60, amtsdelikt := .missbrauchAmtsgewalt302Abs1 true false }
      = .diversionGeboten ∧
    ergebnis { drohung := .freiheitsstrafeMonate 6 60, amtsdelikt := .missbrauchAmtsgewalt302Abs1 false false }
      = .unzulaessig ∧
    ergebnis { drohung := .freiheitsstrafeMonate 6 60, amtsdelikt := .missbrauchAmtsgewalt302Abs1 true true }
      = .unzulaessig ∧
    ergebnis { drohung := .freiheitsstrafeMonate 0 36, amtsdelikt := .zehnterAbschnitt } = .diversionGeboten ∧
    ergebnis { drohung := .freiheitsstrafeMonate 0 37, amtsdelikt := .zehnterAbschnitt } = .unzulaessig := by
  decide

/-! ## §§ 200 bis 203: Geldbetrag, gemeinnützige Leistungen, Probezeit -/

/-- § 200 Abs 2 Satz 1 StPO: Höchstbetrag des Geldbetrags in Cent: 180 Tagessätze zuzüglich der
    Kosten des Strafverfahrens, die im Fall einer Verurteilung zu ersetzen wären. -/
def geldbetragHoechstCent (tagessatzCent kostenCent : Nat) : Nat :=
  180 * tagessatzCent + kostenCent

/-- § 200 Abs 2 Satz 1: Ist der Geldbetrag (Cent) zulässig? -/
def geldbetragZulaessig (betragCent tagessatzCent kostenCent : Nat) : Bool :=
  decide (betragCent ≤ geldbetragHoechstCent tagessatzCent kostenCent)

/-- § 200 Abs 2 Satz 2: Zahlungsfrist in Tagen ab Zustellung der Mitteilung nach Abs 4. -/
def zahlungsfristTage : Nat := 14

/-- § 200 Abs 2 Satz 3, Abs 3 und § 201 Abs 1, 3: Höchstdauer von Zahlungsaufschub, Frist zur
    Schadensgutmachung und Frist für gemeinnützige Leistungen, in Monaten. -/
def hoechstfristMonate : Nat := 6

/-- § 200 Abs 2 Satz 2: Wurde der Geldbetrag `tage` Tage nach Zustellung der Mitteilung gezahlt,
    ist das rechtzeitig (ohne Zahlungsaufschub)? -/
def zahlungRechtzeitig (tage : Nat) : Bool := decide (tage ≤ zahlungsfristTage)

/-- § 202 Abs 1 Satz 1 StPO: Stundengrenzen gemeinnütziger Leistungen (täglich, wöchentlich,
    insgesamt). -/
def gemeinnuetzigZulaessig (taeglich woechentlich gesamt : Nat) : Bool :=
  decide (taeglich ≤ 8) && decide (woechentlich ≤ 40) && decide (gesamt ≤ 240)

/-- § 203 Abs 1 Satz 1 StPO: Probezeit von einem Jahr bis zu zwei Jahren (in Monaten). -/
def probezeitZulaessig (monate : Nat) : Bool := decide (12 ≤ monate) && decide (monate ≤ 24)

/-- § 204 Abs 2 Satz 2 StPO: Der Tatausgleich kommt zustande, wenn das Opfer zustimmt oder seine
    Verweigerung auf Gründen beruht, die im Strafverfahren nicht berücksichtigungswürdig sind
    (Wertung, Parameter). -/
def tatausgleichMoeglich (opferStimmtZu verweigerungNichtBeruecksichtigungswuerdig : Bool) : Bool :=
  opferStimmtZu || verweigerungNichtBeruecksichtigungswuerdig

/-- Befund (§ 200 Abs 2): Ein höherer Tagessatz senkt die Obergrenze des Geldbetrags nie (sie steigt
    oder bleibt gleich). -/
theorem geldbetrag_hoechst_monoton (t1 t2 k : Nat) (h : t1 ≤ t2) :
    geldbetragHoechstCent t1 k ≤ geldbetragHoechstCent t2 k := by
  unfold geldbetragHoechstCent
  omega

/-- Nicht-Leerheit zu den Grenzen: 180 Tagessätze zu 40 Euro plus 250 Euro Kosten sind 7450 Euro. -/
theorem beispiele_varianten :
    geldbetragHoechstCent 4000 25000 = 745000 ∧
    geldbetragZulaessig 745000 4000 25000 = true ∧ geldbetragZulaessig 745001 4000 25000 = false ∧
    zahlungRechtzeitig 14 = true ∧ zahlungRechtzeitig 15 = false ∧
    gemeinnuetzigZulaessig 8 40 240 = true ∧ gemeinnuetzigZulaessig 9 40 240 = false ∧
    gemeinnuetzigZulaessig 8 41 240 = false ∧ gemeinnuetzigZulaessig 8 40 241 = false ∧
    probezeitZulaessig 12 = true ∧ probezeitZulaessig 24 = true ∧
    probezeitZulaessig 11 = false ∧ probezeitZulaessig 25 = false ∧
    tatausgleichMoeglich true false = true ∧ tatausgleichMoeglich false true = true ∧
    tatausgleichMoeglich false false = false := by
  decide

/-! ## § 205: Nachträgliche Fortsetzung des Strafverfahrens -/

/-- Lage nach einem Vorschlag oder vorläufigen Rücktritt (§ 205 StPO). -/
structure Vorgang where
  /-- § 205 Abs 1 Satz 1: Der Rücktritt war schon endgültig (nach §§ 200 Abs 5, 201 Abs 5, 203 Abs 4,
      204 Abs 1). -/
  endgueltigZurueckgetreten : Bool := false
  /-- § 205 Abs 1 Satz 2: Der Beschuldigte verlangt die Fortsetzung vor dem Rücktritt. -/
  beschuldigterVerlangtFortsetzung : Bool := false
  /-- § 205 Abs 2 Z 1: Geldbetrag oder gemeinnützige Leistungen nicht vollständig oder nicht
      rechtzeitig, Ausgleichsvereinbarung kommt nicht zustande oder wird nicht erfüllt. -/
  leistungFehlt : Bool := false
  /-- § 205 Abs 2 Z 2: Pflichten nicht hinreichend erfüllt, Pauschalkostenbeitrag nicht geleistet oder
      beharrlich dem Bewährungshelfer entzogen. -/
  pflichtenVerletzt : Bool := false
  /-- § 205 Abs 2 Z 3: Wegen einer anderen Straftat wurde vor Ablauf der Probezeit ein Strafverfahren
      eingeleitet. -/
  neuesVerfahren : Bool := false
  /-- § 205 Abs 2 Z 3 Satz 2: Im neuen Verfahren wurde Anklage eingebracht. -/
  neueAnklage : Bool := false
  /-- § 205 Abs 3 Satz 1: Absehen von der Fortsetzung ist vertretbar (Z 1: aus besonderen Gründen
      vertretbar; Z 2 und 3: nach den Umständen nicht geboten, um abzuhalten; Wertung, Parameter). -/
  absehenVertretbar : Bool := false
  /-- § 205 Abs 3 Satz 2: Der Beschuldigte nimmt den Vorschlag der Staatsanwaltschaft nicht an. -/
  vorschlagNichtAngenommen : Bool := false
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung nach § 205 StPO. -/
inductive Fortsetzung where
  /-- Abs 1 Satz 1: Nur unter den Voraussetzungen der ordentlichen Wiederaufnahme. -/
  | nurWiederaufnahme
  /-- Das Verfahren ist fortzusetzen. -/
  | fortsetzen
  /-- Fortsetzungsgrund nach Abs 2, aber Absehen nach Abs 3 Satz 1 vertretbar (Ermessen). -/
  | absehenMoeglich
  /-- Kein Fortsetzungsgrund. -/
  | keineFortsetzung
  deriving DecidableEq, Repr

/-- § 205 Abs 1 bis 3 StPO. -/
def fortsetzung (v : Vorgang) : Fortsetzung :=
  if v.endgueltigZurueckgetreten then .nurWiederaufnahme
  else if v.beschuldigterVerlangtFortsetzung then .fortsetzen
  else if v.leistungFehlt || v.pflichtenVerletzt || (v.neuesVerfahren && v.neueAnklage) then
    (if v.absehenVertretbar then .absehenMoeglich else .fortsetzen)
  else if v.vorschlagNichtAngenommen then .fortsetzen
  else .keineFortsetzung

/-- Befund (§ 205 Abs 1 Satz 1): Nach endgültigem Rücktritt gibt es nie eine Fortsetzung, ganz gleich,
    was sonst vorliegt. -/
theorem fortsetzung_nach_endgueltigem_ruecktritt (v : Vorgang) (h : v.endgueltigZurueckgetreten = true) :
    fortsetzung v = .nurWiederaufnahme := by
  unfold fortsetzung
  simp [h]

/-- Befund (§ 205 Abs 1 Satz 2): Verlangt der Beschuldigte vor dem Rücktritt die Fortsetzung, wird
    fortgesetzt. -/
theorem verlangen_setzt_fort (v : Vorgang) (h1 : v.endgueltigZurueckgetreten = false)
    (h2 : v.beschuldigterVerlangtFortsetzung = true) : fortsetzung v = .fortsetzen := by
  unfold fortsetzung
  simp [h1, h2]

/-- Nicht-Leerheit: Alle vier Ausgänge kommen vor; ein neues Verfahren ohne Anklage genügt nicht. -/
theorem beispiele_fortsetzung :
    fortsetzung { endgueltigZurueckgetreten := true, leistungFehlt := true } = .nurWiederaufnahme ∧
    fortsetzung { leistungFehlt := true } = .fortsetzen ∧
    fortsetzung { pflichtenVerletzt := true, absehenVertretbar := true } = .absehenMoeglich ∧
    fortsetzung { neuesVerfahren := true } = .keineFortsetzung ∧
    fortsetzung { neuesVerfahren := true, neueAnklage := true } = .fortsetzen ∧
    fortsetzung { vorschlagNichtAngenommen := true } = .fortsetzen ∧
    fortsetzung { beschuldigterVerlangtFortsetzung := true } = .fortsetzen ∧
    fortsetzung {} = .keineFortsetzung := by
  decide

end AustrianLawLean.StPO.Diversion
