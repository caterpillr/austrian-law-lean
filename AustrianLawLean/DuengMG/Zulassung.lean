import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Düngemittelgesetz 2021: Zulassung durch Bescheid, Meldung, Strafen und Übergangsrecht (§§ 9, 16, 19, 22)

RIS, Düngemittelgesetz 2021 (Gesetzesnummer `20011560`), geltende Fassung am 30. Dezember 2026.

## Geltungsbeginn

Das Gesetz tritt am 1. Oktober 2021 in Kraft (§ 24 Abs 1). Die Frühjahrs-Hemmung 2020 betrifft es nicht, weil es erst
danach gilt. Die Registerpflicht nach § 24 Abs 2 (Register ab 1. Jänner 2022) und die Verordnung nach § 24 Abs 3
(Düngemittelverordnung 2004 bleibt bis zu den neuen Verordnungen in Kraft) sind nicht modelliert.

Fassung: § 9 (`NOR40234810`), Düngemittelgesetz 2021 (Gesetzesnummer `20011560`), seit 1. Oktober 2021.

Fassung: § 16 (`NOR40234817`), Düngemittelgesetz 2021 (Gesetzesnummer `20011560`), seit 1. Oktober 2021.

Fassung: § 19 (`NOR40234820`), Düngemittelgesetz 2021 (Gesetzesnummer `20011560`), seit 1. Oktober 2021.

Fassung: § 22 (`NOR40234823`), Düngemittelgesetz 2021 (Gesetzesnummer `20011560`), seit 1. Oktober 2021.

Eine frühere Fassung (Düngemittelgesetz 1994) ist nicht modelliert. Bei `meldungVorAufnahme`, `altzulassungInVerkehr` und
`egDuengemittelInVerkehr` gibt ein Stichtag vor dem 1. Oktober 2021 `offen`; `zulassungsEnde` gibt dort `vorFassung`, und
`zulassungPflicht` sowie `StrafZiffer.hoechstbetrag` kennen keinen Stichtag.

## Anwendungsbereich

§ 1 Abs 5: Das Gesetz ist nicht anzuwenden auf Pflanzenschutzmittel, auf Düngeprodukte, die nachweislich zu
wissenschaftlichen Forschungs- oder Versuchszwecken abgegeben werden, auf nachweisliche Rohstofflieferungen zur
gewerbsmäßigen oder industriellen Weiterverarbeitung und auf Produkte ausschließlich zur Düngung von Zierwasserpflanzen.
`meldungStrafbar` fragt das als Eingabe `ausgenommen` ab; die übrigen Funktionen setzen voraus, dass keine dieser
Ausnahmen vorliegt.

Zählweise (Annahmen): „befristet für höchstens zehn Jahre“ rechnet mit Kalenderjahren ab dem Tag der Zulassung
(`Datum.plusJahre`; fehlt der Tag im Zielmonat, der letzte des Monats, Lesart). Die Verordnungen nach § 5, § 6 Abs 3,
§ 7 und § 8 (Typenzulassung, Schadstoffgrenzen, Toleranzen) sind nicht gelesen und nicht modelliert; die
Voraussetzungen des § 9 Abs 2 sind deshalb Eingaben.

## Nicht modelliert

* § 5 (Typenzulassung durch Verordnung; typenmäßig zugelassene Düngemittel brauchen keinen Bescheid, § 9 Abs 1), § 6 und
  § 8 (Schadstoffe und Toleranzen aus Verordnungen): nicht gelesen; die Tatsachen des § 9 Abs 2 sind Eingaben.
* § 9 Abs 5 Satz 3: Die Zulassung erlischt „spätestens jedoch nach zehn Jahren“. Das Ende eines Bescheids, der entgegen
  Satz 1 länger befristet ist, rechnet das Modell nicht (`zulassungsEnde` gibt `unzulaessig`).
* § 16 Satz 2 (Änderungen sind bekanntzugeben) und § 19 Abs 2 (Versuch).
* § 18 (Gebühren nach dem GESG): nicht modelliert.
* § 24 Abs 2 und 3 (Register ab 1. Jänner 2022, Düngemittelverordnung 2004): nicht modelliert.
* Strafen wegen Verstößen gegen § 3, § 12 Abs 5, § 17 Abs 1 und 2 (Tatbestände des § 19 Abs 1 Z 1): nur der Höchstbetrag
  ist modelliert.

## Befunde

* Lesart: Eine Meldung am Tag der Aufnahme ist nicht sicher rechtzeitig und nicht sicher verspätet, weil nur Tage, keine
  Uhrzeiten eingegeben werden (Beispiel `meldung_vor_aufnahme`).
* Lesart: Fehlt eine Voraussetzung des § 9 Abs 2, führt das Modell die Antwort als `offen`, weil Abs 2 nur sagt, wann
  stattzugeben ist (Beispiel `zulassung_pflicht_offen`).

## Rechtsprechung

Norm- und Wortsuche im RIS am 30. Dezember 2026: zu § 16 und § 22 Düngemittelgesetz 2021 keine Entscheidung gefunden.
BVwG 23. 6. 2025, W127 2304544-1 (ECLI:AT:BVWG:2025:W127.2304544.1.00), gibt § 9 Abs 5 wieder, ohne Rechtssatz. LVwG
Niederösterreich 13. 2. 2026, LVwG-S-2079/001-2025 (ECLI:AT:LVWGNI:2026:LVwG.S.2079.001.2025), betrifft drei
Übertretungen nach § 19 Abs 1 Z 1 lit a; zum Strafrahmen sagt die Entscheidung in der gelesenen Fassung nichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9 Abs 2 und 5, § 16, § 19 Abs 1, § 22 Abs 2 und 3 Düngemittelgesetz 2021 | `befristung_hoechstens_zehn`, `zulassung_pflicht_offen`, `meldung_vor_aufnahme`, `altzulassung_bis_2025`, `eg_duengemittel_bis_2022`

namespace AustrianLawLean.DuengMG.Zulassung

open AustrianLawLean.Grundlagen

/-- Beginn der Fassung des Gesetzes (§ 24 Abs 1: 1. Oktober 2021). -/
def fassungBeginn : Datum := ⟨2021, 10, 1⟩

/-- Ergebnis zur Befristung einer Zulassung. -/
inductive Befristung where
  /-- Die Befristung ist zulässig; die Zulassung erlischt mit diesem Tag. -/
  | endet (tag : Datum)
  /-- Keine Befristung für höchstens zehn Jahre (§ 9 Abs 5 Satz 1). -/
  | unzulaessig
  /-- Zulassung vor dem 1. Oktober 2021: nicht nach dieser Fassung zu beurteilen. -/
  | vorFassung
  deriving DecidableEq, Repr

/-- § 9 Abs 5 Satz 1: „Die Zulassung wird befristet für höchstens zehn Jahre erteilt.“ Eine Befristung von `jahre`
    Jahren ab dem Tag der Zulassung `stichtag` endet am gleichen Tag `jahre` Jahre später (Klemmregel: 29. Februar auf
    28. Februar). Mehr als zehn Jahre oder null Jahre sind keine zulässige Befristung.

    @key 20011560/p9/abs5/satz1
    @key 20011560/p9/abs5/satz3
    @nicht-modelliert 20011560/p9/abs5/satz2: Kriterien für die Wahl der Dauer; Ermessen der Behörde. -/
def zulassungsEnde (stichtag : Datum) (jahre : Nat) : Befristung :=
  if Datum.lt stichtag fassungBeginn then .vorFassung
  else if decide (1 ≤ jahre) && decide (jahre ≤ 10) then .endet (Datum.plusJahre stichtag jahre) else .unzulaessig

/-- Die Voraussetzungen des § 9 Abs 2. Alle drei sind Tatsachen aus dem Antrag und der Prüfung; sie haben keinen
    Vorgabewert. Die Verweise sind die Bestimmungen, die der Text an derselben Stelle nennt. -/
structure Zulassungsvoraussetzungen where
  /-- § 9 Abs 2 Z 1 mit § 3 Abs 2 und 3: die allgemeinen Anforderungen sind erfüllt. -/
  anforderungenErfuellt : Bool
  /-- § 9 Abs 2 Z 2 mit § 6 Abs 2 und 3 Z 1: keine Schadstoffe im Sinne dieser Absätze. -/
  keineSchadstoffe : Bool
  /-- § 9 Abs 2 Z 3 mit § 6 Abs 3 Z 2: die Grenzwerte anderer Schadstoffe werden nicht überschritten. -/
  grenzwerteEingehalten : Bool

/-- Alle drei Voraussetzungen sind erfüllt (Konjunktion der Tatsachen). -/
def Zulassungsvoraussetzungen.alleErfuellt (v : Zulassungsvoraussetzungen) : Bool :=
  v.anforderungenErfuellt && v.keineSchadstoffe && v.grenzwerteEingehalten

/-- § 9 Abs 2: „Einem Antrag auf Zulassung ist von der Behörde stattzugeben, wenn …“. Das ist eine hinreichende
    Bedingung: sind alle drei erfüllt, ist die Zulassung zu erteilen (`ja`). Fehlt eine, sagt der Text nicht, ob
    abzuweisen ist; das Ergebnis ist deshalb `offen`, nicht `nein`.

    @key 20011560/p9/abs2
    @nicht-modelliert 20011560/p9/abs1: Zulassungspflicht neben der Typenzulassung nach § 5, deren Verordnung nicht gelesen ist.
    @nicht-modelliert 20011560/p9/abs3: Angaben und Unterlagen zum Antrag; Liste ohne eigene Rechtsfolge.
    @nicht-modelliert 20011560/p9/abs4: Bedingungen und Auflagen im Bescheid; Ermessen der Behörde.
    @nicht-modelliert 20011560/p9/abs6: Abänderung oder Aufhebung von Amts wegen; eigenes Verfahren. -/
def zulassungPflicht (v : Zulassungsvoraussetzungen) : Wertung.Wertung :=
  if v.alleErfuellt then .ja else .offen

/-- § 16: Wer Düngeprodukte im geschäftlichen Verkehr in Verkehr bringen will, hat das „vor Aufnahme der Tätigkeit“
    der Behörde anzuzeigen. `aufnahme` ist der Tag der Aufnahme, `meldung` der Tag der Anzeige (`none`: noch nicht
    erstattet). Ergebnis `ja`: rechtzeitig (am Tag davor oder früher). Am selben Tag sagt der Text „vor“ nicht
    eindeutig genug: `offen`. Später oder gar nicht: `nein`. Voraussetzung: § 1 Abs 5 nimmt das Produkt nicht aus.

    @key 20011560/p16/t1/satz1
    @nicht-modelliert 20011560/p16/t1/satz2: Bekanntgabe von Änderungen; ohne Frist. -/
def meldungVorAufnahme (aufnahme : Datum) (meldung : Option Datum) : Wertung.Wertung :=
  if Datum.lt aufnahme fassungBeginn then .offen
  else match meldung with
    | none => .nein
    | some m => if Datum.lt m aufnahme then .ja
                else if m == aufnahme then .offen
                else .nein

/-- § 19 Abs 1 Z 2: „mit Geldstrafe bis zu 4 000 € zu bestrafen, wer die Meldung entgegen § 16 nicht oder nicht
    rechtzeitig erstattet“. Ergebnis `ja`: strafbar nach dieser Ziffer. Die Verneinung der rechtzeitigen Meldung:
    eine Meldung am selben Tag bleibt `offen`. Annahme: Die Tätigkeit wurde am Tag `aufnahme` tatsächlich aufgenommen.
    `ausgenommen`: Das Produkt fällt unter § 1 Abs 5; dann ist nach diesem Gesetz nicht zu strafen.

    @key 20011560/p19/abs1/z2
    @nicht-modelliert 20011560/p19/abs2: Strafbarkeit des Versuchs.
    @nicht-modelliert 20011560/p19/abs3: Beschwerdebefugnis des Bundesamts und Zustellung; Verfahrensrecht der Behörde. -/
def meldungStrafbar (ausgenommen : Bool) (aufnahme : Datum) (meldung : Option Datum) : Wertung.Wertung :=
  if Datum.lt aufnahme fassungBeginn then .offen
  else if ausgenommen then .nein
  else Wertung.Wertung.nicht (meldungVorAufnahme aufnahme meldung)

/-- Strafrahmen des § 19 Abs 1 in Euro: Z 1 bis 15 000 €, Z 2 bis 4 000 €. Gleiche Beträge bei Wiederholung: der Text
    kennt keinen Wiederholungsfall.

    @key 20011560/p19/abs1/z1/satz1
    @nicht-modelliert 20011560/p19/abs1/z1: die Tatbestände lit a bis g; nur der Höchstbetrag ist abgebildet.
    @nicht-modelliert 20011560/p19/abs1/satz1: Zuständigkeit der Bezirksverwaltungsbehörde. -/
inductive StrafZiffer where
  /-- § 19 Abs 1 Z 1: Inverkehrbringen entgegen § 3 und weitere Pflichtverstöße, bis zu 15 000 €. -/
  | z1
  /-- § 19 Abs 1 Z 2: Meldung nach § 16 nicht oder nicht rechtzeitig, bis zu 4 000 €. -/
  | z2
  deriving DecidableEq, Repr

/-- Höchstbetrag in Euro je Ziffer des § 19 Abs 1. -/
def StrafZiffer.hoechstbetrag : StrafZiffer → Nat
  | .z1 => 15000
  | .z2 => 4000

/-- § 22 Abs 2: Die bescheidmäßig unbefristet zugelassenen Düngemittel „dürfen mit der der Zulassung entsprechenden
    Kennzeichnung und Zusammensetzung bis 1. Jänner 2025 in Verkehr gebracht werden“. Eingaben: unbefristete Altzulassung,
    Kennzeichnung und Zusammensetzung wie zugelassen. Fehlt eine Tatsache, regelt der Absatz den Fall nicht: `offen` (nicht
    `nein`). Der letzte Tag (1. Jänner 2025) ist eingeschlossen. `nein` heißt nur: nicht mehr aufgrund der Altzulassung;
    eine andere Grundlage nach § 3 Abs 1 ist nicht geprüft.

    @key 20011560/p22/abs2
    @nicht-modelliert 20011560/p22/abs1: Außerkrafttreten des Düngemittelgesetzes 1994. -/
def altzulassungInVerkehr (unbefristetAltZugelassen kennzeichnungWieZulassung zusammensetzungWieZulassung : Bool)
    (tag : Datum) : Wertung.Wertung :=
  if Datum.lt tag fassungBeginn then .offen
  else if !(unbefristetAltZugelassen && kennzeichnungWieZulassung && zusammensetzungWieZulassung) then .offen
  else if Datum.le tag ⟨2025, 1, 1⟩ then .ja
  else .nein

/-- § 22 Abs 3: Düngemittel mit der Bezeichnung „EG-Düngemittel“ dürfen „noch bis 15. Juli 2022 erstmalig in Verkehr
    gebracht werden“. Der letzte Tag ist eingeschlossen. Fehlt die Bezeichnung oder die Erstmaligkeit, regelt der
    Absatz den Fall nicht: `offen`.

    @key 20011560/p22/abs3 -/
def egDuengemittelInVerkehr (bezeichnungEG erstmalig : Bool) (tag : Datum) : Wertung.Wertung :=
  if Datum.lt tag fassungBeginn then .offen
  else if !(bezeichnungEG && erstmalig) then .offen
  else if Datum.le tag ⟨2022, 7, 15⟩ then .ja
  else .nein

/-- Beispiel zur Definition (§ 9 Abs 5): Zehn Jahre ab 15. März 2026 enden am 15. März 2036; elf Jahre sind
    unzulässig; vor dem 1. Oktober 2021 wird nicht gerechnet. -/
theorem befristung_hoechstens_zehn :
    zulassungsEnde ⟨2026, 3, 15⟩ 10 = .endet ⟨2036, 3, 15⟩ ∧
    zulassungsEnde ⟨2026, 3, 15⟩ 11 = .unzulaessig ∧
    zulassungsEnde ⟨2026, 3, 15⟩ 0 = .unzulaessig ∧
    zulassungsEnde ⟨2021, 9, 30⟩ 1 = .vorFassung := by
  decide

/-- Schaltjahr: Eine am 29. Februar 2028 mit einem Jahr befristete Zulassung endet am 28. Februar 2029 (Lesart der
    Klemmregel, nicht ausdrücklich im Text). -/
theorem befristung_schaltjahr :
    zulassungsEnde ⟨2028, 2, 29⟩ 1 = .endet ⟨2029, 2, 28⟩ := by
  decide

/-- Beispiel zur Definition (§ 9 Abs 2): Sind alle drei Voraussetzungen erfüllt, ist die Zulassung zu erteilen (`ja`). Fehlt eine, ist das
    Ergebnis `offen`: Der Text sagt nicht, dass dann abzuweisen ist. Beispiel: Die Grenzwerte sind überschritten, die
    anderen beiden Voraussetzungen erfüllt; das Modell gibt `offen`, nicht `nein`. -/
theorem zulassung_pflicht_offen :
    zulassungPflicht ⟨true, true, true⟩ = .ja ∧
    zulassungPflicht ⟨true, true, false⟩ = .offen ∧
    zulassungPflicht ⟨false, true, true⟩ = .offen := by
  decide

/-- Beispiel zur Definition (§ 16 und § 19 Abs 1 Z 2): Die Meldung am Tag vor der Aufnahme ist rechtzeitig und nicht strafbar; am Tag der
    Aufnahme ist es `offen`; am Tag danach oder gar nicht gemeldet ist es strafbar. Beispiel mit Aufnahme am
    2. März 2026. -/
theorem meldung_vor_aufnahme :
    meldungVorAufnahme ⟨2026, 3, 2⟩ (some ⟨2026, 3, 1⟩) = .ja ∧
    meldungVorAufnahme ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) = .offen ∧
    meldungVorAufnahme ⟨2026, 3, 2⟩ (some ⟨2026, 3, 3⟩) = .nein ∧
    meldungVorAufnahme ⟨2026, 3, 2⟩ none = .nein ∧
    meldungStrafbar false ⟨2026, 3, 2⟩ (some ⟨2026, 3, 1⟩) = .nein ∧
    meldungStrafbar false ⟨2026, 3, 2⟩ none = .ja ∧
    meldungStrafbar true ⟨2026, 3, 2⟩ none = .nein := by
  decide

/-- Beispiel zur Definition (§ 19 Abs 1): Die Höchstbeträge sind 15 000 € (Z 1) und 4 000 € (Z 2). -/
theorem strafrahmen_beispiel :
    StrafZiffer.z1.hoechstbetrag = 15000 ∧ StrafZiffer.z2.hoechstbetrag = 4000 := by
  decide

/-- § 22 Abs 2: Am 1. Jänner 2025 darf eine Altzulassung noch in Verkehr gebracht werden, am 2. Jänner 2025 nicht
    mehr aufgrund der Altzulassung; sind die Tatsachen nicht gegeben, ist es `offen`. -/
theorem altzulassung_bis_2025 :
    altzulassungInVerkehr true true true ⟨2025, 1, 1⟩ = .ja ∧
    altzulassungInVerkehr true true true ⟨2025, 1, 2⟩ = .nein ∧
    altzulassungInVerkehr true true false ⟨2025, 1, 1⟩ = .offen ∧
    altzulassungInVerkehr false true true ⟨2025, 1, 1⟩ = .offen := by
  decide

/-- § 22 Abs 3: „EG-Düngemittel“ dürfen bis einschließlich 15. Juli 2022 erstmalig in Verkehr gebracht werden. -/
theorem eg_duengemittel_bis_2022 :
    egDuengemittelInVerkehr true true ⟨2022, 7, 15⟩ = .ja ∧
    egDuengemittelInVerkehr true true ⟨2022, 7, 16⟩ = .nein ∧
    egDuengemittelInVerkehr true false ⟨2022, 7, 15⟩ = .offen := by
  decide

end AustrianLawLean.DuengMG.Zulassung
