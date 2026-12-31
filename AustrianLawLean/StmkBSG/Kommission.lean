import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Steiermärkisches Bedienstetenschutzgesetz 2000: Bedienstetenschutzkommissionen (§§ 53, 55, 56, 57)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Bedienstetenschutzgesetz 2000, Gesetzesnummer 20000224, in Kraft am
31. Dezember 2026 (Abruf am 30. Dezember 2026). Dokumentnummern: § 53 `LST40003639`, § 55 `LST40003641`, § 56 `LST40036210`, § 57 `LST40003644`.

Zitate (Wortlaut der Fassung):
* **§ 57 Abs 3 Satz 2 und 3**: „Zum Beschluss der Kommission ist die Anwesenheit von mindestens der Hälfte der ständigen Mitglieder
  (Ersatzmitglieder) und die Mehrheit aller abgegebenen Stimmen erforderlich. Eine Stimmenthaltung ist unzulässig.“
* **§ 56 Abs 5 Z 1 bis 3**: „über das Mitglied rechtskräftig eine über den Verweis hinausgehende Disziplinarstrafe verhängt wurde,“
  „das Mitglied freiwillig aus der Kommission ausscheidet oder“ und „das Mitglied unentschuldigt mehr als drei Sitzungen versäumt.“
* **§ 53 Abs 4** (ebenso § 55 Abs 4): „Die Kommission hat ihr Gutachten ohne unnötigen Aufschub, jedenfalls aber innerhalb von sechs
  Monaten ab Einlangen des Antrages bei der Kommission“ (dem Antragsteller und dem Dienstgeber) „zu übermitteln.“

Geltungsbeginn: §§ 53, 55 und 57 stehen seit 1. Mai 2000 unverändert im Gesetz (das RIS führt keine Vorfassung). § 56 Abs 5 gilt
mit demselben Wortlaut in der Fassung 2000 (`LST40003642`), 2010 (`LST40003643`) und 2026 (`LST40036210`); die Novelle
LGBl. Nr. 53/2026 ändert § 56 Abs 1 und 7, nicht Abs 5. Vor dem 1. Mai 2000 gab es das Landesbediensteten-Schutzgesetz (LSG);
es ist nicht modelliert, daher `none`.

Lesarten (das Gesetz sagt dazu nichts):
* „Ersatzmitglieder“ in § 57 Abs 3 zählen als anwesende ständige Mitglieder, wenn sie deren Stelle einnehmen (§ 57 Abs 2),
  und die Zahl der ständigen Mitglieder ist die Zahl der Mitglieder nach § 52 bzw. § 54 Abs 2 ohne den Anlassfall (Annahme).
* „Mehrheit aller abgegebenen Stimmen“: mehr Ja-Stimmen als Nein-Stimmen (Annahme; bei Stimmengleichheit gibt es keine Mehrheit).
* Die für den Anlassfall bestellten Mitglieder (höchstens zwei, § 56 Abs 7) stimmen mit, zählen aber nicht zur Hälfte der ständigen
  Mitglieder (§ 57 Abs 3 Satz 1 und 2).
* § 58 Abs 4 ordnet die §§ 32 und 33 AVG sinngemäß an (neben Regeln zu Zustellungen). Ob das die sechs Monate der §§ 53 und 55
  über das Wochenende verlängert, lässt das Modell offen.
* ‚Unentschuldigt mehr als drei Sitzungen‘: alle Sitzungen seit der Bestellung zählen (Annahme; der Text setzt keinen Zeitraum).

Umkehrschluss und notwendige Bedingungen: Das Wort „erforderlich“ nennt notwendige Bedingungen. Fehlt eine, ist der Beschluss
nicht gültig (`nein`). Erfüllt sind sie, ist die Sache nicht schon entschieden: die Geschäftsordnung (§ 57 Abs 5) und andere
Vorschriften können mehr verlangen (`offen`). „Eine Stimmenthaltung ist unzulässig“ verbietet sie, der Text sagt aber nicht,
was dann gilt; darum `offen`.

Rechtsprechung: RIS-Abfragen am 30. Dezember 2026 nach „Bedienstetenschutz“ (VwGH, VfGH, LVwG) ergaben keine Treffer.

## Geltungsbeginn

Alle Funktionen geben für ein Datum vor dem 1. Mai 2000 `none` zurück. `innerhalbSechsMonaten` beachtet zusätzlich die Hemmung im
Frühjahr 2020.

## Befunde

* **Das Quorum zählt nur die ständigen Mitglieder:** `2 * staendigeAnwesend ≥ staendige`. Bei fünf ständigen Mitgliedern
  sind drei nötig, bei sechs drei.
* **Mehrheit der abgegebenen Stimmen:** Bei Gleichstand gibt es keine Mehrheit (`nein`).
* **Erst das vierte unentschuldigte Versäumnis fällt unter Z 3** (`3 < unentschuldigt`).
* **Verweise ins Leere (mutmaßlich):** § 56 Abs 3 und § 57 Abs 3 nennen § 52 Abs 4 Z 1 (§ 52 hat im geltenden Text nur Abs 1 bis 3),
  § 56 Abs 3 nennt § 54 Abs 2 Z 6 (§ 54 Abs 2 hat seit 13. Juni 2026 nur Z 1 bis 5; die Fassung davor, `LST40003640`, hatte sechs).
  Welche Mitglieder ständige sind, ist deshalb Eingabe (`staendige`).

## Nicht modelliert

* § 57 Abs 1 (Vorsitz, Einberufung), Abs 2 (Pflicht zur Teilnahme), Abs 4 (Sachverständige), Abs 5 (Geschäftsordnung).
* § 56 Abs 1 und 7 (Ersatzmitglieder, Bestellung von Fachmitgliedern nach dem B-BSG; Fassung 2026), Abs 2 (fünf Jahre),
  Abs 3 (Vorschlag der Interessenvertretungen), Abs 5a (Abberufung aus wichtigem Grund), Abs 6, 8 bis 10.
* §§ 52 und 54 (Zusammensetzung), § 53 Abs 1 bis 3, 5 und 6 und § 55 Abs 1 bis 3, 5 und 6 (Antrag, Aufforderung, Stellungnahme;
  Fristen „angemessen“), §§ 58 bis 60.
-/

-- Modultabelle: §§ 53, 55, 56 Abs 4 und 5, 57 Abs 3 Stmk BSG (Beschluss, Ruhen und Erlöschen der Mitgliedschaft, sechs Monate für das Gutachten) | `beschlussGueltig`, `innerhalbSechsMonaten`, `mitgliedschaftErlischt`, `mitgliedschaftRuht`

namespace AustrianLawLean.StmkBSG.Kommission

open AustrianLawLean.Grundlagen

/-- Inkrafttreten des Gesetzes (§ 66 Abs 1): der 1. Mai 2000. -/
def geltungsbeginn : Datum := ⟨2000, 5, 1⟩

/-- § 57 Abs 3: Ist ein Beschluss der Kommission gültig? Die Eingaben sind die ständigen Mitglieder, die anwesenden stimmberechtigten
Mitglieder, die Ja- und Nein-Stimmen sowie die Stimmenthaltungen.

* `nein`, wenn die Hälfte der ständigen Mitglieder nicht anwesend ist (`2 * anwesend < staendige`) oder keine Mehrheit der
  abgegebenen Stimmen zustande kommt (`dafuer ≤ dagegen`); beide Bedingungen sind notwendig.
* `offen` in allen übrigen Fällen, auch bei einer Stimmenthaltung (das Verbot hat keine genannte Rechtsfolge).
* `none` bei unmöglichen Eingaben (keine ständigen Mitglieder, mehr Anwesende als Mitglieder, mehr Stimmen als Anwesende) und vor
  dem 1. Mai 2000.

@key 20000224/p57/abs3
@nicht-modelliert 20000224/p57/abs1: Vorsitz und Einberufung.
@nicht-modelliert 20000224/p57/abs2: Teilnahmepflicht ohne Rechtsfolge.
@nicht-modelliert 20000224/p57/abs4: Beiziehung von Sachverständigen.
@nicht-modelliert 20000224/p57/abs5: Geschäftsordnung.
-/
def beschlussGueltig (stichtag : Datum) (staendige staendigeAnwesend anlassAnwesend dafuer dagegen enthaltungen : Nat) :
    Option Wertung.Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else if staendige = 0 then none
  else if staendige < staendigeAnwesend then none
  else if 2 < anlassAnwesend then none
  else if staendigeAnwesend + anlassAnwesend < dafuer + dagegen + enthaltungen then none
  else if 2 * staendigeAnwesend < staendige then some .nein
  else if dafuer ≤ dagegen then some .nein
  else some .offen

example : beschlussGueltig ⟨2026, 12, 31⟩ 5 3 0 2 1 0 = some .offen ∧ beschlussGueltig ⟨2026, 12, 31⟩ 5 2 0 2 0 0 = some .nein := by
  decide

example : beschlussGueltig ⟨2026, 12, 31⟩ 5 3 0 1 1 0 = some .nein ∧ beschlussGueltig ⟨2026, 12, 31⟩ 5 3 0 2 0 1 = some .offen := by
  decide

/-- Zwei Mitglieder für den Anlassfall stimmen mit, zählen aber nicht zur Hälfte der ständigen Mitglieder. -/
example : beschlussGueltig ⟨2026, 12, 31⟩ 5 2 2 4 0 0 = some .nein ∧ beschlussGueltig ⟨2026, 12, 31⟩ 5 5 2 4 3 0 = some .offen
    ∧ beschlussGueltig ⟨2026, 12, 31⟩ 5 3 3 6 0 0 = none := by
  decide

example : beschlussGueltig ⟨1999, 12, 31⟩ 5 5 0 5 0 0 = none ∧ beschlussGueltig ⟨2026, 12, 31⟩ 0 0 0 0 0 0 = none := by
  decide

/-- § 56 Abs 5: Erlischt die Mitgliedschaft? `ja` bei einer rechtskräftigen, über den Verweis hinausgehenden Disziplinarstrafe (Z 1),
bei freiwilligem Ausscheiden (Z 2) oder wenn das Mitglied unentschuldigt mehr als drei Sitzungen versäumt hat (Z 3). Sonst `offen`: die
Abberufung (Abs 5a) und andere Gründe (Ablauf der fünf Jahre, Abs 2) rechnet diese Funktion nicht. `none` vor dem 1. Mai 2000.

@key 20000224/p56/abs5
@nicht-modelliert 20000224/p56/abs1: Zahl der Ersatzmitglieder (Organisation).
@nicht-modelliert 20000224/p56/abs2: Bestellung für fünf Jahre; Ende nicht gerechnet.
@nicht-modelliert 20000224/p56/abs3: Bedachtnahme auf Vorschläge; nennt Ziffern, die es nicht gibt.
@nicht-modelliert 20000224/p56/abs5a: Abberufung aus wichtigem Grund.
@nicht-modelliert 20000224/p56/abs6: Ersetzung im Bedarfsfall.
@nicht-modelliert 20000224/p56/abs7: Bestellung für den Anlassfall (Ermessen).
@nicht-modelliert 20000224/p56/abs8: Ehrenamt und Fahrtkosten nach anderem Gesetz.
@nicht-modelliert 20000224/p56/abs9: Weisungsfreiheit und Aufsicht.
@nicht-modelliert 20000224/p56/abs10: Wahl des Vorsitzenden.
-/
def mitgliedschaftErlischt (stichtag : Datum) (strafeUeberVerweis ausgeschieden : Bool) (unentschuldigt : Nat) :
    Option Wertung.Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else if strafeUeberVerweis || ausgeschieden || decide (3 < unentschuldigt) then some .ja
  else some .offen

example : mitgliedschaftErlischt ⟨2026, 12, 31⟩ false false 4 = some .ja ∧ mitgliedschaftErlischt ⟨2026, 12, 31⟩ false false 3 = some .offen
    ∧ mitgliedschaftErlischt ⟨2026, 12, 31⟩ true false 0 = some .ja ∧ mitgliedschaftErlischt ⟨2026, 12, 31⟩ false true 0 = some .ja := by
  decide

example : mitgliedschaftErlischt ⟨1999, 12, 31⟩ true true 9 = none := by
  decide

/-- § 56 Abs 4: Die Mitgliedschaft ruht von der Einleitung bis zum rechtskräftigen Abschluss eines Disziplinarverfahrens (Z 1) und für
die Dauer einer Suspendierung (Z 2). Sonst `offen`: die Liste nennt nur diese beiden Fälle. `none` vor dem 1. Mai 2000.

@key 20000224/p56/abs4 -/
def mitgliedschaftRuht (stichtag : Datum) (disziplinarverfahrenOffen suspendiert : Bool) : Option Wertung.Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else if disziplinarverfahrenOffen || suspendiert then some .ja
  else some .offen

example : mitgliedschaftRuht ⟨2026, 12, 31⟩ true false = some .ja ∧ mitgliedschaftRuht ⟨2026, 12, 31⟩ false true = some .ja
    ∧ mitgliedschaftRuht ⟨2026, 12, 31⟩ false false = some .offen ∧ mitgliedschaftRuht ⟨1999, 1, 1⟩ true true = none := by
  decide

/-- § 53 Abs 4 und § 55 Abs 4: Liegt der Tag noch innerhalb der sechs Monate ab Einlangen des Antrags, in denen das Gutachten
„jedenfalls“ zu übermitteln ist? Ende nach § 32 Abs 2 AVG. Fällt es auf einen freien Tag, ist zwischen ihm und dem nächsten
Werktag die Antwort `offen` (Lesart: ob § 33 Abs 2 AVG, den § 58 Abs 4 sinngemäß nennt, auch diese Höchstfrist verschiebt).
Berührt die Frist das Frühjahr 2020, ist sie bis zum verlängerten Ende `offen`. `ja` heißt nur, dass die Höchstfrist nicht
abgelaufen ist; „ohne unnötigen Aufschub“ kann eine frühere Übermittlung verlangen. `none` für einen Antrag vor dem 1. Mai 2000
und für einen Tag vor dem Einlangen.

@key 20000224/p53/abs4
@key 20000224/p55/abs4
@nicht-modelliert 20000224/p53/abs1: Antrag, Gutachten und Aufforderung; Fristen nur „angemessen“.
@nicht-modelliert 20000224/p53/abs2: Antrag, Gutachten und Aufforderung; Fristen nur „angemessen“.
@nicht-modelliert 20000224/p53/abs3: Antrag, Gutachten und Aufforderung; Fristen nur „angemessen“.
@nicht-modelliert 20000224/p53/abs5: Antrag, Gutachten und Aufforderung; Fristen nur „angemessen“.
@nicht-modelliert 20000224/p53/abs6: Antrag, Gutachten und Aufforderung; Fristen nur „angemessen“.
@nicht-modelliert 20000224/p55/abs1: Antrag, Gutachten und Aufforderung; Fristen nur „angemessen“.
@nicht-modelliert 20000224/p55/abs2: Antrag, Gutachten und Aufforderung; Fristen nur „angemessen“.
@nicht-modelliert 20000224/p55/abs3: Antrag, Gutachten und Aufforderung; Fristen nur „angemessen“.
@nicht-modelliert 20000224/p55/abs5: Antrag, Gutachten und Aufforderung; Fristen nur „angemessen“.
@nicht-modelliert 20000224/p55/abs6: Antrag, Gutachten und Aufforderung; Fristen nur „angemessen“.
-/
def innerhalbSechsMonaten (einlangen tag : Datum) : Option Wertung.Wertung :=
  if Datum.lt einlangen geltungsbeginn || Datum.lt tag einlangen then none
  else
    some (GrundverkehrFrist.behoerdenfrist einlangen (Datum.plusMonate einlangen 6) tag)

/-- 15. März 2027 plus sechs Monate ist Mittwoch, der 15. September 2027. -/
example : innerhalbSechsMonaten ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = some .ja
    ∧ innerhalbSechsMonaten ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = some .nein := by
  decide +kernel

/-- Fällt das Ende auf Samstag, den 18. September 2027, ist der Montag, 20. September, `offen`, der Dienstag zu spät. -/
example : innerhalbSechsMonaten ⟨2027, 3, 18⟩ ⟨2027, 9, 18⟩ = some .ja
    ∧ innerhalbSechsMonaten ⟨2027, 3, 18⟩ ⟨2027, 9, 20⟩ = some .offen
    ∧ innerhalbSechsMonaten ⟨2027, 3, 18⟩ ⟨2027, 9, 21⟩ = some .nein := by
  decide +kernel

/-- Monatsende: 31. August 2026 plus sechs Monate ist der 28. Februar 2027, ein Sonntag. -/
example : innerhalbSechsMonaten ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ = some .ja
    ∧ innerhalbSechsMonaten ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩ = some .offen
    ∧ innerhalbSechsMonaten ⟨2026, 8, 31⟩ ⟨2027, 3, 2⟩ = some .nein := by
  decide +kernel

/-- Frühjahr 2020: nach dem gewöhnlichen Ende ist die Antwort `offen`. -/
example : innerhalbSechsMonaten ⟨2019, 11, 4⟩ ⟨2020, 5, 5⟩ = some .offen := by
  decide +kernel

example : innerhalbSechsMonaten ⟨1999, 1, 4⟩ ⟨1999, 2, 1⟩ = none ∧ innerhalbSechsMonaten ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = none := by
  decide +kernel

end AustrianLawLean.StmkBSG.Kommission
