import AustrianLawLean.SKAG.Gebuehren

/-!
# Tiroler Krankenanstaltengesetz: Sonderklasse, Begleitpersonen, Honorare, Einbringung (§§ 30, 40a, 41, 43, 44 Tir KAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 26. Dezember 2026 (Gesetzesnummer 20000190): § 30 (`LTI40043605`), § 40a (`LTI40043614`), § 41
(`LTI40051401`, seit 7. September 2024), § 43 (`LTI40043619`), § 44 (`LTI40043620`). Quelle: Rechtsinformationssystem des Bundes
(RIS), CC BY 4.0.

* **§ 30:** „In der Sonderklasse dürfen Patienten – unbeschadet der Bestimmung des § 33 Abs. 5 – nur auf ihr Verlangen aufgenommen
  werden. Der Patient hat sich bei der Aufnahme durch eine schriftliche Erklärung zu verpflichten, die LKF-Gebühren und die
  Sondergebühren zu tragen.“
* **§ 40a Abs 2:** „Von der Verpflichtung zur Entrichtung dieser Gebühren sind ausgenommen: a) Begleitpersonen, deren Aufnahme für die
  Behandlung des Patienten unerläßlich ist, und b) Begleitpersonen, die besonders sozial schutzbedürftig sind“
* **§ 41 Abs 2:** „Für den Aufnahme- und den Entlassungstag eines Patienten ist die Anstaltsgebühr in voller Höhe zu entrichten. Bei
  Überstellung eines Patienten in eine andere Krankenanstalt hat nur die aufnehmende Krankenanstalt Anspruch auf die Anstaltsgebühr
  für diesen Tag.“
* **§ 41 Abs 6:** „ein Anteil von mindestens 20 v. H. der vereinnahmten Honorare nach Abs. 5 (Hausanteil). Der Anstaltsträger hat vom
  Hausanteil einen Betrag von mindestens 3,33 v. H. der Honorare für Sozialleistungen für das Anstaltspersonal zu verwenden.“
* **§ 41 Abs 7 lit a:** „hat nach Abzug des Hausanteils nach Abs. 6 mindestens 45 v. H. der verbleibenden Honorare zu betragen“
* **§ 43 Abs 2:** „Die Gebühren sind mit dem Tag der Vorschreibung fällig. Nach dem Ablauf von sechs Wochen ab dem Fälligkeitstag
  können gesetzliche Verzugszinsen verrechnet werden.“
* **§ 43 Abs 3:** „Bleibt ein Patient mit der Bezahlung von Gebühren länger als vier Wochen im Rückstand, so kann der Träger der
  Krankenanstalt einen Rückstandsausweis ausfertigen“
* **§ 40a Abs 3:** „Für die Einbringung der Gebühren für Begleitpersonen nach Abs. 2 gilt § 43 sinngemäß.“
* **§ 43 Abs 4:** „Der Patient kann gegen den Rückstandsausweis binnen zwei Wochen nach Zustellung schriftlich oder mündlich bei der
  Stelle, die den Rückstandsausweis erlassen hat, Einspruch erheben.“
* **§ 44 Abs 1:** „ist auf die Fälle der Unabweisbarkeit (§ 33 Abs. 4) beschränkt.“

## Anwendungsbereich

Die §§ 30 bis 44 stehen im Hauptstück C (öffentliche Krankenanstalten). Für private Anstalten gilt nach § 59 das Hauptstück C nur,
soweit § 59 es nennt: Nach lit h Satz 3 sind auf gemeinnützige private Anstalten (unter anderem) die §§ 40a, 41 und 43 anzuwenden.
Die §§ 30 und 44 nennt § 59 nicht. Wo eine Bestimmung nach der Anstaltsart nicht gilt, geben die Funktionen `offen` bzw. `none`
(nicht geregelt), nicht „nein“.

## Geltungsbeginn

Alle Funktionen rechnen die gelesene Rechtslage ab dem 1. Jänner 2020 (die gelesenen Fassungen der §§ 30, 40a, 43 und 44 gelten
seit diesem Tag) und geben davor `offen`. § 41 hat bis 6. September 2024 die Fassung `LTI40043615` (in Kraft seit 1. Jänner 2020),
die sich von der geltenden nur in der Schreibung ‚selbständige‘ unterscheidet.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (Suche in den Entscheidungstexten): ‚Tiroler Krankenanstaltengesetz Sondergebühren Sonderklasse‘ (VwGH,
1 Treffer, gelesen), ‚Tiroler Krankenanstaltengesetz Rückstandsausweis Einspruch‘ (LVwG, 7 Treffer, die drei jüngsten zu § 43 gelesen).

* **VwGH Ra 2018/11/0021, 6. 5. 2020** (ECLI:AT:VWGH:2020:RA2018110021.L00): Die Verpflichtungserklärung nach § 30 gibt ein
  Angehöriger nur mit wirksamer Vertretungsmacht für den Patienten ab; das Tir KAG hat keine eigene Regel dazu, es gilt das ABGB.
  Das Modell führt darum getrennt `vertreterMitMacht` und `angehoerigerOhneMacht`.
* Das LVwG Tirol verneint für die Gebühren eine Verjährung mangels Anordnung: LVwG-2025/24/3036-5 (29. 1. 2026,
  ECLI:AT:LVWGTI:2026:LVwG.2025.24.3036.5) und LVwG-2025/11/3035-4 (24. 2. 2026, ECLI:AT:LVWGTI:2026:LVwG.2025.11.3035.4), beide zu
  § 43. Eine zweitinstanzliche Rechtsprechung, die hier nicht modelliert ist.

* VwGH 2011/08/0349 (12. 9. 2012, § 41 Abs 6, Schlichtungsstelle für eine Betriebsvereinbarung) und 2011/12/0131 (23. 4. 2012, § 41
  Abs 5 und 7, Poolgelder im Dienstrecht) betreffen Arbeits- und Dienstrecht; nicht modelliert.

## Befunde

* **Hausanteil und Pool:** Bei genau 20 vH Hausanteil bleiben 80 vH der Honorare, davon mindestens 45 vH für den Pool, also
  mindestens 36 vH der Honorare (`pool_bei_mindestanteil`).
* **Überstellungstag:** Die abgebende Anstalt zählt den Tag nicht (`anstaltsgebuehrTage_faelle`).

**Annahmen (Lesarten):** (1) ‚Nach dem Ablauf von sechs Wochen ab dem Fälligkeitstag‘: erst nach dem 42. Tag nach der Vorschreibung.
(2) ‚Länger als vier Wochen im Rückstand‘: erst nach dem 28. Tag nach der Vorschreibung. (3) Die Einspruchsfrist von zwei Wochen endet
am 14. Tag nach der Zustellung; ob ein Wochenende oder Feiertag das Ende verschiebt, lässt § 43 offen (die Stelle ist die Anstalt),
darum liegt der Zeitraum zwischen dem rechnerischen und dem verschobenen Tag `offen` (`SKAG.Gebuehren.handlungRechtzeitig` ohne
Rahmen). (4) Mindestanteile werden in ganzen Cent durch Multiplikation verglichen; § 41 ordnet keine Rundung an.

## Nicht modelliert

Die Führung einer Sonderklasse und ihre Anzeige (§ 29), die Höhe und Festsetzung aller Gebühren (§§ 40, 42), § 41 Abs 4, 7 lit b, 8
und 9, § 41a (siehe `TirKAG/Kostenbeitrag.lean`), § 41b, die Vorauszahlung und die Information nach § 30, § 43 Abs 2 erste beide
Sätze (Rechnungslegung), Abs 5, 6 und 8.

@nicht-modelliert 20000190/p30/t1/satz3: Information über die voraussichtliche Höhe, keine Rechenregel.
@nicht-modelliert 20000190/p30/t1/satz4: Vorauszahlung in angemessener Höhe, Wertung.
@nicht-modelliert 20000190/p41/abs1: Aufzählung der Sondergebühren, ohne Höhe.
@nicht-modelliert 20000190/p41/abs3: Zulässigkeit des Arzthonorars verweist auf die Abs 4 bis 9.
@nicht-modelliert 20000190/p41/abs4: Vereinbarung zwischen Ärzten und Träger, Organisationspflicht.
@nicht-modelliert 20000190/p41/abs5: welche Ärzte ein Honorar verlangen dürfen; Funktionsbezeichnungen ohne Rechenregel.
@nicht-modelliert 20000190/p41/abs8: Verrechnungsstelle.
@nicht-modelliert 20000190/p41/abs9: Honorare sind kein Entgelt; die §§ 42 und 43 gelten nicht.
@nicht-modelliert 20000190/p43/abs1: wer die Gebühren schuldet, wenn kein Dritter leistet; keine Rechenregel.
@nicht-modelliert 20000190/p43/abs5: Zuständigkeit der Bezirksverwaltungsbehörde für den Einspruch.
@nicht-modelliert 20000190/p43/abs6: Vollstreckbarkeit mit Bestätigung der Behörde.
@nicht-modelliert 20000190/p43/abs8: Auskunftspflicht der Versicherungsträger.
@nicht-modelliert 20000190/p44/abs2: Ablehnung bei Gefahr für den Versorgungsauftrag; Wertung und Organisationsentscheidung.
-/

-- Modultabelle: §§ 30, 40a, 41, 43 und 44 Tir KAG (Sonderklasse, Begleitgebühr, Honorare, Einbringung) | `pool_bei_mindestanteil`, `verzugszinsen_grenze_tir`

namespace AustrianLawLean.TirKAG.Gebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Krankenanstalten
open AustrianLawLean.SKAG.Gebuehren

/-- § 30 und § 44 stehen im Hauptstück C (öffentliche Anstalten); § 59 nennt sie für private nicht.
@key 20000190/p59/t1 -/
def nurOeffentlich (art : Anstaltsart) : Bool := art == .oeffentlich

/-- § 59 lit h Satz 3: Auf gemeinnützige private Anstalten sind überdies (unter anderem) die §§ 40a, 41 und 43 anzuwenden.
@key 20000190/p59/lith/satz3 -/
def auchGemeinnuetzig (art : Anstaltsart) : Bool := art != .privat

/-- Ab diesem Tag rechnen die Funktionen. -/
def stichtagAb : Datum := ⟨2020, 1, 1⟩

/-! ## Sonderklasse (§ 30) -/

/-- § 30 Satz 1: Aufnahme in die Sonderklasse. `verlangt`: auf Verlangen des Patienten; `platzmangelUnabweisbar`: unabweisbar und kein
Platz in der allgemeinen Klasse (§ 33 Abs 5). `ja`: nach diesem Satz besteht kein Hindernis; Platz in der Sonderklasse und die
Erklärung nach Satz 2 und 3 sind nicht geprüft. `nein`: nach Satz 1 nicht zulässig.
@key 20000190/p30/t1/satz1 -/
def sonderklasseAufnahme (stichtag : Datum) (art : Anstaltsart) (verlangt platzmangelUnabweisbar : Bool) : Wertung :=
  if Datum.lt stichtag stichtagAb || !nurOeffentlich art then .offen else .ofBool (verlangt || platzmangelUnabweisbar)

/-- Wer die schriftliche Erklärung abgegeben hat. -/
inductive Erklaerung where
  | patient
  | vertreterMitMacht
  | angehoerigerOhneMacht
  | keine
  deriving DecidableEq, Repr

/-- § 30 Satz 2 (mit VwGH Ra 2018/11/0021): Ob die schriftliche Erklärung den Patienten zu LKF-Gebühren und Sondergebühren
verpflichtet. **Annahme:** Die nach § 30 vorgeschriebene vorherige Information ist erfolgt, und wer unterschreibt, ist handlungsfähig.
Ohne Erklärung sagt § 30 nicht, was gilt: `offen`. `platzmangel`: die Person liegt nach § 33 Abs 5 ohne Mehrkosten in
der Sonderklasse; dann ist aus der Erklärung nichts zu beantworten (`offen`).
@key 20000190/p30/t1/satz2 -/
def verpflichtetAusErklaerung (stichtag : Datum) (art : Anstaltsart) (e : Erklaerung) (platzmangel : Bool) : Wertung :=
  if Datum.lt stichtag stichtagAb || !nurOeffentlich art || platzmangel then .offen
  else match e with
    | .patient | .vertreterMitMacht => .ja
    | .angehoerigerOhneMacht => .nein
    | .keine => .offen

theorem sonderklasse_faelle_tir :
    sonderklasseAufnahme ⟨2026, 1, 7⟩ .oeffentlich true false = .ja ∧ sonderklasseAufnahme ⟨2026, 1, 7⟩ .oeffentlich false true = .ja ∧
      sonderklasseAufnahme ⟨2026, 1, 7⟩ .oeffentlich false false = .nein ∧ sonderklasseAufnahme ⟨2019, 1, 7⟩ .oeffentlich true false = .offen ∧
      verpflichtetAusErklaerung ⟨2026, 1, 7⟩ .oeffentlich .patient false = .ja ∧ verpflichtetAusErklaerung ⟨2026, 1, 7⟩ .oeffentlich .vertreterMitMacht false = .ja ∧
      verpflichtetAusErklaerung ⟨2026, 1, 7⟩ .oeffentlich .angehoerigerOhneMacht false = .nein ∧ verpflichtetAusErklaerung ⟨2026, 1, 7⟩ .oeffentlich .keine false = .offen ∧
      verpflichtetAusErklaerung ⟨2019, 1, 7⟩ .oeffentlich .patient false = .offen := by
  decide +kernel

/-! ## Begleitperson (§ 40a) -/

/-- § 40a: Ob Gebühren für die Begleitperson zu entrichten sind. `saeuglingsfall`: ein Fall des § 34 Abs 2 (nur der anstaltsbedürftige
Patient wird verrechnet); sonst (§ 34 Abs 3) zahlt die Begleitperson, außer sie ist für die Behandlung unerläßlich oder besonders
sozial schutzbedürftig (etwa von der Rezeptgebühr befreit).
@key 20000190/p40a/abs1
@key 20000190/p40a/abs2 -/
def begleitgebuehr (stichtag : Datum) (art : Anstaltsart) (saeuglingsfall : Bool) (unerlaesslich sozialSchutzbeduerftig : Wertung) : Wertung :=
  if Datum.lt stichtag stichtagAb || !auchGemeinnuetzig art then .offen
  else if saeuglingsfall then .nein else (Wertung.oder unerlaesslich sozialSchutzbeduerftig).nicht

theorem begleitgebuehr_faelle :
    begleitgebuehr ⟨2026, 1, 7⟩ .oeffentlich true .nein .nein = .nein ∧ begleitgebuehr ⟨2026, 1, 7⟩ .oeffentlich false .nein .nein = .ja ∧
      begleitgebuehr ⟨2026, 1, 7⟩ .oeffentlich false .ja .nein = .nein ∧ begleitgebuehr ⟨2026, 1, 7⟩ .oeffentlich false .nein .ja = .nein ∧
      begleitgebuehr ⟨2026, 1, 7⟩ .oeffentlich false .offen .nein = .offen ∧ begleitgebuehr ⟨2019, 1, 7⟩ .oeffentlich false .ja .ja = .offen := by
  decide +kernel

/-! ## Anstaltsgebühr und Honorare (§ 41) -/

/-- § 41 Abs 2: Anzahl der Tage, für die die Anstalt die Anstaltsgebühr verrechnet, vom Aufnahme- bis zum Entlassungstag
einschließlich; bei Überstellung am Entlassungstag zählt dieser nur bei der aufnehmenden Anstalt. Die Anstaltsgebühr ist nach Abs 1
lit a nur für in der Sonderklasse Aufgenommene (`sonderklasse`) zu entrichten. `none`: nicht in der Sonderklasse, Entlassung vor
Aufnahme, Aufnahme vor dem 1. Jänner 2020, eine nicht erfasste Anstaltsart oder Aufnahme in die Sonderklasse wegen Platzmangels (`platzmangel`, § 33 Abs 5: ohne Mehrkosten; diese Tage
rechnet das Modell nicht).
@key 20000190/p41/abs1/lita
@key 20000190/p41/abs2 -/
def anstaltsgebuehrTage (art : Anstaltsart) (aufnahme entlassung : Datum) (sonderklasse ueberstellt platzmangel : Bool) : Option Nat :=
  if !sonderklasse || platzmangel || Datum.lt aufnahme stichtagAb || !auchGemeinnuetzig art || Datum.lt entlassung aufnahme then none
  else some (entlassung.toTag + 1 - aufnahme.toTag - (if ueberstellt then 1 else 0))

theorem anstaltsgebuehrTage_faelle :
    anstaltsgebuehrTage .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true false false = some 1 ∧ anstaltsgebuehrTage .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 3, 5⟩ true false false = some 4 ∧
      anstaltsgebuehrTage .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 3, 5⟩ true true false = some 3 ∧ anstaltsgebuehrTage .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ true false false = none ∧
      anstaltsgebuehrTage .oeffentlich ⟨2019, 12, 31⟩ ⟨2020, 1, 3⟩ true false false = none ∧
      anstaltsgebuehrTage .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 3, 5⟩ false false false = none := by
  decide +kernel

/-- § 41 Abs 6: Hausanteil mindestens 20 vH der Honorare und davon für Sozialleistungen mindestens 3,33 vH der Honorare. Beträge in
Cent. `none`: vor dem 1. Jänner 2020 oder unmögliche Beträge (Sozialanteil über dem Hausanteil, Hausanteil über den Honoraren).
@key 20000190/p41/abs6 -/
def hausanteilGenuegt (stichtag : Datum) (art : Anstaltsart) (honorarCent hausanteilCent sozialCent : Nat) : Option Bool :=
  if Datum.lt stichtag stichtagAb || !auchGemeinnuetzig art then none
  else if honorarCent < hausanteilCent || hausanteilCent < sozialCent then none
  else some (decide (20 * honorarCent ≤ 100 * hausanteilCent) && decide (333 * honorarCent ≤ 10000 * sozialCent))

/-- § 41 Abs 7 lit a: der Pool beträgt nach Abzug des Hausanteils mindestens 45 vH der verbleibenden Honorare, mit mindestens einem
Facharzt. `none`: vor dem 1. Jänner 2020 oder unmögliche Beträge (Hausanteil über den Honoraren, Pool über dem Rest nach Hausanteil).
@key 20000190/p41/abs7 -/
def poolGenuegt (stichtag : Datum) (art : Anstaltsart) (honorarCent hausanteilCent poolCent : Nat) (facharztImPool : Bool) : Option Bool :=
  if Datum.lt stichtag stichtagAb || !auchGemeinnuetzig art || honorarCent < hausanteilCent || honorarCent - hausanteilCent < poolCent then none
  else some (decide (45 * (honorarCent - hausanteilCent) ≤ 100 * poolCent) && facharztImPool)

/-- Bei genau 20 vH Hausanteil ist der Mindestpool 36 vH der Honorare: ab 36 vH genügt er, darunter nicht. -/
theorem pool_bei_mindestanteil (s : Datum) (h : Datum.lt s stichtagAb = false) (k pool : Nat) (hp : pool ≤ 80 * k) :
    poolGenuegt s .oeffentlich (100 * k) (20 * k) pool true = some (decide (36 * k ≤ pool)) := by
  have h1 : ¬ 100 * k < 20 * k := by omega
  have h2 : 100 * k - 20 * k = 80 * k := by omega
  have h3 : ¬ 80 * k < pool := by omega
  simp [poolGenuegt, auchGemeinnuetzig, h, h1, h2, h3]
  omega

theorem honorar_faelle :
    hausanteilGenuegt ⟨2026, 1, 7⟩ .oeffentlich 100000 20000 3330 = some true ∧ hausanteilGenuegt ⟨2026, 1, 7⟩ .oeffentlich 100000 19999 3330 = some false ∧
      hausanteilGenuegt ⟨2026, 1, 7⟩ .oeffentlich 100000 20000 3329 = some false ∧ hausanteilGenuegt ⟨2019, 1, 7⟩ .oeffentlich 100000 20000 3330 = none ∧
      poolGenuegt ⟨2026, 1, 7⟩ .oeffentlich 100000 20000 36000 true = some true ∧ poolGenuegt ⟨2026, 1, 7⟩ .oeffentlich 100000 20000 35999 true = some false ∧
      poolGenuegt ⟨2026, 1, 7⟩ .oeffentlich 100000 20000 36000 false = some false ∧ poolGenuegt ⟨2026, 1, 7⟩ .oeffentlich 100 101 0 true = none := by
  decide +kernel

example : poolGenuegt ⟨2026, 1, 7⟩ .oeffentlich 100000 20000 36000 true = some true := by
  have := pool_bei_mindestanteil ⟨2026, 1, 7⟩ (by decide +kernel) 1000 36000
  simpa using this

/-- § 41 Abs 10: Andere als die gesetzlich vorgesehenen Entgelte dürfen von Patienten oder Angehörigen nicht verlangt werden. Bei
einem gesetzlich vorgesehenen Entgelt verbietet Abs 10 nichts; ob es verlangt werden darf, sagt der Satz nicht: `offen`.
@key 20000190/p41/abs10 -/
def anderesEntgeltVerlangbar (stichtag : Datum) (art : Anstaltsart) (gesetzlichVorgesehen : Bool) : Wertung :=
  if Datum.lt stichtag stichtagAb || !auchGemeinnuetzig art || gesetzlichVorgesehen then .offen else .nein

theorem entgelt_faelle :
    anderesEntgeltVerlangbar ⟨2026, 1, 7⟩ .oeffentlich false = .nein ∧ anderesEntgeltVerlangbar ⟨2026, 1, 7⟩ .oeffentlich true = .offen ∧
      anderesEntgeltVerlangbar ⟨2019, 1, 7⟩ .oeffentlich false = .offen := by
  decide +kernel

/-! ## Einbringung (§ 43) -/

/-- § 43 Abs 2 letzter Satz: Ob am Tag `tag` gesetzliche Verzugszinsen verrechnet werden dürfen (Vorschreibung am `faellig`), für eine noch offene Gebühr; ob bezahlt ist, prüft die Funktion nicht.
@key 20000190/p43/abs2 -/
def verzugszinsenZulaessig (art : Anstaltsart) (faellig tag : Datum) : Wertung :=
  if Datum.lt faellig stichtagAb || !auchGemeinnuetzig art then .offen else .ofBool (decide (faellig.toTag + 42 < tag.toTag))

theorem verzugszinsen_grenze_tir :
    verzugszinsenZulaessig .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = .nein ∧ verzugszinsenZulaessig .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = .ja ∧
      verzugszinsenZulaessig .oeffentlich ⟨2019, 3, 2⟩ ⟨2026, 4, 14⟩ = .offen := by
  decide +kernel

/-- Wer die Gebühr schuldet. `begleitperson`: eine Begleitperson für die Gebühren nach § 40a Abs 2; für deren Einbringung gilt § 43
nach § 40a Abs 3 sinngemäß. `andere`: eine andere physische oder juristische Person (§ 43 Abs 7). -/
inductive Schuldner where
  | patient
  | begleitperson
  | andere
  deriving DecidableEq, Repr

/-- § 43 Abs 3 (für die Begleitperson sinngemäß, § 40a Abs 3): Ob am Tag `tag` ein Rückstandsausweis ausgefertigt werden kann: die
Gebühren sind fällig seit `faellig`, unbezahlt. Gegen andere ist nach Abs 7 der ordentliche Rechtsweg zu beschreiten: `nein`.
@key 20000190/p43/abs3
@key 20000190/p40a/abs3 -/
def rueckstandsausweisZulaessig (art : Anstaltsart) (faellig tag : Datum) (schuldner : Schuldner) (bezahlt : Bool) : Wertung :=
  if Datum.lt faellig stichtagAb || !auchGemeinnuetzig art then .offen
  else .ofBool (decide (schuldner ≠ .andere) && !bezahlt && decide (faellig.toTag + 28 < tag.toTag))

theorem rueckstandsausweis_grenze :
    rueckstandsausweisZulaessig .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ .patient false = .nein ∧
      rueckstandsausweisZulaessig .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ .patient false = .ja ∧
      rueckstandsausweisZulaessig .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ .patient true = .nein ∧
      rueckstandsausweisZulaessig .oeffentlich ⟨2019, 3, 2⟩ ⟨2026, 3, 31⟩ .patient false = .offen := by
  decide +kernel

/-- Gegen die Begleitperson geht es wie gegen den Patienten, gegen andere nur vor Gericht. -/
theorem begleitperson_rueckstandsausweis :
    rueckstandsausweisZulaessig .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ .begleitperson false = .ja ∧
      rueckstandsausweisZulaessig .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ .andere false = .nein := by
  decide +kernel

/-- § 43 Abs 4: Ob der Einspruch am Tag `tag` rechtzeitig ist (Zustellung des Rückstandsausweises am `zustellung`). Berührt die Frist die Zeit vom 22. März bis 30. April 2020, ist das Ergebnis
`offen`: Ob die COVID-19-Unterbrechung verwaltungsrechtlicher Fristen für den Einspruch an die Anstalt galt, ist nicht geprüft.
`offen` auch bei einem Tag vor der Zustellung.
@key 20000190/p43/abs4 -/
def einspruchRechtzeitig (art : Anstaltsart) (zustellung tag : Datum) (k : Fristkalender) : Wertung :=
  if Datum.lt zustellung stichtagAb || Datum.lt tag zustellung || !auchGemeinnuetzig art then .offen else if Datum.le ⟨2020, 3, 22⟩ (Datum.plusTage zustellung 14) && Datum.le zustellung ⟨2020, 4, 30⟩ then .offen
  else handlungRechtzeitig (Datum.plusTage zustellung 14) tag none k

theorem einspruch_grenze_tir :
    einspruchRechtzeitig .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ kalender2026 = .ja ∧
      einspruchRechtzeitig .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ kalender2026 = .nein ∧
      einspruchRechtzeitig .oeffentlich ⟨2026, 3, 7⟩ ⟨2026, 3, 23⟩ kalender2026 = .offen ∧
      einspruchRechtzeitig .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ kalender2026 = .offen ∧
      einspruchRechtzeitig .oeffentlich ⟨2019, 3, 2⟩ ⟨2019, 3, 5⟩ kalender2026 = .offen ∧
      einspruchRechtzeitig .oeffentlich ⟨2020, 3, 16⟩ ⟨2020, 3, 20⟩ kalender2026 = .offen := by
  decide +kernel

/-- § 43 Abs 1 und 7: Ob Rückstände mit Rückstandsausweis (Verwaltungsweg) oder ordentlich einzuklagen sind. -/
inductive Weg where
  | rueckstandsausweis
  /-- ordentlicher Rechtsweg (Gericht), soweit gesetzlich nichts anderes bestimmt ist. -/
  | gericht
  | offen
  deriving DecidableEq, Repr

/-- § 43 Abs 7, für die Begleitperson § 43 sinngemäß (§ 40a Abs 3).
@key 20000190/p43/abs7
@key 20000190/p40a/abs3 -/
def einbringungsweg (stichtag : Datum) (art : Anstaltsart) (schuldner : Schuldner) : Weg :=
  if Datum.lt stichtag stichtagAb || !auchGemeinnuetzig art then .offen
  else if schuldner = .andere then .gericht else .rueckstandsausweis

theorem einbringung_faelle :
    einbringungsweg ⟨2026, 1, 7⟩ .oeffentlich .patient = .rueckstandsausweis ∧
      einbringungsweg ⟨2026, 1, 7⟩ .oeffentlich .begleitperson = .rueckstandsausweis ∧
      einbringungsweg ⟨2026, 1, 7⟩ .oeffentlich .andere = .gericht ∧ einbringungsweg ⟨2019, 1, 7⟩ .oeffentlich .patient = .offen := by
  decide +kernel

/-! ## Personen ohne Wohnsitz in Österreich (§ 44) -/

/-- § 44 Abs 1: Die Aufnahme einer Person ohne Wohnsitz in Österreich, die die voraussichtlichen Gebühren nicht erlegt oder
sicherstellt, ist auf die Unabweisbarkeit (§ 33 Abs 4) beschränkt. `ja`: die Beschränkung greift, die Person ist nicht aufzunehmen
(**Lesart** wie bei ‚beschränkt‘ in § 33 Abs 2, `TirKAG.Patient.aufnahme`); `nein`: die Beschränkung greift nicht zu
Lasten dieser Person. `nein` heißt nur: nicht nach Abs 1; die Ablehnung nach Abs 2 (Gefahr für den Versorgungsauftrag) bleibt möglich.
@key 20000190/p44/abs1 -/
def aufnahmeBeschraenkt (stichtag : Datum) (art : Anstaltsart) (wohnsitzInOesterreich sichergestellt unabweisbar : Bool) : Wertung :=
  if Datum.lt stichtag stichtagAb || !nurOeffentlich art then .offen else .ofBool (!wohnsitzInOesterreich && !sichergestellt && !unabweisbar)

theorem aufnahme_auslaender_faelle :
    aufnahmeBeschraenkt ⟨2026, 1, 7⟩ .oeffentlich false false false = .ja ∧ aufnahmeBeschraenkt ⟨2026, 1, 7⟩ .oeffentlich false true false = .nein ∧
      aufnahmeBeschraenkt ⟨2026, 1, 7⟩ .oeffentlich false false true = .nein ∧ aufnahmeBeschraenkt ⟨2026, 1, 7⟩ .oeffentlich true false false = .nein ∧
      aufnahmeBeschraenkt ⟨2019, 1, 7⟩ .oeffentlich false false false = .offen := by
  decide +kernel

/-- Ausnahmen des § 44 Abs 3 lit a bis e. -/
structure Fremde where
  /-- lit a: unabweisbar, im Inland eingetreten. -/
  unabweisbarImInland : Bool
  /-- lit b: Asyl gewährt oder Asylwerber mit vorläufiger Aufenthaltsberechtigung. -/
  asyl : Bool
  /-- lit c: in Österreich krankenversichert oder als Angehöriger. -/
  versichert : Bool
  /-- lit d: zwischenstaatlich oder überstaatlich einem Träger zugeordnet. -/
  zugeordnet : Bool
  /-- lit e: Staatsangehörige eines EWR-Vertragsstaats. -/
  ewr : Bool

/-- § 44 Abs 3: Ob statt der LKF-Gebühren, Sondergebühren und Kostenbeiträge die tatsächlichen Behandlungskosten zu bezahlen sind.
`verordnung`: die Landesregierung hat eine Verordnung erlassen (im Modell Eingabe; nicht geprüft).
@key 20000190/p44/abs3 -/
def tatsaechlicheKosten (stichtag : Datum) (art : Anstaltsart) (fremd verordnung : Bool) (f : Fremde) : Wertung :=
  if Datum.lt stichtag stichtagAb || !nurOeffentlich art then .offen
  else .ofBool (fremd && verordnung && !(f.unabweisbarImInland || f.asyl || f.versichert || f.zugeordnet || f.ewr))

theorem tatsaechlicheKosten_faelle :
    tatsaechlicheKosten ⟨2026, 1, 7⟩ .oeffentlich true true ⟨false, false, false, false, false⟩ = .ja ∧
      tatsaechlicheKosten ⟨2026, 1, 7⟩ .oeffentlich true false ⟨false, false, false, false, false⟩ = .nein ∧
      tatsaechlicheKosten ⟨2026, 1, 7⟩ .oeffentlich true true ⟨true, false, false, false, false⟩ = .nein ∧
      tatsaechlicheKosten ⟨2026, 1, 7⟩ .oeffentlich true true ⟨false, true, false, false, false⟩ = .nein ∧
      tatsaechlicheKosten ⟨2026, 1, 7⟩ .oeffentlich true true ⟨false, false, true, false, false⟩ = .nein ∧
      tatsaechlicheKosten ⟨2026, 1, 7⟩ .oeffentlich true true ⟨false, false, false, true, false⟩ = .nein ∧
      tatsaechlicheKosten ⟨2026, 1, 7⟩ .oeffentlich true true ⟨false, false, false, false, true⟩ = .nein ∧
      tatsaechlicheKosten ⟨2026, 1, 7⟩ .oeffentlich false true ⟨false, false, false, false, false⟩ = .nein ∧
      tatsaechlicheKosten ⟨2019, 1, 7⟩ .oeffentlich true true ⟨false, false, false, false, false⟩ = .offen := by
  decide +kernel

/-! ## Anstaltsarten (§ 59) -/

theorem anstaltsart_faelle :
    sonderklasseAufnahme ⟨2026, 1, 7⟩ .privatGemeinnuetzig true false = .offen ∧
      aufnahmeBeschraenkt ⟨2026, 1, 7⟩ .privatGemeinnuetzig false false false = .offen ∧
      verzugszinsenZulaessig .privatGemeinnuetzig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = .ja ∧
      verzugszinsenZulaessig .privat ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = .offen ∧
      begleitgebuehr ⟨2026, 1, 7⟩ .privat false .nein .nein = .offen ∧
      hausanteilGenuegt ⟨2026, 1, 7⟩ .privat 100000 20000 3330 = none := by
  decide +kernel

/-- Gemeinnützige private Anstalten, der erste Geltungstag und der Einspruch am Tag der Zustellung. -/
example : rueckstandsausweisZulaessig .privatGemeinnuetzig ⟨2020, 1, 1⟩ ⟨2020, 2, 1⟩ .patient false = .ja ∧
    einbringungsweg ⟨2020, 1, 1⟩ .privatGemeinnuetzig .patient = .rueckstandsausweis ∧
    anderesEntgeltVerlangbar ⟨2020, 1, 1⟩ .privatGemeinnuetzig false = .nein ∧
    einspruchRechtzeitig .privatGemeinnuetzig ⟨2020, 1, 1⟩ ⟨2020, 1, 1⟩ kalender2026 = .ja := by decide +kernel

/-- Die Ränder der ausgenommenen Zeit im Frühjahr 2020. -/
example : einspruchRechtzeitig .oeffentlich ⟨2020, 3, 7⟩ ⟨2020, 3, 9⟩ kalender2026 = .ja ∧
    einspruchRechtzeitig .oeffentlich ⟨2020, 3, 8⟩ ⟨2020, 3, 9⟩ kalender2026 = .offen ∧
    einspruchRechtzeitig .oeffentlich ⟨2020, 4, 30⟩ ⟨2020, 5, 4⟩ kalender2026 = .offen ∧
    einspruchRechtzeitig .oeffentlich ⟨2020, 5, 1⟩ ⟨2020, 5, 4⟩ kalender2026 = .ja := by decide +kernel

end AustrianLawLean.TirKAG.Gebuehren
