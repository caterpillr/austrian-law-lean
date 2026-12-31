import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.TirSBBAV.Ausbildung

/-!
# Tiroler Sozialbetreuungsberufe: Unterbrechung, Einzelprüfungen, Beurteilung, Nachholen und Wiederholen der Ausbildung

Keine Rechtsauskunft. Siehe README.

Fassung: Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung, Gesetzesnummer 20000433 (Tirol), und Tiroler
Sozialbetreuungsberufegesetz, Gesetzesnummer 20000398 (Tirol), RIS, gelesen am 31. Dezember 2026. Modelliert werden
§ 9 (LTI40052312), § 12 Abs 4 (LTI40029163), § 13 (LTI40029164), § 14 (LTI40029165), § 15 (LTI40029166), § 16
(LTI40029167), § 17 (LTI40029168), § 18 (LTI40029169), § 19 (LTI40029170), § 20 (LTI40029171), § 21 (LTI40029172) der
Verordnung sowie § 33 (LTI40026064) des Gesetzes.

§ 16 Abs 1 lit a: „an der Teilnahme von mehr als einem Drittel der vorgeschriebenen Unterrichtsstunden verhindert“.
§ 19 Abs 1 (Ausschnitt): „Die Wiederholungsprüfung ist zum ehestmöglichen Termin, frühestens jedoch nach zwei Wochen
abzulegen.“ § 21 Abs 2: „Die Ausbildung darf höchstens einmal wiederholt werden.“

## Geltungsbeginn

Die Verordnung ist seit 23. Juli 2010 in Kraft (§ 35). §§ 13 bis 21 gelten seither unverändert. § 9 gilt in der Fassung
seit 31. Mai 2025; die Vorfassung (LTI40029160) unterscheidet sich nur in den zitierten Bundesgesetzen. § 33 des Gesetzes
gilt seit 1. Februar 2009 unverändert.
Art II Abs 2 der Novelle LGBl. Nr. 43/2025 (in Kraft seit 31. Mai 2025): Auf damals noch nicht abgeschlossene
Ausbildungen zum Fach-Sozialbetreuer BB ist die Verordnung in der Fassung LGBl. Nr. 107/2019 weiter anzuwenden. Die hier gerechneten Zahlen sind davon nicht berührt. Die datierten Funktionen antworten für Tage vor dem 23. Juli 2010 mit `offen`.
Die Fristen dieser Module sind Fristen innerhalb einer Ausbildung, keine Verfahrensfristen vor einer Behörde; das
COVID-19-Recht des Frühjahrs 2020 über Verfahrensfristen ist darauf nicht angewendet (ob es eine eigene Regel für diese
Ausbildungsfristen gab, ist nicht geprüft).

## Befunde

* **Ein Drittel ist noch nicht zu viel (§ 16 Abs 1 lit a):** Bei 30 Unterrichtsstunden verlangen erst 11 versäumte eine
  Dispensprüfung, 10 nicht (`dispens_drittel_grenze`).
* **Vier Wochen nach dem Tod (§ 20 Abs 1):** Der Text nennt neben dem Wegfall des Verhinderungsgrundes einen zweiten Beginn,
  den Todesfall. Das Modell nimmt den Tag als Eingabe `anker` und rechnet ab ihm.
* **Fällt ein Fristende auf einen arbeitsfreien Tag**, sagt der Text nicht, ob sich die Frist verschiebt. Zwischen dem
  rechnerischen Ende und dem nächsten Werktag antwortet das Modell `offen`; bei der Rückwärtsfrist des § 13 Abs 4 und des
  § 20 Abs 2 zwischen dem vorangehenden Werktag und dem rechnerischen Tag (Lesart).
* **„Möglichst“ ist keine Sperre (§ 13 Abs 1):** Eine Prüfung später als vier Wochen nach Abschluss ist nicht allein
  deshalb unzulässig (`einzelpruefung_spaet_nicht_nein`).

## Rechtsprechung

* Suche im RIS (Stand 29. 12. 2026): zum Titel ‚Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung‘ keine Entscheidung
  in VwGH, LVwG und VfGH. Die Lesarten sind daher unbelegt.

## Nicht modelliert

* § 10, § 11 (fachkompetente Personen, gemeinsamer Unterricht), § 12 Abs 1 bis 3 (Inhalt der Praxis): ohne Zahl.
* § 33 Abs 3 Satz 2 des Gesetzes (die Lehrgangsleitung kann erfolgreich absolvierte Teile anrechnen): Ermessen, nicht gerechnet.
* § 13 Abs 2 und 3 (Form und Protokoll der Einzelprüfung), § 15 Abs 3 und 4 (Aufzeichnungen, Grundlagen der Note).
* § 33 Abs 4 des Gesetzes (Nachholen versäumter Praktikumszeiten, Verlängerung): kein Maß im Text.
* Wer über das Vorliegen eines Grundes entscheidet (§ 9 Abs 3, § 20 Abs 4): Verfahren; die Entscheidung ist Eingabe.

Stellen ohne Modell:

@nicht-modelliert 20000433/p9@LTI40052312/abs1, 20000433/p9@LTI40052312/abs3, 20000433/p9@LTI40052312/abs5: Grundsatz ohne Unterbrechung, Zuständigkeit und Festsetzung des Fortsetzungstermins: ohne Zahl.
@nicht-modelliert 20000433/p12@LTI40029163/abs1, 20000433/p12@LTI40029163/abs2, 20000433/p12@LTI40029163/abs3: Inhalt und Durchführung der Praxis: ohne Zahl.
@nicht-modelliert 20000433/p13@LTI40029164/abs2, 20000433/p13@LTI40029164/abs3: Form der Einzelprüfung und Prüfungsprotokoll.
@nicht-modelliert 20000433/p15@LTI40029166/abs1, 20000433/p15@LTI40029166/abs2, 20000433/p15@LTI40029166/abs3, 20000433/p15@LTI40029166/abs4: Wer beurteilt und worauf die Note beruht.
@nicht-modelliert 20000433/p17@LTI40029168/abs1: laufende Überprüfung und Aufzeichnungen.
@nicht-modelliert 20000433/p20@LTI40029171/abs4: Entscheidung des Leiters nach Anhörung; die Verhinderung ist Eingabe.
@nicht-modelliert 20000398/p33@LTI40026064/abs1, 20000398/p33@LTI40026064/abs4: Teilnahmepflicht dem Grunde nach und Nachholen von Praktikumszeiten: ohne Maß.

-/
-- Modultabelle: §§ 9, 12 Abs 4 bis 21 Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung (Unterbrechung, Prüfungen, Noten, Nachholen, Wiederholen), § 33 TSBBG (Teilnahmepflicht) | `dispens_drittel_grenze`, `einzelpruefung_spaet_nicht_nein`

namespace AustrianLawLean.TirSBBAV

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Inkrafttreten der Verordnung (§ 35, Kundmachung; RIS: in Kraft seit 23. Juli 2010). -/
def inkraftVerordnung : Datum := { jahr := 2010, monat := 7, tag := 23 }

/-- Liegt der Tag in der Geltung der modellierten Fassung? -/
def inKraft (d : Datum) : Bool := Datum.le inkraftVerordnung d

/-- Der Tag `n` Tage vor `d`. -/
def tageVor (d : Datum) (n : Nat) : Datum := if d.jahr < 2000 then d else Datum.ofTag (d.toTag - n)

/-- Rückwärtsfrist ‚spätestens `n` Tage vor `termin`‘: bis zum vorangehenden Werktag `ja`, nach dem rechnerischen
    Tag `nein`, dazwischen `offen` (Lesart, der Text sagt zu arbeitsfreien Tagen nichts). -/
def spaetestensVor (termin : Datum) (n : Nat) (tag : Datum) : Wertung :=
  if !inKraft termin || !inKraft tag then .offen
  else (Fristende.Fristfunktion.rueckwaerts.ende (Fristende.argKalender .offen) (tageVor termin n).toTag).rechtzeitig tag.toTag

/-! ## § 9 Unterbrechung -/

/-- Die Gründe des § 9 Abs 2 lit a bis d. -/
inductive Unterbrechungsgrund where
  | mutterschutz
  | karenz
  | wehrOderZivildienst
  | schwerwiegend
  deriving DecidableEq, Repr

/-- Ob die Dauer der Unterbrechung zulässig ist. Für lit a bis c nennt der Text kein Höchstmaß. Für lit d ist sie
    „höchstens bis zur Dauer eines Jahres möglich“ (Abs 4); ob der Jahrestag des Beginns noch dazugehört, ist offen (Lesart: bei
    inklusiver Zählung der Tage wäre er schon zu viel).
    `beginn` ist der erste, `letzterTag` der letzte Tag der Unterbrechung; liegt das Ende vor dem Beginn, ist nichts
    gerechnet.

    @key 20000433/p9@LTI40052312/abs2, 20000433/p9@LTI40052312/abs4 -/
def unterbrechungDauerZulaessig (grund : Unterbrechungsgrund) (beginn letzterTag : Datum) : Wertung :=
  if !inKraft beginn || Datum.lt letzterTag beginn then .offen
  else match grund with
    | .schwerwiegend =>
      let jahrestag := Datum.plusMonate beginn 12
      if Datum.lt letzterTag jahrestag then .ja else if letzterTag = jahrestag then .offen else .nein
    | _ => .ja

/-- Wie es nach der Unterbrechung weitergeht (§ 9 Abs 6 Satz 1 bis 3). -/
inductive Fortsetzung where
  | imSelbenStand
  | absehenNach33Abs5
  | ausbildungWiederholen
  | offen
  deriving DecidableEq, Repr

/-- Fortsetzung im Stand der Unterbrechung; ist das aus organisatorischen Gründen nicht möglich oder die Wartezeit
    unzumutbar (`hindernis`), gilt § 33 Abs 5 TSBBG, „sofern hierdurch die Erreichung der Ausbildungsziele nicht
    gefährdet wird“; sonst ist zu wiederholen.

    @key 20000433/p9@LTI40052312/abs6/satz1-3 -/
def fortsetzung (hindernis zieleGefaehrdet : Wertung) : Fortsetzung :=
  match hindernis, zieleGefaehrdet with
  | .nein, _ => .imSelbenStand
  | .ja, .ja => .ausbildungWiederholen
  | .ja, .nein => .absehenNach33Abs5
  | _, _ => .offen

/-! ## § 12 Abs 4, § 13 Einzelprüfungen -/

/-- Ein Praktikum darf „frühestens nach Absolvierung von mindestens zwei Monaten theoretischer Ausbildung“
    durchgeführt werden. Gerechnet wird eine ununterbrochene Theorie ab `theorieBeginn`; fehlt der Zieltag im zweiten
    Monat, ist der Klemmtag `offen`.

    @key 20000433/p12@LTI40029163/abs4 -/
def praktikumFruehestens (theorieBeginn praktikumsBeginn : Datum) : Wertung :=
  if !inKraft theorieBeginn then .offen
  else
    let ziel := Datum.plusMonate theorieBeginn 2
    if Datum.lt praktikumsBeginn ziel then .nein
    else if praktikumsBeginn = ziel && ziel.tag != theorieBeginn.tag then .offen
    else .ja

/-- Die Einzelprüfung ist „möglichst innerhalb von vier Wochen“ nach Abschluss des Gegenstandes abzunehmen. Innerhalb
    der vier Wochen ist die Vorgabe erfüllt; später ist sie nach dem Wort „möglichst“ nicht schon verletzt.

    @key 20000433/p13@LTI40029164/abs1 -/
def einzelpruefungZeitnah (abschluss pruefung : Datum) : Wertung :=
  if !inKraft abschluss || Datum.lt pruefung abschluss then .offen
  else if Datum.le pruefung (Datum.plusTage abschluss 28) then .ja else .offen

example : einzelpruefungZeitnah ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ = .offen := by decide

/-- Eine späte Einzelprüfung ist nie `nein`. -/
theorem einzelpruefung_spaet_nicht_nein (a p : Datum) : einzelpruefungZeitnah a p ≠ .nein := by
  unfold einzelpruefungZeitnah
  split
  · simp
  · split <;> simp

/-- Der Termin ist „spätestens zwei Wochen vorher bekannt zu geben“.

    @key 20000433/p13@LTI40029164/abs4 -/
def terminBekanntgabeRechtzeitig (termin bekanntgabe : Datum) : Wertung :=
  if !inKraft bekanntgabe then .offen else spaetestensVor termin 14 bekanntgabe

/-! ## §§ 14 bis 17 Beurteilung -/

/-- Die Noten des § 15 Abs 5. -/
inductive Note where
  | sehrGut
  | gut
  | befriedigend
  | genuegend
  | nichtGenuegend
  deriving DecidableEq, Repr

/-- Beurteilung der Gegenstände ohne Einzelprüfung (§ 15 Abs 6) und der Dispensprüfung (§ 16 Abs 2). -/
inductive Teilnahme where
  | erfolgreich
  | nichtGenuegend
  deriving DecidableEq, Repr

/-- Die vier Stufen eines Praktikums (§ 17 Abs 2). -/
inductive Praktikumsnote where
  | ausgezeichnet
  | gut
  | bestanden
  | nichtBestanden
  deriving DecidableEq, Repr

/-- Bei Wiederholung nach der Unterbrechung: „Positiv absolvierte Einzelprüfungen und Praktika sind durch den Leiter
    des Ausbildungslehrganges anzurechnen“. Die angerechneten Einzelprüfungen und Praktika.

    @key 20000433/p9@LTI40052312/abs6/satz4 -/
def angerechneteLeistungen (noten : List Note) (praktika : List Praktikumsnote) : List Note × List Praktikumsnote :=
  (noten.filter (fun n => match n with
      | .nichtGenuegend => false
      | _ => true),
   praktika.filter (fun n => match n with
      | .nichtBestanden => false
      | _ => true))

/-- „Eine positive Beurteilung ist bei den Noten 1 bis 4 und ‚erfolgreich teilgenommen‘ gegeben“ (§ 15 Abs 7).

    @key 20000433/p15@LTI40029166/abs5, 20000433/p15@LTI40029166/abs7 -/
def Note.positiv : Note → Bool
  | .nichtGenuegend => false
  | _ => true

/-- @key 20000433/p15@LTI40029166/abs6, 20000433/p16@LTI40029167/abs2 -/
def Teilnahme.positiv : Teilnahme → Bool
  | .erfolgreich => true
  | .nichtGenuegend => false

/-- Positiv sind die Stufen lit a bis c.

    @key 20000433/p17@LTI40029168/abs2 -/
def Praktikumsnote.positiv : Praktikumsnote → Bool
  | .nichtBestanden => false
  | _ => true

/-- Die Gegenstände, in denen eine erfolgreiche Teilnahme genügt (§ 14 lit a und b). -/
inductive Gegenstand where
  | persoenlichkeitsbildung
  | lebensSterbeTrauer
  | mitEinzelpruefung
  deriving DecidableEq, Repr

/-- @key 20000433/p14@LTI40029165, 20000433/p13@LTI40029164/abs1 -/
def einzelpruefungNoetig : Gegenstand → Bool
  | .mitEinzelpruefung => true
  | _ => false

/-- Ergebnis zu § 16 Abs 1. -/
inductive Dispens where
  | dispenspruefung
  | keine
  | nichtErfasst
  | offen
  deriving DecidableEq, Repr

/-- Dispensprüfung in den Gegenständen des § 14: mehr als ein Drittel der Stunden an der Teilnahme verhindert (lit a)
    oder trotz Teilnahme „nicht genügend“ (lit b). `verhindert` ist, ob das Versäumte auf einer Verhinderung beruht.
    Unmögliche Stundenzahlen ergeben `offen`.

    @key 20000433/p16@LTI40029167/abs1 -/
def dispensNach16 (g : Gegenstand) (versaeumt gesamt : Nat) (verhindert : Wertung) (beurteilung : Teilnahme) : Dispens :=
  if einzelpruefungNoetig g then .nichtErfasst
  else if gesamt = 0 || gesamt < versaeumt then .offen
  else if beurteilung = .nichtGenuegend then .dispenspruefung
  else if gesamt < 3 * versaeumt then
    match verhindert with
    | .ja => .dispenspruefung
    | _ => .offen
  else .keine

/-- Die Grenze: ein Drittel (10 von 30) ist nicht ‚mehr als ein Drittel‘. -/
theorem dispens_drittel_grenze :
    dispensNach16 .lebensSterbeTrauer 10 30 .ja .erfolgreich = .keine ∧
    dispensNach16 .lebensSterbeTrauer 11 30 .ja .erfolgreich = .dispenspruefung := by decide

/-! ## § 18, § 19 Wiederholen -/

/-- Wiederholung eines Praktikums: nur durch eine andere Lehr- oder Fachkraft beurteilbar (§ 18 Abs 1 Satz 2);
    die neue Beurteilung tritt an die Stelle der alten (Abs 2).

    @key 20000433/p18@LTI40029169/abs1, 20000433/p18@LTI40029169/abs2 -/
def praktikumNachWiederholung (erste zweite : Praktikumsnote) (selbeLehrkraft : Bool) : Option Praktikumsnote :=
  if erste != .nichtBestanden then some erste
  else if selbeLehrkraft then none else some zweite

/-- Jede Einzel- oder Dispensprüfung mit „nicht genügend“ darf während der Ausbildung einmal wiederholt werden.

    @key 20000433/p19@LTI40029170/abs1/satz1 -/
def pruefungWiederholbar (nichtGenuegend : Bool) (bisherigeWiederholungen : Nat) : Bool :=
  nichtGenuegend && bisherigeWiederholungen == 0

/-- „frühestens jedoch nach zwei Wochen“: am 14. Tag offen (ob „nach“ diesen Tag einschließt, sagt der Text nicht).

    @key 20000433/p19@LTI40029170/abs1/satz2 -/
def wiederholungNachZweiWochen (pruefung wiederholung : Datum) : Wertung :=
  if !inKraft pruefung then .offen
  else
    let grenze := Datum.plusTage pruefung 14
    if Datum.lt wiederholung grenze then .nein else if wiederholung = grenze then .offen else .ja

/-- Zusätzliche Teilprüfungen wegen erfolgloser Wiederholung: bei einem oder zwei Gegenständen je eine; bei drei oder
    mehr ist nach § 21 Abs 1 lit a die Ausbildung zu wiederholen (`none`).

    @key 20000433/p19@LTI40029170/abs3 -/
def zusatzpruefungenNach19 (nichtAbgeschlossen : Nat) : Option Nat :=
  if nichtAbgeschlossen ≤ 2 then some nichtAbgeschlossen else none

/-- „Die Note der Wiederholungsprüfung tritt an die Stelle der Note ‚nicht genügend‘“ (§ 19 Abs 2). Ohne
    Wiederholung (`none`) bleibt die erste Note; eine bestandene erste Prüfung wird nicht ersetzt.

    @key 20000433/p19@LTI40029170/abs2 -/
def noteNachWiederholung (erste : Note) (wiederholung : Option Note) : Note :=
  match erste, wiederholung with
  | .nichtGenuegend, some w => w
  | e, _ => e

/-! ## § 20 Nichtantreten -/

/-- Verhinderung nach § 20 Abs 1: Krankheit (lit a) oder ein anderer berücksichtigungswürdiger Grund (lit b,
    „wie insbesondere“ die genannten Fälle).

    @key 20000433/p20@LTI40029171/abs1 -/
def verhinderungAnerkannt (krankheit : Bool) (andererGrund : Wertung) : Wertung :=
  if krankheit then .ja else andererGrund

/-- Folge des Nichtantretens zu einer Einzel-, Dispens-, Nachtrags- oder Wiederholungsprüfung. -/
inductive Nichtantreten where
  | nachholen
  | nichtGenuegend
  | offen
  deriving DecidableEq, Repr

/-- @key 20000433/p20@LTI40029171/abs3 -/
def nichtantretenFolge (verhindert : Wertung) : Nichtantreten :=
  match verhindert with
  | .ja => .nachholen
  | .nein => .nichtGenuegend
  | .offen => .offen

/-- Höchstfrist des Nachholens (zuerst gilt „zum ehestmöglichen Termin“), „spätestens jedoch innerhalb von vier Wochen“ ab `anker` (Wegfall des Grundes oder Todesfall), einmal um
    höchstens vier Wochen (28 Tage) verlängerbar. Eine längere Verlängerung ist nicht vorgesehen (`offen`).

    @key 20000433/p20@LTI40029171/abs1 -/
def nachholungRechtzeitig (anker : Datum) (verlaengerungTage : Nat) (pruefung : Datum) : Wertung :=
  if !inKraft anker || 28 < verlaengerungTage then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage anker (28 + verlaengerungTage)) pruefung

/-- Die Nachtragsprüfung ist „mindestens vier Wochen vor der Fach- oder Diplomprüfung“ abzulegen.

    @key 20000433/p20@LTI40029171/abs2 -/
def nachtragRechtzeitig (hauptpruefung nachtrag : Datum) : Wertung :=
  if !inKraft nachtrag then .offen else spaetestensVor hauptpruefung 28 nachtrag

/-- Wird die Nachtragsprüfung mit „nicht genügend“ oder wegen neuerlicher Verhinderung nicht beurteilt, folgt eine
    zusätzliche Teilprüfung (§ 20 Abs 2 Satz 2). `none` = nicht beurteilt.

    @key 20000433/p20@LTI40029171/abs2 -/
def zusatzpruefungNachNachtrag (ergebnis : Option Note) : Bool :=
  match ergebnis with
  | some n => !n.positiv
  | none => true

/-! ## § 33 TSBBG: Teilnahmepflicht -/

/-- Mehr als 20 v. H. der theoretischen Unterrichtseinheiten versäumt, entschuldigt oder unentschuldigt.

    @key 20000398/p33@LTI40026064/abs2, 20000398/p33@LTI40026064/abs3 -/
def fehlzeitenUeberGrenze (versaeumt gesamt : Nat) : Bool := decide (gesamt < 5 * versaeumt)

/-- Ob das Absehen nach § 33 Abs 5 in Betracht kommt: nur auf Antrag, wenn überwiegend entschuldigt (Abs 2) versäumt
    wurde und das Ausbildungsziel trotzdem erreichbar scheint. Sind die Voraussetzungen erfüllt, bleibt es Ermessen
    („kann“).

    @key 20000398/p33@LTI40026064/abs5 -/
def nachsichtMoeglich (antrag : Bool) (versaeumt entschuldigt : Nat) (zielErreichbar : Wertung) : Wertung :=
  if !antrag || decide (2 * entschuldigt ≤ versaeumt) then .nein
  else match zielErreichbar with
    | .nein => .nein
    | _ => .offen

/-! ## § 21 Wiederholen der Ausbildung -/

/-- Die Tatsachen zu § 21 Abs 1 lit a bis f. `abgesehen` ist die Entscheidung des Leiters nach § 33 Abs 5 TSBBG. -/
structure Ausbildungsstand where
  /-- Gegenstände mit „nicht genügend“ nach Ausschöpfen der Wiederholung (§ 19 Abs 1). -/
  nachWiederholungNg : Nat
  /-- Gegenstände, die nach der Nachtragsprüfung (§ 20 Abs 2) „nicht genügend“ oder nicht beurteilt sind. -/
  nachNachtragNg : Nat
  /-- Praktika mit „nicht bestanden“; ob ein später bestandenes (§ 18 Abs 2) noch zählt, sagt der Text nicht. -/
  praktikaNichtBestanden : Nat
  /-- Ein wiederholtes Praktikum ist wieder „nicht bestanden“. -/
  wiederholtesNichtBestanden : Bool
  /-- Das Fachprojekt ist auch nach den Wiederholungen „nicht bestanden“. -/
  fachprojektEndgueltig : Bool
  versaeumteUE : Nat
  gesamtUE : Nat
  abgesehen : Wertung
  /-- Wie oft die Ausbildung schon wiederholt wurde. -/
  bisherWiederholt : Nat

/-- Die Gründe lit a bis e (ohne Fehlzeiten).

    @key 20000433/p21@LTI40029172/abs1/lita, 20000433/p21@LTI40029172/abs1/litb, 20000433/p21@LTI40029172/abs1/litc, 20000433/p21@LTI40029172/abs1/litd, 20000433/p21@LTI40029172/abs1/lite -/
def grundNachLitAbisE (s : Ausbildungsstand) : Bool :=
  decide (3 ≤ s.nachWiederholungNg) || decide (3 < s.nachNachtragNg) || decide (2 ≤ s.praktikaNichtBestanden) ||
    s.wiederholtesNichtBestanden || s.fachprojektEndgueltig

/-- Grund nach lit f: mehr als 20 v. H. Fehlzeiten, „sofern der Leiter ... nicht“ davon absieht.

    @key 20000433/p21@LTI40029172/abs1/litf -/
def grundNachLitF (s : Ausbildungsstand) : Wertung :=
  if s.gesamtUE = 0 || s.gesamtUE < s.versaeumteUE then .offen
  else if fehlzeitenUeberGrenze s.versaeumteUE s.gesamtUE then s.abgesehen.nicht else .nein

/-- Ergebnis zu § 21. -/
inductive Wiederholung where
  | keinGrund
  | wiederholen
  | keineWiederholungMehr
  | offen
  deriving DecidableEq, Repr

/-- @key 20000433/p21@LTI40029172/abs1, 20000433/p21@LTI40029172/abs2 -/
def ausbildungWiederholen (s : Ausbildungsstand) : Wiederholung :=
  match (if grundNachLitAbisE s then .ja else grundNachLitF s) with
  | .nein => .keinGrund
  | .offen => .offen
  | .ja => if 1 ≤ s.bisherWiederholt then .keineWiederholungMehr else .wiederholen

/-- Muster: alle Leistungen in Ordnung, keine Fehlzeiten. -/
def musterStand : Ausbildungsstand :=
  { nachWiederholungNg := 0, nachNachtragNg := 0, praktikaNichtBestanden := 0, wiederholtesNichtBestanden := false,
    fachprojektEndgueltig := false, versaeumteUE := 0, gesamtUE := 1200, abgesehen := .nein, bisherWiederholt := 0 }

/-- Ein zweites Mal wird nie wiederholt. -/
theorem keine_zweite_wiederholung (s : Ausbildungsstand) (h : 1 ≤ s.bisherWiederholt) :
    ausbildungWiederholen s ≠ .wiederholen := by
  unfold ausbildungWiederholen
  split
  · simp
  · simp
  · simp [h]

/-- Beispiel: 240 von 1 200 Einheiten sind genau 20 v. H. und noch kein Grund, 241 sind einer. -/
theorem fehlzeiten_grenze :
    ausbildungWiederholen { musterStand with versaeumteUE := 240 } = .keinGrund ∧
    ausbildungWiederholen { musterStand with versaeumteUE := 241 } = .wiederholen ∧
    ausbildungWiederholen { musterStand with versaeumteUE := 241, abgesehen := .ja } = .keinGrund := by decide

/-- Drei Gegenstände nach Wiederholung genügen (lit a), nach Nachtragsprüfung erst vier (lit b). -/
theorem drei_und_vier :
    ausbildungWiederholen { musterStand with nachWiederholungNg := 3 } = .wiederholen ∧
    ausbildungWiederholen { musterStand with nachNachtragNg := 3 } = .keinGrund ∧
    ausbildungWiederholen { musterStand with nachNachtragNg := 4 } = .wiederholen ∧
    ausbildungWiederholen { musterStand with praktikaNichtBestanden := 1 } = .keinGrund ∧
    ausbildungWiederholen { musterStand with praktikaNichtBestanden := 2 } = .wiederholen := by decide

/-! ## Beispiele an beiden Seiten der Grenzen -/

-- § 9: lit d bis zu einem Jahr ab 1. März 2026; Mutterschutz ohne Höchstmaß; vor 2010 offen.
example : unterbrechungDauerZulaessig .schwerwiegend ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ = .ja ∧
    unterbrechungDauerZulaessig .schwerwiegend ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = .offen ∧
    unterbrechungDauerZulaessig .schwerwiegend ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧
    unterbrechungDauerZulaessig .mutterschutz ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧
    unterbrechungDauerZulaessig .karenz ⟨2009, 3, 1⟩ ⟨2009, 4, 1⟩ = .offen ∧
    unterbrechungDauerZulaessig .karenz ⟨2026, 3, 1⟩ ⟨2026, 2, 1⟩ = .offen := by decide +kernel

example : fortsetzung .nein .offen = .imSelbenStand ∧ fortsetzung .ja .ja = .ausbildungWiederholen ∧
    fortsetzung .ja .nein = .absehenNach33Abs5 ∧ fortsetzung .offen .nein = .offen := by decide

-- § 12 Abs 4: zwei Monate Theorie.
example : praktikumFruehestens ⟨2026, 9, 1⟩ ⟨2026, 10, 31⟩ = .nein ∧ praktikumFruehestens ⟨2026, 9, 1⟩ ⟨2026, 11, 1⟩ = .ja ∧
    praktikumFruehestens ⟨2026, 12, 31⟩ ⟨2027, 2, 27⟩ = .nein ∧ praktikumFruehestens ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = .offen ∧
    praktikumFruehestens ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel

-- § 13 Abs 1 und 4: der 28. Juni 2026 ist ein Sonntag.
example : einzelpruefungZeitnah ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = .ja ∧ einzelpruefungZeitnah ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = .offen ∧
    terminBekanntgabeRechtzeitig ⟨2026, 6, 30⟩ ⟨2026, 6, 16⟩ = .ja ∧
    terminBekanntgabeRechtzeitig ⟨2026, 6, 30⟩ ⟨2026, 6, 17⟩ = .nein ∧
    terminBekanntgabeRechtzeitig ⟨2026, 6, 28⟩ ⟨2026, 6, 12⟩ = .ja ∧
    terminBekanntgabeRechtzeitig ⟨2026, 6, 28⟩ ⟨2026, 6, 14⟩ = .offen ∧
    terminBekanntgabeRechtzeitig ⟨2026, 6, 28⟩ ⟨2026, 6, 15⟩ = .nein := by decide +kernel

example : einzelpruefungZeitnah ⟨2026, 6, 1⟩ ⟨2027, 6, 1⟩ ≠ .nein := einzelpruefung_spaet_nicht_nein _ _

-- §§ 14 bis 17.
example : angerechneteLeistungen [.gut, .nichtGenuegend, .genuegend] [.nichtBestanden, .gut] =
    ([.gut, .genuegend], [.gut]) := by decide

example : Note.positiv .genuegend = true ∧ Note.positiv .nichtGenuegend = false ∧ Teilnahme.positiv .erfolgreich = true ∧
    Praktikumsnote.positiv .bestanden = true ∧ Praktikumsnote.positiv .nichtBestanden = false ∧
    einzelpruefungNoetig .persoenlichkeitsbildung = false ∧ einzelpruefungNoetig .mitEinzelpruefung = true := by decide

example : dispensNach16 .mitEinzelpruefung 20 30 .ja .erfolgreich = .nichtErfasst ∧
    dispensNach16 .persoenlichkeitsbildung 0 30 .ja .nichtGenuegend = .dispenspruefung ∧
    dispensNach16 .persoenlichkeitsbildung 20 30 .offen .erfolgreich = .offen ∧
    dispensNach16 .persoenlichkeitsbildung 31 30 .ja .erfolgreich = .offen := by decide

-- §§ 18 und 19.
example : praktikumNachWiederholung .nichtBestanden .gut false = some .gut ∧
    praktikumNachWiederholung .nichtBestanden .gut true = none ∧
    praktikumNachWiederholung .bestanden .nichtBestanden false = some .bestanden ∧
    pruefungWiederholbar true 0 = true ∧ pruefungWiederholbar false 0 = false ∧
    zusatzpruefungenNach19 2 = some 2 ∧ zusatzpruefungenNach19 3 = none := by decide

example : noteNachWiederholung .nichtGenuegend (some .gut) = .gut ∧ noteNachWiederholung .nichtGenuegend none = .nichtGenuegend ∧
    noteNachWiederholung .gut (some .nichtGenuegend) = .gut := by decide

example : wiederholungNachZweiWochen ⟨2026, 6, 1⟩ ⟨2026, 6, 14⟩ = .nein ∧
    wiederholungNachZweiWochen ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = .offen ∧
    wiederholungNachZweiWochen ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = .ja := by decide +kernel

-- § 20: 29. Juni 2026 ist ein Montag, der 4. Juli ein Samstag.
example : verhinderungAnerkannt true .nein = .ja ∧ verhinderungAnerkannt false .offen = .offen ∧
    nichtantretenFolge .offen = .offen ∧ zusatzpruefungNachNachtrag none = true ∧
    zusatzpruefungNachNachtrag (some .nichtGenuegend) = true ∧ zusatzpruefungNachNachtrag (some .gut) = false := by decide

example : nachholungRechtzeitig ⟨2026, 6, 1⟩ 0 ⟨2026, 6, 29⟩ = .ja ∧
    nachholungRechtzeitig ⟨2026, 6, 1⟩ 0 ⟨2026, 6, 30⟩ = .nein ∧
    nachholungRechtzeitig ⟨2026, 6, 1⟩ 28 ⟨2026, 7, 27⟩ = .ja ∧
    nachholungRechtzeitig ⟨2026, 6, 1⟩ 29 ⟨2026, 6, 29⟩ = .offen ∧
    nachholungRechtzeitig ⟨2026, 6, 6⟩ 0 ⟨2026, 7, 4⟩ = .ja ∧
    nachholungRechtzeitig ⟨2026, 6, 6⟩ 0 ⟨2026, 7, 6⟩ = .offen ∧
    nachholungRechtzeitig ⟨2026, 6, 6⟩ 0 ⟨2026, 7, 7⟩ = .nein := by decide +kernel

example : nachtragRechtzeitig ⟨2026, 7, 14⟩ ⟨2026, 6, 16⟩ = .ja ∧
    nachtragRechtzeitig ⟨2026, 7, 14⟩ ⟨2026, 6, 17⟩ = .nein := by decide +kernel

-- § 33 Abs 3 und 5 TSBBG, § 21.
example : fehlzeitenUeberGrenze 240 1200 = false ∧ fehlzeitenUeberGrenze 241 1200 = true ∧
    nachsichtMoeglich true 100 51 .ja = .offen ∧ nachsichtMoeglich true 100 50 .ja = .nein ∧
    nachsichtMoeglich false 100 100 .ja = .nein ∧ nachsichtMoeglich true 100 100 .nein = .nein := by decide

example : ausbildungWiederholen { musterStand with wiederholtesNichtBestanden := true } = .wiederholen ∧
    ausbildungWiederholen { musterStand with fachprojektEndgueltig := true, bisherWiederholt := 1 } = .keineWiederholungMehr ∧
    ausbildungWiederholen { musterStand with versaeumteUE := 241, abgesehen := .offen } = .offen ∧
    ausbildungWiederholen { musterStand with versaeumteUE := 1, gesamtUE := 0 } = .offen := by decide

example : ausbildungWiederholen { musterStand with bisherWiederholt := 1, nachWiederholungNg := 5 } ≠ .wiederholen :=
  keine_zweite_wiederholung _ (by decide)

end AustrianLawLean.TirSBBAV
