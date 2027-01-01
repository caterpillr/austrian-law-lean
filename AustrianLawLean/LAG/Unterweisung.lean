import AustrianLawLean.ASchG.Arbeitnehmerpflichten
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landarbeitsgesetz 2021: Information, Unterweisung, Arbeitnehmerpflichten, Unfälle und Instandhaltung (§§ 195 bis 201 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 195 (`NOR40232814`), § 196 (`NOR40232815`), § 197 (`NOR40232816`), § 198 (`NOR40232817`), § 199 (`NOR40232818`), § 200 (`NOR40232819`), § 201 (`NOR40232820`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Strafen stehen in den Strafbestimmungen des Gesetzes und sind nicht gerechnet.

Zitate:
* **§ 199 Abs 1 Z 3:** „über alle Ereignisse, die beinahe zu einem tödlichen oder schweren Arbeitsunfall geführt hätten und die gemäß § 198 Abs. 5 gemeldet wurden.“
* **§ 199 Abs 2:** „Diese Aufzeichnungen sind mindestens fünf Jahre aufzubewahren.“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. RIS (Justiz), Rechtssätze zu „LAG §N“ für §§ 185 bis 255, abgerufen am 2027-01-01: keine Treffer. VwGH, VfGH, „LArbO“-Normzitate und Materialien nicht durchgesehen.

## Spannungen

* **Art:** Wortlaut. **Wortlaut:** § 199 Abs 1 Z 2 spricht von „mehr als drei Kalendertagen“, ohne den Unfalltag zu erwähnen. **Modell:** genau drei Tage offen, wie `ASchG.Arbeitnehmerpflichten.aufzeichnen`.

## Vergleich mit anderen Gesetzen

§ 197 Abs 2 zählt dieselben Anlässe wie § 14 Abs 2 ASchG auf; § 198 gleicht § 15 ASchG (`ASchG.Arbeitnehmerpflichten.verstoss`). Die sofortige Meldung tödlicher und schwerer Unfälle steht auch in § 98 Abs 1 ASchG. **Abweichend von § 16 ASchG:** § 199 Abs 1 Z 3 verlangt auch Aufzeichnungen über bestimmte Beinaheunfälle (im ASchG 2017 aufgehoben).

## Nicht modelliert

* `@nicht-modelliert 20011524/p195/abs1/satz1: Informationspflicht ohne Bedingung`
* `@nicht-modelliert 20011524/p195/abs1/satz3-7: Zeitpunkt, Wiederholung, Form und Vergewissern, Pflichten ohne rechenbare Bedingung`
* `@nicht-modelliert 20011524/p195/abs2-4: Unterlagen und Information, „erforderlichenfalls“ und unverzüglich`
* `@nicht-modelliert 20011524/p195/abs5/satz2: Entfall der Einzelinformation der Frau nach Information des Betriebsrats, gleiche Struktur wie Satz 1`
* `@nicht-modelliert 20011524/p195/abs6: Informationsfolge aus dem Fehlen beider Vertretungen, Verweis auf § 194 Abs 7`
* `@nicht-modelliert 20011524/p196: Anhörung und Beteiligung ohne rechenbare Bedingung`
* `@nicht-modelliert 20011524/p197/abs1: Unterweisungspflicht während der Arbeitszeit, nachweislich`
* `@nicht-modelliert 20011524/p197/abs4-6: Wiederholung und Ausgestaltung, „erforderlichenfalls“`
* `@nicht-modelliert 20011524/p197/abs7/satz1: Anpassung an den Erfahrungsstand`
* `@nicht-modelliert 20011524/p197/abs7/satz3: Vergewisserungspflicht`
* `@nicht-modelliert 20011524/p198/abs1-2: allgemeine Mitwirkungs- und Benutzungspflichten, gleich § 15 Abs 1 und 2 ASchG`
* `@nicht-modelliert 20011524/p198/abs3/satz2: Benutzungspflicht`
* `@nicht-modelliert 20011524/p198/abs4-8: Rauschverbot, Meldungen, Hilfeleistung und Verantwortung, gleich § 15 Abs 4 bis 8 ASchG (`ASchG.Arbeitnehmerpflichten.verstoss`)`
* `@nicht-modelliert 20011524/p199/abs3/satz2: Berichtspflicht auf Verlangen`
* `@nicht-modelliert 20011524/p200: Instandhaltungs-, Reinigungs- und Prüfpflichten „in regelmäßigen Abständen“ ohne Zahl`
* `@nicht-modelliert 20011524/p201: Verordnungsermächtigung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 195 bis 201 LAG (Information, Unterweisung, Arbeitnehmerpflichten, Unfallaufzeichnungen) | `lag_beinaheunfall_aufzeichnen`, `lag_aufbewahrung_fuenf_jahre`

namespace AustrianLawLean.LAG.Unterweisung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- In welcher Sprache oder Form informiert und unterwiesen wird. -/
inductive Sprachform where
  | deutsch
  | muttersprache
  /-- Eine andere Form, die diese Person versteht. -/
  | sonstVerstaendlich
  | unverstaendlich
  deriving DecidableEq, Repr

/-- § 195 Abs 1 Satz 2 und § 197 Abs 7: Genügt die Sprache der Information und Unterweisung? Deutsch nur, wenn die Person es ausreichend kann; Muttersprache oder eine andere verständliche Form immer. Ob der Inhalt genügt, ist damit nicht gesagt.
    @key 20011524/p195/abs1/satz2
    @key 20011524/p197/abs7/satz2 -/
def spracheGenuegt (deutschAusreichend : Bool) : Sprachform → Bool
  | .deutsch => deutschAusreichend
  | .muttersprache | .sonstVerstaendlich => true
  | .unverstaendlich => false

/-- § 195 Abs 5 Satz 1: Darf die Information der Einzelnen entfallen? Wenn Sicherheitsvertrauenspersonen bestellt oder ein Betriebsrat errichtet sind, diese informiert wurden und das zur Gefahrenverhütung ausreicht.
    @key 20011524/p195/abs5/satz1 -/
def einzelinformationEntfaellt (vertretungVorhanden vertretungInformiert : Bool) (reichtAus : Wertung) : Wertung :=
  .und (.ofBool (vertretungVorhanden && vertretungInformiert)) reichtAus

/-- Anlass einer Unterweisung (§ 197 Abs 2 Z 1 bis 6, gleich wie § 14 Abs 2 ASchG). -/
inductive Anlass where
  | aufnahme
  | versetzungOderAufgabenbereich
  | arbeitsmittel
  | neueArbeitsstoffe
  | verfahren
  | unfallOderBeinaheunfall
  | anderes
  deriving DecidableEq, Repr

/-- § 197 Abs 2: Muss bei diesem Anlass unterwiesen werden? Nach Unfall oder Beinaheunfall nur, sofern dies zur Verhütung weiterer Unfälle nützlich erscheint; für andere Anlässe sagt Abs 2 nichts (Abs 4).
    @key 20011524/p197/abs2/satz1
    @key 20011524/p197/abs2/z1
    @key 20011524/p197/abs2/z2
    @key 20011524/p197/abs2/z3
    @key 20011524/p197/abs2/z4
    @key 20011524/p197/abs2/z5
    @key 20011524/p197/abs2/z6 -/
def unterweisungNoetig (a : Anlass) (nuetzlich : Wertung) : Wertung :=
  match a with
  | .aufnahme | .versetzungOderAufgabenbereich | .arbeitsmittel | .neueArbeitsstoffe | .verfahren => .ja
  | .unfallOderBeinaheunfall => nuetzlich
  | .anderes => .offen

/-- § 197 Abs 3: Genügt die Unterweisung Jugendlicher? Vor der Arbeitsaufnahme und über Gefahren, Maßnahmen, Einrichtungen und deren Benützung (`inhaltVollstaendig`); in den Fällen des § 181 Abs 8 auch die gesetzliche Vertretung.
    @key 20011524/p197/abs3/satz1
    @key 20011524/p197/abs3/satz2 -/
def jugendUnterweisungGenuegt (vorArbeitsaufnahme fall181Abs8 vertretungUnterwiesen : Bool) (inhaltVollstaendig : Wertung) : Wertung :=
  .und (.ofBool (vorArbeitsaufnahme && (!fall181Abs8 || vertretungUnterwiesen))) inhaltVollstaendig

/-- § 198 Abs 3: Schutzeinrichtung entfernen oder abschalten ist erlaubt, soweit aus arbeitstechnischen Gründen unbedingt notwendig (wie § 15 Abs 3 ASchG, `ASchG.Arbeitnehmerpflichten.verstoss`).
    @key 20011524/p198/abs3/satz1 -/
def verstoss (v : ASchG.Arbeitnehmerpflichten.Verhalten) : Bool := ASchG.Arbeitnehmerpflichten.verstoss v

/-- Was passiert ist, für die Aufzeichnung nach § 199 Abs 1. -/
inductive Ereignis where
  | tod
  /-- Verletzung; Kalendertage Arbeitsausfall. -/
  | verletzung (tage : Nat)
  /-- Beinaheunfall. `haetteTodOderSchwer`: er hätte beinahe zu einem tödlichen oder schweren Unfall geführt; `gemeldet`: nach § 198 Abs 5. -/
  | beinahe (haetteTodOderSchwer : Wertung) (gemeldet : Bool)
  deriving DecidableEq, Repr

/-- § 199 Abs 1: Muss aufgezeichnet werden? Genau drei Tage bleiben offen, weil nicht gesagt ist, ob der Unfalltag zählt. Anders als § 16 ASchG zählen auch gemeldete Beinaheunfälle mit Lebens- oder schwerer Gefahr.
    @key 20011524/p199/abs1/satz1
    @key 20011524/p199/abs1/z1
    @key 20011524/p199/abs1/z2
    @key 20011524/p199/abs1/z3 -/
def aufzeichnen : Ereignis → Wertung
  | .tod => .ja
  | .verletzung tage => if 3 < tage then .ja else if tage = 3 then .offen else .nein
  | .beinahe schwer gemeldet => .und schwer (.ofBool gemeldet)

/-- § 199 Abs 2: Mindestens fünf Jahre aufheben: bis zum Tag vor dem fünften Jahrestag ja, am Jahrestag offen, danach aus diesem Absatz nein; vor der Aufzeichnung offen.
    @key 20011524/p199/abs2 -/
def nochAufheben (aufzeichnung heute : Datum) : Wertung :=
  if Datum.lt heute aufzeichnung then .offen
  else if Datum.lt heute (aufzeichnung.plusJahre 5) then .ja
  else if Datum.le heute (aufzeichnung.plusJahre 5) then .offen else .nein

/-- § 199 Abs 3 Satz 1: Sind tödliche und schwere Unfälle unverzüglich der Land- und Forstwirtschaftsinspektion zu melden? Außer es ergeht eine Meldung an die Sicherheitsbehörden (ebenso § 98 Abs 1 ASchG).
    @key 20011524/p199/abs3/satz1 -/
def unfallZuMelden (toedlichOderSchwer sicherheitsbehoerdeInformiert : Bool) : Bool := toedlichOderSchwer && !sicherheitsbehoerdeInformiert

/-! ## Sätze -/

/-- Befund (gegen § 16 ASchG): Ein gemeldeter Beinaheunfall mit Lebensgefahr ist in der Landwirtschaft aufzuzeichnen; das ASchG verlangt es nicht mehr. -/
theorem lag_beinaheunfall_aufzeichnen :
    aufzeichnen (.beinahe .ja true) = .ja ∧ aufzeichnen (.beinahe .ja false) = .nein ∧ aufzeichnen (.beinahe .nein true) = .nein ∧
    aufzeichnen (.beinahe .offen true) = .offen ∧ ASchG.Arbeitnehmerpflichten.aufzeichnen .beinahe = .nein := by decide

/-- Befund: Ab dem vierten Kalendertag Ausfall und bei Tod; genau drei Tage offen. -/
theorem lag_unfall_aufzeichnen_tage :
    aufzeichnen .tod = .ja ∧ aufzeichnen (.verletzung 2) = .nein ∧ aufzeichnen (.verletzung 3) = .offen ∧ aufzeichnen (.verletzung 4) = .ja := by decide

/-- Befund (§ 199 Abs 2): Fünf Jahre ab der Aufzeichnung. -/
theorem lag_aufbewahrung_fuenf_jahre :
    nochAufheben ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧ nochAufheben ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    nochAufheben ⟨2027, 3, 1⟩ ⟨2032, 2, 29⟩ = .ja ∧ nochAufheben ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ = .offen ∧
    nochAufheben ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ = .nein := by decide +kernel

/-- Befund: Unterweisung bei Anlass, Jugendlichen, Unfallmeldung und Schutzeinrichtung. -/
theorem lag_unterweisung_beispiele :
    unterweisungNoetig .aufnahme .nein = .ja ∧ unterweisungNoetig .versetzungOderAufgabenbereich .nein = .ja ∧
    unterweisungNoetig .arbeitsmittel .nein = .ja ∧ unterweisungNoetig .neueArbeitsstoffe .nein = .ja ∧
    unterweisungNoetig .verfahren .nein = .ja ∧ unterweisungNoetig .unfallOderBeinaheunfall .nein = .nein ∧
    unterweisungNoetig .unfallOderBeinaheunfall .ja = .ja ∧ unterweisungNoetig .anderes .ja = .offen ∧
    jugendUnterweisungGenuegt true false false .ja = .ja ∧ jugendUnterweisungGenuegt true true false .ja = .nein ∧
    jugendUnterweisungGenuegt true true true .ja = .ja ∧ jugendUnterweisungGenuegt false false true .ja = .nein ∧
    jugendUnterweisungGenuegt true false false .offen = .offen ∧
    spracheGenuegt true .deutsch = true ∧ spracheGenuegt false .deutsch = false ∧ spracheGenuegt false .muttersprache = true ∧
    spracheGenuegt false .sonstVerstaendlich = true ∧ spracheGenuegt true .unverstaendlich = false ∧
    einzelinformationEntfaellt true true .ja = .ja ∧ einzelinformationEntfaellt true false .ja = .nein ∧
    einzelinformationEntfaellt false true .ja = .nein ∧ einzelinformationEntfaellt true true .offen = .offen ∧
    unfallZuMelden true false = true ∧ unfallZuMelden true true = false ∧ unfallZuMelden false false = false ∧
    verstoss (.schutzeinrichtungEntfernen true) = false ∧ verstoss (.schutzeinrichtungEntfernen false) = true := by decide

end AustrianLawLean.LAG.Unterweisung
