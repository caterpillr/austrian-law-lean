import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Notifikationsgesetz: Stillhaltefristen (§ 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026. Gesetzesnummer 20000763. § 4 in der Fassung
`LBG40018752` (in Kraft seit 17. März 2017). Die frühere Fassung (9. Juli 2013 bis
16. März 2017) und die Fassung von 2010 sind nicht geprüft; für einen Eingang davor gibt das Modell
`offen` (siehe `geltungsbeginn`). Modelliert sind § 4 Abs 1 bis 4 und Abs 10. Die übrigen
Bestimmungen stehen unter `## Nicht modelliert`.

## Wortlaut (Auszug, RIS)

§ 4 Abs 1: „…vor dem Ablauf einer dreimonatigen Frist nach dem Eingang der Notifikation bei der
Europäischen Kommission die technische Vorschrift nicht erlassen oder angewendet wird.“

§ 4 Abs 2 Z 3: „…sechs Monate in allen nicht von Z 1 und 2 erfassten Fällen, wenn innerhalb der
Dreimonatsfrist eine ausführliche Stellungnahme abgegeben wird;“

§ 4 Abs 3: „Die Fristen nach Abs. 2 Z 4 und 5 enden vorzeitig, …“ (Mitteilung der Kommission über den
Verzicht, die Rücknahme oder einen verbindlichen Rechtsakt).

§ 4 Abs 10: „Sofern andere unionsrechtliche oder staatsvertragliche Bestimmungen ausdrücklich andere
Fristen festlegen, müssen auch diese eingehalten werden.“

## Lesarten

* **Monate ab dem Eingang.** § 4 Abs 2 verlängert die Frist des Abs 1, es beginnt keine neue. Die Dauer
  zählt daher ab dem Eingang bei der Kommission (Tatsache, vom Bund bestätigt), nicht ab der
  Stellungnahme. Ein Monatsende mit weniger Tagen im Zielmonat folgt der Klemmregel von
  `Grundlagen.Datum.plusMonate` (Lesart: der Text sagt dazu nichts).
* **Verschiebung des Endes.** Der Text sagt nicht, ob ein Ende an einem Samstag, Sonntag oder Feiertag
  auf den nächsten Werktag rückt. Das Modell rechnet deshalb zwei Enden: das rechnerische Ende und das
  nach § 33 Abs 2 AVG verschobene. Der AVG-Verweis ist eine Lesart (das Landesgesetz verweist nicht auf
  ihn). Die Tage dazwischen sind `offen`.
* **Der Tag des Endes.** „Vor dem Ablauf“ heißt: vor dem Tag, an dem die Frist endet. Am Ende selbst ist
  die Lage offen, weil nicht gesagt ist, ob der Tag noch zur Frist gehört.
* **Vorzeitiges Ende** (Abs 3) gilt nur für Z 4 und Z 5 und endet an dem Tag der Mitteilung; es wird
  nicht verschoben (Lesart).
* **Ausnahmen** (Abs 4) sind Tatsachen- und Wertungsfragen, die der Aufrufer beantwortet. Das Modell
  prüft sie nicht selbst, es trägt nur das Ergebnis weiter.

## Geltungsbeginn

Die geprüfte Fassung gilt seit 17. März 2017 (`geltungsbeginn`). Für einen Eingang vor diesem Tag
ist die Antwort `offen`, weil die frühere Fassung hier nicht gelesen ist. § 9 Abs 3 und 4 nennen
Fassungen einzelner Absätze: § 4 Abs 1, Abs 2 Z 4 lit a und b, Abs 3 Z 1 und 3 und Abs 10 aus LGBl. Nr. 39/2013;
§ 4 Abs 2 Z 4 und 5, Abs 3 Z 3 und Abs 8 aus LGBl. Nr. 10/2017 (Kundmachung am 16. März 2017, in Kraft
am folgenden Tag). § 4 Abs 2 Z 1 bis 3 nennt § 9 nicht; das Modell nimmt die Gesamtfassung des RIS
(`LBG40018752`) ab 17. März 2017 als Ganzes, ohne die Herkunft der einzelnen Absätze nachzulesen.

* **Frühjahr 2020.** Die Stillhaltefrist ist keine Verfahrensfrist vor einer Behörde oder einem Gericht, sondern
  eine Frist gegenüber der Kommission. Nach Lesart erfasst sie die COVID-Hemmung 2020 (COVID-19-VwBG, 1. COVID-19-JuBG)
  nicht; der Text sagt dazu nichts.

## Rechtsprechung

Zu diesem Gesetz liegt im RIS keine Entscheidung vor (Vwgh, Lvwg, Vfgh; Suche nach dem Titel am
31. Dezember 2026). Die Lesarten oben sind daher nicht durch eine Entscheidung gedeckt.

## Befunde

* **Die Grundfrist ist drei Monate, die Verlängerung hängt an Tatsachen** (`dauerMonate`): Keine der
  Verlängerungen kürzt die Grundfrist; `bgldnotifg_verlaengerung_ueber_grundfrist` zeigt, dass jede Verlängerung
  länger ist als drei Monate.
* **Der Vergleich mit den Enden** (`bgldnotifg_ja_nur_nach_spaetem_ende`,
  `bgldnotifg_nein_nur_vor_fruehestem_ende`): Der Helfer `erlassVorEnde` sagt `ja` nur nach dem spätesten und
  `nein` nur vor dem frühesten Ende. `erlassenZulaessig` setzt davor den Geltungsbeginn (`offen`) und die Ausnahme.
* **Ein Feiertag am Ende verschiebt nur in der Lesart** (Beispiel `beispielSamstagPfingsten`): Das
  rechnerische Ende 15. Mai 2027 fällt auf einen Samstag, der Pfingstmontag 17. Mai 2027 ist frei, das
  verschobene Ende ist Dienstag, der 18. Mai 2027. Vom 15. bis zum 18. Mai ist die Antwort `offen`,
  das ist die Aussage des Modells, nicht des Gesetzes.
* **Unbekannte Ausnahme**: Bei `ausnahme := .offen` ist die Antwort bis zum Ende der Frist `offen` (vor dem Ende
  einer anderen Frist `nein`), nach dem Ende `ja`.

## Nicht modelliert

* § 1 (Anwendungsbereich), § 2 (Begriffsbestimmungen, ohne den Verweis in Abs 2 Z 2 auf § 2 Z 7 lit b):
  Begriffe ohne eigene Frist.
* § 3 (Notifikationsverfahren): Inhalt und Form der Notifikation, keine Frist, die hier zu rechnen wäre.
* § 4 Abs 1 Satz 2 (Gesetzesvorschläge dem Landtag vorlegen vor Ablauf) und Abs 5 bis 9 (Stellungnahmen,
  Mitteilung des endgültigen Wortlauts, Maßnahmen nach einer ausführlichen Stellungnahme): kein Erlass,
  keine Frist, die das Modell trägt.
* § 4 Abs 4 (Ausnahmen, Wertung als Eingabe) und Abs 10 als eigene Regel: die andere Frist geht als
  Eingabe `andereFrist` ein; ihr Inhalt ist nicht gelesen. Eine Ausnahme nach Abs 4 hebt nur die Fristen des
  Gesetzes auf, nicht eine andere Frist nach Abs 10.
* § 4 Abs 6 (Z 4 und 5 gelten nicht für freiwillige Vereinbarungen): Eingabe, nicht erzwungen.
* **Offen (nicht modelliert):** Ob der Entwurf notifikationspflichtig ist (§ 1 Abs 2 und 3, § 3 Abs 4 schließen
  Fälle aus); die Eingabe setzt es voraus.
* § 5 (Zuständigkeit), § 6 (Verfahren im Landtag; Abs 3 verlangt, dass der Landtag vor Ablauf der
  Frist des § 4 nicht beschließt): dieselbe Frist, im Modell nicht gesondert als Beschluss gerechnet.
* § 7 (eigener Wirkungsbereich), § 8 (Kundmachung des endgültigen Wortlauts), § 9 (Inkrafttreten; die
  Fassungen einzelner Absätze stehen im Abschnitt Geltungsbeginn), § 10 (Umsetzungshinweis, 98/34/EG und 2015/1535/EU):
  keine Frist, die hier zu rechnen wäre.

-/

-- Modultabelle: § 4 Abs 1 bis 4 und 10 Bgld. Notifikationsgesetz (Stillhaltefristen, Lesart zur Verschiebung) | `erlassenZulaessig`, `beispielSamstagPfingsten`

namespace AustrianLawLean.BgldNotifG

open AustrianLawLean.Grundlagen

/-- Der Verlängerungsgrund nach § 4 Abs 2, den die Tatsachen erfüllen. `keiner`: nur die Grundfrist nach Abs 1. -/
inductive Ausloeser where
  /-- Grundfrist des § 4 Abs 1: drei Monate. -/
  | keiner
  /-- § 4 Abs 2 Z 1: Vorschrift betreffend Dienste, ausführliche Stellungnahme in der Dreimonatsfrist. -/
  | dienste
  /-- § 4 Abs 2 Z 2: vom Land beabsichtigte freiwillige Vereinbarung (§ 2 Z 7 lit b), ausführliche Stellungnahme.
      Für eine solche Vereinbarung gelten Z 4 und 5 nicht (Abs 6); das ist Eingabe, das Modell prüft es nicht. -/
  | vereinbarung
  /-- § 4 Abs 2 Z 3: alle übrigen Fälle, ausführliche Stellungnahme in der Dreimonatsfrist. -/
  | sonstAusfuehrlich
  /-- § 4 Abs 2 Z 4: Absicht der Kommission (lit a, nur technische Spezifikationen und sonstige Vorschriften) oder Vorschlag schon vorgelegt (lit b), innerhalb der Dreimonatsfrist. -/
  | kommissionAbsicht
  /-- § 4 Abs 2 Z 5: gemeinsamer Standpunkt des Rates innerhalb der Frist nach Z 4; Z 4 muss vorher eingetreten sein (Eingabe). -/
  | ratStandpunkt
  deriving DecidableEq, Repr

/-- Dauer der Stillhaltefrist in Monaten ab dem Eingang (§ 4 Abs 1 und 2). -/
def dauerMonate : Ausloeser → Nat
  | .keiner => 3
  | .dienste => 4
  | .vereinbarung => 4
  | .sonstAusfuehrlich => 6
  | .kommissionAbsicht => 12
  | .ratStandpunkt => 18

/-- Ein vorzeitiges Ende nach § 4 Abs 3 gilt nur für Z 4 und Z 5. -/
def vorzeitigMoeglich : Ausloeser → Bool
  | .kommissionAbsicht => true
  | .ratStandpunkt => true
  | _ => false

/-- Geltungsbeginn der geprüften Fassung von § 4 (`LBG40018752`, 17. März 2017). -/
def geltungsbeginn : Datum := ⟨2017, 3, 17⟩

/-- Eine neben dem Verlängerungsgrund fristgerecht abgegebene ausführliche Stellungnahme (§ 4 Abs 2 Z 1 bis 3).
    Abs 3 beendet nur die Fristen nach Z 4 und 5 vorzeitig, diese Frist läuft weiter. -/
inductive Stellungnahme where
  | keine
  /-- Z 1: Vorschrift betreffend Dienste. -/
  | dienste
  /-- Z 2: beabsichtigte freiwillige Vereinbarung. -/
  | vereinbarung
  /-- Z 3: alle übrigen Fälle. -/
  | sonst
  deriving DecidableEq, Repr

/-- Monate ab dem Eingang, die die Stellungnahme allein trägt; ohne Stellungnahme bleibt die Grundfrist von drei Monaten. -/
def Stellungnahme.monate : Stellungnahme → Nat
  | .keine => 3
  | .dienste => 4
  | .vereinbarung => 4
  | .sonst => 6

/-- Die Tatsachen und Wertungen eines Notifikationsfalls. Alle Felder sind Pflicht, es gibt keine Voreinstellung. -/
structure Lage where
  /-- Eingang der Notifikation bei der Europäischen Kommission (Tatsache, vom Bund bestätigt). -/
  eingang : Datum
  /-- Der eingetretene Verlängerungsgrund (Tatsache). -/
  ausloeser : Ausloeser
  /-- Eine daneben fristgerecht abgegebene ausführliche Stellungnahme (Tatsache); `keine`, wenn es keine gibt. -/
  stellungnahme : Stellungnahme
  /-- Tag der Mitteilung der Kommission, die die Frist vorzeitig beendet (§ 4 Abs 3); `none`: keine Mitteilung. -/
  vorzeitig : Option Datum
  /-- Liegt ein Fall des § 4 Abs 4 vor, in dem der Stillhalt nicht gilt? (Wertung, Eingabe) -/
  ausnahme : Grundlagen.Wertung.Wertung
  /-- Ende einer anderen unionsrechtlichen oder staatsvertraglichen Frist (§ 4 Abs 10); `none`: keine. -/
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
    `spaet` das nach § 33 Abs 2 AVG verschobene (Lesart, siehe Dateikopf). Eine andere Frist nach Abs 10 verlängert beide,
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

/-- Der Erlass am Tag `tag` bei den Enden `(frueh, spaet)`: vor dem frühesten Ende `nein`, nach dem spätesten `ja`,
    dazwischen `offen`. -/
def erlassVorEnde (fs : Datum × Datum) (tag : Datum) : Grundlagen.Wertung.Wertung :=
  if Datum.lt tag fs.1 then .nein
  else if Datum.lt fs.2 tag then .ja
  else .offen

/-- Darf die technische Vorschrift am Tag `tag` erlassen oder angewendet werden (§ 4 Abs 1, mit Verlängerung nach
    Abs 2, vorzeitigem Ende nach Abs 3 und Ausnahme nach Abs 4)? Ein Eingang vor dem Geltungsbeginn ist `offen`.
    Eine Ausnahme `ja` gibt `ja`, soweit keine andere Frist (`andereFrist`) läuft; bei der Ausnahme `offen` gibt es `ja` nur, wenn die Frist schon abgelaufen ist. -/
def erlassenZulaessig (l : Lage) (tag : Datum) : Grundlagen.Wertung.Wertung :=
  if Datum.lt l.eingang geltungsbeginn then .offen
  else
    let p := erlassVorEnde (endenBereich l) tag
    match l.ausnahme with
    | .ja => (match l.andereFrist with
      | none => .ja
      | some a => erlassVorEnde (a, a) tag)
    | .nein => p
    | .offen =>
      if p = .ja then .ja
      else match l.andereFrist with
        | some a => if erlassVorEnde (a, a) tag = .nein then .nein else .offen
        | none => .offen

theorem bgldnotifg_verlaengerung_ueber_grundfrist (a : Ausloeser) (h : a ≠ .keiner) :
    dauerMonate .keiner < dauerMonate a := by
  cases a <;> first | exact absurd rfl h | decide

theorem bgldnotifg_ratStandpunkt_nach_kommissionAbsicht :
    dauerMonate .kommissionAbsicht < dauerMonate .ratStandpunkt := by decide

theorem bgldnotifg_nein_nur_vor_fruehestem_ende (fs : Datum × Datum) (tag : Datum)
    (h : erlassVorEnde fs tag = .nein) : Datum.lt tag fs.1 = true := by
  unfold erlassVorEnde at h
  split at h
  · assumption
  · split at h
    · cases h
    · cases h

theorem bgldnotifg_ja_nur_nach_spaetem_ende (fs : Datum × Datum) (tag : Datum)
    (h : erlassVorEnde fs tag = .ja) : Datum.lt fs.2 tag = true := by
  unfold erlassVorEnde at h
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

/-- Beispiel: Kommission verzichtet am 1. Juni 2027 auf ihre Absicht (Z 4): die Frist endet vorzeitig, nicht verschoben. -/
def beispielVorzeitig : Lage :=
  { eingang := ⟨2027, 1, 15⟩, ausloeser := .kommissionAbsicht, stellungnahme := .keine, vorzeitig := some ⟨2027, 6, 1⟩,
    ausnahme := .nein, andereFrist := none }

/-- Beispiel: Eingang am 1. Juni 2016, also vor dem Geltungsbeginn der geprüften Fassung. -/
def beispielAlteFassung : Lage :=
  { eingang := ⟨2016, 6, 1⟩, ausloeser := .keiner, stellungnahme := .keine, vorzeitig := none, ausnahme := .nein, andereFrist := none }

example : erlassenZulaessig beispielGrundfrist ⟨2027, 4, 14⟩ = .nein := by decide
example : erlassenZulaessig beispielGrundfrist ⟨2027, 4, 15⟩ = .offen := by decide
example : erlassenZulaessig beispielGrundfrist ⟨2027, 4, 16⟩ = .ja := by decide
example : erlassenZulaessig beispielSamstagPfingsten ⟨2027, 5, 14⟩ = .nein := by decide
example : erlassenZulaessig beispielSamstagPfingsten ⟨2027, 5, 15⟩ = .offen := by decide
example : erlassenZulaessig beispielSamstagPfingsten ⟨2027, 5, 18⟩ = .offen := by decide
example : erlassenZulaessig beispielSamstagPfingsten ⟨2027, 5, 19⟩ = .ja := by decide
example : erlassenZulaessig beispielVorzeitig ⟨2027, 5, 31⟩ = .nein := by decide
example : erlassenZulaessig beispielVorzeitig ⟨2027, 6, 1⟩ = .offen := by decide
example : erlassenZulaessig beispielVorzeitig ⟨2027, 6, 2⟩ = .ja := by decide
example : erlassenZulaessig { beispielGrundfrist with ausnahme := .ja } ⟨2027, 4, 14⟩ = .ja := by decide
example : erlassenZulaessig { beispielGrundfrist with ausnahme := .offen } ⟨2027, 4, 14⟩ = .offen := by decide
example : erlassenZulaessig beispielAlteFassung ⟨2016, 12, 1⟩ = .offen := by decide

/-- Beispiel: Verzicht der Kommission schon am 1. März 2027 bei Eingang am 15. Februar 2027: es bleibt die Dreimonatsfrist
    mit Ende am Samstag, 15. Mai 2027, samt der Lesart zum Feiertag. -/
def beispielFruehVerzichtet : Lage :=
  { beispielSamstagPfingsten with ausloeser := .kommissionAbsicht, vorzeitig := some ⟨2027, 3, 1⟩ }

example : erlassenZulaessig beispielFruehVerzichtet ⟨2027, 5, 14⟩ = .nein := by decide
example : erlassenZulaessig beispielFruehVerzichtet ⟨2027, 5, 16⟩ = .offen := by decide
example : erlassenZulaessig beispielFruehVerzichtet ⟨2027, 5, 19⟩ = .ja := by decide
-- Daneben eine ausführliche Stellungnahme (sechs Monate): das vorzeitige Ende berührt sie nicht.
example : erlassenZulaessig { beispielVorzeitig with stellungnahme := .sonst } ⟨2027, 6, 2⟩ = .nein := by decide
example : erlassenZulaessig { beispielVorzeitig with stellungnahme := .sonst } ⟨2027, 7, 16⟩ = .ja := by decide
-- Eine andere Frist steht auch bei offener Ausnahme fest.
example : erlassenZulaessig { beispielGrundfrist with ausnahme := .offen, andereFrist := some ⟨2027, 6, 30⟩ } ⟨2027, 6, 29⟩ = .nein := by decide
example : erlassenZulaessig { beispielGrundfrist with ausnahme := .offen, andereFrist := some ⟨2027, 6, 30⟩ } ⟨2027, 6, 30⟩ = .offen := by decide

end AustrianLawLean.BgldNotifG
