import AustrianLawLean.ArbVG.SozialeMitwirkung94
import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Mitwirkung in sozialen Angelegenheiten und Betriebsvereinbarungen (§§ 341 bis 345 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 341 (`NOR40232960`), § 342 (`NOR40232961`), § 343 (`NOR40232962`), § 344 (`NOR40232963`), § 345 (`NOR40264619`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). § 345 Abs 1 Z 29 (Telearbeit) gilt seit 1. Jänner 2025 (§ 430 Abs 14); § 345 Abs 3 in der heutigen Fassung
seit dem Tag nach der Kundmachung von BGBl. I Nr. 110/2024 (§ 430 Abs 14; die RIS-Fassung gilt seit 20. Juli 2024). Für frühere Tage sind Z 29 nicht genannt und die Betriebsgrößen des Abs 3 `offen`.

Zitate:
* **§ 345 Abs 3:** „In Betrieben, in denen dauernd nicht mehr als 35 Arbeitnehmerinnen und Arbeitnehmer beschäftigt werden, ist Abs. 1 Z 9, in Betrieben, in denen dauernd weniger als 20 Arbeitnehmerinnen und Arbeitnehmer beschäftigt werden, auch Abs. 1 Z 6 nicht anzuwenden.“

## Rechtsprechung

RIS Justiz, „LAG §N“, abgerufen am 2027-01-01: keine Treffer für §§ 341 bis 345. VwGH und VfGH nicht abgefragt.

## Spannungen

* **Art:** Wortlaut. **Wortlaut:** § 343 Abs 1 Z 4 verlangt die Zustimmung zu Akkord-, Stück- und Gedinglöhnen nur, „insoweit eine Regelung durch Kollektivvertrag oder Satzung nicht besteht“; Z 5 nennt „Akkord-, Stück- und Gedinglöhne sowie Durchschnittsverdienste“ ohne diesen Vorbehalt. **Modell:** Besteht eine Regelung durch Kollektivvertrag oder Satzung, ist das Ergebnis für diese Löhne `offen`.

## Annahmen

Die vier Wochen der Anfechtung einer Auflösung (§§ 341 Abs 8, 342 Abs 3) werden ab dem Tag der Auflösung gerechnet; der Text nennt den Beginn nicht ausdrücklich.

## Vergleich mit dem ArbVG

Gleich (Wortlaut): § 341 mit § 94, § 342 mit § 95, § 343 Abs 1 Z 1 bis 3 und Abs 2 mit § 96, § 344 mit § 96a, § 345 Abs 2 mit § 97 Abs 2.
Abweichend: § 343 Abs 1 Z 4 nimmt Heimarbeitsentgelte nicht aus und Z 5 (Akkord-, Stück- und Gedinglöhne, Durchschnittsverdienste) fehlt im ArbVG; § 345 Abs 1 hat eigene Ziffern
(Werk- und Dienstwohnungen, im ArbVG nur Werkwohnungen; Z 6 verweist auf § 358 Abs 1 Z 1 bis 7, § 97 Abs 1 Z 4 ArbVG auf § 109 Abs 1 Z 1 bis 6; keine Pensionskassen- und Kollektivversicherungs-Ziffern, Rahmenbedingungen der Abfertigung nach §§ 86 bis 95); die Grenze für Wohnungsrichtlinien ist 35 statt 50 Beschäftigte; keine Regel zu Nachtschwerarbeit.

## Nicht modelliert

* `@nicht-modelliert 20011524/p341/abs4/satz2: Mitteilungszeitpunkt der Beratungen, ohne eigene Rechtsfolge`
* `@nicht-modelliert 20011524/p341/abs4/satz3: Erstreckung auf Förderungen nach dem AMFG`
* `@nicht-modelliert 20011524/p341/abs5: Beteiligungsrecht an behördlichen Besichtigungen, ohne Bedingung`
* `@nicht-modelliert 20011524/p341/abs6/satz1: Teilnahmerecht an der Verwaltung, ohne Bedingung`
* `@nicht-modelliert 20011524/p341/abs6/satz2: Regelung von Art und Umfang durch Betriebsvereinbarung, in `lag_bvSchlichtungsfaehig``
* `@nicht-modelliert 20011524/p342/abs1/satz1: Teilnahmerecht an der Verwaltung, ohne Bedingung`
* `@nicht-modelliert 20011524/p342/abs1/satz2: Regelung durch Betriebsvereinbarung, in `lag_bvSchlichtungsfaehig``
* `@nicht-modelliert 20011524/p342/abs2: Ermächtigung zur Betriebsvereinbarung`
* `@nicht-modelliert 20011524/p341/abs7: Ermächtigung zur Betriebsvereinbarung`
* `@nicht-modelliert 20011524/p341/abs3/satz2: Regelung durch Betriebsvereinbarung möglich`
* `@nicht-modelliert 20011524/p344/abs2/satz2: Verweis auf §§ 132 Abs 2 und 345 Abs 2, gerechnet in `LAG.Betriebsvereinbarung``
* `@nicht-modelliert 20011524/p345/abs1/satz1: Ermächtigung zur Betriebsvereinbarung nach § 129`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 341 bis 345 LAG (Ausbildung, Wohlfahrt, Zustimmung, Betriebsvereinbarungen) | `lag_zustimmung_faelle`, `lag_bvSchlichtung_grenzen`

namespace AustrianLawLean.LAG.SozialeMitwirkung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ArbVG.SozialeMitwirkung94 (Aufloesung)

/-- § 341 Abs 1 bis 3: Über geplante Maßnahmen informieren (1) und über Vorschläge und Anträge beraten (2).
    @key 20011524/p341/abs1
    @key 20011524/p341/abs2/satz1
    @key 20011524/p341/abs2/satz2
    @key 20011524/p341/abs3/satz1
    @key 20011524/p341/abs4/satz1 -/
def lag_ausbildungsBeratung (geplanteMassnahme vorschlagOderAntrag : Bool) : Bool × Bool :=
  ArbVG.SozialeMitwirkung94.ausbildungsBeratung geplanteMassnahme vorschlagOderAntrag

/-- §§ 341 Abs 6 Satz 3, 342 Abs 1 Satz 3: Entscheidet die Schlichtungsstelle? Bei fehlender Einigung auf Antrag eines Streitteils.
    @key 20011524/p341/abs6/satz3
    @key 20011524/p342/abs1/satz3 -/
def lag_schlichtungBeiUneinigkeit (einigung antragEinesStreitteils : Bool) : Bool :=
  ArbVG.SozialeMitwirkung94.schlichtungBeiUneinigkeit einigung antragEinesStreitteils

/-- §§ 341 Abs 8, 342 Abs 3: Ist die Anfechtung der Auflösung in den vier Wochen? -/
def lag_aufloesungAnfechtungRechtzeitig (aufloesung anfechtung : Datum) : Wertung :=
  Betriebsuebergang.abBis aufloesung (aufloesung.plusTage 28) anfechtung

/-- § 342 Abs 3: Anfechtung der Auflösung einer Wohlfahrtseinrichtung.
    @key 20011524/p342/abs3/satz1
    @key 20011524/p342/abs3/z1
    @key 20011524/p342/abs3/z2 -/
def lag_anfechtungWohlfahrt (a : Aufloesung) : Wertung := ArbVG.SozialeMitwirkung94.anfechtungWohlfahrt a

/-- § 341 Abs 8: Anfechtung der Auflösung einer Schulungs- oder Bildungseinrichtung; ein erheblicher Beitrag ist nicht nötig.
    @key 20011524/p341/abs8 -/
def lag_anfechtungSchulung (a : Aufloesung) : Wertung := ArbVG.SozialeMitwirkung94.anfechtungSchulung a

/-- Maßnahmen des § 343 Abs 1. -/
inductive Massnahme343 where
  | disziplinarordnung
  | personalfragebogen (nurPersonUndFachlich : Bool)
  | kontrolle (beruehrtMenschenwuerde : Wertung)
  /-- Leistungsentgelte der Z 4. `akkordStueckGeding`: Akkord-, Stück- oder Gedinglohn (auch in Z 5 genannt), sonst akkordähnliche Prämien und Entgelte. -/
  | leistungsentgelt (akkordStueckGeding kvOderSatzungRegelt : Bool)
  | durchschnittsverdienste
  deriving DecidableEq, Repr

/-- § 343 Abs 1: Bedarf die Maßnahme zu ihrer Rechtswirksamkeit der Zustimmung des Betriebsrates? Zu Z 4 und 5 siehe „Spannungen“.
    @key 20011524/p343/abs1/satz1
    @key 20011524/p343/abs1/z1
    @key 20011524/p343/abs1/z2
    @key 20011524/p343/abs1/z3
    @key 20011524/p343/abs1/z4
    @key 20011524/p343/abs1/z5 -/
def lag_zustimmungErforderlich (m : Massnahme343) : Wertung :=
  match m with
  | .disziplinarordnung => .ja
  | .personalfragebogen nur => .ofBool (!nur)
  | .kontrolle w => w
  | .leistungsentgelt akkord kv => if !kv then .ja else if akkord then .offen else .nein
  | .durchschnittsverdienste => .ja

/-- § 343 Abs 2: Darf die Betriebsvereinbarung jederzeit ohne Frist schriftlich gekündigt werden? Nur ohne Vorschrift über die Geltungsdauer.
    @key 20011524/p343/abs2/satz1
    @nicht-modelliert 20011524/p343/abs2/satz2: Ausschluss des § 132 Abs 3 zweiter Satz -/
def lag_zustimmungsBvKuendbar (geltungsdauerGeregelt schriftlich : Bool) : Bool := !geltungsdauerGeregelt && schriftlich

/-- Maßnahmen des § 344 Abs 1. -/
inductive Massnahme344 where
  | personalDaten (nurAllgemeineAngaben nichtUeberVerpflichtungenHinaus : Bool)
  | beurteilungssystem (nichtGerechtfertigteDaten : Wertung)
  deriving DecidableEq, Repr

/-- § 344 Abs 1: Bedarf die Einführung der Zustimmung? Kein Erfordernis, soweit nur Verpflichtungen aus Gesetz, Kollektivvertrag oder Arbeitsvertrag erfüllt werden.
    @key 20011524/p344/abs1/satz1
    @key 20011524/p344/abs1/z1/satz1
    @key 20011524/p344/abs1/z1/satz2
    @key 20011524/p344/abs1/z2 -/
def lag_zustimmungErsetzbarErforderlich (m : Massnahme344) : Wertung :=
  match m with
  | .personalDaten nurAllgemein nurVerpflichtungen => .ofBool (!nurAllgemein && !nurVerpflichtungen)
  | .beurteilungssystem w => w

/-- § 344 Abs 2 Satz 1 und Abs 3: Kann die Schlichtungsstelle die Zustimmung ersetzen? Ein Recht aus § 343 bleibt unberührt.
    @key 20011524/p344/abs2/satz1
    @key 20011524/p344/abs3 -/
def lag_schlichtungErsetzt (auchNach343Zustimmungspflichtig : Bool) : Wertung :=
  if auchNach343Zustimmungspflichtig then .nein else .ja

/-- § 345 Abs 1 bis 3: Gegenstände, mit denen die Schlichtungsstelle bei fehlender Einigung entscheiden kann (Z 1 bis 8), und Betriebsgrößen.
    Die Konstruktoren stehen in der Reihenfolge der Ziffern 1 bis 29. Bedingungen im Text einzelner Ziffern gelten als erfüllt, etwa bei Z 6 die wesentlichen Nachteile
    (`LAG.Wirtschaftsmitwirkung.lag_sozialplanMoeglich`) und bei Z 18, dass Prämien nicht nur für Einzelne gelten und nicht unter § 343 Abs 1 Z 4 fallen.
    @key 20011524/p345/abs1/z1
    @key 20011524/p345/abs1/z2
    @key 20011524/p345/abs1/z3
    @key 20011524/p345/abs1/z4
    @key 20011524/p345/abs1/z5
    @key 20011524/p345/abs1/z6
    @key 20011524/p345/abs1/z7
    @key 20011524/p345/abs1/z8
    @key 20011524/p345/abs1/z9
    @key 20011524/p345/abs1/z10
    @key 20011524/p345/abs1/z11
    @key 20011524/p345/abs1/z12
    @key 20011524/p345/abs1/z13
    @key 20011524/p345/abs1/z14
    @key 20011524/p345/abs1/z15
    @key 20011524/p345/abs1/z16
    @key 20011524/p345/abs1/z17
    @key 20011524/p345/abs1/z18
    @key 20011524/p345/abs1/z19
    @key 20011524/p345/abs1/z20
    @key 20011524/p345/abs1/z21
    @key 20011524/p345/abs1/z22
    @key 20011524/p345/abs1/z23
    @key 20011524/p345/abs1/z24
    @key 20011524/p345/abs1/z25
    @key 20011524/p345/abs1/z26
    @key 20011524/p345/abs1/z27
    @key 20011524/p345/abs1/z28
    @key 20011524/p345/abs1/z29 -/
inductive Gegenstand where
  | ordnung
  | bvKasse
  | ueberlassung
  | arbeitszeit
  | abrechnung
  | betriebsaenderung
  | teilnahmeVerwaltung
  | betriebseinrichtungen
  | dienstwohnungen
  | unfallverhuetung
  | arbeitsgestaltung
  | urlaub
  | entgeltfortzahlungVersammlung
  | auslagen
  | arbeitszeitVeraenderung
  | vorschlagswesen
  | zuwendungen
  | gewinnbeteiligung
  | sicherungEingebrachterSachen
  | pension
  | ausbildungUndBildung
  | beschwerdewesen
  | krankheitUnfall
  | kuendigungsfristen
  | massnahmen343und344
  | frauenfoerderung
  | zustaendigkeitsbereich
  | abfertigungUebertritt
  | telearbeit
  deriving DecidableEq, Repr

/-- § 345 Abs 1 und 3: Ist zu diesem Gegenstand eine Betriebsvereinbarung vorgesehen? `beschaeftigte`: dauernd Beschäftigte. Dienstwohnungen erst über 35, Betriebsänderung erst ab 20;
    vor dem 20. Juli 2024 sind diese Grenzen `offen`, Z 29 vor 2025 `offen`.
    @key 20011524/p345/abs3 -/
def lag_bvGegenstand (g : Gegenstand) (beschaeftigte : Nat) (tag : Datum) : Wertung :=
  if g == .telearbeit && Datum.lt tag ⟨2025, 1, 1⟩ then .offen
  else if g == .dienstwohnungen || g == .betriebsaenderung then
    if Datum.lt tag ⟨2024, 7, 20⟩ then .offen
    else if g == .dienstwohnungen then .ofBool (decide (35 < beschaeftigte)) else .ofBool (decide (20 ≤ beschaeftigte))
  else .ja

/-- § 345 Abs 2: Gehört der Gegenstand zu den Ziffern 1 bis 8, über die die Schlichtungsstelle entscheiden kann? -/
def lag_bvErzwingbar : Gegenstand → Bool
  | .ordnung | .bvKasse | .ueberlassung | .arbeitszeit | .abrechnung | .betriebsaenderung | .teilnahmeVerwaltung | .betriebseinrichtungen => true
  | _ => false

/-- § 345 Abs 2 und 3: Entscheidet die Schlichtungsstelle auf Antrag? Nur Z 1 bis 8, ohne Einigung und ohne Regelung durch Kollektivvertrag oder Satzung, und Z 6 nicht in Betrieben
    unter 20 Beschäftigten.
    @key 20011524/p345/abs2 -/
def lag_bvSchlichtungsfaehig (g : Gegenstand) (beschaeftigte : Nat) (tag : Datum) (einigung antrag kvOderSatzungRegelt : Bool) : Wertung :=
  (Wertung.ofBool (lag_bvErzwingbar g && !einigung && antrag && !kvOderSatzungRegelt)).und (lag_bvGegenstand g beschaeftigte tag)

/-! ## Sätze -/

/-- Der achtundzwanzigste Tag (Auflösung am Dienstag, 8. Juni 2027). -/
theorem lag_aufloesung_raender :
    lag_aufloesungAnfechtungRechtzeitig ⟨2027, 6, 8⟩ ⟨2027, 7, 6⟩ = .ja ∧
    lag_aufloesungAnfechtungRechtzeitig ⟨2027, 6, 8⟩ ⟨2027, 7, 7⟩ = .nein := by decide +kernel

/-- Zustimmungspflichtige Maßnahmen: anders als nach dem ArbVG auch Durchschnittsverdienste; Akkordlöhne mit Regelung im Kollektivvertrag sind offen. -/
theorem lag_zustimmung_faelle :
    lag_zustimmungErforderlich .disziplinarordnung = .ja ∧ lag_zustimmungErforderlich (.personalfragebogen true) = .nein ∧
    lag_zustimmungErforderlich (.personalfragebogen false) = .ja ∧ lag_zustimmungErforderlich (.kontrolle .offen) = .offen ∧
    lag_zustimmungErforderlich (.leistungsentgelt true true) = .offen ∧ lag_zustimmungErforderlich (.leistungsentgelt true false) = .ja ∧
    lag_zustimmungErforderlich (.leistungsentgelt false true) = .nein ∧ lag_zustimmungErforderlich (.leistungsentgelt false false) = .ja ∧
    lag_zustimmungErforderlich .durchschnittsverdienste = .ja ∧
    lag_zustimmungsBvKuendbar false true = true ∧ lag_zustimmungsBvKuendbar true true = false ∧ lag_zustimmungsBvKuendbar false false = false ∧
    lag_zustimmungErsetzbarErforderlich (.personalDaten false false) = .ja ∧ lag_zustimmungErsetzbarErforderlich (.personalDaten true false) = .nein ∧
    lag_zustimmungErsetzbarErforderlich (.personalDaten false true) = .nein ∧ lag_zustimmungErsetzbarErforderlich (.beurteilungssystem .ja) = .ja ∧
    lag_schlichtungErsetzt false = .ja ∧ lag_schlichtungErsetzt true = .nein ∧
    lag_ausbildungsBeratung true false = (true, false) ∧ lag_schlichtungBeiUneinigkeit false true = true ∧
    lag_schlichtungBeiUneinigkeit true true = false := by decide

/-- Betriebsvereinbarungen: Dienstwohnungen erst über 35 Beschäftigte, Betriebsänderungen ab 20; Schlichtungsstelle nur für Z 1 bis 8. -/
theorem lag_bvSchlichtung_grenzen :
    lag_bvGegenstand .dienstwohnungen 35 ⟨2027, 1, 1⟩ = .nein ∧ lag_bvGegenstand .dienstwohnungen 36 ⟨2027, 1, 1⟩ = .ja ∧
    lag_bvGegenstand .betriebsaenderung 19 ⟨2027, 1, 1⟩ = .nein ∧ lag_bvGegenstand .betriebsaenderung 20 ⟨2027, 1, 1⟩ = .ja ∧
    lag_bvGegenstand .dienstwohnungen 36 ⟨2024, 7, 19⟩ = .offen ∧ lag_bvGegenstand .dienstwohnungen 36 ⟨2024, 7, 20⟩ = .ja ∧
    lag_bvGegenstand .telearbeit 5 ⟨2024, 12, 31⟩ = .offen ∧ lag_bvGegenstand .telearbeit 5 ⟨2025, 1, 1⟩ = .ja ∧
    lag_bvGegenstand .ordnung 5 ⟨2027, 1, 1⟩ = .ja ∧
    lag_bvSchlichtungsfaehig .betriebseinrichtungen 5 ⟨2027, 1, 1⟩ false true false = .ja ∧
    lag_bvSchlichtungsfaehig .dienstwohnungen 36 ⟨2027, 1, 1⟩ false true false = .nein ∧
    lag_bvSchlichtungsfaehig .betriebsaenderung 19 ⟨2027, 1, 1⟩ false true false = .nein ∧
    lag_bvSchlichtungsfaehig .betriebsaenderung 20 ⟨2027, 1, 1⟩ false true false = .ja ∧
    lag_bvSchlichtungsfaehig .arbeitszeit 50 ⟨2027, 1, 1⟩ true true false = .nein ∧ lag_bvSchlichtungsfaehig .arbeitszeit 50 ⟨2027, 1, 1⟩ false false false = .nein ∧
    lag_bvSchlichtungsfaehig .arbeitszeit 50 ⟨2027, 1, 1⟩ false true true = .nein ∧ lag_bvErzwingbar .telearbeit = false ∧ lag_bvErzwingbar .ordnung = true := by decide

/-- Anfechtung der Auflösung: vier Wochen; ohne Betriebsvereinbarung genügt bei Schulungseinrichtungen die Ungerechtfertigtheit. -/
theorem lag_aufloesung_faelle :
    lag_aufloesungAnfechtungRechtzeitig ⟨2027, 6, 7⟩ ⟨2027, 7, 5⟩ = .ja ∧
    lag_aufloesungAnfechtungRechtzeitig ⟨2027, 6, 7⟩ ⟨2027, 7, 6⟩ = .nein ∧
    lag_aufloesungAnfechtungRechtzeitig ⟨2027, 6, 7⟩ ⟨2027, 6, 6⟩ = .offen ∧
    lag_anfechtungSchulung ⟨false, false, .nein, .ja, true⟩ = .ja ∧ lag_anfechtungWohlfahrt ⟨false, false, .nein, .ja, true⟩ = .nein ∧
    lag_anfechtungWohlfahrt ⟨true, true, .nein, .nein, true⟩ = .ja ∧ lag_anfechtungWohlfahrt ⟨true, true, .nein, .nein, false⟩ = .nein := by
  decide +kernel

end AustrianLawLean.LAG.SozialeMitwirkung
