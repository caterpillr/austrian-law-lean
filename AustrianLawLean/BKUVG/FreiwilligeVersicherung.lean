import AustrianLawLean.BKUVG.Zeitraum

/-!
# Beamten-Kranken- und Unfallversicherung: Selbstversicherung, Weiterversicherung, Formalversicherung (§§ 7a, 7b, 8, 22c B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 7a (`NOR40243375`), § 7b (`NOR40211629`), § 8 (`NOR40172682`), § 22c (`NOR40211630`).
Ergänzend gelesen: § 76a Abs 3 ASVG mit dem Betrag 2027 von 37,80 Euro (Kundmachung BGBl. II Nr. 386/2026, dort „statt 36,14 € mit 37,80 €“).

Zitate:
* **§ 7a Abs 1 Satz 1:** „können sich, solange sie ihren Wohnsitz im Inland haben, auf Antrag selbstversichern.“
* **§ 7a Abs 4 Z 1:** „mit dem Tag des Beginnes der geringfügigen Beschäftigung, wenn der Antrag binnen sechs Wochen nach diesem Zeitpunkt gestellt wird,“
* **§ 7a Abs 5 Z 3:** „wenn der fällige Beitrag nicht binnen zwei Monaten nach Ablauf des Monates, für den er gelten soll, gezahlt worden ist, mit dem Ende des Monates, für den zuletzt ein Beitrag entrichtet worden ist.“
* **§ 7b Abs 1 Satz 1:** „wenn sie in den vorangegangenen zwölf Monaten mindestens 26 Wochen oder unmittelbar vorher mindestens sechs Wochen nach diesem oder einem anderen Bundesgesetz krankenversichert waren.“
* **§ 7b Abs 2 Satz 2:** „Das Recht auf Weiterversicherung ist innerhalb von sechs Monaten ab dem Tag der Zustellung dieser Verständigung bei der Versicherungsanstalt geltend zu machen.“
* **§ 7b Abs 6 Z 2:** „wenn die Beiträge für zwei Kalendermonate ganz oder teilweise rückständig sind, mit dem Ende des zweiten Kalendermonates, frühestens jedoch mit dem Ablauf des ersten vollen Kalendermonates, nach dem der Antrag auf Weiterversicherung gestellt wurde.“
* **§ 8 Abs 1:** „und für den vermeintlich Versicherten sechs Monate ununterbrochen die Beiträge unbeanstandet angenommen, so besteht ab dem Zeitpunkt, für den erstmals die Beiträge entrichtet worden sind, eine Formalversicherung.“
* **§ 22c Abs 1:** „Beitragsgrundlage für Weiterversicherte in der Krankenversicherung ist die Höchstbeitragsgrundlage (§ 19 Abs. 6).“
* **§ 22c Abs 2 Schlussteil Satz 1:** „jedoch nicht unter dem Dreißigfachen des nach § 76a Abs. 3 ASVG geltenden Mindestbetrages zuzulassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu `"B-KUVG §7b"` (OGH, VwGH: keine Treffer) und `"B-KUVG §8"`: ein Rechtssatz, VwGH keine Treffer.
* **OGH RS0083752 (ECLI:AT:OGH0002:1991:RS0083752):** »Die Formalversicherung hat nach § 12 Abs 5 BSVG - aber auch nach allen anderen in Betracht kommenden Sozialversicherungsgesetzen (§§ 21, 22 ASVG, § 8 B-KUVG, § 14 GSVG) - die gleichen Rechtswirkungen wie die Pflichtversicherung.« Das entspricht § 8 Abs 3; eine eigene Funktion braucht es nicht.

## Befunde

* **Selbstversicherung nur für Ausgenommene wegen Geringfügigkeit, Weiterversicherung nur mit Vorversicherungszeit (`bkuvg_weiter_vorversicherung`).**
* **Bei der Formalversicherung genügt der Antrag allein nicht: die Anmeldung muss vorbehaltlos und nicht vorsätzlich unrichtig gewesen sein und sechs Monate Beiträge angenommen worden sein (`bkuvg_formal_sechs_monate`).**
* **Die Weiterversicherten zahlen 2027 auf höchstens 7 410 Euro und mindestens 1 134 Euro (`bkuvg_weiter_grundlage_2027`).**

## Annahmen

* Die Wochen und Monate der Vorversicherung sind Eingaben; bei den zwölf Monaten sind die Zeiten der lit a bis c schon herausgerechnet.
* Die Frist nach § 7a Abs 4 Z 1 sind 42 Tage; bei einem freien Fristende bleibt die Rechtzeitigkeit offen.
* Bei der Herabsetzung nach § 22c Abs 2 ist eine beantragte Grundlage zwischen Mindestgrundlage und Höchstbeitragsgrundlage zu verstehen; ob die wirtschaftlichen Verhältnisse das rechtfertigen, ist eine Wertung.

## Nicht modelliert

* Die Unterbrechung von Fristen in der COVID-19-Pandemie 2020 (abgelaufen).
* Welche Träger die Beiträge einheben und die Wirkungen der Selbstversicherung im Einzelnen (§ 7a Abs 3) außer der Gleichstellung mit der Pflichtversicherung.
* Die Pflicht der Versicherungsanstalt zur Verständigung (§ 7b Abs 2 Satz 1) selbst: Eingabe ist der Tag der Zustellung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7a, 7b, 8, 22c B-KUVG (Selbst-, Weiter- und Formalversicherung, Beitragsgrundlage der Weiterversicherten) | `bkuvg_weiter_vorversicherung`, `bkuvg_formal_sechs_monate`, `bkuvg_weiter_grundlage_2027`, `bkuvg_selbst_beginn`

namespace AustrianLawLean.BKUVG.FreiwilligeVersicherung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.BKUVG.Zeitraum

/-! ## Selbstversicherung bei geringfügiger Beschäftigung (§ 7a) -/

/-- Die Tatsachen zur Selbstversicherung. -/
structure SelbstFall where
  /-- Nach § 2 Abs 1 Z 5 von der Krankenversicherung ausgenommen. -/
  geringfuegigAusgenommen : Bool
  /-- Sonst in der Kranken- oder Pensionsversicherung pflichtversichert; die Pensionsversicherungen nach § 8 Abs 1 Z 2 lit g ASVG, § 3 Abs 3 Z 4 GSVG, § 4a Z 4 BSVG zählen nicht. -/
  sonstPflichtversichert : Bool
  /-- Wohnsitz im Inland. -/
  wohnsitzInland : Bool
  /-- Gehört zu den in § 56 Abs 9 oder 10 genannten Personen. -/
  par56Abs9oder10 : Bool
  /-- Bescheidmäßig zuerkannte laufende Leistung aus einer eigenen gesetzlichen Pensionsversicherung. -/
  eigenePension : Bool

/-- § 7a Abs 1: Darf sich die Person selbstversichern (auf Antrag)?
    @key p7a/abs1/satz1 @key p7a/abs1/satz2 @key p7a/abs1/satz3 -/
def selbstversicherbar (f : SelbstFall) : Bool :=
  f.geringfuegigAusgenommen && !f.sonstPflichtversichert && f.wohnsitzInland && !f.par56Abs9oder10 && !f.eigenePension

/-- § 7a Abs 2: Erstreckt sich die Selbstversicherung auch auf die Pensionsversicherung (nach § 19a ASVG)? Die Ziffern der Z 1.
    @key p7a/abs2/satz1 @key p7a/abs2/z1 @key p7a/abs2/z2 
    @nicht-modelliert p7a/abs3: die Selbstversicherung wirkt wie eine Pflichtversicherung, soweit nichts anderes bestimmt ist; Folgen stehen in den jeweiligen Bestimmungen -/
def umfasstPv (z : Nat) : Bool := z == 5 || z == 17 || z == 21 || z == 22 || (25 ≤ z && z ≤ 28) || (31 ≤ z && z ≤ 33) || z == 37 || z == 39

/-- § 7a Abs 4: Beginn. `erstmals`: erste Inanspruchnahme. `fruehestens`: bei Wiederantrag nach Austritt oder Nichtzahlung das Ende der Sperre von drei Kalendermonaten.
    `rechtzeitig` ist die Rechtzeitigkeit des Antrags binnen sechs Wochen ab Beschäftigungsbeginn; bei `offen` ist auch der Beginn offen (`none`).
    @key p7a/abs4/satz1 @key p7a/abs4/z1 @key p7a/abs4/z2 -/
def selbstBeginn (erstmals : Bool) (beschaeftigungsBeginn antrag : Datum) (rechtzeitig : Wertung) (sperreBis : Datum) : Option Datum :=
  if erstmals then
    match rechtzeitig with
    | .ja => some beschaeftigungsBeginn
    | .nein => some antrag.folgetag
    | .offen => none
  else if sperreBis.lt antrag.folgetag then some antrag.folgetag else some sperreBis

/-- § 7a Abs 4 Z 1: Rechtzeitigkeit des Antrags binnen sechs Wochen. -/
def antragSechsWochen (beginn antrag : Datum) : Wertung := rechtzeitigMitOderOhneVerschiebung (beginn.plusTage 42) antrag

/-- § 7a Abs 5 Z 2 und 3: Sperre nach Austritt oder Nichtzahlung: frühestens nach drei vollen Kalendermonaten nach der Beendigung. -/
def sperreBis (ende : Datum) : Datum := (monatsletzter ⟨ende.jahr, ende.monat, 1⟩ |>.folgetag).plusMonate 3

/-- Wodurch die Selbstversicherung endet. -/
inductive SelbstEnde where
  /-- Wegfall der Voraussetzungen am Tag. -/
  | wegfall (tag : Datum)
  /-- Austritt. -/
  | austritt (tag : Datum)
  /-- Der fällige Beitrag wurde nicht binnen zwei Monaten nach dem Monat bezahlt; `zuletztBezahlt`: letzter Monat mit Beitrag. -/
  | nichtzahlung (zuletztBezahlt : Datum)
  deriving DecidableEq, Repr

/-- § 7a Abs 5: Ende.
    @key p7a/abs5/satz1 @key p7a/abs5/z1 @key p7a/abs5/z2 @key p7a/abs5/z3 -/
def selbstEnde : SelbstEnde → Datum
  | .wegfall t => t
  | .austritt t => t
  | .nichtzahlung m => monatsletzter m

/-! ## Weiterversicherung (§ 7b) -/

/-- Die Tatsachen zur Weiterversicherung. -/
structure WeiterFall where
  /-- Aus der Pflichtversicherung nach diesem Gesetz ausgeschieden. -/
  ausgeschieden : Bool
  /-- Wohnsitz im Inland. -/
  wohnsitzInland : Bool
  /-- In der Krankenversicherung nach diesem oder einem anderen Bundesgesetz pflichtversichert. -/
  pflichtversichert : Bool
  /-- Versicherungswochen in den vorangegangenen zwölf Monaten (verlängert um die Zeiten nach lit a bis c). -/
  wochenInZwoelfMonaten : Nat
  /-- Ununterbrochene Versicherungswochen unmittelbar vorher. -/
  wochenUnmittelbarVorher : Nat

/-- § 7b Abs 1 Satz 1 und Abs 3: die Mindestdauer.
    @key p7b/abs1/satz1 -/
def mindestdauer (f : WeiterFall) : Bool := decide (26 ≤ f.wochenInZwoelfMonaten) || decide (6 ≤ f.wochenUnmittelbarVorher)

/-- § 7b Abs 1: Weiterversicherungsrecht der ausgeschiedenen Person.
    @key p7b/abs1/satz1 -/
def weiterversicherbar (f : WeiterFall) : Bool := f.ausgeschieden && f.wohnsitzInland && !f.pflichtversichert && mindestdauer f

/-- § 7b Abs 1 Satz 2 lit a bis c: Zeiten, die die zwölf Monate verlängern, in Tagen. Der Präsenz- oder Ausbildungsdienst zählt nicht, wenn ohnehin Pflichtversicherung nach diesem Gesetz besteht.
    @key p7b/abs1/satz2 @key p7b/abs1/lita @key p7b/abs1/litb @key p7b/abs1/litc -/
def verlaengerungTage (anstaltspflege pflegegebuehren praesenz : Nat) (praesenzPflichtversichert : Bool) : Nat :=
  anstaltspflege + pflegegebuehren + (if praesenzPflichtversichert then 0 else praesenz)

/-- § 7b Abs 3: Wer die Versicherung nach Tod oder Eheende fortsetzen darf. -/
inductive Fortsetzer where
  /-- Überlebender Ehegatte oder eingetragener Partner (Z 1 lit a). -/
  | ueberlebenderEhegatte
  /-- Überlebende, nach § 56 als Angehörige geltende Person (Z 1 lit b). -/
  | ueberlebenderAngehoeriger
  /-- Früherer Ehegatte oder Partner nach Nichtigerklärung, Aufhebung, Scheidung oder Auflösung (Z 2). -/
  | frueherer
  /-- Sonst jemand. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 7b Abs 3: Fortsetzung durch Hinterbliebene oder frühere Ehegatten, sofern die Mindestdauer erreicht war, Wohnsitz im Inland, nicht pflichtversichert.
    @key p7b/abs3/satz1 @key p7b/abs3/z1 @key p7b/abs3/z2 @key p7b/abs3/s1/satz1 -/
def fortsetzbar (wer : Fortsetzer) (f : WeiterFall) : Bool :=
  wer != .sonstige && mindestdauer f && f.wohnsitzInland && !f.pflichtversichert

/-! @nicht-modelliert p7b/abs2/satz1: Die Anstalt muss eine Verständigung zustellen; erst mit deren Zustellung beginnt die Frist (Eingabe `zustellung`) -/

/-- § 7b Abs 2 Satz 2 und 3: Ende der Sechsmonatsfrist. Fällt das Ausscheiden in eine Zeit nach lit a bis c, beginnt sie erst mit deren Ende.
    @key p7b/abs2/satz2 @key p7b/abs2/satz3 -/
def antragsfristEnde (zustellung : Datum) (hemmungBis : Option Datum) : Datum :=
  match hemmungBis with
  | some e => (if zustellung.lt e then e else zustellung).plusMonate 6
  | none => zustellung.plusMonate 6

/-- § 7b Abs 3 Schlussteil Satz 2: Bei Tod oder Eheende beginnt die Frist am Tag danach. Dieser Tag ist schon ihr erster Tag, sie endet daher sechs Monate nach dem Ereignistag.
    @key p7b/abs3/s1/satz2 -/
def antragsfristEndeFortsetzung (ereignis : Datum) : Datum := ereignis.plusMonate 6

/-- § 7b Abs 5: Nachholen nach abgelehnter Bescheinigung für Pensionswerber: Pension binnen sechs Monaten nach Ausscheiden beantragt; Frist sechs Monate ab Ablehnung.
    @key p7b/abs5/satz1 -/
def nachholbar (pensionBinnenSechsMonaten : Bool) (ablehnung antrag : Datum) : Wertung :=
  und (ofBool pensionBinnenSechsMonaten) (rechtzeitigMitOderOhneVerschiebung (ablehnung.plusMonate 6) antrag)

/-- § 7b Abs 4 und 5 Satz 2: Beginn der Weiterversicherung: unmittelbar nach der vorangegangenen Versicherung oder Zeit, bei Fortsetzung mit dem Beginn der Antragsfrist,
    nach Abs 5 am Tag nach der Zustellung der Ablehnung.
    @key p7b/abs4/satz1 @key p7b/abs4/satz2 @key p7b/abs5/satz2 -/
def weiterBeginn (vorherEnde : Datum) (fortsetzung : Bool) (ereignis : Datum) (abgelehnt : Option Datum) : Datum :=
  match abgelehnt with
  | some a => a.folgetag
  | none => if fortsetzung then ereignis.folgetag else vorherEnde.folgetag

/-- § 7b Abs 6 Z 1: Austritt: Ende des Kalendermonats der Erklärung.
    @key p7b/abs6/z1 -/
def endeAustritt (erklaerung : Datum) : Datum := monatsletzter erklaerung

/-- § 7b Abs 6 Z 2: Rückstand für zwei Monate: Ende des zweiten rückständigen Monats, frühestens Ablauf des ersten vollen Monats nach dem Antrag.
    @key p7b/abs6/z2 @key p7b/abs6/satz1 -/
def endeRueckstand (zweiterMonat antrag : Datum) : Datum :=
  let a := monatsletzter zweiterMonat
  let b := monatsletzter ((monatsletzter antrag).folgetag)
  if a.lt b then b else a

/-! ## Formalversicherung (§ 8) -/

/-- Die Tatsachen zur Formalversicherung nach § 8 Abs 1 und 4. -/
structure FormalFall where
  /-- Die Person unterliegt nach diesem oder einem anderen Bundesgesetz nicht der Versicherung. -/
  nichtVersicherungspflichtig : Bool
  /-- Anmeldung vorbehaltlos erstattet. -/
  vorbehaltlos : Bool
  /-- Anmeldung vorsätzlich unrichtig. -/
  vorsaetzlichUnrichtig : Bool
  /-- Die Versicherungsanstalt hat den Bestand als gegeben angesehen. -/
  alsGegebenAngesehen : Bool
  /-- Ununterbrochen unbeanstandet angenommene Monatsbeiträge. -/
  monateAngenommen : Nat
  /-- Abs 4: Von Krankenversicherung wegen Geringfügigkeit ausgenommen und glaubhaft mitgeteilt, dass die Summe der Beitragsgrundlagen die Grenze im Monatsdurchschnitt übersteigen wird. -/
  mitteilungAbs4 : Bool
  /-- Abs 4 und 5: die Person hat die Mitteilung oder den Antrag widerrufen. -/
  widerrufen : Bool

/-- § 8 Abs 1 und 4: Besteht eine Formalversicherung ab dem ersten Beitragsmonat?
    @key p8/abs1 @key p8/abs4/satz1 -/
def formalversichert (f : FormalFall) : Bool :=
  (f.mitteilungAbs4 && decide (1 ≤ f.monateAngenommen) && !f.widerrufen) ||
  (f.nichtVersicherungspflichtig && f.vorbehaltlos && !f.vorsaetzlichUnrichtig && f.alsGegebenAngesehen && decide (6 ≤ f.monateAngenommen))

/-- § 8 Abs 5: Der Antrag auf Selbstversicherung eines vermeintlich Berechtigten führt entsprechend Abs 1 zur Formalversicherung; Widerruf beendet sie.
    @key p8/abs5/satz1 -/
def formalAusSelbstantrag (f : FormalFall) : Bool :=
  f.vorbehaltlos && !f.vorsaetzlichUnrichtig && f.alsGegebenAngesehen && decide (6 ≤ f.monateAngenommen) && !f.widerrufen

/-- § 8 Abs 2, 3, 4 Satz 2 und 5 Satz 2: Ende am Tag der früheren Beendigung nach § 6, sonst mit Zustellung des Ausscheidensbescheides, bei Abs 4 und 5 auch mit Widerruf.
    @key p8/abs2 @key p8/abs4/satz2 @key p8/abs5/satz2 @nicht-modelliert p8/abs3: Gleiche Rechtswirkungen wie eine zu Recht bestehende Versicherung; das Modell behandelt die Formalversicherung nicht eigens -/
def formalEnde (par6 zustellung widerruf : Option Datum) : Option Datum :=
  [par6, zustellung, widerruf].filterMap id |>.foldl (fun acc d => match acc with
    | none => some d
    | some a => some (if d.lt a then d else a)) none

/-! ## Beiträge der Weiterversicherten (§ 22c) -/

/-- § 76a Abs 3 ASVG: der tägliche Mindestbetrag in Cent; 2027 nach BGBl. II Nr. 386/2026 37,80 Euro. -/
def mindestTag : Nat → Option Nat
  | 2026 => some 3614
  | 2027 => some 3780
  | _ => none

/-- § 19 Abs 6 B-KUVG und BGBl. II Nr. 386/2026 § 7: Höchstbeitragsgrundlage je Monat in Cent. -/
def hbgMonat : Nat → Option Nat
  | 2026 => some 693000
  | 2027 => some 741000
  | _ => none

/-- § 22c Abs 1 und 2: Beitragsgrundlage der Weiterversicherten je Monat. Ohne Herabsetzung die Höchstbeitragsgrundlage; mit Antrag die beantragte, mindestens das Dreißigfache
    des Mindestbetrags, wenn die wirtschaftlichen Verhältnisse das rechtfertigen.
    @key p22c/abs1 @key p22c/abs2/satz1 @key p22c/abs2/z1 @key p22c/abs2/s1/satz1 -/
def weiterGrundlage (jahr : Nat) (beantragt : Option Nat) (gerechtfertigt : Wertung) : Option Nat :=
  match hbgMonat jahr, mindestTag jahr with
  | some h, some m =>
    match beantragt with
    | none => some h
    | some b =>
      match gerechtfertigt with
      | .ja => some (min h (max b (30 * m)))
      | .nein => some h
      | .offen => none
  | _, _ => none

/-- § 22c Abs 2 Z 2 und 3: Den Antrag darf auch der klagende Ehegatte oder Partner stellen, wenn das Urteil den Ausspruch nach § 61 Abs 3 EheG oder § 18 Abs 3 EPG enthält.
    @key p22c/abs2/z2 @key p22c/abs2/z3 -/
def antragsberechtigt (versicherter klagenderPartner verschuldensAusspruch : Bool) : Bool :=
  versicherter || (klagenderPartner && verschuldensAusspruch)

/-- § 22c Abs 2 Schlussteil Satz 2: Wirkung der Herabsetzung: ab Beginn der Weiterversicherung, wenn zugleich oder binnen der Frist beantragt, sonst ab dem Monatsersten nach dem Antrag.
    @key p22c/abs2/s1/satz2 -/
def herabsetzungAb (rechtzeitig : Bool) (beginn antrag : Datum) : Datum :=
  if rechtzeitig then beginn else (monatsletzter antrag).folgetag

/-- § 22c Abs 2 Schlussteil Satz 2: Die Herabsetzung gilt bis zum Ablauf des nächstfolgenden Kalenderjahres. -/
def herabsetzungBis (ab : Datum) : Datum := ⟨ab.jahr + 1, 12, 31⟩

/-- § 22c Abs 2 Schlussteil Satz 3 und 4: Erhöhung nur bei geänderten Verhältnissen und nur für die Zukunft.
    @key p22c/abs2/s1/satz3 @key p22c/abs2/s1/satz4 -/
def erhoehungWirkt (aenderung : Bool) (stichtag tag : Datum) : Bool := aenderung && stichtag.lt tag

/-- § 22c Abs 3 Satz 2 Z 1 und 2: Wird das Nettoeinkommen des Unterhaltspflichtigen nicht nachgewiesen: während der Ehe keine Herabsetzung, danach ein Unterhalt von 25 % der monatlichen Höchstbeitragsgrundlage.
    @key p22c/abs3/satz1 @key p22c/abs3/satz2 @key p22c/abs3/z1 @key p22c/abs3/z2 -/
def unterhaltOhneNachweis (eheAufrecht : Bool) (jahr : Nat) : Option (Option Nat) :=
  if eheAufrecht then some none else (hbgMonat jahr).map (fun h => some (h * 25 / 100))

/-- § 22c Abs 3 Schlussteil: Ist der Unterhalt uneinbringlich oder aussichtslos, zählt nur ein Vierzehntel dessen, was jährlich tatsächlich zufließt; sonst gilt die Forderung.
    @key p22c/abs3/s1 -/
def zurechnungMonat (uneinbringlich : Bool) (forderungMonat zugeflossenJahr : Nat) : Nat :=
  if uneinbringlich then zugeflossenJahr / 14 else forderungMonat

/-- § 22c Abs 4: Der Beitragssatz ist der der Pflichtversicherten (Hunderttausendstel); Rundung auf Cent kaufmännisch (Lesart).
    @key p22c/abs4 -/
def weiterBeitrag (satz grundlage : Nat) : Nat := (2 * grundlage * satz + 100000) / 200000

/-! ## Beispiele -/

/-- Ausgangsfall der Weiterversicherung: ausgeschieden, Inland, nicht pflichtversichert. -/
def beispielWeiter : WeiterFall :=
  { ausgeschieden := true, wohnsitzInland := true, pflichtversichert := false, wochenInZwoelfMonaten := 26, wochenUnmittelbarVorher := 0 }

/-- Befund: Es genügen 26 Wochen in zwölf Monaten oder sechs Wochen unmittelbar vorher; eine Woche weniger genügt nicht. -/
theorem bkuvg_weiter_vorversicherung :
    weiterversicherbar beispielWeiter = true ∧
    weiterversicherbar { beispielWeiter with wochenInZwoelfMonaten := 25 } = false ∧
    weiterversicherbar { beispielWeiter with wochenInZwoelfMonaten := 0, wochenUnmittelbarVorher := 6 } = true ∧
    weiterversicherbar { beispielWeiter with wochenInZwoelfMonaten := 0, wochenUnmittelbarVorher := 5 } = false ∧
    weiterversicherbar { beispielWeiter with wohnsitzInland := false } = false ∧
    weiterversicherbar { beispielWeiter with pflichtversichert := true } = false ∧
    weiterversicherbar { beispielWeiter with ausgeschieden := false } = false ∧
    fortsetzbar .frueherer beispielWeiter = true ∧ fortsetzbar .ueberlebenderEhegatte beispielWeiter = true ∧
    fortsetzbar .ueberlebenderAngehoeriger beispielWeiter = true ∧ fortsetzbar .sonstige beispielWeiter = false ∧
    verlaengerungTage 10 5 20 false = 35 ∧ verlaengerungTage 10 5 20 true = 15 := by decide

/-- Beispiele zu den Fristen und Endtagen der Weiterversicherung. -/
theorem bkuvg_weiter_fristen :
    antragsfristEnde ⟨2027, 1, 20⟩ none = ⟨2027, 7, 20⟩ ∧ antragsfristEnde ⟨2027, 1, 20⟩ (some ⟨2027, 3, 10⟩) = ⟨2027, 9, 10⟩ ∧
    antragsfristEndeFortsetzung ⟨2027, 1, 20⟩ = ⟨2027, 7, 20⟩ ∧
    weiterBeginn ⟨2027, 1, 31⟩ false ⟨2027, 3, 3⟩ none = ⟨2027, 2, 1⟩ ∧ weiterBeginn ⟨2027, 1, 31⟩ true ⟨2027, 3, 3⟩ none = ⟨2027, 3, 4⟩ ∧
    weiterBeginn ⟨2027, 1, 31⟩ false ⟨2027, 3, 3⟩ (some ⟨2027, 9, 30⟩) = ⟨2027, 10, 1⟩ ∧
    endeAustritt ⟨2027, 4, 7⟩ = ⟨2027, 4, 30⟩ ∧ endeRueckstand ⟨2027, 3, 1⟩ ⟨2027, 1, 10⟩ = ⟨2027, 3, 31⟩ ∧
    endeRueckstand ⟨2027, 1, 1⟩ ⟨2027, 1, 10⟩ = ⟨2027, 2, 28⟩ ∧
    nachholbar true ⟨2027, 2, 1⟩ ⟨2027, 7, 30⟩ = ja ∧ nachholbar false ⟨2027, 2, 1⟩ ⟨2027, 7, 30⟩ = nein ∧
    nachholbar true ⟨2027, 2, 1⟩ ⟨2027, 8, 3⟩ = nein := by decide +kernel

/-- Befund: Für die Formalversicherung braucht es sechs angenommene Monate (beim Abs 4 nicht). -/
theorem bkuvg_formal_sechs_monate :
    formalversichert ⟨true, true, false, true, 6, false, false⟩ = true ∧
    formalversichert ⟨true, true, false, true, 5, false, false⟩ = false ∧
    formalversichert ⟨false, true, false, true, 6, false, false⟩ = false ∧
    formalversichert ⟨true, false, false, true, 6, false, false⟩ = false ∧
    formalversichert ⟨true, true, true, true, 6, false, false⟩ = false ∧
    formalversichert ⟨true, true, false, false, 6, false, false⟩ = false ∧
    formalversichert ⟨false, false, false, false, 1, true, false⟩ = true ∧
    formalversichert ⟨false, false, false, false, 1, true, true⟩ = false ∧
    formalAusSelbstantrag ⟨true, true, false, true, 6, false, false⟩ = true ∧
    formalAusSelbstantrag ⟨true, true, false, true, 6, false, true⟩ = false ∧
    formalEnde (some ⟨2027, 3, 31⟩) (some ⟨2027, 2, 15⟩) none = some ⟨2027, 2, 15⟩ ∧
    formalEnde (some ⟨2027, 3, 31⟩) (some ⟨2027, 5, 15⟩) none = some ⟨2027, 3, 31⟩ ∧ formalEnde none none none = none := by decide +kernel

/-- Befund: 2027 liegt die Grundlage der Weiterversicherten zwischen 1 134 Euro und 7 410 Euro. -/
theorem bkuvg_weiter_grundlage_2027 :
    weiterGrundlage 2027 none ja = some 741000 ∧ weiterGrundlage 2027 (some 0) ja = some 113400 ∧
    weiterGrundlage 2027 (some 200000) ja = some 200000 ∧ weiterGrundlage 2027 (some 900000) ja = some 741000 ∧
    weiterGrundlage 2026 (some 0) ja = some 108420 ∧ weiterGrundlage 2027 (some 200000) nein = some 741000 ∧
    weiterGrundlage 2027 (some 200000) offen = none ∧ weiterGrundlage 2028 none ja = none ∧
    weiterBeitrag 7635 741000 = 56575 := by decide

/-- Beispiele zur Herabsetzung und zum Unterhalt. -/
theorem bkuvg_herabsetzung :
    antragsberechtigt true false false = true ∧ antragsberechtigt false true true = true ∧ antragsberechtigt false true false = false ∧
    herabsetzungAb true ⟨2027, 2, 1⟩ ⟨2027, 3, 5⟩ = ⟨2027, 2, 1⟩ ∧ herabsetzungAb false ⟨2027, 2, 1⟩ ⟨2027, 3, 5⟩ = ⟨2027, 4, 1⟩ ∧
    herabsetzungBis ⟨2027, 4, 1⟩ = ⟨2028, 12, 31⟩ ∧ erhoehungWirkt true ⟨2027, 4, 1⟩ ⟨2027, 5, 1⟩ = true ∧
    erhoehungWirkt true ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ = false ∧ unterhaltOhneNachweis false 2027 = some (some 185250) ∧
    unterhaltOhneNachweis true 2027 = some none ∧ zurechnungMonat true 50000 280000 = 20000 ∧ zurechnungMonat false 50000 280000 = 50000 := by
  decide +kernel

/-- Befund: Selbstversicherung: Beginn mit der Beschäftigung bei rechtzeitigem Antrag, sonst nach dem Antrag. -/
theorem bkuvg_selbst_beginn :
    selbstBeginn true ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ (antragSechsWochen ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩) (⟨2000, 1, 1⟩) = some ⟨2027, 1, 4⟩ ∧
    selbstBeginn true ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ (antragSechsWochen ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩) (⟨2000, 1, 1⟩) = some ⟨2027, 3, 2⟩ ∧
    selbstBeginn true ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ offen ⟨2000, 1, 1⟩ = none ∧
    sperreBis ⟨2027, 2, 15⟩ = ⟨2027, 6, 1⟩ ∧
    selbstBeginn false ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ nein (sperreBis ⟨2027, 2, 15⟩) = some ⟨2027, 6, 1⟩ ∧
    selbstBeginn false ⟨2027, 1, 4⟩ ⟨2027, 8, 1⟩ nein (sperreBis ⟨2027, 2, 15⟩) = some ⟨2027, 8, 2⟩ ∧
    selbstEnde (.nichtzahlung ⟨2027, 2, 1⟩) = ⟨2027, 2, 28⟩ ∧ selbstEnde (.austritt ⟨2027, 2, 10⟩) = ⟨2027, 2, 10⟩ ∧
    selbstEnde (.wegfall ⟨2027, 2, 11⟩) = ⟨2027, 2, 11⟩ := by decide +kernel

/-- Beispiele zu den Voraussetzungen der Selbstversicherung. -/
theorem bkuvg_selbst_voraussetzungen :
    selbstversicherbar ⟨true, false, true, false, false⟩ = true ∧ selbstversicherbar ⟨false, false, true, false, false⟩ = false ∧
    selbstversicherbar ⟨true, true, true, false, false⟩ = false ∧ selbstversicherbar ⟨true, false, false, false, false⟩ = false ∧
    selbstversicherbar ⟨true, false, true, true, false⟩ = false ∧ selbstversicherbar ⟨true, false, true, false, true⟩ = false ∧
    umfasstPv 17 = true ∧ umfasstPv 25 = true ∧ umfasstPv 28 = true ∧ umfasstPv 29 = false ∧ umfasstPv 31 = true ∧ umfasstPv 33 = true ∧
    umfasstPv 1 = false := by decide

/-- Die Ziffern, deren Selbstversicherung auch die Pensionsversicherung umfasst. -/
theorem bkuvg_tabelle_pv :
    (List.range 43).filter umfasstPv =
      [5, 17, 21, 22, 25, 26, 27, 28, 31, 32, 33, 37, 39] := by decide

/-- Fristen und Grenzen der freiwilligen Versicherung: sechs Wochen, Sperre, Fortsetzung, Formalversicherung. -/
theorem bkuvg_freiwillig_grenzen :
    antragSechsWochen ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = AustrianLawLean.Grundlagen.Wertung.Wertung.ja ∧
    antragSechsWochen ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ = AustrianLawLean.Grundlagen.Wertung.Wertung.nein ∧
    sperreBis ⟨2027, 3, 15⟩ = ⟨2027, 7, 1⟩ ∧ sperreBis ⟨2027, 3, 31⟩ = ⟨2027, 7, 1⟩ ∧
    fortsetzbar .ueberlebenderEhegatte { beispielWeiter with ausgeschieden := false } = true ∧
    formalversichert ⟨false, false, false, false, 0, true, false⟩ = false ∧ formalversichert ⟨false, false, false, false, 1, true, false⟩ = true ∧
    formalAusSelbstantrag ⟨false, true, false, true, 5, false, false⟩ = false ∧ formalAusSelbstantrag ⟨false, true, false, true, 6, false, false⟩ = true ∧
    formalEnde none none (some ⟨2027, 5, 1⟩) = some ⟨2027, 5, 1⟩ ∧ hbgMonat 2026 = some 693000 ∧
    weiterBeitrag 7635 1000000000000 = 76350000000 ∧ weiterBeitrag 7635 10000 = 764 := by decide +kernel

end AustrianLawLean.BKUVG.FreiwilligeVersicherung
