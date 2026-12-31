import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# NÖ Patienten- und Pflegeanwaltschaftsgesetz: Patienten-Entschädigungsfonds (§§ 6, 11, 12)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer `20001268`): § 6 (`LNO40044830`, seit 1. Jänner 2020), § 11
(`LNO40044835`, seit 1. Jänner 2020), § 12 (`LNO40044836`, seit 1. Jänner 2020). Nach § 18 Abs 1 tritt das Gesetz am 1. Jänner 2020
in Kraft. Vor diesem Tag antworten die Funktionen mit Stichtag `offen`: Die Vorfassung ist nicht gelesen. Die Fassung von § 11 Abs 3 hat
ihren Stichtag 1. Jänner 2020 (kein Übergang aus einer älteren Fassung im RIS).

**Was nicht modelliert ist.** Die Höhe im Einzelfall (§ 11 Abs 3 Satz 4) und die Härtefall-Frage (Satz 5) sind Wertungen, die von außen
kommen. Der Abstand von der Rückzahlung nach § 12 Abs 2 ist eine Befugnis mit Empfehlung der Kommission und wird nicht gerechnet. Die
Anwaltschaft (§§ 2 bis 5) ist Organisation und Verfahren, keine Rechenregel.

**Zählweise (Annahmen).** Die Frist „innerhalb eines Jahres nach Abschluss der außergerichtlichen Abklärung“ (§ 11 Abs 3 Satz 1;
nach Satz 2 ebenso ab Rechtskraft eines Schadenersatzprozesses) endet am Jahrestag des Abschlusstages (`Datum.plusJahre`). Die Verschiebung eines Fristendes an einem Samstag, Sonntag oder Feiertag
ist offen (`fristOffen`): Zwischen dem rechnerischen Ende und dem nächsten Werktag steht `offen`.
Der Verfall nach § 11 Abs 4 läuft ab dem Tag der Zuerkennung (Lesart: der Text nennt den Beginn nicht).

**Frühjahr 2020 (Lesart).** Berührt die Frist den Zeitraum vom 22. März bis 30. April 2020, rechnet das Modell nach § 2 Abs 1
COVID-19-VwBG. Ob diese Regel für Begehren nach § 11 gilt, ist nicht gelesen: Die Antwort bleibt bis zum verlängerten Ende `offen`.

**Schaden und Befassung (Lesart).** Die Befassung setzt nach § 11 Abs 1 eine außergerichtliche Prüfung voraus (Tatsache). Ein Schaden vor
dem 1. Jänner 2001 ist nach § 6 Abs 1 nicht erfasst (`schadenAb2001`). Der Anwaltschaft nach § 11 Abs 1 Satz 2 („Ebenso kann …“) steht
die seltene, schwerwiegende Komplikation als zweiter Weg offen; sie ist als Befugnis mit `ja`/`nein` gerechnet.

## Rechtsprechung

Suche nach dem Titel ‚NÖ Patienten- und Pflegeanwaltschaftsgesetz‘ im RIS (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz (Stand 29. Dezember
2026). Ein Rechtssatz, der über den Wortlaut hinausgeht, fehlt; die Zählweise der Frist ist eine Annahme und keine Auslegung.

## Geltungsbeginn

Die Funktionen mit Stichtag antworten ab dem 1. Jänner 2020 (`fassungStichtag`, § 18 Abs 1), davor `offen`. Der Schaden (`schaden`) ist
eine Tatsache für § 6 Abs 1; der Stichtag ist der Tag der Befassung.

## Befunde

* **Die Frist von § 11 Abs 3 und der Verfall nach Abs 4 sind verschiedene Fristen:** Die eine begrenzt den Antrag, die andere die
  Entgegennahme einer schon zugesprochenen Summe (`antragsfrist`, `entgegennahmeFrist`).
* **Die Obergrenze von 30 000 Euro ist eine Grenze, kein fester Betrag** (`hoechstbetragSteht`): `ja` heißt nur, dass die Grenze der
  Zuerkennung nicht entgegensteht; darüber nur im Härtefall.

## Nicht modelliert

* § 1: Zweck und Begriffe der Anwaltschaft.
* § 2 bis § 5: Aufgaben und Organe der Anwaltschaft.
* § 11 Abs 3: Die Entschädigung ist einmalig; das ist keine Eingabe.
* § 6 Abs 2: Name, Rechtspersönlichkeit und Sitz des Fonds.
* § 7: Fondsmittel, Übertragung in das Folgejahr, Verwaltungskosten.
* § 8 bis § 10: Organe und Zusammensetzung der Entschädigungskommission, Geschäftsordnung, Aufwandsersatz.
* § 11 Abs 5: kein Rechtsanspruch (Aussage ohne Tatbestand).
* § 12 Abs 2: Abstand von der Rückzahlung (Befugnis nach Empfehlung).
* § 13: Mitwirkungspflichten der Krankenanstalten; § 14: Aufsicht; § 15: Datenverarbeitung und Aufbewahrung.
* § 16: Abgabenbefreiung; § 17: Übergangsbestimmung zu den Organen; § 18 Abs 2 bis 4: Verfassungsbestimmung und Novelle von 2025.

-/

-- Modultabelle: §§ 6, 11, 12 NÖ Patienten- und Pflegeanwaltschaftsgesetz (Fonds, Befassung, Höchstbetrag, Fristen, Verfall, Rückzahlung) | `beispiel_noe_befassung_ja`, `beispiel_noe_frist_jahrestag`

namespace AustrianLawLean.NOePPAG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Fassung gilt ab dem 1. Jänner 2020 (`LNO40044830`, `LNO40044835`, `LNO40044836`; § 18 Abs 1). Davor `offen`. -/
def fassungStichtag : Datum := ⟨2020, 1, 1⟩

/-- § 6 Abs 1 Satz 1: Erfasst sind Schäden, die „ab dem 1. Jänner 2001 entstanden“ sind, durch Untersuchung, Behandlung oder
Nichtbehandlung in einer NÖ Fondskrankenanstalt (`fondsanstalt`, Tatsache). `ja` heißt: der Schaden fällt in den Zeitraum und
die Anstalt ist eine Fondskrankenanstalt. Stelle: § 6 Abs 1.
-/
def schadenAb2001 (stichtag schaden : Datum) (fondsanstalt : Bool) : Wertung :=
  if Datum.lt stichtag fassungStichtag || Datum.lt stichtag schaden then .offen
  else if Datum.lt schaden ⟨2001, 1, 1⟩ || !fondsanstalt then .nein
  else .ja

/-- § 11 Abs 1 und 2 und § 6 Abs 1: Der Fonds wird befasst, wenn (a) nach der außergerichtlichen Prüfung der Anwaltschaft eine
Haftung nicht eindeutig gegeben ist (`haftungUnklar`) oder (b) sie nicht gegeben ist und es sich um eine seltene, schwerwiegende
Komplikation handelt, die zu einer erheblichen Schädigung geführt hat (`haftungNichtGegeben`, `seltenSchwer`). Die Prüfung
(`aussergerichtlich`) ist Voraussetzung. Während eines anhängigen zivilgerichtlichen Schadenersatzverfahrens ist die Befassung
ausgeschlossen (`zivilAnhaengig`, Tatsache). Ergebnis `ja`: die Befassung steht nicht entgegen; `nein`: eine der gerechneten
Voraussetzungen fehlt (Weg, Prüfung, anhängiges Verfahren, Verfall, Schaden vor 2001, keine Fondsanstalt). Die Jahresfrist prüft
`antragsfrist`, nicht diese Funktion. Ein Schaden nach dem Stichtag ist eine unmögliche Eingabe (`offen`).
Stelle: § 6 Abs 1 und § 11 Abs 1 und 2.
-/
def befassungMoeglich (stichtag schaden : Datum) (fondsanstalt zivilAnhaengig bereitsVerfallen : Bool)
    (aussergerichtlich haftungUnklar haftungNichtGegeben seltenSchwer : Wertung) : Wertung :=
  if Datum.lt stichtag fassungStichtag || Datum.lt stichtag schaden then .offen
  else
    let weg := Wertung.oder haftungUnklar (Wertung.und haftungNichtGegeben seltenSchwer)
    Wertung.und (Wertung.ofBool (!(zivilAnhaengig || bereitsVerfallen)))
      (Wertung.und aussergerichtlich (Wertung.und (schadenAb2001 stichtag schaden fondsanstalt) weg))

/-- Fristende mit offener Verschiebung: Zwischen dem Jahrestag, wenn er ein freier Tag ist, und dem nächsten Werktag ist
die Antwort `offen` (Lesart: weder Verschiebung noch ihr Ausbleiben ordnet der Text an). Frühjahr 2020 wie bei Anträgen
(§ 2 Abs 1 Z 1 COVID-19-VwBG, Lesart). Ein Ende vor dem 1. Jänner 2020 lag im Bereich der nicht gelesenen Vorfassung
(`offen`). -/
def fristOffen (ereignis ende tag : Datum) : Wertung :=
  if Datum.lt ende fassungStichtag || Datum.lt tag ⟨2000, 1, 1⟩ then .offen
  else GrundverkehrFrist.offenBis ((GrundverkehrFrist.endeMitOderOhne ende).rechtzeitig tag.toTag)
    (GrundverkehrFrist.beruehrt2020 ereignis ende)
    (GrundverkehrFrist.endeAvgOderArt5 (GrundverkehrFrist.verlaengertAntrag ereignis ende)) tag

/-- § 11 Abs 3 Satz 1: Das Begehren ist „innerhalb eines Jahres nach Abschluss der außergerichtlichen Abklärung“ (Abs 1) zu stellen,
sonst ausgeschlossen. Der Satz 2 setzt dieselbe Frist für ein rechtskräftig abgeschlossenes Zivilverfahren, daher ist `abschluss`
der Tag der Abklärung oder der Rechtskraft (Lesart). Ein Eingang am Abschlusstag oder davor ist `offen`: die Frist läuft erst danach.
Das Ende ist der Jahrestag (`Datum.plusJahre`); die Verschiebung eines Endes an einem freien Tag ist offen
(`fristOffen`).
Stelle: § 11 Abs 3 Satz 1 und 2.
-/
def antragsfrist (stichtag abschluss eingang : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag || Datum.lt eingang fassungStichtag || Datum.le eingang abschluss then .offen
  else fristOffen abschluss (abschluss.plusJahre 1) eingang

/-- § 11 Abs 4: Wird die zugesprochene Entschädigung nicht binnen drei Jahren entgegengenommen, verfällt sie. Der Text nennt den
Beginn nicht; Lesart: Beginn ist der Tag der Zuerkennung (`zuerkennung`). `ja` heißt: am Eingang nicht verfallen, sofern das
Ende nicht verschoben ist. Der Verfall ist die Folge des Fristablaufs, keine eigene Wertung. Nach einem Verfall ist ein neuerliches Begehren in derselben Sache nicht mehr
möglich (§ 11 Abs 4 Satz 2); das trägt `befassungMoeglich` über `bereitsVerfallen`.
Stelle: § 11 Abs 4.
-/
def entgegennahmeFrist (stichtag zuerkennung entgegen : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag || Datum.lt entgegen fassungStichtag || Datum.lt entgegen zuerkennung then .offen
  else fristOffen zuerkennung (zuerkennung.plusJahre 3) entgegen

/-- § 11 Abs 3 Satz 3: „bis zu € 30.000,--“, in Cent 3 000 000. -/
def hoechstbetragCent : Nat := 3000000

/-- § 11 Abs 3 Satz 3 und 5: Der Betrag (in Cent) bleibt bis zur Höchstgrenze; darüber nur bei einem besonders gelagerten sozialen
Härtefall (`haerte`). `ja` heißt: die Höchstgrenze steht der Zuerkennung nicht entgegen; `nein` heißt: über der Grenze ohne
Härtefall. Vor dem 1. Jänner 2020 `offen`.
Stelle: § 11 Abs 3 Satz 3 und 5.
-/
def hoechstbetragSteht (stichtag : Datum) (betragCent : Nat) (haerte : Wertung) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else if betragCent ≤ hoechstbetragCent then .ja
  else haerte

/-- § 12 Abs 1 Satz 2: Der Geldbetrag ist „nur in jener Höhe zurückzuzahlen, in der er vom Gericht zuerkannt oder von der
Haftpflichtversicherung oder vom Rechtsträger geleistet wurde“. Die Rückzahlung ist daher das Minimum aus erhaltener
Entschädigung und Drittleistung (in Cent). Lesart für die Zahlung durch die Haftpflicht: dieselbe Grenze.
**Annahmen des Aufrufs:** Die Entschädigung ist ausbezahlt, die Leistung betrifft denselben Schadensfall. Der Abstand nach
§ 12 Abs 2 ist nicht gerechnet.
Stelle: § 12 Abs 1.
-/
def rueckzahlungCent (erhaltenCent drittleistungCent : Nat) : Nat := min erhaltenCent drittleistungCent

/-- **Beispiel:** Ein Schaden im Jahr 2024 durch eine Fondsanstalt, Haftung nicht eindeutig, außergerichtlich geprüft, kein
Zivilverfahren: die Befassung steht nicht entgegen. -/
theorem beispiel_noe_befassung_ja :
    befassungMoeglich ⟨2026, 12, 29⟩ ⟨2024, 5, 1⟩ true false false
      .ja .ja .nein .nein = .ja := by
  decide +kernel

/-- **Beispiel (Verfall):** Ist eine Entschädigung schon verfallen, ist ein neuerliches Begehren in derselben Sache `nein`, auch bei unklarer Haftung. -/
theorem beispiel_noe_verfallen :
    befassungMoeglich ⟨2026, 12, 29⟩ ⟨2024, 5, 1⟩ true false true
      .ja .ja .nein .nein = .nein := by
  decide +kernel

/-- **Beispiel:** Während eines anhängigen Zivilverfahrens wegen desselben Schadens ist die Befassung ausgeschlossen, auch wenn die
Haftung unklar ist. -/
theorem beispiel_noe_befassung_anhaengig_nein :
    befassungMoeglich ⟨2026, 12, 29⟩ ⟨2024, 5, 1⟩ true true false
      .ja .ja .nein .nein = .nein := by
  decide +kernel

/-- **Beispiel:** Haftung klar und keine seltene Komplikation: kein Weg zum Fonds, also `nein`. -/
theorem beispiel_noe_befassung_haftung_klar_nein :
    befassungMoeglich ⟨2026, 12, 29⟩ ⟨2024, 5, 1⟩ true false false
      .ja .nein .ja .nein = .nein := by
  decide +kernel

/-- **Beispiel (Jahrestag):** Abschluss am 10. März 2025; der Antrag am 10. März 2026 ist rechtzeitig, am 11. März 2026 nicht. -/
theorem beispiel_noe_frist_jahrestag :
    antragsfrist ⟨2026, 12, 29⟩ ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ = .ja ∧
      antragsfrist ⟨2026, 12, 29⟩ ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ = .nein := by
  decide +kernel

/-- **Beispiel (Verfall):** Zuerkannt am 1. Juni 2024; die Entgegennahme am 1. Juni 2027 ist noch nicht verfallen, am 2. Juni 2027 schon. -/
theorem beispiel_noe_entgegennahme :
    entgegennahmeFrist ⟨2026, 12, 29⟩ ⟨2024, 6, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧
      entgegennahmeFrist ⟨2026, 12, 29⟩ ⟨2024, 6, 1⟩ ⟨2027, 6, 2⟩ = .nein := by
  decide +kernel

/-- **Beispiel (Höchstbetrag):** 30 000 Euro steht der Grenze nicht entgegen, 30 000,01 Euro nur mit Härtefall. -/
theorem beispiel_noe_hoechstbetrag :
    hoechstbetragSteht ⟨2026, 12, 29⟩ 3000000 .nein = .ja ∧
      hoechstbetragSteht ⟨2026, 12, 29⟩ 3000001 .nein = .nein ∧
      hoechstbetragSteht ⟨2026, 12, 29⟩ 3000001 .ja = .ja := by
  decide +kernel

/-- **Satz (ausgewiesen, entfaltet `min`):** Die Rückzahlung übersteigt weder die erhaltene Entschädigung noch den
Schadenersatz. -/
theorem rueckzahlung_hoechstens_erhalten (e d : Nat) : rueckzahlungCent e d ≤ e ∧ rueckzahlungCent e d ≤ d :=
  ⟨Nat.min_le_left e d, Nat.min_le_right e d⟩

/-- **Beispiel (Wochenende):** Abschluss am 14. März 2025: Der Jahrestag ist ein Samstag. Am 14. März 2026 rechtzeitig, am Montag
16. März `offen`, am Dienstag nicht mehr. -/
theorem beispiel_noe_frist_wochenende :
    antragsfrist ⟨2026, 12, 29⟩ ⟨2025, 3, 14⟩ ⟨2026, 3, 14⟩ = .ja ∧
      antragsfrist ⟨2026, 12, 29⟩ ⟨2025, 3, 14⟩ ⟨2026, 3, 16⟩ = .offen ∧
      antragsfrist ⟨2026, 12, 29⟩ ⟨2025, 3, 14⟩ ⟨2026, 3, 17⟩ = .nein := by
  decide +kernel

/-- **Beispiel (Verfall am Wochenende):** Zuerkannt am 7. Juni 2023: Der 7. Juni 2026 ist ein Sonntag; am 8. Juni `offen`. -/
theorem beispiel_noe_entgegennahme_wochenende :
    entgegennahmeFrist ⟨2026, 12, 29⟩ ⟨2023, 6, 7⟩ ⟨2026, 6, 8⟩ = .offen ∧
      entgegennahmeFrist ⟨2026, 12, 29⟩ ⟨2023, 6, 7⟩ ⟨2026, 6, 9⟩ = .nein := by
  decide +kernel

/-- **Beispiel (alte Fristen und Schäden):** Ein vor 2020 abgelaufenes Ende bleibt `offen`; ein Schaden vor 2001 oder außerhalb
einer Fondsanstalt fällt nicht darunter. -/
theorem beispiel_noe_alt_und_ausgeschlossen :
    antragsfrist ⟨2026, 12, 29⟩ ⟨2018, 5, 1⟩ ⟨2020, 6, 1⟩ = .offen ∧
      entgegennahmeFrist ⟨2026, 12, 29⟩ ⟨2016, 5, 1⟩ ⟨2020, 6, 1⟩ = .offen ∧
      schadenAb2001 ⟨2026, 12, 29⟩ ⟨2000, 12, 31⟩ true = .nein ∧
      schadenAb2001 ⟨2026, 12, 29⟩ ⟨2024, 1, 1⟩ false = .nein := by
  decide +kernel

/-- **Beispiel (Rückzahlung):** Erhalten 20 000 Euro, vom Gericht 15 000 Euro zuerkannt: zurück sind 15 000 Euro. -/
theorem beispiel_noe_rueckzahlung : rueckzahlungCent 2000000 1500000 = 1500000 := by decide +kernel

/-- **Beispiel (Vor dem Stichtag):** Befassung vor dem 1. Jänner 2020 ist `offen`, weil die Vorfassung nicht gelesen ist. -/
theorem beispiel_noe_vor_stichtag :
    befassungMoeglich ⟨2019, 6, 1⟩ ⟨2019, 1, 1⟩ true false false .ja .ja .nein .nein = .offen := by
  decide +kernel

end AustrianLawLean.NOePPAG.Entschaedigung
