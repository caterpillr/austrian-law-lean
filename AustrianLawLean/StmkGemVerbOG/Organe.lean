import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Gemeindeverbandsorganisationsgesetz: Genehmigung, Ausscheiden, Organe und Fristen

Keine Rechtsauskunft. Siehe README.

Fassung: § 3 (`LST40000650`), § 4 (`LST40000651`), § 13 (`LST40017817`), § 17 (`LST40000662`), § 18 (`LST40000663`),
§ 21a (`LST40000667`). Gesetzesnummer `20000050`, RIS, Landesrecht Steiermark, Stand 30. Dezember 2026.
Die Fassungen gelten seit: § 3 seit 1. Jänner 2013, § 4, § 17 und § 18 seit 1. November 1997, § 13 seit 6. Dezember 2014, § 21a seit 1. Jänner 1999.
Die Kosten- und Beitragsregeln (§§ 8, 9) stehen in `StmkGemVerbOG/Kosten.lean`.

Wortlaut (RIS, Volltext in Kraft am 30. 12. 2026):
* § 4 Abs 2: „Die Annahme der Erklärung über das Ausscheiden einer Gemeinde kann dann nicht verweigert werden, wenn der Zweck des
  Gemeindeverbandes durch das Ausscheiden dieser Gemeinde nicht gefährdet wird und weiters gewährleistet ist, daß die ausscheidende
  Gemeinde die ihr nunmehr wieder zufallenden Aufgaben selbst besorgen kann.“
* § 3 Abs 1: „Die Genehmigung ist durch Verordnung zu erteilen, wenn die Vereinbarung den Bestimmungen dieses Gesetzes entspricht“
* § 17 Abs 1: „Die Bestellung eines Verbandsvorstandes kann entfallen, wenn die Zahl der verbandsangehörigen Gemeinden weniger als zehn beträgt.“
* § 18 Abs 1: „besteht der Verbandsvorstand aus dem Obmann und mindestens vier Mitgliedern.“
* § 21a Abs 3: „Die Höhe der Aufwandsersätze ist von der Verbandsversammlung innerhalb dreier Monate nach Wirksamwerden der Bildung
  des Gemeindeverbandes festzusetzen.“

Lesarten (im Modell gewählt, im Text nicht ausdrücklich geregelt):
* Die Fristen des § 21a Abs 3 zählen nach dem Datum-Modul (Monate mit Klemmregel, der Tag des Ereignisses zählt nicht).
  Verschiebt ein Samstag, Sonntag oder Feiertag das Fristende (§ 33 Abs 2 AVG, § 903 ABGB), entscheidet das Modul nicht;
  der rechnerische Tag ist nur die früheste Grenze.
* § 3 Abs 1: „ist … zu erteilen, wenn“ nennt die Voraussetzungen der Verordnung. Fehlt eine, sagt der Text nicht, dass die
  Genehmigung versagt wird; die Versagung ist ein Bescheid (Abs 2). Darum gibt die Funktion nur `ja` oder `offen`, nie `nein`.
* § 17 Abs 1: „kann entfallen, wenn … weniger als zehn beträgt“ gibt eine Befugnis unter dieser Bedingung. Bei zehn oder mehr
  Gemeinden ist der Entfall nach dem Satz nicht vorgesehen (`ja`); unter zehn Gemeinden ist er nur zulässig (`offen`).
* § 18 Abs 1: „mindestens vier Mitgliedern“ ist eine Untergrenze; für mehr als 20 und mehr als 30 Gemeindevertreter nennt der
  Text feste Zahlen („weiteren sechs“, „weiteren zehn“).

## Geltungsbeginn

Die Fassungen sind je Funktion verschieden. Vor dem Stichtag der geltenden Fassung antworten die Funktionen mit
`none` (nicht gelesen), nie mit der heutigen Regel: § 3 Abs 1 ab 1. Jänner 2013 (`verordnungErteilbarAm`), § 13 Abs 2 ab 6. Dezember
2014 (`vertreterZahlAm`; die Tabelle der Fassung ab 2002 ist nicht gegen die Fassungen davor geprüft), § 21a Abs 3 ab 1. Jänner 1999
(`aufwandsersatzFristRechnerisch`). § 4, § 17 und § 18 sind seit 1997 unverändert, die Funktionen gelten für alle Daten ab 1. November 1997.

## Lesarten

Die Frist des § 21a Abs 3 fällt nicht in die Zeit der COVID-19-Gesetze (22. März bis 30. April 2020: Hemmung und Verlängerung der Fristen vor Behörden). Die Hemmung ist für Organe eines Gemeindeverbandes nicht geprüft. Darum gibt die Funktion `none`, wenn Frist und Zeitraum sich überschneiden.

Rechtsprechung: siehe den Abschnitt am Ende.
-/

-- Modultabelle: § 3 Abs 1, § 4 Abs 2, § 13 Abs 2, § 17 Abs 1, § 18 Abs 1, § 21a Abs 3 Stmk GemVerbOG | `vertreterZahl`, `vorstandVorgesehen`, `ausscheidenNichtVerweigerbar`, `aufwandsersatzFristRechnerisch`

set_option autoImplicit false

namespace AustrianLawLean.StmkGemVerbOG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Aufgabenart der Gemeindeverband-Vereinbarung nach § 3 Abs 1 lit a und lit b. -/
inductive Aufgabenart where
  /-- Hoheitsverwaltung (lit a). -/
  | hoheitlich
  /-- Besorgung von Privatrechten (lit b). -/
  | privatrechtlich
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Die Genehmigung ist durch Verordnung zu erteilen, wenn die Vereinbarung dem Gesetz entspricht und bei Hoheitsverwaltung
die Funktion der Gemeinden als Selbstverwaltungskörper nicht gefährdet (lit a) bzw. bei Privatrechten im Interesse der Gemeinden liegt
(lit b). Die Wertungen sind Eingaben. Das Ergebnis ist `ja` (Verordnung) oder `offen`, nie `nein` (Lesart im Kopf).

@key p3/abs1
@nicht-modelliert p3/abs2: Versagung durch Bescheid, die Form der Entscheidung, nicht Gegenstand dieser Funktion
@nicht-modelliert p3/abs3: Inhalt der Satzung (Regelungsauftrag), kein Rechtsfolgenausspruch -/
def verordnungErteilbar (aufgabe : Aufgabenart) (gesetzeskonform funktionGefaehrdet zweckInteresse : Wertung) : Wertung :=
  match und gesetzeskonform
      (match aufgabe with
        | .hoheitlich => nicht funktionGefaehrdet
        | .privatrechtlich => zweckInteresse) with
  | .ja => .ja
  | _ => .offen

/-- Die Regel des § 3 Abs 1 gilt in der Fassung seit 1. Jänner 2013. Davor `none`. -/
def verordnungErteilbarAm (stichtag : Datum) (aufgabe : Aufgabenart) (gesetzeskonform funktionGefaehrdet zweckInteresse : Wertung) :
    Option Wertung :=
  if Datum.le ⟨2013, 1, 1⟩ stichtag then some (verordnungErteilbar aufgabe gesetzeskonform funktionGefaehrdet zweckInteresse)
  else none

/-- § 3 Abs 1 lit a: Hoheitsverwaltung, Funktion nicht gefährdet, Vereinbarung gesetzeskonform: Verordnung. -/
theorem hoheit_nicht_gefaehrdet_verordnung :
    verordnungErteilbar .hoheitlich .ja .nein .offen = .ja := rfl

/-- Gefährdete Funktion: keine Verordnung nach lit a, aber auch kein `nein` (der Text sagt nur, wann die Verordnung zu erteilen ist). -/
theorem hoheit_gefaehrdet_offen :
    verordnungErteilbar .hoheitlich .ja .ja .ja = .offen := rfl

/-- Privatrechtliche Aufgabe ohne Feststellung des Interesses: `offen`. -/
theorem privat_ohne_interesse_offen :
    verordnungErteilbar .privatrechtlich .ja .nein .offen = .offen := rfl

/-- Vor dem 1. Jänner 2013 ist die Fassung nicht gelesen. -/
theorem verordnung_vor_2013_none :
    verordnungErteilbarAm ⟨2012, 12, 31⟩ .hoheitlich .ja .nein .offen = none := rfl

/-- § 4 Abs 2 Satz 2 und 3: Die Annahme der Ausscheidungserklärung „kann dann nicht verweigert werden, wenn“ der Zweck nicht gefährdet
wird (`zweck`) und die Gemeinde die Aufgaben selbst besorgen kann (`selbst`). Ist eine Bedingung nicht erfüllt, sagt der Text nichts
über die Verweigerung: Das Ergebnis ist `ja` oder `offen`, nie `nein` (kein Umkehrschluss). Die Genehmigung nach § 4 Abs 4 bleibt nötig.

@key p4/abs2
@nicht-modelliert p4/abs1: Vereinbarung über die Bildung, Willenserklärungen, Satzung: Gründung, nicht die Ausscheidung
@nicht-modelliert p4/abs3: Stimmverbot der ausscheidenden Gemeinde bei der Beschlussfassung, nicht als Rechenregel geprüft
@nicht-modelliert p4/abs4: Genehmigung des Beschlusses durch Bescheid, nur als Voraussetzung erwähnt -/
def ausscheidenNichtVerweigerbar (zweck selbst : Wertung) : Wertung :=
  match und zweck selbst with
  | .ja => .ja
  | _ => .offen

/-- Beide Bedingungen erfüllt: die Annahme darf nicht verweigert werden. -/
theorem ausscheiden_beide_ja : ausscheidenNichtVerweigerbar .ja .ja = .ja := rfl

/-- Zweck gefährdet: der Text sagt nichts, also `offen` (nicht `nein`). -/
theorem ausscheiden_zweck_gefaehrdet : ausscheidenNichtVerweigerbar .nein .ja = .offen := rfl

/-- Die Funktion gibt nie `nein`: keine Verweigerung wird aus dem Text nicht abgeleitet. -/
theorem ausscheiden_nie_nein (z s : Wertung) : ausscheidenNichtVerweigerbar z s ≠ .nein := by
  unfold ausscheidenNichtVerweigerbar
  split <;> decide

/-- § 13 Abs 2 (Tabelle): Vertreter je verbandsangehöriger Gemeinde nach der Einwohnerzahl. Bis 2.000 Einwohner 1, über 2.000 bis 5.000
2, über 5.000 bis 10.000 3, über 10.000 bis 50.000 4, über 50.000 5. Die Einwohnerzahl ist nach dem letzten Volkszählungsergebnis zu
ermitteln (§ 13 Abs 3, Eingabe).

@key p13/abs2
@key p13/abs3
@nicht-modelliert p13/abs1: Wahl der Vertreter durch den Gemeinderat nach Wahlparteien, Ersatzmitglieder, Eignung der Vertreter
@nicht-modelliert p13/abs4: Aufgaben der Verbandsversammlung (Wahl, Voranschlag, Beiträge), Rahmen ohne eigene Zahl -/
def vertreterZahl (einwohner : Nat) : Nat :=
  if einwohner ≤ 2000 then 1
  else if einwohner ≤ 5000 then 2
  else if einwohner ≤ 10000 then 3
  else if einwohner ≤ 50000 then 4
  else 5

/-- Die Tabelle gilt in der Fassung seit 6. Dezember 2014. Für einen früheren Stichtag `none`. Die Anzahl ist nach § 13 Abs 3 am
Stichtag der Ermittlung zu bestimmen.

@key p13/abs3 -/
def vertreterZahlAm (stichtag : Datum) (einwohner : Nat) : Option Nat :=
  if Datum.le ⟨2014, 12, 6⟩ stichtag then some (vertreterZahl einwohner) else none

theorem vertreter_bis_2000 : vertreterZahl 2000 = 1 := rfl
theorem vertreter_2001 : vertreterZahl 2001 = 2 := rfl
theorem vertreter_5000 : vertreterZahl 5000 = 2 := rfl
theorem vertreter_5001 : vertreterZahl 5001 = 3 := rfl
theorem vertreter_50000 : vertreterZahl 50000 = 4 := rfl
theorem vertreter_50001 : vertreterZahl 50001 = 5 := rfl
theorem vertreter_vor_2014_none : vertreterZahlAm ⟨2014, 12, 5⟩ 3000 = none := rfl
theorem vertreter_nach_2014 : vertreterZahlAm ⟨2015, 1, 1⟩ 3000 = some 2 := rfl

/-- Die Zahl der Vertreter steigt nicht, wenn die Einwohnerzahl nicht steigt (die Tabelle ist nicht fallend). -/
theorem vertreterZahl_nicht_fallend {a b : Nat} (h : a ≤ b) : vertreterZahl a ≤ vertreterZahl b := by
  unfold vertreterZahl
  (repeat' split) <;> omega

/-- § 18 Abs 1: Mitglieder des Verbandsvorstandes ohne den Obmann. Bei mehr als 30 Gemeindevertretern genau zehn, bei mehr als 20
genau sechs, sonst mindestens vier (der Text setzt nach oben keine Grenze; Lesart im Kopf). Der Obmann kommt dazu.

@key p18/abs1
@nicht-modelliert p18/abs2: Wahl der Mitglieder aus der Mitte der Verbandsversammlung, keine Zahl -/
def vorstandMitglieder (vertreter : Nat) : Nat :=
  if 30 < vertreter then 10 else if 20 < vertreter then 6 else 4

theorem vorstand_20 : vorstandMitglieder 20 = 4 := rfl
theorem vorstand_21 : vorstandMitglieder 21 = 6 := rfl
theorem vorstand_30 : vorstandMitglieder 30 = 6 := rfl
theorem vorstand_31 : vorstandMitglieder 31 = 10 := rfl

/-- § 17 Abs 1: Der Verbandsvorstand ist vorgesehen (`ja`), wenn zehn oder mehr Gemeinden verbandsangehörig sind und der Verband nicht
Aufgaben des übertragenen Wirkungsbereiches besorgt; er entfällt (`nein`), wenn der Verband übertragene Aufgaben besorgt; sonst kann er
entfallen (`offen`, Befugnis unter weniger als zehn Gemeinden).

@key p17/abs1
@nicht-modelliert p17/abs2: Prüfungsausschuss der Verbandsversammlung, Zahl bestimmt die Versammlung, keine Rechtsfolge hier
@nicht-modelliert p17/abs3: Ausschüsse für Fach- oder Verwaltungsaufgaben, freie Wahl der Versammlung -/
def vorstandVorgesehen (gemeinden : Nat) (uebertragen : Bool) : Wertung :=
  if uebertragen then .nein
  else if 10 ≤ gemeinden then .ja
  else .offen

theorem vorstand_uebertragen_entfaellt : vorstandVorgesehen 3 true = .nein := rfl
theorem vorstand_zehn_vorgesehen : vorstandVorgesehen 10 false = .ja := rfl
theorem vorstand_neun_offen : vorstandVorgesehen 9 false = .offen := rfl

/-- § 21a Abs 3: Die Verbandsversammlung setzt die Aufwandsersätze innerhalb dreier Monate nach dem Wirksamwerden der Bildung fest.
Ergebnis: der rechnerische letzte Tag, drei Monate nach dem Wirksamwerden (Klemmregel des Datum-Moduls: 30. November wird 29. Februar).
Verschiebt ein Samstag, Sonntag oder Feiertag das Fristende, entscheidet das Modul nicht (Lesart im Kopf). Vor dem 1. Jänner 1999
ist die Fassung nicht gelesen: `none`.

@key p21a/abs3
@nicht-modelliert p21a/abs1: Anspruch auf Aufwandsersatz nach Art und Ausmaß der Aufgaben, Höhe durch die Versammlung, keine Rechenregel
@nicht-modelliert p21a/abs2: Reisekosten der übrigen Vertreter, Höhe nicht im Text -/
def aufwandsersatzFristRechnerisch (wirksam : Datum) : Option Datum :=
  let ende := wirksam.plusMonate 3
  if Datum.le ⟨1999, 1, 1⟩ wirksam && !(Datum.le wirksam ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende) then some ende
  else none

theorem aufwand_frist_1_1 : aufwandsersatzFristRechnerisch ⟨2027, 1, 1⟩ = some ⟨2027, 4, 1⟩ := rfl
theorem aufwand_frist_klemme : aufwandsersatzFristRechnerisch ⟨2027, 11, 30⟩ = some ⟨2028, 2, 29⟩ := rfl
theorem aufwand_frist_vor_1999 : aufwandsersatzFristRechnerisch ⟨1998, 12, 31⟩ = none := rfl
theorem aufwand_frist_covid : aufwandsersatzFristRechnerisch ⟨2020, 3, 1⟩ = none := rfl
theorem aufwand_frist_nach_covid : aufwandsersatzFristRechnerisch ⟨2020, 6, 1⟩ = some ⟨2020, 9, 1⟩ := rfl

end AustrianLawLean.StmkGemVerbOG
