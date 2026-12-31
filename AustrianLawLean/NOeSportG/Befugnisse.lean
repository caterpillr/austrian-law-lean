import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Sportgesetz: Schischulbewilligung, Schilehrerzulassung, Bergführerbefugnis und Helmpflicht (§§ 15, 26, 26b, 26c, 28)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Stand 29. Dezember 2026 (Gesetzesnummer `20000652`, Zitat „NÖ SportG“).
Modelliert ist die Fassung ab 18. November 2020 für § 15 (`LNO40052094`) und § 28 (`LNO40020086`, seit 8. Juni 2016; die
Verweise in § 28 Abs 1 zielen auf die Gliederung des § 15 ab 18. November 2020). § 26 (`LNO40005859`), § 26b (`LNO40005861`) und
§ 26c (`LNO40005862`) gelten seit 1. Jänner 2015 in diesem Wortlaut. Für Stichtage vor dem 18. November 2020 gibt das Modell
für Schischulen und Bergführer kein Urteil (`nichtGeregelt`), weil die frühere Fassung von § 15 (bis 17. November 2020) nicht
modelliert ist.

Zitate (wörtlich, Fassung 29. Dezember 2026):
* **§ 15 Abs 1**: „Der Betrieb einer Schischule bedarf der Bewilligung der Bezirksverwaltungsbehörde.“
* **§ 15 Abs 2** (Eingang): „Die Bewilligung ist für ein beantragtes Gebiet zu erteilen, wenn der Bewerber im angestrebten Standort
  über einen geeigneten Sammelplatz und ein eigenes Schischulbüro verfügt und folgende Voraussetzungen erfüllt:“
* **§ 15 Abs 2 Z 3**: „Vollendung des 24. Lebensjahres,“
* **§ 15 Abs 2 Z 7**: „Abschluss einer Haftpflichtversicherung.“
* **§ 26 Abs 1**: „Zur Schilehrerausbildung dürfen nur Personen zugelassen werden, die das siebzehnte Lebensjahr vollendet haben
  und die erforderliche Verläßlichkeit besitzen.“
* **§ 26b**: „Die Erziehungsberechtigten und Begleitpersonen müssen sicherstellen, dass Minderjährige bis zum vollendeten 15.
  Lebensjahr beim Befahren von Schipisten und pistenähnlichem freien Gelände beim Wintersport einen handelsüblichen Wintersporthelm
  tragen.“
* **§ 26c**: „Die Erziehungsberechtigten und Begleitpersonen müssen sicherstellen, dass Minderjährige bis zum vollendeten 15.
  Lebensjahr, wenn sie im Freien außerhalb von Hausgärten auf Landflächen, die keine Straßen mit öffentlichem Verkehr sind,“
* **§ 28 Abs 1**: „Die Bezirksverwaltungsbehörde hat einer Person auf ihren Antrag die Befugnis als Bergführer zu verleihen, wenn
  sie die Bestimmungen des § 15 Abs. 2 Z 1, 2 sowie 4 - 7 erfüllt.“

Rechtsprechung (nur Fundstelle, nicht ausgewertet): LVwG Niederösterreich, AV-1262/001-2022 und AV-976/001-2023 (13. 9. 2023,
ECLI:AT:LVWGNI:2023:LVwG.AV.1262.001.2022) zu § 1 und LVwG AV-1001/001-2017 (19. 10. 2018, ECLI:AT:LVWGNI:2018:LVwG.AV.1001.001.2017)
zu §§ 11 und 12. Diese Bestimmungen sind hier nicht modelliert. VwGH 21. 3. 2001, 99/10/0155 (ECLI:AT:VWGH:2001:1999100155.X01 und .X02) zu § 28 Abs 2 in der Fassung LGBl. 5710-1, also vor
der hier modellierten Fassung: die fachliche Befähigung war damals an eine Ausbildung nach einer Verordnung von 1979 gebunden.
Das Modell übernimmt diesen Abs 2 nicht (siehe Nicht modelliert). Weitere Treffer der Abfrage (LVwG „SportG NÖ 1997“, neun;
VwGH „SportG NÖ 1991“, zwei) sind nicht gelesen. Für Stichtage vor dem 1. Jänner 2015 (Fassung § 26 und § 26b) gibt
`schilehrerNichtAusgeschlossen` `offen` und `helmWinter` `none`.

## Geltungsbeginn

Gelesen: § 36 (Inkrafttreten am 1. Juli 1997, Außerkrafttreten des Gesetzes LGBl. 5710-1) und die Fassungsnachweise der einzelnen
Paragraphen. Übergangsbestimmungen zu § 15 und § 28 (Fassungen 2016 und 2020) sind nicht gelesen; deshalb gibt das Modell für
Stichtage vor dem 18. November 2020 kein Urteil (`nichtGeregelt`). Das Modell kennt keine Übergangsregel für bestehende
Schischulbewilligungen; sie wären eine Eingabe.

## Annahmen und Lesarten

1. **Vollendung des Lebensjahres (§ 15 Abs 2 Z 3, § 26 Abs 1, § 26b).** Das Lebensjahr ist mit Beginn des Geburtstags vollendet
   (`Grundlagen/Lebensalter`, § 903 ABGB). Lesart: Der Text sagt den Stichtag nicht; das Modell rechnet mit dem Tag der Entscheidung.
2. **Stichtag der Bewilligung** ist der Tag der Entscheidung, nicht der Antragstag (Lesart; § 15 Abs 2 sagt nur „erfüllt“).
3. **Die Aufzählung des § 15 Abs 2 ist vollständig** und jede Voraussetzung ist notwendig: Die Bewilligung ist nur zu erteilen, wenn
   alle Punkte erfüllt sind. Mehr als die Aufzählung wird nicht geprüft.
4. **Bergführer (§ 28 Abs 1)** nennen Z 1, 2 und 4 bis 7, nicht Z 3 (Alter); die Z 6 (fachliche Befähigung und praktische Betätigung) gilt, und das Modell nimmt die praktische Betätigung als eigene Wertung auf. Das Modell liest die Aufzählung als abschließend. Ob
   der Gesetzgeber das Alter damit absichtlich weglässt, sagt der Text nicht; der Befund gilt für den Wortlaut dieser Fassung.
5. **Helmpflicht unter 15 (§ 26b)**: Adressaten sind die Erziehungsberechtigten und Begleitpersonen, die sicherstellen müssen,
   dass das Kind den Helm trägt; das Kind selbst ist nicht Adressat der Vorschrift. Die Pflicht gilt, solange das 15. Lebensjahr
   nicht vollendet ist. Am 15. Geburtstag selbst ist das Lebensjahr vollendet, die Pflicht endet also an diesem Tag (Lesart;
   Gegenlesart: bis zum Ablauf des 15. Geburtstags, dann gälte die Pflicht am Geburtstag noch). Das Befahren der Piste ist eine Eingabe.
6. **Ergebnistypen**: `nein` nur bei einer feststehenden Tatsache (Alter, fehlende Haftpflicht) oder einem `nein` einer Wertung.
   `offen`, wo eine Wertung offen ist. `nichtGeregelt` für Stichtage vor der Fassung. Eine Wertung ist nie als Bool gepresst.
7. **Wertungen** (Zuverlässigkeit, Eignung, fachliche Befähigung, Sammelplatz, Staatsbürgerschaft) sind Eingaben. Das Modell
   entscheidet keine davon.

## Nicht modelliert

* § 14 (Begriff der Erwerbsmäßigkeit; nur mittelbar über § 27 genannt).
* § 15a (Gesellschaften, Geschäftsführer), § 16 (Schischulgebiet). §§ 17 bis 21 (Verfahren, Anzeigen, Vertreter, Fortbetrieb,
  Entziehung) stehen in `NOeSportG.Fortbetrieb`.
* § 26 Abs 2 (Ausbildungsinhalte, Katalog) und Abs 3 (Verordnung der Landesregierung, nicht gelesen); § 26 Abs 1 nur als notwendige Bedingung (siehe `schilehrerNichtAusgeschlossen`).
* § 26a (Sorgfalt im Wintersport, allgemein).
* §§ 22 bis 25 (NÖ Schilehrerverband), § 27 (Begriff der Bergführertätigkeit), § 28 Abs 2 und 3 (Anlage A.7), § 29 (Fortbildung), § 30 Abs 1 (Erlöschen). § 28 Abs 4 und 5 sowie §§ 30a, 30b stehen in `NOeSportG.Anerkennung`, §§ 30c bis 30h in `NOeSportG.Berufsausweis`.
* § 30i (Abwicklung über IMI), § 31 (Ehrungen), § 32 (Strafen bis 2.200 Euro), § 35, § 36 (Schlussbestimmungen).

## Gleichheit der Gründe

Die Bergführerbefugnis verlangt die Eingaben der Schischulbewilligung, bis auf den Sammelplatz und das Alter. Das Modell führt beide
Funktionen mit demselben Eingabetyp (`Bewerber`); die Funktion für Bergführer liest das Geburtsdatum nicht.
-/
-- Modultabelle: §§ 15, 26, 26b, 26c, 28 NÖ Sportgesetz (Schischule, Schilehrer, Helm, Bergführer) | `alter_schlaegt_offen`, `haftpflicht_schlaegt_offen`

namespace AustrianLawLean.NOeSportG.Befugnisse

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Fassung von § 15 und § 28 ab 18. November 2020 (`LNO40052094`, `LNO40020086`). -/
def fassungAb : Datum := ⟨2020, 11, 18⟩

/-- Ergebnis einer Prüfung nach dem NÖ Sportgesetz. -/
inductive Ergebnis where
  /-- Die Voraussetzungen sind erfüllt. -/
  | ja
  /-- Eine Voraussetzung fehlt, oder eine Wertung hat `nein` ergeben. -/
  | nein
  /-- Eine Wertung ist nicht entschieden und keine feststehende Tatsache steht entgegen. -/
  | offen
  /-- Der Stichtag liegt vor der Fassung, die das Modell kennt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Eingaben für eine Schischulbewilligung (§ 15 Abs 2) und eine Bergführerbefugnis (§ 28 Abs 1). Tatsachen sind Pflichtfelder,
Wertungen sind Eingaben ohne Voreinstellung. -/
structure Bewerber where
  /-- Geburtstag (für § 15 Abs 2 Z 3 und § 26 Abs 1). -/
  geburt : Datum
  /-- § 15 Abs 2 Z 1: Staatsbürgerschaft (Österreich, EU/EWR, Gleichstellung nach Staatsvertrag). -/
  staatsbuergerschaft : Wertung
  /-- § 15 Abs 2 Z 2: die erforderliche geistige Eignung. -/
  geistigeEignung : Wertung
  /-- § 15 Abs 2 Z 4: Zuverlässigkeit im Sinne des § 95 Abs 1 GewO 1994. -/
  zuverlaessig : Wertung
  /-- § 15 Abs 2 Z 5: körperliche Eignung. -/
  koerperlichGeeignet : Wertung
  /-- § 15 Abs 2 Z 6 und Abs 3: fachliche Befähigung durch die Abschlussprüfung nach Anlage A.8 (Bergführer: Anlage A.7, § 28 Abs 2).
  `ja` auch, wenn die Ausübung nach den §§ 30a, 30b wegen anerkannter Ausbildungsnachweise zu gestatten ist (siehe `NOeSportG.Anerkennung`, hier nicht verknüpft). -/
  fachlichBefaehigt : Wertung
  /-- § 15 Abs 2 Z 6: „praktische Betätigung“ (Wortlaut: „fachliche Befähigung und praktische Betätigung“). -/
  praktischeBetaetigung : Wertung
  /-- § 15 Abs 2 Z 7: Haftpflichtversicherung besteht (Tatsache). -/
  haftpflicht : Bool
  /-- § 15 Abs 2 Eingang: geeigneter Sammelplatz und eigenes Schischulbüro am angestrebten Standort. -/
  sammelplatzUndBuero : Wertung

/-- § 15 Abs 2 Z 3: Vollendung des 24. Lebensjahres am Stichtag (Lebensjahr mit Beginn des Geburtstags vollendet). -/
def alter24 (geburt stichtag : Datum) : Bool :=
  Datum.vollendetAmAnfang geburt stichtag 24

/-- § 15 Abs 2 (Schischulbewilligung): Feststehende Ausschlüsse (Alter nach Z 3, fehlende Haftpflicht nach Z 7) gehen vor den
offenen Wertungen. Sonst entscheidet die Verknüpfung „und“ aller übrigen Wertungen. -/
def bewilligung (b : Bewerber) (stichtag : Datum) : Ergebnis :=
  if Datum.lt stichtag fassungAb then .nichtGeregelt
  else if !alter24 b.geburt stichtag || !b.haftpflicht then .nein
  else
    match [b.staatsbuergerschaft, b.geistigeEignung, b.zuverlaessig, b.koerperlichGeeignet, b.fachlichBefaehigt,
        b.praktischeBetaetigung, b.sammelplatzUndBuero].foldl und ja with
    | ja => .ja
    | nein => .nein
    | offen => .offen

/-- § 28 Abs 1 (Bergführer): Die Voraussetzungen sind § 15 Abs 2 Z 1, 2 sowie 4 bis 7. Z 3 (Alter) und der Sammelplatz gehören nicht
dazu; das Ergebnis liest das Geburtsdatum nicht. -/
def bergfuehrer (b : Bewerber) (stichtag : Datum) : Ergebnis :=
  if Datum.lt stichtag fassungAb then .nichtGeregelt
  else if !b.haftpflicht then .nein
  else
    match [b.staatsbuergerschaft, b.geistigeEignung, b.zuverlaessig, b.koerperlichGeeignet, b.fachlichBefaehigt,
        b.praktischeBetaetigung].foldl und ja with
    | ja => .ja
    | nein => .nein
    | offen => .offen

/-- § 26 und § 26b gelten in diesem Wortlaut seit 1. Jänner 2015. -/
def ab2015 : Datum := ⟨2015, 1, 1⟩

/-- § 26 Abs 1 („dürfen nur … zugelassen werden, die …“): Die Bedingungen sind notwendig, nicht hinreichend. Das Ergebnis sagt
daher nur, ob das Alter (feststehend, `nein` bei Unterschreitung) oder die Verläßlichkeit (Wertung) der Zulassung entgegensteht.
Ein `ja` heißt „steht nicht entgegen“, nicht „ist zugelassen“. Die Vollendung zählt ab dem Geburtstag. -/
def schilehrerNichtAusgeschlossen (geburt stichtag : Datum) (verlaesslich : Wertung) : Wertung :=
  if Datum.lt stichtag ab2015 then offen
  else if Datum.vollendetAmAnfang geburt stichtag 17 then verlaesslich else nein

/-- § 26b (Lesart, siehe Kopf Nr. 5): Die Erziehungsberechtigten und Begleitpersonen müssen dafür sorgen, dass Minderjährige unter
15 beim Befahren von Schipisten und pistenähnlichem freien Gelände einen Helm tragen. Ergebnis: die Pflicht besteht. -/
def helmWinter (geburt stichtag : Datum) (befaehrt : Bool) : Option Bool :=
  if Datum.lt stichtag ab2015 then none else some (befaehrt && !Datum.vollendetAmAnfang geburt stichtag 15)

/-- § 26c (wie § 26b eine Pflicht der Erziehungsberechtigten und Begleitpersonen): Helm beim Radfahren für Minderjährige unter 15, im
Freien außerhalb von Hausgärten auf Landflächen, die keine Straßen mit öffentlichem Verkehr sind. `faehrtOderMitgenommen`: das
Kind fährt selbst Rad oder wird von einem Radfahrer mitgenommen. Die Pflicht auf öffentlichen Straßen folgt nicht aus dieser
Bestimmung: `none` heißt „nicht hier geregelt“. Eine Strafe nennt § 32 weder für § 26b noch für § 26c. -/
def helmRad (geburt stichtag : Datum) (faehrtOderMitgenommen imFreienAusserHausgarten strasseMitOeffentlichemVerkehr : Bool) :
    Option Bool :=
  if Datum.lt stichtag ab2015 || strasseMitOeffentlichemVerkehr then none
  else some (faehrtOderMitgenommen && imFreienAusserHausgarten && !Datum.vollendetAmAnfang geburt stichtag 15)

/-- § 30 Abs 2: Ist die Befugnis als Bergführer zu entziehen? Wenn eine Voraussetzung für die Verleihung nach § 28 nachträglich
weggefallen ist oder die körperliche Sicherheit der Gäste auf Grund erwiesener Tatsachen nicht mehr gewährleistet erscheint.
`offen` vor dem 1. Jänner 2015. -/
def bergfuehrerEntzug (stichtag : Datum) (voraussetzungWeggefallen sicherheitNichtGewaehrleistet : Wertung) : Wertung :=
  if Datum.lt stichtag ab2015 then offen else oder voraussetzungWeggefallen sicherheitNichtGewaehrleistet

/-! ## Sätze -/

/-- **Satz (Alter ist für Bergführer ohne Wirkung; entfaltet nur die Definition):** Das Geburtsdatum ändert das Ergebnis der Bergführerbefugnis nicht,
weil § 28 Abs 1 die Z 3 nicht nennt. -/
theorem bergfuehrer_alter_ohne_wirkung (b : Bewerber) (g stichtag : Datum) :
    bergfuehrer b stichtag = bergfuehrer { b with geburt := g } stichtag := by
  rfl

/-- **Satz (feststehendes Alter schlägt offene Wertungen):** Ist das 24. Lebensjahr am Stichtag nicht vollendet, ist das Ergebnis
`nein`, auch wenn eine Wertung offen ist. -/
theorem alter_schlaegt_offen (b : Bewerber) (stichtag : Datum) (hfass : Datum.lt stichtag fassungAb = false)
    (halter : alter24 b.geburt stichtag = false) : bewilligung b stichtag = .nein := by
  unfold bewilligung
  simp [hfass, halter]

/-- **Satz (fehlende Haftpflicht schlägt offene Wertungen):** Ohne Haftpflichtversicherung ist das Ergebnis `nein`, auch wenn eine
Wertung offen ist. -/
theorem haftpflicht_schlaegt_offen (b : Bewerber) (stichtag : Datum) (hfass : Datum.lt stichtag fassungAb = false)
    (hhaft : b.haftpflicht = false) : bewilligung b stichtag = .nein := by
  unfold bewilligung
  simp [hfass, hhaft]

/-- **Satz (Schilehrer vor dem 17. Geburtstag):** Vor der Vollendung des 17. Lebensjahres steht der Zulassung `nein` entgegen,
unabhängig von der Verläßlichkeit. -/
theorem schilehrer_vor_17 (geburt stichtag : Datum) (w : Wertung) (hf : Datum.lt stichtag ab2015 = false)
    (h : Datum.vollendetAmAnfang geburt stichtag 17 = false) :
    schilehrerNichtAusgeschlossen geburt stichtag w = nein := by
  unfold schilehrerNichtAusgeschlossen
  simp [hf, h]

/-- **Satz (Helmpflicht endet mit dem 15. Geburtstag, Lesart):** Ist das 15. Lebensjahr am Stichtag vollendet, besteht keine Pflicht
nach § 26b, auch beim Befahren einer Piste. -/
theorem helm_nach_15 (geburt stichtag : Datum) (befaehrt : Bool) (hf : Datum.lt stichtag ab2015 = false)
    (h : Datum.vollendetAmAnfang geburt stichtag 15 = true) :
    helmWinter geburt stichtag befaehrt = some false := by
  unfold helmWinter
  simp [hf, h]

/-! ## Beispiele -/

/-- Ein Bewerber, bei dem jede Wertung `ja` ist. Das Geburtsdatum wird je Beispiel gesetzt. -/
def musterBewerber (g : Datum) : Bewerber :=
  { geburt := g, staatsbuergerschaft := ja, geistigeEignung := ja, zuverlaessig := ja,
    koerperlichGeeignet := ja, fachlichBefaehigt := ja, praktischeBetaetigung := ja, haftpflicht := true,
    sammelplatzUndBuero := ja }

/-- Beispiel (ja): 25 Jahre alt am 1. Juni 2026, alle Voraussetzungen erfüllt. -/
example : bewilligung (musterBewerber ⟨2001, 3, 1⟩) ⟨2026, 6, 1⟩ = .ja := by decide

/-- Beispiel (nein, Alter): 22 Jahre alt am 1. Juni 2026, sonst alles erfüllt. Die Schischule braucht 24 Jahre. -/
example : bewilligung (musterBewerber ⟨2003, 6, 2⟩) ⟨2026, 6, 1⟩ = .nein := by decide

/-- Beispiel (Vollendung am Geburtstag): am 24. Geburtstag selbst ist das 24. Lebensjahr vollendet (Beginn des Tages). -/
example : bewilligung (musterBewerber ⟨2002, 6, 1⟩) ⟨2026, 6, 1⟩ = .ja := by decide

/-- Beispiel (Bergführer, 20 Jahre alt): Die Altersgrenze des § 15 gilt nicht. Das Ergebnis ist `ja`, die Schischule wäre `nein`. -/
example : bergfuehrer (musterBewerber ⟨2006, 1, 15⟩) ⟨2026, 6, 1⟩ = .ja := by decide

example : bewilligung (musterBewerber ⟨2006, 1, 15⟩) ⟨2026, 6, 1⟩ = .nein := by decide

/-- Beispiel (offen): eine Wertung ist offen, Alter und Versicherung sind erfüllt. -/
example : bewilligung { musterBewerber ⟨2001, 3, 1⟩ with geistigeEignung := offen } ⟨2026, 6, 1⟩ = .offen := by decide

/-- Beispiel (feststehend schlägt offen): dieselbe offene Wertung, aber ohne Haftpflicht. Das Ergebnis ist `nein`. -/
example : bewilligung { musterBewerber ⟨2001, 3, 1⟩ with geistigeEignung := offen, haftpflicht := false } ⟨2026, 6, 1⟩ = .nein := by
  decide

/-- Beispiel (vor der Fassung): ein Stichtag von 2019 gibt kein Urteil. -/
example : bewilligung (musterBewerber ⟨2001, 3, 1⟩) ⟨2019, 6, 1⟩ = .nichtGeregelt := by decide

/-- Beispiel (Schilehrer): am 17. Geburtstag selbst steht nur die Verläßlichkeit (hier `ja`) noch entgegen; einen Tag davor `nein`. -/
example : schilehrerNichtAusgeschlossen ⟨2009, 6, 1⟩ ⟨2026, 6, 1⟩ ja = ja := by decide

example : schilehrerNichtAusgeschlossen ⟨2009, 6, 2⟩ ⟨2026, 6, 1⟩ ja = nein := by decide

/-- Beispiel (Helm): ein Kind, das am 14. Juni 2026 Ski fährt, braucht den Helm; am 15. Geburtstag nicht mehr (Lesart). -/
example : helmWinter ⟨2012, 6, 14⟩ ⟨2026, 6, 14⟩ true = some true := by decide

example : helmWinter ⟨2011, 6, 14⟩ ⟨2026, 6, 14⟩ true = some false := by decide

example : helmWinter ⟨2005, 6, 14⟩ ⟨2014, 12, 31⟩ true = none := by decide

/-- Beispiel (Helm, Vortag des 15. Geburtstags): am 14. Juni 2026 besteht die Pflicht, wenn der 15. Geburtstag am 15. Juni ist. -/
example : helmWinter ⟨2011, 6, 15⟩ ⟨2026, 6, 14⟩ true = some true := by decide

/-- Beispiel (Schischule, Vortag des 24. Geburtstags): 2002-06-02 Geborene sind am 1. Juni 2026 noch 23 Jahre alt. -/
example : bewilligung (musterBewerber ⟨2002, 6, 2⟩) ⟨2026, 6, 1⟩ = .nein := by decide

/-- Beispiel (Rad): ein 10-jähriges Kind im Wald (keine Straße mit öffentlichem Verkehr) braucht den Helm, im Hausgarten nicht; auf
einer öffentlichen Straße gibt diese Bestimmung keine Antwort. -/
example : helmRad ⟨2016, 3, 1⟩ ⟨2026, 6, 1⟩ true true false = some true := by decide

example : helmRad ⟨2016, 3, 1⟩ ⟨2026, 6, 1⟩ true false false = some false := by decide

example : helmRad ⟨2016, 3, 1⟩ ⟨2026, 6, 1⟩ false true false = some false := by decide

example : helmRad ⟨2016, 3, 1⟩ ⟨2026, 6, 1⟩ true true true = none := by decide

example : helmRad ⟨2011, 6, 1⟩ ⟨2026, 6, 1⟩ true true false = some false := by decide

example : helmRad ⟨2016, 3, 1⟩ ⟨2014, 6, 1⟩ true true false = none := by decide

example : bergfuehrerEntzug ⟨2026, 6, 1⟩ ja nein = ja := by decide
example : bergfuehrerEntzug ⟨2026, 6, 1⟩ nein nein = nein := by decide
example : bergfuehrerEntzug ⟨2026, 6, 1⟩ offen nein = offen := by decide
example : bergfuehrerEntzug ⟨2014, 6, 1⟩ ja ja = offen := by decide

/-- Beispiel (Rad, Vortag des 15. Geburtstags): die Pflicht besteht noch. -/
example : helmRad ⟨2011, 6, 2⟩ ⟨2026, 6, 1⟩ true true false = some true := by decide

end AustrianLawLean.NOeSportG.Befugnisse
