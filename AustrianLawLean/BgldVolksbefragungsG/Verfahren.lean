import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Volksbefragungsgesetz: Antrag, Anordnung, Stimmberechtigung, Stimmzettel und Anfechtung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländisches Volksbefragungsgesetz (LGBl. Nr. 44/1981 ff., Gesetzesnummer 10000146), Gesamtfassung in Kraft am
31. Dezember 2026, Text aus dem nächtlichen Abruf vom 30. Dezember 2026 (Fleet-Index `volksrechte-2`).
Fassung: RIS, Gesetzesnummer 10000146, § 1 (`LBG40005555`), § 4 (`LBG40005557`), § 6 (`LBG40005559`), § 7 (`LBG40024233`), § 8 (`LBG40024234`), § 9 (`LBG40015816`) (ab 1. Jänner 2014),
§ 10 (`LBG40005563`), § 12 (`LBG40005565`), § 13 (`LBG40024236`), § 14 (`LBG40024237`), § 19 (`LBG40018509`) (ab 1. Jänner 2017),
§ 21 (`LBG40024239`), § 22 (`LBG40024240`). Dazu Art 67 des Bgld. L-VG für die Volksbefragung (Verweis, nicht hier modelliert).

Wortlaut (Auszug, geprüft gegen den Gesetzestext der Gesamtfassung):
* § 1 Abs 2: „Eine Volksbefragung ist anzuordnen, wenn dies mindestens 6 000 zum Landtag wahlberechtigte Bürgerinnen und Bürger verlangen.“
* § 4 Abs 1: „Mindestens 6 000 zum Landtag wahlberechtigte Bürgerinnen und Bürger können bei der Landesregierung die Durchführung einer
  Volksbefragung beantragen.“
* § 7 Abs 1: „Die Landesregierung hat innerhalb von zwei Wochen ab Rechtskraft der Entscheidung … durch Verordnung eine Volksbefragung
  anzuordnen …“
* § 7 Abs 2 lit a: „den Tag der Abstimmung, der ein Sonntag oder ein anderer öffentlicher Ruhetag sein muß“; lit e: „den Stichtag, der
  jedoch nicht vor dem Tag der Anordnung der Volksbefragung liegen darf“.
* § 7 Abs 3: „Die Durchführung einer Volksbefragung oder Volksabstimmung darf aber nicht auf einen Tag festgelegt werden, an dem eine
  Wahl in einen allgemeinen Vertretungskörper stattfindet.“
* § 8 Abs 1: „spätestens mit Ablauf des Tages der Volksbefragung das 16. Lebensjahr vollendet haben und das Wahlrecht zum Landtag besitzen.
  Ob diese Voraussetzungen zutreffen, ist, abgesehen vom Stimmberechtigungsalter, nach dem Stichtag (§ 7 Abs. 2 lit. e) zu beurteilen.“
* § 9 Abs 3: „Spätestens am einundzwanzigsten Tage nach der Kundmachung über die Anordnung … durch zehn Tage zur öffentlichen Einsicht
  aufzulegen.“
* § 10: „Am vierzehnten Tag vor dem Tag der Volksbefragung ist die … Kundmachung … zu verlautbaren.“
* § 14 Abs 1 Z 4: ungültig, wenn „die zur Abstimmung gelangte Frage sowohl mit „ja“ als auch mit „nein“ beantwortet wurde oder mehr als
  eine Entscheidungsmöglichkeit angezeichnet wurde“.
* § 19: „Innerhalb einer Woche vom Tag der Verlautbarung (§ 17) an können … Einspruch … erheben.“

## Geltungsbeginn

Gültig ist die Fassung vom 31. Dezember 2026. Die Bestimmungen § 9 Abs 3 und § 21 gelten in ihrer heutigen Fassung seit 1. Jänner 2014
beziehungsweise (§ 21) seit 23. Dezember 2021 (Fassung LGBl Nr 90/2021, Dokumentnummer `LBG40024239`); § 19 seit 1. Jänner 2017.
Frühere Volksbefragungen werden nicht nach dieser Fassung beurteilt; das Modell hat dafür keinen Stichtag.

Die Funktionen beurteilen Verfahren, die nach dem 31. Dezember 2026 beginnen. Fristen aus der Zeit der COVID-19-Maßnahmen (22. März bis 30. April 2020) kommen darin nicht vor; das Modell rechnet sie nicht.

## Zählweise (Annahmen)

* ‚Innerhalb von zwei Wochen ab Rechtskraft‘ (§ 7 Abs 1) und ‚innerhalb einer Woche vom Tag der Verlautbarung an‘ (§ 19): Lesart,
  der Ausgangstag zählt nicht mit, der letzte Tag liegt 14 beziehungsweise 7 Tage danach (wie § 32 Abs 2 AVG).
* „Am vierzehnten Tag vor dem Tag der Volksbefragung“ (§ 10): der Abstimmungstag ist genau 14 Tage nach der Kundmachung.
* Alter ‚das 16. Lebensjahr vollendet‘: vollendet ist es am Tag des 16. Geburtstags; ob ein Geburtstag, der auf den Tag der Abstimmung fällt, schon zählt, ist hier gezählt (Lesart). Fällt er auf den 29. Februar, rechnet das Modell
  mit der Klemmregel des Datumsbausteins (28. Februar). Das ist eine Lesart.

* Rückwärts gerechnete Fristen (ein Tag oder eine Anzahl Wochen vor einem Ereignis): der Text verschiebt ihr Ende nicht auf einen Werktag, und das Modell verschiebt nicht. 

## Rechtsprechung

Suche im RIS nach dem Titel „Burgenländisches Volksbefragungsgesetz“ (VwGH, LVwG, VfGH): kein Treffer. Es gibt deshalb keinen
Rechtssatz, den dieses Modul auslegt.

## Befunde

* Eine Volksbefragung auf Antrag braucht 6 000 wahlberechtigte Antragsteller (§ 4 Abs 1). Die Anordnung muss binnen zwei Wochen
  nach Rechtskraft der Entscheidung erfolgen (§ 7 Abs 1).
* Der Abstimmungstag ist ein Sonntag oder ein anderer öffentlicher Ruhetag und fällt nie auf einen Wahltag (§ 7 Abs 2 lit a,
  Abs 3). Ob ein Tag ein öffentlicher Ruhetag ist und ob eine Wahl stattfindet, sind Eingaben.
* Stimmberechtigt ist, wer am Abstimmungstag 16 ist und am Stichtag das Landtagswahlrecht hat (§ 8 Abs 1). Zwei verschiedene Zeitpunkte
  sind also zu prüfen, nicht einer.
* Eine Frage mit ja und nein gleichzeitig gekennzeichnet ist ungültig (§ 14 Abs 1 Z 4); eine Frage ohne Kennzeichnung ebenfalls (Z 3).

## Nicht modelliert

* § 1 Abs 1, 3, 4, § 2, § 2a, § 3, § 5, § 11, § 12, § 12a, § 15 bis § 18, § 20, § 22a, § 22b: Verfahren, Wahlbehörden, Kuverts,
  Stimmkarten und Stimmenzählung nach LTWO 1995 ohne eigene Frist oder Zahl, die dieses Modul rechnet.
* § 1 Abs 3 Z 2 (Ausschluss von Gemeindeangelegenheiten), § 6 Abs 2 und 3 (Abweisung, Verbesserung), § 14 Abs 1 Z 1, 2 und 5 (nichtamtlicher, beschädigter oder nicht eindeutiger Stimmzettel): nicht modelliert; die Gültigkeit einer Ja-Nein-Frage gibt nur Z 3 und Z 4 wieder.
* § 6 Abs 1 (Entscheidungsfrist von vier Wochen): ihr Beginn steht nicht im Gesetz; eine Rechnung wäre eine Erfindung.
* § 9 Abs 1, 2 und § 9 Abs 3 Auflagezeitraum von zehn Tagen: nur der Frist-Anfang ist modelliert.
* § 13 Abs 3 und 5, § 14 Abs 2 und 3 (mehrere Stimmzettel im Kuvert, leere Kuverts): nicht modelliert.
* § 21 (Strafen) und § 23 (Inkrafttreten einzelner Fassungen).

-/

-- Modultabelle: §§ 1, 4, 6 bis 10, 12 bis 14, 19, 21, 22 Burgenländisches Volksbefragungsgesetz | `beispiel_abstimmungstag_wahltag`, `beispiel_stimmberechtigt_zwei_zeitpunkte`

namespace AustrianLawLean.BgldVolksbefragungsG

open AustrianLawLean.Grundlagen

/-- § 4 Abs 1 und § 1 Abs 2: Mindestens 6 000 zum Landtag Wahlberechtigte müssen beantragen beziehungsweise verlangen. -/
def antragsMindestzahl : Nat := 6000

/-- § 4 Abs 1: Genügt die Zahl der Antragsteller. Die Zahl ist eine Tatsache aus den Antragslisten. -/
def antragZahlReicht (antragsteller : Nat) : Bool := decide (antragsMindestzahl ≤ antragsteller)

/-- § 7 Abs 1: Die Anordnung ist innerhalb von zwei Wochen ab Rechtskraft der Entscheidung zu erlassen. Lesart: der Tag der
    Rechtskraft zählt nicht mit. -/
def anordnungRechtzeitig (rechtskraft anordnung : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le rechtskraft anordnung && Grundlagen.Datum.le anordnung (rechtskraft.plusTage 14)

/-- § 7 Abs 2 lit a und Abs 3: Der Abstimmungstag ist ein Sonntag oder ein öffentlicher Ruhetag und kein Tag, an dem eine Wahl in einen
    allgemeinen Vertretungskörper stattfindet. Die Eingabe `feiertag` erfasst die Ruhetage außer dem Sonntag, `wahltag` den Wahltag. -/
def abstimmungstagZulaessig (abstimmung : Grundlagen.Datum) (feiertag wahltag : Bool) : Bool :=
  (decide (abstimmung.wochentag = 6) || feiertag) && !wahltag

/-- § 7 Abs 2 lit e: Der Stichtag liegt nicht vor der Anordnung. -/
def stichtagNachAnordnung (anordnung stichtag : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le anordnung stichtag

/-- § 9 Abs 3: Die Stimmliste liegt spätestens am 21. Tag nach der Kundmachung der Anordnung auf. -/
def stimmlisteRechtzeitig (kundmachung auflage : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le kundmachung auflage && Grundlagen.Datum.le auflage (kundmachung.plusTage 21)

/-- § 10: Die Kundmachung erfolgt genau am vierzehnten Tag vor dem Tag der Volksbefragung. -/
def kundmachungVierzehnTage (kundmachung abstimmung : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le (kundmachung.plusTage 14) abstimmung && Grundlagen.Datum.le abstimmung (kundmachung.plusTage 14)

/-- § 8 Abs 1: das 16. Lebensjahr ist am Abstimmungstag vollendet (der 16. Geburtstag zählt schon als vollendet). -/
def alterAmAbstimmungstag (geburt abstimmung : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le (geburt.plusJahre 16) abstimmung

/-- § 8 Abs 1: Stimmberechtigt ist, wer am Abstimmungstag 16 ist und am Stichtag das Landtagswahlrecht hat. Die Wahlrechts-Eingabe
    ist eine Tatsache zum Stichtag, das Alter eine zum Abstimmungstag. -/
def stimmberechtigt (alterErreicht wahlrechtAmStichtag : Bool) : Bool :=
  alterErreicht && wahlrechtAmStichtag

/-- § 14 Abs 1 Z 4: Die Frage ist gültig beantwortet, wenn genau eine der beiden Kennzeichnungen „ja“ oder „nein“ gesetzt ist. Sind
    beide gesetzt, ist die Stimme ungültig; ist keine gesetzt, ist die Frage unbeantwortet (Z 3). Beides ergibt kein Ergebnis. -/
def ergebnisEinerFrage (ja nein : Bool) : Option Bool :=
  match ja, nein with
  | true, false => some true
  | false, true => some false
  | _, _ => none

/-- § 19: Der Einspruch ist innerhalb einer Woche vom Tag der Verlautbarung an einzubringen. Lesart: der Verlautbarungstag zählt
    nicht mit, der letzte Tag ist der siebte danach. -/
def einspruchRechtzeitig (verlautbarung eingang : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le verlautbarung eingang && Grundlagen.Datum.le eingang (verlautbarung.plusTage 7)

/-! ## Sätze und Beispiele -/

/-- Ausgewiesen: Die Anordnung nach 14 Tagen ist noch rechtzeitig, am fünfzehnten Tag nicht mehr. -/
theorem beispiel_anordnung_zwei_wochen :
    anordnungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 15⟩ = true ∧
    anordnungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 16⟩ = false := by
  decide

/-- Der 14. Februar 2027 ist ein Sonntag, der 15. ein Montag. Ein Montag ist ohne Ruhetag kein zulässiger Abstimmungstag. -/
theorem beispiel_abstimmungstag_wahltag :
    abstimmungstagZulaessig ⟨2027, 2, 14⟩ false true = false ∧
    abstimmungstagZulaessig ⟨2027, 2, 14⟩ false false = true := by
  decide

theorem beispiel_abstimmungstag_sonntag :
    abstimmungstagZulaessig ⟨2027, 2, 14⟩ false false = true ∧
    abstimmungstagZulaessig ⟨2027, 2, 15⟩ false false = false ∧
    abstimmungstagZulaessig ⟨2027, 2, 15⟩ true false = true := by
  decide

/-- Der Stichtag am Tag der Anordnung ist zulässig; einer vor der Anordnung nicht. -/
theorem beispiel_stichtag_nicht_vor_anordnung :
    stichtagNachAnordnung ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ = true ∧
    stichtagNachAnordnung ⟨2027, 2, 1⟩ ⟨2027, 1, 31⟩ = false := by
  decide

/-- Die Stimmliste ist am 21. Tag nach der Kundmachung aufzulegen, am 22. Tag nicht mehr. -/
theorem beispiel_stimmliste_einundzwanzig :
    stimmlisteRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 22⟩ = true ∧
    stimmlisteRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 23⟩ = false := by
  decide

/-- Kundmachung genau 14 Tage vor dem Abstimmungstag. -/
theorem beispiel_kundmachung_vierzehn_tage :
    kundmachungVierzehnTage ⟨2027, 2, 1⟩ ⟨2027, 2, 15⟩ = true ∧
    kundmachungVierzehnTage ⟨2027, 2, 1⟩ ⟨2027, 2, 14⟩ = false := by
  decide

/-- Nicht-Leerheit der Altersregel mit Schaltjahr: Wer am 25. April 2011 geboren ist, ist am 25. April 2027 sechzehn, am Tag
    davor nicht. -/
theorem beispiel_alter_sechzehn :
    alterAmAbstimmungstag ⟨2011, 4, 25⟩ ⟨2027, 4, 25⟩ = true ∧
    alterAmAbstimmungstag ⟨2011, 4, 25⟩ ⟨2027, 4, 24⟩ = false := by
  decide

/-- Stimmberechtigung: Alter am Abstimmungstag und Wahlrecht am Stichtag werden getrennt geprüft; fehlt eines, ist niemand
    stimmberechtigt. -/
theorem beispiel_stimmberechtigt_zwei_zeitpunkte :
    stimmberechtigt true true = true ∧
    stimmberechtigt true false = false ∧
    stimmberechtigt false true = false := by
  decide

/-- Eine Frage mit beiden Kennzeichnungen ergibt kein Ergebnis, auch nicht „nein“. -/
theorem beispiel_ja_und_nein :
    ergebnisEinerFrage true false = some true ∧
    ergebnisEinerFrage false true = some false ∧
    ergebnisEinerFrage true true = none ∧
    ergebnisEinerFrage false false = none := by
  decide

/-- Einspruch: am siebten Tag nach der Verlautbarung noch rechtzeitig, am achten nicht. -/
theorem beispiel_einspruch_eine_woche_bgld_vbef :
    einspruchRechtzeitig ⟨2027, 2, 14⟩ ⟨2027, 2, 21⟩ = true ∧
    einspruchRechtzeitig ⟨2027, 2, 14⟩ ⟨2027, 2, 22⟩ = false := by
  decide

end AustrianLawLean.BgldVolksbefragungsG
