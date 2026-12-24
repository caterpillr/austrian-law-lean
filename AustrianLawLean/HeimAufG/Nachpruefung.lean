import AustrianLawLean.HeimAufG.Verhandlung
import AustrianLawLean.HeimAufG.Gericht

/-!
# Nachträgliche Überprüfung der Freiheitsbeschränkung (§ 19a HeimAufG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. Heimaufenthaltsgesetz (HeimAufG, Gesetzesnummer `20003231`): § 19a (`NOR40254168`), seit 14. Juli 2023. Vorfassung: `NOR40116541` (1. Juli 2010 bis 13. Juli 2023; Abs 2 Satz 5 nur „§ 14 Abs. 2 gilt entsprechend.“). Vor dem 1. Juli 2010 gab es die Bestimmung nicht.

Zitate:
* **§ 19a Abs 1 HeimAufG:** „Auf Antrag des Bewohners oder seines Vertreters hat das Gericht nachträglich über die Zulässigkeit der Freiheitsbeschränkung zu entscheiden, wenn diese bereits vor einer Antragstellung nach § 11 aufgehoben wurde.“
* **§ 19a Abs 2 HeimAufG:** „Über Anträge nach Abs. 1 ist mündlich zu verhandeln. Zur Tagsatzung hat das Gericht den Bewohner, seine Vertreter, seine Vertrauensperson, den Leiter der Einrichtung und die Person, die die Freiheitsbeschränkung angeordnet hat, zu laden. Es kann auch einen Sachverständigen beiziehen (§ 14 Abs. 3). Der Leiter der Einrichtung hat dem Gericht das ärztliche Dokument im Sinn des § 5 Abs. 2, die Krankengeschichte, die Pflegedokumentation und sonstige Aufzeichnungen über den Bewohner vorzulegen. § 14 Abs. 2 und 4 gilt entsprechend.“
* **§ 19a Abs 3 HeimAufG:** „Gegen den Beschluss, mit dem eine Freiheitsbeschränkung für zulässig erklärt wird, können der Bewohner und sein Vertreter, gegen den Beschluss, mit dem eine Freiheitsbeschränkung für unzulässig erklärt wird, kann der Leiter der Einrichtung innerhalb von 14 Tagen ab Zustellung Rekurs erheben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `HeimAufG §19a` (Justiz): 2 Rechtssätze; Volltextsuche der Entscheidungen nach der Wortfolge § 19a HeimAufG: 26 Treffer. VwGH und VfGH: je 0 Rechtssätze zum HeimAufG.
* **OGH 7 Ob 131/26d** (17. 9. 2026, `ECLI:AT:OGH0002:2026:0070OB00131.26D.0917.000`, Volltext gelesen): § 19a ist nicht anzuwenden, wenn die Freiheitsbeschränkung erst nach Antragstellung nach § 11 aufgehoben wird; dann ist das reguläre Überprüfungsverfahren fortzusetzen (die Entscheidung nennt 7 Ob 45/18w und 7 Ob 241/11h missverständlich).
* **OGH RS0129050** (7 Ob 140/13h, `ECLI:AT:OGH0002:2013:RS0129050`): »Bei einer nachträglichen Überprüfung einer aufgehobenen Freiheitsbeschränkung beträgt die Rekursfrist gemäß § 19a Abs 3 HeimAufG auch für den Leiter der Einrichtung 14 Tage.«
* **OGH RS0131392** (7 Ob 233/16i, `ECLI:AT:OGH0002:2017:RS0131392`): »Bei der nachträglichen Überprüfung einer Maßnahme nach § 19a HeimAufG steht dem Einrichtungsleiter nach §§ 19a, 11 Abs 3 HeimAufG iVm § 48 Abs 1 AußStrG eine Revisionsrekursbeantwortung zu.«
* **OGH 7 Ob 101/13y** (Volltext): Die Ladung der Bewohnerin zur Verhandlung nach § 19a Abs 2 darf selbst aus therapeutischen Interessen nicht unterbleiben (so 7 Ob 6/17h, das diese Entscheidung wiedergibt).
* **OGH 7 Ob 20/15i** (RS0130202): Ein nach dem Tod der Bewohnerin eingebrachter Antrag nach § 11 ist in einen nach § 19a umzudeuten.
* **OGH 7 Ob 6/17h** (Volltext): Die Verhandlung nach § 19a Abs 2 ist zwingend; wird sie nicht durchgeführt, haftet dem Verfahren ein schwerer Mangel an.

## Befunde

* **Vor der Antragstellung aufgehoben ist Voraussetzung (`heimaufg_nachpruefung_nur_vor_antrag`).** Endet die Beschränkung erst nach einem Antrag nach § 11, bleibt es beim Verfahren nach §§ 11 ff.
* **Wer den Antrag stellen darf, sind zwei (`heimaufg_nachpruefung_antragsteller`):** Die Vertrauensperson ist hier nicht genannt, anders als in § 11 Abs 1.
* **Rekurs: auf beiden Seiten 14 Tage (`heimaufg_nachpruefung_rekurs_beide_14`).** Im regulären Verfahren hat die Leitung nur sieben Tage (§ 16 Abs 2).
* **Eine Frist für den Antrag nennt der Text nicht.** Das Modell rechnet keine und behauptet nicht, dass es keine gebe.

**Annahmen und Lesarten:** Am selben Tag aufgehoben und beantragt: Die Reihenfolge entscheidet, sie ist im Modell nicht erfasst (`offen`). Für vor dem 1. Juli 2010 aufgehobene Beschränkungen ordnet § 22 Abs 2 nichts an (`offen`). Die Verlängerung des Rekurses bei freien Tagen folgt den Regeln in `HeimAufG.Gericht`.

## Nicht modelliert

* @nicht-modelliert 20003231/p19a/abs2/satz1: Pflicht zur mündlichen Verhandlung ohne Voraussetzung und ohne Gegenfall (Rechtsprechung oben)

Die Vorlagepflicht und die entsprechende Anwendung des § 14 Abs 2 sind als Liste und über `HeimAufG.Verhandlung` erfasst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19a HeimAufG (Nachprüfung aufgehobener Beschränkungen: Voraussetzung, Ladung, Sachverständiger, Vorlage, Rekurs), OGH RS0129050, RS0131392, 7 Ob 131/26d | `heimaufg_nachpruefung_nur_vor_antrag`, `heimaufg_nachpruefung_antragsteller`, `heimaufg_nachpruefung_rekurs_beide_14`

namespace AustrianLawLean.HeimAufG.Nachpruefung

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UbG.Fristen (fristendeTage)
open AustrianLawLean.UbG.Kontrolle (Inhalt Recht)
open AustrianLawLean.HeimAufG.Gericht (Beteiligter)
open AustrianLawLean.HeimAufG.Geltung (ab2010 ab2023)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Voraussetzung (§ 19a Abs 1) -/

/-- Welches Verfahren. -/
inductive Verfahren where
  /-- Nachträgliche Überprüfung nach § 19a. -/
  | nachtraeglich
  /-- Das reguläre Verfahren nach §§ 11 ff. -/
  | regulaer
  /-- Nicht zu bestimmen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 19a Abs 1:** Nach § 19a oder §§ 11 ff? `aufgehoben = none`: die Beschränkung dauert an; `antrag11 = none`: kein Antrag nach § 11. Aufhebung vor dem 1. Juli 2010: `offen`. -/
def verfahren (aufgehoben antrag11 : Option Datum) : Verfahren :=
  match aufgehoben with
  | none => .regulaer
  | some a =>
    if a.lt Geltung.novelle2010 then .offen else
    match antrag11 with
    | none => .nachtraeglich
    | some b => if a.lt b then .nachtraeglich else if b.lt a then .regulaer else .offen

/-- Ergebnis eines Antrags nach § 19a. -/
inductive Antragsrecht where
  /-- Das Gericht hat nachträglich zu entscheiden. -/
  | zuEntscheiden
  /-- Diese Person ist in § 19a Abs 1 nicht genannt. -/
  | nichtGenannt
  /-- Die Beschränkung dauert an oder ist erst nach dem Antrag nach § 11 aufgehoben: §§ 11 ff. -/
  | regulaeresVerfahren
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 19a Abs 1:** Muss das Gericht auf Antrag dieser Person nachträglich entscheiden?
    * @key 20003231/p19a/abs1 -/
def nachtraeglich (wer : Beteiligter) (aufgehoben antrag11 : Option Datum) : Antragsrecht :=
  match wer with
  | .bewohner | .vertreter =>
    match verfahren aufgehoben antrag11 with
    | .nachtraeglich => .zuEntscheiden
    | .regulaer => .regulaeresVerfahren
    | .offen => .offen
  | _ => .nichtGenannt

/-! ## Verfahren (§ 19a Abs 2) -/

/-- **§ 19a Abs 2 Satz 2:** Wen das Gericht zur Tagsatzung lädt; andere sind nicht genannt.
    * @key 20003231/p19a/abs2/satz2 -/
def zuLaden19a : Verhandlung.Person → Verhandlung.Ladung
  | .bewohner => .zuLaden
  | .vertreter => .zuLaden
  | .vertrauensperson => .zuLaden
  | .leiter => .zuLaden
  | .anordnende => .zuLaden
  | _ => .nichtGenannt

/-- **§ 19a Abs 2 Satz 3:** Sachverständiger: Ermessen (‚kann‘). Wird er beigezogen, gelten die Anforderungen des § 14 Abs 3; die Antwort ist, ob die Person taugt.
    * @key 20003231/p19a/abs2/satz3 -/
def sachverstaendigerTauglich19a (gehoertEinrichtungAn : Bool) (unabhaengig : Wertung) : Wertung :=
  Verhandlung.sachverstaendigerTauglich gehoertEinrichtungAn unabhaengig

/-- Die vorzulegenden Unterlagen. -/
inductive Unterlage where
  /-- Das ärztliche Dokument nach § 5 Abs 2. -/
  | aerztlichesDokument
  /-- Die Krankengeschichte. -/
  | krankengeschichte
  /-- Die Pflegedokumentation. -/
  | pflegedokumentation
  /-- Sonstige Aufzeichnungen über den Bewohner. -/
  | sonstigeAufzeichnungen
  deriving DecidableEq, Repr

/-- **§ 19a Abs 2 Satz 4:** Welche der vorzulegenden Unterlagen fehlen noch?
    * @key 20003231/p19a/abs2/satz4 -/
def fehlendeUnterlagen (vorgelegt : List Unterlage) : List Unterlage :=
  [Unterlage.aerztlichesDokument, .krankengeschichte, .pflegedokumentation, .sonstigeAufzeichnungen].filter fun u => !vorgelegt.contains u

/-- **§ 19a Abs 2 Satz 5:** § 14 Abs 2 (Öffentlichkeit) und Abs 4 (Video) gelten entsprechend. Video erst ab dem 14. Juli 2023 (der Abs 4 kam mit dieser Fassung in Abs 2 Satz 5).
    * @key 20003231/p19a/abs2/satz5 -/
def videoNachpruefung (tag : Datum) (v : Verhandlung.Video) : Option Ausgang := Verhandlung.videoVerhandlung tag v

/-- Die Öffentlichkeit bei der Nachprüfung folgt § 14 Abs 2. -/
def oeffentlichkeitNachpruefung (tag : Datum) (verlangen : Bool) (amtswegig aufAntrag : Ausgang) (interesse : Wertung) :
    Option Verhandlung.Oeffentlichkeit :=
  Verhandlung.oeffentlichkeit tag verlangen amtswegig aufAntrag interesse

/-! ## Rekurs (§ 19a Abs 3) -/

/-- **§ 19a Abs 3:** Rekursrecht und Ende der 14 Tage ab Zustellung: gegen „zulässig“ Bewohner und Vertreter, gegen „unzulässig“ die Leitung.
    * @key 20003231/p19a/abs3 -/
def rekurs19a (wer : Beteiligter) (inhalt : Inhalt) (zustellung : Nat) : Recht :=
  match inhalt, wer with
  | .zulaessig, .bewohner => .bis (fristendeTage zustellung 14)
  | .zulaessig, .vertreter => .bis (fristendeTage zustellung 14)
  | .unzulaessig, .leiter => .bis (fristendeTage zustellung 14)
  | _, _ => .keinRecht

/-! ## Sätze und Beispiele -/

/-- Nachträglich wird nur entschieden, wenn die Beschränkung aufgehoben ist. -/
theorem heimaufg_nachpruefung_nur_vor_antrag (a : Option Datum) (wer : Beteiligter)
    (h : nachtraeglich wer none a = .zuEntscheiden) : False := by
  cases wer <;> simp [nachtraeglich, verfahren] at h

/-- Nur Bewohner und Vertreter sind genannt. -/
theorem heimaufg_nachpruefung_antragsteller (x y : Option Datum) (wer : Beteiligter)
    (h : nachtraeglich wer x y = .zuEntscheiden) : wer = .bewohner ∨ wer = .vertreter := by
  cases wer <;> simp [nachtraeglich] at h ⊢

/-- Beide Seiten haben 14 Tage (RS0129050). -/
theorem heimaufg_nachpruefung_rekurs_beide_14 (z : Nat) :
    rekurs19a .bewohner .zulaessig z = rekurs19a .leiter .unzulaessig z := by
  simp [rekurs19a]

/-- Verfahrenswahl: aufgehoben vor dem Antrag, nach dem Antrag, am selben Tag, noch andauernd, vor 2010. -/
theorem heimaufg_nachpruefung_beispiele :
    nachtraeglich .bewohner (some ⟨2026, 3, 2⟩) none = .zuEntscheiden ∧
    nachtraeglich .vertreter (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 3⟩) = .zuEntscheiden ∧
    nachtraeglich .bewohner (some ⟨2026, 3, 3⟩) (some ⟨2026, 3, 2⟩) = .regulaeresVerfahren ∧
    nachtraeglich .bewohner (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 2⟩) = .offen ∧
    nachtraeglich .bewohner none none = .regulaeresVerfahren ∧
    nachtraeglich .bewohner (some ⟨2010, 6, 30⟩) none = .offen ∧
    nachtraeglich .bewohner (some ⟨2010, 7, 1⟩) none = .zuEntscheiden ∧
    nachtraeglich .vertrauensperson (some ⟨2026, 3, 2⟩) none = .nichtGenannt ∧
    nachtraeglich .leiter (some ⟨2026, 3, 2⟩) none = .nichtGenannt ∧
    nachtraeglich .andere (some ⟨2026, 3, 2⟩) none = .nichtGenannt := by decide

/-- Rekurs, Ladung, Sachverständiger, Unterlagen, Video: je Ausgang. Zustellung Mittwoch, 3. Februar 2027: Ende Mittwoch, 17. Februar. -/
theorem heimaufg_nachpruefung_verfahren_beispiele :
    rekurs19a .bewohner .zulaessig (tagNr 2027 2 3) = .bis (tagNr 2027 2 17) ∧
    rekurs19a .vertreter .zulaessig (tagNr 2027 2 3) = .bis (tagNr 2027 2 17) ∧
    rekurs19a .leiter .unzulaessig (tagNr 2027 2 3) = .bis (tagNr 2027 2 17) ∧
    rekurs19a .vertrauensperson .zulaessig (tagNr 2027 2 3) = .keinRecht ∧
    rekurs19a .leiter .zulaessig (tagNr 2027 2 3) = .keinRecht ∧ rekurs19a .bewohner .unzulaessig (tagNr 2027 2 3) = .keinRecht ∧
    zuLaden19a .bewohner = .zuLaden ∧ zuLaden19a .anordnende = .zuLaden ∧ zuLaden19a .arzt = .nichtGenannt ∧
    sachverstaendigerTauglich19a true .ja = .nein ∧ sachverstaendigerTauglich19a false .ja = .ja ∧
    fehlendeUnterlagen [.krankengeschichte, .pflegedokumentation] = [.aerztlichesDokument, .sonstigeAufzeichnungen] ∧
    fehlendeUnterlagen [.aerztlichesDokument, .krankengeschichte, .pflegedokumentation, .sonstigeAufzeichnungen] = [] ∧
    fehlendeUnterlagen [] = [.aerztlichesDokument, .krankengeschichte, .pflegedokumentation, .sonstigeAufzeichnungen] ∧
    videoNachpruefung ⟨2023, 7, 13⟩ ⟨.ja, .ja, .ja, .ja⟩ = none ∧ videoNachpruefung ⟨2026, 3, 2⟩ ⟨.ja, .ja, .ja, .ja⟩ = some .besteht ∧
    oeffentlichkeitNachpruefung ⟨2026, 3, 2⟩ true .nichtGeregelt .nichtGeregelt .nein = some .auszuschliessen := by decide

end AustrianLawLean.HeimAufG.Nachpruefung
