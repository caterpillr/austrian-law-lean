import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.GemeindeOrdnung.Beschluss

/-!
# Oö. Gemeindeordnung 1990: Geschäftsgang von Vorstand, Ausschüssen, Prüfungsausschuss, Anfragen und Vollzug von Beschlüssen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Gemeindeordnung 1990, Gesetzesnummer 10000288, Fassung vom 31. Dezember 2026, CC BY 4.0.
Die Gemeindeordnung gilt nicht für die Städte mit eigenem Statut (Linz, Wels, Steyr): für sie gelten die Stadtstatute.

Fassung: § 55 (`LOO40026264`), § 56 (`LOO40027107`, Abs 3), § 57 (`LOO40026265`), § 59 (`LOO12003770`), § 63a (`LOO40026266`),
§ 91 (`LOO40020000`).

Zitate (wörtlich, Auszüge):

* **§ 55 Abs 2:** „Der Obmann ist verpflichtet, eine Sitzung des Ausschusses binnen einer Woche einzuberufen, wenn dies wenigstens ein
  Viertel der Mitglieder des Ausschusses verlangt.“
* **§ 55 Abs 4:** „Der Ausschuss ist beschlussfähig, wenn die Mitglieder ordnungsgemäß zur Sitzung eingeladen wurden und mehr als die
  Hälfte der Mitglieder anwesend sind.“
* **§ 55 Abs 5:** „binnen einer Woche den im Gemeinderat vertretenen Fraktionen zuzustellen“
* **§ 56 Abs 3:** „Ist der Gemeindevorstand bei zwei aufeinanderfolgenden Sitzungen in einem bestimmten Gegenstand beschlußunfähig,
  so geht seine Zuständigkeit für diesen Gegenstand auf den Gemeinderat über.“
* **§ 57 Abs 1:** „wenigstens aber einmal in jedem Vierteljahr. Ferner hat der Bürgermeister oder die Bürgermeisterin den
  Gemeindevorstand binnen einer Woche einzuberufen, wenn dies wenigstens ein Viertel der Mitglieder verlangt.“
* **§ 57 Abs 2:** „wenigstens die Hälfte der stimmberechtigten Mitglieder anwesend ist“
* **§ 59 Abs 2:** „binnen zwei Wochen unter Bekanntgabe der gegen den Beschluß bestehenden Bedenken eine neuerliche Beratung und
  Beschlußfassung in der Angelegenheit durch dasselbe Kollegialorgan zu veranlassen“ und „Der Beschluß darf frühestens vier Wochen
  nach dem neuerlichen Beschluß durchgeführt werden, es sei denn, daß die Aufsichtsbehörde früher mitteilt, daß sie keinen Anlaß
  zum Einschreiten findet.“
* **§ 63a Abs 3:** „spätestens bis zum Ablauf der zwei Monate schriftlich zu beantworten“
* **§ 91 Abs 3:** „wenigstens vierteljährlich im Lauf des Haushaltsjahres sowie zusätzlich anhand der Rechnungsabschlüsse“
* **§ 91 Abs 4:** „binnen acht Wochen ab Unterfertigung des Prüfberichtes, jedenfalls aber mit der Einladung zur nächsten
  Gemeinderatssitzung zuzustellen. Der Prüfbericht ist binnen zwölf Wochen ab Unterfertigung im Gemeinderat zu behandeln.“
* **§ 91 Abs 5:** „Der Obmann ist verpflichtet, eine Sitzung des Prüfungsausschusses binnen einer Woche einzuberufen, wenn dies ein
  Mitglied des Prüfungsausschusses verlangt.“

## Geltungsbeginn

§§ 55, 57 und 63a gelten in dieser Fassung seit 1. September 2025 (LGBl. Nr. 64/2025; die hier gerechneten Fristen und Quoren
standen schon in den früheren Fassungen `LOO40008242`, `LOO40019342`, `LOO40008246`). § 56 Abs 3 wird wie §§ 55, 57 ab 1. September 2025 gerechnet. § 91 gilt seit 13. Juli 2019 (davor
`LOO40019349`, dieselben Fristen), § 59 seit 15. Dezember 1990. Jede Funktion nimmt den Stichtag bzw. das auslösende Datum und
antwortet für einen früheren Tag mit `none`.
§ 63a Abs 3 ist durch LGBl. Nr. 121/2026 neu gefasst: Für ab 1. Jänner 2027 eingebrachte Anfragen geben `schriftlichZuBeantworten`
und `schriftlichRechtzeitig` `none`. Die übrigen hier gerechneten Regeln ändert die Novelle nicht. Die Fristen binden Organe der Gemeinde im inneren Geschäftsgang; die Sonderregeln
des Frühjahrs 2020 zu Verfahrensfristen betreffen sie nicht und sind nicht geprüft.

## Rechtsprechung

Abgefragt am 30. Dezember 2026 (VwGH, Norm „GdO OÖ 1990“): §§ 55, 57, 63a und 91 keine Rechtssätze; § 59 zwei (VwGH
10. Dezember 2013, 2013/05/0039, zur Approbationsbefugnis, und VwGH 31. August 1999, 99/05/0138, zur Intimierung eines
Kollegialbescheides), keiner zu Abs 2.

## Befunde

* **Bei genau der Hälfte kann der Vorstand beschließen, ein Ausschuss nicht** (`halbe_anwesenheit`).
* **Im Prüfungsausschuss genügt ein Mitglied, um eine Sitzung zu erzwingen;** in Vorstand und Ausschüssen braucht es ein Viertel
  (`ein_mitglied_genuegt`).

## Lesarten

* Die Fristen rechnet das Modell ab dem Tag des Verlangens, des Beschlusses, der Einbringung bzw. der Unterfertigung; § 59 Abs 2
  nennt für die zwei Wochen keinen Beginn (Lesart: ab dem Beschluss).
* Fällt ein Fristende auf einen freien Tag, ist der spätere Werktag offen (`binnenTagen`).
* ‚frühestens vier Wochen nach dem neuerlichen Beschluss‘: ein bloßer Zeitablauf, ohne Verschiebung; ab dem 28. Tag darf
  durchgeführt werden.
* Die Anfrage nach § 63a betrifft nur den eigenen Wirkungsbereich (Abs 1).
* § 63a Abs 3: Ob die nächste Sitzung in die zwei Monate fällt, zählt nach dem Tag der Sitzung.

## Nicht modelliert

* § 55 Abs 1, 3 und 6, § 57 Abs 1a, 1b und 3 (Vertretung, Teilnahme, Verhandlungsschrift), § 59 Abs 1 (Genehmigungen).
* § 55 Abs 2 letzter Satz mit § 45 Abs 2: das Verlangen ist schriftlich unter Angabe des Verhandlungsgegenstandes zu stellen, die
  Sitzung binnen eines Monats abzuhalten (Ausschüsse, über § 91 Abs 5 auch der Prüfungsausschuss).
* § 63a Abs 2 und 4 (Form und Zeitpunkt in der Sitzung), die Ablehnung wegen Geheimhaltung (§ 62a).
* § 91 Abs 1, 2 und 6 (Aufgaben, Geschäftsordnung), Abs 4 Satz 1 bis 2 (Äußerung des Bürgermeisters, Unterschriften).
-/

-- Modultabelle: §§ 55, 56 Abs 3, 57, 59 Abs 2, 63a Abs 3, 91 Oö. GemO | `halbe_anwesenheit`, `ein_mitglied_genuegt`

namespace AustrianLawLean.OoeGO.Geschaeftsgang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss

/-- Beginn der modellierten Fassung der §§ 55, 57 und 63a. -/
def beginn2025 : Datum := ⟨2025, 9, 1⟩
/-- Beginn der modellierten Fassung des § 91. -/
def beginn91 : Datum := ⟨2019, 7, 13⟩
/-- Beginn der modellierten Fassung des § 59. -/
def beginn59 : Datum := ⟨1990, 12, 15⟩

/-- Die Gremien, deren Sitzung auf Verlangen einzuberufen ist. -/
inductive Gremium where
  | vorstand | ausschuss | pruefungsausschuss
  deriving DecidableEq, Repr

/-- § 57 Abs 1, § 55 Abs 2, § 91 Abs 5: Reicht die Zahl der Verlangenden (`verlangende` von `mitglieder` Mitgliedern)? Form und Frist
des Verlangens sind nicht geprüft. -/
def verlangenReicht (g : Gremium) (verlangende mitglieder : Nat) (stichtag : Datum) : Option Wertung :=
  match g with
  | .pruefungsausschuss =>
    seit beginn91 stichtag (pruefeZahl verlangende mitglieder (decide (1 ≤ verlangende)))
  | _ => seit beginn2025 stichtag (pruefeZahl verlangende mitglieder (decide (mitglieder ≤ 4 * verlangende)))

/-- § 57 Abs 1, § 55 Abs 2, § 91 Abs 5: Einberufung binnen einer Woche nach dem Verlangen. -/
def einberufungRechtzeitig (g : Gremium) (verlangen einberufen : Datum) : Option Wertung :=
  seit (if g = .pruefungsausschuss then beginn91 else beginn2025) verlangen (binnenTagen verlangen einberufen 7)

/-- § 57 Abs 1: wenigstens eine Sitzung des Gemeindevorstands in jedem Vierteljahr. -/
def vierteljahrErfuellt (sitzungen : Nat) (stichtag : Datum) : Option Bool :=
  seit beginn2025 stichtag (decide (1 ≤ sitzungen))

/-- § 57 Abs 2: Der Gemeindevorstand ist bei ordnungsgemäßer Ladung und wenigstens der Hälfte der stimmberechtigten Mitglieder
beschlussfähig. Ein nach Abs 1a Vertretener zählt bei `anwesend` nicht mit. -/
def vorstandBeschlussfaehig (geladen : Bool) (anwesend stimmberechtigte : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginn2025 stichtag <| Wertung.und (Wertung.ofBool geladen)
    (pruefeZahl anwesend stimmberechtigte (decide (stimmberechtigte ≤ 2 * anwesend)))

/-- § 55 Abs 4: Ein Ausschuss braucht mehr als die Hälfte der Mitglieder. -/
def ausschussBeschlussfaehig (geladen : Bool) (anwesend mitglieder : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginn2025 stichtag <| Wertung.und (Wertung.ofBool geladen)
    (pruefeZahl anwesend mitglieder (decide (mitglieder < 2 * anwesend)))

/-- § 55 Abs 5: Die Verhandlungsschrift eines Ausschusses ist binnen einer Woche den Fraktionen zuzustellen. Ab wann die Woche
läuft (Sitzung oder Unterfertigung), sagt der Text nicht klar: Gehen beide Rechnungen auseinander, ist das Ergebnis offen. -/
def ausschussSchriftRechtzeitig (sitzung unterfertigung zustellung : Datum) : Option Wertung :=
  seit beginn2025 sitzung <|
    let a := binnenTagen sitzung zustellung 7
    if a = binnenTagen unterfertigung zustellung 7 then a else .offen

/-- § 56 Abs 3: Geht die Zuständigkeit für einen Gegenstand auf den Gemeinderat über? Bei Beschlussunfähigkeit wegen Befangenheit
gilt § 64 Abs 3 (sofort der Gemeinderat). -/
def uebergangAufGemeinderat (unfaehigInFolge : Nat) (wegenBefangenheit : Bool) (stichtag : Datum) : Option Bool :=
  seit beginn2025 stichtag (if wegenBefangenheit then decide (1 ≤ unfaehigInFolge) else decide (2 ≤ unfaehigInFolge))

/-- § 59 Abs 2 Satz 1: Die neuerliche Beratung ist binnen zwei Wochen zu veranlassen (ab dem Beschluss, Lesart). -/
def neuerlicheBeratungRechtzeitig (beschluss veranlassung : Datum) : Option Wertung :=
  seit beginn59 beschluss (binnenTagen beschluss veranlassung 14)

/-- § 59 Abs 2 Satz 3: Darf der Beschluss durchgeführt werden, wenn die Bedenken durch den neuerlichen Beschluss nicht behoben
wurden? `mitteilung`: Tag, an dem die Aufsichtsbehörde mitgeteilt hat, dass sie keinen Anlass zum Einschreiten findet. Ein `ja`
heißt nur, dass die Wartefrist nicht entgegensteht. -/
def durchfuehrbar (neuerlicherBeschluss heute : Datum) (mitteilung : Option Datum) : Option Bool :=
  seit beginn59 neuerlicherBeschluss <|
    (Datum.le (neuerlicherBeschluss.plusTage 28) heute) ||
      (match mitteilung with | some m => Datum.le m heute && Datum.le neuerlicherBeschluss m | none => false)

/-- § 63a Abs 3 Satz 3: Ist die Anfrage schriftlich zu beantworten, weil in den zwei Monaten nach der Einbringung keine
Gemeinderatssitzung stattfindet? `sitzung`: Tag der nächsten Sitzung, `none`, wenn keine angesetzt ist. -/
def schriftlichZuBeantworten (eigenerWirkungsbereich : Bool) (einbringung : Datum) (sitzung : Option Datum) : Option Wertung :=
  if !eigenerWirkungsbereich || Datum.le ⟨2027, 1, 1⟩ einbringung then none else
  seit beginn2025 einbringung <|
    if Datum.le ⟨2027, 1, 1⟩ (einbringung.plusMonate 2) then .offen else
    match sitzung with
    | none => .ja
    | some s => Wertung.nicht (binnenMonaten einbringung s 2)

/-- § 63a Abs 3 Satz 3 und 4: schriftliche Antwort oder Begründung der Nichtbeantwortung bis zum Ablauf der zwei Monate. -/
def schriftlichRechtzeitig (einbringung antwort : Datum) : Option Wertung :=
  if Datum.le ⟨2027, 1, 1⟩ einbringung then none
  else seit beginn2025 einbringung
    (if Datum.le ⟨2027, 1, 1⟩ (einbringung.plusMonate 2) then .offen else binnenMonaten einbringung antwort 2)

/-- § 91 Abs 3: wenigstens vier Gebarungsprüfungen im Haushaltsjahr (eine je Vierteljahr), dazu die des Rechnungsabschlusses.
`quartale` ist die Zahl der Vierteljahre mit Prüfung. -/
def pruefungenErfuellt (quartale : Nat) (rechnungsabschlussGeprueft : Bool) (stichtag : Datum) : Option Bool :=
  seit beginn91 stichtag (decide (4 ≤ quartale) && rechnungsabschlussGeprueft)

/-- § 91 Abs 4: Zustellung an die Fraktionen binnen acht Wochen ab Unterfertigung, jedenfalls aber mit der Einladung zur nächsten
Sitzung des Gemeinderates (`einladung`: Tag der Einladung, `none`, wenn noch keine erging). -/
def berichtZustellungRechtzeitig (unterfertigung zustellung : Datum) (einladung : Option Datum) : Option Wertung :=
  seit beginn91 unterfertigung <|
    Wertung.und (binnenTagen unterfertigung zustellung 56)
      (match einladung with
        | none => .ja
        | some e => if Datum.lt e unterfertigung then .offen else Wertung.ofBool (Datum.le zustellung e))

/-- § 91 Abs 4: Behandlung im Gemeinderat binnen zwölf Wochen ab Unterfertigung. -/
def berichtBehandlungRechtzeitig (unterfertigung sitzung : Datum) : Option Wertung :=
  seit beginn91 unterfertigung (binnenTagen unterfertigung sitzung 84)

/-! ## Sätze und Beispiele -/

/-- Genau die Hälfte reicht dem Vorstand, einem Ausschuss nicht. -/
theorem halbe_anwesenheit (n : Nat) (hn : 0 < n) (s : Datum) (h : Datum.le beginn2025 s = true) :
    vorstandBeschlussfaehig true n (2 * n) s = some .ja ∧ ausschussBeschlussfaehig true n (2 * n) s = some .nein := by
  unfold vorstandBeschlussfaehig ausschussBeschlussfaehig seit pruefeZahl
  rw [h]
  have h1 : ¬(2 * n = 0 ∨ 2 * n < n) := by omega
  simp [h1, Wertung.ofBool, Wertung.und]

example : vorstandBeschlussfaehig true 4 8 ⟨2027, 1, 1⟩ = some .ja ∧ vorstandBeschlussfaehig true 3 8 ⟨2027, 1, 1⟩ = some .nein ∧
    ausschussBeschlussfaehig true 4 8 ⟨2027, 1, 1⟩ = some .nein ∧ ausschussBeschlussfaehig true 5 8 ⟨2027, 1, 1⟩ = some .ja ∧
    vorstandBeschlussfaehig false 8 8 ⟨2027, 1, 1⟩ = some .nein ∧ vorstandBeschlussfaehig true 4 8 ⟨2025, 8, 31⟩ = none := by
  decide +kernel

/-- Im Prüfungsausschuss reicht ein Mitglied; in Vorstand und Ausschuss braucht es ein Viertel. -/
theorem ein_mitglied_genuegt (m : Nat) (hm : 4 < m) (s : Datum) (h1 : Datum.le beginn91 s = true)
    (h2 : Datum.le beginn2025 s = true) :
    verlangenReicht .pruefungsausschuss 1 m s = some .ja ∧ verlangenReicht .vorstand 1 m s = some .nein ∧
      verlangenReicht .ausschuss 1 m s = some .nein := by
  have hq : ¬ m ≤ 4 := by omega
  have h0 : m ≠ 0 := by omega
  have h3 : ¬ m < 1 := by omega
  simp [verlangenReicht, seit, pruefeZahl, h1, h2, h0, h3, hq, Wertung.ofBool]

example : verlangenReicht .pruefungsausschuss 1 7 ⟨2027, 1, 1⟩ = some .ja ∧
    verlangenReicht .vorstand 2 7 ⟨2027, 1, 1⟩ = some .ja ∧ verlangenReicht .vorstand 1 7 ⟨2027, 1, 1⟩ = some .nein ∧
    verlangenReicht .ausschuss 0 7 ⟨2027, 1, 1⟩ = some .nein := by decide +kernel

/-- Eine Woche nach dem Verlangen am Montag, dem 4. Jänner 2027, ist der 11. Jänner. -/
example : einberufungRechtzeitig .vorstand ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ = some .ja ∧
    einberufungRechtzeitig .vorstand ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ = some .nein ∧
    einberufungRechtzeitig .pruefungsausschuss ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ = some .nein ∧
    vierteljahrErfuellt 1 ⟨2027, 1, 1⟩ = some true ∧ vierteljahrErfuellt 0 ⟨2027, 1, 1⟩ = some false ∧
    ausschussSchriftRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 8⟩ ⟨2027, 1, 11⟩ = some .ja ∧
    ausschussSchriftRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 8⟩ ⟨2027, 1, 13⟩ = some .offen := by decide +kernel

example : uebergangAufGemeinderat 1 false ⟨2027, 1, 1⟩ = some false ∧ uebergangAufGemeinderat 2 false ⟨2027, 1, 1⟩ = some true ∧
    uebergangAufGemeinderat 1 true ⟨2027, 1, 1⟩ = some true ∧ uebergangAufGemeinderat 0 true ⟨2027, 1, 1⟩ = some false := by decide

/-- Neuerlicher Beschluss am 4. Jänner 2027: durchführbar ab dem 1. Februar, früher nur nach Mitteilung der Aufsichtsbehörde. -/
example : durchfuehrbar ⟨2027, 1, 4⟩ ⟨2027, 1, 31⟩ none = some false ∧ durchfuehrbar ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ none = some true ∧
    durchfuehrbar ⟨2027, 1, 4⟩ ⟨2027, 1, 20⟩ (some ⟨2027, 1, 18⟩) = some true ∧
    durchfuehrbar ⟨2027, 1, 4⟩ ⟨2027, 1, 17⟩ (some ⟨2027, 1, 18⟩) = some false ∧
    neuerlicheBeratungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    neuerlicheBeratungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein := by decide +kernel

/-- Eine ab 1. Jänner 2027 eingebrachte Anfrage fällt unter die neue Fassung (`OoeGO.Novelle2027Verfahren.anfrageRechtzeitig`). -/
example : schriftlichZuBeantworten true ⟨2027, 1, 1⟩ none = none ∧
    schriftlichRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = none ∧
    schriftlichZuBeantworten true ⟨2026, 10, 31⟩ none = some .ja ∧
    schriftlichZuBeantworten true ⟨2026, 11, 1⟩ none = some .offen := by decide +kernel

/-- Anfrage am 3. September 2026: Findet bis 3. November keine Sitzung statt, ist schriftlich zu antworten. -/
example : schriftlichZuBeantworten true ⟨2026, 9, 3⟩ (some ⟨2026, 11, 3⟩) = some .nein ∧
    schriftlichZuBeantworten true ⟨2026, 9, 3⟩ (some ⟨2026, 11, 4⟩) = some .ja ∧
    schriftlichZuBeantworten true ⟨2026, 9, 3⟩ none = some .ja ∧
    schriftlichRechtzeitig ⟨2026, 9, 3⟩ ⟨2026, 11, 3⟩ = some .ja ∧
    schriftlichRechtzeitig ⟨2026, 9, 3⟩ ⟨2026, 11, 4⟩ = some .nein ∧
    schriftlichZuBeantworten false ⟨2026, 9, 3⟩ none = none := by decide +kernel

example : pruefungenErfuellt 4 true ⟨2027, 1, 1⟩ = some true ∧ pruefungenErfuellt 3 true ⟨2027, 1, 1⟩ = some false ∧
    pruefungenErfuellt 4 false ⟨2027, 1, 1⟩ = some false := by decide

/-- Unterfertigt am 4. Jänner 2027: acht Wochen später ist der 1. März; kommt die Einladung schon früher, zählt sie. -/
example : berichtZustellungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ none = some .ja ∧
    berichtZustellungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 2⟩ none = some .nein ∧
    berichtZustellungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ (some ⟨2027, 2, 1⟩) = some .nein ∧
    berichtBehandlungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 29⟩ = some .ja ∧
    berichtBehandlungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 31⟩ = some .nein := by decide +kernel

end AustrianLawLean.OoeGO.Geschaeftsgang
