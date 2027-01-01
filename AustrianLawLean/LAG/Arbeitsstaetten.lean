import AustrianLawLean.ASchG.Nichtraucherschutz
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landarbeitsgesetz 2021: Arbeitsstätten, Sanitär- und Sozialräume, Unterkünfte, Rauchen (§§ 202 bis 216 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 202 (`NOR40232821`), § 203 (`NOR40232822`), § 204 (`NOR40232823`), § 205 (`NOR40232824`), § 206 (`NOR40232825`), § 207 (`NOR40232826`), § 208 (`NOR40232827`), § 209 (`NOR40232828`), § 210 (`NOR40232829`), § 211 (`NOR40232830`), § 212 (`NOR40232831`), § 213 (`NOR40232832`), § 214 (`NOR40232833`), § 215 (`NOR40232834`), § 216 (`NOR40232835`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1).

Zitate:
* **§ 202 Abs 2:** „Auf Felder, Wälder und sonstige Flächen, die zu einem land- und forstwirtschaftlichen Betrieb gehören, aber außerhalb seiner verbauten Fläche liegen, sowie sonstige auswärtige Arbeitsstellen, sind die Abs. 3 bis 7 und die §§ 203 bis 209, § 210 Abs. 2 bis 5, § 211, § 212 und § 215 nicht anzuwenden.“
* **§ 212 Abs 4:** „… sind geeignete Bereitschaftsräume zur Verfügung zu stellen, wenn 1. sie sich während der Zeiten der Arbeitsbereitschaft nicht in Aufenthaltsräumen oder anderen geeigneten Räumen aufhalten dürfen oder die Räume nicht vorhanden sind oder zur Verfügung stehen, 2. Gesundheits- oder Sicherheitsgründe die Einrichtung von Bereitschaftsräumen erfordern.“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. RIS (Justiz), Rechtssätze zu „LAG §N“ für §§ 185 bis 255, abgerufen am 2027-01-01: keine Treffer. VwGH, VfGH, „LArbO“-Normzitate und Materialien nicht durchgesehen.

## Spannungen

* **Art:** Lücke. **Wortlaut:** § 212 Abs 4 zählt Z 1 und Z 2 ohne Bindewort auf. **Modell:** beide erfüllt ja, keine nein, genau eine offen.
* **Art:** Widerspruch. **Wortlaut:** § 210 Abs 3 Satz 5 verlangt eine in Erster Hilfe ausgebildete Person „In jeder exponiert gelegenen und besonders gefährdeten Arbeitsstätte oder auswärtigen Arbeitsstelle“; § 202 Abs 2 nimmt auswärtige Arbeitsstellen von § 210 Abs 2 bis 5 aus. **Modell:** in der Arbeitsstätte ja, auswärts offen.

## Vergleich mit anderen Gesetzen

§ 215 gleicht § 30 ASchG (`ASchG.Nichtraucherschutz`), ist aber nach § 202 Abs 2 auf Feld und Wald nicht anzuwenden. **Abweichend:** § 211 Abs 4 Z 1 und Abs 5 Satz 1 verlangen Umkleideräume schon bei besonderer Kleidung und Waschräume samt Umkleide ab mehr als zwölf (ASchG § 27 Abs 4 Z 1: Umkleide nur ab mehr als zwölf mit besonderer Kleidung); § 211 Abs 6 (Spind) steht nicht im ASchG; § 212 Abs 4 verbindet die Z 1 und 2 nicht, § 28 Abs 3 ASchG mit „und“.

## Nicht modelliert

* `@nicht-modelliert 20011524/p202/abs1: Begriff Arbeitsstätte`
* `@nicht-modelliert 20011524/p202/abs3-7: Einrichtungs- und Ausstattungspflichten ohne Zahl`
* `@nicht-modelliert 20011524/p203: Bau- und Gestaltungsanforderungen an Gebäude ohne Zahl`
* `@nicht-modelliert 20011524/p204: Anforderungen an Arbeitsräume ohne Zahl`
* `@nicht-modelliert 20011524/p205: Anforderungen an sonstige Betriebsräume`
* `@nicht-modelliert 20011524/p206: Anforderungen an Arbeitsstätten im Freien`
* `@nicht-modelliert 20011524/p207: Fluchtwege und Notausgänge, Anforderungen ohne Zahl`
* `@nicht-modelliert 20011524/p208/abs1: Verkehrsregeln mit betrieblicher Abweichung`
* `@nicht-modelliert 20011524/p209: Brand- und Explosionsschutz, Vorkehrungen ohne Zahl`
* `@nicht-modelliert 20011524/p210/abs1-2: Vorkehrungen, Mittel und Kennzeichnung`
* `@nicht-modelliert 20011524/p210/abs3/satz1-4: Zahl und Ausbildung der Ersthelfer „ausreichend“`
* `@nicht-modelliert 20011524/p210/abs4-5: Sanitätsräume „wenn erforderlich“ und zu berücksichtigende Umstände`
* `@nicht-modelliert 20011524/p211/abs1: Waschgelegenheiten „ausreichend“`
* `@nicht-modelliert 20011524/p211/abs2/satz1: Toiletten in ausreichender Anzahl`
* `@nicht-modelliert 20011524/p211/abs2/satz3: Waschgelegenheit in der Nähe`
* `@nicht-modelliert 20011524/p211/abs3: Kleiderkasten für jede Person, ohne Bedingung`
* `@nicht-modelliert 20011524/p211/abs5/satz3: Lage der Waschräume`
* `@nicht-modelliert 20011524/p211/abs6: Spind für Beschäftigte, die nicht in zumutbarer Entfernung wohnen, ohne Zahl`
* `@nicht-modelliert 20011524/p211/abs7-8: Ausstattung und Trinkwasser`
* `@nicht-modelliert 20011524/p212/abs3: Sitzgelegenheiten und Wärmen von Speisen`
* `@nicht-modelliert 20011524/p212/abs5-7: Erreichbarkeit, gemeinsame Räume und Ausstattung`
* `@nicht-modelliert 20011524/p213/abs1/satz2: Ausstattung der Wohnräume`
* `@nicht-modelliert 20011524/p213/abs2-3: Unterkünfte an entlegenen Stellen und Erste Hilfe, Verweis auf § 210`
* `@nicht-modelliert 20011524/p213/abs4/satz1: hygienisch einwandfreier Zustand`
* `@nicht-modelliert 20011524/p213/abs5: Kennzeichnung von Wasser`
* `@nicht-modelliert 20011524/p214/abs1: Anforderungen an Werk- und Dienstwohnungen ohne Zahl`
* `@nicht-modelliert 20011524/p214/abs2/satz1: Einrichtung für Ledige`
* `@nicht-modelliert 20011524/p214/abs3/satz1: „ausreichende“ Größe`
* `@nicht-modelliert 20011524/p214/abs4-6: Bescheidbefugnisse, Anhörung und Kennzeichnung`
* `@nicht-modelliert 20011524/p215/abs1: Schutzpflicht, soweit nach der Art des Betriebes möglich, gleich § 30 Abs 1 ASchG`
* `@nicht-modelliert 20011524/p216: Verordnungsermächtigung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 202 bis 216 LAG (Arbeitsstätten, Sanitär- und Sozialräume, Unterkünfte, Rauchen) | `lag_feld_und_wald`, `lag_umkleide_ab_einer`, `lag_aufenthalt_bereitschaft`

namespace AustrianLawLean.LAG.Arbeitsstaetten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Der Ort, an dem gearbeitet wird. -/
inductive Ort where
  | gebaeude
  | imFreienAmBetriebsgelaende
  /-- Feld, Wald oder sonstige Fläche außerhalb der verbauten Fläche, auswärtige Arbeitsstelle. -/
  | feldWaldOderAuswaerts
  deriving DecidableEq, Repr

/-- Die Regelgruppen, die § 202 Abs 2 nennt oder nicht nennt. -/
inductive Regel where
  /-- § 202 Abs 3 bis 7 und §§ 203 bis 209. -/
  | einrichtungUndBau
  /-- § 210 Abs 1: Vorkehrungen für Erste Hilfe. -/
  | ersteHilfeGrundsatz
  /-- § 210 Abs 2 bis 5. -/
  | ersteHilfeAusstattung
  /-- § 211 und § 212: Sanitär- und Sozialräume. -/
  | sanitaerSozial
  /-- § 213 und § 214: Unterkünfte und Wohnungen. -/
  | wohnen
  /-- § 215: Nichtraucherschutz. -/
  | rauchen
  deriving DecidableEq, Repr

/-- § 202 Abs 2: Gilt die Regelgruppe an diesem Ort? Auf Feldern, Wäldern und auswärtigen Stellen bleiben nur Erste-Hilfe-Grundsatz und Unterkünfte.
    @key 20011524/p202/abs2 -/
def gilt (ort : Ort) (r : Regel) : Bool :=
  ort != .feldWaldOderAuswaerts || r == .ersteHilfeGrundsatz || r == .wohnen

/-- § 208 Abs 2: Verbietet der Absatz, jemanden ein motorisch angetriebenes Fahrzeug lenken zu lassen? In der Arbeitsstätte ja, solange Eignung und Ausbildung nicht beide nachgewiesen sind. Auf Feld und Wald ist der Absatz nicht anzuwenden (§ 202 Abs 2); andere Vorschriften, etwa über den Führerschein, sind nicht gerechnet.
    @key 20011524/p208/abs2 -/
def lenkenNach208Verboten (ort : Ort) (eignungNachgewiesen ausbildungNachgewiesen : Bool) : Bool :=
  gilt ort .einrichtungUndBau && !(eignungNachgewiesen && ausbildungNachgewiesen)

-- Gleichwertiger Mutant: `.ersteHilfeAusstattung` gegen `.sanitaerSozial`; `gilt` behandelt beide an jedem Ort gleich.
/-- § 210 Abs 3 Satz 5: Muss eine in Erster Hilfe ausgebildete Person tätig sein? Ja in jeder exponiert gelegenen und besonders gefährdeten Arbeitsstätte; auswärts offen (siehe Spannungen); sonst richtet sich die Zahl nach Anwesenden und Gefahr (offen).
    @key 20011524/p210/abs3/satz5 -/
def ausgebildeterErsthelferNoetig (ort : Ort) (exponiertGelegen besondersGefaehrdet : Bool) : Wertung :=
  if gilt ort .ersteHilfeAusstattung && exponiertGelegen && besondersGefaehrdet then .ja else .offen

/-! Die folgenden Funktionen zu §§ 211 und 212 gelten für Arbeitsstätten in Gebäuden und am Betriebsgelände, nicht für Feld, Wald und auswärtige Stellen (`gilt`, § 202 Abs 2). -/

/-- § 211 Abs 5 Satz 1: Müssen Wasch- und Umkleideräume vorhanden sein? Bei regelmäßig mehr als zwölf Beschäftigten ja.
    @key 20011524/p211/abs5/satz1 -/
def waschraeumeNoetig (regelmaessigBeschaeftigt : Nat) : Wertung := if 12 < regelmaessigBeschaeftigt then .ja else .offen

/-- § 211 Abs 4 und Abs 5 Satz 1: Ist ein Umkleideraum nötig? Bei besonderer Arbeits- oder Schutzkleidung (gleich wie viele), aus hygienischen, gesundheitlichen oder sittlichen Gründen oder bei regelmäßig mehr als zwölf Beschäftigten.
    @key 20011524/p211/abs4 -/
def umkleideraumNoetig (besondereKleidung hygieneGesundheitSitte : Bool) (regelmaessigBeschaeftigt : Nat) : Wertung :=
  if besondereKleidung || hygieneGesundheitSitte || 12 < regelmaessigBeschaeftigt then .ja else .offen

/-- § 211 Abs 2 Satz 2 und Abs 5 Satz 2: Getrennte Toiletten, Waschgelegenheiten und Umkleideräume bei mindestens fünf Arbeitnehmerinnen und fünf Arbeitnehmern; sonst genügt bei Waschgelegenheiten und Umkleideräumen die getrennte Nutzung, für Toiletten sagt Abs 2 nichts.
    @key 20011524/p211/abs2/satz2
    @key 20011524/p211/abs5/satz2 -/
def getrennteEinrichtungen (arbeitnehmerinnen arbeitnehmer : Nat) : Bool := 5 ≤ arbeitnehmerinnen && 5 ≤ arbeitnehmer

/-- § 212 Abs 1 und 2: Ist ein Aufenthaltsraum nötig? Nicht in gleichwertigen Büroräumen; sonst bei Sicherheits- oder Gesundheitsgründen oder regelmäßig mehr als zwölf Beschäftigten.
    @key 20011524/p212/abs1
    @key 20011524/p212/abs2 -/
def aufenthaltsraumNoetig (gleichwertigerBueroraum sicherheitsOderGesundheitsgruende : Bool) (regelmaessigBeschaeftigt : Nat) : Wertung :=
  if gleichwertigerBueroraum then .nein
  else if sicherheitsOderGesundheitsgruende || 12 < regelmaessigBeschaeftigt then .ja else .offen

/-- § 212 Abs 4: Bereitschaftsraum bei regelmäßiger und erheblicher Arbeitsbereitschaft. Der Text verbindet Z 1 (kein Aufenthalt in anderen Räumen) und Z 2 (Gesundheit, Sicherheit) nicht mit „und“ oder „oder“: beide ja, beide nicht nein, genau eine offen.
    @key 20011524/p212/abs4 -/
def bereitschaftsraumNoetig (vielBereitschaft andereRaeumeNichtNutzbar gesundheitsOderSicherheitsgruende : Bool) : Wertung :=
  if !vielBereitschaft then .nein
  else if andereRaeumeNichtNutzbar && gesundheitsOderSicherheitsgruende then .ja
  else if !andereRaeumeNichtNutzbar && !gesundheitsOderSicherheitsgruende then .nein
  else .offen

/-- § 213 Abs 6: Ist es ein Wohnraum im Sinne des Abs 1? Räume zum Wohnen oder Nächtigen, nicht Werk- und Dienstwohnungen (§ 214).
    @key 20011524/p213/abs1/satz1
    @key 20011524/p213/abs6 -/
def wohnraumNach213 (zumWohnenOderNaechtigen werkOderDienstwohnung : Bool) : Bool := zumWohnenOderNaechtigen && !werkOderDienstwohnung

/-- Vorschriften, von denen der Kollektivvertrag für Waldarbeits-Unterkünfte abweichen darf. -/
inductive Unterkunftsregel where
  | kleiderkaesten211Abs3
  | einrichtung214Abs2
  | andere
  deriving DecidableEq, Repr

/-- § 213 Abs 4 Satz 2: Darf der Kollektivvertrag für Unterkünfte zur Nächtigung bei Waldarbeiten abweichen? Nur von §§ 211 Abs 3 und 214 Abs 2; für andere Vorschriften sagt der Satz nichts.
    @key 20011524/p213/abs4/satz2 -/
def kvAbweichungMoeglich (waldarbeit : Bool) (r : Unterkunftsregel) : Wertung :=
  if waldarbeit && r != .andere then .ja else .offen

/-- § 214 Abs 3 Satz 2: Genügt der Luftraum eines Wohnraums in einer Familienwohnung? Mindestens 10 m³ auf jede Person.
    @key 20011524/p214/abs3/satz2 -/
def luftraumGenuegt (kubikmeter personen : Nat) : Bool := 10 * personen ≤ kubikmeter

/-- § 214 Abs 2 Satz 2: Für wie viele in einem Raum Untergebrachte braucht es eigene versperrbare Schränke? Für jede, wenn es mehr als eine ist.
    @key 20011524/p214/abs2/satz2 -/
def schraenkeNoetig (personenImRaum : Nat) : Nat := if 1 < personenImRaum then personenImRaum else 0

/-- § 215 Abs 3: Zulässiger Raucherraum (gleich wie § 30 Abs 3 ASchG).
    @key 20011524/p215/abs3/satz1
    @key 20011524/p215/abs3/satz2 -/
def raucherraumOk (r : ASchG.Nichtraucherschutz.Raum) (eingerichtet : Bool) (genugRaeume rauchBleibtDrin umgehung : Wertung) : Wertung :=
  ASchG.Nichtraucherschutz.raucherraumOk r eingerichtet genugRaeume rauchBleibtDrin umgehung

-- Gleichwertiger Mutant: `.rauchen` gegen `.einrichtungUndBau`; `gilt` behandelt beide an jedem Ort gleich.
/-- § 215 Abs 1, 2 und 4: Rauchverbot (gleich wie § 30 ASchG), aber nur dort, wo § 202 Abs 2 die Regel nicht ausnimmt: auf Feld und Wald gilt § 215 nicht (offen).
    @key 20011524/p215/abs2
    @key 20011524/p215/abs4 -/
def rauchenVerboten (ort : Ort) (e : ASchG.Nichtraucherschutz.Erzeugnis) (nichtraucher : Nat) (raucherraum : Wertung) : Wertung :=
  if !gilt ort .rauchen then .offen else ASchG.Nichtraucherschutz.rauchenVerboten e (ort == .gebaeude) nichtraucher raucherraum

/-! ## Sätze -/

/-- Befund (§ 202 Abs 2): Auf dem Feld gelten weder Sanitär- noch Aufenthaltsraumregeln noch § 215, der Grundsatz der Ersten Hilfe und die Unterkünfte aber schon. -/
theorem lag_feld_und_wald :
    gilt .feldWaldOderAuswaerts .sanitaerSozial = false ∧ gilt .feldWaldOderAuswaerts .rauchen = false ∧
    gilt .feldWaldOderAuswaerts .einrichtungUndBau = false ∧ gilt .feldWaldOderAuswaerts .ersteHilfeAusstattung = false ∧
    gilt .feldWaldOderAuswaerts .ersteHilfeGrundsatz = true ∧ gilt .feldWaldOderAuswaerts .wohnen = true ∧
    gilt .gebaeude .sanitaerSozial = true ∧ gilt .imFreienAmBetriebsgelaende .rauchen = true := by decide

/-- Befund (§ 211 gegen § 27 ASchG): Schutzkleidung allein verlangt in der Landwirtschaft einen Umkleideraum, auch bei einer Person; das ASchG verlangt ihn wegen der Kleidung nur ab mehr als zwölf. -/
theorem lag_umkleide_ab_einer :
    umkleideraumNoetig true false 1 = .ja ∧ umkleideraumNoetig false false 12 = .offen ∧ umkleideraumNoetig false false 13 = .ja ∧
    umkleideraumNoetig false true 1 = .ja ∧ waschraeumeNoetig 12 = .offen ∧ waschraeumeNoetig 13 = .ja := by decide

/-- Befund: Geschlechtertrennung ab fünf und fünf. -/
theorem lag_trennung_ab_fuenf :
    getrennteEinrichtungen 5 5 = true ∧ getrennteEinrichtungen 4 5 = false ∧ getrennteEinrichtungen 5 4 = false := by decide

/-- Befund: Aufenthalts- und Bereitschaftsraum. -/
theorem lag_aufenthalt_bereitschaft :
    aufenthaltsraumNoetig false false 13 = .ja ∧ aufenthaltsraumNoetig false false 12 = .offen ∧
    aufenthaltsraumNoetig false true 1 = .ja ∧ aufenthaltsraumNoetig true true 100 = .nein ∧
    bereitschaftsraumNoetig true true true = .ja ∧ bereitschaftsraumNoetig true true false = .offen ∧
    bereitschaftsraumNoetig true false true = .offen ∧ bereitschaftsraumNoetig true false false = .nein ∧
    bereitschaftsraumNoetig false true true = .nein := by decide

/-- Befund: Luftraum, Schränke, Wohnraum, Fahrzeuge, Erste Hilfe und Rauchen. -/
theorem lag_unterkunft_beispiele :
    luftraumGenuegt 30 3 = true ∧ luftraumGenuegt 29 3 = false ∧ schraenkeNoetig 1 = 0 ∧ schraenkeNoetig 2 = 2 ∧
    wohnraumNach213 true false = true ∧ wohnraumNach213 true true = false ∧ wohnraumNach213 false false = false ∧
    kvAbweichungMoeglich true .kleiderkaesten211Abs3 = .ja ∧ kvAbweichungMoeglich true .einrichtung214Abs2 = .ja ∧
    kvAbweichungMoeglich true .andere = .offen ∧ kvAbweichungMoeglich false .einrichtung214Abs2 = .offen ∧
    lenkenNach208Verboten .gebaeude true false = true ∧ lenkenNach208Verboten .imFreienAmBetriebsgelaende false true = true ∧
    lenkenNach208Verboten .gebaeude true true = false ∧ lenkenNach208Verboten .feldWaldOderAuswaerts false false = false ∧
    ausgebildeterErsthelferNoetig .gebaeude true true = .ja ∧ ausgebildeterErsthelferNoetig .gebaeude true false = .offen ∧
    ausgebildeterErsthelferNoetig .gebaeude false true = .offen ∧ ausgebildeterErsthelferNoetig .feldWaldOderAuswaerts true true = .offen ∧
    rauchenVerboten .gebaeude .zigarette 1 .nein = .ja ∧ rauchenVerboten .feldWaldOderAuswaerts .zigarette 1 .nein = .offen ∧
    raucherraumOk .anderer true .ja .ja .nein = .ja := by decide

end AustrianLawLean.LAG.Arbeitsstaetten
