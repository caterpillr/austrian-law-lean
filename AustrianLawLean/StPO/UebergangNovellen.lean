import AustrianLawLean.StPO.KraftTretenDaten

/-!
# Übergangsregeln in § 514 StPO (Abs 3, 5 bis 7a, 14, 33, 35, 50)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 514 (`NOR40281256`).

Neben den Daten des Inkrafttretens (Modul `StPO.KraftTretenDaten`) enthält § 514 **Übergangsregeln**: Sie sagen, ob auf eine Verfahrenslage die neue oder die bisherige Fassung anzuwenden ist. Das Modul rechnet jede dieser Regeln aus den Daten der Verfahrenslage (Tag des Urteils, der Tat, der Anklage, des Antrags; ob ein Urteil aufgehoben ist; ob die Vorlage schon erfolgt ist) und gibt als Ergebnis die anzuwendende Fassung (`Anwendung`). Die Beginndaten sind die benannten Konstanten aus dem Datenmodul, nicht noch einmal geschrieben. Die allgemeinen Rechnungen: `nachUrteil` (Urteil vor dem Inkrafttreten: bisherige Fassung, nach Aufhebung neue) und `neuNachInkraft` (Geschehen nach dem Inkrafttreten: neue Fassung). Besonderheiten: die Zuständigkeit der KStA (Abs 3, 6 Satz 3 und 4, 7a) mit einer Lücke am 1. September 2009, die Lesart ‚sein Inkrafttreten‘ in Abs 5, die fortgeltenden Fassungen in Abs 33, 35 und 50 und das Zusammentreffen von Abs 35 Satz 4 und Abs 50 Satz 2 bei § 209b.

Zitate:
* **§ 514 StPO (Übergangsregeln):**
  * § 514 Abs 3: „Die Bestimmungen der §§ 19 Abs. 1 Z 3, 20a, 28a und 100a in der Fassung des Bundesgesetzes, BGBl. I Nr. 109/2007 treten mit 1. Jänner 2009 in Kraft, wobei die Regelungen über die Zuständigkeit der KStA für die Verfolgung von strafbaren Handlungen gemäß § 20a Abs. 1 gelten, die nach diesem Zeitpunkt begangen werden.“
  * § 514 Abs 5 Satz 3: „Die durch dieses Bundesgesetz geänderten Bestimmungen sind in Strafverfahren nicht anzuwenden, in denen vor seinem Inkrafttreten das Urteil gefällt worden ist.“
  * § 514 Abs 5 Satz 4: „Nach Aufhebung eines solchen Urteils ist jedoch im Sinne der neuen Verfahrensbestimmungen vorzugehen.“
  * § 514 Abs 5 Satz 5: „Die Bestimmungen der §§ 115a bis 115d in der Fassung dieses Bundesgesetzes sind auch auf Verfahren anzuwenden, die vor ihrem Inkrafttreten abgebrochen wurden.“
  * § 514 Abs 5 Satz 6: „Die Bestimmungen der §§ 194 bis 196 in der Fassung dieses Bundesgesetzes sind auch auf vor dem Inkrafttreten eingebrachte Anträge auf Fortführung anzuwenden, soweit sie von der Oberstaatsanwaltschaft noch nicht dem Oberlandesgericht vorgelegt wurden.“
  * § 514 Abs 5 Satz 7: „Die Oberstaatsanwaltschaft hat in diesen Fällen in sinngemäßer Anwendung der Bestimmung des § 195 Abs. 3 in der Fassung dieses Bundesgesetzes vorzugehen.“
  * § 514 Abs 6 Satz 3: „Soweit die KStA nicht gemäß § 28a Abs. 2 vorgeht, bleibt sie für alle Verfahren zuständig, in denen eine Zuständigkeit auf Grund der Bestimmungen der §§ 20a und 28a in der Fassung des Bundesgesetzes, BGBl. I Nr. 109/2007 begründet war, sofern diese mit Inkrafttreten dieses Bundesgesetzes noch nicht beendet wurden.“
  * § 514 Abs 6 Satz 4: „Nach Aufhebung der verfahrensbeendenden Entscheidung ist jedoch nach den neuen Bestimmungen vorzugehen.“
  * § 514 Abs 7 Satz 1: „Die Bestimmungen der §§ 65, 69 und 156 in der Fassung des Bundesgesetzes, BGBl. I Nr. 135/2009 treten mit 1. Jänner 2010 in Kraft, sie sind in Strafverfahren nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
  * § 514 Abs 7 Satz 2: „Nach Aufhebung eines solchen Urteils ist jedoch im Sinne der neuen Verfahrensbestimmungen vorzugehen.“
  * § 514 Abs 7a Satz 1: „Die Regelungen über die Zuständigkeit der KStA für die Verfolgung von strafbaren Handlungen gemäß § 20a Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 98/2009 gelten für strafbare Handlungen, die nach dem 1. September 2009 begangen wurden.“
  * § 514 Abs 7a Satz 2: „Für vor diesem Zeitpunkt begangene strafbare Handlungen besteht eine Zuständigkeit der KStA nur nach Maßgabe des Abs. 3.“
  * § 514 Abs 7a Satz 3: „Abweichend von Abs. 6 kann die KStA Verfahren wegen strafbarer Handlungen, die vor dem 1. Jänner 2009 begangen wurden und die ihr nach dem 1. September 2009 abgetreten wurden, der zuständigen Staatsanwaltschaft abtreten.“
  * § 514 Abs 14 Satz 3: „§ 31 Abs. 5 und 6 in der Fassung des genannten Bundesgesetzes ist auf Verfahren anzuwenden, die nach Inkrafttreten dem Gericht zur Entscheidung vorgelegt wurden.“
  * § 514 Abs 14 Satz 4: „§ 196 Abs. 2 in der Fassung des Budgetbegleitgesetzes 2011 ist auf Verfahren anzuwenden, in denen der Antrag auf Fortführung nach Inkrafttreten bei der Staatsanwaltschaft eingebracht wurde.“
  * § 514 Abs 33 Satz 2: „Für Auskünfte über eine vor dem 1. März 2015 bestehende Geschäftsverbindung mit einem Kredit- oder Finanzinstitut gelten weiterhin die §§ 109 Z 3 lit. a und 116 in der bis zum Ablauf des 30. September 2016 geltenden Fassung.“
  * § 514 Abs 35 Satz 2: „§§ 212, 215 Abs. 3 und 485 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 121/2016 sind auf Verfahren anzuwenden, in denen nach dem Inkrafttreten Anklage eingebracht wurde.“
  * § 514 Abs 35 Satz 3: „§ 37 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 121/2016 ist auf Verfahren anzuwenden, in denen nach dem Inkrafttreten eine Anklage rechtswirksam wird, die eine Verfahrensverbindung nach dieser Bestimmung erfordert.“
  * § 514 Abs 35 Satz 4: „§§ 199, 209a und 209b in der Fassung des Bundesgesetzes BGBl. I Nr. 121/2016 sind auf Verfahren anzuwenden, in denen die Offenbarung der Tatsachen nach dem 31. Dezember 2016 erfolgt ist; für vor diesem Zeitpunkt offenbarte Tatsachen gelten weiterhin die §§ 199, 209a und 209b in der Fassung des Bundesgesetzes, BGBl. I Nr. 108/2010.“
  * § 514 Abs 50 Satz 2: „§ 209b in der Fassung des genannten Bundesgesetzes ist auf Verfahren anzuwenden, in denen die Verständigung des Bundeskartellanwalts gemäß § 209b Abs. 1 nach dem 31. Dezember 2021 bei der Staatsanwaltschaft eingelangt ist; für andere Verfahren gilt weiterhin § 209b in der Fassung des Bundesgesetzes BGBl. I Nr. 27/2018.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 514 (1 Treffer, RS0126611, siehe `StPO.KraftTretenDaten`). Zu den hier gerechneten Übergangssätzen hat die Abfrage keinen Rechtssatz ergeben. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nach dem 1. September 2009 begangen‘ gegen ‚vor diesem Zeitpunkt begangen‘ (Abs 7a Satz 1 und 2):** Eine Tat genau am 1. September 2009 fällt unter keinen der beiden Sätze; das Modell sagt ‚offen‘ (`ksta_beispiele`).
* **‚Sein Inkrafttreten‘ (Abs 5 Satz 3 und 4):** Gemeint sein kann das Inkrafttreten des Bundesgesetzes 52/2009 (1. Juni 2009) oder das der einzelnen Bestimmung (§§ 83 Abs 5 und 115a bis 115d: 1. Jänner 2010). Das Modell rechnet beide Lesarten und sagt ‚offen‘, wo sie auseinandergehen (`urteil_abs5_beispiele`).
* **§ 209b: Abs 35 Satz 4 gegen Abs 50 Satz 2:** Für Offenbarungen bis 31. Dezember 2016 gilt weiterhin die Fassung 108/2010 (Abs 35 Satz 4); für andere Verfahren als die mit Verständigung nach dem 31. Dezember 2021 gilt weiterhin die Fassung 27/2018 (Abs 50 Satz 2). Für ein Verfahren mit Offenbarung bis 2016 und Verständigung bis 2021 nennen beide Sätze ab 2022 eine andere Fassung; das Modell sagt ‚offen‘ (`fassung209b_beispiele`). Vor 2022 gilt nur Abs 35 Satz 4 (108/2010). Lesart: Die Fassung 27/2018 setzt ab dem 1. Juni 2018 die Fassung 121/2016 fort.
* **‚Bestehende Geschäftsverbindung‘ (Abs 33 Satz 2):** Das Modell liest: Die Verbindung bestand schon vor dem 1. März 2015 (ihr Beginn liegt davor); ob auch eine am 1. März 2015 bestehende, später begonnene Verbindung gemeint sein kann, sagt der Text nicht.
* **‚Nach Inkrafttreten‘ (Abs 14 Satz 3 und 4, Abs 35 Satz 2 und 3):** Das Modell liest: ab dem Tag des Inkrafttretens.

## Befunde

* **KStA (`ksta_beispiele`, `abtretung_beispiele`, `ksta_bleibt_beispiele`):** Für Taten nach dem 1. Jänner 2009 besteht die Zuständigkeit nach Abs 3, für Taten nach dem 1. September 2009 nach Abs 7a Satz 1; Taten dazwischen bleiben bei Abs 3, davor sind sie nach Satz 2 ausgeschlossen; eine Tat am 1. September 2009 ist `offen`. Die Abtretung nach Satz 3 braucht beides: Tat vor dem 1. Jänner 2009 und Abtretung nach dem 1. September 2009. Die Zuständigkeit bleibt nach Abs 6 Satz 3 nur, wenn die KStA nicht nach § 28a Abs 2 vorgeht und das Verfahren am Tag des Inkrafttretens noch nicht beendet war; nach Aufhebung der beendenden Entscheidung gilt die neue Fassung.
* **Urteil (`urteil_abs5_beispiele`, `abgebrochen_beispiele`, `urteil_abs7_beispiele`):** Ein Urteil vor dem Inkrafttreten führt zur bisherigen Fassung, nach Aufhebung zur neuen. Die §§ 115a bis 115d gelten nach Satz 5 auch für früher abgebrochene Verfahren; führt Satz 3 nicht sicher zur neuen Fassung (früheres Urteil oder Auseinandergehen der Lesarten), stoßen Satz 3 und Satz 5 zusammen (offen).
* **Anträge, Vorlagen, Anklagen (`fortfuehrungsantrag_beispiele`, `abs14_beispiele`, `abs35_anklage_beispiele`):** Die neue Fassung gilt für Vorgänge ab dem Tag des Inkrafttretens; für frühere sagt der Text nichts (`nichtGeregelt`), außer für früher eingebrachte, noch nicht vorgelegte Fortführungsanträge (Abs 5 Satz 6, neue Fassung) und die Oberstaatsanwaltschaft (Satz 7, sinngemäß § 195 Abs 3).
* **Fortgeltende Fassungen (`bankauskunft_beispiele`, `fassung199_beispiele`, `fassung209b_beispiele`):** Bankauskunft: bisherige Fassung für Verbindungen vor dem 1. März 2015 und für Auskünfte vor dem 1. Oktober 2016; §§ 199 und 209a: Offenbarung ab 1. Jänner 2017 neu; § 209b: je nach Anwendungstag 108/2010, 121/2016, 27/2018 (ab 1. Juni 2018) oder 243/2021 (ab 2022 bei Verständigung nach 2021), vor dem 1. Juni 2018 wie bei §§ 199 und 209a (`fassung209b_wie_fassung199`).

**Annahmen:**

* ‚Nach dem Inkrafttreten‘ ist der Tag des Inkrafttretens selbst eingeschlossen (Hausregel); ‚nach dem 31. Dezember 2016‘ ist ab dem 1. Jänner 2017.
* Die Ergebnisse nennen nur, welche Fassung gilt; die Fassungen der Bestimmungen selbst (etwa §§ 109 Z 3, 116, 199, 209a, 209b in der bisherigen Fassung) sind nicht modelliert (`StPO.Bankauskunft` rechnet die geltende Fassung). Eine Brücke zu den Modulen der Bestimmungen gibt es deshalb nicht.
* Die Daten der Verfahrenslage (Urteil, Tat, Anklage, Vorlage) sind Eingabe.

## Mutationstest

`tools/mutiere.py`, `-j 2`, Endstand 21. 12. 2026 (nach dem Review): 138 Mutanten, 119 gültig, 119 getötet, 0 überlebt, 19 ungültig; kein Satz ohne brechenden Mutanten. `stichtagKsta2009` bekommt keinen gültigen Mutanten (Konstante); ein Handmutant (anderer Stichtag) ist getötet. Einzelheiten im Paketbericht `reviews/2026-12-21-stpo-paket-19.md`.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet sind die Fassungen der Bestimmungen vor und nach den Novellen, der Inhalt der Zuständigkeit der KStA im Einzelnen (§§ 20a, 28a) und die Frage, ob ein Verfahren ‚beendet‘ ist (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 514 StPO (Übergangsregeln: Urteil, Antrag, Anklage, KStA, fortgeltende Fassungen) | `ksta_beispiele`, `urteil_abs5_beispiele`, `abgebrochen_beispiele`, `urteil_abs7_beispiele`, `fassung209b_beispiele`

namespace AustrianLawLean.StPO.UebergangNovellen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.StPO.KraftTretenDaten

/-- Welche Fassung anzuwenden ist: die der neuen Novelle, die bisherige oder keine bestimmte (der Text sagt dazu nichts), oder die Lesarten gehen auseinander (`offen`). -/
inductive Anwendung where
  | neu
  | bisherig
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-! ## Abs 3, 6, 7a: Zuständigkeit der KStA -/

/-- Stichtag in Abs 7a: 1. September 2009 (Inkrafttreten des Bundesgesetzes 98/2009 nach Abs 6 Satz 1). -/
def stichtagKsta2009 : Datum := beginnNovelle98_2009

/-- § 514 Abs 3: Die Regelungen über die Zuständigkeit der KStA für strafbare Handlungen nach § 20a Abs 1 (Fassung 109/2007) gelten für Taten, die ‚nach diesem Zeitpunkt‘ (1. Jänner 2009) begangen werden: `besteht`. Für Taten an oder vor dem Stichtag sagt der Satz nichts (`nichtGeregelt`, kein ‚nur‘).
    @key p514/abs3 -/
def kstaNachAbs3 (tatAm : Datum) : Ausgang :=
  if Datum.lt beginnKstaNovelle2007 tatAm then .besteht else .nichtGeregelt

/-- § 514 Abs 7a Satz 1 und 2: Die Zuständigkeit der KStA nach § 20a Abs 1 (Fassung 98/2009) gilt für Taten nach dem 1. September 2009 (`besteht`); für davor begangene Taten besteht eine Zuständigkeit der KStA ‚nur nach Maßgabe des Abs 3‘ (Taten nach dem 1. Jänner 2009: `besteht`, sonst `ausgeschlossen`). Für eine Tat genau am 1. September 2009 passen weder ‚nach dem 1. September 2009‘ noch ‚vor diesem Zeitpunkt‘: `offen` (Wortlautlücke).
    @key p514/abs7a/satz1, p514/abs7a/satz2 -/
def kstaNachAbs7a (tatAm : Datum) : Ausgang :=
  if Datum.lt stichtagKsta2009 tatAm then .besteht
  else if Datum.lt tatAm stichtagKsta2009 then
    (match kstaNachAbs3 tatAm with
     | .besteht => .besteht
     | _ => .ausgeschlossen)
  else .offen

/-- Beispiele zu Abs 3 und Abs 7a: Tat am 31. 12. 2008 und am 1. 1. 2009 (Abs 3: nichtGeregelt; Abs 7a Satz 2: ausgeschlossen), am 2. 1. 2009 (Abs 3: besteht, Abs 7a: besteht), am 31. 8. 2009 (besteht), am 1. 9. 2009 (offen), am 2. 9. 2009 (besteht). -/
theorem ksta_beispiele :
    kstaNachAbs3 ⟨2008, 12, 31⟩ = .nichtGeregelt ∧ kstaNachAbs3 ⟨2009, 1, 1⟩ = .nichtGeregelt ∧
    kstaNachAbs3 ⟨2009, 1, 2⟩ = .besteht ∧
    kstaNachAbs7a ⟨2008, 12, 31⟩ = .ausgeschlossen ∧ kstaNachAbs7a ⟨2009, 1, 1⟩ = .ausgeschlossen ∧
    kstaNachAbs7a ⟨2009, 1, 2⟩ = .besteht ∧ kstaNachAbs7a ⟨2009, 8, 31⟩ = .besteht ∧
    kstaNachAbs7a ⟨2009, 9, 1⟩ = .offen ∧ kstaNachAbs7a ⟨2009, 9, 2⟩ = .besteht := by
  decide

/-- § 514 Abs 7a Satz 3: Abweichend von Abs 6 kann die KStA ein Verfahren wegen einer Tat vor dem 1. Jänner 2009, das ihr nach dem 1. September 2009 abgetreten wurde, der zuständigen Staatsanwaltschaft abtreten (`besteht`). Sonst bleibt es bei Abs 6 (`nichtGeregelt`).
    @key p514/abs7a/satz3 -/
def abtretungDurchKsta (tatAm abgetretenAn : Datum) : Ausgang :=
  if Datum.lt tatAm beginnKstaNovelle2007 && Datum.lt stichtagKsta2009 abgetretenAn then .besteht else .nichtGeregelt

/-- Beispiele zu Satz 3: Beide Bedingungen nötig; eine Tat am 1. 1. 2009 und eine Abtretung am 1. 9. 2009 genügen nicht. -/
theorem abtretung_beispiele :
    abtretungDurchKsta ⟨2008, 6, 1⟩ ⟨2009, 9, 2⟩ = .besteht ∧
    abtretungDurchKsta ⟨2009, 1, 1⟩ ⟨2009, 9, 2⟩ = .nichtGeregelt ∧
    abtretungDurchKsta ⟨2008, 6, 1⟩ ⟨2009, 9, 1⟩ = .nichtGeregelt := by
  decide

/-- § 514 Abs 6 Satz 3 und 4: Die KStA bleibt für Verfahren zuständig, in denen eine Zuständigkeit nach §§ 20a, 28a in der Fassung 109/2007 begründet war, wenn sie nicht nach § 28a Abs 2 vorgeht und das Verfahren mit dem Inkrafttreten (1. September 2009) noch nicht beendet war (die bisherige Zuständigkeit bleibt: Ergebnis bisherig). Nach Aufhebung der verfahrensbeendenden Entscheidung gilt Neues: die Fassung 98/2009 (neu).
    @key p514/abs6/satz3, p514/abs6/satz4 -/
def kstaBleibtZustaendig (begruendetNachFassung109_2007 : Bool) (vorgehenNachAbs2 : Bool) (beendetAm : Option Datum) (entscheidungAufgehoben : Bool) : Anwendung :=
  if !begruendetNachFassung109_2007 then .nichtGeregelt
  else if entscheidungAufgehoben then .neu
  else
    match beendetAm with
    | some b => if Datum.lt b beginnNovelle98_2009 || vorgehenNachAbs2 then .nichtGeregelt else .bisherig
    | none => if vorgehenNachAbs2 then .nichtGeregelt else .bisherig

/-- Beispiele: begründet, nicht beendet: bleibt (bisherig); am Inkrafttretenstag beendet: noch nicht beendet ‚mit Inkrafttreten‘, bleibt; vorher beendet: nichts geregelt; Vorgehen nach § 28a Abs 2: nichts geregelt; Aufhebung der Entscheidung: neu; nicht begründet: nichts geregelt. -/
theorem ksta_bleibt_beispiele :
    kstaBleibtZustaendig true false none false = .bisherig ∧
    kstaBleibtZustaendig true false (some ⟨2009, 9, 1⟩) false = .bisherig ∧
    kstaBleibtZustaendig true false (some ⟨2009, 8, 31⟩) false = .nichtGeregelt ∧
    kstaBleibtZustaendig true true none false = .nichtGeregelt ∧
    kstaBleibtZustaendig true false (some ⟨2009, 8, 31⟩) true = .neu ∧
    kstaBleibtZustaendig false false none false = .nichtGeregelt := by
  decide

/-! ## Urteil als Anknüpfung: Abs 5 Satz 3 und 4, Abs 7 -/

/-- Allgemeine Rechnung für ‚in Strafverfahren nicht anzuwenden, in denen vor dem Inkrafttreten das Urteil gefällt worden ist; nach Aufhebung eines solchen Urteils ist jedoch im Sinne der neuen Bestimmungen vorzugehen‘: Ein Urteil vor dem Inkrafttreten ‚inkraft‘ führt zur bisherigen Fassung (`bisherig`), nach Aufhebung zur neuen (`neu`); ohne ein solches Urteil gilt die neue (`neu`, weil sie dann in Kraft steht). -/
def nachUrteil (inkraft : Datum) (urteilAm : Option Datum) (aufgehoben : Bool) : Anwendung :=
  match urteilAm with
  | some u => if Datum.lt u inkraft then (if aufgehoben then .neu else .bisherig) else .neu
  | none => .neu

/-- § 514 Abs 5 Satz 3 und 4: Die geänderten Bestimmungen gelten nicht für Verfahren mit Urteil vor ‚seinem Inkrafttreten‘, nach Aufhebung des Urteils aber gelten die neuen Verfahrensbestimmungen. Ob ‚sein Inkrafttreten‘ das des Bundesgesetzes (1. Juni 2009) oder das der einzelnen Bestimmung meint (für §§ 83 Abs 5 und 115a bis 115d der 1. Jänner 2010), sagt der Wortlaut nicht; das Modell rechnet beide Lesarten und sagt `offen`, wenn sie auseinandergehen.
    @key p514/abs5/satz3, p514/abs5/satz4 -/
def urteilNachAbs5 (beginnDerBestimmung : Datum) (urteilAm : Option Datum) (aufgehoben : Bool) : Anwendung :=
  let wieBestimmung := nachUrteil beginnDerBestimmung urteilAm aufgehoben
  let wieGesetz := nachUrteil beginnNovelle52_2009 urteilAm aufgehoben
  if wieBestimmung = wieGesetz then wieBestimmung else .offen

/-- Beispiele zu Abs 5 Satz 3 und 4: Urteil vor dem 1. Juni 2009: bisherig, nach Aufhebung neu; Urteil danach oder keines: neu; für eine Bestimmung mit Beginn 1. Jänner 2010 gehen die Lesarten bei einem Urteil zwischen den Daten auseinander (offen), nicht aber bei einem Urteil vor dem 1. Juni 2009 oder nach dem 1. Jänner 2010. -/
theorem urteil_abs5_beispiele :
    urteilNachAbs5 beginnNovelle52_2009 (some ⟨2009, 5, 31⟩) false = .bisherig ∧
    urteilNachAbs5 beginnNovelle52_2009 (some ⟨2009, 5, 31⟩) true = .neu ∧
    urteilNachAbs5 beginnNovelle52_2009 (some ⟨2009, 6, 1⟩) false = .neu ∧
    urteilNachAbs5 beginnNovelle52_2009 none false = .neu ∧
    urteilNachAbs5 beginn115aBis115d (some ⟨2009, 12, 15⟩) false = .offen ∧
    urteilNachAbs5 beginn115aBis115d (some ⟨2009, 5, 31⟩) false = .bisherig ∧
    urteilNachAbs5 beginn115aBis115d (some ⟨2010, 1, 1⟩) false = .neu := by
  decide

/-- § 514 Abs 5 Satz 5: Die §§ 115a bis 115d in der Fassung 52/2009 sind auch auf Verfahren anzuwenden, die vor ihrem Inkrafttreten (1. Jänner 2010) abgebrochen wurden (neu). Führt Satz 3 dabei nicht sicher zur neuen Fassung (bisherige Fassung oder Lesarten gehen auseinander), stoßen Satz 3 und Satz 5 zusammen (offen).
    @key p514/abs5/satz5 -/
def fassung115aBis115d (urteilAm : Option Datum) (aufgehoben : Bool) (abgebrochenAm : Option Datum) : Anwendung :=
  let nachSatz3 := urteilNachAbs5 beginn115aBis115d urteilAm aufgehoben
  match abgebrochenAm with
  | some a => if Datum.lt a beginn115aBis115d then (if nachSatz3 = .neu then .neu else .offen) else nachSatz3
  | none => nachSatz3

/-- Beispiele zu Satz 5: Ein vor 2010 abgebrochenes Verfahren ohne Urteil: neu; abgebrochen und früheres Urteil: Satz 3 und 5 stoßen zusammen (offen); ein nicht abgebrochenes Verfahren mit früherem Urteil: bisherig; Abbruch am 1. 1. 2010 liegt nicht vor dem Inkrafttreten; bei einem Urteil zwischen den Daten (Lesarten gehen auseinander) bleibt es mit und ohne Abbruch offen, denn unter der Lesart ‚Inkrafttreten der Bestimmung‘ steht Satz 3 gegen Satz 5. -/
theorem abgebrochen_beispiele :
    fassung115aBis115d none false (some ⟨2009, 12, 31⟩) = .neu ∧
    fassung115aBis115d (some ⟨2009, 5, 31⟩) false (some ⟨2009, 12, 31⟩) = .offen ∧
    fassung115aBis115d (some ⟨2009, 5, 31⟩) false none = .bisherig ∧
    fassung115aBis115d (some ⟨2009, 5, 31⟩) true (some ⟨2009, 12, 31⟩) = .neu ∧
    fassung115aBis115d (some ⟨2009, 5, 31⟩) false (some ⟨2010, 1, 1⟩) = .bisherig ∧
    fassung115aBis115d (some ⟨2009, 12, 15⟩) false (some ⟨2009, 12, 31⟩) = .offen ∧
    fassung115aBis115d (some ⟨2009, 12, 15⟩) false none = .offen := by
  decide

/-- § 514 Abs 7: §§ 65, 69 und 156 in der Fassung 135/2009 treten am 1. Jänner 2010 in Kraft und sind in Strafverfahren nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist (`bisherig`); nach Aufhebung eines solchen Urteils gelten die neuen Bestimmungen (`neu`).
    @key p514/abs7/satz1, p514/abs7/satz2 -/
def urteilErsterInstanz2009 (urteilErsterInstanzAm : Option Datum) (aufgehoben : Bool) : Anwendung :=
  nachUrteil beginnNovelle135_2009 urteilErsterInstanzAm aufgehoben

/-- Beispiele zu Abs 7: Urteil erster Instanz am 31. 12. 2009: bisherig, nach Aufhebung neu; am 1. 1. 2010 oder ohne Urteil: neu. -/
theorem urteil_abs7_beispiele :
    urteilErsterInstanz2009 (some ⟨2009, 12, 31⟩) false = .bisherig ∧
    urteilErsterInstanz2009 (some ⟨2009, 12, 31⟩) true = .neu ∧
    urteilErsterInstanz2009 (some ⟨2010, 1, 1⟩) false = .neu ∧
    urteilErsterInstanz2009 none false = .neu := by
  decide

/-! ## Anträge und Verfahrenslagen nach dem Inkrafttreten -/

/-- Allgemeine Rechnung für ‚ist auf Verfahren anzuwenden, in denen X nach dem Inkrafttreten geschah‘: Geschah X am oder nach dem Inkrafttretenstag (‚nach Inkrafttreten‘ liest das Modell als: ab dem Tag des Inkrafttretens), gilt die neue Fassung (`neu`); davor sagt der Satz nichts (`nichtGeregelt`). -/
def neuNachInkraft (inkraft anknuepfung : Datum) : Anwendung :=
  if Datum.le inkraft anknuepfung then .neu else .nichtGeregelt

/-- § 514 Abs 5 Satz 6: Die §§ 194 bis 196 in der Fassung 52/2009 sind auch auf vor dem Inkrafttreten (1. Juni 2009) eingebrachte Anträge auf Fortführung anzuwenden, soweit die Oberstaatsanwaltschaft sie dem Oberlandesgericht noch nicht vorgelegt hat (`neu`); ein schon vorgelegter früherer Antrag: nichts geregelt; ein Antrag ab dem Inkrafttreten: neu.
    @key p514/abs5/satz6 -/
def fortfuehrungsantrag194bis196 (eingebrachtAm : Datum) (vorgelegtAmOlg : Bool) : Anwendung :=
  if Datum.lt eingebrachtAm beginnNovelle52_2009 then (if vorgelegtAmOlg then .nichtGeregelt else .neu)
  else .neu

/-- § 514 Abs 5 Satz 7: In diesen Fällen (früher eingebrachter, noch nicht vorgelegter Antrag) hat die Oberstaatsanwaltschaft sinngemäß nach § 195 Abs 3 in der neuen Fassung vorzugehen (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    @key p514/abs5/satz7 -/
def ostaVorgehenNachAbs195 (eingebrachtAm : Datum) (vorgelegtAmOlg : Bool) : Ausgang :=
  if Datum.lt eingebrachtAm beginnNovelle52_2009 && !vorgelegtAmOlg then .besteht else .nichtGeregelt

/-- Beispiele zu Abs 5 Satz 6 und 7. -/
theorem fortfuehrungsantrag_beispiele :
    fortfuehrungsantrag194bis196 ⟨2009, 5, 15⟩ false = .neu ∧
    fortfuehrungsantrag194bis196 ⟨2009, 5, 15⟩ true = .nichtGeregelt ∧
    fortfuehrungsantrag194bis196 ⟨2009, 6, 1⟩ true = .neu ∧
    ostaVorgehenNachAbs195 ⟨2009, 5, 15⟩ false = .besteht ∧
    ostaVorgehenNachAbs195 ⟨2009, 5, 15⟩ true = .nichtGeregelt ∧
    ostaVorgehenNachAbs195 ⟨2009, 6, 1⟩ false = .nichtGeregelt := by
  decide

/-- § 514 Abs 14 Satz 3: § 31 Abs 5 und 6 in der Fassung 111/2010 ist auf Verfahren anzuwenden, die nach dem Inkrafttreten (1. Jänner 2011) dem Gericht zur Entscheidung vorgelegt wurden.
    @key p514/abs14/satz3 -/
def vorlageAnGericht31 (vorgelegtAm : Datum) : Anwendung := neuNachInkraft beginnNovelle111_2010 vorgelegtAm

/-- § 514 Abs 14 Satz 4: § 196 Abs 2 in der Fassung 111/2010 ist auf Verfahren anzuwenden, in denen der Antrag auf Fortführung nach dem Inkrafttreten (1. Jänner 2011) bei der Staatsanwaltschaft eingebracht wurde.
    @key p514/abs14/satz4 -/
def fortfuehrungsantrag196Abs2 (eingebrachtAm : Datum) : Anwendung := neuNachInkraft beginnNovelle111_2010 eingebrachtAm

/-- Beispiele zu Abs 14 Satz 3 und 4 sowie zur allgemeinen Rechnung: Am Tag des Inkrafttretens schon neu, am Vortag nichts geregelt. -/
theorem abs14_beispiele :
    vorlageAnGericht31 ⟨2010, 12, 31⟩ = .nichtGeregelt ∧ vorlageAnGericht31 ⟨2011, 1, 1⟩ = .neu ∧
    fortfuehrungsantrag196Abs2 ⟨2010, 12, 31⟩ = .nichtGeregelt ∧ fortfuehrungsantrag196Abs2 ⟨2011, 1, 1⟩ = .neu := by
  decide

/-- § 514 Abs 35 Satz 2: §§ 212, 215 Abs 3 und 485 Abs 1 in der Fassung 121/2016 sind auf Verfahren anzuwenden, in denen nach dem Inkrafttreten (1. Jänner 2017) Anklage eingebracht wurde.
    @key p514/abs35/satz2 -/
def anklageNachInkraft2017 (anklageEingebrachtAm : Datum) : Anwendung := neuNachInkraft beginnNovelle121_2016 anklageEingebrachtAm

/-- § 514 Abs 35 Satz 3: § 37 Abs 3 in der Fassung 121/2016 ist auf Verfahren anzuwenden, in denen nach dem Inkrafttreten eine Anklage rechtswirksam wird, die eine Verfahrensverbindung nach dieser Bestimmung erfordert. Beides ist nötig: der Zeitpunkt und das Erfordernis der Verbindung.
    @key p514/abs35/satz3 -/
def verbindungNach37Abs3 (anklageRechtswirksamAm : Datum) (verbindungErforderlich : Bool) : Anwendung :=
  if verbindungErforderlich then neuNachInkraft beginnNovelle121_2016 anklageRechtswirksamAm else .nichtGeregelt

/-- Beispiele zu Abs 35 Satz 2 und 3. -/
theorem abs35_anklage_beispiele :
    anklageNachInkraft2017 ⟨2016, 12, 31⟩ = .nichtGeregelt ∧ anklageNachInkraft2017 ⟨2017, 1, 1⟩ = .neu ∧
    verbindungNach37Abs3 ⟨2017, 1, 1⟩ true = .neu ∧ verbindungNach37Abs3 ⟨2017, 1, 1⟩ false = .nichtGeregelt ∧
    verbindungNach37Abs3 ⟨2016, 12, 31⟩ true = .nichtGeregelt := by
  decide

/-! ## Fassungen mit Fortgeltung: Abs 33 Satz 2, Abs 35 Satz 4, Abs 50 Satz 2 -/

/-- Stichtag in Abs 33 Satz 2: Geschäftsverbindung vor dem 1. März 2015. -/
def stichtagGeschaeftsverbindung : Datum := ⟨2015, 3, 1⟩

/-- § 514 Abs 33 Satz 2: Für Auskünfte über eine vor dem 1. März 2015 bestehende Geschäftsverbindung mit einem Kredit- oder Finanzinstitut gelten weiterhin §§ 109 Z 3 lit a und 116 in der bis zum Ablauf des 30. September 2016 geltenden Fassung (`bisherig`). Die neue Fassung beginnt am 1. Oktober 2016 (Satz 1); davor gilt jedenfalls die bisherige. ‚Bestehende Geschäftsverbindung‘ liest das Modell als: Die Verbindung bestand schon vor dem 1. März 2015 (Beginn der Verbindung vor dem Stichtag).
    @key p514/abs33/satz2 -/
def bankauskunftFassung (auskunftAm geschaeftsverbindungBeginn : Datum) : Anwendung :=
  if Datum.lt auskunftAm beginnNovelle26_2016Okt then .bisherig
  else if Datum.lt geschaeftsverbindungBeginn stichtagGeschaeftsverbindung then .bisherig
  else .neu

/-- Beispiele zu Abs 33 Satz 2: Auskunft am 30. 9. 2016 bisherig; am 1. 10. 2016 über eine Verbindung seit 2014 bisherig, über eine seit dem 1. 3. 2015 neu. -/
theorem bankauskunft_beispiele :
    bankauskunftFassung ⟨2016, 9, 30⟩ ⟨2016, 1, 1⟩ = .bisherig ∧
    bankauskunftFassung ⟨2016, 10, 1⟩ ⟨2014, 6, 1⟩ = .bisherig ∧
    bankauskunftFassung ⟨2016, 10, 1⟩ ⟨2015, 2, 28⟩ = .bisherig ∧
    bankauskunftFassung ⟨2016, 10, 1⟩ ⟨2015, 3, 1⟩ = .neu ∧
    bankauskunftFassung ⟨2020, 1, 1⟩ ⟨2019, 1, 1⟩ = .neu := by
  decide

/-- Stichtag in Abs 35 Satz 4: 31. Dezember 2016. -/
def stichtag2016 : Datum := ⟨2016, 12, 31⟩

/-- Stichtag in Abs 50 Satz 2: 31. Dezember 2021. -/
def stichtag2021 : Datum := ⟨2021, 12, 31⟩

/-- § 514 Abs 35 Satz 4: §§ 199, 209a und 209b in der Fassung 121/2016 gelten für Verfahren, in denen die Offenbarung der Tatsachen nach dem 31. Dezember 2016 erfolgt ist (`neu`); für davor offenbarte Tatsachen gelten weiterhin die Fassungen 108/2010 (`bisherig`). Für § 209b siehe auch `fassung209b` (Abs 50 Satz 2).
    @key p514/abs35/satz4 -/
def fassung199Und209a (offenbarungAm : Datum) : Anwendung :=
  if Datum.lt stichtag2016 offenbarungAm then .neu else .bisherig

/-- Beispiele zu Abs 35 Satz 4: Offenbarung am 31. 12. 2016 bisherige Fassung (108/2010), am 1. 1. 2017 neue (121/2016). -/
theorem fassung199_beispiele :
    fassung199Und209a ⟨2016, 12, 31⟩ = .bisherig ∧ fassung199Und209a ⟨2017, 1, 1⟩ = .neu := by
  decide

/-- Die Fassungen von § 209b, auf die die Verfahren nach Abs 35 und Abs 50 treffen. -/
inductive Fassung209b where
  /-- Fassung 243/2021 (Abs 50 Satz 2, erster Halbsatz). -/
  | idF243_2021
  /-- Fassung 27/2018 (Abs 37 Z 5 und Abs 50 Satz 2, zweiter Halbsatz). -/
  | idF27_2018
  /-- Fassung 121/2016 (Abs 35 Satz 4). -/
  | idF121_2016
  /-- Fassung 108/2010 (Abs 35 Satz 4 zweiter Halbsatz). -/
  | idF108_2010
  /-- Abs 35 Satz 4 und Abs 50 Satz 2 führen zu verschiedenen Fassungen. -/
  | offen
  deriving DecidableEq, Repr

/-- Beginn der Fassung 27/2018 für § 209b Abs 1 (Abs 37 Z 5: 1. Juni 2018). -/
def beginn209b27_2018 : Datum := ⟨2018, 6, 1⟩

/-- § 514 Abs 35 Satz 4, Abs 37 Z 5 und Abs 50 Satz 2: Welche Fassung von § 209b am Anwendungstag gilt. Grundlage ist `fassung199Und209a` (Offenbarung). Ab dem 1. Juni 2018 ersetzt die Fassung 27/2018 die neue Fassung 121/2016 (Lesart: sie setzt sie fort). Ab dem 1. Jänner 2022 (Inkrafttreten der Fassung 243/2021) entscheidet Abs 50 Satz 2: Verständigung nach dem 31. Dezember 2021: 243/2021; sonst 27/2018 nach Offenbarung nach 2016. Für Offenbarung bis 2016 und Verständigung bis 2021 sagt Abs 35 Satz 4 ‚108/2010‘ und Abs 50 Satz 2 ‚27/2018‘: offen.
    @key p514/abs50/satz2 -/
def fassung209b (offenbarungAm verstaendigungEingelangtAm anwendungAm : Datum) : Fassung209b :=
  if Datum.le beginnNovelle243_2021 anwendungAm && Datum.lt stichtag2021 verstaendigungEingelangtAm then .idF243_2021
  else match fassung199Und209a offenbarungAm with
    | .neu => if Datum.lt anwendungAm beginn209b27_2018 then .idF121_2016 else .idF27_2018
    | _ => if Datum.lt anwendungAm beginnNovelle243_2021 then .idF108_2010 else .offen

/-- Beispiele: ab 2022 Verständigung nach 2021: 243/2021; sonst nach Offenbarung ab 2017: 27/2018; Offenbarung bis 2016 und Verständigung bis 2021: offen. Vor dem 1. Juni 2018 die Fassung 121/2016, zwischen 1. Juni 2018 und 2021 die Fassung 27/2018; alte Offenbarung vor 2022: 108/2010. -/
theorem fassung209b_beispiele :
    fassung209b ⟨2018, 1, 1⟩ ⟨2022, 1, 1⟩ ⟨2022, 1, 1⟩ = .idF243_2021 ∧
    fassung209b ⟨2015, 1, 1⟩ ⟨2022, 1, 1⟩ ⟨2023, 1, 1⟩ = .idF243_2021 ∧
    fassung209b ⟨2018, 1, 1⟩ ⟨2021, 12, 31⟩ ⟨2022, 6, 1⟩ = .idF27_2018 ∧
    fassung209b ⟨2017, 1, 1⟩ ⟨2021, 12, 31⟩ ⟨2022, 1, 1⟩ = .idF27_2018 ∧
    fassung209b ⟨2016, 12, 31⟩ ⟨2021, 12, 31⟩ ⟨2022, 1, 1⟩ = .offen ∧
    fassung209b ⟨2017, 1, 1⟩ ⟨2017, 2, 1⟩ ⟨2018, 5, 31⟩ = .idF121_2016 ∧
    fassung209b ⟨2017, 1, 1⟩ ⟨2017, 2, 1⟩ ⟨2018, 6, 1⟩ = .idF27_2018 ∧
    fassung209b ⟨2016, 12, 31⟩ ⟨2017, 2, 1⟩ ⟨2018, 5, 31⟩ = .idF108_2010 ∧
    fassung209b ⟨2016, 12, 31⟩ ⟨2021, 12, 31⟩ ⟨2021, 12, 31⟩ = .idF108_2010 := by
  decide

/-- Allsatz: Vor dem 1. Juni 2018 antworten `fassung209b` und `fassung199Und209a` gleich: neue Fassung heißt 121/2016, bisherige 108/2010. -/
theorem fassung209b_wie_fassung199 (o v t : Datum) (ht : Datum.lt t beginn209b27_2018 = true) :
    fassung209b o v t = (if fassung199Und209a o = .neu then .idF121_2016 else .idF108_2010) := by
  have h2 : Datum.le beginnNovelle243_2021 t = false :=
    Datum.le_eq_false_of_lt _ _ (by
      simp [Datum.lt, beginn209b27_2018, beginnNovelle243_2021] at ht ⊢
      rcases ht with h | ⟨h, _⟩
      · have := of_decide_eq_true h
        exact Or.inl (decide_eq_true (by omega))
      · exact Or.inl (decide_eq_true (by omega)))
  have h3 : Datum.lt t beginnNovelle243_2021 = true := by
    simp [Datum.lt, beginn209b27_2018, beginnNovelle243_2021] at ht ⊢
    rcases ht with h | ⟨h, _⟩
    · have := of_decide_eq_true h
      exact Or.inl (decide_eq_true (by omega))
    · exact Or.inl (decide_eq_true (by omega))
  unfold fassung209b fassung199Und209a
  by_cases ho : Datum.lt stichtag2016 o = true <;> simp [ho, h2, h3, ht]

end AustrianLawLean.StPO.UebergangNovellen
