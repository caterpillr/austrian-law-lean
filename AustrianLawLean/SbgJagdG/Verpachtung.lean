import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Salzburger Jagdgesetz 1993: Verpachtung der Gemeinschaftsjagd, Versteigerung, freies Übereinkommen, Kaution und Pachtzins (§§ 28 bis 34)

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (CC BY 4.0). Jagdgesetz 1993 (Gesetzesnummer 10000930): § 28
(`LSB40016901`), § 29 (`LSB40016902`), § 30 (`LSB40016903`), § 31 (`LSB40016904`), § 32 (`LSB40016905`), § 33
(`LSB40016906`), alle seit 1. März 2015; § 5 (`LSB12008330`); § 34 (`LSB40028884`, seit 1. Jänner 2025; davor `LSB40016907` mit 4 € statt 7 €).

* **§ 5:** „Das Jagdjahr entspricht dem Kalenderjahr. Die Jagdperiode beträgt neun Jahre.“
* **§ 28 Abs 2 (Auszug):** „ausgehend von 75 v. H. des bisherigen Pachtzinses“
* **§ 28 Abs 5 (Auszug):** „durch mindestens zweiwöchigen Anschlag vor dem Versteigerungstermin“
* **§ 29 Abs 4 (Auszug):** „insbesondere der letzte Ruf nach einer längeren, mindestens fünf Minuten währenden Pause zu erfolgen.“
* **§ 29 Abs 6 (Auszug):** „wobei in der Ausschreibung der Ausrufpreis auf die Hälfte des bisherigen herabzusetzen ist.“
* **§ 30 Abs 1 (Auszug):** „Der Beschluß muß der Jagdbehörde spätestens sechs Monate vor Beginn der nächsten Pachtperiode angezeigt werden.“
* **§ 30 Abs 2 (Auszug):** „Die Zustimmung gilt als erteilt, wenn nicht von mindestens der Hälfte der Grundeigentümer, oder von so vielen Grundeigentümern, daß diese zusammen mindestens die Hälfte der Grundflächen gemäß § 19 Abs. 1 besitzen, binnen vier Wochen ab der Kundmachung beim Gemeindeamt schriftlich oder mündlich zu Protokoll dagegen Widerspruch erhoben wird.“
* **§ 31 Abs 2 (Auszug):** „Eine Ausfertigung des Pachtvertrages ist innerhalb von vier Wochen nach Unterfertigung der Jagdbehörde vorzulegen“
* **§ 32 Abs 1:** „Der Pächter der Gemeinschaftsjagd oder von Teilen einer Gemeinschaftsjagd hat innerhalb von vier Wochen nach Abschluß des Pachtvertrages eine Kaution im Betrag eines Jahrespachtschillings zu leisten.“
* **§ 32 Abs 5 (Auszug):** „Die Kaution ist dem Pächter sechs Monate nach Ablauf der Pachtzeit zurückzustellen“
* **§ 33 Abs 1:** „Der Pachtzins ist im Jänner des jeweiligen Kalenderjahres an die Jagdkommission zu entrichten.“
* **§ 34 Abs 3 (Auszug):** „daß Beträge unter 7 €, die nicht innerhalb von acht Wochen nach Ablauf der Einspruchsfrist“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Funktionen mit `stichtag` rechnen nur ab dem Beginn der zitierten Fassung (1. März 2015, § 34 ab 1. Jänner 2025 für die
7 €, vom 1. März 2015 bis dahin mit 4 €) und sagen davor `none`. Pachtverträge, die vor dem 1. Jänner 1994 geschlossen
wurden, richten sich nach dem Jagdgesetz 1977 (§ 161 Abs 5); das Modell meint nur spätere. Die Fristfunktionen antworten für
Anlässe vor dem 1. März 2015 mit `offen`: Die früheren Fassungen der §§ 28 und 30 bis 34 wurden nicht gelesen.

## Frühjahr 2020

§ 1 Abs 1 COVID-19-VwBG (`NOR40222502`) unterbrach in anhängigen Verwaltungsverfahren laufende Fristen bis 30. April 2020;
§ 2 Abs 1 Z 1 (`NOR40222503`) rechnet die Zeit vom 22. März bis 30. April 2020 nicht in Fristen für verfahrenseinleitende
Anträge ein. Ob die folgenden Schritte darunter fallen, ist nicht entschieden: Widerspruch, Antrag auf Unwirksamerklärung,
Anzeige des neuen Beschlusses, Vorlage des Vertrags und des geänderten Vertrags, Beschwerde gegen die Anteile. Ein sonst
verspäteter Tag bis zum verlängerten Ende (spätestens das ab dem 1. Mai neu gerechnete) ist dort `offen`
(`unterbrechung2020`).

Nicht geändert: Die Kaution (§ 32), der Pachtzins und die Nachzahlung (§ 33) sind Zahlungen an die Jagdkommission als
Verpächterin, also weder Fristen eines Verwaltungsverfahrens noch Anträge. Die zurückberechneten Termine der §§ 28 Abs 2 und
30 Abs 1 liegen vor der jeweils nächsten Jagdperiode (1. Jänner 2025 und 2034) und berühren 2020 nicht. Das Begehren der
kleinen Anteile (§ 34 Abs 3) wird nicht gerechnet, sondern eingegeben.

## Rechtsprechung

Abfrage der Rechtssätze des VwGH unter „JagdG Slbg 1993“ am 28. Dezember 2026. VwGH 99/03/0012, ECLI:AT:VWGH:1999:1999030012.X01:
Für die Zustimmung zu einem neuerlichen Beschluss nach § 30 Abs 4 gelten Abs 2 und 3, und die Unwirksamerklärung setzt den
Antrag eines Grundeigentümers voraus, der Widerspruch erhoben hat (`unwirksamerklaerungAntrag`). Zu den §§ 24, 28, 29 und 31
bis 34: keine Treffer.

## Befunde

* **Genau die Hälfte reicht zum Verhindern:** Widerspricht die Hälfte der Eigentümer oder gehört den Widersprechenden die
  Hälfte der Fläche, gilt die Zustimmung nicht als erteilt (`widerspruch_haelfte_sbg`).
* **Schweigen ist Zustimmung** (`schweigen_ist_zustimmung`).
* **Nach einer erfolglosen Versteigerung wird der Ausrufpreis halbiert** (`ausrufpreis_halbiert`).
* **Seit 2025 verfallen nicht behobene Anteile unter 7 € statt unter 4 €** (`verfall_grenze_sbg`).

## Nicht modelliert

* Eine Neufestsetzung des Betrags des § 34 Abs 3 durch Verordnung der Landesregierung: nicht gesucht.
* § 24 (Grundsatz der ungeteilten Verpachtung; Abs 2 letzter Satz: Zupachtverträge enden mit dem vorzeitigen Ende der Pacht
  im angrenzenden Gebiet), § 30 Abs 3 Satz 4 bis 6 (Feststellung binnen vier Wochen, Rücknahme der Widersprüche), § 28 Abs 3 und 4 (Inhalt der Pachtbedingungen), § 29 Abs 3, 5 und 7 bis 9.
* § 30 Abs 3 Satz 1 und 3 (Inhalt des Widerspruchs, Miteigentümer: als Zahl der Stimmen und Fläche Eingabe).
* § 31 Abs 1 (Inhalt des Vertrags außer der Schriftlichkeit) und Abs 3 (Kosten), § 32 Abs 2 und 3, § 34 Abs 2, 4 und 5.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28 bis 34 Salzburger Jagdgesetz 1993 (Versteigerung, freies Übereinkommen, Kaution, Pachtzins) | `widerspruch_haelfte_sbg`, `ausrufpreis_halbiert`

namespace AustrianLawLean.SbgJagdG.Verpachtung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristfunktion rechtzeitigAvgOderArt5)

/-- Beginn der Fassungen der §§ 28 bis 33. -/
def seit2015 : Datum := ⟨2015, 3, 1⟩
/-- Beginn der Fassung des § 34 mit 7 €. -/
def seit2025 : Datum := ⟨2025, 1, 1⟩

/-- Für Anlässe vor der gelesenen Fassung sagt das Modell nichts. -/
def ab2015 (anlass : Datum) (w : Wertung) : Wertung := if Datum.lt anlass seit2015 then .offen else w

open AustrianLawLean.Grundlagen.GrundverkehrFrist (offenBis beruehrt2020 verlaengertAntrag spaeter)

/-- Frühjahr 2020 (§ 1 Abs 1 und § 2 Abs 1 Z 1 COVID-19-VwBG): Läuft eine Frist, die am `ereignis` beginnt und rechnerisch
am `ende` endet, in den 22. März bis 30. April 2020, wird aus `nein` ein `offen`, solange `tag` nicht nach dem verlängerten
Ende liegt. `neu` ist das Ende einer ab dem 1. Mai 2020 neu laufenden Frist. -/
def unterbrechung2020 (ereignis ende neu tag : Datum) (w : Wertung) : Wertung :=
  offenBis w (beruehrt2020 ereignis ende)
    (AustrianLawLean.Grundlagen.GrundverkehrFrist.endeAvgOderArt5 (spaeter (verlaengertAntrag ereignis ende) neu)) tag

/-- Frist einer Leistung aus dem Pachtverhältnis: § 903 ABGB bzw. Art 5 EuFrÜb (**Lesart**: zivilrechtliche Frist; beim
Karfreitag offen). -/
def bisZivil (ende tag : Datum) : Wertung :=
  if Datum.lt ende ⟨2000, 1, 1⟩ then .offen else
    (Fristfunktion.zivilrecht.ende argKalender ende.toTag).rechtzeitig tag.toTag

/-! ## Versteigerung (§§ 28 und 29) -/

/-- § 28 Abs 2 Satz 2: Die Pachtbedingungen sind spätestens vier Monate vor Beginn der nächsten Periode vorzulegen; die
Periode beginnt am 1. Jänner `beginnJahr` (**Lesart**: letzter Tag 31. August des Vorjahres). Zurückberechnete Frist: nie
später; fällt der 31. August auf einen freien Tag, ist die Vorlage bis zum vorangehenden Werktag rechtzeitig und danach bis
zum rechnerischen Tag offen. -/
def pachtbedingungenRechtzeitig (beginnJahr : Nat) (vorgelegt : Datum) : Wertung :=
  if Datum.lt vorgelegt seit2015 || decide (beginnJahr ≤ 2000) then .offen else
    (Fristfunktion.rueckwaertsBehoerde.ende argKalender (⟨beginnJahr - 1, 8, 31⟩ : Datum).toTag).rechtzeitig vorgelegt.toTag

/-- § 28 Abs 2 Satz 3: Ausrufpreis, wenn die Behörde ihn festlegt: ausgehend von 75 % des bisherigen Pachtzinses (Cent,
abgerundet; „unter Bedachtnahme“ auf die Verhältnisse kann die Behörde abweichen). -/
def ausrufpreisAusgang (bisherCent : Nat) : Nat := bisherCent * 75 / 100

/-- § 28 Abs 5: Anschlag mindestens zwei Wochen vor dem Versteigerungstermin (Tage ohne den Anschlagtag). -/
def anschlagAusreichend (anschlag termin : Datum) : Bool := Datum.le (Datum.plusTage anschlag 14) termin

/-- § 29 Abs 2: Zulassung als Bieter. -/
structure Bieter where
  /-- Das Vadium (Höhe des Ausrufpreises) ist erlegt, in Cent. -/
  vadiumCent : Nat
  /-- Nachweise nach § 29 Abs 2 lit a bis c erbracht (Jahresjagdkarte, kein Verweigerungsgrund, Jagdleiter). -/
  nachweise : Bool

/-- § 29 Abs 2: zugelassen ist nur, wer das Vadium erlegt und die Nachweise erbracht hat. -/
def zugelassen (ausrufCent : Nat) (b : Bieter) : Bool := decide (ausrufCent ≤ b.vadiumCent) && b.nachweise

/-- § 29 Abs 4: Der letzte Ruf erst nach einer Pause von mindestens fünf Minuten. -/
def letzterRufZulaessig (pauseSekunden : Nat) : Bool := decide (300 ≤ pauseSekunden)

/-- § 29 Abs 6: Findet sich kein Bieter, wird neu ausgeschrieben, mit der Hälfte des bisherigen Ausrufpreises (Cent,
abgerundet). -/
def neuerAusrufpreis (bisherCent : Nat) : Nat := bisherCent / 2

/-- § 29 Abs 4 und 6: Kommt die Versteigerung zustande: ein Anbot mindestens in Höhe des Ausrufpreises. **Annahme**: `anbote`
sind nur die Anbote zugelassener, nach §§ 25 und 26 zur Jagdpacht geeigneter Bieter; die übrigen bleiben nach § 28 Abs 1
außer Betracht. -/
def zuschlagMoeglich (ausrufCent : Nat) (anbote : List Nat) : Bool := anbote.any (ausrufCent ≤ ·)

/-! ## Freies Übereinkommen (§ 30) -/

/-- § 30 Abs 1: Der Beschluss muss spätestens sechs Monate vor Beginn der nächsten Periode (1. Jänner `beginnJahr`)
angezeigt sein (**Lesart**: letzter Tag 30. Juni des Vorjahres; zurückberechnet wie bei § 28 Abs 2). Zu spät:
Versteigerung. -/
def beschlussRechtzeitig (beginnJahr : Nat) (angezeigt : Datum) : Wertung :=
  if Datum.lt angezeigt seit2015 || decide (beginnJahr ≤ 2000) then .offen else
    (Fristfunktion.rueckwaertsBehoerde.ende argKalender (⟨beginnJahr - 1, 6, 30⟩ : Datum).toTag).rechtzeitig angezeigt.toTag

/-- Die Widersprüche gegen den Beschluss: Zahl der Eigentümer (Miteigentümer einer Fläche zählen als eine Stimme, § 30
Abs 3 Satz 2) und ihre Fläche (bei Miteigentum nur der Anteil) in Quadratmetern. Gezählt werden die nach § 19 Abs 1
vertretenen Eigentümer und ihre Grundflächen, also ohne Flächen, auf denen die Jagd ruht. -/
structure Widerspruch where
  /-- Zahl der nach § 19 Abs 1 vertretenen Grundeigentümer (Stimmen). -/
  eigentuemer : Nat
  /-- Widersprechende Eigentümer. -/
  gegen : Nat
  /-- Grundflächen nach § 19 Abs 1 insgesamt, in Quadratmetern (nicht gerundet). -/
  flaeche : Nat
  /-- Fläche der Widersprechenden. -/
  gegenFlaeche : Nat

/-- § 30 Abs 2 Satz 2: Die Zustimmung gilt als erteilt, wenn weder die Hälfte der Eigentümer noch Eigentümer mit der
Hälfte der Fläche widersprochen haben. -/
def zustimmungErteilt (w : Widerspruch) : Bool :=
  !(decide (w.eigentuemer ≤ 2 * w.gegen)) && !(decide (w.flaeche ≤ 2 * w.gegenFlaeche))

/-- § 30 Abs 2 Satz 2 und Abs 3: Widerspruch binnen vier Wochen ab Kundmachung (**Lesart**: Ende nach § 33 AVG oder Art 5
EuFrÜb). -/
def widerspruchRechtzeitig (kundmachung eingebracht : Datum) : Wertung :=
  ab2015 kundmachung (unterbrechung2020 kundmachung (Datum.plusTage kundmachung 28) (Datum.plusTage ⟨2020, 5, 1⟩ 28) eingebracht
    (rechtzeitigAvgOderArt5 (Datum.plusTage kundmachung 28) eingebracht))

/-- § 30 Abs 4 Satz 1 und 2: Antrag auf Unwirksamerklärung: nur ein Grundeigentümer, der Widerspruch erhoben hat (VwGH
99/03/0012), binnen vier Wochen ab der Kundmachung der Feststellung. -/
def unwirksamerklaerungAntrag (widersprochen : Bool) (feststellung antrag : Datum) : Wertung :=
  ab2015 feststellung ((Wertung.ofBool widersprochen).und (unterbrechung2020 feststellung (Datum.plusTage feststellung 28)
    (Datum.plusTage ⟨2020, 5, 1⟩ 28) antrag (rechtzeitigAvgOderArt5 (Datum.plusTage feststellung 28) antrag)))

/-- § 30 Abs 4 Satz 3: neuer Beschluss binnen zwölf Wochen nach Rechtskraft des Unwirksamerklärungsbescheids. -/
def neuerBeschlussRechtzeitig (rechtskraft angezeigt : Datum) : Wertung :=
  ab2015 rechtskraft (unterbrechung2020 rechtskraft (Datum.plusTage rechtskraft 84) (Datum.plusTage ⟨2020, 5, 1⟩ 84) angezeigt
    (rechtzeitigAvgOderArt5 (Datum.plusTage rechtskraft 84) angezeigt))

/-! ## Vertrag, Kaution, Pachtzins (§§ 31 bis 33) -/

/-- § 31 Abs 1: Mündliche Vereinbarungen sind unwirksam. Über schriftliche sagt der Satz nichts (`offen`; unwirksam sind etwa
auch die des § 28 Abs 4 lit b und § 35 Abs 1). -/
def vereinbarungWirksam (stichtag : Datum) (schriftlich : Bool) : Option Wertung :=
  if Datum.lt stichtag seit2015 then none else some (if schriftlich then .offen else .nein)

/-- § 31 Abs 2: Vorlage binnen vier Wochen nach Unterfertigung. -/
def vertragVorgelegtRechtzeitig (unterfertigt vorgelegt : Datum) : Wertung :=
  ab2015 unterfertigt (unterbrechung2020 unterfertigt (Datum.plusTage unterfertigt 28) (Datum.plusTage ⟨2020, 5, 1⟩ 28) vorgelegt
    (rechtzeitigAvgOderArt5 (Datum.plusTage unterfertigt 28) vorgelegt))

/-- § 31 Abs 4: Ein geänderter Vertrag binnen drei Monaten ab dem Auftrag. -/
def geaenderterVertragRechtzeitig (auftrag vorgelegt : Datum) : Wertung :=
  ab2015 auftrag (unterbrechung2020 auftrag (Datum.plusMonate auftrag 3) (Datum.plusMonate ⟨2020, 5, 1⟩ 3) vorgelegt
    (rechtzeitigAvgOderArt5 (Datum.plusMonate auftrag 3) vorgelegt))

/-- § 32 Abs 1: Die Kaution (ein Jahrespachtzins) ist binnen vier Wochen nach Abschluss zu leisten. -/
def kautionRechtzeitig (abschluss geleistet : Datum) : Wertung :=
  ab2015 abschluss (bisZivil (Datum.plusTage abschluss 28) geleistet)

/-- § 32 Abs 4: Muss die Kaution ergänzt werden? Ja, wenn sie infolge ihrer Verwendung unter den jährlichen Pachtzins
gesunken ist. Liegt sie aus anderem Grund darunter (etwa höherer Pachtzins), sagt der Absatz nichts (`offen`). -/
def ergaenzungNoetig (kautionCent zinsCent : Nat) (durchVerwendung : Bool) : Wertung :=
  if kautionCent < zinsCent then (if durchVerwendung then .ja else .offen) else .nein

/-- § 32 Abs 4: Ergänzung auf die ursprüngliche Höhe binnen vier Wochen nach schriftlicher Aufforderung (**Annahme**: die
Aufforderung der Jagdkommission war schriftlich). -/
def ergaenzungRechtzeitig (aufforderung geleistet : Datum) : Wertung :=
  ab2015 aufforderung (bisZivil (Datum.plusTage aufforderung 28) geleistet)

/-- § 32 Abs 5: Die Kaution ist sechs Monate nach Ablauf der Pachtzeit zurückzustellen, soweit sie nicht beansprucht
wird: der Betrag in Cent. -/
def rueckzustellen (kautionCent beanspruchtCent : Nat) : Nat := kautionCent - beanspruchtCent

/-- § 32 Abs 5: Fälligkeit der Rückstellung: sechs Monate nach Ablauf (das rechnerische Datum). -/
def rueckstellungFaellig (ablauf : Datum) : Datum := Datum.plusMonate ablauf 6

/-- § 33 Abs 1: Der Pachtzins eines Jahres ist im Jänner zu entrichten (**Lesart**: bis 31. Jänner, Ende am freien Tag nach
§ 903 ABGB). -/
def pachtzinsRechtzeitig (jahr : Nat) (gezahlt : Datum) : Wertung :=
  ab2015 ⟨jahr, 1, 31⟩ (bisZivil ⟨jahr, 1, 31⟩ gezahlt)

/-- § 33 Abs 2: Nachzahlung binnen vier Wochen nach der Aufforderung (**Annahme**: sie war schriftlich). -/
def nachzahlungRechtzeitig (aufforderung gezahlt : Datum) : Wertung :=
  ab2015 aufforderung (bisZivil (Datum.plusTage aufforderung 28) gezahlt)

/-! ## Verteilung des Pachtzinses (§ 34) -/

/-- § 34 Abs 3: Die Grenze in Cent, unter der nicht begehrte Anteile verfallen, am Stichtag. -/
def verfallGrenzeCent (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag seit2015 then none else if Datum.lt stichtag seit2025 then some 400 else some 700

/-- § 34 Abs 3: Verfällt ein Anteil zugunsten der Jagdkommission? Nur unter der Grenze und nur, wenn er nicht binnen acht
Wochen begehrt wurde. `stichtag` wählt die Grenze (4 € oder 7 €); welcher Tag dafür zählt, wenn die Frist über den
Jahreswechsel 2024/2025 läuft, ist nicht geregelt gelesen und muss der Aufrufer entscheiden. -/
def anteilVerfaellt (stichtag : Datum) (anteilCent : Nat) (begehrtRechtzeitig : Bool) : Option Bool :=
  (verfallGrenzeCent stichtag).map fun g => decide (anteilCent < g) && !begehrtRechtzeitig

/-- § 34 Abs 3 Satz 1: Beschwerde gegen die Anteile binnen acht Wochen ab der Kundmachung. -/
def anteilBeschwerdeRechtzeitig (kundmachung eingebracht : Datum) : Wertung :=
  ab2015 kundmachung (unterbrechung2020 kundmachung (Datum.plusTage kundmachung 56) (Datum.plusTage ⟨2020, 5, 1⟩ 56) eingebracht
    (rechtzeitigAvgOderArt5 (Datum.plusTage kundmachung 56) eingebracht))

/-! ## Sätze und Beispiele -/

/-- § 30 Abs 2: Schon die Hälfte der Eigentümer oder die Hälfte der Fläche verhindert die Zustimmung, ein Weniger nicht. -/
theorem widerspruch_haelfte_sbg :
    zustimmungErteilt ⟨10, 5, 100, 0⟩ = false ∧ zustimmungErteilt ⟨10, 4, 100, 50⟩ = false ∧
    zustimmungErteilt ⟨10, 4, 100, 49⟩ = true := by decide

/-- § 30 Abs 2: Widerspricht niemand, gilt die Zustimmung als erteilt, für jede Zahl von Eigentümern und jede Fläche. -/
theorem schweigen_ist_zustimmung (e f : Nat) (he : 0 < e) (hf : 0 < f) : zustimmungErteilt ⟨e, 0, f, 0⟩ = true := by
  simp [zustimmungErteilt]; omega
example : zustimmungErteilt ⟨17, 0, 420, 0⟩ = true := schweigen_ist_zustimmung 17 420 (by decide) (by decide)

/-- § 29 Abs 6: Der neue Ausrufpreis ist die Hälfte, auf den ganzen Cent abgerundet. -/
theorem ausrufpreis_halbiert (p : Nat) : 2 * neuerAusrufpreis p ≤ p ∧ p ≤ 2 * neuerAusrufpreis p + 1 := by
  unfold neuerAusrufpreis; omega
example : neuerAusrufpreis 100000 = 50000 := by decide
/-- § 28 Abs 2: 75 % von 1 000 Euro. -/
example : ausrufpreisAusgang 100000 = 75000 := by decide
/-- § 29 Abs 2 und 4: ein Cent unter dem Ausrufpreis genügt nicht. -/
example : zugelassen 100000 ⟨100000, true⟩ = true ∧ zugelassen 100000 ⟨99999, true⟩ = false ∧
    zugelassen 100000 ⟨100000, false⟩ = false ∧ zuschlagMoeglich 100000 [99999] = false ∧
    zuschlagMoeglich 100000 [99999, 100000] = true ∧ letzterRufZulaessig 300 = true ∧ letzterRufZulaessig 299 = false := by decide
/-- § 28 Abs 5: 14 Tage Anschlag, 13 sind zu wenig. -/
example : anschlagAusreichend ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = true ∧ anschlagAusreichend ⟨2026, 6, 2⟩ ⟨2026, 6, 15⟩ = false := by
  decide +kernel
/-- § 28 Abs 2 und § 30 Abs 1 vor der Periode ab 1. Jänner 2034: 31. August und 30. Juni 2033 sind Mittwoch und Donnerstag. -/
example : pachtbedingungenRechtzeitig 2034 ⟨2033, 8, 31⟩ = .ja ∧ pachtbedingungenRechtzeitig 2034 ⟨2033, 9, 1⟩ = .nein ∧
    beschlussRechtzeitig 2034 ⟨2033, 6, 30⟩ = .ja ∧ beschlussRechtzeitig 2034 ⟨2033, 7, 1⟩ = .nein := by decide +kernel
/-- Zurückgerechnet auf einen freien Tag: Der 31. August 2042 ist ein Sonntag, der 30. Juni 2040 ein Samstag. Bis zum Freitag
davor rechtzeitig, am freien Tag offen, danach zu spät. -/
example : pachtbedingungenRechtzeitig 2043 ⟨2042, 8, 29⟩ = .ja ∧ pachtbedingungenRechtzeitig 2043 ⟨2042, 8, 31⟩ = .offen ∧
    pachtbedingungenRechtzeitig 2043 ⟨2042, 9, 1⟩ = .nein ∧ beschlussRechtzeitig 2041 ⟨2040, 6, 29⟩ = .ja ∧
    beschlussRechtzeitig 2041 ⟨2040, 6, 30⟩ = .offen ∧ beschlussRechtzeitig 2041 ⟨2040, 7, 2⟩ = .nein := by decide +kernel
/-- Anlässe vor dem 1. März 2015 bleiben offen. -/
example : widerspruchRechtzeitig ⟨2014, 3, 3⟩ ⟨2014, 3, 10⟩ = .offen ∧
    kautionRechtzeitig ⟨2015, 2, 27⟩ ⟨2015, 3, 2⟩ = .offen := by decide +kernel
/-- Vier Wochen ab Kundmachung am 2. März 2026 enden am Montag, 30. März. -/
example : widerspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = .ja ∧ widerspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = .nein ∧
    unwirksamerklaerungAntrag true ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = .ja ∧
    unwirksamerklaerungAntrag false ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = .nein ∧
    vertragVorgelegtRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = .ja ∧
    geaenderterVertragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja ∧
    geaenderterVertragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = .nein ∧
    neuerBeschlussRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 26⟩ = .ja ∧
    neuerBeschlussRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 27⟩ = .nein := by decide +kernel
/-- § 33: Der 31. Jänner 2026 ist ein Samstag, die Zahlung am Montag, 2. Februar, ist noch rechtzeitig. -/
example : pachtzinsRechtzeitig 2026 ⟨2026, 2, 2⟩ = .ja ∧ pachtzinsRechtzeitig 2026 ⟨2026, 2, 3⟩ = .nein ∧
    kautionRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = .ja ∧ kautionRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = .nein ∧
    ergaenzungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = .ja ∧ nachzahlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = .nein := by
  decide +kernel
/-- § 31 und § 32. -/
example : vereinbarungWirksam ⟨2026, 1, 1⟩ false = some .nein ∧ vereinbarungWirksam ⟨2026, 1, 1⟩ true = some .offen ∧
    vereinbarungWirksam ⟨2015, 2, 28⟩ true = none ∧ ergaenzungNoetig 999 1000 true = .ja ∧
    ergaenzungNoetig 1000 1000 true = .nein ∧ ergaenzungNoetig 999 1000 false = .offen ∧
    rueckzustellen 100000 30000 = 70000 ∧ rueckzustellen 100000 120000 = 0 ∧
    rueckstellungFaellig ⟨2026, 12, 31⟩ = ⟨2027, 6, 30⟩ := by decide +kernel

/-- § 34 Abs 3: 6,99 € verfallen (seit 2025), 7 € nicht; 2024 galt die Grenze 4 €. -/
theorem verfall_grenze_sbg :
    anteilVerfaellt ⟨2025, 1, 1⟩ 699 false = some true ∧ anteilVerfaellt ⟨2025, 1, 1⟩ 700 false = some false ∧
    anteilVerfaellt ⟨2024, 12, 31⟩ 399 false = some true ∧ anteilVerfaellt ⟨2024, 12, 31⟩ 400 false = some false := by
  decide
example : anteilVerfaellt ⟨2026, 1, 1⟩ 100 true = some false ∧ anteilVerfaellt ⟨2014, 1, 1⟩ 100 false = none ∧
    anteilBeschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ = .ja ∧
    anteilBeschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 28⟩ = .nein := by decide +kernel

/-- Kundmachung am 2. März 2020: Die vier Wochen endeten am 30. März, mitten im Frühjahr 2020. Ein Widerspruch am 2. April ist
offen, auch noch am 29. Mai (vier Wochen ab dem 1. Mai), am 2. Juni nicht mehr. Ebenso die anderen Verfahrensschritte. -/
example : widerspruchRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 4, 2⟩ = .offen ∧ widerspruchRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 5, 29⟩ = .offen ∧
    widerspruchRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 6, 2⟩ = .nein ∧ unwirksamerklaerungAntrag true ⟨2020, 3, 2⟩ ⟨2020, 4, 2⟩ = .offen ∧
    unwirksamerklaerungAntrag false ⟨2020, 3, 2⟩ ⟨2020, 4, 2⟩ = .nein ∧ vertragVorgelegtRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 4, 2⟩ = .offen ∧
    geaenderterVertragRechtzeitig ⟨2019, 12, 30⟩ ⟨2020, 4, 2⟩ = .offen ∧ neuerBeschlussRechtzeitig ⟨2020, 1, 7⟩ ⟨2020, 4, 2⟩ = .offen ∧
    anteilBeschwerdeRechtzeitig ⟨2020, 2, 3⟩ ⟨2020, 4, 2⟩ = .offen ∧ kautionRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 4, 2⟩ = .nein := by
  decide +kernel

/-- Letzte Tage der neu ab dem 1. Mai 2020 gerechneten Fristen: bis dahin offen, danach verspätet. -/
example : vertragVorgelegtRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 5, 29⟩ = .offen ∧ vertragVorgelegtRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 5, 30⟩ = .nein ∧
    geaenderterVertragRechtzeitig ⟨2019, 12, 30⟩ ⟨2020, 8, 3⟩ = .offen ∧ geaenderterVertragRechtzeitig ⟨2019, 12, 30⟩ ⟨2020, 8, 4⟩ = .nein ∧
    neuerBeschlussRechtzeitig ⟨2020, 1, 7⟩ ⟨2020, 7, 24⟩ = .offen ∧ neuerBeschlussRechtzeitig ⟨2020, 1, 7⟩ ⟨2020, 7, 25⟩ = .nein ∧
    anteilBeschwerdeRechtzeitig ⟨2020, 2, 3⟩ ⟨2020, 6, 26⟩ = .offen ∧ anteilBeschwerdeRechtzeitig ⟨2020, 2, 3⟩ ⟨2020, 6, 27⟩ = .nein := by
  decide +kernel

/-- Außerhalb 2020: am letzten Tag rechtzeitig, am Tag danach nicht. -/
example : vertragVorgelegtRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = .ja ∧ vertragVorgelegtRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = .nein ∧
    geaenderterVertragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja ∧ geaenderterVertragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = .nein ∧
    neuerBeschlussRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 5, 26⟩ = .ja ∧ neuerBeschlussRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 5, 27⟩ = .nein ∧
    anteilBeschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ = .ja ∧ anteilBeschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 28⟩ = .nein := by
  decide +kernel

/-- Fristen, die an einem Dienstag oder Mittwoch enden: ein Tag weniger oder mehr ändert das Ergebnis. -/
example : widerspruchRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 31⟩ = .ja ∧ widerspruchRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 1⟩ = .nein ∧
    unwirksamerklaerungAntrag true ⟨2026, 3, 3⟩ ⟨2026, 3, 31⟩ = .ja ∧ unwirksamerklaerungAntrag true ⟨2026, 3, 3⟩ ⟨2026, 4, 1⟩ = .nein ∧
    vertragVorgelegtRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 31⟩ = .ja ∧ vertragVorgelegtRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 1⟩ = .nein ∧
    neuerBeschlussRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 5, 27⟩ = .ja ∧ neuerBeschlussRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 5, 28⟩ = .nein ∧
    anteilBeschwerdeRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 28⟩ = .ja ∧ anteilBeschwerdeRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 29⟩ = .nein ∧
    unwirksamerklaerungAntrag true ⟨2020, 3, 2⟩ ⟨2020, 5, 29⟩ = .offen ∧ unwirksamerklaerungAntrag true ⟨2020, 3, 2⟩ ⟨2020, 5, 30⟩ = .nein := by
  decide +kernel

end AustrianLawLean.SbgJagdG.Verpachtung
