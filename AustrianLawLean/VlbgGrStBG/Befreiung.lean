import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberg: Grundsteuerbefreiungsgesetz (§§ 1, 4, 5, 6)

Gesetzesnummer `20000349`. Keine Rechtsauskunft. Siehe README.

Fassung: § 1 (`LVB40043334`), § 2 (`LVB40004877`), § 3 (`LVB40004878`), § 4 (`LVB40004879`), § 5 (`LVB40004880`), § 6 (`LVB40035753`),
§ 7 (`LVB40004882`), § 8 (`LVB40035754`); geltende Fassungen am 31. Dezember 2026 (RIS). § 1 gilt seit 12. Mai 2023, § 2 seit 28. Jänner 2004,
§ 3 seit 1. Oktober 1991, § 4 seit 22. Juni 2001, § 5 seit 1. Jänner 2002, § 6 und § 8 seit 1. Jänner 2019, § 7 seit 1. Jänner 1974.
Das Gesetz gilt seit 1. Jänner 1974 (§ 8 Abs 1).

Für das Modell gelesene Vorfassungen (RIS, Abfrage am 31. Dezember 2026): § 1 (`LVB40004875`, geltend am 1. Jänner 2000 und 1. Jänner 2023),
§ 4 (`LVB40024305`, geltend am 1. Jänner 2000). § 1 bis 11. Mai 2023 hat dieselbe lit a, denselben Abs 2 bis 4; lit b nennt dort statt der
Flächen die „nach dem Wohnbauförderungsgesetz anrechenbaren Nutzfläche“. § 4 in der Fassung LGBl. Nr. 47/1991 verlangte den Antrag „vor dem
1. März dieses Jahres“ (Jahr nach der Vollendung), sonst wirkte er ab dem Jahr nach der Antragstellung, und als Vollendung galt die
Rechtskraft der Benützungsbewilligung; Abs 2 (20 Jahre) und Abs 4 lauten wie heute.

Zitate (wörtlich, RIS, Landesnormen):

§ 1 Abs 1 lit b Vlbg. GStBefG: „deren neu geschaffene bzw. erneuerte Nutzfläche je Wohnung bei einem Haushalt mit einer Person 70 m²,
bei einem Haushalt mit zwei Personen 95 m², bei einem Haushalt mit drei Personen 110 m², bei einem Haushalt mit vier Personen 120 m²,
bei einem Haushalt mit mehr als vier Personen 130 m² und bei Dienstnehmer- und Mietwohnungen 80 m² nicht übersteigt,“

§ 1 Abs 4 Vlbg. GStBefG: „Von der Steuerbefreiung nach Abs. 1 und 2 sind jene Gebäude oder Teile eines Gebäudes ausgenommen, welche
Wohnungen enthalten, die nicht ständig der Deckung eines ganzjährig gegebenen Wohnungsbedarfes dienen.“

§ 4 Abs 1 Vlbg. GStBefG: „Die Steuerbefreiung wird mit Beginn des auf die Vollendung des Bauvorhabens folgenden Kalenderjahres wirksam,
wenn der Antrag auf Steuerbefreiung innerhalb von zwei Jahren ab Vollendung des Bauvorhabens gestellt wird; in allen übrigen Fällen mit
Beginn des Kalenderjahres, in dem der Antrag auf Steuerbefreiung bei der Behörde eingelangt ist.“

§ 4 Abs 2 Vlbg. GStBefG: „Die Steuerbefreiung endet ohne Rücksicht auf den Zeitpunkt, in dem sie wirksam geworden ist, nach Ablauf des
20. Kalenderjahres, das auf die Vollendung des Bauvorhabens folgt.“

§ 4 Abs 3 Vlbg. GStBefG: „Wenn das Gebäude oder ein Gebäudeteil früher benützt oder vermietet wird, so gilt das Bauvorhaben schon mit
Beginn der Benützung oder Vermietung als vollendet.“

§ 5 Abs 3 Vlbg. GStBefG: „Bei der Ermittlung des Hundertsatzes nach Abs. 2 ist der Einheitswert der nicht steuerbefreiten Teile des
Steuergegenstandes auf volle 100 Euro abzurunden. Der für die Berechnung und Festsetzung des Jahresbetrages der Grundsteuer maßgebende
Steuermessbetrag ist auf volle Cent abzurunden oder aufzurunden. Hiebei sind Beträge bis einschließlich 0,5 Cent abzurunden und Beträge
über 0,5 Cent aufzurunden.“

§ 8 Abs 3 Vlbg. GStBefG: „Der § 5 Abs. 3, in der Fassung des Art. XXXIV des Euro-Anpassungsgesetzes, LGBl.Nr. 58/2001, ist erstmalig
nach Durchführung von Fortschreibungsveranlagungen und Nachveranlagungen der Steuermessbeträge anzuwenden, die Stichtage ab dem 1. Jänner
2002 betreffen.“

## Rechtsprechung

Abfrage am 31. Dezember 2026 (Leser, RIS-Website): VwGH und VfGH mit den Suchwörtern „Grundsteuerbefreiungsgesetz“ und
„Grundsteuerbefreiung“ ohne Treffer aus Vorarlberg. LVwG Vorarlberg: Suchformular nicht abfragbar. Kein Rechtssatz in diesem Modul.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 1974 (§ 8 Abs 1). Die Nutzflächengrenze des § 1 Abs 1 lit b gilt laut RIS seit 12. Mai 2023
(`geltungsbeginn`). Für Vollendungen davor ist lit a (gleich lautend) entschieden, lit b nicht: Die anrechenbare Nutzfläche des
Wohnbauförderungsgesetzes ist nicht gelesen, ohne lit a bleibt es `offen`. Vollendungen vor dem 22. Juni 2001 (§ 4 alter Fassung) sind nach
Ablauf des 20. Jahres `nein`, sonst `offen`. Vollendungen vor 1974 sind `offen` (Vorgängergesetz 1968 nicht gelesen). Die Rundung des § 5 Abs 3 gilt nach § 8 Abs 3 nur für Stichtage ab
1. Jänner 2002 (`ewRundung`). Die Frühjahrs-2020-Hemmung ist in `rechtzeitigBis` vereinfacht berücksichtigt (Lesart).

## Befunde

* § 1 Abs 1 lit b nennt für „Dienstnehmer- und Mietwohnungen 80 m²“ eine eigene Grenze, ohne zu sagen, ob sie für alle Haushaltsgrößen
  gilt oder nur an Stelle der Tabelle. Das Modell wendet 80 m² für alle Haushaltsgrößen an (Lesart); bei einer Einpersonen-Mietwohnung
  ist die Grenze damit höher als die Tabelle (80 statt 70 m²).
* § 5 Abs 1 und 2 nennen einen Hundertsatz, um den der Steuermessbetrag „zu kürzen ist“, aus dem Verhältnis „des abgerundeten Einheitswertes
  des Steuergegenstandes (§ 25 Bewertungsgesetz 1955) zum Einheitswert der nicht steuerbefreiten Teile“. Dieses Verhältnis ist mindestens 1 und ergäbe, als Kürzung
  gelesen, mindestens 100 Prozent (genau 100, wenn nichts befreit ist). „Maßgebend“ sagt aber nicht, dass dieser Quotient selbst die Kürzung
  ist; die Formel ist unvollständig. Anders als im Burgenland gibt es keine Rundungsregel für den Hundertsatz, und die Richtung des
  Verhältnisses bleibt offen; die Berechnung des Hundertsatzes ist deshalb nicht modelliert (siehe Nicht modelliert).

## Annahmen

* Neu-, Zu- oder Umbau oder Erneuerung von Wohnraum ist eine Tatsache (`baulich`); ob das Bauvorhaben darunter fällt, entscheidet die Eingabe.
* Bei Postsendung zählt für die Zwei-Jahres-Frist der Tag der Aufgabe (§ 108 Abs 4 BAO: „Die Tage des Postenlaufes werden in die Frist nicht
  eingerechnet.“, `NOR12043881`); `postAufgabe`. Für die Wirkung eines verspäteten Antrags zählt das Einlangen bei der Behörde (§ 4 Abs 1).
* Die Frühjahrs-2020-Hemmung ist als Lesart übernommen; ob sie für Fristen der BAO gilt, ist nicht belegt.
* Die Befreiungszeit von 20 Jahren sind 20 Kalenderjahre, die auf das Jahr der Vollendung folgen (§ 4 Abs 2). Lesart wie beim
  Burgenland: das Jahr 20 Jahre nach der Vollendung ist noch befreit.
* Ein Antrag vor der Vollendung zählt als rechtzeitig (Lesart).
* Die Zwei-Jahres-Frist des § 4 Abs 1 wird nach Monaten gezählt (`plusJahre`, Klemmregel) und der Verschiebung nach § 108 Abs 3 BAO
  unterworfen (§ 6 Abs 3: BAO für das Verfahren). Liegt der Antrag zwischen dem rechnerischen und dem verschobenen Ende, ist die Lage
  `offen` (`rechtzeitigBis`).
* Die Vollendung ist der Tag des Eingangs der Meldung bei der Baubehörde (§ 4 Abs 3 erster Satz), außer ein früherer Benützungs- oder
  Vermietungsbeginn gilt (§ 4 Abs 3 zweiter Satz).
* Das Ende nach § 4 Abs 4 Schlussteil (Umstände eingetreten) und nach § 4 Abs 4 lit a und b: das Jahr des Eintritts ist noch befreit
  (Lesart wie beim Burgenland).
* Die Tatsachen (Förderung, Nutzflächen, Haushalt, Ferien-Wohnung) liefert die Eingabe; das Modell entscheidet sie nicht.

## Nicht modelliert

* § 1 Abs 1 lit a: die Förderung ist eine Tatsache (`gefoerdert`); die Wohnbauförderungsgesetze selbst sind nicht modelliert.
* § 1 Abs 2 (Miteigentumsanteile bei Wohnungseigentum als selbständige Bauten) und § 1 Abs 3 nur als Tatsache `beruehrt`.
* § 2 (Begriffe: Nutzfläche, Erneuerung von Wohnraum): Eingabe in m², die Abgrenzung nicht nachgerechnet.
* § 3 (Antrag, Vordrucke): Form der Antragstellung ohne Rechtsfolge im Modell.
* § 5 Abs 1 bis 2: der Hundertsatz der Kürzung; die Formel ist unvollständig (siehe Befunde).
* § 5 Abs 4: Neufestsetzung bei Änderung der Berechnungsgrundlagen.
* § 6 und § 7 (Bürgermeister, Verfahren nach der BAO, eigener Wirkungsbereich): ohne Rechtsfolge im Modell.
* § 8 Abs 2 bis 4: Außerkrafttreten des Gesetzes 1968 und Änderungsgesetze; § 8 Abs 4 (Sammelnovelle 2018) nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 4, 5 Vlbg. GStBefG (Vorarlberg) | `befreitImJahr`, `wirkt`, `rundeCent`, `ewRundung`

namespace AustrianLawLean.VlbgGrStBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Entzug der Befreiung nach § 4 Abs 4. `keiner` heißt: geprüft, die Befreiung ist nicht vorzeitig beendet. -/
inductive Entzug where
  | keiner
  | wirksamIm (jahr : Nat)
  deriving DecidableEq, Repr

/-- Die Tatsachen eines Befreiungsfalls. -/
structure Fall where
  /-- § 1 Abs 1 lit a: Förderung nach einem der dort genannten Wohnbauförderungsgesetze. -/
  gefoerdert : Bool
  /-- § 1 Abs 1: Neu-, Zu- oder Umbau oder Erneuerung von Wohnraum (Tatsache). -/
  baulich : Bool
  /-- § 1 Abs 1 lit a und § 2 lit e: Nutzfläche der ganzen Wohnung (m²). -/
  nutzflaecheGesamt : Nat
  /-- § 1 Abs 1 lit b: neu geschaffene oder erneuerte Nutzfläche je Wohnung (m²). -/
  nutzflaecheNeu : Nat
  /-- § 1 Abs 1 lit a: Rollstuhlfahrer im Haushalt (zusätzlich zu mehr als fünf Personen, die aus `personen` folgen). -/
  rollstuhl : Bool
  /-- § 1 Abs 1 lit b: Zahl der Personen im Haushalt. -/
  personen : Nat
  /-- § 1 Abs 1 lit b: Dienstnehmer- oder Mietwohnung. -/
  miet : Bool
  /-- § 1 Abs 3: der Teil eines Gebäudes wurde durch den Zu- oder Umbau berührt. -/
  beruehrt : Bool
  /-- § 1 Abs 4: die Wohnungen dienen ständig der Deckung eines ganzjährigen Wohnungsbedarfs. -/
  ganzjaehrig : Bool
  /-- § 4 Abs 3: Eingang der Meldung der Vollendung bei der Baubehörde. -/
  meldung : Datum
  /-- § 4 Abs 3 zweiter Satz: früherer Beginn der Benützung oder Vermietung. -/
  benutzungFrueher : Option Datum
  /-- § 4 Abs 1: Einlangen des Antrags auf Steuerbefreiung bei der Behörde. -/
  antrag : Datum
  /-- § 108 Abs 4 BAO: Tag der Aufgabe bei der Post; `none`: nicht mit der Post geschickt. -/
  postAufgabe : Option Datum
  /-- § 4 Abs 4: vorzeitige Beendigung. -/
  entzug : Entzug

/-- Die Lage eines Eingangs zu einer Frist. `von` ist der Beginn der Frist, `rechnerisch` ihr Ende ohne Verschiebung, `eingebracht`
    der Eingang. Liegt der Eingang nach dem rechnerischen Ende, aber bis zum Ende nach § 108 Abs 3 BAO (nächster Werktag), ist
    die Lage `offen` (Lesart). Läuft die Frist durch das Frühjahr 2020 (COVID-19-Hemmung, vereinfacht: 22. März bis 30. April 2020),
    kann sich das Ende verlängert haben: ein `nein` wird dann `offen`. Ein `ja` bleibt `ja`. Gleich wie in `BgldGrStBG.Befreiung`. -/
def rechtzeitigBis (von rechnerisch eingebracht : Datum) : Wertung :=
  let r : Wertung := if Datum.le eingebracht rechnerisch then .ja
    else if Datum.le eingebracht (fristendeBao108 rechnerisch) then .offen
    else .nein
  if Datum.le von ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (fristendeBao108 rechnerisch) then
    (match r with
      | .nein => .offen
      | x => x)
  else r

/-- § 1 Abs 1 lit a: Die Grenze der Nutzfläche einer geförderten Wohnung ist 130 m², bei mehr als fünf Personen oder bei
    Rollstuhlfahrern im Haushalt 150 m².
    @key p1/abs1 -/
def grenzeLitA (personen : Nat) (rollstuhl : Bool) : Nat := if 5 < personen ∨ rollstuhl then 150 else 130

/-- § 1 Abs 1 lit b: Die Grenze der neu geschaffenen Nutzfläche je Wohnung nach Haushaltsgröße, bei Dienstnehmer- und Mietwohnungen
    80 m² (Lesart: für alle Haushaltsgrößen). `none` bei einem Haushalt ohne Person (unmögliche Eingabe; bei Mietwohnungen kommt es auf die Zahl nicht an).
    @key p1/abs1 -/
def grenzeLitB (personen : Nat) (miet : Bool) : Option Nat :=
  if miet then some 80 else
    match personen with
    | 0 => none
    | 1 => some 70
    | 2 => some 95
    | 3 => some 110
    | 4 => some 120
    | _ => some 130

/-- § 1 Abs 1 lit b in der Fassung seit 12. Mai 2023 (LVB40043334). -/
def geltungsbeginn : Datum := ⟨2023, 5, 12⟩

/-- § 1 Abs 1, 3 und 4: Gegenstand der Befreiung. Ein Teil, der vom Zu- oder Umbau nicht berührt ist, ist nicht befreit (Abs 3);
    Wohnungen, die nicht ständig dem ganzjährigen Wohnungsbedarf dienen, sind ausgenommen (Abs 4). Ein Haushalt ohne Person oder mehr neu
    geschaffene als vorhandene Nutzfläche sind unmögliche Eingaben: `offen`. Bei Vollendung vor dem 12. Mai 2023 entscheidet nur lit a
    (gleich lautend); ist sie nicht erfüllt, ist `offen`, denn lit b verwies damals auf die anrechenbare Nutzfläche des
    Wohnbauförderungsgesetzes.
    @key p1/abs1
    @key p1/abs3
    @key p1/abs4
    @nicht-modelliert 20000349/p1/abs2: Miteigentumsanteile an Wohnungseigentumsliegenschaften; nur als Tatsache, nicht gerechnet.
    -/
def gegenstand (f : Fall) (vollendung : Datum) : Wertung :=
  if f.personen = 0 ∨ f.nutzflaecheGesamt < f.nutzflaecheNeu then .offen
  else if f.beruehrt && f.ganzjaehrig && f.baulich then
    if f.gefoerdert && decide (f.nutzflaecheGesamt ≤ grenzeLitA f.personen f.rollstuhl) then .ja
    else if Datum.lt vollendung geltungsbeginn then .offen
    else match grenzeLitB f.personen f.miet with
      | none => .offen
      | some g => ofBool (decide (f.nutzflaecheNeu ≤ g))
  else .nein

/-- § 4 Abs 3: Das Bauvorhaben gilt mit dem früheren Beginn der Benützung oder Vermietung als vollendet, sonst mit dem Eingang
    der Meldung.
    @key p4/abs3 -/
def vollendetAm (f : Fall) : Datum :=
  match f.benutzungFrueher with
  | none => f.meldung
  | some b => if Datum.le b f.meldung then b else f.meldung

/-- § 4 Abs 1, § 6 Abs 3 und § 108 Abs 3 und 4 BAO: Die Zwei-Jahres-Frist ab Vollendung (Monate, Verschiebung als Lesart); bei
    Postsendung zählt die Aufgabe. Eine Aufgabe nach dem Einlangen ist unmöglich (`offen`). -/
def rechtzeitig (f : Fall) : Wertung :=
  match f.postAufgabe with
  | none => rechtzeitigBis (vollendetAm f) ((vollendetAm f).plusJahre 2) f.antrag
  | some a =>
    if Datum.le a f.antrag then rechtzeitigBis (vollendetAm f) ((vollendetAm f).plusJahre 2) a else .offen

/-- § 4 in der Fassung LGBl. Nr. 47/1991 galt bis 21. Juni 2001 (`LVB40024305`); LGBl. Nr. 30/2001 seit 22. Juni 2001. -/
def paragraphVierSeit : Datum := ⟨2001, 6, 22⟩

/-- Das Gesetz gilt seit dem 1. Jänner 1974 (§ 8 Abs 1). -/
def inkraft : Datum := ⟨1974, 1, 1⟩

/-- § 4 Abs 1 und 2: Wirkt die Befreiung im Jahr `j`? Ab dem Jahr nach der Vollendung, bei rechtzeitigem Antrag, sonst ab dem Jahr
    des Eingangs; das Ende ist das 20. Kalenderjahr nach der Vollendung (Lesart). Für Vollendungen vor dem 22. Juni 2001 galten andere
    Regeln zum Antrag und zum Vollendungsbegriff: außerhalb der 20 Jahre `nein`, sonst `offen`; vor 1974 `offen`.
    @key p4/abs1
    @key p4/abs2 -/
def wirkt (f : Fall) (j : Nat) : Wertung :=
  let v := (vollendetAm f).jahr
  if Datum.lt (vollendetAm f) inkraft then .offen
  else if j < v + 1 ∨ v + 20 < j then .nein
  else if Datum.lt (vollendetAm f) paragraphVierSeit then .offen
  else match rechtzeitig f with
    | .ja => .ja
    | .nein => if f.antrag.jahr ≤ j then .ja else .nein
    | .offen => if f.antrag.jahr ≤ j then .ja else .offen

/-- § 1 bis § 4: Die Befreiung gilt im Jahr `j`: Gegenstand, Wirkung und kein vorzeitiges Ende (das Jahr des Eintritts zählt
    noch, Lesart).
    @key p4/abs4 -/
def befreitImJahr (f : Fall) (j : Nat) : Wertung :=
  let beendet : Bool := match f.entzug with
    | .keiner => false
    | .wirksamIm e => decide (e < j)
  und (und (gegenstand f (vollendetAm f)) (wirkt f j)) (ofBool (!beendet))

/-- § 5 Abs 3 Satz 1: Der Einheitswert der nicht befreiten Teile wird auf volle 100 Euro abgerundet (Beträge in ganzen Euro). -/
def rundeEW (ew : Nat) : Nat := ew / 100 * 100

/-- § 8 Abs 3: Die Rundung nach § 5 Abs 3 gilt erst für Stichtage ab dem 1. Jänner 2002 (`none` für ältere Stichtage: die Rechtslage
    dort ist nicht modelliert).
    @nicht-modelliert 20000349/p5/abs1: Hundertsatz der Kürzung; der Wortlaut ergibt ein Verhältnis über 100 Prozent, siehe Befunde.
    @nicht-modelliert 20000349/p5/abs2: Verhältnis für den Hundertsatz, siehe Befunde.
    @nicht-modelliert 20000349/p5/abs4: Neufestsetzung bei Änderung der Grundlagen; kein Ereignis in der Eingabe.
    -/
def ewRundung (stichtagJahr ew : Nat) : Option Nat :=
  if stichtagJahr < 2002 then none else some (rundeEW ew)

/-- § 5 Abs 3 Satz 2 und 3: Der Steuermessbetrag wird auf volle Cent gerundet, Beträge bis 0,5 Cent abwärts, darüber aufwärts.
    Die Eingabe ist in Tausendstel Cent.
    @key p5/abs3 -/
def rundeCent (stichtagJahr tausendstelCent : Nat) : Option Nat :=
  if stichtagJahr < 2002 then none else some ((tausendstelCent + 499) / 1000)

/-! ## Sätze und Beispiele -/

/-- Beispiel: Eine geförderte Wohnung mit 120 m² für drei Personen. Die Meldung der Vollendung ist am 10. Mai 2025 eingegangen. -/
def beispielFall : Fall :=
  { gefoerdert := true, nutzflaecheGesamt := 120, nutzflaecheNeu := 120, rollstuhl := false, baulich := true,
    personen := 3, miet := false, beruehrt := true, ganzjaehrig := true,
    meldung := ⟨2025, 5, 10⟩, benutzungFrueher := none, antrag := ⟨2027, 5, 10⟩, postAufgabe := none, entzug := .keiner }

/-- Der Antrag am letzten Tag der Zwei-Jahres-Frist (Montag, 10. Mai 2027) ist rechtzeitig: wirksam ab 2026. -/
theorem vlbg_frist_letzter_tag : wirkt beispielFall 2026 = .ja := by decide +kernel

/-- Einen Tag später: der Antrag wirkt erst ab dem Jahr des Eingangs, 2027. -/
def beispielSpaet : Fall := { beispielFall with antrag := ⟨2027, 5, 11⟩ }

theorem vlbg_frist_einen_tag_spaeter : wirkt beispielSpaet 2026 = .nein ∧ wirkt beispielSpaet 2027 = .ja := by
  decide +kernel

/-- Die Vollendung am Donnerstag, 8. Mai 2025: die Zwei-Jahres-Frist endet am Samstag, 8. Mai 2027, und verschiebt sich nach der
    Lesart des § 108 Abs 3 BAO auf Montag, den 10. Mai. Der Antrag am Sonntag, 9. Mai 2027, ist daher `offen` (für 2026); ab 2027
    gilt die Befreiung, wenn die übrigen Voraussetzungen erfüllt sind. -/
def beispielVerschoben : Fall :=
  { beispielFall with meldung := ⟨2025, 5, 8⟩, antrag := ⟨2027, 5, 9⟩ }

theorem vlbg_frist_verschoben_offen : wirkt beispielVerschoben 2026 = .offen ∧ wirkt beispielVerschoben 2027 = .ja := by
  decide +kernel

/-- Nach dem 20. Kalenderjahr nach der Vollendung ist die Befreiung ausgeschlossen (für jeden Fall). -/
theorem nach_zwanzig_jahren (f : Fall) (j : Nat) (h : (vollendetAm f).jahr + 20 < j)
    (hi : Datum.lt (vollendetAm f) inkraft = false) : wirkt f j = .nein := by
  unfold wirkt
  simp [h, hi]

/-- Vor dem ersten Jahr nach der Vollendung ist die Befreiung ausgeschlossen (für jeden Fall). -/
theorem vor_vollendung_nein (f : Fall) (j : Nat) (h : j < (vollendetAm f).jahr + 1)
    (hi : Datum.lt (vollendetAm f) inkraft = false) : wirkt f j = .nein := by
  unfold wirkt
  simp [h, hi]

/-- Der frühere Beginn der Benützung zählt als Vollendung (§ 4 Abs 3). -/
theorem benutzung_frueher : vollendetAm { beispielFall with benutzungFrueher := some ⟨2025, 3, 1⟩ } = ⟨2025, 3, 1⟩ := by
  decide +kernel

/-- Grenzen der Nutzfläche nach Haushalt: 70 m² für eine Person, 130 m² für fünf, 80 m² für eine Mietwohnung. -/
theorem grenze_litb : grenzeLitB 1 false = some 70 ∧ grenzeLitB 5 false = some 130 ∧ grenzeLitB 1 true = some 80 := by
  decide

/-- Die Lesart ‚80 m² für alle Mietwohnungen‘: für eine Person mehr, für drei Personen weniger als nach der Tabelle. -/
theorem grenze_miet_lesart : grenzeLitB 1 true = some 80 ∧ grenzeLitB 1 false = some 70 ∧
    grenzeLitB 3 true = some 80 ∧ grenzeLitB 3 false = some 110 := by
  decide

/-- Bei einer Wohnung, die keine Mietwohnung ist, ist ein Haushalt ohne Person eine unmögliche Eingabe: `none`. -/
theorem grenze_null_personen : grenzeLitB 0 false = none := by decide

/-- Die geförderte Wohnung: 130 m² genügen, 150 m² bei Rollstuhl oder mehr als fünf Personen. -/
theorem grenze_litA : grenzeLitA 3 false = 130 ∧ grenzeLitA 6 false = 150 ∧ grenzeLitA 2 true = 150 := by decide

/-- Eine ungeförderte Mietwohnung mit 81 m² neu geschaffener Nutzfläche erfüllt die Grenze von 80 m² nicht. -/
theorem miet_81_nein : gegenstand { beispielFall with miet := true, gefoerdert := false, nutzflaecheNeu := 81 } ⟨2025, 5, 10⟩ = .nein := by
  decide +kernel

/-- Die Rundung der Steuermessbetrags-Cents (Stichtag ab 2002): 0,5 Cent abwärts, 0,501 Cent aufwärts. -/
theorem rundung_cent : rundeCent 2002 500 = some 0 ∧ rundeCent 2002 501 = some 1 ∧ rundeCent 2002 1500 = some 1 ∧
    rundeCent 2002 1501 = some 2 ∧ rundeCent 2001 500 = none := by decide

/-- Die Einheitswert-Rundung gilt erst für Stichtage ab 2002. -/
theorem ew_stichtag : ewRundung 2001 12345 = none ∧ ewRundung 2002 12345 = some 12300 := by decide

/-- Ein Haushalt mit sechs Personen: die Grenze der geförderten Wohnung ist 150 m², 140 m² sind also befreit. -/
theorem vlbg_sechs_personen :
    gegenstand { beispielFall with personen := 6, nutzflaecheGesamt := 140, nutzflaecheNeu := 140 } ⟨2025, 5, 10⟩ = .ja := by
  decide +kernel

/-- Ein Entzug im Jahr 2035: das Jahr zählt noch, danach nicht mehr (Lesart). -/
def beispielEntzug : Fall := { beispielFall with entzug := .wirksamIm 2035 }

theorem vlbg_entzug_ende : befreitImJahr beispielEntzug 2035 = .ja ∧ befreitImJahr beispielEntzug 2036 = .nein := by
  decide +kernel

/-- Die Ferien-Wohnung (nicht ganzjährig) ist ausgenommen: `nein`. -/
theorem vlbg_ferien_nein : befreitImJahr { beispielFall with ganzjaehrig := false } 2026 = .nein := by decide +kernel

/-- Vollendung 2010 (vor der Fassung 2023): eine geförderte Wohnung innerhalb von 130 m² ist befreit; ohne Förderung ist lit b nicht
    gelesen: `offen`; eine Ferienwohnung ist ausgenommen: `nein`; nach dem 20. Jahr `nein`. -/
theorem vlbg_alte_vollendung :
    befreitImJahr { beispielFall with meldung := ⟨2010, 5, 10⟩, antrag := ⟨2012, 5, 10⟩ } 2012 = .ja ∧
    befreitImJahr { beispielFall with meldung := ⟨2010, 5, 10⟩, antrag := ⟨2012, 5, 10⟩, gefoerdert := false } 2012 = .offen ∧
    befreitImJahr { beispielFall with meldung := ⟨2010, 5, 10⟩, antrag := ⟨2012, 5, 10⟩, ganzjaehrig := false } 2012 = .nein ∧
    befreitImJahr { beispielFall with meldung := ⟨2010, 5, 10⟩, antrag := ⟨2012, 5, 10⟩ } 2031 = .nein := by
  decide +kernel

/-- Vollendung vor dem 22. Juni 2001: im Zeitraum `offen`, außerhalb `nein`; vor 1974 `offen`. -/
theorem vlbg_sehr_alte_vollendung :
    wirkt { beispielFall with meldung := ⟨2000, 5, 10⟩, antrag := ⟨2001, 2, 1⟩ } 2002 = .offen ∧
    wirkt { beispielFall with meldung := ⟨2000, 5, 10⟩, antrag := ⟨2001, 2, 1⟩ } 2021 = .nein ∧
    wirkt { beispielFall with meldung := ⟨1973, 5, 10⟩, antrag := ⟨1973, 8, 1⟩ } 1975 = .offen := by
  decide +kernel

/-- **Die Aufgabe bei der Post wahrt die Frist** (Ende Montag, 10. Mai 2027): aufgegeben am 10., eingelangt am 14.: ab 2026; ohne
    Post erst ab 2027. -/
theorem vlbg_postaufgabe :
    wirkt { beispielFall with antrag := ⟨2027, 5, 14⟩, postAufgabe := some ⟨2027, 5, 10⟩ } 2026 = .ja ∧
    wirkt { beispielFall with antrag := ⟨2027, 5, 14⟩ } 2026 = .nein ∧
    wirkt { beispielFall with postAufgabe := some ⟨2027, 5, 11⟩ } 2026 = .offen := by
  decide +kernel

/-- Unmögliche Eingaben (kein Haushalt, mehr neu als insgesamt): `offen`. -/
theorem vlbg_unmoeglich :
    befreitImJahr { beispielFall with personen := 0 } 2026 = .offen ∧
    befreitImJahr { beispielFall with nutzflaecheNeu := 121 } 2026 = .offen := by
  decide +kernel

set_option maxRecDepth 100000 in
/-- Ränder: genau die Grenzfläche; Vollendung am 12. Mai 2023, am 22. Juni 2001 und am 1. Jänner 1974; Aufgabe am Tag des
    Einlangens und nach Fristende. -/
theorem vlbg_raender :
    gegenstand { beispielFall with nutzflaecheGesamt := 130, nutzflaecheNeu := 130 } ⟨2025, 5, 10⟩ = .ja ∧
    gegenstand { beispielFall with gefoerdert := false, nutzflaecheGesamt := 110, nutzflaecheNeu := 110 } ⟨2025, 5, 10⟩ = .ja ∧
    gegenstand { beispielFall with gefoerdert := false, nutzflaecheGesamt := 110, nutzflaecheNeu := 110 } geltungsbeginn = .ja ∧
    rechtzeitig { beispielFall with antrag := ⟨2027, 5, 10⟩, postAufgabe := some ⟨2027, 5, 10⟩ } = .ja ∧
    rechtzeitig { beispielFall with antrag := ⟨2027, 5, 20⟩, postAufgabe := some ⟨2027, 5, 11⟩ } = .nein ∧
    wirkt { beispielFall with meldung := ⟨2001, 6, 21⟩, antrag := ⟨2001, 7, 2⟩ } 2002 = .offen ∧
    wirkt { beispielFall with meldung := ⟨2001, 6, 22⟩, antrag := ⟨2001, 7, 2⟩ } 2002 = .ja ∧
    wirkt { beispielFall with meldung := ⟨1973, 12, 31⟩ } 3000 = .offen ∧
    wirkt { beispielFall with meldung := ⟨1974, 1, 1⟩ } 3000 = .nein := by
  decide +kernel

end AustrianLawLean.VlbgGrStBG
