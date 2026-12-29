import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Patientenentschädigungsgesetz: Entschädigung, Höchstbetrag, Antragsfristen (§§ 3, 5 PatEntschG Stmk)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer `20000022`): § 3 (`LST40020014`, seit 9. Juni 2016), § 5
(`LST40020016`, seit 9. Juni 2016). Die Vorfassungen (`LST40000188`, `LST40000190`, bis 8. Juni 2016) sind nicht gelesen; für Tage
davor antwortet jede Funktion `offen`. Quelle: Rechtsinformationssystem des Bundes (RIS) bzw. Landesrecht Steiermark, CC BY 4.0.

**Was nicht modelliert ist.** Die Entscheidung über die Höhe nach schadenersatzrechtlichen Grundsätzen (§ 3 Abs 2 Satz 2) und die
Härtefall-Frage selbst (Satz 3) sind Wertungen, die von außen kommen. Die Rückerstattung nach § 5 Abs 5 bleibt ungeprüft; § 5 Abs 4 wird
nur als Lesart der Restsumme gerechnet (`abdeckungRestanspruch`). Die Pflicht zur Entscheidung „längstens binnen eines
Jahres“ (§ 5 Abs 6) ist eine Ordnungsvorschrift ohne genannte Folge und deshalb kein Ausschlussgrund. § 4 (Zusammensetzung) und § 6
(Geschäftsordnung) sind Organisation.

**Zählweise (Annahmen).** Die Frist „binnen drei Jahren von dem Zeitpunkt an, in welchem der Schaden der/dem Geschädigten bekannt wurde“ endet am
Jahrestag des Kenntnistages (`Datum.plusJahre`, Klemmregel für den 29. Februar). Ob ein Fristende auf einen Samstag, Sonntag oder
Feiertag verschoben wird, ist keine Frage des Gesetzes selbst: Die Funktionen nehmen die offene Lesart (§ 33 Abs 2 AVG oder keine
Verschiebung) über `rechtzeitigMitOderOhneVerschiebung`; zwischen den beiden Enden steht `offen`. Die Frist nach Abs 2 (sechs
Monate nach der Rechtskraft) wird ebenso gerechnet.

**Schaden „bekannt“.** Der Tag, an dem der Schaden der geschädigten Person bekannt wurde, ist eine Eingabe. Das Modell kann nicht
entscheiden, wann ein Schaden bekannt wird.

## Geltungsbeginn

§ 3 Abs 2 und § 5 gelten in der Fassung, die § 14 Abs 3 mit der Novelle LGBl. Nr. 66/2016 zum 9. Juni 2016 in Kraft setzt (RIS: `LST40020014`
und `LST40020016`). § 3 Abs 1 wurde 2012 geändert (§ 14 Abs 2) und ist im Modell mit demselben Stichtag gerechnet; vor dem 9. Juni 2016 steht `offen` (Vorsicht, kein Ausschluss). Übergangsregeln für Schäden gibt das Gesetz nicht; § 13 nennt den 1. Jänner 2001
als Inkrafttreten. Gelesen: §§ 13, 14 (Novellen) samt Anmerkungen.

**Zählweise der Frist in Zeiten von COVID-19.** Eine Frist, die zwischen 22. März und 30. April 2020 lief, ist `offen`, bis die Hemmung
gelesen ist (`beruehrtCovidFenster`, `antragAbs1`, `antragAbs2`; Abs 2 nur für die Frist nach der Rechtskraft).

Die Funktionen mit Stichtag antworten ab dem 9. Juni 2016 (`fassungStichtag`), davor `offen`.

## Rechtsprechung

Suche nach dem Titel ‚Patientenentschädigungsgesetz‘ (Steiermark) im RIS ergab keinen Rechtssatz (Stand 29. Dezember 2026).

## Befunde

* **Die Frist des Abs 1 und die Nachfrist des Abs 2 sind verschiedene Wege:** Abs 2 öffnet nur, wenn das Urteil die Haftung als
  nicht oder nicht eindeutig gegeben nennt und die Klage deshalb abgewiesen wurde. Ohne solches Urteil bleibt von Abs 2 nur `nein`
  für diesen Weg; ob Abs 1 gilt, ändert das nicht (`antragRechtzeitig`).
* **Die Obergrenze von 35 000 Euro ist eine Grenze, kein fester Betrag** (`hoechstbetragSteht`): `ja` heißt nur, dass die Grenze
  der Zuerkennung nicht entgegensteht; darüber nur im Härtefall.

## Nicht modelliert

* § 1: Errichtung und Organe des Fonds, keine Rechtsfolge für Personen.
* § 2: Mittel des Fonds (Abs 1), Finanzmittel als Schranke der Zuerkennung (Abs 2 Satz 1), Übertragung in das Folgejahr (Abs 2 Satz 2).
Die Höhe im Einzelfall nach schadenersatzrechtlichen Grundsätzen (§ 3 Abs 2 Satz 2) und die Härtefall-Frage (Satz 3) sind Eingaben (`haerte`, Wertung).
* § 3 Abs 3: kein Rechtsanspruch; Aussage über die Zuerkennung, kein Tatbestand.
* § 4: Aufgaben und Zusammensetzung der Kommission.
* § 5 Abs 2a: Unterlagen und Entbindung von der Verschwiegenheit als Form des Ansuchens.
Die Anrechnung nach § 5 Abs 4 ist nur als Lesart der Restsumme gerechnet (`abdeckungRestanspruch`), die Frage, ob ein Anspruch die Entschädigung „abdeckt“, ist Wertung.
* § 5 Abs 5: Information und Pflicht zur Rückzahlung bei nachträglicher Drittleistung; die Höhe ist als Minimum in `rueckzahlungCent` gerechnet (Lesart).
* § 5 Abs 6: Entscheidung längstens binnen eines Jahres (Ordnungsvorschrift, keine Folge).
* § 6: Geschäftsordnung der Kommission (Beschlussfähigkeit, Abstimmung, Stimmenthaltung).
* § 7: Vorsitz.
* § 8: Aufsicht der Landesregierung.
* § 9: Geheimhaltung.
* § 10: Datenverarbeitung.
* § 11: Verpflichtungen der Krankenanstaltenträger (Überweisung der Beiträge, Auskunftspflicht).
* § 11a: Personenbezogene Bezeichnungen.
* § 13: Inkrafttreten 1. Jänner 2001; Schadenstag steht nicht im Gesetz als Grenze (anders als in Salzburg und Tirol).
* § 14: Inkrafttreten der Novellen.

-/

-- Modultabelle: §§ 3, 5 Steiermärkisches Patientenentschädigungsgesetz (Entschädigung, Höchstbetrag, Fristen, Sperre, Abdeckung) | `hoechstbetrag_grenze`, `abdeckung_null_wenn_voll`

namespace AustrianLawLean.StmkPatEG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Fassung gilt ab dem 9. Juni 2016 (`LST40020014`, `LST40020016`); davor `offen`. -/
def fassungStichtag : Datum := ⟨2016, 6, 9⟩

/-- Die Zeit 22. März bis 30. April 2020 (COVID-19-Hemmung, COVID-19-VwBG §§ 1, 2, 6): Ob sie für diese Frist gilt, ist nicht gelesen.
Berührt eine Frist diesen Zeitraum, antwortet das Modell `offen`. `von`, `bis`: Anfang und Ende der Frist. -/
def beruehrtCovidFenster (von bis : Datum) : Bool :=
  Datum.le von ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ bis

/-- Träger der Krankenanstalt (§ 3 Abs 1: „öffentlichen oder privaten gemeinnützigen Krankenanstalten“). Tatsache, nicht Wertung. -/
inductive Traeger where
  | oeffentlich
  | privatGemeinnuetzig
  | privatAndere
  deriving DecidableEq, Repr

/-- Die Krankenanstalt ist öffentlich oder privat gemeinnützig (§ 3 Abs 1). Bei `privatAndere` fehlt der Tatbestand: `nein`. -/
def traegerTatbestand (t : Traeger) : Wertung :=
  match t with
  | .privatAndere => .nein
  | _ => .ja

/-- § 3 Abs 1: Schaden durch Behandlung in einer Krankenanstalt, und entweder die Haftung des Rechtsträgers ist nicht eindeutig
gegeben (Z 1) oder sie fehlt bei einer seltenen, schwerwiegenden Komplikation mit erheblicher Schädigung (Z 2). `haftungUnklar` und
`seltenSchwerErheblich` sind Wertungen; `ja` heißt „steht fest“. `ja` heißt hier: der Tatbestand des Abs 1 ist erfüllt.
‚haftungNichtGegeben‘ ist die Haftung ‚nicht gegeben‘ (Z 2); die Wertungen stehen als Eingaben. Stelle: § 3 Abs 1. -/
def voraussetzung (stichtag : Datum) (t : Traeger) (haftungUnklar haftungNichtGegeben seltenSchwerErheblich : Wertung) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else Wertung.und (traegerTatbestand t)
    (Wertung.oder haftungUnklar (Wertung.und haftungNichtGegeben seltenSchwerErheblich))

/-- § 3 Abs 2 Satz 1: „bis zu 35.000 Euro“, in Cent 3 500 000. -/
def hoechstbetragCent : Nat := 3500000

/-- § 3 Abs 2 Satz 1 und 3: Der Betrag (in Cent) bleibt bis zur Höchstgrenze; darüber nur in besonders gelagerten Härtefällen
(`haerte`). `ja` heißt: die Höchstgrenze steht der Zuerkennung nicht entgegen; `nein` heißt: über der Grenze ohne Härtefall.
Vor dem 9. Juni 2016 `offen`.
Stelle: § 3 Abs 2. -/
def hoechstbetragSteht (stichtag : Datum) (betragCent : Nat) (haerte : Wertung) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else if betragCent ≤ hoechstbetragCent then .ja
  else haerte

/-- § 5 Abs 5: Die Rückzahlung ist höchstens der erhaltene Betrag und höchstens die nachträgliche Drittleistung (Lesart: Minimum, in Cent).
Stelle: § 5 Abs 5. -/
def rueckzahlungCent (erhaltenCent drittleistungCent : Nat) : Nat := min erhaltenCent drittleistungCent

/-- Die Restsumme, die nach § 5 Abs 4 nach Abzug eines Schadenersatzes bleibt (Lesart des Wortes „insoweit“: der Betrag wird
um den Schadenersatz gemindert; Cent, nicht unter 0). Eine Lesart, kein Befund des Gesetzes über die Höhe.
Stelle: § 5 Abs 4. -/
def abdeckungRestanspruch (zuLeistendCent schadenersatzCent : Nat) : Nat :=
  zuLeistendCent - schadenersatzCent

/-- § 5 Abs 1 Satz 2: „binnen drei Jahren von dem Zeitpunkt an, in welchem der Schaden … bekannt wurde“. Das Ende ist der
Jahrestag des Kenntnistages (`Datum.plusJahre`). `ja`: das Ansuchen geht bis zum rechnerischen Ende ein; `nein`: nach dem Ende,
das auch ein Verschiebungsrahmen nicht mehr deckt; dazwischen `offen` (Verschiebung nach § 33 Abs 2 AVG oder nicht, offene Lesart).
Stelle: § 5 Abs 1. -/
def antragAbs1 (stichtag kenntnis eingang : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else if beruehrtCovidFenster kenntnis (kenntnis.plusJahre 3) then
    (if Datum.le eingang (kenntnis.plusJahre 3) then .ja else .offen)
  else Fristende.rechtzeitigMitOderOhneVerschiebung (kenntnis.plusJahre 3) eingang

/-- § 5 Abs 2: Nach Ablauf der Frist des Abs 1 ist ein Ansuchen innerhalb von sechs Monaten nach der Rechtskraft eines Urteils (`urteilRechtskraft`; gleichartige Entscheidungen der Schlichtungsstellen zählen nach Abs 2 Satz 2 ebenso)
möglich, das die Klage abweist, weil die Haftung für einen Behandlungsschaden nicht oder nicht eindeutig gegeben ist
(`abweisungWegenHaftung`). Ohne Urteil (`urteilRechtskraft = none`) ist dieser Weg zu: `nein` nur für diesen Weg, nicht für Abs 1.
Stelle: § 5 Abs 2. -/
def antragAbs2 (stichtag : Datum) (urteilRechtskraft : Option Datum) (eingang : Datum) (abweisungWegenHaftung : Wertung) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else match urteilRechtskraft with
    | none => .nein
    | some rk =>
      if beruehrtCovidFenster rk (rk.plusMonate 6) then
        Wertung.und abweisungWegenHaftung (if Datum.le eingang (rk.plusMonate 6) then .ja else .offen)
      else Wertung.und abweisungWegenHaftung (Fristende.rechtzeitigMitOderOhneVerschiebung (rk.plusMonate 6) eingang)

/-- Das Ansuchen ist rechtzeitig nach Abs 1 oder nach Abs 2 (`oder`). -/
def antragRechtzeitig (stichtag kenntnis : Datum) (urteilRechtskraft : Option Datum) (eingang : Datum)
    (abweisungWegenHaftung : Wertung) : Wertung :=
  Wertung.oder (antragAbs1 stichtag kenntnis eingang) (antragAbs2 stichtag urteilRechtskraft eingang abweisungWegenHaftung)

/-- § 5 Abs 3: Solange ein Zivilgerichtsverfahren oder ein Verfahren bei den Schlichtungsstellen der Ärztekammer anhängig ist,
wird das Ansuchen nicht behandelt. `anhaengig` ist eine Tatsache. Ist es anhängig, `nein` (jetzt nicht zu behandeln); sonst `ja`.
Stelle: § 5 Abs 3. -/
def behandlungJetzt (stichtag : Datum) (anhaengig : Bool) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else if anhaengig then .nein else .ja

/-! ## Beispiele und Sätze -/

/-- Die Grenze: bis 3 500 000 Cent ja; darüber nur mit Härtefall (`ja`), ohne Härtefall `nein`, offen bleibt offen. -/
example : hoechstbetragSteht ⟨2020, 1, 1⟩ 3500000 .nein = .ja := by decide +kernel

example : hoechstbetragSteht ⟨2020, 1, 1⟩ 3500001 .nein = .nein := by decide +kernel

example : hoechstbetragSteht ⟨2020, 1, 1⟩ 3500001 .offen = .offen := by decide +kernel

example : hoechstbetragSteht ⟨2020, 1, 1⟩ 3500001 .ja = .ja := by decide +kernel

/-- Vor der Fassung vom 9. Juni 2016 ist nichts entschieden. -/
example : hoechstbetragSteht ⟨2016, 6, 8⟩ 4000000 .nein = .offen := by decide +kernel

/-- Jeder Betrag bis zur Grenze (einschließlich) ist ohne Härtefall zulässig. -/
theorem hoechstbetrag_grenze (s : Datum) (h : Datum.lt s fassungStichtag = false) (haerte : Wertung) (b : Nat) (hb : b ≤ hoechstbetragCent) :
    hoechstbetragSteht s b haerte = .ja := by
  unfold hoechstbetragSteht
  simp [h, hb]

/-- Beispiel für Abs 1: Kenntnis am 15. Juni 2020, Ende am 15. Juni 2023 (Donnerstag): der letzte Tag ist rechtzeitig, der nächste nicht. -/
example : antragAbs1 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2023, 6, 15⟩ = .ja := by decide +kernel

example : antragAbs1 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2023, 6, 16⟩ = .nein := by decide +kernel

/-- Ein Ende auf einen Samstag: Kenntnis am 10. Juni 2020 (Mittwoch), Ende am 10. Juni 2023 (Samstag): am Montag 12. Juni 2023 offen. -/
example : antragAbs1 ⟨2024, 1, 1⟩ ⟨2020, 6, 10⟩ ⟨2023, 6, 12⟩ = .offen := by decide +kernel

/-- COVID-Zeit: Kenntnis am 10. April 2018 lässt die Frist am 10. April 2021 enden, sie lief also in den 22. März bis 30. April 2020 hinein. Ein Antrag bis zum Fristende bleibt `ja`, danach `offen`. -/
example : antragAbs1 ⟨2026, 12, 29⟩ ⟨2018, 4, 10⟩ ⟨2021, 4, 10⟩ = .ja := by decide +kernel

example : antragAbs1 ⟨2026, 12, 29⟩ ⟨2018, 4, 10⟩ ⟨2021, 5, 10⟩ = .offen := by decide +kernel

/-- Abs 2 ohne Urteil ist für diesen Weg `nein`, Abs 1 bleibt davon unberührt. -/
example : antragAbs2 ⟨2024, 1, 1⟩ none ⟨2024, 1, 1⟩ .ja = .nein := by decide +kernel

/-- Abs 2: Urteil mit Abweisung wegen Haftung, Rechtskraft am 1. März 2024; das Ende nach sechs Monaten ist der 1. September 2024
(Sonntag). Eingang am 1. September ja; am 3. September nein (am 2. September bliebe es offen, wenn die Frist auf den Montag rückt). -/
example : antragAbs2 ⟨2025, 1, 1⟩ (some ⟨2024, 3, 1⟩) ⟨2024, 9, 1⟩ .ja = .ja := by decide +kernel

example : antragAbs2 ⟨2025, 1, 1⟩ (some ⟨2024, 3, 1⟩) ⟨2024, 9, 3⟩ .ja = .nein := by decide +kernel

/-- Ohne Abweisung wegen Haftung kein Weg nach Abs 2, auch innerhalb der Frist. -/
example : antragAbs2 ⟨2025, 1, 1⟩ (some ⟨2024, 3, 1⟩) ⟨2024, 8, 1⟩ .nein = .nein := by decide +kernel

/-- Abs 3: Ein anhängiges Verfahren hindert die Behandlung jetzt, ohne Verfahren ist sie möglich. -/
example : behandlungJetzt ⟨2025, 1, 1⟩ true = .nein := by decide +kernel

example : behandlungJetzt ⟨2025, 1, 1⟩ false = .ja := by decide +kernel

/-- Ist der Schadenersatz mindestens so hoch wie der zu leistende Betrag, bleibt nichts zu leisten. -/
theorem abdeckung_null_wenn_voll (z s : Nat) (h : z ≤ s) : abdeckungRestanspruch z s = 0 := by
  unfold abdeckungRestanspruch
  omega

example : abdeckungRestanspruch 1000000 400000 = 600000 := by decide +kernel

example : abdeckungRestanspruch 400000 1000000 = 0 := by decide +kernel

/-- Voraussetzung: privat, nicht gemeinnützig: `nein`, egal welche Wertung. -/
example : voraussetzung ⟨2020, 1, 1⟩ .privatAndere .ja .ja .ja = .nein := by decide +kernel

example : voraussetzung ⟨2020, 1, 1⟩ .oeffentlich .offen .offen .nein = .offen := by decide +kernel

example : voraussetzung ⟨2020, 1, 1⟩ .privatGemeinnuetzig .nein .ja .ja = .ja := by decide +kernel

end AustrianLawLean.StmkPatEG.Entschaedigung
