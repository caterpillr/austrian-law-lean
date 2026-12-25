import AustrianLawLean.SbgSSchG.Befugnis

/-!
# Salzburger Schischulgesetz: Betrieb der Schischule (§§ 10, 12, 13, 15b, 21, 28, 29)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 10001085. Dokumentnummern: § 10
`LSB40021502` (ab 1. 12. 2018), § 12 `LSB40015420` (ab 31. 12. 2013), § 13 `LSB12013313` (ab 1. 10. 1998), § 21
`LSB40021513` (ab 1. 12. 2018), § 15b `LSB12013323` (ab 1. 10. 1998), § 28 `LSB40021515` (ab 1. 12. 2018), § 29
`LSB40015433` (ab 31. 12. 2013).

* **§ 10 Abs 3 SSchG:** „Die Schischulbehörde kann den Betrieb der angezeigten Einrichtung innerhalb von sechs Wochen untersagen, wenn das öffentliche Interesse an der Aufrechterhaltung eines geordneten Schischulwesens in der Standortgemeinde beeinträchtigt würde.“
* **§ 12 Abs 2 SSchG:** „Die Meldung hat bis spätestens 30. April jeden Jahres für die abgelaufene Saison zu erfolgen.“
* **§ 12 Abs 3 SSchG:** „Der Gesamtstand der Lehrkräfte in einer Schischule hat sich so zusammenzusetzen, dass je 15 Lehrkräfte mindestens ein Staatlich geprüfter Schilehrer oder Landesschilehrer diese beaufsichtigt.“
* **§ 13 Abs 3 SSchG:** „Eine Gruppe hat aus nicht mehr als zwölf Schülern zu bestehen. Nur ausnahmsweise und kurzfristig darf bei Vorliegen besonderer Gründe die Anzahl der Schüler einer Gruppe bis zu 15 Personen betragen.“ Außerhalb markierter Pisten „darf acht keineswegs überschreiten“.
* **§ 13 Abs 2 SSchG:** Bei Schneelage und Nachfrage ist der Betrieb „in der Zeit zwischen Weihnachten und der Woche nach Ostern aufrecht zu erhalten.“
* **§ 15b Abs 2 SSchG:** „Als Lehrkräfte dürfen nur die im § 12 Abs. 1 Z 2 angeführten Personen herangezogen werden.“
* **§ 21 Abs 1 SSchG:** „Die Schi(Snowboard)schulleiter haben mindestens alle zwei Jahre, alle übrigen dem Salzburger Berufs-Schi- und Snowboardlehrerverband angehörenden Schi(Snowboard)lehrer alle drei Jahre einen vom Salzburger Berufs-Schi- und Snowboardlehrerverband durchzuführenden Fortbildungskurs zu besuchen.“
* **§ 28 Abs 1 SSchG:** Den Verband bilden unter anderen die Schulleiter und „die in den Salzburger Schi(Snowboard)schulen länger als vier Wochen tätigen Lehrkräfte“.
* **§ 29 Abs 1 und 2 SSchG:** Für Lehrkräfte beginnt die Mitgliedschaft „mit der Aufnahme ihrer Tätigkeit in einer Salzburger Schi(Snowboard)schule“; andere „können auf Antrag vom Vorstand als freiwillige Mitglieder aufgenommen werden.“

## Geltungsbeginn

Die Funktionen geben für einen Tag vor der Fassung ihrer Bestimmung `none` aus: § 10 vor dem 1. 12. 2018, § 12 vor dem
31. 12. 2013, § 13 vor dem 1. 10. 1998, § 21 vor dem 1. 12. 2018. Die früheren Fassungen sind nicht gelesen.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026 (Normsuche ‚SchischulG Slbg‘ bei Vwgh, Lvwg und Justiz): keine Entscheidung zu den hier
modellierten Bestimmungen in der geltenden Fassung.

## Befunde

* **Die Aufsichtsquote ist zwischen ganzen Fünfzehnergruppen offen (`sbg_quote_grenze`):** Bei 30 Lehrkräften sind zwei
  qualifizierte Lehrer nötig. Bei 16 bis 29 ist mit einem Lehrer das Ergebnis `offen`: Der Text sagt nicht, ob eine angebrochene
  Gruppe zählt. **Lesart** an beiden Enden.
* **Über zwölf Schüler nur mit Ausnahmegrund (`sbg_gruppe_grenze`):** 13 bis 15 nur, wenn besondere Gründe feststehen und die
  Ausnahme kurzfristig ist; abseits markierter Pisten nie mehr als acht, auch wenn die Sicherheit es zuließe.
* **Die Untersagungsfrist rückt nicht sicher (`sbg_untersagung_grenze`):** Endet die Frist von sechs Wochen an einem freien Tag,
  ist eine Untersagung zwischen dem rechnerischen Ende und dem nächsten Werktag `offen`.
* **Die Betriebspflicht hat unscharfe Ränder:** 24. bis 26. Dezember und die Woche nach Ostern sind `offen`
  (**Lesart** ‚zwischen Weihnachten und der Woche nach Ostern‘).

## Nicht modelliert

* Ob eine Lehrkraft dem Verband angehört (§§ 28, 29; wie § 28 Abs 1 und § 29 Abs 1 bei einer kurzen Tätigkeit
  zusammenspielen, wird nicht beurteilt): Eingabe `verbandsmitglied` in `Person`.
* § 10 Abs 1, 2, 4 und 5 (Bezeichnung, Standort, Filiale), § 11 (in `SbgSSchG.Erloeschen`), § 12 Abs 4 (in `lehrkraft`),
  § 13 Abs 1 und 4 (Unterrichtsgrundsätze, Rücksicht), § 14 (Hilfeleistung), § 21 Abs 3 (Inhalt).
* § 12 Abs 3 Satz 2 (Gleichwertigkeit) ist Teil der Eingabe `qualifiziert`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 12, 13, 15b, 21, 28, 29 Salzburger Schischulgesetz (Lehrkräfte, Gruppengrößen, Betriebspflicht, Fortbildung, Fristen) | `sbg_quote_grenze`, `sbg_gruppe_grenze`, `sbg_untersagung_grenze`, `sbg_fortbildung_grenze`

namespace AustrianLawLean.SbgSSchG.Betrieb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.SbgSSchG.Befugnis (Sportart)

/-- Inkrafttreten der Fassungen der §§ 10 und 21 (LGBl Nr 76/2018). -/
def inkraft2018 : Datum := ⟨2018, 12, 1⟩

/-- Inkrafttreten der Fassung des § 12 (LGBl Nr 103/2013). -/
def inkraft2013 : Datum := ⟨2013, 12, 31⟩

/-- Inkrafttreten der Fassung des § 13 (LGBl Nr 73/1998). -/
def inkraft1998 : Datum := ⟨1998, 10, 1⟩

/-- Ende einer Verwaltungsfrist als Lesart: bis zum rechnerischen letzten Tag `ja`, nach dem nach § 33 Abs 2 AVG verschobenen
    Tag `nein`, dazwischen `offen` (ob die Frist rückt, sagt das Gesetz nicht). -/
def bisEndeOffen (rechnerisch tag : Datum) : Wertung :=
  if Datum.le tag rechnerisch then ja
  else if Datum.le tag (AustrianLawLean.Grundlagen.Fristende.fristendeAvg33 rechnerisch) then offen
  else nein

/-- Fällt ein Teil des Zeitraums `von` bis `bis` in die Zeit vom 22. März bis 30. April 2020? Für Verwaltungsfristen dieser
    Zeit galten Sonderregeln des Bundes (COVID-19), die hier nicht modelliert sind. -/
def beruehrtCovid2020 (von ende : Datum) : Bool := Datum.le von ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- § 10 Abs 3: Kann die Behörde am `tag` noch untersagen (sechs Wochen ab der Anzeige, wenn das
    öffentliche Interesse am geordneten Schischulwesen beeinträchtigt würde: `beeintraechtigt`; Ermessen, ‚kann‘)? `none` vor dem 1. 12. 2018 und wenn
    die Frist den Zeitraum vom 22. März bis 30. April 2020 berührt. -/
def untersagungMoeglich (anzeige tag : Datum) (beeintraechtigt : Wertung) : Option Wertung :=
  if Datum.lt anzeige inkraft2018 || beruehrtCovid2020 anzeige (anzeige.plusTage 42) then none
  else some (und beeintraechtigt (bisEndeOffen (anzeige.plusTage 42) tag))

/-- Die Ausbildungsstufe einer Lehrkraft im Sinn des § 12 Abs 1. -/
inductive Lehrerstand where
  /-- Staatlich geprüfter Schilehrer, Landesschilehrer oder gleichwertig. -/
  | landesschilehrerOderHoeher
  /-- Landesschilehrer-Anwärter. -/
  | schiAnwaerter
  /-- Diplom-Snowboardlehrer oder Snowboardlehrer oder gleichwertig. -/
  | snowboardlehrer
  /-- Snowboardlehrer-Anwärter. -/
  | snowboardAnwaerter
  /-- In Ausbildung zum Anwärter, Prüfung noch nicht abgelegt. -/
  | inAusbildung
  deriving DecidableEq, Repr

/-- § 12 Abs 1 und 4: Darf die Person als Lehrkraft eingesetzt werden? `untersagt`: Verbot nach § 21 Abs 4 oder § 33 Abs 2.
    `keineVerfuegbar` und `geringfuegig` gelten für Personen in Ausbildung (‚vorübergehend und in geringfügigem Ausmaß‘).
    Snowboard-Anwärter nur im Bereich markierter Pisten; wer erst in Ausbildung ist, abseits davon mit dem Snowboard höchstens
    `offen` (der Satz zur Ausbildung nennt die Piste nicht). `snowboardschule`: In ihr dürfen nur die Personen des § 12 Abs 1 Z 2
    unterrichten (§ 15b Abs 2); für Schiunterricht dort sagt das Gesetz nichts (`offen`). `none` vor dem 31. 12. 2013. -/
def lehrkraft (tag : Datum) (sport : Sportart) (stand : Lehrerstand)
    (snowboardschule nahePiste untersagt keineVerfuegbar : Bool)
    (geringfuegig : Wertung) : Option Wertung :=
  if Datum.lt tag inkraft2013 then none
  else if untersagt then some nein
  else if snowboardschule && sport = .schi then some offen
  else if snowboardschule && stand = .inAusbildung then some nein
  else some <| match stand with
    -- Abseits markierter Pisten darf schon der geprüfte Snowboard-Anwärter nicht: für Auszubildende höchstens `offen`.
    | .inAusbildung =>
        if sport = .snowboard && !nahePiste then und (und (ofBool keineVerfuegbar) geringfuegig) offen
        else und (ofBool keineVerfuegbar) geringfuegig
    | .landesschilehrerOderHoeher | .schiAnwaerter => ofBool (sport = .schi)
    | .snowboardlehrer => ofBool (sport = .snowboard)
    | .snowboardAnwaerter => ofBool (sport = .snowboard && nahePiste)

/-- Abseits markierter Pisten ist der Snowboardunterricht einer Person in Ausbildung nie `ja`. -/
theorem sbg_ausbildung_abseits_piste (k : Bool) (g : Wertung) :
    lehrkraft ⟨2026, 1, 1⟩ .snowboard .inAusbildung false false false k g ≠ some ja := by
  cases k <;> cases g <;> decide

/-- § 12 Abs 3: Reicht die Zahl `qualifiziert` der Staatlich geprüften Schilehrer und Landesschilehrer bei `lehrkraefte`
    Lehrkräften? Bei weniger qualifizierten als volle Fünfzehnergruppen `nein`, ab der aufgerundeten Zahl `ja`, dazwischen
    `offen`. `none` vor dem 31. 12. 2013. -/
def quoteErfuellt (tag : Datum) (lehrkraefte qualifiziert : Nat) : Option Wertung :=
  if Datum.lt tag inkraft2013 then none
  else if qualifiziert < lehrkraefte / 15 then some nein
  else if (lehrkraefte + 14) / 15 ≤ qualifiziert then some ja
  else some offen

/-- § 13 Abs 3: Ist eine Gruppe von `schueler` zulässig? `nahePiste`: im Bereich markierter Pisten. `besonderGruende` und
    `kurzfristig` tragen die Ausnahme bis 15; `sicherheit` die Begrenzung abseits der Piste nach den Sicherheitserfordernissen
    (höchstens 8). `none` vor dem 1. 10. 1998. -/
def gruppeZulaessig (tag : Datum) (schueler : Nat) (nahePiste : Bool) (besondereGruende kurzfristig sicherheit : Wertung) :
    Option Wertung :=
  if Datum.lt tag inkraft1998 then none
  else some <|
    if !nahePiste then (if 8 < schueler then nein else sicherheit)
    else if schueler ≤ 12 then ja
    else if schueler ≤ 15 then und besondereGruende kurzfristig
    else nein

/-- § 13 Abs 2: Ist der Betrieb am `tag` aufrechtzuerhalten? Nur bei Schneelage und Nachfrage; 27. Dezember bis Ostersonntag
    fest, 24. bis 26. Dezember und die Woche nach Ostern `offen`, sonst `nein`. `none` vor dem 1. Jänner 2000 (die Fassung gilt seit 1. 10. 1998, die
    Tageszählung des Modells beginnt aber erst 2000). -/
def betriebspflicht (tag : Datum) (schneelage nachfrage : Wertung) : Option Wertung :=
  if Datum.lt tag ⟨2000, 1, 1⟩ then none
  else
    let ostern := AustrianLawLean.ARG.Feiertage.osterTag tag.jahr
    let t := tag.toTag
    let zeit : Wertung :=
      if (tag.monat == 12 && decide (27 ≤ tag.tag)) || decide (t ≤ ostern) then ja
      else if (tag.monat == 12 && decide (24 ≤ tag.tag)) || decide (t ≤ ostern + 7) then offen
      else nein
    some (und zeit (und schneelage nachfrage))

/-- Wen § 21 Abs 1 anspricht. -/
inductive Person where
  /-- Leiter einer Schi- oder Snowboardschule. -/
  | schulleiter
  /-- Anderer Schi- oder Snowboardlehrer; `verbandsmitglied`: Er gehört dem Salzburger Berufs-Schi- und
      Snowboardlehrerverband an (§§ 28, 29). -/
  | lehrer (verbandsmitglied : Bool)
  deriving DecidableEq, Repr

/-- Die Antwort zur Fortbildungspflicht. -/
inductive Pflichtstand where
  /-- § 21 Abs 1 trifft die Person; die Wertung sagt, ob die Pflicht erfüllt ist. -/
  | erfuellt (w : Wertung)
  /-- § 21 Abs 1 verpflichtet die Person nicht (kein Verbandsmitglied); eine Antwort gibt das Modul nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 21 Abs 1 und 2: Ist die Fortbildungspflicht am `tag` noch erfüllt, wenn der letzte Kurs am `letzter` war? Schulleiter
    alle zwei Jahre, andere Lehrer alle drei; `aufschub` verlängert um ein Jahr (Abs 2). Bis zum Jahrestag `ja`, bis Ende
    jenes Kalenderjahres `offen` (**Lesart**: ‚alle zwei Jahre‘ kann nach Kalenderjahren zählen), danach `nein`.
    Lehrer, die dem Verband nicht angehören, verpflichtet Abs 1 nicht (`nichtGeregelt`). `none` vor dem 1. 12. 2018. -/
def fortbildungErfuellt (letzter tag : Datum) (person : Person) (aufschub : Bool) : Option Pflichtstand :=
  if Datum.lt tag inkraft2018 then none
  else
    let frist (basis : Nat) : Pflichtstand :=
      let jahrestag := letzter.plusJahre (basis + if aufschub then 1 else 0)
      .erfuellt <|
        if Datum.le tag jahrestag then ja
        else if Datum.le tag ⟨jahrestag.jahr, 12, 31⟩ then offen
        else nein
    some <| match person with
      | .schulleiter => frist 2
      | .lehrer true => frist 3
      | .lehrer false => .nichtGeregelt

/-- § 12 Abs 2: Ist die Meldung am `tag` für die Saison, die im `saisonJahr` endet, rechtzeitig (bis 30. April)? `none` vor
    dem 31. 12. 2013. -/
def meldungRechtzeitig (saisonJahr : Nat) (tag : Datum) : Option Wertung :=
  if saisonJahr < 2014 then none
  else some (bisEndeOffen ⟨saisonJahr, 4, 30⟩ tag)

/-! ## Sätze und Beispiele -/

/-- Quote je 15: 15 Lehrkräfte brauchen einen, 30 zwei; 16 mit einem ist `offen`; ohne einen bei 15 `nein`. -/
theorem sbg_quote_grenze :
    quoteErfuellt ⟨2026, 1, 1⟩ 15 0 = some nein ∧ quoteErfuellt ⟨2026, 1, 1⟩ 15 1 = some ja ∧
    quoteErfuellt ⟨2026, 1, 1⟩ 16 1 = some offen ∧ quoteErfuellt ⟨2026, 1, 1⟩ 16 2 = some ja ∧
    quoteErfuellt ⟨2026, 1, 1⟩ 30 1 = some nein ∧ quoteErfuellt ⟨2026, 1, 1⟩ 30 2 = some ja ∧
    quoteErfuellt ⟨2026, 1, 1⟩ 14 0 = some offen ∧ quoteErfuellt ⟨2026, 1, 1⟩ 0 0 = some ja ∧
    quoteErfuellt ⟨2013, 12, 30⟩ 15 1 = none := by
  decide

/-- Gruppengrößen: 12 ohne weiteres, 13 und 15 nur mit Ausnahme, 16 nie; abseits höchstens 8. -/
theorem sbg_gruppe_grenze :
    gruppeZulaessig ⟨2026, 1, 1⟩ 12 true nein nein nein = some ja ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ 13 true nein ja nein = some nein ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ 13 true ja nein nein = some nein ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ 15 true ja ja nein = some ja ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ 15 true offen ja nein = some offen ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ 16 true ja ja ja = some nein ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ 8 false nein nein ja = some ja ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ 9 false ja ja ja = some nein ∧
    gruppeZulaessig ⟨2026, 1, 1⟩ 8 false nein nein offen = some offen ∧
    gruppeZulaessig ⟨1998, 9, 30⟩ 8 true nein nein nein = none := by
  decide

/-- Anzeige am 1. März 2026: sechs Wochen enden am Sonntag, 12. April. Die Untersagung ist bis dahin sicher möglich, am
    Montag, 13. April, `offen`, am 14. April nicht mehr. -/
theorem sbg_untersagung_grenze :
    untersagungMoeglich ⟨2026, 3, 1⟩ ⟨2026, 4, 12⟩ ja = some ja ∧
    untersagungMoeglich ⟨2026, 3, 1⟩ ⟨2026, 4, 13⟩ ja = some offen ∧
    untersagungMoeglich ⟨2026, 3, 1⟩ ⟨2026, 4, 14⟩ ja = some nein ∧
    untersagungMoeglich ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ nein = some nein ∧
    untersagungMoeglich ⟨2018, 11, 30⟩ ⟨2019, 1, 1⟩ ja = none := by
  decide +kernel

/-- Betriebspflicht in der Saison 2026/27 (Ostersonntag 28. März 2027): 24. Dezember `offen`, 27. Dezember und Ostersonntag
    Pflicht, 4. April `offen`, 5. April nicht mehr; ohne Schnee nie. -/
theorem sbg_betriebspflicht_grenze :
    betriebspflicht ⟨2026, 12, 23⟩ ja ja = some nein ∧ betriebspflicht ⟨2026, 12, 24⟩ ja ja = some offen ∧
    betriebspflicht ⟨2026, 12, 27⟩ ja ja = some ja ∧ betriebspflicht ⟨2027, 3, 28⟩ ja ja = some ja ∧
    betriebspflicht ⟨2027, 4, 4⟩ ja ja = some offen ∧ betriebspflicht ⟨2027, 4, 5⟩ ja ja = some nein ∧
    betriebspflicht ⟨2027, 1, 15⟩ nein ja = some nein ∧ betriebspflicht ⟨2027, 1, 15⟩ ja nein = some nein ∧
    betriebspflicht ⟨2027, 1, 15⟩ offen ja = some offen := by
  decide +kernel

/-- Fortbildung: letzter Kurs am 10. März 2024, Schulleiter bis 10. März 2026 erfüllt, bis Jahresende offen; mit Aufschub
    ein Jahr länger; Lehrer im Verband drei Jahre; Lehrer außerhalb des Verbandes sind nicht geregelt. -/
theorem sbg_fortbildung_grenze :
    fortbildungErfuellt ⟨2024, 3, 10⟩ ⟨2026, 3, 10⟩ .schulleiter false = some (.erfuellt ja) ∧
    fortbildungErfuellt ⟨2024, 3, 10⟩ ⟨2026, 3, 11⟩ .schulleiter false = some (.erfuellt offen) ∧
    fortbildungErfuellt ⟨2024, 3, 10⟩ ⟨2027, 1, 1⟩ .schulleiter false = some (.erfuellt nein) ∧
    fortbildungErfuellt ⟨2024, 3, 10⟩ ⟨2027, 3, 10⟩ .schulleiter true = some (.erfuellt ja) ∧
    fortbildungErfuellt ⟨2024, 3, 10⟩ ⟨2027, 3, 10⟩ (.lehrer true) false = some (.erfuellt ja) ∧
    fortbildungErfuellt ⟨2024, 3, 10⟩ ⟨2028, 1, 1⟩ (.lehrer true) false = some (.erfuellt nein) ∧
    fortbildungErfuellt ⟨2024, 3, 10⟩ ⟨2028, 1, 1⟩ (.lehrer false) false = some .nichtGeregelt ∧
    fortbildungErfuellt ⟨2024, 3, 10⟩ ⟨2018, 11, 30⟩ .schulleiter false = none ∧
    fortbildungErfuellt ⟨2016, 12, 1⟩ ⟨2018, 12, 1⟩ .schulleiter false = some (.erfuellt ja) ∧
    fortbildungErfuellt ⟨2024, 3, 10⟩ ⟨2026, 12, 31⟩ .schulleiter false = some (.erfuellt offen) ∧
    fortbildungErfuellt ⟨2024, 3, 10⟩ ⟨2027, 3, 11⟩ .schulleiter true = some (.erfuellt offen) := by
  decide

/-- Meldung für die Saison 2027/28: der 30. April 2028 ist ein Sonntag, der 1. Mai Feiertag; bis 30. April `ja`, am 2. Mai
    `offen`, am 3. Mai `nein`. -/
theorem sbg_meldung_grenze :
    meldungRechtzeitig 2028 ⟨2028, 4, 30⟩ = some ja ∧ meldungRechtzeitig 2028 ⟨2028, 5, 2⟩ = some offen ∧
    meldungRechtzeitig 2028 ⟨2028, 5, 3⟩ = some nein ∧ meldungRechtzeitig 2013 ⟨2013, 4, 1⟩ = none := by
  decide +kernel

/-- Lehrkräfte: Anwärter im Schi- und im Snowboardunterricht (dort nur auf markierten Pisten); untersagt nie. -/
theorem sbg_lehrkraft_beispiele :
    lehrkraft ⟨2026, 1, 1⟩ .schi .schiAnwaerter false false false false nein = some ja ∧
    lehrkraft ⟨2026, 1, 1⟩ .snowboard .snowboardAnwaerter false false false false nein = some nein ∧
    lehrkraft ⟨2026, 1, 1⟩ .snowboard .snowboardAnwaerter false true false false nein = some ja ∧
    lehrkraft ⟨2026, 1, 1⟩ .schi .snowboardlehrer false true false false nein = some nein ∧
    lehrkraft ⟨2026, 1, 1⟩ .schi .landesschilehrerOderHoeher false true true false nein = some nein ∧
    lehrkraft ⟨2026, 1, 1⟩ .schi .inAusbildung false true false true ja = some ja ∧
    lehrkraft ⟨2026, 1, 1⟩ .schi .inAusbildung false true false false ja = some nein ∧
    lehrkraft ⟨2026, 1, 1⟩ .snowboard .inAusbildung false true false true offen = some offen ∧
    lehrkraft ⟨2026, 1, 1⟩ .snowboard .inAusbildung true true false true ja = some nein ∧
    lehrkraft ⟨2026, 1, 1⟩ .snowboard .snowboardlehrer true true false false ja = some ja ∧
    lehrkraft ⟨2026, 1, 1⟩ .schi .landesschilehrerOderHoeher true true false false ja = some offen := by
  decide

end AustrianLawLean.SbgSSchG.Betrieb
