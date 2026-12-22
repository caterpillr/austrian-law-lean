import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WGG.AnerkennungAufbau

/-!
# Grundsätze der Geschäftsführung und Fixpreisband (§ 23 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 23 (`NOR40177548`).

Zitate:
* **§ 23 WGG:**
  * § 23 Abs 1: „Geschäftsführung und Verwaltung einer gemeinnützigen Bauvereinigung müssen den Grundsätzen der Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit entsprechen.“
  * § 23 Abs 1a: „Nach den Grundsätzen des Abs. 1 hat die Bauvereinigung insbesondere auch die nachträgliche Verpflichtung, entsprechend der Entwicklung auf dem Kapitalmarkt angemessene Darlehenskonditionen (§ 14 Abs. 1 Z 2) zu vereinbaren.“
  * § 23 Abs 2: „Die Rechnungslegung gemeinnütziger Bauvereinigungen hat unabhängig von deren Größe und Rechtsform grundsätzlich in Anwendung der Bestimmungen des Unternehmensgesetzbuches und des § 260 des Aktiengesetzes in der Fassung des Artikels III des 2. WÄG und unter Bedachtnahme auf den gesetzlich festgelegten Geschäftskreis (§ 7) zu erfolgen.“
  * § 23 Abs 3: „Der Bundesminister für wirtschaftliche Angelegenheiten kann durch Verordnung Richtlinien erlassen, die unter Berücksichtigung branchenüblicher Verhältnisse Regelungen zur Sicherung einer ordnungsgemäßen Geschäftsführung und Geschäftsgebarung zu enthalten haben.“
  * § 23 Abs 4: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft hat im Einvernehmen mit dem Bundesminister für Justiz unter Berücksichtigung der gesetzlichen Rücklage gemäß § 10 Abs. 6 die nähere Gliederung der Bilanz und der Gewinn- und Verlustrechnung unter Anwendung der §§ 224 und 231 UGB nach Maßgabe des Abs. 2 und entsprechend verbindliche Formblätter durch Verordnung festzulegen.“
  * § 23 Abs 4a: „Der Bundesminister für wirtschaftliche Angelegenheiten kann durch Verordnung Richtlinien erlassen, die auf der Grundlage des § 15a nähere Bestimmungen über die Berechnung des Fixpreises, insbesondere auch über die Höhe des Pauschalsatzes zur Risikoabgeltung, der sich nach den Kosten einer Bankgarantie zur Sicherstellung der Ansprüche des Wohnungseigentumsbewerbers zu richten hat, sowie über die Vereinbarkeit des Fixpreises mit den Grundsätzen des Abs. 1 im Hinblick auf die Sicherung einer ordnungsgemäßen Geschäftsführung und Geschäftsgebarung zu enthalten haben.“
  * § 23 Abs 4b Satz 1: „Der Fixpreis nach § 15a ist innerhalb einer Bandbreite zu ermitteln.“
  * § 23 Abs 4b Satz 2: „Die Untergrenze dieser Bandbreite bemisst sich nach den Kosten des Grunderwerbs, zuzüglich einer Abgeltung für notwendige und nützliche Aufwendungen und der Finanzierungskosten, und den Baukosten gemäß § 13 Abs. 2, ihre Obergrenze nach den Grund- und Baukosten sowie den Rücklagen gemäß § 13 Abs. 1 zuzüglich eines Pauschalsatzes zur Risikoabgeltung.“
  * § 23 Abs 4c Satz 1: „Der nach § 15d zu ermittelnde Fixpreis ist ausgehend vom Substanzwert, unter Bedachtnahme auf den Verkehrswert im Zeitpunkt des Anbots der Fixpreisvereinbarung, oder ausgehend von § 15a (§ 23 Abs. 4b), unter Bedachtnahme auf eine jeweils sachgerechte und angemessene Absetzung für Abschreibung und eine Wertsicherung zu berechnen.“
  * § 23 Abs 4c Satz 2: „In der Ermittlung des Barkaufpreises sind in der Vereinbarung insbesondere die anteilige Übernahme aller Verpflichtungen der Bauvereinigung (§15b Abs. 1 lit. c) und die Einmalbeträge (§ 17), zu berücksichtigen.“
  * § 23 Abs 4c Satz 3: „Der Fixpreis muss mindestens dem Buchwert entsprechen und in ihm muss jedenfalls die Summe aus nachfolgenden Kosten Deckung finden:“
  * § 23 Abs 4c lit a: „die anteiligen Verpflichtungen der Bauvereinigung,“
  * § 23 Abs 4c lit b: „die anteilig von ihr eingesetzten Eigenmittel,“
  * § 23 Abs 4c lit c: „die von der Bauvereinigung zu leistenden Beträge bei einer erforderlichen Berichtigung des Vorsteuerabzugs,“
  * § 23 Abs 4c lit d: „die anteiligen Kosten der Wohnungseigentumsbegründung, der Verwertung und der Information der Mieter und sonstigen Nutzungsberechtigten, wie im Besonderen über förderungsrechtliche Auswirkungen.“
  * § 23 Abs 4c lit e: „bei bereits bestehendem Wohnungseigentum die anteilige Höhe der Rücklage gemäß § 31 WEG 2002“
  * § 23 Abs 4d Satz 1: „Die Bauvereinigung ist verpflichtet, in Zweifelsfällen – insbesondere bei einem unwirtschaftlich hohen energetischen Sanierungsbedarf (§ 14a Abs. 2 Z 5) – in einer unternehmensinternen Kalkulation die Kosten einer umfassenden Sanierung den Kosten eines Abbruchs samt den Kosten der Errichtung einer Baulichkeit in räumlicher Nähe (§ 2 Z 1) gegenüber zu stellen.“
  * § 23 Abs 4d Satz 2: „Die Sinnhaftigkeit einer umfassenden Sanierung trotz unwirtschaftlich hoher Sanierungskosten ist zu begründen.“
  * § 23 Abs 4e: „Die Bauvereinigung ist verpflichtet, im Fall umfassender Sanierungen unternehmensintern die wirtschaftliche Zweckmäßigkeit von Nachverdichtungen gem. § 13 Abs. 7, einschließlich deren technischer Machbarkeit, zu prüfen.“
  * § 23 Abs 5: „Vor Erlassung einer Verordnung gemäß Abs. 3 und 4a ist auch jeder Revisionsverband im Sinne des § 5 Abs. 1 anzuhören.“

**§ 39 Abs 30 WGG** (`NOR40268886`):
* § 39 Abs 30: „§ 23 Abs. 4c ist im Hinblick auf eine Fixpreisermittlung ausgehend von § 15a (§ 23 Abs. 4b) anzuwenden, wenn“
* § 39 Abs 30 lit a: „der Fixpreis aus Anlass der erstmaligen Überlassung der Baulichkeit ermittelt und vereinbart wird, andernfalls die Bauvereinigung den Fixpreis zwar nach § 15a (§ 23 Abs. 4b) auf der Grundlage der Endabrechnung der gesamten Herstellungskosten, jedoch ohne einen Pauschalsatz für die Risikoabgeltung, berechnen kann,“
* § 39 Abs 30 lit b: „in den Fällen des § 15c lit. b die Bauvereinigung ein verbindliches Anbot vor Ablauf einer insgesamt zwanzigjährigen Nutzungsdauer gelegt hat.“

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §23“ (8 Treffer, alle gelesen). VwGH und VfGH nicht abgefragt.

Gerechnet:
* OGH **RS0125920** (`ECLI:AT:OGH0002:2010:RS0125920`, 5Ob22/10m; 5Ob67/11f; 5Ob50/19t; 5Ob165/23k; 2024-07-11): »Jedenfalls wenn eine förderungsrechtliche Zinssatzbegrenzung kraft ausdrücklicher gesetzlicher Anordnung nicht anwendbar ist, erfolgt die Prüfung der Angemessenheit der Verzinsung des Darlehens durch einen Vergleich mit den am Kapitalmarkt orts- und marktüblichen Konditionen.« (`GrundsaetzeFixpreisband.zinssatzMassstab`.)
* OGH **RS0128168** (`ECLI:AT:OGH0002:2012:RS0128168`, 6Ob137/12h; 6Ob136/12m; 6Ob55/14b; 2014-04-10): »Die gesetzliche Anordnung des § 23 Abs 2 WGG, wonach die Rechnungslegung „grundsätzlich“ in Anwendung der Bestimmungen des UGB zu erfolgen hat, lässt zwar die Möglichkeit von Ausnahmen offen. Dabei müssen sich derartige Ausnahmen jedoch aus dem Gesetz selbst ergeben. Derartige Sondervorschriften bestehen etwa in § 23 Abs 1 und 4 WGG. Soweit keine Sondervorschriften bestehen, ist der Verweis auf die Rechnungslegungsvorschriften des UGB aber im Sinne eines umfassenden Verweises auf diese Bestimmungen zu verstehen.« (`rechnungslegungNachUgb`.)
* OGH **RS0059055** (`ECLI:AT:OGH0002:1985:RS0059055`, 5Ob66/83; 5Ob288/99k; 5Ob198/01f; 5Ob248/01h; 5Ob156/03g; 5Ob150/04a; 2004-09-14): »Die Vereinnahmung der branchenüblichen Skonti durch die gemeinnützigen Bauvereinigungen bei der Zahlung von Baukosten ist zulässig. Darüber hinausgehende Skonti sind entsprechend dem Kostendeckungsprinzip den Wohnungswerbern gutzubringen. Dabei kann es keinen Unterschied ausmachen, ob die Gemeinnützige Bauvereinigung mit Eigenmitteln in Vorlage tritt oder die Finanzierung in anderer Weise erfolgt.« (`skontiGutzubringen`.)

Nicht übernommen:
* OGH **RS0124635**, **RS0131042**: betreffen die offenkundige Unangemessenheit nach § 18 Abs 3b, nicht die Grenzen des § 23.
* OGH **RS0118035**: Verpflichtung zur Zinssenkung nach dem Wiener Wohnbauförderungsgesetz vor der WRN 1999.
* OGH **RS0118037**: nennt Abs 1a eine Klarstellung; keine eigene Voraussetzung.
* OGH **RS0026627**: Beschwerderecht eines Genossenschafters an die Anerkennungsbehörde; keine Regel des § 23.

## Spannungen

**Wortlautfragen:**
* § 39 Abs 30 verbindet lit a und lit b ohne ‚und‘ oder ‚oder‘. Außerhalb der Fälle des § 15c lit b (auf die lit b sich beschränkt) entscheidet lit a allein; in diesen Fällen ist bei nur einem Merkmal offen. Ohne erstmalige Überlassung ‚kann‘ nach lit a ohne Pauschalsatz gerechnet werden; ob Abs 4c dann gilt, ist offen.
* Abs 4b nennt die Obergrenze mit Pauschalsatz, Abs 30 lit a für Fixpreise außerhalb der erstmaligen Überlassung ohne ihn.
* Abs 4c Satz 1 und 2 (Berechnungsweise, Absetzung, Berücksichtigungsgebote) enthalten Wertungen ohne Rechenmaß.

## Befunde

* **Band (`band4b_grenzen`):** Beide Grenzen zählen; ein Band kann leer sein, wenn die Untergrenze die Obergrenze übersteigt.
* **Doppelte Untergrenze (`mindestpreis4c_posten`):** Buchwert und Summe lit a bis e.

**Annahmen:** Beträge in Cent. Die Skonti-, Kosten- und Preisbeträge sind Eingaben; ‚unwirtschaftlich hoch‘ und ‚Zweifelsfall‘ sind Wertungen.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026 (nach der Behebung der Review-Befunde): 68 Mutanten, 63 gültig, 62 getötet, 1 überlebt, 5 ungültig. Überlebt ist eine gleichwertige Vertauschung in einer Oder-Verknüpfung.

## Nicht modelliert

* @nicht-modelliert p23/abs1: Grundsätze der Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit, ein Wertungsmaßstab ohne Rechenregel.
* @nicht-modelliert p23/abs3: Verordnungsermächtigung für Richtlinien zur Geschäftsführung.
* @nicht-modelliert p23/abs4: Verordnungsauftrag zur Gliederung von Bilanz und Gewinn- und Verlustrechnung.
* @nicht-modelliert p23/abs4a: Verordnungsermächtigung für Richtlinien zum Fixpreis.
* @nicht-modelliert p23/abs4c/satz1: Berechnungswege mit den Wertungen ‚Bedachtnahme‘, ‚sachgerecht‘ und ‚angemessen‘, ohne Rechenmaß.
* @nicht-modelliert p23/abs4c/satz2: Gebot, Verpflichtungsübernahme und Einmalbeträge zu berücksichtigen, ohne Maß der Berücksichtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 WGG, OGH RS0125920, RS0128168, RS0059055 | `skonti_grenzen`, `zins_und_rechnungslegung`, `konditionen1a_faelle`, `band4b_grenzen`, `abs30_faelle`, `mindestpreis4c_posten`, `sanierung4d_faelle`, `anhoerung23_faelle`

namespace AustrianLawLean.WGG.GrundsaetzeFixpreisband

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 23 Abs 1 bis 2: Grundsätze, Darlehen, Rechnungslegung -/

/-- § 23 Abs 1 mit RS0059055: Branchenübliche Skonti darf die Bauvereinigung behalten, darüber hinausgehende sind den Wohnungswerbern
    gutzubringen; ohne den branchenüblichen Betrag keine Zahl. Beträge in Cent. -/
def skontiGutzubringen (erhaltenCent : Nat) (branchenueblichCent : Option Nat) : Option Nat :=
  branchenueblichCent.map (fun b => erhaltenCent - b)

/-- Maßstab für die Angemessenheit eines Darlehenszinssatzes. -/
inductive Zinsmassstab where
  | marktvergleich
  deriving DecidableEq, Repr

/-- § 23 Abs 1a: Die Bauvereinigung hat nachträglich, entsprechend der Entwicklung auf dem Kapitalmarkt, angemessene Darlehenskonditionen
    (§ 14 Abs 1 Z 2) zu vereinbaren. Ja: sie hat für ein bestehendes Darlehen neue Konditionen zu vereinbaren, weil die vereinbarten der
    Entwicklung nicht angemessen sind (Wertung); sonst sagt die Funktion nichts.

    @key p23/abs1a -/
def nachverhandlungGeboten1a (bestehendesDarlehen : Bool) (konditionenAngemessen : Wertung) : Wertung :=
  if bestehendesDarlehen then (match konditionenAngemessen with | .nein => .ja | _ => .offen) else .offen

/-- § 23 Abs 1a mit RS0125920: Jedenfalls wenn eine förderungsrechtliche Zinssatzbegrenzung nicht anwendbar ist, erfolgt die Prüfung durch
    Vergleich mit den orts- und marktüblichen Konditionen; sonst sagt der Rechtssatz nichts (none). -/
def zinssatzMassstab (foerderrechtlicheBegrenzungAnwendbar : Bool) : Option Zinsmassstab :=
  if foerderrechtlicheBegrenzungAnwendbar then none else some .marktvergleich

/-- § 23 Abs 2 mit RS0128168: Rechnungslegung grundsätzlich nach dem UGB (und § 260 AktG); Ausnahmen müssen sich aus dem Gesetz selbst ergeben
    (dann offen, ob sie greift). Größe und Rechtsform sind unerheblich.

    @key p23/abs2 -/
def rechnungslegungNachUgb (ausnahmeAusDemGesetzSelbst : Bool) : Wertung := if ausnahmeAusDemGesetzSelbst then .offen else .ja

/-! ## § 23 Abs 4b: Bandbreite des Fixpreises nach § 15a -/

/-- Die Beträge (Cent) der beiden Grenzen: für die Untergrenze Grunderwerb, Abgeltung der Aufwendungen, Finanzierung und Baukosten nach § 13
    Abs 2, für die Obergrenze Grund- und Baukosten, Rücklagen nach § 13 Abs 1 und der Pauschalsatz zur Risikoabgeltung. -/
structure Grenzbetraege4b where
  grunderwerb : Nat
  aufwandsAbgeltung : Nat
  finanzierung : Nat
  baukosten13Abs2 : Nat
  grundkosten13Abs1 : Nat
  baukosten13Abs1 : Nat
  ruecklagen13Abs1 : Nat
  pauschalsatz : Nat
  deriving Repr

/-- § 23 Abs 4b Satz 2: die Untergrenze.

    @key p23/abs4b/satz2 -/
def untergrenze4b (g : Grenzbetraege4b) : Nat := g.grunderwerb + g.aufwandsAbgeltung + g.finanzierung + g.baukosten13Abs2

/-- § 23 Abs 4b Satz 2 mit § 39 Abs 30 lit a: die Obergrenze; nach Abs 30 lit a berechnet die Bauvereinigung bei einem Fixpreis, der nicht
    aus Anlass der erstmaligen Überlassung ermittelt wird, ohne Pauschalsatz.

    @key p39/abs30/lita -/
def obergrenze4b (g : Grenzbetraege4b) (erstmaligeUeberlassung : Bool) : Nat :=
  g.grundkosten13Abs1 + g.baukosten13Abs1 + g.ruecklagen13Abs1 + (if erstmaligeUeberlassung then g.pauschalsatz else 0)

/-- Lage eines Fixpreises zur Bandbreite. -/
inductive Bandlage where
  | darunter
  | imBand
  | darueber
  /-- Die Untergrenze liegt über der Obergrenze. -/
  | bandLeer
  deriving DecidableEq, Repr

/-- § 23 Abs 4b Satz 1: Der Fixpreis ist innerhalb der Bandbreite zu ermitteln.

    @key p23/abs4b/satz1 -/
def bandlage4b (g : Grenzbetraege4b) (erstmaligeUeberlassung : Bool) (preisCent : Nat) : Bandlage :=
  if obergrenze4b g erstmaligeUeberlassung < untergrenze4b g then .bandLeer
  else if preisCent < untergrenze4b g then .darunter
  else if obergrenze4b g erstmaligeUeberlassung < preisCent then .darueber
  else .imBand

/-- § 39 Abs 30: Ist § 23 Abs 4c auf eine Fixpreisermittlung ausgehend von § 15a anzuwenden? Außerhalb der Fälle des § 15c lit b entscheidet
    lit a allein (erstmalige Überlassung: ja). In diesen Fällen verlangt lit b dazu ein verbindliches Anbot vor Ablauf von 20 Jahren; ob dort
    eines der beiden Merkmale genügt, sagt der Text nicht (kein Bindewort). Ohne erstmalige Überlassung ‚kann‘ die Bauvereinigung nach lit a
    ohne Pauschalsatz rechnen; das schließt Abs 4c nicht ausdrücklich aus (offen).

    @key p39/abs30/satz1 p39/abs30/litb -/
def abs4cNachAbs30 (erstmaligeUeberlassung fall15cLitB anbotVor20Jahren : Bool) : Wertung :=
  if erstmaligeUeberlassung && (!fall15cLitB || anbotVor20Jahren) then .ja else .offen

/-! ## § 23 Abs 4c: Mindestpreis beim Fixpreis nach § 15d -/

/-- Die Kosten, die im Fixpreis Deckung finden müssen (Cent); der Vorsteuerbetrag nur bei erforderlicher Berichtigung, die Rücklage nur bei
    bestehendem Wohnungseigentum. -/
structure Deckungskosten4c where
  verpflichtungen : Nat
  eigenmittel : Nat
  vorsteuerBerichtigung : Option Nat
  begruendungVerwertungInformation : Nat
  ruecklageBestehendesWohnungseigentum : Option Nat
  deriving Repr

/-- § 23 Abs 4c lit a bis e: die Summe.

    @key p23/abs4c/lita p23/abs4c/litb p23/abs4c/litc p23/abs4c/litd p23/abs4c/lite -/
def deckungssumme4c (d : Deckungskosten4c) : Nat :=
  d.verpflichtungen + d.eigenmittel + d.vorsteuerBerichtigung.getD 0 + d.begruendungVerwertungInformation
    + d.ruecklageBestehendesWohnungseigentum.getD 0

/-- § 23 Abs 4c Satz 3: Der Fixpreis muss mindestens dem Buchwert entsprechen und die Summe decken.

    @key p23/abs4c/satz3 -/
def mindestpreis4c (buchwertCent : Nat) (d : Deckungskosten4c) : Nat := max buchwertCent (deckungssumme4c d)

/-- Genügt der Preis dem Mindestpreis? -/
def preisDeckt4c (preisCent buchwertCent : Nat) (d : Deckungskosten4c) : Bool := decide (mindestpreis4c buchwertCent d ≤ preisCent)

/-! ## § 23 Abs 4d und 4e: Sanierung -/

/-- § 23 Abs 4d Satz 1: In Zweifelsfällen, insbesondere bei unwirtschaftlich hohem energetischen Sanierungsbedarf, ist die Kalkulation
    Sanierung gegen Abbruch und Neubau geboten.

    @key p23/abs4d/satz1 -/
def kalkulationGeboten4d (zweifelsfall energetischUnwirtschaftlichHoch : Wertung) : Wertung :=
  match Wertung.oder zweifelsfall energetischUnwirtschaftlichHoch with
  | .ja => .ja
  | _ => .offen

/-- § 23 Abs 4d Satz 2: Eine umfassende Sanierung trotz unwirtschaftlich hoher Kosten ist zu begründen.

    @key p23/abs4d/satz2 -/
def begruendungGeboten4d (umfassendeSanierung : Bool) (kostenUnwirtschaftlichHoch : Wertung) : Wertung :=
  if umfassendeSanierung then (match kostenUnwirtschaftlichHoch with | .ja => .ja | _ => .offen) else .offen

/-- § 23 Abs 4e: Bei umfassenden Sanierungen ist die Nachverdichtung nach § 13 Abs 7 unternehmensintern zu prüfen.

    @key p23/abs4e -/
def nachverdichtungPruefen4e (umfassendeSanierung : Bool) : Wertung := if umfassendeSanierung then .ja else .offen

/-! ## § 23 Abs 5: Anhörung -/

/-- Die Verordnungen, deren Erlassung eine Anhörung voraussetzt. -/
inductive VerordnungMitAnhoerung where
  | geschaeftsfuehrungsRichtlinienAbs3
  | gliederungFormblaetterAbs4
  | fixpreisRichtlinienAbs4a
  | eignungsRichtlinien24
  deriving DecidableEq, Repr

/-- § 23 Abs 5 und § 24 Abs 2 Satz 4: Vor der Erlassung ist jeder Revisionsverband anzuhören
    (`WGG.AnerkennungAufbau.alleVerbaendeAngehoert`); für die Verordnung nach Abs 4 nennt Abs 5 das nicht.

    @key p23/abs5 p24/abs2/satz4 -/
def anhoerungGewahrt23 (v : VerordnungMitAnhoerung) (verbaende angehoert : List Nat) : Wertung :=
  match v with
  | .gliederungFormblaetterAbs4 => .offen
  | _ => Wertung.ofBool (AustrianLawLean.WGG.AnerkennungAufbau.alleVerbaendeAngehoert verbaende angehoert)

/-! ## Sätze -/

/-- Skonti: nur der Überschuss. -/
theorem skonti_grenzen :
    skontiGutzubringen 3000 (some 2000) = some 1000 ∧ skontiGutzubringen 1999 (some 2000) = some 0 ∧
    skontiGutzubringen 3000 none = none := by decide

/-- Marktvergleich jedenfalls ohne Begrenzung; Rechnungslegung nach UGB ohne gesetzliche Ausnahme. -/
theorem zins_und_rechnungslegung :
    zinssatzMassstab false = some .marktvergleich ∧ zinssatzMassstab true = none ∧ rechnungslegungNachUgb false = .ja ∧
    rechnungslegungNachUgb true = .offen := by decide

/-- Beispiel mit verschiedenen Beträgen je Posten. -/
def musterGrenzen4b : Grenzbetraege4b := ⟨1000, 200, 30, 4000, 2000, 5000, 600, 70⟩

/-- Die Grenzen: Untergrenze 5230, Obergrenze 7670 mit und 7600 ohne Pauschalsatz; beide Grenzwerte zählen zum Band. -/
theorem band4b_grenzen :
    untergrenze4b musterGrenzen4b = 5230 ∧ obergrenze4b musterGrenzen4b true = 7670 ∧ obergrenze4b musterGrenzen4b false = 7600 ∧
    bandlage4b musterGrenzen4b true 5229 = .darunter ∧ bandlage4b musterGrenzen4b true 5230 = .imBand ∧
    bandlage4b musterGrenzen4b true 7670 = .imBand ∧ bandlage4b musterGrenzen4b true 7671 = .darueber ∧
    bandlage4b musterGrenzen4b false 7670 = .darueber ∧ bandlage4b { musterGrenzen4b with grunderwerb := 10000 } true 7670 = .bandLeer ∧
    bandlage4b { musterGrenzen4b with grunderwerb := 3440 } true 7670 = .imBand := by decide

/-- Abs 30: außerhalb des § 15c lit b genügt lit a; im Fall des § 15c lit b nur mit beiden Merkmalen entschieden. -/
theorem abs30_faelle :
    abs4cNachAbs30 true false false = .ja ∧ abs4cNachAbs30 true false true = .ja ∧ abs4cNachAbs30 true true true = .ja ∧
    abs4cNachAbs30 true true false = .offen ∧ abs4cNachAbs30 false false false = .offen ∧ abs4cNachAbs30 false false true = .offen ∧
    abs4cNachAbs30 false true true = .offen := by decide

/-- Abs 1a: nur ein bestehendes Darlehen mit unangemessenen Konditionen löst die Pflicht aus. -/
theorem konditionen1a_faelle :
    nachverhandlungGeboten1a true .nein = .ja ∧ nachverhandlungGeboten1a true .ja = .offen ∧
    nachverhandlungGeboten1a true .offen = .offen ∧ nachverhandlungGeboten1a false .nein = .offen := by decide

/-- Beispiel: jeder Posten mit eigener Größe. -/
def musterDeckung4c : Deckungskosten4c := ⟨10000, 2000, some 300, 40, some 5⟩

/-- Jeder Posten zählt; ohne Berichtigung und ohne Rücklage entfallen ihre Beträge; der Buchwert ist die zweite Untergrenze. -/
theorem mindestpreis4c_posten :
    deckungssumme4c musterDeckung4c = 12345 ∧
    deckungssumme4c { musterDeckung4c with vorsteuerBerichtigung := none } = 12045 ∧
    deckungssumme4c { musterDeckung4c with ruecklageBestehendesWohnungseigentum := none } = 12340 ∧
    mindestpreis4c 12000 musterDeckung4c = 12345 ∧ mindestpreis4c 20000 musterDeckung4c = 20000 ∧
    preisDeckt4c 12345 0 musterDeckung4c = true ∧ preisDeckt4c 12344 0 musterDeckung4c = false ∧
    preisDeckt4c 19999 20000 musterDeckung4c = false ∧ preisDeckt4c 20000 20000 musterDeckung4c = true := by decide

/-- Sanierung: jeder der beiden Anlässe trägt die Kalkulation; Begründung bei unwirtschaftlicher Sanierung; Nachverdichtung prüfen. -/
theorem sanierung4d_faelle :
    kalkulationGeboten4d .ja .nein = .ja ∧ kalkulationGeboten4d .nein .ja = .ja ∧ kalkulationGeboten4d .nein .nein = .offen ∧
    kalkulationGeboten4d .offen .nein = .offen ∧ begruendungGeboten4d true .ja = .ja ∧ begruendungGeboten4d true .nein = .offen ∧
    begruendungGeboten4d false .ja = .offen ∧ nachverdichtungPruefen4e true = .ja ∧ nachverdichtungPruefen4e false = .offen := by decide

/-- Anhörung: alle Verbände, außer die Verordnung nach Abs 4 ist nicht erfasst. -/
theorem anhoerung23_faelle :
    anhoerungGewahrt23 .geschaeftsfuehrungsRichtlinienAbs3 [1, 2] [2, 1] = .ja ∧
    anhoerungGewahrt23 .fixpreisRichtlinienAbs4a [1, 2] [1] = .nein ∧ anhoerungGewahrt23 .eignungsRichtlinien24 [] [] = .ja ∧
    anhoerungGewahrt23 .gliederungFormblaetterAbs4 [1] [1] = .offen := by decide

end AustrianLawLean.WGG.GrundsaetzeFixpreisband
