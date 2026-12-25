import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Strafregistergesetz 1968: Löschung der Daten (§ 12) und Bereinigung alter Strafen (§ 13b)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 10002116. Dokumentnummern: § 12 `NOR40270706`,
§ 13b `NOR40154816`.

Zitate:
* **§ 12 Abs 1 Satz 1:** „Nach Ablauf von zwei Jahren nach Eintritt der Tilgung sind die die getilgte Verurteilung und den
  Verurteilten betreffenden Daten im Strafregister zu löschen.“
* **§ 12 Abs 1 Satz 2:** „Die Löschung von Tätigkeitsverboten nach § 220b StGB erfolgt nach der Mitteilung des ordentlichen
  Gerichtes über dessen rechtskräftig erfolgte Aufhebung.“
* **§ 12 Abs 1 Satz 3:** „In einem anderen Mitgliedstaat der Europäischen Union oder im Vereinigten Königreich
  ausgesprochene Tätigkeitsverbote gemäß § 2 Abs. 1 Z 8 sind über Mitteilung des Urteilsstaates, in Ermangelung einer
  solchen nach Ablauf von zehn Jahren ab Eintragung zu löschen.“
* **§ 12 Abs 2:** „§ 50 des Datenschutzgesetzes (DSG), BGBl. I Nr. 165/1999, gilt mit der Maßgabe, dass Protokolldaten drei
  Jahre lang aufzubewahren sind.“
* **§ 13b Abs 1:** „Durch ein inländisches ordentliches Gericht verhängte Strafen gelten mit 1. Jänner 2005 als
  nachgesehen, soweit sie bis zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes nicht vollstreckt sind, die
  Verurteilung spätestens am 31. Dezember 1989 in Rechtskraft erwachsen ist und die Freiheitsstrafe oder
  Ersatzfreiheitsstrafe oder die Summe dieser Strafen ein Jahr nicht übersteigt.“
* **§ 13b Abs 2:** die Landespolizeidirektion Wien hat diesen Verurteilungen „den 1. Jänner 2005 als Beginn der
  Tilgungsfrist zuzuordnen“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 12 lautet in der gelesenen Fassung seit dem 1. November 2025 (BGBl. I Nr. 65/2025: das Vereinigte Königreich kam in
Satz 3 hinzu). Satz 1 lautete in den gelesenen Fassungen vom 1. Jänner 2008, 1. Jänner 2013, 2015 und 2024 gleich; Satz 2
in der heutigen Form seit dem 1. Jänner 2020 (BGBl. I Nr. 105/2019, davor nach der vom Gericht verfügten Dauer), Satz 3 für
die EU seit dem 27. April 2012 (BGBl. I Nr. 29/2012), Abs 2 seit dem 25. Mai 2018 (BGBl. I Nr. 32/2018). Jede Funktion
gibt vor ihrem Tag `none`. § 13b ist in der Fassung des Budgetbegleitgesetzes 2011 (BGBl. I Nr. 111/2010, seit
1. Jänner 2011) und des BGBl. I Nr. 161/2013 gelesen; er wirkt auf den 1. Jänner 2005 zurück. **Lesart:** Die Frage der
Bereinigung wird nach heutigem Text beantwortet, ohne Stichtag.

## Lesarten

* „Nach Ablauf von zwei Jahren nach Eintritt der Tilgung“: Der zweite Jahrestag zählt noch zur Frist, die Löschpflicht
  besteht ab dem Tag danach (§ 902 Abs 2 ABGB, analog). Keine Verschiebung wegen Wochenenden oder Feiertagen: Am Ende der
  Frist steht eine Pflicht der Behörde, keine Handlung eines Beteiligten; das ist eine Lesart. Ebenso die zehn Jahre.
* „soweit sie … nicht vollstreckt sind“: Bei teilweisem Vollzug gilt nur der Rest als nachgesehen.
* § 13b Abs 1 „bis zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes nicht vollstreckt“: Welches Inkrafttreten
  gemeint ist, sagt die Stelle nicht (Gesetz von 1968 oder die Novelle, die § 13b einfügte). Der Stand des Vollzugs zu
  diesem Zeitpunkt (`vollzug`) ist deshalb Eingabe.
* „ein Jahr nicht übersteigt“: in Monaten und Tagen (12 Monate und 0 Tage sind nicht mehr als ein Jahr; wo Resttage je nach Monatslänge darüber oder darunter liegen, `offen`);
  Freiheits- und
  Ersatzfreiheitsstrafe werden zusammengezählt, weil § 13b Abs 1 die Summe nennt.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abfragen (25. 12. 2026): `ris.py judikatur "StRegG §12"` bei Vwgh (3 Treffer), Justiz und Vfgh (keine);
`"StRegG §13b"` bei Vwgh, Justiz, Vfgh (keine). Von den Treffern zu § 12 sagt nur VwGH 2006/05/0076 (21. 3. 2007,
ECLI:AT:VWGH:2007:2006050076.X01) etwas zur Löschung: Sie verlangt eine gerichtliche Anordnung; »selbst eine gesetzwidrige
oder sonst fehlerhafte (noch nicht getilgte) Verurteilung« bleibt bis dahin eingetragen.

## Nicht modelliert

* Die Tilgung selbst und ihr Eintrittstag (`TilgG.Tilgungsfrist`): Eingabe.
* § 13b Abs 2 im Übrigen (Erfassung, Mitteilung an das Gericht) und Abs 3 (Anhörung der Staatsanwaltschaft, Verständigung
  des Verurteilten, Berichtigung).
* Protokolldaten im Einzelnen (§ 50 DSG); das Modell rechnet nur die drei Jahre.
-/

-- Modultabelle: §§ 12, 13b StRegG | `loeschung_nie_vor_zwei_jahren`, `bereinigung_nach_1989_nie`

namespace AustrianLawLean.StRegG.Loeschung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Getilgte Verurteilungen (§ 12 Abs 1 Satz 1) -/

/-- § 12 Abs 1 Satz 1: Sind die Daten am `stichtag` zu löschen? `tilgungAm`: Eintritt der Tilgung. Vor dem 1. Jänner 2008
    (ältere Fassungen nicht gelesen) `none`. -/
def zuLoeschen (stichtag tilgungAm : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2008, 1, 1⟩ then none
  else some (Datum.lt (Datum.plusJahre tilgungAm 2) stichtag)

/-! ## Tätigkeitsverbote (§ 12 Abs 1 Satz 2 und 3) -/

/-- § 12 Abs 1 Satz 2: Ein inländisches Tätigkeitsverbot wird nach der Mitteilung des Gerichts über die rechtskräftige
    Aufhebung gelöscht; vor dem 1. Jänner 2020 `none` (andere Regel). -/
def inlandVerbotZuLoeschen (stichtag : Datum) (aufhebungMitgeteilt : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2020, 1, 1⟩ then none else some aufhebungMitgeteilt

/-- Staat, der das Verbot ausgesprochen hat. -/
inductive Urteilsstaat where
  | eu
  | vereinigtesKoenigreich
  deriving DecidableEq, Repr

/-- § 12 Abs 1 Satz 3: Ausländisches Tätigkeitsverbot. Mit Mitteilung des Urteilsstaates wird gelöscht; fehlt sie, nach
    Ablauf von zehn Jahren ab Eintragung. Vor dem 27. April 2012 und für das Vereinigte Königreich vor dem
    1. November 2025 `none`. -/
def auslandVerbotZuLoeschen (stichtag : Datum) (staat : Urteilsstaat) (mitteilungDesUrteilsstaates : Bool)
    (eingetragenAm : Datum) : Option Bool :=
  let ab : Datum := match staat with
    | .eu => ⟨2012, 4, 27⟩
    | .vereinigtesKoenigreich => ⟨2025, 11, 1⟩
  if Datum.lt stichtag ab then none
  else some (mitteilungDesUrteilsstaates || Datum.lt (Datum.plusJahre eingetragenAm 10) stichtag)

/-! ## Protokolldaten (§ 12 Abs 2) -/

/-- § 12 Abs 2: Sind Protokolldaten vom `protokolliertAm` am `stichtag` noch aufzubewahren? Vor dem 25. Mai 2018 `none`.
    Der dritte Jahrestag zählt noch. -/
def protokollAufzubewahren (stichtag protokolliertAm : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2018, 5, 25⟩ then none
  else some (Datum.le stichtag (Datum.plusJahre protokolliertAm 3))

/-! ## Bereinigung alter Strafen (§ 13b) -/

/-- Dauer in vollen Monaten und Resttagen. -/
structure Dauer where
  monate : Nat
  tage : Nat
  deriving DecidableEq, Repr

/-- Summe zweier Dauern, Monate und Tage getrennt. -/
def Dauer.plus (a b : Dauer) : Dauer := ⟨a.monate + b.monate, a.tage + b.tage⟩

/-- § 13b Abs 1: „ein Jahr nicht übersteigt“. Weil Monate 28 bis 31 Tage haben, ist die Antwort nur dort sicher, wo die
    Resttage in die Monate bis zum zwölften passen (höchstens 28 je fehlendem Monat: nicht mehr als ein Jahr) oder sie
    sicher sprengen (mehr als 31 je fehlendem Monat, oder irgendein Tag über zwölf Monate: mehr als ein Jahr). Dazwischen
    `offen`. -/
def Dauer.hoechstensEinJahr (d : Dauer) : Wertung :=
  if d.monate > 12 || d.tage > 31 * (12 - d.monate) then .nein
  else if d.tage ≤ 28 * (12 - d.monate) then .ja
  else .offen

/-- Wie weit die Strafe zum Stichzeitpunkt vollstreckt war. -/
inductive Vollzug where
  | nichtVollstreckt
  | teilweise
  | ganz
  deriving DecidableEq, Repr

/-- Art der verhängten Strafe. -/
inductive Strafart where
  /-- Zeitliche Strafe: Freiheits- und Ersatzfreiheitsstrafe (auch der schon vollstreckte Teil); beide `⟨0, 0⟩`, wenn keine. -/
  | zeitlich (freiheit ersatzfreiheit : Dauer)
  | lebenslang
  | todesstrafe
  deriving DecidableEq, Repr

/-- Die Tatsachen zu einer Strafe. -/
structure Altstrafe where
  inlaendischesOrdentlichesGericht : Bool
  /-- Vollzug „bis zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes“ (Lesart oben). -/
  vollzug : Vollzug
  rechtskraftAm : Datum
  /-- Die verhängte Strafe. -/
  strafe : Strafart

/-- Was als nachgesehen gilt. -/
inductive Nachsicht where
  | keine
  /-- Die ganze Strafe. -/
  | ganzeStrafe
  /-- Nur der nicht vollstreckte Teil („soweit“). -/
  | nichtVollstreckterTeil
  /-- Ob die Strafe ein Jahr übersteigt, lässt sich aus Monaten und Tagen nicht sagen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 13b Abs 1: Was gilt mit 1. Jänner 2005 als nachgesehen? Die Jahresgrenze bemisst sich an der verhängten Strafe
    (Lesart). Eine lebenslange Freiheitsstrafe übersteigt ein Jahr. Ob eine Todesstrafe darunter fällt, sagt die Stelle nicht:
    Sie ist keine Freiheitsstrafe (`offen`). -/
def alsNachgesehen (s : Altstrafe) : Nachsicht :=
  if !s.inlaendischesOrdentlichesGericht || s.vollzug == .ganz || Datum.lt ⟨1989, 12, 31⟩ s.rechtskraftAm then .keine
  else match s.strafe with
    | .lebenslang => .keine
    | .todesstrafe => .offen
    | .zeitlich f e => match (f.plus e).hoechstensEinJahr with
      | .nein => .keine
      | .offen => .offen
      | .ja => if s.vollzug == .teilweise then .nichtVollstreckterTeil else .ganzeStrafe

/-- Beginn der Tilgungsfrist nach § 13b Abs 2. -/
inductive Tilgungsbeginn where
  /-- Beginn an diesem Tag. -/
  | am (tag : Datum)
  /-- § 13b Abs 2 erfasst die Verurteilung nicht: Er ordnet keinen Beginn an. -/
  | nichtErfasst
  /-- Ob die Strafe ein Jahr übersteigt, lässt sich nicht sagen (`Nachsicht.offen`). -/
  | offen
  deriving DecidableEq, Repr

/-- § 13b Abs 2: Beginn der Tilgungsfrist einer Verurteilung, deren Strafe ganz oder zum Teil als nachgesehen gilt. -/
def beginnTilgungsfrist (s : Altstrafe) : Tilgungsbeginn :=
  match alsNachgesehen s with
  | .ganzeStrafe => .am ⟨2005, 1, 1⟩
  | .nichtVollstreckterTeil => .am ⟨2005, 1, 1⟩
  | .keine => .nichtErfasst
  | .offen => .offen

/-- Muster: unvollstreckte Strafe von drei Monaten aus dem Jahr 1985. -/
def musterStrafe : Altstrafe :=
  { inlaendischesOrdentlichesGericht := true, vollzug := .nichtVollstreckt, rechtskraftAm := ⟨1985, 6, 1⟩,
    strafe := .zeitlich ⟨3, 0⟩ ⟨0, 0⟩ }

/-! ## Beispiele und Sätze -/

/-- Vor dem Tag nach dem zweiten Jahrestag der Tilgung besteht nie eine Löschpflicht. -/
theorem loeschung_nie_vor_zwei_jahren (stichtag tilgung : Datum)
    (h : Datum.le stichtag (Datum.plusJahre tilgung 2) = true) (b : Bool) (hz : zuLoeschen stichtag tilgung = some b) :
    b = false := by
  unfold zuLoeschen at hz
  split at hz
  · cases hz
  · have := Datum.lt_eq_false_of_le (Datum.plusJahre tilgung 2) stichtag h
    simp [this] at hz; exact hz

example : ∀ b, zuLoeschen ⟨2026, 3, 1⟩ ⟨2025, 3, 1⟩ = some b → b = false :=
  fun b h => loeschung_nie_vor_zwei_jahren _ _ (by decide) b h

-- Grenztage: Tilgung 15. 3. 2024, am 15. 3. 2026 noch nicht, am 16. 3. 2026 zu löschen.
example : zuLoeschen ⟨2026, 3, 15⟩ ⟨2024, 3, 15⟩ = some false := by decide
example : zuLoeschen ⟨2026, 3, 16⟩ ⟨2024, 3, 15⟩ = some true := by decide
-- Tilgung am 29. 2. 2024: das Ende ist der 28. 2. 2026.
example : zuLoeschen ⟨2026, 2, 28⟩ ⟨2024, 2, 29⟩ = some false := by decide
example : zuLoeschen ⟨2026, 3, 1⟩ ⟨2024, 2, 29⟩ = some true := by decide
example : zuLoeschen ⟨2007, 12, 31⟩ ⟨2000, 1, 1⟩ = none := by decide

-- Inländisches Verbot: erst die Mitteilung der Aufhebung löscht.
example : inlandVerbotZuLoeschen ⟨2026, 12, 25⟩ false = some false ∧
    inlandVerbotZuLoeschen ⟨2026, 12, 25⟩ true = some true ∧ inlandVerbotZuLoeschen ⟨2019, 12, 31⟩ true = none := by decide

/-- Mit Mitteilung des Urteilsstaates wird ein ausländisches Verbot ab dem Geltungstag der Regel sofort gelöscht. -/
theorem ausland_mitteilung_loescht (stichtag eingetragen : Datum) (s : Urteilsstaat)
    (h : Datum.lt stichtag (match s with | .eu => ⟨2012, 4, 27⟩ | .vereinigtesKoenigreich => ⟨2025, 11, 1⟩) = false) :
    auslandVerbotZuLoeschen stichtag s true eingetragen = some true := by
  cases s <;> simp at h <;> simp [auslandVerbotZuLoeschen, h]

example : auslandVerbotZuLoeschen ⟨2026, 12, 25⟩ .vereinigtesKoenigreich true ⟨2026, 1, 1⟩ = some true :=
  ausland_mitteilung_loescht _ _ _ (by decide)

-- Ohne Mitteilung: zehn Jahre ab Eintragung, der zehnte Jahrestag zählt noch.
example : auslandVerbotZuLoeschen ⟨2026, 5, 2⟩ .eu false ⟨2016, 5, 2⟩ = some false := by decide
example : auslandVerbotZuLoeschen ⟨2026, 5, 3⟩ .eu false ⟨2016, 5, 2⟩ = some true := by decide
example : auslandVerbotZuLoeschen ⟨2025, 10, 31⟩ .vereinigtesKoenigreich true ⟨2016, 5, 2⟩ = none := by decide
example : auslandVerbotZuLoeschen ⟨2025, 10, 31⟩ .eu true ⟨2016, 5, 2⟩ = some true := by decide

example : protokollAufzubewahren ⟨2026, 4, 1⟩ ⟨2023, 4, 1⟩ = some true ∧
    protokollAufzubewahren ⟨2026, 4, 2⟩ ⟨2023, 4, 1⟩ = some false ∧
    protokollAufzubewahren ⟨2018, 5, 24⟩ ⟨2018, 1, 1⟩ = none := by decide

/-- Eine Verurteilung, die nach dem 31. Dezember 1989 rechtskräftig wurde, wird nie bereinigt. -/
theorem bereinigung_nach_1989_nie (s : Altstrafe) (h : Datum.lt ⟨1989, 12, 31⟩ s.rechtskraftAm = true) :
    alsNachgesehen s = .keine ∧ beginnTilgungsfrist s = .nichtErfasst := by
  have : alsNachgesehen s = .keine := by simp [alsNachgesehen, h]
  simp [beginnTilgungsfrist, this]

example : alsNachgesehen { musterStrafe with rechtskraftAm := ⟨1990, 1, 1⟩ } = .keine :=
  (bereinigung_nach_1989_nie _ (by decide)).1

-- Grenztag: am 31. Dezember 1989 rechtskräftig genügt.
example : alsNachgesehen { musterStrafe with rechtskraftAm := ⟨1989, 12, 31⟩ } = .ganzeStrafe ∧
    beginnTilgungsfrist musterStrafe = .am ⟨2005, 1, 1⟩ := by decide
-- Ein Jahr genau genügt, ein Tag mehr nicht; Freiheits- und Ersatzfreiheitsstrafe zählen zusammen.
example : alsNachgesehen { musterStrafe with strafe := .zeitlich ⟨12, 0⟩ ⟨0, 0⟩ } = .ganzeStrafe ∧
    alsNachgesehen { musterStrafe with strafe := .zeitlich ⟨12, 1⟩ ⟨0, 0⟩ } = .keine ∧
    alsNachgesehen { musterStrafe with strafe := .zeitlich ⟨6, 0⟩ ⟨6, 0⟩ } = .ganzeStrafe ∧
    alsNachgesehen { musterStrafe with strafe := .zeitlich ⟨7, 0⟩ ⟨6, 0⟩ } = .keine := by decide
-- Resttage: 11 Monate und 28 Tage sicher, 29 bis 31 offen, 32 sicher zu viel; 400 Tage allein sind zu viel.
example : alsNachgesehen { musterStrafe with strafe := .zeitlich ⟨11, 28⟩ ⟨0, 0⟩ } = .ganzeStrafe ∧
    alsNachgesehen { musterStrafe with strafe := .zeitlich ⟨11, 31⟩ ⟨0, 0⟩ } = .offen ∧
    alsNachgesehen { musterStrafe with strafe := .zeitlich ⟨11, 32⟩ ⟨0, 0⟩ } = .keine ∧
    alsNachgesehen { musterStrafe with strafe := .zeitlich ⟨0, 0⟩ ⟨0, 400⟩ } = .keine := by decide
-- Lebenslang nie, Todesstrafe offen.
example : alsNachgesehen { musterStrafe with strafe := .lebenslang } = .keine ∧
    alsNachgesehen { musterStrafe with strafe := .todesstrafe } = .offen ∧
    beginnTilgungsfrist { musterStrafe with strafe := .todesstrafe } = .offen ∧
    beginnTilgungsfrist { musterStrafe with strafe := .lebenslang } = .nichtErfasst := by decide
-- Teilweise vollstreckt: nur der Rest; ganz vollstreckt oder ausländisches Gericht: nichts.
example : alsNachgesehen { musterStrafe with vollzug := .teilweise } = .nichtVollstreckterTeil ∧
    alsNachgesehen { musterStrafe with vollzug := .ganz } = .keine ∧
    alsNachgesehen { musterStrafe with inlaendischesOrdentlichesGericht := false } = .keine := by decide

example : beginnTilgungsfrist { musterStrafe with vollzug := .teilweise } = .am ⟨2005, 1, 1⟩ := by decide

end AustrianLawLean.StRegG.Loeschung
