import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberger Patienten- und Klientenschutzgesetz: Patientenentschädigung (§§ 5a, 13)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer `20000393`): § 5a (`LVB40005522`, seit 1. Jänner 2014; Novelle
LGBl. Nr. 44/2013, Inkrafttreten nach § 14 am 1. Jänner 2014), § 13 (`LVB40005528`, seit 11. April 2003). Die Vorfassungen von § 5a
(2003 bis 2013) sind nicht gelesen: Vor dem 1. Jänner 2014 antworten die Funktionen mit Stichtag `offen`.

**Was nicht modelliert ist.** Die Höhe „nach Billigkeit“ (§ 5a Abs 2 Satz 1) ist eine Wertung der Patientenanwaltschaft; der
Lösungsvorschlag der Schiedskommission (§ 8) ist eine Tatsache, deren Inhalt hier nicht gerechnet wird. Die Mittel nach Abs 6 (Verrechnungskreis)
sind Haushaltsfragen und werden nicht gerechnet. Der Rechtsanspruch wird verneint (Abs 3), ohne eigene Rechtsfolge. Die Patientenanwaltschaft,
die Kosten nach § 6 und die Schiedskommission nach §§ 7 bis 9 sind Organisation.

**Zählweise (Annahmen).** Das Gesetz setzt für die Entschädigung keine Frist. Schweigen ist deshalb kein `nein`: Die Funktionen rechnen
keine Frist. Die Grenzen in Cent (5 000, 45 000 Euro) sind feste Beträge aus dem Text.

**Stichtag.** Der Stichtag ist der Tag der Entscheidung der Patientenanwaltschaft (`stichtag`), die Schadensgrenze des § 13 Abs 2 ist
der Tag der Schädigung. Die Übergangsregel § 13 Abs 2 verbietet Entschädigungen für Schäden bis zum 31. Dezember 2000.

## Rechtsprechung

Suche nach dem Titel ‚Patienten- und Klientenschutzgesetz‘ im RIS (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz (Stand 29. Dezember 2026).
Die Obergrenzen sind dem Wortlaut entnommen; ein Rechtssatz zur Auslegung fehlt.

## Geltungsbeginn

Die Funktionen mit Stichtag antworten ab dem 1. Jänner 2014 (`fassungStichtag`, § 14 der Novelle LGBl. Nr. 44/2013); davor `offen`.
Die Schadensgrenze des § 13 Abs 2 gilt unabhängig von der Fassung (`schadenNach2000`).

## Befunde

* **Die 5 000-Euro-Grenze öffnet sich nur mit dem Lösungsvorschlag:** Ein höherer Betrag „darf“ nur übersteigen, wenn die Schiedskommission
  einen Lösungsvorschlag erstattet hat. Das ist eine notwendige Bedingung; ihr Vorliegen macht den Betrag nicht zulässig. Deshalb liefert
  `hoechstgrenze` bei einem Lösungsvorschlag nur `offen`, weil die Billigkeit fehlt.
* **Über 45 000 Euro ist in keinem Fall zulässig** (`hoechstgrenze_ueber_45000`, ab dem Stichtag 2014): keine Ausnahme für Härtefälle.

## Nicht modelliert

* § 1 bis § 4: Zweck, Begriffe, Informations- und Beschwerdestellen, Patientenanwaltschaft (Aufgaben und Organisation).
* § 5: darunter Abs 4 (Unterbrechung der Tätigkeit der Patientenanwaltschaft, wenn der Landesvolksanwalt in derselben Sache befasst ist).
* § 5a Abs 2 Satz 1: Billigkeit der Höhe innerhalb der Mittel (Wertung der Patientenanwaltschaft).
* § 5a Abs 3: kein Rechtsanspruch (Aussage ohne Tatbestand).
* § 5a Abs 6: Verrechnungskreis für Beiträge nach dem Spitalgesetz.
* § 6: Kosten der Patientenanwaltschaft und Kostenersatz der Rechtsträger.
* § 7 bis § 9: Schiedskommission (Zusammensetzung, Verfahren, Lösungsvorschlag nach sechs Monaten, Kosten).
* § 10: Verschwiegenheit; § 11: Unterstützung; § 12: Strafbestimmung.
* § 13 Abs 1: Übergang für Anträge nach § 8 Abs 2 (Schäden nach dem 31. Dezember 1997).
* § 14, § 15: Inkrafttreten der Novellen 2013 und 2017.

-/

-- Modultabelle: § 5a und § 13 Abs 2 Vorarlberger Patienten- und Klientenschutzgesetz (Entschädigung, Grenzen 5 000 und 45 000 Euro, Sperre, Rückzahlung) | `beispiel_vlbg_hoechstgrenze`, `beispiel_vlbg_schaden_vor_2001`

namespace AustrianLawLean.VlbgPKSG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Fassung gilt ab dem 1. Jänner 2014 (`LVB40005522`; Inkrafttreten nach § 14 der Novelle LGBl. Nr. 44/2013). Davor `offen`. -/
def fassungStichtag : Datum := ⟨2014, 1, 1⟩

/-- § 13 Abs 2: Entschädigungen nach § 5a „dürfen nur für Schäden gewährt werden, die nach dem 31. Dezember 2000 entstanden sind“.
`ja`, wenn der Schaden am oder nach dem 1. Jänner 2001 liegt; sonst `nein`. Stelle: § 13 Abs 2.
-/
def schadenNach2000 (schaden : Datum) : Wertung :=
  if Datum.le schaden ⟨2000, 12, 31⟩ then .nein else .ja

/-- § 5a Abs 1: Bei Patientenschäden in einer öffentlichen oder privaten gemeinnützigen Krankenanstalt „kann“ die Patientenanwaltschaft
eine Entschädigung zuerkennen, wenn (a) die Haftung des Rechtsträgers nicht eindeutig gegeben ist oder (b) sie nicht gegeben ist und es
sich um eine seltene, schwerwiegende Komplikation mit erheblicher Schädigung handelt. `anstaltZulaessig` ist eine Tatsache. `ja`
heißt: die Voraussetzungen des Abs 1 sind erfüllt, nicht dass die Entschädigung zuerkannt wird (es ist eine Befugnis).
Stelle: § 5a Abs 1.
-/
def voraussetzung (stichtag schaden : Datum) (anstaltZulaessig : Bool)
    (haftungUnklar haftungNichtGegeben seltenSchwer : Wertung) : Wertung :=
  if Datum.lt stichtag fassungStichtag || Datum.lt stichtag schaden then .offen
  else
    Wertung.und (schadenNach2000 schaden) (Wertung.und (Wertung.ofBool anstaltZulaessig)
      (Wertung.oder haftungUnklar (Wertung.und haftungNichtGegeben seltenSchwer)))

/-- § 5a Abs 2 Satz 2 und 3: Eine Entschädigung darf „5.000 Euro nur dann übersteigen, wenn die Schiedskommission einen Lösungsvorschlag
erstattet hat“, und „in keinem Fall 45.000 Euro“. Beträge in Cent: bis 500 000 steht die Grenze nicht entgegen; über 4 500 000 ist
ausgeschlossen (`nein`); dazwischen ist der Lösungsvorschlag eine notwendige Bedingung: fehlt er, `nein`; liegt er vor, `offen`
(die Billigkeit des Abs 2 Satz 1 entscheidet). Vor dem 1. Jänner 2014 `offen`.
`ja` bis 5 000 Euro heißt nur: die Grenze steht nicht entgegen; die Billigkeit ist auch dort nötig.
Stelle: § 5a Abs 2 Satz 2 und 3.
-/
def hoechstgrenze (stichtag : Datum) (betragCent : Nat) (loesungsvorschlag : Wertung) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else if betragCent > 4500000 then .nein
  else if betragCent ≤ 500000 then .ja
  else match loesungsvorschlag with
    | .nein => .nein
    | _ => .offen

/-- § 5a Abs 4: Während der Anhängigkeit eines Verfahrens wegen desselben Schadensfalles vor einem ordentlichen Gericht „darf“ keine
Entschädigung gewährt werden. `anhaengig` ist eine Tatsache. `nein` heißt: jetzt nicht gewährbar; `ja`: die Sperre steht nicht entgegen.
Stelle: § 5a Abs 4.
-/
def gewaehrungNichtGehindert (stichtag : Datum) (anhaengig : Bool) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else Wertung.ofBool (!anhaengig)

/-- § 5a Abs 5: Nur zwei Quellen zählen: der Schadenersatz, den das ordentliche Gericht zuerkennt, und die Leistung der Haftpflichtversicherung des
Rechtsträgers. **Annahmen des Aufrufs:** ausbezahlte Entschädigung, derselbe Schadensfall, Betrag aus einer der beiden Quellen. Der Text schweigt zu einer Direktzahlung des Rechtsträgers und zum Vergleich ohne Versicherung; das Modell rechnet sie nicht. Der Schadenersatz löst die Rückzahlung aus, „höchstens im Ausmaß des erhaltenen
Schadenersatzbetrages“. Die Rückzahlung ist das Minimum aus Entschädigung und Schadenersatz (in Cent). Stelle: § 5a Abs 5.
-/
def rueckzahlungCent (entschaedigungCent schadenersatzCent : Nat) : Nat := min entschaedigungCent schadenersatzCent

/-- **Beispiel:** Schaden 15. März 2018 in einer gemeinnützigen Krankenanstalt, Haftung nicht eindeutig: die Voraussetzungen
des § 5a Abs 1 sind erfüllt (`ja`). -/
theorem beispiel_vlbg_voraussetzung :
    voraussetzung ⟨2026, 12, 29⟩ ⟨2018, 3, 15⟩ true .ja .nein .nein = .ja := by
  decide +kernel

/-- **Beispiel (Grenzen):** 50 000 Euro sind nie zulässig; 10 000 Euro mit Lösungsvorschlag sind noch offen; ohne ihn ausgeschlossen. -/
theorem beispiel_vlbg_hoechstgrenze :
    hoechstgrenze ⟨2026, 12, 29⟩ 5000000 .ja = .nein ∧
      hoechstgrenze ⟨2026, 12, 29⟩ 1000000 .ja = .offen ∧
      hoechstgrenze ⟨2026, 12, 29⟩ 1000000 .nein = .nein ∧
      hoechstgrenze ⟨2026, 12, 29⟩ 500000 .nein = .ja := by
  decide +kernel

/-- **Beispiel (Sperre):** Ein anhängiges Zivilverfahren wegen desselben Schadens verhindert die Gewährung jetzt. -/
theorem beispiel_vlbg_sperre :
    gewaehrungNichtGehindert ⟨2026, 12, 29⟩ true = .nein ∧
      gewaehrungNichtGehindert ⟨2026, 12, 29⟩ false = .ja := by
  decide +kernel

/-- **Beispiel (Übergang):** Ein Schaden am 31. Dezember 2000 fällt nicht unter § 13 Abs 2; am 1. Jänner 2001 schon. -/
theorem beispiel_vlbg_schaden_vor_2001 :
    schadenNach2000 ⟨2000, 12, 31⟩ = .nein ∧ schadenNach2000 ⟨2001, 1, 1⟩ = .ja := by
  decide +kernel

/-- **Beispiel (Rückzahlung):** Entschädigung 40 000 Euro, vom Gericht 10 000 Euro zuerkannt: zurück sind 10 000 Euro. -/
theorem beispiel_vlbg_rueckzahlung : rueckzahlungCent 4000000 1000000 = 1000000 := by decide +kernel

/-- **Satz (Rückzahlung übersteigt den Schadenersatz nie):** Die Rückzahlung ist höchstens der Schadenersatz. Ausgewiesen: folgt unmittelbar aus der Definition. -/
theorem rueckzahlung_hoechstens_schadenersatz (e s : Nat) : rueckzahlungCent e s ≤ s :=
  Nat.min_le_right e s

/-- **Satz (über 45 000 Euro in keinem Fall):** Ab dem Stichtag 2014 ist jeder höhere Betrag ausgeschlossen, mit oder ohne
Lösungsvorschlag. -/
theorem hoechstgrenze_ueber_45000 (stichtag : Datum) (betragCent : Nat) (v : Wertung)
    (hs : Datum.lt stichtag fassungStichtag = false) (hb : betragCent > 4500000) :
    hoechstgrenze stichtag betragCent v = .nein := by
  simp [hoechstgrenze, hs, hb]

/-- **Beispiel:** 45 000,01 Euro am 29. Dezember 2026. -/
example : hoechstgrenze ⟨2026, 12, 29⟩ 4500001 .ja = .nein :=
  hoechstgrenze_ueber_45000 ⟨2026, 12, 29⟩ 4500001 .ja (by decide) (by decide)

/-- **Beispiel (Grenze 45 000 und Voraussetzungen):** Genau 45 000 Euro mit Lösungsvorschlag ist `offen`; bei klarer Haftung
ist die Voraussetzung `nein`. -/
theorem beispiel_vlbg_rand :
    hoechstgrenze ⟨2026, 12, 29⟩ 4500000 .ja = .offen ∧
      voraussetzung ⟨2026, 12, 29⟩ ⟨2018, 3, 15⟩ true .nein .nein .ja = .nein ∧
      gewaehrungNichtGehindert ⟨2013, 1, 1⟩ false = .offen := by
  decide +kernel

/-- **Beispiel (Vor dem Stichtag):** Vor dem 1. Jänner 2014 ist die Höchstgrenze `offen`, weil die Vorfassung nicht gelesen ist. -/
theorem beispiel_vlbg_vor_stichtag : hoechstgrenze ⟨2013, 12, 31⟩ 3000000 .ja = .offen := by
  decide +kernel

end AustrianLawLean.VlbgPKSG.Entschaedigung
