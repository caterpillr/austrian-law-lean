import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.KtnAGO.Vorstand

/-!
# Kärntner Allgemeine Gemeindeordnung: Sitzungsgeld, Anträge, Anfragen und Fragestunde

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Allgemeine Gemeindeordnung - K-AGO, Gesetzesnummer 10000276, Fassung vom
28. Dezember 2026, CC BY 4.0: § 29 (`LKT40020035`, ab 21. Dezember 2024), § 41 (`LKT40017182`, ab 1. Jänner 2023), § 41a
(`LKT40010156`, ab 1. Februar 2015), § 43 (`LKT12005001`, ab 6. Oktober 1998), § 46 (`LKT12005004`), § 47 (`LKT12005005`),
§ 48 (`LKT40017185`, ab 1. Jänner 2023), § 49 (`LKT12005007`), § 50 (`LKT40010158`, ab 1. Februar 2015).

Zitate (wörtlich, Auszüge):

* **§ 29 Abs 2:** „Das Sitzungsgeld darf für Mitglieder des Gemeinderates und der Ausschüsse in Gemeinden mit bis zu 10.000
  Einwohnern 170,- Euro und in Gemeinden mit mehr als 10.000 Einwohnern 260,- Euro nicht übersteigen; es muss in Gemeinden mit
  bis zu 10.000 Einwohnern mindestens 70,- Euro und in Gemeinden mit mehr als 10.000 Einwohnern mindestens 160,- Euro betragen.“
  Den Vorstandsmitgliedern gebührt es für Sitzungen des Gemeindevorstandes „im doppelten Ausmaß“.
* **§ 29 Abs 3:** „Dem Obmann eines Ausschusses gebührt das Sitzungsgeld im doppelten Ausmaß, selbst dann, wenn er mehrere
  Obmannfunktionen ausübt.“
* **§ 29 Abs 6:** bei Funktionsausübung nicht während des vollen Monats „für jeden Tag der Funktionsausübung ein Dreißigstel des
  Bezuges“.
* **§ 29 Abs 11:** „Nach mehr als zweimonatiger Verhinderung des Bürgermeisters (§ 75 Abs. 1) gebührt dem ihn vertretenden
  Vizebürgermeister für die Dauer der weiteren Vertretung der gleiche Bezug wie dem Bürgermeister; während dieser Zeit hat der
  Bürgermeister nur Anspruch auf zwei Drittel seines Bezuges. Dauert diese Vertretung länger als ein halbes Jahr, so ruht der dem
  Bürgermeister zukommende Bezug für die Dauer seiner weiteren Verhinderung.“
* **§ 29 Abs 12:** Abs 11 gilt nicht für Bürgermeister von Gemeinden „mit mehr als 10.000 Einwohnern, die während ihrer
  Amtstätigkeit keinen Beruf mit Erwerbsabsicht ausüben“.
* **§ 41 Abs 4a:** „Selbständige Anträge können vom Antragsteller bis zum Beginn der Gemeinderatssitzung, in der dieser Antrag
  behandelt werden soll, zurückgezogen werden.“
* **§ 41a Abs 1:** „Der Gemeinderat kann nach Ablauf von zwei Monaten ab der Zuweisung eines Antrages an den Ausschuss“ eine
  Frist zur Berichterstattung setzen.
* **§ 43 Abs 3:** mündlich „in der auf die Anfrage folgenden Sitzung des Gemeinderates oder innerhalb von zwei Monaten
  schriftlich“, oder bis dahin die Nichtbeantwortung begründen.
* **§ 46 Abs 2:** „Hat eine Fragestunde 60 Minuten gedauert, so darf eine weitere Frage nicht mehr aufgerufen werden“.
* **§ 47 Abs 3:** „Ein Mitglied des Gemeinderates darf in jedem Monat nicht mehr als zwei Anfragen einbringen.“
* **§ 48 Abs 5:** nicht „mindestens eine Woche vor Beginn der Fragestunde“ zugestellt, darf die Anfrage „nur mit Zustimmung des
  zu befragenden Mitgliedes aufgerufen werden“.
* **§ 49 Abs 5:** nicht innerhalb von vier Wochen beantwortbare Anfragen sind auf Verlangen „innerhalb von vier Wochen nach
  Stellung dieses Verlangens“ schriftlich zu beantworten.
* **§ 50 Abs 5:** „Für den Beschluß über die Geschäftsordnung sind mindestens zwei Drittel der Stimmen erforderlich.“

## Geltungsbeginn

Funktionen mit einem Stichtag oder Ereignistag antworten vor dem Beginn der gelesenen Fassung mit `none` (§§ 46, 47 und 49
gelten seit 6. Oktober 1998); die übrigen Regeln gelten nur für die gelesene Fassung. Frühere Fassungen wurden nicht verglichen.

**Die Beträge des § 29 sind die Stammbeträge des Gesetzestextes.** Nach § 29 Abs 14 passt sie § 3 BezBegrBVG an, die
Landesregierung macht die angepassten Beträge durch Verordnung kund. Diese Verordnungen sind nicht nachgezogen: Der Rahmen ist
eine Eingabe.

## Rechtsprechung

Abfragen wie in `KtnAGO/Mandate.lean` (28. Dezember 2026), dazu §§ 43 und 47 bis 50 bei VwGH, VfGH und LVwG: zu §§ 29, 41, 43 und
46 bis 49 kein Rechtssatz. Ein Treffer zu § 50: VwGH 29. 1. 2021, Ra 2018/05/0218, nennt Abs 1 und 2 (Geschäftsordnung) bei der
Frage, wer für die Gemeinde Beschwerde erhebt; die modellierte Mehrheit nach Abs 5 betrifft er nicht.

## Lesarten

* **Obmann (Abs 3):** Das doppelte Ausmaß wird für die Sitzungen des eigenen Ausschusses angesetzt.
* **„Nach mehr als zweimonatiger Verhinderung“ (Abs 11):** ab dem Tag nach dem Monatstag zwei Monate nach Beginn.
* **„Länger als ein halbes Jahr“ (Abs 11 Satz 2):** „diese Vertretung“ kann ab Beginn der Verhinderung oder ab Beginn der
  vergüteten weiteren Vertretung zählen. Das Modell rechnet beide; dazwischen ist das Ergebnis `offen`.
* **„Nach Ablauf von zwei Monaten“ (§ 41a):** ab dem Tag nach dem Monatstag zwei Monate nach der Zuweisung; ein bloßer
  Zeitablauf, nicht verschoben. Gegenlesart: Endet er an einem freien Tag, läuft er erst am nächsten Werktag ab.
* **Fristen an freien Tagen:** wie in `GemeindeOrdnung.Sitzungsfristen`.
* **Zweite Sitzung:** die Beschlussfähigkeit mit der Hälfte nach § 37 Abs 2 gilt auch hier.
* **„Zwei Drittel der Stimmen“ (§ 50 Abs 5):** wie in `KtnAGO.Vorstand`: zwei Drittel der Anwesenden ist ja, weniger als zwei
  Drittel von ja und nein ist nein, dazwischen `offen`.

## Nicht modelliert

* § 28 (Rechte der Mitglieder; darunter das Zuhören in fremden Ausschüssen, nicht für Vorstandsmitglieder im
  Kontrollausschuss, und die Akteneinsicht ab Bekanntgabe der Tagesordnung, nicht bei Befangenheit); § 29 Abs 4 und 5 (Höhe der Bezüge: Eingabe), Abs 7 bis 10 (Reisegebühren),
  Abs 13 (Volkszahl), Abs 14 (Anpassung).
* § 41 Abs 2 (Reihenfolge der Abstimmung), Abs 5 (Katalog der Geschäftsordnungsanträge); § 41a Abs 2 und 3; § 44
  (Ordnungsbestimmungen); § 47 Abs 2; § 48 Abs 1, 3 und 4; § 49 Abs 1, 4 und 7; § 50 Abs 1 bis 4.
-/

-- Modultabelle: §§ 29, 41, 41a, 43, 46 bis 50 K-AGO (Sitzungsgeld, Anträge, Anfragen, Fragestunde) | `sitzungsgeld`, `verlangenZulaessig`

namespace AustrianLawLean.KtnAGO.Fragerecht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

def beginn29 : Datum := ⟨2024, 12, 21⟩
def beginn41 : Datum := ⟨2023, 1, 1⟩
def beginn41a : Datum := ⟨2015, 2, 1⟩
def beginn43 : Datum := ⟨1998, 10, 6⟩
def beginn46 : Datum := ⟨1998, 10, 6⟩
def beginn48 : Datum := ⟨2023, 1, 1⟩
def beginn50 : Datum := ⟨2015, 2, 1⟩

/-! ## Sitzungsgeld (§ 29 Abs 2 und 3) -/

/-- Rahmen in Cent. -/
structure Rahmen where
  mindestens : Nat
  hoechstens : Nat
  deriving DecidableEq, Repr

/-- § 29 Abs 2: die Stammbeträge des Gesetzestextes, ohne die Anpassung nach Abs 14. Ein Vergleich damit sagt nichts über den
heute geltenden, angepassten Rahmen. -/
def stammRahmen (einwohner : Nat) : Rahmen := if einwohner ≤ 10000 then ⟨7000, 17000⟩ else ⟨16000, 26000⟩

example : stammRahmen 10000 = ⟨7000, 17000⟩ ∧ stammRahmen 10001 = ⟨16000, 26000⟩ := by decide

/-- § 29 Abs 2: Liegt das verordnete Sitzungsgeld im eingegebenen Rahmen? Die Beispiele rechnen gegen den Stammbetrag, nicht gegen
den nach Abs 14 angepassten. -/
def imRahmen (stichtag : Datum) (r : Rahmen) (betrag : Nat) : Option Bool :=
  seit beginn29 stichtag (decide (r.mindestens ≤ betrag ∧ betrag ≤ r.hoechstens))

/-- Gerechnet gegen die Stammbeträge, nicht gegen die angepassten Beträge des Jahres. -/
example : imRahmen ⟨2026, 1, 1⟩ (stammRahmen 5000) 17000 = some true ∧ imRahmen ⟨2026, 1, 1⟩ (stammRahmen 5000) 17001 = some false ∧
    imRahmen ⟨2026, 1, 1⟩ (stammRahmen 5000) 6999 = some false ∧ imRahmen ⟨2024, 12, 20⟩ (stammRahmen 5000) 10000 = none := by
  decide +kernel

/-- § 29 Abs 2 und 3: Funktion in der Sitzung. -/
inductive Funktion where
  | mitglied
  /-- Mitglied des Gemeindevorstandes in einer Sitzung des Gemeindevorstandes. -/
  | vorstandInVorstandssitzung
  | ausschussObmann
  deriving DecidableEq, Repr

/-- § 29 Abs 2 Satz 5 und Abs 3: doppeltes Ausmaß. `bezugsberechtigt`: Anspruch auf einen Bezug nach Abs 4 bis 6 oder als
Bürgermeister; dann gebührt kein Sitzungsgeld. `teilgenommen`: an dieser Sitzung als Mitglied (Ersatzmitglied) teilgenommen. -/
def sitzungsgeld (stichtag : Datum) (betrag : Nat) (f : Funktion) (bezugsberechtigt teilgenommen : Bool) : Option Nat :=
  seit beginn29 stichtag
    (if bezugsberechtigt || !teilgenommen then 0 else match f with
      | .mitglied => betrag
      | .vorstandInVorstandssitzung | .ausschussObmann => 2 * betrag)

/-- § 29 Abs 2 Satz 2: Wird ein Mitglied in derselben Sitzung durch mehrere Ersatzmitglieder vertreten, gebührt das Sitzungsgeld
nur einmal. -/
def sitzungsgelderJeSitz (teilnehmende betrag : Nat) : Nat := if teilnehmende = 0 then 0 else betrag

/-- Ausgewiesen (folgt aus der Definition). § 29 Abs 2: Die Zahl der Ersatzmitglieder am selben Sitz ändert die Summe nicht. -/
theorem ersatz_einmal (n m betrag : Nat) (hn : 0 < n) (hm : 0 < m) :
    sitzungsgelderJeSitz n betrag = sitzungsgelderJeSitz m betrag := by
  unfold sitzungsgelderJeSitz
  split <;> split <;> omega

example : sitzungsgelderJeSitz 3 10000 = sitzungsgelderJeSitz 1 10000 := ersatz_einmal 3 1 10000 (by decide) (by decide)

example : sitzungsgeld ⟨2026, 1, 1⟩ 10000 .ausschussObmann false true = some 20000 ∧
    sitzungsgeld ⟨2026, 1, 1⟩ 10000 .mitglied false true = some 10000 ∧
    sitzungsgeld ⟨2026, 1, 1⟩ 10000 .mitglied false false = some 0 ∧
    sitzungsgeld ⟨2026, 1, 1⟩ 10000 .vorstandInVorstandssitzung true true = some 0 := by decide +kernel

/-- § 29 Abs 6: Wird die Funktion nicht während des vollen Monats ausgeübt, je Tag ein Dreißigstel, in Cent als Bruch. -/
def anteiligerBezug (bezug tage : Nat) (vollerMonat : Bool) : Rat :=
  if vollerMonat then bezug else (bezug : Rat) * (tage : Rat) / 30

example : anteiligerBezug 77800 15 false = 38900 ∧ anteiligerBezug 77800 31 true = 77800 := by decide +kernel

/-! ## Vertretung des Bürgermeisters (§ 29 Abs 11 und 12) -/

/-- Beide Bezüge je Monat in Cent, als Bruch. -/
structure Bezuege where
  buergermeister : Rat
  vizebuergermeister : Rat
  deriving DecidableEq

/-- Was bekommen Bürgermeister und vertretender Vizebürgermeister (ohne Abs 12) an einem Tag? `bgm` ist der Bezug des
Bürgermeisters, `vize` der eigene Bezug des Vizebürgermeisters nach Abs 4 oder 5. `ruht`: die Vertretung hat länger als ein
halbes Jahr gedauert. -/
def bezuege (bgm vize : Nat) (mehrAlsZweiMonate ruht : Bool) : Bezuege :=
  if !mehrAlsZweiMonate then ⟨bgm, vize⟩
  else if ruht then ⟨0, bgm⟩ else ⟨2 * (bgm : Rat) / 3, bgm⟩

/-- § 29 Abs 11: Nach zwei Monaten: der Vizebürgermeister bekommt den Bezug des Bürgermeisters, dieser zwei Drittel, und sein
eigener Bezug als Vizebürgermeister ruht (er bekommt nicht beides). -/
example : bezuege 300000 100000 true false = ⟨200000, 300000⟩ ∧ bezuege 300000 100000 false false = ⟨300000, 100000⟩ ∧
    bezuege 300000 100000 true true = ⟨0, 300000⟩ := by decide +kernel

/-- Hilfsrechnung ohne eigenen Geltungsbeginn (den prüfen `vertretung` und `zuschlagAbs12`): Ist die Verhinderung seit `beginn` am
Tag `tag` länger als zwei Monate? -/
def ueberZweiMonate (beginn tag : Datum) : Bool := Datum.lt (beginn.plusMonate 2) tag

/-- § 29 Abs 11 Satz 2, beide Lesarten des halben Jahres (ab Beginn der Verhinderung oder ab Beginn der weiteren
Vertretung). -/
def ruht (beginn tag : Datum) (ausnahmeAbs12 : Bool) : Option Wertung :=
  seit beginn29 tag
    (if ausnahmeAbs12 then .nein else if Datum.lt (beginn.plusMonate 8) tag then .ja
     else if Datum.lt (beginn.plusMonate 6) tag then .offen else .nein)

/-- § 29 Abs 11 und 12: Fälle. `ausnahmeAbs12`: Gemeinde mit mehr als 10.000 Einwohnern und Bürgermeister ohne Erwerbsberuf. -/
def vertretung (stichtag : Datum) (beginn : Datum) (ausnahmeAbs12 : Bool) : Option Wertung :=
  seit beginn29 stichtag
    (if ausnahmeAbs12 || !ueberZweiMonate beginn stichtag then .nein else .ja)

/-- § 29 Abs 12: Zuschlag je Vizebürgermeister in der Ausnahme, in Höhe von 100 v. H. ihres Bezuges. -/
def zuschlagAbs12 (stichtag beginn : Datum) (einwohner : Nat) (erwerbsberuf : Bool) (eigenerBezug : Nat) : Option Nat :=
  seit beginn29 stichtag
    (if decide (10000 < einwohner) && !erwerbsberuf && ueberZweiMonate beginn stichtag then eigenerBezug else 0)

example : vertretung ⟨2026, 3, 16⟩ ⟨2026, 1, 15⟩ false = some .ja ∧ vertretung ⟨2026, 3, 15⟩ ⟨2026, 1, 15⟩ false = some .nein ∧
    vertretung ⟨2026, 3, 16⟩ ⟨2026, 1, 15⟩ true = some .nein := by decide +kernel

example : ruht ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ false = some .nein ∧ ruht ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ false = some .offen ∧
    ruht ⟨2026, 1, 15⟩ ⟨2026, 9, 15⟩ false = some .offen ∧ ruht ⟨2026, 1, 15⟩ ⟨2026, 9, 16⟩ false = some .ja ∧
    ruht ⟨2026, 1, 15⟩ ⟨2026, 9, 16⟩ true = some .nein ∧
    ruht ⟨2000, 1, 1⟩ ⟨2001, 1, 1⟩ false = none := by decide +kernel

example : zuschlagAbs12 ⟨2026, 4, 1⟩ ⟨2026, 1, 1⟩ 10001 false 140400 = some 140400 ∧
    zuschlagAbs12 ⟨2026, 4, 1⟩ ⟨2026, 1, 1⟩ 10000 false 140400 = some 0 ∧
    zuschlagAbs12 ⟨2026, 4, 1⟩ ⟨2026, 1, 1⟩ 10001 true 140400 = some 0 := by decide +kernel

/-! ## Anträge (§§ 41, 41a) -/

/-- § 41 Abs 3 Satz 2: Ein selbständiger Antrag außerhalb des eigenen Wirkungsbereiches ist zurückzuweisen. -/
def antragZurueckzuweisen (stichtag : Datum) (eigenerWirkungsbereich : Bool) : Option Bool :=
  seit beginn41 stichtag (!eigenerWirkungsbereich)

/-- § 41 Abs 3 Satz 3: Unerledigt verliert der Antrag mit dem Ende der Amtsperiode die Eigenschaft als Verhandlungsgegenstand. -/
def verhandlungsgegenstand (abschliessendErledigt amtsperiodeZuEnde : Bool) : Bool := !abschliessendErledigt && !amtsperiodeZuEnde

example : verhandlungsgegenstand false false = true ∧ verhandlungsgegenstand false true = false := by decide

/-- § 41 Abs 4a: Zurückziehen bis zum Beginn der Sitzung, in der der Antrag behandelt werden soll. -/
def rueckziehungMoeglich (stichtag : Datum) (sitzungBegonnen : Bool) : Option Bool :=
  seit beginn41 stichtag (!sitzungBegonnen)

/-- § 41a Abs 1: Frist zur Berichterstattung erst nach Ablauf von zwei Monaten ab der Zuweisung. Geprüft ist nur diese notwendige
Bedingung; der Gemeinderat „kann“ die Frist setzen. -/
def fristSetzbar (zuweisung tag : Datum) : Option Bool :=
  seit beginn41a zuweisung (Datum.lt (zuweisung.plusMonate 2) tag)

example : fristSetzbar ⟨2026, 3, 10⟩ ⟨2026, 5, 10⟩ = some false ∧ fristSetzbar ⟨2026, 3, 10⟩ ⟨2026, 5, 11⟩ = some true ∧
    fristSetzbar ⟨2015, 1, 31⟩ ⟨2016, 1, 1⟩ = none := by decide +kernel

/-! ## Schriftliche Anfragen (§ 43) -/

/-- § 43 Abs 3: Eine schriftliche Antwort (oder die Begründung der Nichtbeantwortung) ist innerhalb von zwei Monaten zu geben. -/
def schriftlicheAntwortRechtzeitig (anfrage antwort : Datum) : Option Wertung :=
  seit beginn43 anfrage (binnenMonaten anfrage antwort 2)

example : schriftlicheAntwortRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 5, 11⟩ = some .offen ∧
    schriftlicheAntwortRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 5, 11⟩ = some .ja ∧
    schriftlicheAntwortRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 5, 12⟩ = some .nein := by decide +kernel

/-! ## Fragestunde (§§ 46 bis 49) -/

/-- § 46 Abs 2: Nach 60 Minuten wird keine weitere Frage aufgerufen. `true` heißt nur, dass diese Grenze nicht erreicht ist. -/
def redezeitOffen (stichtag : Datum) (minuten : Nat) : Option Bool :=
  seit beginn46 stichtag (decide (minuten < 60))

example : redezeitOffen ⟨2026, 1, 1⟩ 59 = some true ∧ redezeitOffen ⟨2026, 1, 1⟩ 60 = some false := by
  decide +kernel

/-- § 47 Abs 3: höchstens zwei Anfragen je Mitglied und Monat; weitere werden zurückgestellt. -/
def zurueckzustellen (stichtag : Datum) (bereitsImMonat : Nat) : Option Bool :=
  seit beginn46 stichtag (decide (2 ≤ bereitsImMonat))

example : zurueckzustellen ⟨2026, 1, 1⟩ 1 = some false ∧ zurueckzustellen ⟨2026, 1, 1⟩ 2 = some true := by decide +kernel

/-- § 48 Abs 1 und 2: eigener Wirkungsbereich, eine einzige, nicht unterteilte, konkrete und kurzgefasste Frage. -/
def anfrageZulaessig (stichtag : Datum) (eigenerWirkungsbereich : Bool) (fragen : Nat) (unterteilt : Bool)
    (konkret kurzgefasst : Wertung) : Option Wertung :=
  seit beginn48 stichtag
    (if eigenerWirkungsbereich && fragen == 1 && !unterteilt then Wertung.und konkret kurzgefasst else .nein)

example : anfrageZulaessig ⟨2026, 1, 1⟩ true 1 false .ja .ja = some .ja ∧
    anfrageZulaessig ⟨2026, 1, 1⟩ true 1 false .offen .ja = some .offen ∧
    anfrageZulaessig ⟨2026, 1, 1⟩ true 2 false .ja .ja = some .nein ∧
    anfrageZulaessig ⟨2026, 1, 1⟩ false 1 false .ja .ja = some .nein ∧
    anfrageZulaessig ⟨2026, 1, 1⟩ true 1 true .ja .ja = some .nein := by decide +kernel

/-- § 48 Abs 5: Zustellung mindestens eine Woche vor der Fragestunde, sonst nur mit Zustimmung des Befragten. Geprüft ist nur
diese Frist, nicht die Anwesenheit des Fragestellers (§ 49 Abs 2) und die Dauer der Fragestunde (§ 46 Abs 2). -/
def zustellungReicht (fragestunde zustellung : Datum) (zustimmung : Bool) : Option Wertung :=
  seit beginn48 fragestunde
    (if zustimmung then .ja else vorDemTagRueckwaerts fragestunde zustellung 7)

example : zustellungReicht ⟨2027, 1, 18⟩ ⟨2027, 1, 11⟩ false = some .ja ∧
    zustellungReicht ⟨2027, 1, 18⟩ ⟨2027, 1, 12⟩ false = some .nein ∧
    zustellungReicht ⟨2027, 1, 18⟩ ⟨2027, 1, 17⟩ true = some .ja := by decide +kernel

/-- § 49 Abs 3: je eine Zusatzfrage für jede Gemeinderatspartei ohne den Fragesteller, dazu eine für den Fragesteller. -/
def zusatzfragen (parteien : Nat) : Nat := if parteien = 0 then 0 else (parteien - 1) + 1

/-- Ausgewiesen (folgt aus der Definition): zusammen so viele Zusatzfragen wie Gemeinderatsparteien. -/
theorem zusatzfragen_je_partei (n : Nat) : zusatzfragen n = n := by
  unfold zusatzfragen; split <;> omega

/-- § 49 Abs 5: schriftliche Antwort innerhalb von vier Wochen nach dem Verlangen. -/
def antwortNachVerlangenRechtzeitig (verlangen antwort : Datum) : Option Wertung :=
  seit beginn46 verlangen (binnenTagen verlangen antwort 28)

/-- § 49 Abs 5 Satz 1: Die Anfrage kann nicht innerhalb von vier Wochen nach ihrem Einlangen in einer Fragestunde beantwortet
werden, weil keine Sitzung stattfindet oder die Frage nicht aufgerufen wurde. War der Fragesteller abwesend, gilt stattdessen
Abs 6. Vor Ablauf der vier Wochen ist `offen`, ob sie noch beantwortet werden kann. -/
def verlangenZulaessig (einlangen tag : Datum) (keineSitzung nichtAufgerufen fragestellerAbwesend : Bool) : Option Wertung :=
  seit beginn46 einlangen
    (if !(keineSitzung || (nichtAufgerufen && !fragestellerAbwesend)) then .nein
     else if binnenTagen einlangen tag 28 = .nein then .ja else .offen)

/-- § 49 Abs 6: War der Fragesteller abwesend, ist innerhalb von vier Wochen nach der Fragestunde schriftlich zu antworten. -/
def antwortBeiAbwesenheitRechtzeitig (fragestunde antwort : Datum) : Option Wertung :=
  seit beginn46 fragestunde (binnenTagen fragestunde antwort 28)

example : antwortNachVerlangenRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .ja ∧
    antwortNachVerlangenRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = some .nein ∧
    antwortBeiAbwesenheitRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = some .nein := by decide +kernel

example : verlangenZulaessig ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ false true false = some .offen ∧
    verlangenZulaessig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ false true false = some .ja ∧
    verlangenZulaessig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ false true true = some .nein ∧
    verlangenZulaessig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ false false false = some .nein := by decide +kernel

/-! ## Geschäftsordnung (§ 50 Abs 5) -/

/-- § 50 Abs 5 mit §§ 37, 39: zwei Drittel der Stimmen, `offen` zwischen den Lesarten. -/
def geschaeftsordnungBeschlossen (stichtag : Datum) (ja nein anwesend mitglieder : Nat) (vorsitzAnwesend zweiteSitzung : Bool) :
    Option Wertung :=
  seit beginn50 stichtag
    (Wertung.und (AustrianLawLean.KtnAGO.Vorstand.beschlussfaehig anwesend mitglieder vorsitzAnwesend zweiteSitzung)
      (if anwesend < ja + nein then .offen
       else if !mindestensZweiDrittel ja (ja + nein) || decide (ja = 0) then .nein
       else if mindestensZweiDrittel ja anwesend then .ja else .offen))

example : geschaeftsordnungBeschlossen ⟨2026, 1, 1⟩ 14 7 21 23 true false = some .ja ∧
    geschaeftsordnungBeschlossen ⟨2026, 1, 1⟩ 13 7 21 23 true false = some .nein ∧
    geschaeftsordnungBeschlossen ⟨2026, 1, 1⟩ 12 6 21 23 true false = some .offen ∧
    geschaeftsordnungBeschlossen ⟨2026, 1, 1⟩ 14 7 21 23 false false = some .nein ∧
    geschaeftsordnungBeschlossen ⟨2026, 1, 1⟩ 12 0 12 23 true true = some .ja := by decide +kernel

end AustrianLawLean.KtnAGO.Fragerecht
