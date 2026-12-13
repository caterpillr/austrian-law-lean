import AustrianLawLean.Grundlagen.Wertung

/-!
# Privatschulgesetz: Wer eine Privatschule erhalten und leiten darf (§§ 2a, 4, 5 PrivSchG, Fassung bis 31. 12. 2026)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (gelesen über die RIS-Schnittstelle am 13. 12. 2026), CC BY 4.0.
Privatschulgesetz (PrivSchG), BGBl. Nr. 244/1962, Gesetzesnummer `10009266`: § 2a (`NOR12118583`, ab 1. 1. 1994), § 4
(`NOR12118585`, ab 1. 1. 1994, gilt bis 31. 12. 2026), § 5 (`NOR40277607`, ab 20. 5. 2026, gilt bis 31. 12. 2026).
**Künftige Fassung:** Die Novelle BGBl. I Nr. 31/2026 ändert nach § 29 Abs 16 Z 1 (`NOR40277618`) unter anderem § 4 Abs 3 bis 6 und
§ 5 Abs 1 lit c und Abs 4 lit b mit Wirkung vom 1. 1. 2027 (Fassungen im RIS: § 4 `NOR40277606`, § 5 `NOR40277621`). § 4 Abs 1 und 2
bleiben wörtlich gleich. Das Modell bildet die am Stichtag geltende Fassung ab; der Unterschied bei § 5 steht in den
„Nicht modelliert“-Punkten, die Fristen der Novelle in `PrivSchG/Novelle2027.lean`.

Zitate:
* **§ 2a PrivSchG:** „Österreichischen Staatsbürgern und inländischen juristischen Personen sind Staatsangehörige und juristische
  Personen eines Landes, dessen Angehörigen und juristischen Personen Österreich auf Grund eines Staatsvertrages im Rahmen der
  europäischen Integration dieselben Rechte zu gewähren hat wie Inländern und inländischen juristischen Personen, gleichgestellt.“
* **§ 4 Abs 1 PrivSchG:** „Eine Privatschule zu errichten, ist als Schulerhalter – bei Erfüllung der sonstigen in diesem Abschnitt
  festgesetzten Voraussetzungen – berechtigt a) jeder österreichische Staatsbürger, der voll handlungsfähig ist, der in sittlicher
  Hinsicht verläßlich ist und in dessen Person keine Umstände vorliegen, die nachteilige Auswirkungen auf das österreichische
  Schulwesen erwarten lassen; b) jede Gebietskörperschaft, gesetzlich anerkannte Kirche oder Religionsgesellschaft und sonstige
  Körperschaft des öffentlichen Rechts; c) jede sonstige inländische juristische Person, deren vertretungsbefugte Organe die
  Voraussetzungen nach lit. a erfüllen.“
* **§ 4 Abs 2 PrivSchG:** „Andere als österreichische Staatsbürger und andere als inländische juristische Personen können als
  Schulerhalter – bei Erfüllung der sonstigen in diesem Abschnitt festgesetzten Voraussetzungen – Privatschulen errichten, wenn
  sie beziehungsweise ihre vertretungsbefugten Organe in sittlicher Hinsicht verläßlich und keine nachteiligen Auswirkungen auf
  das österreichische Schulwesen zu erwarten sind. Sofern die vertretungsbefugten Organe nicht die österreichische
  Staatsbürgerschaft besitzen und ihren Wohnsitz nicht in Österreich haben, ist von ausländischen juristischen Personen ein
  Zustellungsbevollmächtigter zu bestellen, der die österreichische Staatsbürgerschaft besitzt und seinen Wohnsitz in Österreich
  hat. Durch Staatsverträge (Kulturabkommen) begründete Rechte werden hiedurch nicht berührt.“
* **§ 5 Abs 1 PrivSchG (Auszug):** „Für die pädagogische und schuladministrative Leitung der Privatschule ist ein Leiter zu
  bestellen, a) der die österreichische Staatsbürgerschaft besitzt, b) der die Eignung zum Lehrer in sittlicher Hinsicht
  aufweist, c) der die Lehrbefähigung für die betreffende oder eine verwandte Schulart oder eine sonstige geeignete Befähigung
  nachweist, d) der in der deutschen Sprache Sprachkenntnisse nach zumindest dem Referenzniveau C 1 des Gemeinsamen Europäischen
  Referenzrahmens für Sprachen […] nachweisen kann und e) in dessen Person keine Umstände vorliegen, die nachteilige Auswirkungen
  auf das österreichische Schulwesen erwarten lassen. Das Erfordernis gemäß lit. d wird auch durch einen Nachweis von zumindest
  gleichwertigen Sprachkenntnissen erfüllt. Lit. d gilt nicht für Personen gemäß § 1 Z 2 der Ausländerbeschäftigungsverordnung
  […] sowie für Schulen, die keine gesetzlich geregelte Schulartbezeichnung führen oder durch deren Besuch gemäß § 12 des
  Schulpflichtgesetzes 1985 […] die allgemeine Schulpflicht nicht erfüllt werden kann oder die nach dem vom zuständigen
  Bundesminister erlassenen oder genehmigten Organisationsstatut nicht auf die Erlangung eines Zeugnisses über den erfolgreichen
  Besuch einer Schulstufe oder einer Schulart (Form bzw. Fachrichtung einer Schulart) oder nicht auf den Erwerb der mit der
  erfolgreichen Ablegung einer Reifeprüfung, Reife- und Diplomprüfung, Diplomprüfung oder Abschlussprüfung verbundenen
  Berechtigungen abzielen.“
* **§ 5 Abs 4 PrivSchG:** „Die an der Schule verwendeten Lehrpersonen haben a) die in Abs. 1 lit. a, b und d genannten
  Bedingungen zu erfüllen und b) die Lehrbefähigung für die betreffende oder eine verwandte Schulart oder eine sonstige geeignete
  Befähigung c) sowie Sprachkenntnisse in der deutschen Sprache nach zumindest dem Referenzniveau C 1 des Gemeinsamen Europäischen
  Referenzrahmens für Sprachen […] nachzuweisen.“
* **§ 5 Abs 5 PrivSchG (Auszug):** „Die Schulbehörde kann auf Antrag a) von dem Erfordernis der österreichischen
  Staatsbürgerschaft (Abs. 1 lit. a) b) vom Nachweis gemäß Abs. 4 lit. c 1. für Lehrpersonen an Schulen mit der
  Unterrichtssprache „Englisch“ oder 2. für Lehrpersonen an Schulen, die keine gesetzlich geregelte Schulartbezeichnung führen
  […] Nachsicht erteilen, wenn die Verwendung im Interesse der Schule gelegen ist und öffentliche Interessen der
  Nachsichterteilung nicht entgegenstehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (RIS-Schnittstelle, 13. 12. 2026): Norm „Privatschulgesetz“ beim VwGH (0 Treffer), beim OGH/Justiz (0 Treffer) und beim
VfGH (3 Rechtssätze: G39/76 zu §§ 19 und 21, V7/72 zu § 13 Abs 2 lit b, B178/64 zu § 14 Abs 3; gelesen). Zu §§ 4 und 5 gibt es
danach keine Entscheidung; gesucht wurde nach der Norm, nicht nach Schlagworten wie „sittlich verlässlich“.

## Befunde

* **Der öffentlich-rechtliche Schulerhalter hat keine persönliche Schranke (`oeffentlich_immer_berechtigt`):** Für eine
  Gebietskörperschaft, Kirche oder sonstige Körperschaft des öffentlichen Rechts nennt § 4 Abs 1 lit b keine weitere Bedingung; im
  Modell ist sie berechtigt, wie auch immer die Wertungen ausfallen. Das gilt nur für die Person des Schulerhalters; die
  „sonstigen in diesem Abschnitt festgesetzten Voraussetzungen“ (Leiter, Räume, Anzeige) bleiben.
* **Feststehendes schlägt Offenes (`fehlende_handlungsfaehigkeit_schlaegt_offen`):** Ein Staatsbürger, der nicht voll
  handlungsfähig ist, ist nicht berechtigt, auch wenn „sittlich verlässlich“ und „keine nachteiligen Auswirkungen“ noch offen sind.
* **Eine Lücke im Wortlaut (`inlaendische_jp_ohne_lit_a_organe_ungeregelt`):** Eine inländische juristische Person, deren
  vertretungsbefugte Organe nicht alle Voraussetzungen der lit a erfüllen (etwa weil ein Organ nicht Staatsbürger ist), fällt
  weder unter lit c noch unter Abs 2 („andere als … inländische juristische Personen“). Das Modell sagt dazu `none`, nicht „nein“
  (Lesart (4), keine Rechtsprechung gefunden; Auslegung und Praxis der Schulbehörden sind nicht geprüft). Ist zugleich die
  Verlässlichkeit oder das Fehlen nachteiliger Auswirkungen feststehend verneint, ist das Ergebnis `nein` (`luecke_nein_schlaegt`):
  Dann fehlt eine Voraussetzung auf jedem denkbaren Weg.
* **Abs 2 fordert keine volle Handlungsfähigkeit (`auslaender_ohne_handlungsfaehigkeit_geprueft`):** Nur für Staatsbürger nennt der
  Wortlaut die volle Handlungsfähigkeit; für die anderen Personen steht in Abs 2 nur Verlässlichkeit und das Fehlen nachteiliger
  Auswirkungen. Das Modell folgt dem Wortlaut; ob die Handlungsfähigkeit anders (etwa über das Personalstatut) verlangt wird, ist
  nicht gesucht.
* **Die Sprachgrenze liegt bei C 1 (`sprache_grenze`):** Der Leiter erfüllt lit d mit Niveau C 1 oder C 2, nicht mit B 2; der
  gleichwertige Nachweis genügt auch bei B 2.
* **Die Sprachpflicht entfällt für Schulen ohne Schulartbezeichnung (`leiter_sprache_entfaellt_schule`):** Wer eine Schule ohne
  gesetzlich geregelte Schulartbezeichnung leitet, braucht das Niveau nicht nachzuweisen; für Lehrpersonen gilt nach dem Wortlaut
  des Abs 4 lit c dagegen nur die Nachsicht, und diese setzt eine Schule nach Abs 5 lit b voraus
  (`lehrperson_ausnahme_nicht_uebertragen`).

**Lesarten:** (1) Im letzten Satz des § 5 Abs 1 nennt die dritte Alternative Schulen, die „nach dem … Organisationsstatut nicht auf“
ein Zeugnis „oder nicht auf“ die Berechtigungen abzielen. Das Modell nimmt an, dass jede Schule mit Organisationsstatut keine
gesetzlich geregelte Schulartbezeichnung führt (§ 14 Abs 2: „keiner öffentlichen Schulart entsprechen“; § 11 Abs 2 lit a verlangt
für die Schulartbezeichnung die Übereinstimmung mit gleichartigen öffentlichen Schulen). Dann fällt sie schon unter die erste
Alternative, und die Auslegung von „nicht … oder nicht“ (ein Ausfall genügt oder beide) wirkt sich im Modell nicht aus; die dritte
Alternative ist deshalb nicht eigens modelliert. (2) § 5 Abs 4 lit a verweist auf Abs 1 lit d, lit c verlangt den Nachweis aber ein
zweites Mal ohne Ausnahme. Das Modell wendet auf Lehrpersonen nur Abs 4 lit c an (Nachweis, gleichwertiger Nachweis oder Nachsicht
nach Abs 5 lit b) und übernimmt weder die Schulausnahme noch die Ausnahme für Personen nach der Ausländerbeschäftigungsverordnung
(`personNachAuslBV`). (3) Der Bescheid über eine Nachsicht ist eine Tatsache (`nachsicht…`); ob er zu erteilen ist, ist Ermessen
der Behörde und nicht modelliert; die Nachsicht vom Sprachnachweis wirkt im Modell nur an Schulen nach Abs 5 lit b (Unterrichtssprache
Englisch oder Schule ohne gesetzlich geregelte Schulartbezeichnung oder ohne Erfüllbarkeit der Schulpflicht; für die dritte
Alternative siehe Lesart (1)). (4) Inländische juristische Personen, deren Organe die Voraussetzungen der lit a nicht alle erfüllen:
Der Wortlaut ordnet sie keiner Gruppe zu; das Modell gibt `none` aus. Näherliegend könnte „nicht berechtigt“ sein, weil nur die
aufgezählten Personen berechtigt sind; eine Entscheidung dazu ist nicht gefunden.

## Nicht modelliert

* Die Fassung ab 1. 1. 2027: § 5 Abs 1 lit c und Abs 4 lit b (Lehrbefähigung für allgemeinbildende Pflichtschulen gilt dort
  jedenfalls als erbracht), § 4 Abs 3 bis 6 (technische Voraussetzungen, Wechsel des Schulerhalters).
* § 4 Abs 2 Satz 3 (durch Staatsverträge begründete Rechte bleiben unberührt), § 4 Abs 3 bis 5 (Aufgaben, Anzeigepflichten, Enthaltung von Einflussnahme) und die Frage, was „sittlich verlässlich“ und „nachteilige
  Auswirkungen auf das österreichische Schulwesen“ bedeuten (Wertungen, Voreinstellung `offen`).
* Wer als „vertretungsbefugtes Organ“ zählt, und die Staatsverträge im Sinn des § 2a (nur als Tatsache `gleichgestellt`).
* Der Nachweis der Voraussetzungen und das Verfahren (siehe `PrivSchG/Errichtung.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PrivSchG.Schulerhalter

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Art des Schulerhalters nach § 4 Abs 1 und 2: Staatsbürger (lit a), Körperschaft des öffentlichen Rechts (lit b), sonstige
    inländische juristische Person (lit c), andere natürliche Person oder ausländische juristische Person (Abs 2). -/
inductive Art where
  /-- Österreichischer Staatsbürger (§ 4 Abs 1 lit a). -/
  | staatsbuerger
  /-- Gebietskörperschaft, gesetzlich anerkannte Kirche oder Religionsgesellschaft, sonstige Körperschaft des öffentlichen
      Rechts (§ 4 Abs 1 lit b). -/
  | oeffentlichRechtlich
  /-- Sonstige inländische juristische Person (§ 4 Abs 1 lit c). -/
  | inlaendischeJP
  /-- Andere natürliche Person als ein österreichischer Staatsbürger (§ 4 Abs 2). -/
  | andereNatuerlichePerson
  /-- Andere juristische Person als eine inländische (§ 4 Abs 2). -/
  | auslaendischeJP
  deriving DecidableEq, Repr

/-- Eingaben für die Berechtigung als Schulerhalter. Tatsachen sind Pflichtfelder, Wertungen haben die Voreinstellung `offen`. -/
structure Schulerhalter where
  /-- Art nach § 4 Abs 1 und 2. -/
  art : Art
  /-- § 2a: Staatsangehöriger oder juristische Person eines Landes, dem Österreich auf Grund eines Staatsvertrags im Rahmen
      der europäischen Integration dieselben Rechte zu gewähren hat; wirkt nur bei den Arten des Abs 2. -/
  gleichgestellt : Bool
  /-- Natürliche Person: voll handlungsfähig; bei einer juristischen Person (lit c): alle vertretungsbefugten Organe sind
      österreichische Staatsbürger (oder nach § 2a gleichgestellt) und voll handlungsfähig, also „die Voraussetzungen nach
      lit. a“ ohne die beiden Wertungen. -/
  handlungsfaehigOderOrganeLitA : Bool
  /-- Ausländische juristische Person: Die vertretungsbefugten Organe sind Staatsbürger oder haben ihren Wohnsitz in Österreich
      (§ 4 Abs 2 Satz 2, Gegenteil der dortigen Bedingung). -/
  organeStaatsbuergerOderWohnsitzInland : Bool
  /-- Ausländische juristische Person: Ein Zustellungsbevollmächtigter mit österreichischer Staatsbürgerschaft und Wohnsitz in
      Österreich ist bestellt. -/
  zustellungsbevollmaechtigter : Bool
  /-- „in sittlicher Hinsicht verläßlich“ (bei juristischen Personen: ihre Organe). Wertung. -/
  verlaesslich : Wertung := .offen
  /-- „keine Umstände […], die nachteilige Auswirkungen auf das österreichische Schulwesen erwarten lassen“. Wertung. -/
  keineNachteile : Wertung := .offen

/-- § 2a: Die Art, die für die Anwendung des § 4 gilt: eine gleichgestellte andere natürliche Person zählt als Staatsbürger,
    eine gleichgestellte ausländische juristische Person als inländische. -/
def Schulerhalter.wirksameArt (s : Schulerhalter) : Art :=
  match s.art, s.gleichgestellt with
  | .andereNatuerlichePerson, true => .staatsbuerger
  | .auslaendischeJP, true => .inlaendischeJP
  | a, _ => a

/-- Ob der Wortlaut des § 4 diese Eingabe regelt: Eine inländische juristische Person, deren Organe die Voraussetzungen der lit a
    nicht alle erfüllen, ist weder von lit c noch von Abs 2 („andere als … inländische juristische Personen“) erfasst. -/
def Schulerhalter.geregelt (s : Schulerhalter) : Bool :=
  !(s.wirksameArt == .inlaendischeJP && !s.handlungsfaehigOderOrganeLitA)

/-- Die feststehende Bedingung des § 4 für die wirksame Art: bei Staatsbürgern (lit a) und inländischen juristischen Personen
    (lit c) die volle Handlungsfähigkeit (bzw. die Voraussetzungen der lit a für die Organe, ohne die beiden Wertungen), bei
    anderen natürlichen Personen keine (Abs 2 Satz 1 nennt keine), bei ausländischen juristischen Personen (Abs 2 Satz 2) Organe
    mit Staatsbürgerschaft oder Wohnsitz im Inland oder ein Zustellungsbevollmächtigter. -/
def Schulerhalter.fest (s : Schulerhalter) : Bool :=
  match s.wirksameArt with
  | .oeffentlichRechtlich => true
  | .staatsbuerger | .inlaendischeJP => s.handlungsfaehigOderOrganeLitA
  | .andereNatuerlichePerson => true
  | .auslaendischeJP => s.organeStaatsbuergerOderWohnsitzInland || s.zustellungsbevollmaechtigter

/-- § 4 Abs 1 und 2: Berechtigung des Schulerhalters als Wertung. `none` heißt: Der Wortlaut regelt diesen Fall nicht
    (`Schulerhalter.geregelt`, Lesart (4)); das ist nicht „nein“ und nicht „erlaubt“, außer eine der beiden Wertungen ist
    feststehend verneint: Dann fehlt eine Voraussetzung auf jedem Weg, und das Ergebnis ist `nein`. Feststehende Mängel
    (`Schulerhalter.fest`) werden vor den offenen Wertungen ausgewertet (Kleene-`und`), eine Körperschaft des öffentlichen
    Rechts (lit b) braucht nichts. -/
def berechtigung (s : Schulerhalter) : Option Wertung :=
  if s.geregelt then
    some (match s.wirksameArt with
      | .oeffentlichRechtlich => .ja
      | _ => und (ofBool s.fest) (und s.verlaesslich s.keineNachteile))
  else if s.verlaesslich = .nein || s.keineNachteile = .nein then some .nein
  else none

/-- Kurzform zum Aufbau einer Eingabe (Reihenfolge: Art, gleichgestellt, Handlungsfähigkeit bzw. Organe lit a, Organe mit
    Inlandsbezug, Zustellungsbevollmächtigter, Verlässlichkeit, keine Nachteile). -/
def Schulerhalter.mk' (a : Art) (g h o z : Bool) (v k : Wertung := .offen) : Schulerhalter :=
  ⟨a, g, h, o, z, v, k⟩

/-- Muster: ein voll handlungsfähiger Staatsbürger mit entschiedenen Wertungen. -/
def musterStaatsbuerger : Schulerhalter :=
  (Schulerhalter.mk' .staatsbuerger false true true false .ja .ja)

/-- Muster: ein Verein als inländische juristische Person, dessen Organe die Voraussetzungen der lit a erfüllen. -/
def musterVerein : Schulerhalter :=
  { musterStaatsbuerger with art := .inlaendischeJP }

/-- Muster: eine ausländische juristische Person mit Organen im Ausland und ohne Zustellungsbevollmächtigten. -/
def musterAuslaendischeJP : Schulerhalter :=
  { musterStaatsbuerger with art := .auslaendischeJP, organeStaatsbuergerOderWohnsitzInland := false }

/-- § 4 Abs 1 lit b: Eine Körperschaft des öffentlichen Rechts ist als Schulerhalter berechtigt, wie auch immer die beiden
    Wertungen ausfallen und auch wenn sie `offen` sind (für alle Eingaben dieser Art ohne § 2a-Wirkung). -/
theorem oeffentlich_immer_berechtigt (s : Schulerhalter) (h : s.art = .oeffentlichRechtlich) :
    berechtigung s = some .ja := by
  obtain ⟨art, g, a, b, c, v, k⟩ := s
  simp only [] at h
  subst h
  simp [berechtigung, Schulerhalter.geregelt, Schulerhalter.wirksameArt]

/-- Beispiel zu `oeffentlich_immer_berechtigt`: Eine Gemeinde mit offenen Wertungen ist berechtigt. -/
example : berechtigung (Schulerhalter.mk' .oeffentlichRechtlich false false false false) = some .ja := rfl

/-- § 4 Abs 1 lit a: Ein Staatsbürger, der nicht voll handlungsfähig ist, ist nicht berechtigt, auch wenn beide Wertungen
    offen sind (Feststehendes schlägt Offenes). -/
theorem fehlende_handlungsfaehigkeit_schlaegt_offen (s : Schulerhalter) (h : s.art = .staatsbuerger)
    (hh : s.handlungsfaehigOderOrganeLitA = false) : berechtigung s = some .nein := by
  obtain ⟨art, g, a, b, c, v, k⟩ := s
  simp only [] at h hh
  subst h hh
  simp [berechtigung, Schulerhalter.geregelt, Schulerhalter.wirksameArt, Schulerhalter.fest, ofBool, und]

/-- Beispiel zu `fehlende_handlungsfaehigkeit_schlaegt_offen`: Mit offenen Wertungen (Voreinstellung) bleibt es bei „nein“. -/
example : berechtigung (Schulerhalter.mk' .staatsbuerger false false true false) = some .nein := rfl

/-- Nicht-Leerheit der Ausgänge `ja`, `nein`, `offen` und `none`: Staatsbürger mit entschiedenen Wertungen (ja), mit
    verneinter Verlässlichkeit (nein), mit offener Verlässlichkeit (offen), inländische juristische Person mit einem Organ, das
    lit a nicht erfüllt (none). -/
theorem berechtigung_ausgaenge :
    berechtigung musterStaatsbuerger = some .ja ∧
    berechtigung { musterStaatsbuerger with verlaesslich := .nein } = some .nein ∧
    berechtigung { musterStaatsbuerger with verlaesslich := .offen } = some .offen ∧
    berechtigung { musterVerein with handlungsfaehigOderOrganeLitA := false } = none := by
  decide

/-- Eine inländische juristische Person, deren Organe die Voraussetzungen der lit a nicht alle erfüllen, ist im Wortlaut nicht
    geregelt: Das Modell liefert `none`, nicht „nein“ (Lesart, siehe Kopf). -/
theorem inlaendische_jp_ohne_lit_a_organe_ungeregelt (s : Schulerhalter) (h : s.art = .inlaendischeJP)
    (hg : s.gleichgestellt = false) (ho : s.handlungsfaehigOderOrganeLitA = false) (hv : s.verlaesslich ≠ .nein)
    (hk : s.keineNachteile ≠ .nein) : berechtigung s = none := by
  obtain ⟨art, g, a, b, c, v, k⟩ := s
  simp only [] at h hg ho hv hk
  subst h hg ho
  simp [berechtigung, Schulerhalter.geregelt, Schulerhalter.wirksameArt, hv, hk]

/-- Ist in der Lücke zugleich die Verlässlichkeit oder das Fehlen nachteiliger Auswirkungen feststehend verneint, ist das Ergebnis
    `nein`, nicht `none`: Feststehendes schlägt die Lücke. -/
theorem luecke_nein_schlaegt :
    berechtigung (Schulerhalter.mk' .inlaendischeJP false false true false .nein .offen) = some .nein ∧
    berechtigung (Schulerhalter.mk' .inlaendischeJP false false true false .offen .nein) = some .nein ∧
    berechtigung (Schulerhalter.mk' .inlaendischeJP false false true false .offen .offen) = none := by
  decide

/-- § 4 Abs 2 Satz 1: Für andere natürliche Personen steht die volle Handlungsfähigkeit nicht im Wortlaut: Auch ohne sie ist
    bei entschiedenen Wertungen das Ergebnis `ja` (Wortlaut; Auslegung nicht geprüft, siehe Befunde). -/
theorem auslaender_ohne_handlungsfaehigkeit_geprueft :
    berechtigung (Schulerhalter.mk' .andereNatuerlichePerson false false true false .ja .ja) = some .ja := by
  decide

/-- § 4 Abs 2 Satz 2: Eine ausländische juristische Person, deren Organe weder Staatsbürger sind noch ihren Wohnsitz im Inland
    haben, braucht einen Zustellungsbevollmächtigten; fehlt er, ist sie nicht berechtigt, auch bei offenen Wertungen. -/
theorem zustellungsbevollmaechtigter_noetig (s : Schulerhalter) (h : s.art = .auslaendischeJP)
    (hg : s.gleichgestellt = false) (ho : s.organeStaatsbuergerOderWohnsitzInland = false)
    (hz : s.zustellungsbevollmaechtigter = false) : berechtigung s = some .nein := by
  obtain ⟨art, g, a, b, c, v, k⟩ := s
  simp only [] at h hg ho hz
  subst h hg ho hz
  simp [berechtigung, Schulerhalter.geregelt, Schulerhalter.wirksameArt, Schulerhalter.fest, ofBool, und]

/-- Beispiel zu `zustellungsbevollmaechtigter_noetig` und seine Gegenprobe mit Bevollmächtigtem. -/
example : berechtigung musterAuslaendischeJP = some .nein ∧
    berechtigung { musterAuslaendischeJP with zustellungsbevollmaechtigter := true } = some .ja := by decide

/-- § 2a: Eine gleichgestellte andere natürliche Person wird wie ein Staatsbürger behandelt: Ohne volle Handlungsfähigkeit ist
    sie dann nicht berechtigt (anders als ohne Gleichstellung, `auslaender_ohne_handlungsfaehigkeit_geprueft`). -/
theorem gleichstellung_verlangt_handlungsfaehigkeit :
    berechtigung (Schulerhalter.mk' .andereNatuerlichePerson true false true false .ja .ja) = some .nein := by
  decide

/-- **Monotonie:** Wird eine offene Wertung entschieden, ändert sich ein entschiedenes Ergebnis nicht (die Berechtigung
    verfeinert sich). Für Eingaben, die sich nur in den beiden Wertungen unterscheiden. -/
theorem berechtigung_monoton (s s' : Schulerhalter) (hart : s'.art = s.art) (hg : s'.gleichgestellt = s.gleichgestellt)
    (hh : s'.handlungsfaehigOderOrganeLitA = s.handlungsfaehigOderOrganeLitA)
    (ho : s'.organeStaatsbuergerOderWohnsitzInland = s.organeStaatsbuergerOderWohnsitzInland)
    (hz : s'.zustellungsbevollmaechtigter = s.zustellungsbevollmaechtigter)
    (hv : s.verlaesslich ⊑ s'.verlaesslich) (hk : s.keineNachteile ⊑ s'.keineNachteile) :
    ∀ w, berechtigung s = some w → ∃ w', berechtigung s' = some w' ∧ w ⊑ w' := by
  intro w hw
  have h1 : s'.wirksameArt = s.wirksameArt := by simp [Schulerhalter.wirksameArt, hart, hg]
  have h2 : s'.geregelt = s.geregelt := by simp [Schulerhalter.geregelt, h1, hh]
  have h3 : s'.fest = s.fest := by simp [Schulerhalter.fest, h1, hh, ho, hz]
  unfold berechtigung at hw ⊢
  by_cases hgr : s.geregelt = true
  · rw [h2, h3, h1]
    simp only [hgr, ite_true, Option.some.injEq] at hw ⊢
    cases ha : s.wirksameArt <;> simp only [ha] at hw ⊢
    · exact ⟨_, rfl, hw ▸ und_mono (verfeinert_refl _) (und_mono hv hk)⟩
    · exact ⟨_, rfl, hw ▸ verfeinert_refl _⟩
    · exact ⟨_, rfl, hw ▸ und_mono (verfeinert_refl _) (und_mono hv hk)⟩
    · exact ⟨_, rfl, hw ▸ und_mono (verfeinert_refl _) (und_mono hv hk)⟩
    · exact ⟨_, rfl, hw ▸ und_mono (verfeinert_refl _) (und_mono hv hk)⟩
  · have hgf : s.geregelt = false := by simpa using hgr
    have hgf' : s'.geregelt = false := by rw [h2]; exact hgf
    simp only [hgf, hgf', Bool.false_eq_true, ↓reduceIte] at hw ⊢
    -- Lücke: nur das Ergebnis `some .nein` ist möglich, und es bleibt bei Verfeinerung
    by_cases hn : (s.verlaesslich = .nein || s.keineNachteile = .nein) = true
    · have hn' : (s'.verlaesslich = .nein || s'.keineNachteile = .nein) = true := by
        simp only [Bool.or_eq_true, decide_eq_true_eq] at hn ⊢
        rcases hn with hn | hn
        · left; rcases hv with hv | hv
          · rw [hn] at hv; exact absurd hv (by decide)
          · rw [← hv]; exact hn
        · right; rcases hk with hk | hk
          · rw [hn] at hk; exact absurd hk (by decide)
          · rw [← hk]; exact hn
      simp only [hn, hn', ↓reduceIte, Option.some.injEq] at hw ⊢
      exact ⟨.nein, rfl, hw ▸ verfeinert_refl _⟩
    · simp [hn] at hw

/-! ## Leiter und Lehrpersonen (§ 5 Abs 1, 4, 5) -/

/-- Niveaustufen des Gemeinsamen Europäischen Referenzrahmens für Sprachen (GER). -/
inductive Niveau where
  | a1 | a2 | b1 | b2 | c1 | c2
  deriving DecidableEq, Repr

/-- Rang der Niveaustufe (A 1 = 1 bis C 2 = 6). -/
def Niveau.rang : Niveau → Nat
  | .a1 => 1 | .a2 => 2 | .b1 => 3 | .b2 => 4 | .c1 => 5 | .c2 => 6

/-- § 5 Abs 1 lit d: „zumindest dem Referenzniveau C 1“. -/
def Niveau.mindestensC1 (n : Niveau) : Bool := decide (5 ≤ n.rang)

/-- Die Schule, an der die Person tätig ist, soweit § 5 Abs 1 letzter Satz und Abs 5 lit b darauf abstellen. -/
structure Schule where
  /-- Die Schule führt eine gesetzlich geregelte Schulartbezeichnung. (Eine Schule mit Organisationsstatut führt im Modell keine,
      Lesart (1).) -/
  gesetzlicheSchulartbezeichnung : Bool
  /-- Durch den Besuch kann die allgemeine Schulpflicht nach § 12 SchPflG 1985 erfüllt werden. -/
  schulpflichtErfuellbar : Bool
  /-- Die Unterrichtssprache der Schule ist „Englisch“ (§ 5 Abs 5 lit b Z 1). -/
  unterrichtsspracheEnglisch : Bool
  deriving DecidableEq, Repr

/-- Eine Person als Leiter oder Lehrperson. -/
structure Person where
  /-- Österreichischer Staatsbürger (§ 5 Abs 1 lit a). -/
  staatsbuerger : Bool
  /-- Nach § 2a gleichgestellt. -/
  gleichgestellt : Bool
  /-- Ein Bescheid nach § 5 Abs 5 lit a (Nachsicht von der Staatsbürgerschaft) liegt vor. -/
  nachsichtStaatsbuergerschaft : Bool
  /-- Erreichtes Niveau der deutschen Sprache. -/
  niveau : Niveau
  /-- Ein Nachweis „von zumindest gleichwertigen Sprachkenntnissen“ liegt vor (§ 5 Abs 1 Satz 2). -/
  gleichwertigerNachweis : Bool
  /-- Die Person ist eine Person nach § 1 Z 2 der Ausländerbeschäftigungsverordnung (§ 5 Abs 1 Satz 3). -/
  personNachAuslBV : Bool
  /-- Ein Bescheid nach § 5 Abs 5 lit b (Nachsicht vom Sprachnachweis) liegt vor. -/
  nachsichtSprache : Bool
  /-- „Eignung zum Lehrer in sittlicher Hinsicht“. Wertung. -/
  sittlichGeeignet : Wertung := .offen
  /-- „Lehrbefähigung für die betreffende oder eine verwandte Schulart oder eine sonstige geeignete Befähigung“ nachgewiesen.
      Wertung. -/
  befaehigung : Wertung := .offen
  /-- Keine Umstände, die nachteilige Auswirkungen auf das österreichische Schulwesen erwarten lassen (lit e; nur für
      Leiter). Wertung. -/
  keineNachteile : Wertung := .offen

/-- § 5 Abs 1 lit a mit § 2a und Abs 5 lit a: Staatsbürger, gleichgestellt oder mit Nachsicht. -/
def Person.staatsangehoerigkeitOk (p : Person) : Bool :=
  p.staatsbuerger || p.gleichgestellt || p.nachsichtStaatsbuergerschaft

/-- § 5 Abs 1 lit d samt Satz 2: Niveau C 1 oder gleichwertiger Nachweis. -/
def Person.sprachnachweis (p : Person) : Bool := p.niveau.mindestensC1 || p.gleichwertigerNachweis

/-- § 5 Abs 1 Satz 3: Lit d gilt nicht für Personen nach § 1 Z 2 AuslBVO und nicht für Schulen ohne gesetzlich geregelte
    Schulartbezeichnung oder solche, an denen die Schulpflicht nicht erfüllt werden kann. Die dritte Alternative (Organisationsstatut
    ohne Ziel Zeugnis oder Berechtigungen) ist nicht eigens modelliert, weil jede Schule mit Statut im Modell keine
    Schulartbezeichnung führt (Lesart (1)). -/
def sprachpflichtEntfaellt (p : Person) (sch : Schule) : Bool :=
  p.personNachAuslBV || !sch.gesetzlicheSchulartbezeichnung || !sch.schulpflichtErfuellbar

/-- § 5 Abs 5 lit b: Nachsicht vom Sprachnachweis nach Abs 4 lit c kommt nur für Lehrpersonen an Schulen mit der Unterrichtssprache
    „Englisch“ (Z 1) oder an Schulen ohne gesetzlich geregelte Schulartbezeichnung oder ohne Erfüllbarkeit der Schulpflicht (Z 2)
    in Betracht (Lesart (3)). -/
def nachsichtMoeglich (sch : Schule) : Bool :=
  sch.unterrichtsspracheEnglisch || !sch.gesetzlicheSchulartbezeichnung || !sch.schulpflichtErfuellbar

/-- § 5 Abs 1 lit a bis e: Der Leiter erfüllt die Bedingungen (Kleene-Verknüpfung: Feststehendes schlägt Offenes). -/
def leiterGeeignet (p : Person) (sch : Schule) : Wertung :=
  und (ofBool p.staatsangehoerigkeitOk)
    (und p.sittlichGeeignet
      (und p.befaehigung (und (ofBool (sprachpflichtEntfaellt p sch || p.sprachnachweis)) p.keineNachteile)))

/-- § 5 Abs 4 lit a bis c: Die Lehrperson erfüllt die Bedingungen. Lesart (2): Nach lit c ist der Sprachnachweis ohne die
    Schulausnahme und ohne die Ausnahme für Personen nach der AuslBVO des Abs 1 zu führen; ihn ersetzt nur der gleichwertige
    Nachweis oder die Nachsicht nach Abs 5 lit b, und diese wirkt nur an Schulen nach `nachsichtMoeglich`. -/
def lehrpersonGeeignet (p : Person) (sch : Schule) : Wertung :=
  und (ofBool p.staatsangehoerigkeitOk)
    (und p.sittlichGeeignet
      (und p.befaehigung (ofBool (p.sprachnachweis || (p.nachsichtSprache && nachsichtMoeglich sch)))))

/-- Muster: eine Person ohne Nachsichten, mit C 1 und entschiedenen Wertungen. -/
def musterPerson : Person :=
  ⟨true, false, false, .c1, false, false, false, .ja, .ja, .ja⟩

/-- Muster: eine Schule mit gesetzlich geregelter Schulartbezeichnung. -/
def musterSchule : Schule := ⟨true, true, false⟩

/-- § 5 Abs 1 lit d: Die Grenze liegt bei C 1: B 2 genügt nicht, C 1 und C 2 genügen, B 2 mit gleichwertigem Nachweis genügt. -/
theorem sprache_grenze :
    ({ musterPerson with niveau := .b2 } : Person).sprachnachweis = false ∧
    ({ musterPerson with niveau := .c1 } : Person).sprachnachweis = true ∧
    ({ musterPerson with niveau := .c2 } : Person).sprachnachweis = true ∧
    ({ musterPerson with niveau := .b2, gleichwertigerNachweis := true } : Person).sprachnachweis = true := by
  decide

/-- Der Leiter mit B 2 an einer Schule mit gesetzlich geregelter Schulartbezeichnung ist nicht geeignet, bei C 1 geeignet. -/
theorem leiter_b2_nicht_c1_ja :
    leiterGeeignet { musterPerson with niveau := .b2 } musterSchule = .nein ∧
    leiterGeeignet musterPerson musterSchule = .ja := by
  decide

/-- § 5 Abs 1 Satz 3: Für den Leiter einer Schule ohne gesetzlich geregelte Schulartbezeichnung entfällt die Sprachpflicht: Mit B 2
    ist er an einer solchen Schule geeignet (bei sonst entschiedenen Wertungen). -/
theorem leiter_sprache_entfaellt_schule :
    leiterGeeignet { musterPerson with niveau := .b2 } { musterSchule with gesetzlicheSchulartbezeichnung := false } = .ja := by
  decide

/-- Die Schulausnahme wird für die Lehrperson nicht übernommen (Lesart (2)): Dieselbe Person mit B 2 ist als Lehrperson auch an einer
    Schule ohne Schulartbezeichnung nicht geeignet, solange keine Nachsicht nach Abs 5 lit b vorliegt; mit Nachsicht ist sie es,
    aber nur an einer Schule nach Abs 5 lit b (nicht an einer mit gesetzlich geregelter Schulartbezeichnung und Unterrichtssprache
    Deutsch). Auch die Ausnahme für Personen nach der AuslBVO wird nicht übernommen. -/
theorem lehrperson_ausnahme_nicht_uebertragen :
    lehrpersonGeeignet { musterPerson with niveau := .b2 } { musterSchule with gesetzlicheSchulartbezeichnung := false } = .nein ∧
    lehrpersonGeeignet { musterPerson with niveau := .b2, nachsichtSprache := true }
      { musterSchule with gesetzlicheSchulartbezeichnung := false } = .ja ∧
    lehrpersonGeeignet { musterPerson with niveau := .b2, nachsichtSprache := true } musterSchule = .nein ∧
    lehrpersonGeeignet { musterPerson with niveau := .b2, personNachAuslBV := true }
      { musterSchule with gesetzlicheSchulartbezeichnung := false } = .nein := by
  decide

/-- § 5 Abs 1 lit a: Ein Leiter ohne Staatsbürgerschaft, Gleichstellung und Nachsicht ist nicht geeignet, auch wenn alle Wertungen
    offen sind (Feststehendes schlägt Offenes); mit Nachsicht nach Abs 5 lit a hängt es wieder an den Wertungen. -/
theorem leiter_ohne_staatsangehoerigkeit_schlaegt_offen :
    leiterGeeignet ⟨false, false, false, .c1, false, false, false, .offen, .offen, .offen⟩ musterSchule = .nein ∧
    leiterGeeignet ⟨false, false, true, .c1, false, false, false, .offen, .ja, .ja⟩ musterSchule = .offen := by
  decide

/-- **Monotonie des Leiter-Ergebnisses:** Wird eine der drei Wertungen entschieden, verfeinert sich das Ergebnis. -/
theorem leiterGeeignet_monoton (p p' : Person) (sch : Schule) (h1 : p.sittlichGeeignet ⊑ p'.sittlichGeeignet)
    (h2 : p.befaehigung ⊑ p'.befaehigung) (h3 : p.keineNachteile ⊑ p'.keineNachteile)
    (hs : p'.staatsbuerger = p.staatsbuerger) (hg : p'.gleichgestellt = p.gleichgestellt)
    (hn : p'.nachsichtStaatsbuergerschaft = p.nachsichtStaatsbuergerschaft) (hv : p'.niveau = p.niveau)
    (hw : p'.gleichwertigerNachweis = p.gleichwertigerNachweis) (ha : p'.personNachAuslBV = p.personNachAuslBV) :
    leiterGeeignet p sch ⊑ leiterGeeignet p' sch := by
  have e1 : p'.staatsangehoerigkeitOk = p.staatsangehoerigkeitOk := by simp [Person.staatsangehoerigkeitOk, hs, hg, hn]
  have e2 : p'.sprachnachweis = p.sprachnachweis := by simp [Person.sprachnachweis, hv, hw]
  have e3 : sprachpflichtEntfaellt p' sch = sprachpflichtEntfaellt p sch := by simp [sprachpflichtEntfaellt, ha]
  unfold leiterGeeignet
  rw [e1, e2, e3]
  exact und_mono (verfeinert_refl _) (und_mono h1 (und_mono h2 (und_mono (verfeinert_refl _) h3)))

/-- Nicht-Leerheit von `leiterGeeignet_monoton`: ein Fall mit offener und eine Verfeinerung mit entschiedener Wertung. -/
example : leiterGeeignet { musterPerson with sittlichGeeignet := .offen } musterSchule = .offen ∧
    leiterGeeignet musterPerson musterSchule = .ja ∧
    ((Wertung.offen : Wertung) ⊑ .ja) := by
  decide


end AustrianLawLean.PrivSchG.Schulerhalter
