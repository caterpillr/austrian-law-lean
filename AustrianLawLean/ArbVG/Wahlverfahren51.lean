import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ArbVG.Betriebsrat
import AustrianLawLean.NRWO.Mandatsverteilung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Betriebsratswahl: Wahlvorstand, Stimmzettel, Briefwahl, d’Hondt, vereinfachtes Verfahren (§§ 51, 54, 56 bis 58 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`:
§ 51 (`NOR12097019`), § 54 (`NOR12097022`), § 56 (`NOR12115399`), § 57 (`NOR12097025`), § 58 (`NOR12097026`),
§ 169 (`NOR12112274`).

Übergang: § 272 Abs 9 ArbVG, § 56 Abs 3 ab 1. Jänner 1998. Wahlrecht und Wahlvorschläge
(§§ 52, 53, 55) stehen in `ArbVG.Wahlrecht`, die Zahl der Mitglieder in `ArbVG.Betriebsrat`.

Zitate:
* **§ 51 Abs 2 ArbVG:** „Die Wahlen sind nach den Grundsätzen des Verhältniswahlrechtes durchzuführen.“ und „Die Berechnung der auf
  die zugelassenen Wahlvorschläge entfallenden Mitglieder des Betriebsrates hat nach dem System von d’Hondt zu erfolgen.“ und
  „Die Wahlzahl ist in Dezimalzahlen zu errechnen.“ und „Haben nach dieser Berechnung mehrere Wahlvorschläge den gleichen
  Anspruch auf eine Mitgliedsstelle, so entscheidet das Los.“
* **§ 51 Abs 3 ArbVG:** „Wird nur ein Wahlvorschlag eingebracht, so sind die Betriebsratsmitglieder mit einfacher Mehrheit der
  abgegebenen Stimmen zu wählen.“
* **§ 54 Abs 3 ArbVG:** „Der Wahlvorstand besteht aus drei Mitgliedern.“ und „Mindestens zwei Mitglieder des Wahlvorstandes
  müssen Arbeitnehmer des Betriebes sein.“
* **§ 54 Abs 5 ArbVG:** „In neuerrichteten Betrieben hat zur Vorbereitung und Durchführung der erstmaligen Wahl eines
  Betriebsrates die Betriebs(Gruppen)versammlung die Bestellung des Wahlvorstandes binnen vier Wochen nach dem Tage der
  Aufnahme des Betriebes vorzunehmen.“
* **§ 56 Abs 3 ArbVG:** „Wahlberechtigte, die wegen Urlaubs, Karenzurlaubs, Leistung des Präsenz- oder Ausbildungs- oder
  Zivildienstes oder Krankheit am Wahltag an der Leistung der Dienste oder infolge Ausübung ihres Berufes oder aus anderen
  wichtigen, ihre Person betreffenden Gründen an der persönlichen Stimmabgabe verhindert sind, haben das Recht auf briefliche
  Stimmabgabe; diese hat im Postweg zu erfolgen.“
* **§ 56 Abs 4 ArbVG:** „In Betrieben (Arbeitnehmergruppen), in denen erstmals ein Betriebsrat gewählt werden soll oder in denen
  nicht mehr als 150 Arbeitnehmer wahlberechtigt sind, kann der Wahlvorstand beschließen, keinen einheitlichen Stimmzettel
  aufzulegen.“ und „Eine erstmalige Betriebsratswahl liegt dann vor, wenn im selben Betrieb für dieselbe Arbeitnehmergruppe im
  Zeitraum von sechs Monaten vor der Wahl des Wahlvorstandes kein funktionsfähiger Betriebsrat bestanden hat.“
* **§ 22 Abs 1 Betriebsrats-Wahlordnung (Gesetzesnummer 10008330, `NOR40234304`):** „Der Antrag auf Ausstellung einer Wahlkarte hat
  spätestens bis zum Ablauf des achten Tages vor dem (ersten) Wahltag beim Vorsitzenden des Wahlvorstandes einzulangen.“
* **§ 57 ArbVG:** „Das Ergebnis der Wahl ist im Betrieb kundzumachen und dem Betriebsinhaber, dem nach dem Standort des
  Betriebes zuständigen Arbeitsinspektorat, den zuständigen freiwilligen Berufsvereinigungen und der zuständigen gesetzlichen
  Interessenvertretung der Arbeitnehmer mitzuteilen.“
* **§ 58 ArbVG:** „Die Betriebsratsmitglieder und die Ersatzmitglieder werden mit Mehrheit der abgegebenen Stimmen gewählt;“ …
  „erreicht keiner der Wahlvorschläge (Wahlwerber) die Mehrheit, so ist ein zweiter Wahlgang durchzuführen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (26. 12. 2026): OGH-Rechtssätze zu §§ 51, 54, 56, 57, 58 ArbVG (Justiz); Volltextsuche ‚Betriebsratswahl d Hondt
Los‘ (Justiz, Rechtssätze): kein Treffer. VwGH und VfGH nicht abgefragt.

* **OGH RS0050980** (ECLI:AT:OGH0002:1993:RS0050980): Verletzungen der Wahlgrundsätze des § 51 geben im Regelfall nur einen
  Anfechtungsgrund; nur bei besonders schweren Verstößen Nichtigkeit (siehe `ArbVG.Wahlanfechtung59`).
* **OGH RS0127320** (ECLI:AT:OGH0002:2011:RS0127320): »Die Einrichtung von Wahlzellen oder diesen entsprechenden sonstigen Sichtschutzmaßnahmen gehört nach § 24 Abs 1 BRWO zu den Aufgaben des Wahlvorstands«
  Zur Wahlordnung; hier nicht gerechnet.
* **OGH RS0051012** (ECLI:AT:OGH0002:1983:RS0051012) und **RS0051004** (ECLI:AT:OGH0002:1990:RS0051004): Mängel bei der Berufung
  des Wahlvorstands (§ 54) sind nur mit der Anfechtung der Betriebsratswahl geltend zu machen.
* **OGH RS0051022** (ECLI:AT:OGH0002:1983:RS0051022), **RS0050997** (ECLI:AT:OGH0002:1983:RS0050997): Zur Nichtigkeit und zur
  Bedeutung der Anfechtungsfrist (siehe `ArbVG.Wahlanfechtung59`).
* **OGH RS0132053** (ECLI:AT:OGH0002:2018:RS0132053): »Die auch systematische Verwendung von Fraktionsstimmzetteln bei Betriebsratswahlen ist daher zulässig.«
* **OGH RS0134913** (ECLI:AT:OGH0002:2024:RS0134913): Zur Beweislast beim Saisonbetrieb im Zusammenhang mit der Kündigungsfrist;
  für die Wahl nicht verwendet.
* **OGH RS0014012** (ECLI:AT:OGH0002:1992:RS0014012), **RS0051027** (ECLI:AT:OGH0002:1992:RS0051027), **RS0014015**
  (ECLI:AT:OGH0002:1992:RS0014015), **RS0051034** (ECLI:AT:OGH0002:1992:RS0051034): Zur Mitteilung nach § 57 und zum Vertrauen
  des Betriebsinhabers auf das bekanntgegebene Gremium. RS0051027 überträgt § 57 ‚in Analogie‘ auf den Rücktritt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Wahlzahl ‚in Dezimalzahlen‘:** Wie viele Stellen, sagt das Gesetz nicht. Das Modell vergleicht die Quotienten exakt (als
  Brüche), gerundet wird nicht. Eine Rundung könnte aus verschiedenen Quotienten gleiche machen.
* **Grenztag der sechs Monate (§ 56 Abs 4):** Hat der letzte funktionsfähige Betriebsrat genau sechs Monate vor der Wahl des
  Wahlvorstands zuletzt bestanden, ist offen, ob das noch im Zeitraum liegt.
* **Mehrheit bei einem Wahlvorschlag:** ‚Einfache Mehrheit der abgegebenen Stimmen‘ liest das Modell als mehr als die Hälfte.

## Befunde

* **Los nur bei echtem Gleichstand (`arbvg_dhondt_gleichstand`):** Liegen zwei Listen am selben Quotienten für den letzten Sitz,
  entscheidet das Los; sonst steht das Ergebnis fest.
* **Ein Betriebsrat mit höchstens zwei Mitgliedern wird nicht nach d’Hondt gewählt (`arbvg_vereinfacht_grenzen`):** Bis 19
  Arbeitnehmer gilt das vereinfachte Verfahren mit Mehrheitswahl.

## Annahmen

* Fristen nach § 169 ArbVG mit §§ 32, 33 AVG.
* Die Anwesenheit und die Wahlberechtigung stehen in `ArbVG.Wahlrecht`.
* Die Zahl der Wahlwerber je Liste ist Eingabe. Was gilt, wenn eine Liste mehr Sitze bekäme, als sie Wahlwerber hat, steht weder
  in § 51 noch in §§ 27 und 28 der Betriebsrats-Wahlordnung (Gesetzesnummer 10008330); das Modell nennt das ‚Liste zu kurz‘ und
  rechnet nicht weiter.

## Nicht modelliert

* Wahlordnung 1974 (Gesetzesnummer 10008330) außer der Unterschriftenzahl in `ArbVG.Wahlrecht`; Wahlkundmachung, Wählerliste.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51, 54, 56 bis 58 ArbVG, OGH RS0050980, RS0132053 | `arbvg_dhondt_beispiel`, `arbvg_dhondt_gleichstand`, `arbvg_briefwahl_faelle`, `arbvg_dhondt_liste_zu_kurz`, `arbvg_stimmzettel_verzicht_grenzen`, `arbvg_vereinfacht_grenzen`

namespace AustrianLawLean.ArbVG.Wahlverfahren51

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## d’Hondt (§ 51 Abs 2) -/

/-- Quotient `stimmen / teiler` als Paar. -/
abbrev Quot := Nat × Nat

/-- `a` größer als `b` (Quotienten exakt, durch Kreuzmultiplikation). -/
def groesser (a b : Quot) : Bool := decide (b.1 * a.2 < a.1 * b.2)

/-- Alle Quotienten der Listen mit den Teilern 1 bis `k`; Listen ohne Stimmen zählen nicht. -/
def quotienten (stimmen : List Nat) (k : Nat) : List Quot :=
  stimmen.flatMap (fun s => if s = 0 then [] else (List.range k).map (fun d => (s, d + 1)))

/-- Die Wahlzahl: der `k`-größte Quotient, falls es so viele gibt. -/
def wahlzahl (stimmen : List Nat) (k : Nat) : Option Quot :=
  let alle := quotienten stimmen k
  alle.find? (fun q =>
    decide ((alle.filter (fun p => groesser p q)).length < k) &&
    decide (k ≤ (alle.filter (fun p => !groesser q p)).length))

/-- Sitze einer Liste mit Quotienten über der Wahlzahl. -/
def sicher (s k : Nat) (w : Quot) : Nat :=
  ((List.range k).filter (fun d => groesser (s, d + 1) w)).length

/-- Hat die Liste einen Quotienten, der genau die Wahlzahl ist? -/
def amRand (s k : Nat) (w : Quot) : Bool :=
  s != 0 && (List.range k).any (fun d => !groesser (s, d + 1) w && !groesser w (s, d + 1))

/-- Ergebnis der Verteilung. `los`: `sicher` Sitze je Liste, `anwaerter` die Listen am Rand, `offen` die verbleibenden Sitze. -/
inductive Verteilung where
  | eindeutig (sitze : List Nat)
  | los (sicher : List Nat) (anwaerter : List Nat) (offen : Nat)
  | keineStimmen
  /-- Kein Mitglied zu wählen. -/
  | keineSitze
  /-- Eine Liste bekäme mehr Sitze, als sie Wahlwerber hat; nicht geregelt. -/
  | listeZuKurz
  /-- Zahl der Wahlwerber-Angaben passt nicht zur Zahl der Listen. -/
  | ungueltigeEingabe
  deriving DecidableEq, Repr

/-- **d’Hondt mit Los (§ 51 Abs 2):** Jede Liste erhält die Sitze ihrer Quotienten über der Wahlzahl; die Listen, deren Quotient
genau die Wahlzahl ist, teilen die übrigen Sitze. Sind es so viele Anwärter wie Sitze, steht das Ergebnis fest, sonst entscheidet
das Los. `kandidaten`: Zahl der Wahlwerber je Liste; bekäme eine Liste mehr Sitze, als sie Wahlwerber hat, ist das Ergebnis
`.listeZuKurz` (nicht geregelt).
@key p51/abs2/satz1
@key p51/abs2/satz2
@key p51/abs2/satz3
@key p51/abs2/satz4 -/
def arbvgVerteilung (stimmen kandidaten : List Nat) (k : Nat) : Verteilung :=
  if kandidaten.length ≠ stimmen.length then .ungueltigeEingabe
  else if k = 0 then .keineSitze
  else
    match wahlzahl stimmen k with
    | none => .keineStimmen
    | some w =>
      let si := stimmen.map (fun s => sicher s k w)
      let an := (List.range stimmen.length).filter (fun i => amRand (stimmen.getD i 0) k w)
      let rest := k - si.sum
      let zuKurz := fun (s : List Nat) => (List.range stimmen.length).any (fun i => kandidaten.getD i 0 < s.getD i 0)
      if an.length = rest then
        let sitze := (List.range stimmen.length).map (fun i => si.getD i 0 + if an.contains i then 1 else 0)
        if zuKurz sitze then .listeZuKurz else .eindeutig sitze
      else
        let hoechstens := (List.range stimmen.length).map (fun i => si.getD i 0 + if an.contains i then 1 else 0)
        if zuKurz hoechstens then .listeZuKurz else .los si an rest

/-- Das Losergebnis ist eine Eingabe: die Liste der Listen, die je einen offenen Sitz erhalten. Ein Los, das nicht genau so viele
verschiedene Anwärter zieht wie Sitze offen sind, gibt `none`. -/
def arbvgLosAnwenden (v : Verteilung) (gezogen : List Nat) : Option (List Nat) :=
  match v with
  | .eindeutig s => some s
  | .keineStimmen | .keineSitze | .listeZuKurz | .ungueltigeEingabe => none
  | .los si an rest =>
    if gezogen.length = rest && gezogen.all an.contains && gezogen.eraseDups.length = gezogen.length then
      some ((List.range si.length).map (fun i => si.getD i 0 + if gezogen.contains i then 1 else 0))
    else none

/-! ## Wahlgrundsätze (§ 51 Abs 1 und 3) -/

/-- Stimmabgabe: persönlich, oder brieflich im Postweg in den Fällen des § 56 Abs 3. -/
def arbvgStimmabgabe (brieflich briefwahlBerechtigt : Bool) : Bool := !brieflich || briefwahlBerechtigt

/-- **Nur ein Wahlvorschlag (§ 51 Abs 3):** mehr als die Hälfte der abgegebenen Stimmen.
@key p51/abs3 -/
def arbvgEinVorschlagGewaehlt (ja abgegeben : Nat) : Bool := decide (abgegeben < 2 * ja)

/-! ## Wahlvorstand (§ 54) -/

/-- **Wann der Wahlvorstand zu bestellen ist (§ 54 Abs 1 Satz 2):** so rechtzeitig, dass sich der neue Betriebsrat bei
Ausbleiben einer Anfechtung spätestens unmittelbar nach Ablauf der alten Tätigkeitsdauer konstituieren kann.
`tageBisKonstituierung`: Zeit, die das Verfahren von der Bestellung bis zur Konstituierung ohne Anfechtung braucht.
@key p54/abs1/satz2 -/
def arbvgBestellungRechtzeitig (bestellt : Datum) (tageBisKonstituierung : Nat) (ablauf : Datum) : Bool :=
  (bestellt.plusTage tageBisKonstituierung).le (ablauf.plusTage 1)

/-- **Unverzüglich (§ 54 Abs 2):** nach Feststellung der Nichtigkeit oder vorzeitiger Beendigung der Tätigkeitsdauer.
@key p54/abs2 -/
def arbvgNeuerWahlvorstandUnverzueglich (nichtigFestgestellt vorzeitigBeendet : Wertung) : Wertung :=
  oder nichtigFestgestellt vorzeitigBeendet

/-- **Zusammensetzung (§ 54 Abs 3):** drei Mitglieder; wahlberechtigte Arbeitnehmer des Betriebs, ab dauernd 20 Arbeitnehmern auch
Personen der Berufsvereinigung oder Interessenvertretung; mindestens zwei Arbeitnehmer des Betriebs. Im vereinfachten Verfahren
ein wahlberechtigter Arbeitnehmer (§ 58 Z 2).
@key p54/abs3/satz1
@key p54/abs3/satz2
@key p54/abs3/satz3
@key p58/z2 -/
def arbvgWahlvorstandZulaessig (vereinfacht : Bool) (arbeitnehmer externe dauernd : Nat) : Bool :=
  if vereinfacht then decide (arbeitnehmer = 1 && externe = 0)
  else decide (arbeitnehmer + externe = 3 && 2 ≤ arbeitnehmer && (externe = 0 || 20 ≤ dauernd))

/-- Ergebnis der Wahl des Wahlvorstands. -/
inductive Vorschlagswahl where
  | gewaehlt (vorschlag : Nat)
  | los (gleich : List Nat)
  | keinVorschlag
  deriving DecidableEq, Repr

/-- **Wahl des Wahlvorstands (§ 54 Abs 4):** gewählt ist der Vorschlag mit den meisten Stimmen; bei Gleichstand das Los; bei nur
einem Vorschlag gilt er ohne Abstimmung als gewählt. Handerheben oder Stimmzettel ändern am Ergebnis nichts.
@key p54/abs4/satz3
@key p54/abs4/satz4
@key p54/abs4/satz5 -/
def arbvgWahlvorstandGewaehlt (stimmen : List Nat) : Vorschlagswahl :=
  match stimmen with
  | [] => .keinVorschlag
  | [_] => .gewaehlt 0
  | _ =>
    let m := stimmen.foldl max 0
    match (List.range stimmen.length).filter (fun i => stimmen.getD i 0 = m) with
    | [i] => .gewaehlt i
    | g => .los g

/-- **Erstmalige Wahl im neuen Betrieb (§ 54 Abs 5):** binnen vier Wochen nach dem Tag der Aufnahme des Betriebs.
@key p54/abs5 -/
def arbvgBestellfrist (k : Kalender) (aufnahme : Datum) : Datum := Datum.ofTag (fristEndeWochen k aufnahme.toTag 4)

/-! ## Stimmzettel und Briefwahl (§ 56) -/

/-- Verhinderung an der persönlichen Stimmabgabe (§ 56 Abs 3). Bei den ersten vier (Urlaub, Karenz, Präsenz-, Ausbildungs- oder
Zivildienst, Krankheit) kommt es darauf an, dass die Person am Wahltag an der Leistung der Dienste verhindert ist; bei der
Berufsausübung und den anderen wichtigen Gründen an der persönlichen Stimmabgabe. -/
inductive Grund where
  | urlaub
  | karenz
  | praesenzAusbildungsZivildienst
  | krankheit
  | berufsausuebung
  | andererWichtigerGrund (wichtig : Wertung)
  | keiner
  deriving DecidableEq, Repr

/-- **Briefwahl (§ 56 Abs 3).** Die Bestimmung gilt ab 1. Jänner 1998 (§ 272 Abs 9); für frühere Wahltage gibt die Funktion nichts an
(`none`).
@key p56/abs3 -/
def arbvgBriefwahlRecht (g : Grund) (wahltag : Datum) : Option Wertung :=
  if wahltag.lt ⟨1998, 1, 1⟩ then none
  else some <| match g with
    | .urlaub | .karenz | .praesenzAusbildungsZivildienst | .krankheit | .berufsausuebung => .ja
    | .andererWichtigerGrund w => w
    | .keiner => .nein

/-- **Wahlkarte (§ 22 Abs 1 Betriebsrats-Wahlordnung):** Der Antrag muss spätestens bis zum Ablauf des achten Tages vor dem ersten
Wahltag beim Vorsitzenden des Wahlvorstands einlangen. Offen, wenn der Wahlvorstand Fristen verkürzt hat (§ 22 Abs 6) oder der
achte Tag ein freier Tag ist und der Antrag bis zum nächsten anderen Tag einlangt. -/
def arbvgWahlkarteRechtzeitig (k : Kalender) (ersterWahltag eingelangt : Datum) (verkuerzt : Bool) : Wertung :=
  let ende := ersterWahltag.toTag - 8
  if eingelangt.toTag ≤ ende then .ja
  else if verkuerzt || eingelangt.toTag ≤ verschiebe k maxVerschiebung ende then .offen
  else .nein

/-- **Erstmalige Wahl (§ 56 Abs 4 Satz 2):** im Zeitraum von sechs Monaten vor der Wahl des Wahlvorstands bestand kein
funktionsfähiger Betriebsrat. `letzterTag`: letzter Tag, an dem einer bestand, `none`, wenn nie.
@key p56/abs4/satz2 -/
def arbvgErstmalig (letzterTag : Option Datum) (wahlDesWahlvorstands : Datum) : Wertung :=
  match letzterTag with
  | none => .ja
  | some t =>
    if (t.plusMonate 6).lt wahlDesWahlvorstands then .ja
    else if t.plusMonate 6 = wahlDesWahlvorstands then .offen
    else .nein

/-- **Kein einheitlicher Stimmzettel (§ 56 Abs 4 Satz 1):** Der Wahlvorstand kann es beschließen, wenn erstmals gewählt wird oder
höchstens 150 Arbeitnehmer wahlberechtigt sind.
@key p56/abs4/satz1
@key p56/abs2/satz2 -/
def arbvgStimmzettelVerzichtbar (erstmalig : Wertung) (wahlberechtigte : Nat) : Wertung :=
  oder erstmalig (ofBool (decide (wahlberechtigte ≤ 150)))

/-- **Eine Stimme, persönlich (§ 56 Abs 2 Satz 1 und 3):** Wer mehr als eine Stimme abgibt oder sich vertreten lässt, wählt nicht
gültig.
@key p56/abs2/satz1
@key p56/abs2/satz3
@key p51/abs1/satz2 -/
def arbvgStimmeZulaessig (stimmen : Nat) (brieflich briefwahlBerechtigt vertreten : Bool) : Bool :=
  decide (stimmen ≤ 1) && arbvgStimmabgabe brieflich briefwahlBerechtigt && !vertreten

/-! ## Mitteilung (§ 57) -/

/-- Stellen der Mitteilung des Wahlergebnisses. -/
inductive Stelle where
  | kundmachungImBetrieb
  | betriebsinhaber
  | arbeitsinspektorat
  | berufsvereinigungen
  | interessenvertretung
  deriving DecidableEq, Repr

/-- **Vollständig mitgeteilt (§ 57).**
@key p57/t1 -/
def arbvgMitteilungVollstaendig (s : List Stelle) : Bool :=
  [Stelle.kundmachungImBetrieb, .betriebsinhaber, .arbeitsinspektorat, .berufsvereinigungen, .interessenvertretung].all s.contains

/-! ## Vereinfachtes Verfahren (§ 58) -/

/-- **Vereinfachtes Verfahren:** wenn bis zu zwei Mitglieder zu wählen sind.
@key p58/t1/satz1 -/
def arbvgVereinfacht (arbeitnehmer : Nat) : Bool :=
  decide (0 < AustrianLawLean.ArbVG.Betriebsrat.mitgliederzahl arbeitnehmer &&
    AustrianLawLean.ArbVG.Betriebsrat.mitgliederzahl arbeitnehmer ≤ 2)

/-- **Gesonderte Wahlgänge (§ 58 Z 3):** Wurden keine Wahlvorschläge eingebracht, gibt es für jedes Mitglied und jedes Ersatzmitglied
einen eigenen Wahlgang.
@key p58/z3/satz2 -/
def arbvgWahlgaenge (vorschlaegeEingebracht : Bool) (mitglieder ersatz : Nat) : Option Nat :=
  if vorschlaegeEingebracht then none else some (mitglieder + ersatz)

/-- Ausgang eines Wahlgangs im vereinfachten Verfahren. -/
inductive Wahlgang where
  | gewaehlt (i : Nat)
  | stichwahl (i j : Nat)
  /-- Los um die offenen Plätze der Stichwahl: `gesetzt` sind sicher dabei, unter `gleich` entscheidet das Los. -/
  | los (gesetzt gleich : List Nat)
  /-- Weniger als zwei Kandidaten und keine Mehrheit: nicht geregelt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **Erster Wahlgang (§ 58 Z 1 und Z 4):** gewählt ist, wer mehr als die Hälfte der abgegebenen Stimmen erhält; sonst
Stichwahl der beiden mit den meisten Stimmen. Stimmengleichheit um einen Platz der Stichwahl entscheidet das Los. Gibt es nur
einen oder keinen Kandidaten und keine Mehrheit, ist ein zweiter Wahlgang mit zwei Kandidaten nicht möglich (`.nichtGeregelt`).
@key p58/z1
@key p58/z4/satz1
@key p58/z4/satz3 -/
def arbvgErsterWahlgang (stimmen : List Nat) (abgegeben : Nat) : Wahlgang :=
  let idx := List.range stimmen.length
  match idx.filter (fun i => abgegeben < 2 * stimmen.getD i 0) with
  | [i] => .gewaehlt i
  | _ =>
    if stimmen.length < 2 then .nichtGeregelt else
    -- die zweitgrößte Stimmenzahl
    let zweite := (stimmen.filter (fun v => 2 ≤ (stimmen.filter (fun w => v ≤ w)).length)).foldl max 0
    let gesetzt := idx.filter (fun i => zweite < stimmen.getD i 0)
    let gleich := idx.filter (fun i => stimmen.getD i 0 = zweite)
    match gesetzt ++ gleich with
    | [i, j] => .stichwahl i j
    | _ => .los gesetzt gleich

/-- **Zweiter Wahlgang (§ 58 Z 4):** nur die beiden Kandidaten; mehr Stimmen gewinnt, bei Gleichstand das Los.
@key p58/z4/satz2
@key p58/z4/satz3 -/
def arbvgZweiterWahlgang (stimmenErster stimmenZweiter : Nat) : Wahlgang :=
  if stimmenZweiter < stimmenErster then .gewaehlt 0
  else if stimmenErster < stimmenZweiter then .gewaehlt 1
  else .los [] [0, 1]

/-! ## Nicht gerechnet

@nicht-modelliert p51/abs1/satz1: Grundsätze gleichen, unmittelbaren und geheimen Wahlrechts ohne prüfbare Zahl; ihre Verletzung wirkt über § 59
@nicht-modelliert p54/abs1/satz1: Organisationsnorm (Versammlung bestellt Wahlvorstand und Ersatzmitglieder) ohne Zahl oder Frist
@nicht-modelliert p54/abs4/satz1: Form der Abstimmung (Handerheben) ohne Wirkung auf das Ergebnis
@nicht-modelliert p54/abs4/satz2: Wahlform mit Stimmzettel durch Beschluss, ohne Wirkung auf das Ergebnis
@nicht-modelliert p56/abs1: Organisationsnorm (Wahlvorstand leitet und stellt fest) ohne prüfbare Voraussetzung
@nicht-modelliert p58/z3/satz1: Wahlvorschläge müssen nicht eingereiht werden; Formerleichterung ohne Rechenwirkung
-/

/-! ## Grenzfälle -/

theorem arbvg_dhondt_beispiel :
    arbvgVerteilung [100, 80, 30] [5, 5, 5] 5 = .eindeutig [3, 2, 0] ∧ arbvgVerteilung [10, 0] [2, 1] 2 = .eindeutig [2, 0] ∧
    arbvgVerteilung [0, 0] [3, 3] 3 = .keineStimmen := by decide +kernel

/-- Reicht die Liste nicht für ihre Sitze, rechnet das Modell nicht weiter; auch beim möglichen Losgewinn. -/
theorem arbvg_dhondt_liste_zu_kurz :
    arbvgVerteilung [100, 80] [2, 5] 5 = .listeZuKurz ∧ arbvgVerteilung [100, 80] [3, 2] 5 = .eindeutig [3, 2] ∧
    arbvgVerteilung [50, 50] [0, 1] 1 = .listeZuKurz ∧ arbvgVerteilung [50, 50] [1, 1] 1 = .los [0, 0] [0, 1] 1 ∧
    arbvgVerteilung [50] [1] 0 = .keineSitze ∧ arbvgVerteilung [50] [1, 1] 1 = .ungueltigeEingabe ∧
    arbvgVerteilung [90, 30, 30] [3, 1, 1] 3 = .los [2, 0, 0] [0, 1, 2] 1 ∧
    arbvgVerteilung [90, 30, 30] [3, 0, 1] 3 = .listeZuKurz ∧ arbvgVerteilung [90, 30, 30] [3, 1, 0] 3 = .listeZuKurz ∧
    arbvgVerteilung [90, 30, 30] [2, 1, 1] 3 = .listeZuKurz ∧
    arbvgVerteilung [100, 30, 30] [3, 1, 1] 4 = .los [3, 0, 0] [1, 2] 1 := by decide +kernel

/-- Zwei gleich starke Listen und ein Sitz: Los. Mit dem Losergebnis steht die Verteilung fest; ein Los, das eine Liste doppelt oder
zu viele Sitze zieht, gilt nicht. -/
theorem arbvg_dhondt_gleichstand :
    arbvgVerteilung [50, 50] [2, 2] 1 = .los [0, 0] [0, 1] 1 ∧ arbvgVerteilung [50, 50] [2, 2] 2 = .eindeutig [1, 1] ∧
    arbvgVerteilung [60, 30] [3, 3] 3 = .eindeutig [2, 1] ∧ arbvgVerteilung [60, 30] [2, 2] 2 = .los [1, 0] [0, 1] 1 := by
  decide +kernel

theorem arbvg_los_anwenden :
    arbvgLosAnwenden (.los [0, 0] [0, 1] 1) [1] = some [0, 1] ∧ arbvgLosAnwenden (.los [0, 0] [0, 1] 1) [2] = none ∧
    arbvgLosAnwenden (.los [0, 0] [0, 1] 1) [0, 1] = none ∧ arbvgLosAnwenden (.los [0, 0, 0] [0, 1, 2] 2) [1, 1] = none ∧
    arbvgLosAnwenden (.los [0, 0, 0] [0, 1, 2] 2) [1, 2] = some [0, 1, 1] ∧ arbvgLosAnwenden (.eindeutig [3, 2]) [] = some [3, 2] ∧
    arbvgLosAnwenden .keineStimmen [] = none := by decide

/-- Stimmt mit dem schrittweisen d’Hondt der Nationalratswahlordnung überein, wo kein Gleichstand vorliegt. -/
theorem arbvg_dhondt_wie_nrwo :
    (List.range 3).map (AustrianLawLean.NRWO.Mandatsverteilung.dhondt 3 5 (fun i => [100, 80, 30].getD i 0)) = [3, 2, 0] := by
  decide +kernel

theorem arbvg_ein_vorschlag_grenzen :
    arbvgEinVorschlagGewaehlt 5 10 = false ∧ arbvgEinVorschlagGewaehlt 6 10 = true := by decide

theorem arbvg_bestellung_grenzen :
    arbvgBestellungRechtzeitig ⟨2026, 4, 1⟩ 60 ⟨2026, 5, 31⟩ = true ∧
    arbvgBestellungRechtzeitig ⟨2026, 4, 2⟩ 60 ⟨2026, 5, 31⟩ = true ∧
    arbvgBestellungRechtzeitig ⟨2026, 4, 3⟩ 60 ⟨2026, 5, 31⟩ = false := by decide +kernel

theorem arbvg_wahlvorstand_zusammensetzung :
    arbvgWahlvorstandZulaessig false 3 0 5 = true ∧ arbvgWahlvorstandZulaessig false 2 1 20 = true ∧
    arbvgWahlvorstandZulaessig false 2 1 19 = false ∧ arbvgWahlvorstandZulaessig false 1 2 100 = false ∧
    arbvgWahlvorstandZulaessig false 4 0 100 = false ∧ arbvgWahlvorstandZulaessig true 1 0 8 = true ∧
    arbvgWahlvorstandZulaessig true 3 0 8 = false ∧ arbvgWahlvorstandZulaessig true 0 1 30 = false := by decide

theorem arbvg_wahlvorstand_wahl :
    arbvgWahlvorstandGewaehlt [] = .keinVorschlag ∧ arbvgWahlvorstandGewaehlt [0] = .gewaehlt 0 ∧
    arbvgWahlvorstandGewaehlt [3, 9] = .gewaehlt 1 ∧ arbvgWahlvorstandGewaehlt [9, 9, 3] = .los [0, 1] := by decide

theorem arbvg_neuer_wahlvorstand :
    arbvgNeuerWahlvorstandUnverzueglich .ja .nein = .ja ∧ arbvgNeuerWahlvorstandUnverzueglich .nein .ja = .ja ∧
    arbvgNeuerWahlvorstandUnverzueglich .nein .nein = .nein ∧ arbvgNeuerWahlvorstandUnverzueglich .offen .nein = .offen := by decide

theorem arbvg_bestellfrist :
    arbvgBestellfrist kalender2026 ⟨2026, 3, 2⟩ = ⟨2026, 3, 30⟩ ∧ arbvgBestellfrist kalender2026 ⟨2026, 3, 6⟩ = ⟨2026, 4, 7⟩ := by
  decide +kernel

theorem arbvg_briefwahl_faelle :
    let t : Datum := ⟨2026, 3, 1⟩
    arbvgBriefwahlRecht .urlaub t = some .ja ∧ arbvgBriefwahlRecht .karenz t = some .ja ∧
    arbvgBriefwahlRecht .praesenzAusbildungsZivildienst t = some .ja ∧ arbvgBriefwahlRecht .krankheit t = some .ja ∧
    arbvgBriefwahlRecht .berufsausuebung t = some .ja ∧ arbvgBriefwahlRecht (.andererWichtigerGrund .offen) t = some .offen ∧
    arbvgBriefwahlRecht .keiner t = some .nein := by decide +kernel

theorem arbvg_wahlkarte_grenzen :
    arbvgWahlkarteRechtzeitig kalender2026 ⟨2026, 3, 17⟩ ⟨2026, 3, 9⟩ false = .ja ∧
    arbvgWahlkarteRechtzeitig kalender2026 ⟨2026, 3, 17⟩ ⟨2026, 3, 10⟩ false = .nein ∧
    arbvgWahlkarteRechtzeitig kalender2026 ⟨2026, 3, 17⟩ ⟨2026, 3, 10⟩ true = .offen ∧
    arbvgWahlkarteRechtzeitig kalender2026 ⟨2026, 3, 15⟩ ⟨2026, 3, 9⟩ false = .offen ∧
    arbvgWahlkarteRechtzeitig kalender2026 ⟨2026, 3, 15⟩ ⟨2026, 3, 10⟩ false = .nein := by decide +kernel

theorem arbvg_briefwahl_stichtag :
    arbvgBriefwahlRecht .krankheit ⟨1997, 12, 31⟩ = none ∧ arbvgBriefwahlRecht .krankheit ⟨1998, 1, 1⟩ = some .ja := by
  decide +kernel

theorem arbvg_stimmabgabe :
    arbvgStimmeZulaessig 1 false false false = true ∧ arbvgStimmeZulaessig 1 true false false = false ∧
    arbvgStimmeZulaessig 1 true true false = true ∧ arbvgStimmeZulaessig 2 false false false = false ∧
    arbvgStimmeZulaessig 1 false false true = false := by decide

theorem arbvg_erstmalig_grenzen :
    arbvgErstmalig none ⟨2026, 9, 1⟩ = .ja ∧ arbvgErstmalig (some ⟨2026, 2, 28⟩) ⟨2026, 9, 1⟩ = .ja ∧
    arbvgErstmalig (some ⟨2026, 3, 1⟩) ⟨2026, 9, 1⟩ = .offen ∧ arbvgErstmalig (some ⟨2026, 3, 2⟩) ⟨2026, 9, 1⟩ = .nein := by
  decide +kernel

theorem arbvg_stimmzettel_verzicht_grenzen :
    arbvgStimmzettelVerzichtbar .nein 150 = .ja ∧ arbvgStimmzettelVerzichtbar .nein 151 = .nein ∧
    arbvgStimmzettelVerzichtbar .ja 900 = .ja ∧ arbvgStimmzettelVerzichtbar .offen 151 = .offen := by decide

theorem arbvg_mitteilung_vollstaendig :
    arbvgMitteilungVollstaendig [.kundmachungImBetrieb, .betriebsinhaber, .arbeitsinspektorat, .berufsvereinigungen, .interessenvertretung] = true ∧
    arbvgMitteilungVollstaendig [.kundmachungImBetrieb, .betriebsinhaber, .berufsvereinigungen, .interessenvertretung] = false := by
  decide

theorem arbvg_vereinfacht_grenzen :
    arbvgVereinfacht 4 = false ∧ arbvgVereinfacht 5 = true ∧ arbvgVereinfacht 19 = true ∧ arbvgVereinfacht 20 = false := by decide

theorem arbvg_wahlgaenge : arbvgWahlgaenge false 2 3 = some 5 ∧ arbvgWahlgaenge true 2 3 = none := by decide

theorem arbvg_wahlgang_faelle :
    arbvgErsterWahlgang [6, 4] 10 = .gewaehlt 0 ∧ arbvgErsterWahlgang [5, 3, 2] 10 = .stichwahl 0 1 ∧
    arbvgErsterWahlgang [2, 5, 3] 10 = .stichwahl 1 2 ∧ arbvgErsterWahlgang [4, 3, 3] 10 = .los [0] [1, 2] ∧
    arbvgErsterWahlgang [5, 5] 10 = .stichwahl 0 1 ∧
    arbvgErsterWahlgang [3, 3, 3] 9 = .los [] [0, 1, 2] ∧
    arbvgErsterWahlgang [4] 10 = .nichtGeregelt ∧ arbvgErsterWahlgang [] 10 = .nichtGeregelt ∧
    arbvgErsterWahlgang [5, 0] 10 = .stichwahl 0 1 := by decide +kernel

theorem arbvg_zweiter_wahlgang :
    arbvgZweiterWahlgang 6 4 = .gewaehlt 0 ∧ arbvgZweiterWahlgang 4 6 = .gewaehlt 1 ∧ arbvgZweiterWahlgang 5 5 = .los [] [0, 1] := by
  decide

theorem arbvg_dhondt_rand :
    arbvgVerteilung [80, 100] [1, 1] 1 = .eindeutig [0, 1] ∧ arbvgVerteilung [1, 1] [1, 1] 1 = .los [0, 0] [0, 1] 1 ∧
    arbvgLosAnwenden (.los [2, 0] [0, 1] 1) [1] = some [2, 1] := by decide +kernel

theorem arbvg_wahlvorstand_ohne_stimmen : arbvgWahlvorstandGewaehlt [0, 0] = .los [0, 1] := by decide

/-- Jede der fünf Stellen ist nötig. -/
theorem arbvg_mitteilung_jede_stelle :
    arbvgMitteilungVollstaendig [.betriebsinhaber, .arbeitsinspektorat, .berufsvereinigungen, .interessenvertretung] = false ∧
    arbvgMitteilungVollstaendig [.kundmachungImBetrieb, .arbeitsinspektorat, .berufsvereinigungen, .interessenvertretung] = false ∧
    arbvgMitteilungVollstaendig [.kundmachungImBetrieb, .betriebsinhaber, .arbeitsinspektorat, .interessenvertretung] = false ∧
    arbvgMitteilungVollstaendig [.kundmachungImBetrieb, .betriebsinhaber, .arbeitsinspektorat, .berufsvereinigungen] = false := by
  decide

end AustrianLawLean.ArbVG.Wahlverfahren51
