import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Notifikationsgesetz 2017: Stillhaltefristen (§§ 4 und 5)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026. Gesetzesnummer 20001374. § 5 steht in der Fassung `LST40020997` (in Kraft seit 4. Juli 2017, § 9 des Gesetzes); es gibt
keine frühere Fassung von § 5. Vor dem 4. Juli 2017 galt das Steiermärkische Notifikationsgesetz, LGBl. Nr. 4/1998
(§ 10 des Gesetzes); das ist nicht gelesen, für einen Eingang davor gibt das Modell `offen`.
§ 4 Abs 1 steht in `LST40020996` (seit 4. Juli 2017).
Modelliert sind § 4 Abs 1 und § 5 Abs 1, 3, 4 (nur als Eingabe) und 5. Vorausgesetzt ist, dass der Entwurf
notifikationspflichtig ist (§ 3). Die übrigen Bestimmungen stehen unter `## Nicht modelliert`.

## Wortlaut (Auszug, RIS)

§ 4 Abs 1: „Entwürfe technischer Vorschriften dürfen vor Ablauf der Stillhaltefristen nach § 5 nicht beschlossen werden.“

§ 5 Abs 1: „Die Stillhaltefrist beginnt mit dem Eingang der Notifikation bei der Europäischen Kommission
und beträgt drei Monate.“ Die Verlängerung: „…auf vier Monate, wenn die Europäische Kommission oder ein
Mitgliedstaat innerhalb der Dreimonatsfrist eine ausführliche Stellungnahme abgibt…“ (Z 1 und Z 3), „…
zwölf Monate, wenn die Europäische Kommission innerhalb der Dreimonatsfrist die Absicht bekanntgibt…“
(Z 2 lit b), „18 Monate, wenn der Rat innerhalb der vorstehenden zwölfmonatigen Frist einen gemeinsamen
Standpunkt festlegt.“ (Z 2 lit c).

§ 5 Abs 3: „Die Fristen nach Abs. 1 Z 2 lit. b und c enden vorzeitig, wenn die Europäische Kommission
mitteilt, dass sie auf ihre Absicht verzichtet, …“

§ 5 Abs 5: „Die Stillhaltefristen gemäß Abs. 1 Z 2 lit. b und c sowie Abs. 3 gelten nicht für freiwillige
Vereinbarungen im Sinne des § 2 Z 4 lit. b.“

## Lesarten

* **Monate ab dem Eingang.** Die Verlängerungen des § 5 Abs 1 Z 1 bis 3 setzen die Frist auf die genannte
  Dauer, sie beginnt nicht neu. Die Dauer zählt daher ab dem Eingang bei der Kommission. Ein Monatsende mit
  weniger Tagen folgt der Klemmregel von `Grundlagen.Datum.plusMonate` (der Text sagt dazu nichts).
* **Verschiebung des Endes.** Der Text sagt nicht, ob ein Ende an einem Samstag, Sonntag oder Feiertag auf
  den nächsten Werktag rückt. Das Modell rechnet zwei Enden: das rechnerische und das nach § 33 Abs 2 AVG
  verschobene. Der AVG-Verweis ist eine Lesart (das Landesgesetz verweist nicht auf ihn). Die Tage
  dazwischen sind `offen`.
* **Der Tag des Endes.** Wie beim Burgenland ist der Endtag selbst `offen`.
* **Vorzeitiges Ende** (Abs 3) gilt nur für Z 2 lit b und c, also für `kommissionAbsicht` und `ratStandpunkt`,
  und endet an dem Tag der Mitteilung ohne Verschiebung (Lesart).
* **Ware oder Dienst.** Ob die Stellungnahme den freien Warenverkehr (Z 2 lit a) oder den Dienstleistungs-
  verkehr (Z 3) betrifft, ist der Inhalt der Stellungnahme und damit eine Eingabe. Die Wahl steuert die Dauer
  (sechs gegen vier Monate).
* **Freiwillige Vereinbarung.** Für sie gilt nur Z 1 (vier Monate), weil Abs 5 die Z 2 lit b und c und Abs 3 für
  sie ausschließt. Ob der Entwurf eine Vereinbarung ist, ist kein Feld: Dass dann nur `vereinbarung` in
  Betracht kommt, ist Eingabe, nicht erzwungen.
* **Verweise im Text.** § 5 Abs 5 nennt „§ 2 Z 4 lit. b“; die freiwillige Vereinbarung steht in der heutigen Fassung
  des § 2 an anderer Stelle (Z 6). Vermutlich ein überholter Verweis; das Modell folgt dem Sinn.
* **Ausnahmen** (§ 5 Abs 4) sind Wertungen, die der Aufrufer beantwortet; die Dringlichkeit ist nach Z 1 in der
  Notifikation zu begründen. Das Modell trägt das Ergebnis nur weiter.

## Geltungsbeginn

§ 5 gilt seit 4. Juli 2017 (`geltungsbeginn`, § 9 des Gesetzes). Für einen Eingang davor ist die
Antwort `offen`, weil das Gesetz von 1998 hier nicht gelesen ist.

* **Frühjahr 2020.** Die Stillhaltefrist ist keine Verfahrensfrist vor einer Behörde oder einem Gericht, sondern
  eine Frist gegenüber der Kommission. Nach Lesart erfasst sie die COVID-Hemmung 2020 (COVID-19-VwBG, 1. COVID-19-JuBG)
  nicht; der Text sagt dazu nichts.

## Rechtsprechung

Zu diesem Gesetz liegt im RIS keine Entscheidung vor (Vwgh, Lvwg, Vfgh; Suche nach dem Titel am
31. Dezember 2026). Die Lesarten oben sind daher nicht durch eine Entscheidung gedeckt.

## Befunde

* **Die Grundfrist ist drei Monate, jede Verlängerung ist länger** (`stmknotifg_verlaengerung_ueber_grundfrist`).
  Die Verlängerung nach Z 2 lit c (18 Monate) ist länger als die nach lit b (12 Monate) und setzt sie voraus
  (`stmknotifg_ratStandpunkt_nach_kommissionAbsicht`, Verlängerung nur mit vorausgegangener Absicht; das Modell prüft das
  nicht, es ist Eingabe).
* **Der Vergleich mit den Enden** (`stmknotifg_ja_nur_nach_spaetem_ende`,
  `stmknotifg_nein_nur_vor_fruehestem_ende`): Der Helfer `beschlussVorEnde` sagt `ja` nur nach dem spätesten und
  `nein` nur vor dem frühesten Ende. `beschlussZulaessig` setzt davor den Geltungsbeginn (`offen`) und die Ausnahme.
* **Ein Feiertag am Ende verschiebt nur in der Lesart** (Beispiel `beispielSamstagPfingsten`): Das rechnerische
  Ende 15. Mai 2027 ist ein Samstag, Pfingstmontag ist 17. Mai 2027; das verschobene Ende der Lesart ist der
  18. Mai 2027. Vom 15. bis zum 18. Mai ist die Antwort `offen`, das ist die Aussage des Modells.
* **Unbekannte Ausnahme**: Bei `ausnahme := .offen` ist die Antwort bis zum Ende der Frist `offen` (vor dem Ende
  einer anderen Frist `nein`), nach dem Ende `ja`.

## Nicht modelliert

* § 1 (Gegenstand des Gesetzes, ein Absatz) und § 4 Abs 2 (Landtag, Eingangsdatum): nicht modelliert; die Regel
  des § 4 Abs 1 ist modelliert.
* § 2 (Begriffsbestimmungen): Begriffe ohne eigene Frist; für die Zuordnung zu Z 1 bis 3 ist die Einordnung
  Eingabe (Ware oder Dienst, freiwillige Vereinbarung).
* § 3 (Notifikationspflicht und Inhalt der Notifikation; Abs 6 Z 4 gilt seit 27. Februar 2026, § 9a Abs 2):
  kein Erlass, keine Frist, die das Modell trägt.
* § 4 Abs 2 (Eingangsdatum und Stellungnahmen dem Landtag bekanntgeben) und § 5 Abs 2 (Bemerkungen während der
  Fristen berücksichtigen; endgültiger Wortlaut der Kommission mitteilen): Pflichten ohne Frist, die hier zu
  rechnen wäre.
* § 5 Abs 4 (Ausnahmen vom Stillhalt, Eingabe `ausnahme`): der Inhalt der Tatbestände
  ist nicht in das Modell übernommen, nur das Ergebnis.
* § 6 (Kundmachung technischer Vorschriften mit Hinweis auf das Informationsverfahren), § 7 (sonstige
  Notifikationspflichten nach völkerrechtlichen Verträgen), § 8 (EU-Recht), § 8a (personenbezogene
  Bezeichnungen), § 9 und § 9a (Inkrafttreten und Novellen; § 9 nennt den 4. Juli 2017), § 10 (Außerkrafttreten
  des Gesetzes von 1998): keine Frist, die hier zu rechnen wäre.

-/

-- Modultabelle: § 4 Abs 1 und § 5 Abs 1 und 3 bis 5 Stmk. Notifikationsgesetz 2017 (Stillhaltefristen, Lesart zur Verschiebung) | `beschlussZulaessig`, `beispielWarenStellungnahme`

namespace AustrianLawLean.StmkNotifG

open AustrianLawLean.Grundlagen

/-- Der Verlängerungsgrund nach § 5 Abs 1, den die Tatsachen erfüllen. `keiner`: nur die Grundfrist von drei Monaten. -/
inductive Ausloeser where
  /-- Grundfrist des § 5 Abs 1 Satz 1: drei Monate. -/
  | keiner
  /-- § 5 Abs 1 Z 1: freiwillige Vereinbarung (§ 2 Z 4 lit b), ausführliche Stellungnahme zum freien Warenverkehr.
      Für sie gilt nur diese Verlängerung (Abs 5). -/
  | vereinbarung
  /-- § 5 Abs 1 Z 2 lit a: anderer Entwurf, ausführliche Stellungnahme zum freien Warenverkehr. -/
  | sonstWarenStellungnahme
  /-- § 5 Abs 1 Z 2 lit b: Absicht der Kommission innerhalb der Dreimonatsfrist, für denselben Gegenstand eine Vorschrift vorzuschlagen oder anzunehmen, oder Feststellung, dass der Entwurf
      einen Gegenstand eines schon vorgelegten Vorschlags betrifft.
      Nicht für freiwillige Vereinbarungen (Abs 5); das ist Eingabe. -/
  | kommissionAbsicht
  /-- § 5 Abs 1 Z 2 lit c: gemeinsamer Standpunkt des Rates innerhalb der vorstehenden zwölfmonatigen Frist; setzt lit b voraus (Eingabe). -/
  | ratStandpunkt
  /-- § 5 Abs 1 Z 3: Vorschrift betreffend Dienste, ausführliche Stellungnahme zum Dienstleistungsverkehr. -/
  | dienste
  deriving DecidableEq, Repr

/-- Dauer der Stillhaltefrist in Monaten ab dem Eingang (§ 5 Abs 1). -/
def dauerMonate : Ausloeser → Nat
  | .keiner => 3
  | .vereinbarung => 4
  | .sonstWarenStellungnahme => 6
  | .kommissionAbsicht => 12
  | .ratStandpunkt => 18
  | .dienste => 4

/-- Ein vorzeitiges Ende nach § 5 Abs 3 gilt nur für Z 2 lit b und c. -/
def vorzeitigMoeglich : Ausloeser → Bool
  | .kommissionAbsicht => true
  | .ratStandpunkt => true
  | _ => false

/-- Geltungsbeginn von § 5 (Gesetz § 9: 4. Juli 2017). -/
def geltungsbeginn : Datum := ⟨2017, 7, 4⟩

/-- Eine neben dem Verlängerungsgrund fristgerecht abgegebene ausführliche Stellungnahme (§ 5 Abs 1 Z 1, Z 2 lit a, Z 3).
    Abs 3 beendet nur die Fristen nach Z 2 lit b und c vorzeitig, diese Frist läuft weiter. -/
inductive Stellungnahme where
  | keine
  /-- Z 1: freiwillige Vereinbarung. -/
  | vereinbarung
  /-- Z 2 lit a: freier Warenverkehr. -/
  | waren
  /-- Z 3: Dienstleistungsverkehr. -/
  | dienste
  deriving DecidableEq, Repr

/-- Monate ab dem Eingang, die die Stellungnahme allein trägt; ohne Stellungnahme bleibt die Grundfrist von drei Monaten. -/
def Stellungnahme.monate : Stellungnahme → Nat
  | .keine => 3
  | .vereinbarung => 4
  | .waren => 6
  | .dienste => 4

/-- Die Tatsachen und Wertungen eines Notifikationsfalls. Alle Felder sind Pflicht, es gibt keine Voreinstellung. -/
structure Lage where
  /-- Eingang der Notifikation bei der Europäischen Kommission (Tatsache). -/
  eingang : Datum
  /-- Der eingetretene Verlängerungsgrund (Tatsache, Einordnung Ware oder Dienst ist Eingabe). -/
  ausloeser : Ausloeser
  /-- Eine daneben fristgerecht abgegebene ausführliche Stellungnahme (Tatsache); `keine`, wenn es keine gibt. -/
  stellungnahme : Stellungnahme
  /-- Tag der Mitteilung der Kommission, die die Frist vorzeitig beendet (§ 5 Abs 3); `none`: keine Mitteilung. -/
  vorzeitig : Option Datum
  /-- Liegt ein Fall des § 5 Abs 4 vor, in dem der Stillhalt nicht gilt? (Wertung, Eingabe) -/
  ausnahme : Grundlagen.Wertung.Wertung
  /-- Ende einer anderen unionsrechtlichen oder staatsvertraglichen Frist; `none`: keine. Das Gesetz selbst
      kennt dafür keine Vorschrift; die Eingabe ist eine Analogie zu § 4 Abs 10 des Burgenländischen Gesetzes. -/
  andereFrist : Option Datum

/-- Das spätere von zwei Tagen. -/
def maxDatum (a b : Datum) : Datum := if Datum.lt a b then b else a

/-- Das rechnerische Ende: Monate ab dem Eingang, Klemmregel von `plusMonate`. -/
def rechnerischesEnde (l : Lage) : Datum := l.eingang.plusMonate (dauerMonate l.ausloeser)

/-- Das vorzeitige Ende nach Abs 3, wenn die Mitteilung vor dem rechnerischen Ende liegt und der Verlängerungsgrund es zulässt.
    Die Dreimonatsfrist bleibt: das Ende liegt nie vor dem Tag, an dem sie abläuft (ohne Verschiebung). -/
def vorzeitigesEnde (l : Lage) : Option Datum :=
  match l.vorzeitig with
  | some v => if vorzeitigMoeglich l.ausloeser && Datum.lt v (rechnerischesEnde l) then some (maxDatum v (l.eingang.plusMonate 3)) else none
  | none => none

/-- Das früheste und das späteste Ende `(frueh, spaet)`. Ohne vorzeitiges Ende ist `frueh` das rechnerische Ende und
    `spaet` das nach § 33 Abs 2 AVG verschobene (Lesart, siehe Dateikopf). Eine andere Frist verlängert beide,
    wenn sie später endet. -/
def endenBereich (l : Lage) : Datum × Datum :=
  let basis : Datum × Datum :=
    match vorzeitigesEnde l with
    | some v => (v, v)
    | none => (rechnerischesEnde l, Fristende.fristendeAvg33 (rechnerischesEnde l))
  -- Grundfrist bzw. daneben laufende Stellungnahme-Frist: sie wird von einem vorzeitigen Ende nicht berührt.
  let d := l.eingang.plusMonate l.stellungnahme.monate
  let mit_ : Datum × Datum := (maxDatum basis.1 d, maxDatum basis.2 (Fristende.fristendeAvg33 d))
  match l.andereFrist with
  | some a => (maxDatum mit_.1 a, maxDatum mit_.2 a)
  | none => mit_

/-- Der Erlass oder Beschluss am Tag `tag` bei den Enden `(frueh, spaet)`: vor dem frühesten Ende `nein`, nach dem
    spätesten `ja`, dazwischen `offen`. -/
def beschlussVorEnde (fs : Datum × Datum) (tag : Datum) : Grundlagen.Wertung.Wertung :=
  if Datum.lt tag fs.1 then .nein
  else if Datum.lt fs.2 tag then .ja
  else .offen

/-- Darf der Entwurf am Tag `tag` beschlossen werden (§ 4 Abs 1, mit Stillhaltefrist nach § 5)? Ein Eingang vor dem
    Geltungsbeginn von § 5 ist `offen`. Eine Ausnahme `ja` gibt `ja`, soweit keine andere Frist (`andereFrist`) läuft; bei der Ausnahme `offen` gibt es `ja` nur,
    wenn die Frist schon abgelaufen ist. -/
def beschlussZulaessig (l : Lage) (tag : Datum) : Grundlagen.Wertung.Wertung :=
  if Datum.lt l.eingang geltungsbeginn then .offen
  else
    let p := beschlussVorEnde (endenBereich l) tag
    match l.ausnahme with
    | .ja => (match l.andereFrist with
      | none => .ja
      | some a => beschlussVorEnde (a, a) tag)
    | .nein => p
    | .offen =>
      if p = .ja then .ja
      else match l.andereFrist with
        | some a => if beschlussVorEnde (a, a) tag = .nein then .nein else .offen
        | none => .offen

theorem stmknotifg_verlaengerung_ueber_grundfrist (a : Ausloeser) (h : a ≠ .keiner) :
    dauerMonate .keiner < dauerMonate a := by
  cases a <;> first | exact absurd rfl h | decide

theorem stmknotifg_ratStandpunkt_nach_kommissionAbsicht :
    dauerMonate .kommissionAbsicht < dauerMonate .ratStandpunkt := by decide

theorem stmknotifg_nein_nur_vor_fruehestem_ende (fs : Datum × Datum) (tag : Datum)
    (h : beschlussVorEnde fs tag = .nein) : Datum.lt tag fs.1 = true := by
  unfold beschlussVorEnde at h
  split at h
  · assumption
  · split at h
    · cases h
    · cases h

theorem stmknotifg_ja_nur_nach_spaetem_ende (fs : Datum × Datum) (tag : Datum)
    (h : beschlussVorEnde fs tag = .ja) : Datum.lt fs.2 tag = true := by
  unfold beschlussVorEnde at h
  split at h
  · cases h
  · split at h
    · assumption
    · cases h

/-- Beispiel: Grundfrist, Eingang am 15. Jänner 2027. Rechnerisches Ende 15. April 2027 (Donnerstag, kein Feiertag). -/
def beispielGrundfrist : Lage :=
  { eingang := ⟨2027, 1, 15⟩, ausloeser := .keiner, stellungnahme := .keine, vorzeitig := none, ausnahme := .nein, andereFrist := none }

/-- Beispiel: Grundfrist, Eingang am 15. Februar 2027. Rechnerisches Ende Samstag, 15. Mai 2027; Pfingstmontag ist
    17. Mai 2027, das verschobene Ende der Lesart ist Dienstag, 18. Mai 2027. -/
def beispielSamstagPfingsten : Lage :=
  { eingang := ⟨2027, 2, 15⟩, ausloeser := .keiner, stellungnahme := .keine, vorzeitig := none, ausnahme := .nein, andereFrist := none }

/-- Beispiel: Ausführliche Stellungnahme zum Warenverkehr am Eingang 15. Jänner 2027 (Z 2 lit a, sechs Monate): rechnerisches Ende
    15. Juli 2027 (Donnerstag). -/
def beispielWarenStellungnahme : Lage :=
  { eingang := ⟨2027, 1, 15⟩, ausloeser := .sonstWarenStellungnahme, stellungnahme := .keine, vorzeitig := none, ausnahme := .nein,
    andereFrist := none }

/-- Beispiel: Kommission verzichtet am 1. Juni 2027 auf ihre Absicht (Z 2 lit b): die Frist endet vorzeitig, nicht verschoben. -/
def beispielVorzeitig : Lage :=
  { eingang := ⟨2027, 1, 15⟩, ausloeser := .kommissionAbsicht, stellungnahme := .keine, vorzeitig := some ⟨2027, 6, 1⟩,
    ausnahme := .nein, andereFrist := none }

/-- Beispiel: Eingang am 1. Juni 2017, also vor dem Geltungsbeginn von § 5 (4. Juli 2017). -/
def beispielAlteFassung : Lage :=
  { eingang := ⟨2017, 6, 1⟩, ausloeser := .keiner, stellungnahme := .keine, vorzeitig := none, ausnahme := .nein, andereFrist := none }

example : beschlussZulaessig beispielGrundfrist ⟨2027, 4, 14⟩ = .nein := by decide
example : beschlussZulaessig beispielGrundfrist ⟨2027, 4, 15⟩ = .offen := by decide
example : beschlussZulaessig beispielGrundfrist ⟨2027, 4, 16⟩ = .ja := by decide
example : beschlussZulaessig beispielSamstagPfingsten ⟨2027, 5, 14⟩ = .nein := by decide
example : beschlussZulaessig beispielSamstagPfingsten ⟨2027, 5, 15⟩ = .offen := by decide
example : beschlussZulaessig beispielSamstagPfingsten ⟨2027, 5, 18⟩ = .offen := by decide
example : beschlussZulaessig beispielSamstagPfingsten ⟨2027, 5, 19⟩ = .ja := by decide
example : beschlussZulaessig beispielWarenStellungnahme ⟨2027, 7, 14⟩ = .nein := by decide
example : beschlussZulaessig beispielWarenStellungnahme ⟨2027, 7, 16⟩ = .ja := by decide
example : beschlussZulaessig beispielVorzeitig ⟨2027, 5, 31⟩ = .nein := by decide
example : beschlussZulaessig beispielVorzeitig ⟨2027, 6, 1⟩ = .offen := by decide
example : beschlussZulaessig beispielVorzeitig ⟨2027, 6, 2⟩ = .ja := by decide
example : beschlussZulaessig { beispielGrundfrist with ausnahme := .ja } ⟨2027, 4, 14⟩ = .ja := by decide
example : beschlussZulaessig { beispielGrundfrist with ausnahme := .offen } ⟨2027, 4, 14⟩ = .offen := by decide
example : beschlussZulaessig beispielAlteFassung ⟨2017, 6, 1⟩ = .offen := by decide

/-- Beispiel: Verzicht der Kommission schon am 1. März 2027 bei Eingang am 15. Februar 2027: es bleibt die Dreimonatsfrist
    mit Ende am Samstag, 15. Mai 2027, samt der Lesart zum Feiertag. -/
def beispielFruehVerzichtet : Lage :=
  { beispielSamstagPfingsten with ausloeser := .kommissionAbsicht, vorzeitig := some ⟨2027, 3, 1⟩ }

example : beschlussZulaessig beispielFruehVerzichtet ⟨2027, 5, 14⟩ = .nein := by decide
example : beschlussZulaessig beispielFruehVerzichtet ⟨2027, 5, 16⟩ = .offen := by decide
example : beschlussZulaessig beispielFruehVerzichtet ⟨2027, 5, 19⟩ = .ja := by decide
-- Daneben eine ausführliche Stellungnahme (sechs Monate): das vorzeitige Ende berührt sie nicht.
example : beschlussZulaessig { beispielVorzeitig with stellungnahme := .waren } ⟨2027, 6, 2⟩ = .nein := by decide
example : beschlussZulaessig { beispielVorzeitig with stellungnahme := .waren } ⟨2027, 7, 16⟩ = .ja := by decide
-- Eine andere Frist steht auch bei offener Ausnahme fest.
example : beschlussZulaessig { beispielGrundfrist with ausnahme := .offen, andereFrist := some ⟨2027, 6, 30⟩ } ⟨2027, 6, 29⟩ = .nein := by decide
example : beschlussZulaessig { beispielGrundfrist with ausnahme := .offen, andereFrist := some ⟨2027, 6, 30⟩ } ⟨2027, 6, 30⟩ = .offen := by decide

end AustrianLawLean.StmkNotifG
