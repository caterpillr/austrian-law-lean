import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Musikschulgesetz 2012: Schulgeld, Ermäßigung und Rückerstattung (§ 12 K-MSchG 2012)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht konsolidiert Kärnten, Gesamte Rechtsvorschrift vom 23. Dezember 2026 (Kärntner Musikschulgesetz 2012 –
K-MSchG 2012, LGBl Nr 73/2012, Gesetzesnummer `20000243`). § 12 steht im RIS mit Fassungsbeginn 1. September 2012 (Dokumentnummer
`LKT40007618`) und ist seither unverändert. Andere Paragraphen sind später geändert worden (LGBl Nr 29/2015 und 36/2022: etwa § 2 ab
1. Jänner 2022, §§ 3, 5 bis 9 und 15 ab 1. Juli 2015); das betrifft dieses Modell nicht.
Quelle: Rechtsinformationssystem des Bundes (RIS), abgerufen am 23. Dezember 2026, CC BY 4.0.

Zitate (Wortlaut der Fassung vom 23. Dezember 2026):
* **§ 12 Abs 1 K-MSchG 2012:** „Für die Unterrichtserteilung ist von der Landesregierung für jedes begonnene Schuljahr ein Schulgeld einzuheben.“
* **§ 12 Abs 2 K-MSchG 2012:** „Die Höhe des Schulgeldes ist von der Landesregierung in einheitlichen Sätzen für gleichartige Leistungen für jedes Schuljahr festzulegen.“
* **§ 12 Abs 3 Satz 1 K-MSchG 2012:** „Die Landesregierung kann Schülern, nach vorheriger Anhörung der betreffenden Musikschule, aus besonders berücksichtigungswürdigen Gründen im Einzelfall das Schulgeld ermäßigen oder erlassen, wobei insbesondere auf die familiären, persönlichen und sozialen Verhältnisse Bedacht zu nehmen ist.“
* **§ 12 Abs 3 Satz 2 K-MSchG 2012:** „Ist ein Schüler aus besonders berücksichtigungswürdigen Gründen (insbesondere Krankheit oder Umzug) nicht im Stande, das begonnene Schuljahr zu beenden, hat ihm die Landesregierung das für das begonnene Schuljahr bereits vollständig geleistete Schulgeld anteilsmäßig zurückzuerstatten.“

Lesarten (der Wortlaut entscheidet sie nicht):
* **Anhörung als Voraussetzung:** Die „vorherige Anhörung“ wird als Voraussetzung gelesen. Ohne sie ist eine Ermäßigung nach Satz 1
  nicht gedeckt (`ermaessigungNachGrund`, Ergebnis ‚nein‘).
* **Vollständig geleistet:** Satz 2 nennt nur das vollständig geleistete Schulgeld. Bei Teilzahlung erfasst der Satz nach dem Modell
  nichts (`rueckerstattungPflicht`, ‚nein‘).
* **Anteilsmäßig:** Der Wortlaut sagt nicht, nach welcher Einheit (Tage, Monate, Unterrichtswochen) zurückzuerstatten ist. Das Modell
  nennt keinen Betrag; es gibt dafür keine Konstante.
* **Krankheit oder Umzug als Beispiele:** „insbesondere“ nennt Beispiele, keine abschließende Liste. Ob ein anderer Grund
  „besonders berücksichtigungswürdig“ ist, ist eine Wertung (`Wertung`), die das Modell offen lässt.

Nicht modelliert: Aufnahme und Eignung (§ 4); Gemeindebeitrag zum Sachaufwand (§ 9 Abs 3 bis 7). Dort gilt nach § 9 Abs 6 keine Beitragspflicht
der Gemeinden für Schüler mit eigenen steuerpflichtigen Einkünften über dem Anfangsgehalt der Verwendungsgruppe C (eine Eingabe, die das
Modell nicht festlegt), und nach § 9 Abs 7 ist von diesen Schülern und von Schülern aus anderen Bundesländern ein Beitrag einzuheben;
für diesen Beitrag gilt § 12 Abs 3 sinngemäß (Ermäßigung und Rückerstattung auch dort; nicht modelliert). Ferner: slowenische
Musikschule (§ 5a), Musikschulkonzept und Musikschulplan (§ 2).

## Geltungsbeginn

§ 12 gilt seit dem 1. September 2012 (Inkrafttreten nach § 16 Abs 1; das Gesetz LGBl Nr 44/1991 tritt mit diesem Tag außer Kraft). Gelesen:
§ 16 (Inkrafttreten, Übergang: alte Verträge nach Abs 5, Musikschulbeirat nach Abs 2) und Anlage 1. Vor dem 1. September 2012 gibt die
Funktion `ermaessigungZumStichtag` `none` aus (nicht geprüft, nicht `nein`).

## Rechtsprechung

Abfrage im RIS am 23. Dezember 2026 (Justiz, Vwgh, Vfgh, Lvwg; Norm „Kärntner Musikschulgesetz 2012“ und „K-MSchG 2012“): keine
Treffer. Die Lvwg-Suche setzt einen Standard ab 1. Jänner 2014. Die Lesarten sind daher Lesarten, keine Rechtsprechungssätze.

## Befunde

* **Ermäßigung ohne Anhörung ist nicht gedeckt (`ohne_anhoerung_nein`):** Die Befugnis hängt an der Anhörung der Musikschule.
* **Rückerstattung nur bei voller Zahlung und nicht möglichem Abschluss (`rueckerstattung_ja_nur_bei_voller_zahlung`):** ausgewiesen.

-/

-- Modultabelle: § 12 K-MSchG 2012 (Schulgeld, Ermäßigung, Rückerstattung) | `ohne_anhoerung_nein`, `rueckerstattung_ja_nur_bei_voller_zahlung`

namespace AustrianLawLean.KtnMSchG.Schulgeld

open AustrianLawLean.Grundlagen.Wertung


/-- Ermäßigung oder Erlass nach § 12 Abs 3 Satz 1 K-MSchG 2012. Die Landesregierung ‚kann‘: das ist eine Befugnis, keine Pflicht.
    Ohne vorherige Anhörung der Musikschule ist die Ermäßigung nach dieser Norm nicht gedeckt (Lesart, Dateikopf): ‚nein‘.
    Mit Anhörung entscheidet die Wertung „besonders berücksichtigungswürdig“; sie bleibt ‚offen‘, wenn die Tatsachen sie nicht tragen. -/
def ermaessigungNachGrund (anhoerungErfolgt : Bool) (beruecksichtigungswuerdig : Wertung) : Wertung :=
  if anhoerungErfolgt then beruecksichtigungswuerdig else .nein

/-- Ohne Anhörung ist die Ermäßigung nach dieser Norm nicht gedeckt, auch wenn der Grund feststeht (ausgewiesen: Auswertung des Falls
    ohne Anhörung). -/
theorem ohne_anhoerung_nein (g : Wertung) : ermaessigungNachGrund false g = .nein := rfl

/-- Eine Ermäßigung nach Satz 1 ist nur dann ‚ja‘, wenn die Anhörung erfolgt ist (ausgewiesen: Auswertung des Falls ‚ja‘). -/
theorem ermaessigung_ja_nur_mit_anhoerung (a : Bool) (g : Wertung) (h : ermaessigungNachGrund a g = .ja) : a = true := by
  cases a with
  | false => simp [ermaessigungNachGrund] at h
  | true => rfl

/-- Beispiel: Die Anhörung ist erfolgt und der Grund steht fest: ‚ja‘. -/
example : ermaessigungNachGrund true .ja = .ja := rfl

/-- Beispiel: Die Anhörung ist erfolgt, der Grund ist nicht entschieden: ‚offen‘. -/
example : ermaessigungNachGrund true .offen = .offen := rfl

/-- Beispiel: Ohne Anhörung ist das Ergebnis ‚nein‘, auch wenn der Grund ‚ja‘ wäre. -/
example : ermaessigungNachGrund false .ja = .nein := rfl

/-- Rückerstattung nach § 12 Abs 3 Satz 2 K-MSchG 2012. Eine Pflicht entsteht nur, wenn der Schüler das begonnene Schuljahr nicht beenden
    kann (Tatsache, Eingabe), das Schulgeld vollständig geleistet ist (Tatsache, Eingabe, Lesart: bei Teilzahlung erfasst der Satz nichts)
    und der Grund „besonders berücksichtigungswürdig“ zutrifft (Wertung). Sonst ist das Ergebnis ‚nein‘. -/
def rueckerstattungPflicht (nichtImStande vollstaendigGeleistet : Bool) (grund : Wertung) : Wertung :=
  if nichtImStande && vollstaendigGeleistet then grund else .nein

/-- Eine Rückerstattung nach Satz 2 ist nur dann ‚ja‘, wenn der Schüler nicht beenden konnte und das Schulgeld vollständig bezahlt war
    (ausgewiesen: Auswertung des Falls ‚ja‘). -/
theorem rueckerstattung_ja_nur_bei_voller_zahlung (b c : Bool) (g : Wertung) (h : rueckerstattungPflicht b c g = .ja) :
    b = true ∧ c = true := by
  cases b <;> cases c <;> simp [rueckerstattungPflicht] at h ⊢

/-- Beispiel: Der Schüler kann nicht beenden, das Schulgeld ist vollständig bezahlt, der Grund ist festgestellt: ‚ja‘. -/
example : rueckerstattungPflicht true true .ja = .ja := rfl

/-- Beispiel: Teilzahlung: nach Satz 2 nichts zu erstatten, ‚nein‘, auch wenn der Grund ‚ja‘ wäre. -/
example : rueckerstattungPflicht true false .ja = .nein := rfl

/-- Beispiel: Der Schüler konnte das Schuljahr beenden: ‚nein‘ nach dieser Norm. -/
example : rueckerstattungPflicht false true .ja = .nein := rfl

/-- Ermäßigung zum Stichtag: nach dem Inkrafttreten am 1. September 2012 die Antwort aus `ermaessigungNachGrund`; davor gilt das
    frühere Gesetz (nicht geprüft), also `none`. -/
def ermaessigungZumStichtag (stichtagNachInkraft : Bool) (anhoerungErfolgt : Bool) (beruecksichtigungswuerdig : Wertung) : Option Wertung :=
  if stichtagNachInkraft then some (ermaessigungNachGrund anhoerungErfolgt beruecksichtigungswuerdig) else none

/-- Vor dem Inkrafttreten gibt das Modell keine Antwort (ausgewiesen: nicht geprüft). -/
theorem vor_inkraft_nicht_geregelt (a : Bool) (g : Wertung) : ermaessigungZumStichtag false a g = none := rfl

end AustrianLawLean.KtnMSchG.Schulgeld
