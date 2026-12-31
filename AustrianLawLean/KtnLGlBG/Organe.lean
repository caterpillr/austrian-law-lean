import AustrianLawLean.KtnLGlBG.Entschaedigung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Landes-Gleichbehandlungsgesetz 2022: Kommission, Ruhen und Ende der Ämter, Tätigkeitsberichte (§§ 55, 70, 72)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Fassung vom 29. Dezember 2026 (Gesetzesnummer 20000387). Quellen (RIS, Landesnormen, CC BY 4.0): § 55
(`LKT40015928`), § 70 (`LKT40015943`), § 72 (`LKT40015945`), § 79 (`LKT40015952`).

## Geltungsbeginn

Das Gesetz gilt seit 1. 1. 2022, die COVID-19-Unterbrechung im Frühjahr 2020 berührt daher keine der Fristen; die genannten Paragraphen sind seither unverändert (RIS-Index, keine frühere Fassung). Die
Funktionen mit Datum sagen davor nichts.

## Funktionsdauer

Fünf Jahre nennen § 55 Abs 1 und 2 (Senate), § 58 Abs 2 (Frauen- und Gleichstellungsbeauftragte), § 61 Abs 1 (Leiterin der
Gleichbehandlungsstelle), § 63 Abs 1 (Beauftragte der Statutarstädte) und § 65 (Landeskrankenanstalten).

## Lesarten

* **Berichtsfrist.** „zumindest jedoch alle zwei Jahre“ (§ 72 Abs 1) zählt das Modell vom letzten Bericht an, nicht nach
  Kalenderjahren.

* **Fristende am freien Tag.** Die Fristen binden Organe; ob sie sich verschieben, sagt das Gesetz nicht: zwischen rechnerischem
  und verschobenem Ende `offen`.
* **Funktionsdauer.** Am Jahrestag der Bestellung selbst bleibt offen, ob die Periode noch läuft.
* **Karenzurlaub.** § 70 Abs 1 nennt ihn nicht (anders § 46 Abs 1 Bgld. GADG). Ein Karenzurlaub von mehr als drei Monaten kann
  unter „Urlaubes von mehr als drei Monaten“ fallen: `offen`; ein kürzerer ruht nach dem Wortlaut nicht.
* **Urlaubsdauer** vom ersten bis zum letzten Tag; fehlt der Anfangstag im Zielmonat, ist es um das
  Monatsende herum offen.

## Befunde

* **Erster Bericht bis 1. 1. 2024, ein Feiertag.** § 79 Abs 13 gibt zwei Jahre ab dem 1. 1. 2022: 2. 1. 2024 ist offen.
* **Bestellfrist mit Übergang des Rechts.** Versäumt eine Institution den Monat nach Aufforderung, geht das Bestellrecht auf die
  Landesregierung über, die auf keine Vorschläge Bedacht zu nehmen hat (§ 55 Abs 4).

## Rechtsprechung

Keine Entscheidung bekannt. Eine eigene Abfrage zu diesen Paragraphen gab es nicht; die Abfrage zum Gesetz steht im Kopf von
`KtnLGlBG.Entschaedigung`.

## Nicht modelliert

* Zusammensetzung und Senate (§§ 51 bis 54, § 55 Abs 1, 2, 3, 5 und 6).
* § 70 Abs 3 (Enthebung): Wertung der bestellenden Organe; § 72 Abs 2 Satz 2 bis 4 (Inhalt) und Abs 3 bis 6.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55, 70, 72 Kärntner Landes-Gleichbehandlungsgesetz 2022 (Bestellrecht, Ruhen und Ende der Ämter, Berichte) | `bestellrecht_bleibt_wer_rechtzeitig_bestellt`, `karenz_bis_drei_monate_ruht_nicht`

set_option autoImplicit false

namespace AustrianLawLean.KtnLGlBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- § 55 Abs 1 und 2: Funktionsdauer der Senate in Jahren.
@key 20000387/p55/abs1
@key 20000387/p55/abs2 -/
def periodeKommissionKtn : Nat := 5

/-- § 55 Abs 4: Ist das Bestellungsrecht am `heute` auf die Landesregierung übergegangen? Ja, wenn die Institutionen nicht
innerhalb eines Monats nach Aufforderung vollständig bestellt haben. `bestelltAm` ist der Tag der vollständigen Bestellung
(`none`: nicht oder nicht in vollem Umfang); ein Tag nach `heute` zählt noch nicht. Eine verspätete Bestellung holt den Übergang
nicht zurück.
@key 20000387/p55/abs4/satz1 -/
def rechtGehtUeberKtn (aufforderung heute : Datum) (bestelltAm : Option Datum) : Option Wertung :=
  if Datum.lt aufforderung geltungsbeginn then none
  else
    let stand := match bestelltAm with
      | some d => if Datum.le d heute then d else heute
      | none => heute
    some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate aufforderung 1) stand).nicht

example : rechtGehtUeberKtn ⟨2027, 1, 7⟩ ⟨2027, 2, 7⟩ none = some .nein := by decide +kernel
example : rechtGehtUeberKtn ⟨2027, 1, 7⟩ ⟨2027, 2, 8⟩ none = some .offen := by decide +kernel
example : rechtGehtUeberKtn ⟨2027, 1, 7⟩ ⟨2027, 2, 9⟩ none = some .ja := by decide +kernel
example : rechtGehtUeberKtn ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ none = some .ja := by decide +kernel
example : rechtGehtUeberKtn ⟨2027, 1, 7⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 2, 1⟩) = some .nein := by decide +kernel
example : rechtGehtUeberKtn ⟨2027, 1, 7⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 1⟩) = some .ja := by decide +kernel
example : rechtGehtUeberKtn ⟨2027, 1, 7⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 4, 1⟩) = some .ja := by decide +kernel
example : rechtGehtUeberKtn ⟨2021, 12, 31⟩ ⟨2027, 3, 1⟩ none = none := by decide +kernel

/-- **Satz:** Wer innerhalb der Monatsfrist vollständig bestellt hat, verliert das Recht an keinem späteren Tag. -/
theorem bestellrecht_bleibt_wer_rechtzeitig_bestellt (a h d : Datum) (ha : Datum.lt a geltungsbeginn = false)
    (hd : Datum.le d h = true) (hr : rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate a 1) d = .ja) :
    rechtGehtUeberKtn a h (some d) = some .nein := by
  simp [rechtGehtUeberKtn, ha, hd, hr, Wertung.nicht]

example : rechtGehtUeberKtn ⟨2027, 1, 7⟩ ⟨2029, 1, 1⟩ (some ⟨2027, 2, 1⟩) = some .nein :=
  bestellrecht_bleibt_wer_rechtzeitig_bestellt _ _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- § 70 Abs 1: die Gründe des Ruhens; der Karenzurlaub ist dort nicht genannt. -/
inductive RuhensgrundKtn where
  | disziplinarverfahren
  | suspendierung
  | ausserdienststellung
  | urlaub (erster letzter : Datum)
  | karenzurlaub (erster letzter : Datum)
  | praesenzAusbildungOderZivildienst

/-- Mehr als drei Monate vom ersten bis zum letzten Tag; fehlt der Anfangstag im Zielmonat, um das Monatsende herum offen. -/
def laengerAlsDreiMonateKtn (erster letzter : Datum) : Wertung :=
  if Datum.lt letzter erster then .nein
  else
    let m := Datum.plusMonate erster 3
    if erster.tag ≤ m.tag then Wertung.ofBool (Datum.le m letzter)
    else if Datum.lt (Datum.plusTage letzter 1) m then .nein
    else if Datum.lt m letzter then .ja
    else .offen

/-- § 70 Abs 1: Ruht die Funktion während dieses Grundes? Beim Karenzurlaub über drei Monate ist es offen, ob er ein „Urlaub“ im
Sinn der lit c ist; ein kürzerer fällt unter keinen Grund.
@key 20000387/p70/abs1 -/
def ruhtKtn : RuhensgrundKtn → Wertung
  | .disziplinarverfahren => .ja
  | .suspendierung => .ja
  | .ausserdienststellung => .ja
  | .urlaub a b => laengerAlsDreiMonateKtn a b
  | .karenzurlaub a b => (laengerAlsDreiMonateKtn a b).und .offen
  | .praesenzAusbildungOderZivildienst => .ja

example : ruhtKtn (.urlaub ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩) = .nein ∧ ruhtKtn (.urlaub ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩) = .ja := by
  decide +kernel
example : ruhtKtn (.karenzurlaub ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩) = .offen := by decide +kernel
example : ruhtKtn .disziplinarverfahren = .ja ∧ ruhtKtn .praesenzAusbildungOderZivildienst = .ja := by decide

/-- **Satz:** Ein Karenzurlaub, der nicht länger als drei Monate dauert, ruht in Kärnten nach keinem der Gründe. -/
theorem karenz_bis_drei_monate_ruht_nicht (a b : Datum) (h : laengerAlsDreiMonateKtn a b = .nein) :
    ruhtKtn (.karenzurlaub a b) = .nein := by
  show (laengerAlsDreiMonateKtn a b).und .offen = .nein
  rw [h]
  rfl

example : ruhtKtn (.karenzurlaub ⟨2027, 1, 1⟩ ⟨2027, 2, 28⟩) = .nein :=
  karenz_bis_drei_monate_ruht_nicht _ _ (by decide +kernel)

/-- § 70 Abs 2 und 4: Ist die Person nach Ablauf der Funktionsdauer noch im Amt? Ohne Nachfolge bleibt sie. Scheidet sie aus einem
anderen Grund aus, gilt Abs 2; das fragt diese Funktion nicht. `restEnde` ist bei Bestellung für den Rest der Funktionsdauer
(Abs 4 Satz 2) deren Ende.
@key 20000387/p70/abs4/satz1 -/
def imAmtKtn (bestellt heute : Datum) (nachfolgeBestellt : Bool) (restEnde : Option Datum := none) : Option Wertung :=
  let ablauf := restEnde.getD (Datum.plusJahre bestellt periodeKommissionKtn)
  if Datum.lt bestellt geltungsbeginn || Datum.lt heute bestellt then none
  else if !nachfolgeBestellt then some .ja
  else if Datum.lt heute ablauf then some .ja
  else if heute = ablauf then some .offen
  else some .nein

example : imAmtKtn ⟨2022, 3, 1⟩ ⟨2027, 2, 28⟩ true = some .ja := by decide +kernel
example : imAmtKtn ⟨2022, 3, 1⟩ ⟨2027, 3, 1⟩ true = some .offen := by decide +kernel
example : imAmtKtn ⟨2022, 3, 1⟩ ⟨2027, 3, 2⟩ true = some .nein := by decide +kernel
example : imAmtKtn ⟨2022, 3, 1⟩ ⟨2027, 3, 2⟩ false = some .ja := by decide +kernel
example : imAmtKtn ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ true (some ⟨2027, 3, 1⟩) = some .nein := by decide +kernel
example : imAmtKtn ⟨2021, 12, 31⟩ ⟨2027, 3, 2⟩ false = none := by decide +kernel

/-- § 72 Abs 1: Die Berichte sind „bei Bedarf, zumindest jedoch alle zwei Jahre“ zu erstatten. Ist am `tag` seit dem `letzter`
Bericht die Zweijahresfrist eingehalten? `ja`/`offen`/`nein`. Einen Bericht vor Ablauf kann der Bedarf verlangen.
@key 20000387/p72/abs1 -/
def naechsterBerichtRechtzeitigKtn (letzter tag : Datum) : Option Wertung :=
  if Datum.lt letzter geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzter 2) tag)

example : naechsterBerichtRechtzeitigKtn ⟨2025, 3, 10⟩ ⟨2027, 3, 10⟩ = some .ja := by decide +kernel
example : naechsterBerichtRechtzeitigKtn ⟨2025, 3, 10⟩ ⟨2027, 3, 11⟩ = some .nein := by decide +kernel
example : naechsterBerichtRechtzeitigKtn ⟨2025, 5, 2⟩ ⟨2027, 5, 3⟩ = some .offen := by decide +kernel
example : naechsterBerichtRechtzeitigKtn ⟨2021, 12, 31⟩ ⟨2023, 1, 1⟩ = none := by decide +kernel

/-- § 79 Abs 13: Der erste Tätigkeitsbericht ist spätestens zwei Jahre nach dem Inkrafttreten zu erstellen.
@key 20000387/p79/abs13 -/
def ersterBerichtRechtzeitigKtn (tag : Datum) : Option Wertung :=
  if Datum.lt tag geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre geltungsbeginn 2) tag)

example : ersterBerichtRechtzeitigKtn ⟨2024, 1, 1⟩ = some .ja := by decide +kernel
example : ersterBerichtRechtzeitigKtn ⟨2024, 1, 2⟩ = some .offen := by decide +kernel
example : ersterBerichtRechtzeitigKtn ⟨2024, 1, 3⟩ = some .nein := by decide +kernel

/-- § 72 Abs 2 Satz 1: Die Landesregierung hat die Berichte binnen drei Monaten dem Landtag vorzulegen.
@key 20000387/p72/abs2/satz1 -/
def vorlageRechtzeitigKtn (eingelangt vorgelegt : Datum) : Option Wertung :=
  if Datum.lt eingelangt geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate eingelangt 3) vorgelegt)

example : vorlageRechtzeitigKtn ⟨2027, 1, 11⟩ ⟨2027, 4, 11⟩ = some .ja := by decide +kernel
example : vorlageRechtzeitigKtn ⟨2027, 1, 11⟩ ⟨2027, 4, 12⟩ = some .offen := by decide +kernel
example : vorlageRechtzeitigKtn ⟨2027, 1, 11⟩ ⟨2027, 4, 13⟩ = some .nein := by decide +kernel
example : vorlageRechtzeitigKtn ⟨2021, 1, 11⟩ ⟨2027, 4, 13⟩ = none := by decide +kernel

/-!
@nicht-modelliert 20000387/p79/abs1: Fortführung der früheren Kommission; Organisationsrecht des Übergangs.
@nicht-modelliert 20000387/p79/abs2: Neubestellung der Mitglieder binnen drei Monaten; die Frist lief 2022 ab und ist nicht gebaut.
@nicht-modelliert 20000387/p79/abs3: Übergang anhängiger Verfahren.
@nicht-modelliert 20000387/p79/abs4: Überleitung des früheren Referats.
@nicht-modelliert 20000387/p79/abs5: Verbleib der bisherigen Leiterin im Amt. Die einmalige Frist von drei Monaten zur Neubestellung (2022 abgelaufen) ist nicht gebaut.
@nicht-modelliert 20000387/p79/abs6: Überleitung der Antidiskriminierungsstelle.
@nicht-modelliert 20000387/p79/abs7: Verbleib der bisherigen Leiterin und ihrer Stellvertretung im Amt. Die einmalige Frist von drei Monaten zur Neubestellung (2022 abgelaufen) ist nicht gebaut.
@nicht-modelliert 20000387/p79/abs8: Verbleib der bisherigen Beauftragten der Statutarstädte. Die einmalige Frist von drei Monaten zur Neubestellung (2022 abgelaufen) ist nicht gebaut.
@nicht-modelliert 20000387/p79/abs9: Verbleib der bisherigen Beauftragten der Landeskrankenanstalten. Die einmalige Frist von drei Monaten zur Neubestellung (2022 abgelaufen) ist nicht gebaut.
@nicht-modelliert 20000387/p79/abs10: Ende der Funktionen der Kontaktfrauen und der Arbeitsgruppe.
@nicht-modelliert 20000387/p79/abs11: Ende der Funktionen der Beauftragten für Landeslehrer.
@nicht-modelliert 20000387/p79/abs12: erster Bericht zur Barrierefreiheit (§§ 47 bis 49), nicht Teil dieses Moduls.
@nicht-modelliert 20000387/p79/abs14: altes Recht für Ausschreibungen nach § 12 Abs 2; § 12 ist hier nicht modelliert.
@nicht-modelliert 20000387/p55/abs3: Ersatzmitglieder.
@nicht-modelliert 20000387/p55/abs4/satz2: keine Bindung an Vorschläge, Folge des Übergangs.
@nicht-modelliert 20000387/p55/abs5: Wiederbestellung.
@nicht-modelliert 20000387/p55/abs6: Vorsitz.
@nicht-modelliert 20000387/p70/abs2: Endgründe ohne Rechenregel.
@nicht-modelliert 20000387/p70/abs3: Enthebung; Wertung der bestellenden Organe.
@nicht-modelliert 20000387/p70/abs4/satz2: Pflicht zur Nachbestellung; das Ende der Restperiode ist in `imAmtKtn` eine Eingabe.
@nicht-modelliert 20000387/p72/abs2/satz2-4: Anschluss, Begründung, Anonymisierung.
@nicht-modelliert 20000387/p72/abs3: Veröffentlichung.
@nicht-modelliert 20000387/p72/abs4: Berichte der Statutarstädte mit derselben Frist.
@nicht-modelliert 20000387/p72/abs5: Veröffentlichung.
@nicht-modelliert 20000387/p72/abs6: sinngemäße Geltung für die Landeskrankenanstalten.
-/

end AustrianLawLean.KtnLGlBG
