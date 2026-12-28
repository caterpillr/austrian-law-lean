import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.TKBG.Anmeldung
import AustrianLawLean.TKBG.Aufnahme

/-!
# Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Versorgungsauftrag und Vermittlung (§§ 2 Abs 12, 22, 22a)

Wortlaut aus dem RIS, Fassung vom 27. Dezember 2026 (Gesetzesnummer 20000439), CC BY 4.0.

§ 2 Abs 12, Dokumentnummer LTI40049360:

„Ganztägiges und ganzjähriges Angebot ist das Vorhandensein einer für die Eltern in einer angemessenen Entfernung
zum Wohnsitz oder Arbeitsplatz erreichbaren Kinderbetreuungsgruppe, die a) durchgängig während des gesamten
Kinderbetreuungsjahres mit einer Unterbrechung von höchstens fünf Wochen, b) mindestens 45 Stunden in der Woche,
c) werktags an vier Tagen von Montag bis Freitag jeweils mindestens 9 1/2 Stunden und d) mit dem Angebot eines
Mittagessens geführt wird.“

§ 22 Abs 1, Dokumentnummer LTI40053202:

„Betreuungsplätze in Waldkindergärten oder in Waldkindergartengruppen sind hierbei nur zu berücksichtigen, wenn
die Eltern des zu betreuenden Kindes dieser Betreuungsform zustimmen.“

§ 22a Abs 1 bis 3, Dokumentnummer LTI40053197:

„Die Gemeinden haben für jedes nach § 22d Abs. 1 und 2 angemeldete Kind, das den Hauptwohnsitz in der Gemeinde hat
und spätestens im kommenden Kinderbetreuungsjahr das zweite Lebensjahr vollendet, einen Kinderbetreuungsplatz zu
vermitteln (Vermittlungsauftrag).“

„Der Vermittlungsauftrag gilt dann als erfüllt, wenn für die im Abs. 1 genannten Kinder ein Platz in einer
Kinderbetreuungseinrichtung vermittelt wurde, der a) in der Hauptwohnsitzgemeinde des Kindes oder in einer
angemessenen Entfernung zu dieser liegt, oder b) mit Zustimmung der Eltern weiter vom Hauptwohnsitz des Kindes
entfernt liegt. Dies gilt für die Vermittlung eines sonstigen Betreuungsplatzes oder eines Betreuungsplatzes in
einem Waldkindergarten nur dann, wenn die Eltern des zu betreuenden Kindes der jeweiligen Betreuungsform
zustimmen.“

„Kann der Vermittlungsauftrag nach Abs. 1 in einem konkreten Fall weder durch das Angebot an Betreuungsplätzen in
der Gemeinde noch durch Kooperationen mit anderen Gemeinden bzw. privaten Erhaltern erfüllt werden, so ist die
Koordinierungsstelle (§ 22b) unverzüglich, jedoch spätestens bis zum Ablauf der im § 22e Abs. 3 festgelegten
Frist, zu informieren.“

## Geltungsbeginn

§ 22 Abs 1 und § 22a gelten seit 1. Dezember 2025, § 22 Abs 2 bis 6 seit 1. Jänner 2026 (LGBl. Nr. 71/2025,
Art. II Abs 1 und 2). Der Vermittlungsauftrag betrifft hier die Kinderbetreuungsjahre ab 2026/27; davor
antwortet das Modell `none`. § 2 Abs 12 ist in der Fassung ab 1. September 2023 (`LTI40049360`) gelesen; frühere
Fassungen sind nicht verglichen.

## Rechtsprechung

Gesucht am 27. Dezember 2026 in den Entscheidungstexten (`ris.py judikatur`, Suchworte ‚Kinderbetreuungsgesetz UND
Tirol‘): LVwG 16 Treffer, VwGH 2, VfGH und ordentliche Gerichte keiner. Die Treffer sind nach Normenangabe und Auszügen
gesichtet, die Erwägungen nur bei der folgenden Entscheidung gelesen.

LVwG Tirol 29. September 2022, LVwG-2022/32/2418-1 (ECLI:AT:LVWGTI:2022:LVwG.2022.32.2418.1), zu § 24, bemerkt für die
damalige Rechtslage nebenbei, der Behörde folgend, dass in Tirol kein Rechtsanspruch auf einen Kindergartenplatz bestehe. Die
Entscheidung ist älter als § 22a; ob Eltern aus dem Vermittlungsauftrag einen Anspruch haben, sagt das Modell nicht.

## Lesart

* **Alter.** Ob ein Kind mit Geburtstag am 1. September das Lebensjahr noch mit Ablauf des 31. August vollendet
  (VwGH 95/08/0240) oder erst mit Beginn des Geburtstags (§§ 902, 903 ABGB), entscheidet der Text nicht; an diesem
  Tag ist das Ergebnis `offen`.
* **Unterbrechung.** Eine Unterbrechung von höchstens 35 Kalendertagen ist erlaubt; mehr als 35 Tage
  zusammen nicht; mehrere kurze, zusammen höchstens 35 Tage, sind `offen` (‚mit einer Unterbrechung‘).

* **Art der Meldung.** Eine Abmeldung ist keine Anmeldung. Bei einer Änderungsmeldung und bei einer Anmeldung vor dem
  1. Dezember ist offen, ob das Kind als ‚angemeldet‘ gilt.
* **Weg der Anmeldung.** Vorausgesetzt ist, dass die Meldung auf einem Weg des § 22d Abs 1 eingebracht ist
  (`TKBG.Anmeldung.wegVorgesehen`).

## Befunde

* **Nur die rechtzeitig Angemeldeten.** Der Vermittlungsauftrag nach § 22a Abs 1 nennt Kinder, die ‚nach § 22d Abs. 1
  und 2 angemeldet‘ sind, also nicht nach Abs 3 im laufenden Jahr. Für sie gibt Abs 1 keinen Auftrag
  (`unterjaehrig_kein_auftrag`).

## Nicht modelliert

* § 1 Abs 2 (Ausnahmen vom Geltungsbereich, etwa Praxiskindergärten, der Betreuungsteil ganztägiger Schulen,
  Schülerheime): Vorausgesetzt ist eine Einrichtung, für die das Gesetz gilt.
* § 22 Abs 2 bis 6 (Bedarfserhebung, Maßnahmendarstellung, Verordnung): Verfahren ohne Zahl oder Frist, die ein
  Ergebnis ändert.
* § 22b (Koordinierungsstelle, Aufgaben) und § 22c (Vermittlungsplattform): Organisation.
* Der Vermittlungsauftrag nach § 22e Abs 2 steht in `TKBG.Aufnahme`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 Abs 12, 22, 22a TKBG (Tirol): ganztägiges Angebot, Vermittlungsauftrag der Gemeinde ab zwei Jahren, Erfüllung | `unterjaehrig_kein_auftrag`, `angebot_grenzen_tkbg`

namespace AustrianLawLean.TKBG.Versorgung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Ganztägiges und ganzjähriges Angebot (§ 2 Abs 12) -/

/-- Die Tatsachen zu einer Gruppe. -/
structure Gruppe where
  /-- Erreichbar in angemessener Entfernung zum Wohnsitz oder Arbeitsplatz. -/
  angemessenErreichbar : Wertung
  /-- Schließzeiten im Kinderbetreuungsjahr, je Block in Kalendertagen. -/
  schliessbloecke : List Nat
  /-- Wochenöffnung in Minuten. -/
  wochenMinuten : Nat
  /-- Öffnung an den Tagen Montag bis Freitag in Minuten. -/
  tagesMinuten : List Nat
  mittagessen : Bool

/-- lit a: höchstens eine Unterbrechung von höchstens fünf Wochen. -/
def unterbrechungErfuellt (bloecke : List Nat) : Wertung :=
  if 35 < bloecke.sum then .nein
  else if (bloecke.filter (fun n => decide (0 < n))).length ≤ 1 then .ja
  else .offen

/-- § 2 Abs 12 lit a bis d und die Erreichbarkeit. Von `tagesMinuten` zählen nur die ersten fünf Einträge (Montag bis
    Freitag). -/
def ganztaegig (g : Gruppe) : Wertung :=
  if 2700 ≤ g.wochenMinuten ∧ 4 ≤ ((g.tagesMinuten.take 5).filter (fun m => decide (570 ≤ m))).length ∧ g.mittagessen = true then
    Wertung.und g.angemessenErreichbar (unterbrechungErfuellt g.schliessbloecke)
  else .nein

/-- § 2 Abs 12 in der gelesenen Fassung (ab 1. September 2023). -/
def geltungsbeginnAngebot : Datum := ⟨2023, 9, 1⟩

/-- `ganztaegig` an einem Stichtag; vor dem 1. September 2023 `offen` (Fassung nicht verglichen). -/
def ganztaegigAm (stichtag : Datum) (g : Gruppe) : Wertung :=
  if Datum.lt stichtag geltungsbeginnAngebot then .offen else ganztaegig g

/-! ## Vermittlungsauftrag (§§ 22, 22a) -/

/-- Welcher Platz. -/
inductive Platzart where
  | einrichtung
  | waldkindergarten
  | sonstiger
  deriving DecidableEq, Repr

/-- @key 20000439/p22/abs1/satz2
    @nicht-modelliert 20000439/p22/abs1/satz1: Gewährleistungsauftrag mit dem Maßstab der Vereinbarkeit (Wertung);
    seine Bedingung für private Einrichtungen steht hier, der Begriff des Angebots in `ganztaegig`.
    @nicht-modelliert 20000439/p22/abs2: Verfahren der Bedarfserhebung (jährlich, zwei Jahre voraus, drei Altersgruppen).
    @nicht-modelliert 20000439/p22/abs3: Datenlieferung der Landesregierung.
    @nicht-modelliert 20000439/p22/abs4: Kriterien der Erhebung, Wertungen.
    @nicht-modelliert 20000439/p22/abs5: Maßnahmendarstellung und Befassung des Gemeinderats.
    @nicht-modelliert 20000439/p22/abs6: Verordnungsermächtigung.
    § 22 Abs 1 Sätze 1 und 2: Zählt ein Platz für das Angebot der Gemeinde? Eine private Einrichtung nur, wenn die
    Gemeinde ihren Betrieb mit Geld oder Sachmitteln unterstützt (`privatOhneUnterstuetzung` = nein); ein
    Waldkindergartenplatz nur mit Zustimmung der Eltern. `true` heißt nur, dass die Sätze den Platz nicht ausschließen. -/
def zaehltFuerAngebot (art : Platzart) (zustimmung privatOhneUnterstuetzung : Bool) : Bool :=
  !privatOhneUnterstuetzung && match art with
  | .waldkindergarten => zustimmung
  | _ => true

/-- Das Ergebnis zum Vermittlungsauftrag. -/
inductive Auftrag where
  | besteht
  /-- Nach § 22a Abs 1 nicht; andere Grundlagen (etwa § 22e Abs 2) bleiben. -/
  | nachAbs1Nicht
  | offen
  deriving DecidableEq, Repr

/-- Vollendet das Kind spätestens im Kinderbetreuungsjahr `jahr` das zweite Lebensjahr? Nach der Ablaufregel
    (vollendet mit Ende des Vortags) und nach der Anfangsregel verschieden am 1. September. -/
def zweiVollendet (geburt : Datum) (jahr : Nat) : Wertung :=
  let ende : Datum := ⟨jahr + 1, 8, 31⟩
  if Datum.vollendetAmAnfang geburt ende 2 then .ja
  else if Datum.vollendetBisAblauf geburt ende 2 then .offen
  else .nein

/-- @key 20000439/p22a/abs1
    § 22a Abs 1: der Auftrag der Gemeinde für ein Kind zur Meldung `m` (Zeitlage nach `Anmeldung.lage`), die auf einem
    Weg des § 22d Abs 1 eingebracht ist (Annahme). `none` vor 2026/27. -/
def vermittlungsauftrag (geburt : Datum) (hauptwohnsitzInGemeinde : Bool) (m : Anmeldung.Meldung) : Option Auftrag :=
  if m.jahr < 2026 then none
  else if m.art == .abmeldung then some .nachAbs1Nicht
  else
    let offenOderNicht : Auftrag :=
      if hauptwohnsitzInGemeinde = false then .nachAbs1Nicht
      else match zweiVollendet geburt m.jahr with
        | .nein => .nachAbs1Nicht
        | _ => .offen
    match Anmeldung.lage m with
    | .imFenster =>
      if m.art == .aenderung then some offenOderNicht
      else if hauptwohnsitzInGemeinde = false then some .nachAbs1Nicht
      else match zweiVollendet geburt m.jahr with
        | .ja => some .besteht
        | .offen => some .offen
        | .nein => some .nachAbs1Nicht
    | .endeOffen | .nichtErforderlich | .vorBeginn => some offenOderNicht
    | _ => some .nachAbs1Nicht

/-- Ein vermittelter Platz (§ 22a Abs 2). -/
structure Platz where
  art : Platzart
  inHauptwohnsitzgemeinde : Bool
  entfernungAngemessen : Wertung
  /-- Zustimmung der Eltern zu einem weiter entfernten Platz. -/
  zustimmungEntfernung : Bool
  /-- Zustimmung der Eltern zur Betreuungsform (Waldkindergarten oder sonstiger Platz). -/
  zustimmungArt : Bool

/-- @key 20000439/p22a/abs2
    § 22a Abs 2: Ist der Auftrag mit diesem Platz erfüllt? -/
def erfuellt (p : Platz) : Wertung :=
  if p.art != .einrichtung && !p.zustimmungArt then .nein
  else Wertung.oder (Wertung.ofBool (p.inHauptwohnsitzgemeinde || p.zustimmungEntfernung)) p.entfernungAngemessen

/-- § 22a in Kraft seit 1. Dezember 2025 (LGBl. Nr. 71/2025, Art. II Abs 1). -/
def geltungsbeginnVermittlung : Datum := ⟨2025, 12, 1⟩

/-- `erfuellt` an einem Stichtag (Tag der Vermittlung); vor dem 1. Dezember 2025 `offen`. -/
def erfuelltAm (stichtag : Datum) (p : Platz) : Wertung :=
  if Datum.lt stichtag geltungsbeginnVermittlung then .offen else erfuellt p

/-- @key 20000439/p22a/abs3
    § 22a Abs 3: spätester Tag, die Koordinierungsstelle zu informieren (die Frist des § 22e Abs 3); `unverzüglich`
    verlangt der Text daneben. -/
def koordinierungSpaetestens (jahr : Nat) (hort : Bool) : Option Datum :=
  Aufnahme.zuweisungBis .gemeinde jahr hort

/-! ## Sätze -/

private def meldung (tag : Datum) : Anmeldung.Meldung := ⟨2027, tag, false, .anmeldung, false⟩

/-- § 22a Abs 1 für 2027/28: wer bis 31. August 2028 zwei wird; am 1. September 2026 geboren ist es offen, einen Tag
    später nicht mehr. -/
theorem alter_grenze_tkbg :
    vermittlungsauftrag ⟨2026, 8, 31⟩ true (meldung ⟨2027, 1, 15⟩) = some .besteht ∧
      vermittlungsauftrag ⟨2026, 9, 1⟩ true (meldung ⟨2027, 1, 15⟩) = some .offen ∧
      vermittlungsauftrag ⟨2026, 9, 2⟩ true (meldung ⟨2027, 1, 15⟩) = some .nachAbs1Nicht ∧
      vermittlungsauftrag ⟨2023, 5, 5⟩ false (meldung ⟨2027, 1, 15⟩) = some .nachAbs1Nicht := by
  decide +kernel

/-- Wer im laufenden Jahr (§ 22d Abs 3) oder nach dem Ende meldet, hat nach § 22a Abs 1 keinen Auftrag; am
    verlängerten Ende offen; bei aufrechtem Vertrag braucht es keine neue Anmeldung und der Fall ist offen. -/
theorem unterjaehrig_kein_auftrag :
    vermittlungsauftrag ⟨2023, 5, 5⟩ true (meldung ⟨2027, 10, 1⟩) = some .nachAbs1Nicht ∧
      vermittlungsauftrag ⟨2023, 5, 5⟩ true (meldung ⟨2027, 3, 15⟩) = some .nachAbs1Nicht ∧
      vermittlungsauftrag ⟨2023, 5, 5⟩ true (meldung ⟨2027, 2, 1⟩) = some .offen ∧
      vermittlungsauftrag ⟨2023, 5, 5⟩ true ⟨2027, ⟨2027, 1, 15⟩, false, .anmeldung, true⟩ = some .offen ∧
      vermittlungsauftrag ⟨2023, 5, 5⟩ true ⟨2025, ⟨2025, 1, 15⟩, false, .anmeldung, false⟩ = none := by
  decide +kernel

/-- Eine Abmeldung in der Anmeldezeit ist keine Anmeldung; bei einer Änderungsmeldung und bei einer Anmeldung am
    30. November 2026 ist offen. -/
theorem meldungsart :
    vermittlungsauftrag ⟨2023, 5, 5⟩ true ⟨2027, ⟨2027, 1, 15⟩, false, .abmeldung, false⟩ = some .nachAbs1Nicht ∧
      vermittlungsauftrag ⟨2023, 5, 5⟩ true ⟨2027, ⟨2027, 1, 15⟩, false, .aenderung, false⟩ = some .offen ∧
      vermittlungsauftrag ⟨2023, 5, 5⟩ true ⟨2027, ⟨2027, 1, 15⟩, false, .aenderung, true⟩ = some .offen ∧
      vermittlungsauftrag ⟨2023, 5, 5⟩ false ⟨2027, ⟨2027, 1, 15⟩, false, .aenderung, true⟩ = some .nachAbs1Nicht ∧
      vermittlungsauftrag ⟨2023, 5, 5⟩ true (meldung ⟨2026, 11, 30⟩) = some .offen := by
  decide +kernel

/-- § 22a Abs 2: in der Gemeinde erfüllt; weiter weg nur mit Zustimmung; Waldkindergarten nur mit Zustimmung; bei
    offener Entfernung offen. -/
theorem erfuellung_beispiele_tkbg :
    erfuellt ⟨.einrichtung, true, .nein, false, false⟩ = .ja ∧
      erfuellt ⟨.einrichtung, false, .nein, false, false⟩ = .nein ∧
      erfuellt ⟨.einrichtung, false, .nein, true, false⟩ = .ja ∧
      erfuellt ⟨.einrichtung, false, .ja, false, false⟩ = .ja ∧
      erfuellt ⟨.einrichtung, false, .offen, false, false⟩ = .offen ∧
      erfuellt ⟨.waldkindergarten, true, .ja, false, false⟩ = .nein ∧
      erfuellt ⟨.waldkindergarten, true, .ja, false, true⟩ = .ja ∧
      erfuellt ⟨.sonstiger, true, .ja, true, false⟩ = .nein := by
  decide

/-- Ein Platz, mit dem der Auftrag erfüllt ist, ist ein Platz mit Zustimmung zur Form, wenn er keine Einrichtung ist. -/
theorem erfuellt_braucht_zustimmung (p : Platz) (h : erfuellt p = .ja) (hn : p.art ≠ .einrichtung) :
    p.zustimmungArt = true := by
  cases hz : p.zustimmungArt
  · simp [erfuellt, hz, hn] at h
  · rfl

example : (⟨.sonstiger, true, .ja, false, true⟩ : Platz).zustimmungArt = true :=
  erfuellt_braucht_zustimmung _ (by decide) (by decide)

example : zaehltFuerAngebot .waldkindergarten false false = false ∧ zaehltFuerAngebot .waldkindergarten true false = true ∧
    zaehltFuerAngebot .einrichtung false false = true ∧ zaehltFuerAngebot .sonstiger false false = true ∧
    zaehltFuerAngebot .einrichtung true true = false := by decide

example : koordinierungSpaetestens 2027 false = some ⟨2027, 3, 31⟩ ∧ koordinierungSpaetestens 2027 true = some ⟨2027, 6, 1⟩ ∧
    koordinierungSpaetestens 2025 false = none := by decide

/-- § 2 Abs 12 an den Grenzen: 45 Stunden (2700 Minuten), vier Tage zu 9 1/2 Stunden, eine Unterbrechung von 35
    Tagen und Mittagessen. -/
theorem angebot_grenzen_tkbg :
    let t := [570, 570, 570, 570, 420]
    ganztaegig ⟨.ja, [35], 2700, t, true⟩ = .ja ∧
      ganztaegig ⟨.ja, [36], 2700, t, true⟩ = .nein ∧
      ganztaegig ⟨.ja, [21, 14], 2700, t, true⟩ = .offen ∧
      ganztaegig ⟨.ja, [], 2699, t, true⟩ = .nein ∧
      ganztaegig ⟨.ja, [], 2700, [570, 570, 570, 569, 600], true⟩ = .ja ∧
      ganztaegig ⟨.ja, [], 2700, [570, 570, 570, 569], true⟩ = .nein ∧
      ganztaegig ⟨.ja, [], 2700, [570, 570, 570, 0, 0, 570], true⟩ = .nein ∧
      ganztaegig ⟨.ja, [], 2700, t, false⟩ = .nein ∧
      ganztaegig ⟨.nein, [], 2700, t, true⟩ = .nein ∧
      ganztaegig ⟨.offen, [], 2700, t, true⟩ = .offen := by
  decide

/-- Am Tag vor dem Geltungsbeginn offen, am ersten Tag nach dem Text. -/
theorem stichtag_grenzen_tkbg_versorgung :
    erfuelltAm ⟨2025, 11, 30⟩ ⟨.einrichtung, true, .ja, false, false⟩ = .offen ∧
      erfuelltAm ⟨2025, 12, 1⟩ ⟨.einrichtung, true, .ja, false, false⟩ = .ja ∧
      ganztaegigAm ⟨2023, 8, 31⟩ ⟨.ja, [], 2700, [570, 570, 570, 570], true⟩ = .offen ∧
      ganztaegigAm ⟨2023, 9, 1⟩ ⟨.ja, [], 2700, [570, 570, 570, 570], true⟩ = .ja := by
  decide

end AustrianLawLean.TKBG.Versorgung
