import AustrianLawLean.UStG.Ausfuhr
import AustrianLawLean.UStG.Kleinunternehmer
import AustrianLawLean.UStG.Veranlagung
import AustrianLawLean.Grundlagen.Wertung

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

## Geprüfte Beträge

Am 20.12.2026 gegen den RIS-Text gelesen: Erwerbsschwelle 11 000 Euro „im vorangegangenen Kalenderjahr nicht und im laufenden Kalenderjahr noch nicht überstiegen“ (Art 1 Abs 4 Z 2), unionsweite Schwelle 100 000 Euro (§ 6 Abs 1 Z 27), die 75-Euro-Grenze der Reiseausfuhr steht in Ausfuhr. Bei der Zoll-TE-Inf-V 2019 ist § 3 Abs 4 (200 Euro, drei Kalendertage) nicht modelliert.

## Rechtsprechung
EuGH C-580/16 und VwGH Ra 2015/15/0017 (ECLI:AT:VWGH:2018:RA2015150017.L00) zur ZM. Abzugrenzen ist EuGH C-247/21 Rn 51 und 61 zur fehlenden Schuldangabe. Die spätere Wirksamkeit ist durch den Vorlagebeschluss Ro 2024/15/0007 allein nicht entschieden.

## Verwaltungslesart

UStR 2000 Rz 4296 (Fassung Nr. 23, gültig ab 25.11.2026, abgerufen am 20.12.2026): Ohne fristgerecht ausgestellte Rechnung mit dem ausdrücklichen Hinweis auf Dreiecksgeschäft und Steuerschuldnerschaft des Abnehmers liegt kein Dreiecksgeschäft vor. Rz 4296a: Bei verspäteter, sonst richtiger ZM gilt der Erwerb als besteuert, wenn alle materiellen Voraussetzungen vorliegen. Das Modell führt die Verwaltungsmeinung nicht als Gesetz, sondern als eigene Spalte (Vergleich). Ein Eintrag im Richtlinienregister fehlt noch.

## Mutationstest

Letzter Lauf (`tools/mutiere.py`, 20.12.2026): 130 Mutanten, 128 gültig, 128 getötet, 0 überlebt, 2 ungültig.

## Nicht modelliert
@nicht-modelliert 10004929/art6a, 10004913/p6a: Ausländisches Meldeverfahren, Vorsteuer und Bewilligung sind gesondert zu prüfen.
@nicht-modelliert 20010511/p3/abs1, 20010511/p3/abs3-5, 20010511/p4/abs1, 20010511/p4/abs2/z2, 20010511/p4/abs3: Nur die Form der erteilten Bestätigung. Meldung des Ausfalls, Datenübermittlung, Ablehnung und Nachholung gesondert prüfen.
Nur die angegebenen Teilbedingungen für qualifizierte EU-Umsätze und Reiseausfuhr. Andere Befreiungen werden nicht geprüft.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004873/p6/abs1/satz1, 10004873/p6/abs1/z1-5, 10004873/p6/abs1/z5a, 10004873/p6/abs1/z5b, 10004873/p6/abs1/z6-26, 10004873/p6/abs1/z27/satz1-4: Nur die angegebenen Teilbedingungen für qualifizierte EU-Umsätze und Reiseausfuhr. Andere Befreiungen werden nicht geprüft.
@nicht-modelliert 10004873/p6/abs1/z27/strich2, 10004873/p6/abs1/z27/s1/satz4, 10004873/p6/abs1/z28, 10004873/p6/abs2-6, 10004873/p7/abs1-3, 10004873/p7/abs4/satz1-2: Nur die angegebenen Teilbedingungen für qualifizierte EU-Umsätze und Reiseausfuhr. Andere Befreiungen werden nicht geprüft.
@nicht-modelliert 10004873/p7/abs5-7, 10004929/art1/abs4/satz1, 10004929/art1/abs4/z1, 10004929/art1/abs5-10: Nur die angegebenen Teilbedingungen für qualifizierte EU-Umsätze und Reiseausfuhr. Andere Befreiungen werden nicht geprüft.
@nicht-modelliert 10004929/art25/abs1-2, 10004929/art25/abs4, 10004929/art25/abs7: Nur die angegebenen Teilbedingungen für qualifizierte EU-Umsätze und Reiseausfuhr. Andere Befreiungen werden nicht geprüft.
## Befunde
Luxury Trust C-247/21 Rn 51 und 61 betrifft den Schuldhinweis. Bühler C-580/16 Rn 49–60 betrifft die ZM. Andere UID-Mängel und ausländisches Recht bleiben gesondert zu prüfen. Bühler und VwGH 29.5.2018, Ra 2015/15/0017 betreffen die verspätete vollständige ZM bei nachgewiesenen Voraussetzungen. Luxury Trust und VwGH 15.12.2022, Ro 2020/13/0016 betreffen den fehlenden Schuldhinweis. Eine spätere erstmalige Ausstellung bleibt getrennt. Kein Vorsteuerabzug allein aus dem UID-Ersatzerwerb nach X/Facet. reiseMitBeleg erfasst nur Formen des Bewilligungsinhabers. Die gewöhnliche zollamtliche Bestätigung ist für reiseausfuhr extern zu qualifizieren. Art 6a und 12 BMR dienen der Abgrenzung. Verzicht bedeutet bereits wirksame Beendigung. Keine Übernahme einer inländischen Bindungsfrist. Die Voraussetzungen des § 7 Abs 1 Z 3 sind eine Eingabe. Ausgabe ist der Periodenbeginn. Eine Rückgängigmachung, deren Voraussetzungen feststehend fehlen, ist ein eigener Ausgang und nicht dasselbe wie eine unmögliche Eingabe.
-/
-- Modultabelle: Erwerbsschwelle, EU-Kleinunternehmen, Dreieck und Reiseausfuhr | `erwerbsschwelle_uebertritt_ganz`, `dreieck_ohne_schuldhinweis`, `dreieck_ohne_dreiecksvermerk`, `reiseausfuhr_ohne_hoehennachweis`, `notfall_ohne_zollzustimmung_kein_rueckgang`
namespace AustrianLawLean.UStG.Handelsfaelle
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.UStG.Veranlagung (Zeitraum)

/-- Nur die Ausnahme nach Art 1 Abs 4 bei sonst erfülltem Grundtatbestand: wahr heißt, der Erwerb liegt unter der
    Erwerbsschwelle und ist damit kein innergemeinschaftlicher Erwerb. Die Qualifikation des Erwerbers nach Z 1, der
    wirksame Verzicht nach Abs 5 und die Sonderwaren nach Abs 6 (neue Fahrzeuge, verbrauchsteuerpflichtige Waren) sind
    Eingaben, ebenso die um Sonderwaren bereinigten Entgelte in Cent: im Vorjahr, bisher im laufenden Jahr und des
    jetzigen Erwerbs. Genau 11 000 Euro gelten noch als nicht überstiegen.
    @key 10004929/art1/abs4/z2
    -/
def unterErwerbsschwelle (erwerberNachZ1 verzichtErklaert sonderware : Bool) (vorjahrCent bisherCent jetztCent : Nat) : Bool :=
  erwerberNachZ1 && !verzichtErklaert && !sonderware && decide (vorjahrCent ≤ 1100000 ∧ bisherCent + jetztCent ≤ 1100000)

/-- Überschreitet der Erwerb die Schwelle im laufenden Jahr, unterliegt er (und damit der ganze auslösende Erwerb) der
    Besteuerung: Die Ausnahme greift nicht, gleichgültig, wie hoch das Vorjahr war. -/
theorem erwerbsschwelle_uebertritt_ganz (q v s : Bool) (a b c : Nat) (h : 1100000 < b+c) :
    unterErwerbsschwelle q v s a b c = false := by simp [unterErwerbsschwelle, Nat.not_le.mpr h]

/-- Unternehmen im übrigen Gemeinschaftsgebiet. Bestätigung bzw. erstmalige
    Mitteilung für Österreich nach Antrag im Ansässigkeitsstaat, noch aufrecht.
    Wiederverwendung des inländischen Grenztests nur für österreichische Umsätze.
    Die Toleranz wird niemals auf den Unionsumsatz übertragen. Die Umsätze sind anrechenbare Umsätze in Cent
    (Österreich im Vorjahr und laufend, unionsweit im Vorjahr und laufend). Unmögliche Eingaben (Datum vor 2025,
    österreichischer Umsatz über dem unionsweiten) ergeben none; ohne Bestätigung ist die Befreiung nicht gegeben.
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

/-- Voraussetzungen des Dreiecksgeschäfts nach Art 25 Abs 3 bis 5. Die Tatsachen sind Pflichtfelder. Ob der Erwerb für eine
    anschließende Lieferung an einen im Inland erfassten Abnehmer erfolgt (Abs 3 lit c) und ob die Rechnung die Grundmerkmale
    erfüllt, sind Wertungen. -/
structure Dreieck where
  reihe : Bool
  keinSitzOderBetriebImZiel : Bool
  uidAndererMitgliedstaat : Bool
  anschlussAnErfassten : Wertung
  rechnungGrundmerkmale : Wertung
  hinweisDreieck : Bool
  hinweisSchuld : Bool
  uidErwerber : Bool
  uidAbnehmer : Bool
  deriving Repr, DecidableEq

/-- Art 25 Abs 3–5 für Rechnung nach österreichischen Vorschriften.
    Bei Warenende im Ausland nur Prüfvergleich unter der Annahme gleichartiger
    Zielstaatsregeln, keine Entscheidung über das Recht des anderen Staates.
    Keine rückwirkende Heilung eines fehlenden Schuldhinweises unterstellt. Feststehend fehlende Voraussetzungen
    ergeben nein, auch wenn die Wertungen offen sind (Kleene).
    @key 10004929/art25/abs3, 10004929/art25/abs5
    -/
def dreieck (d : Dreieck) : Wertung :=
  ((Wertung.ofBool (d.reihe && d.keinSitzOderBetriebImZiel && d.uidAndererMitgliedstaat && d.hinweisDreieck &&
      d.hinweisSchuld && d.uidErwerber && d.uidAbnehmer)).und d.anschlussAnErfassten).und d.rechnungGrundmerkmale

/-- Art 25 Abs 2 und 6 bei österreichischer Erwerber-UID. Nachweis der
    Voraussetzungen im Zielstaat ist gesondert erforderlich. Die Angabe des richtigen
    Meldezeitraums ist von der tatsächlichen Einreichungszeit zu unterscheiden. Die Summe je Abnehmer muss in der ZM
    angegeben sein. Bei falscher Periode ist die Korrektur offen: none. Zur Verspätung siehe vergleich.
    @key 10004929/art25/abs6
    -/
def nachweis (zielstaatBestaetigt uidAT uidZiel summeJeAbnehmerGemeldet zeitraumRichtig : Bool) : Option Bool :=
  if !(zielstaatBestaetigt && uidAT && uidZiel && summeJeAbnehmerGemeldet) then some false
  else if zeitraumRichtig then some true else none

example : nachweis true true true true false = none ∧
    nachweis true true true true true = some true := by decide

/-- Ausgang der Rückgängigmachung der Versteuerung bei der Reiseausfuhr. -/
inductive Rueckgang where
  /-- Ein Datum ist unmöglich oder die Reihenfolge von Lieferung, Ausfuhr und Eingang des Nachweises ist unmöglich. -/
  | unmoeglicheEingabe
  /-- Die Voraussetzungen stehen fest nicht erfüllt: Die Versteuerung wird in diesem Zeitraum nicht rückgängig gemacht. -/
  | nichtMoeglich
  /-- Die Form der Bestätigung ist nicht festgestellt (siehe Bestaetigung). -/
  | formNichtFestgestellt
  /-- Anfang des Voranmeldungszeitraums, in dem die Rückgängigmachung wirkt. -/
  | periodenbeginn (beginn : Datum)
  deriving DecidableEq, Repr

/-- Lieferung, Ausfuhr und Eingang des Nachweises sind gültige Tage in dieser Reihenfolge. -/
def eingabeMoeglich (r : Ausfuhr.Reisegepaeck) (eingang : Datum) : Bool :=
  r.lieferung.gueltig && r.ausfuhr.gueltig && eingang.gueltig && r.lieferung.le r.ausfuhr && r.ausfuhr.le eingang

/-- § 7 Abs 1 Z 3 und Abs 4. Bei durchgehend nachträglicher Inanspruchnahme
    und bereits qualifiziertem Nachweis ist dessen Eingang maßgebend. Eingaben: die Voraussetzungen des
    § 7 Abs 1 Z 3 und die gleichmäßige Handhabung (Satz 4), die vorherige Versteuerung und der Nachweis der Höhe
    (Satz 5). Fehlt eine davon feststehend, ist die Rückgängigmachung nicht möglich (eigener Ausgang), unmögliche
    Eingaben sind davon getrennt.
    @key 10004873/p7/abs4/satz3, 10004873/p7/abs4/satz4, 10004873/p7/abs4/satz5
    -/
def reiseausfuhr (z : Zeitraum) (r : Ausfuhr.Reisegepaeck) (eingang : Datum)
    (voraussetzungenAbs1Z3 einheitlich zuerstVersteuert hoeheNachgewiesen : Bool) : Rueckgang :=
  if !eingabeMoeglich r eingang then .unmoeglicheEingabe
  else if !(Ausfuhr.gepaeckVoraussetzungen r && hoeheNachgewiesen && voraussetzungenAbs1Z3 && einheitlich && zuerstVersteuert)
    then .nichtMoeglich
  else .periodenbeginn
    ⟨eingang.jahr, (match z with | .monat => eingang.monat | .quartal => ((eingang.monat-1)/3)*3+1), 1⟩

/-- Fehlt der Nachweis der Höhe feststehend, ist die Rückgängigmachung nicht möglich, bei jeder möglichen Eingabe. -/
theorem reiseausfuhr_ohne_hoehennachweis (z : Zeitraum) (r : Ausfuhr.Reisegepaeck) (eingang : Datum)
    (a b c : Bool) (h : eingabeMoeglich r eingang = true) :
    reiseausfuhr z r eingang a b c false = .nichtMoeglich := by
  simp [reiseausfuhr, h]

example : unterErwerbsschwelle true false false 0 1000000 100000 = true ∧
    unterErwerbsschwelle true false false 0 1000000 100001 = false ∧
    unterErwerbsschwelle true false true 0 0 1 = false ∧
    euBefreiung ⟨2026,1,1⟩ (some ⟨2026,1,1⟩) false 0 5600000 0 10000001 = some false ∧
    euBefreiung ⟨2026,1,1⟩ (some ⟨2026,1,1⟩) false 0 5600000 0 10000000 = some true ∧
    dreieck ⟨true,true,true,.ja,.ja,true,false,true,true⟩ = .nein ∧
    reiseausfuhr .quartal ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,2,1⟩ true true true true =
      .periodenbeginn ⟨2027,1,1⟩ := by decide

/-- Luxury Trust C-247/21 Rn 51 und 61. Kein rückwirkender Ersatz
    des fehlenden Schuldhinweises. Zur verspäteten ZM bei materiell
    erfüllten Bedingungen vgl. Bühler C-580/16 Rn 49–60. Keine Betrugsfälle.
    Die Wirkung anderer fehlender UID-Angaben bleibt offen. -/
inductive Meldestand where
  | rechtzeitig | spaeterVollstaendig | fehlt
  deriving DecidableEq, Repr

/-- Zwei Spalten: die strenge Prüfung nach dem Wortlaut des Art 25 und die unionsrechtliche Lesart bei späterer
    vollständiger ZM (EuGH Bühler C-580/16 Rn 49–60, in der Verwaltung UStR 2000 Rz 4296a). -/
structure Vergleich where
  wortlaut : Wertung
  unionsrecht : Wertung
  deriving DecidableEq, Repr

/-- Paar aus strenger Wortlautprüfung und unionsrechtlicher Lesart bei späterer vollständiger ZM. Feststehende Mängel
    zuerst: Ohne Schuldhinweis, ohne UID eines anderen Mitgliedstaats, ohne Reihengeschäft, mit Sitz im Zielstaat, mit
    verneintem Anschluss oder ohne ZM ist das Dreiecksgeschäft in beiden Spalten verneint (Luxury Trust, keine Heilung).
    Fehlen der Dreiecksvermerk, die Grundmerkmale der Rechnung oder eine UID, ist es nach dem Wortlaut verneint und
    unionsrechtlich offen (andere Mängel nicht entschieden; UStR 2000 Rz 4296 verneint bei verspätetem Vermerk das
    Dreiecksgeschäft). Sonst verlangt der Wortlaut die rechtzeitige ZM, die Unionsrechtsspalte nicht.
    @key 10004929/art25/abs6 -/
def vergleich (d : Dreieck) (zm : Meldestand) : Vergleich :=
  if !d.hinweisSchuld || !d.uidAndererMitgliedstaat || !d.reihe || !d.keinSitzOderBetriebImZiel ||
      d.anschlussAnErfassten == .nein || zm == .fehlt then ⟨.nein, .nein⟩
  else if !d.hinweisDreieck || !d.uidErwerber || !d.uidAbnehmer || d.rechnungGrundmerkmale == .nein then ⟨.nein, .offen⟩
  else ⟨(dreieck d).und (Wertung.ofBool (zm == .rechtzeitig)), dreieck d⟩

/-- Art 25 Abs 6. Maßgeblich ist der Entstehungszeitpunkt für die Anschlusslieferung,
    nicht der Rechnungsmonat nach Art 21 Abs 7. Ausgabe ist der Periodenbeginn. -/
def dreieckPeriode (z : Zeitraum) (schuld : Datum) : Option Datum := do
  guard schuld.gueltig
  let m := match z with | .monat => schuld.monat | .quartal => (schuld.monat-1)/3*3+1
  return ⟨schuld.jahr,m,1⟩

/-- Ohne den Schuldhinweis (Steuerschuldnerschaft des Abnehmers) ist das Dreiecksgeschäft in beiden Spalten verneint,
    gleichgültig, was sonst gegeben oder offen ist. -/
theorem dreieck_ohne_schuldhinweis (d : Dreieck) (z : Meldestand) (h : d.hinweisSchuld = false) :
    vergleich d z = ⟨.nein, .nein⟩ := by simp [vergleich, h]

/-- Fehlt allein der Dreiecksvermerk (die übrigen Voraussetzungen gegeben oder offen, ZM abgegeben), ist das
    Dreiecksgeschäft nach dem Wortlaut verneint, unionsrechtlich aber offen. -/
theorem dreieck_ohne_dreiecksvermerk (d : Dreieck) (z : Meldestand) (h1 : d.hinweisSchuld = true)
    (h2 : d.uidAndererMitgliedstaat = true) (h3 : d.reihe = true) (h4 : d.keinSitzOderBetriebImZiel = true)
    (h5 : d.anschlussAnErfassten ≠ .nein) (h6 : z ≠ .fehlt) (h7 : d.hinweisDreieck = false) :
    vergleich d z = ⟨.nein, .offen⟩ := by
  unfold vergleich
  have : (d.anschlussAnErfassten == .nein) = false := by simpa using h5
  have hz : (z == .fehlt) = false := by simpa using h6
  simp [h1, h2, h3, h4, h7, this, hz]

example : euBefreiung ⟨2026,1,1⟩ none false 0 0 0 0 = some false ∧
    unterErwerbsschwelle false false false 0 0 0 = false ∧ nachweis false true true true true = some false ∧
    vergleich ⟨true,true,false,.ja,.ja,true,true,true,true⟩ .rechtzeitig = ⟨.nein, .nein⟩ ∧
    vergleich ⟨true,true,true,.ja,.ja,false,true,true,true⟩ .rechtzeitig = ⟨.nein, .offen⟩ ∧
    vergleich ⟨true,true,true,.ja,.offen,true,true,true,true⟩ .rechtzeitig = ⟨.offen, .offen⟩ ∧
    reiseausfuhr .quartal ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,2,1⟩ true true true false = .nichtMoeglich ∧
    reiseausfuhr .quartal ⟨⟨2026,12,20⟩,⟨2026,12,19⟩,false,7501⟩ ⟨2027,2,1⟩ true true true true = .unmoeglicheEingabe := by
  decide

example : vergleich ⟨true,true,true,.ja,.ja,true,true,true,true⟩ .spaeterVollstaendig =
    ⟨.nein, .ja⟩ ∧ dreieckPeriode .quartal ⟨2026,5,12⟩ = some ⟨2026,4,1⟩ := by decide

/-- Form beim bewilligten Unternehmen nach § 6a ZollR-DG. Die materielle
    Ausfuhr und das Notfallverfahren selbst sind getrennt zu belegen. Beim Notfall gibt es die Zustimmung der Zollbehörde
    (§ 4 Abs 2 Z 1) und die Verwendung des Stempelmusters der Anlage 2, beim Papier das Muster der Anlage 3.
    @key 20010511/p3/abs2, 20010511/p4/abs2/satz1, 20010511/p4/abs2/z1 -/
inductive Bestaetigung where
  | elektronisch | papier (anlage3 : Bool) | notfall (zustimmung anlage2 : Bool)
  deriving Repr, DecidableEq

/-- Die Form der Bestätigung ist festgestellt (wahr). Falsch heißt nur: nicht festgestellt, kein Verbot. -/
def formFestgestellt : Bestaetigung → Bool
  | .elektronisch => true
  | .papier muster => muster
  | .notfall zoll muster => zoll && muster

/-- Reiseausfuhr mit der Bestätigung eines bewilligten Unternehmens: Ist die Form nicht festgestellt, ist die Rückgängigmachung
    nicht möglich (eigener Ausgang), sonst entscheidet die Reiseausfuhr. -/
def reiseMitBeleg (z : Zeitraum) (r : Ausfuhr.Reisegepaeck) (eingang : Datum)
    (voraussetzungenAbs1Z3 einheitlich zuerstVersteuert hoehe : Bool) (beleg : Bestaetigung) : Rueckgang :=
  if !formFestgestellt beleg then .formNichtFestgestellt
  else reiseausfuhr z r eingang voraussetzungenAbs1Z3 einheitlich zuerstVersteuert hoehe

/-- Ohne Zustimmung der Zollbehörde im Notfallverfahren gibt es keine Rückgängigmachung auf Grund der Bestätigung, auch bei
    sonst vollständigen Angaben. -/
theorem notfall_ohne_zollzustimmung_kein_rueckgang (z : Zeitraum) (r : Ausfuhr.Reisegepaeck) (eingang : Datum)
    (a b c d : Bool) (m : Bool) : reiseMitBeleg z r eingang a b c d (.notfall false m) = .formNichtFestgestellt := by
  simp [reiseMitBeleg, formFestgestellt]

example : formFestgestellt (.papier true) ∧ formFestgestellt (.notfall true true) ∧ !formFestgestellt (.papier false) := by decide

-- Grenzfälle: Schwellen genau auf der Grenze, Rechtsstand ab 2025, Quartalsbeginn, Vorrang feststehender Mängel.
example : unterErwerbsschwelle true false false 1100000 0 1 = true ∧
    unterErwerbsschwelle true false false 1100001 0 1 = false ∧
    unterErwerbsschwelle true false false 0 1099999 1 = true := by decide

example : euBefreiung ⟨2025,1,1⟩ (some ⟨2025,1,1⟩) false 0 0 0 0 = some true ∧
    euBefreiung ⟨2024,12,31⟩ (some ⟨2025,1,1⟩) false 0 0 0 0 = none ∧
    euBefreiung ⟨2026,13,1⟩ (some ⟨2026,1,1⟩) false 0 0 0 0 = none ∧
    euBefreiung ⟨2026,1,1⟩ (some ⟨2026,1,1⟩) false 0 0 10000000 0 = some true ∧
    euBefreiung ⟨2026,1,1⟩ (some ⟨2026,1,1⟩) false 0 0 10000001 0 = some false := by decide

example : reiseausfuhr .quartal ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,3,31⟩ true true true true = .periodenbeginn ⟨2027,1,1⟩ ∧
    reiseausfuhr .quartal ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,4,1⟩ true true true true = .periodenbeginn ⟨2027,4,1⟩ ∧
    reiseausfuhr .quartal ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,6,30⟩ true true true true = .periodenbeginn ⟨2027,4,1⟩ ∧
    reiseausfuhr .quartal ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,7,2⟩ true true true true = .periodenbeginn ⟨2027,7,1⟩ ∧
    reiseausfuhr .quartal ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,12,31⟩ true true true true = .periodenbeginn ⟨2027,10,1⟩ ∧
    reiseausfuhr .quartal ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,2,5⟩ true true true true = .periodenbeginn ⟨2027,1,1⟩ ∧
    reiseausfuhr .monat ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,5,5⟩ true true true true = .periodenbeginn ⟨2027,5,1⟩ := by decide

-- Ein feststehender Mangel schlägt den offenen: Fehlt zugleich der Dreiecksvermerk, bleibt die Unionsrechtsspalte trotzdem
-- verneint; nur wenn nichts anderes feststehend fehlt, ist sie offen.
example : vergleich ⟨false,true,true,.ja,.ja,false,true,true,true⟩ .rechtzeitig = ⟨.nein, .nein⟩ ∧
    vergleich ⟨true,false,true,.ja,.ja,false,true,true,true⟩ .rechtzeitig = ⟨.nein, .nein⟩ ∧
    vergleich ⟨true,true,false,.ja,.ja,false,true,true,true⟩ .rechtzeitig = ⟨.nein, .nein⟩ ∧
    vergleich ⟨true,true,true,.ja,.ja,false,false,true,true⟩ .rechtzeitig = ⟨.nein, .nein⟩ ∧
    vergleich ⟨true,true,true,.nein,.ja,false,true,true,true⟩ .rechtzeitig = ⟨.nein, .nein⟩ ∧
    vergleich ⟨true,true,true,.ja,.ja,false,true,true,true⟩ .fehlt = ⟨.nein, .nein⟩ ∧
    vergleich ⟨true,true,true,.ja,.ja,true,true,false,true⟩ .rechtzeitig = ⟨.nein, .offen⟩ ∧
    vergleich ⟨true,true,true,.ja,.ja,true,true,true,false⟩ .rechtzeitig = ⟨.nein, .offen⟩ ∧
    vergleich ⟨true,true,true,.ja,.nein,true,true,true,true⟩ .rechtzeitig = ⟨.nein, .offen⟩ := by decide

example : dreieckPeriode .quartal ⟨2026,3,31⟩ = some ⟨2026,1,1⟩ ∧ dreieckPeriode .quartal ⟨2026,4,1⟩ = some ⟨2026,4,1⟩ ∧
    dreieckPeriode .quartal ⟨2026,6,30⟩ = some ⟨2026,4,1⟩ ∧ dreieckPeriode .quartal ⟨2026,7,1⟩ = some ⟨2026,7,1⟩ ∧
    dreieckPeriode .quartal ⟨2026,12,5⟩ = some ⟨2026,10,1⟩ ∧ dreieckPeriode .quartal ⟨2026,2,5⟩ = some ⟨2026,1,1⟩ ∧
    dreieckPeriode .monat ⟨2026,5,5⟩ = some ⟨2026,5,1⟩ := by decide

example : formFestgestellt .elektronisch = true ∧
    reiseMitBeleg .quartal ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,2,1⟩ true true true true .elektronisch = .periodenbeginn ⟨2027,1,1⟩ ∧
    reiseMitBeleg .quartal ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,2,1⟩ false true true true .elektronisch = .nichtMoeglich ∧
    reiseMitBeleg .quartal ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,2,1⟩ true false true true .elektronisch = .nichtMoeglich ∧
    reiseMitBeleg .quartal ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,2,1⟩ true true false true .elektronisch = .nichtMoeglich ∧
    reiseMitBeleg .quartal ⟨⟨2026,12,20⟩,⟨2027,1,1⟩,false,7501⟩ ⟨2027,2,1⟩ true true true false .elektronisch = .nichtMoeglich := by decide

end AustrianLawLean.UStG.Handelsfaelle
