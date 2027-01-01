import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WeinG.Meldungen

/-!
# Weingesetz-Formularverordnung: Begleitpapier, Anwendungsbereich, Fristen der Formblätter

Keine Rechtsauskunft. Siehe README.

Fassung: Weingesetz-Formularverordnung (Gesetzesnummer `20007648`), in Kraft seit 13. Jänner 2012 (RIS-Fassung vom
1. Jänner 2027): § 1 (`NOR40135560`), § 2 (`NOR40135561`), § 3 (`NOR40135562`), § 4 (`NOR40135563`), § 5 (`NOR40135564`),
§ 6 (`NOR40135565`), § 7 (`NOR40135566`), § 8 (`NOR40135567`), § 9 (`NOR40135568`), § 10 (`NOR40135569`), § 11 (`NOR40135570`).
Modelliert sind § 1 Abs 3, §§ 2 und 3, § 4 Abs 2 bis 4 und 8 und § 9.

Zitate (wörtlich aus dem RIS-Text):
* § 2 Abs 1 Z 1: „von einem Begleitpapier für die Beförderung von Erzeugnissen des Weinbaus, wenn die Beförderung im
  Bundesgebiet entweder beginnt oder endet;“ und Z 2: „von einer Transportbescheinigung, wenn die Beförderung im
  Bundesgebiet sowohl beginnt als auch endet.“
* § 2 Abs 2: „Weinbauerzeugnisse, die in Behältnissen mit einem Nennvolumen von 60 l oder weniger befördert werden“.
* § 1 Abs 3: „Betriebe, die eine Gesamtrebfläche von mindestens 500 m² bewirtschaften.“ und „in Behältnissen mit einem
  Nennvolumen von mindestens 60 Litern zukaufen oder aus zugekauften Trauben Wein erzeugen“.
* § 4 Abs 3: „Der inländische Empfänger hat innerhalb einer Woche ab Empfang des Weinbauerzeugnisses“ dem Bundeskellereiinspektor
  eine Kopie zu übermitteln.
* § 4 Abs 4: „mindestens drei Tage vor der Versendung“ den Bundeskellereiinspektor zu verständigen.
* § 4 Abs 8: „sind nach dem Ende des Kalenderjahres, in dem sie ausgegeben oder weitergeleitet worden sind, mindestens sieben
  Jahre aufzubewahren.“
* § 9: „mit Stichtag 30. November zu aktualisieren und bis zum 15. Dezember an diejenige Gemeinde abzugeben“.

Lesarten (nicht im Gesetz entschieden):
* **Zählweise der Wochenfrist:** „innerhalb einer Woche ab Empfang“ ist als Ende der Tag, der sieben Tage nach dem Empfang liegt
  (der Tag des Empfangs zählt nicht mit). Der Text sagt dazu nichts.
* **Verschiebung auf den nächsten Werktag:** Fällt das Ende auf einen Samstag, Sonntag oder gesetzlichen Feiertag, sagt der
  Text nicht, ob es auf den nächsten Werktag rückt. Das Ergebnis ist dann `offen`, nicht `verspaetet`. Die Werktage stehen im
  Modul `WeinG.Meldungen` (nur Samstag, Sonntag und gesetzliche Feiertage; Karfreitag und 24. Dezember zählen hier nicht).
* **Ausnahmen des Begleitpapiers:** § 2 Abs 4 (Dokumente nach der Verordnung (EWG) Nr. 2719/92 oder 3649/92) und Art. 25 lit. b
  der Verordnung (EG) Nr. 436/2009 sind Eingaben. Was der Transport dann braucht, sagt die Verordnung nicht; das Modell nennt
  es `nichtAnzuwenden`.
* **COVID-19 (2020):** Die Hemmung vom 22. März bis 30. April 2020 (COVID-19-VwBG, 1. COVID-19-JuBG) betrifft Fristen vor Behörden
  und Gerichten. Die Fristen dieser Verordnung sind Pflichten der Betriebe gegenüber der Behörde, keine Verfahrensfristen;
  sie werden nicht gehemmt (Lesart).
* **Transit:** Beginnt und endet die Beförderung nicht im Bundesgebiet, nennt § 2 Abs 1 kein Dokument. Das Ergebnis ist
  `nichtGeregelt`.
* **Wiederverkaufszweck (§ 1 Abs 3):** Das Modell liest den Zweck „zum Zweck des Wiederverkaufes“ für beide Fälle des
  Handelsbetriebs (Zukauf ab 60 Litern und Erzeugung aus zugekauften Trauben).

* **§ 4 Abs 2 „zum 31. Juli“:** Das kann der letzte Tag der Übermittlung oder der Stichtag der Unterlagen sein (so gebraucht
  § 6 die Worte „zum 31. Juli“ für die Bestandsmeldung, deren Frist § 29 Abs 2 Weingesetz 2009 erst am 15. August enden lässt).
  Bis 31. Juli ist eine Kopie rechtzeitig, danach ist das Ergebnis `offen`.
* **Eingang:** Maßgeblich ist der Tag, an dem die Unterlage bei der Behörde eingeht, nicht der Tag der Absendung (Lesart).
* **Datenblatt (§ 3):** Das Ende ist der rechnerische Endtag. Seine Verschiebung auf einen Werktag ist wie bei der Wochenfrist
  `offen` (Lesart); das Modell verschiebt es nicht still.
* **Beginn der Frist in § 4 Abs 5 und 6:** Die Woche beginnt mit der Ausfuhr bzw. Einfuhr (Lesart).
* **Jahr der Ausgabe (§ 4 Abs 8):** Eingabe ist das Jahr, auf das der Text abstellt (Ausgabe oder Weiterleitung).
* **Vorlauf (§ 4 Abs 4):** Fällt der Tag der Verständigung oder des Versands auf einen Samstag, Sonntag oder Feiertag,
  ändert der Text nichts. Das Modell rechnet kalendarisch ohne Verschiebung (Lesart, Gegenlesart: Werktagsregel).
* **Verfahrensfristen (§ 33 Abs 2 AVG):** Gilt für die Verordnung ein Verfahren vor einer Behörde, verschiebt das AVG ein
  Fristende auf den nächsten Werktag; dann wäre ein Eingang am Werktag rechtzeitig. Das Modell lässt das offen, weil die
  Geltung des AVG hier nicht geprüft ist.

## Unionsrecht (nicht modelliert)

§ 2 Abs 2 und 4 verweisen auf die Verordnung (EG) Nr. 436/2009. Diese ist durch Art. 55 der Delegierten Verordnung (EU) 2018/273
aufgehoben (CELLAR `32018R0273`, abgerufen 1. Jänner 2027). Deren Art. 9 Abs 1 regelt die Ausnahmen vom Begleitdokument neu; nach
lit. a ist etwa kein Begleitdokument erforderlich, wenn Weinbauerzeugnisse ohne Eigentümerwechsel zur Weinbereitung, Verarbeitung,
Lagerung oder Abfüllung vom Weinberg zur Weinbereitungsanlage befördert werden, höchstens 70 Straßenkilometer und nur in einem
Mitgliedstaat (oder genehmigt). Ob das Unionsrecht ein Dokument entfallen lässt oder anderes verlangt, ist nicht geprüft und
kommt als Wertung `unionsAusnahme` herein: Solange sie offen ist, ist das Dokument `offen`. Nur nach dem Wortlaut der
Formularverordnung feststeht, was nicht von ihr abhängt: ihre eigenen Ausnahmen (§ 2 Abs 2 und 4) und dass sie für Beförderungen
ohne Beginn und Ende im Inland kein Dokument nennt.

## Geltungsbeginn

Die Verordnung gilt in dieser Fassung seit 13. Jänner 2012. Für ein Datum davor geben die Funktionen, deren Name auf `Ausgang` endet, `offen` und
`aufbewahrungAm` `none` aus (die reinen Fristrechnungen prüfen die Geltung nicht); was vor 2012 galt (die Verordnung BGBl. II Nr. 512/2002), ist nicht modelliert.

## Rechtsprechung

Titelsuche im RIS (Vwgh, Lvwg, Vfgh; 31. 12. 2026): keine Entscheidung, die den Wortlaut dieser
Verordnung auslegt. Es gibt also keinen Rechtssatz zu den Formblättern.

## Befunde

* **Welches Dokument nötig ist, ist offen, solange das Unionsrecht nicht geprüft ist** (`unionsrecht_offen`). Die folgenden
  Regeln sagen, was die Formularverordnung verlangt, wenn das Unionsrecht keine Ausnahme vorsieht.
* **Nach § 2 Abs 1 verlangt nur eine Beförderung, die im Inland beginnt und endet, die Transportbescheinigung.** Daneben verlangt
  § 4 Abs 7 eine Transportbescheinigung bei jeder Änderung der Eigentumsverhältnisse, auch ohne Transport (nicht modelliert).
  Beginnt oder endet die Beförderung nur im Inland, ist es nach § 2 Abs 1 das Begleitpapier (`transportbescheinigung_nur_wenn_inland_beginnt_und_endet`).
* **Bei Behältnissen bis einschließlich 60 Liter verlangt § 2 Abs 2 das Geschäftspapier, bei mehr als 60 Litern das Begleitpapier oder die
  Transportbescheinigung** (`geschaeftspapier_bis_60_liter`). Die Grenze ist beidseitig scharf: 60 Liter und 61 Liter.
* **Die Aufbewahrung von sieben Jahren rechnet ab dem 1. Jänner nach dem Ausgabejahr** (`weingformularv_aufbewahrung_vor_jahrestag_nein`,
  `weingformularv_aufbewahrung_nach_jahrestag_ja`). Am Tag, an dem die sieben Jahre voll sind (1. Jänner des achten Jahres), ist das Ergebnis
  `ja` (Lesart: die sieben Jahre enden mit dem 31. Dezember).
* **Die Wochenfrist ist eine Frist mit Werktagsrand.** Ein Eingang nach dem Ende, aber vor dem nächsten Werktag, ist `offen`.

## Nicht modelliert

* § 1 Abs 1, 2 und 4 (Zuständigkeit, Betriebsadresse, Zustelladresse): keine Rechtsfolge, die zu rechnen ist.
* § 4 Abs 1 (Ausgabe durch Betriebe, die den Zuschlag erhalten, und die Daten des Betriebskatasters): kein Fristproblem.
* § 4 Abs 2 Satz 1 (Aufzeichnungen über die Weitergabe) und Abs 7 (Eigentumswechsel): Pflichten ohne eigene Zahl.
* § 3: die Voraussetzungen des Datenblatts (Beförderung durch den Traubenerzeuger oder für seine Rechnung durch einen Dritten,
  der nicht Empfänger ist; ab dem eigenen Weingarten; Anlage in der gleichen Weinbauzone) und dass es anstelle der
  Transportbescheinigung verwendet werden kann (`begleitdokument` kennt es nicht).
* § 5 und § 6: die Fristen zum 30. November und 31. Juli stehen in § 29 Weingesetz 2009, siehe `WeinG.Meldungen`. Nicht
  modelliert sind die Leermeldung ohne aktuelle Ernte (§ 5 Satz 2), die Leermeldung der Vollablieferer (§ 6 Satz 2) und der
  Entfall der gesonderten Bestandsmeldung bei Mitteilung am Stammdatenerhebungsblatt (§ 6 Satz 3).
* § 7 (Absichtsmeldung, Mostwäger-Bestätigung), § 8 (Antrag auf die staatliche Prüfnummer): Formblatt und Übermittlung, keine
  eigene Frist im Text.
* § 10 (Herausgabe der Formblätter) und § 11 (Inkrafttreten, Außerkrafttreten der Fassung 2002): Zuständigkeit und Übergang.
* Die Fassung vor dem 13. Jänner 2012.

Zuordnung der übrigen Stellen:

@nicht-modelliert 20007648/p1/abs1: Rechtsgrundlage der Mengenkontrolle und Formblätter: keine Rechtsfolge, die zu rechnen ist.
@nicht-modelliert 20007648/p1/abs2: Zuständige Stelle Bundeskellereiinspektion: Zuständigkeit ohne Zahl.
@nicht-modelliert 20007648/p2/abs3: Unterschrift als Form von Versender und Empfänger: keine Frist, keine Zahl, keine Rechtsfolge im Modell.
@nicht-modelliert 20007648/p1/abs4: Betriebsadresse und Zustelladresse: keine Frist, keine Zahl.
@nicht-modelliert 20007648/p4/abs1: Ausgabe der Formblätter durch vergebende Betriebe und Betriebskataster: keine Frist.
@nicht-modelliert 20007648/p4/abs2/satz1: Aufzeichnungen über die Weitergabe von Formblättern: keine Frist, keine Zahl.
@nicht-modelliert 20007648/p4/abs7: Transportbescheinigung bei Eigentumswechsel, auch ohne Transport: zusätzliche Pflicht, die `begleitdokument` nicht ausgibt.
@nicht-modelliert 20007648/p5: Erntemeldung samt Leermeldung (Satz 2); die Frist rechnet `WeinG.Meldungen` nach § 29 Weingesetz 2009, die Leermeldung nicht.
@nicht-modelliert 20007648/p6: Bestandsmeldung samt Leermeldung der Vollablieferer und Entfall bei Mitteilung am Stammdatenerhebungsblatt; die Frist rechnet `WeinG.Meldungen`, diese Sonderregeln nicht.
@nicht-modelliert 20007648/p7: Absichtsmeldung und Mostwäger-Bestätigung: Formblatt, keine Frist im Text.
@nicht-modelliert 20007648/p8: Antrag auf die staatliche Prüfnummer: Formblatt, keine Frist im Text.
@nicht-modelliert 20007648/p10: Herausgabe der Formblätter nach Anhörung: Zuständigkeit ohne Zahl.
@nicht-modelliert 20007648/p11: Inkrafttreten und Außerkrafttreten der Verordnung BGBl. II Nr. 512/2002: Übergang, nicht modelliert.
-/

namespace AustrianLawLean.WeinGFormularV.Formblaetter

open AustrianLawLean.Grundlagen

/-- Fassung der Verordnung: in Kraft seit 13. Jänner 2012 (RIS-Fassung vom 1. Jänner 2027). -/
def fassungBeginn : Datum := ⟨2012, 1, 13⟩

/-- Ausgang einer Frist nach dem Tag des Eingangs. -/
inductive Ausgang where
  /-- Der Eingang liegt bis zum Fristende. -/
  | rechtzeitig
  /-- Der Eingang liegt nach dem Fristende und nach dem nächsten Werktag. -/
  | verspaetet
  /-- Der Eingang liegt nach einem Fristende auf einem Nicht-Werktag und vor dem nächsten Werktag: die Verschiebung ist
      nicht geregelt (Lesart, siehe Kopf). -/
  | offen
  deriving DecidableEq, Repr

/-- Ausgang einer Frist mit Ende `ende`, bei Eingang am Tag `eingang`. Ohne Geltungsprüfung. -/
def fristAusgang (ende eingang : Datum) : Ausgang :=
  if Datum.le eingang ende then .rechtzeitig
  else if Datum.le eingang (WeinG.Meldungen.naechsterWerktag 6 ende) then .offen
  else .verspaetet

/-- Wie `fristAusgang`, aber nur für einen Eingang am oder nach dem Fassungsbeginn. Davor `offen`. -/
def fristAusgangAb (beginn ende eingang : Datum) : Ausgang :=
  if Datum.lt eingang beginn then .offen else fristAusgang ende eingang

/-! ## § 2: Welches Dokument begleitet den Transport -/

/-- Das Dokument, das einen Transport von Weinbauerzeugnissen begleitet (§ 2 Abs 1 und 2). -/
inductive Begleitdokument where
  /-- Begleitpapier (§ 2 Abs 1 Z 1): Beginn oder Ende der Beförderung im Bundesgebiet. -/
  | begleitpapier
  /-- Transportbescheinigung (§ 2 Abs 1 Z 2): Beginn und Ende im Bundesgebiet. -/
  | transportbescheinigung
  /-- Geschäftspapier (§ 2 Abs 2): Behältnisse mit 60 l oder weniger. -/
  | geschaeftspapier
  /-- Kein Dokument nach dieser Verordnung: eine Ausnahme (§ 2 Abs 2 mit Art. 25 lit. b, § 2 Abs 4). -/
  | nichtAnzuwenden
  /-- Beginn und Ende liegen beide nicht im Bundesgebiet: der Text nennt kein Dokument. -/
  | nichtGeregelt
  /-- Ob das Unionsrecht das Dokument entfallen lässt oder anders regelt, ist nicht geprüft. -/
  | offen
  deriving DecidableEq, Repr

/-- @key 20007648/p2/abs1
    @key 20007648/p2/abs2
    @key 20007648/p2/abs4
    Das Begleitdokument eines Transports mit `liter` Nennvolumen je Behältnis (§ 2 Abs 1 bis 4).
    `beginntImInland` und `endetImInland` sagen, ob die Beförderung im Bundesgebiet beginnt bzw. endet.
    `ausnahmeAbs4` ist der Fall des § 2 Abs 4 (Dokumente nach den EWG-Verordnungen über Steueraussetzung),
    `ausnahmeArt25b` der des Art. 25 lit. b der Verordnung (EG) Nr. 436/2009 (nur für Abs 2). `unionsAusnahme`: Nach dem heute
    geltenden Unionsrecht (Art. 9 Abs 1 Del. VO (EU) 2018/273) ist kein Begleitdokument erforderlich (`ja`), die
    Formularverordnung gilt unverändert (`nein`) oder das ist nicht geprüft (`offen`). -/
def begleitdokument (liter : Nat) (beginntImInland endetImInland ausnahmeAbs4 ausnahmeArt25b : Bool)
    (unionsAusnahme : Wertung.Wertung) : Begleitdokument :=
  let national : Begleitdokument :=
    if liter ≤ 60 then
      (if ausnahmeArt25b then .nichtAnzuwenden else .geschaeftspapier)
    else if ausnahmeAbs4 then .nichtAnzuwenden
    else if beginntImInland && endetImInland then .transportbescheinigung
    else if beginntImInland || endetImInland then .begleitpapier
    else .nichtGeregelt
  match national with
  | .nichtAnzuwenden => .nichtAnzuwenden
  | .nichtGeregelt => .nichtGeregelt
  | d =>
    match unionsAusnahme with
    | .ja => .nichtAnzuwenden
    | .nein => d
    | .offen => .offen

/-- **Satz (Transportbescheinigung):** Nach § 2 Abs 1 Z 2 (ohne § 4 Abs 7) ergibt sich eine Transportbescheinigung nur, wenn die Beförderung im Bundesgebiet
    sowohl beginnt als auch endet. -/
theorem transportbescheinigung_nur_wenn_inland_beginnt_und_endet (liter : Nat) (b e a4 a25 : Bool) (u : Wertung.Wertung)
    (h : begleitdokument liter b e a4 a25 u = .transportbescheinigung) : b = true ∧ e = true := by
  unfold begleitdokument at h
  by_cases hl : liter ≤ 60 <;> cases b <;> cases e <;> cases a4 <;> cases a25 <;> cases u <;> simp [hl] at h ⊢

/-- **Satz (bis 60 Liter):** Bei Behältnissen bis einschließlich 60 Liter ist ohne die Ausnahme des Art. 25 lit. b das Geschäftspapier
    das Dokument (§ 2 Abs 2); ausgewiesen, der Satz entfaltet nur die Definition. Ein Fall mit mehr als 60 Litern wird hier nicht beurteilt. -/
theorem geschaeftspapier_bis_60_liter (liter : Nat) (b e a4 : Bool) (h : liter ≤ 60) :
    begleitdokument liter b e a4 false .nein = .geschaeftspapier := by
  simp [begleitdokument, h]

/-- Beispiel (Grenze 60/61 Liter, Inlandsfahrt): 60 Liter ergeben das Geschäftspapier, 61 Liter die Transportbescheinigung. -/
example : begleitdokument 60 true true false false .nein = .geschaeftspapier ∧
    begleitdokument 61 true true false false .nein = .transportbescheinigung := by
  decide +kernel

/-- Beispiel (Ausfuhr und Durchfuhr): 61 Liter, nur Beginn im Inland, ergeben das Begleitpapier; ohne Inlandsbezug bleibt
    der Text stumm (`nichtGeregelt`). -/
example : begleitdokument 61 true false false false .nein = .begleitpapier ∧
    begleitdokument 61 false true false false .nein = .begleitpapier ∧
    begleitdokument 61 false false false false .offen = .nichtGeregelt ∧
    begleitdokument 61 true true true false .offen = .nichtAnzuwenden ∧
    begleitdokument 60 true true true true .offen = .nichtAnzuwenden := by
  decide +kernel

/-- Das Unionsrecht: Lässt es das Dokument entfallen, braucht es keines; ist es nicht geprüft, ist das Dokument offen. -/
theorem unionsrecht_offen :
    begleitdokument 100 true true false false .offen = .offen ∧ begleitdokument 60 true true false false .offen = .offen ∧
    begleitdokument 100 true false false false .ja = .nichtAnzuwenden := by decide +kernel

/-! ## § 1 Abs 3: Wer erfasst ist -/

/-- @key 20007648/p1/abs3/satz1
    Weinbaubetrieb oder Bewirtschafter von Weingärten (§ 1 Abs 3 erster Satz). Innerhalb des Bereichs eines Landesweinbaugesetzes
    zählt nur, wer dort Weinbaubetrieb oder Bewirtschafter im Sinn des Gesetzes ist; außerhalb dieses Bereichs zählt die Fläche: mindestens
    500 m² Gesamtrebfläche. -/
def erfasstWeinbau (imLandesweinbaugesetzBereich weinbaubetriebImSinnLWG : Bool) (rebflaecheM2 : Nat) : Bool :=
  if imLandesweinbaugesetzBereich then weinbaubetriebImSinnLWG else decide (500 ≤ rebflaecheM2)

/-- @key 20007648/p1/abs3/satz2
    Weinhandelsbetrieb (§ 1 Abs 3 zweiter Satz): Wein zum Wiederverkauf in Behältnissen ab 60 Litern zukaufen oder aus
    zugekauften Trauben Wein erzeugen. Lesart: der Wiederverkaufszweck gilt für beide Fälle. -/
def erfasstHandel (wiederverkauf zukaufAb60Liter ausZugekauftenTrauben : Bool) : Bool :=
  wiederverkauf && (zukaufAb60Liter || ausZugekauftenTrauben)

/-- Der Anwendungsbereich der Verordnung (§ 1 Abs 3): ein Weinbaubetrieb oder ein Weinhandelsbetrieb. -/
def imAnwendungsbereich (imLandesweinbaugesetzBereich weinbaubetriebImSinnLWG : Bool) (rebflaecheM2 : Nat)
    (wiederverkauf zukaufAb60Liter ausZugekauftenTrauben : Bool) : Bool :=
  erfasstWeinbau imLandesweinbaugesetzBereich weinbaubetriebImSinnLWG rebflaecheM2
    || erfasstHandel wiederverkauf zukaufAb60Liter ausZugekauftenTrauben

/-- Beispiel (500-m²-Grenze außerhalb eines Landesweinbaugesetzes): 499 m² sind nicht erfasst, 500 m² sind erfasst. -/
example : erfasstWeinbau false false 499 = false ∧ erfasstWeinbau false false 500 = true := by
  decide +kernel

/-- Beispiel (Handel): Ohne den Zweck des Wiederverkaufs ist der Handelsbetrieb nicht erfasst (Lesart, siehe Kopf). -/
example : erfasstHandel true false true = true ∧ erfasstHandel false true true = false := by
  decide +kernel

/-- Beispiel (Bereich eines Landesweinbaugesetzes): dort zählt die Fläche nicht, nur die Eigenschaft als Weinbaubetrieb.
    Ein Betrieb mit 10 m² ist erfasst, wenn er Weinbaubetrieb im Sinn des Gesetzes ist. -/
example : erfasstWeinbau true true 10 = true ∧ erfasstWeinbau true false 100000 = false := by
  decide +kernel

/-! ## § 3: Datenblatt für Traubentransporte -/

/-- @key 20007648/p3
    Ende der Frist für das Datenblatt (§ 3): „binnen einer Woche ab Montag derjenigen Woche, die dem Tag des Empfanges der Trauben/Maische folgt“.
    `wochentag` zählt ab Montag als 0; die Folgewoche beginnt am nächsten Montag nach dem Empfangstag. Vorausgesetzt ist ein Fall
    des § 3 (Beförderung durch den Traubenerzeuger oder auf seine Rechnung durch einen Dritten, der nicht Empfänger ist, ab dem
    eigenen Weingarten bis zur Anlage in der gleichen Weinbauzone); nur dann kann das Datenblatt anstelle der
    Transportbescheinigung verwendet werden. Diese Voraussetzungen sind keine Eingaben. -/
def traubenDatenblattEnde (empfang : Datum) : Datum :=
  Datum.plusTage (Datum.plusTage empfang (7 - empfang.wochentag)) 7

/-- Ausgang der Übermittlung des Datenblatts (§ 3) durch den Empfänger, bei Empfang am oder nach dem Fassungsbeginn. -/
def traubenDatenblattAusgang (empfang eingang : Datum) : Ausgang :=
  if Datum.lt empfang fassungBeginn then .offen else fristAusgang (traubenDatenblattEnde empfang) eingang

/-- Beispiel (§ 3, Eingang): Empfang am 1. Jänner 2027; am 11. Jänner rechtzeitig, am 12. Jänner verspätet. -/
example : traubenDatenblattAusgang ⟨2027, 1, 1⟩ ⟨2027, 1, 11⟩ = .rechtzeitig ∧
    traubenDatenblattAusgang ⟨2027, 1, 1⟩ ⟨2027, 1, 12⟩ = .verspaetet := by
  decide +kernel

/-- Beispiel (§ 3): Empfang am Freitag, 1. Jänner 2027: die Folgewoche beginnt am Montag, 4. Jänner, das Ende ist der
    11. Jänner 2027. -/
example : traubenDatenblattEnde ⟨2027, 1, 1⟩ = ⟨2027, 1, 11⟩ := by
  decide +kernel

/-! ## § 4 Abs 3, 4 und 8: Wochenfristen, Vorlauf, Aufbewahrung -/

/-- Ende einer Wochenfrist „innerhalb einer Woche ab …“ (§ 4 Abs 3, 5, 6): sieben Tage nach dem Ereignis (Lesart). -/
def wochenfristEnde (ereignis : Datum) : Datum := Datum.plusTage ereignis 7

/-- @key 20007648/p4/abs3
    @key 20007648/p4/abs4/satz2
    @key 20007648/p4/abs5
    @key 20007648/p4/abs6
    Ausgang der Wochenfrist des § 4 Abs 3 bis 6 (Kopie nach Empfang, Versendung, Ausfuhr und Einfuhr), bei Ereignis am oder nach dem Fassungsbeginn. -/
def wochenfristAusgang (ereignis eingang : Datum) : Ausgang :=
  if Datum.lt ereignis fassungBeginn then .offen else fristAusgang (wochenfristEnde ereignis) eingang

/-- **Satz (Wochenfrist über das Wochenende):** Endet die Wochenfrist an einem Samstag und kommt die Kopie am Montag danach,
    ist das Ergebnis `offen`, weil das Gesetz die Verschiebung nicht regelt. Am Dienstag danach ist es `verspaetet`. -/
theorem wochenfrist_samstag_ende_offen :
    wochenfristAusgang ⟨2027, 1, 2⟩ ⟨2027, 1, 11⟩ = .offen ∧
    wochenfristAusgang ⟨2027, 1, 2⟩ ⟨2027, 1, 12⟩ = .verspaetet := by
  decide +kernel

/-- Beispiel (Wochenfrist): Ereignis am 2. Jänner 2027 (Samstag), Frist bis 9. Jänner 2027; am 9. Jänner rechtzeitig. -/
example : wochenfristAusgang ⟨2027, 1, 2⟩ ⟨2027, 1, 9⟩ = .rechtzeitig := by
  decide +kernel

/-- @key 20007648/p4/abs4/satz1
    Vorlauf des § 4 Abs 4, nur bei Versendungen in andere Mitgliedstaaten: „mindestens drei Tage vor der Versendung“
    (Kalendertage, Lesart). -/
def vorlaufEingehalten (verstaendigung versand : Datum) : Bool :=
  Datum.le (Datum.plusTage verstaendigung 3) versand

/-- Beispiel (Vorlauf): Verständigung am 1. Jänner 2027 reicht für eine Versendung am 4. Jänner, nicht für eine am 3. Jänner. -/
example : vorlaufEingehalten ⟨2027, 1, 1⟩ ⟨2027, 1, 4⟩ = true ∧ vorlaufEingehalten ⟨2027, 1, 1⟩ ⟨2027, 1, 3⟩ = false := by
  decide +kernel

/-- Ende der Aufbewahrung nach § 4 Abs 8: die sieben Jahre beginnen mit dem 1. Jänner nach dem Ausgabejahr; der Tag, an dem
    sie voll sind, ist der 1. Jänner des achten Jahres danach (Lesart: der Jahrestag). -/
def aufbewahrungsJahrestag (ausgabe : Datum) : Datum :=
  Datum.plusJahre ⟨ausgabe.jahr + 1, 1, 1⟩ 7

/-- @key 20007648/p4/abs8
    Ob eine Vernichtung am Tag `vernichtung` nach § 4 Abs 8 mit der Aufbewahrungspflicht vereinbar ist.
    `nein`: vor dem Jahrestag. `ja`: ab dem Jahrestag, dem ersten Tag ohne Pflicht (Lesart, siehe Kopf). -/
def aufbewahrungStehtNichtEntgegen (ausgabe vernichtung : Datum) : Wertung.Wertung :=
  if Datum.lt vernichtung (aufbewahrungsJahrestag ausgabe) then .nein
  else .ja

/-- Wie `aufbewahrungStehtNichtEntgegen`, aber nur für Formblätter, deren Stichtag (Ausgabetag) am oder nach dem Fassungsbeginn liegt. -/
def aufbewahrungAm (stichtag vernichtung : Datum) : Option Wertung.Wertung :=
  if stichtag.gueltig && Datum.le fassungBeginn stichtag then some (aufbewahrungStehtNichtEntgegen stichtag vernichtung)
  else none

/-- **Satz (vor dem Jahrestag):** Eine Vernichtung vor dem Jahrestag verletzt § 4 Abs 8 (ausgewiesen: entfaltet die Definition). -/
theorem weingformularv_aufbewahrung_vor_jahrestag_nein (ausgabe vernichtung : Datum)
    (h : Datum.lt vernichtung (aufbewahrungsJahrestag ausgabe) = true) :
    aufbewahrungStehtNichtEntgegen ausgabe vernichtung = .nein := by
  simp [aufbewahrungStehtNichtEntgegen, h]

/-- **Satz (nach dem Jahrestag):** Eine Vernichtung nach dem Jahrestag steht § 4 Abs 8 nicht entgegen (ausgewiesen: entfaltet
    die Definition). -/
theorem weingformularv_aufbewahrung_nach_jahrestag_ja (ausgabe vernichtung : Datum)
    (h1 : Datum.lt vernichtung (aufbewahrungsJahrestag ausgabe) = false) :
    aufbewahrungStehtNichtEntgegen ausgabe vernichtung = .ja := by
  simp [aufbewahrungStehtNichtEntgegen, h1]

/-- Beispiel (Ausgabe 2027): der Jahrestag ist der 1. Jänner 2035. Am 31. Dezember 2034 vernichtet: `nein`; ab 1. Jänner 2035: `ja`. -/
example : aufbewahrungStehtNichtEntgegen ⟨2027, 6, 1⟩ ⟨2034, 12, 31⟩ = .nein ∧
    aufbewahrungStehtNichtEntgegen ⟨2027, 6, 1⟩ ⟨2035, 1, 1⟩ = .ja ∧
    aufbewahrungStehtNichtEntgegen ⟨2027, 6, 1⟩ ⟨2035, 1, 2⟩ = .ja := by
  decide +kernel

/-- Beispiel (Geltung): ein Formblatt vom 12. Jänner 2012 hat kein Ergebnis (`none`), eines vom 13. Jänner 2012 schon. -/
example : aufbewahrungAm ⟨2012, 1, 12⟩ ⟨2019, 1, 1⟩ = none ∧
    aufbewahrungAm ⟨2012, 1, 13⟩ ⟨2019, 1, 1⟩ = some .nein := by
  decide +kernel

/-! ## § 4 Abs 2 und § 9: Jahresfristen -/

/-- „zum 31. Juli“ (§ 4 Abs 2 Satz 2): letzter sicher rechtzeitiger Tag (Lesart, siehe Kopf). -/
def weitergabeKopieFrist (jahr : Nat) : Datum := ⟨jahr, 7, 31⟩

/-- @key 20007648/p4/abs2/satz2
    Jährliche Kopie des § 4 Abs 2 Satz 2 im Jahr `jahr` bei Eingang am Tag `eingang`. Vorausgesetzt ist, dass andere Personen oder
    Betriebe als die Ausgabebetriebe des Abs 1 nicht ausgefüllte Formblätter weitergegeben haben. Nach dem 31. Juli `offen`,
    weil „zum 31. Juli“ auch der Stichtag der Unterlagen sein kann. -/
def weitergabeKopieAusgang (jahr : Nat) (eingang : Datum) : Ausgang :=
  if jahr < fassungBeginn.jahr then .offen
  else if Datum.le eingang (weitergabeKopieFrist jahr) then .rechtzeitig else .offen

/-- Beispiel (§ 4 Abs 2): am 31. Juli 2027 rechtzeitig, am 2. August 2027 offen. -/
example : weitergabeKopieAusgang 2027 ⟨2027, 7, 31⟩ = .rechtzeitig ∧
    weitergabeKopieAusgang 2027 ⟨2027, 8, 2⟩ = .offen := by
  decide +kernel

/-- Stammdatenerhebungsblatt: bis zum 15. Dezember an die Gemeinde (§ 9). -/
def stammdatenFrist (jahr : Nat) : Datum := ⟨jahr, 12, 15⟩

/-- @key 20007648/p9
    Ausgang des Stammdatenerhebungsblatts im Jahr `jahr` bei Abgabe am Tag `eingang`. -/
def stammdatenAusgang (jahr : Nat) (eingang : Datum) : Ausgang :=
  if jahr < fassungBeginn.jahr then .offen else fristAusgang (stammdatenFrist jahr) eingang

/-- Beispiel (§ 9): am 15. Dezember 2027 (Mittwoch) rechtzeitig, am 16. Dezember 2027 verspätet. -/
example : stammdatenAusgang 2027 ⟨2027, 12, 15⟩ = .rechtzeitig ∧
    stammdatenAusgang 2027 ⟨2027, 12, 16⟩ = .verspaetet := by
  decide +kernel

/-! ## Grenzfälle (Mutationsprüfung)

Gleichwertige Überlebende: Suchweite 5 oder 7 statt 6 Tage beim nächsten Werktag (so viele freie Tage folgen nie aufeinander), Monat
oder Tag 0 im 1. Jänner und Tag 32 im 31. Juli (dazwischen liegt kein gültiges Datum).
-/

/-- Anwendungsbereich. -/
example : erfasstHandel true false false = false ∧
    erfasstHandel true true false = true ∧
    erfasstHandel true false true = true ∧
    imAnwendungsbereich false false 500 false false false = true ∧
    imAnwendungsbereich false false 499 false false false = false ∧
    imAnwendungsbereich true false 500 false false false = false ∧
    imAnwendungsbereich true true 0 false false false = true ∧
    imAnwendungsbereich false false 0 true true false = true ∧
    imAnwendungsbereich false false 0 false true false = false ∧
    imAnwendungsbereich false false 0 true false false = false ∧
    imAnwendungsbereich false false 0 true false true = true := by
  decide +kernel

/-- Beginn der Frist und Beginn der Fassung. -/
example : fristAusgangAb ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 6, 1⟩ = .rechtzeitig ∧
    fristAusgangAb ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 5, 31⟩ = .offen ∧
    fristAusgangAb ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 6, 15⟩ = .rechtzeitig ∧
    traubenDatenblattAusgang fassungBeginn fassungBeginn = .rechtzeitig ∧
    wochenfristAusgang fassungBeginn fassungBeginn = .rechtzeitig ∧
    wochenfristEnde ⟨2027, 3, 1⟩ = ⟨2027, 3, 8⟩ ∧
    weitergabeKopieAusgang 2012 ⟨2012, 7, 31⟩ = .rechtzeitig ∧
    stammdatenAusgang 2012 ⟨2012, 12, 14⟩ = .rechtzeitig := by
  decide +kernel

end AustrianLawLean.WeinGFormularV.Formblaetter
