import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Straßengesetz 2017: Nachbarschutz und Straßenbewilligung (§§ 10, 13)

Fassung: RIS, Landesrecht Kärnten, Stichtag 29. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000303. § 10 `LKT40011343` (ab 10. 3. 2017),
§ 13 `LKT40019956` (ab 1. 1. 2025). Frühere Fassungen des § 13: `LKT40018178` (1. 7. 2023 bis 31. 12. 2024, mit Abs 1a, ohne Abs 8 und 9),
`LKT40011346` (10. 3. 2017 bis 30. 6. 2023, ohne Abs 1a). Die Abs 2 bis 5 sind in allen drei gleich.
Zitate (RIS, Landesrecht Kärnten):
* **§ 10 Abs 4:** „dürfen von der Straßenverwaltung vorgesehen werden, wenn die Bewilligung für die Gebäude der betroffenen Nachbarn vor mehr als 15 Jahren erteilt worden ist.“
* **§ 10 Abs 5 Satz 3:** „Für in Aktionsplänen gemäß § 69 vorgesehene Maßnahmen dürfen betroffene Nachbarn nicht zu Kostenbeiträgen verpflichtet werden.“
* **§ 10 Abs 6:** „Durch die Bestimmungen der Abs. 1 bis 4 werden subjektive Rechte nicht begründet.“
* **§ 13 Abs 4 Satz 2:** „Durch diese Auflagen dürfen die beabsichtigten Straßen in ihrem Wesen nicht verändert werden.“
* **§ 13 Abs 9 Satz 1:** „Mit Ablauf von zwei Wochen ab dem Tag der Kundmachung gilt der Bescheid den Umwelt-organisationen und Grundstückseigentümern gemäß Abs. 8 Z 1 und 2 als zugestellt.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 29. 12. 2026: `K-StrG 2017` und `StrG Krnt 2017` je 0 Treffer, beim VfGH `K-StrG 2017` 0 Treffer. Zum Vorgänger
(`LStG Krnt 1991`) 92 Treffer beim VwGH, keine beim VfGH und OGH (Justiz); gelesen wurde je der erste Rechtssatz der zehn neuesten
Geschäftszahlen, die nicht schon in anderen Modulen stehen.

* **VwGH 23. 7. 2009, 2007/05/0056** (`ECLI:AT:VWGH:2009:2007050056.X01`), zu § 11 Abs 2 und 3 LStG 1991 (Bewilligung mit Auflagen, heute
  § 13 Abs 2 und 4; **Analogie**): »Damit kann aber nicht eine Prüfung gemeint sein, die erst klärt, ob überhaupt den Sicherheitsanforderungen Rechnung getragen werden kann; die Vorschreibung einer Sicherheitsüberprüfung, deren Ausgang ungewiss ist, vermag die Erfüllung der gesetzlichen Voraussetzungen nicht zu erreichen und ist daher als Auflage ungeeignet.« Satz `ungewisse_pruefung_keine_auflage`.

Nicht gelesen: die übrigen 82 Rechtssätze, Entscheidungstexte.

## Geltungsbeginn

Die Funktionen, die nach dem Tag fragen (`stichtag`, bei den Fristen der Tag der Kundmachung), sagen vor dem maßgeblichen Stand `none`;
`inListe1a`, `geringfuegig` und `zustellungRechnerisch` sind Hilfsschritte ohne eigenen Tag.

Die COVID-19-Hemmung der Fristen (März und April 2020) kommt nicht in Betracht: Das einzige Fristende im Modul (`beschwerdeEnde`, § 13
Abs 9) wird erst für Kundmachungen ab dem 1. Jänner 2025 gerechnet.

## Befunde

* **Der Nachbarschutz des § 10 gibt den Nachbarn ausdrücklich keine eigenen Rechte (`kein_subjektives_recht`); beschwerdeberechtigt sind nach
  § 13 Abs 8 nur anerkannte Umweltorganisationen und unmittelbar von der Trasse betroffene Grundeigentümer.**
* **Maßnahmen an einer bestehenden Landesstraße »dürfen« vorgesehen werden, wenn die Bewilligung der Gebäude älter als 15 Jahre ist; der Tag
  genau 15 Jahre danach reicht noch nicht (`fuenfzehn_jahre_genau`).**
* **Für Umweltorganisationen und Grundeigentümer nach § 13 Abs 8 läuft die Beschwerdefrist gegen die Straßenbewilligung ab der Zustellfiktion zwei Wochen nach der Kundmachung; fällt deren letzter Tag auf
  einen freien Tag, kann das Ende davon abhängen, ob die Fiktion sich verschiebt (`beschwerdefrist_offen`).** ‚Rechtzeitig‘ meint den Tag
  der Einbringung; dass die Tage des Postlaufs nicht in die Frist eingerechnet werden (§ 33 Abs 3 AVG), ist nicht Teil der Rechnung.

## Nicht modelliert

* § 13 Abs 6 (Augenschein), Abs 7 (Verfahren nach dem Kärntner Naturschutzgesetz 2002, Ersatz der naturschutzrechtlichen Bewilligung), Abs 9
  zweiter Satz (Akteneinsicht).
* § 10 Abs 5: Von den Vereinbarungen ist nur abgebildet, dass ein Kostenbeitrag sie braucht, nicht ihr Inhalt.
* § 13 Abs 8 Schlussteil: Kundmachung der Bewilligungen auf der Homepage.

Zuordnung der übrigen Stellen:
* @nicht-modelliert 20000303/p13/abs6: Verfahrensschritt Augenschein
* @nicht-modelliert 20000303/p13/abs8/s1: Pflicht der Behörde zur Kundmachung auf ihrer Homepage
* @nicht-modelliert 20000303/p13/abs9/satz2: Akteneinsicht ab der Kundmachung, ohne Rechnung
* @nicht-modelliert 20000303/p13/abs7: Verfahren nach dem Kärntner Naturschutzgesetz 2002, eigenes Gesetz
-/

-- Modultabelle: §§ 10, 13 Kärntner Straßengesetz 2017 (Schutz der Nachbarn, Bewilligung der Straßenherstellung, Beschwerdefrist) | `fuenfzehn_jahre_genau`, `beschwerdefrist_offen`, `halbe_fahrbahn_grenze`

namespace AustrianLawLean.KtnStrG.Bewilligung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Inkrafttreten des K-StrG 2017. -/
def ab2017 : Datum := ⟨2017, 3, 10⟩
/-- Inkrafttreten der Fassung LGBl. Nr. 44/2023. -/
def abJuli2023 : Datum := ⟨2023, 7, 1⟩
/-- Inkrafttreten der Fassung des § 13 ab 2025. -/
def ab2025 : Datum := ⟨2025, 1, 1⟩

/-! ## § 10: Schutz der Nachbarn -/

/-- **§ 10 Abs 1 erster Satz:** Besteht bei Planung und Bau einer Landesstraße die Pflicht zur Vorsorge? Sie entfällt, wenn die
    Beeinträchtigung wegen der Nutzung des benachbarten Geländes zumutbar ist. Wie weit, begrenzt der wirtschaftlich vertretbare Aufwand
    (Tatfrage, nicht Teil des Ergebnisses). Auch beim Schutz nach Abs 3 gilt die Regel sinngemäß.
    @key 20000303/p10/abs1 -/
def vorsorgepflicht (stichtag : Datum) (zumutbarWegenNutzung : Wertung) : Option Wertung :=
  if Datum.lt stichtag ab2017 then none else some (Wertung.nicht zumutbarWegenNutzung)

example : vorsorgepflicht ⟨2026, 12, 29⟩ .nein = some .ja ∧ vorsorgepflicht ⟨2026, 12, 29⟩ .ja = some .nein ∧
    vorsorgepflicht ⟨2026, 12, 29⟩ .offen = some .offen ∧ vorsorgepflicht ⟨2017, 3, 9⟩ .nein = none := by decide

/-- **§ 10 Abs 2:** Darf die Vorsorge durch Maßnahmen auf fremdem Grund geschehen? Nötig sind die Zustimmung des Eigentümers und eine
    Vereinbarung zwischen Straßenverwaltung und Nachbarn, die Erhaltung und Wiederherstellung sichert.
    @key 20000303/p10/abs2 -/
def fremdgrundMassnahme (stichtag : Datum) (zustimmung erhaltungVereinbart : Bool) : Option Bool :=
  if Datum.lt stichtag ab2017 then none else some (zustimmung && erhaltungVereinbart)

example : fremdgrundMassnahme ⟨2026, 12, 29⟩ true true = some true ∧ fremdgrundMassnahme ⟨2026, 12, 29⟩ true false = some false ∧
    fremdgrundMassnahme ⟨2026, 12, 29⟩ false true = some false ∧ fremdgrundMassnahme ⟨2017, 3, 9⟩ true true = none := by decide

/-- **§ 10 Abs 3:** Gelten Abs 1 und 2 sinngemäß? Wenn eine bestehende Straße nach § 3 Abs 1 Z 3 bis 6 zur Landesstraße erklärt wird und die
    Gebäude der Nachbarn zu diesem Zeitpunkt schon standen. Sonst sagt Abs 3 nichts (`offen`).
    @key 20000303/p10/abs3 -/
def gilt10SinngemaessBeiAufstufung (stichtag : Datum) (aufstufungZurLandesstrasse gebaeudeStanden : Bool) : Option Wertung :=
  if Datum.lt stichtag ab2017 then none
  else some (if aufstufungZurLandesstrasse && gebaeudeStanden then .ja else .offen)

example : gilt10SinngemaessBeiAufstufung ⟨2026, 12, 29⟩ true true = some .ja ∧
    gilt10SinngemaessBeiAufstufung ⟨2026, 12, 29⟩ true false = some .offen ∧
    gilt10SinngemaessBeiAufstufung ⟨2017, 3, 9⟩ true true = none := by decide

/-- **§ 10 Abs 4:** Dürfen Maßnahmen an einer bestehenden Landesstraße vorgesehen werden? Ja, wenn die Bewilligung der Gebäude vor mehr als
    15 Jahren erteilt worden ist. Sonst schweigt Abs 4 (`offen`).
    @key 20000303/p10/abs4 -/
def massnahmeBestehendeStrasse (stichtag bewilligt : Datum) : Option Wertung :=
  if Datum.lt stichtag ab2017 then none
  else some (if Datum.lt (Datum.plusJahre bewilligt 15) stichtag then .ja else .offen)

/-- Genau 15 Jahre nach der Bewilligung ist sie noch nicht ‚vor mehr als 15 Jahren‘ erteilt; am Tag danach schon. -/
theorem fuenfzehn_jahre_genau :
    massnahmeBestehendeStrasse ⟨2026, 12, 29⟩ ⟨2011, 12, 29⟩ = some .offen ∧
    massnahmeBestehendeStrasse ⟨2026, 12, 30⟩ ⟨2011, 12, 29⟩ = some .ja ∧
    massnahmeBestehendeStrasse ⟨2017, 3, 9⟩ ⟨1990, 1, 1⟩ = none := by decide +kernel

/-- Bewilligung am 29. Februar 2012: Der 15. Jahrestag ist der 28. Februar 2027; erst am 1. März 2027 ist sie mehr als 15 Jahre alt. -/
example : massnahmeBestehendeStrasse ⟨2027, 2, 28⟩ ⟨2012, 2, 29⟩ = some .offen ∧
    massnahmeBestehendeStrasse ⟨2027, 3, 1⟩ ⟨2012, 2, 29⟩ = some .ja := by decide +kernel

/-- **§ 10 Abs 5:** Darf ein Nachbar zu einem Kostenbeitrag herangezogen werden? Für Maßnahmen aus Aktionsplänen (§ 69) darf er nicht
    verpflichtet werden; sonst nur im Rahmen einer Vereinbarung (ohne sie sagt Abs 5 nichts, `none`).
    @key 20000303/p10/abs5 -/
def kostenbeitragNachbar (stichtag : Datum) (ausAktionsplan vereinbarung : Bool) : Option Bool :=
  if Datum.lt stichtag ab2017 then none
  else if ausAktionsplan then some false
  else if vereinbarung then some true
  else none

example : kostenbeitragNachbar ⟨2026, 12, 29⟩ true true = some false ∧ kostenbeitragNachbar ⟨2026, 12, 29⟩ false true = some true ∧
    kostenbeitragNachbar ⟨2026, 12, 29⟩ false false = none ∧ kostenbeitragNachbar ⟨2017, 3, 9⟩ false true = none := by decide

/-- **§ 10 Abs 6:** Aus den Abs 1 bis 4 entstehen keine subjektiven Rechte. Für Abs 5 und höhere Absätze sagt er nichts (`none`).
    @key 20000303/p10/abs6 -/
def subjektivesRechtAus10 (stichtag : Datum) (absatz : Nat) : Option Bool :=
  if Datum.lt stichtag ab2017 || absatz == 0 || 4 < absatz then none else some false

theorem kein_subjektives_recht :
    subjektivesRechtAus10 ⟨2026, 12, 29⟩ 1 = some false ∧ subjektivesRechtAus10 ⟨2026, 12, 29⟩ 4 = some false ∧
    subjektivesRechtAus10 ⟨2026, 12, 29⟩ 5 = none ∧ subjektivesRechtAus10 ⟨2026, 12, 29⟩ 0 = none ∧
    subjektivesRechtAus10 ⟨2017, 3, 9⟩ 1 = none := by decide

/-! ## § 13: Bewilligung -/

/-- Die Fälle des § 13 Abs 1a. `linienfuehrung` mit der Verschiebung und der vor Ort gegebenen Fahrbahnbreite in Zentimetern. -/
inductive Umbau where
  | sanierungAmBestand
  | linienfuehrung (verschiebungCm fahrbahnbreiteCm : Nat)
  | gehsteigOderRadweg
  | haltestellenflaeche
  /-- Abbiege- oder Einbiegespur; `quertWeitereFahrbahn` schließt die Z 4 aus. -/
  | abbiegespur (quertWeitereFahrbahn : Bool)
  | fahrbahnteiler
  | salzsiloOderSoleanlage
  | anderes
  deriving DecidableEq, Repr

/-- Steht der Umbau in der Liste des § 13 Abs 1a (‚sofern‘-Bedingungen eingerechnet)? -/
def inListe1a : Umbau → Bool
  | .sanierungAmBestand => true
  | .linienfuehrung v b => decide (2 * v ≤ b)
  | .gehsteigOderRadweg => true
  | .haltestellenflaeche => true
  | .abbiegespur quert => !quert
  | .fahrbahnteiler => true
  | .salzsiloOderSoleanlage => true
  | .anderes => false

/-- Steht der Umbau seiner Art nach in der Liste, aber ihre ‚sofern‘-Bedingung ist verfehlt? -/
def bedingungVerfehlt : Umbau → Bool
  | .linienfuehrung v b => decide (b < 2 * v)
  | .abbiegespur quert => quert
  | _ => false

/-- **§ 13 Abs 1a:** Ist es eine geringfügige Straßenverbesserung? Die Definition verlangt, dass der Umbau nach den technischen Wissenschaften
    errichtet wird und die Anlagenverhältnisse nur unwesentlich verändert. ‚Dies gilt … insbesondere für‘ die Fälle der Liste: Ob dort die
    Unwesentlichkeit zusätzlich zu prüfen ist, ist offen; für gelistete Fälle ohne feststehende Voraussetzungen sagt das Modell `offen`.
    Ist die ‚sofern‘-Bedingung eines Listenfalls verfehlt (mehr als die halbe Fahrbahnbreite, Querung einer weiteren Fahrbahn), sagt der Text
    nicht, ob die allgemeine Formel den Umbau dennoch erfassen kann: Auch dann `offen` statt ‚geringfügig‘.
    @key 20000303/p13/abs1a -/
def geringfuegig (umbau : Umbau) (technisch unwesentlich : Wertung) : Wertung :=
  let allgemein := Wertung.und technisch unwesentlich
  if inListe1a umbau then (match allgemein with | .ja => .ja | _ => .offen)
  else if bedingungVerfehlt umbau then (match allgemein with | .nein => .nein | _ => .offen)
  else allgemein

/-- **§ 13 Abs 1:** Braucht die Straßenverwaltung für die Herstellung eine Bewilligung? Ja, außer bei Straßenverbesserungen geringfügiger Art.
    @key 20000303/p13/abs1 -/
def bewilligungspflichtig (stichtag : Datum) (umbau : Umbau) (technisch unwesentlich : Wertung) : Option Wertung :=
  if Datum.lt stichtag abJuli2023 then none else some (Wertung.nicht (geringfuegig umbau technisch unwesentlich))

/-- Die Verschiebung um genau die halbe Fahrbahnbreite ist noch nicht ‚über‘ ihr, ein Zentimeter mehr schon. -/
theorem halbe_fahrbahn_grenze :
    inListe1a (.linienfuehrung 300 600) = true ∧ inListe1a (.linienfuehrung 301 600) = false := by decide

example : bewilligungspflichtig ⟨2026, 12, 29⟩ .sanierungAmBestand .ja .ja = some .nein ∧
    bewilligungspflichtig ⟨2026, 12, 29⟩ .fahrbahnteiler .ja .offen = some .offen ∧
    bewilligungspflichtig ⟨2026, 12, 29⟩ .anderes .ja .nein = some .ja ∧
    bewilligungspflichtig ⟨2026, 12, 29⟩ (.linienfuehrung 400 600) .ja .nein = some .ja ∧
    bewilligungspflichtig ⟨2026, 12, 29⟩ (.abbiegespur true) .ja .ja = some .offen ∧
    bewilligungspflichtig ⟨2026, 12, 29⟩ (.linienfuehrung 400 600) .ja .ja = some .offen ∧
    bewilligungspflichtig ⟨2023, 6, 30⟩ .sanierungAmBestand .ja .ja = none := by decide

/-- Ausgang des Bewilligungsverfahrens. -/
inductive Ausgang where
  | erteilen
  | erteilenMitAuflagen
  | versagen
  | offen
  deriving DecidableEq, Repr

/-- **§ 13 Abs 2, 4 und 5:** Ergebnis. `entspricht` fasst §§ 9 Abs 1 und 2, 10 Abs 1, Verkehrsbedürfnis und Aktionspläne zusammen (alle
    müssen erfüllt sein); `auflagenMoeglich` heißt, dass Auflagen die Voraussetzungen schaffen, ohne die Straße im Wesen zu verändern. Liegt
    die Hauptverkehrsstraße im Gefährdungsbereich eines Seveso-Betriebs (`seveso`), gilt ‚unbeschadet des § 13‘ noch § 14 Abs 7: Das Modell
    erteilt dann nicht selbst (`offen`), versagt aber nach Abs 5. Nach § 13 Abs 7 gelten außerdem die Vorschriften des Kärntner
    Naturschutzgesetzes 2002: Erteilt wird nur, wenn auch sie erfüllt sind (`naturschutz`), sonst `offen`.
    Für Schutzgebiete und Naturdenkmale ist nach Abs 7 dritter Satz nicht die Straßenbehörde zuständig; dort ist `naturschutz` mit `ja`
    einzugeben.
    @key 20000303/p13/abs2
    @key 20000303/p13/abs4
    @key 20000303/p13/abs5 -/
def bescheid (stichtag : Datum) (entspricht auflagenMoeglich naturschutz : Wertung) (seveso : Bool) : Option Ausgang :=
  if Datum.lt stichtag ab2017 then none
  else some (match entspricht, auflagenMoeglich with
    | .ja, _ => if seveso || naturschutz != .ja then .offen else .erteilen
    | .nein, .ja => if seveso || naturschutz != .ja then .offen else .erteilenMitAuflagen
    | .nein, .nein => .versagen
    | _, _ => .offen)

/-- Ohne Voraussetzungen und ohne tragfähige Auflagen wird versagt, auch bei Seveso. -/
theorem versagen_ohne_auflagen (stichtag : Datum) (h : Datum.lt stichtag ab2017 = false) (naturschutz : Wertung) (seveso : Bool) :
    bescheid stichtag .nein .nein naturschutz seveso = some .versagen := by
  simp [bescheid, h]

example : bescheid ⟨2026, 12, 29⟩ .nein .nein .offen true = some .versagen := versagen_ohne_auflagen _ (by decide) _ _
example : bescheid ⟨2026, 12, 29⟩ .ja .offen .ja false = some .erteilen ∧
    bescheid ⟨2026, 12, 29⟩ .nein .ja .ja false = some .erteilenMitAuflagen ∧ bescheid ⟨2026, 12, 29⟩ .ja .ja .ja true = some .offen ∧
    bescheid ⟨2026, 12, 29⟩ .nein .ja .ja true = some .offen ∧ bescheid ⟨2026, 12, 29⟩ .ja .ja .nein false = some .offen ∧
    bescheid ⟨2026, 12, 29⟩ .nein .ja .offen false = some .offen ∧ bescheid ⟨2026, 12, 29⟩ .offen .ja .ja false = some .offen ∧
    bescheid ⟨2026, 12, 29⟩ .nein .offen .ja false = some .offen ∧ bescheid ⟨2017, 3, 9⟩ .ja .ja .ja false = none := by decide

/-- **VwGH 2007/05/0056** (zum Vorgänger, **Analogie**): Eine Auflage, die eine Prüfung mit ungewissem Ausgang vorschreibt, ist ungeeignet.
    Der Rechtssatz betrifft eine Sicherheitsüberprüfung; die Ausdehnung auf jede Prüfung mit ungewissem
    Ausgang gehört zur Analogie. Kommt nur eine solche in Betracht, schaffen Auflagen die Voraussetzungen nicht (`nein`); sonst bleibt es bei der Wertung `moeglich`.
    `none` vor dem 10. 3. 2017. -/
def auflagenEignung (stichtag : Datum) (nurUngewissePruefung : Bool) (moeglich : Wertung) : Option Wertung :=
  if Datum.lt stichtag ab2017 then none else some (if nurUngewissePruefung then .nein else moeglich)

/-- Der Rechtssatz am Ergebnis: Fehlt die Voraussetzung und bleibt nur die ungewisse Prüfung, wird versagt. -/
theorem ungewisse_pruefung_keine_auflage :
    auflagenEignung ⟨2026, 12, 29⟩ true .ja = some .nein ∧
    (auflagenEignung ⟨2026, 12, 29⟩ true .ja).bind (fun w => bescheid ⟨2026, 12, 29⟩ .nein w .ja false) = some .versagen ∧
    (auflagenEignung ⟨2026, 12, 29⟩ false .ja).bind (fun w => bescheid ⟨2026, 12, 29⟩ .nein w .ja false) = some .erteilenMitAuflagen := by
  decide

example : auflagenEignung ⟨2017, 3, 9⟩ true .ja = none ∧ auflagenEignung ⟨2026, 12, 29⟩ false .offen = some .offen := by decide

/-- Wer im Bewilligungsverfahren nach § 13 Abs 3 eine Rolle hat. -/
inductive Beteiligter where
  | antragsteller
  | gemeindeOertlich
  | andere
  deriving DecidableEq, Repr

/-- Wie weit die Parteistellung reicht. -/
inductive Parteistellung where
  /-- Der Antragsteller: ohne Einschränkung. -/
  | uneingeschraenkt
  /-- Die Gemeinden: nur zu den öffentlichen Interessen der gefahrlosen Benützbarkeit der Straße und des örtlichen Verkehrsbedürfnisses. -/
  | gefahrlosigkeitUndOertlicherVerkehr
  | keine
  deriving DecidableEq, Repr

/-- **§ 13 Abs 3:** ‚Parteien des Verfahrens sind außer dem Antragsteller nur die örtlich in Betracht kommenden Gemeinden‘, diese nur zum
    Standpunkt der gefahrlosen Benützbarkeit und des örtlichen Verkehrsbedürfnisses.
    @key 20000303/p13/abs3 -/
def partei (stichtag : Datum) (wer : Beteiligter) : Option Parteistellung :=
  if Datum.lt stichtag ab2017 then none
  else some (match wer with
    | .antragsteller => .uneingeschraenkt
    | .gemeindeOertlich => .gefahrlosigkeitUndOertlicherVerkehr
    | .andere => .keine)

example : partei ⟨2026, 12, 29⟩ .antragsteller = some .uneingeschraenkt ∧
    partei ⟨2026, 12, 29⟩ .gemeindeOertlich = some .gefahrlosigkeitUndOertlicherVerkehr ∧
    partei ⟨2026, 12, 29⟩ .andere = some .keine ∧ partei ⟨2017, 3, 9⟩ .andere = none := by decide

/-- Wer nach § 13 Abs 8 Beschwerde erheben kann. -/
inductive Beschwerdefuehrer where
  /-- Z 1: anerkannte Umweltorganisation, deren örtliche Anerkennung Kärnten umfasst (`oertlich`). -/
  | umweltorganisation (oertlich : Bool)
  /-- Z 2: von der Trassenführung unmittelbar betroffener Grundeigentümer (`unmittelbar`). -/
  | grundeigentuemer (unmittelbar : Bool)
  deriving DecidableEq, Repr

/-- Worauf sich die Beschwerde richtet. -/
inductive Ruege where
  /-- Z 1 lit a: Bewilligung nach Abs 7, mit betroffenen Arten des Anhangs IV FFH-Richtlinie oder der Vogelschutz-Richtlinie. -/
  | artenschutz (geschuetzteArtenBetroffen : Bool)
  /-- Z 1 lit b: Einhaltung der bei Antragstellung geltenden technischen Lärmschutznormen. -/
  | laermnorm
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 13 Abs 8:** Gibt dieser Absatz das Beschwerderecht?
    @key 20000303/p13/abs8/satz1
    @key 20000303/p13/abs8/z1
    @key 20000303/p13/abs8/z2 -/
def beschwerderechtAus8 (stichtag : Datum) (wer : Beschwerdefuehrer) (ruege : Ruege) : Option Bool :=
  if Datum.lt stichtag ab2025 then none
  else some (match wer, ruege with
    | .umweltorganisation true, .artenschutz betroffen => betroffen
    | .umweltorganisation true, .laermnorm => true
    | .grundeigentuemer true, .laermnorm => true
    | _, _ => false)

example : beschwerderechtAus8 ⟨2026, 12, 29⟩ (.umweltorganisation true) (.artenschutz true) = some true ∧
    beschwerderechtAus8 ⟨2026, 12, 29⟩ (.umweltorganisation true) (.artenschutz false) = some false ∧
    beschwerderechtAus8 ⟨2026, 12, 29⟩ (.umweltorganisation false) .laermnorm = some false ∧
    beschwerderechtAus8 ⟨2026, 12, 29⟩ (.grundeigentuemer true) .laermnorm = some true ∧
    beschwerderechtAus8 ⟨2026, 12, 29⟩ (.grundeigentuemer true) (.artenschutz true) = some false ∧
    beschwerderechtAus8 ⟨2026, 12, 29⟩ (.grundeigentuemer false) .laermnorm = some false ∧
    beschwerderechtAus8 ⟨2024, 12, 31⟩ (.grundeigentuemer true) .laermnorm = none := by decide

/-! ## § 13 Abs 9: Kundmachung, Zustellfiktion, Fristen -/

/-- Der erste Satz des Abs 9: Mit Ablauf von zwei Wochen ab der Kundmachung gilt der Bescheid als zugestellt (rechnerischer Tag). -/
def zustellungRechnerisch (kundmachung : Datum) : Datum := Datum.plusTage kundmachung 14

/-- Die beiden Lesarten des letzten Tags der Fiktion: ohne Verschiebung oder nach § 33 Abs 2 AVG verschoben. -/
def zustellungVerschoben (kundmachung : Datum) : Datum := fristendeAvg33 (zustellungRechnerisch kundmachung)

/-- **§ 13 Abs 9 letzter Satz** (nur für die Parteien, für die die Zustellfiktion gilt: Umweltorganisationen und Grundeigentümer nach Abs 8,
    nicht Antragsteller und Gemeinden)**:** Die vier Wochen ab der Zustellung; der letzte Tag rückt nach § 33 Abs 2 AVG. Beide Lesarten der
    Zustellfiktion werden gerechnet; stimmen sie überein, steht das Ende fest. `none` vor dem 1. 1. 2025.
    @key 20000303/p13/abs9/satz1
    @key 20000303/p13/abs9/satz4 -/
def beschwerdeEnde (kundmachung : Datum) : Option Ende :=
  if Datum.lt kundmachung ab2025 then none
  else some (Ende.aus (fristendeAvg33 (Datum.plusTage (zustellungRechnerisch kundmachung) 28)).toTag
    (fristendeAvg33 (Datum.plusTage (zustellungVerschoben kundmachung) 28)).toTag)

/-- Kundmachung am 6. März 2026 (Freitag): Die zwei Wochen enden am Freitag, 20. März; die Beschwerdefrist am Freitag, 17. April. -/
example : beschwerdeEnde ⟨2026, 3, 6⟩ = some (.am (Datum.toTag ⟨2026, 4, 17⟩)) := by decide +kernel

/-- Am 17. April noch rechtzeitig, am 18. April nicht mehr. -/
example : (beschwerdeEnde ⟨2026, 3, 6⟩).map (fun e => (e.rechtzeitig (Datum.toTag ⟨2026, 4, 17⟩),
      e.rechtzeitig (Datum.toTag ⟨2026, 4, 18⟩))) = some (.ja, .nein) := by
  decide +kernel

/-- Kundmachung am Samstag, 7. März 2026: Die zwei Wochen enden rechnerisch am Samstag, 21. März. Ohne Verschiebung endet die
    Beschwerdefrist am Montag, 20. April (18. April ist Samstag); mit Verschiebung der Fiktion auf Montag, 23. März, am 20. April. -/
example : beschwerdeEnde ⟨2026, 3, 7⟩ = some (.am (Datum.toTag ⟨2026, 4, 20⟩)) := by decide +kernel

/-- Kundmachung am Freitag, 20. März 2026: Die zwei Wochen enden rechnerisch am Karfreitag, 3. April, verschoben am Dienstag, 7. April.
    Ohne Verschiebung endet die Beschwerdefrist am Montag, 4. Mai (der 1. Mai ist frei), mit Verschiebung am Dienstag, 5. Mai: offen. -/
theorem beschwerdefrist_offen :
    beschwerdeEnde ⟨2026, 3, 20⟩ = some (.offen (Datum.toTag ⟨2026, 5, 4⟩) (Datum.toTag ⟨2026, 5, 5⟩)) := by decide +kernel

/-- Am 4. Mai ist die Beschwerde jedenfalls rechtzeitig, am 6. Mai jedenfalls nicht, am 5. Mai ist es offen. -/
example : (beschwerdeEnde ⟨2026, 3, 20⟩).map (fun e => (e.rechtzeitig (Datum.toTag ⟨2026, 5, 4⟩),
      e.rechtzeitig (Datum.toTag ⟨2026, 5, 5⟩), e.rechtzeitig (Datum.toTag ⟨2026, 5, 6⟩))) = some (.ja, .offen, .nein) := by
  decide +kernel

/-- **§ 13 Abs 9 dritter Satz:** Die Bescheide dürfen frühestens sechs Wochen nach der Kundmachung von der Homepage entfernt werden.
    Lesart: gerechnet ist Kundmachung plus 42 Tage, der Tag, an dessen Ablauf die sechs Wochen enden.
    @key 20000303/p13/abs9/satz3 -/
def entfernbarAb (kundmachung : Datum) : Option Datum :=
  if Datum.lt kundmachung ab2025 then none else some (Datum.plusTage kundmachung 42)

example : entfernbarAb ⟨2026, 3, 6⟩ = some ⟨2026, 4, 17⟩ ∧ entfernbarAb ⟨2024, 12, 31⟩ = none := by decide +kernel

end AustrianLawLean.KtnStrG.Bewilligung
