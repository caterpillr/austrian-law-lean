import AustrianLawLean.ArbVG.Belegschaft37
import AustrianLawLean.ArbVG.OrganBildung40
import AustrianLawLean.ArbVG.Versammlung43
import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Organe der Arbeitnehmerschaft und Betriebsversammlungen (§§ 282 bis 291 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 282 (`NOR40232901`), § 283 (`NOR40232902`), § 284 (`NOR40232903`), § 285 (`NOR40232904`), § 286 (`NOR40232905`), § 287 (`NOR40232906`), § 288 (`NOR40232907`), § 289 (`NOR40232908`), § 290 (`NOR40232909`), § 291 (`NOR40232910`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Älteres Recht ist nicht modelliert.

Zitate:
* **§ 282 Abs 2:** „Ausgenommen von Abs. 1 sind bäuerliche Betriebe, sofern sie weniger als fünf ständige Arbeitnehmerinnen und Arbeitnehmer ohne Einrechnung der Arbeitskräfte nach § 2 Abs. 3 beschäftigen.“
* **§ 291 Abs 3:** „Ist bei Beginn der Betriebsversammlung weniger als die Hälfte der stimmberechtigten Arbeitnehmerinnen und Arbeitnehmer anwesend, so ist eine halbe Stunde zuzuwarten.“

## Rechtsprechung

Nicht tragend: Bei gleichem Wortlaut übernimmt das Modell die Rechnung aus den Modulen zum ArbVG. Rechtssätze zu „LAG §N“ (RIS Justiz, abgerufen am 2027-01-01): keine Treffer für §§ 282 bis 291; VwGH und VfGH nicht abgefragt.

## Spannungen

* **Art:** Wortlaut. **Wortlaut:** § 282 Abs 1 verlangt „dauernd mindestens fünf stimmberechtigte“ Arbeitnehmer, § 282 Abs 2 bei bäuerlichen Betrieben „weniger als fünf ständige Arbeitnehmerinnen und Arbeitnehmer“, ohne Stimmberechtigung zu nennen. **Modell:** Beide Zahlen sind getrennte Eingaben.
* **Art:** Wortlaut. **Wortlaut:** § 283 Abs 3 Satz 2 verlangt „die Anwendung des Angestelltengesetzes, des Gutsangestelltengesetzes sowie des Angestelltenkollektivvertrages“. Ob beide Gesetze zugleich vereinbart sein müssen, sagt der Satz nicht klar. **Modell:** Mit beiden Gesetzen Gruppe der Angestellten; mit nur einem `offen`.

## Vergleich mit dem ArbVG

Gleich (Wortlaut, übernommen): Organe je Betrieb und Unternehmen (§ 40 Abs 2 bis 4 ArbVG), Aufgaben (§ 42), Mindestzahl, Sondertermin, Teilversammlungen, Vorsitz, Zeit, Ort, Teilnahme (§§ 43, 44, 46 bis 48), Stimmrecht und Beschlüsse (§ 49).
Abweichend: bäuerliche Betriebe sind unter fünf ständigen Arbeitnehmern ohne Familienarbeitskräfte ausgenommen (§ 282 Abs 2 und 3; im ArbVG keine solche Ausnahme); Heimarbeiter nennt das LAG nicht (§ 40 Abs 1 ArbVG zählt sie für die Mindestzahl nicht mit); bei der Vereinbarung von Angestelltenrecht nennt § 283 Abs 3 auch das Gutsangestelltengesetz (§ 41 Abs 3 ArbVG nennt es nicht); keine Jugendvertretung und keine Konzernvertretung (§ 40 Abs 4a und 5 ArbVG); die Frist der Einberufung rechnet nach dem Europäischen Fristenübereinkommen statt nach § 169 ArbVG.

## Nicht modelliert

* `@nicht-modelliert 20011524/p282/abs7: Verweis auf Abschnitt 24`
* `@nicht-modelliert 20011524/p283/abs1: Zusammensetzung aus den Arbeitnehmern nach § 278`
* `@nicht-modelliert 20011524/p283/abs2: Zusammensetzung nach der Gruppe, die § 283 Abs 3 bestimmt`
* `@nicht-modelliert 20011524/p286/abs1/satz2: Zuständigkeit des Betriebsrats, Eingabe der Teilversammlungsfunktion`
* `@nicht-modelliert 20011524/p287/abs3: Bekanntgabe der Tagesordnung, ohne Rechtsfolge im Gesetz`
* `@nicht-modelliert 20011524/p290/t1/satz4: Mitteilung von Zeit und Tagesordnung, ohne Rechtsfolge im Gesetz`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 282 bis 291 LAG (Organe, bäuerliche Betriebe, Versammlungen) | `lag_baeuerliche_ausnahme`, `lag_gutsangestellte`, `lag_einberufung_frist`

namespace AustrianLawLean.LAG.Versammlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ArbVG
open AustrianLawLean.ArbVG.Versammlung43 (Art Einberufer Lage)

/-- § 282 Abs 3: Ist der Betrieb bäuerlich? Inhaber und im Familienverband lebende Angehörige arbeiten mit, man lebt in der Regel in Hausgemeinschaft mit den Arbeitnehmern, und kein leitender Angestellter führt mit.
    @key 20011524/p282/abs3 -/
def lag_baeuerlich (familieArbeitetMit hausgemeinschaft leitenderAngestellter : Wertung) : Wertung :=
  familieArbeitetMit.und (hausgemeinschaft.und leitenderAngestellter.nicht)

/-- § 282 Abs 1 und 2: Sind Organe zu bilden? Dauernd mindestens fünf stimmberechtigte Arbeitnehmer (ohne ausgeschlossene Familienangehörige); bäuerliche Betriebe nur ab fünf ständigen ohne Familienarbeitskräfte.
    @key 20011524/p282/abs1
    @key 20011524/p282/abs2 -/
def lag_organeZuBilden (dauerndStimmberechtigte : Nat) (baeuerlich : Wertung) (staendigeOhneFamilienarbeitskraefte : Nat) : Wertung :=
  if dauerndStimmberechtigte < 5 then .nein
  else if 5 ≤ staendigeOhneFamilienarbeitskraefte then .ja
  else baeuerlich.nicht

/-- § 282 Abs 4 und 5: Welche Organisation gilt? `arbeiter` und `angestellte` sind die nach Abs 1 zu zählenden Arbeitnehmer je Gruppe.
    @key 20011524/p282/abs4
    @key 20011524/p282/abs4/z1-6
    @key 20011524/p282/abs5
    @key 20011524/p282/abs5/z1-4 -/
def lag_organisation (organeZuBilden : Wertung) (arbeiter angestellte : Nat) (gemeinsamBeschlossen : Wertung) : Betriebsrat.BrOrganisation :=
  match organeZuBilden with
  | .nein => .keineOrgane
  | .offen => .offen
  | .ja =>
    if arbeiter < 5 ∨ angestellte < 5 then .gemeinsamerBetriebsrat
    else match gemeinsamBeschlossen with
      | .ja => .gemeinsamerBetriebsrat
      | .nein => .getrennteBetriebsraete
      | .offen => .offen

/-- § 282 Abs 4 und 5: Die zu bildenden Organe; `none`, solange die Organisation offen ist. -/
def lag_organe (o : Betriebsrat.BrOrganisation) : Option (List OrganBildung40.Organ) := OrganBildung40.betriebsOrgane o

/-- § 282 Abs 6: Sind Unternehmensorgane zu bilden? Bei mehreren Betrieben, die eine wirtschaftliche Einheit bilden und zentral verwaltet werden.
    @key 20011524/p282/abs6
    @key 20011524/p282/abs6/z1-4 -/
def lag_unternehmensOrgane (mehrereBetriebe wirtschaftlicheEinheit zentralVerwaltet : Wertung) : Wertung :=
  OrganBildung40.unternehmensOrgane mehrereBetriebe wirtschaftlicheEinheit zentralVerwaltet

/-- § 283 Abs 3 und 4: Zu welcher Gruppe gehört die Person? `angestelltenrechtVereinbart` heißt hier: Kollektivvertrag, Einstufung und wenigstens eines der beiden Gesetze; `beideGesetze`: Angestelltengesetz und Gutsangestelltengesetz. Kommt es auf die Vereinbarung an und ist nur eines vereinbart, ist die Gruppe offen (`none`).
    @key 20011524/p283/abs3
    @key 20011524/p283/abs4 -/
def lag_gruppe (e : Belegschaft37.Einordnung) (beideGesetze : Bool) : Option Betriebsrat.BrGruppe :=
  let mit := Belegschaft37.gruppe e
  let ohne := Belegschaft37.gruppe { e with angestelltenrechtVereinbart := e.angestelltenrechtVereinbart && beideGesetze }
  if mit = ohne then some mit else none

/-- § 284: Obliegt die Aufgabe dieser Versammlung?
    @key 20011524/p284/abs1
    @key 20011524/p284/abs1/z1-8
    @key 20011524/p284/abs2
    @key 20011524/p284/abs3 -/
def lag_obliegt (v : Belegschaft37.Versammlung) (a : Belegschaft37.Aufgabe) : Bool := Belegschaft37.obliegt v a

/-- § 285 Abs 1: Genug Versammlungen im Jahr (`erstes`, `zweites` Halbjahr)?
    @key 20011524/p285/abs1 -/
def lag_mindestzahlErfuellt (a : Art) (erstes zweites : Nat) : Bool := Versammlung43.arbvgMindestzahlErfuellt a erstes zweites

/-- § 285 Abs 2: Trägt das Verlangen eine Versammlung binnen zwei Wochen?
    @key 20011524/p285/abs2 -/
def lag_sondertermin (a : Art) (stimmberechtigte verlangende mitglieder verlangendeMitglieder : Nat) (einBetriebsrat : Bool) : Bool :=
  Versammlung43.arbvgSondertermin a stimmberechtigte verlangende mitglieder verlangendeMitglieder einBetriebsrat

/-- § 285 Abs 2: Findet die verlangte Versammlung am Tag `am` rechtzeitig statt (binnen zwei Wochen ab dem Verlangen)? -/
def lag_sonderterminRechtzeitig (verlangt am : Datum) : Wertung :=
  Betriebsuebergang.abBis verlangt (verlangt.plusTage 14) am

/-- § 286 Abs 1 Satz 1: Teilversammlungen, wenn die Versammlung nicht oder nur schwer möglich ist und der Betriebsrat sie beschließt.
    @key 20011524/p286/abs1/satz1 -/
def lag_teilversammlung (schwierig : Wertung) (betriebsratBeschliesst : Bool) : Wertung :=
  Versammlung43.arbvgTeilversammlung schwierig betriebsratBeschliesst

/-- § 286 Abs 2: Maßgebend ist die Summe der Stimmen aller Teilversammlungen (Ja, Nein).
    @key 20011524/p286/abs2 -/
def lag_teilStimmen (teile : List (Nat × Nat)) : Nat × Nat := Versammlung43.arbvgTeilStimmen teile

/-- § 287 Abs 1 und 2: Darf diese Person oder Stelle am Tag `heute` einberufen? Die Verbände erst ab dauernd 20 Arbeitnehmern und nach Ablauf von zwei Wochen seit der Aufforderung.
    @key 20011524/p287/abs1
    @key 20011524/p287/abs2
    @key 20011524/p287/abs2/z1-2 -/
def lag_darfEinberufen (a : Art) (l : Lage) (wer : Einberufer) (heute : Datum) : Wertung :=
  if l.besteht && !l.voruebergehendFunktionsunfaehig then
    .ofBool (match wer with
      | .betriebsrat => a != .haupt
      | .betriebsausschuss => a == .haupt
      | _ => false)
  else
    match wer with
    | .aeltesterArbeitnehmer => .ja
    | .arbeitnehmerGruppe n => .ofBool (decide (l.zuWaehlen ≤ n))
    | .berufsvereinigung | .interessenvertretung =>
      if l.dauernd < 20 ∨ l.einberufen then .nein
      else match l.aufgefordert with
        | none => .nein
        | some t => (Elternkarenz.bisZum (t.plusTage 14) heute).nicht
    | _ => .nein

/-- § 288: Wer führt den Vorsitz?
    @key 20011524/p288/t1/satz1
    @key 20011524/p288/t1/satz2 -/
def lag_vorsitz (einberufungNachAbs2 : Bool) (uebertragenAnStimmberechtigten : Option Bool) : Versammlung43.Vorsitz :=
  Versammlung43.arbvgVorsitz einberufungNachAbs2 uebertragenAnStimmberechtigten

/-- § 289 Abs 1 Satz 1 und 2: Besteht Anspruch auf Arbeitsfreistellung?
    @key 20011524/p289/abs1/satz1
    @key 20011524/p289/abs1/satz2 -/
def lag_freistellung (zumutbar : Wertung) (waehrendArbeitszeit : Bool) : Wertung := Versammlung43.arbvgFreistellung zumutbar waehrendArbeitszeit

/-- § 289 Abs 1 Satz 3 und 4: Woraus Entgelt und Fahrtkosten kommen können.
    @key 20011524/p289/abs1/satz3
    @key 20011524/p289/abs1/satz4 -/
def lag_entgeltGrundlage (kollektivvertragRegelt betriebsvereinbarungRegelt : Bool) : Versammlung43.Grundlage :=
  Versammlung43.arbvgEntgeltGrundlage kollektivvertragRegelt betriebsvereinbarungRegelt

/-- § 289 Abs 2: Räume vom Inhaber bei Versammlung im Betrieb, nach Tunlichkeit; außerhalb sagt das Gesetz nichts (`none`).
    @key 20011524/p289/abs2 -/
def lag_raeumeVonInhaber (imBetrieb : Bool) (tunlich : Wertung) : Option Wertung := Versammlung43.arbvgRaeumeVonInhaber imBetrieb tunlich

/-- § 290 Satz 1 bis 3: Nimmt diese Person teil? Nicht öffentlich; Verbände immer, der Inhaber nur auf Einladung.
    @key 20011524/p290/t1/satz1
    @key 20011524/p290/t1/satz2
    @key 20011524/p290/t1/satz3 -/
def lag_teilnahme (g : Versammlung43.Gast) (eingeladen : Bool) : Bool := Versammlung43.arbvgTeilnahme g eingeladen

/-- § 291 Abs 1: Ist die Person stimmberechtigt?
    @key 20011524/p291/abs1 -/
def lag_stimmberechtigt (zugehoerig : Wertung) (alter : Nat) (amVersammlungstagBeschaeftigt : Bool) : Wertung :=
  OrganBildung40.stimmberechtigtInVersammlung zugehoerig alter amVersammlungstagBeschaeftigt

/-- § 291 Abs 2 Satz 1 und Abs 3: Ist die Versammlung beschlussfähig?
    @key 20011524/p291/abs2/satz1
    @key 20011524/p291/abs3 -/
def lag_beschlussfaehig (g : OrganBildung40.Gegenstand) (anwesend stimmberechtigt : Nat) (halbeStundeGewartet : Bool) : Wertung :=
  OrganBildung40.beschlussfaehig g anwesend stimmberechtigt halbeStundeGewartet

/-- § 291 Abs 2 Satz 2 bis 4: Ist der Beschluss angenommen?
    @key 20011524/p291/abs2/satz2
    @key 20011524/p291/abs2/satz3
    @key 20011524/p291/abs2/satz4 -/
def lag_angenommen (g : OrganBildung40.Gegenstand) (dafuer abgegeben wahlberechtigtDerGruppe : Nat) : Wertung :=
  OrganBildung40.angenommen g dafuer abgegeben wahlberechtigtDerGruppe

/-- § 291 Abs 2 Satz 5: Ist geheim abzustimmen?
    @key 20011524/p291/abs2/satz5 -/
def lag_geheim (g : OrganBildung40.Gegenstand) : Bool := OrganBildung40.geheim g

/-! ## Sätze -/

/-- Abweichung: Ein bäuerlicher Betrieb mit weniger als fünf ständigen fremden Arbeitskräften hat keine Organe, auch wenn fünf Stimmberechtigte dauernd beschäftigt sind. -/
theorem lag_baeuerliche_ausnahme :
    lag_organeZuBilden 6 .ja 4 = .nein ∧ lag_organeZuBilden 6 .ja 5 = .ja ∧ lag_organeZuBilden 6 .nein 4 = .ja ∧
    lag_organeZuBilden 6 .offen 4 = .offen ∧ lag_organeZuBilden 5 .offen 5 = .ja ∧ lag_organeZuBilden 4 .nein 9 = .nein ∧
    lag_organeZuBilden 5 .nein 0 = .ja ∧ lag_baeuerlich .ja .ja .nein = .ja ∧ lag_baeuerlich .ja .ja .ja = .nein ∧
    lag_baeuerlich .nein .ja .nein = .nein ∧ lag_baeuerlich .ja .nein .nein = .nein ∧ lag_baeuerlich .ja .offen .nein = .offen := by decide

/-- Organisation: getrennt nur, wenn beide Gruppen für sich fünf erreichen und nicht gemeinsam beschlossen wurde. -/
theorem lag_organisation_gruppen :
    lag_organisation .ja 5 5 .nein = .getrennteBetriebsraete ∧ lag_organisation .ja 4 5 .nein = .gemeinsamerBetriebsrat ∧
    lag_organisation .ja 5 4 .nein = .gemeinsamerBetriebsrat ∧ lag_organisation .ja 9 9 .ja = .gemeinsamerBetriebsrat ∧
    lag_organisation .ja 9 9 .offen = .offen ∧ lag_organisation .nein 9 9 .nein = .keineOrgane ∧
    lag_organisation .offen 9 9 .nein = .offen ∧ (lag_organe .keineOrgane).isSome = true ∧ lag_organe .offen = none ∧
    lag_unternehmensOrgane .ja .ja .ja = .ja ∧ lag_unternehmensOrgane .ja .ja .nein = .nein := by decide

/-- Ist nur eines der beiden Gesetze vereinbart, ist die Gruppe im LAG offen; im ArbVG genügt das Angestelltengesetz. -/
theorem lag_gutsangestellte :
    let e : Belegschaft37.Einordnung := { gesetzlichAngestellt := false, angestelltenrechtVereinbart := true, unwiderruflich := true, lehrling := false, angestelltenAusbildung := false, gewaehltVon := none }
    lag_gruppe e true = some .angestellter ∧ lag_gruppe e false = none ∧ Belegschaft37.gruppe e = .angestellter ∧
    lag_gruppe { e with gesetzlichAngestellt := true } false = some .angestellter ∧ lag_gruppe { e with lehrling := true } true = some .arbeiter ∧
    lag_gruppe { e with unwiderruflich := false } false = some .arbeiter ∧ lag_gruppe { e with gewaehltVon := some .arbeiter } false = some .arbeiter := by decide

/-- Aufgaben, Mindestzahl, Sondertermin, Teilversammlung, Vorsitz, Zeit, Ort und Teilnahme. -/
theorem lag_versammlung_regeln :
    lag_obliegt .gruppen .enthebungMitglied = true ∧ lag_obliegt .betriebs .enthebungMitglied = false ∧
    lag_mindestzahlErfuellt .betrieb 1 0 = false ∧ lag_mindestzahlErfuellt .haupt 1 0 = true ∧
    lag_sondertermin .betrieb 30 11 9 0 false = true ∧ lag_sondertermin .betrieb 30 10 9 0 false = false ∧
    lag_teilversammlung .ja true = .ja ∧ lag_teilversammlung .ja false = .nein ∧ lag_teilStimmen [(3, 1), (2, 5)] = (5, 6) ∧
    lag_vorsitz false none = .vorsitzender ∧ lag_vorsitz true none = .einberufer ∧ lag_freistellung .ja true = .ja ∧
    lag_freistellung .ja false = .nein ∧ lag_entgeltGrundlage false true = .betriebsvereinbarung ∧
    lag_raeumeVonInhaber true .ja = some .ja ∧ lag_raeumeVonInhaber false .ja = none ∧
    lag_teilnahme .betriebsinhaber false = false ∧ lag_teilnahme .berufsvereinigung false = true := by decide

/-- Verbände dürfen erst ab 20 Arbeitnehmern und nach dem Ende der zwei Wochen einberufen. -/
theorem lag_einberufung_frist :
    let l : Lage := { besteht := false, voruebergehendFunktionsunfaehig := false, zuWaehlen := 3, dauernd := 20, aufgefordert := some ⟨2027, 3, 1⟩, einberufen := false }
    lag_darfEinberufen .betrieb l .berufsvereinigung ⟨2027, 3, 15⟩ = .nein ∧
    lag_darfEinberufen .betrieb l .berufsvereinigung ⟨2027, 3, 16⟩ = .ja ∧
    lag_darfEinberufen .betrieb l .interessenvertretung ⟨2027, 3, 1⟩ = .nein ∧
    lag_darfEinberufen .betrieb { l with dauernd := 19 } .berufsvereinigung ⟨2027, 3, 16⟩ = .nein ∧
    lag_darfEinberufen .betrieb { l with einberufen := true } .berufsvereinigung ⟨2027, 3, 16⟩ = .nein ∧
    lag_darfEinberufen .betrieb { l with aufgefordert := none } .berufsvereinigung ⟨2027, 3, 16⟩ = .nein ∧
    lag_darfEinberufen .betrieb l .aeltesterArbeitnehmer ⟨2027, 3, 1⟩ = .ja ∧
    lag_darfEinberufen .betrieb l (.arbeitnehmerGruppe 3) ⟨2027, 3, 1⟩ = .ja ∧
    lag_darfEinberufen .betrieb l (.arbeitnehmerGruppe 2) ⟨2027, 3, 1⟩ = .nein ∧
    lag_darfEinberufen .betrieb l .betriebsrat ⟨2027, 3, 1⟩ = .nein ∧
    lag_darfEinberufen .haupt { l with besteht := true } .betriebsausschuss ⟨2027, 3, 1⟩ = .ja ∧
    lag_darfEinberufen .haupt { l with besteht := true } .betriebsrat ⟨2027, 3, 1⟩ = .nein ∧
    lag_sonderterminRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ lag_sonderterminRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    lag_sonderterminRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel

/-- Stimmrecht und Beschlüsse. -/
theorem lag_beschluesse :
    lag_stimmberechtigt .ja 16 true = .ja ∧ lag_stimmberechtigt .ja 15 true = .nein ∧ lag_beschlussfaehig .umlage 4 10 true = .nein ∧
    lag_beschlussfaehig .sonstiger 4 10 true = .ja ∧ lag_angenommen .enthebungBetriebsrat 2 3 0 = .ja ∧
    lag_angenommen .umlage 2 4 0 = .nein ∧ lag_geheim .enthebungBetriebsrat = true ∧ lag_geheim .umlage = false := by decide

/-- Ein Betriebsrat trägt die Hauptversammlung; Fristende nach zwei Wochen; bei bestehendem Organ beruft kein Arbeitnehmer ein. -/
theorem lag_grenzen_einberufung :
    lag_sondertermin .haupt 30 0 9 0 true = true ∧
    lag_sondertermin .haupt 30 0 9 0 false = false ∧
    lag_sonderterminRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ = .ja ∧
    lag_sonderterminRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 16⟩ = .nein ∧
    (let l : Lage := { besteht := true, voruebergehendFunktionsunfaehig := false, zuWaehlen := 3, dauernd := 30, einberufen := false, aufgefordert := none }
     lag_darfEinberufen .betrieb l .aeltesterArbeitnehmer ⟨2027, 6, 1⟩ = .nein) ∧
    (let l : Lage := { besteht := false, voruebergehendFunktionsunfaehig := false, zuWaehlen := 3, dauernd := 30, einberufen := false, aufgefordert := some ⟨2027, 6, 1⟩ }
     lag_darfEinberufen .betrieb l .berufsvereinigung ⟨2027, 6, 15⟩ = .nein ∧ lag_darfEinberufen .betrieb l .berufsvereinigung ⟨2027, 6, 16⟩ = .ja) := by decide +kernel

end AustrianLawLean.LAG.Versammlung
