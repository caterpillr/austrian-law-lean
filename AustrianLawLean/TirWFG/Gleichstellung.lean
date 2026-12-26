import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.TirWFG.Beihilfe

/-!
# Tiroler Wohnbauförderungsgesetz 1991: Gleichstellung, Beihilfen, Zuschüsse, Jungfamilie (§§ 2 Abs 12, 17 Abs 3 bis 7, 17a TWFG 1991)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Wohnbauförderungsgesetz 1991 (Gesetzesnummer `20000205`), Fassung vom 26. Dezember 2026:
§ 2 (`LTI40051020`), § 17 (`LTI40051022`), § 17a (`LTI40051023`), alle seit 1. September 2024. Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 2 Abs 12:** „Als Jungfamilie gilt eine Familie, deren sämtliche Mitglieder im Zeitpunkt der Einbringung des
  Förderungsansuchens das 35. Lebensjahr noch nicht vollendet haben.“
* **§ 17 Abs 3:** „Für die Gewährung von Annuitäten- und Zinsenzuschüssen für Vorhaben der Wohnhaussanierung ist die
  österreichische Staatsbürgerschaft nicht Voraussetzung. Sonstige Zuschüsse dürfen nur österreichischen Staatsbürgern gewährt
  werden.“
* **§ 17 Abs 4:** „Beihilfen dürfen nur gewährt werden: a) volljährigen und entscheidungsfähigen österreichischen Staatsbürgern
  und b) anderen volljährigen und entscheidungsfähigen natürlichen Personen, die seit mindestens fünf Jahren in Tirol ihren
  Hauptwohnsitz haben.“
* **§ 17 Abs 5:** „Bürgschaften dürfen nur für volljährige und entscheidungsfähige österreichische Staatsbürger übernommen
  werden.“
* **§ 17 Abs 6:** „Vom Erfordernis der Volljährigkeit und der Entscheidungsfähigkeit nach Abs. 2 lit. a und h, Abs. 4 und 5 kann
  aus dringenden sozialen Gründen abgesehen werden.“
* **§ 17a Abs 1 lit b Z 3:** „ihre Verwandten und die Verwandten ihrer Ehegatten oder eingetragenen Partner in gerader
  absteigender Linie bis zur Vollendung des 21. Lebensjahres und, sofern sie ihnen Unterhalt gewähren, darüber hinaus,“
* **§ 17a Abs 3:** „Im Übrigen sind natürliche Personen sowie juristische Personen und sonstige rechtsfähige
  Personengemeinschaften den österreichischen Staatsbürgern und den österreichischen juristischen Personen bzw. sonstigen
  rechtsfähigen Personengemeinschaften gleichgestellt, soweit sich dies in sonstiger Weise aus dem Unionsrecht oder aus
  staatsvertraglichen Verpflichtungen, einschließlich solcher aus Verträgen im Rahmen der europäischen Integration, ergibt.“

## Geltungsbeginn

`Person.gleichgestellt`, `zuschussVoraussetzung`, `buergschaftVoraussetzung`, `bauvereinigungAusgeschlossen`
und `jungfamilie` antworten erst ab dem 1. September 2024 (Fassung der §§ 2, 17 und 17a); für frühere Tage geben sie `none`. Die
früheren Fassungen sind nicht modelliert.

## Rechtsprechung

Abgefragt am 26. 12. 2026 mit `ris.py judikatur`: die Normen ‚TWFG 1991 §17‘, ‚§17a‘ und ‚§18‘ (LVwG; §17 auch VwGH) ohne
Treffer; die Volltextsuche ‚Wohnbauförderungsgesetz‘ (LVwG 48, VwGH 30 Treffer) ergab nach den Normangaben keine Entscheidung zu
diesen Bestimmungen.

## Befunde

* **Volljährige Unionsbürger brauchen für eine Beihilfe keine fünf Jahre in Tirol** (`ewr_ohne_wartefrist`): § 17a Abs 1 stellt sie „für den
  Geltungsbereich dieses Gesetzes“ den österreichischen Staatsbürgern gleich; § 17 Abs 4 lit b (fünf Jahre Hauptwohnsitz) gilt nur
  für „andere“ Personen. Lesart: Die Gleichstellung wirkt auch in § 17 Abs 4 lit a. Die Voraussetzungen des § 17 Abs 4 und 6 prüft
  `TirWFG.Beihilfe.persoenlich`; dessen Feld `staatsbuerger` meint die Gleichgestellten mit.
* **Kinder und Enkel eines Unionsbürgers ohne Unterhalt sind als Angehörige (lit b) nur bis zum 21. Geburtstag gleichgestellt** (`nachkomme_bis_21`),
  und wegen der Volljährigkeit nach lit b erst ab dem 18.: ein Fenster von drei Jahren. Verwandte aufsteigender Linie brauchen
  immer den Unterhalt (`vorfahre_ohne_unterhalt`).
* **Die Gleichstellung nach Unions- und Staatsvertragsrecht (Abs 3) ist offen**, solange sie nicht entschieden ist: So bleibt etwa
  bei Drittstaatsangehörigen offen, ob sie gleichgestellt sind (`drittstaat_nur_offen`, ein Beispiel).

## Annahmen und Lesarten

* Das Lebensjahr ist mit Beginn des Geburtstages vollendet (§ 902 Abs 2 und § 903 ABGB, `vollendetAmAnfang`). Nach anderer
  Zählung (mit Ablauf des Vortags) ändert sich das Ergebnis am Geburtstag nicht.
* „Seit mindestens fünf Jahren“: Der Jahrestag des Zuzugs genügt; Unterbrechungen sind nicht modelliert (die Eingabe ist der
  Beginn des ununterbrochenen Hauptwohnsitzes).
* § 17 Abs 6 gibt eine Befugnis: Liegen dringende soziale Gründe vor, ist das Ergebnis `offen`, nie `ja`. Ob die Nachsicht auch
  die Volljährigkeit erfasst, die § 17a Abs 1 für die Gleichstellung verlangt, ist offen.

## Nicht modelliert

* § 17 Abs 1 und 2 (Förderungswerber um Kredite): siehe `TirWFG.Foerderungswerber`.
* § 17a Abs 2 (Gleichstellung von Gesellschaften) und Abs 4 (Nachweislast).
* Langfristig Aufenthaltsberechtigte (Art 11 der Richtlinie 2003/109/EG, EuGH C-94/20): Ob § 17a Abs 3 sie gleichstellt, ist
  nicht entschieden (Eingabe `sonstigeVerpflichtung`); zur Beihilfe siehe `TirWFG.Beihilfe.persoenlich`.
* § 2 Abs 1 bis 11 und 13 bis 22 (Begriffe), soweit nicht anderswo als Eingabe geführt.
* @nicht-modelliert 20000205/p17/abs1: Eigentum und Baurecht für den Förderungskredit; Gegenstand von `Foerderungswerber`.
* @nicht-modelliert 20000205/p17/abs2: Kreis der Kreditwerber; Gegenstand von `Foerderungswerber`.
* @nicht-modelliert 20000205/p17/abs4: Voraussetzungen der Beihilfe; Gegenstand von `TirWFG.Beihilfe.persoenlich`.
* @nicht-modelliert 20000205/p17a/abs2: Gleichstellung von Gesellschaften nach der ausgeübten Grundfreiheit.
* @nicht-modelliert 20000205/p17a/abs4: Nachweislast des Werbers.
* @nicht-modelliert 20000205/p2/abs1: Begriff Eigenheim.
* @nicht-modelliert 20000205/p2/abs2: Begriff Wohnung mit Nutzfläche.
* @nicht-modelliert 20000205/p2/abs3: Begriffsbestimmung.
* @nicht-modelliert 20000205/p2/abs4: Begriffsbestimmung.
* @nicht-modelliert 20000205/p2/abs5: Begriffsbestimmung.
* @nicht-modelliert 20000205/p2/abs6: Begriffsbestimmung (Nutzfläche).
* @nicht-modelliert 20000205/p2/abs7: Begriffsbestimmung.
* @nicht-modelliert 20000205/p2/abs8: Begriffsbestimmung.
* @nicht-modelliert 20000205/p2/abs9: Begriffsbestimmung.
* @nicht-modelliert 20000205/p2/abs10: Familieneinkommen.
* @nicht-modelliert 20000205/p2/abs11: Aufzählung der nahestehenden Personen.
* @nicht-modelliert 20000205/p2/abs13: Gesamtbaukosten.
* @nicht-modelliert 20000205/p2/abs14: Baukosten je Wohnung.
* @nicht-modelliert 20000205/p2/abs15: Besonderer Mietwohnbau.
* @nicht-modelliert 20000205/p2/abs16: Nettonutzflächendichte.
* @nicht-modelliert 20000205/p2/abs17: Verdichtete Bauweise.
* @nicht-modelliert 20000205/p2/abs18: Ersterwerb.
* @nicht-modelliert 20000205/p2/abs19: Hocheffiziente alternative Energiesysteme.
* @nicht-modelliert 20000205/p2/abs20: Begriffsbestimmung.
* @nicht-modelliert 20000205/p2/abs21: Begriffsbestimmung.
* @nicht-modelliert 20000205/p2/abs22: Begriffsbestimmung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 Abs 12, 17 Abs 3 bis 7, 17a TWFG 1991 | `ewr_ohne_wartefrist`, `nachkomme_bis_21`

namespace AustrianLawLean.TirWFG.Gleichstellung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (vollendetAmAnfang)

/-- Ab diesem Tag gelten die modellierten Fassungen der §§ 2, 17 und 17a. -/
def fassungAb : Datum := ⟨2024, 9, 1⟩

/-- Die Angehörigen nach § 17a Abs 1 lit b Z 1 bis 4 (einer Person nach lit a oder ihres Ehegatten oder Partners). -/
inductive Angehoerigkeit where
  /-- Z 1 und 2: Ehegatte oder eingetragener Partner. -/
  | ehegatteOderPartner
  /-- Z 3: Verwandte in gerader absteigender Linie, mit oder ohne Unterhaltsgewährung. -/
  | absteigend (unterhalt : Bool)
  /-- Z 4: Verwandte in gerader aufsteigender Linie, mit oder ohne Unterhaltsgewährung. -/
  | aufsteigend (unterhalt : Bool)
  deriving DecidableEq, Repr

/-- Der Status nach § 17a Abs 1. -/
inductive Status where
  | oesterreich
  /-- Abs 1 lit a: Unionsbürger, Staatsangehörige des EWR oder der Schweiz. -/
  | ewrOderSchweiz
  /-- Abs 1 lit b: Angehöriger einer Person nach lit a. -/
  | angehoeriger (a : Angehoerigkeit)
  /-- Abs 1 lit c: Aufenthaltstitel „Artikel 50 EUV“. -/
  | art50Euv
  /-- Abs 1 lit d: Asyl gewährt. -/
  | asyl
  /-- Keine der Gruppen nach lit a bis d. -/
  | andere
  deriving DecidableEq, Repr

/-- Eine natürliche Person, die um eine Förderung ansucht. -/
structure Person where
  status : Status
  geburt : Datum
  entscheidungsfaehig : Bool
  /-- § 17a Abs 1 lit e: Ehegatte oder eingetragener Partner, der gemeinsam mit dem österreichischen Partner ansucht. -/
  gemeinsamMitOesterreichischemPartner : Bool
  /-- § 17a Abs 3: Gleichstellung aus sonstigem Unions- oder Staatsvertragsrecht. -/
  sonstigeVerpflichtung : Wertung := .offen
  deriving Repr

/-- Volljährig (Vollendung des 18. Lebensjahres) und entscheidungsfähig. -/
def Person.erwachsen (p : Person) (stichtag : Datum) : Bool :=
  vollendetAmAnfang p.geburt stichtag 18 && p.entscheidungsfaehig

/-- § 17a Abs 1 lit a bis d: Gehört der Status zu den gleichgestellten Gruppen (ohne die Voraussetzung der Volljährigkeit)? -/
def Person.statusGleichgestellt (p : Person) (stichtag : Datum) : Bool :=
  match p.status with
  | .oesterreich => true
  | .ewrOderSchweiz => true
  | .angehoeriger .ehegatteOderPartner => true
  | .angehoeriger (.absteigend u) => u || !vollendetAmAnfang p.geburt stichtag 21
  | .angehoeriger (.aufsteigend u) => u
  | .art50Euv => true
  | .asyl => true
  | .andere => false

/-- Österreichischer Staatsbürger oder nach § 17a Abs 1 (lit a bis e, volljährig und entscheidungsfähig) oder Abs 3
    gleichgestellt. `none` vor dem 1. September 2024.
    @key p17a/abs1
    @key p17a/abs3 -/
def Person.gleichgestellt (p : Person) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag fassungAb then none
  else some <|
    if p.status = .oesterreich then .ja
    else if p.erwachsen stichtag && (p.statusGleichgestellt stichtag || p.gemeinsamMitOesterreichischemPartner) then .ja
    else p.sonstigeVerpflichtung

/-- Die Zuschüsse nach § 17 Abs 3. -/
inductive Zuschuss where
  /-- Annuitäten- und Zinsenzuschüsse für die Wohnhaussanierung. -/
  | sanierungAnnuitaetenZinsen
  /-- Sonstige Zuschüsse. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 17 Abs 3: Staatsbürgerschaft (oder Gleichstellung) nur bei sonstigen Zuschüssen.
    @key p17/abs3 -/
def zuschussVoraussetzung (z : Zuschuss) (p : Person) (stichtag : Datum) : Option Wertung :=
  (p.gleichgestellt stichtag).map fun g =>
    match z with
    | .sanierungAnnuitaetenZinsen => .ja
    | .sonstiger => g

/-- § 17 Abs 5 und 6: Bürgschaften nur für volljährige, entscheidungsfähige Staatsbürger (oder Gleichgestellte), Nachsicht von
    Volljährigkeit und Entscheidungsfähigkeit aus dringenden sozialen Gründen (`offen`).
    @key p17/abs5
    @key p17/abs6 -/
def buergschaftVoraussetzung (p : Person) (dringendeSozialeGruende : Bool) (stichtag : Datum) : Option Wertung :=
  (p.gleichgestellt stichtag).map fun g =>
    if p.erwachsen stichtag then g
    else if dringendeSozialeGruende then
      Wertung.und .offen (if p.statusGleichgestellt stichtag then Wertung.oder .offen g else g)
    else .nein

/-- Die Ausschlussgründe des § 17 Abs 7. -/
structure Bauvereinigung where
  /-- Satz 1: von der Aufsichtsbehörde festgestellte Mängel mit Behebungsfrist, noch nicht behoben. -/
  offeneMaengel : Bool
  /-- Satz 2: gemeinnützige Verwaltungsvereinigung nach § 39 Abs 3 WGG. -/
  verwaltungsvereinigung : Bool
  /-- Satz 2: Die Anerkennung der Gemeinnützigkeit wurde entzogen. -/
  gemeinnuetzigkeitEntzogen : Bool
  deriving DecidableEq, Repr

/-- § 17 Abs 7: Darf keine Förderung gewährt werden? Die Verwaltungsvereinigung ist nur für die Errichtung von Wohnhäusern,
    Wohnungen und Wohnheimen ausgeschlossen (`errichtung`).
    @key p17/abs7 -/
def bauvereinigungAusgeschlossen (b : Bauvereinigung) (errichtung : Bool) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag fassungAb then none
  else some (b.offeneMaengel || (b.verwaltungsvereinigung && errichtung) || b.gemeinnuetzigkeitEntzogen)

/-- § 2 Abs 12 (angenommen, die übergebenen Personen bilden eine Familie): Jungfamilie, wenn im Zeitpunkt der Einbringung kein Mitglied das 35. Lebensjahr vollendet hat. `none` vor dem
    1. September 2024, ohne Mitglieder und wenn ein Mitglied erst nach der Einbringung geboren ist.
    @key p2/abs12 -/
def jungfamilie (geburten : List Datum) (einbringung : Datum) : Option Bool :=
  if Datum.lt einbringung fassungAb || geburten.isEmpty || geburten.any (fun g => Datum.lt einbringung g) then none
  else some (geburten.all fun g => !vollendetAmAnfang g einbringung 35)

/-! ## Beispiele -/

/-- 1. März 2025. -/
def tag2025 : Datum := ⟨2025, 3, 1⟩

/-- Ein 30-jähriger Unionsbürger. -/
def musterEwr : Person :=
  { status := .ewrOderSchweiz, geburt := ⟨1995, 1, 1⟩, entscheidungsfaehig := true, gemeinsamMitOesterreichischemPartner := false }

/-- Ein Kind eines Unionsbürgers ohne Unterhalt, geboren am 1. März 2004 (am Stichtag 21). -/
def musterKind21 : Person :=
  { musterEwr with status := .angehoeriger (.absteigend false), geburt := ⟨2004, 3, 1⟩ }

/-- Dasselbe Kind, einen Tag jünger (am Stichtag 20). -/
def musterKind20 : Person := { musterKind21 with geburt := ⟨2004, 3, 2⟩ }

/-- Ein Drittstaatsangehöriger ohne Titel. -/
def musterDrittstaat : Person := { musterEwr with status := .andere }

/-- Ein Unionsbürger ist gleichgestellt; wer im Beihilfenantrag so (`staatsbuerger`) und als volljährig geführt wird, erfüllt die
    persönlichen Voraussetzungen ohne jeden Hauptwohnsitz in Tirol. -/
theorem ewr_ohne_wartefrist :
    musterEwr.gleichgestellt tag2025 = some .ja ∧
    ∀ (heute : Datum) (a : Beihilfe.Antrag), a.staatsbuerger = true → a.volljaehrigEntscheidungsfaehig = true →
      Beihilfe.persoenlich heute a = .ja := by
  refine ⟨by decide +kernel, fun heute a h1 h2 => ?_⟩
  cases h : a.langfristigAufenthaltsberechtigt <;> simp [Beihilfe.persoenlich, h1, h2, h] <;> rfl

/-- Absteigende Verwandte ohne Unterhalt: mit 20 gleichgestellt, mit 21 nur noch nach Abs 3 (offen); mit Unterhalt auch mit 21. -/
theorem nachkomme_bis_21 :
    musterKind20.gleichgestellt tag2025 = some .ja ∧
    musterKind21.gleichgestellt tag2025 = some .offen ∧
    ({ musterKind21 with status := .angehoeriger (.absteigend true) } : Person).gleichgestellt tag2025 = some .ja := by
  decide +kernel

/-- Aufsteigende Verwandte ohne Unterhalt sind nach lit b nicht gleichgestellt (nur Abs 3 bleibt), mit Unterhalt schon. -/
theorem vorfahre_ohne_unterhalt :
    ({ musterEwr with status := .angehoeriger (.aufsteigend false) } : Person).gleichgestellt tag2025 = some .offen ∧
    ({ musterEwr with status := .angehoeriger (.aufsteigend true) } : Person).gleichgestellt tag2025 = some .ja := by
  decide +kernel

/-- Für einen Drittstaatsangehörigen ohne Titel entscheidet allein Abs 3; der gemeinsame Antrag mit einem österreichischen
    Ehegatten (lit e) stellt ihn gleich. -/
theorem drittstaat_nur_offen :
    musterDrittstaat.gleichgestellt tag2025 = some .offen ∧
    ({ musterDrittstaat with gemeinsamMitOesterreichischemPartner := true } : Person).gleichgestellt tag2025 = some .ja := by
  decide +kernel

/-- Sanierungszuschüsse nach Abs 3 Satz 1 sind für jeden offen, sonstige Zuschüsse und Bürgschaften nicht. -/
theorem zuschuss_nach_art :
    let p : Person := { musterDrittstaat with sonstigeVerpflichtung := .nein }
    zuschussVoraussetzung .sanierungAnnuitaetenZinsen p tag2025 = some .ja ∧
    zuschussVoraussetzung .sonstiger p tag2025 = some .nein ∧
    buergschaftVoraussetzung p false tag2025 = some .nein ∧
    buergschaftVoraussetzung musterEwr false tag2025 = some .ja ∧
    buergschaftVoraussetzung { musterEwr with geburt := ⟨2007, 3, 2⟩, sonstigeVerpflichtung := .nein } true tag2025 = some .offen ∧
    buergschaftVoraussetzung { musterEwr with geburt := ⟨2007, 3, 2⟩ } false tag2025 = some .nein := by
  decide +kernel

/-- Die Verwaltungsvereinigung ist nur für die Errichtung ausgeschlossen. -/
theorem bauvereinigung_ausschluss :
    bauvereinigungAusgeschlossen ⟨false, true, false⟩ true tag2025 = some true ∧
    bauvereinigungAusgeschlossen ⟨false, true, false⟩ false tag2025 = some false ∧
    bauvereinigungAusgeschlossen ⟨true, false, false⟩ false tag2025 = some true ∧
    bauvereinigungAusgeschlossen ⟨false, false, true⟩ false tag2025 = some true := by decide +kernel

/-- Wer am Tag der Einbringung 35 wird, zählt nicht mehr zur Jungfamilie. -/
theorem jungfamilie_grenze :
    jungfamilie [⟨1990, 3, 2⟩, ⟨2015, 1, 1⟩] tag2025 = some true ∧
    jungfamilie [⟨1990, 3, 1⟩, ⟨2015, 1, 1⟩] tag2025 = some false ∧
    jungfamilie [] tag2025 = none ∧ jungfamilie [⟨2025, 3, 2⟩] tag2025 = none ∧
    jungfamilie [tag2025] tag2025 = some true ∧ jungfamilie [⟨2000, 1, 1⟩] fassungAb = some true := by decide +kernel

/-- Vor dem 1. September 2024 antwortet das Modell nicht. -/
theorem vor_fassung :
    musterEwr.gleichgestellt ⟨2024, 8, 31⟩ = none ∧ musterEwr.gleichgestellt ⟨2024, 9, 1⟩ = some .ja ∧
    jungfamilie [⟨2000, 1, 1⟩] ⟨2024, 8, 31⟩ = none := by decide +kernel

end AustrianLawLean.TirWFG.Gleichstellung
