import AustrianLawLean.EheG.Geltung
import AustrianLawLean.EPG.Begruendung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Eheverbote: Verwandtschaft, Doppelbindung, Adoption (§§ 6, 8, 9, 10 EheG, mit §§ 24, 25)

Wen darf man nicht heiraten, und was geschieht, wenn es doch geschieht? Die Folge (Nichtigkeit) steht nicht bei den Verboten:
§ 20 lässt Nichtigkeit nur in den Fällen der §§ 21 bis 25 zu.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 6 (`NOR40270602`),
§ 8 (`NOR12024709`), § 9 (`NOR40112796`), § 10 (`NOR40270603`), § 20 (`NOR12024733`), § 24 (`NOR40112790`), § 25 (`NOR12024743`);
frühere Fassung bis 31. Juli 2025: § 6 (`NOR12024705`), § 10 (`NOR12024713`). ABGB § 41 (`NOR12017731`).

Zitate:
* **§ 6 EheG** (`NOR40270602`): „Eine Ehe darf nicht geschlossen werden zwischen Verwandten gerader Linie und zwischen Verwandten
  bis einschließlich zum vierten Grad der Seitenlinie.“
* **§ 6 EheG in der Fassung bis 31. Juli 2025** (`NOR12024705`): „Eine Ehe darf nicht geschlossen werden zwischen Blutsverwandten
  gerader Linie und zwischen voll- oder halbbürtigen Geschwistern, gleichgültig ob die Blutsverwandtschaft auf ehelicher oder
  unehelicher Geburt beruht.“
* **§ 8 EheG:** „Niemand darf eine Ehe eingehen, bevor seine frühere Ehe für nichtig erklärt oder aufgelöst worden ist.“
* **§ 9 EheG:** „Eine Person darf keine Ehe eingehen, bevor ihre eingetragene Partnerschaft für nichtig erklärt oder aufgelöst
  worden ist.“
* **§ 10 EheG** (`NOR40270603`): „Eine Ehe soll nicht geschlossen werden zwischen einem Adoptivkind und seinen Nachkommen sowie
  seinen Verwandten bis einschließlich zum vierten Grad der Seitenlinie einerseits und dem Adoptivelternteil andererseits,
  solange das durch die Adoption begründete Rechtsverhältnis besteht.“
* **§ 20 EheG:** „Eine Ehe ist nur in den Fällen nichtig, in denen dies in den §§ 21 bis 25 dieses Gesetzes bestimmt ist.“
* **§ 24 EheG:** „Eine Ehe ist nichtig, wenn ein Teil zur Zeit ihrer Schließung mit einer dritten Person in gültiger Ehe oder
  eingetragener Partnerschaft lebte.“
* **§ 25 EheG:** „Eine Ehe ist nichtig, wenn sie dem Verbot des § 6 zuwider zwischen Blutsverwandten geschlossen ist.“
* **§ 41 ABGB** (`NOR12017731`): „Die Grade der Verwandtschaft zwischen zwey Personen sind nach der Zahl der Zeugungen, mittelst
  welcher in der geraden Linie eine derselben von der andern, und in der Seitenlinie beyde von ihrem nächsten gemeinschaftlichen
  Stamme abhängen, zu bestimmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz, je Paragraph; VfGH zu §§ 6 bis 10):
* §§ 6 und 10: unter „EheG §6“ und „EheG §10“ 0 Rechtssätze. VfGH: eine Entscheidung nennt § 6 unter den Normen (G81/2026, 7. Oktober
  2026), ihr Leitsatz betrifft aber nur § 1. Das heißt nicht, dass kein Höchstgericht darüber entschieden hat.
* § 8, OGH **RS0107647** (`ECLI:AT:OGH0002:1997:RS0107647`, 6Ob2275/96v; 1997-04-10): »Die Wiederholung einer Eheschließung mit dem
  selben Ehepartner ist keine Doppelehe im Sinne des § 24 EheG, sie bedeute nur eine doppelte Eheschließung. Eine solche ist nach § 13
  1.DVEheG zulässig, wenn die Ehegatten Zweifel an der Gültigkeit oder an dem Fortbestand ihrer Ehe hegen. Nach dem Wortlaut dieser
  Bestimmung genügen Zweifel an der Gültigkeit allein oder Zweifel am Fortbestand der Ehe allein. Solche Zweifel können bestehen,
  wenn die Ehe mit Nichtigkeit bedroht ist, aber auch, wenn kein ordnungsgemäßer Heiratseintrag besteht oder ein solcher zwar besteht,
  es aber den Ehegatten so gut wie unmöglich ist, sich einen Auszug oder eine Abschrift davon zu beschaffen.« Einordnung: in
  `eheMitSelberPerson`; § 13 1. DVEheG ist hier nur aus dem Rechtssatz übernommen.
* § 8, OGH **RS0056385** (`ECLI:AT:OGH0002:1949:RS0056385`, 1Ob324/49): Der Standesbeamte darf eine Ehe nicht mit der Begründung
  ablehnen, das frühere Scheidungsurteil hätte nicht erfließen dürfen. Einordnung: zur Prüfungsbefugnis, nicht modelliert.
* § 9, OGH **RS0056395** (`ECLI:AT:OGH0002:1950:RS0056395`), **RS0056403** (`ECLI:AT:OGH0002:1950:RS0056403`), **RS0056389**
  (`ECLI:AT:OGH0002:1966:RS0056389`), **RS0104665** (`ECLI:AT:AUSL000:1965:RS0104665`), **RS0056400** (`ECLI:AT:OGH0002:1957:RS0056400`),
  **RS0056391** (`ECLI:AT:OGH0002:1955:RS0056391`), **RS0056394** (`ECLI:AT:OGH0002:1954:RS0056394`), **RS0056413**
  (`ECLI:AT:OGH0002:1950:RS0056413`): sie betreffen das frühere Eheverbot wegen Ehebruchs (heute hat § 9 einen anderen Inhalt):
  nicht einschlägig.

## Spannungen

### § 25 EheG nennt nur Blutsverwandte, § 6 seit 2025 Verwandte

**Art:** Ergänzung
**Wortlaut:** § 6 (seit 2025): „zwischen Verwandten“; § 25: „zwischen Blutsverwandten“.
**Rechtsprechung:** Unter „EheG §25“ wurde nichts abgefragt; zu § 6 ist nichts verzeichnet.

**Materialien:** ErläutRV 97 BlgNR XXVIII. GP, zu § 6 EheG (Volltext gelesen): Die ‚Blutsverwandtschaft‘ soll nicht mehr genannt werden, weil es ‚sowohl auf die genetische Verwandtschaft als auch auf die rechtliche Verwandtschaft ankommt‘; ‚Es ist somit von den Vermutungen rechtsrelevanter Blutsverwandtschaft auszugehen, solange sie nicht widerlegt sind oder eine genetisch abweichende Abstammung evident feststeht‘. § 25 wurde nicht geändert, die Materialien sagen zu ihm nichts; offen ist damit auch, was dort ‚blutsverwandt‘ heißt.

**Modell:** Sind zwei Personen verwandt, aber nicht blutsverwandt, und ist die Ehe nach § 6 verboten, ist die Nichtigkeit `offen`.

### Partnerschaft mit derselben Person

**Art:** Einschränkung
**Wortlaut:** § 9 verbietet die Ehe, solange „ihre eingetragene Partnerschaft“ besteht; § 24 macht nur die Ehe mit „einer dritten
Person“ nichtig.
**Rechtsprechung:** In den Entscheidungstexten von VfGH und VwGH wurde zu Partnern, die einander heiraten, nichts gefunden
(gesucht am 23. Dezember 2026); das Gesetz regelt die Umwandlung nicht.
**Modell:** `ehegPartnerschaftSelbePersonNichtNichtig`: verboten, aber nicht nichtig.

## Annahmen

* Die Verwandtschaft (Linie und Grad nach § 41 ABGB) und ob sie auf Blut beruht, sind Eingaben. Ein nicht rechtlich zugeordneter
  biologischer Elternteil ist im Modell nicht gesondert geführt.
* Vor 2025 war nur die Blutsverwandtschaft erfasst („Blutsverwandten“, „Geschwistern“).

## Nicht modelliert

* § 10 verlangt „solange das durch die Adoption begründete Rechtsverhältnis besteht“: Die Eingabe `Adoption` beschreibt ein bestehendes
  Verhältnis, das Ende rechnet ABGB.
* Das Verfahren des Standesamts bei Eheverboten (PStG), siehe `PStG`.
* Verschwägerung: kein Eheverbot im heutigen EheG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 8, 9, 10, 24, 25 EheG (Verwandtschaft nach § 41 ABGB, Doppelbindung, Adoption, Nichtigkeit) | `ehegCousinsNachStichtag`, `ehegVerwandtschaftWieEPG`, `ehegAdoptionNieNichtig`, `ehegPartnerschaftSelbePersonNichtNichtig`, `ehegNichtBlutsverwandtOffen`, `ehegVorbindungen`

namespace AustrianLawLean.EheG.Eheverbote

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EPG.Begruendung (Verwandtschaft Adoption Hindernis hindernis)
open AustrianLawLean.EheG.Geltung (Ehefassung ehefassung)

/-! ## Grad der Verwandtschaft -/

/-- § 41 ABGB: Verwandtschaft aus der Zahl der Zeugungen `a` und `b`, die jede der beiden Personen von ihrem nächsten
    gemeinschaftlichen Stamm trennt. Ist eine der beiden selbst der Stamm, ist es gerade Linie, sonst Seitenlinie im Grad
    `a + b`. `none`: kein gemeinschaftlicher Stamm.
    * @key 10001622/p41/t1/satz1
    * @nicht-modelliert 10001622/p41/t1/satz2: Grad der Schwägerschaft; im EheG ohne Bedeutung. -/
def verwandtschaftNachZeugungen : Option (Nat × Nat) → Verwandtschaft
  | none => .keine
  | some (a, b) => if a == 0 || b == 0 then .geradeLinie else .seitenlinie (a + b)

/-! ## Verwandtschaft (§ 6) und Nichtigkeit (§ 25) -/

/-- § 6: Darf die Ehe wegen der Verwandtschaft nicht geschlossen werden? `blut`: die Verwandtschaft beruht auf Abstammung.
    Vor 2025 nur Blutsverwandte in gerader Linie und voll- oder halbbürtige Geschwister; seither alle Verwandten gerader
    Linie und bis zum vierten Grad der Seitenlinie.
    * @key 10001871/p6/t1 -/
def verbotVerwandtschaft (f : Ehefassung) (v : Verwandtschaft) (blut : Bool) : Bool :=
  match f, v with
  | _, .keine => false
  | .vor2025, .geradeLinie => blut
  | .vor2025, .seitenlinie g => blut && g == 2
  | .ab2025, .geradeLinie => true
  | .ab2025, .seitenlinie g => decide (g ≤ 4)

/-- § 25: Ist die verbotswidrig geschlossene Ehe nichtig? Der Wortlaut nennt nur Blutsverwandte; bei einer nicht auf Blut
    beruhenden Verwandtschaft ist das hier `offen`.
    * @key 10001871/p25/t1 -/
def nichtigVerwandtschaft (f : Ehefassung) (v : Verwandtschaft) (blut : Bool) : Wertung :=
  if verbotVerwandtschaft f v blut then (if blut then .ja else .offen) else .nein

/-! ## Adoption (§ 10) -/

/-- § 10: Soll die Ehe wegen der Adoption unterbleiben? Vor 2025 nur Adoptivkind samt Nachkommen und Annehmende, seither auch
    die Verwandten des Kindes bis zum vierten Grad der Seitenlinie.
    * @key 10001871/p10/t1 -/
def verbotAdoption (f : Ehefassung) : Adoption → Bool
  | .keine => false
  | .kindOderNachkomme => true
  | .seitenverwandterBis4 => f == .ab2025

/-- §§ 10 und 20: Ein Verstoß gegen das Adoptionsverbot macht die Ehe nicht nichtig (§ 20: nur die Fälle der §§ 21 bis 25).
    * @key 10001871/p20/t1 -/
def nichtigAdoption : Wertung := .nein

/-! ## Frühere Ehe und Partnerschaft (§§ 8, 9, 24) -/

/-- Welche Bindung einer der beiden zur Zeit der Eheschließung hat. -/
inductive Vorbindung where
  /-- Keine aufrechte Ehe und keine aufrechte eingetragene Partnerschaft. -/
  | keine
  /-- Aufrechte Ehe mit einer dritten Person. -/
  | eheMitDritter
  /-- Aufrechte eingetragene Partnerschaft mit einer dritten Person. -/
  | partnerschaftMitDritter
  /-- Die Ehe mit derselben Person wird wiederholt; `zweifel`: an Gültigkeit oder Fortbestand der früheren Ehe. -/
  | eheMitSelberPerson (zweifel : Bool)
  /-- Aufrechte eingetragene Partnerschaft mit derselben Person. -/
  | partnerschaftMitSelberPerson
  deriving DecidableEq, Repr

/-- §§ 8, 9: Darf die Ehe nicht eingegangen werden? Die Wiederholung mit derselben Person ist bei Zweifeln zulässig
    (RS0107647, § 13 1. DVEheG).
    * @key 10001871/p8/t1
    * @key 10001871/p9/t1 -/
def verbotVorbindung : Vorbindung → Bool
  | .keine => false
  | .eheMitDritter => true
  | .partnerschaftMitDritter => true
  | .eheMitSelberPerson zweifel => !zweifel
  | .partnerschaftMitSelberPerson => true

/-- § 24: Nichtig ist nur die Ehe, die trotz einer Bindung an eine dritte Person geschlossen wird. Die Sonderfälle der
    Todeserklärung (§ 43) und der ausländischen Entscheidung (§ 45) stehen in `Wiederverheiratung` und `Nichtigkeitsklage`.
    * @key 10001871/p24/t1 -/
def nichtigVorbindung : Vorbindung → Bool
  | .eheMitDritter => true
  | .partnerschaftMitDritter => true
  | _ => false

/-! ## Sätze -/

/-- Cousins (je zwei Zeugungen vom gemeinsamen Stamm) sind im vierten Grad verwandt: Die Ehe war vor dem 1. August 2025 erlaubt,
    seither ist sie verboten und, wenn die Verwandtschaft auf Blut beruht, nichtig. Onkel und Nichte (1 und 2) ebenso;
    Kinder von Cousins (3 und 3, sechster Grad) dürfen heiraten. -/
theorem ehegCousinsNachStichtag :
    verbotVerwandtschaft .vor2025 (verwandtschaftNachZeugungen (some (2, 2))) true = false ∧
    verbotVerwandtschaft .ab2025 (verwandtschaftNachZeugungen (some (2, 2))) true = true ∧
    nichtigVerwandtschaft .ab2025 (verwandtschaftNachZeugungen (some (2, 2))) true = .ja ∧
    nichtigVerwandtschaft .vor2025 (verwandtschaftNachZeugungen (some (1, 2))) true = .nein ∧
    nichtigVerwandtschaft .ab2025 (verwandtschaftNachZeugungen (some (1, 2))) true = .ja ∧
    verbotVerwandtschaft .ab2025 (verwandtschaftNachZeugungen (some (3, 3))) true = false := by decide

/-- Vergleich mit § 5 EPG: Bei Blutsverwandtschaft verbietet § 6 EheG in jeder Fassung genau das, was § 5 EPG in der
    entsprechenden Fassung verbietet. -/
theorem ehegVerwandtschaftWieEPG (v : Verwandtschaft) :
    (verbotVerwandtschaft .ab2025 v true = true ↔ hindernis .seitAugust2025 false v .keine = .verwandtschaft) ∧
    (verbotVerwandtschaft .vor2025 v true = true ↔ hindernis .bisJuli2025 false v .keine = .verwandtschaft) := by
  cases v <;> simp [verbotVerwandtschaft, hindernis]

/-- Vergleich mit § 5 EPG für die Adoption: Beide verbieten dieselben Verhältnisse, je nach Fassung. -/
theorem ehegAdoptionWieEPG (a : Adoption) :
    (verbotAdoption .ab2025 a = true ↔ hindernis .seitAugust2025 false .keine a = .adoption) ∧
    (verbotAdoption .vor2025 a = true ↔ hindernis .bisJuli2025 false .keine a = .adoption) := by
  cases a <;> decide

/-- §§ 10, 20: Das Adoptionsverbot gilt, die Ehe wird dadurch aber nie nichtig. -/
theorem ehegAdoptionNieNichtig (f : Ehefassung) :
    verbotAdoption f .kindOderNachkomme = true ∧ nichtigAdoption = .nein := by
  cases f <;> decide

/-- §§ 9, 24: Wer mit dem eigenen eingetragenen Partner die Ehe schließt, verstößt gegen § 9, die Ehe ist aber nicht nach § 24
    nichtig. -/
theorem ehegPartnerschaftSelbePersonNichtNichtig :
    verbotVorbindung .partnerschaftMitSelberPerson = true ∧ nichtigVorbindung .partnerschaftMitSelberPerson = false ∧
    verbotVorbindung .partnerschaftMitDritter = true ∧ nichtigVorbindung .partnerschaftMitDritter = true := by decide

/-- § 24 verlangt eine dritte Person: Nichtig ist die Ehe nie ohne Verbot. -/
theorem ehegNichtigNurBeiVerbot (b : Vorbindung) (h : nichtigVorbindung b = true) : verbotVorbindung b = true := by
  cases b <;> simp_all [nichtigVorbindung, verbotVorbindung]

/-- § 41 ABGB: Geschwister sind im zweiten Grad der Seitenlinie verwandt; Elternteil und Kind in gerader Linie. -/
theorem ehegGradNachZeugungen :
    verwandtschaftNachZeugungen (some (1, 1)) = .seitenlinie 2 ∧ verwandtschaftNachZeugungen (some (0, 1)) = .geradeLinie ∧
    verwandtschaftNachZeugungen (some (1, 0)) = .geradeLinie ∧ verwandtschaftNachZeugungen none = .keine := by decide

/-- §§ 6, 25: Bei Verwandten, die nicht blutsverwandt sind, ist die verbotene Ehe nur dem Wortlaut nach nicht sicher nichtig. -/
theorem ehegNichtBlutsverwandtOffen :
    nichtigVerwandtschaft .ab2025 .geradeLinie false = .offen ∧ nichtigVerwandtschaft .vor2025 .geradeLinie false = .nein ∧
    nichtigVerwandtschaft .ab2025 .geradeLinie true = .ja := by decide

/-- §§ 8, 9, 24: Ohne Bindung besteht kein Verbot; die Wiederholung derselben Ehe ist nur bei Zweifeln erlaubt; nichtig macht
    nur die Bindung an eine dritte Person. -/
theorem ehegVorbindungen :
    verbotVorbindung .keine = false ∧ verbotVorbindung (.eheMitSelberPerson true) = false ∧
    verbotVorbindung (.eheMitSelberPerson false) = true ∧ verbotVorbindung .eheMitDritter = true ∧
    nichtigVorbindung .eheMitDritter = true ∧ nichtigVorbindung (.eheMitSelberPerson false) = false := by decide

end AustrianLawLean.EheG.Eheverbote
