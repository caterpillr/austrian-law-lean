import AustrianLawLean.Grundlagen.Gremienbeschluss
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermark: Beschlüsse der Gesundheitsplattform und der Landes-Zielsteuerungskommission
(StGFG 2017, §§ 13, 14, 15, 19 und 20)

Fassung: RIS, Steiermärkisches Gesundheitsfondsgesetz 2017 – StGFG 2017 (Gesetzesnummer `20001413`), geltende
Fassung am 30. Dezember 2026: § 13 (`LST40033740`), § 14 (`LST40033741`), § 15 (`LST40033742`), § 19 (`LST40033744`),
§ 20 (`LST40033745`). Die Gesetzesnummer `20001413` trägt im Bestand auch ein Bundesgesetz; die Schlüssel tragen deshalb die
Dokumentnummer.

Wortlaut § 13 Abs 1 Satz 2: „Eine Einberufung hat auch binnen vier Wochen zu erfolgen, wenn dies mindestens sieben Mitglieder unter gleichzeitiger Angabe des Grundes schriftlich verlangen.“

Wortlaut § 15 Abs 3: „Die Beschlussfähigkeit ist gegeben, wenn die Ladung ordnungsgemäß erfolgt ist und mehr als die Hälfte ihrer Mitglieder, unter ihnen zumindest fünf Landes- sowie fünf Sozialversicherungsvertreter, vertreten sind.“

Wortlaut § 15 Abs 4 (Auszug): „Die Gesundheitsplattform fasst ihre Beschlüsse mit einfacher Mehrheit der abgegebenen Stimmen. Bei Stimmengleichheit entscheidet die/der Vorsitzende.“

Wortlaut § 20 Abs 4 (Auszug): „Für das Einvernehmen gem. Abs. 3 ist innerhalb der Kurie des Landes eine Stimmenmehrheit erforderlich, eine Stimmenthaltung ist nicht zulässig.“

## Geltungsbeginn

Gerechnet werden die Beschlussregeln für Sitzungen ab dem 18. Dezember 2024. Die Novelle LGBl. Nr. 145/2024 wurde am
17. Dezember 2024 kundgemacht und setzt § 15 und § 20 Abs 2 rückwirkend mit 1. Jänner 2024 in Kraft (§ 29a Abs 5 Z 2);
nach § 28a bleiben die bis zur Kundmachung nach altem Recht gefassten Beschlüsse aufrecht. Für Sitzungen bis zum
17. Dezember 2024 ist das Ergebnis deshalb `offen`. Die Vorfassungen unterscheiden sich: 2017 und 2020 hatte § 14
Abs 1 zwanzig Mitglieder, die Mitglieder des Landes hatten in Fondsangelegenheiten fünf statt sechs Stimmen, und § 20
Abs 2 verlangte je drei Mitglieder. Die Einberufung nach § 13 Abs 1 lautet seit 2017 gleich; gerechnet wird sie für
Verlangen ab 1. Jänner 2018 (das Gesetz trat am 1. Jänner 2017 in Kraft, der Tag seiner Kundmachung ist nicht
gelesen). Die Aussetzung von Fristen im Frühjahr 2020 betrifft Verfahren vor Behörden und Gerichten, nicht die
Einberufung eines Gremiums; die Beschlussregeln beginnen erst später.

## Rechtsprechung

Abgefragt am 30. Dezember 2026 (Trefferzahlen): ‚StGFG‘ VwGH 1 (Ra 2018/11/0175), LVwG 1 (LVwG 41.19-1133/2026);
‚Gesundheitsplattform‘ VwGH 28, VfGH 15, LVwG 25, OGH 4; ‚Landes-Zielsteuerungskommission‘ VwGH 5, VfGH 11,
LVwG 16, OGH 0. Die beiden Treffer zu ‚StGFG‘ sind nicht im Volltext gelesen; nach der Trefferliste betreffen sie eine
Krankenanstalt und die Informationsfreiheit (Landesrechnungshof). Gespeichert und angesehen sind nur einzelne Volltexte; keiner davon betrifft diese Beschlussregeln, und
keine Entscheidung wird zitiert.

## Befunde

* Stimmen in Fondsangelegenheiten alle sechs Mitglieder des Landes mit Ja, ist der Beschluss gefasst, gleich wie die
  übrigen stimmen (§ 15 Abs 4 Z 1; `fonds_land_allein`). Ausgenommen sind die Vergabe der Mittel für
  krankenhausentlastende Maßnahmen, Einschränkungen des Leistungsangebots und die Übertragung von Aufgaben (Z 1, 3, 4);
  dazu kommt das Vetorecht des Bundes (Z 5). Die Beschlussfähigkeit ist eigens zu prüfen.
* Beschlussfähig ist die vollzählig entsandte Gesundheitsplattform ab zwölf Vertretenen mit je fünf aus Land und
  Sozialversicherung; mit zehn oder weniger nicht; bei elf ohne das Mitglied ohne Stimmrecht hängt es davon ab, ob dieses zu den
  „Mitgliedern“ zählt (§ 15 Abs 3).
* Die Zustimmung von drei Vierteln (§ 15 Abs 4 Z 2) lässt sich für alle Vertreter zusammen oder für jede Gruppe
  lesen; bei erreichter Stimmenmehrheit bleibt es deshalb `offen`, wenn nur eine der Lesarten die drei Viertel erreicht.

## Annahmen

* Gezählt werden Ja- und Nein-Stimmen je vertretener Person (§ 14 Abs 5). Mehr Stimmen als Sitze gibt es nicht;
  solche Eingaben liefern `offen`.
* **Lesart (Stichstimme):** Bei Gleichstand entscheidet die Stimme der oder des Vorsitzenden (`vorsitzJa`). Wurde
  keine Stimme abgegeben, ist das Ergebnis `offen`.
* **Lesarten (Bezugsgröße der Beschlussfähigkeit):** 22 Mitglieder (mit dem Mitglied ohne Stimmrecht, das dann auch
  mitgezählt wird) oder 21 Stimmberechtigte; und, wenn Mitglieder nicht entsandt wurden, mit oder ohne diese (§ 14 Abs 2:
  die Plattform gilt „auch ohne diese als vollständig“). Ebenso offen ist, ob das Mitglied ohne Stimmrecht als
  Sozialversicherungsvertreter zählt. Nur wo alle Lesarten übereinstimmen, steht `ja` oder `nein`.
* **Lesart (Einvernehmen und Mehrheit):** Ob neben dem Einvernehmen auch die Stimmenmehrheit aller nötig ist, sagt
  § 15 Abs 4 nicht; hat das Einvernehmen keine Mehrheit aller, ist das Ergebnis `offen`.
* Übertragene Stimmen (§ 20 Abs 2 Satz 2) zählen nur, wenn die Übertragung schriftlich für den Einzelfall erfolgt ist;
  die eingegebenen Stimmen sind die gültigen. Für die Anwesenheit zählen die anwesenden Personen, nicht die
  Vertretenen (§ 20 Abs 2: „anwesend“; anders § 15 Abs 3: „vertreten“).
* Ein „zu spät“ beim schriftlichen Veto gibt es nicht, weil der Beginn der Woche nicht geregelt ist.
* **Lesarten (drei Viertel):** bezogen auf alle 13 Sitze, auf die entsandten oder auf die abgegebenen Stimmen dieser
  drei Gruppen, jeweils zusammen oder je Gruppe.
* **Lesart (Einvernehmen):** auf beiden Seiten eine Mehrheit. Ein Gleichstand auf einer Seite ist `offen`, außer bei
  der Übertragung von Aufgaben: § 15 Abs 4 Z 4 verweist auf § 20, dort gibt die Stimme des für das
  Krankenanstaltenwesen zuständigen Mitglieds den Ausschlag, das den Vorsitz führt (`vorsitzJa`).
* Die Ladung ist ordnungsgemäß, wenn die Eingabe `geladen` das sagt; Ladungsfristen stehen in der Geschäftsordnung.
* In der Landes-Zielsteuerungskommission zählen als anwesend die Erschienenen. Geben in der Kurie des Landes weniger
  Mitglieder eine Stimme ab, als anwesend sind, lag eine unzulässige Enthaltung vor; ihre Folge regelt der Wortlaut
  nicht (`offen`). Die Stimmen schließen übertragene ein; eine Enthaltung, die übertragene Stimmen zahlenmäßig
  ausgleichen, erkennt das Modell nicht.
* Die Frist von vier Wochen (§ 13 Abs 1) beginnt mit dem Zugang des Verlangens; ob sie sich vom Wochenende oder
  Feiertag verschiebt, ist offen (`Regel.keine` und `Regel.art5`).

## Nicht modelliert

@nicht-modelliert 20001413/p13@LST40033740/abs2: Verfügung der oder des Vorsitzenden in dringenden Fällen anstelle eines Beschlusses; kein Abstimmungsergebnis, hängt an unbestimmten Begriffen (nicht rückgängig zu machender Nachteil).
@nicht-modelliert 20001413/p13@LST40033740/abs3: Form und nachträgliche Vorlage solcher Verfügungen.
@nicht-modelliert 20001413/p13@LST40033740/abs4: Vertretung des Fonds nach außen.
@nicht-modelliert 20001413/p13@LST40033740/abs5: Gesundheitskonferenz mindestens einmal in drei Jahren; eine Veranstaltung, keine Sitzung und kein Beschluss der Plattform.
@nicht-modelliert 20001413/p15@LST40033742/abs2: Einberufung nach der Geschäftsordnung; Eingabe `geladen`.
@nicht-modelliert 20001413/p15@LST40033742/abs4/satz3: Einleitungssatz zu den Z 1 bis 5.
@nicht-modelliert 20001413/p14@LST40033741/abs2: Aufforderung zur Entsendung unter Fristsetzung (angemessene Frist, unbestimmt); die Folge für die Vollzähligkeit ist Eingabe `NichtEntsandt`.
@nicht-modelliert 20001413/p14@LST40033741/abs3: Erlöschen der Funktion (Verzicht, Tod, Widerruf, neuer Landtag); die Besetzung wird als gegeben übergeben.
@nicht-modelliert 20001413/p14@LST40033741/abs4: Neue Entsendung nach dem Zusammentritt des Landtages.
@nicht-modelliert 20001413/p14@LST40033741/abs5/satz1: Benennung von Ersatzmitgliedern; die Rechnung zählt die vertretene Person, nicht wer für sie stimmt.
@nicht-modelliert 20001413/p14@LST40033741/abs5/satz2: Sinngemäße Geltung der Abs 1 bis 4 für Ersatzmitglieder; wer sie sind, ist nicht Gegenstand der Eingaben.
@nicht-modelliert 20001413/p14@LST40033741/abs5/satz3: Wer vertreten darf (Ersatzmitglied, Vollmacht) wird nicht geprüft; die Gültigkeit einer Vertretung ist Tatfrage, gezählt wird je vertretene Person.
@nicht-modelliert 20001413/p14@LST40033741/abs5/satz4: Anmerkung zu den Änderungen, kein Regelungsinhalt.
@nicht-modelliert 20001413/p20@LST40033745/abs2/satz2: Ob eine Stimmrechtsübertragung schriftlich für den Einzelfall erfolgte, wird nicht geprüft; die eingegebenen Stimmen gelten als die gültigen.
@nicht-modelliert 20001413/p15@LST40033742/abs1: Vorsitz und Stellvertretung; der Vorsitz ist nur für die Stichstimme von Bedeutung.
@nicht-modelliert 20001413/p15@LST40033742/abs4/z3/satz2: Berücksichtigung der bisherigen Vertragslage.
@nicht-modelliert 20001413/p15@LST40033742/abs4/z3/satz3: Wer finanzielle Folgen plan- und vertragswidriger Beschränkungen trägt; eine Kostenregel, keine Beschlussregel.
@nicht-modelliert 20001413/p15@LST40033742/abs5: Landtagsparteien und Kammern entsenden Vertreter ohne Stimmrecht.
@nicht-modelliert 20001413/p15@LST40033742/abs6: Teilnahme weiterer Personen ohne Stimmrecht.
@nicht-modelliert 20001413/p15@LST40033742/abs7/satz2: Beiziehung von Expertinnen und Experten; sie stimmen nicht mit.
@nicht-modelliert 20001413/p15@LST40033742/abs8: Auskunftsrecht über finanzierungs- und planungsrelevante Angelegenheiten.
@nicht-modelliert 20001413/p15@LST40033742/abs9: Ausschüsse und Präsidium.
@nicht-modelliert 20001413/p15@LST40033742/abs10: Wirtschafts- und Kontrollausschuss.
@nicht-modelliert 20001413/p15@LST40033742/abs11: Fachbeirat für gendergerechte Gesundheit.
@nicht-modelliert 20001413/p15@LST40033742/abs12: Qualitätssicherungskommission.
@nicht-modelliert 20001413/p15@LST40033742/abs13: Vorgaben für die Geschäftsordnung (Einberufung drei Wochen, Anträge zehn Tage, Umlauf vierzehn Tage, Protokolleinwände vier Wochen); die Fristen wirken erst durch die Geschäftsordnung, die nicht gelesen ist.
@nicht-modelliert 20001413/p15@LST40033742/abs14: Geschäftsordnung der Ausschüsse und Fachbeiräte.
@nicht-modelliert 20001413/p19@LST40033744/abs2: Sinngemäße Anwendung von § 14 Abs 2 bis 5 auf die Kurien.
@nicht-modelliert 20001413/p20@LST40033745/abs1: Co-Vorsitz.
@nicht-modelliert 20001413/p20@LST40033745/abs3/satz3: Entscheidung der Kurie der Sozialversicherung nach deren Recht: Eingabe `svEntscheidung`.
@nicht-modelliert 20001413/p20@LST40033745/abs6: Vorgaben für die Geschäftsordnung der Landes-Zielsteuerungskommission.
@nicht-modelliert 20001413/p20@LST40033745/abs7: Präsidium und Beiräte.

Die übrigen Paragraphen des Gesetzes (Aufgaben, Mittel, Geschäftsführung, Strukturplan, Sanktionen, Schiedskommission,
Daten) sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 13, 14, 15, 19, 20 StGFG 2017 (Steiermark), Beschlüsse der Gesundheitsplattform und der Landes-Zielsteuerungskommission | `fonds_land_allein`, `quorum_ab_zwoelf`

namespace AustrianLawLean.StGFG2017.Beschlussfassung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Gremienbeschluss
open AustrianLawLean.Grundlagen.Fristende

/-- Stimmen einer Sitzung der Gesundheitsplattform (§ 14 Abs 1), je Gruppe. Gezählt wird je Person, eine vertretene
Person zählt mit ihrer Vertretung (§ 14 Abs 5). -/
structure Abstimmung where
  /-- Mitglieder des Landes (§ 14 Abs 1 Z 1 und 2, sechs Sitze): Ja-Stimmen. -/
  landJa : Nat
  /-- Mitglieder des Landes: Nein-Stimmen. -/
  landNein : Nat
  /-- Sozialversicherung (§ 14 Abs 1 Z 3 und 4, sechs Sitze): Ja-Stimmen. -/
  svJa : Nat
  /-- Sozialversicherung: Nein-Stimmen. -/
  svNein : Nat
  /-- Bund (§ 14 Abs 1 Z 5, ein Sitz): Ja-Stimmen. -/
  bundJa : Nat
  /-- Bund: Nein-Stimmen. -/
  bundNein : Nat
  /-- übrige Stimmberechtigte (§ 14 Abs 1 Z 6 bis 10, acht Sitze): Ja-Stimmen. -/
  sonstJa : Nat
  /-- übrige Stimmberechtigte: Nein-Stimmen. -/
  sonstNein : Nat
  deriving DecidableEq, Repr

/-- Nicht entsandte stimmberechtigte Mitglieder je Gruppe (§ 14 Abs 2). -/
structure NichtEntsandt where
  land : Nat
  sv : Nat
  bund : Nat
  sonst : Nat
  deriving DecidableEq, Repr

/-- Alle stimmberechtigten Mitglieder sind entsandt. -/
def vollzaehlig : NichtEntsandt := ⟨0, 0, 0, 0⟩

/-- Nicht mehr Stimmen als entsandte Mitglieder je Gruppe (§ 14 Abs 1: 6, 6, 1 und 8 Sitze).

@key 20001413/p14@LST40033741/abs1
-/
def Abstimmung.moeglich (a : Abstimmung) (f : NichtEntsandt) : Bool :=
  decide (a.landJa + a.landNein + f.land ≤ 6 ∧ a.svJa + a.svNein + f.sv ≤ 6 ∧ a.bundJa + a.bundNein + f.bund ≤ 1 ∧
    a.sonstJa + a.sonstNein + f.sonst ≤ 8)

/-- Die Angelegenheiten, die § 15 Abs 4 getrennt regelt. -/
inductive Angelegenheit where
  /-- Angelegenheiten des Fonds nach § 16 Abs 1 Z 1 ohne die Vergabe nach lit a (§ 15 Abs 4 Z 1 erster Satz). -/
  | fonds
  /-- Vergabe der Mittel für krankenhausentlastende Maßnahmen (§ 15 Abs 4 Z 1 zweiter Satz) und Einschränkungen des
  Leistungsangebots (Z 3): einvernehmlich zwischen Land und Sozialversicherung. -/
  | einvernehmen
  /-- Übertragung einzelner Aufgaben an die Landes-Zielsteuerungskommission (§ 15 Abs 4 Z 4). -/
  | uebertragung
  /-- allgemeine gesundheitspolitische Belange nach § 16 Abs 1 Z 2 (§ 15 Abs 4 Z 2). -/
  | gesundheitspolitisch
  /-- übrige Beschlüsse (§ 15 Abs 4 erster Satz). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Stimmen je Mitglied des Landes: in Angelegenheiten des Fonds sechs, sonst eine.

@key 20001413/p15@LST40033742/abs4/z1/satz1
-/
def landStimmen : Angelegenheit → Nat
  | .fonds => 6
  | _ => 1

/-- Ja-Stimmen mit dem Gewicht der Angelegenheit. -/
def Abstimmung.jaStimmen (a : Abstimmung) (g : Angelegenheit) : Nat :=
  landStimmen g * a.landJa + a.svJa + a.bundJa + a.sonstJa

/-- Nein-Stimmen mit dem Gewicht der Angelegenheit. -/
def Abstimmung.neinStimmen (a : Abstimmung) (g : Angelegenheit) : Nat :=
  landStimmen g * a.landNein + a.svNein + a.bundNein + a.sonstNein

/-- Stimmenmehrheit: mehr Ja- als Nein-Stimmen; bei Gleichstand entscheidet die Stimme der oder des Vorsitzenden
(Lesart: ohne eine abgegebene Stimme `offen`). `vorsitzJa` ist `offen`, wenn keine
Stimme des Vorsitzes bekannt ist, etwa weil er weder anwesend noch vertreten ist.

@key 20001413/p15@LST40033742/abs4/satz1
@key 20001413/p15@LST40033742/abs4/satz2
-/
def mehrheit (ja nein : Nat) (vorsitzJa : Wertung) : Wertung :=
  if nein < ja then .ja
  else if ja < nein then .nein
  else if ja = 0 then .offen
  else vorsitzJa

/-- Die Mehrheit einer Seite (Land oder Sozialversicherung) für das Einvernehmen: bei Gleichstand `offen`. -/
def seitenMehrheit (ja nein : Nat) : Wertung :=
  if nein < ja then .ja
  else if ja < nein then .nein
  else .offen

/-- Zustimmung von mindestens drei Vierteln der Vertreter des Landes, der Sozialversicherung und des Bundes
(§ 15 Abs 4 Z 2). Bezugsgröße: alle Sitze, die entsandten oder die abgegebenen Stimmen; jeweils zusammen oder je
Gruppe (Lesarten).

@key 20001413/p15@LST40033742/abs4/z2
-/
def dreiViertelZustimmung (a : Abstimmung) (f : NichtEntsandt) : Wertung :=
  let ja := a.landJa + a.svJa + a.bundJa
  let gesamt (basis : Nat) : Bool := decide (3 * basis ≤ 4 * ja)
  let jeGruppe (land sv bund : Nat) : Bool :=
    decide (3 * land ≤ 4 * a.landJa ∧ 3 * sv ≤ 4 * a.svJa ∧ 3 * bund ≤ 4 * a.bundJa)
  einig [gesamt 13, gesamt (13 - (f.land + f.sv + f.bund)), gesamt (ja + (a.landNein + a.svNein + a.bundNein)),
    jeGruppe 6 6 1, jeGruppe (6 - f.land) (6 - f.sv) (1 - f.bund),
    jeGruppe (a.landJa + a.landNein) (a.svJa + a.svNein) (a.bundJa + a.bundNein)]

/-- Ob neben dem Einvernehmen auch die Stimmenmehrheit aller nötig ist, sagt der Wortlaut nicht: Fehlt sie, ist das
Ergebnis `offen`, nicht `nein`. -/
def gesamtOderOffen (m : Wertung) : Wertung :=
  if m = .ja then .ja else .offen

/-- Beschluss der Gesundheitsplattform ohne das Vetorecht, nach der Fassung ab LGBl. Nr. 145/2024. -/
def beschlussNeu (g : Angelegenheit) (a : Abstimmung) (vorsitzJa : Wertung) (f : NichtEntsandt) : Wertung :=
  if !a.moeglich f then .offen
  else match g with
  | .fonds | .sonstige => mehrheit (a.jaStimmen g) (a.neinStimmen g) vorsitzJa
  | .gesundheitspolitisch =>
      (mehrheit (a.jaStimmen g) (a.neinStimmen g) vorsitzJa).und (dreiViertelZustimmung a f)
  | .einvernehmen =>
      ((seitenMehrheit a.landJa a.landNein).und (seitenMehrheit a.svJa a.svNein)).und
        (gesamtOderOffen (mehrheit (a.jaStimmen .sonstige) (a.neinStimmen .sonstige) vorsitzJa))
  | .uebertragung =>
      ((mehrheit a.landJa a.landNein vorsitzJa).und (seitenMehrheit a.svJa a.svNein)).und
        (gesamtOderOffen (mehrheit (a.jaStimmen .sonstige) (a.neinStimmen .sonstige) vorsitzJa))

/-- Vor dem 18. Dezember 2024 (Tag nach der Kundmachung der Novelle) wird nicht nach der neuen Fassung gerechnet. -/
def vorNovelle (stichtag : Datum) : Bool :=
  Datum.lt stichtag ⟨2024, 12, 18⟩

/-- **Beschluss** der Gesundheitsplattform in einer Sitzung am `stichtag`, ohne das Vetorecht des Bundes: `ja` gefasst,
`nein` nicht gefasst, `offen` vor dem 18. Dezember 2024, bei unmöglichen Zahlen oder offener Lesart.

@key 20001413/p15@LST40033742/abs4/z1
@key 20001413/p15@LST40033742/abs4/z3/satz1
@key 20001413/p15@LST40033742/abs4/z4
@key 20001413/p15@LST40033742/abs7/satz1
-/
def beschluss (stichtag : Datum) (g : Angelegenheit) (a : Abstimmung) (vorsitzJa : Wertung) (f : NichtEntsandt) : Wertung :=
  if vorNovelle stichtag then .offen else beschlussNeu g a vorsitzJa f

/-- **Beschlussfähigkeit** der Gesundheitsplattform (§ 15 Abs 3). `anwesend` sind die vertretenen Stimmberechtigten,
darunter `land` und `sv`; `dachverband` sagt, ob auch das Mitglied ohne Stimmrecht vertreten ist. Gerechnet wird
jede Lesart der Bezugsgröße.

@key 20001413/p15@LST40033742/abs3
@key 20001413/p14@LST40033741/abs2
-/
def beschlussfaehigkeit (stichtag : Datum) (geladen : Wertung) (f : NichtEntsandt) (anwesend land sv : Nat)
    (dachverband : Bool) : Wertung :=
  let fehlend := f.land + f.sv + f.bund + f.sonst
  let dv := if dachverband then 1 else 0
  let lesart (basis gezaehlt svGezaehlt : Nat) : Bool := decide (basis < 2 * gezaehlt ∧ 5 ≤ land ∧ 5 ≤ svGezaehlt)
  if vorNovelle stichtag then .offen
  else if ¬ (land + f.land ≤ 6 ∧ sv + f.sv ≤ 6 ∧ anwesend + fehlend ≤ 21 ∧ land + sv ≤ anwesend ∧
      f.bund ≤ 1 ∧ f.sonst ≤ 8 ∧ anwesend ≤ land + sv + (1 - f.bund) + (8 - f.sonst)) then .offen
  else geladen.und (einig
    [lesart 22 (anwesend + dv) sv, lesart 22 (anwesend + dv) (sv + dv),
     lesart 21 anwesend sv, lesart 21 anwesend (sv + dv),
     lesart (22 - fehlend) (anwesend + dv) sv, lesart (22 - fehlend) (anwesend + dv) (sv + dv),
     lesart (21 - fehlend) anwesend sv, lesart (21 - fehlend) anwesend (sv + dv)])

/-- **Beschluss der Landes-Zielsteuerungskommission** (§ 20 Abs 2 bis 4) ohne Vetorecht: mindestens je vier Mitglieder
beider Kurien anwesend, Stimmenmehrheit in der Kurie des Landes (bei Gleichstand die Stimme des Vorsitzes), und
Einvernehmen mit der Kurie der Sozialversicherung (`svEntscheidung`). `landJa` und `landNein` sind die Stimmen der
Kurie des Landes einschließlich übertragener.

@key 20001413/p19@LST40033744/abs1
@key 20001413/p20@LST40033745/abs2/satz1
@key 20001413/p20@LST40033745/abs3/satz1
@key 20001413/p20@LST40033745/abs3/satz2
@key 20001413/p20@LST40033745/abs4
-/
def lzkBeschluss (stichtag : Datum) (geladen : Wertung) (landJa landNein landAnwesend svAnwesend : Nat)
    (vorsitzJa : Wertung) (svEntscheidung : Wertung) : Wertung :=
  if vorNovelle stichtag then .offen
  else if ¬ (landJa + landNein ≤ 6 ∧ landAnwesend ≤ 6 ∧ svAnwesend ≤ 6) then .offen
  else
    let faehig : Wertung := geladen.und (if landAnwesend < 4 ∨ svAnwesend < 4 then .nein else .ja)
    let land : Wertung :=
      if landJa + landNein < landAnwesend then .offen else mehrheit landJa landNein vorsitzJa
    (faehig.und land).und svEntscheidung

/-- **Wirksamkeit** eines Beschlusses mit dem Vetorecht des Bundes (§ 15 Abs 4 Z 5, § 20 Abs 5): er scheitert nur, wenn
der Bund das Veto ausübt und ein Vetogrund vorliegt.

@key 20001413/p15@LST40033742/abs4/z5
@key 20001413/p20@LST40033745/abs5/satz1
-/
def wirksam (beschluss ausgeuebt verstoss : Wertung) : Wertung :=
  mitVeto beschluss ausgeuebt verstoss

/-- Das schriftliche Veto des an der Sitzung der Landes-Zielsteuerungskommission verhinderten Bundes (§ 20 Abs 5
Satz 2).

@key 20001413/p20@LST40033745/abs5/satz2
-/
def bundesvetoSchriftlich (sitzung eingang : Datum) (verhindert schriftlich begruendet : Bool) : Wertung :=
  schriftlichesVeto sitzung eingang verhindert schriftlich begruendet

/-- **Wurde die Gesundheitsplattform im Kalenderjahr `jahr` oft genug einberufen?** (§ 13 Abs 1 Satz 1): nach Bedarf,
jedenfalls aber zweimal jährlich. Lesart: ‚jährlich‘ meint das Kalenderjahr; `einberufungen` ist die Zahl der
Einberufungen in diesem Jahr, `stichtag` der Tag der Frage. Vor 2018 `offen`. Läuft das Jahr noch (Stichtag bis 31.
Dezember), ist die Antwort nur dann `nein`, wenn der Bedarf schon nicht gedeckt ist, sonst `offen`. Nach Ablauf des
Jahres genügen weniger als zwei nie; ab zwei kommt es darauf an, ob der Bedarf gedeckt ist (Wertung).

@key 20001413/p13@LST40033740/abs1/satz1
-/
def genugEinberufen (jahr : Nat) (stichtag : Datum) (einberufungen : Nat) (bedarfGedeckt : Wertung) : Wertung :=
  if jahr < 2018 then .offen
  else if Datum.le stichtag ⟨jahr, 12, 31⟩ then (if bedarfGedeckt = .nein then .nein else .offen)
  else if einberufungen < 2 then .nein else bedarfGedeckt

example : genugEinberufen 2025 ⟨2026, 1, 1⟩ 1 .ja = .nein ∧ genugEinberufen 2025 ⟨2026, 1, 1⟩ 2 .ja = .ja ∧
    genugEinberufen 2025 ⟨2026, 1, 1⟩ 2 .nein = .nein ∧ genugEinberufen 2025 ⟨2026, 1, 1⟩ 2 .offen = .offen ∧
    genugEinberufen 2025 ⟨2025, 12, 31⟩ 1 .ja = .offen ∧ genugEinberufen 2025 ⟨2025, 6, 30⟩ 2 .nein = .nein ∧
    genugEinberufen 2018 ⟨2019, 1, 1⟩ 2 .ja = .ja ∧ genugEinberufen 2017 ⟨2019, 1, 1⟩ 2 .ja = .offen := by decide

/-- **Pflicht zur Einberufung auf Verlangen** (§ 13 Abs 1 Satz 2): mindestens sieben Mitglieder, schriftlich, mit
Angabe des Grundes. Mehr als 22 Unterschriften gibt es nicht (`none`).

@key 20001413/p13@LST40033740/abs1/satz2
-/
def einberufungVerlangt (mitglieder : Nat) (schriftlich grundAngegeben : Bool) : Option Bool :=
  if 22 < mitglieder then none else some (decide (7 ≤ mitglieder) && schriftlich && grundAngegeben)

/-- **Wurde die verlangte Sitzung rechtzeitig einberufen?** Vier Wochen ab dem Zugang des Verlangens, ohne Verschiebung
und nach Art 5 EuFrÜb (Samstag, Sonntag, Feiertag); wo beide auseinanderfallen, `offen`. Nicht zählbar und daher `offen`
sind Verlangen vor 2018 und eine Einberufung vor dem Zugang des Verlangens.

@key 20001413/p13@LST40033740/abs1/satz2
-/
def einberufungRechtzeitig (k : Fristkalender) (zugang einberufen : Datum) : Wertung :=
  let zaehlbar := !Datum.lt zugang ⟨2018, 1, 1⟩ && !Datum.lt einberufen zugang
  if !zaehlbar then .offen
  else
    (Ende.aus (Regel.ende .keine k (zugang.toTag + 28)).frueh
      (Regel.ende .art5 k (zugang.toTag + 28)).spaet).rechtzeitig einberufen.toTag

/-- **Satz:** In Angelegenheiten des Fonds genügen die sechs Ja-Stimmen des Landes: Der Beschluss ist gefasst, wie
immer die übrigen stimmen (sechsmal sechs gegen höchstens fünfzehn Stimmen; ohne Prüfung der Beschlussfähigkeit und
des Vetorechts). -/
theorem fonds_land_allein (s : Datum) (a : Abstimmung) (v : Wertung) (f : NichtEntsandt) (hs : vorNovelle s = false)
    (h6 : a.landJa = 6) (h0 : a.landNein = 0) (hm : a.moeglich f = true) :
    beschluss s .fonds a v f = .ja := by
  have hm' := of_decide_eq_true hm
  have hlt : a.neinStimmen .fonds < a.jaStimmen .fonds := by
    simp only [Abstimmung.jaStimmen, Abstimmung.neinStimmen, landStimmen, h6, h0]
    omega
  simp [beschluss, hs, beschlussNeu, hm, mehrheit, hlt]

example : beschluss ⟨2025, 6, 1⟩ .fonds ⟨6, 0, 0, 6, 0, 1, 0, 8⟩ .nein vollzaehlig = .ja :=
  fonds_land_allein _ _ _ _ (by decide) rfl rfl (by decide)

/-- **Satz:** Die vollzählig entsandte Plattform ist mit zwölf oder mehr vertretenen Stimmberechtigten, darunter
mindestens fünf vom Land und fünf von der Sozialversicherung, bei ordnungsgemäßer Ladung beschlussfähig. -/
theorem quorum_ab_zwoelf (s : Datum) (anwesend land sv : Nat) (dv : Bool) (hs : vorNovelle s = false)
    (h12 : 12 ≤ anwesend) (h21 : anwesend ≤ 21) (h9 : anwesend ≤ land + sv + 9) (hl : 5 ≤ land) (hl6 : land ≤ 6) (hv : 5 ≤ sv) (hv6 : sv ≤ 6)
    (hsum : land + sv ≤ anwesend) :
    beschlussfaehigkeit s .ja vollzaehlig anwesend land sv dv = .ja := by
  have h1 : 22 < 2 * (anwesend + (if dv then 1 else 0)) := by split <;> omega
  have h2 : 21 < 2 * anwesend := by omega
  have h3 : 5 ≤ sv + (if dv then 1 else 0) := by omega
  have hg : land ≤ 6 ∧ sv ≤ 6 ∧ anwesend ≤ 21 ∧ land + sv ≤ anwesend ∧ anwesend ≤ land + sv + 1 + 8 :=
    ⟨hl6, hv6, h21, hsum, by omega⟩
  simp [beschlussfaehigkeit, hs, vollzaehlig, hg, einig, h1, h2, h3, hl, hv, Wertung.und]

example : beschlussfaehigkeit ⟨2025, 6, 1⟩ .ja vollzaehlig 12 6 6 false = .ja :=
  quorum_ab_zwoelf _ _ _ _ _ (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide)

/-- Mehr Anwesende, als es Sitze außerhalb von Land und Sozialversicherung gibt: kein Ergebnis. -/
example : beschlussfaehigkeit ⟨2025, 6, 1⟩ .ja vollzaehlig 21 5 5 false = .offen := by decide

/-- **Satz:** Mit höchstens zehn vertretenen Stimmberechtigten und ohne das Mitglied ohne Stimmrecht ist die
vollzählig entsandte Plattform nicht beschlussfähig. -/
theorem quorum_bis_zehn (s : Datum) (g : Wertung) (anwesend land sv : Nat) (hs : vorNovelle s = false)
    (h10 : anwesend ≤ 10) (h9 : anwesend ≤ land + sv + 9) (hsum : land + sv ≤ anwesend) (hl : land ≤ 6) (hv : sv ≤ 6) :
    beschlussfaehigkeit s g vollzaehlig anwesend land sv false = .nein := by
  have h1 : ¬ 22 < 2 * anwesend := by omega
  have h2 : ¬ 21 < 2 * anwesend := by omega
  have h21 : anwesend ≤ 21 := by omega
  have hg : land ≤ 6 ∧ sv ≤ 6 ∧ anwesend ≤ 21 ∧ land + sv ≤ anwesend ∧ anwesend ≤ land + sv + 1 + 8 :=
    ⟨hl, hv, h21, hsum, by omega⟩
  cases g <;> simp [beschlussfaehigkeit, hs, vollzaehlig, hg, einig, h1, h2, Wertung.und]

example : beschlussfaehigkeit ⟨2025, 6, 1⟩ .ja vollzaehlig 10 5 5 false = .nein :=
  quorum_bis_zehn _ _ _ _ _ (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

/-- **Satz:** Weniger als sieben Unterschriften lösen keine Pflicht zur Einberufung aus. -/
theorem unter_sieben_keine_pflicht (n : Nat) (s g : Bool) (h : n < 7) : einberufungVerlangt n s g = some false := by
  have h1 : ¬ 22 < n := by omega
  have h2 : ¬ 7 ≤ n := by omega
  simp [einberufungVerlangt, h1, h2]

example : einberufungVerlangt 6 true true = some false := unter_sieben_keine_pflicht _ _ _ (by decide)
example : einberufungVerlangt 7 true true = some true ∧ einberufungVerlangt 7 false true = some false ∧
    einberufungVerlangt 7 true false = some false ∧ einberufungVerlangt 23 true true = none := by decide

/-- Kalender ohne Feiertagsliste für die Beispiele. -/
def musterKalender : Fristkalender := { freieTage := [], keineFeiertage := [] }

/-- Zugang Montag, 2. Juni 2025: letzter Tag Montag, 30. Juni. -/
example : einberufungRechtzeitig musterKalender ⟨2025, 6, 2⟩ ⟨2025, 6, 30⟩ = .ja ∧
    einberufungRechtzeitig musterKalender ⟨2025, 6, 2⟩ ⟨2025, 7, 1⟩ = .nein := by decide +kernel
/-- Zugang Samstag, 7. Juni 2025: der 28. Tag ist Samstag, 5. Juli; bis Montag, 7. Juli, ist es offen. -/
example : einberufungRechtzeitig musterKalender ⟨2025, 6, 7⟩ ⟨2025, 7, 5⟩ = .ja ∧
    einberufungRechtzeitig musterKalender ⟨2025, 6, 7⟩ ⟨2025, 7, 7⟩ = .offen ∧
    einberufungRechtzeitig musterKalender ⟨2025, 6, 7⟩ ⟨2025, 7, 8⟩ = .nein := by decide +kernel
example : einberufungRechtzeitig musterKalender ⟨2017, 6, 2⟩ ⟨2017, 6, 9⟩ = .offen ∧
    einberufungRechtzeitig musterKalender ⟨2025, 6, 2⟩ ⟨2025, 6, 1⟩ = .offen := by decide +kernel

/-- Fonds: sechs Ja des Landes gegen sechs Nein der Sozialversicherung: gefasst. -/
example : beschluss ⟨2025, 6, 1⟩ .fonds ⟨6, 0, 0, 6, 0, 0, 0, 0⟩ .nein vollzaehlig = .ja := by decide
/-- Dieselben Stimmen bei der Vergabe: kein Einvernehmen. -/
example : beschluss ⟨2025, 6, 1⟩ .einvernehmen ⟨6, 0, 0, 6, 0, 0, 0, 0⟩ .nein vollzaehlig = .nein := by decide
/-- Gleichstand auf der Seite des Landes: bei der Vergabe `offen`, bei der Übertragung entscheidet der Vorsitz. -/
example : beschluss ⟨2025, 6, 1⟩ .einvernehmen ⟨3, 3, 6, 0, 0, 0, 0, 0⟩ .nein vollzaehlig = .offen ∧
    beschluss ⟨2025, 6, 1⟩ .uebertragung ⟨3, 3, 6, 0, 0, 0, 0, 0⟩ .ja vollzaehlig = .ja ∧
    beschluss ⟨2025, 6, 1⟩ .uebertragung ⟨3, 3, 6, 0, 0, 0, 0, 0⟩ .nein vollzaehlig = .nein := by decide
/-- Einvernehmen beider Seiten ohne Mehrheit aller: offen. Stimmen nicht entsandter Mitglieder gibt es nicht. -/
example : beschluss ⟨2025, 6, 1⟩ .einvernehmen ⟨4, 2, 4, 2, 0, 1, 0, 8⟩ .nein vollzaehlig = .offen ∧
    beschluss ⟨2025, 6, 1⟩ .sonstige ⟨6, 0, 6, 0, 1, 0, 0, 0⟩ .nein ⟨6, 6, 1, 8⟩ = .offen := by decide
/-- Drei Viertel: alle 13 dafür: gefasst; zehn, aber der Bund dagegen: offen; neun von 13: nicht gefasst. -/
example : beschluss ⟨2025, 6, 1⟩ .gesundheitspolitisch ⟨6, 0, 6, 0, 1, 0, 0, 0⟩ .nein vollzaehlig = .ja ∧
    beschluss ⟨2025, 6, 1⟩ .gesundheitspolitisch ⟨6, 0, 4, 2, 0, 1, 0, 0⟩ .nein vollzaehlig = .offen ∧
    beschluss ⟨2025, 6, 1⟩ .gesundheitspolitisch ⟨5, 1, 4, 2, 0, 1, 0, 0⟩ .nein vollzaehlig = .nein := by decide
/-- Elf Vertretene: offen. Zehn und das Mitglied ohne Stimmrecht: nicht beschlussfähig. Fünf Mitglieder nicht entsandt:
die Bezugsgröße entscheidet (offen). Nur vier vom Land: nicht beschlussfähig. -/
example : beschlussfaehigkeit ⟨2025, 6, 1⟩ .ja vollzaehlig 11 5 5 false = .offen ∧
    beschlussfaehigkeit ⟨2025, 6, 1⟩ .ja vollzaehlig 10 5 5 true = .nein ∧
    beschlussfaehigkeit ⟨2025, 6, 1⟩ .ja ⟨0, 0, 0, 5⟩ 10 5 5 false = .offen ∧
    beschlussfaehigkeit ⟨2025, 6, 1⟩ .ja vollzaehlig 12 4 6 false = .nein := by decide
/-- Landes-Zielsteuerungskommission: je vier genügen, drei nicht; bei Gleichstand der Vorsitz; eine Enthaltung in der
Kurie des Landes ist offen. -/
example : lzkBeschluss ⟨2025, 6, 1⟩ .ja 4 0 4 4 .nein .ja = .ja ∧
    lzkBeschluss ⟨2025, 6, 1⟩ .ja 3 0 3 4 .nein .ja = .nein ∧
    lzkBeschluss ⟨2025, 6, 1⟩ .ja 2 2 4 4 .ja .ja = .ja ∧
    lzkBeschluss ⟨2025, 6, 1⟩ .ja 2 2 4 4 .nein .ja = .nein ∧
    lzkBeschluss ⟨2025, 6, 1⟩ .ja 3 0 4 4 .nein .ja = .offen ∧
    lzkBeschluss ⟨2025, 6, 1⟩ .ja 4 0 4 4 .nein .nein = .nein := by decide
/-- Grenze des Geltungsbeginns: 17. Dezember 2024 offen, 18. Dezember 2024 gerechnet. -/
example : beschluss ⟨2024, 12, 17⟩ .fonds ⟨6, 0, 0, 6, 0, 0, 0, 0⟩ .nein vollzaehlig = .offen ∧
    beschluss ⟨2024, 12, 18⟩ .fonds ⟨6, 0, 0, 6, 0, 0, 0, 0⟩ .nein vollzaehlig = .ja ∧
    lzkBeschluss ⟨2024, 12, 17⟩ .ja 4 0 4 4 .nein .ja = .offen ∧
    beschlussfaehigkeit ⟨2024, 12, 17⟩ .ja vollzaehlig 12 6 6 false = .offen := by decide
example : wirksam .ja .ja .ja = .nein ∧ wirksam .ja .nein .ja = .ja := by decide
example : bundesvetoSchriftlich ⟨2025, 6, 10⟩ ⟨2025, 6, 17⟩ true true true = .ja := by decide

-- Mutation: In `genugEinberufen` sind „31. Dezember“ → „13. Monat“ oder „32. Dezember“ gleichwertig (kein Datum liegt dazwischen).
/-- Gewicht der Landesstimmen und Reihenfolge der Eingaben beim Veto. -/
example : landStimmen .fonds = 6 ∧ landStimmen .sonstige = 1 ∧ wirksam .ja .nein .ja = .ja ∧ wirksam .ja .ja .nein = .ja ∧
    wirksam .nein .ja .ja = .nein := by decide

/-- Sitzzahlen (§ 14 Abs 1: 6, 6, 1 und 8): voll besetzt möglich, je eine Stimme mehr nicht. -/
example : [(⟨3, 3, 3, 3, 1, 0, 4, 4⟩ : Abstimmung), ⟨4, 3, 0, 0, 0, 0, 0, 0⟩, ⟨0, 0, 4, 3, 0, 0, 0, 0⟩,
    ⟨0, 0, 0, 0, 1, 1, 0, 0⟩, ⟨0, 0, 0, 0, 0, 0, 5, 4⟩].map (·.moeglich vollzaehlig) = [true, false, false, false, false] ∧
    (⟨3, 2, 0, 0, 0, 0, 0, 0⟩ : Abstimmung).moeglich ⟨2, 0, 0, 0⟩ = false := by decide
/-- Zählung mit Bund und Übrigen (Fonds: Land sechsfach), Stimmengleichheit und Gegenmehrheit. -/
example : (⟨1, 1, 2, 1, 1, 0, 3, 1⟩ : Abstimmung).jaStimmen .fonds = 12 ∧
    (⟨1, 2, 2, 1, 0, 1, 1, 3⟩ : Abstimmung).neinStimmen .fonds = 17 ∧
    mehrheit 1 2 .ja = .nein ∧ mehrheit 1 1 .ja = .ja ∧ mehrheit 0 0 .ja = .offen := by decide
/-- Einvernehmen und Übertragung: Die Mehrheit aller zählt jede Stimme des Landes einfach. -/
example : beschluss ⟨2025, 6, 1⟩ .einvernehmen ⟨4, 2, 4, 2, 0, 0, 0, 0⟩ .nein vollzaehlig = .ja ∧
    beschluss ⟨2025, 6, 1⟩ .uebertragung ⟨4, 2, 4, 2, 0, 0, 0, 0⟩ .nein vollzaehlig = .ja ∧
    beschluss ⟨2025, 6, 1⟩ .uebertragung ⟨4, 2, 4, 2, 0, 1, 0, 8⟩ .nein vollzaehlig = .offen := by decide
/-- Drei Viertel, je Gruppe: fünf von sechs genügen in jeder Lesart; vier von sechs Sitzen (zwei nicht entsandt) oder
ein nicht entsandter Bund lassen die Lesart „alle Sitze“ scheitern (offen). -/
example : dreiViertelZustimmung ⟨5, 1, 5, 1, 1, 0, 0, 0⟩ vollzaehlig = .ja ∧
    dreiViertelZustimmung ⟨5, 0, 5, 0, 1, 0, 0, 0⟩ ⟨1, 1, 0, 0⟩ = .ja ∧
    dreiViertelZustimmung ⟨4, 0, 6, 0, 1, 0, 0, 0⟩ ⟨2, 0, 0, 0⟩ = .offen ∧
    dreiViertelZustimmung ⟨6, 0, 4, 0, 1, 0, 0, 0⟩ ⟨0, 2, 0, 0⟩ = .offen ∧
    dreiViertelZustimmung ⟨6, 0, 6, 0, 0, 0, 0, 0⟩ ⟨0, 0, 1, 0⟩ = .offen := by decide
/-- Drei Viertel, Grenzen: genau neun von zwölf Abgegebenen erfüllen eine Lesart; fehlt es in einer Gruppe und
insgesamt, ist es `nein`. -/
example : dreiViertelZustimmung ⟨6, 0, 2, 3, 1, 0, 0, 0⟩ vollzaehlig = .offen ∧
    dreiViertelZustimmung ⟨2, 4, 6, 0, 1, 0, 0, 0⟩ vollzaehlig = .nein ∧
    dreiViertelZustimmung ⟨6, 0, 2, 4, 1, 0, 0, 0⟩ vollzaehlig = .nein ∧
    dreiViertelZustimmung ⟨3, 1, 3, 1, 0, 1, 0, 0⟩ vollzaehlig = .nein ∧
    dreiViertelZustimmung ⟨4, 2, 3, 1, 1, 0, 0, 0⟩ ⟨0, 2, 0, 0⟩ = .nein ∧
    dreiViertelZustimmung ⟨3, 1, 4, 2, 1, 0, 0, 0⟩ ⟨2, 0, 0, 0⟩ = .nein ∧
    dreiViertelZustimmung ⟨3, 1, 3, 1, 0, 1, 0, 0⟩ ⟨2, 2, 0, 0⟩ = .nein := by decide
/-- Beschlussfähigkeit, höchstmögliche Zahlen: Bund und acht Übrige nicht entsandt; neun Übrige oder zwei beim Bund
gibt es nicht, ebenso nicht mehr Vertretene, als entsandt sind. -/
example : [(⟨0, 0, 1, 8⟩, 12, 6), (⟨0, 0, 0, 9⟩, 12, 6), (⟨0, 0, 2, 0⟩, 12, 6), (⟨0, 0, 0, 4⟩, 16, 5),
    (⟨0, 0, 1, 0⟩, 19, 5), (⟨2, 0, 0, 0⟩, 12, 5), (⟨0, 2, 0, 0⟩, 12, 5), (⟨0, 0, 0, 0⟩, 21, 6)].map
      (fun (x : NichtEntsandt × Nat × Nat) => beschlussfaehigkeit ⟨2025, 6, 1⟩ .ja x.1 x.2.1 x.2.2 x.2.2 false) =
    [.ja, .offen, .offen, .offen, .offen, .offen, .offen, .ja] := by decide
/-- Jede Gruppe nicht Entsandter verkleinert die Bezugsgröße: zehn Vertretene sind dann in einer Lesart genug. -/
example : [(⟨1, 1, 0, 0⟩ : NichtEntsandt), ⟨0, 1, 1, 0⟩, ⟨1, 0, 0, 1⟩].map
    (fun f => beschlussfaehigkeit ⟨2025, 6, 1⟩ .ja f 10 5 5 false) = [.offen, .offen, .offen] := by decide
/-- Landes-Zielsteuerungskommission: sechs je Kurie möglich, sieben nicht; drei der Sozialversicherung genügen nicht. -/
example : [(3, 3, 6, 6), (4, 3, 6, 6), (4, 0, 7, 3), (4, 0, 4, 7), (4, 0, 4, 3)].map
    (fun (x : Nat × Nat × Nat × Nat) => lzkBeschluss ⟨2025, 6, 1⟩ .ja x.1 x.2.1 x.2.2.1 x.2.2.2 .ja .ja) =
    [.ja, .offen, .offen, .offen, .nein] := by decide
/-- Verlangen ab dem 1. Jänner 2018 (Einberufung am selben Tag rechtzeitig), davor offen. -/
example : einberufungRechtzeitig musterKalender ⟨2018, 1, 1⟩ ⟨2018, 1, 1⟩ = .ja ∧
    einberufungRechtzeitig musterKalender ⟨2017, 12, 31⟩ ⟨2018, 1, 2⟩ = .offen := by decide +kernel
-- Mutation, gleichwertig: In `dreiViertelZustimmung` folgen die Lesarten „13 Sitze“, „entsandte“ (zusammen und je
-- Gruppe) und „abgegebene je Gruppe“ aus den übrigen; viele ihrer Abwandlungen ändern kein Ergebnis. `ja = 0` und
-- `nein = 0` sind bei Gleichstand dasselbe; die Grenze 21 in `beschlussfaehigkeit` folgt aus den anderen Grenzen;
-- `mitVeto` ist in Ausübung und Verstoß symmetrisch. Je Gruppe ändern `<` statt `≤` und andere Faktoren beim Bund
-- (dort nur 0 oder 1 Stimme) nichts.

end AustrianLawLean.StGFG2017.Beschlussfassung
