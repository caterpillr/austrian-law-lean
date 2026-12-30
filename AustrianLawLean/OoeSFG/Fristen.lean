import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Oö. Stiftungs- und Fondsgesetz (OÖ StiftFG, Gesetzesnummer 10000259): Fristen, Dauerschwelle, Umwandlung

Das Modell rechnet die Fristen, die das Gesetz an ein Ereignis knüpft: die Satzung des Stiftungskurators
(§ 6 Abs 4 Z 3: „die Vorlage der Stiftungssatzung (§ 9) binnen sechs Monaten ab seiner Bestellung“), die
Bekanntgabe weiterer Bestellungen und Abberufungen (§ 10 Abs 4: „binnen zwei Wochen“), den Vorschlag des
Stiftungskommissärs (§ 14 Abs 2: „binnen acht Wochen nach seiner Bestellung“) und die Satzungsänderung auf
Auftrag der Behörde (§ 15 Abs 4: „nicht binnen acht Wochen nach“ dem Auftrag; nach § 17 Abs 2 sinngemäß auch bei der Umwandlung). Für Fonds gelten dieselben
Zahlen über § 24 (Fondskurator: „gilt § 6 sinngemäß“), § 26 (Fondsorgane: „gilt § 10 sinngemäß“), § 29 Abs 2
(Fondskommissär) und § 30 (Fondssatzung: „gelten die §§ 15 und 16 sinngemäß“). Dazu kommt die Dauerschwelle
der Umwandlung einer Stiftung in einen Stiftungsfonds (§ 17 Abs 1: „für mindestens 15 bis 20 Jahre“).

## Geltungsbeginn

Das Gesetz gilt nach dem RIS-Auszug seit 16. Juni 1988 (§ 37 Abs 1: Inkrafttreten mit Ablauf des Tages der Kundmachung; 16. Juni 1988 ist laut
Index der erste Geltungstag), die Fristen §§ 6, 10, 14 und 17
in der Fassung seit diesem Tag (der Auszug weist für sie keine ältere Fassung aus). § 15 (Satzungsänderung auf Auftrag) hat die Fassung
LGBl. Nr. 59/2024 seit 19. Juli 2024; die Fassung davor ist nicht gelesen, deshalb sagt das Modell für ein Ereignis davor `offen`
(`Frist.fassungStichtag`). Ein Ereignis vor dem Geltungsbeginn ist `offen`.

Die Übergangsbestimmung § 36 Abs 2 (Satzungsanpassung binnen sechs Monaten nach Inkrafttreten) ist nicht modelliert, siehe unten.

**Frühjahr 2020:** Berührt die Frist die Zeit vom 22. März bis 30. April 2020, ist eine Handlung nach dem
rechnerischen Ende `offen` (bis zum Ende bleibt sie rechtzeitig, weil eine Hemmung nur verlängern könnte). Die COVID-19-Gesetze
hemmen Fristen vor Behörden und Gerichten; ob sie die Pflichten der Stiftungsorgane berühren, ist hier nicht geprüft.

## Annahmen (Zählweise, Ereignis, Verschiebung)

* **Ereignistag:** Bestellung, Abberufung, Auftrag sind Eingabewerte. Wann ein Bescheid wirkt (Zustellung oder Erlassung), sagt das Gesetz nicht.
  Der Ereignistag zählt nicht mit.
* **Vorschlag der Organe (§ 6 Abs 4 Z 4, Abs 5):** Der Vorschlag ist „zugleich mit der Stiftungssatzung“ vorzulegen; er hat deshalb dieselbe Frist wie
  die Satzung und wird mit `kuratorSatzung` gerechnet.
* **Monate:** kalendermäßig (`Datum.plusMonate`, Monatsende bei fehlendem Tag). Wochen zählen als Tage (`Datum.plusTage`, 7 Tage je Woche).
* **Tag der Handlung:** `tag` ist der Tag, an dem die Eingabe bei der Behörde einlangt; ein Postlauf ist nicht geprüft.
* **Geltungsbereich (§ 1):** Alle Ergebnisse setzen voraus, dass die Stiftung oder der Fonds unter § 1 des Gesetzes fällt (nicht über den
  Interessenbereich des Landes hinaus; Ausnahmen und Sonderfälle des § 1 sind nicht modelliert).
* **Art 5 EuFrÜb** (Europäisches Fristenübereinkommen): ob er Fristen der Stiftungsorgane erfasst, ist nicht geprüft; das Modell lässt die Frage
  offen und rechnet nicht mit einer Verschiebung nach Art 5.
* **Verschiebung:** Fällt ein rechnerisches Ende auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, sagt das Gesetz nicht, ob es
  auf den nächsten Werktag rückt (ob § 33 AVG diese Fristen erfasst, ist nicht geprüft). Das Modell rechnet
  beide Enden (`rechtzeitigMitOderOhneVerschiebung`): `ja` bis zum rechnerischen Ende, `nein` nach dem verschobenen, dazwischen `offen`.
* **Dauerschwelle (§ 17 Abs 1):** Die Prognose „voraussichtlich“ ist eine Eingabe. „Mindestens 15 bis 20 Jahre“ lässt offen, ob 15 oder 20
  Jahre die Untergrenze sind. Das Modell gibt `ja` ab 20 Jahren, `nein` unter 15 Jahren und `offen` dazwischen (Lesart, siehe Befunde).

## Befunde

* **Der Kurator hat in Oberösterreich sechs Monate, in Vorarlberg drei** (`kurator_sechs_monate_beispiel`, § 6 Abs 4 Z 3 OÖ; Vorarlberg im Modul
  `VbgSFG/Fristen.lean`). Eine Frist, die in Oberösterreich `ja` ist, kann in Vorarlberg `nein` sein.
* **Bekanntgabe weiterer Organbestellungen: zwei Wochen** (`ooe_bekanntgabe_zwei_wochen`, § 10 Abs 4). Das Gesetz sagt nicht, wen die Pflicht trifft.
* **Die Satzungsänderung auf Auftrag gibt den Organen acht Wochen, bevor die Behörde selbst ändert** (`satzung_auftrag_acht_wochen`, § 15 Abs 4):
  Nach Ablauf dieser Frist ändert die Behörde mit Bescheid. Vor dem 19. Juli 2024 ist das Ergebnis `offen` (Fassung nicht gelesen).
* **Die Dauerschwelle ist nur an den Rändern festgelegt** (`umwandlung_dauer_grenzen`): 20 Jahre genügen nach beiden möglichen Lesarten,
  14 Jahre nicht; 15 bis 19 Jahre sind offen. Eine Umwandlung nach § 17 Abs 1 hängt also an einer Lesart, die das Gesetz nicht entscheidet.

## Rechtsprechung

Titelsuche „Oö. Stiftungs- und Fondsgesetz“ (Stand 30. 12. 2026): keine Entscheidung zu einer dieser Fristen oder Schwellen gefunden
(Vwgh, Lvwg, Vfgh). Beim OGH und je Paragraph wurde nicht gesucht. Keine Rechtssätze zitiert.

## Nicht modelliert

* § 5 Abs 5 (Fonds statt Stiftung) und § 28 Abs 2 (Bestimmungen der Stiftungsaufsicht für Fonds): nicht modelliert.
* § 6 Abs 1 bis 3 und 6 bis 9 sowie § 10 Abs 2, 3, 5, 6: Bestellung, Einverständnis, Entschädigung, Ansprüche. § 6 Abs 6 nennt keine
  Frist; bei § 10 Abs 3 Satz 3 setzt die Behörde eine angemessene Frist.
* § 12 Abs 3 („bis zur Mitte eines jeden Jahres“): Das Gesetz nennt keinen Tag. Eine Lesart (30. Juni, 1. Juli, 15. Juli) ist nicht gewählt.
* § 13 Abs 1 („angemessene Frist“, Aufträge an Organe) und § 25 Abs 5 (Änderung der Fondssatzung nach Versagung): die Behörde setzt die Frist.
* § 16 (Voraussetzungen der Satzungsänderung: Name, Sitz, Zweck, Stammvermögen, Organe) und § 31 (Auflösung von Fonds): nicht modelliert, wie die Auflösung nach § 18.
* § 9 Abs 5 (Frist nach Versagung der Genehmigung): die Behörde setzt die Frist. § 15 Abs 3: Auftrag der Behörde (die acht Wochen
  stehen in Abs 4 und sind modelliert).
* § 14 Abs 2 Satz 3 („die Neubestellung … obliegt der Behörde“) und § 29 Abs 2: der Vorschlag ist modelliert, die Neubestellung nicht.
* § 17 Abs 1 und § 18 Abs 1 Z 2 (Umwandlung und Auflösung): Die Erträge (Tatsache) und die Stifterwille-Klausel („Sofern dem Stifterwillen nicht anderes entspricht“) sind Eingaben; die Auflösung nach § 18 ist nicht modelliert.
* § 36 Abs 2 (Satzungsanpassung für Stiftungen vor 1988, sechs Monate nach Inkrafttreten): Die Frist ist 1988 abgelaufen. Ob eine Anpassung
  erforderlich ist und unterblieben ist, ist nicht modelliert.
* § 35 (wirtschaftliche Eigentümer, Meldung an Statistik Austria): keine Frist im Text, die Meldung wird über das Registergesetz geregelt.
* Die Fassung vor 19. Juli 2024 von § 15 und die Fassungen von § 5, § 9, § 18, § 23, § 25 (je LGBl. 59/2024): nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Oö. Stiftungs- und Fondsgesetz: Fristen des Kurators, der Organe, des Kommissärs und der Satzungsänderung, Dauerschwelle der Umwandlung | `kurator_sechs_monate_beispiel`, `ooe_bekanntgabe_zwei_wochen`, `satzung_auftrag_acht_wochen`, `umwandlung_dauer_grenzen`

namespace AustrianLawLean.OoeSFG.Fristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-!
@nicht-modelliert 10000259/p6/t1: Überschrift.
@nicht-modelliert 10000259/p6/abs1-3: Bestellung des Kurators, Einverständnis, Auswahl; ohne Frist.
@nicht-modelliert 10000259/p6/abs4/satz1: Einleitungssatz der Aufgaben.
@nicht-modelliert 10000259/p6/abs4/z1-2: vorläufige Verwaltung und Vertretung, ohne Frist.
@nicht-modelliert 10000259/p6/abs6: Abberufung des Kurators, ohne Frist.
@nicht-modelliert 10000259/p6/abs7-9: Absehen vom Kurator, Entschädigung, Ende der Bestellung.
@nicht-modelliert 10000259/p10/t1: Überschrift.
@nicht-modelliert 10000259/p10/abs1-3: Aufgaben, Eignung, erstmalige Bestellung; die Frist in Abs 3 setzt die Behörde.
@nicht-modelliert 10000259/p10/abs5-6: Barauslagen und Entschädigung.
@nicht-modelliert 10000259/p14/t1: Überschrift.
@nicht-modelliert 10000259/p14/abs1: Bestellungsgründe; nur Z 1 gibt dem Kommissär die Frist, Eingabe `organeFehlen`.
@nicht-modelliert 10000259/p14/abs2/satz1: Übergang von Verwaltung und Vertretung.
@nicht-modelliert 10000259/p14/abs2/satz3: Neubestellung durch die Behörde.
@nicht-modelliert 10000259/p14/abs3-4: Abberufung und Entschädigung.
@nicht-modelliert 10000259/p15/abs1-3: Änderung der Satzung, Genehmigung, Auftrag der Behörde; Frist in Abs 4.
@nicht-modelliert 10000259/p15/abs5-6: Parteistellung und Verlautbarung.
@nicht-modelliert 10000259/p17/t1: Überschrift.
@nicht-modelliert 10000259/p17/abs2/satz1: Umwandlung durch Satzungsänderung, Form.
@nicht-modelliert 10000259/p17/abs2/satz3: Organe werden Fondsorgane.
@nicht-modelliert 10000259/p17/abs3: Verweis auf die Fondsbestimmungen und Name.
-/

/-- Die Fristen dieses Moduls. Die Fonds-Fälle (§§ 24, 26, 29 Abs 2, 30) haben dieselben Zahlen wie die Stiftungsfälle. -/
inductive Frist where
  /-- § 6 Abs 4 Z 3: „die Vorlage der Stiftungssatzung (§ 9) binnen sechs Monaten ab seiner Bestellung“ (Fondskurator: § 24). -/
  | kuratorSatzung
  /-- § 10 Abs 4: „Jede weitere Bestellung sowie Abberufungen von Stiftungsorganen sind der Behörde binnen zwei Wochen bekanntzugeben“
      (Fondsorgane: § 26). -/
  | organBekanntgabe
  /-- § 14 Abs 2: „binnen acht Wochen nach seiner Bestellung“ der Vorschlag für die Neubestellung der Organe, nur im Fall des § 14 Abs 1 Z 1
      (`organeFehlen`; bei Z 2 gibt es keine solche Frist). Fondskommissär: § 29 Abs 2. -/
  | kommissaerVorschlag (organeFehlen : Bool)
  /-- § 15 Abs 4: „Kommen die Stiftungsorgane einem Auftrag nach Abs. 3 nicht binnen acht Wochen nach“ (Fonds: § 30; bei der Umwandlung
      § 17 Abs 2 sinngemäß). -/
  | satzungAuftrag
  deriving DecidableEq, Repr

/-- Der Tag, ab dem die Fassung gilt, die das Modell kennt: 16. Juni 1988 (erster Geltungstag nach dem RIS-Index, § 37 Abs 1); § 15 seit 19. Juli 2024 (LGBl. 59/2024). -/
def Frist.fassungStichtag : Frist → Datum
  | .satzungAuftrag => ⟨2024, 7, 19⟩
  | _ => ⟨1988, 6, 16⟩

/-- @key 10000259/p6/abs4/z3
@key 10000259/p6/abs4/z4
@key 10000259/p6/abs5
@key 10000259/p10/abs4
@key 10000259/p14/abs2/satz2
@key 10000259/p15/abs4
@key 10000259/p17/abs2/satz2
Das rechnerische Ende: sechs Kalendermonate (§ 6 Abs 4 Z 3), zwei Wochen als 14 Tage (§ 10 Abs 4), acht Wochen als 56 Tage (§ 14 Abs 2, § 15 Abs 4). -/
def Frist.rechnerischesEnde : Frist → Datum → Datum
  | .kuratorSatzung, d => d.plusMonate 6
  | .organBekanntgabe, d => d.plusTage 14
  | .kommissaerVorschlag _, d => d.plusTage 56
  | .satzungAuftrag, d => d.plusTage 56

/-- Ob eine Handlung am Tag `tag` rechtzeitig ist, wenn die Frist am Tag `ereignis` beginnt. Vor `fassungStichtag` `offen` (Fassung nicht gelesen).
    Berührt die Frist die Zeit vom 22. März bis 30. April 2020, ist eine Handlung nach dem rechnerischen Ende `offen`
    (COVID-19-Gesetze könnten die Frist nur verlängern, siehe Kopf). Ist der Kommissär nicht wegen fehlender Organe bestellt
    (§ 14 Abs 1 Z 2), setzt das Gesetz keine Frist: `offen`. Sonst `ja` bis zum rechnerischen Ende,
    `nein` nach dem verschobenen Ende, dazwischen `offen` (Lesart, siehe Kopf). -/
def rechtzeitig (f : Frist) (ereignis tag : Datum) : Wertung :=
  let ende := f.rechnerischesEnde ereignis
  if f = .kommissaerVorschlag false then .offen
  else if Datum.lt ereignis f.fassungStichtag then .offen
  else if Datum.le ereignis ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende && Datum.lt ende tag then .offen
  else rechtzeitigMitOderOhneVerschiebung ende tag

/-- @key 10000259/p17/abs1
§ 17 Abs 1: die Erfüllung des Stiftungszwecks durch die Verwendung des Vermögens bleibt „voraussichtlich für mindestens 15 bis 20 Jahre
    gewährleistet“. `ja` ab 20 Jahren (nach beiden Lesarten genug), `nein` unter 15 Jahren (nach beiden Lesarten zu wenig), sonst `offen`
    (ob 15 oder 20 Jahre die Untergrenze ist, sagt der Text nicht). -/
def umwandlungDauer (jahre : Nat) : Wertung :=
  if 20 ≤ jahre then .ja
  else if jahre < 15 then .nein
  else .offen

/-- § 17 Abs 1 und 2: Umwandlung einer Stiftung in einen Stiftungsfonds, „sofern dem Stifterwillen nicht anderes entspricht“, wenn die Erträge zur
    dauernden Erfüllung nicht mehr ausreichen, auch wenn die Satzung geändert würde (§ 16 Abs 3). Reichen sie auch dann aus
    (`ertraegeReichen = true`), gibt es keine Umwandlung (`nein`). Der Stifterwille
    ist eine Wertung: `ja` heißt, er will etwas anderes (dann `nein`). -/
def umwandlungPflicht (ertraegeReichen : Bool) (stifterwilleAnders : Wertung) (jahre : Nat) : Wertung :=
  if ertraegeReichen then .nein
  else match stifterwilleAnders with
    | .ja => .nein
    | .nein => umwandlungDauer jahre
    | .offen => match umwandlungDauer jahre with
      | .nein => .nein
      | _ => .offen

/-- Die Kurator-Frist: Bestellung am 15. März 2027 (Montag) endet am 15. September 2027 (Mittwoch), nicht am 16. September. -/
theorem kurator_sechs_monate_beispiel :
    rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = .ja ∧
    rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = .nein ∧
    rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 9, 13⟩ = .ja := by
  decide +kernel

/-- Die Bekanntgabe nach § 10 Abs 4: Bestellung am 1. März 2027 (Montag), zwei Wochen, also 15. März 2027 (Montag, kein Feiertag). -/
theorem ooe_bekanntgabe_zwei_wochen :
    rechtzeitig .organBekanntgabe ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    rechtzeitig .organBekanntgabe ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by
  decide +kernel

/-- Ende am Samstag, 20. März 2027: bis dahin `ja`, am Montag `offen`, am Dienstag `nein`. -/
example : rechtzeitig .organBekanntgabe ⟨2027, 3, 6⟩ ⟨2027, 3, 20⟩ = .ja ∧ rechtzeitig .organBekanntgabe ⟨2027, 3, 6⟩ ⟨2027, 3, 22⟩ = .offen ∧
    rechtzeitig .organBekanntgabe ⟨2027, 3, 6⟩ ⟨2027, 3, 23⟩ = .nein := by decide +kernel

/-- Die Satzungsänderung auf Auftrag (§ 15 Abs 4): Auftrag am 1. März 2027, acht Wochen, bis 26. April 2027 (Montag). Vor dem 19. Juli 2024 ist es `offen`. -/
theorem satzung_auftrag_acht_wochen :
    rechtzeitig .satzungAuftrag ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧
    rechtzeitig .satzungAuftrag ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein ∧
    rechtzeitig .satzungAuftrag ⟨2024, 1, 10⟩ ⟨2024, 3, 1⟩ = .offen := by
  decide +kernel

/-- Frühjahr 2020: die Bekanntgabe nach § 10 Abs 4, Ereignis am 1. April 2020, die Frist (bis 15. April) fällt in die Zeit vom 22. März bis
    30. April 2020: am 15. April `ja`, danach `offen`. -/
theorem fruehjahr_2020_offen :
    rechtzeitig .organBekanntgabe ⟨2020, 4, 1⟩ ⟨2020, 4, 15⟩ = .ja ∧
    rechtzeitig .organBekanntgabe ⟨2020, 4, 1⟩ ⟨2020, 4, 20⟩ = .offen := by
  decide +kernel

/-- Ohne fehlende Organe (§ 14 Abs 1 Z 2) setzt das Gesetz dem Kommissär keine Frist. -/
example : rechtzeitig (.kommissaerVorschlag false) ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .offen ∧
    rechtzeitig (.kommissaerVorschlag true) ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein := by decide +kernel

/-- Die Dauerschwelle: 20 Jahre `ja`, 14 Jahre `nein`, 15 und 19 Jahre `offen`. -/
theorem umwandlung_dauer_grenzen :
    umwandlungDauer 20 = .ja ∧
    umwandlungDauer 14 = .nein ∧
    umwandlungDauer 15 = .offen ∧
    umwandlungDauer 19 = .offen := by
  decide +kernel

/-- Reichen die Erträge, gibt es keine Umwandlung, bei jeder Prognose und jedem Stifterwillen. Ausgewiesen: entfaltet nur die Definition. -/
theorem umwandlung_ertraege_reichen_nein (jahre : Nat) (s : Wertung) :
    umwandlungPflicht true s jahre = .nein := by
  cases s <;> rfl

/-- Umwandlung bei Erträgen, die nicht reichen, dreißig Jahren Prognose und keinem anderen Stifterwillen: `ja`; ein anderer Stifterwille: `nein`. -/
theorem umwandlung_beispiel :
    umwandlungPflicht false .nein 30 = .ja ∧
    umwandlungPflicht false .ja 30 = .nein := by
  decide +kernel

/-! ## Ränder -/

example : rechtzeitig .organBekanntgabe ⟨1988, 6, 16⟩ ⟨1988, 6, 17⟩ = .ja := by decide +kernel
example : rechtzeitig .organBekanntgabe ⟨2020, 4, 30⟩ ⟨2020, 6, 1⟩ = .offen ∧
    rechtzeitig .organBekanntgabe ⟨2020, 5, 1⟩ ⟨2020, 6, 1⟩ = .nein := by decide +kernel
example : rechtzeitig .organBekanntgabe ⟨2020, 3, 8⟩ ⟨2020, 3, 30⟩ = .offen ∧
    rechtzeitig .organBekanntgabe ⟨2020, 3, 7⟩ ⟨2020, 3, 30⟩ = .nein := by decide +kernel

end AustrianLawLean.OoeSFG.Fristen
