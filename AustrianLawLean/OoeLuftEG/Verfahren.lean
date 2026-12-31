import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Oö. Luftreinhalte- und Energietechnikgesetz 2002: Erlöschen der Bewilligung, Untersagungsfrist, Auflassung, Herstellung

§§ 20, 21 Abs 3 bis 5, 24 und 29. Fassung: RIS, Gesamtfassung am 30. Dezember 2026 (Gesetzesnummer 20000208): § 20 `LOO40026795`
(seit 1. Mai 2026), § 21 `LOO40019063` (seit 1. September 2018), § 24 `LOO40004197` und § 29 `LOO40004202` (seit 1. Jänner 2003).

Zitate (wörtlich, gekürzt mit […]):
* **§ 20 Abs 1 Z 1** (`LOO40026795`): „mit der Errichtung oder Änderung der Anlage nicht binnen drei Jahren nach dem Eintritt der Rechtskraft der Bewilligung begonnen wurde oder“
* **§ 20 Abs 1 Z 2** (`LOO40026795`, gekürzt): „nicht binnen fünf Jahren nach Eintritt der Rechtskraft der Bewilligung ein Abnahmebefund (§ 22 Abs. 2) übermittelt wurde“
* **§ 20 Abs 2** (`LOO40026795`): „Die Fristen gemäß Abs. 1 sind höchstens um drei Jahre zu verlängern, wenn die antragstellende Person vor Fristablauf darum ansucht und glaubhaft darlegt, dass sich der Beginn der Errichtung oder deren Änderung bzw. die Fertigstellung ohne ihr Verschulden verzögert hat. Wird das Ansuchen rechtzeitig gestellt, dann ist der Ablauf der Frist bis zur rechtskräftigen Entscheidung über den Verlängerungsantrag gehemmt.“
* **§ 21 Abs 3** (`LOO40019063`, gekürzt): „mit einer Nennwärmeleistung von mindestens 50 kW und bis zu 400 kW innerhalb von acht Wochen,“ „mit einer Nennwärmeleistung über 400 kW oder einer Lagerkapazität von mehr als 5.000 l flüssiger Brennstoffe innerhalb von drei Monaten“ „ab Einlangen der vollständigen Anzeige mit Bescheid zu untersagen“; „Die Untersagungsfrist ist gewahrt, wenn die Behörde den Bescheid am letzten Tag der Frist nachweisbar abfertigt, z. B. der Post zur Zustellung übergibt.“
* **§ 21 Abs 5** (`LOO40019063`, gekürzt): „Wird das Vorhaben innerhalb der im Abs. 3 genannten Frist nicht untersagt, darf mit seiner Ausführung begonnen werden.“
* **§ 24 Abs 1** (`LOO40004197`): „Die Auflassung bewilligungs- oder anzeigepflichtiger Feuerungsanlagen ist der Behörde vor ihrer Ausführung anzuzeigen.“
* **§ 29 Abs 1 Schlussteil** (`LOO40004202`): „Die Möglichkeit nach Z 1 ist nicht einzuräumen, wenn nach der maßgeblichen Rechtslage eine Bewilligung nicht erteilt werden kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 20 stimmt mit der Fassung von 2003 (`LOO40004193`, abgerufen) überein (nur ‚vorgelegt‘ statt ‚übermittelt‘): Fristen ab einer Rechtskraft seit dem 1. Jänner 2003 sind gerechnet, frühere `offen`. § 21 ist in der Fassung seit 1. September 2018 geprüft, frühere Anzeigen `none`.

## Fristen

Das Ende einer Jahresfrist ist der Tag mit derselben Zahl (§ 902 Abs 2 ABGB, § 32 Abs 2 AVG). Ob ein Ende am Wochenende oder Feiertag auf den nächsten Werktag rückt, ordnet das Gesetz nicht an; zwischen dem rechnerischen und dem verschobenen Tag ist das Ergebnis `offen` (`Grundlagen.GrundverkehrFrist.endeMitOderOhne`, `behoerdenfrist`). Berührt eine Frist den 22. März bis 30. April 2020, steht ein Ablauf nicht sicher fest.

## Rechtsprechung

Am 30. Dezember 2026 abgefragt mit `ris.py judikatur` (‚LuftREnTG OÖ 2002‘ und §§ 20, 21, 29, Gerichte Vwgh und Lvwg, sowie Entscheidungstexte): 0 Treffer. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **100 kW mit großem Öltank: zwei Fristen für dieselbe Anzeige.** § 21 Abs 3 Z 1 (50 bis 400 kW, acht Wochen) und Z 2 (mehr als 5.000 l flüssiger Brennstoffe, drei Monate) treffen beide zu; der Text ordnet keinen Vorrang an (`ueberschneidung_beide`).
* **Schweigen erlaubt den Beginn, wenn die Anzeige vollständig war.** Nach Ablauf der Untersagungsfrist darf begonnen werden; bei unvollständiger Anzeige beginnt die Frist gar nicht. Die Mitteilung, nicht zu untersagen, hilft nur, wenn sie vor Fristablauf erging (`beginn_unvollstaendig`).

## Nicht modelliert

* § 20 Abs 2 erste Halbsatz als Entscheidung: ob die Verzögerung ohne Verschulden glaubhaft gemacht ist, ist eine Wertung der Behörde; die bewilligte Verlängerung ist Eingabe (Jahre, höchstens drei).
* § 20 Abs 1 Z 3 (Erlöschen mit dem Wirksamwerden der Auflassungsanzeige nach § 24 Abs 1; wann sie wirksam wird, ist nicht gerechnet), § 29 Abs 1 Schlussteil (ob eine Bewilligung erteilt werden kann).
* § 21 Abs 4 (Auflagen statt Untersagung) und Abs 6 (Bestätigung); § 24 Abs 2 und 3 (Maßnahmen mit Bescheid).
* § 29 Abs 1 (die angemessene Frist) und die sinngemäße Geltung für Lagerstätten (§ 44 Abs 2).
* Annahme: Die Anlage unterliegt nicht der Industrieemissionsrichtlinie 2010/75/EU; für solche Anlagen gilt dieses Gesetz nicht (§ 2 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 20, 21 Abs 3 bis 5, 24, 29 Oö. LuftEG 2002 (Erlöschen, Untersagungsfrist, Auflassung) | `ueberschneidung_beide`, `beginn_unvollstaendig`

namespace AustrianLawLean.OoeLuftEG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (behoerdenfrist beruehrt2020 endeMitOderOhne offenBis verlaengertEntscheidung)

/-- Ergebnis für das Erlöschen der Bewilligung. -/
inductive Erloeschen where
  | nicht
  | erloschen
  | offen
  deriving DecidableEq, Repr

/-- Beginn der geprüften Fassung des § 20. -/
def inkraft20 : Datum := ⟨2003, 1, 1⟩

/-- Ist `tag` noch innerhalb der Frist von `beginn` bis zum rechnerischen `ende`? Zwischen dem rechnerischen und dem nach § 33 Abs 2 AVG verschobenen Tag `offen` (das Gesetz ordnet keine Verschiebung an); berührt die Frist das Frühjahr 2020, bleibt sie bis zum längstmöglich verlängerten Ende `offen`. -/
def bisEnde (beginn ende tag : Datum) : Wertung :=
  if Datum.lt tag ⟨2000, 1, 1⟩ ∨ Datum.lt ende ⟨2000, 1, 1⟩ then .offen
  else offenBis ((endeMitOderOhne ende).rechtzeitig tag.toTag) (beruehrt2020 beginn ende)
    (endeMitOderOhne (verlaengertEntscheidung beginn ende)) tag

/-- Die Frage, ob eine der Fristen des § 20 Abs 1 versäumt ist. `jahre` ist die Grundfrist (3 oder 5) samt bewilligter Verlängerung, `erfuellt` der Tag, an dem begonnen bzw. der Befund übermittelt wurde (`none`: bisher nicht), `heute` der Beurteilungstag. Vor dem Ende nicht erloschen; zwischen rechnerischem und verschobenem Ende `offen`; ein Ablauf im Frühjahr 2020 ist `offen`. -/
def fristStatus (rechtskraft : Datum) (jahre : Nat) (erfuellt : Option Datum) (heute : Datum) : Erloeschen :=
  if Datum.lt rechtskraft inkraft20 then .offen
  else match bisEnde rechtskraft (Datum.plusJahre rechtskraft jahre) (erfuellt.getD heute) with
    | .ja => .nicht
    | .offen => .offen
    | .nein => .erloschen

/-- § 20 Abs 2 zweiter Satz: Ein rechtzeitig gestelltes, noch nicht rechtskräftig erledigtes Verlängerungsansuchen hemmt den Ablauf. `ansuchen` ist der Tag des Ansuchens, `jahre` die Grundfrist. -/
def gehemmt (rechtskraft : Datum) (jahre : Nat) (ansuchen : Datum) : Wertung :=
  if Datum.lt rechtskraft inkraft20 then .offen
  else bisEnde rechtskraft (Datum.plusJahre rechtskraft jahre) ansuchen

/-- Ansuchen um Fristverlängerung (§ 20 Abs 2): `eingebracht` ist der Tag des Ansuchens, `abgewiesen` der Tag, an dem es rechtskräftig ohne Verlängerung erledigt wurde (`none`: noch anhängig). Eine bewilligte Verlängerung steht in den Jahren der Frist. -/
structure Verlaengerungsantrag where
  eingebracht : Datum
  abgewiesen : Option Datum
  deriving DecidableEq, Repr

/-- Verbindet den Fristablauf mit einem Verlängerungsansuchen (§ 20 Abs 2 zweiter Satz). Ein rechtzeitiges Ansuchen hemmt den Ablauf bis zur rechtskräftigen Entscheidung: Bis zu diesem Tag (`tag`) ist nicht erloschen. Wie viel von der Frist danach noch übrig ist, ist nicht gerechnet (`offen`), längstens aber eine ganze Frist ab der Entscheidung; danach gilt wieder der Stand ohne Hemmung. -/
def mitAnsuchen (status : Erloeschen) (rechtskraft : Datum) (jahre : Nat) (tag : Datum)
    (antrag : Option Verlaengerungsantrag) : Erloeschen :=
  match status, antrag with
  | .nicht, _ => .nicht
  | s, none => s
  | s, some a =>
    match gehemmt rechtskraft jahre a.eingebracht with
    | .nein => s
    | .offen => .offen
    | .ja => match a.abgewiesen with
      | none => .nicht
      | some d =>
        if !Datum.lt d tag then .nicht
        else if Datum.lt (Datum.plusJahre d jahre) tag then s
        else .offen

/-- § 20 Abs 1 Z 1 und Abs 2: Beginn der Errichtung oder Änderung binnen drei Jahren, höchstens um drei Jahre verlängert. `antrag` ist ein anhängiges oder abgewiesenes Verlängerungsansuchen. Eine Verlängerung über drei Jahre gibt es nicht (`none`). -/
def beginnErloschen (rechtskraft : Datum) (verlaengerung : Nat) (begonnen : Option Datum) (heute : Datum)
    (antrag : Option Verlaengerungsantrag) : Option Erloeschen :=
  if 3 < verlaengerung then none
  else some (mitAnsuchen (fristStatus rechtskraft (3 + verlaengerung) begonnen heute)
    rechtskraft (3 + verlaengerung) (begonnen.getD heute) antrag)

/-- § 20 Abs 1 Z 2 und Abs 2: Übermittlung eines Abnahmebefunds, der die Voraussetzungen bestätigt, binnen fünf Jahren. -/
def abnahmeErloschen (rechtskraft : Datum) (verlaengerung : Nat) (uebermittelt : Option Datum) (heute : Datum)
    (antrag : Option Verlaengerungsantrag) : Option Erloeschen :=
  if 3 < verlaengerung then none
  else some (mitAnsuchen (fristStatus rechtskraft (5 + verlaengerung) uebermittelt heute)
    rechtskraft (5 + verlaengerung) (uebermittelt.getD heute) antrag)

/-- § 20 Abs 1 Z 1: Am dritten Jahrestag (15. 3. 2027, Montag) begonnen ist rechtzeitig, am Tag danach ist die Bewilligung erloschen. -/
theorem ooelufteg_beginn_grenze :
    beginnErloschen ⟨2024, 3, 15⟩ 0 (some ⟨2027, 3, 15⟩) ⟨2027, 6, 1⟩ none = some .nicht ∧
    beginnErloschen ⟨2024, 3, 15⟩ 0 (some ⟨2027, 3, 16⟩) ⟨2027, 6, 1⟩ none = some .erloschen ∧
    beginnErloschen ⟨2024, 3, 15⟩ 0 none ⟨2027, 3, 15⟩ none = some .nicht ∧
    beginnErloschen ⟨2024, 3, 15⟩ 1 none ⟨2027, 6, 1⟩ none = some .nicht := by
  decide +kernel

/-- § 20 Abs 1 Z 2: fünf Jahre für den Abnahmebefund; der 10. 3. 2029 ist ein Samstag, der Montag danach daher `offen`. -/
theorem abnahme_wochenende :
    abnahmeErloschen ⟨2024, 3, 10⟩ 0 (some ⟨2029, 3, 10⟩) ⟨2029, 6, 1⟩ none = some .nicht ∧
    abnahmeErloschen ⟨2024, 3, 10⟩ 0 (some ⟨2029, 3, 12⟩) ⟨2029, 6, 1⟩ none = some .offen ∧
    abnahmeErloschen ⟨2024, 3, 10⟩ 0 (some ⟨2029, 3, 13⟩) ⟨2029, 6, 1⟩ none = some .erloschen := by
  decide +kernel

/-- § 20 Abs 2: höchstens drei Jahre Verlängerung. -/
theorem verlaengerung_hoechstens_drei (rk : Datum) (e : Option Datum) (h : Datum) (v : Nat) (hv : 3 < v) (a : Option Verlaengerungsantrag) :
    beginnErloschen rk v e h a = none ∧ abnahmeErloschen rk v e h a = none := by
  simp [beginnErloschen, abnahmeErloschen, hv]

example : beginnErloschen ⟨2024, 3, 15⟩ 4 none ⟨2027, 1, 1⟩ none = none :=
  (verlaengerung_hoechstens_drei _ _ _ 4 (by decide) none).1
example : beginnErloschen ⟨2002, 12, 31⟩ 0 none ⟨2027, 1, 1⟩ none = some .offen := by decide +kernel
/-- Eine Frist, die in das Frühjahr 2020 fällt, ist nur bis zum längstmöglich verlängerten Ende offen. -/
example : beginnErloschen ⟨2017, 4, 3⟩ 0 none ⟨2020, 5, 4⟩ none = some .offen := by decide +kernel
example : beginnErloschen ⟨2017, 4, 3⟩ 0 none ⟨2027, 1, 1⟩ none = some .erloschen := by decide +kernel
/-- § 20 Abs 2: Ein rechtzeitiges, anhängiges Ansuchen hemmt den Ablauf. -/
example : beginnErloschen ⟨2024, 3, 15⟩ 0 none ⟨2028, 1, 1⟩ (some ⟨⟨2027, 3, 1⟩, none⟩) = some .nicht := by decide +kernel
example : beginnErloschen ⟨2024, 3, 15⟩ 0 none ⟨2028, 1, 1⟩ (some ⟨⟨2027, 4, 1⟩, none⟩) = some .erloschen := by decide +kernel
/-- § 20 Abs 2: Wird das Ansuchen später abgewiesen, bleibt ein Baubeginn während der Hemmung rechtzeitig; was danach von der Frist übrig ist, ist offen. -/
theorem hemmung_bis_entscheidung :
    beginnErloschen ⟨2024, 3, 15⟩ 0 (some ⟨2027, 4, 1⟩) ⟨2027, 7, 1⟩ (some ⟨⟨2027, 3, 1⟩, some ⟨2027, 6, 1⟩⟩) = some .nicht ∧
    beginnErloschen ⟨2024, 3, 15⟩ 0 none ⟨2027, 6, 2⟩ (some ⟨⟨2027, 3, 1⟩, some ⟨2027, 6, 1⟩⟩) = some .offen ∧
    beginnErloschen ⟨2024, 3, 15⟩ 0 none ⟨2030, 6, 2⟩ (some ⟨⟨2027, 3, 1⟩, some ⟨2027, 6, 1⟩⟩) = some .erloschen := by
  decide +kernel
example : gehemmt ⟨2024, 3, 15⟩ 3 ⟨2027, 3, 15⟩ = .ja := by decide +kernel
example : gehemmt ⟨2024, 3, 15⟩ 3 ⟨2027, 3, 16⟩ = .nein := by decide +kernel

/-- Frist des § 21 Abs 3 für die Untersagung. -/
inductive Untersagungsfrist where
  | achtWochen
  | dreiMonate
  | ueberschneidung
  | keine
  deriving DecidableEq, Repr

/-- § 21 Abs 3: Nennwärmeleistung in Watt, Lagerkapazität flüssiger Brennstoffe in Litern. Mindestens 50 kW bis 400 kW: acht Wochen (Z 1); über 400 kW oder mehr als 5.000 l: drei Monate (Z 2); beide zugleich: `ueberschneidung`; darunter keine Frist (nicht anzeigepflichtig nach Z 1). -/
def untersagungsfrist (nennW lagerL : Nat) : Untersagungsfrist :=
  if 50000 ≤ nennW ∧ nennW ≤ 400000 then
    if 5000 < lagerL then .ueberschneidung else .achtWochen
  else if 400000 < nennW ∨ 5000 < lagerL then .dreiMonate
  else .keine

/-- § 21 Abs 3: Die Grenzen 50 kW und 400 kW gehören zu Z 1, 400.001 W zu Z 2. -/
theorem ooelufteg_verfahren_frist_grenzen :
    untersagungsfrist 49999 0 = .keine ∧ untersagungsfrist 50000 0 = .achtWochen ∧
    untersagungsfrist 400000 0 = .achtWochen ∧ untersagungsfrist 400001 0 = .dreiMonate ∧
    untersagungsfrist 10000 5001 = .dreiMonate := by
  decide

/-- Mit mehr als 5.000 l Öl und 50 bis 400 kW treffen beide Ziffern zu. -/
theorem ueberschneidung_beide (w l : Nat) (h1 : 50000 ≤ w) (h2 : w ≤ 400000) (h3 : 5000 < l) :
    untersagungsfrist w l = .ueberschneidung := by
  simp [untersagungsfrist, h1, h2, h3]

example : untersagungsfrist 100000 6000 = .ueberschneidung :=
  ueberschneidung_beide 100000 6000 (by decide) (by decide) (by decide)

/-- Beginn der geprüften Fassung des § 21. -/
def fassung21 : Datum := ⟨2018, 9, 1⟩

/-- Ist die Untersagung mit Abfertigung am Tag `abfertigung` rechtzeitig, Frist ab Einlangen der vollständigen Anzeige (acht Wochen oder drei Monate)? Bei der Überschneidung zählt nur, was nach beiden Fristen gleich ausgeht. `none` vor dem 1. September 2018 und ohne Frist. -/
def untersagungRechtzeitig (einlangen : Datum) (f : Untersagungsfrist) (abfertigung : Datum) : Option Wertung :=
  if Datum.lt einlangen fassung21 then none
  else
    let acht := behoerdenfrist einlangen (Datum.plusTage einlangen 56) abfertigung
    let drei := behoerdenfrist einlangen (Datum.plusMonate einlangen 3) abfertigung
    match f with
    | .achtWochen => some acht
    | .dreiMonate => some drei
    | .ueberschneidung => some (if acht = drei then acht else .offen)
    | .keine => none

/-- § 21 Abs 3 letzter Satz: Abfertigung am letzten Tag der acht Wochen wahrt die Frist (Einlangen Montag, 1. 6. 2026, Ende Montag, 27. 7. 2026), am Tag danach nicht. -/
theorem ooelufteg_acht_wochen_grenze :
    untersagungRechtzeitig ⟨2026, 6, 1⟩ .achtWochen ⟨2026, 7, 27⟩ = some .ja ∧
    untersagungRechtzeitig ⟨2026, 6, 1⟩ .achtWochen ⟨2026, 7, 28⟩ = some .nein ∧
    untersagungRechtzeitig ⟨2026, 6, 1⟩ .dreiMonate ⟨2026, 9, 1⟩ = some .ja ∧
    untersagungRechtzeitig ⟨2026, 6, 1⟩ .dreiMonate ⟨2026, 9, 2⟩ = some .nein ∧
    untersagungRechtzeitig ⟨2026, 6, 1⟩ .ueberschneidung ⟨2026, 8, 3⟩ = some .offen := by
  decide +kernel

/-- § 21 Abs 5: Darf mit der Ausführung begonnen werden? `mitteilungAm`: Tag, an dem die Behörde schriftlich mitgeteilt hat, nicht zu untersagen; sie zählt nur, wenn das „vor Ablauf der genannten Frist“ geschah, bei unvollständiger oder zweifelhafter Anzeige ist das offen. `untersagt`: Tag der Abfertigung eines Untersagungsbescheids (`none`: kein Bescheid). `vollstaendig`: die Anzeige war vollständig (nur dann läuft die Frist). Ohne wirksame Mitteilung darf erst begonnen werden, wenn die Frist am Tag `heute` abgelaufen ist; ein rechtzeitiger Untersagungsbescheid steht immer entgegen. -/
def darfBeginnen (einlangen heute : Datum) (f : Untersagungsfrist) (mitteilungAm : Option Datum)
    (untersagt : Option Datum) (vollstaendig : Wertung) : Option Wertung :=
  if Datum.lt einlangen fassung21 then none
  else
    (untersagungRechtzeitig einlangen f heute).bind fun amTag =>
      (match untersagt with
        | none => some Wertung.nein
        | some d => untersagungRechtzeitig einlangen f d).bind fun verboten =>
      (match mitteilungAm with
        | none => some Wertung.nein
        | some m =>
          if Datum.lt heute m then some .nein
          else (untersagungRechtzeitig einlangen f m).map fun w =>
            match vollstaendig with
            | .ja => w
            | _ => .offen).map fun mitgeteilt =>
      Wertung.und (Wertung.nicht verboten)
        (Wertung.oder mitgeteilt (Wertung.und vollstaendig (Wertung.nicht amTag)))

/-- § 21 Abs 3 und 5: Ist die Anzeige nicht vollständig, läuft die Frist nicht, also darf auch nach acht Wochen nicht begonnen werden. Die schriftliche Mitteilung erlaubt den Beginn nur, wenn sie innerhalb der Frist erging. Ein rechtzeitiger Untersagungsbescheid steht auch dann entgegen, ein verspäteter nicht. -/
theorem beginn_unvollstaendig :
    darfBeginnen ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ .achtWochen none none .nein = some .nein ∧
    darfBeginnen ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ .achtWochen none none .ja = some .ja ∧
    darfBeginnen ⟨2026, 6, 1⟩ ⟨2026, 7, 27⟩ .achtWochen none none .ja = some .nein ∧
    darfBeginnen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ .achtWochen (some ⟨2026, 6, 2⟩) none .ja = some .ja ∧
    darfBeginnen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ .achtWochen (some ⟨2026, 6, 2⟩) none .offen = some .offen ∧
    darfBeginnen ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ .achtWochen (some ⟨2026, 8, 10⟩) (some ⟨2026, 7, 27⟩) .ja = some .nein ∧
    darfBeginnen ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ .achtWochen none (some ⟨2026, 7, 27⟩) .ja = some .nein ∧
    darfBeginnen ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ .achtWochen none (some ⟨2026, 7, 28⟩) .ja = some .ja ∧
    darfBeginnen ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ .achtWochen none (some ⟨2026, 7, 28⟩) .nein = some .nein ∧
    darfBeginnen ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ .achtWochen none (some ⟨2026, 7, 28⟩) .ja = some .nein := by
  decide +kernel

/-- § 24 Abs 1: Die Auflassung ist vor der Ausführung anzuzeigen, wenn die Anlage bewilligungs- oder anzeigepflichtig war. -/
def auflassungAnzeigen (bewilligungspflichtig anzeigepflichtig : Bool) : Bool :=
  bewilligungspflichtig || anzeigepflichtig

/-- § 24 Abs 4: Bei bewilligungspflichtigen Feuerungsanlagen für gasförmige Brennstoffe ist die Auflassung zusätzlich dem Bürgermeister bzw. Magistrat zu melden. -/
def meldungBuergermeister (bewilligungspflichtig gas : Bool) : Bool :=
  bewilligungspflichtig && gas

/-- § 24 Abs 1 und 4: Anzeige auch ohne Gasbezug; die Meldung an den Bürgermeister nur bei bewilligungspflichtigen Gasanlagen. -/
theorem ooelufteg_auflassung_beispiele :
    auflassungAnzeigen false true = true ∧ auflassungAnzeigen false false = false ∧
    meldungBuergermeister true false = false ∧ meldungBuergermeister false true = false ∧
    meldungBuergermeister true true = true := by
  decide

/-- Stand des nachträglichen Antrags (bei anzeigepflichtigen Anlagen: der Anzeige) nach § 29. -/
inductive Antragsstand where
  | keinerInDerFrist
  | anhaengig
  | erledigtOhneBewilligung
  | bewilligt
  deriving DecidableEq, Repr

/-- § 29 Abs 2: Ist der Beseitigungsauftrag vollstreckbar? `keinerInDerFrist` heißt: die gesetzte Frist ist abgelaufen, ohne dass ein Antrag gestellt wurde. `erledigtOhneBewilligung`: der Antrag wurde zurückgezogen, zurückgewiesen oder abgewiesen. Dann die gesetzte Beseitigungsfrist erst, der Auftrag wird also mit dieser Maßgabe vollstreckbar; diese Frist ist nicht modelliert. -/
def beseitigungsauftragVollstreckbar : Antragsstand → Bool
  | .keinerInDerFrist => true
  | .anhaengig => false
  | .erledigtOhneBewilligung => true
  | .bewilligt => false

/-- § 29 Abs 2: Während des Verfahrens und nach Bewilligung ruht der Auftrag. -/
theorem ooelufteg_vollstreckbar_beispiele :
    beseitigungsauftragVollstreckbar .anhaengig = false ∧
    beseitigungsauftragVollstreckbar .bewilligt = false ∧
    beseitigungsauftragVollstreckbar .keinerInDerFrist = true ∧
    beseitigungsauftragVollstreckbar .erledigtOhneBewilligung = true := by
  decide

end AustrianLawLean.OoeLuftEG.Verfahren
