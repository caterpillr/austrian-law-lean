import AustrianLawLean.UStG.Ausfuhr
import AustrianLawLean.UStG.Kleinunternehmer
import AustrianLawLean.UStG.Veranlagung

/-!
# Erwerbsschwelle, EU-Kleinunternehmen, Dreieck und Reiseausfuhr
Binnenmarkt Art 1 Abs 4–6, Art 25, UStG § 6 Abs 1 Z 27 und § 7 Abs 4.
Getrennte Tatbestandsprüfungen im Rechtsstand 2026, keine allgemeine Steuerfreiheit.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 § 6 (NOR40273856).

§ 6 Abs 1 Z 27 Strich 1 (Auszug): „der unionsweite Jahresumsatz übersteigt den Schwellenwert von 100 000 Euro im vorangegangenen Kalenderjahr nicht und im“

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* UStG 1994 § 7 (NOR40189963)
* UStG 1994 Art 1 (NOR40254357)
* UStG 1994 Art 6a (NOR40263815)
* UStG 1994 Art 25 (NOR40246183)

* UStG 1994 Art 12 (NOR40263813)
* ZollR-DG § 6a (NOR40218124)
* Zoll-TE-Inf-V 2019 § 3 (NOR40230733)
* Zoll-TE-Inf-V 2019 § 4 (NOR40230734)
## Rechtsprechung
EuGH C-580/16 und VwGH Ra 2015/15/0017 (ECLI:AT:VWGH:2018:RA2015150017.L00) zur ZM. Abzugrenzen ist EuGH C-247/21 Rn 51 und 61 zur fehlenden Schuldangabe. Die spätere Wirksamkeit ist durch den Vorlagebeschluss Ro 2024/15/0007 allein nicht entschieden.

## Nicht modelliert
@nicht-modelliert 10004929/art6a, 10004929/art12, 10004913/p6a: Ausländisches Meldeverfahren, Vorsteuer und Bewilligung sind gesondert zu prüfen.
@nicht-modelliert 20010511/p3/abs1, 20010511/p3/abs3-5, 20010511/p4/abs1, 20010511/p4/abs2/z2, 20010511/p4/abs3: Nur die Form der erteilten Bestätigung. Meldung des Ausfalls, Datenübermittlung, Ablehnung und Nachholung gesondert prüfen.
Nur die angegebenen Teilbedingungen für qualifizierte EU-Umsätze und Reiseausfuhr. Andere Befreiungen werden nicht geprüft.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004873/p6/abs1/satz1, 10004873/p6/abs1/z1-5, 10004873/p6/abs1/z5a, 10004873/p6/abs1/z5b, 10004873/p6/abs1/z6-26, 10004873/p6/abs1/z27/satz1-4: Nur die angegebenen Teilbedingungen für qualifizierte EU-Umsätze und Reiseausfuhr. Andere Befreiungen werden nicht geprüft.
@nicht-modelliert 10004873/p6/abs1/z27/strich2, 10004873/p6/abs1/z27/s1/satz4, 10004873/p6/abs1/z28, 10004873/p6/abs2-6, 10004873/p7/abs1-3, 10004873/p7/abs4/satz1-2: Nur die angegebenen Teilbedingungen für qualifizierte EU-Umsätze und Reiseausfuhr. Andere Befreiungen werden nicht geprüft.
@nicht-modelliert 10004873/p7/abs5-7, 10004929/art1/abs1-3, 10004929/art1/abs4/satz1, 10004929/art1/abs4/z1, 10004929/art1/abs5-10: Nur die angegebenen Teilbedingungen für qualifizierte EU-Umsätze und Reiseausfuhr. Andere Befreiungen werden nicht geprüft.
@nicht-modelliert 10004929/art25/abs1-2, 10004929/art25/abs4, 10004929/art25/abs7: Nur die angegebenen Teilbedingungen für qualifizierte EU-Umsätze und Reiseausfuhr. Andere Befreiungen werden nicht geprüft.
## Befunde
Luxury Trust C-247/21 Rn 51 und 61 betrifft den Schuldhinweis. Bühler C-580/16 Rn 49–60 betrifft die ZM. Andere UID-Mängel und ausländisches Recht bleiben gesondert zu prüfen. Bühler und VwGH 29.5.2018, Ra 2015/15/0017 betreffen die verspätete vollständige ZM bei nachgewiesenen Voraussetzungen. Luxury Trust und VwGH 15.12.2022, Ro 2020/13/0016 betreffen den fehlenden Schuldhinweis. Eine spätere erstmalige Ausstellung bleibt getrennt. Kein Vorsteuerabzug allein aus dem UID-Ersatzerwerb nach X/Facet. reiseMitBeleg erfasst nur Formen des Bewilligungsinhabers. Die gewöhnliche zollamtliche Bestätigung ist für reiseausfuhr extern zu qualifizieren. Art 6a und 12 BMR dienen der Abgrenzung. Verzicht bedeutet bereits wirksame Beendigung. Keine Übernahme einer inländischen Bindungsfrist. z3 steht für die Voraussetzungen des § 7 Abs 1 Z 3. Ausgabe ist der Periodenbeginn.
-/
-- Modultabelle: Erwerbsschwelle, EU-Kleinunternehmen, Dreieck und Reiseausfuhr | `schwelle_uebertritt_ganz`, `dreieck_ohne_vermerk`, `ohneZustimmung`
namespace AustrianLawLean.UStG.Handelsfaelle
open AustrianLawLean.Grundlagen
open AustrianLawLean.UStG.Veranlagung (Zeitraum)

/-- Nur die Ausnahme nach Art 1 Abs 4 bei sonst erfülltem Grundtatbestand.
    Qualifikation, wirksamer Verzicht und um Sonderwaren bereinigte Summen sind Eingaben.
    @key 10004929/art1/abs4/z2
    -/
def schwelle (qualifiziert verzicht sonderware : Bool) (vor bisher jetzt : Nat) : Bool :=
  qualifiziert && !verzicht && !sonderware && decide (vor ≤ 1100000 ∧ bisher + jetzt ≤ 1100000)

theorem schwelle_uebertritt_ganz (q v s : Bool) (a b c : Nat) (h : 1100000 < b+c) :
    schwelle q v s a b c = false := by simp [schwelle, Nat.not_le.mpr h]

/-- Unternehmen im übrigen Gemeinschaftsgebiet. Bestätigung bzw. erstmalige
    Mitteilung für Österreich nach Antrag im Ansässigkeitsstaat, noch aufrecht.
    Wiederverwendung des inländischen Grenztests nur für österreichische Umsätze.
    Die Toleranz wird niemals auf den Unionsumsatz übertragen.
    @key 10004873/p6/abs1/z27/strich1, 10004873/p6/abs1/z27/s1/satz1, 10004873/p6/abs1/z27/s1/satz2, 10004873/p6/abs1/z27/s1/satz3
    -/
def euBefreiung (tag : Datum) (wirksamAb : Option Datum) (verzicht : Bool)
    (atVor atJetzt euVor euJetzt : Nat) : Option Bool := do
  guard (tag.gueltig && decide (2025 ≤ tag.jahr))
  guard (atVor ≤ euVor ∧ atJetzt ≤ euJetzt)
  let some ab := wirksamAb | return false
  guard (ab.gueltig && decide (2025 ≤ ab.jahr))
  return ab.le tag && decide (euVor ≤ 10000000 ∧ euJetzt ≤ 10000000) &&
    Kleinunternehmer.befreit (Kleinunternehmer.lage true verzicht atVor atJetzt)

example : euBefreiung ⟨2026,6,1⟩ (some ⟨2024,1,1⟩) false 0 5000000 0 10000000 = none := by decide

structure Dreieck where
  reihe : Bool
  keinSitzOderBetriebImZiel : Bool
  uidAndererMitgliedstaat : Bool
  anschlussAnErfassten : Bool
  rechnungGrundmerkmale : Bool
  hinweisDreieck : Bool
  hinweisSchuld : Bool
  uidErwerber : Bool
  uidAbnehmer : Bool
  deriving Repr, DecidableEq

/-- Art 25 Abs 3–5 für Rechnung nach österreichischen Vorschriften.
    Bei Warenende im Ausland nur Prüfvergleich unter der Annahme gleichartiger
    Zielstaatsregeln, keine Entscheidung über das Recht des anderen Staates.
    Keine rückwirkende Heilung eines fehlenden Schuldhinweises unterstellt.
    @key 10004929/art25/abs3, 10004929/art25/abs5
    -/
def dreieck (d : Dreieck) : Bool :=
  d.reihe && d.keinSitzOderBetriebImZiel && d.uidAndererMitgliedstaat && d.anschlussAnErfassten &&
  d.rechnungGrundmerkmale && d.hinweisDreieck && d.hinweisSchuld && d.uidErwerber && d.uidAbnehmer

/-- Art 25 Abs 2 und 6 bei österreichischer Erwerber-UID. Nachweis der
    Voraussetzungen im Zielstaat ist gesondert erforderlich. Die Angabe des richtigen
    Meldezeitraums ist von der tatsächlichen Einreichungszeit zu unterscheiden.
    Bei falscher Periode ist die Korrektur offen. Zur Verspätung siehe vergleich.
    @key 10004929/art25/abs6
    -/
def nachweis (zielstaatBestaetigt uidAT uidZiel summeJeAbnehmer zeitraumRichtig : Bool) : Option Bool :=
  if !(zielstaatBestaetigt && uidAT && uidZiel && summeJeAbnehmer) then some false
  else if zeitraumRichtig then some true else none

example : nachweis true true true true false = none ∧
    nachweis true true true true true = some true := by decide

/-- § 7 Abs 1 Z 3 und Abs 4. Bei durchgehend nachträglicher Inanspruchnahme
    und bereits qualifiziertem Nachweis ist dessen Eingang maßgebend.
    @key 10004873/p7/abs4/satz3, 10004873/p7/abs4/satz4, 10004873/p7/abs4/satz5
    -/
def reiseausfuhr (z : Zeitraum) (r : Ausfuhr.Reisegepaeck) (eingang : Datum)
    (z3 einheitlich zuerstVersteuert hoeheNachgewiesen : Bool) : Option Datum := do
  let lieferung := r.lieferung
  guard (r.ausfuhr.gueltig && lieferung.le r.ausfuhr && r.ausfuhr.le eingang && Ausfuhr.gepaeckVoraussetzungen r)
  guard (hoeheNachgewiesen && z3 && einheitlich && zuerstVersteuert && lieferung.gueltig && eingang.gueltig && lieferung.le eingang)
  return ⟨eingang.jahr, (match z with | .monat => eingang.monat | .quartal => ((eingang.monat-1)/3)*3+1),1⟩

example : schwelle true false false 0 1000000 100000 = true ∧
    schwelle true false false 0 1000000 100001 = false ∧
    schwelle true false true 0 0 1 = false ∧
    euBefreiung ⟨2026,1,1⟩ (some ⟨2026,1,1⟩) false 0 5600000 0 10000001 = some false ∧
    euBefreiung ⟨2026,1,1⟩ (some ⟨2026,1,1⟩) false 0 5600000 0 10000000 = some true ∧
    dreieck ⟨true,true,true,true,true,true,false,true,true⟩ = false ∧
    reiseausfuhr .quartal ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,2,1⟩ true true true true = some ⟨2027,1,1⟩ := by decide
/-- Luxury Trust C-247/21 Rn 51 und 61. Kein rückwirkender Ersatz
    des fehlenden Schuldhinweises. Zur verspäteten ZM bei materiell
    erfüllten Bedingungen vgl. Bühler C-580/16 Rn 49–60. Keine Betrugsfälle.
    Die Wirkung anderer fehlender UID-Angaben bleibt offen. -/
inductive Meldestand where
  | rechtzeitig | spaeterVollstaendig | fehlt
  deriving DecidableEq, Repr

/-- Paar aus strenger Wortlautprüfung und unionsrechtlicher Lesart bei späterer vollständiger ZM. -/
def vergleich (d : Dreieck) (zm : Meldestand) : Option (Bool × Bool) :=
  if !d.hinweisSchuld then some (false,false)
  else if !d.uidAndererMitgliedstaat || !d.reihe || !d.keinSitzOderBetriebImZiel || !d.anschlussAnErfassten || zm == .fehlt then some (false,false)
  else if !dreieck d then none
  else some (zm == .rechtzeitig, true)

/-- Art 25 Abs 6. Maßgeblich ist der Entstehungszeitpunkt für die Anschlusslieferung,
    nicht der Rechnungsmonat nach Art 21 Abs 7. Ausgabe ist der Periodenbeginn. -/
def dreieckPeriode (z : Zeitraum) (schuld : Datum) : Option Datum := do
  guard schuld.gueltig
  let m := match z with | .monat => schuld.monat | .quartal => (schuld.monat-1)/3*3+1
  return ⟨schuld.jahr,m,1⟩

theorem dreieck_ohne_vermerk (d : Dreieck) (z : Meldestand) (h : d.hinweisSchuld = false) :
    vergleich d z = some (false,false) := by simp [vergleich,h]

example : euBefreiung ⟨2026,1,1⟩ none false 0 0 0 0 = some false ∧
    schwelle false false false 0 0 0 = false ∧ nachweis false true true true true = some false ∧
    vergleich ⟨true,true,false,true,true,true,true,true,true⟩ .rechtzeitig = some (false,false) ∧
    reiseausfuhr .quartal ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,2,1⟩ true true true false = none := by decide

example : vergleich ⟨true,true,true,true,true,true,true,true,true⟩ .spaeterVollstaendig =
    some (false,true) ∧ dreieckPeriode .quartal ⟨2026,5,12⟩ = some ⟨2026,4,1⟩ := by decide
/-- Form beim bewilligten Unternehmen nach § 6a ZollR-DG. Die materielle
    Ausfuhr und das Notfallverfahren selbst sind getrennt zu belegen.
    @key 20010511/p3/abs2, 20010511/p4/abs2/satz1, 20010511/p4/abs2/z1 -/
inductive Bestaetigung where
  | elektronisch | papier (anlage3 : Bool) | notfall (zustimmung anlage2 : Bool)
  deriving Repr, DecidableEq

def formGeprueft : Bestaetigung → Bool
  | .elektronisch => true
  | .papier muster => muster
  | .notfall zoll muster => zoll && muster

def reiseMitBeleg (z : Zeitraum) (r : Ausfuhr.Reisegepaeck) (eingang : Datum)
    (z3 einheitlich zuerstVersteuert hoehe : Bool) (beleg : Bestaetigung) : Option Datum := do
  guard (formGeprueft beleg)
  reiseausfuhr z r eingang z3 einheitlich zuerstVersteuert hoehe

theorem ohneZustimmung (m : Bool) : formGeprueft (.notfall false m) = false := rfl
example : formGeprueft (.papier true) ∧ formGeprueft (.notfall true true) := by decide

end AustrianLawLean.UStG.Handelsfaelle
