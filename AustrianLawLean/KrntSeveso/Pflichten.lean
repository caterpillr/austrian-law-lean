import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Seveso-Betriebegesetz 2015: Fristen und Höchstabstände der Betreiberpflichten (§§ 4 bis 8, 10, 12, 16, 17)

Kärntner Seveso-Betriebegesetz 2015 (K-SBG 2015), Gesetzesnummer `20000274`, Landesrecht Kärnten. Quelle: RIS (CC BY 4.0).
Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die Fassung gilt seit 2. Dezember 2015 (§ 19 Abs 1: Inkrafttreten am Tag nach der Kundmachung; RIS: `LKT40010426`, § 0). Vor diesem Tag
antwortet `fristAm` mit `none` (die Abstandsfunktionen haben keinen Stichtag); die Vorgängerregelung (K-SBG, LGBl. Nr. 62/2003) ist nicht modelliert.

Die Fassung seit 1. September 2022 (RIS) ändert §§ 1, 2, 4, 7, 11, 13, 18 und 19. Für die hier modellierten Fristen gilt die
Fassung 2015 und 2027 gleich: § 4 Abs 2 Z 2 (ein Jahr, `LKT40010410`) und § 7 Abs 1 (mindestens alle fünf Jahre, `LKT40010413`) wurden
im Wortlaut der Fassung 2015 gelesen. §§ 5, 6, 8, 10, 12, 16 und 17 sind seit 2015 unverändert (RIS).

## Anwendungsbereich

§ 1 Abs 4 Satz 2 nimmt Betriebe aus, die der Gewerbeordnung 1994, dem Abfallwirtschaftsgesetz 2002 oder dem Mineralrohstoffgesetz
unterliegen. Das Modell prüft das nicht; die Anwendung muss vorher feststellen, dass der Betrieb unter das Gesetz fällt. Die Klasse
(untere oder obere) ist Eingabe. Sicherheitsbericht (§ 6 Abs 1), Notfallplan (§ 8 Abs 1) und die Information der Öffentlichkeit nach § 10 Abs 3 und 4 gelten nur für Betriebe der oberen Klasse;
`frist` und die Abstandsfunktionen prüfen die Klasse nicht.

## Lesarten

* **Fristende an einem freien Tag.** Das Gesetz ordnet keine Verschiebung an. Ob § 33 Abs 2 AVG eingreift, ist eine offene Lesart:
  `ja` bis zum rechnerischen Ende, `offen` nur bis zum nächsten Werktag, wenn das Ende auf einen freien Tag fällt, danach `nein`
  (`Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`). Die Hemmungen im Frühjahr 2020 sind nicht gerechnet: die hier
  nachgerechneten festen Termine liegen 2015 und 2016.
* **Bestehende Betriebe (§ 17).** § 17 Satz 1 verlangt die Angaben nach § 4 Abs 1 Z 1, 3 und 4 bis 31. Dezember 2015; nur diese Angaben
  setzt das Modell für die Mitteilung an (`bestehend`, `mitteilung`). Nach § 17 Satz 3 sind die übrigen Unterlagen nur nachzureichen, soweit
  sie der Behörde noch nicht übermittelt oder nicht mehr aktuell sind: die Fristen für bestehende Betriebe setzen voraus, dass das der Fall
  ist (Annahme, keine Eingabe). Für Ergänzungen zu § 4 Abs 1 Z 2 und 5 verweist Satz 4 auf § 4 Abs 2 Z 2, dessen Zeitpunkt hier nicht
  gerechnet wird. Für das Sicherheitskonzept verweist Satz 4 „sinngemäß“ auf § 5 Abs 2 (ein Jahr); ob das Jahr am 1. Juni 2015 (§ 2 Z 6)
  oder am 2. Dezember 2015 (§ 19 Abs 1) beginnt, sagt der Text nicht: `frist` gibt dafür `none`, `konzeptBestehendGewahrt` antwortet
  bis 1. Juni 2016 `ja`, bis 2. Dezember 2016 `offen`, danach `nein`.
* **Zählweise.** „Frist von einem Jahr ab dem Zeitpunkt“ rechnet das Modell als Jahrestag (`plusJahre`), ohne den Anfangstag mitzuzählen.
  Das ist eine Lesart; der Text setzt keine Zählweise fest.
* **Inspektionsabstand (§ 12 Abs 4 Satz 2).** Der Abstand gilt nur, soweit die Behörde im Inspektionsprogramm nichts anderes festgelegt
  hat (Eingabe `anderesFestgelegt`); ist das `ja` oder `offen`, ist das Ergebnis `offen`. Ein bedeutender Verstoß verlangt nach § 12 Abs 5
  Satz 2 eine zusätzliche Inspektion binnen sechs Monaten.

## Rechtsprechung

Für das Kärntner Seveso-Betriebegesetz 2015 wurde in den Rechtssätzen von VwGH, LVwG Kärnten, VfGH und Justiz
(`judikatur "Seveso-Betriebegesetz"`, je Gericht) keine Entscheidung gefunden; ebenso nicht für den Titel mit ‚Seveso‘ beim LVwG. Die
Suche zählt nicht als Beleg dafür, dass es keine Entscheidung gibt.

## Befunde

* Die Mitteilung eines sonstigen Betriebs hat ein Jahr, der Sicherheitsbericht zwei Jahre Zeit (`fristAm`, Beispiel unten).
* Ein Betrieb der oberen Klasse muss nach dem Grundfall jährlich, einer der unteren Klasse alle drei Jahre vor Ort überprüft werden
  (`inspektionsabstand`). Ein Abstand von zwei Jahren ist für die untere Klasse eingehalten, für die obere nicht (Beispiel unten).
* Nach dem rechnerischen Ende antwortet das Modell `nein`; `offen` bleibt nur die Zeit bis zum nächsten Werktag, wenn das Ende auf
  einen freien Tag fällt (`fristGewahrt`).

## Nicht modelliert

* Eine Verordnung nach § 14 K-SBG 2015: Eine Titelsuche im RIS am 1. Jänner 2027 fand keine; das ist kein Beleg, dass es keine gibt.
* § 1 Abs 4: Ausschluss der Betriebe nach GewO 1994, AWG 2002 und MinroG (siehe Anwendungsbereich).
* § 2 Z 1 bis 3: die Mengen der Anlage 5 zur Gewerbeordnung 1994 (Betrieb der unteren oder oberen Klasse) sind Eingabe, nicht Tabelle.
* § 1 bis § 3, § 9, § 11, § 13 bis § 15 und § 19 Abs 2 bis 4: Zuständigkeit, Informationsaustausch, Genehmigungsverfahren, Untersagung
  und Verordnungsermächtigung enthalten keine Frist mit Rechtsfolge, die hier zu rechnen wäre.
* § 19 Abs 5: der Bericht der Landesregierung an den Bund (bis 1. Juni 2019, danach alle vier Jahre) hat keine Rechtsfolge für Betreiber.
* § 4 Abs 4 und § 13 Abs 4: Untersagung und Mitteilung „im Voraus“ haben keine Zahl.
* § 5 und § 6: Umsetzung und Inhalt des Sicherheitskonzepts und Sicherheitsberichts (nur ihre Fristen sind modelliert); § 7 Abs 2 (Änderung
  des Betriebs) hat keine Zahl außer „vor Durchführung“; § 7 Abs 1 Satz 2 bis 4 (Aufforderung und Überprüfung nach einem schweren Unfall)
  ist nicht modelliert.
* § 10 Abs 3 Z 2 und Abs 5: Zugänglichkeit des Berichts für die Öffentlichkeit (keine Frist).
* § 16 Abs 1: Tatbestände der Verwaltungsübertretung; die Höchststrafe (Abs 2) ist modelliert (`strafeZulaessig`).

## Zuordnung der Absätze (Prüfung)

@nicht-modelliert p4/abs1: Inhalt der Mitteilung (Z 1 bis 5): keine Frist, die hier zu rechnen wäre.
@nicht-modelliert p4/abs3: Änderungsmitteilung vor einer wesentlichen Änderung: der Text setzt keinen Zeitraum, nur „vor“.
@nicht-modelliert p4/abs4: Mitteilung von Änderungen und Schließung „im Voraus“: keine Zahl.
@nicht-modelliert p4/abs5: Meldung nach einem schweren Unfall „unverzüglich“: keine Zahl, Verordnung nach § 14.
@nicht-modelliert p5/abs1: Inhalt und Nachweis des Sicherheitskonzepts: nur seine Frist ist modelliert (`frist`).
@nicht-modelliert p5/abs3: Umsetzung durch ein Managementsystem, Ersatz für die untere Klasse: keine Frist.
@nicht-modelliert p6/abs1: Inhalt des Sicherheitsberichts nach Verordnung: keine Frist.
@nicht-modelliert 20000274/p7@LKT40016923/abs2: Änderung des Betriebs: die Überprüfung hat keine Zahl, nur „vor Durchführung“.
@nicht-modelliert p10/abs1: Auskunft auf Verlangen der Behörde: keine Frist.
@nicht-modelliert p10/abs2: elektronische Zugänglichkeit der Informationen nach Anhang V: „ständig“, keine Frist.
@nicht-modelliert p10/abs3/z2: Zugänglichkeit des Sicherheitsberichts auf Anfrage: keine Frist.
@nicht-modelliert p10/abs5: Ausnahme für Geschäfts- und Betriebsgeheimnisse: keine Frist.
@nicht-modelliert p12/abs1: Pflicht zu einem Überwachungssystem: keine Zahl.
@nicht-modelliert p12/abs2: Inhalt des Inspektionssystems: keine Zahl.
@nicht-modelliert p12/abs3: Inhalt des Inspektionsplans (Aufzählung): keine Frist.
@nicht-modelliert p16/abs1: Tatbestände der Verwaltungsübertretung: keine Frist; die Strafhöhe in Abs 2 ist modelliert.
@nicht-modelliert 20000274/p7@LKT40016923/abs1/satz2: Aufforderung und Anlass der Überprüfung des Sicherheitsberichts; gerechnet ist nur der Abstand von fünf Jahren.
@nicht-modelliert 20000274/p7@LKT40016923/abs1/z1: Überprüfung nach einem schweren Unfall: zusätzlich zum Abstand, ohne Frist in Zahlen; nicht gerechnet.
@nicht-modelliert 20000274/p7@LKT40016923/abs1/z2: Überprüfung auf eigene Initiative oder Aufforderung bei neuen Erkenntnissen: Anlass ohne Zahl.
@nicht-modelliert 20000274/p7@LKT40016923/abs1/s1: Folge der Anlässe (überprüfen, aktualisieren, der Behörde unverzüglich übermitteln): keine Zahl.
@nicht-modelliert p10/abs3/satz1: Einleitung: Pflicht des Betreibers der oberen Klasse; gerechnet ist die Wiederholung alle fünf Jahre (Z 1).
@nicht-modelliert p10/abs4/satz1: Inhalt der Informationen an die Öffentlichkeit.
@nicht-modelliert p10/abs4/satz2: Reichweite der Informationspflicht (Gebäude und Gebiete).
@nicht-modelliert p10/abs4/satz4: Reichweite über die Landesgrenze hinaus.
@nicht-modelliert p12/abs4/satz1: Pflicht der Behörde, ein Inspektionsprogramm zu erstellen; ob etwas anderes festgelegt ist, ist Eingabe.
@nicht-modelliert p12/abs4/satz3: Kriterien der Risikobewertung.
@nicht-modelliert p12/abs4/z1: Kriterium der Bewertung.
@nicht-modelliert p12/abs4/z2: Kriterium der Bewertung.
@nicht-modelliert p12/abs5/satz1: nicht routinemäßige Inspektion bei Beschwerden und Unfällen so bald wie möglich: keine Zahl.
@nicht-modelliert p12/abs6/satz1: Niederschrift über die Überprüfung.
@nicht-modelliert p12/abs6/satz3: Maßnahmen binnen angemessenem Zeitraum: keine Zahl, ein Versäumnis wird nicht bewertet.
@nicht-modelliert p12/abs6/satz5: Wahrung von Geschäfts- und Betriebsgeheimnissen.

@key p4/abs2
@key p5/abs2
@key p6/abs2
@key p8/abs2
@key p17
-/
-- Modultabelle: Kärntner Seveso-Betriebegesetz 2015: Fristen, Höchstabstände, Strafe (§§ 4 bis 8, 10, 12, 16, 17) | `inspektion_programm_offen`, `sicherheitsbericht_bestehend_fest`

namespace AustrianLawLean.KrntSeveso.Pflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung (§ 19 Abs 1, RIS: seit 2. Dezember 2015). -/
def geltungsbeginn : Datum := ⟨2015, 12, 2⟩

/-- Betrieb der unteren oder der oberen Klasse (§ 2 Z 2 und Z 3). Die Mengen der Anlage 5 zur GewO 1994 sind nicht Teil des Modells;
die Klasse ist Eingabe. -/
inductive Klasse where
  | untere
  | obere
  deriving DecidableEq, Repr

/-- Art des Betriebs nach § 2 Z 5 bis 7: `neu` (am oder nach 1. Juni 2015 erfasst), `bestehend` (§ 2 Z 6), `sonstig` (§ 2 Z 7). -/
inductive Betriebsart where
  | neu
  | bestehend
  | sonstig
  deriving DecidableEq, Repr

/-- Die Pflichten, für die das Gesetz eine Frist setzt. -/
inductive Pflicht where
  /-- § 4 Abs 2: Mitteilung an die Behörde. -/
  | mitteilung
  /-- § 5 Abs 2: Sicherheitskonzept. -/
  | sicherheitskonzept
  /-- § 6 Abs 2: Sicherheitsbericht (nur Betriebe der oberen Klasse). -/
  | sicherheitsbericht
  /-- § 8 Abs 2: interner Notfallplan (nur Betriebe der oberen Klasse). -/
  | notfallplan
  deriving DecidableEq, Repr

/-- Gilt die Fassung am Stichtag (§ 19 Abs 1)? -/
def gilt (stichtag : Datum) : Bool := Datum.le geltungsbeginn stichtag

/-- Das Ende der Frist einer Pflicht, ohne Verschiebung (Kopf, Lesart ‚Fristende ohne Verschiebung‘). Die Klasse prüft die
Funktion nicht (Kopf, Anwendungsbereich).

* `neu`: „binnen einer angemessenen Frist vor Inbetriebnahme“ (§ 4 Abs 2 Z 1, § 5 Abs 2 Z 1, § 6 Abs 2 Z 1, § 8 Abs 2 Z 1):
  kein Datum, also `none`.
* `bestehend`: Mitteilung bis 31. Dezember 2015 (§ 17 Satz 1, nur die Angaben Z 1, 3 und 4); Sicherheitsbericht und Notfallplan bis
  1. Juni 2016 (§ 6 Abs 2 Z 2, § 8 Abs 2 Z 2). Das Sicherheitskonzept hat nur den Verweis „sinngemäß“ aus § 17, also `none`.
* `sonstig`: ein Jahr ab dem Tag, an dem der Betrieb in den Geltungsbereich fällt (§ 4 Abs 2 Z 2, § 5 Abs 2 Z 2, § 8 Abs 2 Z 3),
  beim Sicherheitsbericht zwei Jahre (§ 6 Abs 2 Z 3).

@key p4/abs2/z2
@key p5/abs2/z2
@key p6/abs2/z3
@key p8/abs2 -/
def frist (p : Pflicht) (a : Betriebsart) (beginn : Datum) : Option Datum :=
  match a, p with
  | .neu, _ => none
  | .bestehend, .mitteilung => some ⟨2015, 12, 31⟩
  | .bestehend, .sicherheitskonzept => none
  | .bestehend, .sicherheitsbericht => some ⟨2016, 6, 1⟩
  | .bestehend, .notfallplan => some ⟨2016, 6, 1⟩
  | .sonstig, .sicherheitsbericht => some (beginn.plusJahre 2)
  | .sonstig, _ => some (beginn.plusJahre 1)

/-- Die Frist am Stichtag: vor dem Geltungsbeginn gibt es keine Frist dieser Fassung (`none`). -/
def fristAm (stichtag : Datum) (p : Pflicht) (a : Betriebsart) (beginn : Datum) : Option Datum :=
  if gilt stichtag then frist p a beginn else none

/-- Ist eine Frist gewahrt, wenn die Handlung am Tag `eingang` erfolgt? `ja` bis zum rechnerischen Ende, `offen` bis zum nach § 33
Abs 2 AVG verschobenen Ende, danach `nein` (Lesart, Kopf). Ohne Datum `offen`. -/
def fristGewahrt (f : Option Datum) (eingang : Datum) : Wertung :=
  match f with
  | none => .offen
  | some d => rechtzeitigMitOderOhneVerschiebung d eingang

/-- § 17 Satz 4 mit § 5 Abs 2: die Frist für das fehlende oder nicht aktuelle Sicherheitskonzept eines bestehenden Betriebs. Das Jahr
beginnt am 1. Juni 2015 oder am 2. Dezember 2015 (Kopf): `ja` bis 1. Juni 2016, `nein` nach dem 2. Dezember 2016, dazwischen `offen`.

@key p17 -/
def konzeptBestehendGewahrt (eingang : Datum) : Wertung :=
  if Datum.le eingang ⟨2016, 6, 1⟩ then .ja
  else if fristGewahrt (some ⟨2016, 12, 2⟩) eingang = .nein then .nein
  else .offen

/-- Höchstabstand: die nächste Handlung liegt höchstens `monate` Monate nach der letzten. Am Ende des Abstands gilt dasselbe wie bei
`fristGewahrt`. Verwendet für § 7 Abs 1 (fünf Jahre), § 8 Abs 1 (drei Jahre), § 10 Abs 3 Z 1 und Abs 4 (fünf Jahre), § 12 Abs 4
(ein bzw. drei Jahre), § 12 Abs 5 (sechs Monate) und § 12 Abs 6 (vier Monate). -/
def hoechstabstand (monate : Nat) (letzte naechste : Datum) : Wertung :=
  fristGewahrt (some (letzte.plusMonate monate)) naechste

/-- Vor-Ort-Abstand der Inspektionen (§ 12 Abs 4 Satz 2): höchstens ein Jahr bei der oberen, drei Jahre bei der unteren Klasse, außer
die Behörde hat im Inspektionsprogramm anderes festgelegt (`anderesFestgelegt`; dann oder wenn das offen ist, `offen`).

@key p12/abs4/satz2 -/
def inspektionsabstand (anderesFestgelegt : Wertung) (k : Klasse) (letzte naechste : Datum) : Wertung :=
  match anderesFestgelegt, k with
  | .nein, .obere => hoechstabstand 12 letzte naechste
  | .nein, .untere => hoechstabstand 36 letzte naechste
  | _, _ => .offen

/-- § 7 Abs 1 Satz 1: das Sicherheitskonzept oder der Sicherheitsbericht ist mindestens alle fünf Jahre zu überprüfen.

@key 20000274/p7@LKT40016923/abs1/satz1 -/
def ueberpruefungAlleFuenfJahre (letzte naechste : Datum) : Wertung := hoechstabstand 60 letzte naechste

/-- § 8 Abs 1: der interne Notfallplan ist spätestens alle drei Jahre zu überprüfen, zu erproben und erforderlichenfalls zu
aktualisieren. Gilt nur für Betriebe der oberen Klasse
(Annahme, nicht geprüft).

@key p8/abs1 -/
def notfallplanAlleDreiJahre (letzte naechste : Datum) : Wertung := hoechstabstand 36 letzte naechste

/-- § 10 Abs 3 Z 1 und Abs 4 Satz 3: die Information der Öffentlichkeit ist längstens alle fünf Jahre zu wiederholen. Gilt nur für
Betriebe der oberen Klasse (Annahme, nicht geprüft).

@key p10/abs3/z1
@key p10/abs4/satz3 -/
def informationAlleFuenfJahre (letzte naechste : Datum) : Wertung := hoechstabstand 60 letzte naechste

/-- § 12 Abs 5 Satz 2: nach einem bedeutenden Verstoß findet die zusätzliche Inspektion längstens sechs Monate nach der
vorhergehenden statt (Annahme: der Verstoß ist festgestellt).

@key p12/abs5/satz2 -/
def zusatzinspektionSechsMonate (vorige naechste : Datum) : Wertung := hoechstabstand 6 vorige naechste

/-- § 12 Abs 6 Satz 2: die Behörde teilt ihre Schlussfolgerungen innerhalb von vier Monaten nach der Inspektion mit.

@key p12/abs6/satz2 -/
def schlussfolgerungVierMonate (inspektion mitteilung : Datum) : Wertung := hoechstabstand 4 inspektion mitteilung

/-- § 12 Abs 6 Satz 4: innerhalb von vier Monaten nach der Vor-Ort-Überprüfung gibt die Behörde im Internet bekannt, wann sie
stattfand.

@key p12/abs6/satz4 -/
def bekanntgabeVierMonate (inspektion bekanntgabe : Datum) : Wertung := hoechstabstand 4 inspektion bekanntgabe

/-- § 16 Abs 2: Geldstrafe bis 10 000 Euro, in Cent.

@key p16/abs2 -/
def strafObergrenzeCent : Nat := 1000000

/-- Ist eine Geldstrafe in Cent nach § 16 Abs 2 zulässig? -/
def strafeZulaessig (cent : Nat) : Bool := decide (cent ≤ strafObergrenzeCent)

/-! ## Sätze -/

/-- Beispiel: ein sonstiger Betrieb, der am 1. März 2027 unter das Gesetz fällt, muss die Mitteilung bis zum 1. März 2028 (Mittwoch)
übermitteln; am 2. März 2028 ist die Frist versäumt. -/
example : fristGewahrt (fristAm ⟨2027, 6, 1⟩ .mitteilung .sonstig ⟨2027, 3, 1⟩) ⟨2028, 3, 1⟩ = .ja := by decide +kernel

example : fristGewahrt (fristAm ⟨2027, 6, 1⟩ .mitteilung .sonstig ⟨2027, 3, 1⟩) ⟨2028, 3, 2⟩ = .nein := by decide +kernel

/-- Ende am Samstag, 4. März 2028: am Montag, 6. März, `offen`, am 7. März `nein`. -/
example : fristGewahrt (fristAm ⟨2027, 6, 1⟩ .mitteilung .sonstig ⟨2027, 3, 4⟩) ⟨2028, 3, 6⟩ = .offen := by decide +kernel

example : fristGewahrt (fristAm ⟨2027, 6, 1⟩ .mitteilung .sonstig ⟨2027, 3, 4⟩) ⟨2028, 3, 7⟩ = .nein := by decide +kernel

/-- Sicherheitskonzept eines bestehenden Betriebs: die beiden möglichen Fristenden. -/
example : konzeptBestehendGewahrt ⟨2016, 6, 1⟩ = .ja ∧ konzeptBestehendGewahrt ⟨2016, 6, 2⟩ = .offen ∧
    konzeptBestehendGewahrt ⟨2016, 12, 2⟩ = .offen ∧ konzeptBestehendGewahrt ⟨2016, 12, 3⟩ = .nein := by decide +kernel

/-- Der Sicherheitsbericht eines sonstigen Betriebs hat zwei Jahre Zeit, die Mitteilung nur eines. -/
example : frist .sicherheitsbericht .sonstig ⟨2027, 3, 1⟩ = some ⟨2029, 3, 1⟩ := by decide

example : frist .mitteilung .sonstig ⟨2027, 3, 1⟩ = some ⟨2028, 3, 1⟩ := by decide

/-- Grenzfall § 17: Ein bestehender Betrieb muss die Mitteilung bis zum 31. Dezember 2015 vorlegen, der Sicherheitsbericht bis zum
1. Juni 2016, unabhängig vom Tag, an dem die Frist beginnt. -/
example : fristAm ⟨2027, 1, 1⟩ .mitteilung .bestehend ⟨2015, 12, 2⟩ = some ⟨2015, 12, 31⟩ := by decide

example : fristAm ⟨2027, 1, 1⟩ .sicherheitsbericht .bestehend ⟨2015, 12, 2⟩ = some ⟨2016, 6, 1⟩ := by decide

/-- Vor dem Geltungsbeginn gibt es keine Frist dieser Fassung (`none`); am Geltungsbeginn gilt sie. -/
example : fristAm ⟨2015, 12, 1⟩ .mitteilung .sonstig ⟨2015, 12, 1⟩ = none := by decide

example : gilt ⟨2015, 12, 2⟩ = true := by decide

/-- Beispiel: die Überprüfung alle fünf Jahre. Das Ende ist der 1. Jänner 2030 (Feiertag): am 2. Jänner `offen`, am 3. Jänner `nein`. -/
example : ueberpruefungAlleFuenfJahre ⟨2025, 1, 1⟩ ⟨2030, 1, 1⟩ = .ja := by decide +kernel

example : ueberpruefungAlleFuenfJahre ⟨2025, 1, 1⟩ ⟨2030, 1, 2⟩ = .offen := by decide +kernel

example : ueberpruefungAlleFuenfJahre ⟨2025, 1, 1⟩ ⟨2030, 1, 3⟩ = .nein := by decide +kernel

/-- Zwei Jahre seit der letzten Inspektion: für die untere Klasse eingehalten (drei Jahre), für die obere nicht (ein Jahr). Hat das
Inspektionsprogramm anderes festgelegt, ist das Ergebnis `offen`. -/
example : inspektionsabstand .nein .untere ⟨2025, 1, 1⟩ ⟨2027, 1, 1⟩ = .ja := by decide +kernel

example : inspektionsabstand .nein .obere ⟨2025, 1, 1⟩ ⟨2027, 1, 1⟩ = .nein := by decide +kernel

example : inspektionsabstand .ja .obere ⟨2025, 1, 1⟩ ⟨2027, 1, 1⟩ = .offen := by decide +kernel

/-- Ein Betrieb der oberen Klasse, dessen Inspektion am 1. März 2027 war, muss die nächste bis 1. März 2028 haben. -/
example : inspektionsabstand .nein .obere ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja := by decide +kernel

/-- Die Höchststrafe nach § 16 Abs 2 ist 10 000 Euro; der Betrag selbst steht in Cent. -/
example : strafeZulaessig 1000000 = true := by decide

example : strafeZulaessig 1000001 = false := by decide

/-- Ein Inspektionsprogramm, das anderes festlegt oder bei dem das offen ist, lässt den Grundfall nicht anwenden. -/
theorem inspektion_programm_offen (w : Wertung) (h : w ≠ .nein) (k : Klasse) (a b : Datum) :
    inspektionsabstand w k a b = .offen := by
  cases w <;> cases k <;> first | rfl | exact absurd rfl h

/-- Ausgewiesen (entfaltet nur die Definition): Bestehende Betriebe: die Frist des Sicherheitsberichts ist der 1. Juni 2016, unabhängig
vom Beginn der Frist. -/
theorem sicherheitsbericht_bestehend_fest (b : Datum) :
    frist .sicherheitsbericht .bestehend b = some ⟨2016, 6, 1⟩ := rfl

end AustrianLawLean.KrntSeveso.Pflichten
