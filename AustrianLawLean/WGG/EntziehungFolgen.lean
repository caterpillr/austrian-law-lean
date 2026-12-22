import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WGG.EntziehungAnerkennung
import AustrianLawLean.WGG.Gewinnverteilung
import AustrianLawLean.WGG.AufloesungAufsichtsrat

/-!
# Folgen der Entziehung: Geldleistung, Steueraufkommen, Übernahme der Anteile (§§ 36, 36a, 36b WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 36 (`NOR40218116`), § 36a (`NOR12154551`), § 36b (`NOR40216901`). Das RIS führt die Bestimmungen als Art. 1 § N.

Zitate:
* **§ 36 WGG:**
  * § 36 Abs 1: „Bei Entziehung der Anerkennung hat die Landesregierung, nach Anhörung des zuständigen Finanzamtes, der Bauvereinigung eine gemäß den Grundsätzen des Abs. 3 zu bemessende, zunächst vorläufige Geldleistung aufzuerlegen.“
  * § 36 Abs 2: „Die endgültige Geldleistung ist, nach Anhörung der nach dem Sitz der Bauvereinigung zuständigen Finanzbehörde, unter Berücksichtigung der vorläufigen Geldleistung so zu bemessen, dass den Mitgliedern (Genossenschaftern, Gesellschaftern) kein höherer vermögensrechtlicher Vorteil als im Falle ihres Ausscheidens (§ 10 Abs. 2) oder der Auflösung der Bauvereinigung (§ 11 Abs. 1) zukommt.“
  * § 36 Abs 3 Satz 1: „Die vorläufige Geldleistung gemäß Abs. 1 und die endgültige Geldleistung gemäß Abs. 2 sind auf Grundlage des letzten Jahresabschlusses zu bemessen, für den ein uneingeschränkter Bestätigungsvermerk und ein uneingeschränkter Gebarungsvermerk eines Revisionsverbandes erteilt wurden.“
  * § 36 Abs 3 Satz 2: „Dabei sind, bei der Bemessung der vorläufigen Geldleistung die in diesem Jahresabschluss ausgewiesenen Aktiv- und Passivwerte zugrunde zu legen und bei der Bemessung der endgültigen Geldleistung die im gewöhnlichen Geschäftsverkehr erzielbaren Werte (Verkehrswerte) für die in diesem Jahresabschluss ausgewiesenen Vermögensgegenstände und Schulden zum Zeitpunkt der Rechtskraft eines Bescheides nach § 35 Abs. 1.“
  * § 36 Abs 4: „Die Erfüllung der in den Abs. 1 bis 3 genannten Leistungen kann im Verwaltungswege erzwungen werden.“
  * § 36 Abs 5: „Die gesamten erbrachten Geldleistungen sind von der Landesregierung für Zwecke des gemeinnützigen Wohnungswesens zu verwenden.“
* **§ 36a WGG:**
  * § 36a Satz 1: „Soweit eine als gemeinnützig anerkannte Bauvereinigung für Einkünfte aus der Verwaltung von Eigenkapital im Sinne des § 7 Abs. 6 nach Maßgabe des Körperschaftsteuergesetzes 1988 unbeschränkt steuerpflichtig wurde, ist das betreffende Aufkommen an Körperschaftsteuer auf das Land aufzuteilen, in dem die Bauvereinigung ihren Sitz hat.“
  * § 36a Satz 2: „Diese Erträge sind für Zwecke des gemeinnützigen Wohnungswesens zu verwenden.“
* **§ 36b WGG:**
  * § 36b Abs 1: „Kommt es zu keiner rechtsgeschäftlichen Einigung gemäß § 35a steht der jeweils zuständigen Landesregierung, zum Erhalt möglichst leistbarer Wohnungsbestände in Regionen mit erhöhtem Wohnungsbedarf und zur nachhaltigen Sicherung der gemeinnützigen Vermögensbindung gemäß § 1 Abs. 3, das Instrument der Übernahme von Anteilsrechten zur Verfügung.“
  * § 36b Abs 2: „Die Übernahme erfolgt unter sinngemäßer Anwendung des § 35 Abs. 4 durch Bescheid der Landesregierung.“
  * § 36b Abs 3: „Mit Erlöschen ihrer Anteilsrechte haben die Mitglieder (Genossenschafter, Gesellschafter) gemäß § 10 Abs. 2 gegenüber dem, die Anteilsrechte übernehmenden Land, Anspruch auf Ersatz ihrer eingezahlten Einlagen und ihres Anteils am verteilbaren Gewinn.“
  * § 36b Abs 4: „Die Entscheidung über das Weiterführen der Bauvereinigung, entweder durch das Land selbst oder in Form einer Veräußerung der Anteile, trifft die Landesregierung nach Anhörung der Organe des Unternehmens, des Revisionsverbandes und der zuständigen Finanzbehörde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Höchstbeträge der §§ 10 Abs 2 und 3 rechnen `Gewinnverteilung.hoechstbetragAusscheiden` und `Gewinnverteilung.hoechstbetragAufloesung`.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §36“, „WGG §36a“, „WGG §36b“ (je 0 Treffer). 0 Treffer heißt nicht, dass es keine Rechtsprechung
gibt. VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 36 Abs 1 nennt die Anhörung des zuständigen Finanzamtes, Abs 2 die der Finanzbehörde nach dem Sitz; ob dieselbe Stelle gemeint ist, sagt der Text
  nicht.
* § 36 Abs 2 nennt als Obergrenze den Vorteil beim Ausscheiden oder bei der Auflösung. Nach § 10 Abs 2 und 3 sind beide Höchstbeträge gleich gebildet
  (`grenzen36_gleich`); welche Gewinnanteile im Ausscheidens- und im Auflösungsfall gelten, sagt § 36 nicht.
* § 36 Abs 2 verlangt die Bemessung „unter Berücksichtigung der vorläufigen Geldleistung“; was mit einem Mehrbetrag geschieht, sagt der Absatz nicht.
* § 36b Abs 1 nennt den Zweck der Übernahme (leistbare Wohnungsbestände, Vermögensbindung); das Modell liest ihn als Zweck, nicht als Voraussetzung.

## Befunde

* **Obergrenze (`vorteil36_nie_ueber`):** Wird mindestens die Mindestleistung auferlegt, bleibt den Mitgliedern rechnerisch nicht mehr als die
  Obergrenze.
* **Ersatz bei Übernahme (`ersatz36b_wie_ausscheiden`):** Der Anspruch gegen das Land ist der Betrag des § 10 Abs 2.

**Annahmen:** Beträge in Cent. Der Vorteil der Mitglieder ist das Nettovermögen (Aktiva minus Passiva) abzüglich der Geldleistung; diese Gleichsetzung
ist eine Annahme des Modells. Die Verkehrswerte sind Eingaben zum Zeitpunkt der Rechtskraft. Die Übernahme setzt ein Verfahren nach § 35a ohne
Einigung voraus; angemessene Frist ist eine Wertung.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 61 Mutanten, 53 gültig, 51 getötet, 2 überlebt, 8 ungültig. Die Überlebenden sind gleichwertig (die Beträge des § 35a werden nur addiert, zwei Ja-Nein-Angaben nur mit ‚und‘ verknüpft). Von den Sätzen ohne brechenden Mutanten des Werkzeugs bricht `vorteil36_nie_ueber` ein Mutant von Hand (ein Cent mehr in `geldleistungGenuegt36`); `grenzen36_gleich` vergleicht zwei Funktionen aus `Gewinnverteilung`. Für `uebernahmeDurchBescheid36b` bricht ein Mutant von Hand `uebernahme36b_faelle`.

## Nicht modelliert

* Die Bewertung der einzelnen Vermögensgegenstände und die Bemessung der vorläufigen Geldleistung innerhalb der Grundsätze des Abs 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36, 36a, 36b WGG | `jahresabschluss36_auswahl`, `vorteil36_nie_ueber`, `grenzen36_gleich`, `steueraufkommen36a_faelle`, `uebernahme36b_faelle`, `ersatz36b_wie_ausscheiden`

namespace AustrianLawLean.WGG.EntziehungFolgen

open AustrianLawLean.Grundlagen (Datum Bundesland)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.BegruendungVerkuendung (Form)
open AustrianLawLean.WGG.AnerkennungVerfahren (nurMitBescheid33)
open AustrianLawLean.WGG.EntziehungAnerkennung (Verpflichtung35a verpflichtet35a Bescheidteil veroeffentlichungEntspricht35)
open AustrianLawLean.WGG.Gewinnverteilung (eingezahlt10 hoechstbetragAusscheiden hoechstbetragAufloesung)
open AustrianLawLean.WGG.AufloesungAufsichtsrat (Zweck)

/-! ## § 36: Geldleistung -/

/-- Schritt der Landesregierung bei der Geldleistung. -/
inductive Schritt36 where
  | aufzuerlegen
  | erstNachAnhoerung
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 36 Abs 1: Bei Entziehung ist nach Anhörung des Finanzamtes eine zunächst vorläufige Geldleistung aufzuerlegen.

    @key p36/abs1 -/
def vorlaeufigeGeldleistung36 (entzogen finanzamtAngehoert : Bool) : Schritt36 :=
  if !entzogen then .nichtGeregelt else if finanzamtAngehoert then .aufzuerlegen else .erstNachAnhoerung

/-- § 36 Abs 2: die endgültige Geldleistung nach Anhörung der Finanzbehörde nach dem Sitz. -/
def endgueltigeGeldleistung36 (entzogen finanzbehoerdeAngehoert : Bool) : Schritt36 :=
  if !entzogen then .nichtGeregelt else if finanzbehoerdeAngehoert then .aufzuerlegen else .erstNachAnhoerung

/-- Ein Jahresabschluss mit den beiden Vermerken eines Revisionsverbandes. -/
structure Abschluss36 where
  jahr : Nat
  bestaetigungsvermerkUneingeschraenkt : Bool
  gebarungsvermerkUneingeschraenkt : Bool

/-- § 36 Abs 3 Satz 1: das Jahr des letzten Abschlusses mit beiden uneingeschränkten Vermerken (`none`: keiner).

    @key p36/abs3/satz1 -/
def massgeblicherAbschluss36 (l : List Abschluss36) : Option Nat :=
  ((l.filter (fun a => a.bestaetigungsvermerkUneingeschraenkt && a.gebarungsvermerkUneingeschraenkt)).map (fun a => a.jahr)).max?

/-- Die Werte für die Vermögensgegenstände und Schulden des maßgeblichen Abschlusses (Cent): ausgewiesen und, zum Zeitpunkt der Rechtskraft, Verkehrswerte. -/
structure Bewertung36 where
  aktivaBuch : Nat
  passivaBuch : Nat
  aktivaVerkehr : Nat
  passivaVerkehr : Nat

/-- § 36 Abs 3 Satz 2, erster Halbsatz: für die vorläufige Geldleistung die ausgewiesenen Aktiv- und Passivwerte. -/
def nettoVorlaeufig36 (b : Bewertung36) : Int := b.aktivaBuch - b.passivaBuch

/-- § 36 Abs 3 Satz 2, zweiter Halbsatz: für die endgültige die Verkehrswerte zum Zeitpunkt der Rechtskraft eines Bescheides nach § 35 Abs 1; ohne
    Rechtskraft (`none`) gibt es diesen Zeitpunkt nicht.

    @key p36/abs3/satz2 -/
def nettoEndgueltig36 (rechtskraft : Option Datum) (b : Bewertung36) : Option Int :=
  rechtskraft.map (fun _ => (b.aktivaVerkehr : Int) - b.passivaVerkehr)

/-- § 36 Abs 2: Mindestleistung in Cent, damit den Mitgliedern nicht mehr als `grenzeCent` zukommt (Annahme: Vorteil = Nettovermögen minus Leistung). -/
def mindestGeldleistung36 (nettoCent : Int) (grenzeCent : Nat) : Nat := (nettoCent - grenzeCent).toNat

/-- § 36 Abs 2: Genügt eine endgültige Leistung der Obergrenze?

    @key p36/abs2 -/
def geldleistungGenuegt36 (nettoCent : Int) (grenzeCent leistungCent : Nat) : Bool := decide (mindestGeldleistung36 nettoCent grenzeCent ≤ leistungCent)

/-- § 36 Abs 2: Die vorläufige wird angerechnet; ein Mehrbetrag ist getrennt ausgewiesen (der Text sagt nichts über seine Behandlung). -/
structure Anrechnung36 where
  nochZuZahlenCent : Nat
  vorlaeufigUeberEndgueltigCent : Nat
  deriving DecidableEq, Repr

/-- Anrechnung der vorläufigen auf die endgültige Geldleistung. -/
def anrechnung36 (endgueltigCent vorlaeufigCent : Nat) : Anrechnung36 := ⟨endgueltigCent - vorlaeufigCent, vorlaeufigCent - endgueltigCent⟩

/-- § 36 Abs 4: Die auferlegten Leistungen können im Verwaltungswege erzwungen werden.

    @key p36/abs4 -/
def vollstreckbar36 (auferlegt : Bool) : Wertung := if auferlegt then .ja else .offen

/-! ## § 36 Abs 5 und § 36a: Zweckbindung -/

/-- Woher die Mittel kommen. -/
inductive Ertrag36 where
  | geldleistungen
  | koerperschaftsteueranteil
  | sonstige
  deriving DecidableEq, Repr

/-- § 36 Abs 5 (die gesamten erbrachten Geldleistungen) und § 36a Satz 2 (diese Erträge) sind für Zwecke des gemeinnützigen Wohnungswesens zu verwenden.

    @key p36/abs5 p36a/t1/satz2 -/
def verwendung36 (q : Ertrag36) (z : Zweck) : Wertung :=
  match q with
  | .sonstige => .offen
  | _ =>
    match z with
    | .gemeinnuetzigesWohnungswesen => .ja
    | .sonstiger => .nein

/-- § 36a Satz 1: „Soweit“ eine anerkannte Bauvereinigung für Einkünfte aus der Verwaltung von Eigenkapital (§ 7 Abs 6) unbeschränkt steuerpflichtig
    wurde, geht dieser Teil des Körperschaftsteueraufkommens an das Land des Sitzes (höchstens das gesamte Aufkommen).

    @key p36a/t1/satz1 -/
def steueraufkommenAnLand36a (anerkannt unbeschraenktSteuerpflichtig : Bool) (aufkommenCent ausEigenkapitalverwaltungCent : Nat)
    (sitz : Bundesland) : Option (Bundesland × Nat) :=
  if anerkannt && unbeschraenktSteuerpflichtig then some (sitz, min ausEigenkapitalverwaltungCent aufkommenCent) else none

/-! ## § 36b: Übernahme von Anteilsrechten -/

/-- Steht der Landesregierung das Instrument zur Verfügung? -/
inductive Uebernahme36b where
  | verfuegbar
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 36b Abs 1: Kommt keine rechtsgeschäftliche Einigung nach § 35a zustande, steht das Instrument zur Verfügung (`EntziehungAnerkennung.verpflichtet35a`);
    ohne Verfahren nach § 35a und bei Einigung sagt der Absatz nichts.

    @key p36b/abs1 -/
def uebernahme36b (verfahrenNach35a : Bool) (v : Option Verpflichtung35a) (fristAbgelaufen : Wertung) (einlagenCent gewinnanteilCent : Nat) :
    Uebernahme36b :=
  if !verfahrenNach35a then .nichtGeregelt
  else match verpflichtet35a v fristAbgelaufen einlagenCent gewinnanteilCent with
    | .ja => .nichtGeregelt
    | .nein => .verfuegbar
    | .offen => .offen

/-- § 36b Abs 2: Übernahme durch Bescheid (§ 33 Abs 1: schriftlich).

    @key p36b/abs2 -/
def uebernahmeDurchBescheid36b (bescheid : Option Form) : Wertung := nurMitBescheid33 bescheid

/-- § 36b Abs 2: „unter sinngemäßer Anwendung des § 35 Abs. 4“: Veröffentlichung des Spruches des Übernahmebescheids (`EntziehungAnerkennung.veroeffentlichungEntspricht35`). -/
def veroeffentlichung36b (bescheid : Option Form) (teil : Bescheidteil) (imAmtsblatt aufKostenDerBauvereinigung : Bool) : Wertung :=
  veroeffentlichungEntspricht35 (uebernahmeDurchBescheid36b bescheid != .nein) teil imAmtsblatt aufKostenDerBauvereinigung

/-- § 36b Abs 3 mit § 10 Abs 2 und 4: Mit Erlöschen der Anteilsrechte Anspruch gegen das übernehmende Land auf Ersatz der eingezahlten Einlagen (ohne
    Beträge aus Kapitalberichtigung) und des Anteils am verteilbaren Gewinn (`none`: nicht erloschen).

    @key p36b/abs3 -/
def ersatzanspruch36b (erloschen : Bool) (einlagenCent ausKapitalberichtigungCent gewinnanteilCent : Nat) : Option Nat :=
  if erloschen then some (eingezahlt10 einlagenCent ausKapitalberichtigungCent + gewinnanteilCent) else none

/-- Wie die Bauvereinigung weitergeführt wird. -/
inductive Fortfuehrung36b where
  | durchDasLand
  | veraeusserungDerAnteile
  | sonstige
  deriving DecidableEq, Repr

/-- § 36b Abs 4: die vor der Entscheidung Anzuhörenden. -/
inductive Anhoerung36b where
  | organeDesUnternehmens
  | revisionsverband
  | finanzbehoerde
  deriving DecidableEq, Repr

/-- § 36b Abs 4: die fehlenden Anhörungen. -/
def fehlendeAnhoerungen36b (organe verband behoerde : Bool) : List Anhoerung36b :=
  (if organe then [] else [.organeDesUnternehmens]) ++ (if verband then [] else [.revisionsverband]) ++
  (if behoerde then [] else [.finanzbehoerde])

/-- § 36b Abs 4: Die Entscheidung (Land selbst oder Veräußerung der Anteile) trifft die Landesregierung nach Anhörung der drei; bei anderen Wegen
    sagt der Absatz nichts.

    @key p36b/abs4 -/
def entscheidungNachAnhoerung36b (f : Fortfuehrung36b) (organe verband behoerde : Bool) : Wertung :=
  match f with
  | .sonstige => .offen
  | _ => Wertung.ofBool (fehlendeAnhoerungen36b organe verband behoerde).isEmpty

/-! ## Sätze -/

/-- Schritte der Geldleistung: Entziehung und Anhörung. -/
theorem geldleistung36_schritte :
    vorlaeufigeGeldleistung36 true true = .aufzuerlegen ∧ vorlaeufigeGeldleistung36 true false = .erstNachAnhoerung ∧
    vorlaeufigeGeldleistung36 false true = .nichtGeregelt ∧ endgueltigeGeldleistung36 true true = .aufzuerlegen ∧
    endgueltigeGeldleistung36 true false = .erstNachAnhoerung ∧ endgueltigeGeldleistung36 false false = .nichtGeregelt ∧
    vollstreckbar36 true = .ja ∧ vollstreckbar36 false = .offen := by decide

/-- Der letzte Abschluss mit beiden Vermerken; spätere eingeschränkte zählen nicht. -/
theorem jahresabschluss36_auswahl :
    massgeblicherAbschluss36 [⟨2023, true, true⟩, ⟨2025, true, false⟩, ⟨2024, true, true⟩, ⟨2026, false, true⟩] = some 2024 ∧
    massgeblicherAbschluss36 [⟨2025, true, false⟩, ⟨2026, false, true⟩] = none ∧ massgeblicherAbschluss36 [] = none ∧
    massgeblicherAbschluss36 [⟨2022, true, true⟩, ⟨2021, true, true⟩] = some 2022 := by decide

/-- Buchwerte für die vorläufige, Verkehrswerte nach Rechtskraft für die endgültige Geldleistung. -/
theorem bewertung36_werte :
    nettoVorlaeufig36 ⟨1000, 400, 2000, 500⟩ = 600 ∧ nettoVorlaeufig36 ⟨100, 400, 2000, 500⟩ = -300 ∧
    nettoEndgueltig36 (some ⟨2026, 1, 1⟩) ⟨1000, 400, 2000, 500⟩ = some 1500 ∧ nettoEndgueltig36 none ⟨1000, 400, 2000, 500⟩ = none := by decide

/-- Obergrenze beidseitig: die Mindestleistung genügt, ein Cent weniger nicht. -/
theorem mindestleistung36_grenzen :
    mindestGeldleistung36 1500 200 = 1300 ∧ geldleistungGenuegt36 1500 200 1300 = true ∧ geldleistungGenuegt36 1500 200 1299 = false ∧
    mindestGeldleistung36 100 200 = 0 ∧ geldleistungGenuegt36 (-5) 0 0 = true ∧
    anrechnung36 1300 500 = ⟨800, 0⟩ ∧ anrechnung36 500 1300 = ⟨0, 800⟩ ∧ anrechnung36 500 500 = ⟨0, 0⟩ := by decide

/-- Mit mindestens der Mindestleistung bleibt den Mitgliedern rechnerisch nicht mehr als die Obergrenze. -/
theorem vorteil36_nie_ueber (netto : Int) (grenze leistung : Nat) (h : geldleistungGenuegt36 netto grenze leistung = true) :
    netto - leistung ≤ grenze := by
  unfold geldleistungGenuegt36 mindestGeldleistung36 at h
  simp at h
  omega

/-- Die Höchstbeträge beim Ausscheiden (aus dem Vermögen) und bei der Auflösung sind für dieselben Beträge gleich. -/
theorem grenzen36_gleich (e k g : Nat) :
    hoechstbetragAusscheiden .ausDemVermoegenDerBauvereinigung e k g = some (hoechstbetragAufloesung e k g) := rfl

/-- Zweckbindung der Geldleistungen und der Erträge. -/
theorem verwendung36_faelle :
    verwendung36 .geldleistungen .gemeinnuetzigesWohnungswesen = .ja ∧ verwendung36 .geldleistungen .sonstiger = .nein ∧
    verwendung36 .koerperschaftsteueranteil .gemeinnuetzigesWohnungswesen = .ja ∧ verwendung36 .koerperschaftsteueranteil .sonstiger = .nein ∧
    verwendung36 .sonstige .sonstiger = .offen := by decide

/-- § 36a: nur bei Anerkennung und unbeschränkter Steuerpflicht, nur der betreffende Teil, an das Land des Sitzes. -/
theorem steueraufkommen36a_faelle :
    steueraufkommenAnLand36a true true 1000 300 .tirol = some (.tirol, 300) ∧
    steueraufkommenAnLand36a true true 200 300 .wien = some (.wien, 200) ∧
    steueraufkommenAnLand36a false true 1000 300 .wien = none ∧ steueraufkommenAnLand36a true false 1000 300 .wien = none := by decide

/-- § 36b Abs 1: ohne Einigung verfügbar; mit Einigung, ohne Verfahren oder bei laufender Frist nicht festgestellt. -/
theorem uebernahme36b_faelle :
    uebernahme36b true none .ja 100 50 = .verfuegbar ∧ uebernahme36b true none .nein 100 50 = .offen ∧
    uebernahme36b true (some ⟨true, true, true, 150, .ja⟩) .ja 100 50 = .nichtGeregelt ∧ uebernahme36b false none .ja 100 50 = .nichtGeregelt ∧
    uebernahmeDurchBescheid36b none = .nein ∧ uebernahmeDurchBescheid36b (some .schriftlich) = .offen ∧
    veroeffentlichung36b (some .schriftlich) .spruch true true = .ja ∧ veroeffentlichung36b (some .schriftlich) .spruch true false = .nein ∧
    veroeffentlichung36b none .spruch true true = .offen ∧ veroeffentlichung36b (some .muendlich) .spruch true true = .offen := by decide

/-- § 36b Abs 4: die drei Anhörungen je einzeln. -/
theorem anhoerung36b_faelle :
    entscheidungNachAnhoerung36b .durchDasLand true true true = .ja ∧ entscheidungNachAnhoerung36b .veraeusserungDerAnteile true true true = .ja ∧
    entscheidungNachAnhoerung36b .durchDasLand false true true = .nein ∧ entscheidungNachAnhoerung36b .durchDasLand true false true = .nein ∧
    entscheidungNachAnhoerung36b .durchDasLand true true false = .nein ∧ entscheidungNachAnhoerung36b .sonstige true true true = .offen ∧
    fehlendeAnhoerungen36b false false false = [.organeDesUnternehmens, .revisionsverband, .finanzbehoerde] := by decide

/-- Der Ersatzanspruch bei Übernahme ist der Betrag, den § 10 Abs 2 beim Ausscheiden aus dem Vermögen zulässt, und nur nach Erlöschen. -/
theorem ersatz36b_wie_ausscheiden (e k g : Nat) :
    ersatzanspruch36b true e k g = hoechstbetragAusscheiden .ausDemVermoegenDerBauvereinigung e k g ∧ ersatzanspruch36b false e k g = none :=
  ⟨rfl, rfl⟩

end AustrianLawLean.WGG.EntziehungFolgen
