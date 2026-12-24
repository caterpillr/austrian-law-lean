import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Streitgenossenzuschlag, ERV-Erhöhung und Verordnungsbeträge (§§ 15, 23a, 25 RATG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, RATG (Gesetzesnummer `10002143`): § 15 (`NOR40263877`), § 23a (`NOR40099564`), § 25 (`NOR40099565`).

Ältere Fassungen, nur zum Vergleich zitiert: § 15 (`NOR40016654`), § 23a (`NOR40073646`).

Zitate:
* **§ 15 RATG:**
  * § 15 Abs 1 Satz 1: „Dem Rechtsanwalt gebührt eine Erhöhung seiner Entlohnung, wenn er in einer Rechtssache (§ 1) mehrere Personen vertritt oder mehreren Personen gegenübersteht.“
  * § 15 Abs 1 Satz 2: „Die Erhöhung beträgt: wenn nur auf einer Seite zwei vom Rechtsanwalt vertretene oder ihm gegenüberstehende Personen vorhanden sind 10 v. H., für jede weitere von ihm vertretene und für jede weitere ihm gegenüberstehende Person je 5 v. H., jedoch nie mehr als insgesamt 50 v. H. der Verdienstsumme einschließlich des Einheitssatzes; Reisekosten, Entschädigung für Zeitversäumnis und sonstige Auslagen zählen hiebei nicht zur Verdienstsumme.“
  * § 15 Abs 2: „Abs. 1 gilt nicht in Verbandsklageverfahren auf Abhilfe gemäß den §§ 623 ff. ZPO bis zur Entscheidung über einen Zwischenfeststellungsantrag der Qualifizierten Einrichtung gemäß § 624 Abs. 2 ZPO.“
* **§ 23a RATG:**
  * § 23a Satz 1: „Wird der das Verfahren einleitende Schriftsatz im Weg des elektronischen Rechtsverkehrs eingebracht, so gebührt dem Rechtsanwalt dafür eine Erhöhung der Entlohnung von 3,60 Euro … .“
  * § 23a Satz 2: „Für weitere im Weg des elektronischen Rechtsverkehrs eingebrachte Schriftsätze gebührt dem Rechtsanwalt jeweils eine Erhöhung der Entlohnung von 1,80 Euro … .“
  * § 23a Satz 3: „Der jeweilige Erhöhungsbetrag ist bei der Bemessung des Einheitssatzes (§ 23) und des Streitgenossenzuschlags (§ 15) nicht zu berücksichtigen.“
  * § 23a Satz 4: „Werden in Grundbuch- und Firmenbuchsachen sämtliche Urkunden, die auf Grund der mit der Eingabe beantragten Eintragung in die Urkundensammlung des Grundbuchs oder Firmenbuchs aufzunehmen sind, im elektronischen Rechtsverkehr übermittelt, so gebührt dem Rechtsanwalt dafür eine weitere Erhöhung der Entlohnung von 7 Euro … .“
  * § 23a Satz 5: „(___________ Anm. 1: gemäß BGBl. II Nr. 393/2015 ab 1.1.2016: 4,10 Euro gemäß BGBl. II Nr. 131/2023 ab 1.5.2023: 5,00 Euro Anm. 2: ab 1.1.2016: 2,10 Euro ab 1.5.2023: 2,60 Euro Anm. 3: ab 1.1.2016: 7,90 Euro ab 1.5.2023: 9,50 Euro)“
* **§ 25 RATG:**
  * § 25 Satz 1: „Der Bundesminister für Justiz wird ermächtigt, im Einvernehmen mit dem Hauptausschuß des Nationalrates, durch Verordnung zu den im Tarif als Entlohnung des Rechtsanwaltes angeführten festen Beträgen und zu den im § 23a angeführten Beträgen einen Zuschlag festzusetzen, wenn und soweit dies notwendig ist, um den Rechtsanwälten eine den geänderten wirtschaftlichen Verhältnissen entsprechende angemessene Entlohnung zu sichern.“
  * § 25 Satz 2: „Die sich hienach ergebende Entlohnung ist in der Verordnung festzustellen; die Beträge sind auf volle 10 Cent aufzurunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 beim OGH und den Gerichten zweiter Instanz (RIS Justiz), mit Text, je Paragraph die ersten 30 Treffer: § 15 (13 Treffer), § 23a (5 Treffer), § 25 (6 Treffer). VwGH und VfGH: nicht abgefragt. Die Verordnungen BGBl. II Nr. 393/2015 und 131/2023 sind gelesen (Beträge im Anmerkungsblock des § 23a); eine spätere Verordnung ist im RIS nicht verzeichnet.

* **RS0126594** (`ECLI:AT:OGH0002:2010:RS0126594`, 1Ob196/10w; 8ObA86/11x; 9ObA143/11m; 7Ob91/12a; 7Ob22/12d; 1Ob115/12m; 7Ob153/12v; 2Ob74/12i; 8Ob17/13b; 1Ob45/13v; 9Ob59/12k; 10ObS125/13z; 7Ob197/13s; 1Ob111/14a; 1Ob144/14d; 9ObA80/14a; 1Ob13/15s; 10Ob19/15i; 4Ob21/15i; 9ObA81/15z; 3Ob112/15i; 9Ob26/15m; 7Ob1/15w; 7Ob137/15w; 9ObA133/15x; 9ObA73/15y; 2Ob137/16k (2Ob179/16m); 7Ob152/16b; 9ObA86/17p; 7Ob38/17i; 9Ob2/18m; 6Ob181/18p; 4Ob173/19y; 6Ob206/19s; 4Ob177/19m; 1Ob116/21x; 2Ob233/21k; 4Ob65/22w; 4Ob192/22x; 2Ob3/23i; 10Ob46/23x; 4Ob220/23s; 9Ob67/24d; 8Ob113/24m; 4Ob66/24w; 2Ob23/25h; 5Ob112/24t; 8Ob99/24b; 2Ob208/25i; 4Ob159/25y; 9ObA30/26s; 2Ob12/26t; 2026-06-25): »Der ERV-Zuschlag gemäß § 23a RATG gebührt nur für verfahrenseinleitende, nicht jedoch für fortgesetzte Schriftsätze, unter denen nicht nur Rechtsmittel, sondern auch weitere Rechtsmittelbeantwortungen zu verstehen sind.« Der Rechtssatz unterscheidet das verfahrenseinleitende vom weiteren Schriftsatz; OLG Graz 6R12/24t (20. März 2024) spricht für eine Rekursbeantwortung 2,60 Euro zu und beruft sich darauf; das ist der Betrag für weitere Schriftsätze und entspricht dem Wortlaut. Keine Spannung.
* **RS0072290** (`ECLI:AT:OGH0002:1982:RS0072290`, 3Ob550/82; 1Ob608/90; 9ObA242/00d; 2Ob38/08i; 5Ob246/15k; 2Ob137/23w; 2Ob120/26z; 2026-07-28): »Den beiden Rechtsanwälten, die einerseits die beklagte Partei, andererseits den auf ihrer Seite beigetretenen Nebenintervenienten vertreten, gebührt gemäß § 15 RATG kein Streitgenossenzuschlag.« Streitgenossenzuschlag: nicht gesondert modelliert.
* **RS0045327** (`ECLI:AT:OGH0002:1974:RS0045327`, 4Ob331/73; 2Ob108/74; 7Ob791/81; 1Ob519/91; 9ObA242/00d; 9Ob32/02z; 9Ob14/10i; 8Ob40/10f; 5Ob246/15k; 2Ob137/23w; 2024-01-23): »Für die Revisionsbeantwortung einer Partei, auf deren Seite ein durch einen anderen Rechtsanwalt vertretener Nebenintervenient beigetreten ist, gebührt kein Streitgenossenzuschlag.« Ebenso.
* **RS0036210** (`ECLI:AT:OGH0002:1975:RS0036210`, 1Ob303/75; 7Ob791/81; 1982-02-17): »Obsiegt in einem gegen eine Partei geführten Rechtsstreit die von einem Rechtsanwalt vertretene Partei, an dessen Seite zwei, von einem anderen Anwalt vertretene Nebenintervenienten beigetreten sind, so gebührt der obsiegenden Partei kein Streitgenossenzuschlag, dem Nebenintervenienten nur ein solcher von zehn Prozent, weil nur dem Rechtsanwalt einer Erhöhung seiner Entlohnung gebührt, der in einer Rechtssache mehrere Personen vertritt oder mehreren Personen gegenübersteht.« Nebenintervenienten mit eigenem Anwalt zählen nicht (Eingabe: die Personenzahlen).
* **RS0072291** (`ECLI:AT:OGH0002:1964:RS0072291`, 5Ob55/64; 1964-04-02): »Kein Streitgenossenzuschlag, wenn als Partei eine Verlassenschaft, vertreten durch mehrere erbserklärte Erben, auftritt.« Verlassenschaft mit mehreren Erben ist eine Person (Eingabe).

## Spannungen

Keine in diesem Modul.

## Befunde

* Zwei Personen auf jeder Seite ergeben 15 vH: die weiteren Personen beider Seiten werden zusammengezählt (Lesart des Wortlauts).
* Die ERV-Beträge von 2016 und 2023 folgen aus § 25 Satz 2 (`ratg25_verordnungen`).

## Annahmen

* Der Zuschlag wird in Cent ohne Rundung gerechnet; § 1 Abs 1 betrifft Tarifansätze.
* Die Personenzahlen zählen Personen, nicht Anwälte.

## Nicht modelliert

* ERV-Erhöhung für Eingaben bis 30. September 2008.
* Die Verordnungen selbst und der Zuschlag zum Tarif (Anlage 1).
* § 23a Satz 3 (Nichtberücksichtigung bei § 15 und § 23) ist in der Gesamtrechnung erst mit dem Tarif umgesetzt; `streitgenossenzuschlag` und die Rechnung des Einheitssatzes erhalten den ERV-Betrag gar nicht.
* @nicht-modelliert 10002143/p23a@NOR40099564/t1/satz3: durch die Eingaben erfüllt (ERV-Betrag ist kein Teil der Bemessung).
* @nicht-modelliert 10002143/p25/t1/satz1: Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 23a, 25 RATG, OGH RS0126594 | `ratg15_prozente`, `ratg23a_grenzen`, `ratg25_verordnungen`

namespace AustrianLawLean.RATG.Zuschlaege

open AustrianLawLean.Grundlagen

/-! ## § 15: Mehrere Personen -/

/-- § 15 Abs 1 Satz 2: Prozentsatz der Erhöhung. `vertretene` und `gegner` zählen die Personen auf beiden Seiten (Nebenintervenienten
    mit eigenem Anwalt nicht). Je weitere Person über die erste auf jeder Seite; die erste weitere 10, jede weitere 5, höchstens 50.
    `none`: eine Seite ohne Person.
@key 10002143/p15@NOR40263877/abs1/satz1
@key 10002143/p15@NOR40263877/abs1/satz2 -/
def zuschlagProzent (vertretene gegner : Nat) : Option Nat :=
  if vertretene = 0 ∨ gegner = 0 then none
  else
    let weitere := (vertretene - 1) + (gegner - 1)
    if weitere = 0 then some 0 else some (min (10 + 5 * (weitere - 1)) 50)

inductive Zuschlag where
  | betrag (cent : Rat)
  | ausgeschlossenVerbandsklage
  | ungueltigeZahl
  deriving DecidableEq, Repr

/-- § 15: Erhöhung von Verdienstsumme samt Einheitssatz; Reisekosten, Entschädigung für Zeitversäumnis und sonstige Auslagen gehören
    nicht dazu und sind keine Eingabe. Abs 2: nicht in Verbandsklageverfahren auf Abhilfe bis zur Entscheidung über den
    Zwischenfeststellungsantrag (seit dem 18. Juli 2024; davor gab es das Verfahren nicht).
@key 10002143/p15@NOR40263877/abs2 -/
def streitgenossenzuschlag (vertretene gegner : Nat) (verdienstsumme einheitssatz : Rat)
    (verbandsklageVorEntscheidung : Bool) : Zuschlag :=
  if verbandsklageVorEntscheidung then .ausgeschlossenVerbandsklage
  else
    match zuschlagProzent vertretene gegner with
    | none => .ungueltigeZahl
    | some p => .betrag ((p : Rat) / 100 * (verdienstsumme + einheitssatz))

/-! ## § 23a und § 25: Elektronischer Rechtsverkehr und Verordnungsbeträge -/

/-- § 25 Satz 2: Der Zuschlag einer Verordnung, auf volle 10 Cent aufgerundet. `zuschlagPromille` ist der Hundertsatz mal zehn.
@key 10002143/p25/t1/satz2 -/
def verordnungsbetrag (basis zuschlagPromille : Nat) : Nat :=
  (basis * (1000 + zuschlagPromille) + 9999) / 10000 * 10

inductive Schriftsatz where
  | verfahrenseinleitend
  | weiterer
  deriving DecidableEq, Repr

/-- Die Erhöhungsbeträge des § 23a in Cent nach den Verordnungen: (verfahrenseinleitend, weiterer, Urkunden Grundbuch und Firmenbuch).
    Seit 1. Oktober 2008 die Beträge des Gesetzes, seit 2016 und seit 1. Mai 2023 erhöht (Anmerkungsblock des § 23a); davor `none`.
@key 10002143/p23a@NOR40099564/t1/satz5 -/
def ervBetraege (eingebracht : Datum) : Option (Nat × Nat × Nat) :=
  if Datum.le eingebracht ⟨2008, 9, 30⟩ then none
  else if Datum.le eingebracht ⟨2015, 12, 31⟩ then some (360, 180, 700)
  else if Datum.le eingebracht ⟨2023, 4, 30⟩ then some (410, 210, 790)
  else some (500, 260, 950)

/-- § 23a Satz 1, 2 und 4: die Erhöhung für einen Schriftsatz im elektronischen Rechtsverkehr. Die weitere Erhöhung für Urkunden gibt
    es nur in Grundbuch- und Firmenbuchsachen, wenn sämtliche Urkunden elektronisch übermittelt werden.
@key 10002143/p23a@NOR40099564/t1/satz1
@key 10002143/p23a@NOR40099564/t1/satz2
@key 10002143/p23a@NOR40099564/t1/satz4
@key 10002143/p26/abs4/satz1
@key 10002143/p26/abs4/satz2 -/
def ervErhoehung (eingebracht : Datum) (art : Schriftsatz) (imElektronischenRechtsverkehr : Bool)
    (grundbuchOderFirmenbuchMitSaemtlichenUrkunden : Bool) : Option Nat :=
  if !imElektronischenRechtsverkehr then some 0
  else
    match ervBetraege eingebracht with
    | none => none
    | some (ein, weiter, urkunden) =>
      let grund := match art with | .verfahrenseinleitend => ein | .weiterer => weiter
      some (grund + (if grundbuchOderFirmenbuchMitSaemtlichenUrkunden then urkunden else 0))

/-! ## Sätze -/

/-- § 15: Zwei auf einer Seite 10 Prozent, jede weitere Person 5 mehr, höchstens 50; auf beiden Seiten zählen die weiteren
    zusammen. -/
theorem ratg15_prozente :
    zuschlagProzent 1 1 = some 0 ∧ zuschlagProzent 2 1 = some 10 ∧ zuschlagProzent 1 2 = some 10 ∧ zuschlagProzent 3 1 = some 15 ∧
      zuschlagProzent 4 1 = some 20 ∧ zuschlagProzent 2 2 = some 15 ∧ zuschlagProzent 1 9 = some 45 ∧ zuschlagProzent 1 10 = some 50 ∧
      zuschlagProzent 1 11 = some 50 ∧ zuschlagProzent 20 20 = some 50 ∧ zuschlagProzent 0 3 = none ∧
      zuschlagProzent 3 0 = none := by decide

/-- § 15 an einem Beispiel: 1 000 Euro Verdienst und 600 Euro Einheitssatz mit zwei Vertretenen: 160 Euro Erhöhung. Abs 2 schließt sie
    in der Verbandsklage auf Abhilfe aus. -/
theorem ratg15_betrag :
    streitgenossenzuschlag 2 1 100000 60000 false = .betrag 16000 ∧
      streitgenossenzuschlag 2 1 100000 60000 true = .ausgeschlossenVerbandsklage ∧
      streitgenossenzuschlag 0 1 100000 60000 false = .ungueltigeZahl ∧
      streitgenossenzuschlag 3 1 100000 0 false = .betrag 15000 := by decide +kernel

/-- § 23a an den Grenztagen der Verordnungen. -/
theorem ratg23a_grenzen :
    ervBetraege ⟨2008, 9, 30⟩ = none ∧ ervBetraege ⟨2008, 10, 1⟩ = some (360, 180, 700) ∧
      ervBetraege ⟨2015, 12, 31⟩ = some (360, 180, 700) ∧ ervBetraege ⟨2016, 1, 1⟩ = some (410, 210, 790) ∧
      ervBetraege ⟨2023, 4, 30⟩ = some (410, 210, 790) ∧ ervBetraege ⟨2023, 5, 1⟩ = some (500, 260, 950) := by decide

theorem ratg23a_betraege :
    ervErhoehung ⟨2026, 1, 1⟩ .verfahrenseinleitend true false = some 500 ∧ ervErhoehung ⟨2026, 1, 1⟩ .weiterer true false = some 260 ∧
      ervErhoehung ⟨2026, 1, 1⟩ .verfahrenseinleitend true true = some 1450 ∧ ervErhoehung ⟨2026, 1, 1⟩ .weiterer true true = some 1210 ∧
      ervErhoehung ⟨2026, 1, 1⟩ .verfahrenseinleitend false true = some 0 ∧
      ervErhoehung ⟨2008, 9, 30⟩ .weiterer true false = none ∧ ervErhoehung ⟨2008, 9, 30⟩ .weiterer false false = some 0 := by decide

/-- Die Beträge der drei Verordnungen folgen aus § 25 Satz 2: 11,5, dann 12, dann 20 Prozent, jeweils aufgerundet auf 10 Cent. -/
theorem ratg25_verordnungen :
    verordnungsbetrag 320 115 = 360 ∧ verordnungsbetrag 360 120 = 410 ∧ verordnungsbetrag 180 120 = 210 ∧
      verordnungsbetrag 700 120 = 790 ∧ verordnungsbetrag 410 200 = 500 ∧ verordnungsbetrag 210 200 = 260 ∧
      verordnungsbetrag 790 200 = 950 ∧ verordnungsbetrag 500 0 = 500 := by decide

/-- § 25 Satz 2 knapp über und genau auf vollen 10 Cent. -/
theorem ratg25_aufrunden :
    verordnungsbetrag 1 9001 = 20 ∧ verordnungsbetrag 10000 0 = 10000 ∧ verordnungsbetrag 1000000 0 = 1000000 := by decide

end AustrianLawLean.RATG.Zuschlaege
