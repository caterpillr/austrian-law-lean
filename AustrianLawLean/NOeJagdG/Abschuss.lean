import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# NÖ Jagdgesetz 1974: Abschussplan, Abschussverfügung und Abschussliste (§§ 80 bis 84, 135)

Fassung: RIS, Landesrecht Niederösterreich, NÖ Jagdgesetz 1974, Gesetzesnummer 20000559, abgefragt am 27. Dezember 2026:
§ 74 (`LNO40085786`), § 80 (`LNO40035305`), § 81 (`LNO40082437`), § 82 (`LNO40003943`), § 83 (`LNO40085795`), § 84 (`LNO40082440`), § 135 (`LNO40085859`).

Zitate:
* **§ 81 Abs 1:** „Jeder Jagdausübungsberechtigte ist verpflichtet für - Schalenwild – mit Ausnahme von Schwarzwild – alle drei Jahre (im
  ersten, vierten und siebten Jahr der Jagdperiode), - Auer- und Birkhahnen jährlich bis längstens 31. März den Abschussplan (§ 80) in ein
  elektronisches System, das der Landesjagdverband zu führen hat, einzutragen“
* **§ 81 Abs 11:** „Der vorgelegte Abschußplan gilt bei Schalenwild als Abschußverfügung, soferne die Bezirksverwaltungsbehörde den Parteien
  des Verfahrens nicht bis längstens 30. April eine Entscheidung über die Abschußverfügung zustellt.“
* **§ 81 Abs 12:** „Beginnt die Schußzeit einer Schalenwildart vor dem in Abs. 11 genannten Zeitpunkt, gilt im ersten, vierten und siebten
  Jahr einer Jagdperiode der nach Abs. 1 erster Punkt vorgelegte Abschußplan betreffend diese Schalenwildart als Abschußverfügung.“
* **§ 83 Abs 1:** „Der Abschuß von Auer- und Birkhahnen sowie von Schalenwild, mit Ausnahme des Schwarzwildes, ist nur aufgrund einer von
  der Bezirksverwaltungsbehörde getroffenen Abschußverfügung zulässig.“
* **§ 83 Abs 3 Z 1:** „kann der Abschuß über die in der Abschußverfügung festgesetzte Anzahl hinausgehen“
* **§ 83 Abs 3 Z 2:** „Bei Trophäenträgern kann anstelle des Abschusses in einer älteren Altersklasse der Abschuß in der jüngsten
  Altersklasse erfolgen.“
* **§ 74 Abs 1:** „Die Erlegung ist unverzüglich unter Darlegung der hiefür maßgebenden Gründe der Bezirksverwaltungsbehörde
  anzuzeigen.“
* **§ 83 Abs 5:** „Die Erlegung ist unverzüglich durch Anführung der hiefür maßgebenden Gründe der Bezirksverwaltungsbehörde
  anzuzeigen.“
* **§ 83 Abs 3:** „Jede Unterschreitung des verfügten Abschusses ist in der Abschußliste zu begründen.“
* **§ 83 Abs 3:** „Der Jagdausübungsberechtigte kann nur dann gemäß Z 1 abweichen, wenn zumindest ein Stück der jeweiligen Altersklasse
  oder des jeweiligen Geschlechts verfügt ist.“
* **§ 84 Abs 2:** „die einzelnen Abschüsse und die gefallenen Wildstücke des Schalenwildes unverzüglich“
* **§ 84 Abs 5:** „Die Abschussliste ist bis 15. Jänner des folgenden Jagdjahres in ein elektronisches System, das der Landesjagdverband zu
  führen hat, einzutragen“
* **§ 135 Abs 1 Z 16:** „die in der Abschussbewilligung oder in der Abschussverfügung festgesetzte Abschusszahl unbegründet überschreitet
  oder unbegründet unterschreitet (§ 83 Abs. 3);“
* **§ 135 Abs 2:** „sind mit einer Geldstrafe bis zu € 20.000“, „im Falle der Uneinbringlichkeit mit Freiheitsstrafe bis zu 6 Wochen zu
  bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH 23. 10. 2013, 2013/03/0071 (ECLI:AT:VWGH:2013:2013030071.X08): Die Abschussliste ist »die Grundlage für die Kontrolle der Einhaltung
der Abschussverfügung«. VwGH 1991, 91/19/0014 (ECLI:AT:VWGH:1991:1991190014.X01), zu § 135 Abs 1 Z 16 in der Fassung 6500-3: Scheint im
Abschussplan kein Abschuss der Wildart auf, ist das Erlegen nicht unter diese Ziffer zu fassen. Das Modell unterscheidet deshalb die
Überschreitung einer verfügten Zahl (`Verstoss.z16`) vom Abschuss ohne jede Verfügung (`Verstoss.ohneVerfuegung`, Verbot des § 83 Abs 1)
(**Anwendung** der zu einer früheren Fassung ergangenen Entscheidung).

VwGH 24. 3. 2015, Ra 2015/03/0021: Die Unterschreitung ist strafbar, wenn sie »unbegründet (also auch ohne hinreichende Begründung)«
bleibt.

VwGH 16. 1. 2018, Ra 2017/03/0100 (ECLI:AT:VWGH:2018:RA2017030100.L01), zu § 84 Abs 1 und 2, die weiter gelten: Die Eintragungen
müssen wahrheitsgemäß, vollständig und unverzüglich sein; »Wer die Liste nicht oder nicht ordnungsgemäß führt, begeht Übertretungen
nach § 135 Abs. 1 Z 29 erster und zweiter Fall NÖ JagdG 1974.« Die weiteren Rechtssätze (L02 bis L04) zur Vorlage der Liste an die
Behörde nach § 84 Abs 5 betreffen eine frühere Form; heute ist sie in ein elektronisches System einzutragen. Der Tatbestand der
Z 29 ist nicht gerechnet.

Abgefragt am 27. Dezember 2026 (VwGH, Rechtssätze): ‚JagdG NÖ 1974 §81‘ 16 Treffer, ‚§83‘ 11, ‚§84‘ 6, ‚§135 Abs1 Z16‘ 8. Keiner
der gelesenen entscheidet die Verschiebung der Fristen des § 81.

## Befunde

* **Schweigen der Behörde (`plan_gilt_nur_schalenwild`):** Beim Schalenwild gilt der vorgelegte Plan als Verfügung, wenn die Behörde
  nicht bis 30. April zustellt; bei Auer- und Birkhahnen ordnet § 81 Abs 11 das nicht an.
* **Begründetes Überschreiten (`ueberschreitung_begruendet_offen`):** § 135 Abs 1 Z 16 nennt das unbegründete Überschreiten und
  Unterschreiten; § 83 Abs 3 und 5 erlauben Mehrstücke aber nur unter eigenen Voraussetzungen. Ob eine Begründung allein ein
  Überschreiten ohne Deckung rechtfertigt, ist `offen`.
* **Fristen auf freien Tagen:** Ob sich der 31. März, der 30. April oder der 15. Jänner auf den nächsten Werktag verschiebt, sagt das
  Gesetz nicht; dazwischen ist die Antwort `offen` (**Lesart**: beide Enden).

## Geltungsbeginn

Gerechnet wird die am Abfragetag geltende Fassung; die jüngsten verwendeten Fassungen (§§ 83 und 135) gelten seit 3. Februar 2026.
`vorlageRechtzeitig`, `verfuegung`, `listeRechtzeitig` und die Formen `…Am` geben für frühere Tage `none`. Die Funktionen ohne
Tag geben nur die Regel dieser Fassung wieder.

## Nicht modelliert

* § 80 (Inhalt des Plans), § 81 Abs 1a (revierübergreifende Abschüsse), Abs 2 (Unterschriften), Abs 3 bis 8 und 10 (Ermessen der Behörde),
  § 82 (Änderung der Verfügung; das Außerkraftsetzen der Abweichungen ist Eingabe `ausserKraft82`), § 83 Abs 2, 4, 6 (Revierteile, Anrechnung, Seuchenwild), § 84 Abs 3 und 4 (Aufbewahrung, Einsicht).
* Verjährung (§ 31 VStG), Verschulden, Strafbemessung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 81, 83, 84, 135 NÖ Jagdgesetz 1974: Abschussplan bis 31. März, Schweigen bis 30. April, Abweichungen vom Abschuss | `plan_gilt_nur_schalenwild`, `z1_braucht_ein_verfuegtes_stueck`

namespace AustrianLawLean.NOeJagdG.Abschuss

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Tag, seit dem die jüngste hier verwendete Fassung gilt. -/
def geltungAb : Datum := ⟨2026, 2, 3⟩

/-- Wildarten in der Einteilung der §§ 81 und 83. -/
inductive Wild where
  /-- Schalenwild ohne Schwarzwild. -/
  | schalenwild
  /-- Schwarzwild. -/
  | schwarzwild
  /-- Auer- und Birkhahnen. -/
  | auerBirkhahn
  /-- Sonstiges Wild. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 81 Abs 1: Ist im Jahr `jahr` der Jagdperiode (1 = erstes Jahr) ein Abschussplan bis 31. März vorzulegen? Schalenwild außer
    Schwarzwild im ersten, vierten und siebten Jahr, Auer- und Birkhahnen jährlich; nicht für Schalenwild in einem Wildgehege.
    `false` heißt nur: nicht nach Abs 1. Die revierübergreifenden Abschüsse des Abs 1a (jährlich bis 31. März) sind nicht
    gerechnet. -/
def planPflicht (w : Wild) (jahr : Nat) (imWildgehege : Bool) : Bool :=
  match w with
  | .schalenwild => !imWildgehege && (jahr == 1 || jahr == 4 || jahr == 7)
  | .auerBirkhahn => true
  | _ => false

/-- § 81 Abs 1: War die Vorlage am Tag `vorlage` im Kalenderjahr `jahr` rechtzeitig (bis längstens 31. März)? Ob sich ein freier 31. März
    verschiebt, sagt das Gesetz nicht: zwischen rechnerischem und verschobenem Ende `offen`. `none` vor der modellierten Fassung. -/
def vorlageRechtzeitig (jahr : Nat) (vorlage : Datum) : Option Wertung :=
  if Datum.le geltungAb vorlage && Datum.le geltungAb ⟨jahr, 3, 31⟩ then some (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 3, 31⟩ vorlage) else none

/-- Ausgang des § 81 Abs 11 und 12. -/
inductive Verfuegung where
  /-- Der vorgelegte Plan gilt als Abschussverfügung. -/
  | planGilt
  /-- Die Verfügung trifft die Behörde (zugestellte Entscheidung oder Abs 7). -/
  | behoerde
  /-- Die Frist bis 30. April läuft noch. -/
  | nochOffen
  /-- § 81 Abs 11 ordnet für diese Wildart nichts an. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 81 Abs 7, 11 und 12 für ein Kalenderjahr. -/
structure Vorlage where
  /-- Kalenderjahr der Vorlage. -/
  jahr : Nat
  /-- Die Wildart. -/
  wild : Wild
  /-- § 81 Abs 1 letzter Satz: Das Wild wird in einem Wildgehege gehalten. -/
  imWildgehege : Bool
  /-- § 81 Abs 7: Der Plan wurde rechtzeitig und ohne Mängel vorgelegt. -/
  ordnungsgemaess : Bool
  /-- § 81 Abs 12: Die Schusszeit der Wildart beginnt vor dem 30. April, und es ist das erste, vierte oder siebte Jahr der Jagdperiode. -/
  schusszeitVorAblauf : Bool
  /-- Tag, an dem die Behörde den Parteien eine Entscheidung zugestellt hat (`none`: keine). -/
  zugestellt : Option Datum
  /-- Der Tag, an dem gefragt wird. -/
  heute : Datum

/-- § 81 Abs 11: Zustellung am Tag `z` hindert die Fiktion, wenn sie bis 30. April erfolgt. -/
def zustellungBisEndeApril (jahr : Nat) (z : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung ⟨jahr, 4, 30⟩ z

/-- § 81 Abs 7, 11 und 12: Was gilt am Tag `heute`? Die Fiktion setzt einen ordnungsgemäß vorgelegten Plan für Schalenwild voraus.
    Beginnt die Schusszeit vorher, gilt der Plan schon als Verfügung, solange nichts zugestellt ist (Abs 12; eine abweichende
    Entscheidung bleibt möglich). `none`, wenn die Lage an der Verschiebung des 30. April hängt, vor der modellierten Fassung oder
    wenn die Zustellung nach `heute` liegt (unmöglich). -/
def verfuegung (v : Vorlage) : Option Verfuegung :=
  if !Datum.le geltungAb v.heute then none
  else if (match v.zugestellt with | some z => Datum.lt v.heute z | none => false) then none
  else if v.wild ≠ .schalenwild || v.imWildgehege then some .nichtGeregelt
  else if !Datum.le geltungAb ⟨v.jahr, 4, 30⟩ then none
  else if !v.ordnungsgemaess then some .behoerde
  else match v.zugestellt with
    | some z =>
        match zustellungBisEndeApril v.jahr z with
        | .ja => some .behoerde
        | .nein => some .planGilt
        | .offen => none
    | none =>
        if v.schusszeitVorAblauf then some .planGilt
        else match rechtzeitigMitOderOhneVerschiebung ⟨v.jahr, 4, 30⟩ v.heute with
          | .ja => some .nochOffen
          | .nein => some .planGilt
          | .offen => none

/-- § 83 Abs 1 und 7: Braucht der Abschuss dieser Wildart eine Abschussverfügung? Die Ausnahme des Abs 7 für Wildgehege nennt nur
    Schalenwild. -/
def verfuegungNoetig (w : Wild) (imWildgehege : Bool) : Bool :=
  w == .auerBirkhahn || (w == .schalenwild && !imWildgehege)

/-- Ein Stück, das über die verfügte Zahl hinaus erlegt werden soll (§ 83 Abs 3 Z 1). -/
structure Mehrstueck where
  /-- Weibliches Wild. -/
  weiblich : Bool
  /-- Es ist eine Gamsgeiß. -/
  gamsgeiss : Bool
  /-- Nachwuchsstück. -/
  nachwuchs : Bool
  /-- Trophäentragende Wildart. -/
  trophaeenart : Bool
  /-- Alter in vollendeten Monaten. -/
  alterMonate : Nat
  /-- § 83 Abs 3: Zumindest ein Stück der jeweiligen Altersklasse oder des jeweiligen Geschlechts ist verfügt. -/
  klasseVerfuegt : Bool
  /-- § 82: Die Behörde hat die Abweichungsmöglichkeit nach § 83 Abs 3 Z 1 und 2 außer Wirksamkeit gesetzt. -/
  ausserKraft82 : Bool
  /-- § 83 Abs 3: Die Verfügung ist eine revierübergreifende nach § 81 Abs 6. -/
  verfuegungAbs6 : Bool

/-- § 83 Abs 3 Z 1: Darf dieses Stück über die verfügte Anzahl hinaus erlegt werden? Weibliches Wild (außer Gamsgeißen),
    Nachwuchsstücke und noch nicht zweijährige Stücke trophäentragender Arten, wenn ein Stück der Klasse verfügt ist und keine
    Verfügung nach § 81 Abs 6 vorliegt. -/
def ueberschreitungErlaubt (s : Mehrstueck) : Bool :=
  !s.ausserKraft82 && !s.verfuegungAbs6 && s.klasseVerfuegt &&
    ((s.weiblich && !s.gamsgeiss) || s.nachwuchs || (s.trophaeenart && decide (s.alterMonate < 24)))

/-- § 83 Abs 3 Z 2: Darf bei einem Trophäenträger statt in der älteren in der Altersklasse `ziel` erlegt werden? Nur in der
    jüngsten und nicht bei einer Verfügung nach § 81 Abs 6. -/
def klassenTauschErlaubt (trophaeentraeger zielIstJuengste verfuegungAbs6 ausserKraft82 : Bool) : Bool :=
  !ausserKraft82 && !verfuegungAbs6 && trophaeentraeger && zielIstJuengste

/-- § 83 Abs 5: Darf über die Verfügung hinaus erlegt werden? Wild, das infolge einer Verletzung offensichtlich Qualen leidet oder
    augenscheinlich krank, seuchenkrank oder seuchenverdächtig ist. -/
def notabschussErlaubt (verletztUndQualen krankOderSeuche : Bool) : Bool := verletztUndQualen || krankOderSeuche

/-- § 83 Abs 5: Zusätzlich zur unverzüglichen Anzeige ist bei einer Verletzung die Bestätigung eines Tierarztes anzuschließen. -/
def tierarztBestaetigungNoetig (wegenVerletzung : Bool) : Bool := wegenVerletzung

/-- Die Verstöße beim Abschuss, die dieses Modul unterscheidet. -/
inductive Verstoss where
  /-- § 135 Abs 1 Z 16: verfügte Zahl unbegründet über- oder unterschritten. -/
  | z16
  /-- § 83 Abs 1: Abschuss ohne die nötige Verfügung. -/
  | ohneVerfuegung
  /-- Überschreitung ohne Deckung, aber mit Begründung: ob sie rechtfertigt, ist offen. -/
  | offen
  /-- Kein Verstoß nach diesen beiden Regeln. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 135 Abs 1 Z 16 und § 83 Abs 1: `verfuegt` ist die verfügte Zahl (`none`: für die Wildart ist nichts verfügt), `erlegt` die
    anzurechnende Zahl, `gedeckt` die durch § 83 Abs 3 oder 5 oder § 74 Abs 3 (umfriedete Kulturflächen) erlaubten Stücke, `begruendet` die Begründung der Abweichung.
    Die Begründung trägt die Unterschreitung; über die gedeckten Stücke hinaus lässt sie die Überschreitung offen.
    Für Stücke, für die nach § 83 Abs 1 eine Verfügung nötig ist. -/
def abschussVerstoss (verfuegt : Option Nat) (erlegt gedeckt : Nat) (begruendet : Bool) : Verstoss :=
  match verfuegt with
  | none => if erlegt ≤ gedeckt then .keiner else .ohneVerfuegung
  | some n =>
      if n + gedeckt < erlegt then (if begruendet then .offen else .z16)
      else if erlegt < n then (if begruendet then .keiner else .z16)
      else .keiner

/-- Wohin unverzüglich zu melden oder einzutragen ist. -/
inductive Meldestelle where
  /-- Eintrag in die Abschussliste (§ 84 Abs 2). -/
  | abschussliste
  /-- Anzeige mit Gründen (§ 74 Abs 1, § 83 Abs 5). -/
  | bezirksverwaltungsbehoerde
  deriving DecidableEq, Repr

/-- § 84 Abs 1 und 2, § 74 Abs 1, § 83 Abs 5: Was der Jagdausübungsberechtigte nach einem Abschuss oder Fund unverzüglich zu tun
    hat. `schalenwild`: ein einzelnes erlegtes oder gefallenes Stück Schalenwild (nicht in Wildgehegen, § 84 Abs 1); `ausnahme`: krankes,
    verletztes oder seuchenverdächtiges Wild in der Schonzeit (§ 74 Abs 1) oder über die Abschussverfügung hinaus (§ 83 Abs 5)
    erlegt. Die Tierarztbestätigung (`tierarztBestaetigungNoetig`), § 74 Abs 3 (umfriedete Kulturflächen) und andere Meldungen sind
    hier nicht gerechnet. -/
def unverzueglicheMeldungen (schalenwild imWildgehege ausnahme : Bool) : List Meldestelle :=
  (if schalenwild && !imWildgehege then [.abschussliste] else []) ++ (if ausnahme then [.bezirksverwaltungsbehoerde] else [])

/-- Schalenwild in die Liste, krankes Wild über die Verfügung hinaus auch an die Behörde. -/
theorem unverzuegliche_meldungen_noe :
    unverzueglicheMeldungen true false false = [.abschussliste] ∧
    unverzueglicheMeldungen true false true = [.abschussliste, .bezirksverwaltungsbehoerde] ∧
    unverzueglicheMeldungen false false true = [.bezirksverwaltungsbehoerde] ∧
    unverzueglicheMeldungen true true false = [] := by
  decide

/-- § 135 Abs 2: Höchstbetrag der Geldstrafe in Euro. -/
def strafeMaxEuro : Nat := 20000

/-- § 135 Abs 2: Ersatzfreiheitsstrafe höchstens sechs Wochen, in Tagen. -/
def ersatzMaxTage : Nat := 42

/-- § 84 Abs 2 und 5: War die Abschussliste des Jagdjahres, das im Kalenderjahr `folgejahr - 1` endet, rechtzeitig eingetragen (bis
    15. Jänner)? `none` vor der modellierten Fassung. -/
def listeRechtzeitig (folgejahr : Nat) (tag : Datum) : Option Wertung :=
  if Datum.le geltungAb tag && Datum.le geltungAb ⟨folgejahr, 1, 15⟩ then some (rechtzeitigMitOderOhneVerschiebung ⟨folgejahr, 1, 15⟩ tag) else none

/-- § 81 Abs 11: Die Fiktion gibt es nur für Schalenwild. -/
theorem plan_gilt_nur_schalenwild (v : Vorlage) (h : verfuegung v = some .planGilt) : v.wild = .schalenwild := by
  unfold verfuegung at h
  repeat' split at h
  all_goals simp_all

/-- § 81 Abs 7: Ohne ordnungsgemäß vorgelegten Plan gibt es keine Fiktion. -/
theorem maengel_keine_fiktion (v : Vorlage) (h : v.ordnungsgemaess = false) : verfuegung v ≠ some .planGilt := by
  unfold verfuegung
  repeat' split
  all_goals simp_all

/-- § 83 Abs 3: Ohne ein verfügtes Stück der Klasse darf nichts darüber hinaus erlegt werden. -/
theorem z1_braucht_ein_verfuegtes_stueck (s : Mehrstueck) (h : s.klasseVerfuegt = false) : ueberschreitungErlaubt s = false := by
  simp [ueberschreitungErlaubt, h]

/-- § 135 Abs 1 Z 16: Begründet ist eine Unterschreitung und jede durch die erlaubten Stücke gedeckte Zahl kein Verstoß. -/
theorem begruendet_innerhalb_deckung (n erlegt gedeckt : Nat) (h : erlegt ≤ n + gedeckt) :
    abschussVerstoss (some n) erlegt gedeckt true = .keiner := by
  have h' : ¬ n + gedeckt < erlegt := by omega
  simp [abschussVerstoss, h']

/-- § 135 Abs 1 Z 16: Überschreiten ohne Deckung bleibt trotz Begründung offen. -/
theorem ueberschreitung_begruendet_offen (n erlegt gedeckt : Nat) (h : n + gedeckt < erlegt) :
    abschussVerstoss (some n) erlegt gedeckt true = .offen := by
  simp [abschussVerstoss, h]

/-- § 135 Abs 1 Z 16: Eine unbegründete Unterschreitung einer verfügten Zahl ist immer ein Verstoß. -/
theorem unterschreitung_verstoss (n erlegt gedeckt : Nat) (h : erlegt < n) :
    abschussVerstoss (some n) erlegt gedeckt false = .z16 := by
  have h1 : ¬ n + gedeckt < erlegt := by omega
  simp [abschussVerstoss, h1, h]

/-- Grenzfälle der Fristen: 31. März 2028 ist ein Freitag, 30. April 2028 ein Sonntag. -/
example :
    vorlageRechtzeitig 2028 ⟨2028, 3, 31⟩ = some .ja ∧ vorlageRechtzeitig 2028 ⟨2028, 4, 1⟩ = some .nein ∧
    vorlageRechtzeitig 2024 ⟨2024, 3, 31⟩ = none ∧
    zustellungBisEndeApril 2028 ⟨2028, 4, 30⟩ = .ja ∧ zustellungBisEndeApril 2028 ⟨2028, 5, 2⟩ = .offen ∧
    zustellungBisEndeApril 2028 ⟨2028, 5, 3⟩ = .nein ∧
    listeRechtzeitig 2027 ⟨2027, 1, 15⟩ = some .ja ∧ listeRechtzeitig 2027 ⟨2027, 1, 16⟩ = some .nein := by
  decide +kernel

/-- Alle Ausgänge von `verfuegung`. -/
example :
    verfuegung ⟨2028, .schalenwild, false, true, false, none, ⟨2028, 4, 1⟩⟩ = some .nochOffen ∧
    verfuegung ⟨2028, .schalenwild, false, true, true, none, ⟨2028, 4, 1⟩⟩ = some .planGilt ∧
    verfuegung ⟨2028, .schalenwild, false, true, false, none, ⟨2028, 6, 1⟩⟩ = some .planGilt ∧
    verfuegung ⟨2028, .schalenwild, false, true, false, some ⟨2028, 4, 20⟩, ⟨2028, 6, 1⟩⟩ = some .behoerde ∧
    verfuegung ⟨2028, .schalenwild, false, true, false, some ⟨2028, 5, 10⟩, ⟨2028, 6, 1⟩⟩ = some .planGilt ∧
    verfuegung ⟨2028, .schalenwild, false, true, false, some ⟨2028, 5, 2⟩, ⟨2028, 6, 1⟩⟩ = none ∧
    verfuegung ⟨2028, .schalenwild, false, false, false, none, ⟨2028, 6, 1⟩⟩ = some .behoerde ∧
    verfuegung ⟨2028, .schalenwild, true, true, false, none, ⟨2028, 6, 1⟩⟩ = some .nichtGeregelt ∧
    verfuegung ⟨2028, .auerBirkhahn, false, true, false, none, ⟨2028, 6, 1⟩⟩ = some .nichtGeregelt ∧
    verfuegung ⟨2025, .schalenwild, false, true, false, none, ⟨2025, 6, 1⟩⟩ = none ∧
    verfuegung ⟨2028, .schalenwild, false, true, false, some ⟨2028, 4, 20⟩, ⟨2028, 4, 19⟩⟩ = none ∧
    verfuegung ⟨2028, .schalenwild, false, true, false, some ⟨2028, 4, 20⟩, ⟨2028, 4, 20⟩⟩ = some .behoerde := by
  decide +kernel

/-- § 81 Abs 11: Freitag, 30. April 2027, ist der letzte Tag; am 3. Februar 2026 gilt die Fassung schon. -/
example :
    verfuegung ⟨2027, .schalenwild, false, true, false, none, ⟨2027, 4, 30⟩⟩ = some .nochOffen ∧
    verfuegung ⟨2027, .schalenwild, false, true, false, none, ⟨2027, 5, 1⟩⟩ = some .planGilt ∧
    verfuegung ⟨2026, .schalenwild, false, true, false, none, ⟨2026, 2, 3⟩⟩ = some .nochOffen := by decide +kernel

/-- Plan- und Verfügungspflicht. -/
example :
    planPflicht .schalenwild 1 false = true ∧ planPflicht .schalenwild 2 false = false ∧
    planPflicht .schalenwild 4 false = true ∧ planPflicht .schalenwild 7 false = true ∧
    planPflicht .schalenwild 1 true = false ∧ planPflicht .auerBirkhahn 2 false = true ∧
    planPflicht .schwarzwild 1 false = false ∧ planPflicht .sonstiges 1 false = false ∧
    verfuegungNoetig .schalenwild false = true ∧ verfuegungNoetig .auerBirkhahn false = true ∧
    verfuegungNoetig .schwarzwild false = false ∧ verfuegungNoetig .schalenwild true = false ∧ verfuegungNoetig .auerBirkhahn true = true := by
  decide

/-- Abweichungen und Verstöße, beide Seiten der Grenzen. -/
example :
    ueberschreitungErlaubt ⟨true, false, false, false, 60, true, false, false⟩ = true ∧
    ueberschreitungErlaubt ⟨true, true, false, false, 60, true, false, false⟩ = false ∧
    ueberschreitungErlaubt ⟨false, false, true, false, 4, true, false, false⟩ = true ∧
    ueberschreitungErlaubt ⟨false, false, false, true, 23, true, false, false⟩ = true ∧
    ueberschreitungErlaubt ⟨false, false, false, true, 24, true, false, false⟩ = false ∧
    ueberschreitungErlaubt ⟨true, false, false, false, 60, true, false, true⟩ = false ∧
    klassenTauschErlaubt true true false false = true ∧ klassenTauschErlaubt true false false false = false ∧
    klassenTauschErlaubt false true false false = false ∧ klassenTauschErlaubt true true true false = false ∧ klassenTauschErlaubt true true false true = false ∧
    ueberschreitungErlaubt ⟨true, false, false, false, 60, true, true, false⟩ = false ∧
    notabschussErlaubt true false = true ∧ notabschussErlaubt false true = true ∧ notabschussErlaubt false false = false ∧
    tierarztBestaetigungNoetig true = true ∧ tierarztBestaetigungNoetig false = false ∧
    abschussVerstoss (some 3) 3 0 false = .keiner ∧ abschussVerstoss (some 3) 4 0 false = .z16 ∧
    abschussVerstoss (some 3) 4 1 false = .keiner ∧ abschussVerstoss (some 3) 2 0 false = .z16 ∧
    abschussVerstoss none 1 0 false = .ohneVerfuegung ∧ abschussVerstoss none 1 1 false = .keiner ∧
    abschussVerstoss none 1 0 true = .ohneVerfuegung ∧ abschussVerstoss (some 1) 10 0 true = .offen ∧
    abschussVerstoss (some 3) 4 1 true = .keiner ∧ abschussVerstoss (some 3) 2 0 true = .keiner := by
  decide

/-! ## Antwort für einen bestimmten Tag

Die Funktionen oben geben die Regel der gerechneten Fassung wieder. Für einen Fall nimmt man die Form `…Am`. -/

/-- Ein Ergebnis gilt nur ab `geltungAb`; für frühere Tage `none`. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.le geltungAb stichtag then some x else none

/-- `planPflicht` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def planPflichtAm (stichtag : Datum) (w : Wild) (jahr : Nat) (imWildgehege : Bool) : Option Bool :=
  amStichtag stichtag (planPflicht w jahr imWildgehege)

/-- `verfuegungNoetig` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def verfuegungNoetigAm (stichtag : Datum) (w : Wild) (imWildgehege : Bool) : Option Bool :=
  amStichtag stichtag (verfuegungNoetig w imWildgehege)

/-- `ueberschreitungErlaubt` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def ueberschreitungErlaubtAm (stichtag : Datum) (s : Mehrstueck) : Option Bool :=
  amStichtag stichtag (ueberschreitungErlaubt s)

/-- `klassenTauschErlaubt` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def klassenTauschErlaubtAm (stichtag : Datum) (trophaeentraeger zielIstJuengste verfuegungAbs6 ausserKraft82 : Bool) : Option Bool :=
  amStichtag stichtag (klassenTauschErlaubt trophaeentraeger zielIstJuengste verfuegungAbs6 ausserKraft82)

/-- `notabschussErlaubt` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def notabschussErlaubtAm (stichtag : Datum) (verletztUndQualen krankOderSeuche : Bool) : Option Bool :=
  amStichtag stichtag (notabschussErlaubt verletztUndQualen krankOderSeuche)

/-- `unverzueglicheMeldungen` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def unverzueglicheMeldungenAm (stichtag : Datum) (schalenwild imWildgehege ausnahme : Bool) : Option (List Meldestelle) :=
  amStichtag stichtag (unverzueglicheMeldungen schalenwild imWildgehege ausnahme)

/-- `tierarztBestaetigungNoetig` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def tierarztBestaetigungNoetigAm (stichtag : Datum) (wegenVerletzung : Bool) : Option Bool :=
  amStichtag stichtag (tierarztBestaetigungNoetig wegenVerletzung)

/-- `abschussVerstoss` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def abschussVerstossAm (stichtag : Datum) (verfuegt : Option Nat) (erlegt gedeckt : Nat) (begruendet : Bool) : Option Verstoss :=
  amStichtag stichtag (abschussVerstoss verfuegt erlegt gedeckt begruendet)

/-- Letzter Tag davor und erster Tag der gerechneten Fassung. -/
theorem stichtag_grenze_noe_abschuss :
    notabschussErlaubtAm ⟨2026, 2, 2⟩ true false = none ∧ notabschussErlaubtAm ⟨2026, 2, 3⟩ true false = some true := by decide

end AustrianLawLean.NOeJagdG.Abschuss
