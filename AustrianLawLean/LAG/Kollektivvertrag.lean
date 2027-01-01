import AustrianLawLean.ArbVG.KollektivvertragBegriff1
import AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8
import AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4

/-!
# Landarbeitsgesetz 2021: Kollektivvertrag, Fähigkeit und Angehörigkeit (§§ 117 bis 121 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 117 (`NOR40232736`), § 118 (`NOR40232737`), § 119 (`NOR40232738`), § 120 (`NOR40232739`), § 121 (`NOR40232740`). Ergänzend: § 430 (`NOR40280861`).

Zitate:
* **§ 117 Abs 3 Satz 2 LAG:** „Sondervereinbarungen sind, sofern sie der Kollektivvertrag nicht ausschließt, nur gültig, soweit sie für die Arbeitnehmerinnen und Arbeitnehmer günstiger sind oder Angelegenheiten betreffen, die im Kollektivvertrag nicht geregelt sind.“
* **§ 119 LAG:** „[…] so verliert die in Betracht kommende gesetzliche Interessenvertretung hinsichtlich der Mitglieder der Berufsvereinigung die Kollektivvertragsfähigkeit für die Dauer der Geltung und für den Geltungsbereich des von der Berufsvereinigung abgeschlossenen Kollektivvertrages.“
* **§ 121 Z 1 und 2 LAG** (gekürzt): kollektivvertragsangehörig sind Mitglieder der beteiligten Körperschaften bei Abschluss oder später und die Arbeitgeber, auf die der Betrieb oder ein Teil übergeht.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS (Justiz), Abfragen „LAG §N“ zu den Paragraphen dieses Moduls am 1. Jänner 2027: Treffer nur zu § 117 (RS0052678, Betriebsratsmandat beim Untergang des Betriebs, 1956) und § 120 (RS0052850, Pfändbarkeit beim Betriebsratsfonds, 1955). Beide betreffen den Gegenstand dieser Bestimmungen nicht und stammen aus einem früheren Gesetz. Das heißt nur, dass unter dieser Norm nichts anderes verzeichnet ist; VwGH und VfGH wurden nicht abgefragt. Zu den §§ 117 bis 121 LAG wurde keine Rechtsprechung eingearbeitet. Das LAG gilt seit 1. Juli 2021; zu den gleich lautenden Bestimmungen des ArbVG siehe die Module `ArbVG.KollektivvertragBegriff1` und `ArbVG.Kollektivvertragsangehoerigkeit8`. Die dortigen Rechtssätze sind Entscheidungen zum ArbVG und nicht zum LAG.

## Vergleich mit dem ArbVG

§ 117 Abs 1, 3 und 4 LAG lauten wie §§ 2 Abs 1 und 3 ArbVG; die Prüfungen sind daraus definiert. § 117 Abs 2 Z 4 und 5 verweisen statt auf § 97 ArbVG auf § 345 Abs 1 Z 6 und 11 LAG; der Katalog selbst ist gleich gebaut und wird mit `ArbVG.KollektivvertragBegriff1.regelbar` geprüft. § 118 hat keine kollektivvertragsfähigen Vereine (§ 4 Abs 3 ArbVG); die Zuerkennung liegt bei der Obereinigungskommission. § 121 kennt die Z 3 des § 8 ArbVG (verbundenes Gewerbe) nicht (`lag_angehoerigkeit_ohne_gewerbeverbund`).

## Annahmen und Lesarten

1. Ob eine Körperschaft „zuständig“, „unabhängig“, ein Bereich „größer“, eine Bedeutung „maßgeblich“ und eine Vereinbarung „günstiger“ ist, sind Wertungen.
2. § 117 Abs 5 und § 118 Abs 4 (Bestand alter Verträge, Satzungen und Zuerkennungen) sind Übergangsrecht ohne Rechengröße.
3. § 430 Abs 19: Die am 1. Jänner 2026 bestehende Kollektivvertragsfähigkeit erstreckt sich auf die freien Dienstverhältnisse nach § 3 Abs 2; vorher ist die Antwort `nein`, und wer die Fähigkeit erst danach erlangt, ist nicht geregelt (`offen`) (`ArbVG.Kollektivvertragsfaehigkeit4.erstrecktAufFreie` rechnet das für das ArbVG gleich gebaut).

## Nicht modelliert

* `@nicht-modelliert 20011524/p117/abs5: Bestand der beim Inkrafttreten geltenden Verträge und Satzungen, Übergangsrecht ohne Rechengröße`
* `@nicht-modelliert 20011524/p118/abs2/satz2: Verlautbarung und Mitteilung der Entscheidung, Behördenpflicht`
* `@nicht-modelliert 20011524/p118/abs2/satz3: Kosten der Verlautbarung trägt die Berufsvereinigung`
* `@nicht-modelliert 20011524/p118/abs4: früher zuerkannte Fähigkeit bleibt bis zur Aberkennung, mit `lag_status` abgebildet`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 117 bis 121 LAG (Kollektivvertrag, Günstigkeit, Fähigkeit, Vorrang, Angehörigkeit) | `lag_angehoerigkeit_ohne_gewerbeverbund`, `lag_sondervereinbarung_grenzen`, `lag_faehigkeit_grenzen`

namespace AustrianLawLean.LAG.Kollektivvertrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ArbVG.KollektivvertragBegriff1 (Gegenstand)
open AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8 (Bereich ArbeitgeberGrund)

/-! ### § 117: Begriff und Inhalt -/

/-- § 117 Abs 1 LAG: schriftliche Vereinbarung zwischen kollektivvertragsfähigen Körperschaften beider Seiten.
    @key 20011524/p117/abs1 -/
def lag_istKollektivvertrag (arbeitgeberseiteFaehig arbeitnehmerseiteFaehig : Wertung) (schriftlich : Bool) : Wertung :=
  AustrianLawLean.ArbVG.KollektivvertragBegriff1.istKollektivvertrag arbeitgeberseiteFaehig arbeitnehmerseiteFaehig schriftlich

/-- § 117 Abs 2 Z 1 bis 7 LAG: Darf der Kollektivvertrag das regeln? Z 4 und 5 meinen die Maßnahmen des § 345 Abs 1 Z 6 und 11 LAG.
    @key 20011524/p117/abs2/satz1
    @key 20011524/p117/abs2/z1
    @key 20011524/p117/abs2/z2
    @key 20011524/p117/abs2/z3
    @key 20011524/p117/abs2/z4
    @key 20011524/p117/abs2/z5
    @key 20011524/p117/abs2/z6
    @key 20011524/p117/abs2/z7 -/
def lag_kvRegelbar (g : Gegenstand) : Wertung := AustrianLawLean.ArbVG.KollektivvertragBegriff1.regelbar g

/-- § 117 Abs 3 LAG: Gilt eine Abrede in Betriebsvereinbarung oder Arbeitsvertrag neben dem Kollektivvertrag?
    @key 20011524/p117/abs3/satz1
    @key 20011524/p117/abs3/satz2 -/
def lag_sondervereinbarung (regeltArbeitsverhaeltnis kvSchliesstAus : Bool) (guenstiger geregelt : Wertung) : Wertung :=
  AustrianLawLean.ArbVG.KollektivvertragBegriff1.sondervereinbarungGueltig regeltArbeitsverhaeltnis kvSchliesstAus guenstiger geregelt

/-- § 117 Abs 4 LAG: Zusammengefasst werden nur Bestimmungen in rechtlichem und sachlichem Zusammenhang.
    Die Mutation, die die beiden Argumente vertauscht, bleibt ohne Wirkung: Beide Wertungen stehen gleichrangig nebeneinander (`und` ist vertauschbar).
    @key 20011524/p117/abs4 -/
def lag_gemeinsamZuVergleichen (rechtlich sachlich : Wertung) : Wertung :=
  AustrianLawLean.ArbVG.KollektivvertragBegriff1.gemeinsamZuVergleichen rechtlich sachlich

/-! ### §§ 118 bis 120: Kollektivvertragsfähigkeit -/

/-- § 118 Abs 1 Z 1 LAG: gesetzliche Interessenvertretungen, die zuständig und voneinander unabhängig sind.
    @key 20011524/p118/abs1/satz1
    @key 20011524/p118/abs1/z1 -/
def lag_gesetzlicheFaehig (zustaendig unabhaengig : Wertung) : Wertung := .und zustaendig unabhaengig

/-- § 118 Abs 1 Z 2 lit a bis d LAG: freiwillige Berufsvereinigung mit Aufgabe in den Statuten, größerem Bereich, maßgeblicher Bedeutung und Unabhängigkeit.
    @key 20011524/p118/abs1/z2/satz1
    @key 20011524/p118/abs1/z2/lita
    @key 20011524/p118/abs1/z2/litb
    @key 20011524/p118/abs1/z2/litc
    @key 20011524/p118/abs1/z2/litd -/
def lag_berufsvereinigung (freiwillig : Bool) (statutenaufgabe groessererBereich wirtschaftlicheBedeutung unabhaengig : Wertung) : Wertung :=
  AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4.voraussetzungen42
    ⟨freiwillig, statutenaufgabe, groessererBereich, wirtschaftlicheBedeutung, unabhaengig⟩

/-- Stand der Fähigkeit einer Berufsvereinigung. -/
inductive Status where
  | faehig
  | zuerkennungNoetig
  | nichtFaehig
  | offen
  deriving DecidableEq, Repr

/-- § 118 Abs 2 und 4 LAG: Die Fähigkeit der Berufsvereinigung entsteht durch Zuerkennung der Obereinigungskommission; eine zuerkannte (auch vor dem Inkrafttreten) bleibt bis zur Aberkennung.
    @key 20011524/p118/abs2/satz1 -/
def lag_status (zuerkannt : Bool) (voraussetzungen : Wertung) : Status :=
  if zuerkannt then .faehig else
  match voraussetzungen with
  | .ja => .zuerkennungNoetig
  | .nein => .nichtFaehig
  | .offen => .offen

/-- § 118 Abs 3 LAG: Ist die Fähigkeit abzuerkennen? Ja, wenn festgestellt ist, dass die Voraussetzungen fehlen; die Obereinigungskommission handelt von Amts wegen oder auf Antrag einer Berufsvereinigung.
    @key 20011524/p118/abs3 -/
def lag_aberkennungsPflicht (voraussetzungenGegeben : Wertung) : Wertung := .nicht voraussetzungenGegeben

/-- § 119 LAG: Verliert die gesetzliche Interessenvertretung hinsichtlich der Mitglieder ihre Fähigkeit? Nur wenn der Vereinigung die Fähigkeit zuerkannt ist, sie einen Kollektivvertrag geschlossen hat und der Fall in dessen Geltungsbereich und Dauer liegt.
    @key 20011524/p119/t1 -/
def lag_vorrang (zuerkannt abgeschlossen imGeltungsbereichUndDauer istMitglied : Bool) : Bool :=
  zuerkannt && abgeschlossen && imGeltungsbereichUndDauer && istMitglied

/-- § 120 LAG: Die öffentlich-rechtliche Körperschaft ist selbst kollektivvertragsfähig, wenn das Arbeitsverhältnis dem Abschnitt 13 unterliegt und die Körperschaft (samt Betrieb, Anstalt, Fonds) keiner fähigen Vereinigung oder Interessenvertretung angehört.
    @key 20011524/p120/t1 -/
def lag_koerperschaftFaehig (unterliegtAbschnitt13 angehoertFaehiger : Wertung) : Wertung :=
  AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4.juristischePersonFaehig unterliegtAbschnitt13 angehoertFaehiger

/-! ### § 121: Angehörigkeit -/

/-- § 121 Z 1 LAG: Arbeitnehmerinnen und Arbeitnehmer im Bereich, die bei Abschluss Mitglied waren oder es werden.
    @key 20011524/p121/t1/satz1
    @key 20011524/p121/z1 -/
def lag_arbeitnehmerAngehoerig (kvBestimmtAnderes : Bool) (b : Bereich) (mitglied : Bool) : Wertung :=
  AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8.arbeitnehmerAngehoerig kvBestimmtAnderes b mitglied

/-- § 121 Z 1 und 2 LAG: Arbeitgeberin oder Arbeitgeber im Bereich, Mitglied oder Übernehmer des Betriebs (oder eines Teils) eines Mitglieds. Anders als § 8 Z 3 ArbVG gibt es keinen Grund aus dem verbundenen Gewerbe.
    @key 20011524/p121/z2 -/
def lag_arbeitgeberAngehoerig (kvBestimmtAnderes : Bool) (b : Bereich) (mitglied uebernahm : Bool) : Wertung :=
  if kvBestimmtAnderes then .offen else .und b.erfasst (.ofBool (mitglied || uebernahm))

/-! ## Sätze -/

/-- Wer nur im verbundenen Gewerbe fachübergreifend leistet, ist nach § 8 Z 3 ArbVG angehörig, nach § 121 LAG nicht; Mitgliedschaft oder Betriebsübernahme genügen. -/
theorem lag_angehoerigkeit_ohne_gewerbeverbund :
    AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8.arbeitgeberAngehoerig false ⟨.ja, .ja, .ja⟩ ⟨false, false, true, false⟩ = .ja ∧
    lag_arbeitgeberAngehoerig false ⟨.ja, .ja, .ja⟩ false false = .nein ∧ lag_arbeitgeberAngehoerig false ⟨.ja, .ja, .ja⟩ true false = .ja ∧
    lag_arbeitgeberAngehoerig false ⟨.ja, .ja, .ja⟩ false true = .ja ∧ lag_arbeitgeberAngehoerig false ⟨.nein, .ja, .ja⟩ true true = .nein ∧
    lag_arbeitgeberAngehoerig true ⟨.ja, .ja, .ja⟩ true true = .offen ∧ lag_arbeitnehmerAngehoerig false ⟨.ja, .ja, .ja⟩ true = .ja ∧
    lag_arbeitnehmerAngehoerig false ⟨.ja, .ja, .ja⟩ false = .nein := by decide

/-- Eine ungünstigere geregelte Abrede gilt nicht, eine günstigere gilt, eine Lücke im Kollektivvertrag darf die Abrede füllen. Schließt der Kollektivvertrag Sondervereinbarungen aus, ist eine geregelte unwirksam. -/
theorem lag_sondervereinbarung_grenzen :
    lag_sondervereinbarung true false .nein .ja = .nein ∧ lag_sondervereinbarung true false .ja .ja = .ja ∧
    lag_sondervereinbarung true false .nein .nein = .ja ∧ lag_sondervereinbarung true true .ja .ja = .nein ∧
    lag_sondervereinbarung false false .ja .ja = .offen ∧ lag_gemeinsamZuVergleichen .ja .nein = .nein ∧
    lag_gemeinsamZuVergleichen .ja .ja = .ja := by decide

/-- Alle Voraussetzungen der Berufsvereinigung sind kumulativ; die gesetzliche Vertretung braucht Zuständigkeit und Unabhängigkeit; Vorrang braucht Zuerkennung, Abschluss, Bereich und Mitgliedschaft. -/
theorem lag_faehigkeit_grenzen :
    lag_berufsvereinigung true .ja .ja .ja .ja = .ja ∧ lag_berufsvereinigung true .ja .ja .nein .ja = .nein ∧
    lag_berufsvereinigung false .ja .ja .ja .ja = .nein ∧ lag_berufsvereinigung true .ja .offen .ja .ja = .offen ∧
    lag_gesetzlicheFaehig .ja .ja = .ja ∧ lag_gesetzlicheFaehig .ja .nein = .nein ∧ lag_status true .nein = .faehig ∧
    lag_status false .ja = .zuerkennungNoetig ∧ lag_status false .nein = .nichtFaehig ∧ lag_status false .offen = .offen ∧
    lag_aberkennungsPflicht .nein = .ja ∧ lag_aberkennungsPflicht .ja = .nein ∧ lag_aberkennungsPflicht .offen = .offen ∧
    lag_vorrang true true true true = true ∧ lag_vorrang false true true true = false ∧ lag_vorrang true false true true = false ∧
    lag_vorrang true true false true = false ∧ lag_vorrang true true true false = false ∧
    lag_koerperschaftFaehig .ja .nein = .ja ∧ lag_koerperschaftFaehig .ja .ja = .nein ∧ lag_koerperschaftFaehig .nein .nein = .nein := by decide

/-- Der Katalog und die Form: Z 2 braucht die Typizität, Z 7 die gesetzliche Übertragung, ohne Schriftform kein Vertrag. -/
theorem lag_kv_begriff_grenzen :
    lag_istKollektivvertrag .ja .ja true = .ja ∧ lag_istKollektivvertrag .ja .ja false = .nein ∧ lag_istKollektivvertrag .nein .ja true = .nein ∧
    lag_kvRegelbar .sonstiges = .nein ∧ lag_kvRegelbar (.gesetzlichUebertragen true) = .ja ∧ lag_kvRegelbar .parteienbeziehung = .ja ∧
    lag_kvRegelbar (.rechtePflichten .offen) = .offen := by decide

/-- § 430 Abs 19 Satz 2: Erstreckt sich die Kollektivvertragsfähigkeit auf freie Dienstverhältnisse nach § 3 Abs 2? Wer sie am 1. Jänner 2026 hatte, seither ja; vorher nein; wer sie erst danach erlangt, ist nicht geregelt (`offen`). Gerechnet wie im ArbVG, dessen § 272 Abs 40 gleich gebaut ist.
    @key 20011524/p430/abs19/satz2 -/
def lag_kvFaehigFuerFreie (traeger : AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4.Traeger) (bestandAmStichtag : Bool) (tag : Datum) : Wertung :=
  AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4.erstrecktAufFreie traeger bestandAmStichtag tag

/-- Am 31. Dezember 2025 nicht, am 1. Jänner 2026 bei Bestand ja, ohne Bestand offen. -/
theorem lag_kv_freie_stichtag (t : AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4.Traeger) :
    lag_kvFaehigFuerFreie t true ⟨2025, 12, 31⟩ = .nein ∧ lag_kvFaehigFuerFreie t true ⟨2026, 1, 1⟩ = .ja ∧
      lag_kvFaehigFuerFreie t false ⟨2026, 1, 1⟩ = .offen := by
  cases t <;> decide

end AustrianLawLean.LAG.Kollektivvertrag
