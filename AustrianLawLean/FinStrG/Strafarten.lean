import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.FinStrG.Strafrahmen
import AustrianLawLean.StGB.BedingteNachsicht
import AustrianLawLean.StGB.NachtraeglicheVerurteilung
import AustrianLawLean.StGB.Strafbemessung

/-!
# Geldstrafe statt Freiheitsstrafe, Ersatzfreiheitsstrafe, bedingte Nachsicht, Entzug von Berechtigungen (§§ 15 Abs 4, 16, 20, 26, 27 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 15 `NOR40123208`, § 16 `NOR40093319`, § 20 `NOR40051962`, § 26 `NOR40205275`, § 27 `NOR12043058`.

* **§ 15 Abs 4:** „Bei Finanzvergehen, die mit einer zwingend zu verhängenden Freiheitsstrafe bedroht sind, sind die §§ 37 und 41 StGB sinngemäß mit der Maßgabe anzuwenden, dass die an Stelle der Freiheitsstrafe zu verhängende Geldstrafe mit bis zu 500 000 Euro zu bemessen ist.“ Seit 1. Jänner 2011.
* **§ 16:** „Die Mindestgeldstrafe beträgt 20 Euro.“ Davor 7,25 Euro (`NOR40024953`, ab 1. Jänner 2002) und 10 Euro (`NOR40051961`, ab 5. Juni 2004); 20 Euro seit 29. Dezember 2007.
* **§ 20 Abs 1:** „Wird auf eine Geldstrafe oder auf Wertersatz erkannt, so ist zugleich die für den Fall der Uneinbringlichkeit an deren Stelle tretende Ersatzfreiheitsstrafe festzusetzen.“
* **§ 20 Abs 2:** Bei Finanzvergehen, deren Ahndung dem Gericht vorbehalten ist, „das Höchstmaß von je einem Jahr, wenn jedoch die Geldstrafdrohung das Zweifache des Betrages, nach dem sich sonst die Strafdrohung richtet, übersteigt, das Höchstmaß von je eineinhalb Jahren und wenn dieser Betrag 500.000 Euro übersteigt, das Höchstmaß von je zwei Jahren“; im Fall des § 58 Abs 2 lit a „das Höchstmaß von je drei Monaten und bei den übrigen Finanzvergehen das Höchstmaß von je sechs Wochen“. In dieser Fassung seit 5. Juni 2004.
* **§ 26 Abs 1:** „Die Strafe des Verfalls darf nicht bedingt nachgesehen werden. Eine Geldstrafe darf nur bis zur Hälfte bedingt nachgesehen werden. Der nicht bedingt nachgesehene Teil der Geldstrafe muss jedoch mindestens 10% des strafbestimmenden Wertbetrages betragen.“ Hälfte und 10 % seit 1. Jänner 2011 (davor `NOR12057362`).
* **§ 26 Abs 2:** „War mit dem Finanzvergehen eine Abgabenverkürzung oder ein sonstiger Einnahmenausfall verbunden, so hat das Gericht dem Verurteilten die Weisung zu erteilen, den Betrag, den er schuldet oder für den er zur Haftung herangezogen werden kann, zu entrichten. Wäre die unverzügliche Entrichtung für den Verurteilten unmöglich oder mit besonderen Härten verbunden, so ist ihm hiefür eine angemessene Frist zu setzen, die ein Jahr nicht übersteigen darf.“
* **§ 26 Abs 3:** „Für die nachträgliche Milderung der durch die Gerichte für Finanzvergehen verhängten Strafen gilt § 31a StGB sinngemäß.“ Seit 15. August 2018.
* **§ 27 Satz 1:** „Wird wegen eines Finanzvergehens vom Gericht eine Freiheitsstrafe verhängt, so kann dem Bestraften eine auf Grund eines Bundesgesetzes erlangte Berechtigung zur Ausübung einer wirtschaftlichen Tätigkeit […] für eine bestimmte Zeit oder auf Dauer entzogen werden, wenn die Berechtigung zur Begehung der Tat mißbraucht worden ist.“

Der Parameter `recht` ist ein Tag, dessen Fassung gilt: die Tatzeit oder die Entscheidung erster Instanz, je nachdem, was `Geltung.anzuwendendesRecht` ergibt.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 20 (Justiz 16, VwGH 14, VfGH 4 Treffer), § 26 (Justiz 25), § 15 (Justiz 5, VwGH 4), § 16 (VwGH 5), § 27 (VwGH 0); in Entscheidungstexten der Justiz ‚Ersatzfreiheitsstrafe UND § 20 Abs 2 FinStrG‘ (41 Treffer). Das Bundesfinanzgericht ist nicht durchsucht.

* **OGH 13 Os 55/13g:** Bei Angeklagten, denen nur die Geldstrafe des § 33 Abs 5 (bis zum Zweifachen) drohte: »Die Ersatzfreiheitsstrafe steht mit Blick auf die diesbezügliche Obergrenze von zwei Jahren (§ 20 Abs 2 dritter Fall FinStrG) in adäquater Relation zur Geldstrafe.« Der dritte Fall setzt den zweiten also nicht voraus. **Spannung:** OGH 13 Os 136/21f (Rz 9) lässt sich auch so lesen, dass die zwei Jahre nur bei einer Drohung über dem Zweifachen gelten: »In den Fällen, in denen die Strafdrohung das Zweifache des strafbestimmenden Wertbetrags […] übersteigt, liegt das Höchstmaß bei eineinhalb Jahren, sofern der strafbestimmende Wertbetrag 500.000 Euro überschreitet, bei zwei Jahren«. Das Modell folgt der ersten Entscheidung (`ersatz_stufen`). **OGH 13 Os 136/21f:** Bei der Abgabenhinterziehung reicht die Drohung genau bis zum Zweifachen, übersteigt es also nicht: bis 500 000 Euro bleibt es bei einem Jahr.
* **OGH RS0086653:** Kommt ein Vergehen nur wegen des Zusammenhangs mit einem anderen vor das Gericht, gilt: Das »bewirkt keine Veränderung der sie betreffenden Strafdrohung«. Zu § 15 Abs 3 sagt es RS0087393 ebenso. Deshalb fragt `ersatzHoechst`, wem die Ahndung dieses Vergehens für sich vorbehalten ist.
* **OGH RS0132972:** Für die einheitliche Geldstrafe gibt es nur eine Ersatzfreiheitsstrafe, auch bei teilbedingter Nachsicht. **OGH RS0086634, RS0113138:** Die Ersatzfreiheitsstrafe ist zwingend und nicht für sich bedingt nachsehbar.
* **VwGH 2008/15/0138:** Die Ersatzfreiheitsstrafe ist nach den Umständen des Einzelfalls festzusetzen, ohne Ausrichtung an der höchstmöglichen Geldstrafe. **VwGH 98/14/0177:** Maßgebend ist die Schuld; geringe wirtschaftliche Leistungsfähigkeit ist dafür ohne Bedeutung.
* **OGH RS0131655:** Die 10 % gelten auch beim Abgabenbetrug (§ 39). **OGH RS0143713:** § 44 Abs 2 StGB gilt nicht. **OGH RS0129907:** Für Verbandsgeldbußen gelten die §§ 6 und 7 VbVG, nicht die Grenzen hier.
* **OGH RS0086112, RS0086125, RS0116853:** Die Weisung ist zwingend, nur für den noch geschuldeten Betrag zulässig und setzt bei einer Haftung den Haftungsbescheid voraus. Eine Einschränkung ‚nach Kräften‘ gibt es nicht (RS0086086).

## Befunde

* **Die Hälfte genügt nicht immer** (`bedingt_zehn_prozent_sticht`): Ist die Geldstrafe klein, lässt die 10-%-Grenze weniger oder gar keine bedingte Nachsicht zu.
* **Sprung bei 500 000 Euro** (`ersatz_stufen`): Bei Abgabenhinterziehung verdoppelt sich das Höchstmaß von einem auf zwei Jahre; die eineinhalb Jahre braucht heute nur eine Drohung über dem Zweifachen.

## Nicht modelliert

* Die außerordentliche Strafmilderung nach § 41 StGB (siehe `StGB.Strafrahmenaenderung`), die Prognose nach § 43 StGB, bedingte Entlassung und Widerruf (§§ 46 bis 56 StGB); Fassungen der §§ 20 und 26 vor den genannten Tagen und § 16 in Schilling (`none` oder `offen`).
* § 27 Satz 2 (Entzug nach anderen Gesetzen), Umwandlung in gemeinnützige Leistungen (VfGH B 1070/11).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15 Abs 4, 16, 20, 26, 27 FinStrG (Geldstrafe statt Freiheitsstrafe, Mindestgeldstrafe, Ersatzfreiheitsstrafe, bedingte Nachsicht, Weisung, Entzug von Berechtigungen), OGH 13 Os 55/13g, 13 Os 136/21f, RS0086653, RS0132972, RS0131655, VwGH 98/14/0177 | `mindestgeldstrafe_fassungen`, `ersatz_stufen`, `bedingt_zehn_prozent_sticht`, `weisung_faelle`

namespace AustrianLawLean.FinStrG.Strafarten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)
open Zustaendigkeit (Organ)

/-! ## Geldstrafe an Stelle der Freiheitsstrafe (§ 15 Abs 4) -/

/-- § 15 Abs 4: Kommt bei zwingend angedrohter Freiheitsstrafe nach § 37 StGB eine Geldstrafe an ihre Stelle? `drohung`: angedrohte Freiheitsstrafe; `strafeMonate`: die sonst zu verhängende. Vor 2011 `none`. -/
def geldstrafeStattFreiheitsstrafe (recht : Datum) (drohung : StGB.Bausteine.Strafrahmen) (strafeMonate : Nat) (spezialNoetig generalGenuegt : Wertung) : Option StGB.Strafbemessung.Ergebnis37 :=
  if seit .novelle2011 recht then some (StGB.Strafbemessung.geldstrafe37 drohung strafeMonate spezialNoetig generalGenuegt) else none

/-- § 15 Abs 4: Höchstmaß dieser Geldstrafe in Cent (500 000 Euro). -/
def ersatzgeldstrafeHoechstCent : Nat := 50000000

/-- § 15 Abs 4: Die an Stelle der Freiheitsstrafe bemessene Geldstrafe in Cent, höchstens 500 000 Euro. `nachSchuldCent`: was nach der Strafbemessung angemessen wäre. Vor 2011 `none`. -/
def ersatzgeldstrafeCent (recht : Datum) (nachSchuldCent : Nat) : Option Nat := if seit .novelle2011 recht then some (min nachSchuldCent ersatzgeldstrafeHoechstCent) else none

/-- Bis 500 000 Euro bleibt es beim angemessenen Betrag, darüber gilt die Grenze. -/
theorem ersatzgeldstrafe_grenze :
    ersatzgeldstrafeCent ⟨2024, 3, 1⟩ 49999999 = some 49999999 ∧ ersatzgeldstrafeCent ⟨2024, 3, 1⟩ 50000001 = some 50000000 ∧ ersatzgeldstrafeCent ⟨2011, 1, 1⟩ 100 = some 100 ∧ ersatzgeldstrafeCent ⟨2010, 12, 31⟩ 100 = none := by
  decide +kernel

/-- Abgabenbetrug: Bis fünf Jahre Drohung ist bei höchstens einem Jahr Strafe Geldstrafe die Regel, bei der Drohung bis zehn Jahre nur zulässig, wenn auch die Generalprävention sie erlaubt; vor 2011 galt Abs 4 nicht. -/
theorem geldstrafe_statt_freiheit_faelle :
    geldstrafeStattFreiheitsstrafe ⟨2024, 3, 1⟩ (.bis 60) 12 .nein .nein = some .geldstrafePflicht ∧ geldstrafeStattFreiheitsstrafe ⟨2024, 3, 1⟩ (.bis 60) 13 .nein .nein = some .nichtAnwendbar ∧
    geldstrafeStattFreiheitsstrafe ⟨2024, 3, 1⟩ (.vonBis 12 120) 12 .nein .ja = some .geldstrafeZulaessig ∧ geldstrafeStattFreiheitsstrafe ⟨2024, 3, 1⟩ (.vonBis 12 120) 12 .nein .nein = some .freiheitsstrafeNoetig ∧
    geldstrafeStattFreiheitsstrafe ⟨2011, 1, 1⟩ (.bis 60) 12 .ja .ja = some .freiheitsstrafeNoetig ∧ geldstrafeStattFreiheitsstrafe ⟨2010, 12, 31⟩ (.bis 60) 12 .nein .nein = none := by
  decide +kernel

/-! ## Mindestgeldstrafe (§ 16) -/

/-- § 16: Mindestgeldstrafe in Cent nach der Fassung des Tages; vor 2002 (Schilling) `none`. -/
def mindestgeldstrafeAm (recht : Datum) : Option Nat :=
  if !seit .euro2002 recht then none else if !seit .novelle2004 recht then some 725 else if !seit .mindestgeldstrafe2007 recht then some 1000 else some Strafrahmen.mindestgeldstrafeCent

/-- Die drei Eurobeträge an ihren Grenztagen. -/
theorem mindestgeldstrafe_fassungen :
    mindestgeldstrafeAm ⟨2001, 12, 31⟩ = none ∧ mindestgeldstrafeAm ⟨2002, 1, 1⟩ = some 725 ∧ mindestgeldstrafeAm ⟨2004, 6, 4⟩ = some 725 ∧ mindestgeldstrafeAm ⟨2004, 6, 5⟩ = some 1000 ∧
    mindestgeldstrafeAm ⟨2007, 12, 28⟩ = some 1000 ∧ mindestgeldstrafeAm ⟨2007, 12, 29⟩ = some 2000 := by
  decide +kernel

/-! ## Ersatzfreiheitsstrafe (§ 20) -/

/-- Höchstmaß einer Ersatzfreiheitsstrafe. -/
inductive Hoechstmass where
  | wochen (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- § 20 Abs 2: Höchstmaß der Ersatzfreiheitsstrafe, je für die Geldstrafe und für den Wertersatz. `o`: wem die Ahndung dieses Vergehens für sich vorbehalten ist (ohne den bloßen Zusammenhang, OGH RS0086653). `drohungCent`: Höchstmaß der Geldstrafe; `betragCent`: der Betrag, nach dem sie sich richtet, bei mehreren Vergehen die Summe. Vor dem 5. Juni 2004 `none`. -/
def ersatzHoechst (recht : Datum) (o : Organ) (drohungCent betragCent : Nat) : Option Hoechstmass :=
  if !seit .novelle2004 recht then none else
  match o with
  | .gericht => if 50000000 < betragCent then some (.monate 24) else if 2 * betragCent < drohungCent then some (.monate 18) else some (.monate 12)
  | .spruchsenatWertbetrag => some (.monate 3)
  | .spruchsenatAufAntrag | .finanzstrafbehoerde => some (.wochen 6)

/-- Alle Fälle des § 20 Abs 2: Genau das Zweifache und genau 500 000 Euro gehören noch zur niedrigeren Stufe. -/
theorem ersatz_stufen :
    ersatzHoechst ⟨2024, 3, 1⟩ .gericht 40000000 20000000 = some (.monate 12) ∧ ersatzHoechst ⟨2024, 3, 1⟩ .gericht 40000001 20000000 = some (.monate 18) ∧
    ersatzHoechst ⟨2024, 3, 1⟩ .gericht 100000000 50000000 = some (.monate 12) ∧ ersatzHoechst ⟨2024, 3, 1⟩ .gericht 100000002 50000001 = some (.monate 24) ∧
    ersatzHoechst ⟨2024, 3, 1⟩ .spruchsenatWertbetrag 20000000 10000000 = some (.monate 3) ∧ ersatzHoechst ⟨2024, 3, 1⟩ .spruchsenatAufAntrag 2000000 1000000 = some (.wochen 6) ∧
    ersatzHoechst ⟨2024, 3, 1⟩ .finanzstrafbehoerde 2000000 1000000 = some (.wochen 6) ∧ ersatzHoechst ⟨2004, 6, 5⟩ .finanzstrafbehoerde 2000000 1000000 = some (.wochen 6) ∧
    ersatzHoechst ⟨2004, 6, 4⟩ .finanzstrafbehoerde 2000000 1000000 = none := by
  decide +kernel

/-- **Satz (OGH 13 Os 136/21f):** Bei der Abgabenhinterziehung gibt es die eineinhalb Jahre nie, weil die Drohung das Zweifache nicht übersteigt. -/
theorem hinterziehung_nie_achtzehn_monate (recht : Datum) (o : Organ) (w : Nat) : ersatzHoechst recht o (Strafrahmen.geldstrafeHoechstCent .hinterziehung w) w ≠ some (.monate 18) := by
  unfold ersatzHoechst Strafrahmen.geldstrafeHoechstCent
  split
  · simp
  · cases o <;> simp
    split <;> simp

/-! ## Bedingte Nachsicht (§ 26 Abs 1) -/

/-- Was das Gericht verhängt hat. -/
inductive Strafe where
  | verfall
  | wertersatz
  | geldstrafe
  | freiheitsstrafe
  | ersatzfreiheitsstrafe
  deriving DecidableEq, Repr

/-- § 26 Abs 1: Ist die Strafe überhaupt bedingt nachsehbar? Nur Strafen der Gerichte, nie der Verfall, nie die Ersatzfreiheitsstrafe für sich. -/
def nachsehbar (vomGericht : Bool) : Strafe → Bool
  | .verfall | .ersatzfreiheitsstrafe => false
  | .wertersatz | .geldstrafe | .freiheitsstrafe => vomGericht

/-- § 26 Abs 1 Satz 3 und 4: Der größte Teil einer Geldstrafe in Cent, der bedingt nachgesehen werden darf: höchstens die Hälfte, und es müssen mindestens 10 % des strafbestimmenden Wertbetrags unbedingt bleiben. Vor 2011 `none` (andere Regel). -/
def geldstrafeHoechstensBedingt (recht : Datum) (strafeCent wertbetragCent : Nat) : Option Nat :=
  if seit .novelle2011 recht then some (min (strafeCent / 2) (strafeCent - (wertbetragCent + 9) / 10)) else none

/-- Welche Strafen: jede einmal, bei der Finanzstrafbehörde keine. -/
theorem nachsehbar_faelle :
    nachsehbar true .verfall = false ∧ nachsehbar true .wertersatz = true ∧ nachsehbar true .geldstrafe = true ∧ nachsehbar true .freiheitsstrafe = true ∧ nachsehbar true .ersatzfreiheitsstrafe = false ∧
    nachsehbar false .geldstrafe = false ∧ nachsehbar false .wertersatz = false := by
  decide

/-- **Befund:** Wertbetrag 200 000 Euro: Von 100 000 Euro Geldstrafe dürfen 50 000 bedingt sein, von 30 000 nur 10 000, von 20 000 nichts. -/
theorem bedingt_zehn_prozent_sticht :
    geldstrafeHoechstensBedingt ⟨2024, 3, 1⟩ 10000000 20000000 = some 5000000 ∧ geldstrafeHoechstensBedingt ⟨2024, 3, 1⟩ 3000000 20000000 = some 1000000 ∧
    geldstrafeHoechstensBedingt ⟨2024, 3, 1⟩ 2000000 20000000 = some 0 ∧ geldstrafeHoechstensBedingt ⟨2011, 1, 1⟩ 2000000 20000000 = some 0 ∧ geldstrafeHoechstensBedingt ⟨2010, 12, 31⟩ 2000000 20000000 = none := by
  decide +kernel

/-- **Satz (§ 26 Abs 1):** Reicht die Geldstrafe an die 10 % heran, bleiben immer mindestens 10 % des Wertbetrags und mindestens die halbe Strafe unbedingt. -/
theorem bedingt_haelt_beide_grenzen (recht : Datum) (s w b : Nat) (hs : w ≤ 10 * s) (h : geldstrafeHoechstensBedingt recht s w = some b) : 2 * b ≤ s ∧ w ≤ 10 * (s - b) := by
  unfold geldstrafeHoechstensBedingt at h
  split at h
  · simp only [Option.some.injEq] at h
    omega
  · cases h

/-! ## Weisung und nachträgliche Milderung (§ 26 Abs 2 und 3) -/

/-- Inhalt der Weisung nach § 26 Abs 2. -/
inductive Weisung where
  | keine
  /-- Unverzüglich zu entrichten. -/
  | sofort (cent : Nat)
  /-- Mit angemessener Frist von höchstens zwölf Monaten. -/
  | mitFrist (cent : Nat)
  | offen
  deriving DecidableEq, Repr

/-- § 26 Abs 2: Welche Weisung ist zu erteilen? Nur vom Gericht (`gericht`) und nur, wenn eine Strafe bedingt nachgesehen wird (`bedingtNachgesehen`; VwGH 92/16/0106: ohne bedingte Nachsicht auch keine Weisung). `ausfall`: Abgabenverkürzung oder sonstiger Einnahmenausfall; `offenCent`: was der Verurteilte jetzt noch schuldet oder wofür er mit Bescheid haftet; `unmoeglichOderHaerte`: Die unverzügliche Entrichtung wäre unmöglich oder mit besonderen Härten verbunden. -/
def weisung (gericht bedingtNachgesehen ausfall : Bool) (offenCent : Nat) (unmoeglichOderHaerte : Wertung) : Weisung :=
  if !gericht || !bedingtNachgesehen || !ausfall || decide (offenCent = 0) then .keine else
  match unmoeglichOderHaerte with
  | .ja => .mitFrist offenCent
  | .nein => .sofort offenCent
  | .offen => .offen

/-- § 26 Abs 2 Satz 2: Ist eine Zahlungsfrist dieser Länge zulässig? -/
def weisungsfristZulaessig (monate : Nat) : Bool := decide (monate ≤ 12)

/-- Weisung: ohne Ausfall oder ohne offenen Betrag keine, ebenso bei der Finanzstrafbehörde und ohne bedingte Nachsicht; sonst sofort oder mit Frist bis zu einem Jahr. -/
theorem weisung_faelle :
    weisung true true false 100 .nein = .keine ∧ weisung true true true 0 .nein = .keine ∧ weisung true true true 100 .nein = .sofort 100 ∧ weisung true true true 100 .ja = .mitFrist 100 ∧ weisung true true true 100 .offen = .offen ∧
    weisung false true true 100 .nein = .keine ∧ weisung true false true 100 .nein = .keine ∧
    weisungsfristZulaessig 12 = true ∧ weisungsfristZulaessig 13 = false := by
  decide

/-- § 26 Abs 3: Nachträgliche Milderung einer vom Gericht verhängten Strafe wie nach § 31a StGB, seit 15. August 2018. `none`: gilt noch nicht oder die Wertung ist offen. -/
def milderungNachRechtskraft (tag : Datum) (alt angemessen : Nat) (neueUmstaende : Wertung) (nurRechtsfehler : Bool) : Option Nat :=
  if seit .milderung2018 tag then StGB.NachtraeglicheVerurteilung.milderung31a alt angemessen neueUmstaende nurRechtsfehler else none

/-- Grenztag der Milderung und ihre Voraussetzung. -/
theorem milderung_faelle :
    milderungNachRechtskraft ⟨2018, 8, 15⟩ 5000 3000 .ja false = some 3000 ∧ milderungNachRechtskraft ⟨2018, 8, 14⟩ 5000 3000 .ja false = none ∧
    milderungNachRechtskraft ⟨2024, 3, 1⟩ 5000 3000 .nein false = some 5000 ∧ milderungNachRechtskraft ⟨2024, 3, 1⟩ 5000 3000 .ja true = some 5000 := by
  decide +kernel

/-! ## Entzug von Berechtigungen (§ 27) -/

/-- § 27 Satz 1: Kann die Berechtigung entzogen werden? Das Gericht (nicht die Finanzstrafbehörde) muss eine Freiheitsstrafe verhängt haben, die Berechtigung muss auf einem Bundesgesetz beruhen, eine wirtschaftliche Tätigkeit betreffen und zur Tat missbraucht worden sein. `ja` heißt: Die Behörde darf, sie muss nicht. -/
def entzugMoeglich (gericht freiheitsstrafe bundesgesetzlich : Bool) (wirtschaftlicheTaetigkeit missbraucht : Wertung) : Wertung :=
  if gericht && freiheitsstrafe && bundesgesetzlich then Wertung.und wirtschaftlicheTaetigkeit missbraucht else .nein

/-- Jede Voraussetzung des § 27 ist nötig. -/
theorem entzug_faelle :
    entzugMoeglich true true true .ja .ja = .ja ∧ entzugMoeglich false true true .ja .ja = .nein ∧ entzugMoeglich true false true .ja .ja = .nein ∧ entzugMoeglich true true false .ja .ja = .nein ∧
    entzugMoeglich true true true .nein .ja = .nein ∧ entzugMoeglich true true true .ja .nein = .nein ∧ entzugMoeglich true true true .ja .offen = .offen := by
  decide

/-- **Befund:** Die Geldstrafe an Stelle der Freiheitsstrafe geht bis 500 000 Euro, ein Drittel der Geldstrafe, die § 39 Abs 3 neben der Freiheitsstrafe erlaubt (1,5 Millionen Euro). -/
theorem ersatzgeldstrafe_ein_drittel : 3 * ersatzgeldstrafeHoechstCent = Strafrahmen.geldstrafeHoechstCent (.abgabenbetrug false) 0 := by
  decide

end AustrianLawLean.FinStrG.Strafarten
