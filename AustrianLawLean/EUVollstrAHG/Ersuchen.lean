import AustrianLawLean.Grundlagen.Fristende

/-!
# EU-Vollstreckungsamtshilfegesetz: Schwellen, Altersgrenzen und Geltung für Ersuchen

Keine Rechtsauskunft. Siehe README.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Gesamtfassung des EU-Vollstreckungsamtshilfegesetzes
(EU-VollstrAHG, Gesetzesnummer 20007569) in der Fassung, die am 29. Dezember 2026 gilt. Dokumentnummern der zitierten Bestimmungen:
§ 15 `NOR40133623` (seit 1. Jänner 2012; im RIS keine frühere Fassung), § 22 `NOR40217597` (seit 30. Oktober 2019; die
Fassung `NOR40133630` galt vom 1. Jänner 2012 bis 29. Oktober 2019).

Zitate (Wortlaut der geltenden Fassung):
* **§ 15 Abs 2 Satz 1:** „gerechnet ab dem Zeitpunkt, zu dem sie in dem ersuchenden Mitgliedstaat fällig wurden“ und „älter als fünf Jahre waren“.
* **§ 15 Abs 2 Satz 3:** „Gewähren die zuständigen Behörden des ersuchenden Mitgliedstaates einen Zahlungsaufschub oder einen Aufschub des
  Ratenzahlungsplans, so läuft die Fünfjahresfrist ab dem Zeitpunkt des Endes der gesamten Zahlungsfrist.“
* **§ 15 Abs 2 Satz 4:** „In diesen Fällen ist die ersuchte Behörde allerdings nicht verpflichtet, Amtshilfe bei Abgabenansprüchen zu leisten,
  die“ „älter als zehn Jahre sind“.
* **§ 15 Abs 3:** „Amtshilfe gemäß §§ 10 bis 13 wird weiters nicht geleistet, wenn die Abgabenansprüche, für die um Amtshilfe ersucht
  wird, insgesamt weniger als 1 500 Euro betragen.“
* **§ 22 Abs 1 letzter Satz:** „Für Amtshilfeersuchen, die vor dem 1. Jänner 2012 gestellt wurden, sind die Bestimmungen des
  EG-Vollstreckungsamtshilfegesetzes (EG-VAHG) jedoch weiter anzuwenden.“

## Geltungsbeginn

* Anwendungsbereich: Die Ablehnungsgründe des § 15 gelten für Amtshilfe nach §§ 5 und 7 bis 13 (Abs 2) bzw. §§ 10 bis 13 (Abs 3). Weitergehende Amtshilfe aus Übereinkünften (§ 21 Abs 1) bleibt unberührt und ist nicht gerechnet.
* Das Gesetz gilt für Ersuchen ab 1. Jänner 2012 (§ 22 Abs 1). Für ältere Ersuchen gilt das EG-VAHG, dessen Regeln hier nicht gelesen sind:
  jede Funktion gibt dort `offen` oder `nein` für „dieses Gesetz gilt nicht“ (`geltungAb2012`), nie eine Aussage über das alte Recht.
* § 15 Abs 3 und die Altersgrenzen des § 15 Abs 2 gelten in der Fassung seit 1. Jänner 2012 (`NOR40133623`); die Fassung ab 2012 ist
  die einzige, die der RIS-Stand vom 29. Dezember 2026 für § 15 zeigt.

## Lesarten

* **Summe (§ 15 Abs 3):** Die Summe ist die Summe aller Abgabenansprüche, für die im Ersuchen Amtshilfe verlangt wird, in Cent.
  „insgesamt“ rechnet das Modell als Summe, nicht je Anspruch; der Wortlaut sagt das so.
* **Fristbeginn (§ 15 Abs 2):** Der Beginn der Fünfjahresfrist ist eine Eingabe. Nach Satz 2 (Anfechtung) ist es der Zeitpunkt, zu dem
  die Anfechtung nicht mehr möglich ist; nach Satz 3 (Zahlungsaufschub oder Ratenzahlung) das Ende der gesamten Zahlungsfrist. Das
  Modell übernimmt beides als Eingabe und rechnet sie nicht selbst.
* **Die Zehnjahresgrenze** (§ 15 Abs 2 Satz 4) gilt nach dem Wortlaut „in diesen Fällen“, also bei Aufschub oder Anfechtung. Die
  ersuchte Behörde ist dann „nicht verpflichtet“ zu helfen; das Modell nennt das `nicht verpflichtet`, nicht „verboten“. Ohne Aufschub
  und ohne Anfechtung entfällt die Ausnahme (`nein`).

* **Annahmen:** Das Alter nach Satz 4 wird am Tag des Ersuchens ab Fälligkeit gemessen (der Text nennt den Stichtag nicht). Ist eine
  Anfechtung noch anhängig, hat die Fünfjahresfrist nicht begonnen; dafür hat `fuenfJahresAblehnung` keine Eingabe.

## Befunde

* Die Schwelle von 1 500 Euro (§ 15 Abs 3) ist eine Ablehnung nur unter dieser Grenze; eine Summe von genau 1 500 Euro wird nicht
  abgelehnt (`betragAblehnung`).
* Die Fünfjahresfrist ist ein „älter als“: Am Tag, an dem sie genau fünf Jahre läuft, ist der Anspruch noch nicht älter
  (`fuenfJahresAblehnung`).
* Satzzählung: § 15 Abs 2 hat vier Sätze. Satz 1 Fünfjahresgrenze, Satz 2 Anfechtung, Satz 3 Aufschub, Satz 4 Zehnjahresgrenze.

## Nicht modelliert

* § 1 bis § 14 außer § 15 (Standardformblätter, Zustellung, Sicherungsmaßnahmen, Einwendungen nach § 14, Verjährung nach § 16, Kosten nach § 17).
* § 15 Abs 1 (wirtschaftliche Schwierigkeiten des Schuldners) und § 15 Abs 4 (Mitteilung der Ablehnungsgründe).
* § 22 Abs 2 (§ 1 Abs 2 und § 4 seit 1. Juli 2020) und § 20 (Weitergabe von Auskünften, Arbeitstage).
* Die Zahlungsfristen nach § 10 Abs 4 und die Verjährung nach § 16.

## Rechtsprechung

Titelsuche „EU-Vollstreckungsamtshilfegesetz“ beim VwGH, LVwG und VfGH: kein Treffer (29. Dezember 2026). Zu § 15 sind keine
Rechtssätze gelesen; keine Lesart wird darauf gestützt.

## Funktionen

Beträge in Cent (`Nat`). `Wertung` ist `ja` (Ablehnung bzw. der Fall liegt vor), `nein` oder `offen`.
-/
-- Modultabelle: § 15 EU-VollstrAHG (Betragsschwelle, Fünf- und Zehnjahresgrenze), § 22 Abs 1 (Geltung ab 2012) | `euv_betrag_grenze`, `euv_fuenf_jahre_grenze`, `euv_zehn_jahre_grenze`

namespace AustrianLawLean.EUVollstrAHG.Ersuchen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Inkrafttreten des Gesetzes für Ersuchen (§ 22 Abs 1 letzter Satz). -/
def inKraft : Datum := ⟨2012, 1, 1⟩

/-- Gilt dieses Gesetz für das Ersuchen vom Tag `ersuchen`? `ja` ab dem 1. Jänner 2012; `nein` davor, weil dann das EG-VAHG gilt. -/
def geltungAb2012 (ersuchen : Datum) : Wertung :=
  if Datum.lt ersuchen inKraft then .nein else .ja

/-- Ablehnung wegen Betrags (§ 15 Abs 3): `ja`, wenn die Summe aller Ansprüche (in Cent) unter 1 500 Euro liegt; sonst `nein`. Vor dem
    Inkrafttreten `offen`, weil dann das EG-VAHG und nicht dieser Text gilt. -/
def betragAblehnung (ersuchen : Datum) (summeCent : Nat) : Wertung :=
  if Datum.lt ersuchen inKraft then .offen
  else if summeCent < 150000 then .ja else .nein

/-- Ablehnung wegen Alters (§ 15 Abs 2 Satz 1): `ja`, wenn der Anspruch am Tag des Ersuchens älter als fünf Jahre ist, gerechnet ab dem
    Tag `beginn` (Fälligkeit; nach Anfechtung oder Zahlungsaufschub der in Satz 2 und 3 genannte Zeitpunkt). Vor dem Inkrafttreten `offen`. -/
def fuenfJahresAblehnung (ersuchen beginn : Datum) : Wertung :=
  if Datum.lt ersuchen inKraft then .offen
  else if Datum.lt (Datum.plusJahre beginn 5) ersuchen then .ja else .nein

/-- Die ersuchte Behörde ist nicht verpflichtet, Amtshilfe für Ansprüche zu leisten, die mehr als zehn Jahre alt sind (§ 15 Abs 2
    Satz 4), wenn ein Zahlungsaufschub gewährt wurde oder der Anspruch angefochten ist (`aufschub`, `angefochten`: Eingaben). Bei
    einem Alter bis zehn Jahre `nein` (keine Ausnahme). Über zehn Jahre: `ja`, wenn Aufschub oder Anfechtung feststeht; `nein`,
    wenn beides sicher fehlt; sonst `offen`. `faellig` ist der Fälligkeitstag. -/
def nichtVerpflichtetZehnJahre (ersuchen faellig : Datum) (aufschub angefochten : Wertung) : Wertung :=
  if Datum.lt ersuchen inKraft then .offen
  else if Datum.le ersuchen (Datum.plusJahre faellig 10) then .nein
  else match aufschub, angefochten with
    | .ja, _ => .ja
    | _, .ja => .ja
    | .nein, .nein => .nein
    | _, _ => .offen

/-! ## Sätze -/

/-- Eine Summe von genau 1 500 Euro (150 000 Cent) wird nicht abgelehnt; 1 499,99 Euro werden abgelehnt. Die Grenze liegt bei
    „weniger als 1 500 Euro“. -/
theorem euv_betrag_grenze :
    betragAblehnung ⟨2026, 5, 1⟩ 150000 = .nein ∧ betragAblehnung ⟨2026, 5, 1⟩ 149999 = .ja := by decide

/-- Vor dem 1. Jänner 2012 gilt das EG-VAHG: die Schwelle dieses Gesetzes sagt dazu nichts (`offen`). -/
theorem betrag_altes_recht : betragAblehnung ⟨2011, 12, 31⟩ 100 = .offen := by decide

/-- Der Anspruch ist am 1. März 2020 fällig geworden. Ein Ersuchen am 1. März 2025 betrifft einen Anspruch, der genau fünf Jahre alt ist:
    nicht „älter als fünf Jahre“, also nicht abgelehnt. Am 2. März 2025 `ja`. -/
theorem euv_fuenf_jahre_grenze :
    fuenfJahresAblehnung ⟨2025, 3, 1⟩ ⟨2020, 3, 1⟩ = .nein ∧
      fuenfJahresAblehnung ⟨2025, 3, 2⟩ ⟨2020, 3, 1⟩ = .ja := by decide

/-- Beispiel für den Beginn nach einer Anfechtung: Der Anspruch ist seit 2016 fällig, die Anfechtung ist aber erst am 1. Juni 2021
    erledigt, also läuft die Frist ab dem 1. Juni 2021. Ein Ersuchen am 1. Juni 2026 ist nicht „älter als fünf Jahre“ (`nein`), am
    2. Juni 2026 schon (`ja`). Ohne Anfechtung, mit Beginn 2016, wäre das Ersuchen am 1. Juni 2026 bereits abgelehnt (`ja`). -/
theorem fuenf_jahre_anfechtung :
    fuenfJahresAblehnung ⟨2026, 6, 1⟩ ⟨2021, 6, 1⟩ = .nein ∧
      fuenfJahresAblehnung ⟨2026, 6, 2⟩ ⟨2021, 6, 1⟩ = .ja ∧
      fuenfJahresAblehnung ⟨2026, 6, 1⟩ ⟨2016, 6, 1⟩ = .ja := by decide

/-- Zehn-Jahres-Grenze mit Aufschub: fällig am 1. Juni 2010. Am 1. Juni 2020 ist der Anspruch noch nicht „älter als zehn Jahre“ (`nein`, die
    Ausnahme greift nicht; ob geholfen wird, entscheidet Satz 1), am 2. Juni 2020 schon (`ja`, die Behörde ist nicht verpflichtet). Ist der
    Aufschub offen, bleibt es `offen`. -/
theorem euv_zehn_jahre_grenze :
    nichtVerpflichtetZehnJahre ⟨2020, 6, 1⟩ ⟨2010, 6, 1⟩ .ja .nein = .nein ∧
      nichtVerpflichtetZehnJahre ⟨2020, 6, 2⟩ ⟨2010, 6, 1⟩ .ja .nein = .ja ∧
      nichtVerpflichtetZehnJahre ⟨2020, 6, 2⟩ ⟨2010, 6, 1⟩ .nein .nein = .nein ∧
      nichtVerpflichtetZehnJahre ⟨2020, 6, 2⟩ ⟨2010, 6, 1⟩ .offen .nein = .offen ∧
      nichtVerpflichtetZehnJahre ⟨2020, 6, 2⟩ ⟨2010, 6, 1⟩ .nein .ja = .ja := by decide

/-- Das Gesetz gilt für Ersuchen vom 1. Jänner 2012 an und nicht davor. -/
theorem euv_geltung_grenze :
    geltungAb2012 ⟨2011, 12, 31⟩ = .nein ∧ geltungAb2012 ⟨2012, 1, 1⟩ = .ja := by decide

end AustrianLawLean.EUVollstrAHG.Ersuchen
