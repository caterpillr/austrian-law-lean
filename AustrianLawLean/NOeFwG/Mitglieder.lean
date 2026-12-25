import AustrianLawLean.NOeFwG.Dienstpflicht
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Feuerwehrgesetz 2015: Wahl der Kommandanten, Ende der Funktionen, Ausschluss

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Feuerwehrgesetz 2015 (Gesetzesnummer 20001094), Gesamtfassung abgerufen am 25. Dezember 2026. Dokumente:
§ 40 `LNO40080361`, § 41 `LNO40015118`, § 64 `LNO40019584`, § 65 `LNO40052887`, § 67 `LNO40019590`, § 68 `LNO40019592`,
§ 70 `LNO40052716`, § 71 `LNO40019598`, § 72 `LNO40052720`, § 76 `LNO40052727`, § 87 `LNO40054123`.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2016 (§ 88 Abs 1). Die Dokumente der §§ 64, 67 und 68 gelten im RIS ab 5. April 2016, die
der §§ 70, 72 und 76 ab 16. Oktober 2020, das des § 65 ab 10. Dezember 2020. Die Funktionen mit Stichtag geben vor dem
jeweiligen Tag `none`; die früheren Fassungen sind nicht modelliert.

Verglichen am 25. Dezember 2026: §§ 70, 72 und 76 lauten am 15. Oktober 2020 gleich wie heute; §§ 70 und 72 weichen am
1. Juni 2016 nur in Verweisen und der Bezeichnung der Verordnung ab. Die Funktionen ohne Stichtag bilden diese Regeln ab.

**§ 65 Abs 5 NÖ FG 2015 (Auszug):** „Jede Wahlversammlung ist beschlussfähig, wenn sie den Bestimmungen gemäß einberufen
wurde und mindestens die Hälfte der wahlberechtigten Feuerwehrmitglieder anwesend ist. Ist weniger als die Hälfte der
wahlberechtigten Feuerwehrmitglieder anwesend, so ist die Wahlversammlung nach einer Wartezeit von einer halben Stunde
beschlussfähig.“
**§ 68 Abs 4 NÖ FG 2015 (Auszug):** „… ist binnen vier Wochen eine Ersatzwahl für die betreffende Funktion für die
restliche Laufzeit der Wahlperiode auszuschreiben und binnen weiterer zwei Wochen durchzuführen.“
**§ 70 Abs 3 NÖ FG 2015 (Auszug):** „… erlischt mit Ablauf des letzten Tages der Frist seine Funktion.“

## Lesarten

* **Rückwärtsfristen (§ 65 Abs 2 und 3):** fällt der rechnerische letzte Tag auf einen freien Tag, ist eine Handlung
  zwischen dem vorangehenden Werktag und ihm `offen`.
* **Wahltermine (§ 64 Abs 2):** nach dem 31. Jänner, 15. März oder 30. April ist `offen`, solange nur die Verschiebung
  wegen eines freien Tages den Termin retten würde.
* **„Weitere zwei Wochen“ (§ 68 Abs 4):** ab der Ausschreibung oder ab dem Ende der vier Wochen; dazwischen `offen`.
* **„Unterbrochen … beginnen mit 1. Juli 2020 neu“ (§ 87 Abs 12):** erfasst sind Funktionen, die vom 14. Februar bis
  30. Juni 2020 geendet haben; vor dem 14. Februar 2020 war die Vierwochenfrist schon abgelaufen.
* **Ausbildungsfrist (§§ 70 Abs 3, 72 Abs 3):** ob ein Ende an einem freien Tag rückt, ist offen (§ 33 Abs 2 AVG oder
  Art 5 EuFrÜb).
* **„Zeitraum von wenigstens drei Tagen“ (§ 68 Abs 2):** liegen zwischen Antrag und Beschluss genau drei Kalendertage
  Unterschied, ist offen, ob volle Tage dazwischen gemeint sind.
* **Wiederwahl (§ 72 Abs 8):** Der Satz „Für den Unterabschnittsfeuerwehrkommandanten gilt dies auch im Fall der
  Wiederwahl“ lässt für die anderen Funktionen offen, ob eine Wiederwahl innerhalb der fünf Jahre erfasst ist; beim
  Unterabschnittskommandanten ist offen, ob die Folge nach einer Wiederwahl auch nach den fünf Jahren eintritt.
  Bei einer Erstwahl vor 2016 mit späterer Wiederwahl ist offen, ob § 87 Abs 5 noch gilt.
* **Fünf Jahre ab der Erstwahl:** Der fünfte Jahrestag zählt noch zur Frist (§ 902 Abs 2 ABGB analog).
* **Getilgte Verurteilung (§ 76 Abs 4 Z 3 und 4):** § 1 Abs 2 Tilgungsgesetz 1972 lässt nur nachteilige Folgen
  erlöschen, die kraft Gesetzes eintreten, § 76 Abs 4 ist ein Ermessen. Nach § 1 Abs 4 gilt die verurteilte Person als
  gerichtlich unbescholten; ob das auch den Ausschluss nach Ermessen hindert, der an die Verurteilung selbst anknüpft,
  sagt keine der Bestimmungen. Das Modell lässt es `offen`.
* **§ 65 Abs 2 und § 68 Abs 4:** Die Ersatzwahl ist „binnen weiterer zwei Wochen“ durchzuführen, Wahlen sind aber
  spätestens vier Wochen vor dem Wahltermin auszuschreiben. Wie beides zusammengeht, sagt der Text nicht;
  `ersatzwahlRechtzeitig` beantwortet nur § 68 Abs 4, `ausschreibungRechtzeitig` nur § 65 Abs 2.

## Nicht modelliert

* § 40 Abs 3 als Aufnahmeprüfung (persönliche Eignung, Ausschließungsgrund nach der NÖ Landtagswahlordnung,
  Zustimmung bei Minderjährigen).
* Bezirks- und Landesebene (§§ 73 bis 75), Organe des Landesfeuerwehrverbandes, die Wahlordnung nach § 75a, die
  Disziplinarkommission und das Disziplinarverfahren.
* § 68 Abs 2 mit § 65 (Einberufung und Beschlussfähigkeit beim Misstrauensbeschluss).
* § 68 Abs 3 (Mitteilung an wen), § 70 Abs 4 (zweiter Stellvertreter), § 72 Abs 7, § 76 Abs 6.
* Was persönliche Eignung, wichtige Gründe oder gefährdete Kameradschaft sind, bleibt Wertung.

## Rechtsprechung

Abfragen im RIS am 25. Dezember 2026 (siehe `NOeFwG.Pflichten`). Einschlägig zum Ausschluss:

* LVwG Niederösterreich LVwG-AV-1568/001-2017, 21. Februar 2018 (§ 76 Abs 4 in der Fassung vor 2020): Der Ausschluss
  erfolgt mit Bescheid; langes Fernbleiben von Einsätzen, Übungen und Ausbildung trägt ihn.
* LVwG Niederösterreich LVwG-AV-422/001-2026, 5. Mai 2026: Tritt das Mitglied während des Beschwerdeverfahrens freiwillig
  aus, wird die Beschwerde gegenstandslos. Im Verfahren LVwG-AV-275/002-2021, 15. Oktober 2021 (Disziplinarstrafe
  Ausschluss), hat dasselbe Gericht bei einem Austritt dagegen den Bescheid behoben und das Verfahren eingestellt.

Zu den Wahlen und zum Ende der Funktionen (§§ 64 bis 72) ergaben die Abfragen keine auslegende Entscheidung; das Modell
folgt dort dem Wortlaut.

## Befunde

* **Erste Wahl auch ohne Ausbildung (`waehlbar_ohne_ausbildung`):** Vor der ersten Wahl ist die Ausbildung keine
  Voraussetzung; wer sie nach Ablauf der Nachholfrist noch nicht
  abgeschlossen hat, ist nicht mehr wählbar.
* **Misstrauen verlangt zwei Drittel aller Stimmberechtigten (`misstrauen_alle`):** nicht zwei Drittel der Anwesenden.
-/

-- Modultabelle: §§ 40, 41, 64, 65, 68, 70 bis 72, 76 NÖ FG 2015 (Wahl und Ende der Kommandanten, Ausschluss) | `waehlbar_ohne_ausbildung`, `ausbildungsfrist_grenzen`

namespace AustrianLawLean.NOeFwG.Mitglieder

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 88 Abs 1 und RIS-Fassungsbeginn der §§ 64, 67, 68. -/
def giltAbWahlen : Datum := ⟨2016, 4, 5⟩
/-- RIS-Fassungsbeginn der §§ 70, 72, 76. -/
def giltAb2020 : Datum := ⟨2020, 10, 16⟩
/-- RIS-Fassungsbeginn des § 65. -/
def giltAbAbs65 : Datum := ⟨2020, 12, 10⟩

/-! ## Mitgliedschaft und Funktionäre (§§ 40, 41) -/

/-- § 40 Abs 2: keiner weiteren Freiwilligen Feuerwehr; die Mitgliedschaft in einer Betriebs- oder Berufsfeuerwehr
hindert nicht. -/
def mitgliedschaftZulaessig (andereFreiwillige : Bool) : Bool := !andereFreiwillige

/-- § 41 Abs 2 und 6: Funktionäre müssen 18 sein und im aktiven Dienst stehen. -/
def funktionaerMoeglich (alter : Nat) (aktiverDienst : Bool) : Bool := decide (18 ≤ alter) && aktiverDienst

/-! ## Wahltermine (§ 64) -/

inductive Ebene where
  | feuerwehr
  | bezirkAbschnittUnterabschnitt
  | betriebsausschuss
  | land
  deriving DecidableEq, Repr

/-- § 64 Abs 1: Wahlperiode in Jahren. -/
def wahlperiodeJahre : Nat := 5

/-- § 64 Abs 1 und 2 mit § 87 Abs 6: Wahljahre der regelmäßigen Wahlen sind 2016, 2021, 2026 und so fort. -/
def wahljahr (jahr : Nat) : Bool := decide (2016 ≤ jahr) && (jahr - 2016) % wahlperiodeJahre == 0

/-- § 64 Abs 2: Liegt der Tag einer regelmäßigen Wahl im Rahmen der Ebene? Vor dem 5. April 2016 und außerhalb der
Wahljahre `none` (Ersatzwahlen: § 68 Abs 4). -/
def wahltagTermingerecht (e : Ebene) (tag : Datum) : Option Wertung :=
  if Datum.lt tag giltAbWahlen || !wahljahr tag.jahr then none else some <| match e with
    | .feuerwehr => rechtzeitigMitOderOhneVerschiebung ⟨tag.jahr, 1, 31⟩ tag
    | .bezirkAbschnittUnterabschnitt =>
        Wertung.und (Wertung.ofBool (Datum.le ⟨tag.jahr, 2, 15⟩ tag))
          (rechtzeitigMitOderOhneVerschiebung ⟨tag.jahr, 3, 15⟩ tag)
    | .betriebsausschuss => rechtzeitigMitOderOhneVerschiebung ⟨tag.jahr, 3, 15⟩ tag
    | .land => rechtzeitigMitOderOhneVerschiebung ⟨tag.jahr, 4, 30⟩ tag

/-! ## Ausschreibung und Wahlversammlung (§ 65) -/

/-- Rückwärtsfrist von `n` Tagen: rechtzeitig bis zum rechnerischen Tag, verspätet nach ihm; liegt er auf einem freien
Tag, ist eine Handlung nach dem vorangehenden Werktag `offen` (Lesart). -/
def rueckwaerts (n : Nat) (wahltag tag : Datum) : Wertung :=
  if wahltag.jahr < 2000 || tag.jahr < 2000 then .offen else
  let grenze := wahltag.toTag - n
  if grenze < tag.toTag then .nein
  else if (vorangehenderTagAvg (argKalender .offen) grenze) < tag.toTag then .offen
  else .ja

/-- § 65 Abs 2: Ausschreibung spätestens vier Wochen vor dem Wahltermin. -/
def ausschreibungRechtzeitig (ausschreibung wahltag : Datum) : Option Wertung :=
  if Datum.lt ausschreibung giltAbAbs65 then none else some (rueckwaerts 28 wahltag ausschreibung)

/-- § 65 Abs 3: Wahlvorschlag schriftlich, von den Vorschlagenden unterfertigt, spätestens eine Woche vor dem
Wahltermin. -/
def wahlvorschlagGueltig (schriftlichUnterfertigt : Bool) (einlangen wahltag : Datum) : Option Wertung :=
  if Datum.lt einlangen giltAbAbs65 then none else
  some (Wertung.und (Wertung.ofBool schriftlichUnterfertigt) (rueckwaerts 7 wahltag einlangen))

/-- § 65 Abs 5: Beschlussfähigkeit. Im Jahr 2021 genügt die ordnungsgemäße Einberufung. -/
def beschlussfaehig (ordnungsgemaessEinberufen : Bool) (anwesend wahlberechtigt wartezeitMinuten jahr : Nat) : Bool :=
  ordnungsgemaessEinberufen &&
    (decide (wahlberechtigt ≤ 2 * anwesend) || decide (30 ≤ wartezeitMinuten) || jahr == 2021)

/-- § 65 Abs 6: gewählt ist, wer mehr als die Hälfte der gültigen Stimmen auf sich vereinigt (mehr Stimmen als gültige
gibt es nicht). -/
def gewaehlt (stimmen gueltig : Nat) : Bool := decide (stimmen ≤ gueltig) && decide (gueltig < 2 * stimmen)

/-! ## Wählbarkeit (§§ 70, 71) -/

/-- Art der Mitgliedschaft nach § 40 Abs 1. -/
inductive Art where
  | aktiv
  | jugend
  | kinder
  | reserve
  | ehren
  | unterstuetzend
  deriving DecidableEq, Repr

/-- § 70 Abs 2 Satz 1: wahlberechtigt sind aktive Mitglieder, Feuerwehrjugend und Reserve ab dem vollendeten
15. Lebensjahr. -/
def wahlberechtigt (a : Art) (alter : Nat) : Bool :=
  (a == .aktiv || a == .jugend || a == .reserve) && decide (15 ≤ alter)

/-- § 87 Abs 11: für erstmals zwischen 13. März 2018 und 30. Juni 2021 Gewählte um zwei Jahre verlängert. -/
def ausbildungsfristJahre (erstwahl : Datum) : Nat :=
  if Datum.le ⟨2018, 3, 13⟩ erstwahl && Datum.le erstwahl ⟨2021, 6, 30⟩ then 4 else 2

structure Werber where
  aktiverDienst : Bool
  dienstMonate : Nat
  neugruendung : Bool
  alter : Nat
  wahlausschliessungsgrund : Bool
  wahlvorschlag : Bool
  ausbildungAbgeschlossen : Bool
  /-- Tag der ersten Wahl in eine solche Funktion; `none`, wenn es die erste Wahl ist. -/
  ersteWahl : Option Datum
  deriving DecidableEq, Repr

/-- § 70 Abs 2 Z 6: Die Ausbildung ist abgeschlossen, oder sie kann noch binnen der Frist nach der ersten Wahl
nachgeholt werden. Vor 2016 erstmals Gewählte: `offen`. -/
def ausbildungErfuellt (w : Werber) (tag : Datum) : Wertung :=
  if w.ausbildungAbgeschlossen then .ja else
  if tag.jahr < 2000 then .offen else
  match w.ersteWahl with
  | none => .ja
  | some e => if Datum.lt e ⟨2016, 1, 1⟩ then .offen
      else (endeAvgOderArt5 (Datum.plusJahre e (ausbildungsfristJahre e))).rechtzeitig tag.toTag

/-- § 70 Abs 2 Z 1 bis 6. Vor der ersten Wahl ist die Ausbildung keine Voraussetzung (sie kann nachgeholt werden); ist die
Nachholfrist ohne Abschluss abgelaufen, ist die Person nicht wählbar. Vor dem 16. Oktober 2020 `none`. -/
def waehlbar (w : Werber) (tag : Datum) : Option Wertung :=
  if Datum.lt tag giltAb2020 then none else
  some (Wertung.und (Wertung.ofBool (w.aktiverDienst && (w.neugruendung || decide (36 ≤ w.dienstMonate)) &&
    decide (18 ≤ w.alter) && !w.wahlausschliessungsgrund && w.wahlvorschlag)) (ausbildungErfuellt w tag))

/-- § 71 Abs 2 Satz 2: für die Ernennung des Betriebsfeuerwehrkommandanten gelten die Z 4 und 5 nicht. -/
def ernennbar (w : Werber) (tag : Datum) : Option Wertung :=
  waehlbar { w with wahlausschliessungsgrund := false, wahlvorschlag := true } tag

/-- § 71 Abs 3: Antwort des Betriebs, mit dem Tag der Erklärung. -/
inductive Antwort where
  | zustimmung
  | eigeneErnennung (am : Datum)
  | keine
  deriving DecidableEq, Repr

/-- § 71 Abs 3: Ist die Wahl am `stichtag` bestätigt? Der Betrieb hat binnen zwei Wochen zuzustimmen oder selbst zu
ernennen; verstreicht die Frist ungenützt, gilt die Wahl als bestätigt, auch wenn später ernannt wird. Ob das Ende an
einem freien Tag rückt, ist offen (§ 33 Abs 2 AVG oder Art 5 EuFrÜb); solange die Antwort aussteht und die Frist läuft,
`offen`. Dass die zwei Wochen am Wahltag beginnen, ist eine Lesart. -/
def wahlBestaetigt (a : Antwort) (wahl stichtag : Datum) : Wertung :=
  if wahl.jahr < 2000 || stichtag.jahr < 2000 then .offen else
  let frist := endeAvgOderArt5 (Datum.plusTage wahl 14)
  match a with
  | .zustimmung => .ja
  | .eigeneErnennung am => if am.jahr < 2000 then .offen else Wertung.nicht (frist.rechtzeitig am.toTag)
  | .keine => if frist.rechtzeitig stichtag.toTag = .nein then .ja else .offen

/-- § 72 Abs 2 und 6: passiv wahlberechtigt ist ein aktives Mitglied mit einer der sieben Funktionen, das noch nicht in
eine andere gewählt ist. -/
def waehlbarUeberoertlich (aktiv funktionNachAbs2 schonGewaehlt : Bool) : Bool :=
  aktiv && funktionNachAbs2 && !schonGewaehlt

/-! ## Ausbildungsfrist (§§ 70 Abs 3, 72 Abs 3, 87 Abs 11) -/

/-- § 70 Abs 3: ist die Ausbildung am `abschluss` noch innerhalb der Frist? `nein` heißt: die Funktion ist erloschen.
Vor dem 1. Jänner 2016 gewählte Personen erfasst das Modell nicht (`none`). -/
def ausbildungRechtzeitig (erstwahl abschluss : Datum) : Option Wertung :=
  if Datum.lt erstwahl ⟨2016, 1, 1⟩ || abschluss.jahr < 2000 then none else
  some ((endeAvgOderArt5 (Datum.plusJahre erstwahl (ausbildungsfristJahre erstwahl))).rechtzeitig abschluss.toTag)

/-! ## Ende der Funktionen (§§ 68, 72 Abs 8) -/

/-- § 68 Abs 2 Satz 2: schriftlicher Antrag eines Drittels der aktiv Wahlberechtigten. -/
def misstrauensantragGueltig (schriftlich : Bool) (unterschriften wahlberechtigt : Nat) : Bool :=
  schriftlich && decide (unterschriften ≤ wahlberechtigt) && decide (wahlberechtigt ≤ 3 * unterschriften)

/-- § 68 Abs 2: Misstrauen: gültiger Antrag, geheime Abstimmung, mindestens drei Tage nach dem Antrag, zwei Drittel der
stimmberechtigten Mitglieder ohne die Betroffenen. Vor dem 5. April 2016 `none`. -/
def misstrauenAusgesprochen (antragGueltig geheim : Bool) (jaStimmen stimmberechtigtOhneBetroffene : Nat)
    (antrag beschluss : Datum) : Option Wertung :=
  if Datum.lt beschluss giltAbWahlen || antrag.jahr < 2000 then none else
  let mehrheit := antragGueltig && geheim && decide (jaStimmen ≤ stimmberechtigtOhneBetroffene) &&
    decide (2 * stimmberechtigtOhneBetroffene ≤ 3 * jaStimmen) && decide (0 < stimmberechtigtOhneBetroffene)
  let tage := beschluss.toTag - antrag.toTag
  some (Wertung.und (Wertung.ofBool mehrheit)
    (if tage < 3 then .nein else if tage = 3 then .offen else .ja))

/-- § 68 Abs 4 mit § 87 Abs 12: Beginn der Vierwochenfrist nach dem Ende `ende` einer Funktion. -/
def ersatzwahlBeginn (ende : Datum) : Datum :=
  if Datum.le ⟨2020, 2, 14⟩ ende && Datum.le ende ⟨2020, 6, 30⟩ then ⟨2020, 7, 1⟩ else ende

/-- § 68 Abs 4: Ausschreibung binnen vier Wochen. Vor dem 5. April 2016 `none`. -/
def ersatzwahlAusschreibungRechtzeitig (ende ausschreibung : Datum) : Option Wertung :=
  if Datum.lt ende giltAbWahlen then none else
  some (rechtzeitigAvgOderArt5 (Datum.plusTage (ersatzwahlBeginn ende) 28) ausschreibung)

/-- § 68 Abs 4: Durchführung binnen weiterer zwei Wochen, ab der Ausschreibung oder ab dem Ende der vier Wochen
(dazwischen `offen`); beide Enden mit offener Verschiebung an freien Tagen. Lief eine Frist während der Unterbrechung des
§ 87 Abs 12 (13. März bis 30. Juni 2020), beginnt sie mit 1. Juli 2020 neu; für Funktionen, die vor dem 14. Februar 2020
endeten und deren Durchführungsfrist in die Unterbrechung reicht, rechnet das Modell nicht (`none`). -/
def ersatzwahlRechtzeitig (ende ausschreibung wahl : Datum) : Option Wertung :=
  if Datum.lt ende giltAbWahlen || wahl.jahr < 2000 || Datum.lt wahl ausschreibung then none else
  if Datum.lt ende ⟨2020, 2, 14⟩ && Datum.le ausschreibung ⟨2020, 6, 30⟩ &&
    (Datum.le ⟨2020, 3, 13⟩ (Datum.plusTage ausschreibung 14) || Datum.le ⟨2020, 3, 13⟩ (Datum.plusTage ende 42)) then none
  else
  let beginn := ersatzwahlBeginn ende
  let ab := if Datum.lt ende ⟨2020, 2, 14⟩ || Datum.le beginn ausschreibung ||
      Datum.lt (Datum.plusTage ausschreibung 14) ⟨2020, 3, 13⟩ then ausschreibung else beginn
  let a := (endeAvgOderArt5 (Datum.plusTage ab 14)).rechtzeitig wahl.toTag
  let b := (endeAvgOderArt5 (Datum.plusTage beginn 42)).rechtzeitig wahl.toTag
  some (if a = .ja ∧ b = .ja then .ja else if a = .nein ∧ b = .nein then .nein else .offen)

/-- § 68 Abs 1: Endgründe. -/
inductive Endgrund where
  | ablauf
  | zuruecklegung
  | ausscheidenAktiv
  | eignungVerlust
  | erloeschen
  | enthebung
  | tod
  deriving DecidableEq, Repr

structure Ueberoertlich where
  erstwahl : Datum
  unterabschnitt : Bool
  /-- War vor der Erstwahl schon eine andere dieser überörtlichen Funktionen. -/
  vorherAndereFunktion : Bool
  wiedergewaehlt : Bool
  deriving DecidableEq, Repr

/-- § 72 Abs 8 mit § 87 Abs 5: Erlischt die überörtliche Funktion, weil die Funktion als Feuerwehrkommandant oder
Feuerwehrkommandantstellvertreter am `ende` aus dem Grund `g` endet? Vor dem 16. Oktober 2020 `none`. -/
def ueberoertlichErlischt (u : Ueberoertlich) (g : Endgrund) (ende : Datum) : Option Wertung :=
  if Datum.lt ende giltAb2020 then none else
  let innerhalb := Datum.le ende (Datum.plusJahre u.erstwahl 5)
  let grund := g != .ablauf && g != .tod
  some <|
    if !grund || u.vorherAndereFunktion then .nein
    else if !innerhalb then (if u.unterabschnitt && u.wiedergewaehlt then .offen else .nein)
    else if u.unterabschnitt && Datum.lt u.erstwahl ⟨2016, 1, 1⟩ then (if u.wiedergewaehlt then .offen else .nein)
    else if u.wiedergewaehlt && !u.unterabschnitt then .offen
    else .ja

/-! ## Ausschluss (§ 76) -/

structure Ausschlussgruende where
  /-- Z 1: Wahlrecht zum Nationalrat aberkannt. -/
  wahlrechtAberkannt : Bool
  /-- Z 2: keine Teilnahme über Monate, ohne wichtige persönliche oder berufliche Gründe (Wertung). -/
  monateOhneTeilnahme : Nat
  wichtigeGruende : Wertung := .offen
  /-- Z 3: Vorsatzstrafe in angefangenen Monaten (rechtskräftig, gerichtlich): drei Jahre sind 36, drei Jahre und ein
  Tag schon 37. -/
  vorsatzstrafeMonate : Nat
  brandstiftungVerurteilt : Bool
  eignungFehlt : Wertung := .offen
  zusammenhaltGefaehrdet : Wertung := .offen
  /-- Die Verurteilung nach Z 3 ist getilgt. -/
  vorsatzstrafeGetilgt : Bool
  /-- Die Verurteilung nach Z 4 ist getilgt. -/
  brandstiftungGetilgt : Bool
  deriving DecidableEq, Repr

/-- Ein Grund des § 76 Abs 4, der an eine Verurteilung anknüpft; getilgt: `offen`. -/
def verurteilungsGrund (verurteilt getilgt : Bool) : Wertung :=
  if !verurteilt then .nein else if getilgt then .offen else .ja

/-- § 76 Abs 4: Kann das Mitglied ohne Disziplinarvergehen ausgeschlossen werden? (Befugnis, keine Pflicht.) Beruht der
Grund der Z 3 oder 4 auf einer getilgten Verurteilung, ist er `offen` (§ 1 Abs 2 und 4 Tilgungsgesetz 1972, Lesart im
Dateikopf). Vor dem 16. Oktober 2020 `none`. -/
def ausschlussMoeglich (a : Ausschlussgruende) (tag : Datum) : Option Wertung :=
  if Datum.lt tag giltAb2020 then none else
  some <| Wertung.oder (Wertung.oder (Wertung.ofBool a.wahlrechtAberkannt)
      (Wertung.oder
        (verurteilungsGrund (decide (36 < a.vorsatzstrafeMonate)) a.vorsatzstrafeGetilgt)
        (verurteilungsGrund a.brandstiftungVerurteilt a.brandstiftungGetilgt)))
    (Wertung.oder
      (Wertung.und (Wertung.ofBool (decide (12 ≤ a.monateOhneTeilnahme))) (Wertung.nicht a.wichtigeGruende))
      (Wertung.oder a.eignungFehlt a.zusammenhaltGefaehrdet))

/-- § 76 Abs 7: Anfechtung des Bescheides binnen vier Wochen beim Landesverwaltungsgericht (§§ 32, 33 AVG). Vor dem 16. Oktober 2020 (damit auch die Hemmung und Unterbrechung nach
dem COVID-19-VwBG vom 22. März bis 30. April 2020) `none`. -/
def anfechtungsfristEnde (zustellung : Datum) : Option Datum :=
  if Datum.lt zustellung giltAb2020 then none else some (fristendeAvg33 (Datum.plusTage zustellung 28))

/-! ## Sätze -/

private def w : Werber := ⟨true, 36, false, 18, false, true, false, none⟩

theorem waehlbar_ohne_ausbildung :
    waehlbar w ⟨2027, 1, 1⟩ = some .ja ∧ waehlbar { w with alter := 17 } ⟨2027, 1, 1⟩ = some .nein ∧
    waehlbar { w with dienstMonate := 35 } ⟨2027, 1, 1⟩ = some .nein ∧
    waehlbar { w with dienstMonate := 0, neugruendung := true } ⟨2027, 1, 1⟩ = some .ja ∧
    waehlbar { w with aktiverDienst := false } ⟨2027, 1, 1⟩ = some .nein ∧
    waehlbar { w with wahlvorschlag := false } ⟨2027, 1, 1⟩ = some .nein ∧
    waehlbar { w with wahlausschliessungsgrund := true } ⟨2027, 1, 1⟩ = some .nein ∧
    ernennbar { w with wahlvorschlag := false, wahlausschliessungsgrund := true } ⟨2027, 1, 1⟩ = some .ja ∧
    waehlbar { w with ersteWahl := some ⟨2021, 8, 2⟩ } ⟨2026, 1, 15⟩ = some .nein ∧
    waehlbar { w with ersteWahl := some ⟨2026, 3, 2⟩ } ⟨2027, 1, 15⟩ = some .ja ∧
    waehlbar { w with ersteWahl := some ⟨2021, 8, 2⟩, ausbildungAbgeschlossen := true } ⟨2026, 1, 15⟩ = some .ja ∧
    waehlbar w ⟨2020, 10, 15⟩ = none := by decide +kernel

example : wahlberechtigt .jugend 15 = true ∧ wahlberechtigt .jugend 14 = false ∧ wahlberechtigt .reserve 70 = true ∧
    wahlberechtigt .ehren 40 = false ∧ wahlberechtigt .unterstuetzend 40 = false ∧
    mitgliedschaftZulaessig false = true ∧ mitgliedschaftZulaessig true = false ∧
    funktionaerMoeglich 18 true = true ∧ funktionaerMoeglich 17 true = false ∧
    funktionaerMoeglich 18 false = false := by decide

example : beschlussfaehig true 10 20 0 2026 = true ∧ beschlussfaehig true 9 20 29 2026 = false ∧
    beschlussfaehig true 9 20 30 2026 = true ∧ beschlussfaehig true 1 20 0 2021 = true ∧
    beschlussfaehig false 20 20 60 2026 = false ∧ gewaehlt 11 20 = true ∧ gewaehlt 10 20 = false ∧
    gewaehlt 21 20 = false := by decide

example : wahlBestaetigt .zustimmung ⟨2027, 1, 10⟩ ⟨2027, 1, 10⟩ = .ja ∧
    wahlBestaetigt (.eigeneErnennung ⟨2027, 1, 20⟩) ⟨2027, 1, 10⟩ ⟨2027, 3, 1⟩ = .nein ∧
    wahlBestaetigt (.eigeneErnennung ⟨2027, 2, 20⟩) ⟨2027, 1, 10⟩ ⟨2027, 3, 1⟩ = .ja ∧
    wahlBestaetigt .keine ⟨2027, 1, 10⟩ ⟨2027, 1, 24⟩ = .offen ∧
    wahlBestaetigt .keine ⟨2027, 1, 10⟩ ⟨2027, 1, 25⟩ = .offen ∧
    wahlBestaetigt .keine ⟨2027, 1, 10⟩ ⟨2027, 1, 26⟩ = .ja ∧
    waehlbarUeberoertlich true true false = true ∧ waehlbarUeberoertlich true true true = false := by decide +kernel

/-- **Termine:** der 31. Jänner 2026 ist ein Samstag, der 15. Februar ein Sonntag; 2027 ist kein Wahljahr. -/
theorem wahltermin_grenzen_noe :
    wahltagTermingerecht .feuerwehr ⟨2026, 1, 31⟩ = some .ja ∧
    wahltagTermingerecht .feuerwehr ⟨2026, 2, 1⟩ = some .offen ∧
    wahltagTermingerecht .feuerwehr ⟨2026, 2, 2⟩ = some .offen ∧
    wahltagTermingerecht .feuerwehr ⟨2026, 2, 3⟩ = some .nein ∧
    wahltagTermingerecht .bezirkAbschnittUnterabschnitt ⟨2026, 2, 14⟩ = some .nein ∧
    wahltagTermingerecht .bezirkAbschnittUnterabschnitt ⟨2026, 2, 15⟩ = some .ja ∧
    wahltagTermingerecht .betriebsausschuss ⟨2026, 2, 14⟩ = some .ja ∧
    wahltagTermingerecht .land ⟨2026, 4, 30⟩ = some .ja ∧
    wahltagTermingerecht .land ⟨2026, 5, 1⟩ = some .nein ∧
    wahltagTermingerecht .feuerwehr ⟨2027, 1, 15⟩ = none ∧
    wahltagTermingerecht .feuerwehr ⟨2016, 1, 1⟩ = none := by decide +kernel

theorem ausschreibung_grenzen_noe :
    ausschreibungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .ja ∧
    ausschreibungRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 2, 1⟩ = some .nein ∧
    wahlvorschlagGueltig true ⟨2027, 1, 25⟩ ⟨2027, 2, 1⟩ = some .ja ∧
    wahlvorschlagGueltig true ⟨2027, 1, 26⟩ ⟨2027, 2, 1⟩ = some .nein ∧
    wahlvorschlagGueltig false ⟨2027, 1, 20⟩ ⟨2027, 2, 1⟩ = some .nein := by decide +kernel

/-- **Zwei Jahre Ausbildung:** 1. März 2027 bis 1. März 2029; in der Verlängerung des § 87 Abs 11 vier. -/
theorem ausbildungsfrist_grenzen :
    ausbildungRechtzeitig ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ = some .ja ∧
    ausbildungRechtzeitig ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ = some .nein ∧
    ausbildungsfristJahre ⟨2018, 3, 12⟩ = 2 ∧ ausbildungsfristJahre ⟨2018, 3, 13⟩ = 4 ∧
    ausbildungsfristJahre ⟨2021, 6, 30⟩ = 4 ∧ ausbildungsfristJahre ⟨2021, 7, 1⟩ = 2 ∧
    ausbildungRechtzeitig ⟨2019, 3, 1⟩ ⟨2023, 3, 1⟩ = some .ja ∧
    ausbildungRechtzeitig ⟨2015, 3, 1⟩ ⟨2016, 3, 1⟩ = none := by decide +kernel

/-- **Misstrauen:** von 30 Stimmberechtigten ohne Betroffene braucht es 20. -/
theorem misstrauen_alle :
    misstrauenAusgesprochen true true 20 30 ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .ja ∧
    misstrauenAusgesprochen true true 19 30 ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .nein ∧
    misstrauenAusgesprochen true true 20 30 ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ = some .offen ∧
    misstrauenAusgesprochen true true 20 30 ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ = some .nein ∧
    misstrauenAusgesprochen true false 20 30 ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .nein ∧
    misstrauenAusgesprochen false true 20 30 ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .nein ∧
    misstrauensantragGueltig true 10 30 = true ∧ misstrauensantragGueltig true 9 30 = false ∧
    misstrauensantragGueltig false 30 30 = false := by decide +kernel

/-- **Ersatzwahl:** vier plus zwei Wochen (der 29. März 2027 ist der Ostermontag); 2020 beginnt die Frist am 1. Juli. -/
theorem ersatzwahl_grenzen_noe :
    ersatzwahlAusschreibungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = some .ja ∧
    ersatzwahlAusschreibungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = some .nein ∧
    ersatzwahlAusschreibungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 31⟩ = some .ja ∧
    ersatzwahlAusschreibungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 4, 1⟩ = some .nein ∧
    ersatzwahlBeginn ⟨2020, 2, 13⟩ = ⟨2020, 2, 13⟩ ∧ ersatzwahlBeginn ⟨2020, 2, 14⟩ = ⟨2020, 7, 1⟩ ∧
    ersatzwahlBeginn ⟨2020, 7, 1⟩ = ⟨2020, 7, 1⟩ ∧
    ersatzwahlRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 10⟩ ⟨2027, 3, 24⟩ = some .ja ∧
    ausschreibungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 24⟩ = some .nein ∧
    ersatzwahlRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 4, 3⟩ ⟨2027, 4, 19⟩ = some .ja ∧
    ersatzwahlRechtzeitig ⟨2020, 3, 1⟩ ⟨2020, 3, 5⟩ ⟨2020, 7, 10⟩ = some .ja ∧
    ersatzwahlRechtzeitig ⟨2020, 2, 20⟩ ⟨2020, 2, 21⟩ ⟨2020, 7, 10⟩ = some .offen ∧
    ersatzwahlRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 10⟩ ⟨2027, 3, 1⟩ = none ∧
    ersatzwahlRechtzeitig ⟨2020, 2, 1⟩ ⟨2020, 2, 29⟩ ⟨2020, 7, 10⟩ = none ∧
    ersatzwahlRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 10⟩ ⟨2027, 4, 14⟩ = some .offen ∧
    ersatzwahlRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 10⟩ ⟨2027, 4, 15⟩ = some .nein ∧
    ersatzwahlRechtzeitig ⟨2016, 1, 1⟩ ⟨2016, 1, 2⟩ ⟨2016, 1, 3⟩ = none := by decide +kernel

private def u : Ueberoertlich := ⟨⟨2026, 3, 1⟩, false, false, false⟩

theorem ablauf_beendet_nicht :
    ueberoertlichErlischt u .ablauf ⟨2027, 1, 1⟩ = some .nein ∧
    ueberoertlichErlischt u .zuruecklegung ⟨2027, 1, 1⟩ = some .ja ∧
    ueberoertlichErlischt u .zuruecklegung ⟨2031, 3, 1⟩ = some .ja ∧
    ueberoertlichErlischt u .zuruecklegung ⟨2031, 3, 2⟩ = some .nein ∧
    ueberoertlichErlischt { u with wiedergewaehlt := true, unterabschnitt := true } .zuruecklegung ⟨2032, 1, 1⟩
      = some .offen ∧
    ueberoertlichErlischt { u with vorherAndereFunktion := true } .enthebung ⟨2027, 1, 1⟩ = some .nein ∧
    ueberoertlichErlischt { u with wiedergewaehlt := true } .enthebung ⟨2027, 1, 1⟩ = some .offen ∧
    ueberoertlichErlischt { u with wiedergewaehlt := true, unterabschnitt := true } .enthebung ⟨2027, 1, 1⟩ = some .ja ∧
    ueberoertlichErlischt { u with erstwahl := ⟨2015, 3, 1⟩, unterabschnitt := true } .enthebung ⟨2020, 11, 1⟩ = some .nein ∧
    ueberoertlichErlischt { u with erstwahl := ⟨2015, 12, 1⟩, unterabschnitt := true } .enthebung ⟨2020, 11, 1⟩ = some .nein ∧
    ueberoertlichErlischt { u with erstwahl := ⟨2015, 12, 1⟩, unterabschnitt := true, wiedergewaehlt := true } .enthebung
      ⟨2020, 11, 1⟩ = some .offen ∧
    ueberoertlichErlischt u .enthebung ⟨2020, 10, 15⟩ = none := by decide

private def a : Ausschlussgruende := ⟨false, 0, .nein, 0, false, .nein, .nein, false, false⟩

theorem ausschluss_grenzen_noe :
    ausschlussMoeglich a ⟨2027, 1, 1⟩ = some .nein ∧
    ausschlussMoeglich { a with vorsatzstrafeMonate := 36 } ⟨2027, 1, 1⟩ = some .nein ∧
    ausschlussMoeglich { a with vorsatzstrafeMonate := 37 } ⟨2027, 1, 1⟩ = some .ja ∧
    ausschlussMoeglich { a with monateOhneTeilnahme := 11 } ⟨2027, 1, 1⟩ = some .nein ∧
    ausschlussMoeglich { a with monateOhneTeilnahme := 12 } ⟨2027, 1, 1⟩ = some .ja ∧
    ausschlussMoeglich { a with monateOhneTeilnahme := 12, wichtigeGruende := .ja } ⟨2027, 1, 1⟩ = some .nein ∧
    ausschlussMoeglich { a with brandstiftungVerurteilt := true } ⟨2027, 1, 1⟩ = some .ja ∧
    ausschlussMoeglich { a with brandstiftungVerurteilt := true, brandstiftungGetilgt := true } ⟨2027, 1, 1⟩ = some .offen ∧
    ausschlussMoeglich { a with vorsatzstrafeMonate := 48, vorsatzstrafeGetilgt := true } ⟨2027, 1, 1⟩ = some .offen ∧
    ausschlussMoeglich { a with vorsatzstrafeMonate := 36, vorsatzstrafeGetilgt := true } ⟨2027, 1, 1⟩ = some .nein ∧
    ausschlussMoeglich { a with eignungFehlt := .offen } ⟨2027, 1, 1⟩ = some .offen ∧
    ausschlussMoeglich a ⟨2020, 10, 15⟩ = none ∧ ausschlussMoeglich a ⟨2020, 10, 16⟩ = some .nein := by decide

example : anfechtungsfristEnde ⟨2027, 3, 1⟩ = some ⟨2027, 3, 30⟩ ∧ anfechtungsfristEnde ⟨2020, 10, 15⟩ = none := by
  decide +kernel

end AustrianLawLean.NOeFwG.Mitglieder
