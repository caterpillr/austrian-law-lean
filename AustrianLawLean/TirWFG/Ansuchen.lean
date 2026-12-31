import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Tiroler Wohnbauförderungsgesetz 1991: Ansuchen, Zusicherung, vorzeitiger Baubeginn (§§ 19 bis 21 TWFG 1991)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Wohnbauförderungsgesetz 1991 (Gesetzesnummer `20000205`), Fassung vom 29. Dezember 2026:
§ 19 (`LTI40049847`, seit 1. Jänner 2024), § 20 (`LTI40033768`, seit 1. Juli 2012), § 21 (`LTI40006194`, seit 1. Oktober 1996).
Frühere Fassungen des § 19: `LTI40046192` (1. Oktober 1991 bis 30. September 1996), `LTI40006192`, `LTI40033767`, `LTI40045114`.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 19 Abs 2:** „Der Förderungswerber hat im Ansuchen zu bestätigen, daß er im Zusammenhang mit dem Erwerb des Grundstückes für die
  Errichtung eines Wohnhauses oder eines Wohnheimes nicht die Verpflichtung übernommen hat, bei der Planung oder Ausführung des zu
  fördernden Objektes oder bei Rechtsgeschäften über dieses Objekt die Leistungen einer bestimmten Person in Anspruch zu nehmen. Dies gilt
  nicht für Leistungen für die Planung der Gesamtanlage bei Wohnhäusern in verdichteter Bauweise.“
* **§ 19 Abs 3:** „Ansuchen um die Gewährung von Förderungskrediten und von Annuitäten-, Zinsen- und sonstigen Zuschüssen für die
  Errichtung von Wohnhäusern, Wohnungen und Wohnheimen sind vor dem Baubeginn einzubringen. Ansuchen um die Gewährung von
  Förderungskrediten und von Annuitäten-, Zinsen- und sonstigen Zuschüssen für die Errichtung von Eigenheimen sowie den Erwerb von
  Wohnhäusern, Wohnungen und Wohnheimen können mit Zustimmung des Landes Tirol bis spätestens sechs Monate nach dem Erwerb oder dem
  Baubeginn eingebracht werden. Ansuchen um die Gewährung von Annuitäten-, Zinsen- und sonstigen Zuschüssen für die Sanierung von
  Wohnhäusern, Wohnungen und Wohnheimen sind spätestens 18 Monate nach der Vollendung oder Abrechnung des zu fördernden Vorhabens
  einzubringen. Ansuchen um die Gewährung einer Förderung nach § 15 Abs. 1 sind spätestens sechs Monate nach der Vollendung des zu
  fördernden Vorhabens einzubringen.“
* **§ 19 Abs 4 (Auszug):** „bei Arbeitnehmern durch Übermittlung einer Lohnsteuerbescheinigung oder eines Lohnzettels für das der
  Einbringung des Ansuchens vorangegangene Kalenderjahr“ und „bei Land- und Forstwirten durch Übermittlung des Einheitswertbescheides.“
* **§ 19 Abs 5 (Auszug):** „für die Gewährung von Beihilfen darf jedoch nicht vom Einkommen der letzten drei Jahre ausgegangen werden.“
* **§ 20 Abs 3:** „Die Zusicherung ist bei der Gewährung einer Förderung für Wohnungen für Dienstnehmer davon abhängig zu machen, daß im
  Falle der Kündigung oder Fälligstellung des Förderungskredits wegen zweckwidriger Verwendung der Wohnungen zusätzlich zum aushaftenden
  Teil des Förderungskredits noch ein Betrag bis zur halben Höhe des ursprünglichen Förderungsbetrages zurückzuzahlen ist.“
* **§ 20 Abs 7:** „Die Zusicherung kann vor der Zuzählung von Förderungskrediten oder von Annuitäten- oder Zinsenzuschüssen widerrufen
  werden, wenn der Förderungswerber nicht alle Voraussetzungen für die Auszahlung erfüllt.“
* **§ 20 Abs 8:** „Über den Anspruch aus der Zusicherung einer Förderung oder auf Gewährung einer Beihilfe kann weder durch Abtretung,
  Anweisung oder Verpfändung noch auf irgendeine andere Weise durch Rechtsgeschäft unter Lebenden verfügt werden.“
* **§ 21 Abs 1:** „Mit den Bauarbeiten am Vorhaben, für das eine Förderung gewährt wird, darf – abgesehen von den Fällen des
  § 19 Abs. 3 – vor der Erteilung der Zusicherung nur mit Zustimmung des Landes Tirol begonnen werden.“
* **§ 21 Abs 2 (Auszug):** „Die Zustimmung zum vorzeitigen Baubeginn ist natürlichen Personen zu erteilen, wenn alle Voraussetzungen für
  die Gewährung der begehrten Förderung gegeben sind“

## Geltungsbeginn

Die Fristen des § 19 Abs 3 sind seit dem 1. Oktober 1996 (`LTI40006192`) gleich, nur hieß das Förderungsdarlehen später
Förderungskredit; davor galten andere. `ansuchenRechtzeitig` antwortet für Ansuchen ab dem 1. Jänner 2000, davor `none`. Beginnt
eine Frist vor 2000, antwortet es `offen`. `baubeginnOhneZusicherung` antwortet ab dem 1. Oktober 1996 (§ 21), `zusatzRueckzahlungHoechstens`
und `widerrufMoeglich` ab dem 1. Juli 2012 (§ 20), davor `none`.

## Rechtsprechung

Abgefragt am 29. 12. 2026 mit `ris.py judikatur`: die Norm ‚TWFG §19‘ (Justiz) ohne Treffer.

## Befunde

* **Wer ein Eigenheim baut, kann das Ansuchen mit Zustimmung des Landes auch noch nach Baubeginn einbringen, wer ein Mehrfamilienhaus
  errichtet, nicht** (`errichtung_nach_baubeginn_nein`, `eigenheim_mit_zustimmung`).
* **Am Tag des Baubeginns bleibt es offen** (`am_baubeginn_offen`): „vor dem Baubeginn“ sagt nichts über die Uhrzeit.
* **Bei Sanierungszuschüssen nennt das Gesetz zwei Anfänge** („Vollendung oder Abrechnung“): Zwischen den beiden Enden antwortet das Modell
  `offen` (`sanierung_zwischen_offen`).

## Annahmen und Lesarten

* Die Förderung ist Privatwirtschaftsverwaltung; das Ende einer Monatsfrist wird nach § 902 Abs 2 ABGB gerechnet (`plusMonate`). Fällt es
  auf einen freien Tag, ist der nächste Werktag ein zweites mögliches Ende, dazwischen `offen`. Ob die Unterbrechung von Fristen im
  Frühjahr 2020 (COVID-19-VwBG) auch für diese privatrechtliche Förderung gilt, ist nicht entschieden: Ein `nein` wird dort `offen`.
* Ein Eigenheim ist ein Wohnhaus (§ 2 Abs 1); Satz 1 gilt daher auch für seine Errichtung, Satz 2 ist die Ausnahme mit Zustimmung.
  Ohne Zustimmung ist ein Ansuchen nach Baubeginn verspätet. Beim Erwerb nennt nur Satz 2 eine Frist: ohne Zustimmung nach dem Erwerb `offen`.
* Ein Erwerb, der kein Ersterwerb ist, fällt unter § 15 Abs 1 lit a; ob dann Satz 2 oder Satz 4 gilt, entscheidet das Modell nicht
  (`erwerbSonstig`, `offen`). Dasselbe gilt für Wohnungen für Dienstnehmer (§ 15 Abs 1 lit c), die hier nicht eigens geführt sind.
* „Fälle des § 19 Abs. 3“ in § 21 Abs 1 werden als die Fälle gelesen, in denen das Ansuchen nach Baubeginn zulässig ist; der
  Aufrufer nennt sie.
* Die sechs Monate des Satzes 2 laufen bei der Errichtung ab dem Baubeginn, beim Erwerb ab dem Erwerb.
* Sanierung: Das Gesetz nennt nur Zuschüsse; ein Förderungskredit für die Sanierung hat hier keine Frist (`offen`).

## Nicht modelliert

* Die Schriftform und die Unterlagen nach Abs 1, § 19 Abs 4 lit a letzter Halbsatz (Erklärung über Auslandseinkünfte) als eigene Prüfung.
* @nicht-modelliert 20000205/p19/abs1: Schriftform, Unterlagen, elektronische Einbringung.
* @nicht-modelliert 20000205/p20/abs1: Bedingungen und Auflagen der Zusicherung; Aufteilung des Pfandrechts.
* @nicht-modelliert 20000205/p20/abs2: Skonti bei der Abrechnung.
* @nicht-modelliert 20000205/p20/abs4: Information und Hausordnung bei Mietwohnungen.
* @nicht-modelliert 20000205/p20/abs5: Information und Ausschuss der künftigen Eigentümer.
* @nicht-modelliert 20000205/p20/abs6: Zustimmung je Teilauszahlung („kann“).
* @nicht-modelliert 20000205/p21/abs3: Mit der Zustimmung zum vorzeitigen Baubeginn entsteht ein Förderungsanspruch nach Maßgabe der
  Zusicherung; die Zustimmung ist die ganze Aussage, eine Funktion hätte nur die Eingabe zurückgegeben.
* @nicht-modelliert 20000205/p21/abs4: Ausführung nach den Unterlagen.
* @nicht-modelliert 20000205/p21/abs5: Hinweistafel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19 bis 21 TWFG 1991 | `am_baubeginn_offen`, `sanierung_zwischen_offen`, `ansuchen_frueh_bleibt`

namespace AustrianLawLean.TirWFG.Ansuchen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende

/-- Beginn der Fassung `LTI40006192` des § 19 und des § 21. -/
def fassung19Ab : Datum := ⟨1996, 10, 1⟩

/-- Ansuchen werden erst ab dem 1. Jänner 2000 beurteilt (die Tageszählung beginnt dort). -/
def ab2000 : Datum := ⟨2000, 1, 1⟩

/-- Beginn der geltenden Fassung des § 20. -/
def fassung20Ab : Datum := ⟨2012, 7, 1⟩

/-! ## Frist für das Ansuchen (§ 19 Abs 3) -/

/-- Wofür angesucht wird. Kredit und Zuschüsse sind zusammengefasst, wo das Gesetz beide nennt. -/
inductive Vorhaben where
  /-- Errichtung eines Wohnhauses (außer Eigenheim), einer Wohnung oder eines Wohnheimes (Satz 1). -/
  | errichtung (baubeginn : Datum)
  /-- Errichtung eines Eigenheimes (Sätze 1 und 2). -/
  | eigenheim (baubeginn : Datum) (zustimmung : Bool)
  /-- Ersterwerb eines Wohnhauses oder einer Wohnung (§ 5 Abs 1 lit b; Satz 2). -/
  | erwerb (erwerb : Datum) (zustimmung : Bool)
  /-- Anderer Erwerb: Förderung nach § 15 Abs 1 lit a; Satz 2 (ab Erwerb) und Satz 4 (ab Vollendung) stehen nebeneinander. -/
  | erwerbSonstig
  /-- Zuschüsse für die Sanierung (Satz 3); `abgerechnet = none`: noch nicht abgerechnet. -/
  | sanierungZuschuss (vollendet : Datum) (abgerechnet : Option Datum)
  /-- Förderungskredit für die Sanierung: Satz 3 nennt ihn nicht. -/
  | sanierungKredit
  /-- Förderung sonstiger Vorhaben nach § 15 Abs 1 (Satz 4). -/
  | sonstiges (vollendet : Datum)
  deriving DecidableEq, Repr

/-- Ist ein Ansuchen am Tag `tag` innerhalb von `monate` Monaten ab `beginn`? Fällt das rechnerische Ende auf einen freien Tag, ist der
    nächste Werktag ein zweites mögliches Ende (`offen` dazwischen). Berührt die Frist das Frühjahr 2020, wird ein `nein` bis zum
    verlängerten Ende zu `offen`. Beginnt sie vor 2000, ist sie nicht berechenbar (`offen`). -/
def inFrist (k : Fristkalender) (beginn : Datum) (monate : Nat) (tag : Datum) : Wertung :=
  if Datum.lt beginn ⟨2000, 1, 1⟩ then .offen
  else
    let ende := beginn.plusMonate monate
    let t := ende.toTag
    AustrianLawLean.Grundlagen.GrundverkehrFrist.offenBis ((Ende.aus t (Regel.zivilrecht.ende k t).spaet).rechtzeitig tag.toTag)
      (AustrianLawLean.Grundlagen.GrundverkehrFrist.beruehrt2020 beginn ende)
      (AustrianLawLean.Grundlagen.GrundverkehrFrist.endeAvgOderArt5 (AustrianLawLean.Grundlagen.GrundverkehrFrist.verlaengertAntrag beginn ende)) tag

/-- Ist ein Ansuchen am Tag `tag` vor dem Beginn (`ja`), am selben Tag (`offen`) oder danach (`nein`)? -/
def vorEreignis (ereignis tag : Datum) : Wertung :=
  if Datum.lt tag ereignis then .ja else if tag = ereignis then .offen else .nein

/-- Nach dem Baubeginn oder Erwerb: sechs Monate, wenn das Land zustimmt. -/
def mitZustimmung (k : Fristkalender) (ereignis tag : Datum) (zustimmung : Bool) : Wertung :=
  if Datum.lt tag ereignis then .ja
  else if zustimmung then inFrist k ereignis 6 tag
  else if tag = ereignis then .offen else .nein

/-- § 19 Abs 3: Ist das Ansuchen, eingebracht am Tag `tag`, rechtzeitig? `none` vor dem 1. Jänner 2000.
    @key 20000205/p19/abs3 -/
def ansuchenRechtzeitig (tag : Datum) (v : Vorhaben) (k : Fristkalender := argKalender) : Option Wertung :=
  if Datum.lt tag ab2000 then none
  else some <|
    match v with
    | .errichtung baubeginn => vorEreignis baubeginn tag
    | .eigenheim baubeginn zustimmung => mitZustimmung k baubeginn tag zustimmung
    | .erwerb erwerb zustimmung =>
      if Datum.lt tag erwerb then .ja
      else if zustimmung then inFrist k erwerb 6 tag
      else .offen
    | .sanierungZuschuss vollendet abgerechnet =>
      let a := inFrist k vollendet 18 tag
      match abgerechnet with
      | none => if a = .ja then .ja else .offen
      | some r =>
        let b := inFrist k r 18 tag
        if a = .ja ∧ b = .ja then .ja else if a = .nein ∧ b = .nein then .nein else .offen
    | .sanierungKredit => .offen
    | .erwerbSonstig => .offen
    | .sonstiges vollendet => inFrist k vollendet 6 tag

/-- § 19 Abs 3 Satz 1: Nach dem Baubeginn ist das Ansuchen für die Errichtung (außer Eigenheim) verspätet. -/
theorem errichtung_nach_baubeginn_nein (tag baubeginn : Datum) (h : Datum.lt tag ab2000 = false)
    (h1 : Datum.lt tag baubeginn = false) (h2 : tag ≠ baubeginn) :
    ansuchenRechtzeitig tag (.errichtung baubeginn) = some .nein := by
  simp [ansuchenRechtzeitig, vorEreignis, h, h1, h2]

/-- Am Tag des Baubeginns sagt das Gesetz nicht, ob das Ansuchen noch „vor dem Baubeginn“ liegt. -/
theorem am_baubeginn_offen (tag : Datum) (h : Datum.lt tag ab2000 = false) (h1 : Datum.lt tag tag = false) :
    ansuchenRechtzeitig tag (.errichtung tag) = some .offen := by
  simp [ansuchenRechtzeitig, vorEreignis, h, h1]

/-- Vor dem Baubeginn ist das Ansuchen für Errichtung und Eigenheim rechtzeitig, mit und ohne Zustimmung. -/
theorem ansuchen_frueh_bleibt (tag baubeginn : Datum) (z : Bool) (h : Datum.lt tag ab2000 = false)
    (h1 : Datum.lt tag baubeginn = true) :
    ansuchenRechtzeitig tag (.errichtung baubeginn) = some .ja ∧ ansuchenRechtzeitig tag (.eigenheim baubeginn z) = some .ja := by
  simp [ansuchenRechtzeitig, vorEreignis, mitZustimmung, h, h1]

/-- Ohne Zustimmung ist das Ansuchen für ein Eigenheim nach dem Baubeginn verspätet. -/
theorem eigenheim_ohne_zustimmung_nach_baubeginn (tag baubeginn : Datum) (h : Datum.lt tag ab2000 = false)
    (h1 : Datum.lt tag baubeginn = false) (h2 : tag ≠ baubeginn) :
    ansuchenRechtzeitig tag (.eigenheim baubeginn false) = some .nein := by
  simp [ansuchenRechtzeitig, mitZustimmung, h, h1, h2]

/-! ## Bindung an eine bestimmte Person (§ 19 Abs 2) und Einkommen (Abs 4 und 5) -/

/-- Steht die Verpflichtung, die Leistungen einer bestimmten Person zu nehmen, der geforderten Bestätigung entgegen? Nur beim Erwerb
    des Grundstückes für ein Wohnhaus oder Wohnheim; ausgenommen die Planung der Gesamtanlage in verdichteter Bauweise.
    @key p19/abs2 -/
def bindungSchadet (verpflichtet nurGesamtplanung verdichteteBauweise : Bool) : Bool :=
  verpflichtet && !(nurGesamtplanung && verdichteteBauweise)

/-- Die Nachweise nach Abs 4. -/
inductive Nachweis where
  /-- Lohnsteuerbescheinigung oder Lohnzettel des vorangegangenen Kalenderjahres (lit a). -/
  | lohnzettel
  /-- Einkommensteuerbescheid für das letzte veranlagte Kalenderjahr (lit b). -/
  | einkommensteuerbescheid
  /-- Einheitswertbescheid (lit c). -/
  | einheitswertbescheid
  deriving DecidableEq, Repr

/-- § 19 Abs 4: die Nachweise. Veranlagte Personen mit nichtselbständigen Einkünften brauchen beide.
    @key p19/abs4 -/
def nachweise (arbeitnehmer veranlagt landwirt : Bool) : List Nachweis :=
  (if veranlagt then [.einkommensteuerbescheid] else []) ++
    (if arbeitnehmer then [.lohnzettel] else []) ++ (if landwirt then [.einheitswertbescheid] else [])

/-- § 19 Abs 4 lit b letzter Halbsatz: Bei Veranlagten ist mindestens das Lohnzettel-Einkommen zugrunde zu legen, außer in einem besonders
    berücksichtigungswürdigen Fall. Dort sagt das Gesetz nicht, was gilt. -/
def einkommenZugrunde (bescheidCent lohnzettelCent : Nat) (besondersWuerdig : Wertung) : Option Nat :=
  if lohnzettelCent ≤ bescheidCent then some bescheidCent
  else match besondersWuerdig with
    | .nein => some lohnzettelCent
    | _ => none

/-- Jedes zugrunde gelegte Einkommen erreicht mindestens das des Lohnzettels. -/
theorem einkommen_mindestens_lohnzettel (b l n : Nat) (w : Wertung) (h : einkommenZugrunde b l w = some n) : l ≤ n := by
  unfold einkommenZugrunde at h
  split at h
  · cases h; assumption
  · cases w <;> simp at h; omega

/-- Aus welchem Zeitraum ein Einkommen genommen wird. -/
inductive Zeitraum where
  | letzteDreiJahre
  | letzteDreiMonate
  deriving DecidableEq, Repr

/-- § 19 Abs 5: Darf von diesem Zeitraum ausgegangen werden? Eine Befugnis, keine Pflicht: `some true` heißt nur, dass Abs 5 ihn nicht
    ausschließt. Abs 5 nennt beide Zeiträume nur für Nachweise nach Abs 4 lit a und b; `nachweisNachLitA` trennt die drei Monate (nur
    lit a). Für die drei Jahre ist vorausgesetzt, dass ein Nachweis nach lit a oder b vorliegt.
    @key p19/abs5 -/
def zeitraumZulaessig (z : Zeitraum) (nachweisNachLitA fuerBeihilfe notwendig : Bool) : Option Bool :=
  if z == .letzteDreiMonate && !nachweisNachLitA then none
  else some (notwendig && !(fuerBeihilfe && z == .letzteDreiJahre))

/-! ## Zusicherung (§ 20) -/

/-- § 20 Abs 3 (`stichtag`: Tag der Zusicherung): Höchstbetrag der zusätzlichen Rückzahlung bei Wohnungen für Dienstnehmer („bis zur halben Höhe“); `none` vor dem
    1. Juli 2012 oder wenn nicht alle drei Voraussetzungen vorliegen: Wohnung für Dienstnehmer, Kündigung oder Fälligstellung, wegen
    zweckwidriger Verwendung.
    @key p20/abs3 -/
def zusatzRueckzahlungHoechstens (stichtag : Datum) (dienstnehmerWohnung gekuendigtOderFaellig zweckwidrig : Bool)
    (foerderungsbetragCent : Nat) : Option Rat :=
  if Datum.lt stichtag fassung20Ab || !(dienstnehmerWohnung && gekuendigtOderFaellig && zweckwidrig) then none else some ((foerderungsbetragCent : Rat) / 2)

/-- § 20 Abs 7: Darf die Zusicherung vor der Zuzählung widerrufen werden? Eine Befugnis („kann“) für den Fall, dass nicht alle
    Voraussetzungen für die Auszahlung erfüllt sind (`some true`). Sonst `none`: Sind alle erfüllt, sagt Abs 7 nichts (kein „nur“),
    und nach der Zuzählung gilt er nicht.
    @key p20/abs7 -/
def widerrufMoeglich (stichtag : Datum) (schonZugezaehlt alleVoraussetzungenErfuellt : Bool) : Option Bool :=
  if Datum.lt stichtag fassung20Ab || schonZugezaehlt || alleVoraussetzungenErfuellt then none else some true

/-- Wie über den Anspruch verfügt wird. -/
inductive Verfuegung where
  | abtretung
  | anweisung
  | verpfaendung
  | sonstigesUnterLebenden
  | vonTodesWegen
  | exekutionDurchDritte
  deriving DecidableEq, Repr

/-- § 20 Abs 8: Ist die Verfügung über den Anspruch aus der Zusicherung oder auf Beihilfe ausgeschlossen? Der Text nennt nur
    Rechtsgeschäfte unter Lebenden und die Exekution; von Todes wegen sagt er nichts (`none`).
    @key p20/abs8 -/
def verfuegungAusgeschlossen : Verfuegung → Option Bool
  | .vonTodesWegen => none
  | _ => some true

/-- § 20 Abs 9: Darf der Bauträger eine an ihn als Zahlstelle ausgezahlte Förderung weiterzahlen? „Nur mit Zustimmung“: ohne sie
    `some false`; mit ihr folgt daraus allein kein Ja (`none`). Ist die Förderung nicht an ihn ausgezahlt, sagt Abs 9 nichts (`none`).
    @key p20/abs9 -/
def bautraegerDarfAuszahlen (anBautraegerAlsZahlstelle zustimmung : Bool) : Option Bool :=
  if anBautraegerAlsZahlstelle && !zustimmung then some false else none

/-! ## Vorzeitiger Baubeginn (§ 21) -/

/-- § 21 Abs 1: Darf vor der Zusicherung begonnen werden? Mit Zustimmung oder in den Fällen des § 19 Abs 3 ja, sonst nein; `none` vor
    dem 1. Oktober 1996, als die Ausnahme für § 19 Abs 3 noch fehlte.
    @key p21/abs1 -/
def baubeginnOhneZusicherung (beginn : Datum) (zustimmung fall19Abs3 : Bool) : Option Bool :=
  if Datum.lt beginn fassung19Ab then none else some (zustimmung || fall19Abs3)

/-- § 21 Abs 2: Gibt Abs 2 einen Anspruch auf die Zustimmung? Nur natürlichen Personen, bei allen Voraussetzungen und mit
    Einverständnis zur Aufsicht. `false` heißt nur, dass Abs 2 keinen Anspruch gibt, nicht dass das Land nicht zustimmen darf.
    @key p21/abs2 -/
def anspruchAufZustimmung (natuerlichePerson alleVoraussetzungen einverstandenMitAufsicht : Bool) : Bool :=
  natuerlichePerson && alleVoraussetzungen && einverstandenMitAufsicht

/-! ## Beispiele -/

/-- Errichtung: einen Tag davor `ja`, am Tag offen, einen Tag danach `nein`. -/
example :
    ansuchenRechtzeitig ⟨2026, 5, 3⟩ (.errichtung ⟨2026, 5, 4⟩) = some .ja ∧
    ansuchenRechtzeitig ⟨2026, 5, 4⟩ (.errichtung ⟨2026, 5, 4⟩) = some .offen ∧
    ansuchenRechtzeitig ⟨2026, 5, 5⟩ (.errichtung ⟨2026, 5, 4⟩) = some .nein := by decide

/-- Eigenheim mit Zustimmung: Baubeginn 10. März 2026, Ende 10. September 2026 (Donnerstag). -/
theorem eigenheim_mit_zustimmung :
    ansuchenRechtzeitig ⟨2026, 9, 10⟩ (.eigenheim ⟨2026, 3, 10⟩ true) = some .ja ∧
    ansuchenRechtzeitig ⟨2026, 9, 11⟩ (.eigenheim ⟨2026, 3, 10⟩ true) = some .nein := by decide

/-- Erwerb am 3. April 2026: Das Ende, der 3. Oktober 2026, ist ein Samstag; bis Montag, dem 5., bleibt es offen. -/
example :
    ansuchenRechtzeitig ⟨2026, 10, 3⟩ (.erwerb ⟨2026, 4, 3⟩ true) = some .ja ∧
    ansuchenRechtzeitig ⟨2026, 10, 5⟩ (.erwerb ⟨2026, 4, 3⟩ true) = some .offen ∧
    ansuchenRechtzeitig ⟨2026, 10, 6⟩ (.erwerb ⟨2026, 4, 3⟩ true) = some .nein ∧
    ansuchenRechtzeitig ⟨2026, 4, 3⟩ (.erwerb ⟨2026, 4, 3⟩ false) = some .offen := by decide

/-- § 15 Abs 1: Vollendung am 1. Februar 2027, Ende 1. August 2027 (Sonntag). -/
example :
    ansuchenRechtzeitig ⟨2027, 8, 1⟩ (.sonstiges ⟨2027, 2, 1⟩) = some .ja ∧
    ansuchenRechtzeitig ⟨2027, 8, 2⟩ (.sonstiges ⟨2027, 2, 1⟩) = some .offen ∧
    ansuchenRechtzeitig ⟨2027, 8, 3⟩ (.sonstiges ⟨2027, 2, 1⟩) = some .nein := by decide

/-- Sanierung: vollendet am 10. März 2025, abgerechnet am 10. Juni 2025. Bis 10. September 2026 `ja`, bis 10. Dezember 2026 offen,
    danach `nein`. -/
theorem sanierung_zwischen_offen :
    ansuchenRechtzeitig ⟨2026, 9, 10⟩ (.sanierungZuschuss ⟨2025, 3, 10⟩ (some ⟨2025, 6, 10⟩)) = some .ja ∧
    ansuchenRechtzeitig ⟨2026, 9, 11⟩ (.sanierungZuschuss ⟨2025, 3, 10⟩ (some ⟨2025, 6, 10⟩)) = some .offen ∧
    ansuchenRechtzeitig ⟨2026, 12, 11⟩ (.sanierungZuschuss ⟨2025, 3, 10⟩ (some ⟨2025, 6, 10⟩)) = some .nein ∧
    ansuchenRechtzeitig ⟨2026, 9, 11⟩ (.sanierungZuschuss ⟨2025, 3, 10⟩ none) = some .offen := by decide

/-- Frühjahr 2020: Erwerb am 2. Oktober 2019, sechs Monate enden am 2. April 2020. Am 14. April ist es offen, im Juli zu spät. -/
example :
    ansuchenRechtzeitig ⟨2020, 4, 14⟩ (.erwerb ⟨2019, 10, 2⟩ true) = some .offen ∧
    ansuchenRechtzeitig ⟨2020, 7, 1⟩ (.erwerb ⟨2019, 10, 2⟩ true) = some .nein := by decide

/-- Alte Ansuchen und der Sanierungskredit. -/
example :
    ansuchenRechtzeitig ⟨1999, 12, 31⟩ (.errichtung ⟨2000, 1, 10⟩) = none ∧
    ansuchenRechtzeitig ⟨2001, 8, 1⟩ (.sonstiges ⟨1999, 12, 1⟩) = some .offen ∧
    ansuchenRechtzeitig ⟨2026, 5, 4⟩ .sanierungKredit = some .offen := by decide

/-- Bindung: Nur die Planung der Gesamtanlage in verdichteter Bauweise ist erlaubt. -/
example : bindungSchadet true true true = false ∧ bindungSchadet true true false = true ∧ bindungSchadet true false true = true ∧
    bindungSchadet false false false = false := by decide

example : nachweise true true false = [.einkommensteuerbescheid, .lohnzettel] ∧ nachweise false false true = [.einheitswertbescheid] := by decide

example : einkommenZugrunde 100 200 .nein = some 200 ∧ einkommenZugrunde 100 200 .offen = none ∧ einkommenZugrunde 100 200 .ja = none ∧
    einkommenZugrunde 300 200 .offen = some 300 := by decide

/-- Der allgemeine Satz am Beispiel. -/
example : (200 : Nat) ≤ 200 := einkommen_mindestens_lohnzettel 100 200 200 .nein rfl

example : zeitraumZulaessig .letzteDreiJahre false false true = some true ∧ zeitraumZulaessig .letzteDreiJahre true true true = some false ∧
    zeitraumZulaessig .letzteDreiMonate true true true = some true ∧ zeitraumZulaessig .letzteDreiMonate false false true = none ∧
    zeitraumZulaessig .letzteDreiMonate true false false = some false := by decide

example : zusatzRueckzahlungHoechstens ⟨2026, 1, 1⟩ true true true 10000001 = some (10000001 / 2) ∧
    zusatzRueckzahlungHoechstens ⟨2026, 1, 1⟩ false true true 100 = none ∧ zusatzRueckzahlungHoechstens ⟨2026, 1, 1⟩ true false true 100 = none ∧
    zusatzRueckzahlungHoechstens ⟨2026, 1, 1⟩ true true false 100 = none ∧ zusatzRueckzahlungHoechstens ⟨2012, 6, 30⟩ true true true 100 = none := by
  decide +kernel

example : widerrufMoeglich ⟨2026, 1, 1⟩ false false = some true ∧ widerrufMoeglich ⟨2026, 1, 1⟩ true false = none ∧
    widerrufMoeglich ⟨2026, 1, 1⟩ false true = none ∧ widerrufMoeglich ⟨2012, 6, 30⟩ false false = none ∧
    widerrufMoeglich ⟨2012, 7, 1⟩ false false = some true := by decide

example : verfuegungAusgeschlossen .abtretung = some true ∧ verfuegungAusgeschlossen .vonTodesWegen = none ∧
    bautraegerDarfAuszahlen true false = some false ∧ bautraegerDarfAuszahlen true true = none ∧
    bautraegerDarfAuszahlen false true = none := by decide

example : baubeginnOhneZusicherung ⟨2026, 1, 1⟩ false false = some false ∧ baubeginnOhneZusicherung ⟨2026, 1, 1⟩ false true = some true ∧
    baubeginnOhneZusicherung ⟨2026, 1, 1⟩ true false = some true ∧ baubeginnOhneZusicherung ⟨1996, 9, 30⟩ true true = none := by decide

example : anspruchAufZustimmung true true true = true ∧ anspruchAufZustimmung false true true = false ∧
    anspruchAufZustimmung true false true = false ∧ anspruchAufZustimmung true true false = false := by
  decide

end AustrianLawLean.TirWFG.Ansuchen
