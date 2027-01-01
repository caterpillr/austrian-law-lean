import AustrianLawLean.VlbgGemeindeverbaende.Beschluesse
import AustrianLawLean.Grundlagen.Datum

/-!
# Gemeindeverband „Krankenhaus und Altersheim Au“: Beiträge, Ausschuss, Vorstand (Verordnung 20000827)

Gesetzesnummer `20000827` (Vorarlberg, „Verordnung der Vorarlberger Landesregierung über die Bildung des Gemeindeverbandes
‚Krankenhaus und Altersheim Au‘“). Der Verband bildet sich aus Au, Damüls, Schnepfau, Schoppernau, Schröcken und Warth.
Quelle: RIS, Gesamtfassung (Abruf 1. Jänner 2027, Geltung 2. Jänner 2027). Dokumentnummern: `LVB40010727` (§ 2),
`LVB40010728` (§ 3, seit 1990-12-20), `LVB40010731` (§ 6), `LVB40010732` (§ 7), `LVB40010733` (§ 8), `LVB40010734` (§ 9).
Die Fassung der §§ 2, 5, 6 und 8 bis 13 stammt aus 1985 (LGBl. Nr. 42/1985), § 3 aus 1990 (LGBl. Nr. 54/1990), § 7 unverändert seit 1967.

Wörtlich (Auszüge):

§ 3 Abs 2: „Zum Aufwand für Insassen mit gewöhnlichem Aufenthalt in einer der Verbandsgemeinden haben die Gemeinden im Verhältnis der
Verpflegstage der ihnen nach dem gewöhnlichen Aufenthalt zurechenbaren Insassen beizutragen.“

§ 3 Abs 3: „… im Verhältnis ihrer nach der Verwaltungszählung zum 31.12. des vergangenen Jahres festgestellten Einwohnerzahlen mit der
Maßgabe beizutragen, daß die Anteile der Gemeinden Damüls, Schnepfau, Schröcken und Warth um je einen Prozentpunkt zu verringern sind
und der Anteil der Gemeinde Au um vier Prozentpunkte zu erhöhen ist.“

§ 3 Abs 4: „Der Tag der Aufnahme und der Tag der Entlassung gelten als je ein Verpflegstag.“

§ 3 Abs 5: „Die Verbandsgemeinden haben dem Gemeindeverband auf Verlangen vierteljährlich im vorhinein Vorschüsse in Höhe eines
Sechstels der zu erwartenden Beiträge gegen nachträgliche Verrechnung zu überweisen.“

§ 6 Abs 1: „Dem Verwaltungsausschuß gehören 12 Mitglieder an“ (Au 5, Damüls 1, Schnepfau 1, Schoppernau 3, Schröcken 1, Warth 1).

§ 7 Abs 2: „Der Verwaltungsausschuß ist beschlußfähig, wenn sämtliche Mitglieder ordnungsgemäß zur Sitzung einberufen wurden und zur
Zeit der Beschlußfassung fünf Mitglieder aus mindestens drei verbandsangehörigen Gemeinden anwesend sind. Zu einem gültigen Beschluß ist
die einfache Mehrheit der anwesenden Mitglieder erforderlich.“

§ 8 h: „die Beschlußfassung über die Vergabe von Aufträgen, deren Wert den Betrag von 500.000 S übersteigt.“

§ 9 Abs 1: „Dem Verwaltungsvorstand gehören der Obmann und drei weitere Mitglieder an …“ (Au 2, Schoppernau 1, übrige Gemeinden 1).
§ 9 Abs 3: „… wenn sämtliche Mitglieder ordnungsgemäß zur Sitzung einberufen wurden und zur Zeit der Beschlußfassung drei Mitglieder aus
mindestens zwei verschiedenen Gemeinden anwesend sind.“

## Rechtsprechung

Nicht abgefragt für die einzelnen Bestimmungen. Die Suche nach dem Titel der Verordnung (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz
(Abruf 1. Jänner 2027).

## Spannungen

Keine belegte Spannung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 3 Abs 5 („Sechstels der zu erwartenden Beiträge“): Ob jeder der vier Vorschüsse eines Jahres ein Sechstel ist, oder ob das Sechstel
  den Jahresbetrag meint, sagt der Text nicht klar. Das Modell rechnet die Lesart „ein Sechstel je Vorschuss“ und macht die Folge sichtbar
  (`vlbgVorschuss_zwei_drittel`).
* § 3 Abs 3 nach der Anpassung: Ein Einwohneranteil unter einem Prozentpunkt würde negativ. Der Text regelt das nicht (`angepassterEinwohnerAnteil`
  gibt `none`).
* § 8 h (500.000 S): Der Betrag steht in Schilling. Der Text sagt nicht, in welchem Euro-Betrag er heute gilt. Die Grenze ist deshalb Eingabe.
* § 7 Abs 2 und § 9 Abs 3: Beide Beschlussfähigkeiten verlangen „einberufen“; ob die Einladung rechtzeitig war, ist ein Tatbestand, der als
  Eingabe übergeben wird.

## Befunde

* **Der Einwohneranteil kann unter Null fallen (`angepassterEinwohnerAnteil`):** Das Gesetz verringert die Anteile von Damüls, Schnepfau, Schröcken
  und Warth um je einen Prozentpunkt. Eine Gemeinde mit weniger als einem Prozentpunkt Einwohneranteil (etwa Warth mit 0,1 %) hätte danach einen
  negativen Anteil. Der Text regelt das nicht; das Modell gibt `none`.
* **Die Anpassung lässt die Summe stehen (`vlbgAnpassungErhaeltSumme`):** Au gewinnt vier Punkte, die vier anderen verlieren je einen. Sind die
  Grundanteile 100 %, bleiben die angepassten Anteile 100 %.
* **Vier Vorschüsse zu je einem Sechstel ergeben zwei Drittel des Jahresbeitrags (`vlbgVorschuss_zwei_drittel`):** Das ist die Folge der
  wörtlichen Lesart; ob sie gewollt ist, sagt der Text nicht. Ein Jahresbeitrag von 600 Euro ergäbe vier Vorschüsse von je 100 Euro, also 400 Euro.
* **Au hat keine Mehrheit der Sitze, wohl aber im Beschluss (`vlbgAuKeineMehrheit`, `vlbgAuDreiVonFuenf`):** Au stellt fünf von zwölf Sitzen, die Mehrheit der Sitze verlangte sieben. Beschlussfähig ist der Ausschuss aber schon mit fünf Anwesenden aus drei Gemeinden, und die Mehrheit zählt die Anwesenden: drei Au-Mitglieder und zwei andere genügen, um allein zu beschließen.

## Annahmen

* Beträge in Cent; Einwohnerzahlen und Verpflegstage sind Eingaben. Das Verhältnis zwischen Insassen mit und ohne gewöhnlichen Aufenthalt (§ 3 Abs 4 Satz 1) rechnet das Modell nicht.
* Tage sind Tagesnummern (Tag der Aufnahme und der Entlassung zählen beide). Das Modell rechnet `entlassungTag − aufnahmeTag + 1`.
* Die Zahl der verschiedenen Gemeinden unter den Anwesenden ist eine Eingabe; das Modell zählt sie nicht selbst.
* Die Beschlussfähigkeit setzt voraus, dass alle Mitglieder ordnungsgemäß eingeladen wurden; das ist eine eigene Eingabe.

## Geltungsbeginn

§ 2 in der Fassung LGBl. Nr. 42/1985 (seit 1985-10-12; vorher andere Schlüssel, im RIS 1967 bis 1985-10-11); § 3 in der Fassung LGBl. Nr. 54/1990
(seit 1990-12-20); § 6 und § 9 seit 1985-10-12; § 7 seit 1967-09-20. Die Funktionen gelten für diese Fassungen und haben keine Stichtag-Eingabe:
vor 1985 (§ 2) oder 1990 (§ 3) sind die Ergebnisse nicht anwendbar. Die Beträge in Schilling (§ 8 h) sind unverändert im RIS.

## Nicht modelliert

* @nicht-modelliert 20000827/p1: Name, Sitz und Gründung des Verbandes; Bezeichnung.
* @nicht-modelliert 20000827/p4: Geschäftsjahr vom 1. Jänner bis 31. Dezember; keine Rechnung.
* @nicht-modelliert 20000827/p5: Organe des Verbandes; Aufzählung.
* @nicht-modelliert 20000827/p6/abs2-4: Ersatzmänner und Wahl durch die Gemeindevertretungen auf die Dauer der Funktionsperiode.
* @nicht-modelliert 20000827/p7/abs1: Sitzungen halbjährlich, binnen einer Woche auf Verlangen von drei Mitgliedern; Fristen, nicht gerechnet.
* @nicht-modelliert 20000827/p3/abs1: Gliederung der Beiträge nach Bereichen (Altersheim, Akut- und Entbindungsstation, Chronischkrankenstation); Rahmen, die Beträge selbst sind Eingaben.
* @nicht-modelliert 20000827/p8/t1: Einleitung der Aufzählung der Aufgaben des Verwaltungsausschusses; Rahmen zu lit a bis h.
* @nicht-modelliert 20000827/p8/lita: Wahl und Abberufung der Vorstandsmitglieder, des Obmannes und seines Stellvertreters; Organrecht ohne Rechnung.
* @nicht-modelliert 20000827/p8/litb: Geschäftsordnung; keine Rechnung.
* @nicht-modelliert 20000827/p8/litc: Hausordnung; keine Rechnung.
* @nicht-modelliert 20000827/p8/litd: Ärztlicher Leiter; keine Rechnung.
* @nicht-modelliert 20000827/p8/lite: Verwalter; keine Rechnung.
* @nicht-modelliert 20000827/p8/litf: Anstellung und Besoldung der Bediensteten; keine Rechnung.
* @nicht-modelliert 20000827/p8/litg: Voranschlag und Rechnungsabschluss; Beschluss des Ausschusses, ohne Betragsgrenze in diesem Modell.
* @nicht-modelliert 20000827/p9/abs2: Einberufung des Vorstands nach Bedarf.
* @nicht-modelliert 20000827/p10: Aufgaben des Vorstandes als Auffang; Zuständigkeitsregel. Die Folge für § 8 h ist im Modell `offen`.
* @nicht-modelliert 20000827/p11: Obmann, Vertretung, Dringlichkeit. Nur die Dringlichkeitsregel der Absätze 2 und 3 ist Verfahren.
* @nicht-modelliert 20000827/p12: Haushaltsführung und Aufsicht nach dem V. und VI. Hauptstück des Gemeindegesetzes; Verweis.
* @nicht-modelliert 20000827/p13: Urkunden mit Unterschrift von Obmann und einem weiteren Mitglied; Form, keine Rechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 6 bis 9 Krankenhaus und Altersheim Au (Beiträge, Einwohneranteil, Ausschuss, Vorstand) | `angepassterEinwohnerAnteil`, `vlbgVorschuss_zwei_drittel`, `vergabeVerwaltungsausschuss`

set_option autoImplicit false

namespace AustrianLawLean.VlbgGemeindeverbaende.Krankenhausverband

open AustrianLawLean.VlbgGemeindeverbaende.Beschluesse
open AustrianLawLean.Grundlagen (Datum)

/-- Die Gemeinden des Verbandes (§ 1 und § 2). -/
inductive Gemeinde where
  | au
  | damuels
  | schnepfau
  | schoppernau
  | schroecken
  | warth
  deriving DecidableEq, Repr

/-- Verteilungsschlüssel für die Errichtung (§ 2), in Zehntel Prozent: Au 53,0 v.H. ergibt 530.
    @key 20000827/p2 -/
def errichtungZehntel : Gemeinde → Nat
  | .au => 530
  | .damuels => 65
  | .schnepfau => 65
  | .schoppernau => 270
  | .schroecken => 40
  | .warth => 30

/-- Anpassung der Einwohneranteile in Zehntel Prozent (§ 3 Abs 3): Au plus vier Prozentpunkte, Damüls, Schnepfau, Schröcken und Warth
    je minus einen Prozentpunkt; Schoppernau unverändert. Ein Prozentpunkt sind zehn Zehntel Prozent. -/
def anpassungZehntel : Gemeinde → Int
  | .au => 40
  | .damuels => -10
  | .schnepfau => -10
  | .schoppernau => 0
  | .schroecken => -10
  | .warth => -10

/-- Einwohneranteil einer Gemeinde nach § 3 Abs 3, in Zehntel Prozent. Zuerst der Anteil `einwohner/gesamt` (ohne Rest, sonst `none`),
    dann die Anpassung. Ein Ergebnis unter null gibt `none`, denn der Text regelt diesen Fall nicht.
    @key 20000827/p3/abs3 -/
def angepassterEinwohnerAnteil (stichtag : Datum) (einwohner gesamt : Nat) (g : Gemeinde) : Option Int :=
  if Datum.lt stichtag ⟨1990, 12, 20⟩ then none
  else
    match verhaeltnisAnteil 1000 einwohner gesamt with
    | none => none
    | some p =>
      let q : Int := (p : Int) + anpassungZehntel g
      if q < 0 then none else some q

/-- Verpflegstage nach § 3 Abs 4: Aufnahme- und Entlassungstag zählen je einen Tag. Eingabe sind Tagesnummern; ist die Entlassung
    vor der Aufnahme, gibt es keinen Wert.
    @key 20000827/p3/abs4 -/
def verpflegstage (aufnahmeTag entlassungTag : Nat) : Option Nat :=
  if aufnahmeTag ≤ entlassungTag then some (entlassungTag - aufnahmeTag + 1) else none

/-- Beitrag für Insassen mit gewöhnlichem Aufenthalt in einer Verbandsgemeinde (§ 3 Abs 2): Aufwand mal Verpflegstage der Gemeinde, geteilt
    durch die Verpflegstage aller. Ohne Rest, sonst `none`.
    @key 20000827/p3/abs2 -/
def verpflegungsBeitrag (aufwandCent tageGemeinde tageGesamt : Nat) : Option Nat :=
  verhaeltnisAnteil aufwandCent tageGemeinde tageGesamt

/-- Vorschuss je Vierteljahr in Cent (§ 3 Abs 5): ein Sechstel der zu erwartenden Beiträge. Das ist die Lesart „ein Sechstel je Vorschuss“.
    Ohne Rest, sonst `none`.
    @key 20000827/p3/abs5 -/
def vorschussCent (jahresbeitragCent : Nat) : Option Nat :=
  if jahresbeitragCent % 6 = 0 then some (jahresbeitragCent / 6) else none

/-- Sitze im Verwaltungsausschuss (§ 6 Abs 1): Au 5, Damüls 1, Schnepfau 1, Schoppernau 3, Schröcken 1, Warth 1; zusammen 12.
    @key 20000827/p6/abs1 -/
def ausschussSitze : Gemeinde → Nat
  | .au => 5
  | .damuels => 1
  | .schnepfau => 1
  | .schoppernau => 3
  | .schroecken => 1
  | .warth => 1

/-- Beschlussfähigkeit des Verwaltungsausschusses (§ 7 Abs 2): alle Mitglieder ordnungsgemäß eingeladen, fünf Mitglieder anwesend, und
    diese aus mindestens drei verbandsangehörigen Gemeinden. `gemeinden` ist die Zahl verschiedener Gemeinden unter den Anwesenden (Eingabe).
    @key 20000827/p7/abs2 -/
def ausschussBeschlussfaehig (alleEingeladen : Bool) (anwesend gemeinden : Nat) : Bool :=
  alleEingeladen && decide (5 ≤ anwesend) && decide (3 ≤ gemeinden)

/-- Beschluss des Verwaltungsausschusses (§ 7 Abs 2 Satz 2): einfache Mehrheit der anwesenden Mitglieder.
    @key 20000827/p7/abs2 -/
def ausschussBeschluss (anwesend ja : Nat) : Bool := mehrheitAnwesende anwesend ja

/-- Sitze im Verwaltungsvorstand (§ 9 Abs 1): Au 2, Schoppernau 1, die übrigen Gemeinden zusammen 1; mit dem Obmann vier. Der Obmann wird
    eingerechnet, die Summe der Sitze ist also drei plus der Obmann.
    @key 20000827/p9/abs1 -/
def vorstandSitzeAu : Nat := 2
def vorstandSitzeSchoppernau : Nat := 1
def vorstandSitzeUebrige : Nat := 1

/-- Beschlussfähigkeit des Verwaltungsvorstandes (§ 9 Abs 3): alle ordnungsgemäß eingeladen, drei Mitglieder anwesend, aus mindestens
    zwei verschiedenen Gemeinden. `gemeinden` ist die Zahl verschiedener Gemeinden unter den Anwesenden (Eingabe).
    @key 20000827/p9/abs3 -/
def vorstandBeschlussfaehig (alleEingeladen : Bool) (anwesend gemeinden : Nat) : Bool :=
  alleEingeladen && decide (3 ≤ anwesend) && decide (2 ≤ gemeinden)

/-- Ergebnis der Vergabeprüfung nach § 8 h. -/
inductive VergabeKH where
  | ausschuss
  | offen
  deriving DecidableEq, Repr

/-- Zuständigkeit für die Vergabe eines Auftrags nach § 8 h: über der Grenze der Verwaltungsausschuss (das Gesetz nennt 500.000 S);
    darunter `offen`, weil dann Vorstand (§ 10) oder Obmann (§ 11 Abs 1 lit c) zuständig sein können und der Text das nicht abgrenzt.
    Die Grenze in Cent ist Eingabe: der Text nennt Schilling, nicht den Euro-Betrag.
    @key 20000827/p8/lith -/
def vergabeVerwaltungsausschuss (stichtag : Datum) (wertCent grenzeCent : Nat) : VergabeKH :=
  if Datum.lt stichtag ⟨1985, 10, 12⟩ then .offen
  else if grenzeCent < wertCent then .ausschuss else .offen

/-! ## Sätze -/

/-- Der Einwohneranteil bleibt nach der Anpassung bei 100 %, wenn die Grundanteile 100 % ergeben. Die vier Einzelabzüge und der
    Zuschlag für Au heben sich auf; das ist die Aussage von § 3 Abs 3, nicht eine Rundungsfrage. Gilt für beliebige ganze Grundanteile. -/
theorem vlbgAnpassungErhaeltSumme (a d s sc sr w : Int) (h : a + d + s + sc + sr + w = 1000) :
    (a + 40) + (d - 10) + (s - 10) + sc + (sr - 10) + (w - 10) = 1000 := by
  omega

/-- Der Verteilungsschlüssel der Errichtung ergibt hundert Prozent: 53,0 + 6,5 + 6,5 + 27,0 + 4,0 + 3,0 = 100. -/
theorem vlbgErrichtungSumme :
    errichtungZehntel .au + errichtungZehntel .damuels + errichtungZehntel .schnepfau
      + errichtungZehntel .schoppernau + errichtungZehntel .schroecken + errichtungZehntel .warth = 1000 := by
  decide

/-- Die Sitze des Verwaltungsausschusses ergeben zwölf. -/
theorem vlbgKhAusschussSitzeSumme :
    ausschussSitze .au + ausschussSitze .damuels + ausschussSitze .schnepfau
      + ausschussSitze .schoppernau + ausschussSitze .schroecken + ausschussSitze .warth = 12 := by
  decide

/-- Au hat keine Mehrheit der Sitze: fünf von zwölf reichen nicht für sieben. -/
theorem vlbgAuKeineMehrheit : ¬ (12 < 2 * ausschussSitze .au) := by decide

/-- Drei Au-Mitglieder und zwei weitere Anwesende aus drei Gemeinden: beschlussfähig, und drei von fünf Anwesenden stimmen zu, also ja. -/
theorem vlbgAuDreiVonFuenf : ausschussBeschlussfaehig true 5 3 = true ∧ ausschussBeschluss 5 3 = true := by
  decide

/-- Die Vorschüsse eines Jahres sind bei der Lesart „ein Sechstel je Vorschuss“ zu viert zwei Drittel des Jahresbeitrags. -/
theorem vlbgVorschuss_zwei_drittel (b : Nat) (hb : b % 6 = 0) : 4 * (b / 6) * 3 = 2 * b := by
  omega

/-- Ein Einwohneranteil von weniger als einem Prozentpunkt wird nach der Anpassung negativ und gibt `none`. Beispiel: Warth mit 1 von
    1000 Einwohnern (0,1 %, also 1 Zehntel Prozent) ergibt minus 9 Zehntel Prozent. -/
example : angepassterEinwohnerAnteil ⟨2027, 1, 1⟩ 1 1000 .warth = none := by decide
example : angepassterEinwohnerAnteil ⟨1990, 12, 19⟩ 400 1000 .au = none := by decide

/-- Au mit 40 von 1000 Einwohnern hat den Zuschlag: 40 Zehntel Prozent mehr. Beispiel: 400 von 1000 ergeben 400 plus 40 gleich 440. -/
example : angepassterEinwohnerAnteil ⟨2027, 1, 1⟩ 400 1000 .au = some 440 := by decide

/-- Verpflegstage: Aufnahme am Tag 62 und Entlassung am Tag 64 sind drei Verpflegstage. -/
example : verpflegstage 62 64 = some 3 := by decide

/-- Vergabe nach § 8 h: 500 000 S als Grenze (hier in der Einheit der Eingabe) und ein höherer Wert. -/
example : vergabeVerwaltungsausschuss ⟨2027, 1, 1⟩ 50000001 50000000 = .ausschuss := by decide
example : vergabeVerwaltungsausschuss ⟨2027, 1, 1⟩ 49999999 50000000 = .offen := by decide
example : vergabeVerwaltungsausschuss ⟨1985, 10, 11⟩ 50000001 50000000 = .offen := by decide

/-- Beschlussfähigkeit des Verwaltungsausschusses: fünf Anwesende aus nur zwei Gemeinden genügen nicht. -/
example : ausschussBeschlussfaehig true 5 2 = false := by decide
example : ausschussBeschlussfaehig true 5 3 = true := by decide

/-- Beschlussfähigkeit des Vorstandes: drei Anwesende aus einer Gemeinde genügen nicht. -/
example : vorstandBeschlussfaehig true 3 1 = false := by decide
example : vorstandBeschlussfaehig true 3 2 = true := by decide

end AustrianLawLean.VlbgGemeindeverbaende.Krankenhausverband
