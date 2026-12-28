import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Rundung

/-!
# Bundesbahn-Pensionsgesetz (BB-PG): Ausmaß des Ruhegenusses mit Übergangsrecht und Kürzung

Gesetzesnummer `20001457` (BGBl. I Nr. 86/2001, zuletzt geändert durch BGBl. I Nr. 62/2026), Fassung vom 26. Dezember 2026,
RIS, CC BY 4.0. Dokumentnummern (NOR): § 1 `NOR40220091`, § 3a `NOR40020885` (ab 2003-01-01), § 5 `NOR40185830`
(ab 2016-07-31), § 6 `NOR40020565` (ab 2000-10-01), § 8 `NOR40043229` (ab 2004-01-01), § 64 `NOR40058621`,
§ 66 `NOR40239109`. Modelliert: §§ 1 Abs 12, 2a Abs 5, 3a Abs 1, 5 Abs 2, 3 und 5, 6 Abs 2,
8, 64 Abs 1 und 66 Abs 1 und 2.

## Wen das Gesetz erfasst

§ 1 Abs 1 nennt die Angestellten der Österreichischen Bundesbahnen, für die § 67 Abs 3 der Allgemeinen
Vertragsbedingungen (AVB) gilt oder die nach § 67 Abs 7 oder 8 AVB übergeleitet wurden, und Gleichgestellte
(§ 65 Abs 3 Z 5 AVB). Die AVB stehen nicht im RIS. Nach OGH 27. 2. 2003, 8 ObA 14/03x
(ECLI:AT:OGH0002:2003:008OBA00014.03X.0227.000), sind die AVB am 1. Jänner 1996 in Kraft getreten, und § 67 Abs 3 AVB
erfasst die vor ihrem Inkrafttreten nach der Besoldungsordnung 1963 Angestellten (Bundesbahn-Beamte). Wer zu diesem
Kreis gehört, hat also in aller Regel Dienstzeiten vor 2004. § 67 Abs 7 und 8 und § 65 Abs 3 Z 5 AVB sind nicht
gelesen. Ob jemand zum Kreis gehört, ist Voraussetzung aller Funktionen und wird nicht geprüft.

Zitate (Wortlaut der Norm; die Anmerkungen des RIS sind nicht mitzitiert):
* **§ 1 Abs 12 BB-PG:** „Auf Bedienstete, die nach dem 31. Dezember 1975 geboren sind, sind anstelle der für die vor dem 1. Jänner 1976 geborenen Beamtinnen und Beamten geltenden pensionsrechtlichen Vorschriften über das Beitrags- und Leistungsrecht die entsprechenden sozialversicherungsrechtlichen Vorschriften, insbesondere das Allgemeine Sozialversicherungsrecht (ASVG), BGBl. Nr. 189/1955, und das Allgemeine Pensionsgesetz (APG), BGBl. I Nr. 142/2004, anzuwenden.“
* **§ 3a Abs 1 BB-PG:** „Dem Beamten gebührt ein monatlicher Ruhegenuss, wenn seine ruhegenussfähige Gesamtdienstzeit mindestens zehn Jahre beträgt.“
* **§ 5 Abs 2 BB-PG:** „Für jeden vollen Monat, der zwischen dem Tag der Wirksamkeit der Versetzung in den Ruhestand und dem Tag liegt, […] ist der Ruhebezug (mit Ausnahme der Kinderzulage) um 0,35% zu vermindern. Die Kürzung darf insgesamt 15% nicht überschreiten. Bei Ruhestandsversetzungen nach § 2 Abs. 1 Z 4 oder § 2 Abs. 2 Z 6 findet keine Verminderung des Ruhebezuges statt.“
* **§ 5 Abs 3 BB-PG:** „Bei einer Ruhestandsversetzung nach § 2a beträgt das Ausmaß der Kürzung abweichend von Abs. 2 0,15% pro Monat, bei einer Ruhestandsversetzung nach § 2b 0,525% pro Monat.“
* **§ 5 Abs 5 BB-PG:** „Abs. 2 ist nur auf Beamte anzuwenden, die nach dem 31. Dezember 1954 geboren sind.“
* **§ 6 Abs 2 BB-PG:** „Die ruhegenussfähige Gesamtdienstzeit ist in vollen Jahren auszudrücken. Hiebei werden Bruchteile eines Jahres, wenn sie mindestens sechs Monate betragen, als ein volles Jahr gerechnet, andernfalls bleiben sie unberücksichtigt.“
* **§ 8 Abs 1 BB-PG:** „Der Ruhegenuss beträgt für die ersten zehn Dienstjahre 40% und für jedes weitere ruhegenussfähige Dienstjahr 1,229% und für jeden weiteren Dienstmonat 0,1024% der Ruhegenussberechnungsgrundlage. Das sich daraus ergebende Prozentausmaß ist auf zwei Kommastellen zu runden.“
* **§ 8 Abs 2 BB-PG:** „Das Höchstausmaß des Ruhegenusses beträgt 83% der Ruhegenussberechnungsgrundlage.“
* **§ 64 Abs 1 BB-PG:** „Abweichend von § 8 Abs. 1 sind die vor dem 1. Jänner 2004 angefallenen Zeiten der ruhegenussfähigen Gesamtdienstzeit ab dem 11. Dienstjahr mit 1,7% und das 35. Dienstjahr mit 2,2% der Ruhegenussberechnungsgrundlage pro Dienstjahr beim Ausmaß des Ruhegenusses zu veranschlagen.“
* **§ 66 Abs 1 BB-PG:** „Abschnitt XIII gilt nur für Beamte, die nach dem 31. Dezember 1954 und vor dem 1. Jänner 1976 geboren sind und sich am 31. Dezember 2004 im Dienststand befinden.“
  § 66 steht in Abschnitt XII; Abschnitt XIII enthält die Regeln für ab 1976 Geborene. Der Fehler steht schon im Gesetz selbst:
  BGBl. I Nr. 142/2004 (Pensionsharmonisierungsgesetz) fügt „Abschnitt XII“ mit § 66 Abs 1 und diesem Wortlaut ein, während die
  gleichzeitige Änderung des Pensionsgesetzes 1965 „Abschnitt XIII“ richtig verwendet. Das Modell liest den Satz als Abgrenzung
  der Parallelrechnung des § 66.
* **§ 66 Abs 2 BB-PG:** „Dem Beamten gebührt der nach den Bestimmungen dieses Bundesgesetzes bemessene Ruhebezug nur in dem Ausmaß, das dem Prozentausmaß nach § 8 bzw. § 64 Abs. 1 entspricht, das sich aus der vom Beamten bis zum 31. Dezember 2004 erworbenen ruhegenussfähigen Gesamtdienstzeit ergibt.“
* **§ 66 Abs 3 BB-PG (Auszug):** „Die Pension nach dem APG gebührt in dem Ausmaß, das der Differenz des Prozentsatzes nach Abs. 2 auf 100% entspricht.“

Zahlen in Tausendstel Prozent: 1 % ist 1000 (83 % sind 83000). Ausgegeben wird das Prozentausmaß, nicht der Betrag
in Euro. Den Betrag können die §§ 53b bis 53d und § 64 Abs 2 und 3 (Vergleichsberechnungen) erhöhen.

## Geltungsbeginn

§ 5 gilt in der heutigen Fassung seit 31. Juli 2016, § 8 seit 1. Jänner 2004, § 3a seit 1. Jänner 2003, § 6 seit
1. Oktober 2000. Die Fassung von § 5 vom 30. Juli 2016 entspricht in Abs 2, 3 und 5 dem heutigen Text; die Fassung von
2012 hatte die Ausnahme nach § 2 Abs 2 Z 6 noch nicht. Vor 2004 galt für § 8 die Staffel 40 %, je Jahr 1,7 % bis zum
34. und 2,2 % im 35. Jahr; § 64 Abs 1 führt sie für die vor 2004 angefallenen Zeiten fort. Die Funktionen rechnen nur
Versetzungen ab 31. Juli 2016 (`fassungAb`). Welche Sätze § 64 und § 66 in früheren Fassungen hatten, ist nicht geprüft;
das Modell beantwortet keine frühere Versetzung.

## Rechtsprechung

* VfGH 12. 12. 2013, G 53/2013, VfSlg 19832 (ECLI:AT:VFGH:2013:G53.2013): Der Antrag auf Aufhebung unter anderem des § 8 Abs 1
  und des § 64 Abs 1 BB-PG in der Fassung des Budgetbegleitgesetzes 2003 wurde im Hauptantrag zurückgewiesen, im ersten
  Eventualantrag abgewiesen: Die Verlängerung des Durchrechnungszeitraums, die längere Wartefrist und der geringere
  Steigerungsbetrag sind wegen der Übergangsregelungen nicht verfassungswidrig.
* OGH 27. 2. 2003, 8 ObA 14/03x (ECLI:AT:OGH0002:2003:008OBA00014.03X.0227.000): Personenkreis (siehe oben).
* OGH 26. 2. 2014, 9 ObA 15/14t (ECLI:AT:OGH0002:2014:009OBA00015.14T.0226.000): § 64 Abs 1 als Übergangsvorschrift
  zu § 8 Abs 1; vor 2004 angefallene Zeiten behalten ab dem elften Dienstjahr den früheren Prozentsatz. Entspricht dem
  Wortlaut.
* OGH 8. 8. 2007, 9 ObA 63/07s (ECLI:AT:OGH0002:2007:009OBA00063.07S.0808.000): § 37 Abs 1 BB-PG; wurde die
  Versetzung für einen Wirksamkeitsbeginn unter dem alten Recht beantragt und lagen die Voraussetzungen damals vor,
  gelten die alten Bemessungsregeln. Nicht modelliert; der Stichtag dieses Moduls ist der Tag, dessen Recht anzuwenden ist.

Zum Monatssatz des § 8 Abs 1 neben § 6 Abs 2 und zur Aufteilung eines angebrochenen Jahres auf die Zeit vor und ab
2004 wurde beim OGH (Entscheidungstexte) nichts Entscheidendes gefunden. Die Materialien sind nicht gelesen.

## Befunde

* **Für die erfassten Jahrgänge mit Zeiten vor 2004 gilt § 64 Abs 1.** Zeiten vor 2004 behalten 1,7 % je Jahr ab dem elften und 2,2 % im
  35. Jahr. Bei gleichen vollen Jahren und Restmonaten in `prozent` verringern mehr volle Jahre vor 2004 das Ausmaß nie (`mehr_altzeit_nie_weniger`). 35 Jahre nur nach altem Recht
  ergeben genau 83 % (`altrecht_35_jahre`).
* **Für die Jahrgänge 1955 bis 1975 ist das nur ein Teil der Pension** (§ 66): Wer am 31. Dezember 2004 im Dienststand
  war, erhält den Ruhebezug nur im Ausmaß des Prozentsatzes aus der Dienstzeit bis dahin; der Rest kommt als Pension
  nach dem APG (`bbpg_anteil_grenzen`, `bbpg_anteil_beispiel`).
* **Angebrochene Jahre können das Ergebnis offen lassen** (`monatssatz_beispiel`, `altzeit_angebrochen_beispiel`): § 8 Abs 1
  nennt einen Monatssatz, § 6 Abs 2 volle Jahre; und kein Text sagt, welchem Recht das Jahr gehört, in das der
  1. Jänner 2004 fällt. Das Modell gibt dann die kleinste und die größte der Lesarten aus. Bei vollen Jahren auf beiden
  Seiten steht das Ergebnis fest (`volle_jahre_stehen_fest`).
* **Die Kürzung des § 5 Abs 2** trifft nur nach dem 31. Dezember 1954 Geborene (§ 5 Abs 5) und ist mit 15 % gedeckelt.
  Ob der Deckel auch für §§ 2a und 2b gilt, sagt § 5 Abs 3 nicht (`kuerzung_schwer_grenze`, `kuerzung_vorzeitig_grenze`).
  So große Abstände dürften dort selten sein, weil §§ 2a und 2b selbst lange Dienstzeiten verlangen; bei § 2b kommen
  Kindererziehungszeiten in Betracht (§ 2b Abs 3). Das ist nicht im Modell geprüft.

## Lesarten

* **Monatssatz.** Gerechnet werden zwei Lesarten: nur volle Jahre nach § 6 Abs 2, oder volle Jahre ohne Aufrundung und
  0,1024 % je übrigem Monat.
* **Jahr des Übergangs.** Die Dienstjahre werden in zeitlicher Folge gezählt, die Zeit vor 2004 zuerst. Ein angebrochenes
  Jahr wird in einer Lesart dem alten, in der anderen dem neuen Recht zugerechnet. Eine anteilige Aufteilung dieses Jahres
  liegt zwischen den beiden. Nicht vertreten wird, § 6 Abs 2 für jeden Zeitraum gesondert anzuwenden, denn er spricht von
  der Gesamtdienstzeit.
* **Rundung** kaufmännisch auf zwei Kommastellen; der Text sagt nur ‚zu runden‘.
* **§ 5 Abs 5 bei § 2b.** § 5 Abs 3 weicht von Abs 2 im Ausmaß ab; Abs 5 beschränkt Abs 2 auf nach 1954 Geborene. Ob
  diese Grenze auch für § 2b gilt, sagt der Text nicht: `offen` (`kuerzung_vorzeitig_grenze`).
* **§ 5 Abs 2 bei Dienstunfähigkeit.** Die Monate zählen bis zum frühesten Zeitpunkt nach § 2 Abs 1 Z 1 oder 3 (Eingabe).

## Nicht modelliert

* Unmögliche Angaben (mehr Dienstmonate vor 2004, als zwischen Geburt und Ende 2003 liegen, oder mehr ab 2004, als bis zum
  Stichtag vergangen sind; § 2a vor dem 60., § 2b vor dem 62. Lebensjahr) geben `nichtGeregelt`. Die Altersgrenzen sind
  absichtlich niedrig angesetzt; die genauen Voraussetzungen der §§ 2 bis 2b und 60c prüft das Modell nicht.
* § 2 bis § 2b (Voraussetzungen der Versetzung), § 54a (Lebensmonate), § 60c (früheres Alter und weniger Dienstmonate für
  § 2b bei Wirksamkeit ab 2026): nur als Art der Versetzung und Monate. Von § 2a ist nur Abs 5 (Jahrgänge) modelliert.
* § 3a Abs 3 und 4 (Dienstunfähigkeit durch Krankheit, Dienstunfall): Eingabe `besondererFall`, dann `nichtGeregelt`.
* § 4 und § 5 Abs 1 (Berechnungs- und Bemessungsgrundlage in Euro), § 5 Abs 4 (Erhöhung nach dem 65. Lebensjahr).
* § 6 Abs 1, § 7, § 9 (Zurechnung): Die Monate sind Eingaben ohne zugerechnete Zeiten.
* §§ 53a bis 53d, § 64 Abs 2 und 3 (Vergleichsberechnungen in Euro); § 53a Abs 1 (Anspruch schon Ende 2002).
* § 66 Abs 3 bis 6 (Höhe der APG-Pension, Frühstarterbonus), §§ 67 bis 72, § 1 Abs 8 und 9.
* § 10 (günstigerer früherer Ruhegenuss; 75 % nach Verurteilung zu mehr als einem Jahr Freiheitsstrafe): Alle Sätze
  setzen voraus, dass kein Fall des § 10 vorliegt.
* Hinterbliebenenversorgung: `AustrianLawLean.BBPG.Witwen`, `AustrianLawLean.BBPG.Waisen`,
  `AustrianLawLean.BBPG.Hinterbliebene`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 12, 3a Abs 1, 5, 6 Abs 2, 8, 64 Abs 1, 66 BB-PG | `mehr_altzeit_nie_weniger`, `volle_jahre_stehen_fest`, `bbpg_anteil_grenzen`

namespace AustrianLawLean.BBPG.Ruhegenuss

open AustrianLawLean.Grundlagen

/-- Versetzungen vor diesem Tag beantwortet das Modul nicht (heutige Fassung von § 5, siehe Geltungsbeginn). -/
def fassungAb : Datum := { jahr := 2016, monat := 7, tag := 31 }

/-- § 1 Abs 12: Nach dem 31. Dezember 1975 geborene Bedienstete; für das Beitrags- und Leistungsrecht gelten ASVG und
APG. @key p1/abs12
@nicht-modelliert p1/abs1: Personenkreis nach den AVB, Voraussetzung aller Funktionen (Dateikopf)
@nicht-modelliert p1/abs2: Begriff Bundesbahnbeamte im Ruhestand
@nicht-modelliert p1/abs3-7: Begriffe für Hinterbliebene und Angehörige
@nicht-modelliert p1/abs8: Personen der Überleitungsverordnung 1949
@nicht-modelliert p1/abs9: Anwendung kraft Dienstvertrags
@nicht-modelliert p1/abs10: Sprachregel
@nicht-modelliert p1/abs11: Begriff der Österreichischen Bundesbahnen -/
def apgJahrgang (geburt : Datum) : Bool :=
  Datum.lt { jahr := 1975, monat := 12, tag := 31 } geburt

/-- § 6 Abs 2: Gesamtdienstzeit in vollen Jahren; Bruchteile ab sechs Monaten zählen als volles Jahr.
@key p6/abs2
@nicht-modelliert p6/abs1: Zusammensetzung der Gesamtdienstzeit; die Monate sind Eingabe -/
def volleJahre (monate : Nat) : Nat := (monate + 6) / 12

/-- § 3a Abs 1: Anspruch, wenn die Gesamtdienstzeit nach § 6 Abs 2 mindestens zehn Jahre beträgt. @key p3a/abs1
@nicht-modelliert p3a/abs2: Begriff Ruhebezug
@nicht-modelliert p3a/abs3-4: Dienstunfähigkeit und Dienstunfall, Eingabe besondererFall -/
def hatAnspruch (monate : Nat) : Bool := decide (10 ≤ volleJahre monate)

/-- Ruhegenussfähige Gesamtdienstzeit in Monaten, getrennt nach der Zeit vor dem 1. Jänner 2004 (§ 64 Abs 1) und ab
diesem Tag, ohne zugerechnete Zeiten (§ 9). -/
structure Dienstzeit where
  /-- Monate vor dem 1. Jänner 2004. -/
  vor2004 : Nat
  /-- Monate ab dem 1. Jänner 2004. -/
  ab2004 : Nat
  deriving DecidableEq, Repr

/-- Gesamtdienstzeit in Monaten. -/
def Dienstzeit.monate (d : Dienstzeit) : Nat := d.vor2004 + d.ab2004

/-- Ungerundetes Ausmaß in Zehntausendstel Prozent für `g` Dienstjahre (mindestens zehn), davon `p` vor 2004, und `r`
weitere Monate: 40 % für die ersten zehn Jahre; danach je Jahr vor 2004 1,7 % (bis zum 34.) und 2,2 % im 35. (§ 64
Abs 1), je Jahr ab 2004 1,229 % und je Monat 0,1024 % (§ 8 Abs 1). Noch nicht gedeckelt. @key p64/abs1 @key p8/abs1
@nicht-modelliert p64/abs2-3: Vergleichsruhebezug in Euro -/
def satz (g p r : Nat) : Nat :=
  400000 + 17000 * (min (min p g) 34 - 10) + (if 35 ≤ min p g then 22000 else 0)
    + 12290 * (g - max (min p g) 10) + 1024 * r

/-- § 8 Abs 1 und 2: höchstens 83 %, kaufmännisch auf zwei Kommastellen gerundet; Ergebnis in Tausendstel Prozent.
@key p8/abs1 @key p8/abs2 -/
def prozent (g p r : Nat) : Nat := rundeKaufmaennisch (min (satz g p r) 830000) 1 100 / 10

/-- Ergebnis zum Ausmaß in Tausendstel Prozent. -/
inductive Ausmass where
  /-- § 3a Abs 1: unter zehn Jahren kein Anspruch. -/
  | keinAnspruch
  /-- § 66 Abs 1: Die Parallelrechnung gilt nicht. -/
  | nichtAnwendbar
  /-- Fall nicht geregelt (Fassung, Datum, Jahrgang ab 1976, § 3a Abs 3 oder 4). -/
  | nichtGeregelt
  /-- Alle Lesarten ergeben denselben Satz. -/
  | prozent (p : Nat)
  /-- Die Lesarten (siehe Dateikopf) ergeben Sätze zwischen `unten` und `oben`. -/
  | offen (unten oben : Nat)
  deriving DecidableEq, Repr

/-- Die Ergebnisse der Lesarten: angebrochenes Jahr vor 2004 ab- oder aufgerundet, und volle Jahre nach § 6 Abs 2 oder
Jahre ohne Aufrundung mit Monatssatz. -/
def lesarten (d : Dienstzeit) : List Nat :=
  let m := d.monate
  let alt := [d.vor2004 / 12, (d.vor2004 + 11) / 12]
  let jahre : List (Nat × Nat) :=
    [(volleJahre m, 0), if 10 ≤ m / 12 then (m / 12, m % 12) else (volleJahre m, 0)]
  alt.flatMap fun p => jahre.map fun (g, r) => prozent g p r

/-- § 3a Abs 1, § 8 und § 64 Abs 1: Ausmaß für eine Dienstzeit; `prozent`, wenn alle Lesarten übereinstimmen. -/
def ausmass (d : Dienstzeit) : Ausmass :=
  if !hatAnspruch d.monate then .keinAnspruch
  else
    let unten := (lesarten d).foldl min 83000
    let oben := (lesarten d).foldl max 0
    if unten = oben then .prozent unten else .offen unten oben

/-- Zahl der Kalendermonate von `a` bis `b`, beide mitgezählt (0, wenn `b` davor liegt). -/
def monateSeit (a b : Datum) : Nat := 12 * b.jahr + b.monat + 1 - (12 * a.jahr + a.monat)

/-- Sind die Dienstmonate möglich? Vor 2004 höchstens so viele, wie zwischen Geburt und Ende 2003 liegen, ab 2004 höchstens so
viele, wie von Jänner 2004 bis zum Stichtag vergangen sind. -/
def monateMoeglich (stichtag geburt : Datum) (vor2004 ab2004 : Nat) : Bool :=
  decide (vor2004 ≤ monateSeit geburt ⟨2003, 12, 31⟩) && decide (ab2004 ≤ monateSeit ⟨2004, 1, 1⟩ stichtag)

/-- Ausmaß des Ruhegenusses bei Versetzung am Tag `stichtag`. `besondererFall`: Dienstunfähigkeit oder Dienstunfall
nach § 3a Abs 3 oder 4. Für Jahrgänge ab 1976 (§ 1 Abs 12) und bei unmöglichen Dienstmonaten `nichtGeregelt`. -/
def ruhegenuss (stichtag geburt : Datum) (besondererFall : Bool) (d : Dienstzeit) : Ausmass :=
  if !stichtag.gueltig || stichtag.lt fassungAb || !geburt.gueltig || apgJahrgang geburt || besondererFall ||
      !monateMoeglich stichtag geburt d.vor2004 d.ab2004 then
    .nichtGeregelt
  else ausmass d

/-- Geburt nach dem 31. Dezember 1954 (§ 5 Abs 5, § 66 Abs 1). -/
def nachStichtagGeboren (geburt : Datum) : Bool :=
  Datum.lt { jahr := 1954, monat := 12, tag := 31 } geburt

/-- § 66 Abs 1 und 2: Anteil, in dem der Ruhebezug nach diesem Gesetz gebührt (der Rest auf 100 % kommt als Pension
nach dem APG, Abs 3). `im2004` sind die Dienstmonate im Jahr 2004; der Anteil ist das Prozentausmaß nach § 8 bzw.
§ 64 Abs 1 aus der Zeit bis 31. Dezember 2004. Unter zehn Jahren bis dahin nennt der Text keinen Satz. Unmögliche Dienstmonate geben `nichtGeregelt`. @key p66/abs1
@key p66/abs2
@nicht-modelliert p66/abs3: Bemessung der APG-Pension
@nicht-modelliert p66/abs4: Zurechnung und zeitliche Lagerung; die Monate sind Eingabe ohne zugerechnete Zeiten
@nicht-modelliert p66/abs5-6: Gesamtpension und Frühstarterbonus -/
def anteil66 (stichtag geburt : Datum) (imDienststand2004 : Bool) (vor2004 im2004 : Nat) : Ausmass :=
  if !stichtag.gueltig || stichtag.lt fassungAb || !geburt.gueltig || decide (12 < im2004) ||
      !monateMoeglich stichtag geburt vor2004 im2004 then .nichtGeregelt
  else if !nachStichtagGeboren geburt || apgJahrgang geburt || !imDienststand2004 then .nichtAnwendbar
  else match ausmass { vor2004 := vor2004, ab2004 := im2004 } with
    | .keinAnspruch => .nichtGeregelt
    | a => a

/-- Ergebnis der Kürzung des Ruhebezugs (ohne Kinderzulage) in Tausendstel Prozent. -/
inductive Kuerzung where
  /-- Keine Verminderung: Versetzung nach § 2 Abs 1 Z 4 oder § 2 Abs 2 Z 6 (§ 5 Abs 2 letzter Satz). -/
  | keine
  /-- Nicht anwendbar: § 5 Abs 5 (Geburt bis 31. Dezember 1954) bzw. § 2a Abs 5 (Schwerarbeit). -/
  | nichtAnwendbar
  /-- Fall nicht geregelt (Fassung vor `fassungAb`, ungültiges Datum, Jahrgang ab 1976). -/
  | nichtGeregelt
  /-- Kürzung in Tausendstel Prozent. -/
  | prozent (p : Nat)
  /-- Offen: über 15 % (ob der Deckel des § 5 Abs 2 für §§ 2a und 2b gilt) oder § 2b bei Geburt bis 1954 (ob § 5
  Abs 5 gilt). -/
  | offen
  deriving DecidableEq, Repr

/-- Art der Ruhestandsversetzung, soweit § 5 sie unterscheidet. -/
inductive VersetzungsArt where
  /-- Alle übrigen Versetzungen, also § 2 Abs 1 Z 1, 2 oder 3 und § 2 Abs 2 Z 1 bis 5 (§ 5 Abs 2); die Monate zählen bis zum frühesten Zeitpunkt
  nach Z 1 oder 3 in Verbindung mit § 54a (Lesart). -/
  | allgemein
  /-- § 2a (Schwerarbeit): 0,15 % je Monat (§ 5 Abs 3). -/
  | schwerarbeit
  /-- § 2b (vorzeitig auf Antrag ab 63, nach § 60c ab 2026 für ältere Jahrgänge früher): 0,525 % je Monat (§ 5 Abs 3). -/
  | vorzeitig
  /-- § 2 Abs 1 Z 4 oder § 2 Abs 2 Z 6: keine Verminderung (§ 5 Abs 2 letzter Satz). -/
  | ausgenommen
  deriving DecidableEq, Repr

/-- Liegt der Stichtag vor dem frühesten Alter, in dem es die Versetzungsart geben kann (§ 2a: 60., § 2b: 62. Lebensjahr,
§ 60c)? Gezählt in Kalendermonaten, im Zweifel zugunsten der Angabe. -/
def zuJung (art : VersetzungsArt) (stichtag geburt : Datum) : Bool :=
  match art with
  | .schwerarbeit => decide (monateSeit geburt stichtag ≤ 12 * 60)
  | .vorzeitig => decide (monateSeit geburt stichtag ≤ 12 * 62)
  | _ => false

/-- Kürzung nach § 5 Abs 2 (allgemein: 0,35 % je vollem Monat, höchstens 15 %, nur für nach dem 31. Dezember 1954
Geborene), § 5 Abs 3 (§ 2a: 0,15 % je Monat, § 2b: 0,525 % je Monat), § 2a Abs 5 (§ 2a nicht für vor 1955 Geborene). `monate` sind die vollen Monate zwischen der
Wirksamkeit der Versetzung und dem frühesten Zeitpunkt nach § 2 und § 54a; diese Zahl ist Eingabe, nicht berechnet. Die
§§ 64 und 66 ändern an § 5 Abs 2, 3 und 5 nichts. Eine Versetzung nach § 2a vor dem 60. oder nach § 2b vor dem 62. Lebensjahr
ist unmöglich (`nichtGeregelt`). @key p5/abs2 @key p5/abs3 @key p5/abs5
@nicht-modelliert p5/abs1: Ruhegenussbemessungsgrundlage in Euro
@nicht-modelliert p5/abs4: Erhöhung bei Verbleib nach dem 65. Lebensjahr -/
def kuerzung (stichtag : Datum) (geburt : Datum) (art : VersetzungsArt) (monate : Nat) : Kuerzung :=
  if !stichtag.gueltig || stichtag.lt fassungAb || !geburt.gueltig || apgJahrgang geburt || zuJung art stichtag geburt then
    .nichtGeregelt
  else match art with
    | .ausgenommen => .keine
    | .allgemein =>
        if !nachStichtagGeboren geburt then .nichtAnwendbar
        else .prozent (min (350 * monate) 15000)
    | .schwerarbeit =>
        if !nachStichtagGeboren geburt then .nichtAnwendbar
        else if 150 * monate ≤ 15000 then .prozent (150 * monate) else .offen
    | .vorzeitig =>
        if !nachStichtagGeboren geburt then .offen
        else if 525 * monate ≤ 15000 then .prozent (525 * monate) else .offen

/-! ## Sätze -/

/-- Die Rundung des § 8 Abs 1 erhält die Reihenfolge. -/
theorem bbpg_runde_mono {a b : Nat} (h : a ≤ b) : rundeKaufmaennisch a 1 100 ≤ rundeKaufmaennisch b 1 100 := by
  unfold rundeKaufmaennisch
  exact Nat.mul_le_mul_left _ (Nat.div_le_div_right (by omega))

/-- § 8 Abs 2: `prozent` übersteigt nie 83 %. -/
theorem bbpg_prozent_hoechstens (g p r : Nat) : prozent g p r ≤ 83000 := by
  have h := bbpg_runde_mono (Nat.min_le_right (satz g p r) 830000)
  have h2 : rundeKaufmaennisch 830000 1 100 = 830000 := by decide
  unfold prozent
  omega

/-- § 64 Abs 1: Bei gleicher Zahl von Jahren und Monaten verringert mehr Zeit vor 2004 das Ausmaß nie. -/
theorem mehr_altzeit_nie_weniger (g p q r : Nat) (h : p ≤ q) : prozent g p r ≤ prozent g q r := by
  have hs : min (satz g p r) 830000 ≤ min (satz g q r) 830000 := by
    unfold satz
    split <;> split <;> omega
  have := bbpg_runde_mono hs
  unfold prozent
  omega

/-- Sind die Zeit vor 2004 und die Zeit ab 2004 volle Jahre, zusammen mindestens zehn, so stimmen alle Lesarten überein. -/
theorem volle_jahre_stehen_fest (a b : Nat) (h : 10 ≤ a + b) :
    ausmass { vor2004 := 12 * a, ab2004 := 12 * b } = .prozent (prozent (a + b) a 0) := by
  have hm : 12 * a + 12 * b = 12 * (a + b) := by omega
  have h1 : (12 * a) / 12 = a := by omega
  have h2 : (12 * a + 11) / 12 = a := by omega
  have h3 : volleJahre (12 * (a + b)) = a + b := by unfold volleJahre; omega
  have h4 : (12 * (a + b)) / 12 = a + b := by omega
  have h5 : (12 * (a + b)) % 12 = 0 := by omega
  have hl : lesarten { vor2004 := 12 * a, ab2004 := 12 * b } =
      [prozent (a + b) a 0, prozent (a + b) a 0, prozent (a + b) a 0, prozent (a + b) a 0] := by
    simp only [lesarten, Dienstzeit.monate, hm, h1, h2, h3, h4, h5, h, ↓reduceIte, List.flatMap_cons,
      List.flatMap_nil, List.map_cons, List.map_nil, List.cons_append, List.nil_append, List.append_nil]
  have hx := bbpg_prozent_hoechstens (a + b) a 0
  have han : hatAnspruch (12 * a + 12 * b) = true := by
    rw [hm]; unfold hatAnspruch; rw [h3]; exact decide_eq_true h
  have hu : min (min (min (min 83000 (prozent (a + b) a 0)) (prozent (a + b) a 0)) (prozent (a + b) a 0))
      (prozent (a + b) a 0) = prozent (a + b) a 0 := by omega
  have ho : max (max (max (max 0 (prozent (a + b) a 0)) (prozent (a + b) a 0)) (prozent (a + b) a 0))
      (prozent (a + b) a 0) = prozent (a + b) a 0 := by omega
  unfold ausmass
  simp only [Dienstzeit.monate, han, hl, List.foldl_cons, List.foldl_nil, hu, ho, Bool.not_true,
    Bool.false_eq_true, ↓reduceIte]

/-- Beispiel zum Satz: 15 Jahre vor 2004 und 22 Jahre ab 2004 ergeben 75,54 %. -/
example : ausmass { vor2004 := 180, ab2004 := 264 } = .prozent 75540 :=
  volle_jahre_stehen_fest 15 22 (by omega)

/-- Beispiel: Mit 16 statt 15 Jahren vor 2004 (37 Jahre) ist das Ausmaß nicht kleiner. -/
example : prozent 37 15 0 ≤ prozent 37 16 0 := mehr_altzeit_nie_weniger 37 15 16 0 (by omega)

/-- 35 Jahre zur Gänze vor 2004 ergeben genau 83 %: 40 % + 24 × 1,7 % + 2,2 %. 34 Jahre ergeben 80,8 %. -/
theorem altrecht_35_jahre : satz 35 35 0 = 830000 ∧ prozent 34 34 0 = 80800 := by
  decide

/-- § 3a Abs 1 mit § 6 Abs 2: 113 Monate geben keinen Anspruch, 114 Monate 40 %. -/
theorem bbpg_anspruch_grenze :
    ausmass { vor2004 := 113, ab2004 := 0 } = .keinAnspruch ∧
      ausmass { vor2004 := 114, ab2004 := 0 } = .prozent 40000 := by
  decide

/-- Monatssatz: 10 Jahre und 6 Monate ab 2004 ergeben je nach Lesart 40,61 % oder 41,23 %. -/
theorem monatssatz_beispiel : ausmass { vor2004 := 0, ab2004 := 126 } = .offen 40610 41230 := by
  decide

/-- Angebrochenes Jahr: 15 Jahre und 6 Monate vor 2004 bei 37 Jahren insgesamt ergeben 75,54 % oder 76,01 %. -/
theorem altzeit_angebrochen_beispiel : ausmass { vor2004 := 186, ab2004 := 258 } = .offen 75540 76010 := by
  decide

/-- § 8 Abs 2: 45 Jahre, davon 23 vor 2004, ergeben den Höchstsatz. -/
theorem hoechstsatz_beispiel : ausmass { vor2004 := 276, ab2004 := 264 } = .prozent 83000 := by
  decide

/-- § 66 Abs 2: Bei 15 Jahren vor 2004 und dem ganzen Jahr 2004 gebührt der Ruhebezug zu 49,73 %. -/
theorem bbpg_anteil_beispiel : anteil66 ⟨2026, 1, 1⟩ ⟨1960, 12, 10⟩ true 180 12 = .prozent 49730 := by
  decide

/-- § 66 Abs 1: Die Jahrgänge 1954 und 1976 fallen nicht darunter, 1955 und 1975 schon; ohne Dienststand Ende 2004
nicht; unter zehn Jahren bis Ende 2004 nennt der Text keinen Satz. -/
theorem bbpg_anteil_grenzen :
    anteil66 ⟨2026, 1, 1⟩ ⟨1954, 12, 31⟩ true 180 12 = .nichtAnwendbar ∧
      anteil66 ⟨2026, 1, 1⟩ ⟨1955, 1, 1⟩ true 180 12 = .prozent 49730 ∧
      anteil66 ⟨2026, 1, 1⟩ ⟨1975, 12, 31⟩ true 180 12 = .prozent 49730 ∧
      anteil66 ⟨2026, 1, 1⟩ ⟨1976, 1, 1⟩ true 180 12 = .nichtAnwendbar ∧
      anteil66 ⟨2026, 1, 1⟩ ⟨1960, 1, 1⟩ false 180 12 = .nichtAnwendbar ∧
      anteil66 ⟨2026, 1, 1⟩ ⟨1960, 1, 1⟩ true 96 12 = .nichtGeregelt ∧
      anteil66 ⟨2026, 1, 1⟩ ⟨1960, 1, 1⟩ true 180 13 = .nichtGeregelt ∧
      anteil66 ⟨2016, 7, 30⟩ ⟨1960, 1, 1⟩ true 180 12 = .nichtGeregelt ∧
      anteil66 ⟨2026, 1, 1⟩ ⟨1960, 1, 1⟩ true 186 12 = .offen 50340 51430 := by
  decide

/-- Geltung: am 30. Juli 2016 sagt das Modell nichts, am 31. Juli 2016 rechnet es; Jahrgang 1976 und § 3a Abs 3 oder 4
bleiben ungerechnet. -/
theorem ruhegenuss_grenzen :
    ruhegenuss ⟨2016, 7, 30⟩ ⟨1960, 5, 5⟩ false ⟨240, 120⟩ = .nichtGeregelt ∧
      ruhegenuss ⟨2016, 7, 31⟩ ⟨1960, 5, 5⟩ false ⟨180, 144⟩ = .prozent 63250 ∧
      ruhegenuss ⟨2026, 9, 1⟩ ⟨1975, 12, 31⟩ false ⟨96, 264⟩ = .prozent 64580 ∧
      ruhegenuss ⟨2026, 9, 1⟩ ⟨1976, 1, 1⟩ false ⟨96, 264⟩ = .nichtGeregelt ∧
      ruhegenuss ⟨2026, 9, 1⟩ ⟨1960, 5, 5⟩ true ⟨180, 264⟩ = .nichtGeregelt := by
  decide

/-- § 5 Abs 2: 42 Monate ergeben 14,70 %, 43 Monate den Deckel von 15 %. -/
theorem kuerzung_grenze_allgemein :
    kuerzung ⟨2026, 9, 1⟩ ⟨1964, 5, 5⟩ .allgemein 42 = .prozent 14700 ∧
      kuerzung ⟨2026, 9, 1⟩ ⟨1964, 5, 5⟩ .allgemein 43 = .prozent 15000 := by
  decide

/-- § 5 Abs 5: Geburt am 31. Dezember 1954 fällt nicht unter Abs 2, am 1. Jänner 1955 schon. -/
theorem kuerzung_geburt_grenze :
    kuerzung ⟨2026, 9, 1⟩ ⟨1954, 12, 31⟩ .allgemein 10 = .nichtAnwendbar ∧
      kuerzung ⟨2026, 9, 1⟩ ⟨1955, 1, 1⟩ .allgemein 10 = .prozent 3500 := by
  decide

/-- § 5 Abs 3 mit § 2a: 100 Monate ergeben 15 %, 101 Monate sind offen; Jahrgänge vor 1955 sind ausgeschlossen. -/
theorem kuerzung_schwer_grenze :
    kuerzung ⟨2026, 9, 1⟩ ⟨1964, 5, 5⟩ .schwerarbeit 100 = .prozent 15000 ∧
      kuerzung ⟨2026, 9, 1⟩ ⟨1964, 5, 5⟩ .schwerarbeit 101 = .offen ∧
      kuerzung ⟨2026, 9, 1⟩ ⟨1954, 12, 31⟩ .schwerarbeit 100 = .nichtAnwendbar := by
  decide

/-- § 5 Abs 3 mit § 2b: 28 Monate ergeben 14,70 %, 29 Monate sind offen; bei Geburt bis 1954 ist offen, ob § 5 Abs 5
gilt. -/
theorem kuerzung_vorzeitig_grenze :
    kuerzung ⟨2026, 9, 1⟩ ⟨1964, 5, 5⟩ .vorzeitig 28 = .prozent 14700 ∧
      kuerzung ⟨2026, 9, 1⟩ ⟨1964, 5, 5⟩ .vorzeitig 29 = .offen ∧
      kuerzung ⟨2017, 2, 1⟩ ⟨1954, 12, 31⟩ .vorzeitig 12 = .offen ∧
      kuerzung ⟨2018, 2, 1⟩ ⟨1955, 1, 1⟩ .vorzeitig 12 = .prozent 6300 := by
  decide

/-- Unmögliche Angaben: mehr Monate ab 2004, als bis September 2026 vergangen sind (273); mehr Monate vor 2004, als seit der
Geburt; § 2a mit 59 und § 2b mit 61 Jahren. -/
theorem bbpg_unmoeglich :
    ruhegenuss ⟨2026, 9, 1⟩ ⟨1964, 5, 5⟩ false ⟨0, 274⟩ = .nichtGeregelt ∧
      ruhegenuss ⟨2026, 9, 1⟩ ⟨1975, 1, 1⟩ false ⟨400, 0⟩ = .nichtGeregelt ∧
      anteil66 ⟨2026, 1, 1⟩ ⟨1960, 1, 1⟩ true 600 12 = .nichtGeregelt ∧
      kuerzung ⟨2026, 9, 1⟩ ⟨1967, 5, 5⟩ .schwerarbeit 10 = .nichtGeregelt ∧
      kuerzung ⟨2026, 9, 1⟩ ⟨1965, 5, 5⟩ .vorzeitig 10 = .nichtGeregelt := by
  decide

/-- § 5 Abs 2 letzter Satz und § 1 Abs 12: ausgenommene Versetzungen ohne Verminderung, Jahrgang 1976 nicht geregelt. -/
theorem kuerzung_ausnahmen :
    kuerzung ⟨2026, 9, 1⟩ ⟨1964, 5, 5⟩ .ausgenommen 60 = .keine ∧
      kuerzung ⟨2026, 9, 1⟩ ⟨1976, 1, 1⟩ .allgemein 10 = .nichtGeregelt ∧
      kuerzung ⟨2016, 7, 30⟩ ⟨1960, 5, 5⟩ .allgemein 10 = .nichtGeregelt := by
  decide

/-- § 5 Abs 2: Die Kürzung ist nie höher als 15 %. -/
theorem kuerzung_allgemein_deckel (v g : Datum) (m p : Nat) (h : kuerzung v g .allgemein m = .prozent p) :
    p ≤ 15000 := by
  have hz : zuJung .allgemein v g = false := rfl
  unfold kuerzung at h
  rw [hz, Bool.or_false] at h
  cases hv : (!v.gueltig || v.lt fassungAb || !g.gueltig || apgJahrgang g)
  · cases hg : nachStichtagGeboren g <;> simp [hv, hg] at h <;> omega
  · simp [hv] at h

/-- Beispiel zum Deckel. -/
example : (15000 : Nat) ≤ 15000 :=
  kuerzung_allgemein_deckel ⟨2026, 9, 1⟩ ⟨1964, 5, 5⟩ 60 15000 (by decide)

/-- Beispiel zu § 8 Abs 2. -/
example : prozent 45 23 0 ≤ 83000 := bbpg_prozent_hoechstens 45 23 0

/-- Grenzen der möglichen Angaben. Geburt im Jänner 1975: höchstens 348 Monate bis Ende 2003; bis September 2026 höchstens 273
Monate ab 2004. § 2a ab dem Monat nach dem 60., § 2b nach dem 62. Geburtstag (in Kalendermonaten). -/
theorem bbpg_moeglich_grenzen :
    monateMoeglich ⟨2026, 9, 1⟩ ⟨1975, 1, 15⟩ 348 273 = true ∧ monateMoeglich ⟨2026, 9, 1⟩ ⟨1975, 1, 15⟩ 349 0 = false ∧
      monateMoeglich ⟨2026, 9, 1⟩ ⟨1975, 1, 15⟩ 0 274 = false ∧
      anteil66 ⟨2026, 1, 1⟩ ⟨1960, 1, 1⟩ true 300 12 ≠ .nichtGeregelt ∧
      zuJung .schwerarbeit ⟨2026, 9, 1⟩ ⟨1966, 9, 5⟩ = false ∧ zuJung .schwerarbeit ⟨2026, 9, 1⟩ ⟨1966, 10, 5⟩ = true ∧
      zuJung .vorzeitig ⟨2026, 9, 1⟩ ⟨1964, 9, 5⟩ = false ∧ zuJung .vorzeitig ⟨2026, 9, 1⟩ ⟨1964, 10, 5⟩ = true := by
  decide

end AustrianLawLean.BBPG.Ruhegenuss
