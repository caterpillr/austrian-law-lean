import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Salzburger Landesstraßengesetz 1972: Vorarbeiten, Planungsgebiet, Kostenanteile der Gemeinden, Einmündungen, Strafe (§§ 16, 20 bis 22, 26, 44)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 10000206, Abruf des Gesamttextes am 26. Dezember 2026. Dokumentnummern: § 16
`LSB12002278`, § 20 `LSB12002282` (beide in der Stammfassung der Wiederverlautbarung), § 21 `LSB40002896` (seit 1. 10. 2001),
§ 22 `LSB12002284`, § 26 `LSB40002897` (seit 1. 10. 2001), § 44 `LSB40006744` (Abs 1 seit 1. 7. 2005). Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), Landesrecht Salzburg.

Zitate:
* **§ 16 Abs 2 Satz 2:** „Vor der Bezirksverwaltungsbehörde kann ein Ersatzanspruch nur innerhalb von sechs Monaten vom Tag, an dem der Geschädigte vom Schaden Kenntnis erlangt hat, geltend gemacht werden.“
* **§ 20 Abs 2 Satz 1:** „Im Landesstraßenplanungsgebiet sind Bauplatzerklärungen nicht zulässig und dürfen Neu-, Zu-, Auf- und Umbauten nicht bewilligt und nicht vorgenommen werden.“
* **§ 2 Abs 1 Z 1 COVID-19-VwBG (`NOR40222503`):** „Die Zeit vom 22. März 2020 bis zum Ablauf des 30. April 2020 wird nicht eingerechnet:“ … „in die Zeit, in der ein verfahrenseinleitender Antrag (§ 13 Abs. 8 AVG) zu stellen ist,“
* **§ 20 Abs 2 Satz 4:** „Die Straßenrechtsbehörde hat jedoch nach Anhörung der Landesstraßenverwaltung solche Maßnahmen im Landesstraßenplanungsgebiet zuzulassen, wenn diese nicht wesentlich wertsteigernd sind oder den geplanten Straßenbau nicht erheblich erschweren.“
* **§ 20 Abs 4 Satz 1:** „Die Rechtswirksamkeit einer Verordnung gemäß Abs. 1 dauert drei Jahre.“
* **§ 20 Abs 5:** „Grundstücke, die zum Straßenplanungsgebiet erklärt werden, dürfen erst wieder nach Ablauf von fünf Jahren neuerlich zum Straßenplanungsgebiet erklärt werden.“
* **§ 22 Abs 1:** „werden wenigstens zu einem Drittel von den Gemeinden getragen“
* **§ 44 Abs 1:** „Die nur fahrlässige Beschädigung einer unter dieses Gesetz fallenden Straße, der dazugehörigen baulichen Anlagen, Bäume udgl bildet, wenn sie nicht unverzüglich der nächsten Dienststelle der Bundespolizei oder der Straßenverwaltung vom Beschädiger oder einer von ihm dazu veranlassten Person mitgeteilt wird, eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 2.200 € zu ahnden.“

## Rechtsprechung

Abgefragt am 26. 12. 2026 (Norm ‚LStG Slbg 1972‘, §§ 20, 26, 44; VwGH und Justiz). Zu §§ 20 und 44 keine Treffer. VwGH 19. 8. 1993,
93/06/0150, ECLI:AT:VWGH:1993:1993060150.X03, zu § 26 Abs 2 in der Fassung vor 2001: »Eine Verpflichtung zur Erteilung der Zustimmung zu
jeder Einbindung besteht nicht«. Das entspricht dem Wortlaut (keine Pflicht bei Beeinträchtigung); die Aussage des Rechtssatzes zu
erforderlichen zusätzlichen Bauarbeiten ist nicht modelliert.

## Geltungsbeginn

§ 26: vor dem 1. 10. 2001 `none`. § 44 Abs 1: vor dem 1. 7. 2005 `none`. § 21 Abs 1: nach § 47 Abs 4 nur für Grundeinlösen nach dem
1. 10. 2001. §§ 16, 20 und 22 (§§ 20, 22 ohne Datum im Modell): Stammfassung von 1972; das Modell nimmt keine Fassung vor dem 12. 12. 1972 an. Die Frist des § 16 Abs 2 rechnet das
Modell nur ab Kenntnis im Jahr 2001 oder später (`none` davor).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Frist des § 16 Abs 2 im Frühjahr 2020:** Der Antrag an die Bezirksverwaltungsbehörde wird als verfahrenseinleitender Antrag nach
  § 13 Abs 8 AVG gelesen, für den § 2 Abs 1 Z 1 COVID-19-VwBG die Zeit vom 22. März bis 30. April 2020 nicht einrechnet. Ist die Frist
  berührt, gibt das Modell bis zum so verlängerten Ende `offen` und danach `nein` (keine Entscheidung dazu; `Grundlagen.GrundverkehrFrist`
  rechnet die Verlängerung).

* § 20 Abs 2 Satz 4 verbindet die beiden Voraussetzungen der Zulassung mit „oder“ (nicht wesentlich wertsteigernd **oder** nicht erheblich
  erschwerend). Das Modell liest das wörtlich; ob „und“ gemeint ist, ist offen.
* § 20 Abs 5: Ob die fünf Jahre ab der früheren Erklärung oder ab deren Außerkrafttreten laufen, sagt das Gesetz nicht. Das Modell rechnet
  beide und gibt dazwischen `offen`.

## Nicht modelliert

* § 16 Abs 1 Satz 1 und 2 (Ermessen und Umfang der Bewilligung), Abs 2 Satz 1, 3 und 6; § 16 Abs 1 Satz 3, Abs 2 Satz 5 und Abs 3 stehen in
  `SbgStrG.Einmuendungen`, Abs 2 Satz 4 in `SbgStrG.Enteignung`.
* § 20 Abs 1 (Verordnung nur in Gemeinden ohne Flächenwidmungsplan; das Modell setzt eine zulässige Verordnung voraus), Stellungnahme der Gemeinden;
  Abs 3 (Beseitigung), Abs 4 Satz 2 (Aufhebung bei Wegfall des Grundes, als Eingabe).
* § 26 Abs 2 Satz 2 (Bedingungen und Auflagen); Abs 1 und Abs 2 Satz 3 stehen in `SbgStrG.Einmuendungen`.
* § 42 (die §§ 25 und 26 gelten auch für andere Straßen nach Verordnung): `zustimmungZuErteilen` prüft nur den Inhalt. Ob die Straße erfasst
  ist, prüft `SbgStrG.Einmuendungen.brauchtZustimmung`.
* § 21 Abs 2, § 22 Abs 2 bis 4, § 41 (Feststellung der Verkehrsbedeutung), § 44 Abs 2 (Ansprüche im Straferkenntnis).
-/

-- Modultabelle: §§ 16, 20, 21, 22, 26, 44 Sbg. LStG 1972 (Vorarbeiten, Planungsgebiet, Kostenanteile, Einmündungen, Meldepflicht bei Beschädigung) | `sbg_planungsgebiet_drei_jahre`, `eine_genuegt`, `sbg_antrag_2020`

namespace AustrianLawLean.SbgStrG.Anrainer

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)

/-! ## § 16 Abs 2: Ersatz für Schäden durch Vorarbeiten -/

/-- Ende der sechs Monate ab Kenntnis: rechnerischer Monatstag, spätestens nach der Regel `r` verschoben. -/
def antragFristEnde (r : Regel) (k : Fristkalender) (kenntnis : Datum) : Ende :=
  Ende.aus (kenntnis.plusMonate 6).toTag (r.ende k (kenntnis.plusMonate 6).toTag).spaet

/-- § 16 Abs 2 Satz 2: Ist die Geltendmachung vor der Bezirksverwaltungsbehörde am Tag `antrag` rechtzeitig? Lief die Frist in
    die Zeit vom 22. März bis 30. April 2020, ist ein Antrag nach dem gewöhnlichen Ende bis zum nach § 2 Abs 1 Z 1 COVID-19-VwBG
    verlängerten Ende `offen`, danach wieder `nein`. `none`: Kenntnis oder Antrag vor 2001 (das Modell rechnet ältere Fristen nicht). -/
def antragRechtzeitig (r : Regel) (k : Fristkalender) (kenntnis antrag : Datum) : Option Wertung :=
  if Datum.lt kenntnis ⟨2001, 1, 1⟩ || Datum.lt antrag ⟨2001, 1, 1⟩ then none
  else
    let ende := kenntnis.plusMonate 6
    let verlaengert := AustrianLawLean.Grundlagen.GrundverkehrFrist.verlaengertAntrag kenntnis ende
    some (AustrianLawLean.Grundlagen.GrundverkehrFrist.offenBis ((antragFristEnde r k kenntnis).rechtzeitig antrag.toTag) (AustrianLawLean.Grundlagen.GrundverkehrFrist.beruehrt2020 kenntnis ende)
      (Ende.aus verlaengert.toTag (r.ende k verlaengert.toTag).spaet) antrag)

/-- Grenze des Zeitraums, für den gerechnet wird: Kenntnis und Antrag ab 1. Jänner 2001. -/
theorem sbg_antrag_ab_2001 :
    (antragRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2001, 1, 1⟩ ⟨2001, 1, 1⟩).isSome = true
      ∧ antragRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2000, 12, 31⟩ ⟨2001, 1, 1⟩ = none
      ∧ antragRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2001, 1, 1⟩ ⟨2000, 12, 31⟩ = none := by
  decide +kernel

/-- Am letzten Tag der sechs Monate rechtzeitig, am Tag danach nicht. -/
example :
    antragRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 1, 14⟩ ⟨2026, 7, 14⟩ = some ja
      ∧ antragRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 1, 14⟩ ⟨2026, 7, 15⟩ = some nein := by
  decide +kernel

/-- Frühjahr 2020: Kenntnis am 1. 12. 2019, Ende der sechs Monate am 1. 6. 2020, mit den nicht eingerechneten 40 Tagen am 11. 7. 2020
    (Samstag, also 13. 7.). Am 13. 7. 2020 noch `offen`, am 14. 7. und Jahre später `nein`. -/
theorem sbg_antrag_2020 :
    antragRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2019, 12, 1⟩ ⟨2020, 6, 15⟩ = some offen
      ∧ antragRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2019, 12, 1⟩ ⟨2020, 7, 13⟩ = some offen
      ∧ antragRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2019, 12, 1⟩ ⟨2020, 7, 14⟩ = some nein
      ∧ antragRechtzeitig Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2019, 12, 1⟩ ⟨2025, 1, 10⟩ = some nein := by
  decide +kernel

/-! ## § 20: Landesstraßenplanungsgebiet -/

/-- § 20 Abs 4: Gilt die Verordnung am Tag `s`? Drei Jahre ab Wirksamkeit (bis einschließlich zum Jahrestag, § 903 ABGB); nicht mehr ab
    Aufhebung. -/
def inKraft (wirksam s : Datum) (aufgehoben : Option Datum) : Bool :=
  Datum.le wirksam s && Datum.le s (wirksam.plusJahre 3)
    && (match aufgehoben with
        | none => true
        | some a => Datum.lt s a)

/-- Grenzen der drei Jahre. -/
theorem sbg_planungsgebiet_drei_jahre :
    inKraft ⟨2023, 5, 2⟩ ⟨2026, 5, 2⟩ none = true ∧ inKraft ⟨2023, 5, 2⟩ ⟨2026, 5, 3⟩ none = false
      ∧ inKraft ⟨2023, 5, 2⟩ ⟨2023, 5, 1⟩ none = false ∧ inKraft ⟨2023, 5, 2⟩ ⟨2024, 1, 1⟩ (some ⟨2024, 1, 1⟩) = false
      ∧ inKraft ⟨2023, 5, 2⟩ ⟨2023, 12, 31⟩ (some ⟨2024, 1, 1⟩) = true := by decide +kernel

/-- § 20 Abs 5: Darf dasselbe Grundstück am Tag `neu` wieder erklärt werden? Gerechnet ab der früheren Wirksamkeit und ab deren
    Außerkrafttreten; dazwischen `offen`. Unmögliche Angaben (außer Kraft vor der Wirksamkeit, neue Erklärung vor der früheren) `offen`. -/
def neuerlichZulaessig (frueherWirksam frueherAusserKraft neu : Datum) : Wertung :=
  if Datum.lt frueherAusserKraft frueherWirksam || Datum.lt neu frueherWirksam then offen
  else if Datum.lt (frueherAusserKraft.plusJahre 5) neu then ja
  else if Datum.le neu (frueherWirksam.plusJahre 5) then nein
  else offen

/-- Die drei Ausgänge an einem Beispiel: früher wirksam 2. 5. 2016, außer Kraft seit 3. 5. 2019. -/
example :
    neuerlichZulaessig ⟨2016, 5, 2⟩ ⟨2019, 5, 3⟩ ⟨2021, 5, 2⟩ = nein
      ∧ neuerlichZulaessig ⟨2016, 5, 2⟩ ⟨2019, 5, 3⟩ ⟨2022, 1, 1⟩ = offen
      ∧ neuerlichZulaessig ⟨2016, 5, 2⟩ ⟨2019, 5, 3⟩ ⟨2024, 5, 4⟩ = ja
      ∧ neuerlichZulaessig ⟨2016, 5, 2⟩ ⟨2016, 5, 1⟩ ⟨2030, 1, 1⟩ = offen
      ∧ neuerlichZulaessig ⟨2016, 5, 2⟩ ⟨2016, 5, 2⟩ ⟨2016, 5, 1⟩ = offen
      ∧ neuerlichZulaessig ⟨2016, 5, 2⟩ ⟨2016, 5, 2⟩ ⟨2030, 1, 1⟩ = ja
      ∧ neuerlichZulaessig ⟨2016, 5, 2⟩ ⟨2019, 5, 3⟩ ⟨2016, 5, 2⟩ = nein
      ∧ neuerlichZulaessig ⟨2016, 5, 2⟩ ⟨2019, 5, 3⟩ ⟨2024, 5, 3⟩ = offen := by decide +kernel

/-- Art der Maßnahme. § 20 Abs 2 Satz 1 erfasst Bauplatzerklärungen und Neu-, Zu-, Auf- und Umbauten; zu anderen sagt die
    Bestimmung nichts. -/
inductive Massnahme where
  | bauplatzerklaerung
  | neubau
  | zubau
  | aufbau
  | umbau
  | andere
  deriving DecidableEq, Repr

/-- Arbeiten im Planungsgebiet nach § 20 Abs 2. -/
structure Arbeiten where
  /-- Die Art der Maßnahme. -/
  art : Massnahme
  /-- Rechtlich zulässig vor der Erklärung begonnene Veränderung, Erhaltungsarbeit oder Fortführung der bisherigen Nutzung
      (Abs 2 letzter Satz). -/
  unberuehrt : Bool
  /-- Ist die Maßnahme wesentlich wertsteigernd? -/
  wertsteigernd : Wertung
  /-- Erschwert sie den geplanten Straßenbau erheblich? -/
  erschwert : Wertung

/-- Ergebnis nach § 20 Abs 2. -/
inductive Zulassung where
  /-- Vom Verbot nicht berührt (letzter Satz). -/
  | nichtBeruehrt
  /-- Verboten, aber von der Straßenrechtsbehörde nach Anhörung zuzulassen (Satz 4). -/
  | zuzulassen
  /-- Es bleibt beim Verbot des Satzes 1. -/
  | verboten
  | offen
  deriving DecidableEq, Repr

/-- § 20 Abs 2: Berührt das Verbot die Maßnahme nicht, ist sie zuzulassen oder bleibt sie verboten? Zuzulassen, wenn nicht wesentlich
    wertsteigernd **oder** nicht erheblich erschwerend (Wortlaut). `none`: keine der erfassten Maßnahmen. -/
def massnahmeZulassung (a : Arbeiten) : Option Zulassung :=
  if a.unberuehrt then some .nichtBeruehrt
  else if a.art = .andere then none
  else some (match oder (nicht a.wertsteigernd) (nicht a.erschwert) with
    | ja => .zuzulassen
    | nein => .verboten
    | Wertung.offen => .offen)

/-- Nach dem Wortlaut genügt eine der beiden Voraussetzungen: Eine wertsteigernde, aber nicht erschwerende erfasste Maßnahme ist
    zuzulassen. -/
theorem eine_genuegt (a : Arbeiten) (hu : a.unberuehrt = false) (ha : a.art ≠ .andere) (h : a.erschwert = nein) :
    massnahmeZulassung a = some .zuzulassen := by
  have hw : oder (nicht a.wertsteigernd) (nicht a.erschwert) = ja := by
    rw [h]
    cases a.wertsteigernd <;> rfl
  simp [massnahmeZulassung, hu, ha, hw]

/-- Muster: wesentlich wertsteigernder und erheblich erschwerender Zubau. -/
def musterArbeiten : Arbeiten := { art := .zubau, unberuehrt := false, wertsteigernd := ja, erschwert := ja }

example : massnahmeZulassung musterArbeiten = some .verboten
    ∧ massnahmeZulassung { musterArbeiten with unberuehrt := true } = some .nichtBeruehrt
    ∧ massnahmeZulassung { musterArbeiten with art := .andere } = none
    ∧ massnahmeZulassung { musterArbeiten with art := .bauplatzerklaerung } = some .verboten
    ∧ massnahmeZulassung { musterArbeiten with art := .neubau, erschwert := nein } = some .zuzulassen
    ∧ massnahmeZulassung { musterArbeiten with art := .aufbau, wertsteigernd := nein } = some .zuzulassen
    ∧ massnahmeZulassung { musterArbeiten with art := .umbau, erschwert := offen } = some .offen := by decide

/-! ## § 21 Abs 1 und § 22 Abs 1: Kostenanteile der Gemeinden -/

/-- § 47 Abs 4: Ab diesem Tag gilt § 21 Abs 1 in der Fassung LGBl Nr 92/2001 für Grundeinlösen. -/
def geltung21 : Datum := ⟨2001, 10, 1⟩

/-- Ergebnis nach § 21 Abs 1. -/
inductive Anteil where
  /-- Die Gemeinde ersetzt diesen Betrag (Cent). -/
  | cent (betrag : Nat)
  /-- Mehrere Gemeinden, Verlangen nicht für den größeren Teil: Der Text sagt nichts über die verlangende Gemeinde. -/
  | nichtGeregelt
  /-- Die Angaben widersprechen sich (bei nur einer Gemeinde Verlangen für den größeren Teil, aber keines von ihr). -/
  | widerspruch
  deriving DecidableEq, Repr

/-- § 21 Abs 1: Anteil einer Gemeinde an den Grunderwerbskosten für die Straße in ihrem Gebiet (Hälfte, auf ganze Cent abgerundet; die
    Rundung ist Lesart). Kommen mehrere Gemeinden in Frage (letzter Satz), zahlen alle, wenn für den größeren Teil der Straße verlangt wurde.
    `none`: Einlösung nicht nach dem 1. 10. 2001 (§ 47 Abs 4). -/
def grundkostenAnteil (mehrereGemeinden verlangtSelbst verlangtFuerGroesserenTeil : Bool) (einloesung : Datum) (kostenCent : Nat) :
    Option Anteil :=
  if Datum.le einloesung geltung21 then none
  else some (
    if !mehrereGemeinden && verlangtFuerGroesserenTeil && !verlangtSelbst then .widerspruch
    else if mehrereGemeinden then
      if verlangtFuerGroesserenTeil then .cent (kostenCent / 2)
      else if verlangtSelbst then .nichtGeregelt
      else .cent 0
    else if verlangtSelbst then .cent (kostenCent / 2) else .cent 0)

/-- Bei mehreren Gemeinden zahlt auch die, die selbst nichts verlangt hat, wenn für den größeren Teil verlangt wurde. -/
theorem ohne_eigenes_verlangen_zahlt_mit (v : Bool) (e : Datum) (k : Nat) (h : Datum.le e geltung21 = false) :
    grundkostenAnteil true v true e k = some (.cent (k / 2)) := by
  simp [grundkostenAnteil, h]

example : grundkostenAnteil false false false ⟨2026, 1, 1⟩ 1000000 = some (.cent 0)
    ∧ grundkostenAnteil false true false ⟨2026, 1, 1⟩ 1000000 = some (.cent 500000)
    ∧ grundkostenAnteil true false true ⟨2026, 1, 1⟩ 1000000 = some (.cent 500000)
    ∧ grundkostenAnteil true true false ⟨2026, 1, 1⟩ 1000000 = some .nichtGeregelt
    ∧ grundkostenAnteil true false false ⟨2026, 1, 1⟩ 1000000 = some (.cent 0)
    ∧ grundkostenAnteil false false true ⟨2026, 1, 1⟩ 1000000 = some .widerspruch
    ∧ grundkostenAnteil false true true ⟨2026, 1, 1⟩ 1000000 = some (.cent 500000)
    ∧ grundkostenAnteil false true false ⟨2001, 10, 1⟩ 1000000 = none
    ∧ grundkostenAnteil false true false ⟨2001, 10, 2⟩ 1000001 = some (.cent 500000) := by decide +kernel

/-- § 22 Abs 1: Darf die Gemeinde an den Kosten (Durchzugsstrecken in geschlossenen Ortschaften, ortsbedingte Einrichtungen) mit diesem
    Anteil beteiligt werden? „wenigstens zu einem Drittel“ ist eine Untergrenze; den Rest trägt das Land. -/
def anteilNach22Zulaessig (gemeindeCent gesamtCent : Nat) : Bool :=
  decide (gesamtCent ≤ 3 * gemeindeCent) && decide (gemeindeCent ≤ gesamtCent)

/-- *Ausgewiesen* (entfaltet die Definition): Der zulässige Gemeindeanteil ist mindestens ein Drittel. -/
theorem gemeinde_mindestens_ein_drittel (g k : Nat) (h : anteilNach22Zulaessig g k = true) : k ≤ 3 * g := by
  simp [anteilNach22Zulaessig] at h
  exact h.1

/-- § 22 Abs 1 Ende: Anteil des Landes = Rest. -/
def landAnteil (gemeindeCent gesamtCent : Nat) : Nat := gesamtCent - gemeindeCent

example : anteilNach22Zulaessig 100 300 = true ∧ anteilNach22Zulaessig 99 300 = false ∧ anteilNach22Zulaessig 300 300 = true
    ∧ anteilNach22Zulaessig 301 300 = false ∧ landAnteil 100 300 = 200 := by decide

/-! ## § 26: Einmündungen und Zufahrten in Landesstraßen -/

/-- Beginn der geltenden Fassung von § 26. -/
def geltung26 : Datum := ⟨2001, 10, 1⟩

/-- § 26 Abs 2: Muss die Landesstraßenverwaltung zustimmen? Ja, wenn weder die Interessen des Straßenbaus noch Sicherheit, Leichtigkeit und
    Flüssigkeit des Verkehrs beeinträchtigt werden (zwei Wertungen). `none`: vor dem 1. 10. 2001. -/
def zustimmungZuErteilen (strassenbau verkehr : Wertung) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag geltung26 then none
  else some (und (nicht strassenbau) (nicht verkehr))

example : zustimmungZuErteilen nein nein ⟨2026, 1, 1⟩ = some ja ∧ zustimmungZuErteilen ja nein ⟨2026, 1, 1⟩ = some nein
    ∧ zustimmungZuErteilen nein ja ⟨2026, 1, 1⟩ = some nein ∧ zustimmungZuErteilen offen nein ⟨2001, 10, 1⟩ = some offen
    ∧ zustimmungZuErteilen nein nein ⟨2001, 9, 30⟩ = none := by decide +kernel

/-! ## § 44 Abs 1: Meldung einer fahrlässigen Beschädigung -/

/-- Beginn der geltenden Fassung des § 44 Abs 1. -/
def geltung44 : Datum := ⟨2005, 7, 1⟩

/-- Verschuldensgrad der Beschädigung. -/
inductive Verschulden where
  /-- vorsätzlich (nicht Gegenstand des § 44 Abs 1) -/
  | vorsatz
  /-- nur fahrlässig -/
  | fahrlaessig
  /-- ohne Verschulden -/
  | keines
  deriving DecidableEq, Repr

/-- Höchststrafe in Euro. -/
def hoechstEuro : Nat := 2200

/-- § 44 Abs 1: Liegt eine Übertretung vor (nur fahrlässige Beschädigung, nicht unverzüglich mitgeteilt)? `ja`: ja; `nein`: § 44 Abs 1
    erfasst den Fall nicht; `offen`: hängt an der Wertung „unverzüglich“; `none`: vor dem 1. 7. 2005. -/
def strafbar44 (v : Verschulden) (unverzueglichMitgeteilt : Wertung) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag geltung44 then none
  else some (if v = .fahrlaessig then nicht unverzueglichMitgeteilt else nein)

/-- *Ausgewiesen* (entfaltet die Definition): Die vorsätzliche Beschädigung fällt nicht unter § 44 Abs 1 („nur fahrlässige“). -/
theorem vorsatz_nicht_nach_44 (w : Wertung) (s : Datum) (hg : Datum.lt s geltung44 = false) :
    strafbar44 .vorsatz w s = some nein := by
  simp [strafbar44, hg]

/-- Wer die fahrlässige Beschädigung unverzüglich meldet (auch durch eine veranlasste Person), begeht keine Übertretung. -/
theorem meldung_befreit (s : Datum) (hg : Datum.lt s geltung44 = false) : strafbar44 .fahrlaessig ja s = some nein := by
  simp [strafbar44, hg, nicht]

/-- Höchstbetrag in Euro, falls die Übertretung feststeht. -/
def hoechststrafe (w : Wertung) : Option Nat := if w = ja then some hoechstEuro else none

example : strafbar44 .fahrlaessig nein ⟨2026, 1, 1⟩ = some ja
    ∧ strafbar44 .fahrlaessig offen ⟨2026, 1, 1⟩ = some offen
    ∧ strafbar44 .keines nein ⟨2026, 1, 1⟩ = some nein
    ∧ strafbar44 .fahrlaessig nein ⟨2005, 6, 30⟩ = none
    ∧ hoechststrafe ja = some 2200 ∧ hoechststrafe offen = none := by decide +kernel

end AustrianLawLean.SbgStrG.Anrainer
