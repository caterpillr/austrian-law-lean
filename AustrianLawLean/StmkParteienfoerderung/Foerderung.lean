/-!
# Parteienförderungs-Verfassungsgesetz Steiermark: Landesförderung (Sockel und Steigerung), Auszahlung, Rundung, Wahlwerbungs-Höchstbetrag und Sanktion

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 30. Dezember 2026, Gesetzesnummer 20000209 (Parteienförderungs-Verfassungsgesetz, PFöLVG).
Dokumentnummern: § 3 `LST40035621` (Fassung LGBl. Nr. 3/2026, in Kraft mit 1. Jänner 2026; die Vorfassung gilt bis 31. Dezember 2025),
§ 12 `LST40015583` (seit 1. Jänner 2014), § 13 `LST40003165` (seit 1. Jänner 2013), § 15a `LST40035509` (Fassung LGBl. Nr. 117/2025; Abs 1 nach § 18a Abs 4 seit 1. Jänner 2026;
die Vorfassung gilt bis 31. Dezember 2025), § 17a `LST40035511` (Fassung LGBl. Nr. 117/2025, in Kraft mit 1. Jänner 2026 nach § 18a Abs 4), § 11 `LST40035624`, § 17 `LST40035626`.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2013 (§ 18). Die Beträge stehen je Fassung unterschiedlich: der Multiplikator des § 3 Abs 1 (12,70 Euro) gilt
ab dem Auszahlungstermin 31. Jänner 2026 (§ 17 Abs 9, Fassung LGBl. Nr. 3/2026). Eine Förderung für ein früheres Jahr rechnet das Modell mit dem
Satz, den der Aufrufer nennt; das Modell kennt keine Vorfassung. Die Wertsicherung des § 11 Abs 2 (ab 2026) ist nicht gerechnet: Der Satz
ist die Eingabe, und die Auszahlung zum 31. Juli 2026 hängt an dem Index, den das Modell nicht kennt.
§ 15a trat mit 20. September 2019 in Kraft (§ 18a Abs 3), sein Abs 1 in der Fassung LGBl. Nr. 117/2025 mit 1. Jänner 2026 (§ 18a Abs 4).
Vorfassungen sind nicht gelesen. Die Beispiele nehmen die Beträge der Fassung 2026 an.

## Quellen

Zitate sind gegen den RIS-Text gelesen (`.ris-cache`, `tools/zitate.py`). Rechtsprechung: siehe unten.

## Rechtsprechung

Suche im RIS nach dem Titel ‚Parteienförderungs-Verfassungsgesetz‘ (Vwgh, Vfgh, Justiz): keine Entscheidung. Der Lvwg hat zwei Entscheidungen
(2016) zu § 6a und § 6b (Förderung aus Gemeindemitteln) geliefert; sie betreffen den nicht modellierten Abschnitt und sind nicht übernommen.
Zu § 3, § 13, § 15a und § 17a ist keine Entscheidung gefunden.

## Befunde

* **Der Jahresbetrag hat einen Sockel, der nicht von den Mandaten abhängt (`parteiJahresanteil`).** § 3 Abs 2: 50 000 Euro je Landtagspartei,
  gleichmäßig. Die Steigerung (§ 3 Abs 3) ist die Differenz zwischen dem Jahresbetrag und dem Sockel. Das ergibt: je Partei 50 000 Euro plus
  Stimmanteil. Beispiel: 100 000 Wahlberechtigte, drei Parteien, eine mit 3 000 von 10 000 Stimmen: 386 000 Euro.
* **Liegt der Jahresbetrag unter dem Sockel, schweigt der Text (`steigerungCent`).** § 3 Abs 3 nennt nur die Differenz. Eine negative
  Steigerung wird nicht gerechnet: `offen`.
* **Gerundet wird erst der Förderbetrag, nicht der Stimmanteil (`parteiJahresanteil`).** § 13 rundet den Betrag nach § 3 Abs 4; das Modell
  rundet Sockelanteil und Steigerungsanteil zusammen als genauen Bruch. Beispiel: 100 000 Wahlberechtigte, drei Parteien, eine von drei
  Stimmen: 423 333,33… Euro, also 423 300 Euro. Für den Stimmanteil allein gibt es keine Rundung (`anteilStimmenCent`: `offen`).
* **Die Rundung auf 100 Euro (§ 13) ist eine Lesart (`aufHundertEuro`).** Der Text sagt „auf- bzw. abzurunden“, also auf den nächsten vollen
  100-Euro-Betrag. Für die Mitte (genau 50 Euro) gibt es keine Regel: `offen`. Die Abweichung ist höchstens 50 Euro (`aufHundertEuro_nah`).
* **Der Höchstbetrag der Wahlwerbung ist eine Grenze, die von der Art der Wahl abhängt (`grenzeEingehalten`).** § 15a Abs 1: eine Million Euro
  für die Landtagswahl, 400 000 Euro für die Gemeinderatswahl in Graz. Die Ausnahme für die auf die Person abgestimmte Wahlwerbung je
  Wahlwerber (2 500 Euro Landtag, 1 500 Euro Gemeinderat Graz) ist nach Wahl getrennt (`ausnahmeCent`).
* **Die Geldbuße hängt am Prozentsatz der Überschreitung, ohne Rundung (`busse`).** § 17a Abs 1 Z 1: bis zu 25 % über dem Höchstbetrag, die
  Hälfte des Überschreitungsbetrags; Z 2: mehr als 25 %, der ganze Überschreitungsbetrag. Genau 25 % ist noch „bis zu 25 %“. Bei einer
  ungeraden Zahl Cent ist die Hälfte `offen`, weil der Text nicht rundet.

## Lesarten

* **‚Wahl‘ bei der Gemeinderatswahl (§ 15a Abs 1, § 7 Z 1):** Die Grenze für Graz (400 000 Euro) gilt für die Wahl des Gemeinderates der
  Stadt Graz; die Gemeinderatswahl in den übrigen Gemeinden ist nicht gerechnet (eigener Abschnitt, siehe unten).
* **Rundung nach § 13 (Mitte):** Eine Lesart, siehe oben. Das Gesetz nennt keine Rundung für die Mitte.
* **Summe von Ausgaben und Überschreitung (§ 17a Abs 1):** Der Überschreitungsbetrag ist die Ausgabe ohne die Ausnahmen des § 15a Abs 1
  Satz 4, abzüglich des Höchstbetrags. Ob die Ausnahme für den einzelnen Wahlwerber vor oder nach dem Vergleich abzuziehen ist, sagt der
  Text in seiner Reihenfolge; das Modell zieht sie vorher ab, der Aufrufer übergibt die anrechenbare Summe.

## Nicht modelliert

* § 1, § 2 (Antrag mit Ausschlussfrist, drei Monate nach dem Wahltag im Wahljahr): Tatsachen und Fristen; die Fristen sind Tagesfristen mit
  eigenem Fristende und nicht gerechnet.
* § 3 Abs 4 und 5 (Antragsberechtigung der Landtagspartei; Aliquotierung des Halbjahresbetrags im Wahljahr, letzter Satz nach § 18a
  Abs 5 außer Kraft): die Zeitanteile vor und nach der Wahl sind Tage, die das Modell nicht zählt.
* § 4 bis § 6g (Förderung der bezirks- und gemeindepolitischen Arbeit; Gemeindeförderung, Graz, Überweisungen nach § 6c): ein eigener
  Abschnitt mit Gemeindemitteln, Gemeindeverhältnissen und Überweisungen. Nicht gerechnet; die Lvwg-Entscheidungen zu § 6a und § 6b betreffen ihn.
* § 6e und § 6f (Graz): Mindest- und Höchstbetrag je Wahlberechtigtem, der Gemeinderat entscheidet über die Höhe: Entscheidung ohne Maßstab
  im Text, nicht gerechnet.
* § 8 (Exklusivität): Verbot weiterer Förderung durch Land und Gemeinden; kein Maßstab zum Rechnen.
* § 9 (Bescheid) und § 10 (Verwendung, Kontrolle nach Parteiengesetz 2012): Pflichten und Verfahren.
* § 11 Abs 1 (Wertsicherung der Beträge nach § 6 Abs 1, § 6c Abs 1, § 6f Abs 1): der Index ist nicht Teil des Modells.
* § 15 (Rücklagen für vier Jahre), § 15b (Prüfung durch den Landesrechnungshof, sechs Monate nach der Wahl), § 17a Abs 2 und 3 (Abzug von
  der nächsten Förderung; Verlust bei fehlender Aufstellung): Fristen und Verfahren, nicht gerechnet.
* § 15a Abs 1 Sätze 3 und 4: die Zusammenrechnung gemeinsamer Wahlvorschläge und die Einrechnung der Wahlwerber gibt der Aufrufer als Summe ein.
* § 17 Abs 9 (Auszahlung 31. Jänner 2026 mit dem Multiplikator 12,70 Euro statt der Hälfte des Vorjahres): `januarBetragCent` gilt dafür nicht.
* § 12 Abs 1 Satz 1 und 3 (Fälligkeit Halbjahr, Zeitpunkt Auszahlung): die Auszahlung zum 31. Jänner ist als Hälfte des Vorjahresbetrags
  modelliert (`januarBetragCent`); der Fall ohne Vorjahresbetrag ist nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 12, 13, 15a, 17a PFöLVG Stmk (Landesförderung aus Sockel und Steigerung, Auszahlung im Jänner, Rundung auf 100 Euro, Höchstbetrag und Geldbuße bei Wahlwerbung) | `parteiJahresanteil`, `aufHundertEuro`, `grenzeEingehalten`, `busse`

namespace AustrianLawLean.StmkParteienfoerderung

/-- Ergebnis einer Rechnung in Cent. `offen`: das Gesetz legt das Ergebnis nicht fest (negative Steigerung, Bruch ohne Rundungsregel,
Mitte der Rundung). `unmoeglich`: die Eingaben widersprechen einander. -/
inductive Ergebnis where
  | cent (n : Nat)
  | offen
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Der Jahresbetrag ist die Zahl der Wahlberechtigten zur letzten Landtagswahl mal dem Betrag. Der Betrag wird in Cent
übergeben (12,70 Euro sind 1 270 Cent); die Wertsicherung nach § 11 Abs 2 ist nicht gerechnet.
@key 20000209/p3/abs1/satz1 -/
def jahresbetragCent (satzCent wahlberechtigte : Nat) : Nat :=
  satzCent * wahlberechtigte

/-- § 3 Abs 2 Satz 1: Der Sockelbetrag ist die Zahl der Landtagsparteien mal 50 000 Euro (in Cent).
@key 20000209/p3/abs2/satz1 -/
def sockelCent (parteien : Nat) : Nat :=
  parteien * 5000000

/-- § 3 Abs 2 Satz 2: Der Sockel wird gleichmäßig auf alle Landtagsparteien verteilt, unabhängig von den Mandaten: je Partei 50 000 Euro.
@key 20000209/p3/abs2/satz2 -/
def sockelJeParteiCent : Nat := 5000000

/-- § 3 Abs 3 Satz 1: Der Steigerungsbetrag ist die Differenz zwischen Jahresbetrag und Sockelbetrag. Liegt der Jahresbetrag unter dem Sockel,
schweigt der Text: `offen`.
@key 20000209/p3/abs3/satz1 -/
def steigerungCent (gesamt sockel : Nat) : Ergebnis :=
  if sockel ≤ gesamt then .cent (gesamt - sockel) else .offen

/-- § 3 Abs 3 Satz 2: Anteil am Steigerungsbetrag nach gültigen Stimmen. Das Gesetz rundet nicht: ein Anteil, der nicht glatt in Cent
aufgeht, ist `offen`. Eine Partei mit mehr Stimmen als die Summe ist `unmoeglich`.
@key 20000209/p3/abs3/satz2 -/
def anteilStimmenCent (betrag stimmen summe : Nat) : Ergebnis :=
  if summe = 0 ∨ summe < stimmen then .unmoeglich
  else if (betrag * stimmen) % summe = 0 then .cent ((betrag * stimmen) / summe)
  else .offen

/-- § 12 Abs 1: Im Jänner kommt die Hälfte des Jahresbetrags des Vorjahres zur Auszahlung. Geht die Hälfte nicht glatt auf, ist sie `offen`.
Für die Auszahlung zum 31. Jänner 2026 gilt die Ausnahme des § 17 Abs 9 (Multiplikator 12,70 Euro); diese Funktion gilt dafür nicht.
@key 20000209/p12/abs1/satz2
@nicht-modelliert 20000209/p12/abs1/satz1: Fälligkeit der Halbjahresbeträge am 31. Jänner und 31. Juli; Termine ohne Rechnung
@nicht-modelliert 20000209/p12/abs1/satz3: Wertsicherung bei der Auszahlung im Juli; der Index ist nicht Teil des Modells
@nicht-modelliert 20000209/p12/abs1/satz4: Halbjahresbetrag ohne Vorjahresbetrag
@nicht-modelliert 20000209/p12/abs1/satz5: Ausnahme für den 2. Abschnitt des 2. Teiles (Gemeinden), der nicht modelliert ist
@nicht-modelliert 20000209/p12/abs2: Zahlung auf das im Antrag genannte Konto -/
def januarBetragCent (vorjahrCent : Nat) : Ergebnis :=
  if vorjahrCent % 2 = 0 then .cent (vorjahrCent / 2) else .offen

/-- § 13 (Lesart): Förderbeträge werden auf volle 100 Euro auf- bzw. abgerundet, also auf den nächsten vollen 100-Euro-Betrag. Genau in der
Mitte (50 Euro über einem vollen Betrag) regelt der Text nichts: `offen`. -/
def aufHundertEuro (cent : Nat) : Ergebnis :=
  if cent % 10000 = 0 then .cent cent
  else if cent % 10000 < 5000 then .cent (cent - cent % 10000)
  else if cent % 10000 = 5000 then .offen
  else .cent (cent - cent % 10000 + 10000)

/-- Die Rundung nach § 13 weicht von dem Betrag höchstens um 50 Euro ab, in beide Richtungen, sobald sie ein Ergebnis gibt. -/
theorem aufHundertEuro_nah (c n : Nat) (h : aufHundertEuro c = .cent n) :
    n ≤ c + 5000 ∧ c ≤ n + 5000 := by
  unfold aufHundertEuro at h
  split at h
  · cases h
    omega
  · split at h
    · cases h
      omega
    · split at h
      · cases h
      · cases h
        omega

/-- § 13 (Lesart wie `aufHundertEuro`) für den genauen Bruch `zaehler / nenner` Cent: Rundung auf volle 100 Euro ohne vorheriges Runden
auf Cent. Genau in der Mitte `offen`.
@key 20000209/p13 -/
def bruchAufHundertEuro (zaehler nenner : Nat) : Ergebnis :=
  if nenner = 0 then .unmoeglich
  else if 2 * (zaehler % (10000 * nenner)) < 10000 * nenner then .cent (zaehler / (10000 * nenner) * 10000)
  else if 2 * (zaehler % (10000 * nenner)) = 10000 * nenner then .offen
  else .cent ((zaehler / (10000 * nenner) + 1) * 10000)

/-- § 3 Abs 2 bis 4 und § 13: der Jahresanteil einer Landtagspartei in Cent, mit Satz je Wahlberechtigtem, Zahl der Wahlberechtigten,
Zahl der Landtagsparteien und Stimmen der Partei und aller Landtagsparteien. Gerundet wird die Summe aus Sockelanteil und Steigerungsanteil.
@key 20000209/p3/abs1/satz2
@nicht-modelliert 20000209/p3/abs4: Antragsberechtigung; der Anteil, auf den sie sich bezieht, ist hier gerechnet
@nicht-modelliert 20000209/p3/abs5: Aufteilung des Halbjahresbetrags im Wahljahr; die Tage vor und nach der Wahl sind keine Eingabe -/
def parteiJahresanteil (satzCent wahlber parteien stimmenPartei stimmenAlle : Nat) : Ergebnis :=
  if parteien = 0 then .unmoeglich else
  match steigerungCent (jahresbetragCent satzCent wahlber) (sockelCent parteien) with
  | .cent st =>
    if stimmenAlle = 0 ∨ stimmenAlle < stimmenPartei then .unmoeglich
    else bruchAufHundertEuro (sockelJeParteiCent * stimmenAlle + st * stimmenPartei) stimmenAlle
  | e => e

/-- § 15a Abs 1: Höchstbetrag für Wahlwerbung in Cent, je nach Wahl: eine Million Euro für die Landtagswahl, 400 000 Euro für die
Gemeinderatswahl in Graz.
@key 20000209/p15a/abs1/satz1
@nicht-modelliert 20000209/p15a/abs1/satz2: Zeitraum der Wahlwerbungsausgaben; die Summe ist Eingabe
@nicht-modelliert 20000209/p15a/abs1/satz3: Zusammenrechnung mehrerer Parteien; die Summe ist Eingabe
@nicht-modelliert 20000209/p15a/abs2: Liste der Wahlwerbungsausgaben; die Summe ist Eingabe -/
inductive Wahl where
  | landtag
  | grazGemeinderat
  deriving DecidableEq, Repr

def hoechstCent : Wahl → Nat
  | .landtag => 100000000
  | .grazGemeinderat => 40000000

/-- § 15a Abs 1 Satz 4: Ausgaben einzelner Wahlwerber für die auf ihre Person abgestimmte Wahlwerbung bleiben außer Betracht: bis 2 500 Euro
(Landtagswahl) und bis 1 500 Euro (Gemeinderatswahl in Graz). Angaben in Cent.
@key 20000209/p15a/abs1/satz4 -/
def ausnahmeCent : Wahl → Nat
  | .landtag => 250000
  | .grazGemeinderat => 150000

/-- § 15a Abs 1 Satz 4: Die Ausgaben einzelner Wahlwerber für ihre eigene Person bleiben bis zur Ausnahme außer Betracht; die Funktion
gibt den anrechenbaren Teil zurück (Abzug je Wahlwerber, vor der Summe).
-/
def personenAnrechenbarCent (w : Wahl) (ausgabe : Nat) : Nat :=
  ausgabe - min ausgabe (ausnahmeCent w)

/-- § 15a Abs 1: Der Ausgabenbetrag gilt als eingehalten, wenn er den Höchstbetrag nicht übersteigt (Grenze eingeschlossen). -/
abbrev grenzeEingehalten (w : Wahl) (ausgaben : Nat) : Prop :=
  ausgaben ≤ hoechstCent w

/-- § 17a Abs 1: Geldbuße bei Überschreitung des Höchstbetrags. `keine`: der Höchstbetrag ist eingehalten. `cent`: die Buße in Cent.
`offen`: die Hälfte des Überschreitungsbetrags geht nicht glatt auf (der Text rundet nicht). -/
inductive Busse where
  | keine
  | cent (n : Nat)
  | offen
  deriving DecidableEq, Repr

/-- § 17a Abs 1: Bis zu 25 % über dem Höchstbetrag ist die Buße die Hälfte des Überschreitungsbetrags (Z 1); mehr als 25 % der ganze
Überschreitungsbetrag (Z 2). Ein Betrag von genau 25 % ist noch „bis zu 25 %“ und gilt nach Z 1 (`u * 4 ≤ Höchstbetrag`).
@key 20000209/p17a/abs1
@nicht-modelliert 20000209/p17a/abs2: Abzug von der nächsten Förderung oder Vorschreibung; Einhebung ohne eigene Rechnung
@nicht-modelliert 20000209/p17a/abs3: Verlust der Förderung bei fehlender Aufstellung; die Frist des § 15b ist nicht gerechnet -/
def busse (w : Wahl) (ausgaben : Nat) : Busse :=
  if ausgaben ≤ hoechstCent w then .keine
  else if (ausgaben - hoechstCent w) * 4 ≤ hoechstCent w then
    if (ausgaben - hoechstCent w) % 2 = 0 then .cent ((ausgaben - hoechstCent w) / 2) else .offen
  else .cent (ausgaben - hoechstCent w)

/-- Eine Buße ist nie höher als die Überschreitung selbst (§ 17a Abs 1: höchstens der ganze Überschreitungsbetrag). -/
theorem busse_hoechstens_ueberschreitung (w : Wahl) (a b : Nat) (h : busse w a = .cent b) :
    b ≤ a - hoechstCent w := by
  unfold busse at h
  split at h
  · cases h
  · split at h
    · split at h
      · cases h
        omega
      · cases h
    · cases h
      omega

example : jahresbetragCent 1270 100000 = 127000000 := by decide
example : sockelCent 3 = 15000000 := by decide
example : steigerungCent 127000000 15000000 = .cent 112000000 := by decide
example : steigerungCent 100 200 = .offen := by decide
example : anteilStimmenCent 112000000 3000 10000 = .cent 33600000 := by decide
example : anteilStimmenCent 100 1 3 = .offen := by decide
example : parteiJahresanteil 1270 100000 3 3000 10000 = .cent 38600000 := by decide
example : parteiJahresanteil 1270 100000 3 3000 3000 = .cent 117000000 := by decide
example : parteiJahresanteil 1270 100001 3 3000 10000 = .cent 38600000 := by decide
example : parteiJahresanteil 1270 100000 0 3000 10000 = .unmoeglich := by decide
example : parteiJahresanteil 1270 100000 3 1 3 = .cent 42330000 := by decide
example : parteiJahresanteil 1270 100000 3 4 3 = .unmoeglich := by decide
example : parteiJahresanteil 1 5005000 1 1 1 = .offen := by decide
example : bruchAufHundertEuro 38605001 1 = aufHundertEuro 38605001 := by decide
example : bruchAufHundertEuro 38605000 1 = aufHundertEuro 38605000 := by decide
example : januarBetragCent 38600000 = .cent 19300000 := by decide
example : januarBetragCent 3 = .offen := by decide
example : aufHundertEuro 38600000 = .cent 38600000 := by decide
example : aufHundertEuro 38604999 = .cent 38600000 := by decide
example : aufHundertEuro 38605001 = .cent 38610000 := by decide
example : aufHundertEuro 38605000 = .offen := by decide
example : grenzeEingehalten .landtag 100000000 := by decide
example : ¬ grenzeEingehalten .landtag 100000001 := by decide
example : busse .landtag 100000000 = .keine := by decide
example : busse .landtag 120000000 = .cent 10000000 := by decide
example : busse .landtag 125000000 = .cent 12500000 := by decide
example : busse .landtag 125000001 = .cent 25000001 := by decide
example : busse .landtag 100000001 = .offen := by decide
example : busse .grazGemeinderat 50000000 = .cent 5000000 := by decide

end AustrianLawLean.StmkParteienfoerderung
