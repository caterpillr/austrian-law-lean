import AustrianLawLean.GemeindeOrdnung.Haushalt
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Gemeindeordnung 2001: Überprüfungsausschuss, Genehmigungsvorbehalt und Auflösung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeindeordnung 2001, Gesetzesnummer 20000101, Fassung vom 27. Dezember 2026, CC BY 4.0. Die
Bestimmungen (Dokumentnummern `LTI…`):

* **§ 109 Abs 1** (`LTI40042545`): Bürgermeister, Bürgermeister-Stellvertreter, „sonstige zur Anordnung Bevollmächtigte, der
  Amtsleiter, der Finanzverwalter und Kassenbedienstete“ dürfen dem Überprüfungsausschuss nicht angehören.
* **§ 86 Abs 2** (`LTI40042530`): Haftungen „nur dann“, wenn „befristet“ und der Betrag „ziffernmäßig bestimmt“.
* **§§ 118 Abs 1, 119 Abs 2, 121 Abs 2** (`LTI40017078`, `LTI40056184`, `LTI40037805`): Einberufung „innerhalb einer
  Woche“, Sitzung „innerhalb von zwei Wochen“, Mitteilung der Maßnahmen „innerhalb von drei Monaten“, Aufhebung „Nach dem
  Ablauf von drei Jahren“ nicht mehr zulässig.
* **§ 123** (`LTI40056185`): Genehmigungsvorbehalt. Abs 1 lit a: Darlehen, Kassenstärker, Leasing über unbewegliche Sachen,
  Baurechtsverträge samt Mietverträgen, Schuldübernahme, Umwandlung, Haftungen, Gewährung von Darlehen, „sofern die gewährten
  Darlehen im Einzelfall 10 v. H.“ der Erträge übersteigen; lit b wirtschaftliche Unternehmen; lit c Gesellschaftsanteile.
  Abs 2: Versagung; Abs 3: sonst „ist die Genehmigung zu erteilen“; Abs 4: wirksam „erst mit der Erteilung“; Abs 5: Anzeige.
* **§ 126 Abs 1 und 3** (`LTI40046665`): Auflösung des Gemeinderates; Vorschlag der Parteien für den Beirat „binnen einer
  Woche“.

## Geltungsbeginn

Die Fassungen stützen sich auf die VRV 2015; für Beschlüsse vor dem 1. Jänner 2020 antwortet das Modell mit `none`. In den
Finanzjahren 2020 und 2021 sind für die Zehntelgrenze bei gewährten Darlehen statt der Erträge die Einnahmen nach Abschnitt 92
der VRV 1997 einzusetzen (Art. II Abs 4 des Gesetzes LGBl. Nr. 82/2019); die Eingabe `ertraege` steht dann für sie. Die
Baurechtsverträge und damit verbundenen Mietverträge stehen erst seit dem 14. November 2026 in § 123 Abs 1 lit a
(`LTI40056185`, davor `LTI40042548`); für frühere Beschlüsse gibt § 123 dafür keinen Genehmigungsvorbehalt. Maßgeblich ist im
Modell der Tag des Beschlusses (Lesart: Art. II des Gesetzes LGBl. Nr. 92/2026 enthält dazu keine Übergangsregel). Funktionen ohne Datum
(`darfImAusschuss`, `zuErteilen`, `wirksam`, `aufzuloesen`) bilden nur den Wortlaut der heutigen Fassung ab.

## Rechtsprechung

* VwGH 20. Juni 2017, Ro 2016/01/0012, `ECLI:AT:VWGH:2017:RO2016010012.J01`: Der dritte Satz des § 123 Abs 2 stellt eine
  »(unwiderlegliche) gesetzliche Vermutung« der Unverhältnismäßigkeit auf, wenn Haushaltsgleichgewicht oder Pflichten
  gefährdet würden (`gefaehrdung_versagt`); im Übrigen ist eine Gesamtbetrachtung nach den Kriterien des zweiten Satzes
  erforderlich (deshalb ist `belastungUnverhaeltnismaessig` eine Wertung).
* `ECLI:AT:VWGH:2017:RO2016010012.J02`: Die finanzielle Leistungsfähigkeit ist nur ein Kriterium; das Modell rechnet keine
  Versagung aus ihr allein.

## Lesarten

* **§ 123 Abs 1 lit a.** Der „sofern“-Satz bezieht sich nur auf die gewährten Darlehen; für die übrigen Geschäfte gilt keine
  Schwelle.
* **§ 126 Abs 1.** Das Gesetz nennt, wann aufzulösen ist, nicht, wann nicht: ohne die genannten Gründe `offen`.

## Befunde

* **Gefährdung des Haushaltsgleichgewichtes versagt jedenfalls (`TirGO.Aufsicht.gefaehrdung_versagt`).** Dann hilft keine
  Abwägung.
* **Ohne Versagungsgrund ist zu genehmigen (`TirGO.Aufsicht.ohne_grund_zu_erteilen`).** Das sagt § 123 Abs 3. § 116 Abs 2 verneint einen
  Rechtsanspruch auf die Ausübung des Aufsichtsrechts; das Verhältnis der beiden Sätze beurteilt das Modell nicht.

## Nicht modelliert

* § 109 Abs 2 (Prüfungsumfang, Abberufung), § 123 Abs 3 Satz 2 (Befristung, Bedingungen, Auflagen), § 126 Abs 2, 4 und 5
  (Rechtsfolgen, Kosten), §§ 114 bis 117, 120, 122, 124, 125, 127 und 128, § 118 Abs 2 und 3, § 119 Abs 1 und 3, § 121 Abs 1 (Aufsicht im Übrigen).

-/

-- Modultabelle: §§ 86, 109, 118, 119, 121, 123 und 126 TGO 2001 (Tirol) | `gefaehrdung_versagt`, `ohne_grund_zu_erteilen`

namespace AustrianLawLean.TirGO.Aufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Haushalt
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der modellierten Fassungen. -/
def beginn : Datum := ⟨2020, 1, 1⟩

/-! ## § 109 Abs 1: Mitglieder des Überprüfungsausschusses -/

/-- Funktionen, die nach § 109 Abs 1 Satz 2 ausschließen. -/
inductive Funktion where
  | buergermeister
  | stellvertreter
  | anordnungsbevollmaechtigt
  | amtsleiter
  | finanzverwalter
  | kassenbediensteter
  | gemeinderat
  deriving DecidableEq

/-- § 109 Abs 1: Darf jemand mit diesen Funktionen dem Ausschuss angehören? Nur Mitglieder aus der Mitte des Gemeinderates;
die übrigen Funktionen schließen aus. -/
def darfImAusschuss (funktionen : List Funktion) : Bool :=
  funktionen.contains .gemeinderat && funktionen.all (fun f => f == .gemeinderat)

/-- Beispiel: jede ausschließende Funktion, auch neben dem Mandat. -/
example : darfImAusschuss [.gemeinderat] = true ∧ darfImAusschuss [] = false ∧
    darfImAusschuss [.gemeinderat, .buergermeister] = false ∧ darfImAusschuss [.gemeinderat, .stellvertreter] = false ∧
    darfImAusschuss [.gemeinderat, .anordnungsbevollmaechtigt] = false ∧ darfImAusschuss [.gemeinderat, .amtsleiter] = false ∧
    darfImAusschuss [.gemeinderat, .finanzverwalter] = false ∧ darfImAusschuss [.gemeinderat, .kassenbediensteter] = false := by
  decide

/-! ## § 123 Abs 1: genehmigungspflichtige Beschlüsse -/

/-- Art des Beschlusses. -/
inductive Beschluss where
  | darlehenAufnahme
  | kassenstaerkerAufnahme
  | leasingUnbeweglich
  | baurechtMitMiete
  | schuldUebernahme
  | schuldUmwandlung
  | haftung
  | darlehenGewaehrung (betrag ertraege : Nat)
  | unternehmenErrichtung
  | unternehmenErweiterung (wesentlich : Wertung)
  | unternehmenBeitritt
  | gesellschaftsanteilErwerb
  | unternehmenAuflassung
  | anteilVeraeusserung

/-- Ergebnis: Genehmigung, Anzeige (Abs 5) oder keines von beiden nach § 123. -/
inductive Pflicht where
  | genehmigung
  | anzeige
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 123 Abs 1 und 5: „Unbeschadet sonstiger gesetzlicher Bestimmungen“: `keine` heißt nur, dass § 123 nicht greift.
`stichtag` ist der Tag des Beschlusses. -/
def pflicht (b : Beschluss) (stichtag : Datum) : Option Pflicht :=
  seit beginn stichtag
    (match b with
     | .darlehenAufnahme | .kassenstaerkerAufnahme | .leasingUnbeweglich | .schuldUebernahme | .schuldUmwandlung | .haftung
     | .unternehmenErrichtung | .unternehmenBeitritt | .gesellschaftsanteilErwerb => .genehmigung
     | .baurechtMitMiete => if Datum.le ⟨2026, 11, 14⟩ stichtag then .genehmigung else .keine
     | .darlehenGewaehrung betrag ertraege => if imAnteil betrag ertraege 1 10 then .keine else .genehmigung
     | .unternehmenErweiterung w =>
       match w with
       | .ja => .genehmigung
       | .nein => .keine
       | .offen => .offen
     | .unternehmenAuflassung | .anteilVeraeusserung => .anzeige)

/-- Ein Darlehen über einem Zehntel der Erträge ist genehmigungspflichtig, eines bis zu einem Zehntel nicht. -/
theorem darlehenGewaehrung_genau (betrag ertraege : Nat) (t : Datum) (ht : Datum.le beginn t = true) :
    pflicht (.darlehenGewaehrung betrag ertraege) t = some .genehmigung ↔ ertraege < betrag * 10 := by
  by_cases h : betrag * 10 ≤ ertraege
  · simp [pflicht, seit, imAnteil, ht, h]
  · simp [pflicht, seit, imAnteil, ht, h]; omega

/-- Beispiel: Baurecht vor und nach der Novelle, die übrigen Fälle. -/
example : pflicht .baurechtMitMiete ⟨2026, 11, 13⟩ = some .keine ∧ pflicht .baurechtMitMiete ⟨2026, 11, 14⟩ = some .genehmigung ∧
    pflicht (.darlehenGewaehrung 100000 1000000) ⟨2027, 1, 1⟩ = some .keine ∧
    pflicht (.darlehenGewaehrung 100001 1000000) ⟨2027, 1, 1⟩ = some .genehmigung ∧
    pflicht .darlehenAufnahme ⟨2027, 1, 1⟩ = some .genehmigung ∧ pflicht .haftung ⟨2027, 1, 1⟩ = some .genehmigung ∧
    pflicht .unternehmenErrichtung ⟨2027, 1, 1⟩ = some .genehmigung ∧
    pflicht (.unternehmenErweiterung .ja) ⟨2027, 1, 1⟩ = some .genehmigung ∧
    pflicht (.unternehmenErweiterung .offen) ⟨2027, 1, 1⟩ = some .offen ∧
    pflicht (.unternehmenErweiterung .nein) ⟨2027, 1, 1⟩ = some .keine ∧
    pflicht .anteilVeraeusserung ⟨2027, 1, 1⟩ = some .anzeige ∧ pflicht .darlehenAufnahme ⟨2019, 12, 31⟩ = none := by
  decide +kernel

/-! ## § 123 Abs 2 und 3: Entscheidung -/

/-- § 123 Abs 2 und 3: Ist die Genehmigung zu erteilen? `rechtsverletzung` lit a, `belastungUnverhaeltnismaessig` die
Gesamtbetrachtung zu lit b, `gleichgewichtOderPflichtenGefaehrdet` Satz 3 (jedenfalls unverhältnismäßig). `ja` = zu
erteilen, `nein` = zu versagen. -/
def zuErteilen (rechtsverletzung belastungUnverhaeltnismaessig gleichgewichtOderPflichtenGefaehrdet : Wertung) : Wertung :=
  (Wertung.oder rechtsverletzung (Wertung.oder belastungUnverhaeltnismaessig gleichgewichtOderPflichtenGefaehrdet)).nicht

/-- Gefährdung des Gleichgewichtes oder der Pflichten versagt unabhängig von der übrigen Abwägung. -/
theorem gefaehrdung_versagt (r b : Wertung) : zuErteilen r b .ja = .nein := by
  cases r <;> cases b <;> rfl

/-- Liegt kein Grund vor, ist zu erteilen. Ausgewiesen: Der Satz entfaltet nur `zuErteilen`. -/
theorem ohne_grund_zu_erteilen : zuErteilen .nein .nein .nein = .ja := by decide

/-- § 123 Abs 4: Wirksamkeit eines genehmigungspflichtigen Geschäfts. Ohne Genehmigungspflicht regelt Abs 4 nichts. -/
def wirksam (p : Pflicht) (erteilt : Bool) : Wertung :=
  match p, erteilt with
  | .genehmigung, false => .nein
  | _, _ => .offen

/-- Beispiel. -/
example : zuErteilen .nein .ja .nein = .nein ∧ zuErteilen .offen .nein .nein = .offen ∧ zuErteilen .ja .offen .offen = .nein ∧
    wirksam .genehmigung false = .nein ∧ wirksam .genehmigung true = .offen ∧ wirksam .anzeige false = .offen := by decide

/-! ## § 126: Auflösung des Gemeinderates -/

/-- § 126 Abs 1: Auflösung durch Bescheid, wenn der Gemeinderat dauernd beschlussunfähig ist oder die geordnete Führung der
Geschäfte oder die Erfüllung der Aufgaben nicht mehr gewährleistet ist. -/
def aufzuloesen (dauerndBeschlussunfaehig geschaefteNichtGeordnet aufgabenNichtErfuellt : Wertung) : Wertung :=
  match Wertung.oder dauerndBeschlussunfaehig (Wertung.oder geschaefteNichtGeordnet aufgabenNichtErfuellt) with
  | .ja => .ja
  | _ => .offen

/-- § 126 Abs 3: Vorschlag der Gemeinderatspartei für den Beirat binnen einer Woche nach der Aufforderung. -/
def beiratsvorschlagRechtzeitig (aufforderung vorschlag : Datum) : Option Wertung :=
  seit beginn aufforderung (binnenTagen aufforderung vorschlag 7)

/-- Beispiel. -/
example : aufzuloesen .ja .nein .nein = .ja ∧ aufzuloesen .nein .nein .ja = .ja ∧ aufzuloesen .nein .nein .nein = .offen ∧
    beiratsvorschlagRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .ja ∧
    beiratsvorschlagRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .nein ∧
    beiratsvorschlagRechtzeitig ⟨2019, 3, 1⟩ ⟨2019, 3, 2⟩ = none := by decide +kernel

/-! ## § 86 Abs 2: Haftungen -/

/-- § 86 Abs 2: Haftungen dürfen nur übernommen werden, wenn sie befristet sind und der Betrag ziffernmäßig bestimmt ist.
Fehlt eines, nein; mit beidem gelten noch § 86 Abs 1 (§ 85 sinngemäß) und die Verordnung nach Abs 3: `offen`. -/
def haftungUebernehmbar (befristet betragBestimmt : Bool) (stichtag : Datum) : Option Wertung :=
  seit beginn stichtag (if befristet && betragBestimmt then .offen else .nein)

/-- Beispiel. -/
example : haftungUebernehmbar true true ⟨2027, 1, 4⟩ = some .offen ∧ haftungUebernehmbar false true ⟨2027, 1, 4⟩ = some .nein ∧
    haftungUebernehmbar true false ⟨2027, 1, 4⟩ = some .nein ∧ haftungUebernehmbar true true ⟨2019, 1, 4⟩ = none := by
  decide +kernel

/-! ## §§ 118, 119 und 121: Fristen der Aufsicht -/

/-- § 118 Abs 1 Satz 1: Einberufung auf Verlangen der Aufsichtsbehörde innerhalb einer Woche. -/
def einberufungRechtzeitig (verlangen einberufung : Datum) : Option Wertung :=
  seit beginn verlangen (binnenTagen verlangen einberufung 7)

/-- § 118 Abs 1 Satz 2: die Sitzung innerhalb von zwei Wochen nach der Zustellung des Verlangens. -/
def aufsichtsSitzungRechtzeitig (zustellung sitzung : Datum) : Option Wertung :=
  seit beginn zustellung (binnenTagen zustellung sitzung 14)

/-- § 119 Abs 2 letzter Satz: Mitteilung der Maßnahmen innerhalb von drei Monaten. Der Satz nennt keinen Beginn; rechtzeitig
ab der Übermittlung des Ergebnisses ist sicher rechtzeitig, später `offen` (ein späterer Beginn, etwa die Beratung im
Gemeinderat, ist nicht ausgeschlossen). -/
def massnahmenMitgeteilt (uebermittlung mitteilung : Datum) : Option Wertung :=
  seit beginn uebermittlung
    (match binnenMonaten uebermittlung mitteilung 3 with
     | .ja => .ja
     | _ => .offen)

/-- § 121 Abs 2: Nach dem Ablauf von drei Jahren ab Erlassung ist die Aufhebung nach § 68 Abs 4 Z 1 AVG nicht mehr
zulässig. Vorher entscheidet dieser Absatz nichts. -/
def aufhebungNachAbs4Z1 (erlassung aufhebung : Datum) : Option Wertung :=
  seit beginn aufhebung
    (match binnenMonaten erlassung aufhebung 36 with
     | .nein => .nein
     | _ => .offen)

/-- Beispiel. -/
example : einberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .ja ∧
    einberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .nein ∧
    aufsichtsSitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    aufsichtsSitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    massnahmenMitgeteilt ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = some .ja ∧
    massnahmenMitgeteilt ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = some .offen ∧
    aufhebungNachAbs4Z1 ⟨2024, 3, 1⟩ ⟨2027, 3, 1⟩ = some .offen ∧
    aufhebungNachAbs4Z1 ⟨2024, 3, 1⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    aufhebungNachAbs4Z1 ⟨2015, 3, 1⟩ ⟨2019, 3, 2⟩ = none := by decide +kernel

end AustrianLawLean.TirGO.Aufsicht
