import AustrianLawLean.BPraesWG.Briefwahl

/-!
# Europawahl: Wahlbehörden, Entschädigungen, Wahlbeobachter, Wahlkosten (§§ 4 bis 9a, 85 EuWO)

Fassung: RIS, geltende Fassungen am 25. Dezember 2026 (Europawahlordnung – EuWO, BGBl. Nr. 117/1996,
Gesetzesnummer 10001436): § 4 (`NOR40250900`), § 5 (`NOR40250901`), § 6 (`NOR40116091`), § 7 (`NOR40250902`),
§ 8 (`NOR12015662`), § 9 (`NOR40250903`), § 9a (`NOR40250904`), § 84 (`NOR40137016`), § 85 (`NOR40250948`). Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 5 Abs 4: „Die Bundeswahlbehörde kann auch eine Überschreitung der in den §§ 27, 35, 47 und 85 festgesetzten Termine
für zulässig erklären, falls deren Einhaltung infolge von Störungen des Verkehrs oder aus sonstigen unabweislichen
Gründen nicht möglich ist.“ Die Fristen in `AustrianLawLean.EuWO.Wahlkarte` (§ 27) sind daher die gesetzlichen
Termine ohne eine solche Verfügung.

§ 7 Abs 1: „Die Wahlbehörden, ausgenommen die Sprengelwahlbehörden sowie die besonderen Wahlbehörden, sind
beschlussfähig, wenn der Vorsitzende oder sein Stellvertreter und wenigstens die Hälfte der gemäß § 15 NRWO für die
jeweilige Wahlbehörde bestellten Beisitzer anwesend sind.“ Sprengelwahlbehörden und besondere Wahlbehörden: „der
Vorsitzende oder sein Stellvertreter und wenigstens zwei Beisitzer“. Abs 2: „Der Vorsitzende stimmt nicht mit. Bei
Stimmengleichheit gilt jedoch die Anschauung als zum Beschluß erhoben, der er beitritt.“

§ 9 Abs 1 Z 1 bis 4: 33, 66, 100 und 50 Euro. Abs 2: Die Sätze ändern sich „beginnend mit dem 1. Jänner 2025,
jährlich in dem Maß“ der Veränderung des VPI 2020 gegenüber der Indexzahl für Jänner 2024, wobei Änderungen nicht
berücksichtigt werden, „als sie zehn Prozent“ dieser Indexzahl „nicht übersteigen“. § 85 Abs 1: Pauschalentschädigung
„in der Höhe von 2,00 Euro pro Wahlberechtigten“; Abs 2 passt sie nach derselben Regel an.

## Geltungsbeginn

§§ 4, 5 Abs 2, 7 Abs 1 und 3, 9, 9a Abs 4 Z 2 und 85 Abs 1 und 2 gelten in der Fassung des Wahlrechtsänderungsgesetzes 2023 seit 1. Jänner 2024
(§ 91 Abs 17). Alle Funktionen mit Wahltag liefern für frühere Wahltage `none`; die früheren Fassungen sind nicht
modelliert. Funktionen ohne Wahltag geben die geltende Fassung wieder und sind nur für Wahltage ab 2024 gedacht.

## Lesarten

* § 7 Abs 1: „wenigstens die Hälfte“ ist bei ungerader Zahl die aufgerundete Hälfte (bei 9 Beisitzern 5).
* § 9 Abs 1: Die Beträge werden je Mitglied als Satz für die „in vollem Umfang ausgeübte Tätigkeit“ gegeben. Ob der
  Satz je Tag oder einmal für alle drei Tage gebührt, sagt der Text nicht; das Modell rechnet keine Tage zusammen.
  Die Öffnungsdauer bestimmt nach Z 1 bis 3 den Satz; bei genau drei bzw. sechs Stunden gilt der niedrigere
  („bis zu“).
* § 9 Abs 2 und § 85 Abs 2: Die Funktion rechnet die Anpassung aus zwei Indexzahlen. Welche Beträge tatsächlich im
  Bundesgesetzblatt kundgemacht sind, ist damit nicht gesagt; nach einer Kundmachung gilt diese. „Auf einen ganzen
  Eurocent-Betrag“ wird kaufmännisch gerundet.
* § 9 Abs 4: „bis drei Monate nach dem Wahltag“ endet nach § 32 Abs 2 AVG an dem Tag des dritten Monats, der dem
  Wahltag entspricht (*Lesart*: Antrag im Verwaltungsverfahren; § 902 Abs 2 ABGB gäbe denselben Tag). § 84 Abs 1 EuWO schiebt ein Ende an Samstag, Sonntag oder Feiertag nicht hinaus: Die Behörden
  haben vorzusorgen, dass die Handlung sie auch dann erreicht.

* § 84 Abs 2: „Die Tage des Postlaufes werden in die Frist eingerechnet.“ Ein `tag` bei einer Frist ist der Tag des
  Einlangens.

## Befunde

* § 9a Abs 8 spricht von der „gemäß Abs. 2 erteilte Akkreditierung“. Abs 2 regelt die Rechtsstellung nach dem
  OSZE-Gesetz; akkreditiert wird nach Abs 3. Das spricht für einen Verweisfehler; die Materialien sind nicht gelesen.

## Rechtsprechung

Zu §§ 5, 7 und 9 EuWO ergab die Abfrage der Rechtssätze beim VfGH und VwGH (Stand 25. Dezember 2026) keinen Treffer
(`ris.py judikatur "EuWO §7"` und `"EuWO §9"`).

## Nicht modelliert

* Wer den Wahlbehörden nach der NRWO angehört (§ 4), die Zuweisung von Hilfskräften (§ 5 Abs 2).
* § 7 AVG beim Feststellungsantrag (§ 9 Abs 4) und das Beschwerdeverfahren; wer den Aufwand trägt (§ 9 Abs 5).
* Die Rechtsstellung der Wahlbeobachter nach dem OSZE-Gesetz (§ 9a Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 9a, 85 EuWO | `wahlbehoerde_beschlussfaehig_grenzen`, `beschluss_gleichstand`, `anpassung_grenze`

namespace AustrianLawLean.EuWO.Wahlbehoerden

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BPraesWG.Briefwahl (inkrafttreten)

/-! ## Aufsicht und Termine (§ 5 Abs 3 und 4) -/

/-- § 5 Abs 3: Darf die Bundeswahlbehörde eine Entscheidung einer nachgeordneten Wahlbehörde aufheben oder abändern?
    Rechtswidrige darf sie („insbesondere“): `ja`. Für andere sagt der Text nichts Abschließendes: `offen`.
    Entscheidungen im Berichtigungs- und Beschwerdeverfahren gegen die Wählerverzeichnisse können „nicht abgeändert
    werden“: Abändern `nein`; ob auch das Aufheben (`aufheben`) ausgeschlossen ist, sagt der Satz nicht: `offen`.
    @key 10001436/p5/abs3
    @nicht-modelliert 10001436/p4: Wer den Wahlbehörden angehört, regelt die NRWO.
    @nicht-modelliert 10001436/p5/abs1: Zuständigkeit für Durchführung und Leitung, ohne eigene Bedingung.
    @nicht-modelliert 10001436/p5/abs2: Zuweisung von Hilfskräften und Kostentragung. -/
def aufhebungMoeglich (wahltag : Nat) (aufheben rechtswidrig berichtigungOderBeschwerde : Bool) : Option Wertung :=
  if wahltag < inkrafttreten then none
  else if berichtigungOderBeschwerde then some (if aufheben then .offen else .nein)
  else if rechtswidrig then some .ja
  else some .offen

/-- § 5 Abs 4: Darf die Bundeswahlbehörde die Überschreitung eines Termins des `paragraf`en für zulässig erklären?
    Nur für die §§ 27, 35, 47 und 85 und nur, wenn die Einhaltung aus unabweislichen Gründen nicht möglich ist.
    `ja` heißt: darf erklären, nicht muss.
    @key 10001436/p5/abs4/satz1
    @nicht-modelliert 10001436/p5/abs4/satz2: Schranke zugunsten anderer Termine; ob eine Verfügung sie beeinträchtigt, ist Frage des Einzelfalls. -/
def terminUeberschreitung (wahltag paragraf : Nat) (unabweislich : Wertung) : Option Wertung :=
  if wahltag < inkrafttreten then none
  else if paragraf = 27 ∨ paragraf = 35 ∨ paragraf = 47 ∨ paragraf = 85 then some unabweislich
  else some .nein

theorem termin_nur_vier (w p : Nat) (h : inkrafttreten ≤ w) (u : Wertung)
    (hp : terminUeberschreitung w p u = some .ja) : p = 27 ∨ p = 35 ∨ p = 47 ∨ p = 85 := by
  have h' : ¬ w < inkrafttreten := by omega
  unfold terminUeberschreitung at hp
  simp only [h', ite_false] at hp
  split at hp
  · assumption
  · cases hp

example : terminUeberschreitung (AVG.Fristen.tagNr 2029 6 10) 27 .ja = some .ja ∧
    terminUeberschreitung (AVG.Fristen.tagNr 2029 6 10) 46 .ja = some .nein ∧
    terminUeberschreitung (AVG.Fristen.tagNr 2029 6 10) 85 .offen = some .offen ∧
    terminUeberschreitung (AVG.Fristen.tagNr 2019 5 26) 27 .ja = none := by decide

example : aufhebungMoeglich (AVG.Fristen.tagNr 2029 6 10) true true false = some .ja ∧
    aufhebungMoeglich (AVG.Fristen.tagNr 2029 6 10) false true true = some .nein ∧
    aufhebungMoeglich (AVG.Fristen.tagNr 2029 6 10) true true true = some .offen ∧
    aufhebungMoeglich (AVG.Fristen.tagNr 2029 6 10) true false false = some .offen := by decide

/-! ## Vertrauenspersonen (§ 6 Abs 2 und 3) -/

/-- In welche Wahlbehörde entsendet werden soll. -/
inductive Ebene where
  | sprengel | gemeinde | bezirk | land | bund
  deriving DecidableEq, Repr

/-- § 6 Abs 2: Höchstzahl der zusätzlichen Vertrauenspersonen, die eine Partei bis zum zehnten Tag nach dem
    Stichtag (`tag`, `stichtag` als Tageszahlen) in eine Behörde entsenden kann: zwei in die Bundes- und
    Landeswahlbehörden, wenn sie sich an der Wahlwerbung beteiligen will und dort weder durch Mitglieder noch
    Vertrauenspersonen vertreten ist, sonst keine. Die schon nach § 15 Abs 4 NRWO entsendeten (Abs 1) sind in der
    Zahl nicht enthalten; wer durch sie vertreten ist, setzt `vertreten`.
    @key 10001436/p6/abs2
    @nicht-modelliert 10001436/p6/abs1: Fortgeltung der Entsendung nach § 15 Abs 4 NRWO. -/
def zusaetzlicheVertrauenspersonen (wahltag stichtag tag : Nat) (ebene : Ebene)
    (willWerben vertreten : Bool) : Option Nat :=
  if wahltag < inkrafttreten then none
  else if (ebene = .bund ∨ ebene = .land) ∧ willWerben ∧ !vertreten ∧ tag ≤ stichtag + 10 then some 2
  else some 0

/-- § 6 Abs 3: Verlieren die nach Abs 2 entsendeten Vertrauenspersonen das Teilnahmerecht?
    @key 10001436/p6/abs3 -/
def verliertTeilnahme (vorschlagEingebracht vorschlagVeroeffentlicht : Bool) : Bool :=
  !vorschlagEingebracht || !vorschlagVeroeffentlicht

theorem vertrauenspersonen_grenze (w s : Nat) (h : inkrafttreten ≤ w) :
    zusaetzlicheVertrauenspersonen w s (s + 10) .bund true false = some 2 ∧
    zusaetzlicheVertrauenspersonen w s (s + 11) .bund true false = some 0 ∧
    zusaetzlicheVertrauenspersonen w s s .bezirk true false = some 0 ∧
    zusaetzlicheVertrauenspersonen w s s .land true true = some 0 := by
  have h' : ¬ w < inkrafttreten := by omega
  have h1 : ¬ s + 11 ≤ s + 10 := by omega
  simp [zusaetzlicheVertrauenspersonen, h', h1]

example : zusaetzlicheVertrauenspersonen (AVG.Fristen.tagNr 2029 6 10) 100 110 .bund true false = some 2 ∧
    verliertTeilnahme true false = true ∧ verliertTeilnahme true true = false := by decide

/-! ## Beschlussfähigkeit und Beschlüsse (§ 7) -/

/-- Art der Wahlbehörde nach § 7 Abs 1. -/
inductive Art where
  /-- Sprengelwahlbehörde oder besondere Wahlbehörde. -/
  | sprengelOderBesondere
  /-- Gemeinde-, Bezirks-, Landes- oder Bundeswahlbehörde. -/
  | uebrige
  deriving DecidableEq, Repr

/-- § 7 Abs 1: Beschlussfähig? `vorsitz` ist die Anwesenheit des Vorsitzenden oder seines Stellvertreters,
    `bestellt` die Zahl der nach § 15 NRWO bestellten Beisitzer, `anwesend` die der mitzählenden Anwesenden
    (Ersatzbeisitzer nur nach Abs 3, siehe `ersatzZaehlt`, also nie mehr als `bestellt`; sonst `none`).
    @key 10001436/p7/abs1 -/
def beschlussfaehig (wahltag : Nat) (art : Art) (vorsitz : Bool) (bestellt anwesend : Nat) : Option Bool :=
  if wahltag < inkrafttreten ∨ bestellt = 0 ∨ bestellt < anwesend then none
  else some (vorsitz && match art with
    | .sprengelOderBesondere => decide (2 ≤ anwesend)
    | .uebrige => decide (bestellt ≤ 2 * anwesend))

/-- Die Grenzen beidseitig: bei Sprengel- und besonderen Wahlbehörden zwei Beisitzer, bei den übrigen die Hälfte
    (bei neun bestellten fünf, bei acht vier). -/
theorem wahlbehoerde_beschlussfaehig_grenzen (w : Nat) (h : inkrafttreten ≤ w) :
    beschlussfaehig w .sprengelOderBesondere true 9 2 = some true ∧
    beschlussfaehig w .sprengelOderBesondere true 9 1 = some false ∧
    beschlussfaehig w .uebrige true 9 5 = some true ∧ beschlussfaehig w .uebrige true 9 4 = some false ∧
    beschlussfaehig w .uebrige true 8 4 = some true ∧ beschlussfaehig w .uebrige true 8 3 = some false ∧
    beschlussfaehig w .uebrige true 9 10 = none ∧
    (∀ a b n, 0 < b → n ≤ b → beschlussfaehig w a false b n = some false) := by
  have h' : ¬ w < inkrafttreten := by omega
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, fun a b n hb hn => ?_⟩
  all_goals (try have hb0 : b ≠ 0 := Nat.ne_of_gt hb) <;> (try have hnb : ¬ b < n := Nat.not_lt.mpr hn) <;>
    simp [beschlussfaehig, *]

example : beschlussfaehig (AVG.Fristen.tagNr 2029 6 10) .uebrige true 9 5 = some true := by decide

/-- § 7 Abs 3: Zählt ein Ersatzbeisitzer? Nur, wenn er für einen Beisitzer derselben Partei tätig wird, der
    verhindert ist.
    @key 10001436/p7/abs3 -/
def ersatzZaehlt (vonDerselbenPartei beisitzerVerhindert : Bool) : Bool :=
  vonDerselbenPartei && beisitzerVerhindert

example : ersatzZaehlt true true = true ∧ ersatzZaehlt false true = false ∧ ersatzZaehlt true false = false := by
  decide

/-- § 7 Abs 2: Kommt der Antrag durch? `ja` und `nein` sind die Stimmen der Beisitzer, `vorsitzDafuer` die Seite,
    der der Vorsitzende bei Gleichstand beitritt.
    @key 10001436/p7/abs2 -/
def angenommen (ja nein : Nat) (vorsitzDafuer : Bool) : Bool :=
  decide (nein < ja) || (ja == nein && vorsitzDafuer)

/-- Nur bei Gleichstand kommt es auf den Vorsitzenden an. -/
theorem beschluss_gleichstand (j n : Nat) : angenommen j n true ≠ angenommen j n false ↔ j = n := by
  unfold angenommen
  by_cases h : j = n
  · subst h; simp
  · have : (j == n) = false := by simpa using h
    simp [this, h]

example : angenommen 3 3 true = true ∧ angenommen 3 3 false = false ∧ angenommen 4 3 false = true ∧
    angenommen 3 4 true = false := by decide

/-! ## Selbstständiges Handeln des Wahlleiters (§ 8) -/

/-- Weshalb der Wahlleiter allein handeln will. -/
structure Lage where
  /-- Die Behörde tritt trotz ordnungsgemäßer Einberufung nicht beschlussfähig zusammen oder wird es während der
      Amtshandlung nicht mehr (Abs 1). -/
  beschlussunfaehig : Bool
  /-- Die Dringlichkeit lässt keinen Aufschub zu (Abs 1; Abs 3: unaufschiebbar). -/
  unaufschiebbar : Wertung
  /-- Die Behörde kann überhaupt nicht zusammentreten, weil von keiner Partei Vorschläge nach § 14 NRWO
      eingebracht wurden (Abs 2). -/
  keineVorschlaege : Bool
  /-- Die Behörde hat ihn zu dieser Amtshandlung ausdrücklich ermächtigt (Abs 3). -/
  ermaechtigt : Bool

/-- § 8: Darf oder muss der Wahlleiter die Amtshandlung selbst vornehmen? Abs 1 verlangt Beschlussunfähigkeit und
    Unaufschiebbarkeit, Abs 2 allein das Fehlen der Vorschläge („Das gleiche gilt für alle Amtshandlungen“), Abs 3
    die Ermächtigung und Unaufschiebbarkeit. Die Fälle des § 32 (Abs 3) sind nicht erfasst. `Wertung`, weil die
    Dringlichkeit eine Frage des Einzelfalls ist.
    @key 10001436/p8/abs1/satz1
    @key 10001436/p8/abs2
    @key 10001436/p8/abs3
    @nicht-modelliert 10001436/p8/abs1/satz2: Heranziehung von Vertrauensleuten „nach Möglichkeit“, Verfahrenspflicht
      ohne Maß. -/
def wahlleiterAllein (l : Lage) : Wertung :=
  if l.keineVorschlaege then .ja
  else if l.beschlussunfaehig || l.ermaechtigt then l.unaufschiebbar
  else .nein

/-- Ohne Beschlussunfähigkeit, Ermächtigung und fehlende Vorschläge handelt der Wahlleiter nach § 8 nicht allein
    (die Fälle des § 32, die Abs 3 ausnimmt, sind nicht erfasst). -/
theorem ohne_grund_nie (u : Wertung) : wahlleiterAllein ⟨false, u, false, false⟩ = .nein := by
  cases u <;> rfl

example : wahlleiterAllein ⟨true, .ja, false, false⟩ = .ja ∧ wahlleiterAllein ⟨true, .nein, false, false⟩ = .nein ∧
    wahlleiterAllein ⟨false, .offen, false, true⟩ = .offen ∧ wahlleiterAllein ⟨false, .nein, true, false⟩ = .ja := by
  decide

/-! ## Entschädigungen (§ 9) -/

/-- Wo das Mitglied tätig ist. Dauern in Minuten. -/
inductive Taetigkeit where
  /-- Örtliche Wahlbehörde; `offen` ist die Öffnungsdauer des Wahllokals. -/
  | oertlich (offen : Nat)
  /-- Besondere Wahlbehörde; `dauer` ist die Dauer der Tätigkeit. -/
  | besondere (dauer : Nat)
  /-- Bezirkswahlbehörde, die Briefwahlkarten auswertet; `dauer` der Auswertung. -/
  | bezirk (dauer : Nat)
  deriving DecidableEq, Repr

/-- Satz nach der Dauer (§ 9 Abs 1 Z 1 bis 3) in Cent. -/
def satzNachDauer (minuten : Nat) : Nat :=
  if minuten ≤ 180 then 3300 else if minuten ≤ 360 then 6600 else 10000

/-- § 9 Abs 1: Grundbetrag der Entschädigung in Cent, ohne die Anpassung nach Abs 2. `vollerUmfang` ist die „in
    vollem Umfang ausgeübte Tätigkeit“; ohne sie ordnet Abs 1 keinen Anspruch an (`none`, nicht 0). `tagNachWahl`
    zählt ab dem Wahltag (0); Abs 1 nennt nur den Wahltag sowie den ersten und vierten Tag danach, für andere Tage
    `none`. Bei der
    Bezirkswahlbehörde gibt es den Satz erst bei mehr als zwei Stunden Auswertung (Z 4); darunter ebenfalls `none`.
    Abs 6: Für Vertrauenspersonen sinngemäß.
    @key 10001436/p9/abs1
    @key 10001436/p9/abs6
    @nicht-modelliert 10001436/p9/abs5: Kostentragung. -/
def entschaedigung (wahltag : Nat) (t : Taetigkeit) (tagNachWahl : Nat) (vollerUmfang : Bool) : Option Nat :=
  if wahltag < inkrafttreten ∨ !vollerUmfang ∨ ¬ (tagNachWahl = 0 ∨ tagNachWahl = 1 ∨ tagNachWahl = 4) then none
  else match t with
    | .oertlich m => some (satzNachDauer m)
    | .besondere m => some (satzNachDauer m)
    | .bezirk m => if 120 < m then some 5000 else none

theorem wahlentschaedigung_grenzen (w : Nat) (h : inkrafttreten ≤ w) :
    entschaedigung w (.oertlich 180) 0 true = some 3300 ∧ entschaedigung w (.oertlich 181) 0 true = some 6600 ∧
    entschaedigung w (.besondere 360) 0 true = some 6600 ∧ entschaedigung w (.besondere 361) 0 true = some 10000 ∧
    entschaedigung w (.bezirk 120) 0 true = none ∧ entschaedigung w (.bezirk 121) 4 true = some 5000 ∧
    entschaedigung w (.oertlich 180) 2 true = none ∧ (∀ t n, entschaedigung w t n false = none) := by
  have h' : ¬ w < inkrafttreten := by omega
  simp [entschaedigung, satzNachDauer, h']

/-- Längere Öffnung gibt nie weniger. -/
theorem entschaedigungssatz_monoton (a b : Nat) (h : a ≤ b) : satzNachDauer a ≤ satzNachDauer b := by
  unfold satzNachDauer
  repeat' split
  all_goals omega

example : entschaedigung (AVG.Fristen.tagNr 2029 6 10) (.oertlich 600) 1 true = some 10000 ∧
    satzNachDauer 100 ≤ satzNachDauer 400 := by decide

/-- § 9 Abs 2 und § 85 Abs 2: Der Satz (Cent) nach der Veränderung der Indexzahl. `basis` ist die Indexzahl für
    Jänner 2024 (oder die zuletzt herangezogene), `neu` die verlautbarte; beide in derselben Einheit (etwa
    Zehntelpunkten). Bis einschließlich 10 % Veränderung bleibt der Satz; darüber wird er im selben Verhältnis
    erhöht oder vermindert und auf ganze Cent gerundet (*Lesart*: kaufmännisch).
    @key 10001436/p9/abs2
    @key 10001436/p85/abs2 -/
def angepasst (betrag basis neu : Nat) : Option Nat :=
  if basis = 0 then none
  else if 10 * neu ≤ 11 * basis ∧ 9 * basis ≤ 10 * neu then some betrag
  else some ((2 * betrag * neu + basis) / (2 * basis))

/-- Genau 10 % nach oben oder unten ändern nichts, ein Punkt mehr ändert den Satz. -/
theorem anpassung_grenze :
    angepasst 3300 1000 1100 = some 3300 ∧ angepasst 3300 1000 1101 = some 3633 ∧
    angepasst 3300 1000 900 = some 3300 ∧ angepasst 3300 1000 899 = some 2967 ∧
    angepasst 200 1000 1101 = some 220 ∧ angepasst 3300 0 100 = none := by decide

theorem anpassung_unveraendert (b i : Nat) (h : 0 < i) : angepasst b i i = some b := by
  have h0 : i ≠ 0 := by omega
  have h1 : 10 * i ≤ 11 * i ∧ 9 * i ≤ 10 * i := by omega
  simp [angepasst, h0, h1]

example : angepasst 6600 1000 1000 = some 6600 := by decide

/-- § 9 Abs 3: Letzter Tag, an dem die Auszahlung zu veranlassen ist: sechs Wochen nach dem Wahltag. Das Ende
    verschiebt sich nicht (§ 84 Abs 1).
    @key 10001436/p9/abs3/satz1
    @nicht-modelliert 10001436/p9/abs3/satz2: Zuständige Behörde. -/
def auszahlungBis (wahltag : Nat) : Option Nat :=
  if wahltag < inkrafttreten then none else some (wahltag + 42)

/-- § 9 Abs 4: Ist der Feststellungsantrag am Tag `tag` rechtzeitig? Bis drei Monate nach dem Wahltag.
    @key 10001436/p9/abs4/satz1
    @key 10001436/p84/abs1/satz3
    @key 10001436/p84/abs2
    @nicht-modelliert 10001436/p84/abs1/satz1: Sonn- und Feiertage hindern den Fristenlauf nicht; die Rechnung in
      Kalendertagen kennt keine Hemmung.
    @nicht-modelliert 10001436/p84/abs1/satz2: Dasselbe für Samstage und Karfreitag.
    @nicht-modelliert 10001436/p9/abs4/satz2: § 7 AVG (Befangenheit).
    @nicht-modelliert 10001436/p9/abs4/satz3: Zuständigkeit des Landesverwaltungsgerichts. -/
def antragRechtzeitig (wahltag : Grundlagen.Datum) (tag : Nat) : Option Bool :=
  if AVG.Fristen.tagNr wahltag.jahr wahltag.monat wahltag.tag < inkrafttreten then none
  else
    let e := Grundlagen.Datum.plusMonate wahltag 3
    some (tag ≤ AVG.Fristen.tagNr e.jahr e.monat e.tag)

/-- Die Europawahl vom 9. Juni 2024: Auszahlung bis 21. Juli, Antrag bis 9. September. -/
example : auszahlungBis (AVG.Fristen.tagNr 2024 6 9) = some (AVG.Fristen.tagNr 2024 7 21) ∧
    antragRechtzeitig ⟨2024, 6, 9⟩ (AVG.Fristen.tagNr 2024 9 9) = some true ∧
    antragRechtzeitig ⟨2024, 6, 9⟩ (AVG.Fristen.tagNr 2024 9 10) = some false ∧
    antragRechtzeitig ⟨2019, 5, 26⟩ 0 = none := by decide

/-! ## Wahlbeobachter (§ 9a) -/

/-- Wer im Namen der Wahlbeobachtung auftritt. -/
inductive Beobachter where
  | wahlbeobachter
  | begleitperson
  deriving DecidableEq, Repr

/-- Befugnisse nach § 9a Abs 4. -/
inductive Befugnis where
  | sitzungen | wahlvorgang | stimmenzaehlung | niederschriften | waehlerverzeichnisNachFrist
  | einflussnahme
  deriving DecidableEq, Repr

/-- § 9a Abs 4, 5 und 7: Steht die Befugnis der Person selbstständig zu? Begleitpersonen begleiten nur (Abs 5),
    Einflussnahme ist beiden untersagt (Abs 7); ohne Akkreditierung (Abs 3) keine Befugnis.
    @key 10001436/p9a/abs4
    @key 10001436/p9a/abs5
    @key 10001436/p9a/abs7/satz1
    @nicht-modelliert 10001436/p9a/abs1: Einladung der OSZE.
    @nicht-modelliert 10001436/p9a/abs2: Rechtsstellung nach dem OSZE-Gesetz.
    @nicht-modelliert 10001436/p9a/abs3/satz1: Akkreditierung durch das Außenministerium; `akkreditiert` ist Eingabe.
    @nicht-modelliert 10001436/p9a/abs3/satz3: Spätere Übermittlung ist zulässig, ohne Frist.
    @nicht-modelliert 10001436/p9a/abs6: Unterstützungspflicht der Wahlbehörden „im Rahmen ihrer Möglichkeiten“. -/
def darfSelbststaendig (wahltag : Nat) (p : Beobachter) (akkreditiert : Bool) (b : Befugnis) : Option Bool :=
  if wahltag < inkrafttreten then none
  else some (akkreditiert && p == .wahlbeobachter && b != .einflussnahme)

theorem begleitperson_nie (w : Nat) (h : inkrafttreten ≤ w) (a : Bool) (b : Befugnis) :
    darfSelbststaendig w .begleitperson a b = some false := by
  have h' : ¬ w < inkrafttreten := by omega
  have : (Beobachter.begleitperson == Beobachter.wahlbeobachter) = false := by decide
  simp [darfSelbststaendig, h', this]

example : darfSelbststaendig (AVG.Fristen.tagNr 2029 6 10) .wahlbeobachter true .stimmenzaehlung = some true ∧
    darfSelbststaendig (AVG.Fristen.tagNr 2029 6 10) .wahlbeobachter true .einflussnahme = some false ∧
    darfSelbststaendig (AVG.Fristen.tagNr 2029 6 10) .wahlbeobachter false .sitzungen = some false ∧
    darfSelbststaendig (AVG.Fristen.tagNr 2029 6 10) .begleitperson true .sitzungen = some false := by decide

/-- § 9a Abs 3 Satz 2: Die Bundeswahlbehörde übermittelt die Daten „grundsätzlich“ bis zum 23. Tag nach dem
    Stichtag. Liefert den Tag des Regelfalls; spätere Übermittlung bleibt zulässig (Satz 3).
    @key 10001436/p9a/abs3/satz2 -/
def beobachterDatenBis (stichtag : Nat) : Nat := stichtag + 23

example : beobachterDatenBis 100 = 123 := by decide

/-- § 9a Abs 7 Satz 2 und Abs 8: Folgen einer Zuwiderhandlung: Der Wahlleiter kann aus dem Wahllokal weisen, der
    Bundesminister kann die Akkreditierung entziehen. Beides sind Befugnisse („kann“).
    @key 10001436/p9a/abs7/satz2
    @key 10001436/p9a/abs8 -/
def folgenMoeglich (zuwiderhandlung : Bool) : List String :=
  if zuwiderhandlung then ["Verweisung aus dem Wahllokal (Wahlleiter)", "Entzug der Akkreditierung (Bundesminister)"]
  else []

example : (folgenMoeglich true).length = 2 ∧ folgenMoeglich false = [] := by decide

/-! ## Wahlkosten (§ 85) -/

/-- § 85 Abs 1: Der Grundsatz von 2,00 Euro je Wahlberechtigten, in Cent. -/
def pauschalsatzCent : Nat := 200

/-- § 85 Abs 1: Pauschalentschädigung des Bundes an eine Gemeinde in Cent, mit dem Grundsatz von 2,00 Euro. Nach einer
    Anpassung gilt der Satz, der am Wahltag in Geltung war (Abs 3 Satz 3); dafür ist `satz` Eingabe (Cent).
    @key 10001436/p85/abs1/satz2
    @key 10001436/p85/abs3/satz3
    @nicht-modelliert 10001436/p85/abs1/satz1: Grundsatz der Kostentragung durch die Gemeinden. -/
def pauschale (wahltag satz wahlberechtigte : Nat) : Option Nat :=
  if wahltag < inkrafttreten then none else some (satz * wahlberechtigte)

/-- § 85 Abs 3 und 4: Letzter Tag der Anweisung: zwei Jahre nach dem Wahltag (an die Landeshauptleute; für Wien durch
    den Bundesminister für Inneres innerhalb derselben Frist). § 85 ist nach § 5 Abs 4 ein Termin, dessen
    Überschreitung die Bundeswahlbehörde für zulässig erklären kann.
    @key 10001436/p85/abs3/satz1
    @key 10001436/p85/abs4
    @nicht-modelliert 10001436/p85/abs3/satz2: Weiterleitung „unverzüglich“. -/
def anweisungBis (wahltag : Grundlagen.Datum) : Option Grundlagen.Datum :=
  if AVG.Fristen.tagNr wahltag.jahr wahltag.monat wahltag.tag < inkrafttreten then none
  else some (Grundlagen.Datum.plusMonate wahltag 24)

example : pauschale (AVG.Fristen.tagNr 2024 6 9) pauschalsatzCent 5000 = some 1000000 ∧
    anweisungBis ⟨2024, 6, 9⟩ = some ⟨2026, 6, 9⟩ ∧ anweisungBis ⟨2024, 2, 29⟩ = some ⟨2026, 2, 28⟩ ∧
    anweisungBis ⟨2019, 5, 26⟩ = none := by decide

end AustrianLawLean.EuWO.Wahlbehoerden
