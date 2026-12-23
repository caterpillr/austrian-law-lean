import AustrianLawLean.Grundlagen.Wertung

/-!
# Tod des Berechtigten und des Verpflichteten (§§ 77, 78 EheG)

Stirbt der Berechtigte, endet der Anspruch bis auf Rückstände und fällige Beträge. Stirbt der Verpflichtete, geht die Pflicht auf
die Erben über, die eine Herabsetzung verlangen können; der Beitrag bei gleichem Verschulden erlischt.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 77 (`NOR12024818`), § 78
(`NOR12024819`). In dieser Fassung seit 1. August 1938. Im RIS-Text von § 78 Abs 2 steht „Herabseztung“ (so zitiert, nicht an der
Kundmachung geprüft).

Zitate:
* **§ 77 EheG** (`NOR12024818`): „(1) Der Unterhaltsanspruch erlischt mit dem Tode des Berechtigten. Nur soweit er auf Erfüllung oder Schadenersatz wegen Nichterfüllung für die Vergangenheit gerichtet ist oder sich auf Beträge bezieht, die beim Tode des Berechtigten fällig sind, bleibt er auch nachher bestehen. (2) Der Verpflichtete hat die Bestattungskosten zu tragen, soweit dies der Billigkeit entspricht und die Kosten nicht von den Erben zu erlangen sind.“
* **§ 78 EheG** (`NOR12024819`): „(1) Mit dem Tode des Verpflichteten geht die Unterhaltspflicht auf die Erben als Nachlaßverbindlichkeit über. (2) Der Erbe haftet ohne die Beschränkungen des § 67. Der Berechtigte muß sich jedoch die Herabseztung der Rente auf einen Betrag gefallen lassen, der bei Berücksichtigung der Verhältnisse des Erben und der Ertragsfähigkeit des Nachlasses der Billigkeit entspricht. (3) Eine nach § 68 einem Ehegatten auferlegte Beitragspflicht erlischt mit dem Tode des Verpflichteten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 77: 0 Treffer, § 78: 16 Treffer.
* **OGH RS0123573** (`ECLI:AT:OGH0002:2008:RS0123573`, 8Ob38/08h): »Der Erbe schuldet auch dem geschiedenen Ehegatten des Verstorbenen nach § 78 EheG keineswegs mehr, als der Reinnachlass ausmacht, selbst bei Abgabe einer unbedingten Erbserklärung. Es würde nämlich eine der gesetzgeberischen Intention nicht entsprechende Besserstellung des geschiedenen Ehegatten gegenüber dem bei Tod des Unterhaltsverpflichteten in aufrechter Ehe lebenden Ehegatten (§ 796 Satz1 ABGB: ‚bis zum Wert der Verlassenschaft‘) darstellen, wollte man seinen nach § 78 EheG auf die Erben übergegangenen Unterhaltsanspruch nicht mit dem Wert des Reinnachlasses limitieren.«
* **OGH RS0012991** (`ECLI:AT:OGH0002:1982:RS0012991`, 1Ob592/82): »Die Anordnung, dass in den Unterhaltsanspruch des Ehegatten gegen den Erben alles einzurechnen ist, was der Ehegatte nach dem Erblasser durch öffentlich-rechtliche Leistung ( hier: Witwenpension nach einer sozialversicherungsrechtlichen Vorschrift ) erhält, ist auf den Unterhaltsansspruch des geschiedenen Ehegatten gegen die Erben des Unterhaltsverpflichteten ( § 78 Abs 1 EheG ) analog anzuwenden.«
* **OGH RS0057473** (`ECLI:AT:OGH0002:1965:RS0057473`, 3Ob60/65): »Eine analoge Anwendung des § 78 Abs 2 EheG kommt bei einem vertraglichen Unterhaltsanspruch, dem kein gesetzlicher zugrunde liegt, nicht in Betracht.«
* **OGH RS0057452** (`ECLI:AT:OGH0002:1967:RS0057452`, 6Ob198/67): »Der Umfang der Unterhaltspflicht des Verstorbenen bildet die Obergrenze dessen, was der Erbe schulden könnte und kann deshalb bei der Neufestsetzung nach § 78 EheG nicht außer Betracht bleiben. Durch § 78 EheG wird die Gesamtrechtsnachfolge des Erben zu seinen Gunsten eingeschränkt.«

Einordnung: RS0123573 (der Erbe schuldet insgesamt nicht mehr als den Reinnachlass) und RS0012991 (Witwenpension ist anzurechnen) sind
nicht gerechnet; RS0057473: § 78 Abs 2 gilt nicht für rein vertragliche Ansprüche. Zu RS0057452 siehe die Wortfrage.

## Spannungen

Keine zwischen Wortlaut und den gelesenen Rechtssätzen gefunden.

Offene Wortfragen (Lesarten des Modells):
* „Der Erbe haftet ohne die Beschränkungen des § 67“ gegen RS0057452 („Obergrenze“ ist der Umfang der Pflicht des Verstorbenen): das
  Modell nimmt den Betrag ohne § 67 und kürzt auf den billigen Betrag (Satz 2); Herabsetzungen aus § 67 bleiben außer Betracht.

## Annahmen

* Beträge sind Cent; `ohne67` ist der Monatsbetrag ohne die Kürzung des § 67, `billigErbe` der Betrag, der nach den Verhältnissen des
  Erben und der Ertragsfähigkeit des Nachlasses billig ist.

## Nicht modelliert

* Der Wert des Reinnachlasses und die Anrechnung öffentlicher Leistungen (nur Rechtsprechung).
* Ob die Kosten der Bestattung von den Erben zu erlangen sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 77, 78 EheG (Tod des Berechtigten und des Verpflichteten) | `ehegRueckstandBleibtKuenftigesNicht`, `ehegErbenHerabsetzung`, `ehegNur68ErlischtMitTod`

namespace AustrianLawLean.EheG.UnterhaltTod

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Welcher Teil eines Anspruchs beim Tod des Berechtigten betrachtet wird. -/
inductive Forderung where
  /-- Erfüllung oder Schadenersatz wegen Nichterfüllung für die Vergangenheit. -/
  | vergangenheit
  /-- Beim Tod fällige Beträge. -/
  | faelligBeimTod
  /-- Danach fällig werdende Beträge. -/
  | kuenftig
  deriving DecidableEq, Repr

/-- § 77 Abs 1: Was bleibt nach dem Tod des Berechtigten bestehen?
    * @key 10001871/p77/abs1/satz1
    * @key 10001871/p77/abs1/satz2 -/
def bleibtNachTod : Forderung → Bool
  | .vergangenheit => true
  | .faelligBeimTod => true
  | .kuenftig => false

/-- § 77 Abs 2: Bestattungskosten, die der Verpflichtete trägt: soweit es billig ist (`billigerBetrag`) und die Kosten nicht von den
    Erben zu erlangen sind (`vonErbenErlangbar`).
    * @key 10001871/p77/abs2 -/
def bestattungskosten (kosten : Nat) (billigerBetrag : Option Nat) (vonErbenErlangbar : Wertung) : Option Nat :=
  let b := billigerBetrag.map (Nat.min kosten)
  match vonErbenErlangbar with
  | .ja => some 0
  | .nein => b
  | .offen => if b = some 0 then some 0 else none

/-- Die Grundlage der Pflicht beim Tod des Verpflichteten. -/
inductive Pflicht where
  /-- Die Beitragspflicht nach § 68. -/
  | beitrag68
  /-- Eine andere gesetzliche Unterhaltspflicht. -/
  | unterhalt
  deriving DecidableEq, Repr

/-- § 78 Abs 1 und 3: Geht die Pflicht auf die Erben über?
    * @key 10001871/p78/abs1
    * @key 10001871/p78/abs3 -/
def gehtAufErben : Pflicht → Bool
  | .beitrag68 => false
  | .unterhalt => true

/-- § 78 Abs 2: Der Erbe haftet ohne die Beschränkungen des § 67 (`ohne67`); auf sein Verlangen nur in billiger Höhe.
    * @key 10001871/p78/abs2/satz1
    * @key 10001871/p78/abs2/satz2 -/
def erbenBetrag (ohne67 : Nat) (herabsetzungVerlangt : Bool) (billigErbe : Option Nat) : Option Nat :=
  if herabsetzungVerlangt then billigErbe.map (Nat.min ohne67) else some ohne67

/-- Rückstände und fällige Beträge bleiben, künftige erlöschen. -/
theorem ehegRueckstandBleibtKuenftigesNicht :
    bleibtNachTod .vergangenheit = true ∧ bleibtNachTod .faelligBeimTod = true ∧ bleibtNachTod .kuenftig = false := by decide

/-- Bestattungskosten nur, wenn die Erben nicht zahlen, und höchstens die Kosten. -/
theorem ehegBestattungBeispiele :
    bestattungskosten 500000 (some 300000) .nein = some 300000 ∧ bestattungskosten 500000 (some 900000) .nein = some 500000 ∧
    bestattungskosten 500000 (some 300000) .ja = some 0 ∧ bestattungskosten 500000 (some 300000) .offen = none ∧
    bestattungskosten 500000 (some 0) .offen = some 0 ∧ bestattungskosten 500000 none .nein = none := by decide

/-- Nur der Beitrag nach § 68 erlischt mit dem Tod des Verpflichteten. -/
theorem ehegNur68ErlischtMitTod (p : Pflicht) : gehtAufErben p = false ↔ p = .beitrag68 := by
  cases p <;> simp [gehtAufErben]

/-- Die Erben können nur herabsetzen, nie erhöhen; ohne Verlangen gilt der volle Betrag ohne § 67. -/
theorem ehegErbenHerabsetzung :
    erbenBetrag 120000 false (some 50000) = some 120000 ∧ erbenBetrag 120000 true (some 50000) = some 50000 ∧
    erbenBetrag 120000 true (some 200000) = some 120000 ∧ erbenBetrag 120000 true none = none := by decide

end AustrianLawLean.EheG.UnterhaltTod
