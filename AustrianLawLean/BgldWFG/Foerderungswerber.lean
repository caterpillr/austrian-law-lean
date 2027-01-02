import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Wohnbauförderungsgesetz 2018: wer gefördert werden kann und Fördervoraussetzungen (§§ 3 Z 10, 13, 14, 18)

Fassung: RIS, Landesrecht Burgenland, Burgenländisches Wohnbauförderungsgesetz 2018 (Gesetzesnummer `20001187`), abgefragt am
28. Dezember 2026. §§ 3, 13, 14 und 18 in der Stammfassung (`LBG40020305`, `LBG40020315`, `LBG40020316`, `LBG40020320`), in
Kraft rückwirkend mit 1. September 2018 (§ 23 Abs 1).

* **§ 13 Abs 1** (`LBG40020315`): „Förderungen dürfen nur gewährt werden: 1. Natürlichen Personen, die die österreichische
  Staatsbürgerschaft besitzen oder solchen Personen gleichgestellt sind, nach dem Recht der Europäischen Union, aufgrund eines
  Staatsvertrages, des Abkommens zur Schaffung des Europäischen Wirtschaftsraumes“ oder des Abkommens mit der Schweiz (lit a bis
  e); „2. Österreichischen Staatsbürgerinnen oder Staatsbürgern, die sich zu Interessensgemeinschaften zusammengeschlossen
  haben“ (Sanierung im Gesamtschuldverhältnis); „3. Gemeinden und nach dem Wohnungsgemeinnützigkeitsgesetz (WGG) anerkannte
  gemeinnützige Bauvereinigung“; „4. Sonstigen Bauträgerinnen oder Bauträgern im Sinne des Bauträgervertragsgesetzes, mit dem
  Sitz im Inland oder in einem anderen EU-Mitgliedsstaat“; 5. andere juristische Personen und Personengesellschaften mit Sitz
  im Inland oder einem EU-Mitgliedstaat; „6. Anderen juristischen Personen, die gemeinnützigen (sozialen, karitativen) Zwecken
  dienen, für die Errichtung und Sanierung von Wohnheimen.“
* **§ 13 Abs 2:** „Österreichischen Staatsbürgerinnen und Staatsbürgern gemäß Abs. 1 Z 1 sind gleichgestellt“: Asylberechtigte
  und subsidiär Schutzberechtigte sowie zurückgekehrte Vertriebene.
* **§ 14 Abs 1** (`LBG40020316`): nur, wenn die Wohnung „zur Deckung des ständigen, dringenden Wohnbedarfes benötigt“ wird.
  **Abs 2:** das höchstzulässige Haushaltseinkommen der Richtlinien „darf nicht überschritten werden“. **Abs 3:** „muss
  unmittelbar vor Einbringung des Ansuchens um Gewährung einer Förderung mindestens zwei Jahre ununterbrochen und rechtmäßig
  den Hauptwohnsitz in Österreich begründet haben und Einkünfte beziehen, die der Einkommensteuer in Österreich unterliegen
  oder auf Grund der Ausübung einer Erwerbstätigkeit Beiträge an die gesetzliche Sozialversicherung in Österreich entrichtet
  haben und nunmehr Leistungen aus dieser erhalten. Einkünfte auf Grundlage anderer landes- oder bundesgesetzlicher Regelungen
  gelten diesen Einkünften als gleichgestellt.“ **Abs 4:** „Dieser Regelung gleichgestellt gilt auch, wenn die
  Förderungswerberin oder der Förderungswerber rechtmäßig seit zumindest fünf Jahren Einkünfte bezogen hat, die der
  Einkommensteuer in Österreich unterliegen.“ **Abs 5:** „Bei der Errichtung und beim Ankauf von Eigenheimen muss zumindest die
  Hälfte der Liegenschaft im Eigentum der Förderungswerberin oder des Förderungswerbers stehen. Bei Ehegattinnen und
  Ehegatten, Lebensgefährtinnen und Lebensgefährten und eingetragene Partnerinnen und eingetragene Partner genügt gemeinsames
  Hälfteeigentum.“ **Abs 7:** Ansuchen um Sanierungsförderung können Eigentümer, Bauberechtigte, bestellte Verwalter „sowie
  nach Maßgabe der entsprechenden Richtlinien (§ 16) Mieterinnen und Mieter oder Pächterinnen und Pächter“ stellen.
* **§ 18 Abs 1** (`LBG40020320`): Wohnbeihilfe an Mieter, die den Wohnraum zur Deckung des ständigen, dringenden Wohnbedarfs
  benötigen und durch den Wohnungsaufwand „unzumutbar belastet“ sind, „sofern die Antragstellerin oder der Antragsteller die
  österreichische Staatsbürgerschaft besitzt oder diesen im Sinne des § 13 gleichgestellt ist“.

## Geltungsbeginn

Rückwirkend ab 1. September 2018 (§ 23 Abs 1). Ansuchen, die an diesem Tag anhängig waren, sind nach bisherigem Recht zu
bearbeiten (§ 24 Abs 5).

## Lesarten

* Die Funktionen nennen verletzte notwendige Voraussetzungen; eine leere Liste ist kein Anspruch.
* § 13 Abs 1 Z 1 lit a bis e sind abschließend.
* § 13 Abs 1 Z 4 (sonstige Bauträger) nennt nur Reihenhäuser und Wohnungen zur Übertragung ins Eigentum, Z 3 und Z 5
  nennen Dienstnehmerwohnungen eigens. Ob sie bei Z 4 unter ‚Wohnungen‘ fallen, ist offen (Beispiel
  `beispiel_bautraeger_dienstnehmerwohnungen`).
* Langfristig Aufenthaltsberechtigte: Das Modell zählt sie zu den nach Unionsrecht Gleichgestellten (§ 24 Abs 6 Z 1 nennt
  die Richtlinie 2003/109/EG als umgesetzt). Wie weit die Gleichbehandlung je Förderung reicht (Art 11 der Richtlinie),
  ist nicht geprüft.
* § 13 Abs 1 Z 2 nennt nur österreichische Staatsbürger; Abs 2 stellt gleich nur „gemäß Abs. 1 Z 1“. Ob Unionsrecht auch
  andere in Z 2 einbezieht, ist offen.
* § 14 Abs 3 und 4 sind Alternativen (Abs 4 ersetzt auch die zwei Jahre Hauptwohnsitz). `maengel` ist für natürliche
  Personen gedacht und fragt den Werber nicht ab.
* § 14 Abs 5: ‚Gemeinsames‘ Hälfteeigentum setzt Anteile beider voraus; hat nur der Partner die Hälfte, bleibt es offen.
* „Mindestens zwei Jahre“: am zweiten Jahrestag des Beginns sind sie erreicht.

## Rechtsprechung

* Gesucht am 28. Dezember 2026 (Normsuche in Entscheidungstexten von OGH, VwGH und LVwG): keine Treffer.

## Befunde

* Gleichgestellte, die nicht österreichische Staatsbürger sind, sind in § 13 Abs 1 Z 2 (Interessensgemeinschaft) nicht
  genannt; das Modell lässt ihre Gemeinschaft offen (`beispiel_interessensgemeinschaft_offen`).
* Wer seit fünf Jahren steuerpflichtige Einkünfte hat, braucht die zwei Jahre Hauptwohnsitz nicht
  (`fuenf_jahre_einkuenfte_genuegen`).

## Nicht modelliert

* § 4 Abs 1 Z 8 und 9 (Ausschluss von Bauvereinigungen mit Mängeln, Erfüllungsgarantie der Bauträger).

* Richtlinien nach § 16 (Einkommensgrenzen, Mindesteinkommen): Eingaben.
* Ausnahmen: Die Landesregierung kann für natürliche Personen in begründeten Sonderfällen (§ 4 Abs 1 Z 7) und bei sozialen
  Härten (§ 16 Abs 5) Ausnahmen zulassen, und Sonderförderaktionen (§ 12) können von Fördervoraussetzungen abweichen. Ein
  Mangel im Modell steht unter diesem Vorbehalt.
* § 14 Abs 6 (Nachweis des Bezugs): Nachweispflicht ohne genannte Rechtsfolge.
* Übergang: Ansuchen, die am 1. September 2018 anhängig waren, sind nach bisherigem Recht zu bearbeiten (§ 24 Abs 5); für
  Ansuchen vor diesem Tag antworten die Funktionen `none`. Wohnbeihilfen nach dem Gesetz 2005 (§ 24 Abs 2) sind nicht modelliert.

* @nicht-modelliert 20001187/p3@LBG40020305/t1: Einleitung der Begriffsbestimmungen.
* @nicht-modelliert 20001187/p3@LBG40020305/z1: Begriff der Eigenheime; die Objektart ist Eingabe.
* @nicht-modelliert 20001187/p3@LBG40020305/z2: Begriff der Reihenhäuser; Eingabe.
* @nicht-modelliert 20001187/p3@LBG40020305/z3: Begriff Gruppenwohnbau.
* @nicht-modelliert 20001187/p3@LBG40020305/z4: Begriff Wohnhaus.
* @nicht-modelliert 20001187/p3@LBG40020305/z5: Begriff der Wohnung; Ausstattung nach Richtlinien.
* @nicht-modelliert 20001187/p3@LBG40020305/z6: Begriff ‚gefördertes Objekt‘; Tatsache.
* @nicht-modelliert 20001187/p3@LBG40020305/z7: Begriff Wohnheim.
* @nicht-modelliert 20001187/p3@LBG40020305/z8: Berechnung der förderbaren Nutzfläche aus dem Plan; die modellierten Voraussetzungen lesen sie nicht.
* @nicht-modelliert 20001187/p3@LBG40020305/z9: Baukosten einer Wohnung; von den modellierten Voraussetzungen nicht berechnet.
* @nicht-modelliert 20001187/p3@LBG40020305/z11: Begriff der nahestehenden Person.
* @nicht-modelliert 20001187/p3@LBG40020305/z12: Begriffserweiterung Mietvertrag.
* @nicht-modelliert 20001187/p3@LBG40020305/z13: Begriffserweiterung Mietwohnung.
* @nicht-modelliert 20001187/p3@LBG40020305/z14: Begriffserweiterung Mieterin und Mieter.
* @nicht-modelliert 20001187/p3@LBG40020305/z15: Begriffserweiterung Mietzins.
* @nicht-modelliert 20001187/p14/abs6: Nachweispflicht für den Bezug ohne genannte Rechtsfolge.
* @nicht-modelliert 20001187/p18/abs2: Ermächtigung zu Richtlinien.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 Z 10, 13, 14, 18 Bgld. WFG 2018 | `fuenf_jahre_einkuenfte_genuegen`, `beispiel_interessensgemeinschaft_offen`

namespace AustrianLawLean.BgldWFG.Foerderungswerber

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- In Kraft seit (§ 23 Abs 1). -/
def seit : Datum := ⟨2018, 9, 1⟩

/-- Die Werber des § 13 Abs 1. -/
inductive Werber where
  | natuerlichePerson
  | interessensgemeinschaft
  | gemeindeOderGemeinnuetzigeBauvereinigung
  | bautraeger
  | andereJuristischePerson
  | gemeinnuetzigeJuristischePerson
  deriving DecidableEq, Repr

/-- Die geförderten Maßnahmen, je Bauwerk getrennt. -/
inductive Massnahme where
  | errichtungEigenheim
  | errichtungGruppenwohnbau
  | sanierungGruppenwohnbau
  | errichtungWohnungen
  | errichtungReihenhaeuser
  | errichtungWohnheime
  | errichtungDienstnehmerwohnungen
  | sanierungWohnhaeuser
  | sanierungWohnungen
  | sanierungReihenhaeuser
  | sanierungWohnheime
  | sanierungDienstnehmerwohnungen
  | schaffungWohnraum
  | ankaufEigenheimOderWohnung
  | sonstigeZusammenhaengende
  deriving DecidableEq, Repr

/-- § 13 Abs 1: Ist die Maßnahme beim Werber genannt? `zurUebertragung`: die Errichtung dient der Übertragung ins Eigentum
    (Wohnungseigentum), nur für Z 4 und Z 5 lit a erheblich. Reihenhäuser gelten als Wohnhäuser (§ 3 Z 2),
    Dienstnehmerwohnungen als Wohnungen (**Lesart**; für Z 4 siehe `genanntOffen`).
    @key 20001187/p13/abs1 -/
def genannt : Werber → Massnahme → Bool → Bool
  | .natuerlichePerson, m, _ =>
    m == .errichtungEigenheim || m == .errichtungGruppenwohnbau || m == .sanierungGruppenwohnbau
      || m == .sanierungWohnhaeuser || m == .sanierungWohnungen || m == .sanierungReihenhaeuser
      || m == .schaffungWohnraum || m == .ankaufEigenheimOderWohnung || m == .sonstigeZusammenhaengende
      || m == .sanierungDienstnehmerwohnungen
  | .interessensgemeinschaft, m, _ =>
    m == .sanierungWohnhaeuser || m == .sanierungWohnungen || m == .sanierungReihenhaeuser
      || m == .sanierungDienstnehmerwohnungen
  | .gemeindeOderGemeinnuetzigeBauvereinigung, m, _ =>
    m == .errichtungWohnungen || m == .errichtungReihenhaeuser || m == .errichtungWohnheime
      || m == .errichtungDienstnehmerwohnungen || m == .sanierungReihenhaeuser || m == .sanierungWohnungen
      || m == .sanierungDienstnehmerwohnungen || m == .sanierungWohnheime || m == .schaffungWohnraum
  | .bautraeger, m, u =>
    (m == .errichtungReihenhaeuser || m == .errichtungWohnungen) && u
  | .andereJuristischePerson, m, u =>
    ((m == .errichtungReihenhaeuser || m == .errichtungWohnungen) && u)
      || m == .errichtungDienstnehmerwohnungen || m == .sanierungDienstnehmerwohnungen
  | .gemeinnuetzigeJuristischePerson, m, _ => m == .errichtungWohnheime || m == .sanierungWohnheime

/-- § 13 Abs 1 Z 1 lit b und Z 3 lit d: Ob die ‚Schaffung von Wohnraum‘ auch die Errichtung der dort sonst nicht genannten
    Bauten umfasst (bei natürlichen Personen Wohnungen und Reihenhäuser, bei Gemeinden und gemeinnützigen Bauvereinigungen
    Eigenheime und Gruppenwohnbauten), sagt das Gesetz nicht; ebenso, ob die Sanierung von Wohnungen (Z 3 lit c) die eines
    ganzen Wohnhauses einschließt. Ob sonstige Bauträger (Z 4) Dienstnehmerwohnungen als ‚Wohnungen zur Übertragung ins
    Wohnungseigentum‘ errichten, sagt es auch nicht (offene **Lesarten**). -/
def genanntOffen : Werber → Massnahme → Bool → Bool
  | .natuerlichePerson, m, _ =>
    m == .errichtungWohnungen || m == .errichtungReihenhaeuser || m == .errichtungDienstnehmerwohnungen
  | .gemeindeOderGemeinnuetzigeBauvereinigung, m, _ =>
    m == .errichtungEigenheim || m == .errichtungGruppenwohnbau || m == .sanierungGruppenwohnbau || m == .sanierungWohnhaeuser
  | .bautraeger, m, u => m == .errichtungDienstnehmerwohnungen && u
  | _, _, _ => false

/-- Staatsangehörigkeit und Status einer natürlichen Person. Langfristig Aufenthaltsberechtigte (Richtlinie 2003/109/EG,
§ 24 Abs 6 Z 1) wählen `gleichgestelltVoelkerrecht`. -/
inductive Status where
  | oesterreich
  /-- Nach Unionsrecht (darunter Richtlinie 2003/109/EG), Staatsvertrag, EWR- oder Schweiz-Abkommen gleichgestellt
  (§ 13 Abs 1 Z 1). -/
  | gleichgestelltVoelkerrecht
  | asylberechtigt
  | subsidiaerSchutzberechtigt
  /-- § 13 Abs 2 Z 2: nach dem 6. März 1933 aus politischen, rassischen oder religiösen Gründen ausgewandert, zurückgekehrt. -/
  | heimkehrer
  | sonstige
  deriving DecidableEq, Repr

/-- § 13 Abs 1 Z 1 und Abs 2: österreichischen Staatsbürgern gleich.
    @key 20001187/p13/abs2 -/
def gleich : Status → Bool
  | .sonstige => false
  | _ => true

/-- Der Sitz juristischer Personen (§ 13 Abs 1 Z 4 und 5 verlangen Inland oder EU). -/
inductive Sitz where
  | inland
  | euStaat
  | anderswo
  deriving DecidableEq, Repr

/-- § 13 (nur die Nennung des Werbers, der Status und der Sitz; die Ausschlüsse des § 4 Abs 1 Z 8 und 9, etwa nicht behobene
    Mängel oder die fehlende Erfüllungsgarantie eines Bauträgers, sind nicht geprüft): Darf an diesen Werber für diese
    Maßnahme gefördert werden? `status` ist der Status der natürlichen Person bzw. der
    Mitglieder der Gemeinschaft, `sitz` der Sitz der juristischen Person. `gesamtschuldUndEigentum`: nur für die
    Interessensgemeinschaft (Gesamtschuldverhältnis, Gebäude im Eigentum der Mitglieder). `offen`: Interessensgemeinschaft
    Gleichgestellter und die Fälle von `genanntOffen`. `none` vor dem 1. September 2018.
    @key 20001187/p13 -/
def werberZulaessig (w : Werber) (m : Massnahme) (zurUebertragung gesamtschuldUndEigentum : Bool) (status : Status)
    (sitz : Sitz) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag seit then none
  else some (
    if !genannt w m zurUebertragung then
      if genanntOffen w m zurUebertragung && (w != .natuerlichePerson || gleich status)
          && (w != .bautraeger || sitz != .anderswo) then .offen else .nein
    else match w with
      | .natuerlichePerson => Wertung.ofBool (gleich status)
      | .interessensgemeinschaft =>
        if !gesamtschuldUndEigentum then .nein
        else if status == .oesterreich then .ja else if gleich status then .offen else .nein
      | .bautraeger | .andereJuristischePerson => Wertung.ofBool (sitz != .anderswo)
      | _ => .ja)

/-- Die Einkünfte und Zeiten eines Werbers (§ 14 Abs 3 und 4). -/
structure Nachweis where
  /-- Beginn des ununterbrochenen und rechtmäßigen Hauptwohnsitzes, der bis zum Ansuchen andauert; `none`: keiner. -/
  hauptwohnsitzSeit : Option Datum
  /-- § 14 Abs 3: Einkünfte mit Einkommensteuer in Österreich, gleichgestellte Einkünfte oder nach Beiträgen Leistungen. -/
  bezug : Bool
  /-- § 14 Abs 4: Beginn des rechtmäßigen Bezugs steuerpflichtiger Einkünfte; `none`: keiner. -/
  steuerpflichtigSeit : Option Datum
  deriving Repr

/-- § 14 Abs 3: mindestens zwei Jahre Hauptwohnsitz und laufender Bezug. -/
def abs3 (n : Nachweis) (stichtag : Datum) : Bool :=
  (match n.hauptwohnsitzSeit with
    | none => false
    | some s => Datum.le (s.plusJahre 2) stichtag) && n.bezug

/-- § 14 Abs 4: seit zumindest fünf Jahren steuerpflichtige Einkünfte. -/
def abs4 (n : Nachweis) (stichtag : Datum) : Bool :=
  match n.steuerpflichtigSeit with
  | none => false
  | some s => Datum.le (s.plusJahre 5) stichtag

/-- Art des Vorhabens für die Eigentumsvoraussetzung. -/
inductive Vorhaben where
  | errichtungOderAnkaufEigenheim
  | sonstiges
  deriving DecidableEq, Repr

/-- Verletzte Voraussetzungen des § 14. -/
inductive Mangel where
  | keinDringenderWohnbedarf
  | einkommenUeberschritten
  | wederAbs3NochAbs4
  | wenigerAlsHaelfte
  deriving DecidableEq, Repr

/-- Die Angaben zu § 14 Abs 1, 2 und 5. -/
structure Ansuchen where
  dringenderWohnbedarf : Bool
  /-- Haushaltseinkommen und Grenze der Richtlinien in Cent; `none`: Grenze nicht angegeben. -/
  einkommenCent : Nat
  grenzeCent : Option Nat
  vorhaben : Vorhaben
  /-- Eigentumsanteil der Person in Promille. -/
  anteilPromille : Nat
  /-- Anteil des Ehegatten, eingetragenen Partners oder Lebensgefährten in Promille (sonst 0). -/
  partnerAnteilPromille : Nat
  deriving Repr

/-- § 14 Abs 5: Hälfte, bei Paaren gemeinsam (beide mit Anteil). -/
def haelfte (a : Ansuchen) : Bool :=
  decide (500 ≤ a.anteilPromille)
    || (decide (0 < a.anteilPromille) && decide (0 < a.partnerAnteilPromille)
      && decide (500 ≤ a.anteilPromille + a.partnerAnteilPromille))

/-- Die Person selbst hat keinen Anteil, nur der Partner die Hälfte: Ob das ‚gemeinsames Hälfteeigentum‘ ist, ist offen. -/
def haelfteOffen (a : Ansuchen) : Bool := decide (a.anteilPromille = 0) && decide (500 ≤ a.partnerAnteilPromille)

/-- § 14 Abs 1 bis 5, für natürliche Personen. Die zweite Komponente ist `true`, wenn etwas offen bleibt (keine
    Einkommensgrenze angegeben oder `haelfteOffen`). `none` vor dem 1. September 2018.
    @key 20001187/p14/abs1
    @key 20001187/p14/abs2
    @key 20001187/p14/abs3
    @key 20001187/p14/abs4
    @key 20001187/p14/abs5 -/
def maengel (a : Ansuchen) (n : Nachweis) (stichtag : Datum) : Option (List Mangel × Bool) :=
  if Datum.lt stichtag seit then none
  else some (
    (if a.dringenderWohnbedarf then [] else [.keinDringenderWohnbedarf])
      ++ (match a.grenzeCent with
          | some g => if decide (g < a.einkommenCent) then [.einkommenUeberschritten] else []
          | none => [])
      ++ (if abs3 n stichtag || abs4 n stichtag then [] else [.wederAbs3NochAbs4])
      ++ (if a.vorhaben == .errichtungOderAnkaufEigenheim && !haelfte a && !haelfteOffen a then [.wenigerAlsHaelfte]
          else []),
    a.grenzeCent.isNone || (a.vorhaben == .errichtungOderAnkaufEigenheim && haelfteOffen a))

/-- Wer um Sanierungsförderung ansuchen kann (§ 14 Abs 7). -/
inductive Sanierer where
  | eigentuemer
  | bauberechtigter
  | verwalter
  | mieterOderPaechter
  | andere
  deriving DecidableEq, Repr

/-- § 14 Abs 7: Mieter und Pächter nur nach Maßgabe der Richtlinien (Wertung `richtlinie`).
    @key 20001187/p14/abs7 -/
def sanierungsAnsuchen (s : Sanierer) (richtlinie : Wertung) : Wertung :=
  match s with
  | .eigentuemer | .bauberechtigter | .verwalter => .ja
  | .mieterOderPaechter => richtlinie
  | .andere => .nein

/-- § 3 Z 10: förderungswürdige Person. `zulaessigNach13` und `kriterienErfuellt` nach § 13 Abs 1 bzw. den Förderrichtlinien.
    @key 20001187/p3@LBG40020305/z10 -/
def foerderungswuerdig (zulaessigNach13 verpflichtetZumHauptwohnsitz weiteresGefoerdertesObjekt kriterienErfuellt : Bool) :
    Bool :=
  zulaessigNach13 && verpflichtetZumHauptwohnsitz && !weiteresGefoerdertesObjekt && kriterienErfuellt

/-- Die Wohnbeihilfe (§ 18 Abs 1): „kann“ zuerkannt werden. `nein`: Mieterstellung, Bedarf, Status oder unzumutbare
    Belastung fehlt; `offen`: diese liegen vor oder die Belastung ist offen. Einkommen und Aufenthalt (§ 14 Abs 2 bis 4)
    prüft diese Funktion nicht; die Gewährung bleibt Ermessen nach den Richtlinien.
    @key 20001187/p18/abs1 -/
def wohnbeihilfe (mieter : Bool) (dringenderWohnbedarf : Bool) (unzumutbarBelastet : Wertung) (status : Status)
    (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag seit then none
  else some (
    if !(mieter && dringenderWohnbedarf && gleich status) || unzumutbarBelastet == .nein then .nein else .offen)

/-! ## Sätze -/

/-- § 14 Abs 4: fünf Jahre steuerpflichtige Einkünfte genügen ohne Rücksicht auf den Hauptwohnsitz. -/
theorem fuenf_jahre_einkuenfte_genuegen (a : Ansuchen) (n : Nachweis) (stichtag : Datum) (h : abs4 n stichtag = true)
    (r : List Mangel × Bool) (hr : maengel a n stichtag = some r) : Mangel.wederAbs3NochAbs4 ∉ r.1 := by
  unfold maengel at hr
  split at hr
  · cases hr
  · simp only [Option.some.injEq] at hr
    subst hr
    obtain ⟨w, e, g, v, p, q⟩ := a
    cases w <;> cases v <;> cases g <;> simp [h] <;> (repeat' split) <;> simp

/-! ## Beispiele -/

example : maengel ⟨true, 1, some 1, .errichtungOderAnkaufEigenheim, 0, 500⟩ ⟨some ⟨2025, 1, 11⟩, true, none⟩ ⟨2027, 1, 11⟩
    = some ([], true) := by decide

def muster : Ansuchen := ⟨true, 3000000, some 3000000, .errichtungOderAnkaufEigenheim, 250, 250⟩

def musterNachweis : Nachweis := ⟨some ⟨2025, 1, 11⟩, true, none⟩

example : maengel muster musterNachweis ⟨2027, 1, 11⟩ = some ([], false) := by decide
example : maengel muster musterNachweis ⟨2027, 1, 10⟩ = some ([.wederAbs3NochAbs4], false) := by decide
example : maengel muster ⟨none, false, some ⟨2022, 1, 11⟩⟩ ⟨2027, 1, 11⟩ = some ([], false) := by decide
example : maengel muster ⟨none, false, some ⟨2022, 1, 12⟩⟩ ⟨2027, 1, 11⟩ = some ([.wederAbs3NochAbs4], false) := by decide
example : maengel { muster with einkommenCent := 3000001 } musterNachweis ⟨2027, 1, 11⟩
    = some ([.einkommenUeberschritten], false) := by decide
example : maengel { muster with grenzeCent := none } musterNachweis ⟨2027, 1, 11⟩ = some ([], true) := by decide
example : maengel { muster with partnerAnteilPromille := 249 } musterNachweis ⟨2027, 1, 11⟩
    = some ([.wenigerAlsHaelfte], false) := by decide
example : maengel { muster with partnerAnteilPromille := 0, vorhaben := .sonstiges } musterNachweis ⟨2027, 1, 11⟩
    = some ([], false) := by decide
example : maengel { muster with dringenderWohnbedarf := false } ⟨some ⟨2025, 1, 11⟩, false, none⟩ ⟨2027, 1, 11⟩
    = some ([.keinDringenderWohnbedarf, .wederAbs3NochAbs4], false) := by decide
example : maengel muster musterNachweis ⟨2018, 8, 31⟩ = none := by decide

example : werberZulaessig .natuerlichePerson .errichtungEigenheim false false .asylberechtigt .anderswo ⟨2027, 1, 11⟩
    = some .ja := by decide
example : werberZulaessig .natuerlichePerson .errichtungEigenheim false false .sonstige .inland ⟨2027, 1, 11⟩
    = some .nein := by decide
example : werberZulaessig .natuerlichePerson .errichtungWohnungen false false .oesterreich .inland ⟨2027, 1, 11⟩
    = some .offen := by decide
example : werberZulaessig .natuerlichePerson .errichtungReihenhaeuser false false .sonstige .inland ⟨2027, 1, 11⟩
    = some .nein := by decide
example : genannt .interessensgemeinschaft .sanierungDienstnehmerwohnungen false = true := by decide

/-- § 13 Abs 1 Z 4 nennt keine Dienstnehmerwohnungen: bei Übertragung ins Eigentum `offen`, sonst `nein`. -/
theorem beispiel_bautraeger_dienstnehmerwohnungen :
    genannt .bautraeger .errichtungDienstnehmerwohnungen true = false ∧
    werberZulaessig .bautraeger .errichtungDienstnehmerwohnungen true false .sonstige .inland ⟨2027, 1, 11⟩ = some .offen ∧
    werberZulaessig .bautraeger .errichtungDienstnehmerwohnungen false false .sonstige .inland ⟨2027, 1, 11⟩ = some .nein ∧
    werberZulaessig .bautraeger .errichtungDienstnehmerwohnungen true false .sonstige .anderswo ⟨2027, 1, 11⟩
      = some .nein := by decide
example : werberZulaessig .natuerlichePerson .schaffungWohnraum false false .oesterreich .inland ⟨2027, 1, 11⟩
    = some .ja := by decide
example : werberZulaessig .natuerlichePerson .sanierungWohnungen false false .oesterreich .inland ⟨2027, 1, 11⟩
    = some .ja := by decide
example : werberZulaessig .natuerlichePerson .errichtungWohnheime false false .oesterreich .inland ⟨2027, 1, 11⟩
    = some .nein := by decide
example : werberZulaessig .gemeindeOderGemeinnuetzigeBauvereinigung .sanierungWohnheime false false .sonstige .inland
    ⟨2027, 1, 11⟩ = some .ja := by decide
example : werberZulaessig .gemeindeOderGemeinnuetzigeBauvereinigung .sanierungWohnhaeuser false false .sonstige .inland
    ⟨2027, 1, 11⟩ = some .offen := by decide
example : werberZulaessig .gemeindeOderGemeinnuetzigeBauvereinigung .errichtungEigenheim false false .sonstige .inland
    ⟨2027, 1, 11⟩ = some .offen := by decide
example : werberZulaessig .gemeindeOderGemeinnuetzigeBauvereinigung .ankaufEigenheimOderWohnung false false .sonstige
    .inland ⟨2027, 1, 11⟩ = some .nein := by decide
example : werberZulaessig .bautraeger .errichtungReihenhaeuser true false .sonstige .euStaat ⟨2027, 1, 11⟩
    = some .ja := by decide
example : werberZulaessig .bautraeger .errichtungReihenhaeuser false false .sonstige .inland ⟨2027, 1, 11⟩
    = some .nein := by decide
example : werberZulaessig .bautraeger .errichtungWohnungen true false .oesterreich .anderswo ⟨2027, 1, 11⟩
    = some .nein := by decide
example : werberZulaessig .andereJuristischePerson .sanierungDienstnehmerwohnungen false false .sonstige .inland
    ⟨2027, 1, 11⟩ = some .ja := by decide
example : werberZulaessig .gemeinnuetzigeJuristischePerson .errichtungWohnheime false false .sonstige .anderswo
    ⟨2027, 1, 11⟩ = some .ja := by decide
example : werberZulaessig .interessensgemeinschaft .sanierungWohnungen false true .oesterreich .inland ⟨2027, 1, 11⟩
    = some .ja := by decide
example : werberZulaessig .interessensgemeinschaft .sanierungWohnungen false false .oesterreich .inland ⟨2027, 1, 11⟩
    = some .nein := by decide

/-- § 13 Abs 1 Z 2 nennt nur Österreicher: Für Gleichgestellte bleibt es offen. -/
theorem beispiel_interessensgemeinschaft_offen :
    werberZulaessig .interessensgemeinschaft .sanierungWohnhaeuser false true .asylberechtigt .inland ⟨2027, 1, 11⟩
      = some .offen := by decide

example : sanierungsAnsuchen .mieterOderPaechter .offen = .offen ∧ sanierungsAnsuchen .verwalter .nein = .ja
    ∧ sanierungsAnsuchen .andere .ja = .nein := by decide
example : foerderungswuerdig true true false true = true ∧ foerderungswuerdig true true true true = false
    ∧ foerderungswuerdig true false false true = false := by decide
example : wohnbeihilfe true true .offen .oesterreich ⟨2027, 1, 11⟩ = some .offen
    ∧ wohnbeihilfe true true .nein .oesterreich ⟨2027, 1, 11⟩ = some .nein
    ∧ wohnbeihilfe false true .ja .oesterreich ⟨2027, 1, 11⟩ = some .nein
    ∧ wohnbeihilfe true true .ja .sonstige ⟨2027, 1, 11⟩ = some .nein := by decide

end AustrianLawLean.BgldWFG.Foerderungswerber
