import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MarkSchG.Ansprueche
import AustrianLawLean.UrhG.Geldansprueche

/-!
# Urheberrecht: Rechnungslegung, Auskunft und Meldepflicht (§§ 87a, 87b, 90a UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 87a (`NOR40041650`), § 87b (`NOR40241421`),
§ 90a (`NOR40173339`).

Zitate:
* **§ 87a Abs 1 Satz 1 UrhG:** „Wer nach diesem Gesetz zur Leistung eines angemessenen Entgelts oder einer angemessenen Vergütung, eines angemessenen Anteils an einer
  solchen Vergütung, zum Schadenersatz, zur Herausgabe des Gewinnes oder zur Beseitigung verpflichtet ist, hat dem Anspruchsberechtigten Rechnung zu legen und deren
  Richtigkeit durch einen Sachverständigen prüfen zu lassen.“
* **§ 87b Abs 2 Satz 1 UrhG:** „Wer in einem auf dieses Gesetz gegründeten Ausschließungsrecht verletzt worden ist, kann Auskunft über den Ursprung und die
  Vertriebswege der rechtsverletzenden Waren und Dienstleistungen verlangen, sofern dies nicht unverhältnismäßig im Vergleich zur Schwere der Verletzung wäre und
  nicht gegen gesetzliche Verschwiegenheitspflichten verstoßen würde“.
* **§ 87b Abs 3 Satz 1 UrhG:** „Vermittler im Sinn des § 81 Abs. 1a haben dem Verletzten auf dessen schriftliches und ausreichend begründetes Verlangen Auskunft über
  die Identität des Verletzers (Name und Anschrift) beziehungsweise die zur Feststellung des Verletzers erforderlichen Auskünfte zu geben.“
* **§ 87b Abs 4 Satz 2 UrhG:** „Der Anspruch erlischt, wenn die Auskünfte nicht in einem Zeitraum von drei Jahren nach der Weiterveräußerung verlangt werden.“
* **§ 90a Abs 2 UrhG:** „Kommt der Meldepflichtige seiner Meldepflicht nicht, nur unvollständig oder sonst unrichtig nach, kann von ihm der doppelte Vergütungssatz für
  den betroffenen Teil verlangt werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

§ 87a seit 1. Juli 2003, § 87b in dieser Fassung seit 1. Jänner 2022, § 90a seit 1. Oktober 2015. Die Fristen und die Meldepflicht sind nur für die heutige Fassung
gerechnet.

## Rechtsprechung

Abfragen `ris.py judikatur "UrhG §87a" --gericht Justiz` (18 Rechtssätze, alle geholt), `§87b` (6).
* **RS0124718 (OGH 4Ob34/09t u. a.):** »Ein Rechnungslegungsbegehren ist nur berechtigt, soweit die Zahlungsansprüche, zu deren Bezifferung es dient, aus dem
  Vorbringen des Klägers und dem festgestellten Sachverhalt zumindest dem Grunde nach abzuleiten sind.« Das ist die Eingabe in `rechnungslegung`.
* **RS0109113 (OGH 4Ob311/97g, 4Ob34/09t):** »Nach § 87a UrhG kann das Rechnungslegungsbegehren nur zur Vorbereitung der nach §§ 86 und 87 UrhG gebührenden
  Ansprüche gestellt werden; es ist deshalb abzuweisen, wenn auch der Hauptanspruch abgewiesen wird.«
* **RS0124719 (OGH):** »Der Auskunftsanspruch nach § 87b Abs 2 UrhG ist auf die Vertriebswege der im konkreten Fall rechtsverletzenden Ware beschränkt. Er umfasst auch
  nicht die Bekanntgabe privater Endabnehmer.«
* **RS0124953 (OGH):** »Erfasst § 81 Abs 1a UrhG auch bloße Access-Provider, so muss das auch für § 87b Abs 3 UrhG gelten.« Ob ein Internetanbieter Name und Anschrift
  zu einer IP-Adresse herausgeben muss, hängt auch von Fernmelde- und Datenschutzrecht ab, das hier nicht gerechnet ist.
* **RS0124952 (OGH 4Ob41/09x, 6Ob119/11k):** »Die Durchsetzung eines Anspruchs nach § 87b Abs 3 UrhG kann daran scheitern, dass die begehrte Auskunft nur
  aufgrund einer rechtswidrigen Verarbeitung von Verkehrsdaten erteilt werden könnte.« Ob die Verarbeitung rechtmäßig wäre, ist Telekommunikationsrecht und nicht
  gerechnet; braucht es Verkehrsdaten, antwortet `vermittlerAuskunft` offen.
* **RS0129334 und RS0133933 (OGH):** Redaktionsgeheimnis (§ 31 MedienG) gegen Auskunft; nicht gerechnet.

## Spannungen

**Wortlaut**
* § 87b Abs 2a zählt auf, was zur Auskunft „soweit angebracht“ gehört; RS0124719 nimmt private Endabnehmer aus. Das Modell folgt beidem: Endabnehmer sind
  nur gewerbliche (Abs 2a Z 1).

### § 87a Abs 1: Rechnungslegung zur Vorbereitung der Beseitigung
**Art:** Novelle.
**Wortlaut:** § 87a Abs 1 Satz 1 nennt auch den, der „zur Beseitigung verpflichtet ist“ (seit der Fassung ab 1. Juli 2003; vorher nicht).
**Rechtsprechung:** RS0109113 (4Ob311/97g, Volltext gelesen, zur Fassung ohne die Beseitigung; 4Ob34/09t) lässt die Rechnungslegung nur zur Vorbereitung der Ansprüche nach
§§ 86 und 87 zu.
**Modell:** `rechnungslegung` antwortet bei bloßer Beseitigungspflicht offen.

**Annahmen:** Ob eine Zahlungs- oder Beseitigungspflicht dem Grunde nach besteht, ob eine Auskunft unverhältnismäßig wäre oder gegen eine Verschwiegenheitspflicht
verstößt, ob jemand gewerbsmäßig handelte und ob eine Begründung die Verdachtstatsachen konkret genug darlegt, sind Wertungen.

## Nicht modelliert

* @nicht-modelliert 10001848/p90a/abs1/satz2: Organisation der Empfangsstelle.
* @nicht-modelliert 10001848/p87b/abs5/satz2: bloße Hinweispflicht großer Plattformen in ihren Geschäftsbedingungen.
* @nicht-modelliert 10001848/p87b/abs3/satz2: Inhalt der Begründung; als Eingabe `begruendungKonkret` in `vermittlerAuskunft`.
* Art und Umfang der Rechnungslegung, Vorlage von Belegen.
* Das Verhältnis zu Fernmeldegeheimnis und Datenschutz bei Auskunft über IP-Adressen; § 31 MedienG.
* Wer die Vergütung nach § 42b schuldet: `UrhG.Speichermedienverguetung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 87a, 87b, 90a UrhG, OGH RS0124718, RS0109113, RS0124719, RS0124953 | `rechnungslegung_beispiele`, `auskunft_beispiele`, `folgerecht_frist`, `meldepflicht_beispiele`

namespace AustrianLawLean.UrhG.Auskunft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool ja nein offen)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn Auskunftsperson Angabe)
open AustrianLawLean.UrhG.Geldansprueche (Betrag)

/-- Wozu der Beklagte nach dem UrhG verpflichtet ist. -/
inductive Pflichtgrund where
  /-- Angemessenes Entgelt, Vergütung oder Anteil daran. -/
  | entgeltOderVerguetung
  | schadenersatz
  | gewinnherausgabe
  | beseitigung
  /-- Nur zur Unterlassung. -/
  | nurUnterlassung
  deriving DecidableEq, Repr

/-- § 87a Abs 1 Satz 1 und 3: Rechnung legen, sie prüfen lassen und über die zur Rechtsverfolgung erforderlichen Umstände Auskunft geben. Nur zur Vorbereitung eines
    Anspruchs, der dem Grunde nach besteht (RS0124718, RS0109113). Bei der Beseitigung allein offen (Spannung).
    @key 10001848/p87a/abs1/satz1
    @key 10001848/p87a/abs1/satz3 -/
def rechnungslegung (g : Pflichtgrund) (dempGrundeNach : Wertung) : Anspruchsfolge :=
  match g with
  | .nurUnterlassung => .nichtAusDieser
  | .beseitigung => if dempGrundeNach = nein then .nichtAusDieser else .offen
  | _ => folgtWenn dempGrundeNach

/-- § 87a Abs 1 Satz 2: Die Prüfungskosten trägt der Zahlungspflichtige, wenn sich ein höherer Betrag als aus der Rechnungslegung ergibt.
    @key 10001848/p87a/abs1/satz2 -/
def pruefkostenTraegtZahlungspflichtiger (gelegtCent geprueftCent : Nat) : Anspruchsfolge :=
  AustrianLawLean.MarkSchG.Ansprueche.pruefkostenTraegtVerletzer gelegtCent geprueftCent

/-- § 87a Abs 2 und 3: Wer als Bürge und Zahler nach § 42b Abs 3 Z 1 haftet oder davon ausgenommen ist, gibt an, von wem er das Trägermaterial oder das Gerät hat,
    wenn er nicht die Vergütung leistet.
    @key 10001848/p87a/abs2
    @key 10001848/p87a/abs3 -/
def bezugsquelleAngeben (haftetAlsBuergeUndZahler vonHaftungAusgenommen leistetVerguetung : Wertung) : Anspruchsfolge :=
  folgtWenn (und (oder haftetAlsBuergeUndZahler vonHaftungAusgenommen) (nicht leistetVerguetung))

/-- § 87b Abs 1: Auskunft über Hersteller, Inhalt, Herkunftsland und Menge verbreiteter Werkstücke, an denen das Verbreitungsrecht im EWR erschöpft ist. Anspruch hat,
    wem das Verbreitungsrecht im Inland im Zeitpunkt des Erlöschens zustand.
    @key 10001848/p87b/abs1/satz1
    @key 10001848/p87b/abs1/satz2 -/
def auskunftBeiErschoepfung (verbreitetImInland erschoepftDurchEwrInverkehrbringen hatteDasInlandsrecht : Wertung) : Anspruchsfolge :=
  folgtWenn (und verbreitetImInland (und erschoepftDurchEwrInverkehrbringen hatteDasInlandsrecht))

/-- § 87b Abs 2: Auskunft über Ursprung und Vertriebswege, vom Verletzer und von den gewerbsmäßig Beteiligten; dieselbe Regel wie im Markenschutz.
    @key 10001848/p87b/abs2/satz1
    @key 10001848/p87b/abs2/z1
    @key 10001848/p87b/abs2/z2
    @key 10001848/p87b/abs2/z3 -/
def auskunftVertriebswege (verletztWorden : Wertung) (p : Auskunftsperson) (unverhaeltnismaessig verschwiegenheitVerletzt : Wertung) : Anspruchsfolge :=
  AustrianLawLean.MarkSchG.Ansprueche.auskunft verletztWorden p unverhaeltnismaessig verschwiegenheitVerletzt .nichtAusDieser

/-- § 87b Abs 2a: Gehört die Angabe zur geschuldeten Auskunft? „soweit angebracht“. Private Endabnehmer gehören nicht dazu (RS0124719); sie sind hier „sonstiges“.
    @key 10001848/p87b/abs2a/satz1
    @key 10001848/p87b/abs2a/z1
    @key 10001848/p87b/abs2a/z2 -/
def auskunftUmfasst (anspruch : Anspruchsfolge) (a : Angabe) (angebracht : Wertung) : Anspruchsfolge :=
  AustrianLawLean.MarkSchG.Ansprueche.auskunftUmfasst anspruch a angebracht

/-- Ergebnis der Auskunft eines Vermittlers. -/
inductive Vermittlerauskunft where
  /-- Geschuldet, gegen Ersatz der angemessenen Kosten durch den Verletzten (Satz 3). -/
  | geschuldetGegenKostenersatz
  | nichtAusDieser
  | offen
  deriving DecidableEq, Repr

/-- § 87b Abs 3: Schuldet der Vermittler Name und Anschrift des Verletzers? Auf schriftliches, ausreichend begründetes Verlangen mit konkreten Verdachtstatsachen, gegen
    Kostenersatz.
    @key 10001848/p87b/abs3/satz1
    @key 10001848/p87b/abs3/satz3 -/
def vermittlerAuskunft (istVermittler verletzter schriftlichVerlangt begruendungKonkret nurMitVerkehrsdaten : Wertung) : Vermittlerauskunft :=
  match und istVermittler (und verletzter (und schriftlichVerlangt begruendungKonkret)) with
  | .nein => .nichtAusDieser
  | .offen => .offen
  | .ja => match nurMitVerkehrsdaten with
    | .nein => .geschuldetGegenKostenersatz
    | _ => .offen

/-- § 87b Abs 4: Auskunft der Vertreter des Kunstmarkts zum Folgerecht; `rechtzeitigVerlangt` (`folgerechtAuskunftRechtzeitig`): nach drei Jahren erlischt der Anspruch.
    @key 10001848/p87b/abs4/satz1 -/
def folgerechtAuskunft (vertreterDesKunstmarktsBeteiligt berechtigt rechtzeitigVerlangt : Wertung) : Anspruchsfolge :=
  match rechtzeitigVerlangt with
  | .nein => .ausgeschlossen
  | r => folgtWenn (und vertreterDesKunstmarktsBeteiligt (und berechtigt r))

/-- § 87b Abs 4 Satz 2: Wurde binnen drei Jahren nach der Weiterveräußerung verlangt? Am freien Tag der nächste Werktag (§ 903 ABGB mit Art 5 EuFrÜb als Rahmen).
    @key 10001848/p87b/abs4/satz2 -/
def folgerechtAuskunftRechtzeitig (veraeusserung verlangt : Datum) : Wertung :=
  (Regel.zivilrecht.ende (argKalender .offen) (veraeusserung.plusJahre 3).toTag).rechtzeitig verlangt.toTag

/-- § 87b Abs 5 Satz 1: Anbieter großer Online-Plattformen stellen Rechteinhabern auf Ersuchen Informationen über erlaubte Nutzungen und Vermeidungsmaßnahmen bereit.
    @key 10001848/p87b/abs5/satz1 -/
def plattformInformiertRechteinhaber (grossePlattform ersuchen : Wertung) : Anspruchsfolge := folgtWenn (und grossePlattform ersuchen)

/-- § 90a Abs 1 Satz 1: Meldepflichtig ist, wer Speichermedien oder Vervielfältigungsgeräte als erster gewerbsmäßig in Verkehr bringt.
    @key 10001848/p90a/abs1/satz1 -/
def meldepflichtig (speichermedienOderVervielfaeltigungsgeraete alsErster gewerbsmaessig : Wertung) : Anspruchsfolge :=
  folgtWenn (und speichermedienOderVervielfaeltigungsgeraete (und alsErster gewerbsmaessig))

/-- § 90a Abs 1 Satz 1: „vierteljährlich bis zum fünfzehnten Tag nach Ablauf jedes dritten Kalendermonats“: Meldetag des Quartals `q` (1 bis 4) im Jahr `j`.
    Ob ein Wochenende den Tag verschiebt, sagt die Norm nicht.
    @key 10001848/p90a/abs1/satz1 -/
def meldetag (j : Nat) : Nat → Option Datum
  | 1 => some ⟨j, 4, 15⟩
  | 2 => some ⟨j, 7, 15⟩
  | 3 => some ⟨j, 10, 15⟩
  | 4 => some ⟨j + 1, 1, 15⟩
  | _ => none

/-- § 90a Abs 2: Wird gar nicht, unvollständig oder sonst unrichtig gemeldet, kann vom Meldepflichtigen (`meldepflicht`: Ergebnis von `meldepflichtig`) für den betroffenen
    Teil der doppelte Vergütungssatz verlangt werden (Cent). Steht etwas davon nicht fest, offen.
    @key 10001848/p90a/abs2 -/
def doppelterSatz (meldepflicht : Anspruchsfolge) (nichtOderUnrichtigGemeldet : Wertung) (verguetungBetroffenerTeilCent : Nat) : Betrag :=
  match meldepflicht, nichtOderUnrichtigGemeldet with
  | .nichtAusDieser, _ | .ausgeschlossen, _ | _, .nein => .nichtAusDieser
  | .besteht, .ja => .betrag (2 * verguetungBetroffenerTeilCent)
  | _, _ => .offen

/-! ## Sätze -/

theorem rechnungslegung_beispiele :
    rechnungslegung .entgeltOderVerguetung ja = .besteht ∧ rechnungslegung .schadenersatz ja = .besteht ∧ rechnungslegung .gewinnherausgabe ja = .besteht ∧
    rechnungslegung .beseitigung ja = .offen ∧ rechnungslegung .beseitigung nein = .nichtAusDieser ∧ rechnungslegung .nurUnterlassung ja = .nichtAusDieser ∧ rechnungslegung .schadenersatz nein = .nichtAusDieser ∧
    rechnungslegung .schadenersatz offen = .offen ∧ pruefkostenTraegtZahlungspflichtiger 100 101 = .besteht ∧
    pruefkostenTraegtZahlungspflichtiger 100 100 = .nichtAusDieser ∧
    bezugsquelleAngeben ja nein nein = .besteht ∧ bezugsquelleAngeben nein ja nein = .besteht ∧ bezugsquelleAngeben nein nein nein = .nichtAusDieser ∧
    bezugsquelleAngeben ja nein ja = .nichtAusDieser := by decide

theorem auskunft_beispiele :
    auskunftBeiErschoepfung ja ja ja = .besteht ∧ auskunftBeiErschoepfung nein ja ja = .nichtAusDieser ∧ auskunftBeiErschoepfung ja nein ja = .nichtAusDieser ∧
    auskunftBeiErschoepfung ja ja nein = .nichtAusDieser ∧
    auskunftVertriebswege ja .verletzer nein nein = .besteht ∧ auskunftVertriebswege ja (.besitzer ja) nein nein = .besteht ∧
    auskunftVertriebswege ja (.anbieter nein) nein nein = .nichtAusDieser ∧ auskunftVertriebswege ja .verletzer ja nein = .ausgeschlossen ∧
    auskunftVertriebswege ja .verletzer nein ja = .ausgeschlossen ∧ auskunftVertriebswege nein .verletzer nein nein = .nichtAusDieser ∧
    auskunftUmfasst .besteht .namenUndAnschriften ja = .besteht ∧ auskunftUmfasst .besteht .sonstiges ja = .nichtAusDieser ∧
    vermittlerAuskunft ja ja ja ja nein = .geschuldetGegenKostenersatz ∧ vermittlerAuskunft ja ja nein ja nein = .nichtAusDieser ∧
    vermittlerAuskunft ja ja ja nein nein = .nichtAusDieser ∧ vermittlerAuskunft nein ja ja ja nein = .nichtAusDieser ∧
    vermittlerAuskunft ja nein ja ja nein = .nichtAusDieser ∧ vermittlerAuskunft ja ja ja offen nein = .offen ∧
    vermittlerAuskunft ja ja ja ja ja = .offen ∧ vermittlerAuskunft ja ja ja ja offen = .offen ∧ folgerechtAuskunft ja ja ja = .besteht ∧ folgerechtAuskunft nein ja ja = .nichtAusDieser ∧
    folgerechtAuskunft ja nein ja = .nichtAusDieser ∧ folgerechtAuskunft ja ja nein = .ausgeschlossen ∧ folgerechtAuskunft ja ja offen = .offen ∧ plattformInformiertRechteinhaber ja ja = .besteht ∧ plattformInformiertRechteinhaber ja nein = .nichtAusDieser := by decide

/-- Bis zum dritten Jahrestag ja, am Tag danach nein (ein Werktag). -/
theorem folgerecht_frist :
    folgerechtAuskunftRechtzeitig ⟨2026, 3, 10⟩ ⟨2029, 3, 9⟩ = ja ∧ folgerechtAuskunftRechtzeitig ⟨2026, 3, 10⟩ ⟨2029, 3, 12⟩ = ja ∧
    folgerechtAuskunftRechtzeitig ⟨2026, 3, 10⟩ ⟨2029, 3, 13⟩ = nein ∧
    folgerechtAuskunftRechtzeitig ⟨2022, 4, 18⟩ ⟨2025, 4, 22⟩ = offen := by decide +kernel

theorem meldepflicht_beispiele :
    meldepflichtig ja ja ja = .besteht ∧ meldepflichtig nein ja ja = .nichtAusDieser ∧ meldepflichtig ja nein ja = .nichtAusDieser ∧
    meldepflichtig ja ja nein = .nichtAusDieser ∧ meldetag 2027 1 = some ⟨2027, 4, 15⟩ ∧ meldetag 2027 2 = some ⟨2027, 7, 15⟩ ∧
    meldetag 2027 3 = some ⟨2027, 10, 15⟩ ∧ meldetag 2027 4 = some ⟨2028, 1, 15⟩ ∧ meldetag 2027 5 = none ∧ meldetag 2027 0 = none ∧
    doppelterSatz .besteht ja 500 = .betrag 1000 ∧ doppelterSatz .besteht nein 500 = .nichtAusDieser ∧ doppelterSatz .besteht offen 500 = .offen ∧
    doppelterSatz .nichtAusDieser ja 500 = .nichtAusDieser ∧ doppelterSatz .offen ja 500 = .offen := by decide

end AustrianLawLean.UrhG.Auskunft
