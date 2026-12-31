import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Europäische Staatsanwaltschaft: Kosten, Übertragung, Einspruch und Übergang (EStA-DG 20011552)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer 20011552 (Europäische Staatsanwaltschafts-Durchführungsgesetz, EUStA-DG). Modelliert sind vier Stellen mit einer
Rechenregel oder einer Schwelle: § 6 (Übertragung der Zuständigkeit), § 15 Abs 2 (Einspruch gegen die Anklageschrift),
§ 16 (außergewöhnlich hohe Kosten) und § 27 (Übergang zu § 11).

Fassung: geltende Fassung am 31. Dezember 2026 (RIS-Gesamttext, Stand 30. 12. 2026). Dokumentnummern: § 6 (`NOR40234510`),
§ 15 (`NOR40270734`), § 16 (`NOR40234520`), § 27 (`NOR40270742`), zusätzlich § 11 in der Fassung ab 1. 11. 2025 (und die frühere Fassung).

Zitate (Wortlaut, Auszug):
* **§ 6:** „In Fällen des Art. 25 Abs. 4 EUStA-VO hat die zuständige Staatsanwaltschaft die Zustimmung dazu zu erteilen, dass die
  EUStA Straftaten verfolgt, wenn 1. die EUStA besser in der Lage ist, die Ermittlungen durchzuführen und die Straftaten aufzuklären,
  und 2. im Einzelfall schutzwürdige Interessen des Opfers nicht überwiegen.“
* **§ 15 Abs 2 Satz 3:** „Ruft die Anklageschrift entgegen Art. 36 Abs. 3 EUStA-VO ein Gericht im Inland an, hat das
  Oberlandesgericht die Anklageschrift zurückzuweisen.“
* **§ 16 Satz 2 und 3:** „Ein außergewöhnlich hohes Ausmaß ist jedenfalls anzunehmen, wenn die Kosten 100.000 Euro übersteigen.“
  Die Entscheidung der EUStA, Kosten zu ersetzen, ist zum Akt zu nehmen oder im Akt zu dokumentieren.
* **§ 27:** „§ 11 in der Fassung des Bundesgesetzes BGBl. I Nr. 65/2025 ist nicht in Verfahren anzuwenden, in denen der unterstützende
  Delegierte Europäische Staatsanwalt nach Art. 31 Abs. 3 der Verordnung (EU) 2017/1939 die gerichtliche Bewilligung bereits vor dem
  Inkrafttreten des genannten Bundesgesetzes beantragt hat.“
* **§ 26 Abs 2:** § 11 in der Fassung BGBl. I Nr. 65/2025 ‚treten mit dem der Kundmachung folgenden Tag in Kraft‘.

## Geltungsbeginn

Die Fassungen von § 6 und § 16 gelten seit 29. 5. 2021 (RIS). Die Fassung von § 11 nach BGBl. I Nr. 65/2025 ist seit 1. 11. 2025 in
Kraft (so das RIS; der Text nennt nur ‚den der Kundmachung folgenden Tag‘). Das Datum ist im Modul als `inkrafttreten2025` gesetzt
und nicht gegen das Bundesgesetzblatt geprüft. Die Funktionen rechnen mit der Fassung am 31. Dezember 2026.

## Modell

Lesarten:
* **§ 6 „wenn“.** Die Annahme: die Fälle des Art. 25 Abs. 4 EUStA-VO liegen vor. Der Text ordnet die Zustimmung an, wenn beide Voraussetzungen vorliegen. Ob die Zustimmung auch ohne sie erteilt
  werden kann, sagt er nicht; das Modell gibt dann `nichtAusgeloest` (die Pflicht entsteht nicht), nicht ‚nein‘. Die EUStA-VO selbst
  ist nicht modelliert.
* **§ 16 Satz 2.** ‚Jedenfalls‘ ist eine hinreichende Bedingung: Übersteigen die Kosten 100.000 Euro, ist das Ausmaß außergewöhnlich
  (`ja`). Darunter sagt der Text nichts; das Modell gibt `offen`, nie ‚nein‘. Die Kosten werden in Cent eingegeben, die Grenze ist
  ‚übersteigen‘, also strikt größer. Gemessen werden die Kosten einer Ermittlungsmaßnahme.
* **§ 15 Abs 2.** Der Grund setzt zweierlei voraus: die Anklageschrift ruft ein Gericht im Inland an, und das widerspricht Art. 36
  Abs. 3 EUStA-VO. Art. 36 Abs. 3 (gelesen, Verordnung (EU) 2017/1939) betrifft Fälle, in denen mehr als ein Mitgliedstaat
  Gerichtsbarkeit hat: Die Ständige Kammer klagt grundsätzlich im Mitgliedstaat des betrauten Delegierten Europäischen
  Staatsanwalts an und bei hinreichenden Gründen in einem anderen. Ob die Anklage dem widerspricht, ist eine Wertung. Fehlt eine
  der beiden Voraussetzungen, ist dieser Grund nicht gegeben (`keinDieserGrund`); das sagt nichts über andere Einspruchsgründe.
* **§ 27.** Die Fassung richtet sich nach dem Datum des Antrags auf gerichtliche Bewilligung: vor dem 1. 11. 2025 alte Fassung von
  § 11 (`altFassung`), sonst die neue (`neueFassung`). Der Text sagt zum Antrag am Tag des Inkrafttretens nichts ausdrücklich; die
  Grenze ist deshalb ‚vor dem Inkrafttreten‘ im strikten Sinn, also der 1. 11. 2025 selbst gilt als neue Fassung.

## Rechtsprechung

Keine gefunden. Die Suche nach dem Titel im RIS (Stand 30. 12. 2026) ergab keinen Rechtssatz der Höchstgerichte zu diesem Gesetz.

## Befunde

* Fehlt eine der beiden Voraussetzungen des § 6, entsteht die Pflicht zur Zustimmung nicht; ob sie dennoch erteilt werden kann, regelt
  die EUStA-VO und ist hier nicht modelliert (`zustimmung_pflicht_nur_bei_beiden`).
* Ab einer Kostenhöhe von mehr als 100.000 Euro ist der Antrag auf Kostenersatz nach § 16 Satz 1 ein Pflichtschritt des Delegierten
  Europäischen Staatsanwalts (Grenze in `grenze_kosten`); darunter bleibt die Frage offen (`aussergewoehnlich_nie_nein`).
* Verfahren, in denen der Antrag auf gerichtliche Bewilligung vor dem 1. 11. 2025 gestellt wurde, bleiben bei der alten Fassung von § 11
  (`fassung11_grenze`).

## Nicht modelliert

* § 1 bis § 5 (Grundsätze, Begriffe, Anwendungsbereich, Wahrnehmung der Aufgaben, Datenschutz): Verweise und Zuständigkeiten ohne
  eigene Rechenregel.
* § 7 (Zuständigkeitskonflikt, OGH-Senat), § 8 (Anzeigepflicht), § 9 (Beginn des Verfahrens), § 10 (Landesgericht am Sitz der
  Staatsanwaltschaft), § 10a (Zuschaltung per Video), § 11 (Landesgericht für Strafsachen Wien) — Zuständigkeiten ohne Rechenregel. Der
  Inhalt des § 11 in der neuen Fassung ist nicht modelliert; nur die Übergangsregel des § 27 steht im Modul.
* § 12 (Amtshilfe), § 13 (Rechtsschutzbeauftragter), § 14 (Einstellung: Verweise auf §§ 190 bis 192 StPO; Abs 3 regelt die Konsultation der Generalprokuratur in drei Fällen und ist nicht modelliert; Konsultation der
  Generalprokuratur), § 15 Abs 1 und 3 (Hauptverfahren, Rechtsmittel), § 17 bis § 24 (Verweise auf ARHG, EU-JZG und INVÜG): die
  Verweisnormen übernehmen Voraussetzungen anderer Gesetze und sind hier nicht nachgebaut.
* § 23 und § 23a (Gebühren und Reisekosten): Verweise auf das GebAG und die Reisegebührenvorschrift.
* § 25 und § 28 (Verweisungen und Vollziehung): ohne Rechtsfolge im Modell.
* § 26 Abs 1 (Inkrafttreten des Gesetzes): der Tag steht nicht im Text.

-/

-- Modultabelle: §§ 6, 15 Abs 2, 16 und 27 EUStA-DG (Übertragung, Einspruch, Kosten, Übergang) | `zustimmung`, `aussergewoehnlichKosten`, `fassung11`

namespace AustrianLawLean.EStADG.Durchfuehrung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 16 Satz 2: die Kostengrenze von 100.000 Euro, in Cent. -/
def kostengrenzeCent : Nat := 10000000

/-- § 16 Satz 2: Übersteigen die Kosten einer Ermittlungsmaßnahme 100.000 Euro, ist ein außergewöhnlich hohes Ausmaß
    anzunehmen (`ja`); darunter sagt der Text nichts (`offen`). Kosten in Cent.
    @key 20011552/p16/t1/satz1, 20011552/p16/t1/satz2
    @nicht-modelliert 20011552/p16/t1/satz3: Dokumentation der Entscheidung der EUStA im Akt; Ordnungsvorschrift. -/
def aussergewoehnlichKosten (kostenCent : Nat) : Wertung :=
  if kostengrenzeCent < kostenCent then ja else offen

/-- Ergebnis für die Zustimmung nach § 6. -/
inductive Zustimmung where
  /-- Beide Voraussetzungen liegen vor: die Zustimmung ist zu erteilen. -/
  | pflicht
  /-- Eine Voraussetzung fehlt: die Pflicht des § 6 entsteht nicht (die Zustimmung nach der EUStA-VO ist nicht modelliert). -/
  | nichtAusgeloest
  /-- Eine Voraussetzung ist offen und keine ist verneint. -/
  | offen
  deriving DecidableEq, Repr

/-- § 6: `besserInLage` ist Z 1; `opferUeberwiegt` ist das Gegenteil von Z 2 (schutzwürdige Interessen des Opfers überwiegen).
    @key 20011552/p6/t1/satz1, 20011552/p6/z1, 20011552/p6/z2 -/
def zustimmung (besserInLage opferUeberwiegt : Wertung) : Zustimmung :=
  match und besserInLage (nicht opferUeberwiegt) with
  | ja => .pflicht
  | nein => .nichtAusgeloest
  | offen => .offen

/-- Ergebnis für den Einspruch nach § 15 Abs 2 Satz 3. -/
inductive Anklagegrund where
  /-- Die Anklage ruft entgegen Art. 36 Abs. 3 ein Gericht im Inland an: das Oberlandesgericht weist sie zurück. -/
  | zurueckweisung
  /-- Dieser Grund liegt nicht vor (nicht: die Anklage ist in Ordnung). -/
  | keinDieserGrund
  /-- Offen, ob die Anrufung dem Art. 36 Abs. 3 widerspricht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 15 Abs 2 Satz 1 und 3: `ruftInlandsgerichtAn` ist Tatsache; `entgegenArt36Abs3` die Wertung, ob die Anrufung dem
    Art. 36 Abs. 3 EUStA-VO widerspricht. Nur beides zusammen ist der Grund; die anderen Einspruchsgründe sind nicht modelliert.
    @key 20011552/p15/abs2/satz1, 20011552/p15/abs2/satz3
    @nicht-modelliert 20011552/p15/abs2/satz2: Erlaubnis des Gerichts, Bedenken dem Oberlandesgericht mitzuteilen; keine Folge für den Grund.
    @nicht-modelliert 20011552/p15/abs1, 20011552/p15/abs3: Zuständigkeit für das Hauptverfahren und Beteiligtenrechte vor dem OGH: kein Teil des Einspruchs. -/
def anklageGrund (ruftInlandsgerichtAn : Bool) (entgegenArt36Abs3 : Wertung) : Anklagegrund :=
  match und (ofBool ruftInlandsgerichtAn) entgegenArt36Abs3 with
  | ja => .zurueckweisung
  | nein => .keinDieserGrund
  | offen => .offen

/-- Die Fassung von § 11 in der Übergangsregel des § 27. -/
inductive Fassung11 where
  /-- Die frühere Fassung von § 11 gilt in diesem Verfahren. -/
  | altFassung
  /-- Die Fassung nach BGBl. I Nr. 65/2025 gilt. -/
  | neueFassung
  deriving DecidableEq, Repr

/-- Inkrafttreten der Fassung BGBl. I Nr. 65/2025 nach dem RIS (1. 11. 2025); nicht gegen das Bundesgesetzblatt geprüft. -/
def inkrafttreten2025 : Datum := ⟨2025, 11, 1⟩

/-- § 27: Hat der unterstützende Delegierte Europäische Staatsanwalt die gerichtliche Bewilligung vor dem Inkrafttreten beantragt,
    gilt die neue Fassung von § 11 nicht. `antragDatum` ist der Tag des Antrags (Eingabe).
    @key 20011552/p27/t1 -/
def fassung11 (antragDatum : Datum) : Fassung11 :=
  if Datum.lt antragDatum inkrafttreten2025 then .altFassung else .neueFassung

/-! ## Sätze und Beispiele -/

/-- **Grenze § 16 Satz 2:** genau 100.000 Euro ist ‚offen‘ (nicht übersteigend), 100.000,01 Euro ist ‚ja‘. -/
theorem grenze_kosten :
    aussergewoehnlichKosten 10000000 = offen ∧ aussergewoehnlichKosten 10000001 = ja := by
  decide

/-- **Satz (§ 16 Satz 2, Lesart):** Liegen die Kosten nicht über der Grenze, ist das Ergebnis `offen`. -/
theorem aussergewoehnlich_unter_grenze_offen (k : Nat) (h : k ≤ 10000000) : aussergewoehnlichKosten k = offen := by
  have hn : ¬ (kostengrenzeCent < k) := by
    unfold kostengrenzeCent
    omega
  unfold aussergewoehnlichKosten
  simp [hn]

/-- **Satz (§ 16 Satz 2, Lesart):** Der Text sagt unterhalb der Grenze nicht ‚nein‘; das Modell gibt dort nie `nein`. -/
theorem aussergewoehnlich_nie_nein (k : Nat) : aussergewoehnlichKosten k ≠ nein := by
  unfold aussergewoehnlichKosten
  split <;> decide

/-- **Satz (§ 6):** Die Pflicht zur Zustimmung entsteht nur, wenn Z 1 bejaht und die Gegenbedingung ‚überwiegen nicht‘ bejaht ist. -/
theorem zustimmung_pflicht_nur_bei_beiden (b o : Wertung) (h : zustimmung b o = .pflicht) :
    b = ja ∧ o = nein := by
  revert h
  cases b <;> cases o <;> decide

/-- **Beispiele (§ 6):** Z 1 bejaht und die Interessen des Opfers überwiegen nicht: Pflicht. Z 1 bejaht und die Interessen
    überwiegen: keine Pflicht. Z 1 offen: offen. -/
theorem beispiele_zustimmung :
    zustimmung ja nein = .pflicht ∧ zustimmung ja ja = .nichtAusgeloest ∧ zustimmung offen nein = .offen := by
  decide

/-- **Beispiele (§ 15 Abs 2):** Nur die Anrufung eines inländischen Gerichts entgegen Art. 36 Abs. 3 führt zur Zurückweisung. -/
theorem beispiele_anklage :
    anklageGrund true ja = .zurueckweisung ∧ anklageGrund true nein = .keinDieserGrund ∧
    anklageGrund false ja = .keinDieserGrund ∧ anklageGrund true offen = .offen := by
  decide

/-- **Satz (§ 15 Abs 2):** Ohne Anrufung eines inländischen Gerichts ist dieser Grund nie gegeben. -/
theorem anklage_ohne_inlandsgericht (w : Wertung) : anklageGrund false w = .keinDieserGrund := by
  cases w <;> decide

/-- **Grenze § 27 (Inkrafttreten):** Der Antrag am 31. 10. 2025 ist vor dem Inkrafttreten (alte Fassung), der am 1. 11. 2025 nicht. -/
theorem fassung11_grenze :
    fassung11 ⟨2025, 10, 31⟩ = .altFassung ∧ fassung11 ⟨2025, 11, 1⟩ = .neueFassung := by
  decide

end AustrianLawLean.EStADG.Durchfuehrung
