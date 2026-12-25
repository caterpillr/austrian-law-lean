import AustrianLawLean.TirStrG.Enteignung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Straßengesetz: Zulässigkeit, Vergütung und Vollzug der Enteignung (§§ 61 bis 72)

Fassung: RIS, Landesrecht Tirol, Stichtag 25. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000250. Geltende Dokumente: § 61
`LTI40019114`, § 62 `LTI40019115` (gültig ab 10. 7. 2002), § 63 `LTI40019116`, § 65 `LTI40019118`, § 66 `LTI40019119`, § 70 `LTI40019123`
(ab 1. 4. 1989), § 69 `LTI40035797`, § 72 `LTI40035799` (ab 1. 1. 2014), § 71 `LTI40052215` (ab 6. 5. 2025).
Zitate (RIS, Landesrecht Tirol, Gesetzesnummer 20000250):
* **§ 61 Abs 2:** „Eine Enteignung zugunsten einer öffentlichen Privatstraße ist nur zulässig, wenn die Behörde auf Antrag des Straßenverwalters mit Bescheid festgestellt hat, daß das Vorhaben, dessen Verwirklichung die Enteignung dienen soll, im öffentlichen Verkehrsinteresse gelegen ist.“
* **§ 63 Abs 3:** „Eine Enteignung durch Einräumung des Eigentums an einem Grundstück ist nur zulässig, wenn der Zweck der Enteignung nicht durch Einräumung eines anderen Rechtes nach Abs. 1 lit. a verwirklicht werden kann.“
* **§ 65 Abs 1 lit b:** „für alle anderen unmittelbar durch die Enteignung verursachten Vermögensnachteile.“
* **§ 65 Abs 3 lit b:** „Aufwendungen, die ein Enteigneter oder ein Nebenberechtigter zur Erhöhung des Wertes des von der Enteignung betroffenen Gegenstandes gemacht hat, obwohl er wußte oder hätte wissen müssen, daß die Enteignung dieses Gegenstandes bereits beantragt wurde,“
* **§ 66 Abs 5:** „Diese Geldleistung ist innerhalb von drei Monaten nach der Leistung der Vergütungen nach den Abs. 3 und 4 durch den Enteigner zu erbringen.“
* **§ 70 Abs 3:** „Die nach Abs. 2 lit. b festzusetzende Frist darf fünf Jahre nicht übersteigen. Sie ist auf Antrag des Straßenverwalters um höchstens drei Jahre zu verlängern, wenn die Ausführung des Vorhabens ohne Verschulden des Straßenverwalters verzögert wurde.“
* **§ 71 Abs 1:** „Der Enteigner hat innerhalb von drei Monaten nach dem rechtskräftigen Ausspruch über die Enteignung,“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 25. 12. 2026 (`LStG Tir`): § 62 36 Treffer (die zehn jüngsten gesehen), § 65 4 (alle gesehen).
OGH, VfGH und Entscheidungstexte nicht abgefragt.

* VwGH 27. 2. 2015, 2012/06/0207 (ECLI:AT:VWGH:2015:2012060207.X01): Im Enteignungsverfahren ist nicht mehr die Notwendigkeit der Straße,
  sondern im Wesentlichen nur mehr die Frage zu prüfen, ob die Enteignung der Grundstücke im beantragten Umfang erforderlich ist. Daher gilt
  in `bedarfNachgewiesen` der Bedarf mit der rechtskräftigen Straßenbaubewilligung als nachgewiesen (§ 62 Abs 2), was der Text selbst sagt.
* VwGH 20. 8. 2024, Ra 2021/06/0164 (ECLI:AT:VWGH:2024:RA2021060164.L01): »Allfällige mittelbare Enteignungsfolgen, wie vorliegend
  befürchtete Umsatzeinbußen sind nicht vom Vergütungsanspruch der genannten Gesetzesbestimmung erfasst.« Daher zählt in `vergueteteNachteile`
  nur, was unmittelbar verursacht ist (`mittelbare_folgen_nicht`).

## Geltungsbeginn

§§ 61 und 62 in dieser Fassung seit 10. 7. 2002 (davor ohne die lit a und Abs 3 zu den Straßen der Anlage 3); § 71 seit 6. 5. 2025 (ein Satz
zum privaten Rechtsträger hinzugekommen, die Fristen gleich); §§ 63, 65, 66, 70 seit 1. 4. 1989. Funktionen mit Stichtag sagen davor `none`.

## Befunde

* **Mittelbare Folgen werden nach § 65 nicht vergütet, etwa Umsatzeinbußen, die auch ohne die Entziehung eingetreten wären (`mittelbare_folgen_nicht`,
  VwGH); ob ein Nachteil unmittelbar ist, bleibt Tatsache des Einzelfalls.**
* **Die Frist zur Ausführung beträgt höchstens fünf Jahre, die Verlängerung höchstens drei und nur ohne Verschulden des Straßenverwalters
  (`keine_verlaengerung_bei_verschulden`).**
* **Ein Übereinkommen über die Vergütung bei belastetem Grundstück braucht die Zustimmung des Hypothekargläubigers (`hypothek_braucht_zustimmung`).**

## Nicht modelliert

* @nicht-modelliert 20000250/p71/abs3/satz1: Erwerb tritt schon mit dem rechtskräftigen Ausspruch ein, ohne weitere Bedingung; `ausuebungMoeglich` betrifft erst die Ausübung
* @nicht-modelliert 20000250/p71/abs3/satz2: Erwerb durch das Land bei übertragener Straßenverwaltung, Zuordnungsregel
* @nicht-modelliert 20000250/p61/abs1: Zwecke der Enteignung als Aufzählung lit a bis h, ob ein Vorhaben darunterfällt, ist Tatsachenfrage
* @nicht-modelliert 20000250/p63/abs1: Arten der einräumbaren und entziehbaren Rechte, Aufzählung ohne Bedingung
* @nicht-modelliert 20000250/p63/abs4: Erforderlicher Umfang, Wertung ohne Maßstab
* @nicht-modelliert 20000250/p65/abs4: Wertermittlungsstichtag ist der Bescheidtag, Verkehrswert ist Eingabe
* @nicht-modelliert 20000250/p66/abs1: Bemessung nach dem Verkehrswert, der Eingabe ist
* @nicht-modelliert 20000250/p66/abs2: Berücksichtigung der Minderung durch Nebenrechte ohne Maßstab
* @nicht-modelliert 20000250/p69/abs1: Hinwirken auf ein Übereinkommen, ohne Rechtsfolge
* @nicht-modelliert 20000250/p69/abs3: Ersatzwirkung des Übereinkommens, keine Bedingung zum Rechnen
* @nicht-modelliert 20000250/p69/abs5: Exekutionstitel, Verweis auf die Exekutionsordnung
* @nicht-modelliert 20000250/p70/abs1: Schriftform des Bescheides
* @nicht-modelliert 20000250/p70/abs2: Inhalt des Bescheides als Aufzählung
* @nicht-modelliert 20000250/p71/abs2/s1: Verteilung des hinterlegten Betrags nach der Exekutionsordnung, Verweis
* @nicht-modelliert 20000250/p71/abs8: Verwaltungsvollstreckung, Verfahren
* @nicht-modelliert 20000250/p71/abs9: Abweichende Verträge bleiben möglich, ohne eigene Rechtsfolge
* § 61 Abs 1 (Zwecke lit a bis h als Liste), § 63 Abs 1 (einräumbare Rechte), Abs 4 (Umfang ‚erforderlich‘), Abs 7 außer dem Vergleich.
* § 64 (Parteien), § 65 Abs 2 lit a und b (Höhe), Abs 4 (Stichtag), § 66 Abs 1 und 2 (Verkehrswert).
* § 67, § 68 (Verfahren, Verhandlung, Kennzeichnung), § 69 Abs 1, 3, 5, § 70 Abs 1, 2 (Inhalt des Bescheides).
* § 71 Abs 8 und 9 (Verwaltungsvollstreckung, abweichende Verträge).
* § 75a (Beschwerden ohne aufschiebende Wirkung, Zuerkennung auf Antrag).
* § 73 und § 74 stehen in `AustrianLawLean.TirStrG.Enteignung`.
-/

-- Modultabelle: §§ 61 bis 72 Tiroler Straßengesetz (Zulässigkeit, Bedarf, Restgrundstücke, Vergütung, Zahlungsfristen, Hinterlegung, Anmerkung) | `mittelbare_folgen_nicht`, `keine_verlaengerung_bei_verschulden`, `hypothek_braucht_zustimmung`

namespace AustrianLawLean.TirStrG.Enteignungsverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Beginn der §§ 61 und 62 in der heutigen Fassung. -/
def giltAb62 : Datum := ⟨2002, 7, 10⟩

/-- Stammfassung (§§ 63, 65, 66, 70). -/
def giltAb : Datum := ⟨1989, 4, 1⟩

/-- Beginn des § 71 in der heutigen Fassung. -/
def giltAb71 : Datum := ⟨2025, 5, 6⟩

/-! ## §§ 61 bis 63: Zulässigkeit -/

/-- **§ 61 Abs 2**: Zugunsten einer öffentlichen Privatstraße ohne Feststellungsbescheid über das Verkehrsinteresse `nein`; mit ihm sind
    die übrigen Voraussetzungen offen.
    @key 20000250/p61/abs2 -/
def zulaessigFuerPrivatstrasse (privatstrasse feststellungsbescheid : Bool) : Wertung :=
  if privatstrasse && !feststellungsbescheid then .nein else .offen

/-- **§ 62 Abs 2 und 3**: Der Bedarf (Abs 1 lit a) gilt mit der Rechtskraft der Straßenbaubewilligung oder bei einer Straße mit Verlauf
    nach Anlage 3 als nachgewiesen; sonst ist er die Wertung `bedarf`.
    @key 20000250/p62/abs2
    @key 20000250/p62/abs3 -/
def bedarfNachgewiesen (baubewilligungRechtskraeftig verlaufNachAnlage3 : Bool) (bedarf : Wertung) : Wertung :=
  if baubewilligungRechtskraeftig || verlaufNachAnlage3 then .ja else bedarf

/-- **§ 62 Abs 1**: Die Enteignung ist **nur** zulässig, wenn Bedarf (lit a), Eignung (lit b), keine andere Beschaffung (lit c) und
    unmittelbare Verwirklichung (lit d) vorliegen. Sind alle vier `ja`, ist die Notwendigkeit erfüllt; andere Schranken (§ 63) bleiben.
    @key 20000250/p62/abs1 -/
def notwendig (bedarf geeignet nichtAnders unmittelbar : Wertung) : Wertung := bedarf.und (geeignet.und (nichtAnders.und unmittelbar))

/-- § 62 Abs 2 und 3 mit Stichtag: `none` vor der Fassung vom 10. 7. 2002. -/
def bedarfNachgewiesenAm (tag : Datum) (baubewilligungRechtskraeftig verlaufNachAnlage3 : Bool) (bedarf : Wertung) : Option Wertung :=
  if tag.lt giltAb62 then none else some (bedarfNachgewiesen baubewilligungRechtskraeftig verlaufNachAnlage3 bedarf)

/-- § 61 Abs 2 mit Stichtag: `none` vor der Fassung vom 10. 7. 2002. -/
def zulaessigFuerPrivatstrasseAm (tag : Datum) (privatstrasse feststellungsbescheid : Bool) : Option Wertung :=
  if tag.lt giltAb62 then none else some (zulaessigFuerPrivatstrasse privatstrasse feststellungsbescheid)

example : bedarfNachgewiesenAm ⟨2002, 7, 9⟩ false true .offen = none ∧ bedarfNachgewiesenAm ⟨2002, 7, 10⟩ false true .offen = some .ja ∧
    zulaessigFuerPrivatstrasseAm ⟨2002, 7, 9⟩ true false = none ∧ zulaessigFuerPrivatstrasseAm ⟨2002, 7, 10⟩ true false = some .nein := by
  decide

/-- **§ 63 Abs 2**: Keine Enteignung an Grundstücken von Bund und Land, die öffentlichen Zwecken dienen, und an Grundstücken für Zwecke,
    für die andere Gesetze eine Enteignung zulassen.
    @key 20000250/p63/abs2 -/
def gegenstandAusgeschlossen (bundOderLandOeffentlich andereEnteignungszwecke : Bool) : Bool :=
  bundOderLandOeffentlich || andereEnteignungszwecke

/-- **§ 63 Abs 3 und 6**: Eigentum **nur**, wenn der Zweck nicht durch ein anderes Recht erreicht werden kann: Genügt ein anderes Recht,
    `nein`, sonst bleiben die übrigen Voraussetzungen `offen`. Anders, wenn der Enteignete es beantragt (`antragEnteigneter`) und die
    einzuräumenden Rechte das Grundstück so belasten würden, dass es nicht mehr zweckmäßig nutzbar wäre (`unbrauchbarBelastet`): Dann ist
    nach Abs 6 das Eigentum zu enteignen (`ja`, wie `restEnteignen`); ist diese Belastung offen, `offen`.
    @key 20000250/p63/abs3 -/
def eigentumEnteignungZulaessig (anderesRechtGenuegt : Wertung) (antragEnteigneter : Bool) (unbrauchbarBelastet : Wertung) : Wertung :=
  if antragEnteigneter && unbrauchbarBelastet != .nein then unbrauchbarBelastet
  else match anderesRechtGenuegt with
    | .ja => .nein
    | _ => .offen

/-- **§ 63 Abs 5 und 6**: Restgrundstücke bei Enteignung eines Teiles (Abs 5) bzw. durch einzuräumende Rechte unbrauchbar belastete
    Grundstücke (Abs 6) werden **auf Antrag** enteignet. `teilOderBelastung` sagt, dass einer der beiden Fälle vorliegt.
    @key 20000250/p63/abs5
    @key 20000250/p63/abs6 -/
def restEnteignen (teilOderBelastung antrag : Bool) (unbrauchbar : Wertung) : Wertung :=
  if teilOderBelastung && antrag then unbrauchbar else .nein

/-- **§ 63 Abs 7**: Übersteigt die Vergütung für den Wegfall der Verkehrsverbindung den Verkehrswert des erschlossenen Grundstücks, ist es
    auf Antrag des Straßenverwalters zu enteignen.
    @key 20000250/p63/abs7 -/
def erschlossenesGrundstueckEnteignen (antrag : Bool) (verguetungCent verkehrswertCent : Nat) : Bool :=
  antrag && decide (verkehrswertCent < verguetungCent)

/-! ## §§ 65 und 66: Vergütung -/

/-- Ein Posten eines behaupteten Vermögensnachteils. -/
structure Posten where
  /-- Betrag in Cent. -/
  cent : Nat
  /-- Unmittelbar durch die Enteignung verursacht (VwGH Ra 2021/06/0164)? Tatsache des Aufrufers. -/
  unmittelbar : Bool
  /-- Wert der besonderen Vorliebe (Abs 3 lit a). -/
  vorliebe : Bool
  /-- Werterhöhende Aufwendung in Kenntnis des Antrags (Abs 3 lit b). -/
  aufwendungInKenntnis : Bool
  /-- Wertänderung durch die Maßnahme, der die Enteignung dient (Abs 3 lit c). -/
  durchMassnahme : Bool
  deriving DecidableEq, Repr

/-- **§ 65 Abs 1 lit b und Abs 3**: Ein Posten zählt, wenn er unmittelbar ist und keine der drei Ausnahmen greift.
    @key 20000250/p65/abs1
    @key 20000250/p65/abs3 -/
def zaehlt (p : Posten) : Bool := p.unmittelbar && !p.vorliebe && !p.aufwendungInKenntnis && !p.durchMassnahme

/-- Summe der zu vergütenden Posten in Cent (Höhe je Posten ist Eingabe). -/
def vergueteteNachteile (ps : List Posten) : Nat := ((ps.filter zaehlt).map (·.cent)).sum

/-- **§ 65 Abs 2 lit c**: Kosten einer gleichwertigen Wohnmöglichkeit, soweit die Vergütung nach Abs 1 lit a nicht reicht; nur, wenn die
    Enteignung die **einzige** Wohnmöglichkeit nimmt.
    @key 20000250/p65/abs2 -/
def wohnungszuschlagCent (einzigeWohnung : Bool) (wohnungCent rechtsverlustCent : Nat) : Nat :=
  if einzigeWohnung then wohnungCent - rechtsverlustCent else 0

/-- Form der Vergütung. -/
inductive Leistungsform where
  | einmalig | wiederkehrend
  deriving DecidableEq, Repr

/-- **§ 65 Abs 5**: Einmalig bei dauernder Inanspruchnahme oder dauernder Wertminderung durch vorübergehende Inanspruchnahme, sonst
    wiederkehrend.
    @key 20000250/p65/abs5 -/
def form (dauerhaft dauernderWertverlust : Bool) : Leistungsform := if dauerhaft || dauernderWertverlust then .einmalig else .wiederkehrend

/-- **§ 65 Abs 6 Satz 1**: Nachfestsetzungen dürfen in Abständen von mindestens einem Jahr beantragt werden. `none` für Abstände, die
    das Modell nicht rechnet (vor dem 1. 4. 1989 gilt die Fassung nicht, vor 2000 zählt die Tagesrechnung nicht).
    @key 20000250/p65/abs6 -/
def nachfestsetzungAbstandGenuegt (vorige neue : Datum) : Option Bool :=
  if vorige.lt giltAb || vorige.jahr < 2000 || neue.jahr < 2000 then none else some (decide ((vorige.plusJahre 1).toTag ≤ neue.toTag))

/-- **§ 65 Abs 6 Satz 2**: Endgültig festzusetzen nach Ablauf eines Jahres nach der Fertigstellung, spätestens nach fünf Jahren nach der
    Rechtskraft des Enteignungsbescheides: Die Grenze ist der frühere der beiden Termine.
    @key 20000250/p65/abs6 -/
def endgueltigSpaetestens (fertigstellung rechtskraft : Datum) : Datum :=
  let a := fertigstellung.plusJahre 1
  let b := rechtskraft.plusJahre 5
  if a.lt b then a else b

/-- **§ 66 Abs 3 und 4**: Grundflächen für Gemeinde- und Interessentenstraßen im Bauland werden als **nicht** bebaubar bewertet, der Teil
    über die Straßenachse hinaus als bebaubar, wenn gegenüber Bauland ist. `none`, wenn Abs 3 nicht anwendbar ist.
    @key 20000250/p66/abs3
    @key 20000250/p66/abs4 -/
def alsBebaubarBewertet (abs3Anwendbar ueberDieAchse gegenueberBauland : Bool) : Option Bool :=
  if abs3Anwendbar then some (ueberDieAchse && gegenueberBauland) else none

/-- **§ 66 Abs 5 Satz 1**: Ausgleich, den der Eigentümer der gegenüberliegenden Fläche zahlt: Unterschied der Vergütungen nach Abs 3 und 4.
    Wortlautfrage: Satz 2 sagt „durch den Enteigner zu erbringen“, Satz 1 lässt den Eigentümer an den Enteigner leisten; das Modell
    rechnet den Betrag nach Satz 1 und nur die Frist nach Satz 2.
    @key 20000250/p66/abs5 -/
def ausgleichCent (nachAbs4Cent nachAbs3Cent : Nat) : Nat := nachAbs4Cent - nachAbs3Cent

/-! ## §§ 69 bis 72: Übereinkommen, Frist, Vollzug -/

/-- **§ 69 Abs 2**: Bei Einräumung des Eigentums an einem mit Hypothek belasteten Grundstück nur mit Zustimmung des Gläubigers (lit a);
    wird nur ein Teil enteignet, braucht es sie nur, wenn der Rest die Sicherstellung nicht mehr bietet (lit b, § 1374 ABGB). Lit b
    nennt anders als lit a nicht das Eigentum: Werden an einem Teil nur andere Rechte eingeräumt und sichert der Rest nicht mehr, ist es `offen`.
    Sonstige Enteignungen erfasst der Absatz nicht (`ja`). Liefert, ob der Absatz dem Übereinkommen nicht entgegensteht. **Lesart**:
    Bei Teilenteignung des Eigentums mit ausreichendem Rest braucht es keine Zustimmung (`ja`); das setzt voraus, dass lit b die lit a für
    Teile verdrängt (nach lit a allein bräuchte es sie).
    @key 20000250/p69/abs2 -/
def uebereinkommenNichtAusgeschlossen (eigentumEnteignet hypothekBelastet teilEnteignet restSichert zustimmungGlaeubiger : Bool) : Wertung :=
  if !hypothekBelastet || zustimmungGlaeubiger || (teilEnteignet && restSichert) then .ja
  else if eigentumEnteignet then .nein
  else if teilEnteignet then .offen
  else .ja

/-- **§ 69 Abs 4**: Nach dem Enteignungsbescheid ist ein Übereinkommen nur noch bis zur Zahlung bzw. Hinterlegung möglich, spätestens drei
    Monate nach dem rechtskräftigen Ausspruch. `none` vor dem 1. 1. 2014. Lief die Frist über die COVID-19-Unterbrechung (22. 3. bis
    30. 4. 2020), ist ein ‚verspätet‘ für die 44 Tage nach dem rechnerischen Ende `offen` (`AustrianLawLean.TirStrG.Enteignung.mitHemmung`).
    @key 20000250/p69/abs4 -/
def uebereinkommenNochMoeglich (gezahltOderHinterlegt : Bool) (ausspruchRechtskraft heute : Datum) : Option Wertung :=
  if ausspruchRechtskraft.lt ⟨2014, 1, 1⟩ || heute.jahr < 2000 then none
  else some (if gezahltOderHinterlegt then .nein
    else Enteignung.mitHemmung ausspruchRechtskraft (ausspruchRechtskraft.plusMonate 3) heute
      (rechtzeitigMitOderOhneVerschiebung (ausspruchRechtskraft.plusMonate 3) heute))

/-- **§ 70 Abs 3 Satz 1**: Die im Bescheid festgesetzte Ausführungsfrist darf fünf Jahre nicht übersteigen; `beginn` ist der Tag, an dem
    sie zu laufen beginnt (der Wortlaut nennt ihn nicht, Eingabe).
    @key 20000250/p70/abs3 -/
def ausfuehrungsfristInHoechstdauer (beginn fristEnde : Datum) : Bool := fristEnde.le (beginn.plusJahre 5)

/-- **§ 70 Abs 3 Satz 2**: Verlängerung **auf Antrag** um höchstens drei Jahre, nur wenn die Ausführung ohne Verschulden des
    Straßenverwalters verzögert wurde. `urspruenglichesEnde` ist das Ende der im Bescheid festgesetzten Frist, damit mehrere
    Verlängerungen zusammen drei Jahre nicht übersteigen (**Lesart**).
    @key 20000250/p70/abs3 -/
def verlaengerungZulaessig (antrag ohneVerschuldenVerzoegert : Bool) (urspruenglichesEnde neuesEnde : Datum) : Bool :=
  antrag && ohneVerschuldenVerzoegert && neuesEnde.le (urspruenglichesEnde.plusJahre 3)

/-- **§ 71 Abs 1**: Ist die Zahlung am Tag `zahltag` noch rechtzeitig, drei Monate nach `ab`? Fällt das rechnerische Ende
    auf einen freien Tag, ist der nächste Werktag `offen`. `none` vor dem 6. 5. 2025 (§ 71 heutige Fassung).
    @key 20000250/p71/abs1 -/
def zahlungRechtzeitig (ab zahltag : Datum) : Option Wertung :=
  if ab.lt giltAb71 || zahltag.jahr < 2000 then none else some (rechtzeitigMitOderOhneVerschiebung (ab.plusMonate 3) zahltag)

/-- **§ 66 Abs 5 Satz 2**: Der Ausgleich ist binnen drei Monaten nach der Leistung der Vergütungen zu erbringen (seit 1. 4. 1989; die
    Tagesrechnung beginnt 2000).
    @key 20000250/p66/abs5 -/
def ausgleichRechtzeitig (leistung zahltag : Datum) : Option Wertung :=
  if leistung.lt giltAb || leistung.jahr < 2000 || zahltag.jahr < 2000 then none
  else some (Enteignung.mitHemmung leistung (leistung.plusMonate 3) zahltag (rechtzeitigMitOderOhneVerschiebung (leistung.plusMonate 3) zahltag))

/-- **§ 71 Abs 2**: Statt Zahlung ist der Betrag beim Bezirksgericht zu hinterlegen: Fälle des § 1425 ABGB, Hypothek ohne
    Freistellungserklärung, Annahmeverweigerung.
    @key 20000250/p71/abs2/satz1
    @key 20000250/p71/abs2/lita
    @key 20000250/p71/abs2/litb
    @key 20000250/p71/abs2/litc -/
def hinterlegen (faellUnter1425 hypothekOhneFreistellung annahmeVerweigert : Bool) : Bool :=
  faellUnter1425 || hypothekOhneFreistellung || annahmeVerweigert

/-- **§ 71 Abs 4 Satz 1**: Bei Einräumung des Eigentums erlöschen alle privaten dinglichen und obligatorischen Rechte am Grundstück,
    soweit sie dem Zweck der Enteignung entgegenstehen.
    @key 20000250/p71/abs4/satz1 -/
def rechtErlischt (eigentumEnteignet rechtPrivatrechtlich stehtZweckEntgegen : Bool) : Bool :=
  eigentumEnteignet && rechtPrivatrechtlich && stehtZweckEntgegen

/-- **§ 71 Abs 3, 4 Satz 2, 5 und 6**: Der Enteigner erwirbt mit dem rechtskräftigen Ausspruch; ausüben (Abs 5) darf er eingeräumte Nutzungsrechte,
    und eingeschränkt ausüben muss der Enteignete (Abs 6), erst nach Zahlung oder Hinterlegung;
    ebenso ist ein enteignetes Grundstück erst dann zu überlassen (Abs 4 Satz 2).
    @key 20000250/p71/abs4/satz2
    @key 20000250/p71/abs5
    @key 20000250/p71/abs6 -/
def ausuebungMoeglich (rechtskraeftig gezahltOderHinterlegt : Bool) : Bool := rechtskraeftig && gezahltOderHinterlegt

/-- **§ 71 Abs 7**: Ab der Erlassung des Bescheides sind dem Zweck entgegenstehende Veränderungen zu unterlassen; auf Antrag des
    Enteigners ist die Unterlassung aufzutragen.
    @key 20000250/p71/abs7 -/
def unterlassungAuftragen (nachBescheid entgegenstehendeVeraenderung antragEnteigner : Bool) : Bool :=
  nachBescheid && entgegenstehendeVeraenderung && antragEnteigner

/-- **§ 72**: Die Anmerkung im Grundbuch macht die Enteignung gegen jeden wirksam, der danach im Rang ein Recht erwirbt: dann `ja`; sonst
    sagt der Satz nichts (`offen`).
    @key 20000250/p72 -/
def wirktGegen (angemerkt eingetragenNachDerAnmerkung : Bool) : Wertung :=
  if angemerkt && eingetragenNachDerAnmerkung then .ja else .offen

/-! ## Sätze -/

/-- **Auf Antrag nach § 63 Abs 6 steht Abs 3 nicht entgegen**: Das Ergebnis ist dasselbe wie bei `restEnteignen`. -/
theorem antrag_abs6_wie_rest (anderes : Wertung) :
    eigentumEnteignungZulaessig anderes true .ja = restEnteignen true true .ja := by
  cases anderes <;> rfl

/-- **Mit rechtskräftiger Straßenbaubewilligung kommt es auf die Wertung zum Bedarf nicht mehr an.** -/
theorem bewilligung_ersetzt_bedarfspruefung (a3 : Bool) (w : Wertung) : bedarfNachgewiesen true a3 w = .ja := by
  cases a3 <;> rfl

/-- **Fehlt eine der vier Voraussetzungen feststehend, ist die Enteignung nicht notwendig**, gleich was bei den anderen offen ist. -/
theorem eine_voraussetzung_fehlt (a b c : Wertung) :
    notwendig .nein a b c = .nein ∧ notwendig a .nein b c = .nein ∧ notwendig a b .nein c = .nein ∧ notwendig a b c .nein = .nein := by
  cases a <;> cases b <;> cases c <;> decide

/-- **Mittelbare Folgen zählen nicht.** -/
theorem mittelbare_folgen_nicht (p : Posten) (h : p.unmittelbar = false) (ps : List Posten) :
    vergueteteNachteile (p :: ps) = vergueteteNachteile ps := by
  simp [vergueteteNachteile, zaehlt, h]

/-- **Ohne Verschulden-Freiheit gibt es keine Verlängerung**, auch nicht um einen Tag. -/
theorem keine_verlaengerung_bei_verschulden (a : Bool) (e n : Datum) : verlaengerungZulaessig a false e n = false := by
  cases a <;> rfl

/-- **Belastetes Grundstück, kein ausreichender Rest: ohne Zustimmung steht § 69 Abs 2 dem Übereinkommen entgegen.** -/
theorem hypothek_braucht_zustimmung (t r : Bool) (h : (t && r) = false) : uebereinkommenNichtAusgeschlossen true true t r false = .nein := by
  simp [uebereinkommenNichtAusgeschlossen, h]

/-! ## Beispiele -/

example : zulaessigFuerPrivatstrasse true false = .nein ∧ zulaessigFuerPrivatstrasse true true = .offen ∧
    zulaessigFuerPrivatstrasse false false = .offen := by decide
example : bedarfNachgewiesen false false .offen = .offen ∧ bedarfNachgewiesen false true .nein = .ja := by decide
example : bedarfNachgewiesen true false .nein = .ja := bewilligung_ersetzt_bedarfspruefung false .nein
example : notwendig .ja .ja .ja .ja = .ja ∧ notwendig .ja .ja .ja .offen = .offen ∧ notwendig .ja .nein .offen .ja = .nein := by decide
example : notwendig .nein .ja .offen .ja = .nein := (eine_voraussetzung_fehlt .ja .offen .ja).1
example : gegenstandAusgeschlossen true false = true ∧ gegenstandAusgeschlossen false true = true ∧ gegenstandAusgeschlossen false false = false := by decide
example : eigentumEnteignungZulaessig .ja false .ja = .nein ∧ eigentumEnteignungZulaessig .nein false .nein = .offen ∧
    eigentumEnteignungZulaessig .ja true .nein = .nein ∧ eigentumEnteignungZulaessig .ja true .offen = .offen := by decide
example : eigentumEnteignungZulaessig .ja true .ja = .ja := by rw [antrag_abs6_wie_rest]; rfl
example : restEnteignen true true .ja = .ja ∧ restEnteignen true false .ja = .nein ∧ restEnteignen false true .ja = .nein := by decide
example : erschlossenesGrundstueckEnteignen true 101 100 = true ∧ erschlossenesGrundstueckEnteignen true 100 100 = false ∧
    erschlossenesGrundstueckEnteignen false 101 100 = false := by decide
example : vergueteteNachteile [⟨100, true, false, false, false⟩, ⟨200, false, false, false, false⟩, ⟨300, true, true, false, false⟩,
    ⟨400, true, false, true, false⟩, ⟨500, true, false, false, true⟩] = 100 := by decide
example : vergueteteNachteile [⟨999, false, false, false, false⟩] = 0 := mittelbare_folgen_nicht ⟨999, false, false, false, false⟩ rfl []
example : wohnungszuschlagCent true 500 300 = 200 ∧ wohnungszuschlagCent true 200 300 = 0 ∧ wohnungszuschlagCent false 500 300 = 0 := by decide
example : form true false = .einmalig ∧ form false true = .einmalig ∧ form false false = .wiederkehrend := by decide
example : nachfestsetzungAbstandGenuegt ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some true ∧ nachfestsetzungAbstandGenuegt ⟨2026, 3, 2⟩ ⟨2027, 3, 1⟩ = some false ∧
    nachfestsetzungAbstandGenuegt ⟨1999, 12, 31⟩ ⟨2001, 1, 1⟩ = none := by decide +kernel
example : endgueltigSpaetestens ⟨2027, 5, 1⟩ ⟨2026, 1, 1⟩ = ⟨2028, 5, 1⟩ ∧ endgueltigSpaetestens ⟨2032, 1, 1⟩ ⟨2026, 1, 1⟩ = ⟨2031, 1, 1⟩ := by decide
example : alsBebaubarBewertet true true true = some true ∧ alsBebaubarBewertet true false true = some false ∧
    alsBebaubarBewertet true true false = some false ∧ alsBebaubarBewertet false true true = none := by decide
example : ausgleichCent 900 300 = 600 := by decide
example : uebereinkommenNichtAusgeschlossen true true false false false = .nein ∧ uebereinkommenNichtAusgeschlossen true true false false true = .ja ∧
    uebereinkommenNichtAusgeschlossen true true true true false = .ja ∧ uebereinkommenNichtAusgeschlossen false true false false false = .ja ∧
    uebereinkommenNichtAusgeschlossen true false false false false = .ja := by decide
example : uebereinkommenNichtAusgeschlossen false true true false false = .offen ∧ uebereinkommenNichtAusgeschlossen false true true true false = .ja := by decide
example : uebereinkommenNichtAusgeschlossen true true true false false = .nein := hypothek_braucht_zustimmung true false rfl
example : uebereinkommenNochMoeglich false ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧ uebereinkommenNochMoeglich false ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein ∧
    uebereinkommenNochMoeglich true ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ = some .nein ∧ uebereinkommenNochMoeglich false ⟨2013, 6, 1⟩ ⟨2013, 7, 1⟩ = none := by decide +kernel
example : uebereinkommenNochMoeglich false ⟨2020, 1, 15⟩ ⟨2020, 5, 1⟩ = some .offen ∧
    uebereinkommenNochMoeglich false ⟨2020, 1, 15⟩ ⟨2020, 6, 30⟩ = some .nein := by decide +kernel
example : ausfuehrungsfristInHoechstdauer ⟨2026, 3, 2⟩ ⟨2031, 3, 2⟩ = true ∧ ausfuehrungsfristInHoechstdauer ⟨2026, 3, 2⟩ ⟨2031, 3, 3⟩ = false ∧
    verlaengerungZulaessig true true ⟨2031, 3, 2⟩ ⟨2034, 3, 2⟩ = true ∧ verlaengerungZulaessig true true ⟨2031, 3, 2⟩ ⟨2034, 3, 3⟩ = false ∧
    verlaengerungZulaessig false true ⟨2031, 3, 2⟩ ⟨2032, 3, 2⟩ = false := by decide
example : verlaengerungZulaessig true false ⟨2031, 3, 2⟩ ⟨2031, 3, 3⟩ = false := keine_verlaengerung_bei_verschulden _ _ _
example : zahlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧ zahlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein ∧
    zahlungRechtzeitig ⟨2025, 5, 5⟩ ⟨2025, 6, 1⟩ = none := by decide +kernel
/- 3 Monate ab 18. 1. 2026 enden rechnerisch am Samstag, 18. 4.: am Montag, 20. 4., ist offen. -/
example : zahlungRechtzeitig ⟨2026, 1, 18⟩ ⟨2026, 4, 20⟩ = some .offen := by decide +kernel
example : ausgleichRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧ ausgleichRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein ∧
    ausgleichRechtzeitig ⟨1999, 3, 2⟩ ⟨2026, 6, 3⟩ = none := by decide +kernel
example : hinterlegen true false false = true ∧ hinterlegen false true false = true ∧ hinterlegen false false true = true ∧
    hinterlegen false false false = false := by decide
example : rechtErlischt true true true = true ∧ rechtErlischt true true false = false ∧ rechtErlischt false true true = false ∧
    rechtErlischt true false true = false := by decide
example : ausuebungMoeglich true true = true ∧ ausuebungMoeglich true false = false ∧ ausuebungMoeglich false true = false := by decide
example : unterlassungAuftragen true true true = true ∧ unterlassungAuftragen false true true = false ∧
    unterlassungAuftragen true false true = false ∧ unterlassungAuftragen true true false = false := by decide
example : wirktGegen true true = .ja ∧ wirktGegen true false = .offen ∧ wirktGegen false true = .offen := by decide

end AustrianLawLean.TirStrG.Enteignungsverfahren
