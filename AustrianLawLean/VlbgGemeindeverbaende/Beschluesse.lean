/-!
# Beschlüsse in Vorarlberger Gemeindeverbänden: Beschlussfähigkeit, Mehrheiten, Verhältnisanteile

Gemeinsame Bausteine der zwei Verordnungen über Gemeindeverbände in Vorarlberg: die Verordnung über den
Schulerhalterverband Sulz-Röthis (Gesetzesnummer `20000780`) und die Verordnung über den Gemeindeverband „Krankenhaus und
Altersheim Au“ (`20000827`). Alle Zahlen (Mitglieder, Anwesende, Stimmen,
Beträge) sind Eingaben; nichts davon ist fest vorgegeben.

Fassung: Der Text, auf den sich die Bausteine stützen, ist die Gesamtfassung im RIS, Abruf 1. Jänner 2027, Geltung
2. Jänner 2027 (siehe die Kopfzeilen der beiden Module).

## Geltungsbeginn

Die Bausteine haben kein eigenes Datum. Die Stichtage stehen bei den Funktionen der zwei Verordnungen, die sie verwenden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VlbgGemeindeverbaende.Beschluesse

/-- Beschlussfähigkeit bei „wenigstens die Hälfte der Mitglieder anwesend“ (§ 6 Abs 5 der Verordnung 20000780,
    dort zusammen mit „sämtliche Mitglieder ordnungsgemäß zur Sitzung eingeladen“; das Einladen ist eine eigene Eingabe).
    Lesart: „wenigstens die Hälfte“ heißt `mitglieder ≤ 2 · anwesend`; bei neun Mitgliedern genügen fünf Anwesende.
    Ein Beschluss nach § 6 Abs 5 der Verordnung 20000780 ist nur zusammen mit dem Einladungsteil zulässig. -/
def halbeAnwesend (mitglieder anwesend : Nat) : Bool := decide (mitglieder ≤ 2 * anwesend)

/-- Mindestens zwei Drittel der Mitglieder anwesend (§ 7 Abs 7 der Verordnung 20000780: „mindestens zwei Drittel seiner
    Mitglieder anwesend“). Bei vier Mitgliedern genügen drei Anwesende. -/
def zweiDrittelAnwesend (mitglieder anwesend : Nat) : Bool := decide (2 * mitglieder ≤ 3 * anwesend)

/-- Einfache Mehrheit der anwesenden Mitglieder (§ 7 Abs 2 der Verordnung 20000827, § 9 Abs 3 ebenda: „die einfache Mehrheit
    der anwesenden Mitglieder“). Mehr als die Hälfte der Anwesenden stimmt zu: `anwesend < 2 · ja`. -/
def mehrheitAnwesende (anwesend ja : Nat) : Bool := decide (anwesend < 2 * ja)

/-- Einfache Stimmenmehrheit als Mehrheit der abgegebenen Stimmen (eine Lesart von „einfache Stimmenmehrheit“, die
    der Text nicht näher bestimmt): mehr Ja- als Nein-Stimmen. Stimmenthaltungen zählen nicht. -/
def mehrheitAbgegebene (ja nein : Nat) : Bool := decide (nein < ja)

/-- Beschluss nach „einfache Stimmenmehrheit“ (ohne nähere Bestimmung, § 6 Abs 5 Satz 2 der Verordnung 20000780 und § 7 Abs 7
    Satz 2 ebenda). Die beiden Lesarten, ‚Mehrheit der Anwesenden‘ und ‚Mehrheit der abgegebenen Stimmen‘, gehen bei
    Stimmenthaltungen auseinander. Stehen sie gegeneinander, gibt die Funktion `none` (offen), nie eine Entscheidung.
    Unmögliche Eingaben (mehr Stimmen als Anwesende) ergeben ebenfalls `none`. -/
def beschlussStimmenmehrheit (anwesend ja nein : Nat) : Option Bool :=
  if ja + nein > anwesend then none
  else
    let a := mehrheitAnwesende anwesend ja
    let b := mehrheitAbgegebene ja nein
    if a = b then some a else none

/-- Ohne Stimmenthaltung sind beide Lesarten gleich, und das Ergebnis steht fest. -/
theorem beschlussStimmenmehrheit_ohne_enthaltung (anwesend ja nein : Nat) (h : ja + nein = anwesend) :
    mehrheitAnwesende anwesend ja = mehrheitAbgegebene ja nein := by
  unfold mehrheitAnwesende mehrheitAbgegebene
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq]
  constructor <;> intro hh <;> omega

/-- Verhältnisanteil `betrag · teil / gesamt` in derselben Einheit wie `betrag` (Cent, Einwohner, Tage oder Schüler).
    Nur wenn der Anteil ohne Rest aufgeht; die Gesetze nennen keine Rundungsregel, also steht sonst `none` (offen).
    Ein Teil über dem Gesamtwert ist eine unmögliche Eingabe und gibt ebenfalls `none`. -/
def verhaeltnisAnteil (betrag teil gesamt : Nat) : Option Nat :=
  if gesamt = 0 then none
  else if teil > gesamt then none
  else if (betrag * teil) % gesamt = 0 then some (betrag * teil / gesamt)
  else none

/-- Einladung rechtzeitig: mindestens `mindest` Tage vor der Sitzung (zwei Wochen sind 14 Tage, acht Tage sind 8). -/
def einladungFrist (tageVorher mindest : Nat) : Bool := decide (mindest ≤ tageVorher)

/-- Beispiele: neun Mitglieder, vier Anwesende sind zu wenig, fünf genügen. -/
example : halbeAnwesend 9 4 = false := by decide
example : halbeAnwesend 9 5 = true := by decide

/-- Beispiele: vier Mitglieder, zwei Anwesende sind zu wenig für zwei Drittel, drei genügen. -/
example : zweiDrittelAnwesend 4 2 = false := by decide
example : zweiDrittelAnwesend 4 3 = true := by decide

/-- Beispiel für die zwei Lesarten: sechs Anwesende, drei Ja, eine Nein-Stimme (zwei enthalten sich): offen. -/
example : beschlussStimmenmehrheit 6 3 1 = none := by decide

/-- Beispiel ohne Streit: fünf Anwesende, drei Ja, zwei Nein: ja. -/
example : beschlussStimmenmehrheit 5 3 2 = some true := by decide

/-- Beispiele für den Verhältnisanteil: 90 000 Cent im Verhältnis 1 zu 3 ergibt 30 000; 100 000 im Verhältnis 1 zu 3 geht nicht auf. -/
example : verhaeltnisAnteil 90000 1 3 = some 30000 := by decide
example : verhaeltnisAnteil 100000 1 3 = none := by decide

/-- Beispiel Einladung: acht Tage genügen für die Vorstandssitzung, sieben nicht. -/
example : einladungFrist 7 8 = false := by decide
example : einladungFrist 8 8 = true := by decide

end AustrianLawLean.VlbgGemeindeverbaende.Beschluesse
