import AustrianLawLean.BAO.Fristen
import AustrianLawLean.BAO.Zahlungsfolgen
import AustrianLawLean.Grundlagen.Datum

/-!
# Beschwerdezinsen, Umsatzsteuerzinsen und Stundungszinsen (§§ 205a bis 205c, 212, 212b, 323c BAO)

Fassung: RIS 26.12.2026, BAO (Gesetzesnummer `10003940`) § 205a (`NOR40246308`), § 205b (`NOR40130708`), § 205c (`NOR40263546`), § 212 (`NOR40254851`), § 212b (`NOR40161287`),
§ 204 (`NOR40246305`). CC BY 4.0.

## Was das Modul rechnet

Zinsen nach Tagen: `zinsCent` mit dem Tageszinssatz nach § 204 Abs 4 (365 Tage, vier Kommastellen), dieselbe Rechnung wie bei den
Anspruchszinsen (`BAO.Zahlungsfolgen.zinsen`). Der Basiszinssatz ist Eingabe in Basispunkten, als Liste von Abschnitten (Tage,
Basiszinssatz) in zeitlicher Folge: Ein Wechsel des Satzes ist ein neuer Abschnitt. Die Freigrenze und die Rundung auf Cent gelten für
die Summe aller Abschnitte (`ueberAbschnitte`, `zinsenAus`). Die Tage der Abschnitte müssen zusammen den Zinszeitraum ergeben, sonst ist
das Ergebnis offen. Im Repo liegen keine Basiszinssätze.

* Beschwerdezinsen (§ 205a): Voraussetzungen und Betrag (`beschwerdezinsen`).
* Umsatzsteuerzinsen (§ 205c): Beginn und Ende je Fall (`ustZeitraum`), Geltung ab dem 20. Juli 2022 (`ustAnwendbar`),
  Antrag nach Abs 3 (`ustAntragsfristEnde`, `ustAntragZulaessig`) samt Zeitraum und Betrag der zusätzlichen Verzinsung
  (`ustZusatzTage`, `ustZusatzZinsen`), Versagung (`ustVersagbar`).
* Stundungszinsen (§ 212 Abs 2): tageweise, mit den Sondersätzen des § 323c Abs 13 (`stundungsSatzBp`, `stundungszinsen`) und mit der
  Regel für Landes- und Gemeindeabgaben (§ 212b Z 1, `stundungszinsenLand`). Für Ansuchen bis 31. Dezember 2023 gilt die frühere
  Schwelle von 750 Euro (§ 323 Abs 76).

Als Zinszeitraum zählt jeder Tag von seinem Beginn (einschließlich) bis zum Ende (ausschließlich), wie bei den Anspruchszinsen.

## Rechtsprechung

VwGH, abgefragt am 26. Dezember 2026 (`ris.py judikatur "BAO §205a" --gericht Vwgh`, 15 Treffer, die ersten zehn gelesen); `BAO §205c`
ebenfalls abgefragt, ohne Rechtssatz zur Fassung seit 2022.
* **VwGH Ra 2024/13/0037** (ECLI:AT:VWGH:2024:RA2024130037.L02): »Beschwerdezinsen stehen im Zusammenhang mit Selbstbemessungsabgaben nur insoweit zu, als Abgaben über den selbstberechneten Betrag hinaus entrichtet wurden.« (`abweichendCent`)
* **VwGH Ra 2016/13/0034** (ECLI:AT:VWGH:2017:RA2016130034.L01): Wurde weder eine Abgabenschuldigkeit entrichtet noch später herabgesetzt, stehen keine Beschwerdezinsen zu; keine analoge Anwendung.
* **VwGH Ra 2020/16/0006** (ECLI:AT:VWGH:2020:RA2020160006.L03): § 205a findet auf Landes- und Gemeindeabgaben keine Anwendung (§ 205b).
* **VwGH Ro 2015/15/0044** (ECLI:AT:VWGH:2017:RO2015150044.J03): »Dies gilt gleichermaßen für Stundungszinsen und die entsprechende Festsetzungsfreigrenze des § 212 Abs. 2 BAO bzw. § 212b Z 1 BAO von 50 EUR bzw. 10 EUR.« Die Grenze wird nicht je Abgabe geteilt; dass sie auch nicht je Zeitabschnitt geteilt wird, ist die Lesart des Modells (`zinsenAus`).
* **EuGH 12. 5. 2021, C-844/19 (CS und technoRent International), ECLI:EU:C:2021:378** (CELLAR, abgefragt am 26. Dezember 2026): Die Erstattung eines Vorsteuerüberschusses (Art 183 der Richtlinie 2006/112/EG) ist zu verzinsen, wenn sie nicht innerhalb einer angemessenen Frist erfolgt. Deshalb heißt außerhalb von § 205c das Ergebnis offen, nicht ‚keine Zinsen‘.
* **VwGH Ro 2017/15/0035** (ECLI:AT:VWGH:2021:RO2017150035.J08): Vor § 205c hat der VwGH für Umsatzsteueransprüche eine Rechtsanalogie zu den Zinstatbeständen der BAO zugelassen (Unionsrecht); das rechnet dieses Modul nicht, es antwortet für solche Fälle nicht.

## Spannungen

**Wortlautfragen:**
- § 205a Abs 3 Satz 1 („als ein Bescheid in Punkten angefochten wird“) ist auf eine Herabsetzung nach § 295 Abs 2a (Abs 2a) nicht
  zugeschnitten: Dort gibt es keine Anfechtung. Ist der abweichend angefochtene Betrag dort kleiner als der Herabsetzungsbetrag, bleibt
  das Ergebnis offen.

## Befunde

* **Annahme** (`ustZeitraum`) — § 205c „ab dem 91. Tag nach“ zählt den 91. Tag nach dem Ereignistag mit.
* **Gerechnet** (`bao_stundungszinsen_vor_2024_nur_ueber_750`) — Wer bis Ende 2023 um Zahlungserleichterung angesucht hat, zahlt bei
  höchstens 750 Euro keine Stundungszinsen.
* **Annahme** (`stundungszinsen`) — Vor dem 1. Juni 2012 ist der Zinssatz nicht gelesen: offen.
* **Annahme** (`beschwerdezinsen`) — Für Herabsetzungen, die vor dem 20. Juli 2022 bekannt gegeben wurden, lässt sich nicht sagen, ob
  Zinstage mit Anspruchs- oder Umsatzsteuerzinsen abzuziehen sind (§ 205a Abs 3 Satz 2 gab es noch nicht): offen.

## Nicht modelliert

* § 205a Abs 2 (Inhalt des Antrags) ist nur als Vollständigkeit geprüft (`antragVollstaendig`), ob eine Angabe inhaltlich genügt, beurteilt
  die Behörde.
* Die Verbuchung der Zinsen und ihr Ausweis; die Festsetzung mit Bescheid.
* § 205c Abs 3 Satz 3: Die Einbringung über FinanzOnline und die drei Angaben sind Eingaben.

@nicht-modelliert 10003940/p323c/abs11-12: Stundungen und Ratenzahlungen von März 2020 bis Jänner 2022 sind abgelaufene Übergangsregeln.
@nicht-modelliert 10003940/p212b/z1/satz3: Aufhebungsvermerk zu Z 2.
@nicht-modelliert 10003940/p323c/abs1: Unterbrechung von Fristen im Frühjahr 2020, abgelaufene Übergangsregel.
@nicht-modelliert 10003940/p323c/abs4: COVID-19-Sonderregel außerhalb von Zinsen und Zuschlägen.
@nicht-modelliert 10003940/p323c/abs6: Abgelaufene COVID-19-Sonderregel.
@nicht-modelliert 10003940/p323c/abs7: Abgelaufene COVID-19-Sonderregel.
@nicht-modelliert 10003940/p323c/abs8: Abgelaufene COVID-19-Sonderregel.
@nicht-modelliert 10003940/p323c/abs9: Abgelaufene COVID-19-Sonderregel.
@nicht-modelliert 10003940/p323c/abs10: Abgelaufene COVID-19-Sonderregel.
@nicht-modelliert 10003940/p323c/abs11a: Abgelaufene Stundungsregel.
@nicht-modelliert 10003940/p323c/abs11b: Abgelaufene Stundungsregel.
@nicht-modelliert 10003940/p323c/abs11c: Abgelaufene Stundungsregel.
@nicht-modelliert 10003940/p323c/abs14: Anspruchs- und Stundungszinsen für 2019 und 2020 sind abgeschlossen; die Stundungszinsen dieser Zeit
rechnet `stundungsSatzBp` (Abs 13).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 205a bis 205c, 212 Abs 2, 212b BAO, Zinsen | `bao_beschwerdezinsen_ab_50_euro`, `bao_beschwerdezinsen_nicht_landesabgaben`, `bao_ustzinsen_ab_91_tag`, `bao_stundungszinsen_pause_2020`, `bao_stundungszinsen_land_nur_ueber_200_euro`

namespace AustrianLawLean.BAO.Verzinsung205a

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender kalender2026)

/-! ## Zinsen nach Tagen (§ 204 Abs 4) -/

/-- Zinsen in Cent: Basis in Cent, Jahressatz in Basispunkten, Zahl der Tage. Der Tageszinssatz wird auf vier Kommastellen (in Prozent)
    gerundet (365 Tage), die Summe auf volle Cent kaufmännisch.
    @key 10003940/p204/abs4 -/
def zinsCent (basis satzBp tage : Nat) : Nat :=
  (basis * ((satzBp * 100 + 182) / 365) * tage + 500000) / 1000000

/-- Zahl der Zinstage zwischen Beginn (einschließlich) und Ende (ausschließlich). -/
def tage (beginn ende : Datum) : Nat := ende.toTag - beginn.toTag

/-- Die Rechnung stimmt mit den Anspruchszinsen (`BAO.Zahlungsfolgen.zinsen`) überein: Nachforderung von 1 000 Euro zum Steuerjahr 2024,
    Bescheid am 1. Jänner 2026, Basiszinssatz 1,53 %: 92 Tage zu 3,53 %. -/
theorem bao_zinscent_wie_anspruchszinsen :
    Zahlungsfolgen.zinsen .einkommensteuer 2024 ⟨2026, 1, 1⟩ 153 10000000 (.nachforderung 0 0) =
      .betragCent (zinsCent 10000000 353 (tage ⟨2025, 10, 1⟩ ⟨2026, 1, 1⟩)) := by
  decide +kernel

/-! ## Zinszeitraum in Abschnitten -/

/-- Die Tage aller Abschnitte zusammen. Ein Abschnitt ist (Tage, Basiszinssatz in Basispunkten). -/
def abschnittsTage (basis : List (Nat × Int)) : Nat := (basis.map Prod.fst).sum

/-- Die gemeinsame Summe über die Abschnitte: `wert erster tage basisBp` gibt den Beitrag eines Abschnitts, `erster` ist die Tagnummer
    seines ersten Tages. `none`, sobald ein Abschnitt keinen Beitrag hat. -/
def ueberAbschnitte (wert : Nat → Nat → Int → Option Nat) : Nat → List (Nat × Int) → Option Nat
  | _, [] => some 0
  | start, (n, b) :: rest =>
    match wert start n b, ueberAbschnitte wert (start + n) rest with
    | some a, some c => some (a + c)
    | _, _ => none

/-- Beitrag eines Abschnitts bei einem festen Aufschlag auf den Basiszinssatz; `none` bei negativem Gesamtsatz. -/
def mitAufschlag (betrag : Nat) (aufschlagBp : Int) (_erster tage : Nat) (basisBp : Int) : Option Nat :=
  if basisBp + aufschlagBp < 0 then none else some (betrag * (((basisBp + aufschlagBp).toNat * 100 + 182) / 365) * tage)

/-! ## Beschwerdezinsen (§§ 205a, 205b) -/

/-- Wodurch die bereits entrichtete Abgabenschuld herabgesetzt wurde. -/
inductive Herabsetzung where
  /-- Ihre Höhe hing unmittelbar oder mittelbar von der Erledigung einer Bescheidbeschwerde ab (Abs 1). -/
  | beschwerde
  /-- Herabsetzung aufgrund von § 295 Abs 2a (Abs 2a). -/
  | paragraph295Abs2a
  /-- Anderer Grund. -/
  | sonst
  deriving DecidableEq, Repr

/-- Der Antrag nach Abs 1 oder 2a. -/
structure Antrag where
  /-- Bezeichnung der Bescheidbeschwerde (lit a). -/
  beschwerdeBezeichnet : Bool
  /-- Bezeichnung des herabsetzenden Bescheides oder Erkenntnisses (lit b). -/
  bescheidBezeichnet : Bool
  /-- Angaben zur Bemessungsgrundlage der Zinsen (lit c). -/
  bemessungAngegeben : Bool
  deriving DecidableEq, Repr

/-- Ob der Antrag die drei Angaben enthält (Abs 2).
    @key 10003940/p205a/abs2/satz1, 10003940/p205a/abs2/lita, 10003940/p205a/abs2/litb, 10003940/p205a/abs2/litc -/
def antragVollstaendig (a : Antrag) : Bool := a.beschwerdeBezeichnet && a.bescheidBezeichnet && a.bemessungAngegeben

/-- Die Angaben zu einem Antrag auf Beschwerdezinsen. -/
structure Sachverhalt where
  herabsetzung : Herabsetzung
  /-- Ist es eine Landes- oder Gemeindeabgabe (§ 205b)? -/
  landOderGemeinde : Bool
  antrag : Bool
  /-- Bereits entrichteter Betrag, um den herabgesetzt wird, in Cent. -/
  herabgesetztCent : Nat
  /-- Der Teil des Betrags, bei dem der Bescheid in Punkten angefochten wurde, in denen er vom Anbringen abweicht, oder für den kein
      Anbringen vorliegt (Abs 3 Satz 1), in Cent. -/
  abweichendCent : Nat
  /-- Tag der Entrichtung. -/
  entrichtet : Datum
  /-- Tag der Bekanntgabe des herabsetzenden Bescheides oder Erkenntnisses. -/
  bekanntgabe : Datum
  /-- Zinstage desselben Zeitraums, für die Anspruchszinsen (§ 205) oder Umsatzsteuerzinsen (§ 205c) anfallen. -/
  andereZinstage : Nat
  deriving Repr

/-- Ergebnis. -/
inductive Zinsen where
  | betragCent (cent : Nat)
  /-- Unter der Freigrenze: nicht festzusetzen. -/
  | nichtFestzusetzen
  /-- § 205a gilt nicht (Landes- oder Gemeindeabgabe, kein Antrag, anderer Grund) oder es gibt keinen zinsfähigen Betrag. -/
  | keinAnspruch
  | offen
  deriving DecidableEq, Repr

/-- Rundet die Summe über alle Abschnitte kaufmännisch auf Cent und prüft die Freigrenze an der Summe. -/
def zinsenAus (grenzeCent : Nat) : Option Nat → Zinsen
  | none => .offen
  | some s =>
    let c := (s + 500000) / 1000000
    if c < grenzeCent then .nichtFestzusetzen else .betragCent c

/-- Ein ausgegebener Betrag erreicht die Freigrenze. -/
theorem zinsenAus_ab_grenze (g : Nat) (o : Option Nat) (c : Nat) (h : zinsenAus g o = .betragCent c) : g ≤ c := by
  unfold zinsenAus at h
  cases o with
  | none => cases h
  | some s =>
    dsimp only at h
    split at h
    · cases h
    · cases h; omega

/-- Der Beginn der Verzinsung: die Entrichtung, frühestens der 1. Jänner 2012 (§ 323 Abs 29). -/
def beginn205a (entrichtet : Datum) : Datum :=
  if entrichtet.lt ⟨2012, 1, 1⟩ then ⟨2012, 1, 1⟩ else entrichtet

/-- Ab wann § 205a die Herabsetzung erfasst (§ 323 Abs 29: Herabsetzungen ab 1. Jänner 2012; Abs 2a ab 1. September 2019, § 323
    Abs 62). -/
def anwendbar205a (h : Herabsetzung) (bekanntgabe : Datum) : Bool :=
  match h with
  | .beschwerde => Datum.le ⟨2012, 1, 1⟩ bekanntgabe
  | .paragraph295Abs2a => Datum.le ⟨2019, 9, 1⟩ bekanntgabe
  | .sonst => false

/-- Die zinsfähigen Tage: der Zeitraum ab Entrichtung bis zur Bekanntgabe, abzüglich der Tage mit Anspruchs- oder Umsatzsteuerzinsen
    (Abs 3 Satz 2). -/
def tage205a (s : Sachverhalt) : Nat := tage (beginn205a s.entrichtet) s.bekanntgabe - s.andereZinstage

/-- § 205a: Beschwerdezinsen zu 2 % über dem Basiszinssatz (`basis` in Abschnitten, zusammen die Zinstage `tage205a`). Nur auf Antrag;
    bei Abs 1 nur, soweit abweichend angefochten wurde (Abs 3 Satz 1); unter 50 Euro nicht festzusetzen. Ein negativer Gesamtsatz bleibt
    offen. § 205a Abs 3 Satz 2 steht erst seit dem 20. Juli 2022 (`NOR40246308`) im Text; eine Übergangsregel dazu gibt es nicht. Fallen
    bei einer früher bekannt gegebenen Herabsetzung andere Zinstage an, ist das Ergebnis offen (Lesart).
    @key 10003940/p205a/abs1, 10003940/p205a/abs2a, 10003940/p205a/abs3/satz1, 10003940/p205a/abs3/satz2, 10003940/p205a/abs4/satz1,
      @key 10003940/p205a/abs4/satz2, 10003940/p205b/t1 -/
def beschwerdezinsen (s : Sachverhalt) (basis : List (Nat × Int)) : Zinsen :=
  if s.landOderGemeinde || !s.antrag || !anwendbar205a s.herabsetzung s.bekanntgabe then .keinAnspruch
  else if s.andereZinstage ≠ 0 ∧ s.bekanntgabe.lt ⟨2022, 7, 20⟩ then .offen
  else
    let soweit := min s.herabgesetztCent s.abweichendCent
    if s.herabsetzung == .paragraph295Abs2a && soweit < s.herabgesetztCent then .offen
    else if soweit = 0 ∨ tage205a s = 0 then .keinAnspruch
    else if abschnittsTage basis ≠ tage205a s then .offen
    else zinsenAus 5000 (ueberAbschnitte (mitAufschlag soweit 200) 0 basis)

/-- Für Landes- und Gemeindeabgaben gibt es keine Beschwerdezinsen (§ 205b). -/
theorem bao_beschwerdezinsen_nicht_landesabgaben (s : Sachverhalt) (b : List (Nat × Int)) (h : s.landOderGemeinde = true) :
    beschwerdezinsen s b = .keinAnspruch := by
  simp [beschwerdezinsen, h]

/-- Ohne Antrag gibt es keine Beschwerdezinsen. -/
theorem bao_beschwerdezinsen_nur_auf_antrag (s : Sachverhalt) (b : List (Nat × Int)) (h : s.antrag = false) :
    beschwerdezinsen s b = .keinAnspruch := by
  simp [beschwerdezinsen, h]

/-- Ein ausgegebener Betrag erreicht 50 Euro (§ 205a Abs 4 Satz 2). -/
theorem bao_beschwerdezinsen_ab_50_euro (s : Sachverhalt) (b : List (Nat × Int)) (c : Nat) (h : beschwerdezinsen s b = .betragCent c) :
    5000 ≤ c := by
  unfold beschwerdezinsen at h
  dsimp only at h
  repeat' split at h
  all_goals first | (cases h; done) | exact zinsenAus_ab_grenze _ _ _ h

/-! ## Umsatzsteuerzinsen (§ 205c) -/

/-- Die Fälle des § 205c Abs 1 und 2 (Z 1 Gutschrift, Z 2 Nachforderung). -/
inductive UstFall where
  /-- Abs 1 Z 1 lit a: in der Voranmeldung erklärter Überschuss. -/
  | gutschriftVoranmeldung
  /-- Abs 1 Z 1 lit b: Gutschrift aufgrund einer Festsetzung, soweit in der Voranmeldung geltend gemacht. -/
  | gutschriftFestsetzung
  /-- Abs 1 Z 1 lit c: Gutschrift aufgrund der Festsetzung infolge der Jahreserklärung. -/
  | gutschriftJahr
  /-- Abs 1 Z 2 lit a: Vorauszahlung aus einer verspätet eingereichten Voranmeldung. -/
  | nachforderungVerspaetet
  /-- Abs 1 Z 2 lit b: Nachforderung aufgrund einer Abgabenfestsetzung. -/
  | nachforderungFestsetzung
  /-- Abs 1 Z 2 lit c: Nachforderung aufgrund der Festsetzung infolge der Jahreserklärung. -/
  | nachforderungJahr
  /-- Abs 2 Z 1 lit a: Unterschiedsbetrag, Gutschrift, noch kein Veranlagungsbescheid. -/
  | unterschiedGutschriftVor
  /-- Abs 2 Z 1 lit b: Unterschiedsbetrag, Gutschrift, danach. -/
  | unterschiedGutschriftNach
  /-- Abs 2 Z 2 lit a: Unterschiedsbetrag, Nachforderung, noch kein Veranlagungsbescheid. -/
  | unterschiedNachforderungVor
  /-- Abs 2 Z 2 lit b: Unterschiedsbetrag, Nachforderung, danach. -/
  | unterschiedNachforderungNach
  deriving DecidableEq, Repr

/-- Ob der Fall eine Gutschrift ist (Abs 1 Z 1 und Abs 2 Z 1). -/
def istGutschrift : UstFall → Bool
  | .gutschriftVoranmeldung | .gutschriftFestsetzung | .gutschriftJahr | .unterschiedGutschriftVor | .unterschiedGutschriftNach => true
  | _ => false

/-- Der Beginn der Verzinsung: bei den Fällen mit „91. Tag“ der 91. Tag nach dem Anker (Einlangen der Voranmeldung bzw. der
    Jahreserklärung oder Fälligkeit), bei lit c bzw. lit b der Nachforderung der 1. Oktober des Folgejahres des Jahres des Ankers. -/
def ustBeginn (f : UstFall) (anker : Datum) : Datum :=
  match f with
  | .nachforderungJahr | .unterschiedNachforderungNach => ⟨anker.jahr + 1, 10, 1⟩
  | _ => anker.plusTage 91

/-- Der Zeitraum bis zu dem Ende, das die Bestimmung nennt (Verbuchung, Bekanntgabe oder Einlangen der Voranmeldung).
    Anker: bei Gutschriften das Einlangen der Voranmeldung bzw. der Jahreserklärung, bei Nachforderungen die Fälligkeit der Vorauszahlung,
    bei lit c und Abs 2 Z 2 lit b das Jahr, für das veranlagt wird.
    @key 10003940/p205c/abs1/satz1, 10003940/p205c/abs1/z1/satz1, 10003940/p205c/abs1/z1/lita, 10003940/p205c/abs1/z1/litb,
      @key 10003940/p205c/abs1/z1/litc, 10003940/p205c/abs1/z2/satz1, 10003940/p205c/abs1/z2/lita, 10003940/p205c/abs1/z2/litb,
      @key 10003940/p205c/abs1/z2/litc, 10003940/p205c/abs2/satz1, 10003940/p205c/abs2/z1/satz1, 10003940/p205c/abs2/z1/lita,
      @key 10003940/p205c/abs2/z1/litb, 10003940/p205c/abs2/z2/satz1, 10003940/p205c/abs2/z2/lita, 10003940/p205c/abs2/z2/litb -/
def ustZeitraum (f : UstFall) (anker ende : Datum) : Nat := tage (ustBeginn f anker) ende

/-- § 205c in der Fassung BGBl. I Nr. 108/2022 ist seit dem 20. Juli 2022 in Kraft; § 323 Abs 75 bestimmt die Anwendung je Fall.
    Gutschriften nach Abs 1 Z 1 lit a und b und Abs 2 Z 1 lit a: auf alle damals offenen Verfahren, und neue Fälle erfasst schon das
    Inkrafttreten (`vorInkrafttretenAbgeschlossen`: Das Verfahren war am 20. Juli 2022 schon erledigt). Nachforderungen: Fälligkeit nach
    dem Inkrafttreten (`bezugstag`) bzw. Jahresbescheide ab 2022 (`jahr`); Jahresgutschriften, soweit nicht rechtskräftig. Abs 2 gilt in
    der Fassung BGBl. I Nr. 113/2024; deren Übergang ist dort nicht anders geregelt. -/
def ustAnwendbar (f : UstFall) (vorInkrafttretenAbgeschlossen : Bool) (bezugstag : Datum) (jahr : Nat)
    (rechtskraeftigBeiInkrafttreten : Bool) : Bool :=
  match f with
  | .gutschriftVoranmeldung | .gutschriftFestsetzung | .unterschiedGutschriftVor => !vorInkrafttretenAbgeschlossen
  | .nachforderungVerspaetet | .nachforderungFestsetzung | .unterschiedNachforderungVor => Datum.lt ⟨2022, 7, 20⟩ bezugstag
  | .nachforderungJahr | .unterschiedNachforderungNach => decide (2022 ≤ jahr)
  | .gutschriftJahr | .unterschiedGutschriftNach => !rechtskraeftigBeiInkrafttreten

/-- Die Umsatzsteuerzinsen. `anwendbar` ist das Ergebnis von `ustAnwendbar`; sonst gilt § 205c nicht und das Ergebnis ist offen (der VwGH
    ließ eine Analogie zu). 2 % über dem Basiszinssatz auf den Betrag (`basis` in Abschnitten, zusammen die Tage `ustZeitraum`), unter
    50 Euro nicht festzusetzen. Bei Gutschriften nur, soweit der Überschuss geltend gemacht wurde (Schlussteil Satz 1, Z 1 lit b und c);
    bei Unterschiedsbeträgen zugunsten nur, soweit entrichtet oder Nachforderungszinsen festgesetzt (Satz 2). Der Aufrufer gibt diesen
    Betrag an.
    @key 10003940/p205c/abs2/s1/satz1, 10003940/p205c/abs2/s1/satz2, 10003940/p205c/abs5/satz1, 10003940/p205c/abs5/satz2 -/
def ustZinsen (anwendbar : Bool) (betragCent geltendGemachtOderEntrichtetCent : Nat) (f : UstFall) (anker ende : Datum)
    (basis : List (Nat × Int)) : Zinsen :=
  if !anwendbar then .offen
  else
    let grundlage := if istGutschrift f then min betragCent geltendGemachtOderEntrichtetCent else betragCent
    if grundlage = 0 ∨ ustZeitraum f anker ende = 0 then .keinAnspruch
    else if abschnittsTage basis ≠ ustZeitraum f anker ende then .offen
    else zinsenAus 5000 (ueberAbschnitte (mitAufschlag grundlage 200) 0 basis)

/-- Ob der Fall ein Unterschiedsbetrag des Abs 2 ist. -/
def istUnterschied : UstFall → Bool
  | .unterschiedGutschriftVor | .unterschiedGutschriftNach | .unterschiedNachforderungVor | .unterschiedNachforderungNach => true
  | _ => false

/-- § 205c Abs 3 Satz 1: Der Zeitraum der zusätzlichen Verzinsung läuft ab dem 91. Tag nach Einlangen der Voranmeldung bis zum 90. Tag
    nach Einlangen der Umsatzsteuerjahreserklärung (beide Tage zählen, so schließt Abs 1 Z 1 lit c mit dem 91. Tag an).
    @key 10003940/p205c/abs3/satz1 -/
def ustZusatzTage (voranmeldung jahreserklaerung : Datum) : Nat := tage (voranmeldung.plusTage 91) (jahreserklaerung.plusTage 91)

/-- § 205c Abs 3 Satz 1 mit Abs 5: die zusätzliche Verzinsung im Sinn des Abs 1 Z 1 lit b, in Fällen des Abs 2 und auf zulässigen Antrag
    (`ustAntragZulaessig`). `betragCent` ist der in der Voranmeldung geltend gemachte Überschuss.
    @key 10003940/p205c/abs3/satz1 -/
def ustZusatzZinsen (anwendbar antragZulaessig : Bool) (f : UstFall) (betragCent : Nat) (voranmeldung jahreserklaerung : Datum)
    (basis : List (Nat × Int)) : Zinsen :=
  if !anwendbar then .offen
  else if !antragZulaessig || !istUnterschied f || betragCent = 0 || ustZusatzTage voranmeldung jahreserklaerung = 0 then .keinAnspruch
  else if abschnittsTage basis ≠ ustZusatzTage voranmeldung jahreserklaerung then .offen
  else zinsenAus 5000 (ueberAbschnitte (mitAufschlag betragCent 200) 0 basis)

/-- Die Festsetzung von Zinsen für Überschüsse darf versagt werden, wenn die Mitwirkung in der gesetzten Frist fehlt (Abs 4, „kann“).
    @key 10003940/p205c/abs4 -/
def ustVersagbar (f : UstFall) (mitwirkungInFrist : Bool) : Bool := istGutschrift f && !mitwirkungInFrist

/-- Nachforderungszinsen dürfen nie nach Abs 4 versagt werden. -/
theorem bao_ust_nachforderung_nie_versagbar (f : UstFall) (m : Bool) (h : istGutschrift f = false) : ustVersagbar f m = false := by
  simp [ustVersagbar, h]

/-- § 205c Abs 3 Satz 1 und 2: letzter Tag des Antrags auf zusätzliche Verzinsung, ein Jahr ab Bekanntgabe des zuletzt ergangenen
    Zinsbescheids, ohne Festsetzung ab Bekanntgabe des Umsatzsteuerjahresbescheides (§ 108 BAO).
    @key 10003940/p205c/abs3/satz1, 10003940/p205c/abs3/satz2 -/
def ustAntragsfristEnde (k : Kalender) (bekanntgabe : Datum) : Nat := BAO.Fristen.fristEnde k (.jahre 1) bekanntgabe

/-- Der Antrag nach Abs 3: rechtzeitig, über FinanzOnline, mit Voranmeldungszeitraum, erster Erklärung und bereits erfolgten
    Gutschriften.
    @key 10003940/p205c/abs3/satz3, 10003940/p205c/abs3/z1, 10003940/p205c/abs3/z2, 10003940/p205c/abs3/z3 -/
def ustAntragZulaessig (k : Kalender) (bekanntgabe eingebracht : Datum)
    (finanzOnline zeitraum erstmaligeErklaerung gutschriften : Bool) : Bool :=
  finanzOnline && zeitraum && erstmaligeErklaerung && gutschriften && decide (eingebracht.toTag ≤ ustAntragsfristEnde k bekanntgabe)

/-- Umsatzsteuerzinsen beginnen erst mit dem 91. Tag: Endet der Zeitraum spätestens 91 Tage nach dem Anker, fallen keine an (außer bei den
    beiden Fällen mit 1. Oktober). -/
theorem bao_ustzinsen_ab_91_tag (anker ende : Datum) (f : UstFall) (hf : f ≠ .nachforderungJahr)
    (hf' : f ≠ .unterschiedNachforderungNach) (h : ende.toTag ≤ (anker.plusTage 91).toTag) : ustZeitraum f anker ende = 0 := by
  have hb : ustBeginn f anker = anker.plusTage 91 := by cases f <;> simp_all [ustBeginn]
  simp only [ustZeitraum, tage, hb]
  omega

/-! ## Stundungszinsen (§ 212 Abs 2, § 323c Abs 13, § 212b Z 1) -/

/-- Der Jahressatz der Stundungszinsen an einem Tag (Basispunkte über null). § 323c Abs 13: vom 15. März 2020 bis 30. Juni 2021 und vom
    22. November 2021 bis 31. Jänner 2022 keine Stundungszinsen; vom 1. Juli bis 21. November 2021 und vom 1. Februar 2022 bis
    30. Juni 2024 zwei Prozent über dem Basiszinssatz; sonst viereinhalb. Vor dem 1. Juni 2012 nicht gelesen (`none`), ebenso bei
    negativem Gesamtsatz.
    @key 10003940/p212/abs2/s1/satz1 -/
def stundungsSatzBp (tag : Datum) (basisBp : Int) : Option Nat :=
  if tag.lt ⟨2012, 6, 1⟩ then none
  else if (Datum.le ⟨2020, 3, 15⟩ tag && Datum.le tag ⟨2021, 6, 30⟩) ||
          (Datum.le ⟨2021, 11, 22⟩ tag && Datum.le tag ⟨2022, 1, 31⟩) then some 0
  else
    let auf : Int := if (Datum.le ⟨2021, 7, 1⟩ tag && Datum.le tag ⟨2021, 11, 21⟩) ||
                        (Datum.le ⟨2022, 2, 1⟩ tag && Datum.le tag ⟨2024, 6, 30⟩) then 200 else 450
    if basisBp + auf < 0 then none else some (basisBp + auf).toNat

/-- Die Summe über die Zinstage: für jeden Tag der Tageszinssatz (in Hundertstel eines Promille, wie in `zinsCent`); `none`, sobald ein
    Tag keinen Satz hat. -/
def tagessumme (betrag : Nat) (basisBp : Int) (start : Nat) : Nat → Option Nat
  | 0 => some 0
  | n + 1 =>
    match stundungsSatzBp (Datum.ofTag (start + n)) basisBp, tagessumme betrag basisBp start n with
    | some s, some r => some (r + betrag * ((s * 100 + 182) / 365))
    | _, _ => none

/-- Stundungszinsen auf eine Bundesabgabe: ab `beginn` (einschließlich) bis `ende` (ausschließlich), `basis` in Abschnitten ab `beginn`,
    zusammen alle Tage des Zeitraums. Ansuchen offen (lit a) oder bewilligter Aufschub (lit b) sind der Grund; bei Terminverlust endet der
    Aufschub mit der Ausstellung des Rückstandsausweises (Satz 3), die der Aufrufer als Ende angibt. Unter 50 Euro nicht festzusetzen
    (Satz 4). Wird die Abgabenschuld nachträglich herabgesetzt, ist `betragCent` der herabgesetzte Betrag (Satz 2). Für Ansuchen
    (`ansuchenAm`) bis 31. Dezember 2023 gilt die frühere Fassung des § 212: nur bei Abgabenschuldigkeiten, die insgesamt 750 Euro
    übersteigen (§ 323 Abs 76 Satz 6).
    @key 10003940/p212/abs2/satz1, 10003940/p212/abs2/lita, 10003940/p212/abs2/litb, 10003940/p212/abs2/s1/satz2,
      @key 10003940/p212/abs2/s1/satz3, 10003940/p212/abs2/s1/satz4, 10003940/p323c/abs13, 10003940/p323c/abs16 -/
def stundungszinsen (grundLiegtVor : Bool) (betragCent : Nat) (ansuchenAm beginn ende : Datum) (basis : List (Nat × Int)) : Zinsen :=
  if !grundLiegtVor || (ansuchenAm.lt ⟨2024, 1, 1⟩ && decide (betragCent ≤ 75000)) then .keinAnspruch
  else if abschnittsTage basis ≠ tage beginn ende then .offen
  else zinsenAus 5000 (ueberAbschnitte (fun erster n b => tagessumme betragCent b erster n) beginn.toTag basis)

/-- Bei einem Ansuchen vor 2024 fallen bis 750 Euro keine Stundungszinsen an. -/
theorem bao_stundungszinsen_vor_2024_nur_ueber_750 (g : Bool) (c : Nat) (a b e : Datum) (l : List (Nat × Int))
    (ha : a.lt ⟨2024, 1, 1⟩ = true) (hc : c ≤ 75000) : stundungszinsen g c a b e l = .keinAnspruch := by
  simp [stundungszinsen, ha, hc]

/-- Stundungszinsen für Landes- und Gemeindeabgaben (§ 212b Z 1): nur bei Abgabenschuldigkeiten von insgesamt mehr als 200 Euro, sechs
    Prozent pro Jahr, unter zehn Euro nicht festzusetzen. § 323c Abs 13 gilt für diese Abgaben nicht (Abs 16).
    @key 10003940/p212b/t1/satz1, 10003940/p212b/z1/satz1, 10003940/p212b/z1/satz2 -/
def stundungszinsenLand (grundLiegtVor : Bool) (betragCent : Nat) (beginn ende : Datum) : Zinsen :=
  if !grundLiegtVor || betragCent ≤ 20000 then .keinAnspruch
  else
    let c := zinsCent betragCent 600 (tage beginn ende)
    if c < 1000 then .nichtFestzusetzen else .betragCent c

/-- Bei Landesabgaben bis 200 Euro fallen keine Stundungszinsen an. -/
theorem bao_stundungszinsen_land_nur_ueber_200_euro (g : Bool) (c : Nat) (b e : Datum) (h : c ≤ 20000) :
    stundungszinsenLand g c b e = .keinAnspruch := by
  simp [stundungszinsenLand, h]

/-- Grenztage der COVID-Sätze: 14. März 2020 (6,03 % bei Basis 1,53 %), 15. März 2020 (keine), 30. Juni 2021 (keine), 1. Juli 2021 (3,53 %),
    21. November 2021 (3,53 %), 22. November 2021 (keine), 31. Jänner 2022 (keine), 1. Februar 2022 (3,53 %), 30. Juni 2024 (3,53 %),
    1. Juli 2024 (6,03 %); vor dem 1. Juni 2012 offen. -/
theorem bao_stundungszinsen_pause_2020 :
    stundungsSatzBp ⟨2020, 3, 14⟩ 153 = some 603 ∧ stundungsSatzBp ⟨2020, 3, 15⟩ 153 = some 0 ∧
    stundungsSatzBp ⟨2021, 6, 30⟩ 153 = some 0 ∧ stundungsSatzBp ⟨2021, 7, 1⟩ 153 = some 353 ∧
    stundungsSatzBp ⟨2021, 11, 21⟩ 153 = some 353 ∧ stundungsSatzBp ⟨2021, 11, 22⟩ 153 = some 0 ∧
    stundungsSatzBp ⟨2022, 1, 31⟩ 153 = some 0 ∧ stundungsSatzBp ⟨2022, 2, 1⟩ 153 = some 353 ∧
    stundungsSatzBp ⟨2024, 6, 30⟩ 153 = some 353 ∧ stundungsSatzBp ⟨2024, 7, 1⟩ 153 = some 603 ∧
    stundungsSatzBp ⟨2012, 5, 31⟩ 153 = none ∧ stundungsSatzBp ⟨2012, 6, 1⟩ 153 = some 603 := by
  decide +kernel

/-! ## Beispiele -/

/-- Beschwerdezinsen: 10 000 Euro, entrichtet am 2. Jänner 2025, herabgesetzt am 2. Jänner 2026, Basiszinssatz 1,53 %: 365 Tage zu
    3,53 %. Ohne Antrag, bei Landesabgaben, ohne Abweichung oder bei anderem Grund kein Anspruch; § 295 Abs 2a mit teilweiser Abweichung
    offen; Zinstage mit Anspruchszinsen werden abgezogen; Abschnitte, die nicht zum Zeitraum passen, lassen offen. -/
example :
    let s : Sachverhalt := ⟨.beschwerde, false, true, 1000000, 1000000, ⟨2025, 1, 2⟩, ⟨2026, 1, 2⟩, 0⟩
    beschwerdezinsen s [(365, 153)] = .betragCent (zinsCent 1000000 353 365) ∧
    beschwerdezinsen { s with antrag := false } [(365, 153)] = .keinAnspruch ∧
    beschwerdezinsen { s with landOderGemeinde := true } [(365, 153)] = .keinAnspruch ∧
    beschwerdezinsen { s with abweichendCent := 0 } [(365, 153)] = .keinAnspruch ∧
    beschwerdezinsen { s with herabsetzung := .sonst } [(365, 153)] = .keinAnspruch ∧
    beschwerdezinsen { s with herabsetzung := .paragraph295Abs2a, abweichendCent := 999999 } [(365, 153)] = .offen ∧
    beschwerdezinsen { s with andereZinstage := 365 } [] = .keinAnspruch ∧
    beschwerdezinsen { s with andereZinstage := 1 } [(364, 153)] = .betragCent (zinsCent 1000000 353 364) ∧
    beschwerdezinsen s [(365, -201)] = .offen ∧ beschwerdezinsen s [(364, 153)] = .offen ∧
    beschwerdezinsen s [] = .offen := by
  decide +kernel

/-- Die Freigrenze an der Grenze: Ein Jahr zu 3,53 % ergibt aus 1 412,09 Euro genau 50 Euro Zinsen (festzusetzen), aus 1 412,08 Euro
    49,99 Euro (nicht festzusetzen). -/
example :
    let s : Sachverhalt := ⟨.beschwerde, false, true, 0, 0, ⟨2025, 1, 2⟩, ⟨2026, 1, 2⟩, 0⟩
    zinsCent 141209 353 365 = 5000 ∧ zinsCent 141208 353 365 = 4999 ∧
    beschwerdezinsen { s with herabgesetztCent := 141209, abweichendCent := 141209 } [(365, 153)] = .betragCent 5000 ∧
    beschwerdezinsen { s with herabgesetztCent := 141208, abweichendCent := 141208 } [(365, 153)] = .nichtFestzusetzen := by
  decide +kernel

/-- § 205a Abs 3 Satz 2 gilt seit dem 20. Juli 2022: Am 19. Juli bekannt gegeben und mit anderen Zinstagen offen, am 20. Juli
    abgezogen; ohne andere Zinstage gerechnet. -/
example :
    let s : Sachverhalt := ⟨.beschwerde, false, true, 1000000, 1000000, ⟨2021, 7, 19⟩, ⟨2022, 7, 19⟩, 1⟩
    beschwerdezinsen s [(364, 153)] = .offen ∧
    beschwerdezinsen { s with andereZinstage := 0 } [(365, 153)] = .betragCent (zinsCent 1000000 353 365) ∧
    beschwerdezinsen { s with entrichtet := ⟨2021, 7, 20⟩, bekanntgabe := ⟨2022, 7, 20⟩ } [(364, 153)] =
      .betragCent (zinsCent 1000000 353 364) := by
  decide +kernel

/-- Die Freigrenze gilt für die Summe der Abschnitte, nicht je Teil (Stundung von 2 500 Euro im Jahr 2025 mit den Basiszinssätzen 2,53,
    2,03 und 1,53 %): Teile von 33,78, 40,72 und 84,15 Euro ergeben zusammen 158,65 Euro; 10 000 Euro ergeben 634,59 Euro. -/
example :
    stundungszinsen true 250000 ⟨2024, 12, 1⟩ ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [(70, 253), (91, 203), (204, 153)] = .betragCent 15865 ∧
    stundungszinsen true 1000000 ⟨2024, 12, 1⟩ ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [(70, 253), (91, 203), (204, 153)] = .betragCent 63459 ∧
    stundungszinsen true 250000 ⟨2024, 12, 1⟩ ⟨2025, 1, 1⟩ ⟨2025, 3, 12⟩ [(70, 253)] = .nichtFestzusetzen := by
  decide +kernel

/-- Umsatzsteuerzinsen: Voranmeldung am 15. März 2026 eingelangt, der 91. Tag ist der 14. Juni 2026; bis zur Bekanntgabe am 15. Juni
    ein Zinstag. Nachforderung aus der Jahreserklärung für 2025: ab 1. Oktober 2026. -/
example :
    ustZeitraum .gutschriftFestsetzung ⟨2026, 3, 15⟩ ⟨2026, 6, 14⟩ = 0 ∧
    ustZeitraum .gutschriftFestsetzung ⟨2026, 3, 15⟩ ⟨2026, 6, 15⟩ = 1 ∧
    ustZeitraum .nachforderungJahr ⟨2025, 1, 1⟩ ⟨2026, 10, 2⟩ = 1 ∧
    ustZeitraum .nachforderungJahr ⟨2025, 1, 1⟩ ⟨2026, 9, 30⟩ = 0 ∧
    ustZeitraum .unterschiedNachforderungNach ⟨2025, 1, 1⟩ ⟨2026, 10, 3⟩ = 2 ∧
    ustZinsen true 10000000 0 .gutschriftFestsetzung ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(274, 153)] = .keinAnspruch ∧
    ustZinsen true 10000000 10000000 .gutschriftFestsetzung ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(274, 153)] =
      .betragCent (zinsCent 10000000 353 274) ∧
    ustZinsen true 10000000 0 .nachforderungFestsetzung ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(274, 153)] =
      .betragCent (zinsCent 10000000 353 274) ∧
    ustZinsen true 10000000 0 .nachforderungFestsetzung ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(273, 153)] = .offen ∧
    ustZinsen false 10000000 0 .nachforderungFestsetzung ⟨2021, 3, 15⟩ ⟨2022, 3, 15⟩ [] = .offen := by
  decide +kernel

/-- Anwendung von § 205c nach § 323 Abs 75: Fälligkeit am 20. Juli 2022 ist noch nicht „nach dem Inkrafttreten“, am 21. Juli schon;
    Jahresnachforderung ab 2022; Jahresgutschrift nur, wenn nicht rechtskräftig; Gutschriften aus Voranmeldungen außer in Verfahren, die
    beim Inkrafttreten abgeschlossen waren, also auch eine Voranmeldung von 2025. -/
example :
    ustAnwendbar .nachforderungFestsetzung false ⟨2022, 7, 20⟩ 2022 false = false ∧
    ustAnwendbar .nachforderungFestsetzung false ⟨2022, 7, 21⟩ 2022 false = true ∧
    ustAnwendbar .nachforderungJahr false ⟨2022, 7, 21⟩ 2021 false = false ∧
    ustAnwendbar .nachforderungJahr false ⟨2022, 7, 21⟩ 2022 false = true ∧
    ustAnwendbar .gutschriftJahr false ⟨2022, 7, 21⟩ 2020 false = true ∧
    ustAnwendbar .gutschriftJahr false ⟨2022, 7, 21⟩ 2020 true = false ∧
    ustAnwendbar .gutschriftVoranmeldung false ⟨2025, 3, 17⟩ 2025 false = true ∧
    ustAnwendbar .gutschriftVoranmeldung false ⟨2022, 1, 17⟩ 2022 false = true ∧
    ustAnwendbar .gutschriftVoranmeldung true ⟨2022, 1, 17⟩ 2022 false = false := by
  decide +kernel

/-- Zusätzliche Verzinsung nach Abs 3: Voranmeldung am 15. März 2026, Jahreserklärung am 15. März 2027 eingelangt: 365 Tage, bis
    zum 90. Tag nach der Jahreserklärung. Nur in Fällen des Abs 2 und auf zulässigen Antrag, die Freigrenze gilt. -/
example :
    ustZusatzTage ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ = 365 ∧
    ustZusatzZinsen true true .unterschiedGutschriftNach 10000000 ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(365, 153)] =
      .betragCent (zinsCent 10000000 353 365) ∧
    ustZusatzZinsen true false .unterschiedGutschriftNach 10000000 ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(365, 153)] = .keinAnspruch ∧
    ustZusatzZinsen true true .gutschriftJahr 10000000 ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(365, 153)] = .keinAnspruch ∧
    ustZusatzZinsen false true .unterschiedGutschriftNach 10000000 ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(365, 153)] = .offen ∧
    ustZusatzZinsen true true .unterschiedGutschriftNach 10000000 ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(364, 153)] = .offen ∧
    ustZusatzZinsen true true .unterschiedGutschriftNach 141209 ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(365, 153)] = .betragCent 5000 ∧
    ustZusatzZinsen true true .unterschiedGutschriftNach 141208 ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(365, 153)] = .nichtFestzusetzen ∧
    ustZusatzZinsen true true .unterschiedGutschriftNach 0 ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(365, 153)] = .keinAnspruch := by
  decide +kernel

/-- Antrag nach Abs 3: Bescheid bekannt gegeben am 4. Dezember 2025, letzter Tag der 4. Dezember 2026 (Freitag); am 5. zu spät, ohne
    FinanzOnline unzulässig. -/
example :
    ustAntragZulaessig kalender2026 ⟨2025, 12, 4⟩ ⟨2026, 12, 4⟩ true true true true = true ∧
    ustAntragZulaessig kalender2026 ⟨2025, 12, 4⟩ ⟨2026, 12, 5⟩ true true true true = false ∧
    ustAntragZulaessig kalender2026 ⟨2025, 12, 4⟩ ⟨2026, 12, 4⟩ false true true true = false ∧
    ustAntragZulaessig kalender2026 ⟨2025, 12, 4⟩ ⟨2026, 12, 4⟩ true false true true = false ∧
    ustAntragZulaessig kalender2026 ⟨2025, 12, 4⟩ ⟨2026, 12, 4⟩ true true false true = false ∧
    ustAntragZulaessig kalender2026 ⟨2025, 12, 4⟩ ⟨2026, 12, 4⟩ true true true false = false := by
  decide +kernel

/-- Stundungszinsen: zehn Tage über den Beginn der Zinsfreiheit: vier Tage zu 6,03 %, sechs zinsfrei. Landesabgabe: 200,00 Euro keine,
    200,01 Euro schon; 10 Euro Freigrenze. Ohne Grund kein Anspruch. -/
example :
    tagessumme 10000000 153 (Datum.toTag ⟨2020, 3, 11⟩) 10 = some (4 * (10000000 * ((603 * 100 + 182) / 365))) ∧
    stundungszinsen false 10000000 ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [(365, 153)] = .keinAnspruch ∧
    stundungszinsen true 100000 ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2025, 1, 31⟩ [(30, 153)] = .nichtFestzusetzen ∧
    stundungszinsen true 10000000 ⟨2010, 1, 1⟩ ⟨2010, 1, 1⟩ ⟨2010, 1, 31⟩ [(30, 153)] = .offen ∧
    stundungszinsen true 10000000 ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2025, 1, 31⟩ [(29, 153)] = .offen ∧
    stundungszinsenLand true 20000 ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ = .keinAnspruch ∧
    stundungszinsenLand true 20001 ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ = .betragCent 1197 ∧
    stundungszinsenLand false 1000000 ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ = .keinAnspruch := by
  decide +kernel

/-- Die 750-Euro-Schwelle für Ansuchen vor 2024: Bei 750,00 Euro, angesucht 2013, zwei Jahre zu 4,50 % (Basiszinssatz null), keine
    Zinsen; ab 750,01 Euro und bei einem Ansuchen ab 2024 wird gerechnet. -/
example :
    stundungszinsen true 75000 ⟨2013, 5, 1⟩ ⟨2013, 6, 1⟩ ⟨2015, 6, 1⟩ [(730, 0)] = .keinAnspruch ∧
    stundungszinsen true 75001 ⟨2013, 5, 1⟩ ⟨2013, 6, 1⟩ ⟨2015, 6, 1⟩ [(730, 0)] = .betragCent 6734 ∧
    stundungszinsen true 75000 ⟨2023, 12, 31⟩ ⟨2024, 1, 1⟩ ⟨2026, 1, 1⟩ [(731, 0)] = .keinAnspruch ∧
    stundungszinsen true 75000 ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ ⟨2026, 1, 1⟩ [(731, 0)] ≠ .keinAnspruch := by
  decide +kernel

/-- Antrag vollständig nur mit allen drei Angaben. -/
example : antragVollstaendig ⟨true, true, true⟩ = true ∧ antragVollstaendig ⟨false, true, true⟩ = false ∧
    antragVollstaendig ⟨true, false, true⟩ = false ∧ antragVollstaendig ⟨true, true, false⟩ = false := by
  decide

/-- Rundung auf den Cent: genau ein halber Cent wird aufgerundet, knapp darunter ab. -/
example : zinsCent 300000 353 365 = 10622 ∧ zinsCent 500000 3 1 = 1 ∧ zinsCent 499999 3 1 = 0 ∧
    zinsCent 1000000000 353 365 = 35405000 := by
  decide +kernel

/-- Beschwerdezinsen an den Stichtagen und Grenzen: Beginn frühestens 1. Jänner 2012, Anwendung ab 1. Jänner 2012 (§ 295 Abs 2a ab
    1. September 2019), Basiszinssatz −2 % noch gerechnet, darunter offen. -/
example :
    beginn205a ⟨2011, 12, 31⟩ = ⟨2012, 1, 1⟩ ∧ beginn205a ⟨2012, 1, 1⟩ = ⟨2012, 1, 1⟩ ∧ beginn205a ⟨2012, 1, 2⟩ = ⟨2012, 1, 2⟩ ∧
    anwendbar205a .beschwerde ⟨2011, 12, 31⟩ = false ∧ anwendbar205a .beschwerde ⟨2012, 1, 1⟩ = true ∧
    anwendbar205a .paragraph295Abs2a ⟨2019, 8, 31⟩ = false ∧ anwendbar205a .paragraph295Abs2a ⟨2019, 9, 1⟩ = true := by
  decide +kernel

example :
    let s : Sachverhalt := ⟨.beschwerde, false, true, 1000000, 1000000, ⟨2025, 1, 2⟩, ⟨2026, 1, 2⟩, 0⟩
    beschwerdezinsen s [(365, -200)] = .nichtFestzusetzen ∧ beschwerdezinsen s [(365, -201)] = .offen ∧
    beschwerdezinsen s [(365, 156)] = .betragCent (zinsCent 1000000 356 365) ∧
    beschwerdezinsen { s with herabsetzung := .paragraph295Abs2a } [(365, 153)] = .betragCent (zinsCent 1000000 353 365) := by
  decide +kernel

/-- Umsatzsteuerzinsen an der 50-Euro-Grenze, beim ersten Zinstag und an der Grenze des Basiszinssatzes; versagt wird nur eine
    Gutschrift ohne Mitwirkung. -/
example :
    ustZinsen true 188107 0 .nachforderungFestsetzung ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(274, 153)] = .betragCent 5000 ∧
    ustZinsen true 188070 0 .nachforderungFestsetzung ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(274, 153)] = .nichtFestzusetzen ∧
    ustZinsen true 10000000 0 .nachforderungFestsetzung ⟨2026, 3, 15⟩ ⟨2026, 6, 15⟩ [(1, 153)] = .nichtFestzusetzen ∧
    ustZinsen true 10000000 0 .nachforderungFestsetzung ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(274, -200)] = .nichtFestzusetzen ∧
    ustZinsen true 10000000 0 .nachforderungFestsetzung ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(274, -201)] = .offen ∧
    ustZinsen true 10000000 0 .nachforderungFestsetzung ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(274, 156)] =
      .betragCent (zinsCent 10000000 356 274) ∧
    ustVersagbar .gutschriftVoranmeldung false = true ∧ ustVersagbar .gutschriftVoranmeldung true = false := by
  decide +kernel

/-- Stundungszinsen an den Grenzen (30 Tage zu 6,03 %; 2024 zu 3,53 %), beim Basiszinssatz −4,5 % und bei Landesabgaben an 10 Euro. -/
example :
    stundungszinsen true 1010000 ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2025, 1, 31⟩ [(30, 153)] = .betragCent 5000 ∧
    stundungszinsen true 1009999 ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2025, 1, 31⟩ [(30, 153)] = .nichtFestzusetzen ∧
    stundungszinsen true 1030000 ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2025, 1, 31⟩ [(30, 153)] = .betragCent 5099 ∧
    tagessumme 10000000 153 (Datum.toTag ⟨2024, 1, 1⟩) 1 = some 970000000 ∧
    stundungsSatzBp ⟨2025, 1, 1⟩ (-450) = some 0 ∧ stundungsSatzBp ⟨2025, 1, 1⟩ (-451) = none ∧
    stundungszinsenLand true 30474 ⟨2025, 1, 1⟩ ⟨2025, 7, 20⟩ = .betragCent 1000 ∧
    stundungszinsenLand true 30457 ⟨2025, 1, 1⟩ ⟨2025, 7, 20⟩ = .nichtFestzusetzen := by
  decide +kernel

/-- Bei 1,55 % Basiszinssatz ändert ein Basispunkt den gerundeten Tageszinssatz. -/
example :
    beschwerdezinsen ⟨.beschwerde, false, true, 1000000, 1000000, ⟨2025, 1, 2⟩, ⟨2026, 1, 2⟩, 0⟩ [(365, 155)] =
      .betragCent (zinsCent 1000000 355 365) ∧
    ustZinsen true 10000000 0 .nachforderungFestsetzung ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(274, 155)] =
      .betragCent (zinsCent 10000000 355 274) := by
  decide +kernel

/-- Die Abschnitte zählen lückenlos weiter (auch über die zinsfreie Zeit 2020); Zusatzzinsen für einen Tag sind ein Anspruch unter der
    Freigrenze, und bei 1,55 % Basiszinssatz wirkt ein Basispunkt. -/
example :
    stundungszinsen true 10000000 ⟨2019, 12, 1⟩ ⟨2020, 1, 1⟩ ⟨2020, 7, 1⟩ [(60, 0), (122, 0)] =
      stundungszinsen true 10000000 ⟨2019, 12, 1⟩ ⟨2020, 1, 1⟩ ⟨2020, 7, 1⟩ [(182, 0)] ∧
    ustZusatzZinsen true true .unterschiedGutschriftNach 10000000 ⟨2026, 3, 15⟩ ⟨2026, 3, 16⟩ [(1, 153)] = .nichtFestzusetzen ∧
    ustZusatzZinsen true true .unterschiedGutschriftNach 10000000 ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ [(365, 155)] =
      .betragCent (zinsCent 10000000 355 365) := by
  decide +kernel

end AustrianLawLean.BAO.Verzinsung205a
