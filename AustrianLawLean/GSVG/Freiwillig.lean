import AustrianLawLean.GSVG.BeginnEnde
import AustrianLawLean.Grundlagen.Fristende

/-!
# GSVG: freiwillige Versicherung (§§ 8 bis 14)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 8 (`NOR40178445`), § 9
(`NOR40146851`), § 10 (`NOR40114540`), § 11 (`NOR12098478`), § 11a (`NOR40114559`), § 12 (`NOR40114541`), § 13
(`NOR12098480`), § 13a (`NOR40060130`), § 14 (`NOR40120881`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

Zitate:
* **§ 8 Abs 1 GSVG:** „wenn sie in den vorangegangenen zwölf Monaten mindestens 26 Wochen oder unmittelbar vorher mindestens
  sechs Wochen nach diesem oder einem anderen Bundesgesetz krankenversichert waren.“
* **§ 8 Abs 2 GSVG:** „innerhalb von sechs Monaten ab dem Tag der Zustellung dieser Verständigung“.
* **§ 9 Abs 1 GSVG:** „bis zur Vollendung des 60. Lebensjahres für ihre Person eine Zusatzversicherung auf Krankengeld“.
* **§ 12 Abs 1 lit b GSVG:** „in den letzten 24 Monaten vor dem Ausscheiden mindestens zwölf oder in den letzten fünf Jahren vor
  dem Ausscheiden jährlich mindestens drei Versicherungsmonate“.
* **§ 12 Abs 3 GSVG:** „bis zum Ende des sechsten auf das Ausscheiden aus der Pflichtversicherung bzw. auf das Ende des
  Anspruches auf die laufende Leistung folgenden Monates“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "GSVG §8" --gericht Vwgh` und `"GSVG §12"`: je 0 Treffer in den Rechtssätzen (die
Entscheidungstexte nicht durchsucht). Justiz, VfGH und BVwG: nicht abgefragt.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Lesart zur Fristenrechnung (§§ 8, 12):** Die Fristen rechnet `Grundlagen.Fristende.rechtzeitigAvgOderArt5`: ob ein Fristende an
einem freien Tag auf den nächsten Werktag rückt (AVG oder Art 5 EuFrÜb), ist für das GSVG nicht entschieden, daher im
Zweifelsbereich offen.

## Befunde

* **Krankenversicherung weiterversichern (`weiterversicherung_kv_grenzen`):** 26 Wochen in zwölf Monaten oder sechs Wochen
  unmittelbar davor; Antrag sechs Monate ab Zustellung der Verständigung.
* **Pensionsversicherung weiterversichern (`weiterversicherung_pv_frist`):** bis zum Ende des sechsten Monats nach dem
  Ausscheiden; mit 60 Versicherungsmonaten jederzeit.
* **Zusatzversicherung auf Krankengeld nur bis 60 (`zusatz_bis_60`).**
* **Ausschluss erst nach mehr als drei Monaten Rückstand (`ausschluss_mehr_als_drei`).**

## Annahmen

(1) „Vollendung des 60. Lebensjahres“: Das Alter ist die Zahl der vollendeten Lebensjahre; bis 59 Jahre möglich, ab 60 nicht.
(2) Die Satzungsermächtigungen (§§ 10, 11a) werden nur mit der Eingabe gerechnet, ob die Satzung die Versicherung vorsieht.
(3) 60 Versicherungsmonate (§ 12 Abs 5) ersetzen die Vorversicherung nach § 12 Abs 1 lit b (Lesart): Abs 5 sagt nur „jederzeit“,
Abs 8 nennt die 60 Monate aber „Vorversicherungszeit gemäß Abs. 5“.

## Mutationstest

`tools/mutiere.py`: 142 Mutanten, 139 gültig. Vier Überlebende des ersten Laufs: die sechs Monate in
`nachAblehnungFrist` (seither durch ein Beispiel gebunden) und drei Vertauschungen der Argumente von `frueherer` in
`endeZusatz` und `endeFormal`, die gleichwertig sind. `endeZusatz` und `endeFormal` haben keinen anderen gültigen
Mutanten; `fortsetzungsFristbeginn`, `beginnWeiterKv` und `endeWeiterKv` haben gar keinen.

## Nicht modelliert

* Die Satzung der SVS selbst (nicht gelesen), Beiträge der Weiterversicherten (§§ 30 ff.) und die Höhe der Höherversicherung.
* § 116 Abs 7 (Höchstgrenzen der Bildungszeiten) und § 119 (Ermittlung der Versicherungsmonate): Eingaben.

@nicht-modelliert p8/abs2/satz1: Pflicht des Versicherungsträgers zur Verständigung; die Folge (Fristbeginn mit Zustellung) rechnet weiterFrist
@nicht-modelliert p11/abs2: Ermächtigung der Satzung zur Wiederaufnahme; die Satzung wurde nicht gelesen, die Bedingungen bleiben offen
@nicht-modelliert p12/abs8a: sinngemäße Anwendung von Abs 8 auf eingetragene Partner, als Eingabe der Ehedauer mitgemeint
@nicht-modelliert p12/abs9/satz1: Verweis auf § 119 zur Zählung der Versicherungsmonate, die Zahl ist Eingabe
@nicht-modelliert p12/abs9/satz2: Verweis auf ASVG § 231 und BSVG § 110 zur Zählung der Versicherungszeiten, Eingabe
@nicht-modelliert p13a/abs3: Höchstgrenzen nach § 116 Abs 7, nicht gelesen; die Zahl der Monate bleibt ungeprüft

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 bis 14 GSVG | `weiterversicherung_kv_grenzen`, `weiterversicherung_pv_frist`, `zusatz_bis_60`, `ausschluss_mehr_als_drei`, `formalversicherung_schwellen`

namespace AustrianLawLean.GSVG.Freiwillig

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open AustrianLawLean.GSVG.BeginnEnde (monatsende naechsterErster spaeterer frueherer)

/-! ## § 8: Weiterversicherung in der Krankenversicherung -/

/-- § 8 Abs 1: Berechtigung: aus der GSVG-Pflichtversicherung ausgeschieden, Wohnsitz im Inland, nicht anderweitig
    krankenpflichtversichert und 26 Wochen in den vorangegangenen zwölf Monaten (verlängert um Zeiten nach lit a bis c,
    Eingabe `wochenIn12` schon für den verlängerten Zeitraum) oder sechs Wochen unmittelbar vorher.
    @key p8/abs1/satz1, p8/abs1/satz2, p8/abs1/lita, p8/abs1/litb, p8/abs1/litc -/
def kvBerechtigt (ausgeschieden inlandWohnsitz anderweitigKvPflicht : Bool) (wochenIn12 wochenUnmittelbarDavor : Nat) : Bool :=
  ausgeschieden && inlandWohnsitz && !anderweitigKvPflicht &&
    (decide (26 ≤ wochenIn12) || decide (6 ≤ wochenUnmittelbarDavor))

/-- § 8 Abs 2 Satz 2 und 3: Ist die Geltendmachung am Tag `antrag` rechtzeitig? Die sechs Monate laufen ab Zustellung der
    Verständigung; fiel das Ausscheiden in eine Zeit nach lit a bis c (`sperrzeitEnde`), erst ab deren Ende. Kommt die
    Verständigung erst nach diesem Ende, sagt Satz 3 nicht klar, welcher Tag zählt: offen, wenn es darauf ankommt.
    @key p8/abs2/satz2, p8/abs2/satz3 -/
def weiterFrist (zustellung antrag : Datum) (sperrzeitEnde : Option Datum) : Wertung :=
  let ab (beginn : Datum) := rechtzeitigAvgOderArt5 (beginn.plusMonate 6) antrag
  match sperrzeitEnde with
  | none => ab zustellung
  | some e => if Datum.lt e zustellung && ab e != ab zustellung then .offen else ab e

/-- Wer nach § 8 Abs 3 die Versicherung fortsetzen kann. -/
inductive Fortsetzung where
  /-- Z 1: überlebende Angehörige nach § 83 oder Familienangehörige nach § 10. -/
  | ueberlebend (nachPensionist : Bool)
  /-- Z 2: früherer Ehegatte oder eingetragener Partner nach Nichtigerklärung, Aufhebung, Scheidung oder Auflösung. -/
  | geschieden
  /-- Z 3: im Inland zurückbleibende Angehörige nach Erwerbstätigkeit des Versicherten im Ausland. -/
  | auslandserwerb
  deriving DecidableEq, Repr

/-- § 8 Abs 3 Satz 2 (Antragsfrist) und Abs 6 Satz 2: Tag, mit dem die Frist und damit die Weiterversicherung beginnt.
    `tag`: Todestag, Ende der Versicherung des Pensionisten (§ 7 Abs 1 Z 6), Rechtskraft der Entscheidung oder
    Ausscheiden.
    @key p8/abs3/z3/satz2, p8/abs6/satz2 -/
def fortsetzungsFristbeginn (f : Fortsetzung) (tag : Datum) : Datum :=
  match f with
  | .ueberlebend _ => tag.folgetag
  | .geschieden => tag.folgetag
  | .auslandserwerb => tag

/-- § 8 Abs 3 und 4: Fortsetzung nur, wenn die Mindestdauer des Abs 1 erreicht war, der Wohnsitz im Inland liegt und keine
    Pflichtversicherung in der Krankenversicherung besteht.
    @key p8/abs3/satz1, p8/abs3/z1/satz1, p8/abs3/z1/lita, p8/abs3/z1/litb, p8/abs3/z2, p8/abs3/z3/satz1
    @key p8/abs3/z3/satz3, p8/abs4 -/
def fortsetzungZulaessig (mindestdauer inlandWohnsitz kvPflicht : Bool) : Bool := mindestdauer && inlandWohnsitz && !kvPflicht

/-- § 8 Abs 5: Nach Ablehnung der Bescheinigung nach § 6 Abs 2 oder des Pensionsantrages: noch innerhalb von sechs Monaten
    ab Ablehnung bzw. Zustellung.
    @key p8/abs5/satz1, p8/abs5/satz2 -/
def nachAblehnungFrist (ablehnung antrag : Datum) : Wertung := rechtzeitigAvgOderArt5 (ablehnung.plusMonate 6) antrag

/-- § 8 Abs 6 Satz 1 und 2 (Abs 5): Beginn der Weiterversicherung: unmittelbar nach dem Ende der vorangegangenen
    Versicherung; in den Fällen des Abs 5 am Tag nach der Zustellung des ablehnenden Bescheides.
    @key p8/abs6/satz1 -/
def beginnWeiterKv (ende : Datum) (ablehnungZugestellt : Option Datum) : Datum :=
  match ablehnungZugestellt with
  | some z => z.folgetag
  | none => ende.folgetag

/-- § 8 Abs 7: Ende durch Austritt (Ende des Monats der Erklärung) oder Ausschluss.
    @key p8/abs7/satz1, p8/abs7/z1, p8/abs7/z2 -/
def endeWeiterKv (austritt : Datum) : Datum := monatsende austritt

/-! ## §§ 9 bis 11a: Zusatz- und Familienversicherung -/

/-- § 9 Abs 1: Zusatzversicherung auf Krankengeld für Versicherte nach § 2 Abs 1, § 3 Abs 1 Z 2, §§ 14a und 14b bis zur
    Vollendung des 60. Lebensjahres.
    @key p9/abs1 -/
def zusatzMoeglich (versichertNachGenannten : Bool) (alter : Nat) : Bool := versichertNachGenannten && decide (alter < 60)

/-- § 9 Abs 2: Beginn: folgender Monatserster; innerhalb von vier Wochen nach der Verständigung über den Eintritt der
    Pflichtversicherung und auf ausdrücklichen Antrag mit dem Eintritt.
    @key p9/abs2/satz1, p9/abs2/satz2 -/
def beginnZusatz (antrag verstaendigung eintritt : Datum) (ruecktritt : Bool) : Datum :=
  if ruecktritt && Datum.le antrag (verstaendigung.plusTage 28) then eintritt else naechsterErster antrag

/-- § 9 Abs 3 und § 10 Abs 3 Satz 3: Ende durch Austritt (Monatsende) oder Ausschluss, spätestens mit dem Ausscheiden aus
    der Pflichtversicherung.
    @key p9/abs3/satz1, p9/abs3/z1, p9/abs3/z2, p9/abs3/s1, p10/abs3/satz3 -/
def endeZusatz (austritt : Datum) (ausscheiden : Option Datum) : Datum :=
  match ausscheiden with
  | none => monatsende austritt
  | some a => frueherer (monatsende austritt) a

/-- Verwandtschaft zur versicherten Person nach § 10 Abs 1. -/
inductive Angehoerige where
  /-- Z 1: Ehegatte, der nach § 83 Abs 6 oder 7 nicht als Angehöriger gilt. -/
  | ehegatte (giltNichtAlsAngehoerig : Bool)
  /-- Z 2: Verwandte in auf- und absteigender Linie außer Kindern, Seitenverwandte bis zum zweiten Grad, Verschwägerte
      gleichen Grades. -/
  | verwandte (kind : Bool)
  /-- Z 3: nicht verwandte Person in Hausgemeinschaft seit Monaten, die unentgeltlich den Haushalt führt; kein
      arbeitsfähiger Ehegatte oder Partner im Haushalt. -/
  | haushaltsfuehrung (monate : Nat) (unentgeltlich ehegatteImHaushalt : Bool)
  deriving DecidableEq, Repr

/-- § 10 Abs 1 und § 11a: Kann eine Familienversicherung für die Person abgeschlossen werden? `satzung`: die Satzung sieht sie
    vor (Wertung). Nach Z 3 nur für eine einzige Person (`schonEineNachZ3`).
    @key p10/abs1/satz1, p10/abs1/z1, p10/abs1/z2, p10/abs1/z3, p10/abs1/s1, p11a/t1 -/
def angehoerigeErfasst (a : Angehoerige) (schonEineNachZ3 : Bool) : Bool :=
  match a with
  | .ehegatte g => g
  | .verwandte kind => !kind
  | .haushaltsfuehrung m u e => decide (10 ≤ m) && u && !e && !schonEineNachZ3

/-- § 10 Abs 2: Zulässig nur bei gewöhnlichem Aufenthalt im Inland, ohne eigene Krankenversicherung und ohne
    Krankenfürsorge.
    @key p10/abs2 -/
def familienversicherung (satzung : Wertung) (a : Angehoerige) (schonEineNachZ3 inlandsaufenthalt selbstKrankenversichert
    krankenfuersorge : Bool) : Wertung :=
  (Wertung.ofBool (angehoerigeErfasst a schonEineNachZ3 && inlandsaufenthalt && !selbstKrankenversichert &&
    !krankenfuersorge)).und satzung

/-- § 10 Abs 3: Beginn: nächster Monatserster; mit ausdrücklichem Antrag innerhalb von vier Wochen nach der Verständigung mit
    dem Eintritt der Pflichtversicherung; nach einer früheren Versicherung oder Anspruchsberechtigung bei Anmeldung binnen
    sechs Wochen und Antrag unmittelbar anschließend.
    @key p10/abs3/satz1, p10/abs3/satz2, p10/abs3/satz4 -/
def beginnFamilie (anmeldung : Datum) (eintrittBeantragt : Option (Datum × Datum)) (vorversicherungEndeMitAntrag : Option Datum) :
    Datum :=
  match vorversicherungEndeMitAntrag with
  | some ende =>
      if Datum.le anmeldung (ende.plusTage 42) then ende.folgetag else naechsterErster anmeldung
  | none =>
      match eintrittBeantragt with
      | some (verstaendigung, eintritt) =>
          if Datum.le anmeldung (verstaendigung.plusTage 28) then eintritt else naechsterErster anmeldung
      | none => naechsterErster anmeldung

/-- § 11 Abs 1: Ausschluss möglich (Ermessen), wenn die Beiträge für mehr als drei aufeinanderfolgende Monate ganz oder
    teilweise rückständig sind, mit dem Ende des dritten Monats.
    @key p11/abs1 -/
def ausschlussMoeglich (rueckstandMonate : Nat) : Bool := decide (3 < rueckstandMonate)

/-! ## § 12: Weiterversicherung in der Pensionsversicherung -/

/-- Vorversicherung für die Weiterversicherung. -/
structure PvVor where
  /-- Versicherungsmonate in den letzten 24 Monaten vor dem Ausscheiden. -/
  inLetzten24 : Nat
  /-- Versicherungsmonate je Jahr der letzten fünf Jahre vor dem Ausscheiden, das kleinste. -/
  kleinstesJahr : Nat
  /-- Bescheidmäßig zuerkannte laufende Leistung aus der Versicherung nach lit a, ausgenommen Hinterbliebenenpension. -/
  hatteLeistung : Bool
  /-- Versicherungsmonate insgesamt ohne Zeiten der Selbstversicherung nach § 16a ASVG. -/
  gesamt : Nat
  deriving DecidableEq, Repr

/-- § 12 Abs 1 und 2: Berechtigung zur Weiterversicherung: ausgeschieden, zuletzt nach dem GSVG versichert, nicht
    pflichtversichert und ohne eigene laufende Leistung, mit der Vorversicherung nach lit b oder früherem Leistungsanspruch.
    Mit 60 Versicherungsmonaten (Abs 5) braucht es lit b nicht.
    @key p12/abs1/satz1, p12/abs1/lita, p12/abs1/litb, p12/abs1/s1, p12/abs2/satz1, p12/abs5 -/
def pvBerechtigt (ausgeschieden zuletztGsvg pvPflicht eigeneLeistung : Bool) (v : PvVor) : Bool :=
  ausgeschieden && zuletztGsvg && !pvPflicht && !eigeneLeistung &&
    (decide (12 ≤ v.inLetzten24) || decide (3 ≤ v.kleinstesJahr) || v.hatteLeistung || decide (60 ≤ v.gesamt))

/-- § 12 Abs 2 Satz 2 und § 13 Abs 1 Satz 2: Bei Erfüllung in mehreren Pensionsversicherungen nur eine nach Wahl.
    @key p12/abs2/satz2, p13/abs1/satz2 -/
def nurEine (gewaehlt : Nat) : Bool := decide (gewaehlt ≤ 1)

/-- § 12 Abs 3 und 4: Ist die Geltendmachung rechtzeitig? Bis zum Ende des sechsten folgenden Monats (bei Bescheid nach
    § 194 ab rechtskräftigem Abschluss; verlängert um Zeiten nach Abs 4, hier durch `ab` schon berücksichtigt). Mit 60
    Versicherungsmonaten jederzeit.
    @key p12/abs3/satz1, p12/abs3/satz2, p12/abs4/satz1, p12/abs4/lita, p12/abs4/litb, p12/abs4/litc, p12/abs4/litd -/
def pvFrist (ab antrag : Datum) (gesamtMonate : Nat) : Wertung :=
  if 60 ≤ gesamtMonate then .ja else rechtzeitigAvgOderArt5 (monatsende (ab.plusMonate 6)) antrag

/-- § 12 Abs 6: Der Versicherte wählt den Monatsersten, spätestens den auf den Antrag folgenden.
    @key p12/abs6/satz1, p12/abs6/satz2 -/
def beginnWeiterPvZulaessig (gewaehlt antrag : Datum) : Bool :=
  decide (gewaehlt.tag = 1) && Datum.le gewaehlt (naechsterErster antrag)

/-- § 12 Abs 7: Ende durch Austritt (Monatsende) oder bei mehr als sechs aufeinanderfolgenden unbezahlten Monaten mit dem
    Ende des letzten bezahlten Versicherungsmonats. `none`: keiner der beiden Gründe liegt vor.
    @key p12/abs7/satz1, p12/abs7/z1, p12/abs7/z2 -/
def endeWeiterPv (austritt : Option Datum) (unbezahlteMonate : Nat) (letzterBezahlter : Datum) : Option Datum :=
  match austritt with
  | some a => some (monatsende a)
  | none => if 6 < unbezahlteMonate then some (monatsende letzterBezahlter) else none

/-- § 12 Abs 8: Witwen und Witwer, die den Betrieb mindestens drei Jahre fortgeführt haben, rechnen die Ehezeit-Monate des
    Verstorbenen zur Vorversicherung nach Abs 5 hinzu.
    @key p12/abs8 -/
def witwenMonate (eigene verstorbeneInEhe jahreFortgefuehrt : Nat) : Nat :=
  if 3 ≤ jahreFortgefuehrt then eigene + verstorbeneInEhe else eigene

/-! ## §§ 13, 13a: Höherversicherung und Bildungszeiten -/

/-- § 13 Abs 1 und 2: Höherversicherung nur bei Pflicht- oder Weiterversicherung; bewirkt durch Zahlung des Beitrags.
    @key p13/abs1/satz1, p13/abs2 -/
def hoeherversichert (pflichtOderWeiter beitragGezahlt : Bool) : Bool := pflichtOderWeiter && beitragGezahlt

/-- § 13a Abs 1 und 2: Nachträgliche Selbstversicherung für Monate einer Bildungseinrichtung nach § 116 Abs 7 bei einem
    Träger mit mindestens einem Versicherungsmonat, Antrag bis zum Stichtag (nach dem Stichtag nur Beitragsentrichtung in
    einem vorher eingeleiteten Verfahren).
    @key p13a/abs1, p13a/abs2/satz1, p13a/abs2/satz2 -/
def nachtraeglich (bildungNach116Abs7 versicherungsmonatBeimTraeger : Bool) (antrag stichtag : Datum) : Bool :=
  bildungNach116Abs7 && versicherungsmonatBeimTraeger && Datum.le antrag stichtag

/-! ## § 14: Formalversicherung -/

/-- Versicherungszweig der Formalversicherung. -/
inductive Zweig where
  | kranken
  | pension
  deriving DecidableEq, Repr

/-- § 14 Abs 1 und 2: Beiträge ununterbrochen und unbeanstandet für drei (Kranken-) bzw. sechs Monate (Pensionsversicherung)
    für eine nicht versicherungspflichtige Person angenommen; nicht bei vermeintlicher Teilversicherung nach § 3 Abs 3;
    Ausnahmegründe der §§ 4, 5, 273 Abs 8 und § 5 FSVG bleiben in der Pensionsversicherung unberührt.
    @key p14/abs1/satz1, p14/abs1/lita, p14/abs1/litb, p14/abs1/s1/satz1, p14/abs1/s1/satz2, p14/abs1/s1/satz3
    @key p14/abs2 -/
def formalversicherung (zweig : Zweig) (pflichtig vermeintlicheTeilversicherung ausnahmegrundPv : Bool)
    (monateAngenommen : Nat) : Bool :=
  !pflichtig &&
    (match zweig with
     | .kranken => decide (3 ≤ monateAngenommen)
     | .pension => decide (6 ≤ monateAngenommen) && !vermeintlicheTeilversicherung && !ausnahmegrundPv)

/-- § 14 Abs 3: Ende mit dem Monatsende der Zustellung des Ausscheidensbescheides (soweit nicht freiwillige Versicherungen
    früher enden); in der Pensionsversicherung spätestens am Tag vor dem Stichtag.
    @key p14/abs3/satz1, p14/abs3/satz2, p14/abs3/satz3 -/
def endeFormal (zustellung : Datum) (pvStichtag frueheresEnde : Option Datum) : Datum :=
  let e := match frueheresEnde with
    | none => monatsende zustellung
    | some f => frueherer f (monatsende zustellung)
  match pvStichtag with
  | none => e
  | some s => frueherer e s.vortag

/-- § 14 Abs 4: Die Formalversicherung wirkt wie die Pflichtversicherung bzw. die freiwillige Versicherung.
    @key p14/abs4 -/
def wieVersichert (pflichtig formal : Bool) : Bool := pflichtig || formal

/-! ## Sätze -/

/-- Befund: 26 Wochen in zwölf Monaten oder sechs Wochen unmittelbar davor reichen, 25 und 5 Wochen nicht; wer anderweitig
    pflichtversichert ist, kann nicht. -/
theorem weiterversicherung_kv_grenzen :
    kvBerechtigt true true false 26 0 = true ∧ kvBerechtigt true true false 0 6 = true ∧
    kvBerechtigt true true false 25 5 = false ∧ kvBerechtigt true true true 52 6 = false ∧
    kvBerechtigt true false false 52 6 = false ∧ kvBerechtigt false true false 52 6 = false := by decide

/-- Befund: Die sechs Monate der Weiterversicherung in der Pensionsversicherung laufen bis zum Monatsende; wer 60
    Versicherungsmonate hat, ist nicht an die Frist gebunden. -/
theorem weiterversicherung_pv_frist :
    pvFrist ⟨2026, 1, 15⟩ ⟨2026, 7, 31⟩ 59 = .ja ∧ pvFrist ⟨2026, 1, 15⟩ ⟨2026, 8, 4⟩ 59 = .nein ∧
    pvFrist ⟨2026, 1, 15⟩ ⟨2030, 1, 1⟩ 60 = .ja := by decide +kernel

/-- Befund: Die Zusatzversicherung ist mit 59 möglich, mit 60 nicht. -/
theorem zusatz_bis_60 : zusatzMoeglich true 59 = true ∧ zusatzMoeglich true 60 = false ∧ zusatzMoeglich false 30 = false := by
  decide

/-- Befund: Ausschluss erst bei Rückstand über mehr als drei Monate. -/
theorem ausschluss_mehr_als_drei : ausschlussMoeglich 3 = false ∧ ausschlussMoeglich 4 = true := by decide

/-- Befund: Formalversicherung nach drei Monaten Krankenversicherung und sechs Monaten Pensionsversicherung, nicht bei
    Pflichtversicherten. -/
theorem formalversicherung_schwellen :
    formalversicherung .kranken false false false 3 = true ∧ formalversicherung .kranken false false false 2 = false ∧
    formalversicherung .pension false false false 6 = true ∧ formalversicherung .pension false false false 5 = false ∧
    formalversicherung .pension false true false 9 = false ∧ formalversicherung .pension false false true 9 = false ∧
    formalversicherung .kranken true false false 9 = false := by decide

example : weiterFrist ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ none = .ja ∧ weiterFrist ⟨2026, 1, 15⟩ ⟨2026, 8, 3⟩ none = .nein ∧
    weiterFrist ⟨2026, 1, 15⟩ ⟨2026, 8, 3⟩ (some ⟨2026, 3, 1⟩) = .ja ∧
    weiterFrist ⟨2026, 3, 10⟩ ⟨2026, 9, 9⟩ (some ⟨2026, 2, 10⟩) = .offen ∧
    weiterFrist ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ (some ⟨2026, 2, 10⟩) = .nein ∧ nachAblehnungFrist ⟨2026, 1, 15⟩ ⟨2026, 9, 1⟩ = .nein ∧
    nachAblehnungFrist ⟨2026, 1, 15⟩ ⟨2026, 7, 14⟩ = .ja := by decide +kernel

example : fortsetzungsFristbeginn (.ueberlebend false) ⟨2026, 3, 3⟩ = ⟨2026, 3, 4⟩ ∧
    fortsetzungsFristbeginn .geschieden ⟨2026, 3, 3⟩ = ⟨2026, 3, 4⟩ ∧
    fortsetzungsFristbeginn .auslandserwerb ⟨2026, 3, 3⟩ = ⟨2026, 3, 3⟩ ∧ fortsetzungZulaessig true true false = true ∧
    fortsetzungZulaessig false true false = false ∧ beginnWeiterKv ⟨2026, 3, 31⟩ none = ⟨2026, 4, 1⟩ ∧
    beginnWeiterKv ⟨2026, 3, 31⟩ (some ⟨2026, 5, 2⟩) = ⟨2026, 5, 3⟩ ∧ endeWeiterKv ⟨2026, 2, 3⟩ = ⟨2026, 2, 28⟩ := by decide

example : beginnZusatz ⟨2026, 3, 29⟩ ⟨2026, 3, 1⟩ ⟨2026, 2, 10⟩ true = ⟨2026, 2, 10⟩ ∧
    beginnZusatz ⟨2026, 3, 30⟩ ⟨2026, 3, 1⟩ ⟨2026, 2, 10⟩ true = ⟨2026, 4, 1⟩ ∧
    beginnZusatz ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ ⟨2026, 2, 10⟩ false = ⟨2026, 4, 1⟩ ∧
    endeZusatz ⟨2026, 3, 3⟩ none = ⟨2026, 3, 31⟩ ∧ endeZusatz ⟨2026, 3, 3⟩ (some ⟨2026, 3, 15⟩) = ⟨2026, 3, 15⟩ := by
  decide +kernel

example : familienversicherung .ja (.ehegatte true) false true false false = .ja ∧
    familienversicherung .offen (.ehegatte true) false true false false = .offen ∧
    familienversicherung .ja (.ehegatte false) false true false false = .nein ∧
    familienversicherung .ja (.verwandte false) false true false false = .ja ∧
    familienversicherung .ja (.verwandte true) false true false false = .nein ∧
    familienversicherung .ja (.haushaltsfuehrung 10 true false) false true false false = .ja ∧
    familienversicherung .ja (.haushaltsfuehrung 9 true false) false true false false = .nein ∧
    familienversicherung .ja (.haushaltsfuehrung 10 true false) true true false false = .nein ∧
    familienversicherung .ja (.ehegatte true) false false false false = .nein ∧
    familienversicherung .ja (.ehegatte true) false true true false = .nein ∧
    familienversicherung .ja (.ehegatte true) false true false true = .nein := by decide

example : beginnFamilie ⟨2026, 3, 10⟩ none none = ⟨2026, 4, 1⟩ ∧
    beginnFamilie ⟨2026, 3, 29⟩ (some (⟨2026, 3, 1⟩, ⟨2026, 2, 10⟩)) none = ⟨2026, 2, 10⟩ ∧
    beginnFamilie ⟨2026, 3, 30⟩ (some (⟨2026, 3, 1⟩, ⟨2026, 2, 10⟩)) none = ⟨2026, 4, 1⟩ ∧
    beginnFamilie ⟨2026, 3, 14⟩ none (some ⟨2026, 1, 31⟩) = ⟨2026, 2, 1⟩ ∧
    beginnFamilie ⟨2026, 3, 15⟩ none (some ⟨2026, 1, 31⟩) = ⟨2026, 4, 1⟩ := by decide +kernel

example : pvBerechtigt true true false false ⟨12, 0, false, 12⟩ = true ∧
    pvBerechtigt true true false false ⟨11, 3, false, 20⟩ = true ∧
    pvBerechtigt true true false false ⟨11, 2, false, 59⟩ = false ∧
    pvBerechtigt true true false false ⟨0, 0, true, 0⟩ = true ∧
    pvBerechtigt true true false false ⟨0, 0, false, 60⟩ = true ∧
    pvBerechtigt true false false false ⟨24, 12, false, 60⟩ = false ∧
    pvBerechtigt true true true false ⟨24, 12, false, 60⟩ = false ∧
    pvBerechtigt true true false true ⟨24, 12, false, 60⟩ = false := by decide

example : nurEine 1 = true ∧ nurEine 2 = false ∧ hoeherversichert true true = true ∧ hoeherversichert true false = false ∧
    wieVersichert false true = true ∧ wieVersichert false false = false := by decide

example : beginnWeiterPvZulaessig ⟨2026, 4, 1⟩ ⟨2026, 3, 10⟩ = true ∧ beginnWeiterPvZulaessig ⟨2026, 5, 1⟩ ⟨2026, 3, 10⟩ = false ∧
    beginnWeiterPvZulaessig ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = false := by decide

example : endeWeiterPv (some ⟨2026, 3, 5⟩) 0 ⟨2026, 1, 1⟩ = some ⟨2026, 3, 31⟩ ∧
    endeWeiterPv none 7 ⟨2026, 1, 10⟩ = some ⟨2026, 1, 31⟩ ∧ endeWeiterPv none 6 ⟨2026, 1, 10⟩ = none ∧
    witwenMonate 24 40 3 = 64 ∧ witwenMonate 24 40 2 = 24 := by decide

example : nachtraeglich true true ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧ nachtraeglich true true ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = false ∧
    nachtraeglich true false ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = false := by decide

example : endeFormal ⟨2026, 3, 10⟩ none none = ⟨2026, 3, 31⟩ ∧ endeFormal ⟨2026, 3, 10⟩ (some ⟨2026, 3, 15⟩) none = ⟨2026, 3, 14⟩ ∧
    endeFormal ⟨2026, 3, 10⟩ none (some ⟨2026, 2, 28⟩) = ⟨2026, 2, 28⟩ := by decide

example : nachAblehnungFrist ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ = .ja ∧ nachAblehnungFrist ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ = .nein := by
  decide +kernel

end AustrianLawLean.GSVG.Freiwillig
