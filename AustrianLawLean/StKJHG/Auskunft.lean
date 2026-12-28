import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Steiermärkisches Kinder- und Jugendhilfegesetz (StKJHG): Auskunftsrechte (§ 12), Aufbewahrung (§ 10 Abs 6, § 36 Abs 6)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Gesetzesnummer 20001012. Dokumentnummern: § 10 `LST40022782` (ab
10. 7. 2018), § 12 `LST40014798` und § 36 `LST40014822` (beide ab 31. 12. 2013). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wortlaut

§ 12 Abs 2 Satz 2: „Das Vorliegen von Einsichts- und Urteilsfähigkeit ist ab Vollendung des 14. Lebensjahres zu vermuten.“

§ 12 Abs 4 Satz 1 (Auszug): „soweit durch die Auskunft nicht Interessen der betreuten Kinder und Jugendlichen oder überwiegende,
berücksichtigungswürdige persönliche Interessen der Eltern oder sonst mit Pflege und Erziehung betrauter Personen sowie anderer
Personen gefährdet werden.“

§ 10 Abs 6 Satz 1: „Die Dokumentation ist ab Beendigung der Leistung 30 Jahre lang aufzubewahren; § 36 Abs. 6 bleibt unberührt.“

§ 36 Abs 6 Satz 2 und 3: „Mit der Obsorge betraute Personen können aus besonders wichtigen medizinischen oder sozialen Gründen
darüber Auskunft verlangen, solange das Adoptivkind das 14. Lebensjahr noch nicht vollendet hat. Nach Vollendung des 14.
Lebensjahres steht dieses Recht dem Adoptivkind selbst zu.“

## Rechtsprechung

* Abfragen `StKJHG §12` (Vwgh, Lvwg): 0 Treffer in den Rechtssätzen (25. 12. 2026).

## Lesarten

* **Vermutung (§ 12 Abs 2).** Ab 14 ist die Fähigkeit zu vermuten; die Eingabe `vermutungWiderlegt` widerlegt sie (`nein`: nicht
  widerlegt). Unter 14 ist die Fähigkeit die Eingabe `einsichtsfaehig`.
* **Frist von 30 Jahren.** Das Ende ist der Tag mit derselben Zahl 30 Jahre nach der Beendigung (§ 902 Abs 2 ABGB); an diesem
  Tag ist noch aufzubewahren. Am Ende hängt keine Handlung, das Wochenende verschiebt nichts.
* **Recht des Adoptivkindes.** Die ‚besonders wichtigen Gründe‘ nennt Satz 2 für die mit der Obsorge Betrauten. Ob sie auch für
  das Kind gelten, wenn ‚dieses Recht‘ ab 14 ihm zusteht, ist offen: Ohne festgestellte Gründe ist die Antwort für das Kind `offen`.
* **Nach den 30 Jahren** sagt § 10 Abs 6 nur, dass diese Pflicht endet (`nein`); ob zu löschen ist, sagt er nicht.

## Befunde

* Kinder und Jugendliche erhalten Auskunft nur, soweit ihnen die Kenntnis nach Alter und Entwicklung zumutbar ist (Abs 1); nach
  Erreichen der Volljährigkeit fällt diese Schranke weg (Abs 3), die Interessen Dritter bleiben (`stkjhg_volljaehrig_ohne_zumutbarkeit`).
* Gegen die Auskunft an Eltern stehen Interessen der betreuten Kinder ohne den Zusatz ‚überwiegende‘ (Abs 4), gegen die Auskunft
  an das Kind selbst nur überwiegende Interessen anderer (Abs 1).

## Geltungsbeginn

Das RIS nennt § 12 seit 31. 12. 2013 und § 10 seit 10. 7. 2018 (§ 51a Abs 3 nennt § 10 Abs 3; frühere Fassung nicht gelesen).
Vor diesen Tagen geben die Funktionen `offen`.

## Nicht modelliert

* § 10 Abs 1 bis 3 und 5 (Inhalt und Schutz der Dokumentation), Abs 4 (Einsicht nur im Rahmen der Auskunftsrechte), Abs 7
  (Übermittlung beim Zuständigkeitswechsel). Die Mitwirkung an der Adoption (§ 36 Abs 1 bis 5) steht in `StKJHG.Adoption`.
* § 11 (Verschwiegenheit; die Strafe steht in `Strafen`), § 13 (Datenverarbeitung).
-/

-- Modultabelle: §§ 10, 12, 36 Abs 6 StKJHG | `stkjhg_volljaehrig_ohne_zumutbarkeit`

namespace AustrianLawLean.StKJHG.Auskunft

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Lage eines Auskunftsverlangens der betreuten Person (§ 12 Abs 1 bis 3). -/
structure EigeneAuskunft where
  geburt : Datum
  /-- § 12 Abs 2: Einsichts- und Urteilsfähigkeit, wenn keine Vermutung gilt (unter 14). -/
  einsichtsfaehig : Wertung
  /-- § 12 Abs 2 Satz 2: Ist die Vermutung ab 14 widerlegt? -/
  vermutungWiderlegt : Wertung
  /-- § 12 Abs 1: Die Kenntnis ist nach Alter und Entwicklung zumutbar (nur vor der Volljährigkeit). -/
  zumutbar : Wertung
  /-- § 12 Abs 1 und 3: Überwiegende, berücksichtigungswürdige Interessen der Eltern oder anderer werden gefährdet. -/
  interessenGefaehrdet : Wertung

/-- § 12 Abs 1 bis 3: Ist die Auskunft über diese Tatsache der betreuten Person zu erteilen? Ab der Volljährigkeit (§ 21 Abs 2
ABGB: 18) entfällt die Zumutbarkeit. **Annahme:** Es geht um eine dem Träger oder der Einrichtung bekannte Tatsache, vor der
Volljährigkeit eine des eigenen Privat- und Familienlebens (Abs 1; Abs 3 nennt diese Beschränkung nicht). -/
def auskunftKind (stichtag : Datum) (l : EigeneAuskunft) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen
  else if Datum.vollendetAmAnfang l.geburt stichtag 18 then Wertung.nicht l.interessenGefaehrdet
  else
    let faehig := if Datum.vollendetAmAnfang l.geburt stichtag 14 then Wertung.nicht l.vermutungWiderlegt else l.einsichtsfaehig
    Wertung.und faehig (Wertung.und l.zumutbar (Wertung.nicht l.interessenGefaehrdet))

/-- § 12 Abs 4: Auskunft an Eltern oder sonst mit Pflege und Erziehung Betraute über ihr Privat- und Familienleben (auch wenn
ihnen die Pflege wegen einer Erziehungshilfe nicht mehr zukommt, Satz 2). **Annahme:** Es geht um eine bekannte Tatsache
ihres Privat- und Familienlebens. -/
def auskunftEltern (stichtag : Datum) (kinderInteressenGefaehrdet andereUeberwiegendGefaehrdet : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen
  else Wertung.und (Wertung.nicht kinderInteressenGefaehrdet) (Wertung.nicht andereUeberwiegendGefaehrdet)

/-- § 10 Abs 6 Satz 1: Muss die Dokumentation am Tag `stichtag` noch aufbewahrt werden? Bei Adoption (§ 36 Abs 6 bleibt unberührt)
`offen`, wenn die 30 Jahre abgelaufen sind. Endete die Leistung vor dem 31. 12. 2013 (vor dem StKJHG), sagt der Text nichts zu
diesen Akten: `offen`. -/
def aufzubewahren (ende stichtag : Datum) (adoption : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2018, 7, 10⟩ || Datum.lt ende ⟨2013, 12, 31⟩ then .offen
  else if Datum.le stichtag (Datum.plusJahre ende 30) then .ja
  else if adoption then .offen else .nein

/-- Wozu nach Beendigung der Leistung auf die Dokumentation zugegriffen wird (§ 10 Abs 6 Satz 2). -/
inductive Zweck where
  | auskunft
  | aufsicht
  | gefaehrdungsabklaerung
  /-- Verfolgung gerichtlich strafbarer Handlungen gegen Kinder und Jugendliche. -/
  | verfolgungStraftatenGegenKinder
  | sonstiger
  deriving DecidableEq, Repr

/-- § 10 Abs 6 Satz 2: Nach Beendigung der Leistung ist der Zugang nur zu diesen Zwecken zulässig. -/
def zugangNachEnde (stichtag : Datum) (z : Zweck) : Wertung :=
  if Datum.lt stichtag ⟨2018, 7, 10⟩ then .offen else Wertung.ofBool (z != .sonstiger)

/-- § 36 Abs 6 Satz 1: Informationen über die leiblichen Eltern sind 50 Jahre ab rechtskräftiger Bewilligung der Adoption
aufzubewahren. -/
def elternInformationAufzubewahren (bewilligung stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen
  else Wertung.ofBool (Datum.le stichtag (Datum.plusJahre bewilligung 50))

/-- Wer Auskunft über die leiblichen Eltern verlangt. -/
inductive Auskunftswerber where
  /-- Mit der Obsorge betraute Person. -/
  | obsorge
  | adoptivkind
  deriving DecidableEq, Repr

/-- § 36 Abs 6 Satz 2 und 3: Auskunft über die leiblichen Eltern. Bis zum vollendeten 14. Lebensjahr die mit der Obsorge
Betrauten aus besonders wichtigen Gründen, danach das Kind selbst. -/
def auskunftLeiblicheEltern (stichtag geburt : Datum) (w : Auskunftswerber) (besondersWichtigeGruende : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen
  else
    let ab14 := Datum.vollendetAmAnfang geburt stichtag 14
    match w with
    | .obsorge => if ab14 then .nein else besondersWichtigeGruende
    | .adoptivkind => if !ab14 then .nein else Wertung.oder besondersWichtigeGruende .offen

/-! ## Sätze und Beispiele -/

/-- Geboren am 15. 6. 2012: bis 14. 6. 2026 verlangen die mit der Obsorge Betrauten, ab 15. 6. 2026 das Kind. -/
example :
    auskunftLeiblicheEltern ⟨2026, 6, 14⟩ ⟨2012, 6, 15⟩ .obsorge .ja = .ja ∧
    auskunftLeiblicheEltern ⟨2026, 6, 15⟩ ⟨2012, 6, 15⟩ .obsorge .ja = .nein ∧
    auskunftLeiblicheEltern ⟨2026, 6, 14⟩ ⟨2012, 6, 15⟩ .adoptivkind .ja = .nein ∧
    auskunftLeiblicheEltern ⟨2026, 6, 15⟩ ⟨2012, 6, 15⟩ .adoptivkind .ja = .ja ∧
    auskunftLeiblicheEltern ⟨2026, 6, 15⟩ ⟨2012, 6, 15⟩ .adoptivkind .nein = .offen ∧
    auskunftLeiblicheEltern ⟨2013, 12, 30⟩ ⟨2002, 6, 15⟩ .obsorge .ja = .offen ∧
    elternInformationAufzubewahren ⟨2014, 3, 1⟩ ⟨2064, 3, 1⟩ = .ja ∧
    elternInformationAufzubewahren ⟨2014, 3, 1⟩ ⟨2064, 3, 2⟩ = .nein ∧
    elternInformationAufzubewahren ⟨2010, 3, 1⟩ ⟨2013, 12, 30⟩ = .offen := by decide +kernel


/-- Nach Erreichen der Volljährigkeit hängt die Auskunft nur an den Interessen anderer. -/
theorem stkjhg_volljaehrig_ohne_zumutbarkeit (stichtag : Datum) (l : EigeneAuskunft) (h : Datum.lt stichtag ⟨2013, 12, 31⟩ = false)
    (h18 : Datum.vollendetAmAnfang l.geburt stichtag 18 = true) : auskunftKind stichtag l = Wertung.nicht l.interessenGefaehrdet := by
  simp [auskunftKind, h, h18]

/-- Grenztage: geboren am 15. 6. 2012. Am 14. 6. 2026 zählt die Eingabe `einsichtsfaehig` (hier `nein`), am 15. 6. 2026 die
Vermutung. Nach dem 18. Geburtstag (15. 6. 2030) zählt die Zumutbarkeit nicht mehr. -/
example :
    auskunftKind ⟨2026, 6, 14⟩ ⟨⟨2012, 6, 15⟩, .nein, .nein, .ja, .nein⟩ = .nein ∧
    auskunftKind ⟨2026, 6, 15⟩ ⟨⟨2012, 6, 15⟩, .nein, .nein, .ja, .nein⟩ = .ja ∧
    auskunftKind ⟨2026, 6, 15⟩ ⟨⟨2012, 6, 15⟩, .nein, .ja, .ja, .nein⟩ = .nein ∧
    auskunftKind ⟨2030, 6, 14⟩ ⟨⟨2012, 6, 15⟩, .ja, .nein, .nein, .nein⟩ = .nein ∧
    auskunftKind ⟨2030, 6, 15⟩ ⟨⟨2012, 6, 15⟩, .ja, .nein, .nein, .nein⟩ = .ja ∧
    auskunftKind ⟨2030, 6, 15⟩ ⟨⟨2012, 6, 15⟩, .ja, .nein, .ja, .ja⟩ = .nein ∧
    auskunftKind ⟨2013, 12, 30⟩ ⟨⟨2000, 6, 15⟩, .ja, .nein, .ja, .nein⟩ = .offen := by decide +kernel

example :
    auskunftEltern ⟨2026, 1, 1⟩ .nein .nein = .ja ∧ auskunftEltern ⟨2026, 1, 1⟩ .ja .nein = .nein ∧
    auskunftEltern ⟨2026, 1, 1⟩ .nein .ja = .nein ∧ auskunftEltern ⟨2026, 1, 1⟩ .offen .nein = .offen ∧
    auskunftEltern ⟨2013, 12, 30⟩ .nein .nein = .offen := by decide +kernel

/-- Ende der Leistung am 31. 8. 2020: aufzubewahren bis einschließlich 31. 8. 2050. -/
example :
    aufzubewahren ⟨2020, 8, 31⟩ ⟨2050, 8, 31⟩ false = .ja ∧ aufzubewahren ⟨2020, 8, 31⟩ ⟨2050, 9, 1⟩ false = .nein ∧
    aufzubewahren ⟨2020, 8, 31⟩ ⟨2050, 9, 1⟩ true = .offen ∧ aufzubewahren ⟨2020, 8, 31⟩ ⟨2050, 8, 31⟩ true = .ja ∧
    aufzubewahren ⟨2014, 1, 1⟩ ⟨2018, 7, 9⟩ false = .offen ∧
    aufzubewahren ⟨2005, 1, 1⟩ ⟨2026, 1, 1⟩ false = .offen ∧ aufzubewahren ⟨2013, 12, 31⟩ ⟨2026, 1, 1⟩ false = .ja := by decide +kernel

example :
    zugangNachEnde ⟨2026, 1, 1⟩ .auskunft = .ja ∧ zugangNachEnde ⟨2026, 1, 1⟩ .sonstiger = .nein ∧
    zugangNachEnde ⟨2026, 1, 1⟩ .gefaehrdungsabklaerung = .ja ∧ zugangNachEnde ⟨2018, 7, 9⟩ .sonstiger = .offen := by
  decide +kernel

end AustrianLawLean.StKJHG.Auskunft
