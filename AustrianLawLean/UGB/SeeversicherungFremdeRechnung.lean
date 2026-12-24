import AustrianLawLean.Grundlagen.Wertung

/-!
# Seeversicherung: Nachweis, fremde Rechnung, Rechte an der Police (§§ 885 bis 890 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 885 (`NOR12022422`), § 886 (`NOR12022423`), § 887 (`NOR12022424`), § 888 (`NOR40120187`), § 889 (`NOR40120188`), § 890 (`NOR12022427`).

Laut RIS in Kraft seit 1. März 1939; eine frühere Fassung ist nicht gespeichert, das Modell nimmt kein Datum. **Geltung:** formell geltendes Recht, selten angewendet (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen; so angewendet in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w zu §§ 474 bis 480).

§ 888 und § 889 gelten in der Fassung mit ‚Insolvenzmasse‘; die frühere Fassung (‚Konkursmasse‘) wird nicht gerechnet. Den Nachweis selbst (§§ 882 bis 884) behandelt `SeeversicherungNachweis`.

**Lesarten.** ‚Police‘ ist die vom Versicherer ausgestellte Urkunde über den Vertrag, ‚fremde Rechnung‘ heißt: versichert wird das Interesse eines Dritten (Versicherter), Vertragspartner ist der Versicherungsnehmer. § 886 Abs 2 nennt nur ‚verfügen‘ und ‚gerichtlich geltend machen‘; ob der Versicherte Zahlung annehmen oder Rechte übertragen darf, ist dort nicht gesagt (‚nichtGeregelt‘). § 887 Abs 2 beschränkt den Versicherungsnehmer nur, wenn eine Police ausgestellt ist. Dass die Frage der Haftung gegenüber Dritten aus der Police ins bürgerliche Recht führt (§ 889 Abs 2), wird nicht gerechnet.

Zitate:
* **§ 885 UGB:**
  * § 885 Abs 1: „Eine Vereinbarung, durch die der Versicherte von dem Nachweise der im § 882 erwähnten Umstände oder eines Teiles dieser Umstände befreit wird, ist gültig, jedoch unbeschadet des Rechtes des Versicherers, das Gegenteil zu beweisen.“
  * § 885 Abs 2: „Die bei der Versicherung von Gütern getroffene Vereinbarung, daß das Konnossement nicht vorzulegen ist, befreit nur von dem Nachweise der Verladung.“
* **§ 886 UGB:**
  * § 886 Abs 1 Satz 1: „Bei der Versicherung für fremde Rechnung stehen die Rechte aus dem Versicherungsvertrage dem Versicherten zu.“
  * § 886 Abs 1 Satz 2: „Die Aushändigung einer Police kann jedoch nur der Versicherungsnehmer verlangen.“
  * § 886 Abs 2: „Der Versicherte kann ohne Zustimmung des Versicherungsnehmers über seine Rechte nur verfügen und diese Rechte nur gerichtlich geltend machen, wenn er im Besitze einer Police ist.“
* **§ 887 UGB:**
  * § 887 Abs 1: „Der Versicherungsnehmer kann über die Rechte, welche dem Versicherten aus dem Versicherungsvertrage zustehen, im eigenen Namen verfügen.“
  * § 887 Abs 2: „Ist eine Police ausgestellt, so ist der Versicherungsnehmer ohne Zustimmung des Versicherten zur Annahme der Zahlung sowie zur Übertragung der Rechte des Versicherten nur befugt, wenn er im Besitze der Police ist.“
  * § 887 Abs 3: „Der Versicherer ist zur Zahlung an den Versicherungsnehmer nur verpflichtet, wenn dieser ihm gegenüber nachweist, daß der Versicherte seine Zustimmung zu der Versicherung erteilt hat.“
* **§ 888 UGB:**
  * § 888 Satz 1: „Der Versicherungsnehmer ist nicht verpflichtet, die Police dem Versicherten oder den Gläubigern oder der Insolvenzmasse des Versicherten auszuliefern, bevor er wegen der gegen den Versicherten in bezug auf den versicherten Gegenstand ihm zustehenden Ansprüche befriedigt ist.“
  * § 888 Satz 2: „Im Falle eines Schadens kann der Versicherungsnehmer sich wegen dieser Ansprüche aus der Forderung, welche gegen den Versicherer begründet ist, und nach Einziehung der Versicherungsgelder aus den letzteren vorzugsweise vor dem Versicherten und vor dessen Gläubigern befriedigen.“
* **§ 889 UGB:**
  * § 889 Abs 1: „Der Versicherer macht sich dem Versicherungsnehmer verantwortlich, wenn er, während sich dieser noch im Besitze der Police befindet, durch Zahlungen, die er dem Versicherten oder den Gläubigern oder der Insolvenzmasse des Versicherten leistet, oder durch Verträge, die er mit ihnen schließt, das im § 888 bezeichnete Recht des Versicherungsnehmers beeinträchtigt.“
  * § 889 Abs 2: „Inwiefern sich der Versicherer einem Dritten, welchem Rechte aus der Police eingeräumt sind, dadurch verantwortlich macht, daß er über diese Rechte Verträge schließt oder Versicherungsgelder zahlt, ohne sich die Police zurückgeben zu lassen oder sie mit der erforderlichen Bemerkung zu versehen, bestimmt sich nach den Vorschriften des bürgerlichen Rechtes.“
* **§ 890 UGB:**
  * § 890: „Der Versicherer kann gegen die Entschädigungsforderung eine Forderung, die ihm gegen den Versicherungsnehmer zusteht, insoweit aufrechnen, als sie auf der für den Versicherten genommenen Versicherung beruht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur): je ‚UGB §N‘ und ‚HGB §N‘ (Justiz, Rechtssätze) für §§ 885 bis 890: 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Seeversicherung‘ 0 Rechtssätze und 2 Entscheidungstexte der Justiz (OGH 6Ob590/88 und 1Ob517/52), VwGH und VfGH 0; ‚Ristorno‘ und ‚Seeversicherungspolizze‘ 0; ‚Transportversicherung‘ 33 Rechtssätze und 120 Entscheidungstexte der Justiz, 12 des VwGH, 2 des VfGH (Land- und Binnenverkehr, nicht zur Seeversicherung durchgesehen). Zu §§ 885 bis 890 nichts. OGH 6Ob590/88 (30. 11. 1989): »Die Vorschriften des Versicherungsvertragsgesetzes sind nach dessen § 186 auf die Seeversicherung nicht anzuwenden.«

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 886 Abs 2 spricht vom ‚Besitze einer Police‘, sagt aber nicht, wann mehrere Ausfertigungen genügen.

## Befunde

* **Befund:** Wer für jemand anderen versichert, ist nur der Vertragspartner; die Rechte hat der Versicherte. Ohne dessen Zustimmung bzw. ohne die Police kann keiner der beiden alles (`versicherter_886`, `versicherungsnehmer_887`).
* **Befund:** Eine Abrede, die den Nachweis erlässt, schützt nicht vor dem Gegenbeweis des Versicherers (`nachweis_885`).
* **Befund:** Der Versicherungsnehmer darf die Police zurückhalten, bis er das bekommen hat, was ihm der Versicherte wegen der versicherten Sache schuldet, und nimmt sich im Schadensfall dieses Geld zuerst (`vorzug_888`, `vorzug_und_rest`); zahlt der Versicherer trotzdem an andere, haftet er ihm (`versicherer_889`).

**Annahmen:** Die Wertungen ‚beeinträchtigt‘ und ‚Gegenteil bewiesen‘ sind Eingaben. Beträge in Cent.

## Nicht modelliert

* @nicht-modelliert 10001702/p889/abs2: Verweis in das bürgerliche Recht (Haftung gegenüber Dritten aus der Police).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 885 bis 890 UGB (Seeversicherung für fremde Rechnung: Nachweis, Police, Zahlung, Aufrechnung) | `nachweis_885`, `versicherter_886`, `versicherungsnehmer_887`, `nachweis_887`, `vorzug_888`, `vorzug_und_rest`, `versicherer_889`, `aufrechnung_890`

namespace AustrianLawLean.UGB.SeeversicherungFremdeRechnung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Nachweis (§ 885) -/

/-- Die Umstände des § 882, deren Nachweis die Vereinbarung erlassen kann. -/
inductive Umstand where
  | interesse
  | seegefahr
  | unfall
  | schadenUndUmfang
  /-- Vorlage des Konnossements (§ 884): sie belegt die Verladung und, je nach Lage, auch das Interesse. -/
  | verladung
  deriving DecidableEq, Repr

/-- Welche Nachweise eine Vereinbarung erlässt. -/
inductive Befreiung where
  /-- Erlass des Nachweises bestimmter Umstände des § 882 (ganz oder teilweise). -/
  | umstaende (erlassen : List Umstand)
  /-- Güterversicherung: das Konnossement ist nicht vorzulegen. -/
  | konnossementNichtVorzulegen
  deriving DecidableEq, Repr

/-- § 885 Abs 2: Welche Umstände sind durch die Vereinbarung erlassen? Die Abrede über das Konnossement erlässt nur den Nachweis der Verladung.

@key 10001702/p885/abs2 -/
def erlassen (b : Befreiung) (u : Umstand) : Bool :=
  match b with
  | .umstaende l => l.contains u
  | .konnossementNichtVorzulegen => u == .verladung

/-- Ergebnis zum Nachweis eines Umstands. -/
inductive Nachweislage where
  /-- Der Versicherte muss den Umstand beweisen. -/
  | vomVersichertenZuBeweisen
  /-- Erlassen und kein Gegenbeweis: der Nachweis ist nicht zu erbringen. -/
  | ohneNachweis
  /-- Erlassen, aber der Versicherer hat das Gegenteil bewiesen. -/
  | widerlegt
  | offen
  deriving DecidableEq, Repr

/-- § 885: Die Vereinbarung ist gültig, das Recht des Versicherers auf den Gegenbeweis bleibt.

@key 10001702/p885/abs1 -/
def nachweislage (b : Befreiung) (u : Umstand) (gegenteilBewiesen : Wertung) : Nachweislage :=
  if erlassen b u then
    match gegenteilBewiesen with
    | .ja => .widerlegt
    | .nein => .ohneNachweis
    | .offen => .offen
  else .vomVersichertenZuBeweisen

/-! ## Versicherung für fremde Rechnung (§§ 886, 887) -/

inductive Person where
  | versicherter
  | versicherungsnehmer
  deriving DecidableEq, Repr

inductive Befugnis where
  | policeVerlangen
  | verfuegen
  | gerichtlichGeltendMachen
  | zahlungAnnehmen
  | rechteUebertragen
  deriving DecidableEq, Repr

/-- Lage: ob eine Police ausgestellt ist, ob der Handelnde sie besitzt, ob der jeweils andere zustimmt. -/
structure Lage where
  policeAusgestellt : Bool
  besitztPolice : Bool
  andererStimmtZu : Bool
  deriving DecidableEq, Repr

inductive Antwort where
  | darf
  | darfNicht
  /-- Die §§ 886, 887 sagen dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Wer darf was? Die Rechte aus dem Vertrag stehen dem Versicherten zu (§ 886 Abs 1 Satz 1), darum darf er darüber verfügen und klagen, sobald § 886 Abs 2 nicht sperrt. Versicherter: Police nur der Versicherungsnehmer (§ 886 Abs 1 Satz 2); Verfügung und Klage ohne Zustimmung nur mit Police (§ 886 Abs 2); Zahlungsannahme und Übertragung regelt die Stelle für ihn nicht. Versicherungsnehmer: verfügt im eigenen Namen (§ 887 Abs 1); ist eine Police ausgestellt, nimmt er ohne Zustimmung Zahlung nur mit Police an und überträgt nur dann (§ 887 Abs 2); Klage nicht geregelt.

@key 10001702/p886/abs1/satz1
@key 10001702/p886/abs1/satz2
@key 10001702/p886/abs2
@key 10001702/p887/abs1
@key 10001702/p887/abs2 -/
def befugnis (p : Person) (b : Befugnis) (l : Lage) : Antwort :=
  match p, b with
  | .versicherter, .policeVerlangen => .darfNicht
  | .versicherungsnehmer, .policeVerlangen => .darf
  | .versicherter, .verfuegen | .versicherter, .gerichtlichGeltendMachen =>
      if l.andererStimmtZu || (l.policeAusgestellt && l.besitztPolice) then .darf else .darfNicht
  | .versicherter, _ => .nichtGeregelt
  | .versicherungsnehmer, .verfuegen => .darf
  | .versicherungsnehmer, .gerichtlichGeltendMachen => .nichtGeregelt
  | .versicherungsnehmer, .zahlungAnnehmen =>
      if l.policeAusgestellt then
        (if l.andererStimmtZu || l.besitztPolice then .darf else .darfNicht)
      else .nichtGeregelt
  | .versicherungsnehmer, .rechteUebertragen =>
      if l.policeAusgestellt && !l.andererStimmtZu && !l.besitztPolice then .darfNicht else .darf

/-- Zahlungspflicht des Versicherers gegenüber dem Versicherungsnehmer. -/
inductive Zahlungspflicht where
  | keinePflicht
  /-- Der Absatz schließt die Pflicht nicht aus, begründet sie aber nicht allein. -/
  | nichtDurchDiesenAbsatzBestimmt
  deriving DecidableEq, Repr

/-- § 887 Abs 3: Der Versicherer muss an den Versicherungsnehmer nur zahlen, wenn dieser ihm die Zustimmung des Versicherten zur Versicherung nachweist.

@key 10001702/p887/abs3 -/
def zahlungspflichtAnVN (zustimmungZurVersicherungNachgewiesen : Bool) : Zahlungspflicht :=
  if zustimmungZurVersicherungNachgewiesen then .nichtDurchDiesenAbsatzBestimmt else .keinePflicht

/-! ## Rechte des Versicherungsnehmers an Police und Entschädigung (§§ 888 bis 890) -/

/-- An wen der Versicherungsnehmer die Police nicht ausliefern muss. -/
inductive Empfaenger where
  | versicherter
  | glaeubiger
  | insolvenzmasse
  | anderer
  deriving DecidableEq, Repr

/-- Offene Ansprüche gegen den Versicherten in bezug auf den versicherten Gegenstand, in Cent. -/
def offenCent (anspruchCent befriedigtCent : Nat) : Nat := anspruchCent - befriedigtCent

inductive Herausgabe where
  /-- Er muss die Police nicht ausliefern. -/
  | darfZurueckbehalten
  /-- Kein Recht nach § 888; ob er ausliefern muss, sagt die Stelle nicht. -/
  | keinZurueckbehaltungsrecht
  deriving DecidableEq, Repr

/-- § 888 Satz 1: Zurückbehaltung der Police gegen Versicherten, Gläubiger und Insolvenzmasse bis zur Befriedigung der Ansprüche in bezug auf den versicherten Gegenstand.

@key 10001702/p888/t1/satz1 -/
def policeHerausgabe (an : Empfaenger) (anspruchInBezugAufGegenstandCent befriedigtCent : Nat) : Herausgabe :=
  if an ≠ .anderer ∧ 0 < offenCent anspruchInBezugAufGegenstandCent befriedigtCent then .darfZurueckbehalten
  else .keinZurueckbehaltungsrecht

/-- § 888 Satz 2: Was der Versicherungsnehmer sich im Schadensfall vorweg nehmen kann: höchstens die offenen Ansprüche, höchstens die Entschädigung.

@key 10001702/p888/t1/satz2 -/
def vorzugCent (anspruchInBezugAufGegenstandCent befriedigtCent entschaedigungCent : Nat) : Nat :=
  min (offenCent anspruchInBezugAufGegenstandCent befriedigtCent) entschaedigungCent

/-- § 888 Satz 2: Der Rest für den Versicherten und dessen Gläubiger. -/
def restCent (anspruchInBezugAufGegenstandCent befriedigtCent entschaedigungCent : Nat) : Nat :=
  entschaedigungCent - vorzugCent anspruchInBezugAufGegenstandCent befriedigtCent entschaedigungCent

inductive Handlung where
  | zahlung
  | vertrag
  | andere
  deriving DecidableEq, Repr

inductive Verantwortung where
  | verantwortlich
  | nichtNach889Abs1
  | offen
  deriving DecidableEq, Repr

/-- § 889 Abs 1: Der Versicherer haftet, wenn er bei Besitz der Police des Versicherungsnehmers durch Zahlung an oder Vertrag mit Versichertem, Gläubigern oder Insolvenzmasse dessen Recht aus § 888 beeinträchtigt.

@key 10001702/p889/abs1 -/
def verantwortung (vnBesitztPolice : Bool) (h : Handlung) (an : Empfaenger) (beeintraechtigt : Wertung) : Verantwortung :=
  if vnBesitztPolice && decide (h ≠ .andere) && decide (an ≠ .anderer) then
    match beeintraechtigt with
    | .ja => .verantwortlich
    | .nein => .nichtNach889Abs1
    | .offen => .offen
  else .nichtNach889Abs1

/-- § 890: Aufrechnen kann der Versicherer eine Forderung gegen den Versicherungsnehmer nur, soweit sie auf der für den Versicherten genommenen Versicherung beruht, und nie über die Entschädigungsforderung hinaus.

@key 10001702/p890/t1 -/
def aufrechenbarCent (forderungGegenVNCent davonAusDieserVersicherungCent entschaedigungCent : Nat) : Nat :=
  min (min davonAusDieserVersicherungCent forderungGegenVNCent) entschaedigungCent

/-! ## Sätze -/

/-- **Befund (§ 885):** Die Abrede erlässt den Nachweis, der Gegenbeweis bleibt; die Konnossementsabrede erlässt nur die Verladung. -/
theorem nachweis_885 :
    nachweislage (.umstaende [.unfall]) .unfall .nein = .ohneNachweis ∧
      nachweislage (.umstaende [.unfall]) .unfall .ja = .widerlegt ∧
      nachweislage (.umstaende [.unfall]) .unfall .offen = .offen ∧
      nachweislage (.umstaende [.unfall]) .interesse .nein = .vomVersichertenZuBeweisen ∧
      nachweislage .konnossementNichtVorzulegen .verladung .nein = .ohneNachweis ∧
      nachweislage .konnossementNichtVorzulegen .verladung .ja = .widerlegt ∧
      nachweislage .konnossementNichtVorzulegen .seegefahr .nein = .vomVersichertenZuBeweisen ∧
      nachweislage .konnossementNichtVorzulegen .schadenUndUmfang .nein = .vomVersichertenZuBeweisen := by decide

/-- **Befund (§§ 886, 887):** Der Versicherte hat die Rechte, braucht aber ohne Zustimmung die Police, um zu verfügen oder zu klagen; die Police verlangen kann nur der Versicherungsnehmer. -/
theorem versicherter_886 :
      befugnis .versicherter .policeVerlangen ⟨true, true, true⟩ = .darfNicht ∧
      befugnis .versicherungsnehmer .policeVerlangen ⟨false, false, false⟩ = .darf ∧
      befugnis .versicherter .verfuegen ⟨true, false, false⟩ = .darfNicht ∧
      befugnis .versicherter .gerichtlichGeltendMachen ⟨true, false, false⟩ = .darfNicht ∧
      befugnis .versicherter .verfuegen ⟨true, true, false⟩ = .darf ∧
      befugnis .versicherter .gerichtlichGeltendMachen ⟨true, false, true⟩ = .darf ∧
      befugnis .versicherter .verfuegen ⟨false, false, false⟩ = .darfNicht ∧
      befugnis .versicherter .zahlungAnnehmen ⟨true, true, true⟩ = .nichtGeregelt ∧
      befugnis .versicherter .rechteUebertragen ⟨true, true, true⟩ = .nichtGeregelt := by decide

/-- **Befund (§ 887):** Der Versicherungsnehmer verfügt im eigenen Namen; bei ausgestellter Police braucht er ohne Zustimmung den Besitz, um Zahlung anzunehmen oder zu übertragen. -/
theorem versicherungsnehmer_887 :
    befugnis .versicherungsnehmer .verfuegen ⟨true, false, false⟩ = .darf ∧
      befugnis .versicherungsnehmer .zahlungAnnehmen ⟨true, false, false⟩ = .darfNicht ∧
      befugnis .versicherungsnehmer .zahlungAnnehmen ⟨true, true, false⟩ = .darf ∧
      befugnis .versicherungsnehmer .zahlungAnnehmen ⟨true, false, true⟩ = .darf ∧
      befugnis .versicherungsnehmer .zahlungAnnehmen ⟨false, false, true⟩ = .nichtGeregelt ∧
      befugnis .versicherungsnehmer .rechteUebertragen ⟨true, false, false⟩ = .darfNicht ∧
      befugnis .versicherungsnehmer .rechteUebertragen ⟨true, true, false⟩ = .darf ∧
      befugnis .versicherungsnehmer .rechteUebertragen ⟨true, false, true⟩ = .darf ∧
      befugnis .versicherungsnehmer .rechteUebertragen ⟨false, false, false⟩ = .darf ∧
      befugnis .versicherungsnehmer .gerichtlichGeltendMachen ⟨true, true, true⟩ = .nichtGeregelt := by decide

/-- **Befund (§ 887 Abs 3):** Ohne Nachweis der Zustimmung muss der Versicherer nicht an den Versicherungsnehmer zahlen. -/
theorem nachweis_887 :
    zahlungspflichtAnVN false = .keinePflicht ∧ zahlungspflichtAnVN true = .nichtDurchDiesenAbsatzBestimmt := by decide

/-- **Befund (§ 888):** Zurückbehalten darf er die Police bis zur Befriedigung; im Schadensfall nimmt er vorweg höchstens das Offene, höchstens die Entschädigung. -/
theorem vorzug_888 :
    policeHerausgabe .versicherter 1000 999 = .darfZurueckbehalten ∧
      policeHerausgabe .glaeubiger 1000 999 = .darfZurueckbehalten ∧
      policeHerausgabe .insolvenzmasse 1000 1000 = .keinZurueckbehaltungsrecht ∧
      policeHerausgabe .anderer 1000 0 = .keinZurueckbehaltungsrecht ∧
      vorzugCent 1000 200 5000 = 800 ∧ restCent 1000 200 5000 = 4200 ∧
      vorzugCent 1000 200 500 = 500 ∧ restCent 1000 200 500 = 0 ∧
      vorzugCent 1000 1000 500 = 0 := by decide

/-- **Befund (§ 888 Satz 2):** Vorzug und Rest ergeben zusammen die Entschädigung. -/
theorem vorzug_und_rest (a b e : Nat) : vorzugCent a b e + restCent a b e = e := by
  unfold restCent vorzugCent
  have := Nat.min_le_right (offenCent a b) e
  omega

/-- **Befund (§ 889 Abs 1):** Verantwortlich ist der Versicherer nur, solange der Versicherungsnehmer die Police noch besitzt. -/
theorem versicherer_889 :
    verantwortung true .zahlung .versicherter .ja = .verantwortlich ∧
      verantwortung true .vertrag .insolvenzmasse .ja = .verantwortlich ∧
      verantwortung true .vertrag .glaeubiger .nein = .nichtNach889Abs1 ∧
      verantwortung true .zahlung .versicherter .offen = .offen ∧
      verantwortung false .zahlung .versicherter .ja = .nichtNach889Abs1 ∧
      verantwortung true .andere .versicherter .ja = .nichtNach889Abs1 ∧
      verantwortung true .zahlung .anderer .ja = .nichtNach889Abs1 := by decide

/-- **Befund (§ 890):** Aufgerechnet wird nur der Teil aus dieser Versicherung und nie über die Entschädigung. -/
theorem aufrechnung_890 :
    aufrechenbarCent 1000 300 5000 = 300 ∧ aufrechenbarCent 1000 300 200 = 200 ∧
      aufrechenbarCent 100 300 5000 = 100 ∧ aufrechenbarCent 1000 0 5000 = 0 := by decide

end AustrianLawLean.UGB.SeeversicherungFremdeRechnung
