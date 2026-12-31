import AustrianLawLean.Landtag.Fristen

/-!
# Salzburg: Anfragen, Fragestunde, Dringlichkeit und Befragung im Landtag (LTGOG)

Keine Rechtsauskunft. Siehe README.

Quelle: Salzburger Landtags-Geschäftsordnungsgesetz (LTGOG, Gesetzesnummer 10001124). Fassungen (RIS-Text vom 30. 12. 2026):
§ 24a `LSB40028120` (seit 1. Dezember 2022), § 63 `LSB40009249` (seit 1. Mai 2008), § 64 `LSB12014172` (seit 27. April 1999), § 74 `LSB40000329` (seit 15. September 1999), § 76 `LSB40009250` (seit 1. Mai 2008),
§ 77 `LSB40029277` (seit 1. Juli 2025), § 78 `LSB40021329` (seit 13. Juni 2018), § 78a `LSB40029278` (seit 1. Juli 2025),
§ 79 `LSB40029279` und § 80 `LSB40029280` (seit 1. Juli 2025).
Wortlaut der gerechneten Sätze:

* § 77 Abs 1: „Der Befragte hat längstens binnen sechs Wochen vom Zeitpunkt der Zustellung der schriftlichen Anfrage an gerechnet
  im Landtag Antwort zu geben oder die Anfrage dem Landtag schriftlich zu beantworten“; „Im Fall einer Beauftragung gemäß § 74
  Abs. 1 vorletzter Satz verlängert sich die Frist um eine Woche.“; „Der Anfragesteller kann bis spätestens 12:00 Uhr des Tages
  vor der Sitzung verlangen, dass die Antwort mündlich gegeben wird.“
* § 77 Abs 1a: „Ist die Beantwortung der Anfrage oder deren Ablehnung nicht innerhalb der Frist gemäß Abs. 1 erster Satz beim
  Landtag eingelangt und auch keine Mitteilung gemäß § 76 Abs. 3 erfolgt“.
* § 78 Abs 1: „bis spätestens 16:00 Uhr des 2. Tages vor der Sitzung des Landtages einzubringen“; Abs 2: „spätestens am 5. Tag,
  der dem Tag der Landtagssitzung folgt“; Abs 5: „binnen einer Woche und die Beantwortung bzw Ablehnung der Anfragen binnen zwei
  Wochen“.
* § 78a Abs 1: „Von den derselben Landtagspartei zugehörigen Mitgliedern des Landtages dürfen in einer Sitzung des Landtages nicht
  mehrere Anfragen an dasselbe Mitglied der Landesregierung gestellt werden.“
* § 63 Abs 2: „spätestens am 5. Tag, der dem Tag der Landtagssitzung folgt“; Abs 3: „längstens aber binnen drei Wochen“;
  § 64 Abs 2: „innerhalb von sechs Wochen ab Einlangen des Begehrens beim Amt der Landesregierung“.
* § 24a Abs 2: „bis spätestens 12:00 Uhr des 2. Tages vor der Wahl“.
* § 79 Abs 2: „längstens binnen sechs Wochen ab Zustellung“; § 80 Abs 3: „längstens binnen sechs Wochen ab Einbringung des
  Begehrens zu gewähren“, Abs 4: „innerhalb von längstens drei Wochen“ und „spätestens eine Woche vor der Sitzung“.

## Geltungsbeginn

Jede Funktion mit einer Frist nimmt das auslösende Ereignis als Datum und antwortet `none`, wenn es vor dem Beginn der
modellierten Fassung liegt. Frühere Fassungen der §§ 24a, 63, 77, 78, 78a, 79 und 80 sind nicht gelesen.

## Lesarten

* **Frühjahr 2020:** Die Hemmung der Fristen durch die COVID-19-Gesetze betrifft Verfahren vor Behörden und Gerichten, nicht
  die Geschäftsbehandlung eines Landtages; sie ist hier nicht gerechnet (Lesart).
* **Ende am Wochenende:** Nach vorne laufende Fristen: bis zum nächsten Werktag `offen`. Zeitpunkte vor einer Sitzung, die auf
  einen arbeitsfreien Tag fallen: nach 16:00 bzw. 12:00 des vorangehenden Werktages `offen`.
* **Verweis bei Übertragung:** Abs 1a nennt die Frist „gemäß Abs. 1 erster Satz“, also sechs Wochen; die Verlängerung um eine
  Woche steht im zweiten Satz. Ob der Verweis bei Übertragung schon in der siebenten Woche verlangt werden kann, ist `offen`.
* **Verweis (§ 77 Abs 1a):** Für die Form der Einbringung gilt § 60 Abs 5 zweiter Satz. War die Antwortfrist beim Einbringen
  noch nicht abgelaufen, bei der Sitzung aber abgelaufen oder wegen eines Endes am arbeitsfreien Tag nicht sicher noch offen,
  ist das Ergebnis `offen`.
* **Zwischen den Sitzungen (§ 78 Abs 5):** Ob die Verlängerung um eine Woche bei Übertragung mitgilt, ist `offen`.

## Rechtsprechung

Keine gefunden: Die RIS-Suche nach dem Titel ‚Landtags-Geschäftsordnungsgesetz‘ beim VwGH, beim VfGH und bei den
Landesverwaltungsgerichten (Stand 31. Dezember 2026) ergab keinen Rechtssatz zu diesem Gesetz; auch die Suche nach der Norm
‚GO-LT‘ beim VwGH und beim VfGH blieb ohne Treffer.

## Befunde

* **Übertragung verlängert die Antwort, nicht klar den Verweis (`verweis_siebente_woche_offen`):** Nach Zustellung an einem
  Montag ist die Antwort bei Übertragung nach sechseinhalb Wochen noch rechtzeitig, der Verweis aber `offen`.
* **Verweigerung der Akteneinsicht ohne Beginn:** § 80 Abs 4 nennt keinen Beginn der drei Wochen
  (`verweigerungBegruendetRechtzeitig` antwortet darüber hinaus `offen`).
* **Dringliche zwischen den Sitzungen ist viel schneller:** Die Antwort ist dort in zwei Wochen fällig statt in sechs
  (`zwischenzeitlicheAntwortRechtzeitig`, `antwortRechtzeitig`).

## Nicht modelliert

* § 74 Abs 1 (Gegenstand und Zuständigkeit), § 76 Abs 1 und 2, § 77 Abs 1 dritter und vierter Satz und Abs 2 (Ausfertigung,
  Vertretung), § 78 Abs 3 (Reihenfolge), § 78a Abs 2, 4 bis 7 außer Zahl und Redezeit.
* § 24a Abs 3 bis 5 und die Unterstützung nach Abs 2; §§ 63, 64 nur die Fristen und die Redezeit.
* § 60 (Form der Anträge); § 79 Abs 1 und 3, § 80 Abs 1, 2 und 5 (wer begehren darf, Ausnahmen).

## Nicht modellierte Stellen

@nicht-modelliert 10001124/p24a/abs3: Ankündigung und Öffentlichkeit der Befragung.
@nicht-modelliert 10001124/p24a/abs4: Kreis der Frageberechtigten.
@nicht-modelliert 10001124/p24a/abs5: Übermittlung und Veröffentlichung der Lebensläufe, „unverzüglich“.
@nicht-modelliert 10001124/p64/abs1: sinngemäße Anwendung der §§ 56 und 57.
@nicht-modelliert 10001124/p77/abs2: Vertretung bei Verhinderung und Beantwortung in der nächsten Sitzung.
@nicht-modelliert 10001124/p78/abs3: Reihenfolge mehrerer dringlicher Anfragen.
@nicht-modelliert 10001124/p78a/abs4: Zurückstellung und Zuweisung zur schriftlichen Beantwortung.
@nicht-modelliert 10001124/p78a/abs5: Reihung der mündlichen Anfragen.
@nicht-modelliert 10001124/p78a/abs6: Aufruf in der Reihenfolge.
@nicht-modelliert 10001124/p79/abs1: Begehren um Auskunft: Berechtigung und Unterschrift.
@nicht-modelliert 10001124/p79/abs3: sinngemäße Anwendung der §§ 74 bis 76.
@nicht-modelliert 10001124/p80/abs1: Begehren um Akteneinsicht: Berechtigung und Unterschrift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: LTGOG Salzburg §§ 24a, 63, 64, 74, 76, 77, 78, 78a, 79, 80: Anfragen, Auskunft, Akteneinsicht, Verweis, Dringlichkeit, Fragestunde, Befragung | `antwortRechtzeitig`, `verweisVerlangbar`, `dringlicheEingebracht`, `verweis_siebente_woche_offen`

namespace AustrianLawLean.SLTGOG.Anfragen

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Landtag.Fristen

/-- Beginn der Fassung der §§ 77 und 78a. -/
def giltAb2025 : Datum := ⟨2025, 7, 1⟩

/-! ## Schriftliche Anfragen (§§ 74, 76, 77) -/

/-- § 74 Abs 2: begründet, eigenhändig unterschrieben vom Anfragesteller und einem weiteren Mitglied.
    @key 10001124/p74 -/
def anfrageFoermlich (begruendet : Bool) (unterschriften : Nat) : Bool := begruendet && decide (2 ≤ unterschriften)

/-- § 77 Abs 1: die Frist in Tagen: sechs Wochen, bei Übertragung durch den Landeshauptmann sieben.
    @key 10001124/p77/abs1 -/
def antwortFristTage (uebertragen : Bool) : Nat := if uebertragen then 49 else 42

/-- § 77 Abs 1: Kam die Antwort oder die begründete Ablehnung am `eingang` rechtzeitig nach Zustellung am `zugestellt`?
    @key 10001124/p77/abs1 -/
def antwortRechtzeitig (uebertragen : Bool) (zugestellt eingang : Datum) : Option Wertung :=
  if giltAb2025.le zugestellt then some (rechtzeitig (zugestellt.toTag + antwortFristTage uebertragen) eingang.toTag) else none

/-- § 76 Abs 3: Unterrichtung über die Unzuständigkeit binnen zwei Wochen ab Zustellung.
    @key 10001124/p76 -/
def mitteilungRechtzeitig (zugestellt mitgeteilt : Datum) : Option Wertung :=
  if (⟨2008, 5, 1⟩ : Datum).le zugestellt then some (rechtzeitig (zugestellt.toTag + 14) mitgeteilt.toTag) else none

/-- Bis zur Minute `uhr` des zweiten Tages vor `sitzung`; fällt er auf einen arbeitsfreien Tag, ist der Zeitraum nach dem
    vorangehenden Werktag `offen`. -/
def vorSitzung (sitzung tag : Datum) (minute uhr : Nat) : Wertung :=
  let letzter := sitzung.toTag - 2
  let spaet : Bool := decide (letzter < tag.toTag) || (tag.toTag == letzter && decide (uhr < minute))
  let frueh := letzterWerktagBis letzter
  let sicher : Bool := decide (tag.toTag < frueh) || (tag.toTag == frueh && decide (minute ≤ uhr))
  if spaet then .nein else if sicher then .ja else .offen

/-- § 77 Abs 1a: Kann am Tag `sitzung` (der nächsten Sitzung) der Verweis verlangt werden? `eingang` ist der Tag der Antwort
    oder Ablehnung, `none`, wenn nichts kam; `mitteilung` die Mitteilung nach § 76 Abs 3. Bei Übertragung ist zwischen der
    sechsten und der siebenten Woche zu rechnen, beide Lesarten, `offen`, wo sie verschieden ausgehen. Für die Einbringung
    gilt § 60 Abs 5 zweiter Satz: in der vorbereitenden Präsidialkonferenz (`konferenz`, `inKonferenz`), sonst bis 16 Uhr des
    zweiten Tages vor der Sitzung (`eingebracht`, `minute`). Ist die Antwortfrist bei der Einbringung noch nicht abgelaufen,
    bei der Sitzung aber abgelaufen oder wegen eines Endes am arbeitsfreien Tag nicht sicher noch offen, ist das Ergebnis
    `offen`.
    @key 10001124/p77/abs1a -/
def verweisVerlangbar (uebertragen mitteilung konferenz inKonferenz : Bool) (zugestellt sitzung eingebracht : Datum)
    (minute : Nat) (eingang : Option Datum) : Option Wertung :=
  if giltAb2025.le zugestellt then
    let versaeumt (tage : Nat) : Wertung :=
      let ende := zugestellt.toTag + tage
      let zuSpaet := match eingang with
        | none => Wertung.ja
        | some e => Wertung.nicht (rechtzeitig ende e.toTag)
      let abgelaufen := if rechtzeitig ende eingebracht.toTag == .nein then Wertung.ja
        else if rechtzeitig ende sitzung.toTag != .ja then .offen else .nein
      Wertung.und abgelaufen zuSpaet
    let w := if uebertragen then
        (if versaeumt 42 == versaeumt 49 then versaeumt 42 else .offen)
      else versaeumt 42
    let form := if konferenz then Wertung.ofBool inKonferenz else vorSitzung sitzung eingebracht minute 960
    some (Wertung.und (Wertung.und (Wertung.ofBool (!mitteilung)) form) w)
  else none

/-- § 77 Abs 1 letzter Satz: Das Verlangen nach mündlicher Antwort kam am `tag` zur Minute `minute`; die Sitzung ist am
    `sitzung`. Bis 12:00 Uhr des Vortages.
    @key 10001124/p77/abs1 -/
def muendlichVerlangtRechtzeitig (sitzung tag : Datum) (minute : Nat) : Option Wertung :=
  if giltAb2025.le sitzung then
    let letzter := sitzung.toTag - 1
    let spaet : Bool := decide (letzter < tag.toTag) || (tag.toTag == letzter && decide (720 < minute))
    let frueh := letzterWerktagBis letzter
    let sicher : Bool := decide (tag.toTag < frueh) || (tag.toTag == frueh && decide (minute ≤ 720))
    some (if spaet then .nein else if sicher then .ja else .offen)
  else none

/-- § 77 Abs 3 (der Satz danach entfaltet nur diese Definition): Debatte nur, wenn mündlich geantwortet wurde oder eine Landtagspartei sie rechtzeitig begehrt.
    @key 10001124/p77/abs3 -/
def debatte (muendlichBeantwortet parteiBegehrtRechtzeitig : Bool) : Bool := muendlichBeantwortet || parteiBegehrtRechtzeitig

theorem debatte_nur_muendlich_oder_begehrt (m p : Bool) : debatte m p = true ↔ m = true ∨ p = true := by
  cases m <;> cases p <;> decide

/-! ## Dringliche Anfragen (§ 78) -/

/-- § 78 Abs 1: Berechtigt ist eine Landtagspartei mit mindestens zwei Mitgliedern, eine Anfrage je Sitzung, mit höchstens fünf
    Unterfragen, kurz begründeter Dringlichkeit und der Unterschrift nach Satz 4. `schonInSitzung` zählt die früheren Begehren der Partei.
    @key 10001124/p78/abs1 -/
def dringlicheZulaessig (mitglieder schonInSitzung unterfragen : Nat) (vorsitzUnterschrift dringlichkeitBegruendet : Bool) :
    Bool :=
  decide (2 ≤ mitglieder) && schonInSitzung == 0 && decide (unterfragen ≤ 5) && vorsitzUnterschrift && dringlichkeitBegruendet

/-- § 78 Abs 1 letzter Satz: Ist die Anfrage rechtzeitig eingebracht? Findet eine vorbereitende Präsidialkonferenz statt, ist
    sie dort einzubringen (`inKonferenz`), sonst bis 16:00 Uhr des zweiten Tages davor.
    @key 10001124/p78/abs1 -/
def dringlicheEingebracht (konferenz inKonferenz : Bool) (sitzung tag : Datum) (minute : Nat) : Option Wertung :=
  if (⟨2018, 6, 13⟩ : Datum).le sitzung then
    some (if konferenz then .ofBool inKonferenz else vorSitzung sitzung tag minute 960)
  else none

/-- § 78 Abs 2: Antwort in derselben Sitzung oder spätestens am fünften Tag nach dem Sitzungstag.
    @key 10001124/p78/abs2 -/
def dringlicheBeantwortungRechtzeitig (sitzung antwort : Datum) : Option Wertung :=
  if (⟨2018, 6, 13⟩ : Datum).le sitzung then some (rechtzeitig (sitzung.toTag + 5) antwort.toTag) else none

/-- § 78 Abs 4: Redezeit in Minuten in der Debatte über eine dringliche Anfrage: Anfragesteller und befragtes Mitglied zehn
    beim ersten Mal, alle anderen und weitere Wortmeldungen fünf.
    @key 10001124/p78/abs4 -/
def redezeitDringlich (anfragestellerOderBefragter erstmals : Bool) : Nat :=
  if anfragestellerOderBefragter && erstmals then 10 else 5

/-- § 78 Abs 4 Satz 1: Höchstdauer der Behandlung in Minuten. Die Replik des Befragten darf darüber hinausgehen.
    @key 10001124/p78/abs4 -/
def behandlungHoechstens : Nat := 45

/-- § 78 Abs 5: zwei dringliche Anfragen je Landtagspartei zwischen zwei Sitzungen.
    @key 10001124/p78/abs5 -/
def zwischenDringlicheZulaessig (schon : Nat) : Bool := decide (schon < 2)

/-- § 78 Abs 5: Antwort zwischen den Sitzungen binnen zwei Wochen. § 77 Abs 1 gilt sinngemäß; ob dazu auch die Verlängerung
    um eine Woche bei Übertragung gehört, sagt der Text nicht, darum ist die dritte Woche dann `offen`.
    @key 10001124/p78/abs5 -/
def zwischenzeitlicheAntwortRechtzeitig (uebertragen : Bool) (zugestellt eingang : Datum) : Option Wertung :=
  if (⟨2018, 6, 13⟩ : Datum).le zugestellt then
    let zwei := rechtzeitig (zugestellt.toTag + 14) eingang.toTag
    let drei := rechtzeitig (zugestellt.toTag + 21) eingang.toTag
    some (if uebertragen && zwei != drei then .offen else zwei)
  else none

/-- § 78 Abs 5: Mitteilung nach § 76 Abs 3 zwischen den Sitzungen binnen einer Woche.
    @key 10001124/p78/abs5 -/
def zwischenzeitlicheMitteilungRechtzeitig (zugestellt mitgeteilt : Datum) : Option Wertung :=
  if (⟨2018, 6, 13⟩ : Datum).le zugestellt then some (rechtzeitig (zugestellt.toTag + 7) mitgeteilt.toTag) else none

/-! ## Fragestunde (§ 78a) -/

/-- § 78a Abs 1 letzter Satz und Abs 2: höchstens zwei Unterfragen, und dieselbe Partei darf in einer Sitzung nicht mehrere
    Anfragen an dasselbe Regierungsmitglied stellen (`parteiSchonAnDasMitglied` zählt die früheren).
    @key 10001124/p78a/abs1
    @key 10001124/p78a/abs2 -/
def muendlicheAnfrageZulaessig (unterfragen parteiSchonAnDasMitglied : Nat) : Bool :=
  decide (unterfragen ≤ 2) && parteiSchonAnDasMitglied == 0

/-- § 78a Abs 3: wie bei der dringlichen Anfrage.
    @key 10001124/p78a/abs3 -/
def muendlicheEingebracht (konferenz inKonferenz : Bool) (sitzung tag : Datum) (minute : Nat) : Option Wertung :=
  if giltAb2025.le sitzung then
    some (if konferenz then .ofBool inKonferenz else vorSitzung sitzung tag minute 960)
  else none

/-- § 78a Abs 7: Zahl der Zusatzfragen.
    @key 10001124/p78a/abs7 -/
def zusatzfragen : Nat := 2
/-- § 78a Abs 7: Redezeit der Antwort und der abschließenden Ausführungen in Minuten.
    @key 10001124/p78a/abs7 -/
def redezeitAntwort : Nat := 5
def redezeitSchlusswort : Nat := 2

/-! ## Auskunftsbegehren und Akteneinsicht (§§ 79, 80) -/

/-- § 79 Abs 2: Dem Auskunftsbegehren ist längstens binnen sechs Wochen ab Zustellung zu entsprechen oder es ist mit Gründen
    abzulehnen.
    @key 10001124/p79/abs2 -/
def auskunftRechtzeitig (zugestellt erledigt : Datum) : Option Wertung :=
  if giltAb2025.le zugestellt then some (rechtzeitig (zugestellt.toTag + 42) erledigt.toTag) else none

/-- § 80 Abs 3: Die Akteneinsicht ist längstens binnen sechs Wochen ab Einbringung des Begehrens zu gewähren.
    @key 10001124/p80/abs3 -/
def akteneinsichtRechtzeitig (eingebracht gewaehrt : Datum) : Option Wertung :=
  if giltAb2025.le eingebracht then some (rechtzeitig (eingebracht.toTag + 42) gewaehrt.toTag) else none

/-- § 80 Abs 4: Die Verweigerung ist „innerhalb von längstens drei Wochen“ zu begründen; ab wann, sagt der Satz nicht.
    Binnen drei Wochen ab der Einbringung ist es in jeder Lesart rechtzeitig, danach `offen`; `nein` gibt die Funktion nie, weil
    ohne Beginn kein letzter Tag feststeht.
    @key 10001124/p80/abs4 -/
def verweigerungBegruendetRechtzeitig (eingebracht begruendet : Datum) : Option Wertung :=
  if giltAb2025.le eingebracht then
    some (if begruendet.toTag ≤ eingebracht.toTag + 21 then .ja else .offen)
  else none

/-- § 80 Abs 4: Die Debatte über die Verweigerung ist spätestens eine Woche vor der Sitzung zu verlangen. Fällt der Tag auf
    einen arbeitsfreien, ist die Zeit nach dem vorangehenden Werktag `offen`.
    @key 10001124/p80/abs4 -/
def debatteVerlangtRechtzeitig (sitzung verlangt : Datum) : Option Wertung :=
  if giltAb2025.le sitzung then
    let letzter := sitzung.toTag - 7
    some (if letzter < verlangt.toTag then .nein
      else if verlangt.toTag ≤ letzterWerktagBis letzter then .ja else .offen)
  else none

example : auskunftRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja ∧
    auskunftRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .nein ∧
    akteneinsichtRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja ∧
    akteneinsichtRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .nein ∧
    akteneinsichtRechtzeitig ⟨2025, 6, 30⟩ ⟨2025, 7, 1⟩ = none := by decide +kernel
example : verweigerungBegruendetRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 23⟩ = some .ja ∧
    verweigerungBegruendetRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 24⟩ = some .offen := by decide +kernel
example : debatteVerlangtRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 3, 4⟩ = some .ja ∧
    debatteVerlangtRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 3, 5⟩ = some .nein ∧
    debatteVerlangtRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 3, 8⟩ = some .offen := by decide +kernel

/-! ## Dringliche Anträge und Kostenschätzung (§§ 63, 64) -/

/-- § 63 Abs 1: höchstens fünf Minuten je Redner über die Dringlichkeit.
    @key 10001124/p63 -/
def redezeitDringlichkeit : Nat := 5

/-- § 63 Abs 2: Beschluss über den dringlichen Antrag spätestens am fünften Tag nach der Sitzung; nicht für Vorschläge zu
    Gesetzesbeschlüssen oder Gesetzesentschließungen (`gesetzesvorschlag`), für die Abs 3 gilt (`none`).
    @key 10001124/p63 -/
def dringlicherBeschlussRechtzeitig (gesetzesvorschlag : Bool) (sitzung beschluss : Datum) : Option Wertung :=
  if (⟨2008, 5, 1⟩ : Datum).le sitzung && !gesetzesvorschlag then
    some (rechtzeitig (sitzung.toTag + 5) beschluss.toTag)
  else none

/-- § 63 Abs 3: Vorberatung im Ausschuss „in der auf die Sitzung des Landtages nächstfolgenden Sitzung des Ausschusses,
    längstens aber binnen drei Wochen“. `naechsteAusschussSitzung` sagt, ob `ausschuss` der Tag dieser nächstfolgenden
    Sitzung ist.
    @key 10001124/p63 -/
def ausschussRechtzeitig (naechsteAusschussSitzung : Bool) (sitzung ausschuss : Datum) : Option Wertung :=
  if (⟨2008, 5, 1⟩ : Datum).le sitzung then
    some (Wertung.und (Wertung.ofBool naechsteAusschussSitzung) (rechtzeitig (sitzung.toTag + 21) ausschuss.toTag))
  else none

/-- § 64 Abs 2: Begehren der Kostenschätzung binnen vier Wochen nach Zuweisung.
    @key 10001124/p64/abs2 -/
def kostenschaetzungBegehrenRechtzeitig (zugewiesen begehrt : Datum) : Option Wertung :=
  if (⟨1999, 4, 27⟩ : Datum).le zugewiesen then some (rechtzeitig (zugewiesen.toTag + 28) begehrt.toTag) else none

/-- § 64 Abs 2: Die Beurteilung „soll“ innerhalb von sechs Wochen ab Einlangen beim Amt erfolgen.
    @key 10001124/p64/abs2 -/
def beurteilungImSollRahmen (eingelangt beurteilt : Datum) : Option Wertung :=
  if (⟨1999, 4, 27⟩ : Datum).le eingelangt then some (rechtzeitig (eingelangt.toTag + 42) beurteilt.toTag) else none

/-! ## Befragung der Kandidaten für die Landesregierung (§ 24a) -/

/-- § 24a Abs 2: Vorschlag bis 12:00 Uhr des zweiten Tages vor der Wahl.
    @key 10001124/p24a/abs2 -/
def befragungVorschlagRechtzeitig (wahl tag : Datum) (minute : Nat) : Option Wertung :=
  if (⟨2022, 12, 1⟩ : Datum).le wahl then some (vorSitzung wahl tag minute 720) else none

/-- § 24a Abs 1: Befragung mindestens einen Tag vor der Sitzung.
    @key 10001124/p24a/abs1 -/
def befragungVorSitzung (befragung sitzung : Datum) : Option Bool :=
  if (⟨2022, 12, 1⟩ : Datum).le sitzung then some (decide (befragung.toTag < sitzung.toTag)) else none

/-- § 24a Abs 6: Vorstellung fünf Minuten, zwei Fragen je Wahlpartei und Kandidat, zwei Minuten Antwort je Frage.
    @key 10001124/p24a/abs6 -/
def befragungVorstellungMinuten : Nat := 5
def befragungFragenJePartei : Nat := 2
def befragungAntwortMinuten : Nat := 2

/-! ## Beispiele -/

-- Zustellung am Montag, 2. März 2026: sechs Wochen enden am 13. April, sieben am 20. April.
example : antwortRechtzeitig false ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja ∧
    antwortRechtzeitig false ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .nein ∧
    antwortRechtzeitig true ⟨2026, 3, 2⟩ ⟨2026, 4, 20⟩ = some .ja ∧
    antwortRechtzeitig true ⟨2026, 3, 2⟩ ⟨2026, 4, 21⟩ = some .nein ∧
    antwortRechtzeitig false ⟨2025, 6, 30⟩ ⟨2025, 7, 30⟩ = none := by decide +kernel

/-- Bei Übertragung ist der Verweis in der siebenten Woche weder sicher verlangbar noch sicher ausgeschlossen. -/
theorem verweis_siebente_woche_offen :
    verweisVerlangbar true false false false ⟨2026, 3, 2⟩ ⟨2026, 4, 16⟩ ⟨2026, 4, 14⟩ 600 none = some .offen ∧
    antwortRechtzeitig true ⟨2026, 3, 2⟩ ⟨2026, 4, 16⟩ = some .ja := by decide +kernel

example : verweisVerlangbar false false false false ⟨2026, 3, 2⟩ ⟨2026, 4, 16⟩ ⟨2026, 4, 14⟩ 600 none = some .ja ∧
    verweisVerlangbar false true false false ⟨2026, 3, 2⟩ ⟨2026, 4, 16⟩ ⟨2026, 4, 14⟩ 600 none = some .nein ∧
    verweisVerlangbar false false false false ⟨2026, 3, 2⟩ ⟨2026, 4, 16⟩ ⟨2026, 4, 14⟩ 961 none = some .nein ∧
    verweisVerlangbar false false true false ⟨2026, 3, 2⟩ ⟨2026, 4, 16⟩ ⟨2026, 4, 14⟩ 600 none = some .nein ∧
    verweisVerlangbar false false false false ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ ⟨2026, 4, 12⟩ 600 none = some .offen ∧
    verweisVerlangbar false false false false ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ ⟨2026, 4, 10⟩ 600 none = some .nein ∧
    verweisVerlangbar false false false false ⟨2026, 3, 2⟩ ⟨2026, 4, 30⟩ ⟨2026, 4, 28⟩ 600 (some ⟨2026, 4, 1⟩) = some .nein ∧
    verweisVerlangbar true false false false ⟨2026, 3, 2⟩ ⟨2026, 5, 7⟩ ⟨2026, 5, 5⟩ 600 none = some .ja := by decide +kernel
-- Die Frist endet rechnerisch am Ostermontag (6. April) bzw. am Samstag (11. April), die Sitzung liegt am nächsten Werktag:
-- Ohne Verschiebung wäre die Frist bei der Sitzung abgelaufen, mit ihr nicht.
example : verweisVerlangbar false false false false ⟨2026, 2, 23⟩ ⟨2026, 4, 7⟩ ⟨2026, 4, 3⟩ 600 none = some .offen ∧
    verweisVerlangbar false false false false ⟨2026, 2, 28⟩ ⟨2026, 4, 13⟩ ⟨2026, 4, 10⟩ 600 none = some .offen := by
  decide +kernel
example : mitteilungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja ∧
    mitteilungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein := by decide +kernel
-- Sitzung am Mittwoch, 11. März 2026: mündlich verlangbar bis Dienstag 12:00.
example : muendlichVerlangtRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 3, 10⟩ 720 = some .ja ∧
    muendlichVerlangtRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 3, 10⟩ 721 = some .nein := by decide +kernel
-- Sitzung am Montag, 9. März 2026: Vortag ist Sonntag, nach Freitag 12:00 bis Sonntag 12:00 `offen`.
example : muendlichVerlangtRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 7⟩ 600 = some .offen ∧
    muendlichVerlangtRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 6⟩ 600 = some .ja := by decide +kernel
-- Dringliche Anfrage für die Sitzung am Mittwoch, 11. März 2026: bis Montag 16:00.
example : dringlicheEingebracht false false ⟨2026, 3, 11⟩ ⟨2026, 3, 9⟩ 960 = some .ja ∧
    dringlicheEingebracht false false ⟨2026, 3, 11⟩ ⟨2026, 3, 9⟩ 961 = some .nein ∧
    dringlicheEingebracht true false ⟨2026, 3, 11⟩ ⟨2026, 3, 2⟩ 0 = some .nein ∧
    dringlicheEingebracht false false ⟨2018, 6, 12⟩ ⟨2018, 6, 1⟩ 0 = none := by decide +kernel
example : dringlicheBeantwortungRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 3, 16⟩ = some .ja ∧
    dringlicheBeantwortungRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 3, 17⟩ = some .nein := by decide +kernel
example : dringlicheZulaessig 2 0 5 true true = true ∧ dringlicheZulaessig 1 0 1 true true = false ∧
    dringlicheZulaessig 3 1 1 true true = false ∧ dringlicheZulaessig 3 0 6 true true = false ∧
    dringlicheZulaessig 3 0 5 false true = false ∧ dringlicheZulaessig 2 0 5 true false = false := by decide
example : redezeitDringlich true true = 10 ∧ redezeitDringlich true false = 5 ∧ redezeitDringlich false true = 5 := by decide
example : behandlungHoechstens = 45 ∧ redezeitDringlichkeit = 5 := by decide
example : zwischenDringlicheZulaessig 1 = true ∧ zwischenDringlicheZulaessig 2 = false := by decide
example : zwischenzeitlicheAntwortRechtzeitig true ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ = some .offen ∧
    zwischenzeitlicheAntwortRechtzeitig true ⟨2026, 3, 2⟩ ⟨2026, 3, 25⟩ = some .nein ∧
    zwischenzeitlicheAntwortRechtzeitig false ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein ∧
    antwortRechtzeitig false ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .ja ∧
    zwischenzeitlicheMitteilungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = some .ja ∧
    zwischenzeitlicheMitteilungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = some .nein := by decide +kernel
example : muendlicheAnfrageZulaessig 2 0 = true ∧ muendlicheAnfrageZulaessig 3 0 = false ∧
    muendlicheAnfrageZulaessig 1 1 = false := by decide
example : muendlicheEingebracht false false ⟨2026, 3, 11⟩ ⟨2026, 3, 9⟩ 600 = some .ja ∧
    muendlicheEingebracht true true ⟨2026, 3, 11⟩ ⟨2026, 3, 10⟩ 600 = some .ja := by decide +kernel
example : zusatzfragen = 2 ∧ redezeitAntwort = 5 ∧ redezeitSchlusswort = 2 ∧ anfrageFoermlich true 2 = true ∧
    anfrageFoermlich true 1 = false ∧ anfrageFoermlich false 2 = false := by decide
example : dringlicherBeschlussRechtzeitig false ⟨2026, 3, 11⟩ ⟨2026, 3, 16⟩ = some .ja ∧
    dringlicherBeschlussRechtzeitig true ⟨2026, 3, 11⟩ ⟨2026, 3, 16⟩ = none ∧
    ausschussRechtzeitig true ⟨2026, 3, 11⟩ ⟨2026, 4, 1⟩ = some .ja ∧
    ausschussRechtzeitig true ⟨2026, 3, 11⟩ ⟨2026, 4, 2⟩ = some .nein ∧
    ausschussRechtzeitig false ⟨2026, 3, 11⟩ ⟨2026, 4, 1⟩ = some .nein := by decide +kernel
example : kostenschaetzungBegehrenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja ∧
    kostenschaetzungBegehrenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein ∧
    beurteilungImSollRahmen ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja ∧
    beurteilungImSollRahmen ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .nein := by decide +kernel
example : befragungVorschlagRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 3, 9⟩ 720 = some .ja ∧
    befragungVorschlagRechtzeitig ⟨2026, 3, 11⟩ ⟨2026, 3, 9⟩ 721 = some .nein ∧
    befragungVorSitzung ⟨2026, 3, 10⟩ ⟨2026, 3, 11⟩ = some true ∧
    befragungVorSitzung ⟨2026, 3, 11⟩ ⟨2026, 3, 11⟩ = some false := by decide +kernel
example : befragungVorstellungMinuten = 5 ∧ befragungFragenJePartei = 2 ∧ befragungAntwortMinuten = 2 := by decide

/-! ## Weitere Zahlen und Ja-Nein-Regeln -/

/-- § 78a Abs 8: Die Fragestunde (Aufruf und Beantwortung der mündlichen Anfragen) soll je Sitzung nicht länger als eine Stunde
    dauern.
    @key 10001124/p78a/abs8 -/
def fragestundeImRahmen (minuten : Nat) : Bool := decide (minuten ≤ 60)

/-- § 80 Abs 2: Akten in den Büros der Mitglieder der Landesregierung sind von der Akteneinsicht ausgenommen.
    @key 10001124/p80/abs2 -/
def akteneinsichtInBueroakten (inBueroDesRegierungsmitglieds : Bool) : Bool := !inBueroDesRegierungsmitglieds

example : fragestundeImRahmen 60 = true ∧ fragestundeImRahmen 61 = false ∧ akteneinsichtInBueroakten false = true ∧
    akteneinsichtInBueroakten true = false := by decide

end AustrianLawLean.SLTGOG.Anfragen
