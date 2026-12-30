import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Düngemittelgesetz 2021: Zulassung durch Bescheid, Meldung, Strafen und Übergangsrecht (§§ 2, 9, 16, 19, 22)

RIS, Düngemittelgesetz 2021 (Gesetzesnummer `20011560`), geltende Fassung am 30. Dezember 2026.

## Geltungsbeginn

Das Gesetz tritt am 1. Oktober 2021 in Kraft (§ 24 Abs 1). Die Frühjahrs-Hemmung 2020 betrifft es nicht, weil es erst
danach gilt. Die Registerpflicht nach § 24 Abs 2 (Register ab 1. Jänner 2022) und die Verordnung nach § 24 Abs 3
(Düngemittelverordnung 2004 bleibt bis zu den neuen Verordnungen in Kraft) sind nicht modelliert.

Fassung: § 2 (`NOR40234803`), Düngemittelgesetz 2021 (Gesetzesnummer `20011560`), seit 1. Oktober 2021.

Fassung: § 9 (`NOR40234810`), Düngemittelgesetz 2021 (Gesetzesnummer `20011560`), seit 1. Oktober 2021.

Fassung: § 16 (`NOR40234817`), Düngemittelgesetz 2021 (Gesetzesnummer `20011560`), seit 1. Oktober 2021.

Fassung: § 19 (`NOR40234820`), Düngemittelgesetz 2021 (Gesetzesnummer `20011560`), seit 1. Oktober 2021.

Fassung: § 22 (`NOR40234823`), Düngemittelgesetz 2021 (Gesetzesnummer `20011560`), seit 1. Oktober 2021.

Eine frühere Fassung (Düngemittelgesetz 1994) ist nicht modelliert. Bei `meldungVorAufnahme`, `altzulassungInVerkehr` und
`egDuengemittelInVerkehr` gibt ein Stichtag vor dem 1. Oktober 2021 `offen`; `zulassungsEnde` gibt dort `vorFassung`, und
`zulassungPflicht`, `zulassungAendern` sowie `StrafZiffer.hoechstbetrag` kennen keinen Stichtag.

## Inverkehrbringen im geschäftlichen Verkehr

§ 2 Abs 1 Z 8: „die Bereitstellung auf dem Unionsmarkt, die Einfuhr aus Drittländern, das Befördern, das Vorrätighalten zum
Verkauf, das Feilhalten, das Verkaufen, der Fernabsatz und jedes sonstige entgeltliche oder unentgeltliche Überlassen im
geschäftlichen Verkehr, einschließlich die Abgabe in Genossenschaften oder sonstigen Personenvereinigungen an deren
Mitglieder.“ Die Meldepflicht des § 16 besteht nur für den, der „im geschäftlichen Verkehr“ Düngeprodukte in Verkehr bringen
will; das ist eine Tatsache (`geschaeftlich`, ohne Vorgabewert). Zu den Düngeprodukten zählen auch Wirtschaftsdünger und
Kultursubstrate wie Pflanzenerde (§ 2 Abs 1 Z 6).

## Anwendungsbereich

§ 1 Abs 5: Das Gesetz ist nicht anzuwenden auf Pflanzenschutzmittel, auf Düngeprodukte, die nachweislich zu
wissenschaftlichen Forschungs- oder Versuchszwecken in den erforderlichen Mengen abgegeben werden, auf nachweisliche Rohstofflieferungen zur
gewerbsmäßigen oder industriellen Weiterverarbeitung und auf Produkte ausschließlich zur Düngung von Zierwasserpflanzen.
`meldungStrafbar` fragt das als Eingabe `ausgenommen` ab, ebenso den geschäftlichen Verkehr; die übrigen Funktionen setzen voraus, dass keine dieser
Ausnahmen vorliegt.

Zählweise (Annahmen): „befristet für höchstens zehn Jahre“ vergleicht den festgesetzten Ablauftag mit dem Tag zehn Jahre
nach der Zulassung (`Datum.plusJahre`; fehlt der Tag im Zielmonat, der letzte des Monats, Lesart). Die Verordnungen nach § 5, § 6 Abs 3,
§ 7 und § 8 (Typenzulassung, Schadstoffgrenzen, Toleranzen) sind nicht gelesen und nicht modelliert; die
Voraussetzungen des § 9 Abs 2 sind deshalb Eingaben.

## Nicht modelliert

* § 5 (Typenzulassung durch Verordnung; typenmäßig zugelassene Düngemittel brauchen keinen Bescheid, § 9 Abs 1), § 6 und
  § 8 (Schadstoffe und Toleranzen aus Verordnungen): nicht gelesen; die Tatsachen des § 9 Abs 2 sind Eingaben.
* § 16 Satz 2 (Änderungen sind bekanntzugeben) und § 19 Abs 2 (Versuch).
* § 18 (Gebühren nach dem GESG): nicht modelliert.
* § 24 Abs 2 und 3 (Register ab 1. Jänner 2022, Düngemittelverordnung 2004): nicht modelliert.
* Strafen wegen Verstößen gegen § 3, § 12 Abs 5, § 17 Abs 1 und 2 (Tatbestände des § 19 Abs 1 Z 1): nur der Höchstbetrag
  ist modelliert.

## Befunde

* Lesart: Eine Meldung am Tag der Aufnahme ist nicht sicher rechtzeitig und nicht sicher verspätet, weil nur Tage, keine
  Uhrzeiten eingegeben werden (Beispiel `meldung_vor_aufnahme`).
* Lesart: Ein Bescheid, der länger als zehn Jahre befristet ist, erlischt nach Satz 3 spätestens nach zehn Jahren
  (Beispiel `befristung_hoechstens_zehn`).
* Lesart: Fehlt eine Voraussetzung des § 9 Abs 2, führt das Modell die Antwort als `offen`, weil Abs 2 nur sagt, wann
  stattzugeben ist (Beispiel `zulassung_pflicht_offen`).

## Rechtsprechung

Norm- und Wortsuche im RIS am 30. Dezember 2026: zu § 16 und § 22 Düngemittelgesetz 2021 keine Entscheidung gefunden.
BVwG 23. 6. 2025, W127 2304544-1 (ECLI:AT:BVWG:2025:W127.2304544.1.00), gibt § 9 Abs 5 wieder, ohne Rechtssatz. LVwG
Niederösterreich 13. 2. 2026, LVwG-S-2079/001-2025 (ECLI:AT:LVWGNI:2026:LVwG.S.2079.001.2025), betrifft drei
Übertretungen nach § 19 Abs 1 Z 1 lit a; zum Strafrahmen sagt die Entscheidung in der gelesenen Fassung nichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9 Abs 2, 5 und 6, § 16, § 19 Abs 1, § 22 Abs 2 und 3 Düngemittelgesetz 2021 | `befristung_hoechstens_zehn`, `zulassung_pflicht_offen`, `zulassung_von_amts_wegen`, `meldung_vor_aufnahme`, `altzulassung_bis_2025`, `eg_duengemittel_bis_2022`

namespace AustrianLawLean.DuengMG.Zulassung

open AustrianLawLean.Grundlagen

/-- Beginn der Fassung des Gesetzes (§ 24 Abs 1: 1. Oktober 2021). -/
def fassungBeginn : Datum := ⟨2021, 10, 1⟩

/-- Ergebnis zur Befristung einer Zulassung. -/
inductive Befristung where
  /-- Die Befristung ist zulässig; die Zulassung erlischt mit diesem Tag. -/
  | endet (tag : Datum)
  /-- Länger als zehn Jahre befristet (entgegen Satz 1); die Zulassung erlischt spätestens an diesem Tag (Satz 3). -/
  | spaetestensNachZehnJahren (tag : Datum)
  /-- Ablauftag am oder vor der Zulassung: keine Befristung. -/
  | unzulaessig
  /-- Zulassung vor dem 1. Oktober 2021: nicht nach dieser Fassung zu beurteilen. -/
  | vorFassung
  deriving DecidableEq, Repr

/-- § 9 Abs 5: „Die Zulassung wird befristet für höchstens zehn Jahre erteilt.“ und „Die Zulassung erlischt mit dem Ablauf
    der festgesetzten Frist, spätestens jedoch nach zehn Jahren.“ Die Zulassung vom Tag `zulassung` ist bis `befristetBis`
    festgesetzt; liegt dieser Tag später als zehn Jahre danach (Klemmregel: 29. Februar auf 28. Februar), erlischt sie mit
    dem zehnten Jahrestag.

    @key 20011560/p9/abs5/satz1
    @key 20011560/p9/abs5/satz3
    @nicht-modelliert 20011560/p9/abs5/satz2: Kriterien für die Wahl der Dauer; Ermessen der Behörde. -/
def zulassungsEnde (zulassung befristetBis : Datum) : Befristung :=
  if Datum.lt zulassung fassungBeginn then .vorFassung
  else if Datum.le befristetBis zulassung then .unzulaessig
  else if Datum.le befristetBis (Datum.plusJahre zulassung 10) then .endet befristetBis
  else .spaetestensNachZehnJahren (Datum.plusJahre zulassung 10)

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
    @nicht-modelliert 20011560/p2/abs1: Begriffsbestimmungen; Z 6 (Düngeprodukte) und Z 8 (Inverkehrbringen) gehen in die
    Eingaben von `meldungStrafbar` ein.
    @nicht-modelliert 20011560/p2/abs2: Verweis auf die Begriffe unmittelbar anwendbarer Rechtsakte der EU. -/
def zulassungPflicht (v : Zulassungsvoraussetzungen) : Wertung.Wertung :=
  if v.alleErfuellt then .ja else .offen

/-- § 9 Abs 6: „Die Zulassung ist von Amts wegen mit Bescheid der Behörde abzuändern oder aufzuheben, wenn den
    Zulassungsvoraussetzungen nicht mehr entsprochen wird.“ `ja`: eine Voraussetzung ist nicht mehr erfüllt (abändern oder
    aufheben). Sind alle erfüllt, sagt der Absatz nichts: `offen`.

    @key 20011560/p9/abs6 -/
def zulassungAendern (v : Zulassungsvoraussetzungen) : Wertung.Wertung :=
  if v.alleErfuellt then .offen else .ja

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
    `geschaeftlich`: Das Inverkehrbringen geschieht im geschäftlichen Verkehr (§ 2 Abs 1 Z 8, § 16); sonst besteht keine
    Meldepflicht. `ausgenommen`: Das Produkt fällt unter § 1 Abs 5; dann ist nach diesem Gesetz nicht zu strafen.

    @key 20011560/p19/abs1/z2
    @nicht-modelliert 20011560/p19/abs2: Strafbarkeit des Versuchs.
    @nicht-modelliert 20011560/p19/abs3: Beschwerdebefugnis des Bundesamts und Zustellung; Verfahrensrecht der Behörde. -/
def meldungStrafbar (geschaeftlich ausgenommen : Bool) (aufnahme : Datum) (meldung : Option Datum) : Wertung.Wertung :=
  if Datum.lt aufnahme fassungBeginn then .offen
  else if !geschaeftlich || ausgenommen then .nein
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

/-- Beispiel zur Definition (§ 9 Abs 5): Zulassung am 15. März 2026. Bis 15. März 2036 befristet endet sie dann; am
    Tag danach und bei zwölf Jahren erlischt sie spätestens am 15. März 2036. Ein Ablauftag nicht nach der Zulassung ist
    keine Befristung; vor dem 1. Oktober 2021 wird nicht gerechnet. -/
theorem befristung_hoechstens_zehn :
    zulassungsEnde ⟨2026, 3, 15⟩ ⟨2036, 3, 15⟩ = .endet ⟨2036, 3, 15⟩ ∧
    zulassungsEnde ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ = .endet ⟨2026, 9, 15⟩ ∧
    zulassungsEnde ⟨2026, 3, 15⟩ ⟨2036, 3, 16⟩ = .spaetestensNachZehnJahren ⟨2036, 3, 15⟩ ∧
    zulassungsEnde ⟨2026, 3, 15⟩ ⟨2038, 3, 15⟩ = .spaetestensNachZehnJahren ⟨2036, 3, 15⟩ ∧
    zulassungsEnde ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ = .unzulaessig ∧
    zulassungsEnde ⟨2021, 9, 30⟩ ⟨2022, 9, 30⟩ = .vorFassung ∧
    zulassungsEnde ⟨2021, 10, 1⟩ ⟨2022, 9, 30⟩ = .endet ⟨2022, 9, 30⟩ := by
  decide

/-- Schaltjahr: Zehn Jahre nach dem 29. Februar 2028 ist der 28. Februar 2038 (Lesart der Klemmregel, nicht ausdrücklich
    im Text); der 1. März 2038 ist schon zu spät. -/
theorem befristung_schaltjahr :
    zulassungsEnde ⟨2028, 2, 29⟩ ⟨2038, 2, 28⟩ = .endet ⟨2038, 2, 28⟩ ∧
    zulassungsEnde ⟨2028, 2, 29⟩ ⟨2038, 3, 1⟩ = .spaetestensNachZehnJahren ⟨2038, 2, 28⟩ := by
  decide

/-- § 9 Abs 6: Ist eine Voraussetzung nicht mehr erfüllt, ist die Zulassung abzuändern oder aufzuheben; sonst sagt der
    Absatz nichts. -/
theorem zulassung_von_amts_wegen :
    zulassungAendern ⟨true, true, false⟩ = .ja ∧ zulassungAendern ⟨false, true, true⟩ = .ja ∧
    zulassungAendern ⟨true, false, true⟩ = .ja ∧ zulassungAendern ⟨true, true, true⟩ = .offen := by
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
    meldungStrafbar true false ⟨2026, 3, 2⟩ (some ⟨2026, 3, 1⟩) = .nein ∧
    meldungStrafbar true false ⟨2026, 3, 2⟩ none = .ja ∧
    meldungStrafbar true true ⟨2026, 3, 2⟩ none = .nein ∧
    meldungStrafbar false false ⟨2026, 3, 2⟩ none = .nein ∧
    meldungStrafbar true false ⟨2021, 9, 30⟩ none = .offen ∧
    meldungStrafbar true false ⟨2021, 10, 1⟩ none = .ja := by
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
