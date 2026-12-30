import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Normengesetz 2016: Satzungspflicht bei großen Ausgaben, Schlichtungsstelle, Bund- und Länderbeitrag, Inkrafttreten (§§ 4, 13, 15, 19)

Fassung: RIS, Bundesrecht, geltende Fassung am 30. Dezember 2026, Gesetzesnummer `20009413` (Texte aus dem Index der Familie).
Dokumentnummern: § 4 (`NOR40177323`, seit 1. 1. 2018; Fassung vom 1. 4. 2016 bis 31. 12. 2017 (ältere Fassung, nicht im Stand geführt)), § 13
(`NOR40177332`, seit 1. 1. 2018), § 15 (`NOR40177334`, seit 1. 4. 2016; Fassung vom 1. 1. 2016 bis 31. 3. 2016 (ältere Fassung, nicht im Stand geführt)),
§ 19 (`NOR40177338`, seit 1. 4. 2016).

Zitate (Wortlaut des Gesetzes):
* **§ 4 Abs 4 Z 3 lit b:** „auf denselben Verwendungszweck gerichtete Ausgaben, die einen Gesamtbetrag von 100.000 Euro pro Jahr
  übersteigen“ (Einstimmigkeitserfordernis des Leitungsorgans; die Satzung hat es vorzusehen).
* **§ 13 Abs 1:** „Die Schlichtungsstelle besteht aus 7 Mitgliedern (einem Vorsitzenden, einem Stellvertreter und fünf Beisitzern).
  Sie fällt ihre Beschlüsse in Dreiersenaten bestehend aus dem Vorsitzenden (im Falle seiner Verhinderung seinem Stellvertreter)
  und zwei Beisitzern.“
* **§ 15 Abs 3:** „Der Bund stellt der Normungsorganisation jährlich Mittel in Höhe von 1,6 Millionen Euro zur Verfügung. Die Länder
  ersetzen dem Bund 40 % des der Normungsorganisation bereitgestellten Betrages.“
* **§ 15 Abs 4:** „Die Aufteilung des Länderbeitrages erfolgt nach der Volkszahl.“ und „in der Folge jährlich bis spätestens 31. März“.
  Die erste Zahlung: „spätestens drei Monate nach Inkrafttreten dieses Gesetzes“.
* **§ 15 Abs 8:** „Erlischt die Befugnis der Normungsorganisation, gebühren die Mittel gemäß § 15 Abs. 3 bis 5 nur nach
  Kalendermonaten anteilig.“
* **§ 19 Abs 1:** „tritt dieses Bundesgesetz mit 1. April 2016 in Kraft“; **§ 19 Abs 2:** „§ 9 und § 15 Abs. 3 bis 6 und 8 treten mit
  1. Jänner 2016 in Kraft.“; **§ 19 Abs 3:** „§ 4 Abs. 4, § 8 Abs. 4 und 5 und die §§ 12 bis 14 treten mit 1. Jänner 2018 in Kraft.“

## Geltungsbeginn

Die Funktionen mit einem `stichtag` gelten nach § 19: die Mittelregel des § 15 Abs 3 bis 6 und 8 seit 1. Jänner 2016, § 4 Abs 4 seit
1. Jänner 2018. Für einen früheren Tag als den Stichtag der Regel gibt die Funktion `offen` aus, nie „nein“. Das Normengesetz 1971 ist
nicht modelliert.

## Annahmen

* **Anteiliger Betrag (§ 15 Abs 8):** Gerechnet wird der Bundesbetrag. Der Länderersatz ist nicht anteilig gerechnet. Ob der angebrochene
  Monat des Erlöschens zählt, sagt der Text nicht: `monate` ist die Zahl der vollen Kalendermonate als Eingabe.
* **Jährliche Überweisung (§ 15 Abs 4):** „in der Folge jährlich“ beginnt nach der ersten Überweisung 2016; ab 2017 gibt die Funktion das Ende.
* **Verteilung der Länderanteile (§ 15 Abs 4):** Der Text sagt „nach der Volkszahl“. Das Modell rechnet die anteilige Verteilung
  (Länderbeitrag mal Volkszahl des Landes, geteilt durch die Summe). Die Volkszahlen sind Eingaben; das Modell kennt keine. Wo der
  Betrag nicht in ganzen Cent aufgeht, sagt das Modell `none`, denn der Text rundet nicht.
* **Frist für die erste Zahlung der Länder (§ 15 Abs 4):** „dieses Gesetzes“ meint entweder das Bundesgesetz mit dem Stichtag 1. April
  2016 (§ 19 Abs 1) oder die Regel des § 15 Abs 3 bis 6 mit 1. Jänner 2016 (§ 19 Abs 2). Das Modell rechnet beide; dazwischen `offen`.
* **Satzungspflicht (§ 4 Abs 4):** Die Vorschrift verlangt von der Satzung eine Regel. Sie ist keine Entscheidungsregel für einen
  einzelnen Beschluss. Das Modell antwortet, ob die Satzung die Einstimmigkeit vorsehen muss, nicht ob ein Beschluss einstimmig war.
* **Jahresbetrag (§ 4 Abs 4 Z 3 lit b):** Der Gesamtbetrag der gleichgerichteten Ausgaben pro Jahr ist eine Eingabe. Ob Ausgaben auf
  „denselben Verwendungszweck“ gerichtet sind, ist eine Wertung ohne Voreinstellung.

## Rechtsprechung

Keine Entscheidung zum Normengesetz 2016 gefunden (Abfragen im RIS am 30. Dezember 2026 nach der Norm „NormG 2016“ bei den
ordentlichen Gerichten, VwGH, VfGH und BVwG, keine Treffer). Entscheidungen zum Normengesetz 1971 sind nicht verwendet.

## Befunde

* **Die Länder tragen 40 Prozent des Bundesbetrags (`normg_laenderbeitrag`, ausgewiesen: Wortlaut und Rechnung):**
  Der Bezugsbetrag ist der Bund-Betrag von 1,6 Millionen Euro. Die Gesamtausgaben der Normungsorganisation sind im Gesetz nicht
  genannt und fließen nicht ein.
* **Der Schwellenwert der Satzungspflicht ist ein „übersteigt“, kein „erreicht“ (`normg_einstimmig_schwelle`):** Genau 100 000 Euro
  lösen die Pflicht nicht aus.

## Nicht modelliert

* § 1 bis § 3, § 5 bis § 12 (Befugnis, Grundsätze, Normenarbeit, Verbindlicherklärung, Aufsicht, Widerruf, Schlichtungsverfahren):
  Ermessen oder Verfahren ohne Rechenregel. § 3 Abs 1 („kann mit Bescheid“) ist eine Befugnis, keine Pflicht.
* § 12 Abs 6: Gegen einen Schlichtungsbeschluss ‚ist kein Rechtsmittel zulässig‘ (Wortlaut sinngemäß). Ob Rechtsschutz vor einem Gericht bleibt, ist
  nicht geprüft.
* § 14 (Zusammensetzung des Normungsbeirates): eine Liste von Gremienmitgliedern ohne eigene Rechtsfolge für Bürgerinnen und Bürger.
* § 19 Abs 4 bis 7 (Übergang vom Österreichischen Normungsinstitut): die Fristen 31. Dezember 2017 und 31. Dezember 2019 sind vorbei;
  die Regeln beantworten keine Frage mehr.

@nicht-modelliert p4/abs1: Aufgaben der Normungsorganisation; Verpflichtungen ohne Rechenregel.
@nicht-modelliert p4/abs2: Inhalte der Geschäftsordnung; keine Rechenregel.
@nicht-modelliert p4/abs3: Genehmigung der Geschäftsordnung durch die Aufsichtsbehörde.
@nicht-modelliert p4/abs4/z1: Einrichtung der Schlichtungsstelle in der Satzung.
@nicht-modelliert p4/abs4/satz1: Einleitungssatz; die einzelnen Ziffern sind gesondert eingeordnet.
@nicht-modelliert p4/abs4/z3/satz1: Einleitungssatz der Z 3.
@nicht-modelliert p4/abs4/z3/lita: Bestellung und Abberufung der Geschäftsführung; Einstimmigkeit ohne Schwellenwert.
@nicht-modelliert p4/abs4/z3/litc: Gründung und Betrauung einer Tochtergesellschaft; ohne Schwellenwert.
@nicht-modelliert p4/abs4/z3/litd: Maßnahmen zur Umsetzung von Anordnungen; ohne Schwellenwert.
@nicht-modelliert p13/abs1/satz3: Weitere Regel zur Schlichtungsstelle ohne Rechenregel.
@nicht-modelliert p4/abs4/z2: Vertreter von Bund und Ländern im Leitungsorgan.
@nicht-modelliert p4/abs4/z4: Einsichtsrecht der Mitglieder.
@nicht-modelliert p4/abs4/z5: Regelung für die Auflösung des Vereins.
@nicht-modelliert p4/abs5: Jährlicher Tätigkeitsbericht; keine Frist, die gerechnet würde.
@nicht-modelliert p13/abs2: Bestellung der Mitglieder und Funktionsperiode von drei Jahren.
@nicht-modelliert p13/abs3: Zustimmung des zu Bestellenden; Ehrenamt.
@nicht-modelliert p13/abs4: Unparteilichkeit und Ausschluss nach § 7 AVG.
@nicht-modelliert p13/abs5: Kenntnisse der Mitglieder.
@nicht-modelliert p15/abs1: Sicherheit für die Finanzierung; keine Rechenregel.
@nicht-modelliert p15/abs4/satz2: Volkszahl nach der letzten Registerzählung; die Zahl ist Eingabe.
@nicht-modelliert p15/abs4/satz3: Wirkungsbeginn des Registerzählungsergebnisses; nicht gerechnet.
@nicht-modelliert p15/abs2: Kein Kosten- oder Teilnahmebeitrag für die Mitarbeit; Verbot ohne Betrag.
@nicht-modelliert p15/abs5: Pauschale Abgeltung der Zahlungspflichten; die Aufteilung ist nicht gerechnet.
@nicht-modelliert p15/abs6: Prüfung durch den Rechnungshof.
@nicht-modelliert p15/abs7: Grundsätze der Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit.
@nicht-modelliert p19/abs4: Übergang vom Österreichischen Normungsinstitut; Befugnis nach dessen Verpflichtung.
@nicht-modelliert p19/abs5: Übergangsfrist bis 31. Dezember 2017 (abgelaufen).
@nicht-modelliert p19/abs6: Übergangsfrist bis 31. Dezember 2019 (abgelaufen).
@nicht-modelliert p19/abs7: Zwangslizenz des Vorgängers; keine Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 13, 15, 19 Normengesetz 2016 (Satzungspflicht bei großen Ausgaben, Schlichtungsstelle, Bund- und Länderbeitrag, Inkrafttreten) | `normg_laenderbeitrag`, `normg_einstimmig_schwelle`, `normg_anteilig_monate`

namespace AustrianLawLean.NormG.Normengesetz2016

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (endeAvgOderArt5 Ende)

/-- Das frühere und das spätere Ende zweier Lesarten, `offen` dazwischen, wenn sie verschieden fallen. -/
def zusammen (a b : Ende) : Ende :=
  Ende.aus (min a.frueh b.frueh) (max a.spaet b.spaet)

/-- **§ 15 Abs 3:** Der Bund stellt jährlich 1,6 Millionen Euro bereit, in Cent. -/
def bundesmittelCent : Nat := 160000000

/-- **§ 15 Abs 3:** Der Länderanteil beträgt 40 Prozent des bereitgestellten Betrages. -/
def laenderAnteilProzent : Nat := 40

/-- **§ 15 Abs 3 (Länderbeitrag):** 40 Prozent des Bund-Betrags, in Cent. Ohne Rest.
    @key p15/abs3 -/
def laenderbeitragCent : Nat := bundesmittelCent * laenderAnteilProzent / 100

/-- **§ 15 Abs 4 (Verteilung nach der Volkszahl):** Der Anteil eines Landes mit der Volkszahl `landVz` an der Summe `gesamtVz`.
    Ist der Betrag nicht in ganzen Cent teilbar, sagt das Modell `none`: der Text rundet nicht. Die Volkszahlen sind Eingaben.
    @key p15/abs4 -/
def laenderAnteilCent (landVz gesamtVz : Nat) : Option Nat :=
  if gesamtVz = 0 ∨ gesamtVz < landVz then none
  else if (laenderbeitragCent * landVz) % gesamtVz = 0 then some (laenderbeitragCent * landVz / gesamtVz)
  else none

/-- **§ 15 Abs 8 (Kalendermonate):** Der anteilige Betrag für `monate` Kalendermonate, in Cent. Nur ganze Cent; ein Rest ist `none`.
    Mehr als zwölf Monate sind keine Eingabe des Gesetzes: `none`.
    @key p15/abs8 -/
def anteiligCent (monate : Nat) : Option Nat :=
  if 12 < monate then none
  else if (bundesmittelCent * monate) % 12 = 0 then some (bundesmittelCent * monate / 12)
  else none

/-- **§ 15 Abs 4 (jährliche Überweisung):** Die Länder überweisen „bis spätestens 31. März“ des Jahres; ein Ende an einem freien
    Tag rückt nach `endeAvgOderArt5`. Lesart: Die Frist ist vom Gesetz gesetzt, nicht vom Verwaltungsverfahren.
    @key p15/abs4 -/
def laenderUeberweisungEnde (jahr : Nat) : Option Ende :=
  if 2017 ≤ jahr then some (endeAvgOderArt5 ⟨jahr, 3, 31⟩) else none

/-- **§ 15 Abs 4 (erste Überweisung):** „spätestens drei Monate nach Inkrafttreten dieses Gesetzes“. Die beiden Lesarten des
    Inkrafttretens (§ 19 Abs 1 und Abs 2) ergeben `offen` zwischen dem 1. April und dem 1. Juli 2016.
    @key p15/abs4 -/
def ersteUeberweisungEnde : Ende :=
  zusammen (endeAvgOderArt5 (Datum.plusMonate ⟨2016, 1, 1⟩ 3)) (endeAvgOderArt5 (Datum.plusMonate ⟨2016, 4, 1⟩ 3))

/-- **§ 4 Abs 4 Z 3 lit b (Satzungspflicht):** Die Satzung muss Einstimmigkeit vorsehen, wenn gleichgerichtete Ausgaben pro Jahr
    „einen Gesamtbetrag von 100.000 Euro pro Jahr übersteigen“. `gesamtCent` ist der Jahresbetrag in Cent, `gleicherZweck` die Wertung
    „auf denselben Verwendungszweck gerichtet“ ohne Voreinstellung. Nein, wenn der Betrag nicht übersteigt.
    @key p4/abs4/z3/litb -/
def einstimmigkeitSatzung (gesamtCent : Nat) (gleicherZweck : Wertung) : Wertung :=
  if gesamtCent ≤ 10000000 then nein else gleicherZweck

/-- **§ 4 Abs 4 (Stichtag 1. 1. 2018):** Vor dem Stichtag gibt es die Satzungspflicht nicht; das Modell sagt `offen`, nicht „nein“.
    @key p4/abs4/z3/litb -/
def einstimmigkeitSatzungAb (stichtag : Datum) (gesamtCent : Nat) (gleicherZweck : Wertung) : Wertung :=
  if Datum.le ⟨2018, 1, 1⟩ stichtag then einstimmigkeitSatzung gesamtCent gleicherZweck else offen

/-- **§ 13 Abs 1 (Senat):** Die Schlichtungsstelle hat sieben Mitglieder (ein Vorsitzender, ein Stellvertreter, fünf Beisitzer) und
    entscheidet in Dreiersenaten (Vorsitz und zwei Beisitzer).
    @key p13/abs1/satz1-2 -/
def senatGroesse : Nat := 1 + 2

/-- Die Schlichtungsstelle hat sieben Mitglieder (ein Vorsitzender, ein Stellvertreter, fünf Beisitzer).
    @key p13/abs1/satz1-2 -/
def schlichtungsstelleGroesse : Nat := 1 + 1 + 5

/-- **§ 19 (Inkrafttreten):** Der Tag, an dem die Bestimmung in Kraft tritt. -/
inductive Bestimmung where
  /-- § 19 Abs 1: das Gesetz im Ganzen. -/
  | allgemein
  /-- § 9 und § 15 Abs 3 bis 6 und 8 (§ 19 Abs 2). -/
  | paragraf15Mittel
  /-- § 4 Abs 4, § 8 Abs 4 und 5, §§ 12 bis 14 (§ 19 Abs 3). -/
  | paragraf4Satzung
  deriving DecidableEq, Repr

/-- **§ 19 Abs 1 bis 3:** Der Tag des Inkrafttretens der Bestimmung.
    @key p19/abs1
    @key p19/abs2
    @key p19/abs3 -/
def inKraftsetzung : Bestimmung → Datum
  | .allgemein => ⟨2016, 4, 1⟩
  | .paragraf15Mittel => ⟨2016, 1, 1⟩
  | .paragraf4Satzung => ⟨2018, 1, 1⟩

/-- Die Mittelregel des § 15 gilt früher als das Gesetz im Ganzen. -/
theorem normg_mittel_vor_gesetz : Datum.lt (inKraftsetzung .paragraf15Mittel) (inKraftsetzung .allgemein) = true := by decide

/-! ## Beispiele und Sätze -/

/-- **Frage (Länderbeitrag):** Die Länder tragen 640 000 Euro, 40 Prozent des Bundesbetrags von 1,6 Millionen Euro. -/
theorem normg_laenderbeitrag : laenderbeitragCent = 64000000 ∧ laenderAnteilCent 250 1000 = some 16000000 ∧
    laenderAnteilCent 1 3 = none ∧ laenderAnteilCent 2 1 = none := by
  decide

/-- **Frage (Satzung):** Genau 100 000 Euro verlangen keine Einstimmigkeit; 100 000,01 Euro für denselben Zweck schon. -/
theorem normg_einstimmig_schwelle : einstimmigkeitSatzung 10000000 ja = nein ∧ einstimmigkeitSatzung 10000001 ja = ja ∧
    einstimmigkeitSatzung 10000001 offen = offen := by
  decide

/-- **Frage (Kalendermonate):** Erlischt die Befugnis nach einem Monat, gibt es 1,6 Millionen durch zwölf, also keinen ganzen Cent:
    das Modell sagt `none`. Nach drei Monaten sind es genau 400 000 Euro. -/
theorem normg_anteilig_monate : anteiligCent 1 = none ∧ anteiligCent 3 = some 40000000 ∧ anteiligCent 13 = none := by
  decide

/-- Die Überweisung bis 31. 3. 2024 (Sonntag) rückt über den Ostermontag (1. 4. 2024) auf Dienstag, 2. 4. 2024. -/
theorem normg_ueberweisung_ostern : laenderUeberweisungEnde 2024 = some (Ende.am (Datum.toTag ⟨2024, 4, 2⟩)) ∧
    laenderUeberweisungEnde 2016 = none := by
  decide

/-- Die erste Überweisung der Länder liegt je nach Lesart des Inkrafttretens zwischen dem 1. April und dem 1. Juli 2016. -/
theorem normg_erste_ueberweisung : ersteUeberweisungEnde = Ende.offen (Datum.toTag ⟨2016, 4, 1⟩) (Datum.toTag ⟨2016, 7, 1⟩) := by decide

/-- Die Satzungspflicht gilt erst ab dem 1. 1. 2018; davor ist sie `offen`. -/
theorem normg_satzung_stichtag : einstimmigkeitSatzungAb ⟨2017, 12, 31⟩ 10000001 ja = offen ∧
    einstimmigkeitSatzungAb ⟨2018, 1, 1⟩ 10000001 ja = ja := by
  decide

end AustrianLawLean.NormG.Normengesetz2016
