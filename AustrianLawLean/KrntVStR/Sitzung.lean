import AustrianLawLean.KrntVStR.Gemeinderat
import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Villacher Stadtrecht 1998 (K-VStR): Einberufung, Beschlussfähigkeit und Beschlussfassung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Villacher Stadtrecht 1998 - K-VStR 1998, Gesetzesnummer `10000278`, Fassung vom 31. Dezember 2026, CC BY 4.0.
Fassung: Gesetzesnummer `10000278`, § 36 (`LKT40017268`), § 38 (`LKT40017270`), § 39 (`LKT40015701`).

Zitate (wörtlich, Auszüge):

* **§ 36 Abs 1:** „Der Bürgermeister ist verpflichtet, ohne Verzug eine Sitzung einzuberufen, wenn wenigstens elf Mitglieder des
  Gemeinderates dies unter Vorschlag der Tagesordnung verlangen.“
* **§ 36 Abs 2:** „Die Einberufung zu den Sitzungen ist den Mitgliedern des Gemeinderates unter Bekanntgabe der Tagesordnung
  mindestens eine Woche, in dringenden Fällen mindestens 24 Stunden vor der Sitzung gegen Nachweis zuzustellen.“
* **§ 38 Abs 1:** „Der Gemeinderat ist, sofern das Stadtrecht nicht anderes bestimmt, beschlußfähig, wenn der Bürgermeister oder sein
  Stellvertreter und mehr als die Hälfte der sonstigen Mitglieder des Gemeinderates anwesend sind.“
* **§ 38 Abs 2:** „Ist der Gemeinderat nicht beschlußfähig, so hat der Bürgermeister eine zweite Sitzung mit den noch unerledigten
  Tagesordnungspunkten einzuberufen, die innerhalb von zwei Wochen anzuberaumen ist. Bei dieser Sitzung ist der Gemeinderat
  beschlußfähig, wenn mit dem Bürgermeister oder seinem Stellvertreter mindestens die Hälfte seiner Mitglieder anwesend ist.“
* **§ 38 Abs 3:** „Werden die Bestimmungen der Abs. 1 und 2 nicht beachtet, so gilt § 36 Abs. 4 sinngemäß.“ Nach § 36 Abs 4 haben
  unter Nichtbeachtung gefaßte Beschlüsse „keine rechtliche Wirkung“.
* **§ 39 Abs 1:** „Für einen Beschluß ist, sofern das Stadtrecht nicht anderes bestimmt, die einfache Mehrheit der in beschlußfähiger
  Anzahl anwesenden Mitglieder des Gemeinderates erforderlich.“
* **§ 39 Abs 2:** „Stimmenthaltung und Erklärungen, weder zuzustimmen noch abzulehnen, gelten als Ablehnung.“

## Geltungsbeginn

Modelliert ist die heute geltende Fassung der Paragraphen 36, 38 und 39 ab 1. Jänner 2023. Die früheren Fassungen von § 36, § 38 und § 39 (bis
31. Dezember 2022) sind nicht gelesen: Für einen Stichtag vor dem 1. Jänner 2023
antworten alle Funktionen mit `none`.

## Novelle LGBl. Nr. 72/2026

Die Novelle vom 19. November 2026 fügt nach § 36 Abs 2 den Abs 2a ein (Abberaumung einer Sitzung) und ändert weitere
Bestimmungen, nicht aber § 36 Abs 1 und 2 und die §§ 38 und 39. Die konsolidierte Fassung im RIS enthält sie beim Abruf
noch nicht. *Abs 2a ist nicht modelliert.*

## Rechtsprechung

Titel-Abfrage ‚Villacher Stadtrecht 1998 - K-VStR‘ im nächtlichen Durchlauf (Vwgh, Lvwg, Vfgh) ohne Treffer; Justiz nicht abgefragt.

## Spannungen

Keine.

## Befunde

* Der Gemeinderat ist in jeder ersten Sitzung erst mit 24 Anwesenden beschlussfähig (ohne andere Quoren des Stadtrechts), weil der Bürgermeister als Mitglied
  dazuzählt und mehr als die Hälfte der 44 übrigen Mitglieder hinzukommen muss. Bei der zweiten Sitzung genügen 23
  (`zweite_schon_bei_23`).
* Ein Beschluss, der ohne Beschlussfähigkeit gefasst wird, hat nach dem Gesetz keine Wirkung; das Modell gibt dafür `unwirksam`
  aus und nicht `abgelehnt` (`beschluss`).

## Annahmen

* Der Bürgermeister (oder sein Stellvertreter, § 38 Abs 1) ist Mitglied des Gemeinderates. Der Vorsitz zählt zu den anwesenden
  Mitgliedern, die abstimmen (Lesart: kein Ausschluss vom Stimmrecht im Text genannt).
* Die „sonstigen Mitglieder“ sind 44 der 45; mehr als die Hälfte davon sind mindestens 23.
* `anwesend` zählt Befangene (§ 40) nicht mit; das ist vorab zu prüfen.
* Abweichende Anwesenheits- und Mehrheitsquoren des Stadtrechts sind nicht gerechnet, etwa § 46 Abs 5 und § 90 Abs 3 (zwei
  Drittel), § 68 Abs 1 (drei Viertel), §§ 18 Abs 2, 26 Abs 5, 37 Abs 1, 42 Abs 2, 91 Abs 3b und Wahlen (abgegebene Stimmen).
* „Mindestens eine Woche“ sind 168 Stunden, „mindestens 24 Stunden“ sind 24 Stunden zwischen Zustellung und Sitzungsbeginn.
  Dazwischen entscheidet, ob die Sitzung dringend ist (Wertung, Eingabe).
* Einfache Mehrheit der anwesenden Mitglieder: mehr als die Hälfte der Anwesenden stimmt zu (Lesart, die § 39 Abs 2 bestätigt,
  wonach Enthaltung als Ablehnung gilt; siehe auch `AustrianLawLean.GemeindeOrdnung.Beschluss`).

## Nicht modelliert

* § 36 Abs 3 bis 6 (Vorsitz, Ungültigkeit, Tagesordnungsbeschluss mit zwei Dritteln, Teilnahme des Magistratsdirektors): § 36
  Abs 5 hat eigene Zweidrittelregel, nicht gerechnet.
* § 36 Abs 2 Zustellungsart (Ersatzzustellung, elektronische Übermittlung mit Zustimmung) und die Ersatzmitglieder-Einberufung.
* § 37 (Öffentlichkeit, Ausschluss mit zwei Dritteln), § 40 (Befangenheit), § 41 bis 50 (Anträge, Fragestunde, Niederschrift).
* § 36 Abs 1: Vorschlag der Tagesordnung und Angabe des Grundes beim Verlangen sind Eingaben, die das Modell nicht prüft (`einberufungVerlangt` prüft nur die Zahl der Verlangenden).
* § 38 Abs 4: Abs 1 und 2 gelten auch für Wahlen und Gelöbnis; das Modell rechnet Wahlen nicht gesondert.
* § 39 Abs 3 (Beschluss unter Verletzung von § 39 Abs 1) und die Folgen nach § 36 Abs 4 sind nicht gerechnet; `unwirksam` steht nur für die fehlende Beschlussfähigkeit (§ 38 Abs 3).
* @nicht-modelliert 10000278/p36/abs2/satz2: Ersatzzustellung nach § 16 ZustG (Zustellart, nicht gerechnet).
* @nicht-modelliert 10000278/p36/abs2/satz3: Übermittlung in anderer technischer Weise mit schriftlicher Zustimmung (Zustellart).
* @nicht-modelliert 10000278/p36/abs2/satz4: die Sendebestätigung gilt dann als Zustellnachweis (Nachweisfrage).
* @nicht-modelliert 10000278/p36/abs2/satz5: mündliche oder telefonische Einberufung der Ersatzmitglieder in dringenden Fällen (Verfahren).
* @nicht-modelliert 10000278/p36/abs2/satz6: Kundmachung von Zeit, Ort und Tagesordnung an der Amtstafel und im Internet; keine Rechtsfolge für den Beschluss in den gerechneten Absätzen.
* @nicht-modelliert 10000278/p36/abs3: Vorsitz durch den Bürgermeister oder seinen Stellvertreter (Personenfrage).
* @nicht-modelliert 10000278/p36/abs4: Folgen eines Beschlusses unter Verletzung des Vorsitzes (Rechtsfolge, nicht gerechnet).
* @nicht-modelliert 10000278/p36/abs5: Tagesordnungsbeschluss mit zwei Dritteln (eigene Mehrheit, nicht gerechnet).
* @nicht-modelliert 10000278/p36/abs5a: Reihung der Personalangelegenheiten (Verfahren).
* @nicht-modelliert 10000278/p36/abs5b: Vorberatung im Ausschuss vor der Behandlung (Verfahren).
* @nicht-modelliert 10000278/p36/abs5c: Berichterstattung durch das Ersatzmitglied (Personenfrage).
* @nicht-modelliert 10000278/p36/abs6: Teilnahme des Magistratsdirektors und sonstiger Bediensteter (Personenfrage).
* @nicht-modelliert 10000278/p38/abs3: Folge der Verletzung nach § 36 Abs 4 (keine rechtliche Wirkung): ausgegeben wird nur der Ausgang `unwirksam` für eine nicht beschlussfähige Abstimmung; Nichtigkeit der Bescheide nicht gerechnet.
* @nicht-modelliert 10000278/p38/abs4: Wahlen und Gelöbnis gelten wie Abs 1 und 2 (Anwendung auf Wahlen nicht gesondert gerechnet).
* @nicht-modelliert 10000278/p39/abs3: Folgen nach § 36 Abs 4 (siehe § 38 Abs 3).
-/

-- Modultabelle: §§ 36 Abs 1 und 2, 38, 39 K-VStR | `zweite_schon_bei_23`, `beschlussfaehigErsteW_mono`

namespace AustrianLawLean.KrntVStR.Sitzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.KrntVStR.Gemeinderat (mitglieder)

/-- Geltungsbeginn der modellierten Fassungen der §§ 36, 38 und 39. -/
def beginn : Datum := ⟨2023, 1, 1⟩

/-- Ausgang eines Beschlusses: angenommen, abgelehnt, unwirksam (ohne Beschlussfähigkeit, § 38 Abs 3, § 36 Abs 4), offen. -/
inductive Ausgang where
  | angenommen
  | abgelehnt
  | unwirksam
  | offen
  deriving DecidableEq, Repr

/-- Beschlussfähigkeit in der ersten Sitzung nach § 38 Abs 1: der Bürgermeister oder sein Stellvertreter (`vorsitzDa`)
und mehr als die Hälfte der 44 sonstigen Mitglieder sind anwesend. `anwesend` zählt alle Anwesenden, auch den Vorsitz.
    @key 10000278/p38/abs1 -/
def beschlussfaehigErsteW (vorsitzDa : Bool) (anwesend : Nat) : Wertung :=
  pruefeZahl anwesend mitglieder
    (vorsitzDa && decide (1 ≤ anwesend) && mehrAlsHaelfteDerMitglieder (anwesend - 1) (mitglieder - 1))

/-- Beschlussfähigkeit in der zweiten Sitzung nach § 38 Abs 2: mit dem Vorsitz mindestens die Hälfte der Mitglieder. Setzt voraus, dass die zweite Sitzung nach § 38 Abs 2 einberufen ist: nur die unerledigten
Punkte, innerhalb von zwei Wochen, mit Hinweis in der Einberufung; diese Bedingungen prüft die Funktion nicht.
    @key 10000278/p38/abs2/satz2 -/
def beschlussfaehigZweiteW (vorsitzDa : Bool) (anwesend : Nat) : Wertung :=
  pruefeZahl anwesend mitglieder (vorsitzDa && mindestensHaelfte anwesend mitglieder)

/-- Beschlussfähigkeit der ersten Sitzung mit Geltungsbeginn; davor `none`. -/
def beschlussfaehigErste (stichtag : Datum) (vorsitzDa : Bool) (anwesend : Nat) : Option Wertung :=
  seit beginn stichtag (beschlussfaehigErsteW vorsitzDa anwesend)

/-- Beschlussfähigkeit der zweiten Sitzung mit Geltungsbeginn; davor `none`. -/
def beschlussfaehigZweite (stichtag : Datum) (vorsitzDa : Bool) (anwesend : Nat) : Option Wertung :=
  seit beginn stichtag (beschlussfaehigZweiteW vorsitzDa anwesend)

/-- § 38 Abs 2 Satz 1 und 3, Abs 3: Ist die zweite Sitzung so einberufen, dass Beschlüsse wirken können? Die Einberufung
nennt nur die noch unerledigten Punkte (`nurUnerledigte`), die Sitzung findet innerhalb von zwei Wochen statt und die
Einberufung weist darauf hin (`hinweis`). Lesart: Die zwei Wochen zählen ab der ersten, nicht beschlussfähigen Sitzung,
14 Tage; fällt das Ende auf einen freien Tag, ist bis zum nächsten Werktag `offen`. Fehlt etwas, gilt § 36 Abs 4 sinngemäß
(`nein`: keine rechtliche Wirkung). `none` vor dem 1. Jänner 2023.
    @key 10000278/p38/abs2/satz1
    @key 10000278/p38/abs2/satz3 -/
def zweiteSitzungOrdnungsgemaess (stichtag ersteSitzung zweiteSitzung : Datum) (nurUnerledigte hinweis : Bool) :
    Option Wertung :=
  seit beginn stichtag
    ((Wertung.ofBool (nurUnerledigte && hinweis && Datum.lt ersteSitzung zweiteSitzung)).und
      (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage ersteSitzung 14) zweiteSitzung))

/-- Verlangen auf Einberufung nach § 36 Abs 1: „wenigstens elf Mitglieder“. Der Vorschlag der Tagesordnung ist hier nicht geprüft
(Eingabe, siehe Dateikopf). Mehr Verlangende als Mitglieder sind unmöglich: `offen`.
    @key 10000278/p36/abs1 -/
def einberufungVerlangt (stichtag : Datum) (verlangende : Nat) : Option Wertung :=
  seit beginn stichtag (pruefeZahl verlangende mitglieder (decide (11 ≤ verlangende)))

/-- Vorlauf der Einberufung nach § 36 Abs 2 in Stunden zwischen Zustellung und Sitzungsbeginn: mindestens 168
Stunden (eine Woche) genügen immer, weniger als 24 nie; dazwischen nur in dringenden Fällen (`dringend`, Wertung).
    @key 10000278/p36/abs2/satz1 -/
def vorlauf (dringend : Wertung) (stunden : Nat) : Wertung :=
  if stunden < 24 then .nein else if 168 ≤ stunden then .ja else dringend

/-- Vorlauf der Einberufung mit Geltungsbeginn; davor `none`. -/
def einberufungVorlauf (stichtag : Datum) (dringend : Wertung) (stunden : Nat) : Option Wertung :=
  seit beginn stichtag (vorlauf dringend stunden)

/-- Ausgang einer Abstimmung (§ 39 Abs 1 und 2): ohne Beschlussfähigkeit `unwirksam`, sonst die einfache Mehrheit der
anwesenden Mitglieder mit Gleichstand als Ablehnung. `ja` sind die Zustimmenden, `anwesend` alle Anwesenden (auch Enthaltungen).
Gilt nur, soweit das Stadtrecht nichts anderes bestimmt (§ 39 Abs 1 Satz 1): Andere Quoren (siehe Annahmen) sind hier nicht gerechnet. Mehr Anwesende als Mitglieder: `offen`.
    @key 10000278/p39/abs1 @key 10000278/p39/abs2 -/
def beschluss (stichtag : Datum) (beschlussfaehig : Wertung) (ja anwesend : Nat) : Option Ausgang :=
  seit beginn stichtag
    (if mitglieder < anwesend then .offen else match beschlussfaehig with
      | .ja =>
        match einfacheMehrheit ja anwesend with
        | .angenommen => .angenommen
        | .abgelehnt => .abgelehnt
        | .offen => .offen
      | .nein => .unwirksam
      | .offen => .offen)

/-- Die Zahl der Anwesenden, die die erste Sitzung beschlussfähig macht, ist 24 (Vorsitz und 23 weitere). -/
theorem erste_braucht_24 : beschlussfaehigErsteW true 23 = .nein ∧ beschlussfaehigErsteW true 24 = .ja := by decide +kernel

/-- Die zweite Sitzung ist schon mit 23 Anwesenden (mit dem Vorsitz) beschlussfähig, die erste noch nicht. -/
theorem zweite_schon_bei_23 : beschlussfaehigZweiteW true 23 = .ja ∧ beschlussfaehigErsteW true 23 = .nein := by
  decide +kernel

/-- Mehr Anwesende ändern die Beschlussfähigkeit der ersten Sitzung nicht zum Schlechteren: für jede mögliche Zahl der Anwesenden
(0 bis 44) gilt: ist die Zahl beschlussfähig, dann auch die nächsthöhere (höchstens 45) (Prüfung über alle Fälle, `decide`). -/
theorem beschlussfaehigErsteW_mono : ∀ a < 45, beschlussfaehigErsteW true a = .ja → beschlussfaehigErsteW true (a + 1) = .ja := by
  decide +kernel

/-- Beispiel: Ein Beschluss mit 3 Zustimmungen von 4 Anwesenden ist angenommen, mit 2 von 4 (Gleichstand) abgelehnt. -/
example : beschluss ⟨2026, 12, 31⟩ .ja 3 4 = some .angenommen ∧ beschluss ⟨2026, 12, 31⟩ .ja 2 4 = some .abgelehnt := by
  decide +kernel

/-- Beispiel: ohne Beschlussfähigkeit ist ein Beschluss unwirksam; ist sie nicht entschieden, bleibt er offen. -/
example : beschluss ⟨2026, 12, 31⟩ .nein 40 45 = some .unwirksam ∧ beschluss ⟨2026, 12, 31⟩ .offen 40 45 = some .offen := by
  decide +kernel

/-- Mehr Anwesende als Mitglieder sind unmöglich. -/
example : beschluss ⟨2026, 12, 31⟩ .ja 40 60 = some .offen := by decide +kernel

/-- Beispiel: vor dem 1. Jänner 2023 gibt es keine Antwort. -/
example : beschluss ⟨2022, 12, 31⟩ .ja 3 4 = none ∧ beschlussfaehigErste ⟨2022, 12, 31⟩ true 24 = none := by
  decide +kernel

/-- Beispiel: elf Verlangende genügen (45 Mitglieder), zehn nicht. -/
example : einberufungVerlangt ⟨2026, 12, 31⟩ 11 = some .ja ∧ einberufungVerlangt ⟨2026, 12, 31⟩ 10 = some .nein := by
  decide +kernel

/-- Beispiel: 168 Stunden (eine Woche) genügen; 167 Stunden genügen nur bei dringender Sitzung, 23 Stunden nie. -/
example : vorlauf .offen 168 = .ja ∧ vorlauf .ja 167 = .ja ∧ vorlauf .nein 167 = .nein ∧ vorlauf .ja 23 = .nein := by
  decide +kernel

/-- Ohne Hinweis in der Einberufung ist die zweite Sitzung nie ordnungsgemäß. -/
theorem ohne_hinweis_nicht_ordnungsgemaess (s a b : Datum) (n : Bool) (h : Datum.lt s beginn = false) :
    zweiteSitzungOrdnungsgemaess s a b n false = some .nein := by
  have hb : Datum.le beginn s = true := by
    unfold Datum.le
    unfold Datum.lt at h
    simp at h ⊢
    omega
  simp [zweiteSitzungOrdnungsgemaess, seit, hb, Wertung.ofBool, Wertung.und]

/-- Erste Sitzung am 1. März 2027: am 15. März (Montag, 14 Tage) ordnungsgemäß, am 16. März nicht. -/
example : zweiteSitzungOrdnungsgemaess ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ true true = some .ja ∧
    zweiteSitzungOrdnungsgemaess ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ true true = some .nein := by decide +kernel
/-- Endet die Frist an einem Samstag (6. März), ist der Montag offen. -/
example : zweiteSitzungOrdnungsgemaess ⟨2027, 2, 20⟩ ⟨2027, 2, 20⟩ ⟨2027, 3, 8⟩ true true = some .offen := by decide +kernel
/-- Ohne die übrigen Bedingungen oder mit einer Sitzung am selben Tag: nicht. -/
example : zweiteSitzungOrdnungsgemaess ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ false true = some .nein ∧
    zweiteSitzungOrdnungsgemaess ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ true true = some .nein ∧
    zweiteSitzungOrdnungsgemaess ⟨2022, 12, 31⟩ ⟨2022, 12, 1⟩ ⟨2022, 12, 8⟩ true true = none := by decide +kernel

end AustrianLawLean.KrntVStR.Sitzung
