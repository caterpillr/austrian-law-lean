import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Salzburger Landesstraßengesetz 1972: Vorarbeiten, Planungsgebiet, Kostenanteile der Gemeinden, Schutzanlagen, Strafe (§§ 16, 20 bis 22, 44)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 10000206, Stand 1. Jänner 2027. §§ 20 bis 22 in der Fassung LGBl. Nr. 143/2026,
seit 23. Dezember 2026 (§ 47 Abs 11): § 20 `LSB40032325`, § 21 `LSB40032326`, § 22 `LSB40032327`; § 16 `LSB12002278`, § 44
`LSB40006744` (Abs 1 seit 1. 7. 2005). Die Fassungen davor sind entfernt: § 47 Abs 11 bis 16 verlangen sie für §§ 20 bis 22 nicht
(Abs 13 Satz 2: anhängige Verfahren gehen nach dem jeweiligen Stand weiter). § 20 alt (Planungsgebiet) ist jetzt § 21.
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Salzburg.

Zitate:
* **§ 16 Abs 2 Satz 2:** „Vor der Bezirksverwaltungsbehörde kann ein Ersatzanspruch nur innerhalb von sechs Monaten vom Tag, an dem der Geschädigte vom Schaden Kenntnis erlangt hat, geltend gemacht werden.“
* **§ 21 Abs 2 Satz 1:** „Im Landesstraßenplanungsgebiet sind Bauplatzerklärungen nicht zulässig und dürfen Neu-, Zu-, Auf- und Umbauten nicht bewilligt und nicht vorgenommen werden.“
* **§ 2 Abs 1 Z 1 COVID-19-VwBG (`NOR40222503`):** „Die Zeit vom 22. März 2020 bis zum Ablauf des 30. April 2020 wird nicht eingerechnet:“ … „in die Zeit, in der ein verfahrenseinleitender Antrag (§ 13 Abs. 8 AVG) zu stellen ist,“
* **§ 21 Abs 2 Satz 4:** „Die Straßenrechtsbehörde hat jedoch nach Anhörung der Landesstraßenverwaltung solche Maßnahmen im Landesstraßenplanungsgebiet zuzulassen, wenn diese nicht wesentlich wertsteigernd sind oder den geplanten Straßenbau nicht erheblich erschweren.“
* **§ 21 Abs 4 Satz 1:** „Die Rechtswirksamkeit einer Verordnung gemäß Abs 1 dauert drei Jahre.“
* **§ 21 Abs 5:** „Grundstücke, die zum Straßenplanungsgebiet erklärt werden, dürfen erst wieder nach Ablauf von fünf Jahren neuerlich zum Straßenplanungsgebiet erklärt werden.“
* **§ 20 Abs 2 Z 1:** „bei der Errichtung von Gehsteigen, Gehwegen und dazugehöriger Querungshilfen dem Land die Kosten zur Hälfte zu erstatten.“
* **§ 20 Abs 2 Z 5 lit a:** „außerhalb geschlossener Ortschaften: zu einem Drittel;“
* **§ 22 Abs 2:** „Die Eigentümer von Grundstücken an Straßen bzw. die sonst hierüber Verfügungsberechtigten haben gegenüber dem Land (Landesstraßenverwaltung) Anspruch auf Vergütung der ihnen durch die Aufstellung von Anlagen im Sinne des Abs 1 verursachten Vermögensnachteile.“
* **§ 44 Abs 1:** „Die nur fahrlässige Beschädigung einer unter dieses Gesetz fallenden Straße, der dazugehörigen baulichen Anlagen, Bäume udgl bildet, wenn sie nicht unverzüglich der nächsten Dienststelle der Bundespolizei oder der Straßenverwaltung vom Beschädiger oder einer von ihm dazu veranlassten Person mitgeteilt wird, eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 2.200 € zu ahnden.“

## Rechtsprechung

Abgefragt am 26. 12. 2026 (Norm ‚LStG Slbg 1972‘, §§ 20, 26, 44; VwGH und Justiz; § 20 hieß damals das Planungsgebiet, jetzt § 21).
Zu §§ 20 und 44 keine Treffer. Zu § 26 siehe `SbgStrG.Einmuendungen`.

## Geltungsbeginn

§§ 20 bis 22: Die Funktionen rechnen die Fassung seit 23. 12. 2026 (`none` davor, wo sie ein Datum nehmen). § 44 Abs 1: vor dem
1. 7. 2005 `none`. § 16: Stammfassung von 1972; das Modell nimmt keine Fassung vor dem 12. 12. 1972 an. Die Frist des § 16 Abs 2
rechnet das Modell nur ab Kenntnis im Jahr 2001 oder später (`none` davor).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Frist des § 16 Abs 2 im Frühjahr 2020:** Der Antrag an die Bezirksverwaltungsbehörde wird als verfahrenseinleitender Antrag nach
  § 13 Abs 8 AVG gelesen, für den § 2 Abs 1 Z 1 COVID-19-VwBG die Zeit vom 22. März bis 30. April 2020 nicht einrechnet. Ist die Frist
  berührt, gibt das Modell bis zum so verlängerten Ende `offen` und danach `nein` (keine Entscheidung dazu; `Grundlagen.GrundverkehrFrist`
  rechnet die Verlängerung).

* § 21 Abs 2 Satz 4 verbindet die beiden Voraussetzungen der Zulassung mit „oder“ (nicht wesentlich wertsteigernd **oder** nicht erheblich
  erschwerend). Das Modell liest das wörtlich; ob „und“ gemeint ist, ist offen.
* § 21 Abs 5: Ob die fünf Jahre ab der früheren Erklärung oder ab deren Außerkrafttreten laufen, sagt das Gesetz nicht. Das Modell rechnet
  beide und gibt dazwischen `offen`.

## Nicht modelliert

* § 16 Abs 1 Satz 1 und 2 (Ermessen und Umfang der Bewilligung), Abs 2 Satz 1, 3 und 6; § 16 Abs 1 Satz 3, Abs 2 Satz 5 und Abs 3 stehen in
  `SbgStrG.Einmuendungen`, Abs 2 Satz 4 in `SbgStrG.Enteignung`.
* § 21 Abs 1 (die Verordnung setzt das Modell als zulässig voraus), Abs 2 Satz 2 und 3 (keine Entschädigung, Wertänderungen),
  Abs 3 (Beseitigung), Abs 4 Satz 2 (Aufhebung bei Wegfall des Grundes, als Eingabe).
* § 20 Abs 1, Abs 2 Z 2, Abs 3 bis 6 (Zuständigkeit, Beleuchtung, Vereinbarungen, Reinigung, Streitfall): Nur die Bruchteile des
  Abs 2 sind gerechnet.
* § 22 Abs 3 Satz 2 (Festsetzung sinngemäß nach § 15).
* @nicht-modelliert 10000206/p20@LSB40032325/abs1: Zuständigkeit des Landes
* @nicht-modelliert 10000206/p20@LSB40032325/abs3: Beleuchtung
* @nicht-modelliert 10000206/p20@LSB40032325/abs4: abweichende Vereinbarung
* @nicht-modelliert 10000206/p20@LSB40032325/abs4a: Übertragung der betrieblichen Erhaltung
* @nicht-modelliert 10000206/p20@LSB40032325/abs5: Reinigung und Schneeabfuhr in Ortsdurchfahrten
* @nicht-modelliert 10000206/p20@LSB40032325/abs6: Festlegung der Beträge und Streitfall
* @nicht-modelliert 10000206/p22@LSB40032327/abs2: Vergütungsanspruch dem Grunde nach; `verguetungBeiBehoerde` nimmt den Nachteil als Eingabe
* §§ 17 bis 19, 23 und 24 (LGBl. Nr. 143/2026): nicht modelliert. § 17 beschreibt betriebliche und bauliche Erhaltung und die
  Verwaltung, § 18 teilt in Landesstraßen B, I. und II. Ordnung ein (B neu), § 19 regelt Herstellung, Übernahme, Umwandlung und
  Auflassung durch Landesgesetz oder Verordnung, § 23 die Zustimmung des Landes zu Eisenbahn- und Oberleitungsbusbenützung, § 24
  die Baumpflanzungen. Keine Funktion rechnet die frühere Fassung dieser Nummern. § 26 (Anschlüsse) steht in
  `SbgStrG.Einmuendungen`.
* § 41 (Feststellung der Verkehrsbedeutung), § 44 Abs 2 (Ansprüche im Straferkenntnis).
-/

-- Modultabelle: §§ 16, 20, 21, 22, 44 Sbg. LStG 1972 (Vorarbeiten, Planungsgebiet, Kostenanteile, Schutzanlagen, Meldepflicht bei Beschädigung) | `sbg_planungsgebiet_drei_jahre`, `eine_genuegt`, `sbg_antrag_2020`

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

/-! ## § 21: Landesstraßenplanungsgebiet -/

/-- § 21 Abs 4: Gilt die Verordnung am Tag `s`? Drei Jahre ab Wirksamkeit (bis einschließlich zum Jahrestag, § 903 ABGB); nicht mehr ab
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

/-- § 21 Abs 5: Darf dasselbe Grundstück am Tag `neu` wieder erklärt werden? Gerechnet ab der früheren Wirksamkeit und ab deren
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

/-- Art der Maßnahme. § 21 Abs 2 Satz 1 erfasst Bauplatzerklärungen und Neu-, Zu-, Auf- und Umbauten; zu anderen sagt die
    Bestimmung nichts. -/
inductive Massnahme where
  | bauplatzerklaerung
  | neubau
  | zubau
  | aufbau
  | umbau
  | andere
  deriving DecidableEq, Repr

/-- Arbeiten im Planungsgebiet nach § 21 Abs 2. -/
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

/-- Ergebnis nach § 21 Abs 2. -/
inductive Zulassung where
  /-- Vom Verbot nicht berührt (letzter Satz). -/
  | nichtBeruehrt
  /-- Verboten, aber von der Straßenrechtsbehörde nach Anhörung zuzulassen (Satz 4). -/
  | zuzulassen
  /-- Es bleibt beim Verbot des Satzes 1. -/
  | verboten
  | offen
  deriving DecidableEq, Repr

/-- § 21 Abs 2: Berührt das Verbot die Maßnahme nicht, ist sie zuzulassen oder bleibt sie verboten? Zuzulassen, wenn nicht wesentlich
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

/-! ## § 20 Abs 2: Beteiligung der Gemeinden an Gehsteigen, Radwegen und Haltestellen -/

/-- Beginn der Fassung LGBl. Nr. 143/2026 (§ 47 Abs 11). -/
def geltung143 : Datum := ⟨2026, 12, 23⟩

/-- Wofür die Gemeinde beiträgt. -/
inductive Anlage where
  | gehsteig
  | radweg
  | haltestelleOderParkflaeche
  deriving DecidableEq, Repr

/-- Art der Leistung. -/
inductive Leistung where
  | errichtung
  | baulicheErhaltung
  | betrieblicheErhaltung
  deriving DecidableEq, Repr

/-- § 20 Abs 2 Z 1 bis 9: Anteil der Gemeinde als Bruch (Zähler, Nenner). Die betriebliche Erhaltung führt die Gemeinde auf eigene
    Kosten durch (1/1). `none`: vor dem 23. 12. 2026, oder der Text verlangt für diese Lage nichts (Radwege-Errichtung und
    Haltestellen außerhalb geschlossener Ortschaften).
    @key 10000206/p20@LSB40032325/abs2 -/
def gemeindeAnteil (tag : Datum) (a : Anlage) (l : Leistung) (innerorts : Bool) : Option (Nat × Nat) :=
  if Datum.lt tag geltung143 then none
  else match a, l with
    | .gehsteig, .betrieblicheErhaltung => some (1, 1)
    | .gehsteig, _ => some (1, 2)
    | .radweg, .errichtung => if innerorts then some (1, 2) else none
    | .radweg, .baulicheErhaltung => if innerorts then some (1, 2) else some (1, 3)
    | .radweg, .betrieblicheErhaltung => some (1, 1)
    | .haltestelleOderParkflaeche, .betrieblicheErhaltung => if innerorts then some (1, 1) else none
    | .haltestelleOderParkflaeche, _ => if innerorts then some (1, 2) else none

example : gemeindeAnteil ⟨2027, 1, 1⟩ .gehsteig .errichtung false = some (1, 2)
    ∧ gemeindeAnteil ⟨2027, 1, 1⟩ .gehsteig .baulicheErhaltung true = some (1, 2)
    ∧ gemeindeAnteil ⟨2027, 1, 1⟩ .gehsteig .betrieblicheErhaltung true = some (1, 1)
    ∧ gemeindeAnteil ⟨2027, 1, 1⟩ .radweg .errichtung true = some (1, 2)
    ∧ gemeindeAnteil ⟨2027, 1, 1⟩ .radweg .errichtung false = none
    ∧ gemeindeAnteil ⟨2027, 1, 1⟩ .radweg .baulicheErhaltung false = some (1, 3)
    ∧ gemeindeAnteil ⟨2027, 1, 1⟩ .radweg .baulicheErhaltung true = some (1, 2)
    ∧ gemeindeAnteil ⟨2027, 1, 1⟩ .radweg .betrieblicheErhaltung false = some (1, 1)
    ∧ gemeindeAnteil ⟨2027, 1, 1⟩ .haltestelleOderParkflaeche .errichtung true = some (1, 2)
    ∧ gemeindeAnteil ⟨2027, 1, 1⟩ .haltestelleOderParkflaeche .baulicheErhaltung false = none
    ∧ gemeindeAnteil ⟨2027, 1, 1⟩ .haltestelleOderParkflaeche .betrieblicheErhaltung true = some (1, 1)
    ∧ gemeindeAnteil ⟨2027, 1, 1⟩ .haltestelleOderParkflaeche .betrieblicheErhaltung false = none
    ∧ gemeindeAnteil ⟨2026, 12, 23⟩ .gehsteig .errichtung true = some (1, 2)
    ∧ gemeindeAnteil ⟨2026, 12, 22⟩ .gehsteig .errichtung true = none := by decide +kernel

/-! ## § 22: Schutzanlagen auf Nachbargrund -/

/-- § 22 Abs 1: Muss die Person die Errichtung und Erhaltung der Schutzanlage dulden? Nur für Grundstücke neben einer
    Landesstraße im festgestellten Gefahrenbereich; sonst sagt Abs 1 nichts (`none`).
    @key 10000206/p22@LSB40032327/abs1 -/
def schutzanlageZuDulden (nebenLandesstrasse imGefahrenbereich : Bool) : Option Bool :=
  if nebenLandesstrasse && imGefahrenbereich then some true else none

/-- § 22 Abs 2 und 3: Wer entscheidet über die Vergütung eines Vermögensnachteils? Ohne Einigung auf Antrag die
    Straßenrechtsbehörde. `none`: kein Nachteil, oder Einigung, oder kein Antrag.
    @key 10000206/p22@LSB40032327/abs3 -/
def verguetungBeiBehoerde (nachteil einigung antrag : Bool) : Option Bool :=
  if nachteil && !einigung && antrag then some true else none

example : schutzanlageZuDulden true true = some true ∧ schutzanlageZuDulden true false = none
    ∧ schutzanlageZuDulden false true = none ∧ verguetungBeiBehoerde true false true = some true
    ∧ verguetungBeiBehoerde false false true = none ∧ verguetungBeiBehoerde true true true = none
    ∧ verguetungBeiBehoerde true false false = none := by decide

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
