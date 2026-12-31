import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.OoeGO.Name

/-!
# Oö. Gemeindeordnung 1990: Gebietsänderungen und Verwaltungsgemeinschaften

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Gemeindeordnung 1990, Gesetzesnummer `10000288`, abgerufen am 28. Dezember 2026:
§ 7 (`LOO12003715`), § 8 (`LOO40019318`), § 9 (`LOO12003717`), § 9a (`LOO40019361`), § 10 (`LOO40019319`),
§ 12 (`LOO40019320`), § 13 (`LOO40025954`, seit 1. Juli 2025), § 13a (`LOO40015225`); gelesen auch § 13 (`LOO40019321`, 1. Jänner
2019 bis 30. Juni 2025). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 7 Abs 1:** „Eine solche Verordnung darf nur bei Vorliegen übereinstimmender, mit Zweidrittelmehrheit gefaßter
  Gemeinderatsbeschlüsse der beteiligten Gemeinden erlassen werden.“
* **§ 7 Abs 2:** „Zu Änderungen in den Grenzen von Gemeinden gegen den Willen einer beteiligten Gemeinde ist ein Landesgesetz
  erforderlich.“
* **§ 7 Abs 3:** „Ein solcher Antrag kann nur bis zum Ablauf eines Jahres ab dem Inkrafttreten der Grenzänderung gestellt werden.“
* **§ 9 Abs 1:** „Eine Gemeinde kann bei Vorliegen eines mit Zweidrittelmehrheit gefaßten Gemeinderatsbeschlusses, der auch einen
  Plan über die vollständige vermögensrechtliche Auseinandersetzung zu enthalten hat, durch Verordnung der Landesregierung in zwei
  oder mehrere Gemeinden getrennt werden.“
* **§ 12 Abs 1:** „Gebietsänderungen, ausgenommen solche nach § 6 Abs. 2, §§ 7 und 8, dürfen nur mit dem Beginn eines
  Kalenderjahres in Kraft gesetzt werden.“
* **§ 12 Abs 4:** „Kommt eine Vereinbarung zwischen diesen innerhalb eines Jahres ab Inkrafttreten der Gebietsänderung nicht
  zustande, so entscheidet die Landesregierung“
* **§ 12 Abs 5:** „können nur bei Anwesenheit von mindestens der Hälfte der Mitglieder des Landtages und mit einer Mehrheit von
  zwei Dritteln der abgegebenen Stimmen“ „überdies nur nach Durchführung einer Volksbefragung (§ 38) in den betroffenen Gemeinden“
* **§ 13 Abs 2:** „Wird die Einrichtung einer Verwaltungsgemeinschaft nicht binnen acht Wochen nach Einlangen der Anzeige beim
  Amt der Oö. Landesregierung untersagt, kann sie ihre Tätigkeit beginnen.“
* **§ 13 Abs 3:** „sie wird wirksam, sofern sie nicht binnen acht Wochen nach Einlangen der Anzeige beim Amt der
  Oö. Landesregierung untersagt wird.“
* **§ 13a Abs 2:** „Für Vereinbarungen nach Abs. 1 gilt § 13 Abs. 2 bis 6 sinngemäß.“

## Geltungsbeginn

Alle Funktionen geben vor dem 1. Jänner 2019 `none`: Die Fassungen der §§ 8, 9a, 10 und 12 gelten seit diesem Tag, die
Absätze 2 und 3 des § 13 lauten seither gleich (geändert wurde 2025 die Kundmachung in Abs 5). Ältere Fassungen sind nicht
gelesen. §§ 7 und 9 stehen seit 1990 unverändert, § 13a seit 2014. Zur Novelle LGBl 91/2018 ordnet Art V Abs 1 das Inkrafttreten
mit 1. Jänner 2019 an; Abs 5 führt anhängige individuelle Verfahren nach altem Recht weiter.

Ab 1. Jänner 2027 gilt § 13 Abs 2 auch für die Änderung einer Verwaltungsgemeinschaft, die dann beginnen „bzw. fortsetzen“ kann
(*LGBl. Nr. 121/2026*, Art I Z 4); Frist und Untersagung bleiben gleich.

## Lesarten

* **Nachbarschaft und Übereinstimmung.** Dass die Gemeinden aneinander grenzen (§§ 8 und 10) und ihre Beschlüsse
  übereinstimmen, ist vorausgesetzt und wird nicht geprüft.
* **Zweidrittelmehrheit.** Von den anwesenden Stimmberechtigten, Enthaltung wirkt wie Nein (§ 51 Abs 1 und 2); Beschlussfähigkeit
  ist vorausgesetzt.
* **„darf nur … bei Vorliegen“.** Die Beschlüsse sind notwendig, nicht hinreichend: Die Verordnung bleibt Ermessen und braucht
  nach § 6 Abs 1 öffentliche Interessen. Das Ergebnis sagt nur, ob die Verordnung an den Beschlüssen scheitert.
* **„gegen den Willen“.** Ein Landesgesetz braucht es, wenn eine beteiligte Gemeinde die Änderung ablehnt; das Modell nimmt
  diesen Willen als Eingabe und leitet ihn nicht aus einem fehlenden Beschluss ab (eine Gemeinde, die nicht beschlossen hat,
  muss nicht dagegen sein).
* **Fristen.** Ein Jahr sind zwölf Monate ab dem Inkrafttreten, acht Wochen sind 56 Tage ab dem Einlangen; fällt das Ende auf
  Samstag, Sonntag oder Feiertag, ist der folgende Werktag `offen` (`GemeindeOrdnung.Sitzungsfristen`).
* **Antrag vor dem Inkrafttreten (§ 7 Abs 3).** Der Text sagt „bis zum Ablauf eines Jahres ab dem Inkrafttreten“; für einen
  Antrag, der schon vor dem Inkrafttreten gestellt wird, antwortet `antragAuseinandersetzung` `offen`.

## Rechtsprechung

Suche im RIS (`Oö. GemO 1990 §8`, `§12`, `§13`, Vfgh und Vwgh, 28. Dezember 2026): zu den §§ 8 und 12 kein Rechtssatz.

## Befunde

* **Trennung, Aufteilung und Neubildung dürfen nur zum Jahreswechsel in Kraft treten (`ooe_nur_zum_ersten_jaenner`).** Grenzänderung
  und Vereinigung an jedem Tag.

## Nicht modelliert

* Befristete Sonderregeln wegen der COVID-19-Pandemie (2020) zu Fristen: nicht geprüft und nicht gerechnet.
* § 6 (öffentliche Interessen, Abwägung, Gebietszuweisung bei Landesgrenzen), § 11 (Grenzstreit), die vermögensrechtliche
  Auseinandersetzung selbst, § 12 Abs 2 bis 3b (§ 108, Auflösung, Verordnungen des Regierungskommissärs): Organisation und
  Ermessen.
* § 13 Abs 1, 2 Z 2 und 3, 4 bis 6 (Vereinbarungsinhalt, Zweckmäßigkeit, Auflösung durch die Landesregierung, Kundmachung,
  Streit).
-/

-- Modultabelle: §§ 7 bis 10, 12, 13, 13a Oö. GemO | `ooe_nur_zum_ersten_jaenner`, `ooe_verwaltungsgemeinschaft_beginnt`

namespace AustrianLawLean.OoeGO.Gemeindegebiet

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.OoeGO.Name (zweiDrittel)

/-- Beginn der gelesenen Fassungen. -/
def beginn : Datum := ⟨2019, 1, 1⟩

/-- Die Arten der Gebietsänderung nach §§ 7 bis 10. -/
inductive Art where
  | grenzaenderung
  | vereinigung
  | trennung
  | aufteilung
  | neubildung
  deriving DecidableEq, Repr

/-- §§ 9, 9a, 10: Der Beschluss muss einen Plan über die vermögensrechtliche Auseinandersetzung enthalten. -/
def Art.brauchtPlan : Art → Bool
  | .trennung | .aufteilung | .neubildung => true
  | _ => false

/-- Ob die Beschlüsse der Gemeinderäte den Weg zur Verordnung der Landesregierung öffnen. -/
inductive Weg where
  /-- Die Verordnung scheitert nicht an den Beschlüssen; sie bleibt Ermessen (§ 6 Abs 1). -/
  | verordnungNichtAusgeschlossen
  /-- Ohne die verlangten Beschlüsse oder den Plan darf keine Verordnung ergehen. -/
  | verordnungUnzulaessig
  /-- Gegen den Willen einer beteiligten Gemeinde braucht es ein Landesgesetz. -/
  | landesgesetzNoetig
  | offen
  deriving DecidableEq, Repr

/-- Alle Beschlüsse mit Zweidrittelmehrheit; jeder Eintrag ist (Ja-Stimmen, Anwesende) eines beteiligten Gemeinderates. -/
def alleZweiDrittel (beschluesse : List (Nat × Nat)) : Wertung :=
  beschluesse.foldl (fun w b => Wertung.und w (zweiDrittel b.1 b.2)) (if beschluesse.isEmpty then .offen else .ja)

/-- §§ 7 bis 10: Weg der Gebietsänderung. `gegenWillen`: eine beteiligte Gemeinde lehnt die Änderung ab. Bei der Trennung (§ 9)
steht in `beschluesse` nur der Beschluss der zu trennenden Gemeinde; die übrigen Arten setzen mindestens zwei beteiligte
Gemeinden voraus (§§ 7, 8, 9a, 10), mit weniger Beschlüssen bleibt das Ergebnis `offen`. -/
def weg (stichtag : Datum) (art : Art) (gegenWillen : Bool) (beschluesse : List (Nat × Nat)) (planEnthalten : Bool) :
    Option Weg :=
  seit beginn stichtag
    (if gegenWillen then .landesgesetzNoetig
     else if art != .trennung && beschluesse.length < 2 then .offen
     else match Wertung.und (alleZweiDrittel beschluesse) (Wertung.ofBool (!art.brauchtPlan || planEnthalten)) with
       | .ja => .verordnungNichtAusgeschlossen
       | .nein => .verordnungUnzulaessig
       | .offen => .offen)

/-- § 12 Abs 1: Darf die Änderung an diesem Tag in Kraft gesetzt werden? Nach § 6 Abs 2 (Gebietsteile bei Änderung der
Landesgrenze) ist sie hier nicht erfasst. -/
def inkrafttretenZulaessig (stichtag : Datum) (art : Art) (tag : Datum) : Option Bool :=
  seit beginn stichtag
    (match art with
     | .grenzaenderung | .vereinigung => true
     | .trennung | .aufteilung | .neubildung => decide (tag.monat = 1 ∧ tag.tag = 1))

/-- § 7 Abs 3: Ist der Antrag auf Regelung der vermögensrechtlichen Auseinandersetzung nach einer Grenzänderung rechtzeitig
(bis zum Ablauf eines Jahres ab dem Inkrafttreten)? -/
def antragAuseinandersetzung (stichtag inkraft antrag : Datum) : Option Wertung :=
  seit beginn stichtag (binnenMonaten inkraft antrag 12)

/-- Wer über die Kosten der Gebietsänderung bestimmt (§ 12 Abs 4). -/
inductive Kosten where
  | vereinbarung
  /-- Das Jahr läuft noch ohne Vereinbarung. -/
  | nochOffenZurVereinbarung
  | landesregierung
  | offen
  deriving DecidableEq, Repr

/-- § 12 Abs 4: `vereinbart` ist der Tag der Vereinbarung, `tag` der Tag der Beurteilung. Eine erst nach dem Jahr
zustande gekommene Vereinbarung ändert nichts daran, dass die Landesregierung entscheidet. Der Text nennt nur das Ende
des Jahres: Eine vor dem Inkrafttreten geschlossene Vereinbarung gilt, und vor dem Inkrafttreten ist ohne Vereinbarung
noch nichts verloren. -/
def kosten (stichtag inkraft tag : Datum) (vereinbart : Option Datum) : Option Kosten :=
  seit beginn stichtag
    (match vereinbart with
     | some v =>
       if Datum.lt v inkraft then .vereinbarung
       else match binnenMonaten inkraft v 12 with
       | .ja => .vereinbarung
       | .nein => .landesregierung
       | .offen => .offen
     | none =>
       if Datum.lt tag inkraft then .nochOffenZurVereinbarung
       else match binnenMonaten inkraft tag 12 with
       | .ja => .nochOffenZurVereinbarung
       | .nein => .landesregierung
       | .offen => .offen)

/-- § 12 Abs 5: Beschluss eines Landesgesetzes über eine Gebietsänderung. `anwesend` und `mitglieder` sind die Zahlen des
Landtages, `ja` und `abgegeben` die Stimmen. -/
def landesgesetzBeschluss (stichtag : Datum) (anwesend mitglieder ja abgegeben : Nat) (volksbefragungDurchgefuehrt : Bool) :
    Option Wertung :=
  seit beginn stichtag
    (if mitglieder < anwesend ∨ anwesend < abgegeben ∨ abgegeben < ja ∨ mitglieder = 0 then .offen
     else Wertung.ofBool (volksbefragungDurchgefuehrt && decide (mitglieder ≤ 2 * anwesend) && decide (abgegeben ≠ 0) &&
       decide (2 * abgegeben ≤ 3 * ja)))

/-- Lage einer angezeigten Verwaltungsgemeinschaft oder ihrer Auflösung. -/
inductive Anzeigelage where
  | fristLaeuft
  | untersagt
  /-- Die Verwaltungsgemeinschaft darf beginnen bzw. die Auflösung ist wirksam. -/
  | wirksam
  | offen
  deriving DecidableEq, Repr

/-- § 13 Abs 2 und 3, § 13a Abs 2: `einlangen` beim Amt der Landesregierung, `untersagung` der Tag, an dem der Bescheid erlassen (zugestellt) wird.
Eine Untersagung nach Ablauf der acht Wochen hindert den Beginn bzw. die Wirksamkeit nicht (die Auflösung nach § 13 Abs 4
ist nicht gerechnet). -/
def anzeige (stichtag einlangen tag : Datum) (untersagung : Option Datum) : Option Anzeigelage :=
  seit beginn stichtag
    (match untersagung with
     | some u =>
       match binnenTagen einlangen u 56 with
       | .ja => .untersagt
       | .nein => .wirksam
       | .offen => .offen
     | none =>
       match binnenTagen einlangen tag 56 with
       | .ja => .fristLaeuft
       | .nein => .wirksam
       | .offen => .offen)

/-! ## Sätze und Beispiele -/

/-- §§ 9, 9a, 10 mit § 12 Abs 1: Trennung, Aufteilung und Neubildung treten nur am 1. Jänner in Kraft. -/
theorem ooe_nur_zum_ersten_jaenner (stichtag tag : Datum) (art : Art) (h : art.brauchtPlan = true)
    (ht : inkrafttretenZulaessig stichtag art tag = some true) : tag.monat = 1 ∧ tag.tag = 1 := by
  unfold inkrafttretenZulaessig seit at ht
  split at ht
  · cases art <;> simp_all [Art.brauchtPlan]
  · cases ht

/-- § 12 Abs 1: Grenzänderung am 1. Mai zulässig, Trennung nicht, am 1. Jänner schon. -/
example : inkrafttretenZulaessig ⟨2026, 1, 1⟩ .grenzaenderung ⟨2027, 5, 1⟩ = some true ∧
    inkrafttretenZulaessig ⟨2026, 1, 1⟩ .vereinigung ⟨2027, 5, 1⟩ = some true ∧
    inkrafttretenZulaessig ⟨2026, 1, 1⟩ .trennung ⟨2027, 5, 1⟩ = some false ∧
    inkrafttretenZulaessig ⟨2026, 1, 1⟩ .aufteilung ⟨2027, 1, 1⟩ = some true ∧
    inkrafttretenZulaessig ⟨2026, 1, 1⟩ .neubildung ⟨2027, 1, 2⟩ = some false ∧
    inkrafttretenZulaessig ⟨2018, 1, 1⟩ .neubildung ⟨2019, 1, 1⟩ = none := by decide +kernel

/-- §§ 7 bis 10: Zwei Gemeinden beschließen mit 20 von 30 und 13 von 19 (Zweidrittel); mit 19 von 30 nicht. Ablehnung einer
Gemeinde führt zum Landesgesetz; ohne Plan keine Aufteilung. -/
example : weg ⟨2026, 1, 1⟩ .vereinigung false [(20, 30), (13, 19)] false = some .verordnungNichtAusgeschlossen ∧
    weg ⟨2026, 1, 1⟩ .vereinigung false [(19, 30), (13, 19)] false = some .verordnungUnzulaessig ∧
    weg ⟨2026, 1, 1⟩ .vereinigung false [(20, 30), (12, 19)] false = some .verordnungUnzulaessig ∧
    weg ⟨2026, 1, 1⟩ .vereinigung true [(20, 30), (0, 19)] false = some .landesgesetzNoetig ∧
    weg ⟨2026, 1, 1⟩ .aufteilung false [(25, 30), (19, 19)] false = some .verordnungUnzulaessig ∧
    weg ⟨2026, 1, 1⟩ .aufteilung false [(25, 30), (19, 19)] true = some .verordnungNichtAusgeschlossen ∧
    weg ⟨2026, 1, 1⟩ .grenzaenderung false [] false = some .offen ∧
    weg ⟨2026, 1, 1⟩ .vereinigung false [(20, 30)] false = some .offen ∧
    weg ⟨2026, 1, 1⟩ .trennung false [(20, 30)] true = some .verordnungNichtAusgeschlossen := by decide +kernel

/-- § 7 Abs 3: Inkrafttreten am 1. März 2027, der Antrag am 1. März 2028 (Mittwoch) ist rechtzeitig, am 2. März nicht. -/
example : antragAuseinandersetzung ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = some .ja ∧
    antragAuseinandersetzung ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = some .nein := by decide +kernel

/-- § 12 Abs 4 mit demselben Jahr: danach entscheidet die Landesregierung. -/
example : kosten ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 5, 3⟩) = some .vereinbarung ∧
    kosten ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ none = some .nochOffenZurVereinbarung ∧
    kosten ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ none = some .landesregierung ∧
    kosten ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 6, 1⟩ (some ⟨2028, 4, 3⟩) = some .landesregierung := by decide +kernel

/-- Vor dem Inkrafttreten: Die Vereinbarung gilt; ohne sie ist noch nichts verloren. -/
example : kosten ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 2, 1⟩) = some .vereinbarung ∧
    kosten ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ none = some .nochOffenZurVereinbarung := by decide +kernel

/-- § 12 Abs 5: Von 56 Mitgliedern 28 anwesend, 19 von 28 abgegebenen Stimmen ja, mit Volksbefragung. -/
example : landesgesetzBeschluss ⟨2026, 1, 1⟩ 28 56 19 28 true = some .ja ∧
    landesgesetzBeschluss ⟨2026, 1, 1⟩ 27 56 19 27 true = some .nein ∧
    landesgesetzBeschluss ⟨2026, 1, 1⟩ 28 56 18 28 true = some .nein ∧
    landesgesetzBeschluss ⟨2026, 1, 1⟩ 56 56 56 56 false = some .nein ∧
    landesgesetzBeschluss ⟨2026, 1, 1⟩ 57 56 40 57 true = some .offen := by decide

/-- § 13 Abs 2: Anzeige am Montag, 4. Jänner 2027 eingelangt; acht Wochen enden am Montag, 1. März. Am 2. März darf die
Verwaltungsgemeinschaft beginnen, eine Untersagung in der Frist sperrt sie. -/
theorem ooe_verwaltungsgemeinschaft_beginnt :
    anzeige ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ none = some .fristLaeuft ∧
    anzeige ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 3, 2⟩ none = some .wirksam ∧
    anzeige ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 3, 2⟩ (some ⟨2027, 3, 1⟩) = some .untersagt ∧
    anzeige ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 3, 3⟩ (some ⟨2027, 3, 3⟩) = some .wirksam ∧
    anzeige ⟨2018, 1, 1⟩ ⟨2018, 1, 1⟩ ⟨2018, 3, 1⟩ none = none := by decide +kernel

end AustrianLawLean.OoeGO.Gemeindegebiet
