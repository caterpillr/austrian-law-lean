import AustrianLawLean.FSG.Stichtag
import AustrianLawLean.FSGGV.Eignung

/-!
# Sachverständige Ärzte, Gebühren und Übergang (FSG-GV §§ 22 bis 25 und Anlage 1)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Führerscheingesetz-Gesundheitsverordnung, Gesetzesnummer `10012726`: § 22 (`NOR40216796`), § 23 (`NOR40264477`), § 24 (`NOR40264478`), § 25 (`NOR40264479`), Anl. 1 (`NOR40131386`).

§ 22 Abs 3 Satz 2 FSG-GV: „Ein sachverständiger Arzt darf keine Person untersuchen, die er, ausgenommen im Vertretungsfall, in den letzten fünf Jahren vor der Untersuchung regelmäßig betreut hat.“

§ 22 Abs 4 Satz 1 FSG-GV: „Ergibt die ärztliche Untersuchung, daß fachärztliche Stellungnahmen, eine Beobachtungsfahrt oder eine verkehrspsychologische Stellungnahme notwendig sind, so ist die zu untersuchende Person dem zuständigen Amtsarzt zuzuweisen und das Gutachten von diesem zu erstellen.“

§ 23 Abs 1 FSG-GV: „Für ein ärztliches Gutachten gemäß § 8 Abs. 1 FSG sind vom zu Untersuchenden dem sachverständigen Arzt zu zahlen: 1. von einem Bewerber um eine Lenkberechtigung der Gruppe 1 35 Euro, 2. von einem Bewerber um eine Lenkberechtigung der Gruppe 2 50 Euro, wobei in diesem Betrag die Untersuchung für die Gruppe 1 enthalten ist 3. für Wiederholungsuntersuchungen 30 Euro, wobei dieses Gutachten auch für die Erteilung einer Lenkberechtigung für die Gruppe 1 verwendet werden kann.“

§ 23 Abs 3 FSG-GV: „Für eine verkehrspsychologische Untersuchung sind vom zu Untersuchenden zu zahlen: 1. Screening gemäß § 18 Abs. 4 130 Euro 2. kraftfahrspezifische Leistungsfähigkeit 181 Euro 2a. Bereitschaft zur Verkehrsanpassung 300 Euro 3. volle verkehrspsychologische Untersuchung 480 Euro (Anm.: Z 4 aufgehoben durch BGBl. II Nr. 209/2024) Diese Beträge verstehen sich exklusive Umsatzsteuer.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 22 bis 25 nicht abgefragt.

## Befunde

* **Befund:** Für die Gruppe 2 sind 50 Euro zu zahlen, die Untersuchung für die Gruppe 1 ist darin enthalten (`aerztlich_gruppen`).
* **Befund:** Die volle verkehrspsychologische Untersuchung (480 Euro) kostet um einen Euro weniger als Leistungsfähigkeit (181) und Verkehrsanpassung (300) zusammen (`psychologie_betraege`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 25 Abs 5 Satz 2 nennt § 12 Abs 3, der aufgehoben ist.
* Ob die 75/25-Aufteilung des § 23 Abs 2 bei Zuweisung nach § 22 Abs 4 vom um 17 Euro verminderten Betrag zu rechnen ist, sagt der Text nicht ausdrücklich; hier wird vom verminderten Betrag gerechnet.
* § 22 Abs 2 nennt nur die Physikatsprüfung als verzichtbare Voraussetzung. Ob Z 1 und Z 3 auch dort verlangt sind, folgt aus dem Zusammenhang, steht aber nicht ausdrücklich da; hier werden sie verlangt.

## Annahmen

* Die gelesene Fassung des § 22 (`NOR40216796`) gilt ab 1. September 2019 (§ 25 Abs 8, BGBl. II Nr. 228/2019). `zuweisungAmtsarzt` antwortet davor `offen`; `zuBestellen`, `darfUntersuchen` und `fortbildungGenuegt` haben kein Datum und antworten mit dem heutigen Text. § 24 Abs 3 gilt ab 1. Oktober 2011 (§ 25 Abs 5), `darfAlteCVerlaengern` hat ebenfalls kein Datum.
* Beträge in Cent. Die Gebühren nach § 23 Abs 1 und 2 sind ab 1. Oktober 2011 erfasst (§ 25 Abs 5), die nach Abs 3 ab 1. August 2024 (§ 25 Abs 10); davor `none`. § 24 Abs 7 verweist für Anmeldungen vor dem 1. August 2024 auf die früheren Beträge: Erfasst sind die der Fassung vom 31. Juli 2024 (Stand 31. Juli 2024, ab 1. Juli 2021, § 25 Abs 9): 130, 181, 363 und, für die Untersuchung nach dem damaligen § 18 Abs 4a, 181 Euro. Für Anmeldungen vor dem 1. Juli 2021 `none`.

## Nicht modelliert

* Das Verwaltungsverfahren der Bestellung und die Fortbildungspflicht außerhalb der Zahlen.
* @nicht-modelliert p22/abs3/satz1: Identitätsprüfung vor der Untersuchung, ohne Rechtsfolge in der Verordnung.
* @nicht-modelliert p22/abs5: Widerruf bei Missständen, Verwaltungsverfahren.
* @nicht-modelliert p22/abs6: Benennung der Berufssitze im Antrag.
* @nicht-modelliert p22/abs7/satz1: Auflage einer Liste.
* @nicht-modelliert p23/abs4: Bundesverwaltungsabgaben (145 und 363 Euro) für Ärzte und Untersuchungsstellen, betrifft keine Untersuchten.
* @nicht-modelliert p24/t1: Anmerkung zur Aufhebung des Abs 2.
* @nicht-modelliert p24/abs5-6: Übergang für Verfahren 2016 und für Ärzte mit bloß benanntem Wohnsitz.
* @nicht-modelliert p25/abs1-6: Inkrafttreten; die für die erfassten Regeln maßgeblichen Daten sind in den Modulen genannt.
* @nicht-modelliert p25/abs8-10: Inkrafttreten einzelner Änderungen.
* @nicht-modelliert anl1/t1: Die Anlage ist im RIS als PDF dokumentiert; unter der Dokumentnummer war nur ein Datenblatt abrufbar, der Inhalt wurde nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22 bis 24 FSG-GV (sachverständige Ärzte, Befangenheit, Zuweisung zum Amtsarzt, Gebühren und Kosten) | `aerztlich_gruppen`, `amtsarzt_zuweisung_faelle`, `psychologie_betraege`, `befangen_fuenf_jahre`

set_option autoImplicit false

namespace AustrianLawLean.FSGGV.AerzteKosten22

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSGGV.Eignung (Gruppe)

/-! ## § 22 Sachverständige Ärzte -/

/-- § 22 Abs 1 und 2: Bestellung auf Antrag für Ärzte für Allgemeinmedizin mit Lenkberechtigung B und Eintrag in die Ärzteliste, die die Physikatsprüfung abgelegt oder eine genehmigte verkehrsmedizinische Schulung von mindestens zwölf Stunden besucht haben.
    * @key p22/abs1/satz1, p22/abs1/z1, p22/abs1/z2, p22/abs1/z3, p22/abs1/s1, p22/abs2 -/
def zuBestellen (allgemeinmedizin lenkberechtigungB aerzteliste physikatsPruefung : Bool) (schulungsStunden : Nat) (schulungGenehmigt : Bool) : Bool :=
  allgemeinmedizin && lenkberechtigungB && aerzteliste && (physikatsPruefung || (schulungGenehmigt && 12 ≤ schulungsStunden))

/-- § 22 Abs 3 Satz 2: Wer die Person in den letzten fünf Jahren regelmäßig betreut hat, darf sie nicht untersuchen, ausgenommen im Vertretungsfall.
    * @key p22/abs3/satz2 -/
def darfUntersuchen (regelmaessigBetreutInFuenfJahren nurVertretung : Bool) : Bool :=
  !regelmaessigBetreutInFuenfJahren || nurVertretung

/-- § 22 Abs 3 Satz 3: Fortbildung von mindestens vier Stunden im Zeitraum des dritten bis fünften Jahres nach der (Wieder-)Bestellung.
    * @key p22/abs3/satz3 -/
def fortbildungGenuegt (stunden jahrNachBestellung : Nat) : Bool := 4 ≤ stunden && 3 ≤ jahrNachBestellung && jahrNachBestellung ≤ 5

/-- § 25 Abs 8: § 22 Abs 4 in der gelesenen Fassung gilt ab 1. September 2019. -/
def stand2019 : Datum := ⟨2019, 9, 1⟩

/-- Ob § 22 Abs 4 die Zuweisung zum Amtsarzt verlangt. `absVierVerlangtSieNicht` heißt nicht ‚nicht nötig‘: andere Gründe einer Zuweisung sind damit nicht verneint. -/
inductive Zuweisung where
  | zuweisen
  | absVierVerlangtSieNicht
  | offen
  deriving DecidableEq, Repr

/-- § 22 Abs 4 Satz 1 und 2: Braucht es Facharztstellungnahmen, Beobachtungsfahrt oder verkehrspsychologische Stellungnahme, ist dem Amtsarzt zuzuweisen. Ausgenommen sind Augenärzte, wenn das Augenleiden nicht fortschreitet, und positive Screenings (§ 18 Abs 4).
    Vor dem 1. September 2019 `offen`.
    * @key p22/abs4/satz1, p22/abs4/satz2 -/
def zuweisungAmtsarzt (tag : Datum) (andereFacharztStellungnahme augenarztStellungnahme augenleidenFortschreitend beobachtungsfahrt
    verkehrspsychologisch screeningPositiv : Bool) : Zuweisung :=
  if tag.lt stand2019 then .offen
  else if andereFacharztStellungnahme || (augenarztStellungnahme && augenleidenFortschreitend) || beobachtungsfahrt
      || (verkehrspsychologisch && !screeningPositiv) then .zuweisen
  else .absVierVerlangtSieNicht

/-- § 22 Abs 4 Satz 3: Die Zuweisung ist der Behörde zu melden und die Ergebnisse dem Amtsarzt zu übermitteln.
    * @key p22/abs4/satz3 -/
def zuweisungsPflichten : List String := ["Meldung an die Behörde", "Übermittlung der Ergebnisse an den Amtsarzt"]

/-- § 22 Abs 7 Satz 2: Wer jedenfalls eine fachärztliche oder verkehrspsychologische Stellungnahme beizubringen hat, kann unmittelbar die Zuweisung zum Amtsarzt verlangen.
    * @key p22/abs7/satz2 -/
def darfAmtsarztVerlangen (jedenfallsStellungnahme : Wertung) : Wertung :=
  match jedenfallsStellungnahme with | .ja => .ja | _ => .offen

theorem befangen_fuenf_jahre :
    darfUntersuchen true false = false ∧ darfUntersuchen true true = true ∧ darfUntersuchen false false = true ∧
    fortbildungGenuegt 4 3 = true ∧ fortbildungGenuegt 4 5 = true ∧ fortbildungGenuegt 4 2 = false ∧
    fortbildungGenuegt 4 6 = false ∧ fortbildungGenuegt 3 4 = false := by decide

theorem amtsarzt_zuweisung_faelle :
    let t : Datum := ⟨2026, 12, 27⟩
    zuweisungAmtsarzt t true false false false false false = .zuweisen ∧ zuweisungAmtsarzt t false true false false false false = .absVierVerlangtSieNicht ∧
    zuweisungAmtsarzt t false true true false false false = .zuweisen ∧ zuweisungAmtsarzt t false false false true false false = .zuweisen ∧
    zuweisungAmtsarzt t false false false false true false = .zuweisen ∧ zuweisungAmtsarzt t false false false false true true = .absVierVerlangtSieNicht ∧
    zuweisungAmtsarzt t false false true false false false = .absVierVerlangtSieNicht ∧ zuweisungAmtsarzt ⟨2019, 8, 31⟩ true false false false false false = .offen ∧
    zuweisungAmtsarzt ⟨2019, 9, 1⟩ true false false false false false = .zuweisen ∧
    zuBestellen true true true true 0 false = true ∧ zuBestellen true true true false 12 true = true ∧
    zuBestellen true true true false 11 true = false ∧ zuBestellen true true true false 12 false = false ∧
    zuBestellen true false true true 0 false = false := by decide

/-! ## § 23 Gebühren und Kosten -/

/-- § 25 Abs 5 Satz 2: § 23 Abs 1 und 2 in der geltenden Fassung gelten ab 1. Oktober 2011. -/
def stand2011 : Datum := ⟨2011, 10, 1⟩

/-- § 25 Abs 10: § 23 Abs 3 in der geltenden Fassung gilt ab 1. August 2024. -/
def stand2024 : Datum := ⟨2024, 8, 1⟩

/-- § 23 Abs 1: Honorar des sachverständigen Arztes in Cent: Gruppe 1 35 Euro, Gruppe 2 50 Euro (Gruppe 1 enthalten), Wiederholungsuntersuchung 30 Euro; bei Zuweisung zum Amtsarzt nur 50 vH. `none` vor dem 1. Oktober 2011.
    * @key p23/abs1/satz1, p23/abs1/z2/s1, p23/abs1/z3/s1, p23/abs1/s1 -/
def honorarArzt (tag : Datum) (gruppe : Gruppe) (wiederholung zugewiesen : Bool) : Option Nat :=
  if tag.lt stand2011 then none else
  let voll := if wiederholung then 3000 else if gruppe = .zwei then 5000 else 3500
  some (if zugewiesen then voll / 2 else voll)

/-- § 23 Abs 2 Z 1 und Satz 4: Der Betrag für das amtsärztliche Gutachten in Cent, nach Zuweisung um 17 Euro vermindert. -/
def gutachtenAmtsarztCent (zugewiesen : Bool) : Nat := 4720 - (if zugewiesen then 1700 else 0)

/-- § 23 Abs 2 Satz 1 und 4: Gebühr für das amtsärztliche Gutachten (47,20 Euro; Beobachtungsfahrt zusätzlich 18 Euro; nach Zuweisung 17 Euro weniger), vor der Zuweisung an die Behörde zu entrichten.
    * @key p23/abs2/satz1, p23/abs2/satz4 -/
def gebuehrAmtsarzt (tag : Datum) (beobachtungsfahrt zugewiesen : Bool) : Option Nat :=
  if tag.lt stand2011 then none else
  some (gutachtenAmtsarztCent zugewiesen + (if beobachtungsfahrt then 1800 else 0))

/-- § 23 Abs 2 Satz 2 und 3: Aufteilung in Cent: 75 vH des Gutachtensbetrags an die Gebietskörperschaft, 25 vH an den Amtsarzt; die Beobachtungsfahrt an die Sachverständigen.
    * @key p23/abs2/satz2, p23/abs2/satz3 -/
def aufteilung (zugewiesen beobachtungsfahrt : Bool) : Nat × Nat × Nat :=
  let gutachten := gutachtenAmtsarztCent zugewiesen
  (gutachten * 75 / 100, gutachten * 25 / 100, if beobachtungsfahrt then 1800 else 0)

/-- Die Arten der Untersuchung des § 23 Abs 3: die vier geltenden und die früher eigens aufgezählte nach dem aufgehobenen § 18 Abs 4a. -/
inductive Untersuchung where
  | screening | leistungsfaehigkeit | verkehrsanpassung | voll | absatzVierA
  deriving DecidableEq, Repr

/-- § 23 Abs 3: Kosten ohne Umsatzsteuer in Cent (130, 181, 300, 480 Euro). `none` vor dem 1. August 2024 und für die nicht mehr aufgezählte Untersuchung nach § 18 Abs 4a.
    * @key p23/abs3 -/
def kostenPsychologie (tag : Datum) (u : Untersuchung) : Option Nat :=
  if tag.lt stand2024 then none else
  match u with
  | .screening => some 13000 | .leistungsfaehigkeit => some 18100 | .verkehrsanpassung => some 30000 | .voll => some 48000
  | .absatzVierA => none

/-- § 25 Abs 9: § 23 Abs 3 in der Fassung BGBl. II Nr. 267/2021 gilt ab 1. Juli 2021. -/
def stand2021 : Datum := ⟨2021, 7, 1⟩

/-- Die Beträge des § 23 Abs 3 in der Fassung vom 31. Juli 2024, in Cent: Screening 130, Leistungsfähigkeit 181, volle Untersuchung 363, Untersuchung nach § 18 Abs 4a 181 Euro. Eine eigene Verkehrsanpassung war nicht aufgezählt (`none`). -/
def kostenAlt : Untersuchung → Option Nat
  | .screening => some 13000 | .leistungsfaehigkeit => some 18100 | .voll => some 36300 | .absatzVierA => some 18100
  | .verkehrsanpassung => none

/-- § 24 Abs 7: Für Untersuchungen, zu denen sich die Person vor dem 1. August 2024 angemeldet hat, gelten die Beträge der früheren Rechtslage, für spätere Anmeldungen die neuen. `none`, wenn die Anmeldung vor dem 1. Juli 2021 liegt
    (frühere Beträge nicht gelesen) oder nach der Untersuchung (unmöglich).
    * @key p24/abs7 -/
def kostenNachAnmeldung (anmeldung tag : Datum) (u : Untersuchung) : Option Nat :=
  if tag.lt anmeldung then none
  else if anmeldung.lt stand2021 then none
  else if anmeldung.lt stand2024 then kostenAlt u
  else kostenPsychologie tag u

theorem aerztlich_gruppen :
    let t : Datum := ⟨2026, 12, 27⟩
    honorarArzt t .eins false false = some 3500 ∧ honorarArzt t .zwei false false = some 5000 ∧
    honorarArzt t .eins true false = some 3000 ∧ honorarArzt t .zwei true false = some 3000 ∧
    honorarArzt t .zwei false true = some 2500 ∧ honorarArzt ⟨2011, 9, 30⟩ .eins false false = none ∧
    gebuehrAmtsarzt t false false = some 4720 ∧ gebuehrAmtsarzt t true false = some 6520 ∧
    gebuehrAmtsarzt t false true = some 3020 ∧ aufteilung false false = (3540, 1180, 0) ∧
    aufteilung true true = (2265, 755, 1800) := by decide

theorem psychologie_betraege :
    let t : Datum := ⟨2026, 12, 27⟩
    kostenPsychologie t .voll = some 48000 ∧ kostenPsychologie t .leistungsfaehigkeit = some 18100 ∧
    kostenPsychologie t .verkehrsanpassung = some 30000 ∧ kostenPsychologie t .screening = some 13000 ∧
    18100 + 30000 = 48000 + 100 ∧ kostenPsychologie ⟨2024, 7, 31⟩ .voll = none ∧
    kostenPsychologie t .absatzVierA = none ∧
    kostenNachAnmeldung ⟨2024, 7, 31⟩ t .voll = some 36300 ∧ kostenNachAnmeldung ⟨2024, 8, 1⟩ t .voll = some 48000 := by decide

/-- § 24 Abs 7: Wer sich vor dem 1. August 2024 anmeldet, zahlt auch bei einer späteren Untersuchung die alten Beträge; vor dem 1. Juli 2021 und bei einer Anmeldung nach der Untersuchung gibt es keine Zahl. -/
theorem kosten_alt_grenzen :
    let t : Datum := ⟨2026, 12, 27⟩
    kostenNachAnmeldung ⟨2021, 7, 1⟩ t .screening = some 13000 ∧ kostenNachAnmeldung ⟨2023, 1, 1⟩ t .leistungsfaehigkeit = some 18100 ∧
    kostenNachAnmeldung ⟨2023, 1, 1⟩ t .absatzVierA = some 18100 ∧ kostenNachAnmeldung ⟨2023, 1, 1⟩ t .verkehrsanpassung = none ∧
    kostenNachAnmeldung ⟨2021, 6, 30⟩ t .voll = none ∧ kostenNachAnmeldung ⟨2023, 1, 1⟩ ⟨2024, 7, 1⟩ .voll = some 36300 ∧
    kostenNachAnmeldung ⟨2024, 9, 2⟩ ⟨2024, 9, 1⟩ .voll = none ∧ kostenNachAnmeldung ⟨2024, 9, 1⟩ ⟨2024, 9, 1⟩ .voll = some 48000 ∧
    kostenNachAnmeldung ⟨2023, 1, 2⟩ ⟨2023, 1, 1⟩ .voll = none := by decide

/-! ## § 24 Übergang -/

/-- § 24 Abs 3: Alte C- oder C+E-Berechtigungen (vor dem 1. November 1997) dürfen bei Einäugigkeit, die schon bei Erteilung oder vor dem 1. November 1997 bestand, verlängert werden, wenn das sehende Auge nicht weiter beeinträchtigt ist und in den letzten zwei Jahren Fahrzeuge der Klasse C oder C1 gelenkt wurden. `darf`, nicht muss.
    * @key p24/abs3/satz1, p24/abs3/z1, p24/abs3/z2, p24/abs3/s1 -/
def darfAlteCVerlaengern (erteilt einaeugigSeit : Datum) (einaeugigBeiErteilung keineWeitereBeeintraechtigung gelenktZweiJahre : Bool) : Wertung :=
  if erteilt.lt ⟨1997, 11, 1⟩ ∧ (einaeugigBeiErteilung = true ∨ einaeugigSeit.lt ⟨1997, 11, 1⟩) then
    ofBool (keineWeitereBeeintraechtigung && gelenktZweiJahre)
  else .offen

/-- § 24 Abs 4: Wer im letzten fünfjährigen Bestellungszeitraum einmal einen Kurs besucht hat, muss für die Wiederbestellung nicht neuerlich einen besuchen.
    * @key p24/abs4 -/
def wiederbestellungOhneNeuenKurs (kursImLetztenZeitraum : Bool) : Wertung :=
  if kursImLetztenZeitraum then .ja else .offen

theorem uebergang_faelle :
    darfAlteCVerlaengern ⟨1990, 1, 1⟩ ⟨1995, 1, 1⟩ false true true = .ja ∧
    darfAlteCVerlaengern ⟨1990, 1, 1⟩ ⟨1998, 1, 1⟩ false true true = .offen ∧
    darfAlteCVerlaengern ⟨1997, 11, 1⟩ ⟨1995, 1, 1⟩ true true true = .offen ∧
    darfAlteCVerlaengern ⟨1990, 1, 1⟩ ⟨1995, 1, 1⟩ false true false = .nein ∧
    wiederbestellungOhneNeuenKurs true = .ja ∧ darfAmtsarztVerlangen .nein = .offen := by decide

/-- Die Stichtage selbst zählen schon; die Zahlen des Übergangs an der Grenze 1. November 1997. -/
theorem kosten_grenzen :
    honorarArzt ⟨2011, 10, 1⟩ .eins false false = some 3500 ∧ gebuehrAmtsarzt ⟨2011, 10, 1⟩ false false = some 4720 ∧
    darfAlteCVerlaengern ⟨1997, 10, 31⟩ ⟨1997, 10, 31⟩ false true true = .ja ∧
    darfAlteCVerlaengern ⟨1997, 10, 31⟩ ⟨1997, 11, 1⟩ false true true = .offen ∧
    darfAlteCVerlaengern ⟨1997, 11, 1⟩ ⟨1990, 1, 1⟩ false true true = .offen := by decide

/-- § 22 Abs 4 Satz 3, Abs 7 Satz 2 und § 24 Abs 4: Pflichten bei der Zuweisung und die beiden Rechte, die nur im genannten Fall bejaht werden. -/
theorem zuweisung_pflichten_und_rechte :
    zuweisungsPflichten = ["Meldung an die Behörde", "Übermittlung der Ergebnisse an den Amtsarzt"] ∧
    darfAmtsarztVerlangen .ja = .ja ∧ darfAmtsarztVerlangen .offen = .offen ∧
    wiederbestellungOhneNeuenKurs false = .offen := by decide

end AustrianLawLean.FSGGV.AerzteKosten22
