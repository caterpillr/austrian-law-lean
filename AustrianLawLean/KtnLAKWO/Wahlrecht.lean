import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.LWKammer.Wahlzahl

/-!
# Kärntner Landarbeiterkammerwahlordnung (KtnLAKWO): Wahlrecht, Wählbarkeit, Unterstützung, Mandate

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer `20000183`, in der geltenden Fassung am 2. Jänner 2027 (§ 34 Abs 1: in Kraft
seit 1. Juni 2005). Die Anlage bestimmt für die Artikel II bis LV ein Inkrafttreten am 1. September 2025 (LGBl Nr 47/2025,
Artikel LVI; Wortlaut nicht gegen das RIS geprüft). Ob das die hier gerechneten Stellen ändert, ist nicht geprüft; deshalb beginnt die Rechnung am 1. September 2025. Dokumentnummern: § 3 `LKT40004546`,
§ 4 `LKT40004547`, § 5 `LKT40004548`, § 15 `LKT40004558`, § 17 `LKT40004560`, § 18 `LKT40004563`, § 19 `LKT40004564`,
§ 28 `LKT40004573`, § 31 `LKT40004576`.

Zitate (wörtlich aus dem RIS):
* **§ 2 Satz 2** (`LKT40004545`): „Die Zahl der Mitglieder der Vollversammlung und somit der zu vergebenden Mandate beträgt 21.“
* **§ 4 Abs 1 lit c** (`LKT40004547`): „spätestens am Tag der Wahl das 16. Lebensjahr vollendet haben.“
* **§ 5** (`LKT40004548`): „Wählbar sind alle Wahlberechtigten, die spätestens am Tag der Wahl das 18. Lebensjahr vollendet haben.“
* **§ 15 Abs 1 Satz 1** (`LKT40004558`): „… spätestens am 38. Tag vor Ablauf der Frist gemäß § 3 Abs. 1 bis 13.00 Uhr der Wahlbehörde schriftlich vorzulegen …“
* **§ 15 Abs 1 Satz 2** (`LKT40004558`): „… von mindestens zwei Mitgliedern der Vollversammlung der Landarbeiterkammer oder von mindestens 20 Wahlberechtigten durch eigenhändige Unterschrift unterstützt sein.“
* **§ 28 Abs 2 Satz 1 und 4** (`LKT40004573`): „Für die Verteilung der Mandate wird zunächst die Wahlzahl ermittelt.“ „Als Wahlzahl gilt die 21. größte Zahl.“

## Geltungsbeginn und Fassung

Das RIS führt die hier gerechneten Bestimmungen seit 2010 (§§ 4, 5, 15, 17, 18, 19, 28), seit 2005 (§ 3) und § 12 seit
1. Jänner 2014. Die Funktionen antworten erst ab dem 1. September 2025 mit einem Ergebnis (`geltend`); davor `none`, weil die
Anlage (LGBl Nr 47/2025) nicht auf Änderungen an den gerechneten Stellen geprüft ist. Vor dem 1. Juni 2005 gab es das Landarbeiterkammerwahlgesetz (LAKWG, LGBl Nr 38/1995), nicht gelesen.

## Zählweise (Annahmen)

* **Tag der Wahl.** Gewählt wird brieflich (§ 19 Abs 4); die Ausschreibung nennt den Stichtag und das Ende der Einlauffrist (§ 3 Abs 1),
  aber keinen Wahltag. Welcher Tag der „Tag der Wahl“ ist, ist offen; `wahltag` ist deshalb eine Eingabe.
* Das Lebensalter wird mit `Datum.plusJahre` gerechnet (Klemmregel: ein 29. Februar fällt in einem Nichtschaltjahr auf den
  28. Februar). Eine Lesart; der Text sagt dazu nichts.
* Der Tag „vor Ablauf der Frist gemäß § 3 Abs 1“ ist das Ende der Frist für das Einlangen der Wahlkuverts (`ende`). Die
  Wahlausschreibung setzt es (§ 3 Abs 1); es ist eine Eingabe.
* Die Landtagsausschlüsse (§ 18 Kärntner Landtagswahlordnung) und die Kammerzugehörigkeit nach § 2 K-LAKG (nicht gelesen) sind
  Eingaben am Stichtag.

## Was nicht modelliert ist

§ 1 (Grundsätze), § 6 bis § 10 (Wahlbehörden), § 12 Abs 1, 3, 4 und §§ 12a bis 12c (Berichtigungsverfahren, außer der Einsichtsfrist
in `Fristen.lean`), § 13 (Abschluss des Wählerverzeichnisses), § 4 Abs 2 (Kammerumlage bei Zweifeln an der Zugehörigkeit: eine Vermutung, die das Modell nicht rechnet; `kammerzugehoerig` ist die Feststellung), § 14, § 16 (Bezeichnungen der Gruppen), § 17 Abs 2, 3 und 5
(Doppelunterstützung, Rückzug einzelner Unterstützungen, Namensgleichheit), § 18 Abs 2 bis 5 (Reihung der Gruppen), § 19 Abs 2 bis 4
(Wahlkarte, Inhalt), § 20 bis § 27 (Stimmzettel, Stimmabgabe, Prüfung, Abschluss der Wahl, außergewöhnliche Ereignisse), § 30
(Ersatzmitglieder), § 32 (Kosten), § 33 (Datenschutz). Die Zählung der Stimmen ist nicht gerechnet: das Modell nimmt die Summen
der Gruppen als Eingabe. Die Dezimalstellen in § 28 Abs 2 (drei Stellen hinter dem Komma) rechnet das Modell nicht nach: es nimmt
exakte Brüche (Lesart, siehe `mandateKammer`). Verschiedene Teilzahlen fallen durch das Runden nicht zusammen; eine aufgerundete Wahlzahl (etwa 66,667 statt
200/3) wäre aber streng genommen in der Stimmensumme einmal weniger enthalten, was dem Zweck des Verfahrens widerspricht.

## Rechtsprechung

Im RIS kein Rechtssatz zur Landarbeiterkammerwahlordnung (Titelsuche ohne Treffer, Vwgh, Vfgh, Lvwg).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 4, 5, 15, 28 KtnLAKWO (Wahlrecht, Wählbarkeit, Unterstützung, Mandate) | `ktn_lak_wahlrecht_alter`, `ktn_lak_wahlrecht_mandate`

namespace AustrianLawLean.KtnLAKWO.Wahlrecht

open AustrianLawLean.Grundlagen

/-- Erster Tag der hier gerechneten Fassung (Dateikopf). -/
def fassungAb : Datum := ⟨2025, 9, 1⟩

/-- Anker vom 1. Februar bis 30. Juni 2020 rechnet das Modell nicht: COVID-19-VwBG und 1. COVID-19-JuBG haben Fristen
gehemmt, und das Modell rechnet die Hemmung nicht. Ohne Wirkung, solange die Fassung ab 2025 gerechnet wird. -/
def rechenbar (t : Datum) : Bool := !(Datum.le ⟨2020, 2, 1⟩ t && Datum.le t ⟨2020, 6, 30⟩)

/-- Gilt die hier gerechnete Fassung am Tag `t`, und rechnet das Modell den Tag? -/
def geltend (t : Datum) : Bool := decide (2000 ≤ t.jahr) && Datum.le fassungAb t && rechenbar t

/-- Hat die Person mit Geburtstag `geburt` bis zum Ende des Tages `ziel` das `n`. Lebensjahr vollendet (Zählweise im Dateikopf)? -/
def vollendet (geburt ziel : Datum) (n : Nat) : Bool := Datum.le (geburt.plusJahre n) ziel

/-- § 4 Abs 1: wahlberechtigt ist, wer am Stichtag Kammerzugehöriger ist (lit a), am Stichtag nicht vom Wahlrecht zum Landtag ausgeschlossen
ist (lit b), und spätestens am Tag der Wahl das 16. Lebensjahr vollendet hat (lit c). Die Zugehörigkeit und der Landtagsausschluss sind
Eingaben am Stichtag. Das Wahlrecht hängt nicht an der Staatsangehörigkeit („ohne Unterschied der Staatsangehörigkeit“). `kammerzugehoerig` ist die
Feststellung nach lit a, nicht eine Zweifelslage: bei Zweifeln gilt Abs 2 (Kammerumlage), das Modell rechnet Abs 2 nicht, und ein
`false` ist deshalb nur dann ein sicheres „nein“, wenn keine Zweifel bestehen. -/
def wahlberechtigt (geburt wahltag : Datum) (kammerzugehoerig landtagAusgeschlossen : Bool) : Option Bool :=
  if geltend wahltag then some (vollendet geburt wahltag 16 && kammerzugehoerig && !landtagAusgeschlossen) else none

/-- § 5: wählbar ist, wer wahlberechtigt ist und spätestens am Tag der Wahl das 18. Lebensjahr vollendet hat. -/
def waehlbar (geburt wahltag : Datum) (wahlberechtigtAmStichtag : Bool) : Option Bool :=
  if geltend wahltag then some (vollendet geburt wahltag 18 && wahlberechtigtAmStichtag) else none

/-- § 15 Abs 1 Satz 2: ein Wahlvorschlag braucht die Unterstützung von mindestens zwei Mitgliedern der Vollversammlung ODER von
mindestens 20 Wahlberechtigten (eine Entweder-oder-Regel im Wortlaut). Lesart: `wahlberechtigte` zählt alle unterzeichnenden
Wahlberechtigten, auch die Mitglieder, sofern sie wahlberechtigt sind; ein Mitglied, das selbst unterzeichnet, zählt dann doppelt.
Der Text sagt nicht, ob die Mitglieder in der Zahl der 20 mitzählen; die Funktion folgt der genannten Lesart. -/
def unterstuetzungAusreichend (mitglieder wahlberechtigte : Nat) : Bool :=
  decide (2 ≤ mitglieder) || decide (20 ≤ wahlberechtigte)

/-- Die Zahl der Mandate (§ 2 Satz 2). -/
def anzahlMandate : Nat := 21

/-- § 28 Abs 2 bis 4: Mandate nach der Wahlzahl (21. größte Zahl). Das Modell rechnet exakte Brüche; der Text rundet die Zahlen auf drei
Dezimalstellen (Lesart, im Dateikopf). Ein Gleichstand an der Wahlzahl ergibt `none`: dann entscheidet das Los, das das Modell nicht enthält. -/
def mandateKammer (summen : List Nat) : Option (List Nat) :=
  LWKammer.Wahlzahl.mandate anzahlMandate summen

/-! ## Beispiele und Grenzen -/

-- Unterstützung: zwei Mitglieder genügen, und 20 Wahlberechtigte genügen; ein Mitglied und 19 nicht.
example : unterstuetzungAusreichend 2 0 = true := by decide
example : unterstuetzungAusreichend 1 20 = true := by decide
example : unterstuetzungAusreichend 1 19 = false := by decide

-- Wahlrecht: 16 am Wahltag (Geburt 28. März 2011, Wahltag 28. März 2027), mit Kammerzugehörigkeit und ohne Landtagsausschluss.
theorem ktn_lak_wahlrecht_alter : wahlberechtigt ⟨2011, 3, 28⟩ ⟨2027, 3, 28⟩ true false = some true := by decide +kernel
example : wahlberechtigt ⟨2011, 3, 29⟩ ⟨2027, 3, 28⟩ true false = some false := by decide +kernel
example : wahlberechtigt ⟨2011, 3, 28⟩ ⟨2027, 3, 28⟩ false false = some false := by decide +kernel
example : wahlberechtigt ⟨2011, 3, 28⟩ ⟨2027, 3, 28⟩ true true = some false := by decide +kernel
example : wahlberechtigt ⟨2011, 3, 28⟩ ⟨2020, 3, 28⟩ true false = none := by decide +kernel

-- Wählbarkeit: 18 am Wahltag (Geburt 28. März 2009).
example : waehlbar ⟨2009, 3, 28⟩ ⟨2027, 3, 28⟩ true = some true := by decide +kernel
example : waehlbar ⟨2009, 3, 29⟩ ⟨2027, 3, 28⟩ true = some false := by decide +kernel

-- Mandate: 21 Mandate. Zwei Listen mit 1000 und 0: alle 21 an die erste.
theorem ktn_lak_wahlrecht_mandate : mandateKammer [1000, 0] = some [21, 0] := by decide +kernel
-- Gleichstand an der 21. Zahl: Listen 42 und 42 (zwei gleiche Reihen): `none`.
example : mandateKammer [42, 42] = none := by decide +kernel

end AustrianLawLean.KtnLAKWO.Wahlrecht
