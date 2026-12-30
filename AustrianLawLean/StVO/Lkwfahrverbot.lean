import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Fahrverbote für Lastkraftwagen am Wochenende und in der Nacht (§ 42 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 42 (`NOR40276972`) in Kraft ab
24. April 2026.

* **Wochenende:** Von Samstag 15 Uhr bis 24 Uhr und an Sonn- und Feiertagen von 0 bis 22 Uhr dürfen Lastwagen über 7,5 Tonnen nicht fahren.
* **Mit Anhänger** gilt das schon, wenn der Lastwagen oder der Anhänger mehr als 3,5 Tonnen haben darf.
* **Ausnahmen** gibt es etwa für frische Lebensmittel, Vieh, Post, Pannenhilfe und Müllabfuhr. Außer der begünstigten Ladung darf aber nichts anderes mitfahren.
* **Nacht:** Von 22 bis 5 Uhr dürfen Lastkraftfahrzeuge über 7,5 Tonnen nicht fahren, außer lärmarme mit Bestätigung, der Straßendienst und das Bundesheer, soweit unumgänglich.
* **Tempo in der Nacht:** höchstens 60 km/h, wenn keine Verordnung mehr erlaubt.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §42“ und nach § 42 Abs 1, 3 und 6; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze.

* **VwGH 2007/02/0012** (Dokumentnummer `JWR_2007020012_20070126X01`): »Dieser klare Wortlaut« lässt für eine Mitbeförderung anderer Güter keinen Raum, auch nicht in kleiner Menge.
* **VwGH Ro 2016/02/0005** (Dokumentnummer `JWR_2016020005_20161024J01`): Die Ausnahme für frische Lebensmittel erfasst, was »während eines Zeitraums, der dem Wochenendfahrverbot entspricht«, ohne Transport ungenießbar würde. Konservierte Lebensmittel sind nicht erfasst.
* **VwGH 2004/02/0271** (Dokumentnummer `JWR_2004020271_20041217X02`), zur früheren Fassung des Abs 3: Tiefkühlware ist kein leicht verderbliches Lebensmittel.
* **OGH 2 Ob 160/63** (Dokumentnummer `JJR_19630905_OGH0002_0020OB00160_6300000_001`): Das Verbot dient der Verkehrssicherheit im Allgemeinen. Wer es übertritt, haftet nach § 1311 ABGB, wenn er nicht beweist, dass der Schaden auch sonst eingetreten wäre.

## Befunde

* **Ein Feiertag am Samstag sperrt den ganzen Tag** (`feiertag_am_samstag`): Am 26. Dezember 2026 gilt das Verbot von 0 bis 24 Uhr, weil Feiertag und Samstag zusammenfallen. Fällt der Feiertag auf einen Freitag, endet das Verbot um 22 Uhr und beginnt erst am Samstag um 15 Uhr wieder.
* **Um 22 Uhr wechselt das Verbot nur die Art** (`um_22_uhr`): Am Sonntag um 22 Uhr endet das Wochenendverbot, für laute Lastkraftfahrzeuge beginnt das Nachtverbot.
* **Ein Blumenstrauß genügt** (`lkw_ladung_beispiele`): Fährt neben frischem Obst auch andere Ware mit, gilt die Ausnahme nicht.
* **Tiefkühlware darf am Sonntag nicht fahren, frisches Brot schon.**

## Auslegung

* **„unaufschiebbar“ in Abs 3:** Das Modell bezieht das Wort auf Fahrten des Bundesheeres, der landwirtschaftlichen Arbeitsmaschinen und der humanitären Hilfe, weil sie in derselben Aufzählung stehen.
* **Die letzten beiden Samstage vor dem 24. Dezember** sind die Samstage vom 10. bis zum 23. Dezember.
* **Grenzminuten:** „bis 22 Uhr“ heißt, dass ab 22.00 Uhr gefahren werden darf.
* **Lastkraftfahrzeug (Abs 6 und 8):** § 42 erklärt den Begriff nicht. Das Modell zählt Lastkraftwagen und Sattelkraftfahrzeuge dazu. Für Zugmaschinen und selbstfahrende Arbeitsmaschinen über 7,5 t ist das Ergebnis `offen` (`nacht_zugmaschine_offen`): Abs 2 nennt die
  Arbeitsmaschinen eigens, und § 52 lit a Z 7b nimmt Zugmaschinen von einem Verbot für Lastkraftfahrzeuge aus; daraus folgt aber keine sichere Antwort für die Nacht.

## Zeitlicher Bereich

* Die Fassung gilt seit 24. April 2026; gegenüber der vorigen hat sich nur die Bezeichnung des Ministers geändert. Künftige Fassungen enthält das RIS nicht. Das Datum der Fahrt bestimmt nur Wochentag und Kalendertag.

## Nicht modelliert

* @nicht-modelliert p42/abs2b: Verordnung über Be- und Entladebahnhöfe; ob die Fahrt darunter fällt, ist Eingabe.
* @nicht-modelliert p42/abs9: Kundmachung der Verordnungen; siehe `StVO.Verkehrsverordnung`.
* Welche Tage gesetzliche Feiertage sind: Eingabe (`feiertag`). Einzelne Bewilligungen: `StVO.Ausnahmebewilligung`. Fahrverbote nach dem Immissionsschutzgesetz – Luft 2027: `IGL2027.Massnahmen` (bis 28. Dezember 2026: `IGL.Fahrverbot`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 42 StVO | `feiertag_am_samstag`, `anhaenger_senkt_die_grenze`, `lkw_ladung_beispiele`, `nachtverbot_beispiele`, `nacht_zugmaschine_offen`

namespace AustrianLawLean.StVO.Lkwfahrverbot

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Das Fahrzeug und die Zeit (§ 42 Abs 1 und 2) -/

/-- Fahrzeugarten des § 42. -/
inductive Fahrzeugart where
  | lastkraftwagen
  | sattelkraftfahrzeug
  | selbstfahrendeArbeitsmaschine
  /-- Zugmaschine, etwa ein Traktor; Abs 1 und 2 nennen sie nicht. -/
  | zugmaschine
  /-- Andere, etwa Personenkraftwagen, Autobus, Wohnmobil. -/
  | andere
  deriving DecidableEq, Repr

/-- Ein Fahrzeug mit seinen höchsten zulässigen Gesamtgewichten (nicht dem tatsächlichen Gewicht). -/
structure Fahrzeug where
  art : Fahrzeugart
  /-- Höchstes zulässiges Gesamtgewicht in Kilogramm. -/
  gesamtgewichtKg : Nat
  /-- Höchstes zulässiges Gesamtgewicht des Anhängers, wenn einer mitfährt. -/
  anhaengerKg : Option Nat
  deriving DecidableEq, Repr

/-- Zeitpunkt der Fahrt. -/
structure Zeitpunkt where
  amTag : Datum
  /-- Minuten seit 0 Uhr. -/
  minute : Nat
  /-- Der Tag ist ein gesetzlicher Feiertag. -/
  feiertag : Bool
  deriving DecidableEq, Repr

/-- Uhrzeit in Minuten seit 0 Uhr. -/
def uhr (stunde minute : Nat) : Nat := stunde * 60 + minute

/-- § 42 Abs 1: Liegt der Zeitpunkt in der gesperrten Zeit? Samstag 15 bis 24 Uhr, Sonntag und Feiertag 0 bis 22 Uhr. -/
def wochenendzeit (z : Zeitpunkt) : Bool :=
  (z.amTag.wochentag == 5 && decide (uhr 15 0 ≤ z.minute)) || ((z.amTag.wochentag == 6 || z.feiertag) && decide (z.minute < uhr 22 0))

/-- § 42 Abs 1 und 2: Erfasst das Wochenendverbot dieses Fahrzeug? Lastkraftwagen mit Anhänger, wenn einer der beiden mehr als 3,5 t haben darf; Lastkraftwagen,
    Sattelkraftfahrzeuge und selbstfahrende Arbeitsmaschinen über 7,5 t.
    * @key p42/abs1
    * @key p42/abs2 -/
def wochenendErfasst (f : Fahrzeug) : Bool :=
  (f.art == .lastkraftwagen && (match f.anhaengerKg with | some a => decide (3500 < f.gesamtgewichtKg) || decide (3500 < a) | none => false)) ||
  ((f.art == .lastkraftwagen || f.art == .sattelkraftfahrzeug || f.art == .selbstfahrendeArbeitsmaschine) && decide (7500 < f.gesamtgewichtKg))

/-- Befund: Fällt ein Feiertag auf einen Samstag, ist der ganze Tag gesperrt (26. Dezember 2026). An einem gewöhnlichen Samstag beginnt das Verbot um 15 Uhr, am Sonntag endet es um 22 Uhr. -/
theorem feiertag_am_samstag :
    wochenendzeit ⟨⟨2026, 12, 26⟩, uhr 9 0, true⟩ = true ∧ wochenendzeit ⟨⟨2026, 12, 26⟩, uhr 23 0, true⟩ = true ∧ wochenendzeit ⟨⟨2026, 12, 26⟩, uhr 9 0, false⟩ = false ∧
    wochenendzeit ⟨⟨2026, 12, 19⟩, uhr 14 59, false⟩ = false ∧ wochenendzeit ⟨⟨2026, 12, 19⟩, uhr 15 0, false⟩ = true ∧
    wochenendzeit ⟨⟨2026, 12, 27⟩, uhr 0 0, false⟩ = true ∧ wochenendzeit ⟨⟨2026, 12, 27⟩, uhr 21 59, false⟩ = true ∧ wochenendzeit ⟨⟨2026, 12, 27⟩, uhr 22 0, false⟩ = false ∧
    wochenendzeit ⟨⟨2026, 12, 25⟩, uhr 21 59, true⟩ = true ∧ wochenendzeit ⟨⟨2026, 12, 25⟩, uhr 22 0, true⟩ = false ∧ wochenendzeit ⟨⟨2026, 12, 28⟩, uhr 12 0, false⟩ = false := by
  decide

/-- Befund: Ein kleiner Lastwagen mit 3,5 Tonnen darf am Sonntag fahren, mit Anhänger über 3,5 Tonnen nicht. Ohne Anhänger liegt die Grenze bei 7,5 Tonnen; genau 7,5 Tonnen sind erlaubt. -/
theorem anhaenger_senkt_die_grenze :
    wochenendErfasst ⟨.lastkraftwagen, 3500, none⟩ = false ∧ wochenendErfasst ⟨.lastkraftwagen, 3500, some 3500⟩ = false ∧ wochenendErfasst ⟨.lastkraftwagen, 3500, some 3501⟩ = true ∧
    wochenendErfasst ⟨.lastkraftwagen, 3501, some 750⟩ = true ∧ wochenendErfasst ⟨.lastkraftwagen, 7500, none⟩ = false ∧ wochenendErfasst ⟨.lastkraftwagen, 7501, none⟩ = true ∧
    wochenendErfasst ⟨.sattelkraftfahrzeug, 40000, none⟩ = true ∧ wochenendErfasst ⟨.sattelkraftfahrzeug, 7500, some 3501⟩ = false ∧
    wochenendErfasst ⟨.selbstfahrendeArbeitsmaschine, 7501, none⟩ = true ∧ wochenendErfasst ⟨.andere, 18000, some 3501⟩ = false ∧
    wochenendErfasst ⟨.zugmaschine, 9000, some 3501⟩ = false := by
  decide

/-! ## Ausnahmen vom Wochenendverbot (§ 42 Abs 2a, 3, 3a) -/

/-- Wofür gefahren wird. Die ersten beiden stehen in Abs 2a, die folgenden bis `ortsgebietVorWeihnachten` in Abs 3, dann Abs 3a. -/
inductive Fahrtzweck where
  /-- Güter von oder zu Flughäfen oder zivil benützten Militärflugplätzen. -/
  | flughafen
  /-- Kombinierter Verkehr im Umkreis von 65 km (Luftlinie) von einem durch Verordnung festgelegten Bahnhof oder Hafen; die Entfernung in Kilometern. -/
  | kombinierterVerkehr (km : Nat)
  | schlachtOderStechvieh
  | postOderPeriodischeDruckwerke
  | getraenkeInAusflugsgebiete
  /-- Unaufschiebbare Reparatur an Kühlanlagen, Wasser- oder Energieversorgung oder Kanalgebrechen. -/
  | unaufschiebbareReparatur
  | abschleppdienstOderPannenhilfe
  | katastropheneinsatz
  /-- Fahrzeuge des Straßenerhalters zur Aufrechterhaltung des Straßenverkehrs. -/
  | strassenerhalter
  | oeffentlicheSicherheit
  | muellabfuhr
  /-- Fahrzeuge eines Linienverkehrsunternehmens zur Aufrechterhaltung des Linienverkehrs. -/
  | linienverkehr
  /-- Fahrzeuge nach Schaustellerart; Beleuchter und Beschaller zum und vom Auftragsort. -/
  | schaustellerBeleuchterBeschaller
  /-- Lastkraftwagen des Bundesheeres, landwirtschaftliche Arbeitsmaschinen oder humanitärer Hilfstransport; `unaufschiebbar`, wenn die Fahrt es ist. -/
  | heerLandwirtschaftHilfe (unaufschiebbar : Wertung)
  /-- Fahrt im Ortsgebiet; begünstigt nur an den letzten beiden Samstagen vor dem 24. Dezember. -/
  | ortsgebiet
  /-- Frische Lebensmittel und genussfertige Zubereitungen nach Abs 3a, samt verbundener Leerfahrt oder Rückfahrt mit Verpackungen. -/
  | frischeLebensmittel
  /-- Alles andere, etwa Tiefkühlware, Möbel, Baustoffe. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 42 Abs 3: Ist der Tag einer der letzten beiden Samstage vor dem 24. Dezember? -/
def letzterSamstagVorWeihnachten (d : Datum) : Bool := d.wochentag == 5 && d.monat == 12 && decide (10 ≤ d.tag) && decide (d.tag ≤ 23)

/-- § 42 Abs 2a, 3 und 3a: Ist die Fahrt vom Wochenendverbot ausgenommen? Dient sie einem Zweck, für den das Gesetz „ausschließlich“ verlangt, darf nichts anderes mitbefördert werden
    (`nichtsAnderesDabei`; VwGH 2007/02/0012). Schausteller, Bundesheer, landwirtschaftliche Maschinen, Hilfstransporte und Fahrten im Ortsgebiet vor Weihnachten sind davon nicht abhängig.
    * @key p42/abs2a
    * @key p42/abs3
    * @key p42/abs3a/satz1 -/
def ausgenommen (d : Datum) (z : Fahrtzweck) (nichtsAnderesDabei : Bool) : Wertung :=
  match z with
  | .sonst => nein
  | .kombinierterVerkehr km => ofBool (decide (km ≤ 65) && nichtsAnderesDabei)
  | .heerLandwirtschaftHilfe u => u
  | .ortsgebiet => ofBool (letzterSamstagVorWeihnachten d)
  | .schaustellerBeleuchterBeschaller => ja
  | _ => ofBool nichtsAnderesDabei

/-- § 42 Abs 1 bis 3a: Ist die Fahrt am Wochenende oder Feiertag verboten?
    Eine Verordnung nach Abs 5 kann für bestimmte Straßen in dieser Zeit das Fahren erlauben oder es zu anderen Zeiten verbieten (`verordnung`: `some true` erlaubt, `some false` verbietet).
    * @key p42/abs5 -/
def wochenendverbot (f : Fahrzeug) (z : Zeitpunkt) (zweck : Fahrtzweck) (nichtsAnderesDabei : Bool) (verordnung : Option Bool) : Wertung :=
  if !wochenendErfasst f then nein
  else match verordnung with
    | some true => nein
    | some false => if wochenendzeit z then nicht (ausgenommen z.amTag zweck nichtsAnderesDabei) else ja
    | none => if wochenendzeit z then nicht (ausgenommen z.amTag zweck nichtsAnderesDabei) else nein

/-- § 42 Abs 3a Satz 2 und 3: Hat der Lenker die Papiere richtig? Frachtbrief oder Ladeliste für die einzelnen Entladestellen mitführen und vorweisen; die Menge der Ladung muss jederzeit nachvollziehbar
    sein.
    * @key p42/abs3a/satz2
    * @key p42/abs3a/satz3 -/
def papiereRichtig (frachtbriefOderLadeliste vorgewiesen mengeNachvollziehbar : Bool) : Bool := frachtbriefOderLadeliste && vorgewiesen && mengeNachvollziehbar

/-- Ein Sattelzug mit 40 Tonnen. -/
def sattelzug : Fahrzeug := ⟨.sattelkraftfahrzeug, 40000, none⟩

/-- Sonntag, 27. Dezember 2026, 10 Uhr. -/
def sonntagVormittag : Zeitpunkt := ⟨⟨2026, 12, 27⟩, uhr 10 0, false⟩

/-- Befund: Frische Ware darf am Sonntag fahren, Tiefkühlware nicht; fährt andere Ware mit, fällt die Ausnahme weg. An den letzten beiden Samstagen vor Weihnachten darf im Ortsgebiet geliefert werden. -/
theorem lkw_ladung_beispiele :
    wochenendverbot sattelzug sonntagVormittag .frischeLebensmittel true none = nein ∧ wochenendverbot sattelzug sonntagVormittag .frischeLebensmittel false none = ja ∧
    wochenendverbot sattelzug sonntagVormittag .sonst true none = ja ∧ wochenendverbot sattelzug sonntagVormittag .flughafen true none = nein ∧
    wochenendverbot sattelzug sonntagVormittag (.kombinierterVerkehr 65) true none = nein ∧ wochenendverbot sattelzug sonntagVormittag (.kombinierterVerkehr 66) true none = ja ∧
    wochenendverbot sattelzug sonntagVormittag (.kombinierterVerkehr 10) false none = ja ∧ wochenendverbot sattelzug sonntagVormittag .muellabfuhr true none = nein ∧
    wochenendverbot sattelzug sonntagVormittag .schaustellerBeleuchterBeschaller false none = nein ∧
    wochenendverbot sattelzug sonntagVormittag (.heerLandwirtschaftHilfe offen) false none = offen ∧ wochenendverbot sattelzug sonntagVormittag (.heerLandwirtschaftHilfe nein) true none = ja ∧
    wochenendverbot sattelzug ⟨⟨2026, 12, 19⟩, uhr 16 0, false⟩ .ortsgebiet false none = nein ∧ wochenendverbot sattelzug ⟨⟨2026, 12, 12⟩, uhr 16 0, false⟩ .ortsgebiet false none = nein ∧
    wochenendverbot sattelzug ⟨⟨2026, 12, 5⟩, uhr 16 0, false⟩ .ortsgebiet false none = ja ∧ wochenendverbot sattelzug ⟨⟨2026, 12, 20⟩, uhr 16 0, false⟩ .ortsgebiet false none = ja ∧
    wochenendverbot sattelzug ⟨⟨2022, 12, 10⟩, uhr 16 0, false⟩ .ortsgebiet false none = nein ∧ wochenendverbot sattelzug ⟨⟨2023, 12, 23⟩, uhr 16 0, false⟩ .ortsgebiet false none = nein ∧
    wochenendverbot sattelzug ⟨⟨2023, 12, 9⟩, uhr 16 0, false⟩ .ortsgebiet false none = ja ∧
    wochenendverbot sattelzug ⟨⟨2026, 11, 14⟩, uhr 16 0, false⟩ .ortsgebiet false none = ja ∧ wochenendverbot sattelzug ⟨⟨2022, 12, 24⟩, uhr 16 0, false⟩ .ortsgebiet false none = ja ∧
    wochenendverbot sattelzug sonntagVormittag .sonst true (some true) = nein ∧ wochenendverbot sattelzug ⟨⟨2026, 12, 28⟩, uhr 10 0, false⟩ .sonst true (some false) = ja ∧
    wochenendverbot sattelzug ⟨⟨2026, 12, 28⟩, uhr 10 0, false⟩ .sonst true none = nein ∧ wochenendverbot sattelzug sonntagVormittag .muellabfuhr true (some false) = nein ∧
    wochenendverbot ⟨.lastkraftwagen, 3500, none⟩ sonntagVormittag .sonst true (some false) = nein ∧
    papiereRichtig true true true = true ∧ papiereRichtig true false true = false ∧ papiereRichtig false true true = false ∧ papiereRichtig true true false = false := by
  decide

/-! ## Nachtfahrverbot und Tempo in der Nacht (§ 42 Abs 6 bis 8) -/

/-- § 42 Abs 6 und 8: Liegt die Uhrzeit (Minuten seit 0 Uhr) in der Nachtzeit von 22 bis 5 Uhr? -/
def nachtzeit (minute : Nat) : Bool := decide (uhr 22 0 ≤ minute) || decide (minute < uhr 5 0)

/-- § 42 Abs 6 und 8: Ist das Fahrzeug ein Lastkraftfahrzeug über 7,5 t? Bei Zugmaschinen und selbstfahrenden Arbeitsmaschinen ist `offen`, ob sie dazugehören. -/
def nachtErfasst (f : Fahrzeug) : Wertung :=
  und (ofBool (decide (7500 < f.gesamtgewichtKg))) (match f.art with
    | .lastkraftwagen | .sattelkraftfahrzeug => ja
    | .zugmaschine | .selbstfahrendeArbeitsmaschine => offen
    | .andere => nein)

/-- Ausnahmen vom Nachtverbot. -/
structure Nachtausnahme where
  strassendienst : Bool
  /-- Fahrzeug des Bundesheeres, für den militärischen Dienstbetrieb unumgänglich. -/
  heerUnumgaenglich : Wertung
  laermarm : Bool
  /-- Die Bestätigung über die Lärmarmut (§ 8b Abs 4 KDV 1967) wird mitgeführt. -/
  bestaetigungMitgefuehrt : Bool
  /-- Eine Verordnung nach Abs 7 nimmt die Strecke für den Kombinierten Verkehr aus. -/
  streckeAusgenommen : Bool
  deriving DecidableEq, Repr

/-- § 42 Abs 6 und 7: Ist die Fahrt in der Nacht verboten? Das lärmarme Fahrzeug darf nur fahren, wenn die Bestätigung mitgeführt wird. Die Ausnahmen für das Wochenende gelten hier nicht.
    * @key p42/abs6/satz1
    * @key p42/abs6/satz2
    * @key p42/abs6/lita
    * @key p42/abs6/litb
    * @key p42/abs6/litc
    * @key p42/abs7 -/
def nachtverbot (f : Fahrzeug) (minute : Nat) (a : Nachtausnahme) : Wertung :=
  und (und (nachtErfasst f) (ofBool (nachtzeit minute)))
    (nicht (oder a.heerUnumgaenglich (ofBool (a.strassendienst || (a.laermarm && a.bestaetigungMitgefuehrt) || a.streckeAusgenommen))))

/-- § 42 Abs 8 Satz 1: Gilt für das Fahrzeug jetzt die besondere Höchstgeschwindigkeit in der Nacht? Der Straßendienst ist hier nicht ausgenommen.
    * @key p42/abs8/satz1 -/
def nachttempoGilt (f : Fahrzeug) (minute : Nat) : Wertung := und (nachtErfasst f) (ofBool (nachtzeit minute))

/-- § 42 Abs 8 Satz 2: Wie hoch sie ist, in km/h. 60; eine Verordnung kann sie erhöhen, wenn der Schutz vor Lärm nicht leidet, aber nicht senken.
    * @key p42/abs8/satz2 -/
def nachttempoKmh (verordnetKmh : Option Nat) : Nat := max 60 (verordnetKmh.getD 60)

/-- Keine Ausnahme. -/
def keineNachtausnahme : Nachtausnahme :=
  { strassendienst := false, heerUnumgaenglich := nein, laermarm := false, bestaetigungMitgefuehrt := false, streckeAusgenommen := false }

/-- Befund: In der Nacht dürfen schwere Lastkraftfahrzeuge fahren, wenn sie lärmarm sind und die Bestätigung an Bord ist; sonst nur der Straßendienst, das Bundesheer, soweit es für den Dienstbetrieb unumgänglich ist, und auf Strecken, die eine Verordnung für den
    Kombinierten Verkehr ausnimmt. Auch dann gilt höchstens Tempo 60, wenn keine Verordnung mehr erlaubt. -/
theorem nachtverbot_beispiele :
    nachtverbot sattelzug (uhr 22 0) keineNachtausnahme = ja ∧ nachtverbot sattelzug (uhr 21 59) keineNachtausnahme = nein ∧ nachtverbot sattelzug (uhr 4 59) keineNachtausnahme = ja ∧
    nachtverbot sattelzug (uhr 5 0) keineNachtausnahme = nein ∧ nachtverbot sattelzug (uhr 23 0) { keineNachtausnahme with laermarm := true } = ja ∧
    nachtverbot sattelzug (uhr 23 0) { keineNachtausnahme with bestaetigungMitgefuehrt := true } = ja ∧
    nachtverbot sattelzug (uhr 23 0) { keineNachtausnahme with laermarm := true, bestaetigungMitgefuehrt := true } = nein ∧
    nachtverbot sattelzug (uhr 23 0) { keineNachtausnahme with strassendienst := true } = nein ∧ nachtverbot sattelzug (uhr 23 0) { keineNachtausnahme with heerUnumgaenglich := offen } = offen ∧
    nachtverbot sattelzug (uhr 23 0) { keineNachtausnahme with streckeAusgenommen := true } = nein ∧ nachtverbot ⟨.lastkraftwagen, 7500, none⟩ (uhr 23 0) keineNachtausnahme = nein ∧
    nachtverbot ⟨.lastkraftwagen, 7501, none⟩ (uhr 23 0) keineNachtausnahme = ja ∧
    nachttempoGilt sattelzug (uhr 23 0) = ja ∧ nachttempoGilt sattelzug (uhr 12 0) = nein ∧ nachttempoGilt ⟨.lastkraftwagen, 3500, some 3501⟩ (uhr 23 0) = nein ∧
    nachttempoKmh none = 60 ∧ nachttempoKmh (some 80) = 80 ∧ nachttempoKmh (some 50) = 60 ∧ uhr 10 30 = 630 := by
  decide

/-- Befund: Ob ein Traktor oder eine selbstfahrende Arbeitsmaschine über 7,5 Tonnen als Lastkraftfahrzeug gilt, sagt § 42 nicht; das Nachtverbot ist für sie `offen`. Bis 7,5 Tonnen gilt es nicht, ebenso für einen Autobus. -/
theorem nacht_zugmaschine_offen :
    nachtverbot ⟨.zugmaschine, 9000, none⟩ (uhr 23 0) keineNachtausnahme = offen ∧ nachtverbot ⟨.selbstfahrendeArbeitsmaschine, 9000, none⟩ (uhr 23 0) keineNachtausnahme = offen ∧
    nachtverbot ⟨.zugmaschine, 7500, none⟩ (uhr 23 0) keineNachtausnahme = nein ∧ nachtverbot ⟨.zugmaschine, 9000, none⟩ (uhr 12 0) keineNachtausnahme = nein ∧
    nachtverbot ⟨.zugmaschine, 9000, none⟩ (uhr 23 0) { keineNachtausnahme with strassendienst := true } = nein ∧ nachtverbot ⟨.andere, 18000, none⟩ (uhr 23 0) keineNachtausnahme = nein ∧
    nachttempoGilt ⟨.zugmaschine, 9000, none⟩ (uhr 23 0) = offen := by
  decide

/-- Befund: Am Sonntag um 22 Uhr endet das Wochenendverbot; für laute Lastkraftfahrzeuge beginnt im selben Moment das Nachtverbot. -/
theorem um_22_uhr :
    wochenendverbot sattelzug ⟨⟨2026, 12, 27⟩, uhr 22 0, false⟩ .sonst true none = nein ∧ nachtverbot sattelzug (uhr 22 0) keineNachtausnahme = ja ∧
    wochenendverbot sattelzug ⟨⟨2026, 12, 27⟩, uhr 21 59, false⟩ .sonst true none = ja ∧ nachtverbot sattelzug (uhr 21 59) keineNachtausnahme = nein := by
  decide

/-! ## Durchsetzung und Verhältnis zu anderen Verboten (§ 42 Abs 4 und 10) -/

/-- § 42 Abs 4: Ist ein für die Fahrt nötiges Dokument abzunehmen oder eine Zwangsmaßnahme nach § 5b anzuwenden? Das Gesetz ordnet es an („ist … abzunehmen“), wenn es zur Verhinderung der Übertretung erforderlich ist; mit dem Ende der
    verbotenen Zeit ist die Maßnahme aufzuheben.
    * @key p42/abs4/satz1
    * @key p42/abs4/satz2 -/
def zwangsmassnahme (fahrtVerboten erforderlich : Wertung) (verbotszeitLaeuftNoch : Bool) : Wertung := und (und fahrtVerboten erforderlich) (ofBool verbotszeitLaeuftNoch)

/-- § 42 Abs 10: Ist die Fahrt insgesamt verboten? Weitergehende Verbote aus anderen Vorschriften, etwa nach dem Immissionsschutzgesetz-Luft, bleiben neben § 42 bestehen; seine Ausnahmen helfen gegen sie nicht.
    * @key p42/abs10 -/
def fahrtVerboten (wochenende nacht andereVorschrift : Wertung) : Wertung := oder wochenende (oder nacht andereVorschrift)

/-- Befund: Die Ausnahme für frische Lebensmittel hilft weder gegen das Nachtverbot noch gegen ein Fahrverbot aus einer anderen Vorschrift. -/
theorem andere_verbote_bleiben :
    fahrtVerboten (wochenendverbot sattelzug sonntagVormittag .frischeLebensmittel true none) (nachtverbot sattelzug (uhr 10 0) keineNachtausnahme) nein = nein ∧
    fahrtVerboten nein (nachtverbot sattelzug (uhr 23 0) keineNachtausnahme) nein = ja ∧ fahrtVerboten nein nein ja = ja ∧ fahrtVerboten ja nein nein = ja ∧
    zwangsmassnahme ja ja true = ja ∧ zwangsmassnahme ja ja false = nein ∧ zwangsmassnahme ja nein true = nein ∧ zwangsmassnahme nein ja true = nein := by
  decide

end AustrianLawLean.StVO.Lkwfahrverbot
