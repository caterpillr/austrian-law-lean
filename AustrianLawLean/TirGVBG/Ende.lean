import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.GemVBG.Endtermin
import AustrianLawLean.TirGVBG.Dienstverhaeltnis
import AustrianLawLean.TirGVBG.Entgeltfortzahlung

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Ende des Dienstverhältnisses (§§ 81, 93, 94, 95 Abs 2, 151)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung vom
25. Dezember 2026. Gilt für Gemeinden außer der Stadt Innsbruck und für Gemeindeverbände. Das Dienstverhältnis von
pädagogischen Fachkräften, Assistenzkräften und Freizeitpädagogen hat beim Urlaub Abweichungen, die hier nicht modelliert sind.

**§ 81 G-VBG (LTI40047856, in Kraft seit 1. August 2022).** Abs 1: Ersatzleistung für das laufende Jahr „der der Dauer der
Dienstzeit in diesem Kalenderjahr im Verhältnis zum gesamten Kalenderjahr entspricht. Bereits verbrauchter Erholungsurlaub
dieses Kalenderjahres ist auf das aliquote Urlaubsausmaß anzurechnen.“ Abs 3: „Eine Ersatzleistung gebührt nicht, wenn der
Vertragsbedienstete in ein öffentlich-rechtliches Dienstverhältnis zu einer Gemeinde bzw. zu einem Gemeindeverband übernommen
wird.“ Abs 4: Zu viel Verbrauchtes ist nicht zurückzuzahlen, außer der Vertragsbedienstete „tritt ohne wichtigen Grund
vorzeitig aus“ oder „wird aus seinem Verschulden entlassen.“ Abs 5: Ersatz auch für Urlaub aus Vorjahren; „Für bereits
verfallenen Erholungsurlaub gebührt keine Ersatzleistung.“ Abs 8: Beim Tod gebührt die Ersatzleistung den Erben.

**Frühere Fassung (LTI40046316, bis 31. Juli 2022):** Abs 3 schloss auch den Austritt „ohne wichtigen Grund“ aus.

**§ 93 G-VBG (LTI40032280).** Abs 2: Während der Probezeit kann jeder Vertragsteil jederzeit auflösen. Abs 3: „Eine entgegen
den Bestimmungen des § 94 ausgesprochene Kündigung ist rechtsunwirksam. Eine entgegen den Bestimmungen des § 96 ausgesprochene
Entlassung gilt als Kündigung, wenn der angeführte Auflösungsgrund einen Kündigungsgrund im Sinn des § 94 Abs. 2 bildet. Liegt
auch kein Kündigungsgrund vor, so ist die Entlassung rechtsunwirksam.“

**Sonderverträge:** Vertraglich Abweichendes (§ 101; für Altverträge günstigere Regelungen nach § 157 Abs 2) geht vor und ist
nicht modelliert.

**§ 96 Abs 3 G-VBG (LTI40055649)** siehe unten unter Spannungen.

**§ 94 Abs 2 lit g bis i G-VBG (LTI40049691, in Kraft seit 18. November 2023; ebenso LTI40049117 davor).** lit g: Änderung des
Arbeitsumfanges, der Organisation des Dienstes oder der Arbeitsbedingungen, wenn eine Weiterverwendung nicht möglich ist, „es sei denn, dass das Dienstverhältnis
des Vertragsbediensteten durch die Kündigung in einem Zeitpunkt enden würde, in dem er das 50. Lebensjahr vollendet und das
Dienstverhältnis bereits zehn Jahre gedauert hat“.

**§ 95 Abs 2 G-VBG (LTI40032282).** Die Frist hat, „wenn sie nach Wochen bemessen ist, mit dem Ablauf einer Woche, wenn sie
nach Monaten bemessen ist, mit dem Ablauf eines Kalendermonats zu enden.“

**§ 151 G-VBG (LTI40053723, in Kraft seit 1. Jänner 2026).** Abs 1: Abfertigung nach den Abs 3 bis 11 und 14 für Verhältnisse,
die „vor dem 1. Juli 2003 begonnen“ haben (für spätere gilt das BMSVG, § 98). Abs 2: keine Abfertigung bei Zeitablauf
(außer Vertretung), Kündigung durch den Dienstgeber nach § 94 Abs 2 lit a, c oder f, Eigenkündigung, verschuldeter Entlassung,
Ende nach § 96 Abs 3 oder 4, Austritt ohne wichtigen Grund, einvernehmlicher Auflösung ohne Vereinbarung oder Übernahme in ein
öffentlich-rechtliches Verhältnis (§ 93 Abs 1 lit c). Abs 3: trotz Eigenkündigung „innerhalb von sechs Monaten“ nach
Eheschließung, Geburt, Annahme oder Pflegeübernahme (Kind unter zwei Jahren), „spätestens drei Monate vor dem Ablauf eines
Karenzurlaubes“ oder während einer Teilzeit nach MSchG, TirMSchG oder EKUG. Abs 4: nicht, wenn „im Zeitpunkt des Ausscheidens
ein weiteres Dienstverhältnis zu einer inländischen Gebietskörperschaft besteht.“ Abs 5: auch bei Kündigung oder einvernehmlicher
Auflösung, wenn das Verhältnis „mindestens drei Jahre ununterbrochen gedauert hat“ und das 65. (Männer) bzw. 60. (Frauen)
Lebensjahr vollendet ist (lit a), oder wegen der „Inanspruchnahme einer Pension aus einer gesetzlichen Pensionsversicherung durch
den Vertragsbediensteten“ (lit b). **§ 7 (LTI40053702):** Für eingetragene Partner gelten § 151 Abs 3 (außer lit b Z 2) und Abs 4 bis 11
sinngemäß; die Begründung der Partnerschaft steht also der Eheschließung gleich. Abs 6: „3 Jahren das Zweifache,
5 Jahren das Dreifache, 10 Jahren das Vierfache, 15 Jahren das Sechsfache, 20 Jahren das Neunfache, 25 Jahren das Zwölffache“.
Abs 12: Beim Tod statt der Abfertigung ein Sterbekostenbeitrag, „Dieser beträgt die Hälfte der Abfertigung.“

## Geltungsbeginn

Die Funktionen nehmen das Ende des Dienstverhältnisses bzw. den Zugang als `stichtag`: § 151 ab dem 1. Jänner 2026 (die
Vorgängerbestimmung wurde nicht gelesen), § 81 ab dem 1. Jänner 2022 (frühere Fassungen nicht gelesen). § 93 Abs 3, § 94
Abs 2 lit g bis i und § 95 Abs 2 haben keinen `stichtag`: Die gelesenen Fassungen (seit 2012 bzw. 2023) stimmen in diesen
Teilen überein.

## Lesarten

* **Dauer in vollen Monaten:** „3 Jahre“ sind 36 volle Monate; Zurechnung früherer Zeiten (§ 70 Abs 9, § 151 Abs 11) ist Teil
  der Eingabe.
* **Unter drei Jahren:** Abs 6 nennt keine Höhe; das Modell gibt für die Abfertigung dem Grunde nach `nein`.
* **§ 95 Abs 2, Wochenfrist:** „mit dem Ablauf einer Woche“ kann das Ende der Frist selbst oder das Ende der Kalenderwoche
  meinen; die Funktion gibt beide Tage.
* **§ 151 Abs 5:** Abs 5 steht „abweichend vom Abs. 2“. Ob er auch eine Kündigung durch den Dienstgeber nach § 94 Abs 2
  lit a, c oder f überwindet (lit b nennt nur die Pension „durch den Vertragsbediensteten“) und ob lit a (Alter) eine
  einvernehmliche Auflösung ohne Vereinbarung überwindet (Abs 2 lit g nennt nur Abs 5 lit b), ist offen; das Modell gibt
  `offen`.
* **§ 151 Abs 3, sechs Monate:** Der Text ordnet nicht an, ob ein Ende an einem freien Tag rückt. Wie im Modul
  `TirHPG.Hilfeleistung` ist zwischen dem rechnerischen und dem nach § 903 ABGB verschobenen Ende `offen`; `Grundlagen`
  rechnet den Rahmen.
* **§ 94 Abs 2 lit g, Alter 50:** Vollendet ist das 50. Lebensjahr ab dem Tag vor dem 50. Geburtstag.

## Spannungen

### Ersatzleistung beim Austritt ohne wichtigen Grund vor August 2022
**Art:** Unionsrecht

**Wortlaut:** § 81 Abs 3 G-VBG in der Fassung LTI40046316: „Eine Ersatzleistung gebührt nicht, wenn der Vertragsbedienstete
a) ohne wichtigen Grund vorzeitig austritt oder b) in ein öffentlich-rechtliches Dienstverhältnis zu einer Gemeinde bzw. zu
einem Gemeindeverband übernommen wird.“

**Rechtsprechung:** EuGH 25. November 2021, C-233/20 (job-medium), ECLI:EU:C:2021:960: Art. 7 RL 2003/88 und Art. 31 Abs 2 der
Charta stehen dem Verlust der Urlaubsersatzleistung für das laufende letzte Arbeitsjahr entgegen, wenn der Arbeitnehmer ohne
wichtigen Grund vorzeitig austritt. Die Übertragung auf § 81 Abs 3 alt und auf Vorjahre ist **Anwendung**.

**Modell:** Vor dem 1. August 2022 gibt `ersatzJahr` für diesen Austritt `unionsrechtOffen`; danach den Anteil.

### Erlöschen der Ansprüche beim Amtsverlust
**Art:** Unionsrecht

**Wortlaut:** § 96 Abs 3 G-VBG: „Ansprüche des Vertragsbediensteten, die mit der Beendigung des Dienstverhältnisses entstehen,
gelten als erloschen.“ (Abs 4: ebenso beim Verlust der Staatsbürgerschaft oder des Zugangs zum Arbeitsmarkt.)

**Rechtsprechung:** EuGH C-233/20 (job-medium), ECLI:EU:C:2021:960, zum Verlust der Urlaubsersatzleistung; die Übertragung auf
§ 96 ist **Anwendung**.

**Modell:** `ersatzJahr` und `ersatzVorjahr` geben für `.verlust` `unionsrechtOffen` bzw. `offen`.

## Rechtsprechung

Abfrage (RIS, 25. 12. 2026), Entscheidungstexte der Justiz zu ‚G-VBG 2012‘ und ‚Gemeinde-Vertragsbedienstetengesetz 2012‘.
OGH 23. März 2023, 9 ObA 5/23k (ECLI:AT:OGH0002:2023:009OBA00005.23K.0323.000), zu § 81: Eine Assistenzkraft mit Ferien bekam
bei Ausscheiden im Laufe des Jahres keine zusätzliche Ersatzleistung für die Ferienzeit; die Entscheidung sieht darin keinen
Verstoß gegen Art. 31 Abs 2 GRC und Art. 7 der Richtlinie. OGH 27. Mai 2020, 8 ObA 29/20b (ECLI:AT:OGH0002:2020:008OBA00029.20B.0527.000), zu § 93 Abs 3: Die Kündigung eines
befristeten Dienstverhältnisses war unwirksam, weil § 94 eine solche nicht vorsieht. OGH 27. Jänner 2022, 9 ObA 138/21s
(ECLI:AT:OGH0002:2022:009OBA00138.21S.0127.000), zur Vorgängerregel § 124 Abs 9: In das abfertigungswirksame Monatsentgelt zählen
die in § 37 ausdrücklich zuzuzählenden Zulagen (Verwaltungsdienst-, Ergänzungs-, besondere, Pflegedienst-,
Funktions-Ausbildungs-, Leistungs- und Dienstzulage; die Kinderzulage gesondert, die Teuerungszulage nicht genannt), nicht aber
Nebengebühren wie die Erschwerniszulage. Die Übertragung auf § 151 Abs 6 ist **Anwendung**.
Zu § 94 Abs 2 lit g bis i nichts gefunden.

## Befunde

* **Austritt ohne wichtigen Grund (`tir_austritt_grenze`):** Seit August 2022 gibt es auch dann die anteilige Ersatzleistung.

## Nicht modelliert

* § 81 Abs 2 (Bemessungsgrundlage aus Monatsentgelt, Sonderzahlungen und Zulagen: Eingabe), Abs 6 und 7 (Beschäftigungsausmaß
  bei Teilzeit).
* § 93 Abs 1 (Aufzählung der Arten), § 94 Abs 1 (siehe `TirGVBG.Dienstverhaeltnis`) und Abs 2 lit a bis f (Gründe: Wertungen).
* § 96 (Entlassung und Austritt), § 97 (Ausbildungskostenersatz), § 98 (Verweis auf das BMSVG), § 99 (Sterbegeld), § 100
  (Zeugnis).
* § 151 Abs 4 Satz 1 bis 4 (nur einmal je Eheschließung oder Kind, Vorrang zwischen Ehegatten und Eltern: Eingabe
  `abs4Gesperrt`), Abs 7 bis 10 (Berechnungsgrundlage), Abs 11
  (Zurechnung), Abs 14.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 81, 93 Abs 3, 94 Abs 2 lit g bis i, 95 Abs 2, 151 G-VBG 2012 (Tirol) | `tir_vielfaches_grenzen`, `tir_austritt_grenze`, `tir_abfertigung_ausschluss`

namespace AustrianLawLean.TirGVBG.Ende

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-- Erster Tag des § 151 in der gelesenen Fassung. -/
def beginn151 : Datum := ⟨2026, 1, 1⟩

/-- Art der Beendigung nach § 93 Abs 1, mit den Merkmalen, die § 151 braucht. -/
inductive Beendigung where
  /-- Befristetes Dienstverhältnis endet durch Zeitablauf; `vertretung`: zu Vertretungszwecken eingegangen. -/
  | zeitablauf (vertretung : Bool)
  /-- Kündigung durch den Dienstgeber; `litACF`: aus einem Grund nach § 94 Abs 2 lit a, c oder f. -/
  | kuendigungDienstgeber (litACF : Bool)
  /-- Kündigung durch die oder den Vertragsbediensteten. -/
  | kuendigungDienstnehmer
  /-- Entlassung; `verschuldet`. Gilt eine unberechtigte Entlassung nach § 93 Abs 3 als Kündigung, ist hier
  `kuendigungDienstgeber` einzugeben (siehe `entlassungsfolge`). -/
  | entlassung (verschuldet : Bool)
  /-- Ende nach § 96 Abs 3 oder 4 (Amtsverlust, Staatsbürgerschaft, Zugang zum Arbeitsmarkt). -/
  | verlust
  /-- Vorzeitiger Austritt; `wichtigerGrund`. -/
  | austritt (wichtigerGrund : Bool)
  /-- Einvernehmliche Auflösung; `abfertigungVereinbart`. -/
  | einvernehmlich (abfertigungVereinbart : Bool)
  /-- Übernahme in ein öffentlich-rechtliches Dienstverhältnis (§ 93 Abs 1 lit c). -/
  | uebernahme
  /-- Ende nach § 70 Abs 8 (lange Dienstverhinderung). -/
  | verhinderung
  /-- Tod. -/
  | tod
  deriving DecidableEq, Repr

/-- § 151 Abs 3 lit a und b: Kündigung innerhalb von sechs Monaten nach dem Ereignis (Eheschließung, Geburt, Annahme,
Übernahme in Pflege). Bis zum rechnerischen letzten Tag `ja`, danach bis zum nach § 903 ABGB verschobenen Ende `offen` (der
Text ordnet keine Verschiebung an; wie im THPG-Modul), dann `nein`. Ein Kündigungstag vor dem Ereignis ist `nein`; ein Ereignis
vor 2000 rechnet das Modell nicht (`offen`). -/
def innerhalbSechsMonate (ereignis kuendigung : Datum) : Wertung :=
  if Datum.lt ereignis ⟨2000, 1, 1⟩ then .offen
  else if Datum.lt kuendigung ereignis then .nein
  else inFristVerschiebungOffen (argKalender .offen) (Datum.plusMonate ereignis 6) kuendigung

/-- § 151 Abs 3 lit c: Kündigung spätestens drei Monate vor dem Ablauf des Karenzurlaubes (`karenzEnde`: letzter Tag). Liegen
die drei Monate genau einen Tag über dem Ende, ist die Zählweise offen; ebenso am ersten Werktag nach freien Tagen, wenn an
diesen noch rechtzeitig gewesen wäre. -/
def rechtzeitigVorKarenzEnde (kuendigung karenzEnde : Datum) : Wertung :=
  let e := Datum.plusMonate kuendigung 3
  if Datum.le e karenzEnde then .ja
  else if e = Datum.folgetag karenzEnde then .offen
  else if Entgeltfortzahlung.freierTagDavorRechtzeitig kuendigung karenzEnde then .offen
  else .nein

/-- § 151 Abs 5 lit a: mindestens drei Jahre (36 Monate) ununterbrochen und Alter erreicht (`altersgrenze`: Männer 65, Frauen
60 vollendet). -/
def abs5a (dienstMonate : Nat) (altersgrenze : Bool) : Bool := decide (36 ≤ dienstMonate) && altersgrenze

/-- § 151 Abs 2 bis 5: Besteht der Anspruch auf Abfertigung dem Grunde nach? `sonder`: ein Tatbestand des Abs 3 ist erfüllt
(Eheschließung oder eingetragene Partnerschaft, Geburt, Annahme, Karenz, Teilzeit); `abs4Gesperrt`: für diesen Anlass schließt
Abs 4 die Abfertigung aus (aus Anlass der Eheschließung oder desselben Kindes schon in Anspruch genommen, oder der Anspruch des
anderen Ehegatten oder Elternteils geht vor; Wertung, wirkt nur beim Weg des Abs 3); `weiteresDienstverhaeltnis`: nach Abs 4 ein
weiteres Verhältnis zu einer inländischen Gebietskörperschaft; `alter`: `abs5a`; `pension`: Inanspruchnahme einer Pension aus
der gesetzlichen Pensionsversicherung (Abs 5 lit b). `dienstMonate` ist die (nach Abs 11 zugerechnete) Dauer. Offen, wo der
Wortlaut zwei Lesarten lässt (siehe Lesarten). `none` vor dem Geltungsbeginn, bei Beginn ab dem 1. Juli 2003 (BMSVG) und beim
Tod (Sterbekostenbeitrag). -/
def abfertigungDemGrunde (stichtag beginn : Datum) (dienstMonate : Nat) (b : Beendigung) (sonder : Wertung)
    (abs4Gesperrt : Wertung) (weiteresDienstverhaeltnis alter pension : Bool) : Option Wertung :=
  if Datum.lt stichtag beginn151 then none
  else if Datum.le ⟨2003, 7, 1⟩ beginn then none
  else if b = .tod then none
  else if dienstMonate < 36 then some .nein
  else match b with
    | .tod => none
    | .zeitablauf vertretung => some (if vertretung then .ja else .nein)
    | .kuendigungDienstgeber litACF => some (if !litACF then .ja else if alter || pension then .offen else .nein)
    | .kuendigungDienstnehmer =>
      some (if alter || pension then .ja else if weiteresDienstverhaeltnis then .nein
        else Wertung.und sonder (Wertung.nicht abs4Gesperrt))
    | .entlassung v => some (if v then .nein else .ja)
    | .verlust => some .nein
    | .austritt g => some (if g then .ja else .nein)
    | .einvernehmlich v => some (if v || pension then .ja else if alter then .offen else .nein)
    | .uebernahme => some .nein
    | .verhinderung => some .ja

/-- **Alle Beendigungsarten** am ersten Tag der Geltung mit 36 Monaten (§ 151 Abs 2, 3 und 5), dazu die Grenzen bei 35 Monaten
und am Tag davor. -/
theorem tir_abfertigung_gruende :
    (let f := fun b => abfertigungDemGrunde ⟨2026, 1, 1⟩ ⟨2000, 1, 1⟩ 36 b .ja .nein false false false
     f (.zeitablauf true) = some .ja ∧ f (.zeitablauf false) = some .nein ∧ f (.entlassung true) = some .nein ∧
     f (.entlassung false) = some .ja ∧ f .verlust = some .nein ∧ f (.austritt true) = some .ja ∧
     f (.austritt false) = some .nein ∧ f .uebernahme = some .nein ∧ f .verhinderung = some .ja ∧ f .tod = none) ∧
    abfertigungDemGrunde ⟨2026, 1, 1⟩ ⟨2000, 1, 1⟩ 35 .verhinderung .ja .nein false false false = some .nein ∧
    abfertigungDemGrunde ⟨2025, 12, 31⟩ ⟨2000, 1, 1⟩ 36 .verhinderung .ja .nein false false false = none := by
  decide

/-- Am 1. Jänner 2000 und am Tag des Ereignisses selbst wird gerechnet. -/
example : innerhalbSechsMonate ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ = .ja := by decide +kernel

/-- § 151 Abs 6: Vielfaches des letzten Monatsentgelts samt Kinderzulage. Unter drei Jahren keine Höhe (`none`). -/
def vielfaches (dienstMonate : Nat) : Option Nat :=
  if dienstMonate < 36 then none
  else if dienstMonate < 60 then some 2
  else if dienstMonate < 120 then some 3
  else if dienstMonate < 180 then some 4
  else if dienstMonate < 240 then some 6
  else if dienstMonate < 300 then some 9
  else some 12

/-- § 151 Abs 6: Abfertigung in Cent. `entgeltCent`: Monatsentgelt samt den Zulagen, die ihm zuzuzählen sind, ohne Nebengebühren
(zur Vorgängerregel OGH 9 ObA 138/21s; Anwendung). -/
def abfertigungCent (dienstMonate entgeltCent kinderzulageCent : Nat) : Option Nat :=
  (vielfaches dienstMonate).map (· * (entgeltCent + kinderzulageCent))

/-- § 151 Abs 12: Sterbekostenbeitrag in halben Monatsentgelten (mit Kinderzulage): die Hälfte der Abfertigung. Er tritt an die
Stelle der Abfertigung und setzt daher den Beginn vor dem 1. Juli 2003 voraus (Abs 1). `unterhaltsberechtigteErben`:
gesetzliche Erben, denen der Erblasser zum Unterhalt verpflichtet war; ohne sie kann anderen gewährt werden (Ermessen:
`none`). `none` auch vor dem Geltungsbeginn und unter drei Jahren (dort nennt Abs 6 keine Höhe). -/
def sterbekostenbeitragHalbe (stichtag beginn : Datum) (dienstMonate : Nat) (unterhaltsberechtigteErben : Bool) : Option Nat :=
  if Datum.lt stichtag beginn151 then none
  else if Datum.le ⟨2003, 7, 1⟩ beginn then none
  else if unterhaltsberechtigteErben = false then none
  else vielfaches dienstMonate

/-- § 151 Abs 13: Muss die Abfertigung zurückgezahlt werden? Wer nach Abs 3 gekündigt hat und `aufnahme` (Tag der Aufnahme in
ein öffentlich-rechtliches Verhältnis zu einer inländischen Gebietskörperschaft) innerhalb von sechs Monaten nach `ende`
liegt. -/
def rueckerstattung (nachAbs3 : Bool) (ende aufnahme : Datum) : Bool :=
  nachAbs3 && Datum.lt ende aufnahme && Datum.le aufnahme (Datum.plusMonate ende 6)

/-- Ausgang der Ersatzleistung für das laufende Jahr. -/
inductive Ersatz where
  /-- Keine Ersatzleistung. -/
  | keine
  /-- Nach dem Wortlaut keine, unionsrechtlich offen. -/
  | unionsrechtOffen
  /-- Anteil an der Bemessungsgrundlage: `zaehler`/`nenner`. -/
  | anteil (zaehler nenner : Nat)
  deriving DecidableEq, Repr

/-- § 81 Abs 1 bis 3: `diensttage` der Dienstzeit im Kalenderjahr, `jahrestage`, `jahresStunden` das volle Ausmaß,
`verbraucht` die verbrauchten Stunden. Der Anteil ist aliquotes Ausmaß minus Verbrauch durch volles Ausmaß, nie unter null.
`none` vor 2022. Bei Ende nach § 96 Abs 3 gelten die mit der Beendigung entstehenden Ansprüche als erloschen: `unionsrechtOffen`. -/
def ersatzJahr (stichtag : Datum) (b : Beendigung) (jahresStunden verbraucht diensttage jahrestage : Nat) : Option Ersatz :=
  if Datum.lt stichtag ⟨2022, 1, 1⟩ then none
  else
    let anteil := Ersatz.anteil (jahresStunden * min diensttage jahrestage - verbraucht * jahrestage)
      (jahresStunden * jahrestage)
    some <| match b with
      | .uebernahme => .keine
      | .verlust => .unionsrechtOffen
      | .austritt false => if Datum.lt stichtag ⟨2022, 8, 1⟩ then .unionsrechtOffen else anteil
      | _ => anteil

/-- § 81 Abs 4: Muss zu viel verbrauchter Urlaub zurückgezahlt werden? -/
def rueckzahlung (b : Beendigung) : Bool :=
  match b with
  | .austritt false => true
  | .entlassung true => true
  | _ => false

/-- § 81 Abs 5 mit Abs 3 und § 96 Abs 3: Gebührt Ersatz für Urlaub aus einem Vorjahr? `verfallen`: ob er schon verfallen ist
(etwa nach `TirGVBG.Urlaub.verfallen`). Die Ausschlüsse (Übernahme; Erlöschen beim Amtsverlust und der alte Austritt,
unionsrechtlich offen) gelten auch für Vorjahre. `none` vor 2022. -/
def ersatzVorjahr (stichtag : Datum) (b : Beendigung) (verfallen : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2022, 1, 1⟩ then none
  else some <|
    if b = .uebernahme ∨ verfallen = .ja then .nein
    else if b = .verlust ∨ (b = .austritt false ∧ Datum.lt stichtag ⟨2022, 8, 1⟩ = true) then .offen
    else match verfallen with
      | .nein => .ja
      | _ => .offen

/-- § 93 Abs 3: Wirkung einer ausgesprochenen Entlassung. -/
inductive Entlassungsfolge where
  /-- Die Entlassung wirkt. -/
  | entlassung
  /-- Sie gilt als Kündigung. -/
  | kuendigung
  /-- Sie ist rechtsunwirksam. -/
  | unwirksam
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 93 Abs 3 Satz 2 und 3. `wichtigerGrund` nach § 96, `kuendigungsgrund` nach § 94 Abs 2: derselbe Auflösungsgrund. -/
def entlassungsfolge (wichtigerGrund kuendigungsgrund : Wertung) : Entlassungsfolge :=
  match wichtigerGrund with
  | .ja => .entlassung
  | .offen => .offen
  | .nein =>
    match kuendigungsgrund with
    | .ja => .kuendigung
    | .nein => .unwirksam
    | .offen => .offen

/-- § 94 Abs 2 lit g: Vollendet die Person am `ende` das 50. Lebensjahr oder ist sie älter, und dauert das Dienstverhältnis
mindestens zehn Jahre (`dienstMonate` 120), ist diese Kündigung ausgeschlossen. -/
def alterGeschuetzt (geburt ende : Datum) (dienstMonate : Nat) : Bool :=
  Datum.le (Datum.vortag (Datum.plusJahre geburt 50)) ende && decide (120 ≤ dienstMonate)

/-- § 94 Abs 2 lit g: Ist die Änderung von Arbeitsumfang, Organisation oder Arbeitsbedingungen ein Kündigungsgrund?
`notwendig`: die Änderung macht die Kündigung notwendig; `weiterverwendung`: eine Weiterverwendung in entsprechender
Verwendung ist möglich. Der Altersschutz und eine mögliche Weiterverwendung stehen vor den offenen Fragen. -/
def grundAenderung (geschuetzt : Bool) (notwendig weiterverwendung : Wertung) : Wertung :=
  if geschuetzt then .nein
  else match notwendig, weiterverwendung with
    | .nein, _ => .nein
    | _, .ja => .nein
    | .ja, .nein => .ja
    | _, _ => .offen

/-- § 94 Abs 2 lit h und i: Alter als Kündigungsgrund. `anfallsalterMann`: Vor dem Ende ist das Anfallsalter für männliche
Versicherte erreicht; `fuenfundsechzig` und `ruhegenuss`: das 65. Lebensjahr ist vollendet und ein Ruhegenuss besteht oder
kann mit Erfolg geltend gemacht werden. -/
def grundAlter (anfallsalterMann fuenfundsechzig ruhegenuss : Bool) : Bool :=
  anfallsalterMann || (fuenfundsechzig && ruhegenuss)

/-- § 95 Abs 2: frühester und spätester letzter Tag bei Zugang der Kündigung am `zugang` (Frist aus
`TirGVBG.Dienstverhaeltnis.kuendigungsfrist`). Bei Monatsfristen beide der Monatsletzte; bei Wochenfristen das Ende der Frist
selbst oder das Ende der Kalenderwoche. -/
def endtermin (zugang : Datum) (dienstMonate : Nat) : Datum × Datum :=
  match Dienstverhaeltnis.kuendigungsfrist dienstMonate with
  | .wochen n => (Datum.plusTage zugang (7 * n), GemVBG.wochenende (Datum.plusTage zugang (7 * n)))
  | .monate n =>
    let e := GemVBG.monatsende (Datum.plusMonate zugang n)
    (e, e)

/-! ## Sätze -/

/-- Grenze beidseitig (§ 151 Abs 6): unter 3 Jahren keine Höhe, dann 2, 3, 4, 6, 9 und 12 Monatsentgelte. -/
theorem tir_vielfaches_grenzen :
    vielfaches 35 = none ∧ vielfaches 36 = some 2 ∧ vielfaches 59 = some 2 ∧ vielfaches 60 = some 3 ∧
    vielfaches 119 = some 3 ∧ vielfaches 120 = some 4 ∧ vielfaches 179 = some 4 ∧ vielfaches 180 = some 6 ∧
    vielfaches 239 = some 6 ∧ vielfaches 240 = some 9 ∧ vielfaches 299 = some 9 ∧ vielfaches 300 = some 12 := by
  decide

/-- Die Vielfachen der Abfertigung werden mit der Dauer nie kleiner (ohne Höhe zählt als null). -/
theorem tir_abfertigung_monoton (a b : Nat) (h : a ≤ b) : (vielfaches a).getD 0 ≤ (vielfaches b).getD 0 := by
  unfold vielfaches
  repeat' split
  all_goals simp only [Option.getD_some, Option.getD_none] <;> omega

/-- Beispiel: Anwendung bei 40 und 130 Monaten. -/
example : (vielfaches 40).getD 0 ≤ (vielfaches 130).getD 0 := tir_abfertigung_monoton 40 130 (by decide)

/-- § 151 Abs 6 und 12: Fünf Jahre bei 2 000 Euro Entgelt und 100 Euro Kinderzulage sind 6 300 Euro, der Sterbekostenbeitrag
drei halbe Monatsentgelte. -/
example : abfertigungCent 60 200000 10000 = some 630000 ∧
    sterbekostenbeitragHalbe ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ 60 true = some 3 ∧
    sterbekostenbeitragHalbe ⟨2027, 1, 1⟩ ⟨2010, 1, 1⟩ 200 true = none := by decide

/-- § 151 Abs 1 und 2: Beginn am 30. Juni 2003 fällt darunter, am 1. Juli nicht; Eigenkündigung ohne Sondertatbestand,
Kündigung nach lit a, c oder f und unberechtigter Austritt geben nichts, Kündigung aus anderem Grund gibt Abfertigung. -/
theorem tir_abfertigung_ausschluss :
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2003, 6, 30⟩ 280 .kuendigungDienstnehmer .nein .nein false false false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2003, 7, 1⟩ 280 (.entlassung false) .nein .nein false false false = none ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ 320 (.kuendigungDienstgeber true) .nein .nein false false false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ 320 (.kuendigungDienstgeber false) .nein .nein false false false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ 320 (.austritt false) .nein .nein false false false = some .nein ∧
    abfertigungDemGrunde ⟨2025, 12, 31⟩ ⟨2000, 1, 1⟩ 320 (.austritt true) .nein .nein false false false = none := by
  decide

/-- § 151 Abs 3 bis 5: Eigenkündigung mit Sondertatbestand gibt Abfertigung, aber nicht bei einem weiteren Dienstverhältnis
(Abs 4); wegen Pension oder Alter auch bei Eigenkündigung. -/
theorem tir_abfertigung_eigenkuendigung :
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ 320 .kuendigungDienstnehmer .ja .nein false false false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ 320 .kuendigungDienstnehmer .ja .nein true false false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ 320 .kuendigungDienstnehmer .nein .nein true (abs5a 320 true) false = some .ja ∧
    abs5a 35 true = false ∧ abs5a 36 true = true := by
  decide

/-- § 151 Abs 5 bei Kündigung durch den Dienstgeber nach lit a, c oder f und bei einvernehmlicher Auflösung ohne Vereinbarung:
Pension öffnet beim Dienstgeber die Frage, bei der Auflösung gibt sie den Anspruch; das Alter allein bleibt offen. -/
theorem tir_abfertigung_abs5_offen :
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ 320 (.kuendigungDienstgeber true) .nein .nein false false true = some .offen ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ 320 (.einvernehmlich false) .nein .nein false false true = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ 320 (.einvernehmlich false) .nein .nein false true false = some .offen ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ 320 (.einvernehmlich false) .nein .nein false false false = some .nein := by
  decide

/-- § 151 Abs 4: Ist der Anlass verbraucht oder der andere Teil vorrangig, gibt der Weg des Abs 3 nichts; die Wege über Alter und
Pension bleiben. -/
theorem tir_abfertigung_abs4 :
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ 320 .kuendigungDienstnehmer .ja .ja false false false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ 320 .kuendigungDienstnehmer .ja .offen false false false = some .offen ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2000, 1, 1⟩ 320 .kuendigungDienstnehmer .ja .ja false false true = some .ja := by
  decide

/-- Grenze beidseitig (§ 151 Abs 3): Geburt am 2. März 2027: Kündigung bis 2. September 2027 rechtzeitig, am 3. nicht. -/
theorem tir_sechs_monate_grenze :
    innerhalbSechsMonate ⟨2027, 3, 2⟩ ⟨2027, 9, 2⟩ = .ja ∧ innerhalbSechsMonate ⟨2027, 3, 2⟩ ⟨2027, 9, 3⟩ = .nein ∧
    innerhalbSechsMonate ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .nein := by
  decide +kernel

/-- **Wochenende am Ende:** Geburt am 5. März 2027, rechnerisches Ende Sonntag, 5. September: am Montag, 6. September, offen,
am Dienstag nicht mehr. -/
theorem tir_sechs_monate_wochenende :
    innerhalbSechsMonate ⟨2027, 3, 5⟩ ⟨2027, 9, 6⟩ = .offen ∧ innerhalbSechsMonate ⟨2027, 3, 5⟩ ⟨2027, 9, 7⟩ = .nein := by
  decide +kernel

/-- Ereignisse vor 2000 rechnet die Funktion nicht. -/
example : innerhalbSechsMonate ⟨1999, 12, 31⟩ ⟨2000, 3, 1⟩ = .offen := by decide

/-- § 151 Abs 3 lit c: Karenz bis 30. September 2027: Kündigung am 30. Juni rechtzeitig, am 2. Juli nicht. -/
theorem tir_karenz_grenze :
    rechtzeitigVorKarenzEnde ⟨2027, 6, 30⟩ ⟨2027, 9, 30⟩ = .ja ∧
    rechtzeitigVorKarenzEnde ⟨2027, 7, 2⟩ ⟨2027, 9, 30⟩ = .nein := by
  decide +kernel

/-- § 151 Abs 13: Aufnahme sechs Monate nach dem Ende führt zur Rückzahlung, danach nicht. -/
example : rueckerstattung true ⟨2027, 3, 31⟩ ⟨2027, 9, 30⟩ = true ∧
    rueckerstattung true ⟨2027, 3, 31⟩ ⟨2027, 10, 1⟩ = false := by decide

/-- § 81 Abs 1: 240 Stunden, 40 verbraucht, 182 von 365 Tagen; ohne Verbrauch und ganzes Jahr der volle Anteil; zu viel
verbraucht gibt null. -/
theorem tir_ersatz_beispiele :
    ersatzJahr ⟨2027, 7, 1⟩ .kuendigungDienstnehmer 240 40 182 365 =
      some (.anteil (240 * 182 - 40 * 365) (240 * 365)) ∧
    ersatzJahr ⟨2027, 7, 1⟩ .kuendigungDienstnehmer 240 0 365 365 = some (.anteil (240 * 365) (240 * 365)) ∧
    ersatzJahr ⟨2027, 7, 1⟩ .kuendigungDienstnehmer 240 240 30 365 = some (.anteil 0 (240 * 365)) ∧
    ersatzJahr ⟨2027, 7, 1⟩ .uebernahme 240 0 182 365 = some .keine := by
  decide

/-- Grenze beidseitig (§ 81 Abs 3 alt und neu): Austritt ohne wichtigen Grund am 31. Juli 2022 unionsrechtlich offen, ab
1. August der Anteil. -/
theorem tir_austritt_grenze :
    ersatzJahr ⟨2022, 7, 31⟩ (.austritt false) 200 0 212 365 = some .unionsrechtOffen ∧
    ersatzJahr ⟨2022, 8, 1⟩ (.austritt false) 200 0 213 365 = some (.anteil (200 * 213) (200 * 365)) ∧
    ersatzJahr ⟨2021, 12, 31⟩ (.austritt false) 200 0 365 365 = none ∧
    rueckzahlung (.austritt false) = true ∧ rueckzahlung (.entlassung false) = false := by
  decide

/-- § 81 Abs 5: Vorjahresurlaub wird bei Übernahme nicht ersetzt, sonst, solange er nicht verfallen ist. -/
theorem tir_vorjahr :
    ersatzVorjahr ⟨2027, 7, 1⟩ .uebernahme .nein = some .nein ∧
    ersatzVorjahr ⟨2027, 7, 1⟩ .kuendigungDienstnehmer .nein = some .ja ∧
    ersatzVorjahr ⟨2027, 7, 1⟩ .kuendigungDienstnehmer .ja = some .nein ∧
    ersatzVorjahr ⟨2027, 7, 1⟩ .verlust .nein = some .offen ∧
    ersatzVorjahr ⟨2022, 7, 31⟩ (.austritt false) .nein = some .offen ∧
    ersatzVorjahr ⟨2022, 8, 1⟩ (.austritt false) .nein = some .ja := by
  decide

/-- § 93 Abs 3: ohne wichtigen Grund gilt die Entlassung als Kündigung, wenn ein Kündigungsgrund vorliegt, sonst ist sie
unwirksam. -/
theorem tir_entlassungsfolge :
    entlassungsfolge .nein .ja = .kuendigung ∧ entlassungsfolge .nein .nein = .unwirksam ∧
    entlassungsfolge .ja .nein = .entlassung ∧ entlassungsfolge .nein .offen = .offen := by
  decide

/-- Grenze beidseitig (§ 94 Abs 2 lit g): Geburt am 15. Mai 1977, zehn Jahre Dienst: Ende am 14. Mai 2027 geschützt,
am 13. Mai nicht; ohne zehn Jahre nie. -/
theorem tir_alter50_grenze :
    alterGeschuetzt ⟨1977, 5, 15⟩ ⟨2027, 5, 14⟩ 120 = true ∧ alterGeschuetzt ⟨1977, 5, 15⟩ ⟨2027, 5, 13⟩ 120 = false ∧
    alterGeschuetzt ⟨1977, 5, 15⟩ ⟨2027, 5, 14⟩ 119 = false := by
  decide +kernel

/-- § 94 Abs 2 lit g: Ein geschütztes Alter und eine mögliche Weiterverwendung schließen den Grund aus, auch wenn die
Notwendigkeit offen ist. -/
theorem tir_aenderung_ausschluss (n w : Wertung) :
    grundAenderung true n w = .nein ∧ grundAenderung false n .ja = .nein := by
  cases n <;> cases w <;> decide

/-- Beispiel: Anwendung bei offener Notwendigkeit. -/
example : grundAenderung false .offen .ja = .nein := (tir_aenderung_ausschluss .offen .nein).2

/-- § 94 Abs 2 lit h und i. -/
example : grundAlter true false false = true ∧ grundAlter false true false = false ∧ grundAlter false true true = true := by
  decide

/-- § 95 Abs 2: Zugang am Mittwoch, 6. Jänner 2027, eine Woche: Ende am 13. Jänner oder am Sonntag, 17. Jänner; ein Monat bei
einem Jahr Dienst: 28. Februar. -/
theorem tir_endtermin :
    endtermin ⟨2027, 1, 6⟩ 3 = (⟨2027, 1, 13⟩, ⟨2027, 1, 17⟩) ∧
    endtermin ⟨2027, 1, 6⟩ 12 = (⟨2027, 2, 28⟩, ⟨2027, 2, 28⟩) := by
  decide +kernel

end AustrianLawLean.TirGVBG.Ende
