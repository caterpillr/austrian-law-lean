import AustrianLawLean.StVfG.Wirksamkeit

/-!
# Sterbeverfügung: Werbeverbot, wirtschaftliche Vorteile und Strafen (§§ 12 und 13 StVfG)

Fassung: RIS, Sterbeverfügungsgesetz (StVfG, Gesetzesnummer 20011782), geltende Fassung am 25. Dezember 2026, CC BY 4.0.
§ 12 (`NOR40267601`, ab 31. Dezember 2024), § 13 (`NOR40240931`). Zum Vergleich § 12 in der Stammfassung (historisch,
`NOR40240930`, bis 30. Dezember 2024). § 22 VStG (`NOR40147707`).

Zitate:
* **§ 12 Abs 1:** „Es ist verboten, mit der Hilfeleistung zu werben. Das Werbeverbot umfasst Werbung, die eigene oder fremde
  Hilfeleistung oder Mittel, Gegenstände oder Verfahren, die zur Selbsttötung geeignet sind, unter Hinweis auf diese Eignung
  anpreist.“
* **§ 12 Abs 1 Satz 2 Stammfassung (historisch, `NOR40240930`):** „Das Werbeverbot umfasst Werbung, die eigene oder fremde
  Hilfeleistung oder Mittel, Gegenstände oder Verfahren, die zur Selbsttötung geeignet sind, unter Hinweis auf diese Eignung
  anbietet, ankündigt oder anpreist.“
* **§ 12 Abs 2:** „Es ist zulässig, eine sterbewillige Person auf die Möglichkeit der Errichtung einer Sterbeverfügung nach
  diesem Bundesgesetz hinzuweisen. Jedenfalls zulässig ist der Hinweis 1. von ärztlichen Personen und der Österreichischen
  Ärztekammer darauf, dass sie eine Aufklärung nach § 7 anbieten bzw. wo eine Aufklärung angeboten wird; 2. von dokumentierenden
  Personen, der Österreichischen Notariatskammer und den Patientenvertretungen darauf, dass sie eine Dokumentation von
  Sterbeverfügungen vornehmen bzw. wo eine Sterbeverfügung errichtet werden kann, oder 3. von Apotheken und der Österreichischen
  Apothekerkammer darauf, dass sie ein Präparat unter den Bedingungen des § 11 abgeben bzw. welche Apotheken das Präparat
  abgeben.“
* **§ 12 Abs 3:** „Es ist verboten, sterbewilligen Personen eine Hilfeleistung anzubieten oder diese durchzuführen, wenn man sich
  oder einem Dritten dafür wirtschaftliche Vorteile versprechen lässt oder annimmt, die über den Ersatz des nachgewiesenen
  Aufwands hinausgehen.“
* **§ 13:** „Wer den Verboten gemäß § 12 Abs. 1 oder Abs. 3 zuwiderhandelt, begeht eine Verwaltungsübertretung und ist mit einer
  Geldstrafe bis zu 30 000 Euro, im Wiederholungsfall bis zu 60 000 Euro, zu bestrafen. Im Fall des Verbotes gemäß § 12 Abs. 1
  ist auch der Versuch strafbar.“
* **§ 22 Abs 1 VStG:** „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur
  dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“

## Geltungsbeginn

§ 12 Abs 3 und § 13 gelten seit dem 1. Jänner 2022 (§ 14 Abs 1) unverändert. § 12 Abs 1 lautet seit dem 31. Dezember 2024 (RIS)
ohne „anbietet, ankündigt oder“: Der VfGH hat diese Wörter aufgehoben (G 229/2023 ua). Die Funktionen nehmen den Tattag als
Eingabe.

## Rechtsprechung

* **VfGH 12. 12. 2024, G 229/2023 ua** (`ECLI:AT:VFGH:2024:G229.2023`): Die Wort- und Zeichenfolge »anbietet, ankündigt oder« in
  § 12 Abs 1 StVfG wurde als verfassungswidrig aufgehoben. In den Entscheidungsgründen (Punkt 9.3) versteht der Gerichtshof die
  Stammfassung dahin, »dass nicht nur das (unsachliche) Anpreisen, sondern auch jeglicher sachliche Hinweis von Personen, dass
  sie zur Hilfeleistung (§3 Z4 StVfG) gegenüber Sterbewilligen bereit sind, unzulässig ist.« Die übrigen Anträge gegen § 12 und
  § 13 wurden abgewiesen. Er hält auch fest, dass Hinweise darauf, dass jemand die ärztliche Aufklärung durchführt oder an der
  Errichtung mitwirkt, keine Hilfeleistung bewerben (§ 3 Z 4).

## Befunde

* **Der sachliche Hinweis ist seit Ende 2024 nicht mehr erfasst (`sachlicher_hinweis_nach_aufhebung`):** Wer nach dem 30. Dezember
  2024 sachlich darauf hinweist, dass er zur Hilfeleistung bereit ist, verstößt nach dieser Lesart nicht gegen § 12 Abs 1; vorher
  lässt das Modell die Frage offen (Anlassfall und Günstigkeit, Annahme 2).
* **Versuch nur beim Werbeverbot (`versuch_nur_werbeverbot`):** Der Versuch ist nur bei § 12 Abs 1 strafbar, nicht beim Verbot
  wirtschaftlicher Vorteile.
* **Gerichtlich strafbare Handlung geht vor (`gericht_geht_vor`):** Ist die Tat zugleich gerichtlich strafbar (etwa Mitwirkung an
  der Selbsttötung aus verwerflichem Beweggrund, § 78 Abs 2 StGB), ist sie nach § 22 Abs 1 VStG nicht als Verwaltungsübertretung
  strafbar.

**Annahmen (Lesarten):** (1) `anpreisen` und `sachlich` unterscheidet der Aufrufer. Ein Hinweis, der das Sachliche übersteigt,
ist Anpreisen. (2) Für Taten vor dem 31. Dezember 2024, die nur anbieten oder ankündigen, ist offen, ob nach Art 140 Abs 7 B-VG
und § 1 Abs 2 VStG noch bestraft werden darf. (3) § 12 Abs 2 erlaubt Hinweise auf die Möglichkeit der Errichtung und die in Z 1
bis 3 genannten Hinweise; er erlaubt nichts weiter. (4) § 22 Abs 1 VStG (Subsidiarität) gilt, weil das StVfG nichts anderes
bestimmt.

## Nicht modelliert

* Die Verjährung (§ 31 VStG, `VStG.Verjaehrung`), die Strafbemessung (§ 19 VStG) und das Verfahren.
* Wann ein Wiederholungsfall vorliegt: Das StVfG sagt es nicht; die Eingabe ist eine Wertung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 13 StVfG (Werbeverbot, wirtschaftliche Vorteile, Strafen), VfGH G 229/2023 | `sachlicher_hinweis_nach_aufhebung`, `gericht_geht_vor`

namespace AustrianLawLean.StVfG.Verbote

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.StVfG.Wirksamkeit

/-- Erster Tag der geltenden Fassung von § 12 Abs 1 (RIS). -/
def inkrafttretenAufhebungWerbung : Datum := ⟨2024, 12, 31⟩

/-- § 12 Abs 1 und 2: Art der Äußerung. -/
inductive Aeusserung where
  /-- Anpreisen der Hilfeleistung oder geeigneter Mittel unter Hinweis auf die Eignung. -/
  | anpreisen
  /-- Sachlich die eigene oder fremde Bereitschaft zur Hilfeleistung mitteilen, anbieten oder ankündigen. -/
  | sachlichAnbietenOderAnkuendigen
  /-- § 12 Abs 2 Satz 1: Hinweis an eine sterbewillige Person auf die Möglichkeit der Errichtung. -/
  | hinweisAufErrichtungsmoeglichkeit
  /-- Eine andere Äußerung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 12 Abs 2 Satz 2 Z 1 bis 3: Wer worüber jedenfalls hinweisen darf. -/
inductive Hinweisende where
  | aerztlichOderAerztekammer
  | dokumentierendOderNotariatskammerOderPatientenvertretung
  | apothekeOderApothekerkammer
  deriving DecidableEq, Repr

/-- Gegenstand eines Hinweises nach § 12 Abs 2 Satz 2. -/
inductive Hinweisgegenstand where
  | aufklaerung
  | dokumentation
  | praeparatAbgabe
  deriving DecidableEq, Repr

/-- § 12 Abs 2 Satz 2: Ist dieser Hinweis jedenfalls zulässig? `none`, wenn Person und Gegenstand nicht zusammengehören: Der
    Satz sagt dann nichts (kein Verbot). -/
def jedenfallsZulaessig : Hinweisende → Hinweisgegenstand → Option Bool
  | .aerztlichOderAerztekammer, .aufklaerung => some true
  | .dokumentierendOderNotariatskammerOderPatientenvertretung, .dokumentation => some true
  | .apothekeOderApothekerkammer, .praeparatAbgabe => some true
  | _, _ => none

/-- Die drei Ziffern und eine Vertauschung. -/
theorem hinweis_grenzen :
    jedenfallsZulaessig .aerztlichOderAerztekammer .aufklaerung = some true ∧
    jedenfallsZulaessig .dokumentierendOderNotariatskammerOderPatientenvertretung .dokumentation = some true ∧
    jedenfallsZulaessig .apothekeOderApothekerkammer .praeparatAbgabe = some true ∧
    jedenfallsZulaessig .apothekeOderApothekerkammer .aufklaerung = none ∧
    jedenfallsZulaessig .aerztlichOderAerztekammer .praeparatAbgabe = none := by decide

/-- Ergebnis zu § 12. -/
inductive Verbot where
  | verboten
  | nichtErfasst
  /-- Offen: eine Frage der alten Fassung oder eine nicht entschiedene Wertung. -/
  | offen
  /-- Vor dem 1. Jänner 2022 gab es das Verbot nicht. -/
  | vorInkrafttreten
  deriving DecidableEq, Repr

/-- § 12 Abs 1 und 2: Ist die Äußerung am Tattag verboten? -/
def werbung (tattag : Datum) (a : Aeusserung) : Verbot :=
  if Datum.lt tattag StVfG.Errichtung.inkrafttretenGesetz then .vorInkrafttreten
  else
    match a with
    | .anpreisen => .verboten
    | .sachlichAnbietenOderAnkuendigen =>
      if Datum.lt tattag inkrafttretenAufhebungWerbung then .offen else .nichtErfasst
    | .hinweisAufErrichtungsmoeglichkeit => .nichtErfasst
    | .andere => .nichtErfasst

/-- VfGH G 229/2023: Der sachliche Hinweis ist seit dem 31. Dezember 2024 nicht erfasst, davor offen; Anpreisen ist immer
    verboten. -/
theorem sachlicher_hinweis_nach_aufhebung :
    werbung ⟨2024, 12, 30⟩ .sachlichAnbietenOderAnkuendigen = .offen ∧
    werbung ⟨2024, 12, 31⟩ .sachlichAnbietenOderAnkuendigen = .nichtErfasst ∧
    werbung ⟨2024, 12, 30⟩ .anpreisen = .verboten ∧
    werbung ⟨2027, 1, 1⟩ .anpreisen = .verboten ∧
    werbung ⟨2027, 1, 1⟩ .hinweisAufErrichtungsmoeglichkeit = .nichtErfasst ∧
    werbung ⟨2027, 1, 1⟩ .andere = .nichtErfasst ∧
    werbung ⟨2021, 12, 31⟩ .anpreisen = .vorInkrafttreten := by
  decide +kernel

/-- § 12 Abs 3: Ist das Anbieten oder Durchführen der Hilfeleistung wegen wirtschaftlicher Vorteile verboten? `vorteilCent`
    ist der versprochene oder angenommene Vorteil (für sich oder einen Dritten), `aufwandCent` der nachgewiesene Aufwand. -/
def vorteilsVerbot (tattag : Datum) (vorteilCent aufwandCent : Nat) (anbietetOderDurchfuehrt : Bool) : Verbot :=
  if Datum.lt tattag StVfG.Errichtung.inkrafttretenGesetz then .vorInkrafttreten
  else if anbietetOderDurchfuehrt && aufwandCent < vorteilCent then .verboten
  else .nichtErfasst

/-- § 12 Abs 3: Ersatz bis zum nachgewiesenen Aufwand ist zulässig, ein Cent mehr nicht. -/
theorem aufwandsersatz_grenze (t : Datum) (ht : Datum.lt t StVfG.Errichtung.inkrafttretenGesetz = false) (a : Nat) :
    vorteilsVerbot t a a true = .nichtErfasst ∧ vorteilsVerbot t (a + 1) a true = .verboten ∧
    vorteilsVerbot t (a + 1) a false = .nichtErfasst := by
  simp [vorteilsVerbot, ht]

example : vorteilsVerbot ⟨2027, 1, 1⟩ 10000 10000 true = .nichtErfasst ∧
    vorteilsVerbot ⟨2027, 1, 1⟩ 10001 10000 true = .verboten ∧
    vorteilsVerbot ⟨2021, 1, 1⟩ 10001 10000 true = .vorInkrafttreten := by decide +kernel

/-! ## § 13: die Strafe -/

/-- Welches Verbot verletzt ist. -/
inductive Uebertretung where
  | werbeverbot
  | wirtschaftlicheVorteile
  deriving DecidableEq, Repr

/-- § 13 Satz 1: Höchstmaß in Cent; im Wiederholungsfall das doppelte. -/
def hoechststrafeCent (wiederholung : Bool) : Nat := if wiederholung then 6000000 else 3000000

/-- § 13 Satz 1 mit § 22 Abs 1 VStG: der Strafrahmen. -/
inductive Strafe where
  /-- § 14 Abs 1: Die Tat liegt vor dem 1. Jänner 2022. -/
  | vorInkrafttreten
  /-- Nicht strafbar als Verwaltungsübertretung, weil die Tat gerichtlich strafbar ist (§ 22 Abs 1 VStG). -/
  | gerichtlichStrafbar
  /-- Versuch beim Verbot wirtschaftlicher Vorteile: § 13 Satz 2 nennt ihn nicht. -/
  | versuchNichtStrafbar
  /-- Das Höchstmaß in Cent; ein Mindestmaß nennt § 13 nicht. -/
  | geldstrafeBis (cent : Nat)
  /-- Ob die Tat gerichtlich strafbar ist oder ein Wiederholungsfall vorliegt, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 13 mit § 8 Abs 1 VStG (Versuch nur, wo angeordnet) und § 22 Abs 1 VStG. -/
def strafe (tattag : Datum) (u : Uebertretung) (versuch : Bool) (gerichtlich wiederholung : Wertung) : Strafe :=
  if Datum.lt tattag StVfG.Errichtung.inkrafttretenGesetz then .vorInkrafttreten
  else if gerichtlich = .ja then .gerichtlichStrafbar
  else if versuch && u = .wirtschaftlicheVorteile then .versuchNichtStrafbar
  else if gerichtlich = .offen || wiederholung = .offen then .offen
  else .geldstrafeBis (hoechststrafeCent (wiederholung = .ja))

/-- § 13: Grundrahmen 30 000 Euro, im Wiederholungsfall 60 000 Euro. -/
theorem strafrahmen :
    strafe ⟨2027, 1, 1⟩ .werbeverbot false .nein .nein = .geldstrafeBis 3000000 ∧
    strafe ⟨2027, 1, 1⟩ .werbeverbot false .nein .ja = .geldstrafeBis 6000000 ∧
    strafe ⟨2027, 1, 1⟩ .wirtschaftlicheVorteile false .nein .nein = .geldstrafeBis 3000000 ∧
    strafe ⟨2027, 1, 1⟩ .werbeverbot false .nein .offen = .offen ∧
    strafe ⟨2027, 1, 1⟩ .werbeverbot false .offen .nein = .offen ∧
    strafe ⟨2021, 12, 31⟩ .werbeverbot false .nein .nein = .vorInkrafttreten := by decide +kernel

/-- § 13 Satz 2: Der Versuch ist nur beim Werbeverbot strafbar. -/
theorem versuch_nur_werbeverbot :
    strafe ⟨2027, 1, 1⟩ .werbeverbot true .nein .nein = .geldstrafeBis 3000000 ∧
    strafe ⟨2027, 1, 1⟩ .wirtschaftlicheVorteile true .nein .nein = .versuchNichtStrafbar ∧
    strafe ⟨2027, 1, 1⟩ .wirtschaftlicheVorteile true .offen .offen = .versuchNichtStrafbar := by decide +kernel

/-- § 22 Abs 1 VStG: Eine gerichtlich strafbare Tat ist nicht zugleich Verwaltungsübertretung, auch im Wiederholungsfall. -/
theorem gericht_geht_vor (t : Datum) (ht : Datum.lt t StVfG.Errichtung.inkrafttretenGesetz = false) (u : Uebertretung)
    (v : Bool) (w : Wertung) : strafe t u v .ja w = .gerichtlichStrafbar := by
  simp [strafe, ht]

example : strafe ⟨2027, 1, 1⟩ .wirtschaftlicheVorteile false .ja .nein = .gerichtlichStrafbar :=
  gericht_geht_vor _ (by decide) _ _ _

/-- Das Höchstmaß im Wiederholungsfall ist genau das doppelte. -/
theorem wiederholung_doppelt : hoechststrafeCent true = 2 * hoechststrafeCent false := by decide

end AustrianLawLean.StVfG.Verbote
