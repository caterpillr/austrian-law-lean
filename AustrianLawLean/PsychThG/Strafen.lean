import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verwaltungsstrafen, Werbung und Provisionsverbot (§§ 48, 49, 55 PThG 2024)

Fassung: RIS, geltende Fassung am 28. Dezember 2026. Psychotherapiegesetz 2024 (PThG 2024), BGBl. I Nr. 49/2024, Gesetzesnummer 20012578.
Dokumentnummern: § 48 `NOR40261819`, § 49 `NOR40261820`, § 55 `NOR40261826`, § 63 `NOR40261834`, § 67 `NOR40271125`.
Dazu § 17 Abs 4, 5 (`NOR40261788`) und VStG § 20 (`NOR12063103`), § 22 Abs 1 (`NOR40147707`).

Zitate (am 28. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 55 Abs 1 PThG 2024:** „Wer 1. die Psychotherapie berufsmäßig ausübt, ohne hierzu nach diesem Bundesgesetz berechtigt zu
  sein, oder 2. jemanden zur berufsmäßigen Ausübung der Psychotherapie heranzieht, die bzw. der hierzu durch dieses Bundesgesetz
  nicht berechtigt ist, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 15 000 Euro zu bestrafen. Sofern aus
  der Tat eine schwerwiegende Gefahr für Leib, Leben oder Gesundheit einer Person entstanden ist, ist die Täterin bzw. der Täter
  mit einer Geldstrafe bis zu 25 000 Euro zu bestrafen.“
* **§ 55 Abs 2 PThG 2024:** „Wer eine in den §§ 6 und 7 umschriebene Tätigkeit ausübt, ohne hierzu nach diesem Bundesgesetz oder
  nach anderen gesetzlichen Vorschriften berechtigt zu sein, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu
  10 000 Euro zu bestrafen.“ Satz 2: „bis zu 20 000 Euro“ bei schwerwiegender Gefahr.
* **§ 55 Abs 4 PThG 2024:** „Wer den 1. in § 8 enthaltenen Bestimmungen des Bezeichnungsrechts, 2. der in § 17 Abs. 5
  enthaltenen Meldepflicht, 3. in den §§ 40 bis 50 enthaltenen Anordnungen oder Verboten oder 4. in den auf Grund dieses
  Bundesgesetzes erlassenen Verordnungen enthaltenen Anordnungen oder Verboten zuwiderhandelt, begeht eine
  Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 5 000 Euro zu bestrafen.“
* **§ 55 Abs 6 PThG 2024:** „Der Versuch ist strafbar.“
* **§ 49 Abs 1 PThG 2024:** „Berufsangehörige dürfen keine Vergütungen für die Zuweisung von Personen zur Ausübung der
  Psychotherapie an sie oder durch sie sich oder einer anderen Person versprechen, geben, nehmen oder zusichern lassen.
  Rechtsgeschäfte, die gegen dieses Verbot verstoßen, sind nichtig. Leistungen aus solchen Rechtsgeschäften können rückgefordert
  werden.“ Abs 2: „Die Vornahme der gemäß Abs. 1 verbotenen Tätigkeit ist auch sonstigen physischen und juristischen Personen
  untersagt.“
* **§ 48 Abs 1 PThG 2024:** „Berufsangehörige haben sich jeder unsachlichen und unwahren Information im Zusammenhang mit der
  Ausübung ihres Berufes zu enthalten.“ Abs 2: „Berufsangehörige dürfen weder veranlassen noch Beihilfe dazu leisten, dass
  verbotene Werbung für sie durch Dritte, insbesondere durch Medien, durchgeführt wird.“
* **§ 63 Abs 3 PThG 2024:** „Die Strafbestimmungen für Zuwiderhandlungen gegen Anordnungen oder Verbote gemäß § 55 sind nur auf
  Sachverhalte anzuwenden, die sich nach dem Inkrafttreten dieses Bundesgesetzes ereignen.“
* **§ 20 VStG:** „Überwiegen die Milderungsgründe die Erschwerungsgründe beträchtlich oder ist der Beschuldigte ein Jugendlicher,
  so kann die Mindeststrafe bis zur Hälfte unterschritten werden.“
* **§ 22 Abs 1 VStG:** „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur
  dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Zeitlicher Geltungsbereich

§ 55 gilt seit 1. Jänner 2025 (§ 67 Abs 1) und nach § 63 Abs 3 nur für Sachverhalte danach; die Meldepflicht des § 17 gilt erst
seit 1. Oktober 2026 (§ 67 Abs 2). Für frühere Tage geben die Funktionen `none` (dort gilt das Psychotherapiegesetz BGBl. Nr. 361/1990,
nicht modelliert).

## Lesarten

* **Zweimal bestraft (§ 55 Abs 3):** Je zwei Vorstrafen wegen Ausübung, wegen Heranziehung oder wegen Tätigkeiten der §§ 6 und 7
  genügen. Ob je eine wegen Ausübung und wegen Heranziehung zusammenzählen, lässt der Wortlaut offen (`offen`). Die Erhöhung
  gilt nach dem Wortlaut für jede Tat nach Abs 1 oder 2, auch wenn die Vorstrafen aus der anderen Gruppe stammen. Ob sie auch
  eine Tat nach Abs 4 erfasst, ist `offen`. Gezählt werden nur nicht getilgte Strafen (§ 55 VStG, `VStG.TilgungAnsprueche55`);
  Ob Strafen nach dem Gesetz von 1990 zählen, ist `offen` (Eingabe `altstrafen`).
* **Mindeststrafe (§ 55 Abs 5):** 250 Euro „abweichend von §§ 10 und 13“ VStG. Dass § 20 VStG (Unterschreitung bis zur Hälfte)
  daneben gilt, folgt daraus, dass Abs 5 ihn nicht nennt: Ein Betrag von 125 bis unter 250 Euro ist `offen` (§ 20 ist eine
  Ermessensentscheidung), darunter `nein`. `PsychThG.Berechtigung.imStrafrahmenPThG` rechnet für die Titelstrafe nur den
  Regelrahmen (unter 250 Euro `nein`).
* **Meldepflicht (§ 55 Abs 4 Z 2):** Die Strafbestimmung verweist auf § 17 Abs 5, die Meldepflicht steht in § 17 Abs 4 (Seite
  „Fehler“). Ob die unterlassene Meldung bestraft werden kann, ist `offen`.
* **Unsachlich „und“ unwahr (§ 48 Abs 1):** Ob eine nur unsachliche oder nur unwahre Information erfasst ist, lässt der Wortlaut
  offen (`offen`).

## Rechtsprechung

Abgefragt am 28. Dezember 2026 beim OGH und beim VwGH mit den Normbezeichnungen ‚PThG 2024 §49‘ und ‚§55‘ sowie ‚PsychotherapieG
§23‘ (VwGH): keine Treffer.

## Befunde

* **Gefahr hebt den Rahmen (`gefahr_hebt_abs1`, `gefahr_hebt_abs2`):** Bei schwerwiegender Gefahr 25 000 statt 15 000 Euro (Abs 1)
  und 20 000 statt 10 000 Euro (Abs 2). Bei Verstößen gegen Berufspflichten (Abs 4) ändert die Gefahr nichts
  (`gefahr_unerheblich_abs4`).
* **Keine Strafdrohung in § 55 für §§ 37 bis 39 und 52:** § 55 nennt die Regeln über Berufssitz und Online-Psychotherapie
  (§§ 37 bis 39) und die Meldung der Beendigung (§ 52) nicht. Ob eine Verordnung nach Abs 4 Z 4 sie erfasst, ist nicht geprüft.

## Nicht modelliert

* Verschulden und Rechtfertigung (§§ 5, 6 VStG), die Bemessung (§ 19 VStG), die Verjährung (§ 31 VStG, `VStG.Verjaehrung`), die Ersatzfreiheitsstrafe und die Haftung juristischer
  Personen (§ 9 VStG).
* Welche Tätigkeiten §§ 6 und 7 umschreiben und wann eine Ausübung berufsmäßig ist: Eingaben.
* § 55 Abs 4 Z 1 (Bezeichnungsrecht) im Einzelnen: `PsychThG.Berechtigung`. Der Inhalt der Verordnungen (Z 4).
* @nicht-modelliert 20012578/p55/abs7: örtliche Zuständigkeit der Bezirksverwaltungsbehörde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48, 49, 55 PThG 2024 | `gefahr_hebt_abs1`, `gefahr_hebt_abs2`, `gefahr_unerheblich_abs4`, `provision_nichtig_gdw`, `vor_2025_keine_antwort`

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

namespace AustrianLawLean.PsychThG.Strafen

/-- Inkrafttreten (§ 67 Abs 1); § 63 Abs 3. -/
def inkraft : Datum := ⟨2025, 1, 1⟩

/-- Inkrafttreten des § 17 (§ 67 Abs 2). -/
def inkraft17 : Datum := ⟨2026, 10, 1⟩

/-- Die Taten des § 55 Abs 1, 2 und 4. -/
inductive Tat where
  /-- Abs 1 Z 1. -/
  | unbefugteAusuebung
  /-- Abs 1 Z 2. -/
  | unbefugteHeranziehung
  /-- Abs 2: Tätigkeit der §§ 6 und 7. -/
  | unbefugteTaetigkeit
  /-- Abs 4 Z 1. -/
  | bezeichnungsrecht
  /-- Abs 4 Z 2: Ausscheiden aus der Fachausbildung nicht gemeldet. -/
  | meldungAusscheiden
  /-- Abs 4 Z 3: §§ 40 bis 50. -/
  | berufspflicht
  /-- Abs 4 Z 4: Verordnung. -/
  | verordnung
  deriving DecidableEq

/-- Nicht getilgte Vorstrafen (§ 55 Abs 3). -/
structure Vorstrafen where
  /-- wegen unbefugter berufsmäßiger Ausübung der Psychotherapie. -/
  ausuebung : Nat
  /-- wegen unbefugter Heranziehung. -/
  heranziehung : Nat
  /-- wegen unbefugter Ausübung einer Tätigkeit der §§ 6 und 7. -/
  taetigkeit : Nat
  /-- Zahl der nicht getilgten Strafen nach dem Psychotherapiegesetz BGBl. Nr. 361/1990. -/
  altstrafen : Nat

/-- § 55 Abs 3: „bereits zweimal“. Zählen Ausübung und Heranziehung nur zusammen auf zwei, ist es `offen`, ebenso wenn erst
    Strafen nach altem Recht die Zwei erreichen.
    @key 20012578/p55/abs3 -/
def wiederholt (v : Vorstrafen) : Wertung :=
  if 2 ≤ v.ausuebung || 2 ≤ v.heranziehung || 2 ≤ v.taetigkeit then .ja
  else if 2 ≤ v.ausuebung + v.heranziehung + v.altstrafen || 2 ≤ v.taetigkeit + v.altstrafen then .offen
  else .nein

/-- Die Obergrenze, wenn feststeht, ob Gefahr entstanden ist und ob Abs 3 greift. -/
def grenze (t : Tat) (gefahr wdh : Bool) : Nat :=
  match t with
  | .unbefugteAusuebung | .unbefugteHeranziehung => if gefahr || wdh then 25000 else 15000
  | .unbefugteTaetigkeit => if wdh then 25000 else if gefahr then 20000 else 10000
  | _ => 5000

/-- Das Höchstmaß: eine Zahl oder, solange eine Wertung offen ist, ein Bereich. -/
inductive Hoechstmass where
  | bis (euro : Nat)
  | offenZwischen (mindestens hoechstens : Nat)
  deriving DecidableEq

/-- § 55 Abs 1 bis 4: das Höchstmaß in Euro. Bei einer Tat nach Abs 4 ist offen, ob Abs 3 sie erfasst (Lesart im Kopf).
    @key 20012578/p55/abs1
    @key 20012578/p55/abs2
    @key 20012578/p55/abs4 -/
def hoechstmass (t : Tat) (gefahr : Wertung) (v : Vorstrafen) : Hoechstmass :=
  match t with
  | .unbefugteAusuebung | .unbefugteHeranziehung | .unbefugteTaetigkeit =>
    let lo := grenze t (gefahr == .ja) (wiederholt v == .ja)
    let hi := grenze t (gefahr != .nein) (wiederholt v != .nein)
    if lo == hi then .bis lo else .offenZwischen lo hi
  | _ => if wiederholt v == .nein then .bis 5000 else .offenZwischen 5000 25000

/-- § 55 Abs 5 mit § 20 VStG: Kommt ein Betrag in Euro als Geldstrafe in Betracht, gemessen an Mindest- und Höchstmaß?
    `ja` nur im Rahmen von 250 Euro bis zum sicheren Höchstmaß; `offen` zwischen den beiden Höchstmaßen und zwischen 125 und
    250 Euro.
    @key 20012578/p55/abs5
    @key 10005770/p20 -/
def betragImRahmen (h : Hoechstmass) (euro : Nat) : Wertung :=
  let oben : Wertung := match h with
    | .bis m => Wertung.ofBool (decide (euro ≤ m))
    | .offenZwischen a b => if euro ≤ a then .ja else if b < euro then .nein else .offen
  Wertung.und oben (if 250 ≤ euro then .ja else if 125 ≤ euro then .offen else .nein)

/-- Die Umstände der Tat. -/
structure Umstaende where
  /-- Bei Abs 1 und 2: Die Person war zu dieser Ausübung berechtigt (bei Abs 1 nach dem PThG 2024, etwa auch nach § 17 Abs 3 oder
      § 34; bei Abs 2 auch nach anderen Gesetzen); bei Heranziehung: die herangezogene Person war berechtigt. -/
  berechtigt : Wertung := .offen
  /-- Abs 1: „berufsmäßig“. -/
  berufsmaessig : Wertung := .offen
  /-- § 22 Abs 1 VStG: Die Tat bildet auch den Tatbestand einer gerichtlich strafbaren Handlung. -/
  gerichtlichStrafbar : Wertung := .offen

/-- Ist eine Tat als Verwaltungsübertretung strafbar? Die Zuwiderhandlung selbst (bei Abs 4) ist vorausgesetzt; Verschulden,
    Rechtfertigung (§§ 5, 6 VStG) und Verjährung sind als gegeben bzw. nicht eingetreten angenommen. Der Versuch ist ebenso
    strafbar (Abs 6, `versuch_ebenso`). `none` für frühere Tage (bei der Meldepflicht für Tage, die älter als der 1. Oktober 2026 sind).
    @key 20012578/p55/abs6
    @key 20012578/p63/abs3 -/
def strafbar (t : Tat) (u : Umstaende) (tag : Datum) (_versuch : Bool) : Option Wertung :=
  if Datum.lt tag (if t = .meldungAusscheiden then inkraft17 else inkraft) then none
  else
    let tb : Wertung := match t with
      | .unbefugteAusuebung => Wertung.und (Wertung.nicht u.berechtigt) u.berufsmaessig
      | .unbefugteHeranziehung => Wertung.und (Wertung.nicht u.berechtigt) u.berufsmaessig
      | .unbefugteTaetigkeit => Wertung.nicht u.berechtigt
      | .meldungAusscheiden => .offen
      | _ => .ja
    some (Wertung.und tb (Wertung.nicht u.gerichtlichStrafbar))

/-! ## Meldung des Ausscheidens (§ 17 Abs 4, 5) -/

/-- § 17 Abs 4: Fachgesellschaft und Person in Fachausbildung haben das Ausscheiden „nachweislich unverzüglich zu melden“.
    Die Pflicht ist von der Strafbarkeit zu trennen (§ 55 Abs 4 Z 2, Lesart im Kopf).
    @key 20012578/p17/abs4 -/
def ausscheidenGemeldet (nachweislich : Bool) (unverzueglich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool nachweislich) unverzueglich

/-- § 17 Abs 5: Bei Ausscheiden ist die Person aus der Berufsliste zu streichen, auch ohne Meldung.
    @key 20012578/p17/abs5 -/
def zuStreichen (ausgeschieden _gemeldet : Bool) : Bool := ausgeschieden

/-! ## Provisionsverbot (§ 49) und Information (§ 48) -/

/-- Eine Vereinbarung über eine Vergütung. -/
structure Verguetung where
  /-- „für die Zuweisung von Personen zur Ausübung der Psychotherapie“ (an eine Berufsangehörige oder durch sie). -/
  fuerZuweisung : Bool
  /-- Eine berufsangehörige Person ist beteiligt, die verspricht, gibt, nimmt oder sich zusichern lässt. -/
  berufsangehoerige : Bool
  /-- Eine andere natürliche oder juristische Person nimmt eine solche Handlung vor (Abs 2). -/
  sonstigePerson : Bool

/-- § 49 Abs 1, 2: Die Vereinbarung ist verboten und damit nichtig. Vergütungen für anderes als die Zuweisung (etwa Miete oder
    Supervision) erfasst § 49 nicht; ob sie eine verdeckte Zuweisungsvergütung sind, ist in `fuerZuweisung` zu beurteilen.
    @key 20012578/p49/abs1
    @key 20012578/p49/abs2 -/
def nichtig (v : Verguetung) : Bool := v.fuerZuweisung && (v.berufsangehoerige || v.sonstigePerson)

/-- § 49 Abs 1 Satz 3: Leistungen aus einem nichtigen Geschäft können zurückgefordert werden.
    @key 20012578/p49/abs1/satz3 -/
def rueckforderbar (v : Verguetung) (geleistet : Bool) : Bool := nichtig v && geleistet

/-- § 48 Abs 1: Widerspricht eine Information im Zusammenhang mit der Berufsausübung der Enthaltungspflicht? Nur „unsachlich und
    unwahr“ ist sicher erfasst.
    @key 20012578/p48/abs1 -/
def informationVerboten (unsachlich unwahr : Bool) : Wertung :=
  if unsachlich && unwahr then .ja else if unsachlich || unwahr then .offen else .nein

/-- § 48 Abs 2: verbotene Werbung durch Dritte veranlasst oder dazu Beihilfe geleistet. Was „verbotene Werbung“ ist, ist Wertung.
    @key 20012578/p48/abs2 -/
def werbungDurchDritteVerboten (veranlasstOderBeihilfe : Bool) (werbungVerboten : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool veranlasstOderBeihilfe) werbungVerboten

/-! ## Sätze -/

/-- Muster: keine Vorstrafen. -/
def ohneVorstrafen : Vorstrafen := { ausuebung := 0, heranziehung := 0, taetigkeit := 0, altstrafen := 0 }

/-- § 55 Abs 1 Satz 2: Die Gefahr hebt von 15 000 auf 25 000 Euro. -/
theorem gefahr_hebt_abs1 :
    hoechstmass .unbefugteAusuebung .nein ohneVorstrafen = .bis 15000 ∧
    hoechstmass .unbefugteAusuebung .ja ohneVorstrafen = .bis 25000 ∧
    hoechstmass .unbefugteHeranziehung .offen ohneVorstrafen = .offenZwischen 15000 25000 := by
  decide

/-- § 55 Abs 2 Satz 2 und Abs 3 Z 2. -/
theorem gefahr_hebt_abs2 :
    hoechstmass .unbefugteTaetigkeit .nein ohneVorstrafen = .bis 10000 ∧
    hoechstmass .unbefugteTaetigkeit .ja ohneVorstrafen = .bis 20000 ∧
    hoechstmass .unbefugteTaetigkeit .nein { ohneVorstrafen with taetigkeit := 2 } = .bis 25000 ∧
    hoechstmass .unbefugteTaetigkeit .nein { ohneVorstrafen with taetigkeit := 1 } = .bis 10000 := by
  decide

/-- § 55 Abs 3 Z 1: zweimal dieselbe Art hebt, je einmal Ausübung und Heranziehung ist offen. -/
theorem wiederholung_abs1 :
    hoechstmass .unbefugteAusuebung .nein { ohneVorstrafen with ausuebung := 2 } = .bis 25000 ∧
    hoechstmass .unbefugteAusuebung .nein { ohneVorstrafen with heranziehung := 2 } = .bis 25000 ∧
    hoechstmass .unbefugteAusuebung .nein { ohneVorstrafen with ausuebung := 1, heranziehung := 1 } = .offenZwischen 15000 25000 ∧
    hoechstmass .unbefugteAusuebung .nein { ohneVorstrafen with altstrafen := 2 } = .offenZwischen 15000 25000 ∧
    hoechstmass .unbefugteAusuebung .nein { ohneVorstrafen with altstrafen := 1 } = .bis 15000 := by
  decide

/-- Bei Berufspflichten und Bezeichnung spielt die Gefahr keine Rolle (§ 55 Abs 4; entfaltet nur die Definition). -/
theorem gefahr_unerheblich_abs4 (g g' : Wertung) (v : Vorstrafen) :
    hoechstmass .berufspflicht g v = hoechstmass .berufspflicht g' v ∧
    hoechstmass .bezeichnungsrecht g v = hoechstmass .bezeichnungsrecht g' v := by
  exact ⟨rfl, rfl⟩

/-- § 55 Abs 5 an beiden Grenzen. -/
theorem mindeststrafe_grenzen :
    betragImRahmen (.bis 5000) 250 = .ja ∧ betragImRahmen (.bis 5000) 249 = .offen ∧
    betragImRahmen (.bis 5000) 125 = .offen ∧ betragImRahmen (.bis 5000) 124 = .nein ∧
    betragImRahmen (.bis 5000) 5000 = .ja ∧ betragImRahmen (.bis 5000) 5001 = .nein ∧
    betragImRahmen (.offenZwischen 15000 25000) 15001 = .offen ∧
    betragImRahmen (.offenZwischen 15000 25000) 25001 = .nein := by
  decide

/-- § 63 Abs 3: Bis zum Inkrafttreten gibt es keine Antwort. -/
theorem vor_2025_keine_antwort (t : Tat) (u : Umstaende) (tag : Datum) (v : Bool)
    (h : Datum.lt tag (if t = .meldungAusscheiden then inkraft17 else inkraft) = true) : strafbar t u tag v = none := by
  simp [strafbar, h]

example : strafbar .berufspflicht {} ⟨2024, 12, 31⟩ false = none :=
  vor_2025_keine_antwort _ _ _ _ (by decide)

/-- Abs 6: Der Versuch ist ebenso strafbar wie die vollendete Tat. -/
theorem versuch_ebenso (t : Tat) (u : Umstaende) (tag : Datum) : strafbar t u tag true = strafbar t u tag false := rfl

example : strafbar .berufspflicht { gerichtlichStrafbar := .nein } ⟨2027, 1, 1⟩ true = some .ja := by decide

/-- Wer berechtigt war, ist nach Abs 1 und 2 an keinem Tag sicher oder offen strafbar. -/
theorem berechtigt_nicht_strafbar (b g : Wertung) (t : Tat) (tag : Datum) (v : Bool)
    (ht : t = .unbefugteAusuebung ∨ t = .unbefugteHeranziehung ∨ t = .unbefugteTaetigkeit) :
    strafbar t ⟨.ja, b, g⟩ tag v = none ∨ strafbar t ⟨.ja, b, g⟩ tag v = some .nein := by
  rcases ht with h | h | h <;> subst h <;> by_cases hd : Datum.lt tag inkraft = true <;> cases b <;> cases g <;>
    simp [strafbar, hd, Wertung.und, Wertung.nicht]

example : strafbar .unbefugteAusuebung ⟨.ja, .ja, .nein⟩ ⟨2027, 3, 1⟩ false = some .nein := by decide

/-- Gerichtliche Strafbarkeit verdrängt die Verwaltungsstrafe (§ 22 Abs 1 VStG). -/
theorem gericht_verdraengt_psychth :
    strafbar .berufspflicht { gerichtlichStrafbar := .ja } ⟨2027, 3, 1⟩ false = some .nein ∧
    strafbar .berufspflicht { gerichtlichStrafbar := .nein } ⟨2027, 3, 1⟩ false = some .ja ∧
    strafbar .berufspflicht { gerichtlichStrafbar := .offen } ⟨2027, 3, 1⟩ false = some .offen := by
  decide

/-- Die unterlassene Meldung ist wegen des Verweises auf Abs 5 nie sicher strafbar. -/
theorem meldung_nie_sicher (u : Umstaende) (tag : Datum) (v : Bool) : strafbar .meldungAusscheiden u tag v ≠ some .ja := by
  obtain ⟨b, m, g⟩ := u
  by_cases hd : Datum.lt tag inkraft17 = true <;> cases g <;> simp [strafbar, hd, Wertung.und, Wertung.nicht]

/-- Am 1. Oktober 2026 ist die unterlassene Meldung offen, am Tag davor gibt es keine Antwort. -/
theorem meldung_strafbarkeit_offen :
    strafbar .meldungAusscheiden { gerichtlichStrafbar := .nein } ⟨2026, 10, 1⟩ false = some .offen ∧
    strafbar .meldungAusscheiden { gerichtlichStrafbar := .nein } ⟨2026, 9, 30⟩ false = none ∧
    ausscheidenGemeldet false .ja = .nein ∧ ausscheidenGemeldet true .offen = .offen ∧
    zuStreichen true false = true := by
  decide

/-- Bei Ausscheiden ist zu streichen, ob gemeldet wurde oder nicht. -/
theorem streichung_ohne_meldung (a g : Bool) : zuStreichen a g = zuStreichen a true := rfl

example : zuStreichen true false = true := by decide

/-- § 49 (entfaltet nur die Definition): Nichtig genau bei einer Vergütung für die Zuweisung, an der eine der beiden Personengruppen handelt. -/
theorem provision_nichtig_gdw (v : Verguetung) :
    nichtig v = true ↔ v.fuerZuweisung = true ∧ (v.berufsangehoerige = true ∨ v.sonstigePerson = true) := by
  simp [nichtig]

example : nichtig ⟨true, false, true⟩ = true ∧ rueckforderbar ⟨true, true, false⟩ true = true ∧
    nichtig ⟨false, true, true⟩ = false ∧ rueckforderbar ⟨true, true, false⟩ false = false := by decide

example : informationVerboten true true = .ja ∧ informationVerboten true false = .offen ∧
    informationVerboten false true = .offen ∧ informationVerboten false false = .nein := by decide

example : werbungDurchDritteVerboten true .ja = .ja ∧ werbungDurchDritteVerboten false .ja = .nein := by decide

end AustrianLawLean.PsychThG.Strafen
