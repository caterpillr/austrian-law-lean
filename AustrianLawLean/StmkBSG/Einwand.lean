import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Bedienstetenschutzgesetz 2000: Einwand gegen die Bestellung von Sicherheitsvertrauenspersonen (§ 9 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Bedienstetenschutzgesetz 2000, Gesetzesnummer 20000224, in Kraft am
31. Dezember 2026 (Abruf am 30. Dezember 2026). Dokumentnummer des Paragraphen: § 9 `LST40003594`.

Zitat (Wortlaut der Fassung):
* **§ 9 Abs 1 Satz 3**: „Wenn mindestens die Hälfte der Bediensteten binnen vier Wochen gegen die beabsichtigte Bestellung Einwände
  erhebt, muss eine andere Person bestellt werden.“

Geltungsbeginn: Abs 1 Satz 3 steht seit 1. Mai 2000 unverändert im Gesetz (Fassung LGBl. Nr. 24/2000, `LST40003593`,
Wortlaut Satz 3 wie oben). Die Novelle LGBl. Nr. 5/2010 (Fassung ab 30. Jänner 2010, `LST40003594`) ändert nach § 67 Abs 2
den Abs 3, nicht Abs 1. Vor dem 1. Mai 2000 galt das Landesbediensteten-Schutzgesetz (LSG); es ist nicht modelliert,
daher gibt die Funktion dafür `none`.

Weiter: **§ 9 Abs 1 Satz 1**: „Der Dienstgeber kann Sicherheitsvertrauenspersonen bestellen, sofern dies zur Einhaltung der Vorschriften
dieses Gesetzes erforderlich oder wegen des Gefährdungspotentials notwendig ist.“ **§ 9 Abs 2 Satz 2**: „Die Bestellung der
Sicherheitsvertrauenspersonen bedarf der Zustimmung der Dienststellenpersonalvertretung.“

Lesarten (das Gesetz sagt dazu nichts):
* Gezählt werden nur Einwände, die binnen der vier Wochen erhoben wurden (`fristgerechteEinwaende`); ein späterer Einwand zählt nicht.
  `einwandRechtzeitig` rechnet das Ende der vier Wochen.
* Die Person, für die die Bestellung gilt, fällt unter das Gesetz (`Geltungsbereich.erfasst`).
* Die Zahl der Bediensteten ist die Zahl der Bediensteten der Dienststelle, für die die Person bestellt werden soll (Annahme).
* Die vier Wochen laufen ab der Information nach Satz 2 (Lesart; der Text nennt keinen Anfang).

Umkehrschluss: Der Satz sagt: Wer die Hälfte erreicht, muss eine andere Person bestellen. Er sagt nicht, dass die
Bestellung bei weniger Einwänden bestehen bleibt; darum gibt die Funktion dort `offen` (nicht `nein`).

Rechtsprechung: RIS-Abfragen am 30. Dezember 2026 nach »Bedienstetenschutz« (VwGH, VfGH, LVwG) und »Steiermärkisches
Bedienstetenschutzgesetz« (Justiz) ergaben keine Treffer. Die Rechtsprechung zu dieser Bestimmung ist nicht gefunden.

## Geltungsbeginn

Die Funktion `andereBestellen` gibt für ein Datum vor dem 1. Mai 2000 `none` zurück. Für spätere Daten prüft sie nur den
Wortlaut von Abs 1 Satz 3; die Fassung seit 2010 ändert an diesem Satz nichts.

## Befunde

* **„Mindestens die Hälfte“ ist in ganzen Zahlen exakt.** Bei fünf Bediensteten genügen drei Einwände, bei sechs drei
  (`2 * einwaende ≥ bedienstete`); bei vier genügen zwei (`halbeErreicht`).
* **Unter der Hälfte sagt der Satz nichts:** Das Ergebnis ist dort `offen`.

## Nicht modelliert

* § 9 Abs 1 Satz 2 (Information aller Bediensteten als Anlass der Frist): die Zustellung der Information ist Eingabe.
* § 9 Abs 2 Satz 1 (nach Möglichkeit ein Mitglied der Personalvertretung; Sollvorschrift ohne genannte Rechtsfolge).
* § 9 Abs 3 steht im Modul `Abberufung`.
* § 9 Abs 4 (Rechte der einzelnen Bediensteten, wenn keine Sicherheitsvertrauensperson bestellt wird) und § 10.
-/

-- Modultabelle: § 9 Abs 1 und 2 Stmk BSG (Einwand der Hälfte der Bediensteten) | `andereBestellen`, `bestellungZulaessig`, `einwandRechtzeitig`

namespace AustrianLawLean.StmkBSG.Einwand

open AustrianLawLean.Grundlagen

/-- Inkrafttreten des Gesetzes (§ 66 Abs 1): der 1. Mai 2000. -/
def geltungsbeginn : Datum := ⟨2000, 5, 1⟩

/-- § 9 Abs 1 Satz 3: Ist ein Einwand am Tag `einwand` binnen vier Wochen erhoben? Lesart: die Frist läuft ab der Information der
Bediensteten (`information`). Ob ein freies Ende rückt, sagt das Gesetz nicht: zwischen dem rechnerischen und dem verschobenen Tag
`offen`.

@key 20000224/p9/abs1/satz3 -/
def einwandRechtzeitig (information einwand : Datum) : Wertung.Wertung :=
  Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage information 28) einwand

/-- Vier Wochen nach der Information am 2. März 2027 (ein Dienstag) enden am 30. März: am 30. März rechtzeitig, am 31. März verspätet. -/
theorem einwand_grenze :
    einwandRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 30⟩ = .ja ∧ einwandRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 31⟩ = .nein := by
  decide +kernel

/-- § 9 Abs 1 Satz 3: „mindestens die Hälfte der Bediensteten“, also `bedienstete ≤ 2 * einwaende`. -/
def halbeErreicht (bedienstete einwaende : Nat) : Bool := decide (bedienstete ≤ 2 * einwaende)

/-- § 9 Abs 1 Satz 3: Muss eine andere Person bestellt werden? `ja`, wenn mindestens die Hälfte der Bediensteten binnen vier
Wochen Einwände erhebt (nur fristgerechte Einwände zählen). Sonst `offen`: der Satz sagt nicht, dass die Bestellung ohne Einwände bestehen bleibt.
`none`, wenn das Datum vor dem 1. Mai 2000 liegt, wenn es keine Bediensteten gibt oder wenn mehr Einwände als Bedienstete
gezählt sind (unmögliche Eingabe).

@key 20000224/p9/abs1/satz3 -/
def andereBestellen (stichtag : Datum) (bedienstete fristgerechteEinwaende : Nat) : Option Wertung.Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else if bedienstete = 0 then none
  else if bedienstete < fristgerechteEinwaende then none
  else if halbeErreicht bedienstete fristgerechteEinwaende then some .ja
  else some .offen

example : andereBestellen ⟨2026, 12, 31⟩ 10 5 = some .ja ∧ andereBestellen ⟨2026, 12, 31⟩ 10 4 = some .offen := by
  decide

example : andereBestellen ⟨2026, 12, 31⟩ 5 3 = some .ja ∧ andereBestellen ⟨2026, 12, 31⟩ 5 2 = some .offen := by
  decide

example : andereBestellen ⟨2026, 12, 31⟩ 6 3 = some .ja ∧ andereBestellen ⟨2026, 12, 31⟩ 0 0 = none := by
  decide

example : andereBestellen ⟨1999, 12, 31⟩ 10 10 = none ∧ andereBestellen ⟨2000, 5, 1⟩ 3 1 = some .offen ∧ andereBestellen ⟨2026, 12, 31⟩ 3 4 = none := by
  decide

/-- Vor dem 1. Mai 2000 keine Antwort; verlangen alle drei Bediensteten eine andere Person, ist eine zu bestellen. -/
theorem andere_bestellen_grenzen :
    andereBestellen ⟨2000, 4, 30⟩ 3 3 = none ∧ andereBestellen ⟨2000, 5, 1⟩ 3 3 = some .ja := by decide

/-- § 9 Abs 1 und 2: Steht dieser Bestellung etwas aus diesen Sätzen entgegen? `nein`, wenn die Bestellung weder erforderlich noch
notwendig ist (Abs 1 Satz 1), wenn eine Dienststellenpersonalvertretung besteht und nicht zustimmt (Abs 2 Satz 2) oder wenn die
Hälfte fristgerecht Einwände erhoben hat (Abs 1 Satz 3, gegen diese Person). Sonst `offen`: die Sätze nennen notwendige
Bedingungen und sagen nicht, dass die Bestellung damit gültig ist. `none` wie `andereBestellen`.

@key 20000224/p9/abs1/satz1
@key 20000224/p9/abs2/satz2
@nicht-modelliert 20000224/p9/abs4: Rechte der Bediensteten nach § 10, wenn niemand bestellt ist.
@nicht-modelliert 20000224/p9/abs1/satz2: Information als Anlass der Frist.
@nicht-modelliert 20000224/p9/abs2/satz1: Sollvorschrift ohne genannte Rechtsfolge.
-/
def bestellungZulaessig (stichtag : Datum) (noetig : Wertung.Wertung) (pvBesteht pvStimmtZu : Bool)
    (bedienstete fristgerechteEinwaende : Nat) : Option Wertung.Wertung :=
  match andereBestellen stichtag bedienstete fristgerechteEinwaende with
  | none => none
  | some einwand =>
    if pvBesteht && !pvStimmtZu then some .nein
    else match einwand, noetig with
      | .ja, _ => some .nein
      | _, .nein => some .nein
      | _, _ => some .offen

example : bestellungZulaessig ⟨2027, 2, 1⟩ .ja true false 10 0 = some .nein ∧ bestellungZulaessig ⟨2027, 2, 1⟩ .ja true true 10 4 = some .offen
    ∧ bestellungZulaessig ⟨2027, 2, 1⟩ .ja false false 10 5 = some .nein ∧ bestellungZulaessig ⟨2027, 2, 1⟩ .nein false false 10 0 = some .nein
    ∧ bestellungZulaessig ⟨1999, 2, 1⟩ .ja false false 10 0 = none := by
  decide

/-- Ohne Zustimmung der bestehenden Personalvertretung ist die Bestellung nie zulässig, an jedem Stichtag, für den die Zahlen
ausgewertet werden (`andereBestellen` nicht `none`), gleich wie viele Bedienstete Einwände erheben. -/
theorem stmkbsg_ohne_zustimmung_nicht (t : Datum) (noetig : Wertung.Wertung) (n e : Nat) (w : Wertung.Wertung)
    (h : andereBestellen t n e = some w) : bestellungZulaessig t noetig true false n e = some .nein := by
  simp [bestellungZulaessig, h]

example : bestellungZulaessig ⟨2027, 2, 1⟩ .ja true false 20 1 = some .nein :=
  stmkbsg_ohne_zustimmung_nicht _ .ja 20 1 .offen (by decide)

end AustrianLawLean.StmkBSG.Einwand
