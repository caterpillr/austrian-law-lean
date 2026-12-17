import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Grundverkehr: Wer ist Ausländer, und wer ist ihm gleichgestellt? (§ 2 Abs 7, § 3 TGVG 1996)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, Tiroler Grundverkehrsgesetz 1996, Gesetzesnummer `20000005`.
§ 2 (`LTI40053273`, in Kraft seit 14. Oktober 2025), § 3 (`LTI40050724`, seit 2. Juli 2024), § 1 (`LTI40050722`).

Zitate:
* **§ 2 Abs 7 TGVG:** „Ausländer sind: a) natürliche Personen, die nicht die österreichische Staatsbürgerschaft besitzen;
  b) juristische Personen, die ihren Sitz im Ausland haben oder deren Gesellschaftskapital oder Anteile am Vermögen (wie Namens-
  oder Stammaktien, Stammeinlagen und ähnliche Rechte) mindestens zur Hälfte Ausländern gehören; c) eingetragene
  Personengesellschaften, die ihren Sitz im Ausland haben oder deren Gesellschafter mindestens zur Hälfte nicht die
  österreichische Staatsbürgerschaft besitzen oder deren Gesellschaftsvermögen mindestens zur Hälfte Ausländern gehört; d)
  Stiftungen und Fonds, die zwar ihren Sitz im Inland haben, deren Vermögen oder Erträgnisse nach dem Stiftungs- bzw. Fondszweck
  jedoch mindestens zur Hälfte Ausländern zukommen; e) Vereine, die zwar ihren Sitz im Inland haben, deren Mitglieder jedoch
  mindestens zur Hälfte nicht die österreichische Staatsbürgerschaft besitzen.“
* **§ 3 Abs 1 TGVG:** „Staatsangehörige eines anderen EU-Mitgliedstaates oder eines anderen Vertragsstaates des EWR-Abkommens
  sowie Personen, die über einen Aufenthaltstitel „Artikel 50 EUV“ nach § 8 Abs. 1 Z 13 des Niederlassungs- und
  Aufenthaltsgesetzes – NAG, BGBl. I Nr. 100/2005, zuletzt geändert durch das Gesetz BGBl. I Nr. 175/2023, verfügen, sind für den
  Geltungsbereich dieses Gesetzes den österreichischen Staatsbürgern gleichgestellt.“
* **§ 3 Abs 2 TGVG:** „Juristische Personen und sonstige rechtsfähige Personengemeinschaften, die nach den Rechtsvorschriften
  eines der im Abs. 1 genannten Staaten gegründet wurden und ihren satzungsmäßigen Sitz, ihre Hauptverwaltung oder ihre
  Hauptniederlassung in einem dieser Staaten haben, sind österreichischen juristischen Personen bzw. sonstigen rechtsfähigen
  Personengemeinschaften gleichgestellt, wenn der Rechtserwerb in Ausübung einer der folgenden Freiheiten erfolgt: a) der
  Niederlassungsfreiheit nach Art. 49 AEUV bzw. nach Art. 31 des EWR-Abkommens, b) des freien Dienstleistungsverkehrs nach Art. 56
  AEUV bzw. nach Art. 36 des EWR-Abkommens, c) der Kapitalverkehrsfreiheit nach Art. 63 AEUV bzw. nach Art. 40 des
  EWR-Abkommens.“
* **§ 3 Abs 3 TGVG:** „Im Übrigen sind natürliche Personen sowie juristische Personen und sonstige rechtsfähige
  Personengemeinschaften den österreichischen Staatsbürgern und den österreichischen juristischen Personen bzw. sonstigen
  rechtsfähigen Personengemeinschaften gleichgestellt, soweit sich dies in sonstiger Weise aus dem Unionsrecht oder aus
  staatsvertraglichen Verpflichtungen, einschließlich solcher aus Verträgen im Rahmen der europäischen Integration, ergibt.“
* **§ 3 Abs 4 TGVG:** „Der Nachweis, dass die Voraussetzungen nach Abs. 1, 2 oder 3 vorliegen, obliegt dem Rechtserwerber.“
  (Beweislast; im Modell nicht abgebildet.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026 (`ris.py judikatur "GVG Tir 1996 §12" --gericht Vwgh --text`, 12 Treffer, davon die ersten zehn gelesen; `--gericht Vfgh --text`, 2 Treffer, beide gelesen).

* **VwGH 29. 1. 2026, Ra 2024/11/0163** (ECLI:AT:VWGH:2026:RA2024110163.L02, Normen § 12 Abs 1 lit a Z 1, § 2 Abs 7 lit a und § 3
  Abs 3 TGVG): „Nach der Rechtsprechung des EuGH gewährt die Richtlinie 2004/38/EG drittstaatsangehörigen Familienangehörigen eines
  Unionsbürgers keine eigenständigen Rechte.“ Und: „Die Richtlinie 2004/38/EG findet im Revisionsfall jedenfalls deswegen keine
  Anwendung, weil es sich bei der Ehegattin des Ausländers iSd § 2 Abs. 7 lit. a TGVG 1996 um eine österreichische Staatsbürgerin
  handelt. Es kann ihm folglich aufgrund der Richtlinie 2004/38/EG auch kein von seiner Ehegattin abgeleitetes Recht zukommen,
  aufgrund dessen er gemäß § 3 Abs. 3 TGVG 1996 beim Rechtserwerb an Grundstücken österreichischen Staatsbürgern gleichgestellt
  wäre.“ Zur Gleichstellung des drittstaatsangehörigen Ehegatten einer Österreicherin (Rechtserwerb: Wohnung) trägt das den
  **Satz zur Rechtsprechung** `ehegatte_einer_oesterreicherin_nicht_gleichgestellt` (Anwendung: er setzt die Wertung selbst auf `nein`; das Gericht hat nur die Richtlinie und Art 20, 21 AEUV geprüft): Auf die Richtlinie lässt sich die Gleichstellung
  nach § 3 Abs 3 dort nicht stützen; das Modell setzt dafür die Wertung `gleichstellungSonst` auf `nein`. Dass eine Gleichstellung
  auch auf anderem Weg (Staatsvertrag, andere Unionsrechtsquelle) ausscheidet, sagt der Rechtssatz nicht (**Anwendung**:
  dort hat das Gericht nur die Richtlinie und Art 20, 21 AEUV geprüft). Ebenda L03: Es bestünden „keinerlei Anhaltspunkte“ dafür, dass die Regelungen des 4. Abschnitts der Ehegattin den Kernbestand der mit dem Unionsbürgerstatus verbundenen
  Rechte verwehren (Einzelfall, nicht modelliert).
* **VfGH 18. 6. 2019, G 216/2018** (ECLI:AT:VFGH:2019:G216.2018, VfSlg. 20.335; Rechtssatz im RIS gelesen): Der Gerichtsantrag auf Aufhebung der
  Wortfolge „oder deren Gesellschaftskapital oder Anteile am Vermögen […] mindestens zur Hälfte Ausländern gehören“ in § 2 Abs 7 lit b wurde abgewiesen. Der
  Rechtssatz beschreibt die Rechtslage so: „Demzufolge unterliegen juristische Personen aus dem EU/EWR-Ausland, an denen mehrheitlich Drittstaatsangehörige
  beteiligt sind - im Gegensatz zu juristischen Personen mit Sitz im Inland, an denen Drittstaatsangehörige in vergleichbarer Weise beteiligt sind - keiner
  grundverkehrsrechtlichen Genehmigungspflicht.“ Das trägt den **Satz zur Rechtsprechung** `eu_verband_beteiligung_egal` (der Satz entfaltet nur § 3 Abs 2; der VfGH beschreibt die Rechtslage so, die Entscheidung ist die Abweisung): Für eine EU- oder EWR-Gesellschaft, die in Ausübung einer Grundfreiheit erwirbt, kommt es auf die Beteiligung von
  Drittstaatsangehörigen nicht an, für die inländische Gesellschaft schon (`gmbh_haelfte_beidseitig`).
* **VfGH 18. 6. 2019, G 299/2018** (ECLI:AT:VFGH:2019:G299.2018, VfSlg. 20.336): Das gleiche für Vereine: „Diese „Begünstigung“ bedeutet, dass es bei Vereinen aus dem
  „EU/EWR-Ausland“ auf die Staatsangehörigkeit ihrer Mitglieder nicht ankommt.“ Das ist der **Satz zur Rechtsprechung** `eu_verein_mitglieder_egal` (ebenso nur Entfaltung von § 3 Abs 2); er setzt (wie das
  Modell) voraus, dass der Rechtserwerb im Rahmen der Ausübung einer der Grundfreiheiten oder sonst staatsvertraglich verbürgter Freizügigkeitsrechte erfolgt.

## Befunde

* **Wer nicht Österreicher ist, ist Ausländer, auch der EU-Bürger (`eu_buerger_ist_auslaender_aber_gleichgestellt`):** § 2 Abs 7
  lit a knüpft allein an die österreichische Staatsbürgerschaft; die Gleichstellung nach § 3 Abs 1 nimmt dem EU- oder EWR-Bürger
  erst im zweiten Schritt die Wirkung. Das Modell führt beide Schritte getrennt (`istAuslaender`, `unterliegtAuslaenderrecht`).
* **Die Hälfte ist erreicht, nicht überschritten (`haelfte_grenze`):** „mindestens zur Hälfte“: 2 von 4 genügen, 1 von 4 nicht, 3 von 5
  genügen, 2 von 5 nicht (`mindestensHaelfte`, ganzzahlig durch Kreuzmultiplikation).
* **Gleichstellung nach Abs 1 schlägt offene Wertungen (`artikel50_unabhaengig_von_wertung`):** Wer
  Staatsangehöriger eines EU- oder EWR-Staats ist oder den Titel „Artikel 50 EUV“ hat, ist gleichgestellt, wie auch immer die
  Wertungen zu Abs 3 ausgehen.
* **Sprung der Wertung (`drittstaat_wertung_entscheidet`):** Für den Drittstaatsangehörigen ohne Abs-1-Titel hängt der Ausgang allein an
  der Wertung zu Abs 3 (`ja` oder `nein` für „gleichgestellt“ ergibt `nein` bzw. `ja` für das Ausländerrecht, `offen` bleibt `offen`).
* **Ehegatte einer Österreicherin (`ehegatte_einer_oesterreicherin_nicht_gleichgestellt`):** siehe Rechtsprechung (Anwendung des Modells
  auf den Sachverhalt der Entscheidung).

**Annahmen (Lesarten):** (1) Stiftungen, Fonds und Vereine mit Sitz im Ausland fallen unter lit b (jede ist eine juristische Person); lit d und
e nennen nur den Fall „Sitz im Inland“. (2) Bei Verbänden nennt Abs 2 nur die Gründung nach dem Recht eines Staats nach Abs 1 und den Sitz
dort (Tatsache `euEwrGruendungUndSitz`) und die Ausübung einer der drei Freiheiten (Wertung); der Rechtserwerb „in Ausübung“ einer Freiheit
ist keine Tatsache, die das Modell berechnen kann. (3) Ein Verband ohne Gründung und Sitz im Sinn des Abs 2 kann sich nur auf Abs 3 stützen.
(4) Ein Verband mit „mindestens zur Hälfte“ ausländischer Beteiligung und Sitz im Inland gilt nach lit b als Ausländer, auch wenn die
Ausländer EU-Bürger sind; ob Abs 2 oder 3 ihn dann gleichstellt, zeigt die Wertung `freiheit` bzw. `gleichstellungSonst` (Abs 2 spricht von
der juristischen Person selbst, nicht von ihren Gesellschaftern).

## Nicht modelliert

* Der Nachweis (§ 3 Abs 4, § 23 Abs 4: wer im Zweifel Ausländer ist, hat das Gegenteil nachzuweisen) und das Verfahren.
* Verbände mit mehrstufiger Beteiligung (Durchrechnung über Zwischengesellschaften); das Modell nimmt die fertigen Zahlen als Eingabe.
* Wie sich der Anteil bei Vermögen und Erträgnissen von Stiftungen im Einzelnen berechnet („nach dem Stiftungs- bzw. Fondszweck“).
* Verweisungen auf das NAG (Aufenthaltstitel „Artikel 50 EUV“): als Tatsache übernommen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 7, § 3 TGVG, VwGH Ra 2024/11/0163, VfGH G 216/2018, G 299/2018 | `eu_buerger_ist_auslaender_aber_gleichgestellt`, `eu_verband_beteiligung_egal`, `ehegatte_einer_oesterreicherin_nicht_gleichgestellt`

namespace AustrianLawLean.TGVG.Erwerber

open AustrianLawLean.Grundlagen.Wertung

/-- „Mindestens zur Hälfte“ (§ 2 Abs 7 lit b bis e): `ausl` von `gesamt` Einheiten (Köpfe, Anteile, Cent), ganzzahlig durch
    Kreuzmultiplikation: `gesamt ≤ 2 * ausl`. Bei `gesamt = 0` gibt es keinen Anteil: `false`. -/
def mindestensHaelfte (ausl gesamt : Nat) : Bool :=
  decide (0 < gesamt ∧ gesamt ≤ 2 * ausl)

/-- Die Staatsangehörigkeit einer natürlichen Person (§ 2 Abs 7 lit a, § 3 Abs 1 und 3). -/
inductive Staatsangehoerigkeit where
  /-- Österreichische Staatsbürgerschaft: nicht Ausländer (§ 2 Abs 7 lit a). -/
  | oesterreich
  /-- Staatsangehöriger eines anderen EU-Mitgliedstaates oder EWR-Vertragsstaates (§ 3 Abs 1). -/
  | euEwr
  /-- Sonstige Staatsangehörigkeit. `artikel50Euv`: die Person hat einen Aufenthaltstitel „Artikel 50 EUV“ nach § 8 Abs 1 Z 13 NAG
      (§ 3 Abs 1, Tatsache). `gleichstellungSonst`: Wertung, ob sich die Gleichstellung „in sonstiger Weise aus dem Unionsrecht oder aus
      staatsvertraglichen Verpflichtungen“ ergibt (§ 3 Abs 3). -/
  | sonstige (artikel50Euv : Bool) (gleichstellungSonst : Wertung)
  deriving DecidableEq, Repr

/-- Angaben zur Gleichstellung eines Verbandes (§ 3 Abs 2 und 3). -/
structure Gleichstellungsangaben where
  /-- § 3 Abs 2 Eingangssatz: nach dem Recht eines EU- oder EWR-Staats gegründet und satzungsmäßiger Sitz, Hauptverwaltung oder
      Hauptniederlassung in einem dieser Staaten (Tatsache). -/
  euEwrGruendungUndSitz : Bool
  /-- § 3 Abs 2: Der Rechtserwerb erfolgt in Ausübung der Niederlassungs-, Dienstleistungs- oder Kapitalverkehrsfreiheit (Wertung). -/
  freiheit : Wertung := .offen
  /-- § 3 Abs 3: Gleichstellung „in sonstiger Weise“ aus Unionsrecht oder Staatsverträgen (Wertung). -/
  gleichstellungSonst : Wertung := .offen
  deriving DecidableEq, Repr

/-- Der Erwerber eines Rechts (§ 2 Abs 7). Alle Zahlen sind Pflichtfelder (keine stillen Voreinstellungen). -/
inductive Erwerber where
  /-- lit a: natürliche Person -/
  | natuerlichePerson (staat : Staatsangehoerigkeit)
  /-- lit b: juristische Person; `ausl` von `gesamt` Anteilen am Gesellschaftskapital gehören Ausländern. -/
  | juristischePerson (sitzImAusland : Bool) (ausl gesamt : Nat) (g : Gleichstellungsangaben)
  /-- lit c: eingetragene Personengesellschaft; Gesellschafter (Köpfe) und Gesellschaftsvermögen. -/
  | personengesellschaft (sitzImAusland : Bool) (auslGesellschafter gesellschafter : Nat) (auslVermoegen vermoegen : Nat)
      (g : Gleichstellungsangaben)
  /-- lit d: Stiftung oder Fonds; Vermögen und Erträgnisse nach dem Stiftungs- bzw. Fondszweck. Lesart: bei Sitz im Ausland lit b. -/
  | stiftungOderFonds (sitzImAusland : Bool) (auslVermoegen vermoegen : Nat) (auslErtraege ertraege : Nat)
      (g : Gleichstellungsangaben)
  /-- lit e: Verein; Mitglieder (Köpfe). Lesart: bei Sitz im Ausland lit b. -/
  | verein (sitzImAusland : Bool) (auslMitglieder mitglieder : Nat) (g : Gleichstellungsangaben)
  deriving DecidableEq, Repr

/-- § 2 Abs 7 lit a bis e: Ist der Erwerber Ausländer (noch ohne die Gleichstellung nach § 3)? -/
def istAuslaender : Erwerber → Bool
  | .natuerlichePerson s => decide (s ≠ .oesterreich)
  | .juristischePerson sitz a g _ => sitz || mindestensHaelfte a g
  | .personengesellschaft sitz ag gs av v _ => sitz || mindestensHaelfte ag gs || mindestensHaelfte av v
  | .stiftungOderFonds sitz av v ae e _ => sitz || mindestensHaelfte av v || mindestensHaelfte ae e
  | .verein sitz am m _ => sitz || mindestensHaelfte am m

/-- § 3 Abs 2 und 3 für einen Verband: gleichgestellt, wenn die Gründung und der Sitz nach Abs 2 vorliegen **und** der Rechtserwerb in Ausübung
    einer Freiheit erfolgt, oder wenn sich das sonst aus Unionsrecht oder Staatsverträgen ergibt (Abs 3). Kleene-Verknüpfung. -/
def Gleichstellungsangaben.gleichgestellt (g : Gleichstellungsangaben) : Wertung :=
  Wertung.oder (Wertung.und (Wertung.ofBool g.euEwrGruendungUndSitz) g.freiheit) g.gleichstellungSonst

/-- § 3 Abs 1 und 3 für eine natürliche Person: EU- oder EWR-Staatsangehörige und Inhaber eines Titels „Artikel 50 EUV“ sind gleichgestellt,
    sonst entscheidet die Wertung nach Abs 3; Österreicher brauchen keine Gleichstellung (ihr Wert ist `ja`, die Frage stellt sich nicht). -/
def gleichgestelltPerson : Staatsangehoerigkeit → Wertung
  | .oesterreich => .ja
  | .euEwr => .ja
  | .sonstige titel w => Wertung.oder (Wertung.ofBool titel) w

/-- **Gilt für den Erwerb der 4. Abschnitt (Rechtserwerbe durch Ausländer)?** `ja`, wenn der Erwerber Ausländer nach § 2 Abs 7 und nicht nach § 3
    gleichgestellt ist; `nein`, wenn er kein Ausländer oder gleichgestellt ist; `offen`, wenn es an einer offenen Wertung nach § 3 hängt. -/
def unterliegtAuslaenderrecht (e : Erwerber) : Wertung :=
  if istAuslaender e then
    Wertung.nicht (match e with
      | .natuerlichePerson s => gleichgestelltPerson s
      | .juristischePerson _ _ _ g => g.gleichgestellt
      | .personengesellschaft _ _ _ _ _ g => g.gleichgestellt
      | .stiftungOderFonds _ _ _ _ _ g => g.gleichgestellt
      | .verein _ _ _ g => g.gleichgestellt)
  else .nein

/-! ## Sätze -/

/-- § 2 Abs 7: Grenze „mindestens zur Hälfte“ beidseitig: 2 von 4 und 3 von 5 genügen, 1 von 4 und 2 von 5 nicht, 0 von 0 nicht. -/
theorem haelfte_grenze :
    mindestensHaelfte 2 4 = true ∧ mindestensHaelfte 1 4 = false ∧ mindestensHaelfte 3 5 = true ∧
    mindestensHaelfte 2 5 = false ∧ mindestensHaelfte 0 0 = false := by decide

/-- Monotonie: Je mehr ausländischer Anteil, desto eher „mindestens zur Hälfte“ (für jede Gesamtzahl). -/
theorem haelfte_mono (a a' g : Nat) (h : a ≤ a') (hm : mindestensHaelfte a g = true) :
    mindestensHaelfte a' g = true := by
  simp only [mindestensHaelfte, decide_eq_true_eq] at *
  omega

/-- Österreichische Staatsbürger sind nie Ausländer und unterliegen nie dem Ausländerrecht (§ 2 Abs 7 lit a). -/
theorem oesterreicher_nie :
    istAuslaender (.natuerlichePerson .oesterreich) = false ∧
    unterliegtAuslaenderrecht (.natuerlichePerson .oesterreich) = .nein := by decide

/-- § 2 Abs 7 lit a und § 3 Abs 1: Der EU- oder EWR-Bürger ist Ausländer (lit a), aber nach § 3 Abs 1 gleichgestellt: Das Ausländerrecht gilt für
    ihn nicht. -/
theorem eu_buerger_ist_auslaender_aber_gleichgestellt :
    istAuslaender (.natuerlichePerson .euEwr) = true ∧
    unterliegtAuslaenderrecht (.natuerlichePerson .euEwr) = .nein := by decide

/-- § 3 Abs 1: Der Titel „Artikel 50 EUV“ stellt gleich, wie auch immer die Wertung zu Abs 3 ausgeht (feststehend schlägt offen). -/
theorem artikel50_unabhaengig_von_wertung (w : Wertung) :
    unterliegtAuslaenderrecht (.natuerlichePerson (.sonstige true w)) = .nein := by
  cases w <;> decide

/-- § 3 Abs 3: Für den Drittstaatsangehörigen ohne Titel hängt alles an der Wertung: `nein` zur Gleichstellung heißt, das Ausländerrecht gilt;
    `ja` heißt, es gilt nicht; `offen` bleibt `offen`. -/
theorem drittstaat_wertung_entscheidet :
    unterliegtAuslaenderrecht (.natuerlichePerson (.sonstige false .nein)) = .ja ∧
    unterliegtAuslaenderrecht (.natuerlichePerson (.sonstige false .ja)) = .nein ∧
    unterliegtAuslaenderrecht (.natuerlichePerson (.sonstige false .offen)) = .offen := by decide

/-- **Satz zur Rechtsprechung (Anwendung; VwGH 29. 1. 2026, Ra 2024/11/0163):** Der drittstaatsangehörige Ehegatte einer Österreicherin ist nach der Richtlinie
    2004/38/EG nicht nach § 3 Abs 3 gleichgestellt; das Modell trägt das als Wertung `nein` ein, und der 4. Abschnitt gilt für ihn. Das ist
    der Befund des Gerichts für den entschiedenen Sachverhalt (Anwendung auf andere Gleichstellungsquellen offen). -/
theorem ehegatte_einer_oesterreicherin_nicht_gleichgestellt :
    unterliegtAuslaenderrecht (.natuerlichePerson (.sonstige false .nein)) = .ja := by decide

/-- § 2 Abs 7 lit b: Eine inländische GmbH, deren Stammkapital zur Hälfte (50 von 100 Anteilen) Ausländern gehört, ist Ausländer; bei 49 von 100
    nicht. Ohne Gleichstellung gilt das Ausländerrecht. -/
theorem gmbh_haelfte_beidseitig :
    let g : Gleichstellungsangaben := { euEwrGruendungUndSitz := false, freiheit := .nein, gleichstellungSonst := .nein }
    istAuslaender (.juristischePerson false 50 100 g) = true ∧
    unterliegtAuslaenderrecht (.juristischePerson false 50 100 g) = .ja ∧
    istAuslaender (.juristischePerson false 49 100 g) = false ∧
    unterliegtAuslaenderrecht (.juristischePerson false 49 100 g) = .nein := by decide

/-- § 2 Abs 7 lit c: Eine Personengesellschaft mit inländischem Sitz ist schon Ausländer, wenn nur das Gesellschaftsvermögen zur Hälfte
    Ausländern gehört, auch wenn die Gesellschafter mehrheitlich Österreicher sind (die drei Tatbestände stehen mit „oder“). -/
theorem personengesellschaft_vermoegen_genuegt :
    let g : Gleichstellungsangaben := { euEwrGruendungUndSitz := false, freiheit := .nein, gleichstellungSonst := .nein }
    istAuslaender (.personengesellschaft false 1 4 50 100 g) = true := by decide

/-- § 3 Abs 2: Eine Gesellschaft mit Gründung und Sitz in der EU, die in Ausübung der Niederlassungsfreiheit erwirbt, ist gleichgestellt (Ausländerrecht
    gilt nicht); bleibt die Ausübung einer Freiheit offen, bleibt auch das Ergebnis offen. -/
theorem verband_freiheit :
    let g : Gleichstellungsangaben := { euEwrGruendungUndSitz := true, freiheit := .ja, gleichstellungSonst := .nein }
    let h : Gleichstellungsangaben := { g with freiheit := .offen }
    unterliegtAuslaenderrecht (.juristischePerson true 1 1 g) = .nein ∧
    unterliegtAuslaenderrecht (.juristischePerson true 1 1 h) = .offen := by decide

/-- **Satz zur Rechtsprechung (VfGH 18. 6. 2019, G 216/2018; entfaltet § 3 Abs 2):** Bei einer EU- oder EWR-Gesellschaft, die in Ausübung einer Grundfreiheit erwirbt, spielt der Anteil der
    Drittstaatsangehörigen keine Rolle: Für jeden ausländischen Anteil und jede Gesamtzahl gilt das Ausländerrecht nicht. -/
theorem eu_verband_beteiligung_egal (ausl gesamt : Nat) :
    let g : Gleichstellungsangaben := { euEwrGruendungUndSitz := true, freiheit := .ja, gleichstellungSonst := .nein }
    unterliegtAuslaenderrecht (.juristischePerson true ausl gesamt g) = .nein := by
  simp [unterliegtAuslaenderrecht, istAuslaender, Gleichstellungsangaben.gleichgestellt, Wertung.oder, Wertung.und,
    Wertung.ofBool, Wertung.nicht]

/-- **Satz zur Rechtsprechung (VfGH 18. 6. 2019, G 299/2018; entfaltet § 3 Abs 2):** Bei einem Verein aus dem EU- oder EWR-Ausland, der in Ausübung einer Grundfreiheit erwirbt, kommt es auf die
    Staatsangehörigkeit der Mitglieder nicht an (für jede Mitgliederzahl). -/
theorem eu_verein_mitglieder_egal (ausl mitglieder : Nat) :
    let g : Gleichstellungsangaben := { euEwrGruendungUndSitz := true, freiheit := .ja, gleichstellungSonst := .nein }
    unterliegtAuslaenderrecht (.verein true ausl mitglieder g) = .nein := by
  simp [unterliegtAuslaenderrecht, istAuslaender, Gleichstellungsangaben.gleichgestellt, Wertung.oder, Wertung.und,
    Wertung.ofBool, Wertung.nicht]

/-- § 2 Abs 7 lit c bis e: Personengesellschaft (Gesellschafter 2 von 4 ja, 1 von 4 nein, wenn auch das Vermögen unter der Hälfte liegt), Stiftung (Erträgnisse 1 von 2), Verein (50 von 100 ja,
    49 von 100 nein); Verband mit Sitz im Ausland, aber ohne Gründung nach EU- oder EWR-Recht: Ausländerrecht gilt; Gleichstellung nach Abs 3 für den Verband wirkt. -/
theorem verbaende_beispiele :
    let g : Gleichstellungsangaben := { euEwrGruendungUndSitz := false, freiheit := .nein, gleichstellungSonst := .nein }
    istAuslaender (.personengesellschaft false 2 4 0 100 g) = true ∧ istAuslaender (.personengesellschaft false 1 4 49 100 g) = false ∧
    istAuslaender (.stiftungOderFonds false 0 100 1 2 g) = true ∧ istAuslaender (.stiftungOderFonds false 49 100 0 2 g) = false ∧
    istAuslaender (.verein false 50 100 g) = true ∧ istAuslaender (.verein false 49 100 g) = false ∧
    unterliegtAuslaenderrecht (.juristischePerson true 0 100 g) = .ja ∧
    unterliegtAuslaenderrecht (.juristischePerson true 0 100 { g with gleichstellungSonst := .ja }) = .nein ∧
    unterliegtAuslaenderrecht (.juristischePerson true 0 100 { g with gleichstellungSonst := .offen }) = .offen := by decide

/-- Nicht-Leerheit: Jeder Ausgang von `unterliegtAuslaenderrecht` kommt vor (`ja`, `nein`, `offen`). -/
theorem ausgaenge_erreichbar :
    unterliegtAuslaenderrecht (.natuerlichePerson (.sonstige false .nein)) = .ja ∧
    unterliegtAuslaenderrecht (.natuerlichePerson .oesterreich) = .nein ∧
    unterliegtAuslaenderrecht (.natuerlichePerson (.sonstige false .offen)) = .offen := by decide

end AustrianLawLean.TGVG.Erwerber
