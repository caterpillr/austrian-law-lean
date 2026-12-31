import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Fördertransparenz: Meldefristen, Vollständigkeit und Löschung (gemeinsame Sätze der Landesgesetze)

Die Landesgesetze NÖ Fördertransparenzgesetz 2025 (`NOeFTG`) und Wiener Fördertransparenzgesetz (`WrFTG`) binden
die Meldung an die Transparenzdatenbank (TDBG 2012) gleich: eine Leistungsmitteilung innerhalb von 14 Tagen,
eine Vollständigkeitserklärung bis 1. März und Löschfristen. Dieses Modul rechnet diese Sätze einmal. Die Gesetze
binden es mit ihren eigenen Daten (Inkrafttreten, Pflichtbeginn, Kategorien, Ausnahmen).

Fassung: RIS, geltende Fassungen am 30. Dezember 2026. NÖ: § 11 (`LNO40086015`), § 12 (`LNO40086016`), § 17
(`LNO40086021`), § 18 (`LNO40086022`). Wien: § 5 (`LWI40017711`), § 14 (`LWI40017801`), § 15 (`LWI40017802`), § 17
(`LWI40017804`).

## Geltungsbeginn

Dieses Modul hat keinen eigenen Geltungsbeginn. Seine Sätze rechnen Fristen aus Tagen, die das aufrufende Gesetz liefert; der Beginn der
Pflicht und das Inkrafttreten stehen in den Gesetzesmodulen (`NOeFTG.Fristen`, `WrFTG.Fristen`), die sie mit ihren Daten aufrufen.

## Annahmen

* **Ereignistag nicht mitgezählt** (§ 32 Abs 1 AVG; in den Landesgesetzen nicht ausdrücklich gesagt): Die Frist „innerhalb von 14 Tagen
  ab der Gewährung“ endet am Tag `ereignis + 14`.
* **Verschiebung offen.** Die Landesgesetze sagen nicht, ob ein Fristende auf einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember
  auf den nächsten Werktag rückt. Rechnerisch wird beides gerechnet (`Ende.aus`): fällt das Ende auf einen freien Tag, ist es zwischen dem
  rechnerischen Tag und dem nächsten Werktag `offen`. Die Regel `avg33` zählt den Karfreitag immer als freien Tag.
* **Zeitraum in Jahren.** Die Landesgesetze sagen nicht, ob der Jahrestag noch zum Zeitraum gehört, und auch nicht, ob ein freier Tag das Ende
  verschiebt. Nach der Zählung des § 32 Abs 2 AVG liefe die Frist erst mit Ablauf des Jahrestags ab. Das Modell antwortet deshalb vor dem
  Jahrestag und nach dem spätesten möglichen Ende sicher; vom Jahrestag bis zum nächsten Werktag (`jahresEnde`) ist es `offen`.
* **Beginn der Frist** für Löschungen, die an die Beendigung oder Veröffentlichung anknüpfen, ist der genannte Tag. Für § 18 Abs 2 und 3 NÖ
  (Beginn nicht genannt) ist der Beginn Eingabe des Aufrufers.

## Nicht modelliert

* Die Sätze über Begriffe und Kategorien (§ 4 NÖ, § 7 Wien) und die Zuständigkeiten: kein Fristenende.
* Die Unverzüglichkeit („unverzüglich oder, wenn dies unzumutbar ist“): Die Wertung nimmt die Eingabe `unverzueglich` auf, sie wird nicht
  gerechnet. Ohne sie bleibt jede Meldung innerhalb der 14 Tage `offen`.
* Die Richtigstellung (NÖ § 12 Abs 3, Wien § 15 Abs 3: „bis zum Ablauf des Monats“): eine Monatsfrist, nicht gerechnet.
* Die Ausnahmen des Meldesatzes (Entschädigungen; Daten, die nach § 23 Abs 1 Z 3 TDBG 2012 übermittelt werden; Rechnungshof-Kontrolle) prüfen
  die Gesetzesmodule, nicht dieses Modul. `mitteilungRechtzeitig` rechnet nur die Frist und setzt voraus, dass die Pflicht besteht und die
  Meldung nicht vor dem Ereignis liegt.
* Die frühere selektive Löschung (Wien § 17 Abs 4 Z 4) und die rechtliche Verpflichtung, die gegen das Löschen steht: beide gehen als eine
  Eingabe `ausnahme` ein; der Aufrufer fasst sie zusammen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Foerdertransparenz.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel Fristkalender argKalender)

/-- Der Kalender der Fristen: Feiertage nach § 7 Abs 2 ARG; der Karfreitag zählt in der Regel `avg33` immer als freier Tag. -/
abbrev kal : Fristkalender := argKalender .offen

/-- Das Ende einer Frist mit dem rechnerischen letzten Tag `t`: `t` selbst, und der nächste Werktag nach § 33 Abs 2 AVG, falls `t` auf einen
    freien Tag fällt. Die Verschiebung steht im Gesetz nicht; deshalb `Ende.aus`: ist sie anzuwenden, bleibt das Ende zwischen beiden Tagen `offen`. -/
def endeMitVerschiebung (t : AVG.Fristen.Tag) : Ende :=
  Ende.aus t (Regel.avg33.verschiebe kal true t)

/-- Das Ende der 14-Tage-Mitteilung nach einem Ereignis (Gewährung oder Aus- oder Rückzahlung) am Tag `ereignis`: `ereignis + 14` (Annahme oben).
    „unverzüglich oder, wenn dies unzumutbar ist, spätestens innerhalb von 14 Tagen“: 14 Tage sind die äußerste Grenze. -/
def mitteilungEnde (ereignis : Datum) : Ende :=
  endeMitVerschiebung (ereignis.toTag + 14)

/-- Ist die Mitteilung am Tag `meldung` nach dem Ereignis `ereignis` rechtzeitig?
    `nein`, wenn sie nach dem spätesten Ende liegt (auch bei Unzumutbarkeit gilt die 14-Tage-Grenze). `ja` nur, wenn sie bis zum frühesten
    Ende liegt und die Eingabe `unverzueglich` ja ist. Sonst `offen`: zwischen den beiden möglichen Enden, oder ohne Unverzüglichkeit. -/
def mitteilungRechtzeitig (ereignis meldung : Datum) (unverzueglich : Wertung) : Wertung :=
  if (mitteilungEnde ereignis).spaet < meldung.toTag then .nein
  else if (mitteilungEnde ereignis).frueh < meldung.toTag then .offen
  else match unverzueglich with
    | .ja => .ja
    | _ => .offen

/-- Das Ende der Vollständigkeitserklärung für das Kalenderjahr `jahr` (NÖ § 11 Abs 3 und § 12 Abs 4; Wien § 14 Abs 3 und § 15 Abs 4):
    „bis spätestens 1. März eines jeden Kalenderjahres für das jeweils vorangegangene Kalenderjahr“, also der 1. März des Folgejahres. -/
def vollstaendigkeitEnde (jahr : Nat) : Ende :=
  endeMitVerschiebung (AVG.Fristen.tagNr (jahr + 1) 3 1)

/-- Das Ende eines Zeitraums von `n` Jahren ab `beginn`: frühestens der Jahrestag, spätestens der nächste Werktag, falls der Jahrestag auf
    einen freien Tag fällt (`endeMitVerschiebung`). -/
def jahresEnde (beginn : Datum) (n : Nat) : Ende :=
  endeMitVerschiebung (Datum.plusJahre beginn n).toTag

/-- Ist die Löschung nach `n` Jahren ab `beendet` fällig? `nein` vor dem Jahrestag; `ja` nach dem spätesten Ende, wenn keine Ausnahme gilt;
    dazwischen `offen`. Die Ausnahme ist eine rechtliche Verpflichtung, die gegen das Löschen steht (zusammengefasst vom Aufrufer). -/
def loeschpflichtFaellig (beendet heute : Datum) (n : Nat) (ausnahme : Wertung) : Wertung :=
  if heute.toTag < (jahresEnde beendet n).frueh then .nein
  else match ausnahme with
    | .ja => .nein
    | .nein => if (jahresEnde beendet n).spaet < heute.toTag then .ja else .offen
    | .offen => .offen

/-- Höchstfrist ‚spätestens nach Ablauf von `n` Jahren‘: `nein` vor dem Jahrestag (noch nicht überschritten); `ja` nach dem spätesten Ende,
    wenn keine Ausnahme gilt; dazwischen `offen`. Eine Löschung vor dem Ablauf ist damit nicht ausgeschlossen. -/
def hoechstfristUeberschritten (beendet heute : Datum) (n : Nat) (ausnahme : Wertung) : Wertung :=
  loeschpflichtFaellig beendet heute n ausnahme

/-- Aufbewahrungspflicht „drei Jahre lang“ (NÖ § 18 Abs 3, Protokolldaten): `ja` vor dem Jahrestag, `nein` nach dem spätesten Ende,
    dazwischen `offen`. Der Satz 3 („zulässigerweise früher gelöscht“) hebt die Pflicht auf, wenn `frueherLoeschbar` ja ist. Der Halbsatz
    „länger aufbewahrt“ ist keine Ausnahme von der Aufbewahrungspflicht und fehlt hier. -/
def aufbewahrungPflicht (gespeichert heute : Datum) (n : Nat) (frueherLoeschbar : Wertung) : Wertung :=
  if (jahresEnde gespeichert n).spaet < heute.toTag then .nein
  else match frueherLoeschbar with
    | .ja => .nein
    | .nein => if heute.toTag < (jahresEnde gespeichert n).frueh then .ja else .offen
    | .offen => .offen

/-- Höchstdauer einer Veröffentlichung „für eine Dauer von maximal zehn Jahren“ (Wien § 5 Abs 3): `ja` vor dem Jahrestag, `nein` nach dem
    spätesten Ende, dazwischen `offen`. -/
def hoechstdauerEingehalten (veroeffentlicht heute : Datum) (jahre : Nat) : Wertung :=
  if heute.toTag < (jahresEnde veroeffentlicht jahre).frueh then .ja
  else if (jahresEnde veroeffentlicht jahre).spaet < heute.toTag then .nein
  else .offen

/-! ## Beispiele -/

/-- Eine Mitteilung am 14. Tag nach einem Donnerstag ist rechtzeitig, wenn sie unverzüglich war; am 15. Tag ist sie verspätet. -/
example : mitteilungRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 4, 16⟩ .ja = .ja := by decide +kernel
example : mitteilungRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 4, 17⟩ .ja = .nein := by decide +kernel

/-- Ohne Unverzüglichkeit (`offen`) bleibt eine Mitteilung am 3. Tag `offen`, nicht `ja`. -/
example : mitteilungRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 4, 5⟩ .offen = .offen := by decide +kernel

/-- Ende am Wochenende: Die 14-Tage-Frist aus einem Ereignis am 4. Juli 2026 (Samstag) fällt rechnerisch auf den 18. Juli 2026 (Samstag);
    das Ende ist `offen` zwischen Samstag und Montag, 20. Juli. Eine Meldung am 20. Juli ist deshalb nicht `ja`. -/
example : mitteilungEnde ⟨2026, 7, 4⟩ = Ende.offen (AVG.Fristen.tagNr 2026 7 18) (AVG.Fristen.tagNr 2026 7 20) := by decide +kernel
example : mitteilungRechtzeitig ⟨2026, 7, 4⟩ ⟨2026, 7, 20⟩ .ja = .offen := by decide +kernel
example : mitteilungRechtzeitig ⟨2026, 7, 4⟩ ⟨2026, 7, 21⟩ .ja = .nein := by decide +kernel

/-- Vollständigkeitserklärung für 2026: der 1. März 2027 ist ein Montag, das Ende steht fest. -/
example : vollstaendigkeitEnde 2026 = Ende.am (AVG.Fristen.tagNr 2027 3 1) := by decide +kernel

/-- Für 2024 ist der 1. März 2025 ein Samstag: das Ende ist `offen` zwischen Samstag und Montag, 3. März. -/
example : vollstaendigkeitEnde 2024 = Ende.offen (AVG.Fristen.tagNr 2025 3 1) (AVG.Fristen.tagNr 2025 3 3) := by decide +kernel

/-- Löschung sieben Jahre nach dem 1. Juni 2026 (Jahrestag: Mittwoch, 1. Juni 2033): davor nicht, am Jahrestag `offen`, danach fällig. -/
example : loeschpflichtFaellig ⟨2026, 6, 1⟩ ⟨2033, 5, 31⟩ 7 .nein = .nein := by decide +kernel
example : loeschpflichtFaellig ⟨2026, 6, 1⟩ ⟨2033, 6, 1⟩ 7 .nein = .offen := by decide +kernel
example : loeschpflichtFaellig ⟨2026, 6, 1⟩ ⟨2033, 6, 2⟩ 7 .nein = .ja := by decide +kernel

/-- Mit einer offenen Ausnahme bleibt die Frage nach dem Jahrestag `offen`. -/
example : loeschpflichtFaellig ⟨2026, 6, 1⟩ ⟨2033, 6, 2⟩ 7 .offen = .offen := by decide +kernel

/-- Jahrestag am Wochenende: Der 5. Juni 2033 ist ein Sonntag, am Montag, 6. Juni, bleibt die Löschfrist deshalb `offen` (Pfingstmontag). -/
example : loeschpflichtFaellig ⟨2026, 6, 5⟩ ⟨2033, 6, 6⟩ 7 .nein = .offen := by decide +kernel

/-- Die Höchstdauer von zehn Jahren (Jahrestag: Sonntag, 1. Juni 2036, Montag ist Pfingstmontag). -/
example : hoechstdauerEingehalten ⟨2026, 6, 1⟩ ⟨2036, 5, 31⟩ 10 = .ja := by decide +kernel
example : hoechstdauerEingehalten ⟨2026, 6, 1⟩ ⟨2036, 6, 2⟩ 10 = .offen := by decide +kernel
example : hoechstdauerEingehalten ⟨2026, 6, 1⟩ ⟨2036, 6, 4⟩ 10 = .nein := by decide +kernel

end AustrianLawLean.Foerdertransparenz.Fristen
