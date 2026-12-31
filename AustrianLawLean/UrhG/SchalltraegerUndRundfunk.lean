import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UrhG.Vervielfaeltigung

/-!
# Zwangslizenz für Tonträger, Radio im Lokal, Weitersendung (§§ 58, 59, 59a, 59b UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 29. Dezember 2026, CC BY 4.0. § 58 (`NOR12024460`), § 59 (`NOR40241410`),
§ 59a (`NOR40241411`), § 59b (`NOR40241412`).

* **Radio im Lokal (§ 59):** Rundfunk von Texten und Musik darf über Lautsprecher öffentlich wiedergegeben werden, wenn der Veranstalter die Bewilligung der Verwertungsgesellschaft hat. Filme sind nicht erfasst.
* **Tonträger (§ 58):** Wer anderen die Aufnahme eines erschienenen Musikstücks erlaubt hat, muss sie jedem Hersteller gegen angemessenes Entgelt bewilligen (mit Grenzen).
* **Weitersendung (§§ 59a, 59b):** nur über Verwertungsgesellschaften; kommt kein Vertrag zustande, hilft der Schlichtungsausschuss.

* **Geltung:** Gerechnet ist die Fassung vom 29. Dezember 2026. In dieser Fassung gelten § 58 seit 1. Juli 1982 und §§ 59, 59a und 59b seit 1. Jänner 2022. Ältere Fälle sind nicht geprüft; bei § 59a ist eine Weitersendung vor 2022 `offen`.

## Zweifel

* **Frist im Schlichtungsverfahren (§ 59b Abs 1 Satz 3):** Fällt das Ende der drei Monate auf einen arbeitsfreien Tag, sind beide Lesarten möglich, dazwischen `offen`.

## Nicht modelliert

* @nicht-modelliert 10001848/p58/abs1/satz2: Feststellung der Gegenseitigkeit durch Kundmachung des Justizministers, Organisation.
* @nicht-modelliert 10001848/p58/abs1/satz3: Vertragsermächtigung der Behörden.
* @nicht-modelliert 10001848/p59/t1/satz2: Verteilung des Entgelts durch die Verwertungsgesellschaft.
* @nicht-modelliert 10001848/p59a/abs1/satz3: Die gerichtliche Verfolgung von Verletzungen bleibt frei; Klarstellung.
* @nicht-modelliert 10001848/p59a/abs2/satz2: Ausdehnung der Rechte und Pflichten auf Urheber ohne Wahrnehmungsvertrag, Folge der Bewilligung.
* @nicht-modelliert 10001848/p59b/abs1/satz1: Antragsrecht jedes Beteiligten, wenn kein Vertrag zustande kommt; keine weitere Voraussetzung zu rechnen.
* @nicht-modelliert 10001848/p59b/abs2/satz2: Verhandlungspflicht nach Treu und Glauben ab Verhandlungsbeginn; ohne Rechtsfolge im Gesetz.
* @nicht-modelliert 10001848/p59b/abs1/satz2: Vorschlagsrecht des Schlichtungsausschusses.
* @nicht-modelliert 10001848/p59b/abs3/satz2: Herabsetzung der Sicherheit im Ermessen des Urheberrechtssenats.
* @nicht-modelliert 10001848/p59b/abs3/satz3: Verfahrensregel für den Urheberrechtssenat.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 58, 59, 59a, 59b UrhG: Tonträger-Zwangslizenz, Radio im Lokal, Weitersendung, Schlichtung | `radio_beispiele`, `schlichtung_frist`

namespace AustrianLawLean.UrhG.SchalltraegerUndRundfunk

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.UrhG (allesErfuellt)

/-- § 58 Abs 1, 2 und 4: Kann ein Hersteller von Schallträgern die gleiche Werknutzung verlangen? Ein anderer hat sie schon erhalten, das Werk der Tonkunst (oder der Text in dieser Verbindung) ist erschienen. `herstellerInland`, sonst Gegenseitigkeit nötig. Bild- und Schallträger (Filme) zählen nicht.
    * @key 10001848/p58/abs1/satz1
    * @key 10001848/p58/abs2
    * @key 10001848/p58/abs4 -/
def zwangslizenzAnspruch (anderenGestattet erschienen : Wertung) (herstellerInland : Bool) (gegenseitigkeit : Wertung) (bildUndSchalltraeger : Bool) : Wertung :=
  allesErfuellt [anderenGestattet, erschienen, ofBool (!bildUndSchalltraeger), if herstellerInland then ja else gegenseitigkeit]

/-- § 58 Abs 1 Satz 4: Reicht die Bewilligung für diese Nutzung? Vervielfältigen und Verbreiten im Inland sowie Ausfuhr in Staaten ohne Schutz. Ausfuhr in Staaten mit Schutz nicht.
    * @key 10001848/p58/abs1/satz4 -/
def zwangslizenzDeckt (imInland ausfuhrInSchutzlosenStaat : Bool) : Wertung := ofBool (imInland || ausfuhrInSchutzlosenStaat)

/-- § 58 Abs 3: Sind die Gerichte im Sprengel des ersten Wiener Bezirks zuständig? Nur gesagt, wenn der Beklagte im Inland keinen allgemeinen Gerichtsstand hat.
    * @key 10001848/p58/abs3 -/
def gerichtWienInnereStadt58 (allgemeinerGerichtsstandImInland : Bool) : Wertung := if allgemeinerGerichtsstandImInland then offen else ja

/-- **Zwangslizenz:** Ein österreichischer Verlag darf nach einer anderen Aufnahme verlangen, ein ausländischer nur bei Gegenseitigkeit. -/
theorem zwangslizenz_beispiele :
    zwangslizenzAnspruch ja ja true nein false = ja ∧ zwangslizenzAnspruch ja ja false nein false = nein ∧ zwangslizenzAnspruch ja ja false ja false = ja ∧ zwangslizenzAnspruch ja ja true nein true = nein ∧
    zwangslizenzAnspruch nein ja true ja false = nein ∧ zwangslizenzDeckt true false = ja ∧ zwangslizenzDeckt false true = ja ∧ zwangslizenzDeckt false false = nein ∧
    gerichtWienInnereStadt58 false = ja ∧ gerichtWienInnereStadt58 true = offen := by decide

/-- Was der Sender ausstrahlt. -/
inductive Werkgattung where
  | sprachwerk | tonkunst
  /-- Filme und Bilder, die § 59 nicht nennt. -/
  | andere
  deriving DecidableEq, Repr

/-- § 59 Satz 1: Darf die Rundfunksendung über Lautsprecher öffentlich wiedergegeben werden? Sprachwerke und Musik mit Bewilligung der Verwertungsgesellschaft. `nein` heißt: diese Erlaubnis trägt es nicht.
    * @key 10001848/p59/t1/satz1 -/
def radioImLokalGreift (w : Werkgattung) (bewilligungDerVerwertungsgesellschaft : Wertung) : Wertung :=
  if w == .andere then nein else bewilligungDerVerwertungsgesellschaft

/-- **Radio im Lokal:** Mit Bewilligung dürfen Musik und gelesene Texte laufen, ohne nicht nach § 59. Für die Fernsehfilme sagt § 59 nichts Erlaubendes. -/
theorem radio_beispiele :
    radioImLokalGreift .tonkunst ja = ja ∧ radioImLokalGreift .sprachwerk ja = ja ∧ radioImLokalGreift .tonkunst nein = nein ∧ radioImLokalGreift .andere ja = nein ∧ radioImLokalGreift .tonkunst offen = offen := by decide

/-- § 59a Abs 1 Satz 1 und 2 und Abs 3: Muss die gleichzeitige, vollständige und unveränderte Weitersendung über eine Verwertungsgesellschaft laufen? Nicht, soweit das Recht dem Sender selbst zusteht oder das Werk nur im Internet gesendet wird. Über einen Internetzugangsdienst nur, wenn ausschließlich vertraglich Berechtigte empfangen und gesichert wird.
    * @key 10001848/p59a/abs1/satz1
    * @key 10001848/p59a/abs1/satz2
    * @key 10001848/p59a/abs3/satz1
    * @key 10001848/p59a/abs3/satz2 -/
def nurUeberVerwertungsgesellschaftWeitersendung (tag : Datum) (gleichzeitigVollstaendigUnveraendert : Wertung) (rechtStehtDemSenderZu nurImInternetGesendet ueberInternetzugang berechtigteUndGesichert : Bool) : Wertung :=
  if tag.lt ⟨2022, 1, 1⟩ then offen
  else if rechtStehtDemSenderZu || nurImInternetGesendet then nein
  else if ueberInternetzugang && !berechtigteUndGesichert then offen
  else gleichzeitigVollstaendigUnveraendert

/-- § 59a Abs 2 Satz 1: Darf zur Weitersendung genutzt werden? Wenn der weitersendende Unternehmer die Bewilligung der Verwertungsgesellschaft hat. `ja` nur, wenn die Weitersendung unter Abs 1 fällt.
    * @key 10001848/p59a/abs2/satz1 -/
def weitersendungMitBewilligungGreift (tag : Datum) (unterAbs1 bewilligung : Wertung) : Wertung := if tag.lt ⟨2022, 1, 1⟩ then offen else und unterAbs1 bewilligung

/-- **Weitersendung:** Kabelnetz ja, Sender-eigene Rechte nein. -/
theorem weitersendung_beispiele :
    nurUeberVerwertungsgesellschaftWeitersendung ⟨2026, 5, 4⟩ ja false false false false = ja ∧ nurUeberVerwertungsgesellschaftWeitersendung ⟨2026, 5, 4⟩ ja true false false false = nein ∧ nurUeberVerwertungsgesellschaftWeitersendung ⟨2026, 5, 4⟩ ja false true false false = nein ∧
    nurUeberVerwertungsgesellschaftWeitersendung ⟨2026, 5, 4⟩ ja false false true true = ja ∧ nurUeberVerwertungsgesellschaftWeitersendung ⟨2026, 5, 4⟩ ja false false true false = offen ∧ nurUeberVerwertungsgesellschaftWeitersendung ⟨2026, 5, 4⟩ nein false false false false = nein ∧
    nurUeberVerwertungsgesellschaftWeitersendung ⟨2022, 1, 1⟩ ja false false false false = ja ∧ nurUeberVerwertungsgesellschaftWeitersendung ⟨2021, 12, 31⟩ ja false false false false = offen ∧
    weitersendungMitBewilligungGreift ⟨2026, 5, 4⟩ ja ja = ja ∧ weitersendungMitBewilligungGreift ⟨2026, 5, 4⟩ ja nein = nein ∧ weitersendungMitBewilligungGreift ⟨2026, 5, 4⟩ nein ja = nein ∧
    weitersendungMitBewilligungGreift ⟨2022, 1, 1⟩ ja ja = ja ∧ weitersendungMitBewilligungGreift ⟨2021, 12, 31⟩ ja ja = offen := by decide

/-- § 59b Abs 1 Satz 3: Gilt der Vorschlag als angenommen? Drei Monate ab Zugang keine Einwände; `einwandAm`: Tag der ersten Einwände, `heute` der Stichtag.
    * @key 10001848/p59b/abs1/satz3 -/
def vorschlagAngenommen (zugang heute : Datum) (einwandAm : Option Datum) : Wertung :=
  let rechtzeitig := fun d => Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (zugang.plusMonate 3) d
  match einwandAm with
  | some d => if d.lt zugang then offen else (rechtzeitig d).nicht
  | none => if heute.lt zugang then offen else (rechtzeitig heute).nicht

/-- **Drei Monate:** Zugang 10. Februar 2027, Fristende 10. Mai 2027 (Montag). Ein Einwand an diesem Tag verhindert die Annahme, am Tag danach nicht mehr. -/
theorem schlichtung_frist :
    vorschlagAngenommen ⟨2027, 2, 10⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 5, 10⟩) = nein ∧ vorschlagAngenommen ⟨2027, 2, 10⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 5, 11⟩) = ja ∧
    vorschlagAngenommen ⟨2027, 2, 10⟩ ⟨2027, 5, 10⟩ none = nein ∧ vorschlagAngenommen ⟨2027, 2, 10⟩ ⟨2027, 5, 11⟩ none = ja ∧ vorschlagAngenommen ⟨2027, 2, 10⟩ ⟨2027, 2, 9⟩ none = offen ∧
    vorschlagAngenommen ⟨2027, 2, 10⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 2, 9⟩) = offen := by decide

/-- § 59b Abs 2 und 3: Hat der weitersendende Unternehmer Anspruch auf die Bewilligung (Kabel und Mikrowelle), weil der berechtigte Sender nicht nach Treu und Glauben verhandelt oder sie ohne triftigen Grund behindert hat?
    * @key 10001848/p59b/abs2/satz1 -/
def bewilligungAnspruchKabel (kabelOderMikrowelle nurDeshalbKeinVertrag : Wertung) : Wertung := und kabelOderMikrowelle nurDeshalbKeinVertrag

/-- § 59b Abs 3 Satz 1: Gilt die Bewilligung als erteilt? Nur am Entgeltstreit scheitert es, der unstrittige Teil ist bezahlt, für den strittigen Sicherheit geleistet.
    * @key 10001848/p59b/abs3/satz1 -/
def bewilligungGiltAlsErteilt (nurEntgeltStreit unstrittigBezahlt sicherheitGeleistet : Wertung) : Wertung := allesErfuellt [nurEntgeltStreit, unstrittigBezahlt, sicherheitGeleistet]

/-- **Streit über das Entgelt:** Wer den unstrittigen Teil zahlt und den strittigen hinterlegt, darf weitersenden. -/
theorem urhg_bewilligung_beispiele :
    bewilligungGiltAlsErteilt ja ja ja = ja ∧ bewilligungGiltAlsErteilt ja ja nein = nein ∧ bewilligungGiltAlsErteilt ja nein ja = nein ∧ bewilligungGiltAlsErteilt nein ja ja = nein ∧
    bewilligungAnspruchKabel ja ja = ja ∧ bewilligungAnspruchKabel nein ja = nein ∧ bewilligungAnspruchKabel ja nein = nein := by decide

end AustrianLawLean.UrhG.SchalltraegerUndRundfunk
