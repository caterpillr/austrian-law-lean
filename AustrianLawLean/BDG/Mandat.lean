import AustrianLawLean.BDG.UrlaubVerbrauch

/-!
# Bundesbeamte: politische Mandate, Dienstfreistellungen, IKT-Kontrolle und Dienstwohnung (§§ 78a bis 78c, 79c bis 80 BDG 1979)

Fassung: Gesetzesnummer `10008470`. § 78a (`NOR40250360`), § 78b (`NOR40010520`), § 78c (`NOR40211981`), § 79c (`NOR40109048`), § 79d (`NOR40109058`),
§ 79e (`NOR40246016`), § 79f (`NOR40206328`), § 79g (`NOR40206329`), § 79h (`NOR40202208`), § 79i (`NOR40262707`), § 80 (`NOR40211982`).
Die Fassungen zum 1. Jänner 2029 lauten gleich; eine Novelle vom Dezember 2026 zu diesen Paragrafen ist nicht kundgemacht.
RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979).
Personenkreis: Beamtinnen und Beamte des Bundes (nicht Vertragsbedienstete, Landes- und Gemeindebeamte, Richterinnen und Richter). Die
Bestimmungen über IKT-Kontrollen gelten nicht für Beamte der Parlamentsdirektion und des Parlamentarischen Datenschutzkomitees, soweit § 79i
das sagt.

Zitate:
* **§ 78a Abs 2 BDG:** „… durch Gewährung der erforderlichen freien Zeit bis zum Höchstausmaß von 90 Stunden je Kalenderjahr, bei Bürgermeistern
  bis zum Höchstausmaß von 180 Stunden je Kalenderjahr …“
* **§ 78c Abs 4 Z 2 BDG:** „einen Beitrag zur Deckung des Pensionsaufwandes (Deckungsbeitrag) im Ausmaß von 31,8% des Aufwandes an
  Aktivbezügen, wobei die vom Beamten einbehaltenen Pensionsbeiträge anzurechnen sind.“
* **§ 79e Abs 4 BDG:** „Kontrollmaßnahmen dürfen sich nur auf Organisationseinheiten mit mindestens fünf Bediensteten beziehen.“
* **§ 80 Abs 7 BDG:** „… hat sie der Beamte innerhalb der ortsüblichen Frist zu räumen. Die Räumungsfrist kann, wenn es das dienstliche
  Interesse erfordert, bis auf einen Monat herabgesetzt werden. Eine Verlängerung der Räumungsfrist bis auf insgesamt ein Jahr ist zulässig …“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §78a" --gericht Vwgh --text` (9 Treffer, drei gelesen).
* **VwGH 95/12/0156 (ECLI:AT:VWGH:2001:1995120156.X01):** § 78a regelt ausdrücklich nur die Dienstfreistellung für Gemeindemandatare
  (Rest des Rechtssatzes nicht gelesen).
Zu §§ 78b, 78c, 79c bis 80 nicht abgefragt.

## Annahmen und Lesarten

* § 78a Abs 4: Das Höchstmaß ist die halbe Wochendienstzeit in Stunden, abzüglich der nach Abs 2 Z 2 gewährten freien Zeit, und die Stunden
  sind ganze.

## Nicht modelliert

* Die möglichst gleichmäßige Festlegung im Voraus (§ 78a Abs 5) ist nicht gerechnet.
* Ob Mandatsausübung eine Freistellung erfordert, dienstliche Gründe wichtig sind oder eine Nutzung missbräuchlich ist, ist Wertung.
* § 79d verweist auf eine Verordnung der Bundesregierung (Nutzungsgrundsätze); sie wurde nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 78a bis 78c, 79c bis 80 BDG (politische Mandate, Gewerkschaftsfreistellung, IKT-Kontrolle, Dienstwohnung) | `bdg_freie_zeit_buergermeister`, `bdg_deckungsbeitrag_mit_anrechnung`, `bdg_wohnung_zwingend_entzogen_ausser_bei_tod`

namespace AustrianLawLean.BDG.Mandat

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.UrlaubVerbrauch (Gewaehrung)

/-! ## Gemeindemandate (§§ 78a, 78b) -/

/-- Funktionen in der Gemeinde oder Bezirksvertretung. -/
inductive Gemeindefunktion where
  | buergermeister
  | bezirksvorsteher
  | bezirksvorsteherStellvertreter
  /-- Mitglied eines Gemeindevorstandes oder Stadtsenates. -/
  | gemeindevorstandOderStadtsenat
  /-- Mitglied eines Gemeinderates oder einer Bezirksvertretung. -/
  | gemeinderatOderBezirksvertretung
  deriving DecidableEq, Repr

/-- § 78a Abs 1: Bei jeder dieser Funktionen, wenn dem Bund Ersatz nach Abs 6 geleistet wird oder die Freistellung unter anteiliger Bezugskürzung
    beantragt ist.
    @key p78a/abs1/satz1 @key p78a/abs1/z1 @key p78a/abs1/z2 @key p78a/abs1/z3 @key p78a/abs1/z4 @key p78a/abs1/s1 -/
def ersatzOderKuerzung (ersatzGeleistet kuerzungBeantragt : Bool) : Bool := ersatzGeleistet || kuerzungBeantragt

/-- § 78a Abs 2: Höchstausmaß freier Zeit je Kalenderjahr in Stunden.
    @key p78a/abs2/z2 -/
def freieZeitHoechstens (f : Gemeindefunktion) : Nat := if f = .buergermeister then 180 else 90

/-- Befund: Bürgermeister bekommen doppelt so viele freie Stunden wie andere Mandatare. -/
theorem bdg_freie_zeit_buergermeister : freieZeitHoechstens .buergermeister = 180 ∧ freieZeitHoechstens .bezirksvorsteher = 90 ∧
    freieZeitHoechstens .gemeinderatOderBezirksvertretung = 90 := by decide

/-- § 78a Abs 1 bis 3: Anspruch auf Dienstfreistellung. Erforderlich sind Ersatz oder beantragte Kürzung; Dienstplanerleichterungen und freie Zeit
    reichen nicht aus (`reichenAus` gleich nein); ausgeschlossen bei herabgesetzter Wochendienstzeit oder Teilzeit nach MSchG oder VKG und wenn die
    Freistellung den Dienstbetrieb erheblich beeinträchtigt (Abs 5).
    @key p78a/abs5 @key p78a/abs2/satz1 @key p78a/abs2/z1 @key p78a/abs2/s1/satz1 @key p78a/abs2/s1/satz2 @key p78a/abs3/satz1 @key p78a/abs3/z1 @key p78a/abs3/z2 -/
def dienstfreistellungMandat (ansuchen ersatz kuerzung herabgesetzt teilzeitMSchGVKG : Bool) (reichenAus beeintraechtigtBetrieb : Wertung) :
    Gewaehrung :=
  if !ansuchen || !ersatzOderKuerzung ersatz kuerzung || herabgesetzt || teilzeitMSchGVKG then .ausgeschlossen
  else match reichenAus.oder beeintraechtigtBetrieb with
    | .nein => .anspruch
    | .ja => .ausgeschlossen
    | .offen => .offen

example : dienstfreistellungMandat true true false false false .nein .nein = .anspruch ∧ dienstfreistellungMandat true false true false false .nein .nein = .anspruch ∧
    dienstfreistellungMandat true false false false false .nein .nein = .ausgeschlossen ∧ dienstfreistellungMandat false true false false false .nein .nein = .ausgeschlossen ∧
    dienstfreistellungMandat true true false true false .nein .nein = .ausgeschlossen ∧ dienstfreistellungMandat true true false false true .nein .nein = .ausgeschlossen ∧
    dienstfreistellungMandat true true false false false .ja .nein = .ausgeschlossen ∧ dienstfreistellungMandat true true false false false .offen .nein = .offen ∧
    dienstfreistellungMandat true true false false false .nein .ja = .ausgeschlossen ∧
    dienstfreistellungMandat true true false false false .nein .offen = .offen := by
  decide

/-- § 78a Abs 4: Höchstausmaß der Dienstfreistellung in vollen Stunden: die halbe regelmäßige Wochendienstzeit, verkürzt um die auf
    die Woche entfallenden Stunden freier Zeit nach Abs 2 Z 2.
    @key p78a/abs4/satz1 @key p78a/abs4/satz2 @key p78a/abs4/satz3 -/
def dienstfreistellungHoechstens (wochenstunden freieZeitStunden : Nat) : Nat := wochenstunden / 2 - freieZeitStunden

example : dienstfreistellungHoechstens 40 0 = 20 ∧ dienstfreistellungHoechstens 40 5 = 15 ∧ dienstfreistellungHoechstens 39 0 = 19 := by decide

/-- § 78a Abs 5a Satz 1 und 2: Sollgrenzen im Monatsdurchschnitt eines Kalenderhalbjahres (freie Zeit: Bürgermeister das Doppelte).
    @key p78a/abs5a/satz1 @key p78a/abs5a/satz2 -/
def sollGrenzen (f : Gemeindefunktion) (monatsdurchschnittFrei monatsdurchschnittFreistellung : Nat) : Bool :=
  decide (monatsdurchschnittFrei ≤ (if f = .buergermeister then 16 else 8)) && decide (monatsdurchschnittFreistellung ≤ 78)

example : sollGrenzen .bezirksvorsteher 8 78 = true ∧ sollGrenzen .bezirksvorsteher 9 78 = false ∧
    sollGrenzen .buergermeister 16 78 = true ∧ sollGrenzen .buergermeister 17 78 = false ∧ sollGrenzen .bezirksvorsteher 8 79 = false := by
  decide

/-- § 78a Abs 5a Satz 3: In einer Kalenderwoche höchstens die Hälfte der als Monatsdurchschnitt festgelegten Dienstfreistellung.
    @key p78a/abs5a/satz3 -/
def wochenGrenzeEingehalten (inDerWoche monatsdurchschnittFestgelegt : Nat) : Bool := decide (2 * inDerWoche ≤ monatsdurchschnittFestgelegt)

example : wochenGrenzeEingehalten 20 40 = true ∧ wochenGrenzeEingehalten 21 40 = false := by decide

/-- § 78a Abs 6: Ersatz an den Bund (Cent): Aktivitätsaufwand plus 50 % Zuschlag auf die Bezüge der Freistellungszeit, von denen ein
    Pensionsbeitrag zu leisten ist; als Bruch mit Nenner 2.
    @key p78a/abs6/satz1 @key p78a/abs6/z1 @key p78a/abs6/z2 -/
def ersatzMandatDoppelt (aktivitaetsaufwand pensionsbeitragspflichtigeBezuege : Nat) : Nat :=
  2 * aktivitaetsaufwand + pensionsbeitragspflichtigeBezuege

example : ersatzMandatDoppelt 1000 800 = 2800 := by decide

/-- § 78b: Außerdienststellung unter Entfall der Bezüge auf Antrag für Bürgermeister, Bezirksvorsteher und Mitglieder eines Stadtsenates oder
    Gemeindevorstandes (Stadtrates); § 78a ist dann nicht anzuwenden; die Zeit ist ruhegenussfähig.
    @key p78b/t1/satz1 @key p78b/z1 @key p78b/z2 @key p78b/z3 @key p78b/s1/satz1 -/
def ausserDienststellung (antrag : Bool) (f : Gemeindefunktion) : Gewaehrung :=
  if !antrag then .ausgeschlossen
  else match f with
    | .buergermeister | .bezirksvorsteher | .gemeindevorstandOderStadtsenat => .anspruch
    | _ => .ausgeschlossen

example : ausserDienststellung true .buergermeister = .anspruch ∧ ausserDienststellung true .bezirksvorsteher = .anspruch ∧
    ausserDienststellung true .gemeindevorstandOderStadtsenat = .anspruch ∧
    ausserDienststellung true .bezirksvorsteherStellvertreter = .ausgeschlossen ∧
    ausserDienststellung true .gemeinderatOderBezirksvertretung = .ausgeschlossen ∧ ausserDienststellung false .buergermeister = .ausgeschlossen := by
  decide

/-! ## Freistellung für Einrichtungen und Berufsvereinigungen (§ 78c) -/

/-- § 78c Abs 1: Volle Dienstfreistellung unter Fortzahlung („kann“) im öffentlichen Interesse, ohne entgegenstehende wichtige Gründe und gegen
    Ersatz; eine teilweise ist unzulässig.
    @key p78c/abs1/satz1 @key p78c/abs1/z1 @key p78c/abs1/z2 @key p78c/abs1/s1 -/
def volleFreistellungEinrichtung (antrag ersatz teilweise : Bool) (gruendeEntgegen oeffentlichesInteresse : Wertung) : Gewaehrung :=
  if !antrag || !ersatz || teilweise then .ausgeschlossen
  else match oeffentlichesInteresse.und gruendeEntgegen.nicht with
    | .ja => .moeglich
    | .nein => .ausgeschlossen
    | .offen => .offen

example : volleFreistellungEinrichtung true true false .nein .ja = .moeglich ∧ volleFreistellungEinrichtung true false false .nein .ja = .ausgeschlossen ∧
    volleFreistellungEinrichtung true true true .nein .ja = .ausgeschlossen ∧ volleFreistellungEinrichtung false true false .nein .ja = .ausgeschlossen ∧
    volleFreistellungEinrichtung true true false .ja .ja = .ausgeschlossen ∧ volleFreistellungEinrichtung true true false .nein .nein = .ausgeschlossen ∧
    volleFreistellungEinrichtung true true false .offen .ja = .offen := by decide

/-- § 78c Abs 1a: Öffentliches Interesse jedenfalls auch bei Wissenstransfer oder beruflicher Mobilität.
    @key p78c/abs1a -/
def oeffentlichesInteresse78c (wissenstransferOderMobilitaet : Bool) : Wertung := if wissenstransferOderMobilitaet then .ja else .offen

example : oeffentlichesInteresse78c true = .ja ∧ oeffentlichesInteresse78c false = .offen := by decide

/-- § 78c Abs 2 und 3: Freistellung für eine Funktion in einer freiwilligen kollektivvertragsfähigen Berufsvereinigung öffentlich Bediensteter
    (volle gegen Ersatz: Anspruch; teilweise gegen anteiligen Ersatz ohne entgegenstehende wichtige Gründe: Anspruch); keine gleichzeitige oder
    folgende Kombination mit Sonderurlaub aus demselben Anlass.
    @key p78c/abs2 @key p78c/abs3/satz1 @key p78c/abs3/satz3 -/
def freistellungBerufsvereinigung (antrag ersatz teilweise sonderurlaubAusDiesemAnlass : Bool) (gruendeEntgegen : Wertung) : Gewaehrung :=
  if !antrag || !ersatz || sonderurlaubAusDiesemAnlass then .ausgeschlossen
  else if !teilweise then .anspruch
  else match gruendeEntgegen with
    | .nein => .anspruch
    | .ja => .ausgeschlossen
    | .offen => .offen

example : freistellungBerufsvereinigung true true false false .ja = .anspruch ∧ freistellungBerufsvereinigung true true true false .nein = .anspruch ∧
    freistellungBerufsvereinigung true true true false .ja = .ausgeschlossen ∧ freistellungBerufsvereinigung true true true false .offen = .offen ∧
    freistellungBerufsvereinigung true true false true .nein = .ausgeschlossen ∧ freistellungBerufsvereinigung true false false false .nein = .ausgeschlossen ∧
    freistellungBerufsvereinigung false true false false .nein = .ausgeschlossen := by decide

/-- § 78c Abs 4: Deckungsbeitrag zum Pensionsaufwand in Tausendstel-Cent: 31,8 % (plus Änderung durch eine künftige Beitragsänderung, in
    Promille) des Aufwandes an Aktivbezügen, abzüglich der einbehaltenen Pensionsbeiträge.
    @key p78c/abs4/z2 @key p78c/abs4/s1/satz1 @key p78c/abs4/s1/satz2 -/
def deckungsbeitragPromille (aktivbezuegeCent einbehalteneCent aenderungPromille : Nat) : Nat :=
  aktivbezuegeCent * (318 + aenderungPromille) - 1000 * einbehalteneCent

/-- Befund: Bei 100 000 Cent Aktivbezügen und 12 550 Cent einbehaltenen Beiträgen bleiben 19 250 Cent. -/
theorem bdg_deckungsbeitrag_mit_anrechnung : deckungsbeitragPromille 100000 12550 0 = 19250000 ∧
    deckungsbeitragPromille 100000 0 0 = 31800000 ∧ deckungsbeitragPromille 100000 0 2 = 32000000 := by decide

/-! ## IKT-Nutzung und Kontrolle (§§ 79d bis 79i) -/

/-- § 79d Satz 2 und 3: Private Nutzung in eingeschränktem Ausmaß nur ohne Missbrauch, Ansehensschaden, Störung des Dienstbetriebs und Gefährdung
    der Infrastruktur; einen Anspruch gibt es nicht (Satz 3).
    @key p79d/t1/satz2 @key p79d/t1/satz3 -/
def privateNutzungErlaubt (missbraeuchlich ansehenSchadet dienstbetriebStoert sicherheitGefaehrdet : Wertung) : Wertung :=
  (((missbraeuchlich.nicht).und ansehenSchadet.nicht).und dienstbetriebStoert.nicht).und sicherheitGefaehrdet.nicht

example : privateNutzungErlaubt .nein .nein .nein .nein = .ja ∧ privateNutzungErlaubt .ja .nein .nein .nein = .nein ∧
    privateNutzungErlaubt .nein .ja .nein .nein = .nein ∧ privateNutzungErlaubt .nein .nein .ja .nein = .nein ∧
    privateNutzungErlaubt .nein .nein .nein .ja = .nein ∧ privateNutzungErlaubt .offen .nein .nein .nein = .offen := by decide

/-- Zweck einer Verarbeitung (§ 79e Abs 2). -/
inductive Zweck where
  /-- Z 1: Schäden an der Infrastruktur abwehren oder ihre Funktionsfähigkeit sichern. -/
  | infrastruktur
  /-- Z 2 lit a: weitere Dienstpflichtverletzungen verhindern, wenn Beschränkungen nicht ausreichen. -/
  | weitereVerhindern (beschraenkungenReichenNicht : Bool)
  /-- Z 2 lit b: Sachverhalt klarstellen. -/
  | klarstellen
  deriving DecidableEq, Repr

/-- § 79e Abs 2: Darf verarbeitet werden? Bei Z 2 nur mit begründetem Verdacht einer gröblichen Dienstpflichtverletzung und Auftrag der
    Dienststellenleitung; immer nur, soweit erforderlich; `nachrichtenInhalte` und `telefonie` nach Abs 3.
    @key p79e/abs2/satz1 @key p79e/abs2/z1 @key p79e/abs2/z2/satz1 @key p79e/abs2/z2/lita @key p79e/abs2/z2/litb @key p79e/abs2/s1 @key p79e/abs3/satz1 @key p79e/abs3/satz2 @key p79e/abs3/satz3 -/
def kontrolleZulaessig (z : Zweck) (verdachtUndAuftrag erforderlich telefonie nachrichtenInhalte : Bool) (inhalteUnbedingtErforderlich : Wertung) :
    Wertung :=
  if !erforderlich || telefonie then .nein
  else match z with
    | .infrastruktur => if nachrichtenInhalte then inhalteUnbedingtErforderlich else .ja
    | .weitereVerhindern r => Wertung.ofBool (verdachtUndAuftrag && r && !nachrichtenInhalte)
    | .klarstellen => Wertung.ofBool (verdachtUndAuftrag && !nachrichtenInhalte)

example : kontrolleZulaessig .infrastruktur false true false false .nein = .ja ∧ kontrolleZulaessig .infrastruktur false false false false .ja = .nein ∧
    kontrolleZulaessig .infrastruktur false true true false .ja = .nein ∧ kontrolleZulaessig .infrastruktur false true false true .nein = .nein ∧
    kontrolleZulaessig .infrastruktur false true false true .offen = .offen ∧ kontrolleZulaessig (.weitereVerhindern true) true true false false .nein = .ja ∧
    kontrolleZulaessig (.weitereVerhindern false) true true false false .nein = .nein ∧ kontrolleZulaessig (.weitereVerhindern true) false true false false .nein = .nein ∧
    kontrolleZulaessig (.weitereVerhindern true) true true false true .ja = .nein ∧ kontrolleZulaessig .klarstellen true true false false .nein = .ja ∧
    kontrolleZulaessig .klarstellen false true false false .nein = .nein ∧ kontrolleZulaessig .klarstellen true true false true .ja = .nein := by decide

/-- § 79e Abs 2a: Besondere Kategorien personenbezogener Daten nur zu Kontrollzwecken, soweit unbedingt erforderlich; sonst Löschung.
    @key p79e/abs2a/satz1 @key p79e/abs2a/satz2 -/
def besondereDatenBehalten (kontrollzweck : Bool) (unbedingtErforderlich : Wertung) : Wertung := (Wertung.ofBool kontrollzweck).und unbedingtErforderlich

example : besondereDatenBehalten true .ja = .ja ∧ besondereDatenBehalten false .ja = .nein ∧ besondereDatenBehalten true .nein = .nein := by decide

/-- § 79e Abs 4: Kleinste Bezugsgröße. Mindestens fünf Bedienstete; bei weniger wird die übergeordnete Einheit einbezogen; Programme, die auch
    dann weniger als fünf haben, dürfen kleiner kontrolliert werden.
    @key p79e/abs4/satz1 @key p79e/abs4/satz2 @key p79e/abs4/satz3 -/
def kreisZulaessig (einheit mitUebergeordneter : Nat) (programmAuchDortUnterFuenf : Bool) : Bool :=
  decide (5 ≤ einheit) || decide (5 ≤ mitUebergeordneter) || programmAuchDortUnterFuenf

example : kreisZulaessig 5 5 false = true ∧ kreisZulaessig 4 4 false = false ∧ kreisZulaessig 4 5 false = true ∧ kreisZulaessig 4 4 true = true := by
  decide

/-- § 79f Abs 2 Z 2 und Abs 3, § 79g Abs 3 Z 2 und Abs 4: Beobachtungszeitraum höchstens vier Wochen (28 Tage), länger nur in begründeten,
    schriftlich dokumentierten Ausnahmefällen.
    @key p79f/abs2/z2 @key p79f/abs3 @key p79g/abs3/z2 @key p79g/abs4 -/
def beobachtungZulaessig (tage : Nat) (begruendetDokumentiert : Bool) : Bool := decide (tage ≤ 28) || begruendetDokumentiert

example : beobachtungZulaessig 28 false = true ∧ beobachtungZulaessig 29 false = false ∧ beobachtungZulaessig 29 true = true := by decide

/-- § 79f Abs 1 und 4 und Abs 5: Stufen bei Gefahr: anonymisiert informieren; namentlich erst, wenn die Gefahr nach der Information fortbesteht;
    bei konkreter unmittelbarer Gefährdung sofort, soweit unbedingt erforderlich.
    @key p79f/abs1/satz1 @key p79f/abs4/satz1 @key p79f/abs5/satz1 -/
def namentlichZulaessig (informiertUndGefahrBesteht unmittelbareGefaehrdung : Bool) (unbedingtErforderlich : Wertung) : Wertung :=
  if unmittelbareGefaehrdung then unbedingtErforderlich.oder (Wertung.ofBool informiertUndGefahrBesteht)
  else Wertung.ofBool informiertUndGefahrBesteht

example : namentlichZulaessig false false .ja = .nein ∧ namentlichZulaessig true false .nein = .ja ∧ namentlichZulaessig false true .ja = .ja ∧
    namentlichZulaessig false true .offen = .offen ∧ namentlichZulaessig false true .nein = .nein ∧ namentlichZulaessig true true .nein = .ja := by
  decide

/-- § 79g Abs 7: Bei begründetem Verdacht gegen eine bestimmte Person gezielte Verarbeitung im schriftlichen Auftrag der Dienststellenleitung,
    abweichend von den Stufen und § 79e Abs 4.
    @key p79g/abs7/satz1 @key p79g/abs7/satz3 -/
def gezielteKontrolle (verdachtGegenPerson schriftlicherAuftrag : Bool) : Bool := verdachtGegenPerson && schriftlicherAuftrag

/-- § 79i: Die §§ 79e Abs 2 bis 5, 79f und 79g gelten nicht für Beamte der Parlamentsdirektion und des Parlamentarischen Datenschutzkomitees.
    @key p79i/t1 -/
def kontrollregelnAnwendbar (parlament : Bool) : Bool := !parlament

example : gezielteKontrolle true true = true ∧ gezielteKontrolle true false = false ∧ gezielteKontrolle false true = false ∧
    kontrollregelnAnwendbar true = false ∧ kontrollregelnAnwendbar false = true := by decide

/-! ## Dienstkleidung und Dienstwohnung (§ 80) -/

/-- § 80 Abs 4a bis 6: Entzug der Dienst- oder Naturalwohnung. Zwingend, wenn das Dienstverhältnis aus einem anderen Grund als durch Tod endet;
    sonst möglich bei Versetzung oder Ausscheiden aus dem Dienststand, mietrechtlichem Kündigungsgrund, dienlicherer Verwendung, Überlassung an
    Dritte (auch bei der Dienstwohnung, wenn sie nicht mehr erforderlich ist).
    @key p80/abs4a @key p80/abs5/satz1 @key p80/abs5/z1 @key p80/abs5/z2 @key p80/abs5/z3 @key p80/abs5/z4 @key p80/abs6 -/
def entzug (dienstverhaeltnisEndetOhneTod versetzungOderAusscheiden kuendigungsgrund bessereVerwendung ueberlassung
    dienstwohnungNichtMehrErforderlich : Bool) : Gewaehrung :=
  if dienstverhaeltnisEndetOhneTod then .anspruch
  else if versetzungOderAusscheiden || kuendigungsgrund || bessereVerwendung || ueberlassung || dienstwohnungNichtMehrErforderlich then .moeglich
  else .ausgeschlossen

/-- Befund: Bei Ende des Dienstverhältnisses muss die Wohnung entzogen werden, beim Tod nicht zwingend. -/
theorem bdg_wohnung_zwingend_entzogen_ausser_bei_tod : entzug true false false false false false = .anspruch ∧
    entzug false false false false false false = .ausgeschlossen := by decide

example : entzug false true false false false false = .moeglich ∧ entzug false false true false false false = .moeglich ∧
    entzug false false false true false false = .moeglich ∧ entzug false false false false true false = .moeglich ∧
    entzug false false false false false true = .moeglich := by decide

/-- § 80 Abs 5 Schlussteil: Vom Entzug der Naturalwohnung wegen Versetzung an einen anderen Dienstort (Z 1) kann abgesehen werden, wenn der neue
    Dienstort höchstens 50 km entfernt ist.
    @key p80/abs5/s1 -/
def absehenVomEntzug (naturalwohnung wegenVersetzung : Bool) (entfernungKm : Nat) : Bool :=
  naturalwohnung && wegenVersetzung && decide (entfernungKm ≤ 50)

example : absehenVomEntzug true true 50 = true ∧ absehenVomEntzug true true 51 = false ∧ absehenVomEntzug false true 10 = false ∧
    absehenVomEntzug true false 10 = false := by decide

/-- § 80 Abs 7: Räumungsfrist in Monaten: ortsüblich, bei dienstlichem Erfordernis bis auf einen Monat herabgesetzt, bei glaubhaft gemachter
    fehlender Ersatzwohnung bis auf insgesamt ein Jahr verlängert (`nein`: nicht zulässig).
    @key p80/abs7/satz1 @key p80/abs7/satz2 @key p80/abs7/satz3 -/
def raeumungsfristZulaessig (ortsueblich gewaehlt : Nat) (dienstlicheInteressen ohneWohnung : Bool) : Bool :=
  decide (gewaehlt = ortsueblich) || (dienstlicheInteressen && decide (1 ≤ gewaehlt) && decide (gewaehlt ≤ ortsueblich))
    || (ohneWohnung && decide (ortsueblich ≤ gewaehlt) && decide (gewaehlt ≤ 12))

example : raeumungsfristZulaessig 3 3 false false = true ∧ raeumungsfristZulaessig 3 1 true false = true ∧
    raeumungsfristZulaessig 3 0 true false = false ∧ raeumungsfristZulaessig 3 1 false false = false ∧
    raeumungsfristZulaessig 3 4 true false = false ∧ raeumungsfristZulaessig 3 12 false true = true ∧
    raeumungsfristZulaessig 3 13 false true = false ∧ raeumungsfristZulaessig 3 2 false true = false := by decide

example : kreisZulaessig 5 4 false = true := by decide

-- Mutation (tools/mutiere.py): Gleichwertig sind das Vertauschen von Ersatz und Kürzung in `dienstfreistellungMandat` (Oder) und die strengen
-- Grenzen in `raeumungsfristZulaessig` (den Gleichstand mit der ortsüblichen Frist deckt das erste Glied ab).

/-! ## Nicht gerechnet

@nicht-modelliert p78b/s1/satz2: Anrechnung als ruhegenussfähige Bundesdienstzeit; Rechtsfolge nach PG 1965
@nicht-modelliert p78b/s1/satz3: Verweis auf § 75a Abs 1 (Zeit zählt nicht für dienstaltersabhängige Rechte)
@nicht-modelliert p78c/abs3/satz2: Verweis auf §§ 50c und 50d Abs 1 und 2 für die teilweise Freistellung
@nicht-modelliert p78c/abs4/satz1: Einleitung der Aufzählung des Ersatzes; Z 1 und 2 sind eigene Stellen
@nicht-modelliert p78c/abs4/z1: Laufender Aktivitätsaufwand samt Nebenkosten; Betrag im Einzelfall (Eingabe), keine Rechenregel
@nicht-modelliert p79c: Begriffsbestimmungen zur IKT
@nicht-modelliert p79d/t1/satz1: Grundsatz der dienstlichen Nutzung; Ausnahme in Satz 2
@nicht-modelliert p79d/t1/satz4: Pflicht zur Einhaltung der Nutzungsgrundsätze einer nicht gelesenen Verordnung
@nicht-modelliert p79d/t1/satz5: Inhalt der Verordnungsermächtigung
@nicht-modelliert p79e/abs1: Verbot von Kontrollmaßnahmen, die die Menschenwürde berühren: Wertung ohne weitere Voraussetzung
@nicht-modelliert p79e/abs2a/satz3: Informationspflicht der Dienststellenleitung ohne eigene Frist
@nicht-modelliert p79e/abs2a/satz4: Protokollpflicht der IT-Stelle
@nicht-modelliert p79e/abs2a/satz5: Auskunft und Stellungnahme der Betroffenen auf Verlangen
@nicht-modelliert p79e/abs5: Vorbehalt anderer Bundesgesetze
@nicht-modelliert p79f/abs1/satz2: Verbot der Bezugnahme auf Inhalte und besondere Datenkategorien bei der anonymisierten Information
@nicht-modelliert p79f/abs2/satz1: Informationspflicht der Dienststellenleitung
@nicht-modelliert p79f/abs2/z1: Hinwirken auf die Beseitigung der Gefahr
@nicht-modelliert p79f/abs2/z3: Unterrichtung der IT-Stelle
@nicht-modelliert p79f/abs4/satz2: Verbot der Bezugnahme auf Inhalte und besondere Datenkategorien im namentlichen Bericht
@nicht-modelliert p79f/abs5/satz2: Zweckbindung der Daten
@nicht-modelliert p79f/abs5/satz3: Informationspflicht ohne Frist
@nicht-modelliert p79f/abs5/satz4: Protokollpflicht
@nicht-modelliert p79f/abs5/satz5: Daten des Protokolls auf Verlangen
@nicht-modelliert p79f/abs5/satz6: Recht zur Stellungnahme
@nicht-modelliert p79g/abs1/satz1: Verarbeitung bei nicht personenbezogenem Verdacht im Auftrag, wenn zur Aufdeckung erforderlich; Zulässigkeit nach § 79e Abs 2 gerechnet
@nicht-modelliert p79g/abs1/satz2: Dokumentationspflicht
@nicht-modelliert p79g/abs1/satz3: Form des Ermittlungsauftrags
@nicht-modelliert p79g/abs2: Anonymisierter Bericht
@nicht-modelliert p79g/abs3/satz1: Informationspflicht der Dienststellenleitung
@nicht-modelliert p79g/abs3/z1: Hinwirken auf Einhaltung der Dienstpflichten
@nicht-modelliert p79g/abs3/z3: Unterrichtung der IT-Stelle
@nicht-modelliert p79g/abs5: Auskunftsverlangen innerhalb des Beobachtungszeitraums
@nicht-modelliert p79g/abs6/satz1: Namentlicher Bericht nach Verlangen
@nicht-modelliert p79g/abs6/satz2: Informationspflicht ohne Frist
@nicht-modelliert p79g/abs6/satz3: Recht zur Stellungnahme
@nicht-modelliert p79g/abs7/satz2: Dokumentationspflicht
@nicht-modelliert p79g/abs7/satz4: Bericht an die Dienststellenleitung
@nicht-modelliert p79g/abs7/satz5: Informationspflicht ohne Frist
@nicht-modelliert p79g/abs7/satz6: Recht zur Stellungnahme
@nicht-modelliert p79h/t1: Verarbeitung für Serviceleistungen mit Einwilligung nach DSGVO, ohne weitere Voraussetzung
@nicht-modelliert p80/abs1: Dienstkleidung und Sachbehelfe bei dienstlichem Bedarf
@nicht-modelliert p80/abs2/satz1: Zuweisung im Ermessen
@nicht-modelliert p80/abs2/satz2: Begriffe Dienst- und Naturalwohnung
@nicht-modelliert p80/abs2/satz3: Bescheidform
@nicht-modelliert p80/abs3: Kein Bestandverhältnis
@nicht-modelliert p80/abs4: Bauliche Veränderungen nur mit Zustimmung der Dienstbehörde
@nicht-modelliert p80/abs7a: Vollstreckung nach dem VVG
@nicht-modelliert p80/abs8: Sinngemäße Geltung für Grundstücke, Gärten und Garagen ohne privatrechtliche Vereinbarung
@nicht-modelliert p80/abs9/satz1: Weiterbenützung im Ermessen, solange nicht dringend benötigt
@nicht-modelliert p80/abs9/satz2: Sinngemäße Anwendung der Abs 3 bis 8
-/

end AustrianLawLean.BDG.Mandat
